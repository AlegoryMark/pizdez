-- ModuleScript: Transforms
-- Path: ReplicatedStorage/Resources/VoidEmitter/Transforms

-- Decompiled with Potassium's decompiler.

local Schema = require(script.Parent.Runtime.Schema);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local Targets = require(script.Parent.Targets);
local EffectRegistry = require(script.Parent.EffectRegistry);
local u1 = {};
local u2 = {
    Humanoid = true,
    AnimationController = true
};
local u3 = {
    Mesh = true,
    Path = true,
    Lightning = true,
    Shockwave = true,
    Spin = true,
    Screen = true
};

local function isRig(p4) -- Line: 14
    -- upvalues: u2 (copy)
    if not p4:IsA("Model") then
        return false;
    end;

    for _, child in p4:GetChildren() do
        if u2[child.ClassName] then
            return true;
        end;
    end;

    return false;
end;

local function isShaped(p5) -- Line: 27
    -- upvalues: EffectRegistry (copy), u3 (copy)
    local success, result = pcall(EffectRegistry.Kind, p5, true);

    if success then
        if result == nil then
            success = false;
        else
            success = u3[result] == true;
        end;
    end;

    return success;
end;

local function isRigged(p6) -- Line: 33
    -- upvalues: EffectRegistry (copy), u3 (copy), u2 (copy)
    while true do
        if not p6 or p6 == game then
            return false;
        end;

        local success, result = pcall(EffectRegistry.Kind, p6, true);

        if success then
            if result == nil then
                success = false;
            else
                success = u3[result] == true;
            end;
        end;

        if success then
            return false;
        end;

        local v7;

        if p6:IsA("Model") then
            v7 = false;

            for _, child in p6:GetChildren() do
                if u2[child.ClassName] then
                    v7 = true;
                    break;
                end;
            end;
        else
            v7 = false;
        end;

        if v7 then
            return true;
        end;

        p6 = p6.Parent;
    end;
end;

u1.Rigged = isRigged;

local function pivotOf(p8) -- Line: 48
    if p8:IsA("Model") then
        return p8:GetPivot().Position;
    end;

    if p8:IsA("BasePart") then
        return p8.Position;
    end;

    if p8:IsA("Attachment") then
        return p8.WorldPosition;
    end;

    local v9 = p8:FindFirstChildWhichIsA("BasePart", true);

    return v9 and v9.Position or Vector3.new(0, 0, 0);
end;

function u1.Resolve(p10) -- Line: 63
    -- upvalues: Targets (copy), Schema (copy), ParticleRuntime (copy), EffectRegistry (copy), u3 (copy), pivotOf (copy), u2 (copy), isRigged (copy)
    local u11 = Targets.Resolve(p10);
    u11.Geometry = {};
    u11.Rig = {};
    local u12 = {};

    local function visit(p13, p14, p15) -- Line: 69
        -- upvalues: u12 (copy), Schema (ref), ParticleRuntime (ref), EffectRegistry (ref), u3 (ref), pivotOf (ref), u2 (ref), u11 (copy), visit (copy)
        if u12[p13] or (Schema.IsEffect(p13) or (ParticleRuntime.IsEmitter(p13) or p13:IsA("LuaSourceContainer"))) then
            return;
        end;

        u12[p13] = true;
        local v16;

        if p15 then
            local success, result = pcall(EffectRegistry.Kind, p13, true);

            if success then
                if result == nil then
                    success = false;
                else
                    success = u3[result] == true;
                end;
            end;

            if success then
                p14 = pivotOf(p13);
                p15 = false;
            elseif not p15 then
                if p13:IsA("Model") then
                    v16 = false;

                    for _, child in p13:GetChildren() do
                        if u2[child.ClassName] then
                            v16 = true;
                            break;
                        end;
                    end;
                else
                    v16 = false;
                end;

                if v16 then
                    p15 = true;
                end;
            end;
        elseif not p15 then
            if p13:IsA("Model") then
                v16 = false;

                for _, child in p13:GetChildren() do
                    if u2[child.ClassName] then
                        v16 = true;
                        break;
                    end;
                end;
            else
                v16 = false;
            end;

            if v16 then
                p15 = true;
            end;
        end;

        if p13:IsA("BasePart") or (p13:IsA("Attachment") or p13:IsA("SpecialMesh")) then
            if p15 then
                u11.Rig[p13] = true;
            else
                table.insert(u11.Geometry, {
                    Object = p13,
                    Pivot = p14
                });
            end;
        end;

        for _, child in p13:GetChildren() do
            visit(child, p14, p15);
        end;
    end;

    for _, v in u11.Roots do
        visit(v, pivotOf(v), (isRigged(v)));
    end;

    return u11;
end;

function u1.ScaleValue(p17, p18) -- Line: 99
    local v19 = typeof(p17);

    if v19 == "string" then
        p17 = tonumber(p17);

        if p17 == nil then
            error("Can\'t scale text");
            v19 = "number";
        else
            v19 = "number";
        end;
    end;

    if v19 == "number" or (v19 == "Vector2" or v19 == "Vector3") then
        return p17 * p18;
    end;

    if v19 == "NumberRange" then
        return NumberRange.new(p17.Min * p18, p17.Max * p18);
    end;

    if v19 == "NumberSequence" then
        local v20 = {};

        for _, v in p17.Keypoints do
            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
            local Time = v.Time;
            local v21 = v.Value * p18;
            local v22 = v.Envelope * math.abs(p18);
            table.insert(v20, NumberSequenceKeypoint_new(Time, v21, v22));
        end;

        return NumberSequence.new(v20);
    end;

    error("Can\'t scale " .. v19);
end;

local function scalable(p23) -- Line: 124
    local v24 = typeof(p23);

    if v24 == "string" then
        return tonumber(p23) ~= nil;
    end;

    return (v24 == "number" or (v24 == "Vector2" or (v24 == "Vector3" or v24 == "NumberRange"))) and true or v24 == "NumberSequence";
end;

local function flooredSize(p25, p26) -- Line: 133
    local math_max_ret = math.max(p25.X * p26, 0.001);
    local math_max_ret2 = math.max(p25.Y * p26, 0.001);
    local math_max_ret3 = math.max(p25.Z * p26, 0.001);

    return Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
end;

local function partSize(p27, p28) -- Line: 137
    local math_max_ret = math.max(p27.X * p28, 0.001);
    local math_max_ret2 = math.max(p27.Y * p28, 0.001);
    local math_max_ret3 = math.max(p27.Z * p28, 0.001);
    local Vector3_new_ret = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
    local v29 = math.max(Vector3_new_ret.X, Vector3_new_ret.Y, Vector3_new_ret.Z) <= 2048;
    assert(v29, "Too big (2048-stud limit)");

    return Vector3_new_ret;
end;

local function floorRatio(p30, p31) -- Line: 144
    if math.min(p30.X, p30.Y, p30.Z) * p31 >= 0.001 then
        return nil;
    end;

    local math_min_ret = math.min(1, p30.X * p31 / 0.001);
    local math_min_ret2 = math.min(1, p30.Y * p31 / 0.001);
    local math_min_ret3 = math.min(1, p30.Z * p31 / 0.001);

    return Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
end;

function u1.Capture(p32, u33) -- Line: 153
    local u34 = {};
    local u35 = {};

    local function capture(u36) -- Line: 156
        -- upvalues: u35 (copy), u34 (copy), capture (copy)
        if u35[u36] or u36:IsA("LuaSourceContainer") then
            return;
        end;

        u35[u36] = true;
        local u37 = {};

        local function keep(p38) -- Line: 162
            -- upvalues: u37 (copy), u36 (copy)
            for _, v in p38 do
                u37[v] = u36[v];
            end;
        end;

        if u36:IsA("BasePart") then
            for _, v in { "Size", "CFrame" } do
                u37[v] = u36[v];
            end;
        elseif u36:IsA("Attachment") then
            for _, v in { "CFrame" } do
                u37[v] = u36[v];
            end;
        elseif u36:IsA("SpecialMesh") then
            for _, v in { "Scale", "Offset" } do
                u37[v] = u36[v];
            end;
        elseif u36:IsA("ParticleEmitter") then
            for _, v in { "Size", "Speed", "Acceleration", "Lifetime", "RotSpeed", "Drag", "Rate", "TimeScale" } do
                u37[v] = u36[v];
            end;
        elseif u36:IsA("Beam") then
            for _, v in { "Width0", "Width1", "CurveSize0", "CurveSize1", "TextureSpeed" } do
                u37[v] = u36[v];
            end;
        elseif u36:IsA("Trail") then
            for _, v in { "Lifetime" } do
                u37[v] = u36[v];
            end;
        elseif u36:IsA("Light") then
            for _, v in { "Range" } do
                u37[v] = u36[v];
            end;
        elseif u36:IsA("Sound") then
            for _, v in { "RollOffMinDistance", "RollOffMaxDistance", "PlaybackSpeed" } do
                u37[v] = u36[v];
            end;
        elseif u36:IsA("NumberValue") then
            for _, v in { "Value" } do
                u37[v] = u36[v];
            end;
        end;

        local v39 = {
            Object = u36,
            Attributes = u36:GetAttributes(),
            Properties = u37
        };
        table.insert(u34, v39);

        for _, child in u36:GetChildren() do
            capture(child);
        end;

        if u36:IsA("Beam") or u36:IsA("Trail") then
            if u36.Attachment0 then
                capture(u36.Attachment0);
            end;

            if u36.Attachment1 then
                capture(u36.Attachment1);
            end;
        end;
    end;

    for _, v in { p32.Owned, p32.Particles or {}, p32.Native } do
        for _, v2 in v do
            capture(v2);
        end;
    end;

    for _, v in p32.Geometry or {} do
        capture(v.Object);
    end;

    return {
        Restore = function() -- Line: 209, Name: restore
            -- upvalues: u34 (copy), u33 (copy)
            for _, v in u34 do
                local Object = v.Object;

                if Object.Parent then
                    local v40 = v;

                    for i in Object:GetAttributes() do
                        if v40.Attributes[i] == nil then
                            Object:SetAttribute(i, nil);
                        end;
                    end;

                    for i, v2 in v40.Attributes do
                        if Object:GetAttribute(i) ~= v2 then
                            Object:SetAttribute(i, v2);
                        end;
                    end;

                    for i, v2 in v40.Properties do
                        if Object[i] ~= v2 then
                            Object[i] = v2;
                        end;
                    end;
                end;
            end;

            for i = 1, #(u33 or {}) do
                local v41 = u33[i];
                local Object = v41.Object;
                local v42;

                if Object.Parent then
                    if v41.Attribute then
                        if Object:GetAttribute(v41.Key) == v41.Base then
                            v42 = i;
                        else
                            Object:SetAttribute(v41.Key, v41.Base);
                            v42 = i;
                        end;
                    elseif Object[v41.Key] == v41.Base then
                        v42 = i;
                    else
                        Object[v41.Key] = v41.Base;
                        v42 = i;
                    end;
                else
                    v42 = i;
                end;
            end;
        end
    };
end;

local u43 = {
    Speed = true,
    Gravity = true,
    Acceleration = true,
    AccelStrength = true,
    Turbulence = true,
    Length = true,
    Thickness = true,
    SeekRadius = true,
    GrowthSpeed = true,
    RetargetSpeed = true,
    SettleSpeed = true,
    PosX = true,
    PosY = true,
    PosZ = true,
    PosOffsetX = true,
    PosOffsetY = true,
    PosOffsetZ = true,
    SizeX = true,
    SizeY = true,
    SizeZ = true,
    ZOffset = true,
    ShakeAmplitude = true,
    ShakeFalloff = true,
    PLRange = true,
    Width0 = true,
    Width1 = true,
    CurveSize0 = true,
    CurveSize1 = true,
    TextureLength = true
};
local u44 = {
    Radius = true,
    Length = true,
    MinSize = true,
    MaxSize = true,
    Width_Start = true,
    Width_End = true,
    OffsetScale = true,
    LinearMagnitude = true,
    ProjectileSpeed = true,
    Falloff = true,
    PartDistance = true,
    PartScale = true,
    OffsetPosition = true,
    RayDirection = true,
    BaseOffset = true,
    Offset_Start = true,
    Offset_End = true,
    Thickness = true,
    Push = true,
    Range = true,
    Bend = true,
    Spacing = true,
    Spread = true,
    Velocity = true,
    Acceleration = true,
    Volume = true
};
local u45 = {
    Rate = true,
    RefreshRate = true,
    SpinRotation = true,
    Part_RotSpeed_Start = true,
    Part_RotSpeed_End = true,
    RotSpeed_Start = true,
    RotSpeed_End = true,
    ProjectileSpeed = true,
    Rate_Start = true,
    Rate_End = true,
    Velocity = true,
    RotSpeed = true
};
local u46 = {
    Lifetime = true,
    FadeInTime = true,
    FadeOutTime = true,
    SustainTime = true,
    Airtime = true,
    DisappearTime = true,
    ColorCycle = true
};

local function isTimeKey(p47) -- Line: 329
    -- upvalues: u46 (copy)
    return (u46[p47] == true or (p47:match("Duration$") ~= nil or (p47:match("Delay$") ~= nil or p47:match("Lifetime$") ~= nil))) and true or p47:match("Interval$") ~= nil;
end;

local function isDistanceKey(p48, p49) -- Line: 337
    -- upvalues: u44 (copy)
    if u44[p48] or (p48 == "RollOff_Start" or p48 == "RollOff_End") then
        return true;
    end;

    if p48:match("^Width[01]_Start$") or (p48:match("^Width[01]_End$") or (p48:match("^CurveSize[01]_Start$") or p48:match("^CurveSize[01]_End$"))) then
        return true;
    end;

    local v50 = p49:IsA("Beam") and ((p48 == "Width0" or (p48 == "Width1" or p48 == "StartWidth0")) and true or p48 == "StartWidth1");

    return v50;
end;

function u1.Prepare(p51, p52) -- Line: 352
    -- upvalues: Schema (copy), ParticleRuntime (copy), u43 (copy), EffectRegistry (copy), isRigged (copy), isTimeKey (copy), u45 (copy), isDistanceKey (copy)
    assert(p52 == "Resize" and true or p52 == "Retime", "Choose Resize or Retime");
    local v53;

    if p51.Count > 0 then
        v53 = true;
    elseif p52 == "Resize" then
        v53 = #(p51.Geometry or {}) > 0;
    else
        v53 = false;
    end;

    assert(v53, "Select effects or parts first");
    local u54 = p52 == "Resize";
    local u55 = {};
    local u56 = {};

    local function rule(p57, p58, p59, p60, p61, p62) -- Line: 359
        -- upvalues: u56 (copy), u55 (copy)
        local v63 = (p59 and "@" or ".") .. p58;
        u56[p57] = u56[p57] or {};

        if u56[p57][v63] then
            return;
        end;

        u56[p57][v63] = true;
        local v64 = {
            Power = 1,
            Object = p57,
            Key = p58,
            Attribute = p59,
            Base = p60,
            Kind = p61 or "Scale"
        };

        for i, v in p62 or {} do
            v64[i] = v;
        end;

        table.insert(u55, v64);
    end;

    local function scaleAttribute(p65, p66, p67) -- Line: 372
        -- upvalues: rule (copy)
        local Attribute = p65:GetAttribute(p66);

        if Attribute ~= nil then
            local v68 = typeof(Attribute);
            local v69;

            if v68 == "string" then
                v69 = tonumber(Attribute) ~= nil;
            else
                v69 = (v68 == "number" or (v68 == "Vector2" or (v68 == "Vector3" or v68 == "NumberRange"))) and true or v68 == "NumberSequence";
            end;

            if v69 then
                rule(p65, p66, true, Attribute, "Scale", {
                    Power = p67
                });
            end;
        end;
    end;

    local function scaleProperty(p70, p71, p72) -- Line: 378
        -- upvalues: rule (copy)
        rule(p70, p71, false, p70[p71], "Scale", {
            Power = p72
        });
    end;

    local function native(p73, p74, p75) -- Line: 383
        -- upvalues: u54 (copy), scaleAttribute (copy), rule (copy)
        if u54 then
            if not p74 then
                if p73:IsA("ParticleEmitter") then
                    for _, v in { "Size", "Speed", "Acceleration" } do
                        rule(p73, v, false, p73[v], "Scale", {
                            Power = 1
                        });
                    end;

                    return;
                end;

                if p73:IsA("Beam") then
                    for _, v in { "Width0", "Width1", "CurveSize0", "CurveSize1" } do
                        rule(p73, v, false, p73[v], "Scale", {
                            Power = 1
                        });
                    end;

                    return;
                end;

                if p73:IsA("Light") then
                    rule(p73, "Range", false, p73.Range, "Scale", {
                        Power = 1
                    });
                end;
            end;
        else
            if not p75 then
                scaleAttribute(p73, "EmitDelay", 1);
                scaleAttribute(p73, "EmitDuration", 1);
            end;

            scaleAttribute(p73, "TimeScale_Duration", 1);

            if p73:IsA("ParticleEmitter") then
                rule(p73, "Lifetime", false, p73.Lifetime, "Scale", {
                    Power = 1
                });

                for _, v in { "Speed", "RotSpeed", "Drag", "Rate" } do
                    rule(p73, v, false, p73[v], "Scale", {
                        Power = -1
                    });
                end;

                rule(p73, "Acceleration", false, p73.Acceleration, "Scale", {
                    Power = -2
                });

                return;
            end;

            if p73:IsA("Trail") then
                rule(p73, "Lifetime", false, p73.Lifetime, "Scale", {
                    Power = 1
                });

                return;
            end;

            if p73:IsA("Beam") then
                rule(p73, "TextureSpeed", false, p73.TextureSpeed, "Scale", {
                    Power = -1
                });
            end;
        end;
    end;

    local u76 = {};
    local u77 = {};
    local u78 = {};

    local function shape(p79, p80, p81) -- Line: 418
        -- upvalues: rule (copy), u77 (copy), u76 (copy)
        if p79:IsA("BasePart") then
            rule(p79, "Size", false, p79.Size, "PartSize");
            rule(p79, "CFrame", false, p79.CFrame, "PartFrame", {
                Pivot = p80,
                Position = p79.Position,
                Rotation = p79.CFrame.Rotation
            });

            return;
        end;

        if p79:IsA("Attachment") then
            table.insert(u77, {
                Attachment = p79,
                Pivot = p80
            });

            return;
        end;

        if p79:IsA("SpecialMesh") then
            if p81 or p79.MeshType == Enum.MeshType.FileMesh then
                rule(p79, "Scale", false, p79.Scale, "Scale", {
                    Power = 1
                });
            else
                table.insert(u76, p79);
            end;

            rule(p79, "Offset", false, p79.Offset, "Scale", {
                Power = 1
            });
        end;
    end;

    local function geometry(p82, p83, p84) -- Line: 441
        -- upvalues: u78 (copy), shape (copy)
        local Descendants = p82:GetDescendants();
        table.insert(Descendants, p82);

        for _, v in Descendants do
            if not u78[v] then
                u78[v] = true;
                shape(v, p83, p84);
            end;
        end;
    end;

    if u54 then
        for _, v in p51.Geometry or {} do
            shape(v.Object, v.Pivot);
        end;
    end;

    for _, v in p51.Owned do
        local v85 = Schema.Read(v);
        local Attribute = v:GetAttribute("FXKind");
        local v86 = {};

        if u54 then
            if Attribute == "Part" or Attribute == "Particle" then
                v86.Speed = 1;
                v86.Gravity = 1;
            end;

            if Attribute == "Beam" or Attribute == "Lightning" then
                v86.Width = 1;
            end;

            if Attribute == "Lightning" then
                v86.Jaggedness = 1;
            end;

            if Attribute == "Light" then
                v86.Range = 1;
            end;

            if Attribute == "Particle" then
                v86.Scale = 1;
            end;

            local Origin = v:FindFirstChild("Origin");
            geometry(v, Origin and Origin.Position or v:GetPivot().Position, true);
        else
            v86.Lifetime = 1;
            v86.Delay = 1;
            v86.Duration = 1;
            v86.Rate = -1;

            if Attribute == "Part" or Attribute == "Particle" then
                v86.Speed = -1;
                v86.Gravity = -2;
            end;

            if Attribute == "Part" then
                v86.Spin = -1;
            end;

            if Attribute == "Lightning" then
                v86.Flicker = -1;
            end;
        end;

        local v87 = v;

        for i, v2 in v86 do
            rule(v87, "FX_" .. i, true, v85[i], "Owned", {
                Power = v2,
                OwnedKey = i
            });
        end;
    end;

    local v88 = {};

    for _, v in p51.Particles or {} do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, 1, v);

        if u54 and v:IsA("BasePart") then
            geometry(v, v.Position, true);
        end;

        local v89 = v;

        for _, v2 in Descendants do
            if not v88[v2] then
                v88[v2] = true;

                if ParticleRuntime.IsEmitter(v2) then
                    local u90 = ParticleRuntime.Read(v2);

                    local function setting(p91, p92, p93) -- Line: 511
                        -- upvalues: u90 (copy), ParticleRuntime (ref), v2 (copy), rule (copy)
                        local v94 = u90[p91];

                        if v94 == nil then
                            v94 = p93;
                        end;

                        if v94 == nil then
                            return;
                        end;

                        local v95 = ParticleRuntime.Binding(v2, p91);

                        if v95 then
                            rule(v95.Object, v95.Attribute or v95.Property, v95.Attribute ~= nil, v94, "Scale", {
                                Power = p92
                            });
                        end;
                    end;

                    if u54 then
                        local v96 = v2;

                        for i in u43 do
                            setting(i, 1);
                        end;

                        if v96:GetAttribute("IsLightning") then
                            local v97;

                            if u90.TargetMode == "Seek" or u90.Raycast == true then
                                v97 = v96:GetAttribute("HitCircleEnabled") ~= false;
                            else
                                v97 = false;
                            end;

                            for i, v3 in {
                                HitCircleHeight = 0.05,
                                HitCircleWidth = NumberRange.new(3, 4)
                            } do
                                local Attribute = v96:GetAttribute(i);

                                if Attribute == nil then
                                    if v97 then
                                        Attribute = v3;
                                    end;
                                end;

                                if Attribute ~= nil then
                                    rule(v96, i, true, Attribute, "Scale", {
                                        Power = 1
                                    });
                                end;
                            end;

                            if u90.ShapeMode ~= "Strike" and (u90.MinRadius ~= nil or u90.MaxRadius ~= nil) then
                                setting("MinRadius", 1, 0);
                                setting("MaxRadius", 1, 2.4);
                            end;
                        end;

                        local v98 = v96:GetAttribute("IsRocks") and ParticleRuntime.Binding(v96, "ChunkScale");

                        if v98 and v98.Attribute then
                            rule(v98.Object, v98.Attribute, true, u90.ChunkScale or 1, "Scale", {
                                Power = 1
                            });
                        end;
                    else
                        local v99;

                        if u90.Legacy then
                            setting("Lifetime", 1);
                            setting("PartLife", 1);
                            setting("Speed", -1);
                            setting("TextureSpeed", -1);
                            setting("Acceleration", -1);

                            if u90.GraphBlender then
                                v99 = v2;

                                for _, descendant in u90.GraphBlender:GetDescendants() do
                                    if descendant.Name == "DurationOfBlend" and descendant:IsA("NumberValue") then
                                        rule(descendant, "Value", false, descendant.Value, "Scale", {
                                            Power = 1
                                        });
                                    end;
                                end;
                            else
                                v99 = v2;
                            end;
                        else
                            setting("Timescale", -1, 1);
                            v99 = v2;
                        end;

                        setting("Rate", -1);
                        scaleAttribute(v99, "EmitDelay", 1);
                        scaleAttribute(v99, "EmitDuration", 1);
                    end;
                else
                    local Parent = v2.Parent;
                    local v100 = v2;
                    local v101 = false;

                    while Parent and (Parent ~= v89 and Parent.Name ~= "RenderTemplate") do
                        if Parent.Name == "Factors" or (Parent.Name == "BakedFactors" or (Parent.Name == "VFXGodSettings" or Parent.Name == "PartIcleProperties")) then
                            v101 = true;
                            break;
                        end;

                        Parent = Parent.Parent;
                    end;

                    if not v101 then
                        local Parent2 = v100.Parent;

                        while Parent2 and (Parent2 ~= v89 and not ParticleRuntime.IsEmitter(Parent2)) do
                            Parent2 = Parent2.Parent;
                        end;

                        local v102 = Parent2 and ParticleRuntime.IsEmitter(Parent2) and not ParticleRuntime.Read(Parent2).Legacy;
                        native(v100, false, v102);
                    end;
                end;
            end;
        end;
    end;

    local function sized(p103) -- Line: 609
        -- upvalues: u56 (copy)
        local v104;

        if u56[p103] == nil then
            v104 = false;
        else
            v104 = u56[p103][".Size"] == true;
        end;

        return v104;
    end;

    for _, v in u77 do
        local Attachment = v.Attachment;
        local Parent = Attachment.Parent;
        local v105;

        if u56[Parent] == nil then
            v105 = false;
        else
            v105 = u56[Parent][".Size"] == true;
        end;

        if v105 then
            rule(Attachment, "Position", false, Attachment.Position, "Scale", {
                Power = 1
            });
        else
            rule(Attachment, "WorldPosition", false, Attachment.WorldPosition, "AboutPivot", {
                Pivot = v.Pivot
            });
        end;
    end;

    for _, v in u76 do
        local Parent = v.Parent;
        local v106;

        if u56[Parent] == nil then
            v106 = false;
        else
            v106 = u56[Parent][".Size"] == true;
        end;

        if v106 then
            rule(v, "Scale", false, v.Scale, "MeshOnFlooredPart", {
                PartSize = Parent.Size
            });
        else
            rule(v, "Scale", false, v.Scale, "Scale", {
                Power = 1
            });
        end;
    end;

    local v107 = {};

    for _, v in p51.Native do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, 1, v);

        for _, v2 in Descendants do
            if not (v107[v2] or v2:IsA("LuaSourceContainer")) then
                v107[v2] = true;
                local v108;

                if u54 then
                    if EffectRegistry.Kind(v2) == nil then
                        v108 = isRigged(v2);
                    else
                        v108 = false;
                    end;
                else
                    v108 = u54;
                end;

                native(v2, false, false);

                if v2:IsA("Sound") then
                    if u54 then
                        rule(v2, "RollOffMinDistance", false, v2.RollOffMinDistance, "Scale", {
                            Power = 1
                        });
                        rule(v2, "RollOffMaxDistance", false, v2.RollOffMaxDistance, "Scale", {
                            Power = 1
                        });
                    else
                        rule(v2, "PlaybackSpeed", false, v2.PlaybackSpeed, "Scale", {
                            Power = -1
                        });
                        scaleAttribute(v2, "Speed_Start", -1);
                        scaleAttribute(v2, "Speed_End", -1);
                    end;
                end;

                local v109 = v2;

                for i, v3 in v2:GetAttributes() do
                    local v110 = typeof(v3);

                    if v110 == "number" or (v110 == "NumberRange" or (v110 == "NumberSequence" or (v110 == "Vector3" or v110 == "Vector2"))) then
                        if u54 then
                            if not v108 and isDistanceKey(i, v109) then
                                scaleAttribute(v109, i, 1);
                            end;
                        elseif isTimeKey(i) then
                            scaleAttribute(v109, i, 1);
                        elseif u45[i] then
                            scaleAttribute(v109, i, -1);
                        end;
                    end;
                end;
            end;
        end;
    end;

    if u54 then
        local v111 = {};
        local v112 = {};

        for _, v in p51.Native do
            local Descendants = v:GetDescendants();
            table.insert(Descendants, v);

            for _, v2 in Descendants do
                if v2:IsA("Beam") or v2:IsA("Trail") then
                    local Attachment0 = v2.Attachment0;
                    local Attachment1 = v2.Attachment1;

                    if Attachment0 and (Attachment1 and Attachment0 ~= Attachment1) then
                        v111[Attachment0] = v111[Attachment0] or {};
                        v111[Attachment1] = v111[Attachment1] or {};
                        v111[Attachment0][Attachment1] = true;
                        v111[Attachment1][Attachment0] = true;
                    end;
                end;
            end;
        end;

        for i in v111 do
            if not v112[i] then
                v112[i] = true;
                local v113 = { i };
                local v114 = 1;
                local v115 = Vector3.new(0, 0, 0);

                while v114 <= #v113 do
                    local v116 = v113[v114];
                    v115 = v115 + v116.WorldPosition;

                    for i2 in v111[v116] do
                        if not v112[i2] then
                            v112[i2] = true;
                            table.insert(v113, i2);
                        end;
                    end;

                    v114 = v114 + 1;
                end;

                local v117 = v115 / #v113;

                for _, v in v113 do
                    local v118;

                    if u56[v] == nil then
                        v118 = false;
                    else
                        v118 = u56[v][".Position"] == true;
                    end;

                    if not (v118 or p51.Rig and p51.Rig[v] or isRigged(v)) then
                        rule(v, "WorldPosition", false, v.WorldPosition, "AboutPivot", {
                            Pivot = v117
                        });
                    end;
                end;
            end;
        end;
    end;

    if u54 then
        local u119 = {};

        for _, v in u55 do
            if v.Key ~= "CFrame" and v.Key ~= "WorldPosition" then
                u119[v.Object] = u119[v.Object] or {};
                u119[v.Object][(v.Attribute and "@" or ".") .. v.Key] = true;
            end;
        end;

        local u120 = {};

        local function tween(p121) -- Line: 729
            -- upvalues: u120 (copy), EffectRegistry (ref), u119 (copy), Schema (ref), rule (copy)
            if u120[p121] or not p121:IsA("RayValue") then
                return;
            end;

            u120[p121] = true;
            local v122 = EffectRegistry.Kind(p121);

            if v122 ~= "Tween" and v122 ~= "Randomizer" then
                return;
            end;

            local v123 = p121:FindFirstChildOfClass("ObjectValue");

            if v123 then
                v123 = v123.Value;
            end;

            if not v123 then
                v123 = p121.Parent;

                while v123 and v123:IsA("Folder") do
                    v123 = v123.Parent;
                end;
            end;

            local v124 = p121:HasTag("AttributeTweener") or p121:HasTag("AttributeRandomizer");
            local v125;

            if v123 then
                v125 = u119[v123];
            else
                v125 = v123;
            end;

            if not (v125 and v125[(v124 and "@" or ".") .. p121.Name]) then
                return;
            end;

            local v126 = not v124;

            if v126 then
                if p121.Name == "Size" then
                    v126 = v123:IsA("BasePart");
                else
                    v126 = false;
                end;
            end;

            local v127 = v124 and Schema.IsEffect(v123) and p121.Name:match("^FX_(.+)$");

            for _, v in { "_START_VALUE", "_END_VALUE" } do
                local Attribute = p121:GetAttribute(v);
                local v128 = typeof(Attribute);

                if v126 and v128 == "Vector3" then
                    rule(p121, v, true, Attribute, "FlooredSize");
                elseif v128 == "number" or (v128 == "Vector2" or (v128 == "Vector3" or (v128 == "NumberRange" or v128 == "NumberSequence"))) then
                    if v127 and Schema.Defaults[v127] ~= nil then
                        if pcall(Schema.Validate, v127, Attribute) then
                            rule(p121, v, true, Attribute, "Owned", {
                                Power = 1,
                                OwnedKey = v127
                            });
                        end;
                    else
                        rule(p121, v, true, Attribute, "Scale", {
                            Power = 1
                        });
                    end;
                end;
            end;
        end;

        if not p51.Tweens then
            p51.Tweens = {};
            local v129 = {};
            local v130 = {};

            for _, v in p51.Roots do
                local v131 = v;

                while p51.Climb and (v131.Parent and (v131.Parent ~= game and (v131.Parent ~= workspace and v131.Parent.Parent ~= game))) do
                    v131 = v131.Parent;
                end;

                if not v129[v131] then
                    v129[v131] = true;
                    table.insert(v130, v131);
                end;
            end;

            for _, v in v130 do
                local Descendants = v:GetDescendants();
                table.insert(Descendants, v);

                for _, v2 in Descendants do
                    if v2:IsA("RayValue") then
                        table.insert(p51.Tweens, v2);
                    end;
                end;
            end;
        end;

        for _, v in p51.Tweens do
            if v.Parent then
                tween(v);
            end;
        end;
    end;

    u55.Operation = p52;

    return u55;
end;

local function ownedValue(p132, p133, p134) -- Line: 814
    -- upvalues: Schema (copy)
    local v135 = Schema.Limits[p132];

    if p134 and (v135 and type(p133) == "number") then
        p133 = math.clamp(p133, v135[1], v135[2]);
    end;

    return Schema.Validate(p132, p133);
end;

local function evaluateRule(p136, p137, p138) -- Line: 822
    -- upvalues: u1 (copy), ownedValue (copy)
    local Kind = p136.Kind;
    local Base = p136.Base;

    if Kind == "Scale" then
        return u1.ScaleValue(Base, p137 ^ p136.Power);
    end;

    if Kind == "Owned" then
        return ownedValue(p136.OwnedKey, u1.ScaleValue(Base, p137 ^ p136.Power), p138);
    end;

    if Kind == "PartSize" then
        local math_max_ret = math.max(Base.X * p137, 0.001);
        local math_max_ret2 = math.max(Base.Y * p137, 0.001);
        local math_max_ret3 = math.max(Base.Z * p137, 0.001);
        local Vector3_new_ret = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
        local v139 = math.max(Vector3_new_ret.X, Vector3_new_ret.Y, Vector3_new_ret.Z) <= 2048;
        assert(v139, "Too big (2048-stud limit)");

        return Vector3_new_ret;
    end;

    if Kind == "FlooredSize" then
        local math_max_ret = math.max(Base.X * p137, 0.001);
        local math_max_ret2 = math.max(Base.Y * p137, 0.001);
        local math_max_ret3 = math.max(Base.Z * p137, 0.001);

        return Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
    end;

    if Kind == "PartFrame" then
        return CFrame.new(p136.Pivot + (p136.Position - p136.Pivot) * p137) * p136.Rotation;
    end;

    if Kind == "AboutPivot" then
        return p136.Pivot + (Base - p136.Pivot) * p137;
    end;

    if Kind == "MeshOnFlooredPart" then
        local PartSize = p136.PartSize;
        local v140;

        if math.min(PartSize.X, PartSize.Y, PartSize.Z) * p137 >= 0.001 then
            v140 = nil;
        else
            local math_min_ret = math.min(1, PartSize.X * p137 / 0.001);
            local math_min_ret2 = math.min(1, PartSize.Y * p137 / 0.001);
            local math_min_ret3 = math.min(1, PartSize.Z * p137 / 0.001);
            v140 = Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
        end;

        if v140 then
            Base = Base * v140 or Base;
        end;

        return Base;
    end;

    error("Unknown rule " .. tostring(Kind));
end;

local function currentValue(p141) -- Line: 843
    if p141.Attribute then
        return p141.Object:GetAttribute(p141.Key);
    end;

    return p141.Object[p141.Key];
end;

local function write(p142, p143) -- Line: 850
    if p142.Attribute then
        p142.Object:SetAttribute(p142.Key, p143);

        return;
    end;

    p142.Object[p142.Key] = p143;
end;

function u1.Evaluate(u144, p145) -- Line: 858
    -- upvalues: evaluateRule (copy), write (copy)
    local v146;

    if typeof(p145) == "number" and (p145 == p145 and p145 >= 0.05) then
        v146 = p145 <= 20;
    else
        v146 = false;
    end;

    assert(v146, "Use 0.05–20");
    local v147 = u144.Operation == "Resize";
    local v148 = v147 and p145 and p145 or 1 / p145;
    local u149 = {};

    for i = 1, #u144 do
        u149[i] = evaluateRule(u144[i], v148, v147);
        local _ = i;
    end;

    return function() -- Line: 868
        -- upvalues: u144 (copy), u149 (copy), write (ref)
        local u150 = {};
        local success, result = pcall(function() -- Line: 870
            -- upvalues: u144 (ref), u149 (ref), u150 (copy)
            for i = 1, #u144 do
                local v151 = u144[i];
                local v152;

                if v151.Object.Parent then
                    local v153;

                    if v151.Attribute then
                        v153 = v151.Object:GetAttribute(v151.Key);
                    else
                        v153 = v151.Object[v151.Key];
                    end;

                    if v153 == u149[i] then
                        v152 = i;
                    else
                        u150[i] = v153;
                        local v154 = u149[i];

                        if v151.Attribute then
                            v151.Object:SetAttribute(v151.Key, v154);
                            v152 = i;
                        else
                            v151.Object[v151.Key] = v154;
                            v152 = i;
                        end;
                    end;
                else
                    v152 = i;
                end;
            end;
        end);

        if not success then
            for i, v in u150 do
                pcall(write, u144[i], v);
            end;

            error(result, 0);
        end;

        return #u144;
    end;
end;

function u1.Plan(p155, p156, p157) -- Line: 894
    -- upvalues: u1 (copy)
    local v158 = u1.Prepare(p155, p156);

    return u1.Evaluate(v158, p157), v158;
end;

return u1;