-- ModuleScript: Transforms
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Transforms

-- Decompiled with Potassium's decompiler.

local Schema = require(script.Parent.Runtime.Schema);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local Targets = require(script.Parent.Targets);
local EffectRegistry = require(script.Parent.EffectRegistry);
local Adornee = require(script.Parent.Runtime.Adornee);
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

local function isRig(p4) -- Line: 13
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

local function isShaped(p5) -- Line: 25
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

local function isRigged(p6) -- Line: 30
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

local function pivotOf(p8) -- Line: 45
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

function u1.Resolve(p10) -- Line: 60
    -- upvalues: Targets (copy), Schema (copy), ParticleRuntime (copy), EffectRegistry (copy), u3 (copy), pivotOf (copy), u2 (copy), isRigged (copy)
    local u11 = Targets.Resolve(p10);
    u11.Geometry = {};
    u11.Rig = {};
    local u12 = {};

    local function visit(p13, p14, p15) -- Line: 66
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

function u1.ScaleValue(p17, p18) -- Line: 95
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

local function scalable(p23) -- Line: 120
    local v24 = typeof(p23);

    if v24 == "string" then
        return tonumber(p23) ~= nil;
    end;

    return (v24 == "number" or (v24 == "Vector2" or (v24 == "Vector3" or v24 == "NumberRange"))) and true or v24 == "NumberSequence";
end;

local function flooredSize(p25, p26) -- Line: 128
    local math_max_ret = math.max(p25.X * p26, 0.001);
    local math_max_ret2 = math.max(p25.Y * p26, 0.001);
    local math_max_ret3 = math.max(p25.Z * p26, 0.001);

    return Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
end;

local function partSize(p27, p28) -- Line: 132
    local math_max_ret = math.max(p27.X * p28, 0.001);
    local math_max_ret2 = math.max(p27.Y * p28, 0.001);
    local math_max_ret3 = math.max(p27.Z * p28, 0.001);
    local Vector3_new_ret = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
    local v29 = math.max(Vector3_new_ret.X, Vector3_new_ret.Y, Vector3_new_ret.Z) <= 2048;
    assert(v29, "Too big (2048-stud limit)");

    return Vector3_new_ret;
end;

local function floorRatio(p30, p31) -- Line: 138
    if math.min(p30.X, p30.Y, p30.Z) * p31 >= 0.001 then
        return nil;
    end;

    local math_min_ret = math.min(1, p30.X * p31 / 0.001);
    local math_min_ret2 = math.min(1, p30.Y * p31 / 0.001);
    local math_min_ret3 = math.min(1, p30.Z * p31 / 0.001);

    return Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
end;

function u1.Capture(p32, u33) -- Line: 146
    local u34 = {};
    local u35 = {};

    local function capture(u36) -- Line: 149
        -- upvalues: u35 (copy), u34 (copy), capture (copy)
        if u35[u36] or u36:IsA("LuaSourceContainer") then
            return;
        end;

        u35[u36] = true;
        local u37 = {};

        local function keep(p38) -- Line: 155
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
        Restore = function() -- Line: 202, Name: restore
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
    Volume = true,
    Length_Start = true,
    Length_End = true,
    Thickness_Start = true,
    Thickness_End = true,
    Sway = true,
    DebrisSize = true,
    RiseOffset = true,
    Height = true,
    StartHeight = true,
    BlastSpeed = true,
    BlastGravity = true,
    RandomLengthMin = true,
    RandomLengthMax = true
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
    RotSpeed = true,
    SwaySpeed = true,
    OrbitSpeed = true,
    SpinSpeed = true,
    BlastSpeed = true
};
local u46 = {
    BlastGravity = true
};
local u47 = {
    BreakVelocity = true,
    Spin = true
};
local u48 = {
    BreakVelocity = true,
    Gravity = true,
    MinRadius = true,
    MaxRadius = true
};
local u49 = {
    Lifetime = true,
    FadeInTime = true,
    FadeOutTime = true,
    SustainTime = true,
    Airtime = true,
    DisappearTime = true,
    ColorCycle = true
};

local function isTimeKey(p50) -- Line: 339
    -- upvalues: u49 (copy)
    return (u49[p50] == true or (p50:match("Duration$") ~= nil or (p50:match("Delay$") ~= nil or p50:match("Lifetime$") ~= nil))) and true or p50:match("Interval$") ~= nil;
end;

local function isDistanceKey(p51, p52) -- Line: 347
    -- upvalues: u44 (copy), u48 (copy)
    if u44[p51] or (p51 == "RollOff_Start" or p51 == "RollOff_End") then
        return true;
    end;

    if p51:match("^Width[01]_Start$") or (p51:match("^Width[01]_End$") or (p51:match("^CurveSize[01]_Start$") or p51:match("^CurveSize[01]_End$"))) then
        return true;
    end;

    if (p51 == "Size_Start" or p51 == "Size_End") and p52:HasTag("RisingOrbs") then
        return true;
    end;

    if u48[p51] and p52:HasTag("RockBurst") then
        return true;
    end;

    local v53 = p52:IsA("Beam") and ((p51 == "Width0" or (p51 == "Width1" or p51 == "StartWidth0")) and true or p51 == "StartWidth1");

    return v53;
end;

function u1.Prepare(p54, p55) -- Line: 368
    -- upvalues: Schema (copy), ParticleRuntime (copy), u43 (copy), EffectRegistry (copy), isRigged (copy), isTimeKey (copy), u45 (copy), u47 (copy), u46 (copy), isDistanceKey (copy), Adornee (copy)
    assert(p55 == "Resize" and true or p55 == "Retime", "Choose Resize or Retime");
    local v56;

    if p54.Count > 0 then
        v56 = true;
    elseif p55 == "Resize" then
        v56 = #(p54.Geometry or {}) > 0;
    else
        v56 = false;
    end;

    assert(v56, "Select effects or parts first");
    local u57 = p55 == "Resize";
    local u58 = {};
    local u59 = {};

    local function rule(p60, p61, p62, p63, p64, p65) -- Line: 374
        -- upvalues: u59 (copy), u58 (copy)
        local v66 = (p62 and "@" or ".") .. p61;
        u59[p60] = u59[p60] or {};

        if u59[p60][v66] then
            return;
        end;

        u59[p60][v66] = true;
        local v67 = {
            Power = 1,
            Object = p60,
            Key = p61,
            Attribute = p62,
            Base = p63,
            Kind = p64 or "Scale"
        };

        for i, v in p65 or {} do
            v67[i] = v;
        end;

        table.insert(u58, v67);
    end;

    local function scaleAttribute(p68, p69, p70) -- Line: 387
        -- upvalues: rule (copy)
        local Attribute = p68:GetAttribute(p69);

        if Attribute ~= nil then
            local v71 = typeof(Attribute);
            local v72;

            if v71 == "string" then
                v72 = tonumber(Attribute) ~= nil;
            else
                v72 = (v71 == "number" or (v71 == "Vector2" or (v71 == "Vector3" or v71 == "NumberRange"))) and true or v71 == "NumberSequence";
            end;

            if v72 then
                rule(p68, p69, true, Attribute, "Scale", {
                    Power = p70
                });
            end;
        end;
    end;

    local function scaleProperty(p73, p74, p75) -- Line: 393
        -- upvalues: rule (copy)
        rule(p73, p74, false, p73[p74], "Scale", {
            Power = p75
        });
    end;

    local function native(p76, p77, p78) -- Line: 397
        -- upvalues: u57 (copy), scaleAttribute (copy), rule (copy)
        if u57 then
            if not p77 then
                if p76:IsA("ParticleEmitter") then
                    for _, v in { "Size", "Speed", "Acceleration" } do
                        rule(p76, v, false, p76[v], "Scale", {
                            Power = 1
                        });
                    end;

                    return;
                end;

                if p76:IsA("Beam") then
                    for _, v in { "Width0", "Width1", "CurveSize0", "CurveSize1" } do
                        rule(p76, v, false, p76[v], "Scale", {
                            Power = 1
                        });
                    end;

                    return;
                end;

                if p76:IsA("Light") then
                    rule(p76, "Range", false, p76.Range, "Scale", {
                        Power = 1
                    });
                end;
            end;
        else
            if not p78 then
                scaleAttribute(p76, "EmitDelay", 1);
                scaleAttribute(p76, "EmitDuration", 1);
            end;

            scaleAttribute(p76, "TimeScale_Duration", 1);

            if p76:IsA("ParticleEmitter") then
                rule(p76, "Lifetime", false, p76.Lifetime, "Scale", {
                    Power = 1
                });

                for _, v in { "Speed", "RotSpeed", "Drag", "Rate" } do
                    rule(p76, v, false, p76[v], "Scale", {
                        Power = -1
                    });
                end;

                rule(p76, "Acceleration", false, p76.Acceleration, "Scale", {
                    Power = -2
                });

                return;
            end;

            if p76:IsA("Trail") then
                rule(p76, "Lifetime", false, p76.Lifetime, "Scale", {
                    Power = 1
                });

                return;
            end;

            if p76:IsA("Beam") then
                rule(p76, "TextureSpeed", false, p76.TextureSpeed, "Scale", {
                    Power = -1
                });
            end;
        end;
    end;

    local u79 = {};
    local u80 = {};
    local u81 = {};

    local function shape(p82, p83, p84) -- Line: 432
        -- upvalues: rule (copy), u80 (copy), u79 (copy)
        if p82:IsA("BasePart") then
            rule(p82, "Size", false, p82.Size, "PartSize");
            rule(p82, "CFrame", false, p82.CFrame, "PartFrame", {
                Pivot = p83,
                Position = p82.Position,
                Rotation = p82.CFrame.Rotation
            });

            return;
        end;

        if p82:IsA("Attachment") then
            table.insert(u80, {
                Attachment = p82,
                Pivot = p83
            });

            return;
        end;

        if p82:IsA("SpecialMesh") then
            if p84 or p82.MeshType == Enum.MeshType.FileMesh then
                rule(p82, "Scale", false, p82.Scale, "Scale", {
                    Power = 1
                });
            else
                table.insert(u79, p82);
            end;

            rule(p82, "Offset", false, p82.Offset, "Scale", {
                Power = 1
            });
        end;
    end;

    local function geometry(p85, p86, p87) -- Line: 454
        -- upvalues: u81 (copy), shape (copy)
        local Descendants = p85:GetDescendants();
        table.insert(Descendants, p85);

        for _, v in Descendants do
            if not u81[v] then
                u81[v] = true;
                shape(v, p86, p87);
            end;
        end;
    end;

    if u57 then
        for _, v in p54.Geometry or {} do
            shape(v.Object, v.Pivot);
        end;
    end;

    for _, v in p54.Owned do
        local v88 = Schema.Read(v);
        local Attribute = v:GetAttribute("FXKind");
        local v89 = {};

        if u57 then
            if Attribute == "Part" or Attribute == "Particle" then
                v89.Speed = 1;
                v89.Gravity = 1;
            end;

            if Attribute == "Beam" or Attribute == "Lightning" then
                v89.Width = 1;
            end;

            if Attribute == "Lightning" then
                v89.Jaggedness = 1;
            end;

            if Attribute == "Light" then
                v89.Range = 1;
            end;

            if Attribute == "Particle" then
                v89.Scale = 1;
            end;

            local Origin = v:FindFirstChild("Origin");
            geometry(v, Origin and Origin.Position or v:GetPivot().Position, true);
        else
            v89.Lifetime = 1;
            v89.Delay = 1;
            v89.Duration = 1;
            v89.Rate = -1;

            if Attribute == "Part" or Attribute == "Particle" then
                v89.Speed = -1;
                v89.Gravity = -2;
            end;

            if Attribute == "Part" then
                v89.Spin = -1;
            end;

            if Attribute == "Lightning" then
                v89.Flicker = -1;
            end;
        end;

        local v90 = v;

        for i, v2 in v89 do
            rule(v90, "FX_" .. i, true, v88[i], "Owned", {
                Power = v2,
                OwnedKey = i
            });
        end;
    end;

    local v91 = {};

    for _, v in p54.Particles or {} do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, 1, v);

        if u57 and v:IsA("BasePart") then
            geometry(v, v.Position, true);
        end;

        local v92 = v;

        for _, v2 in Descendants do
            if not v91[v2] then
                v91[v2] = true;

                if ParticleRuntime.IsEmitter(v2) then
                    local u93 = ParticleRuntime.Read(v2);

                    local function setting(p94, p95, p96) -- Line: 524
                        -- upvalues: u93 (copy), ParticleRuntime (ref), v2 (copy), rule (copy)
                        local v97 = u93[p94];

                        if v97 == nil then
                            v97 = p96;
                        end;

                        if v97 == nil then
                            return;
                        end;

                        local v98 = ParticleRuntime.Binding(v2, p94);

                        if v98 then
                            rule(v98.Object, v98.Attribute or v98.Property, v98.Attribute ~= nil, v97, "Scale", {
                                Power = p95
                            });
                        end;
                    end;

                    if u57 then
                        local v99 = v2;

                        for i in u43 do
                            setting(i, 1);
                        end;

                        if v99:GetAttribute("IsLightning") then
                            local v100;

                            if u93.TargetMode == "Seek" or u93.Raycast == true then
                                v100 = v99:GetAttribute("HitCircleEnabled") ~= false;
                            else
                                v100 = false;
                            end;

                            for i, v3 in {
                                HitCircleHeight = 0.05,
                                HitCircleWidth = NumberRange.new(3, 4)
                            } do
                                local Attribute = v99:GetAttribute(i);

                                if Attribute == nil then
                                    if v100 then
                                        Attribute = v3;
                                    end;
                                end;

                                if Attribute ~= nil then
                                    rule(v99, i, true, Attribute, "Scale", {
                                        Power = 1
                                    });
                                end;
                            end;

                            if u93.ShapeMode ~= "Strike" and (u93.MinRadius ~= nil or u93.MaxRadius ~= nil) then
                                setting("MinRadius", 1, 0);
                                setting("MaxRadius", 1, 2.4);
                            end;
                        end;

                        local v101 = v99:GetAttribute("IsRocks") and ParticleRuntime.Binding(v99, "ChunkScale");

                        if v101 and v101.Attribute then
                            rule(v101.Object, v101.Attribute, true, u93.ChunkScale or 1, "Scale", {
                                Power = 1
                            });
                        end;
                    else
                        local v102;

                        if u93.Legacy then
                            setting("Lifetime", 1);
                            setting("PartLife", 1);
                            setting("Speed", -1);
                            setting("TextureSpeed", -1);
                            setting("Acceleration", -1);

                            if u93.GraphBlender then
                                v102 = v2;

                                for _, descendant in u93.GraphBlender:GetDescendants() do
                                    if descendant.Name == "DurationOfBlend" and descendant:IsA("NumberValue") then
                                        rule(descendant, "Value", false, descendant.Value, "Scale", {
                                            Power = 1
                                        });
                                    end;
                                end;
                            else
                                v102 = v2;
                            end;
                        else
                            setting("Timescale", -1, 1);
                            v102 = v2;
                        end;

                        setting("Rate", -1);
                        scaleAttribute(v102, "EmitDelay", 1);
                        scaleAttribute(v102, "EmitDuration", 1);
                    end;
                else
                    local Parent = v2.Parent;
                    local v103 = v2;
                    local v104 = false;

                    while Parent and (Parent ~= v92 and Parent.Name ~= "RenderTemplate") do
                        if Parent.Name == "Factors" or (Parent.Name == "BakedFactors" or (Parent.Name == "VFXGodSettings" or Parent.Name == "PartIcleProperties")) then
                            v104 = true;
                            break;
                        end;

                        Parent = Parent.Parent;
                    end;

                    if not v104 then
                        local Parent2 = v103.Parent;

                        while Parent2 and (Parent2 ~= v92 and not ParticleRuntime.IsEmitter(Parent2)) do
                            Parent2 = Parent2.Parent;
                        end;

                        local v105 = Parent2 and ParticleRuntime.IsEmitter(Parent2) and not ParticleRuntime.Read(Parent2).Legacy;
                        native(v103, false, v105);
                    end;
                end;
            end;
        end;
    end;

    local function sized(p106) -- Line: 620
        -- upvalues: u59 (copy)
        local v107;

        if u59[p106] == nil then
            v107 = false;
        else
            v107 = u59[p106][".Size"] == true;
        end;

        return v107;
    end;

    for _, v in u80 do
        local Attachment = v.Attachment;
        local Parent = Attachment.Parent;
        local v108;

        if u59[Parent] == nil then
            v108 = false;
        else
            v108 = u59[Parent][".Size"] == true;
        end;

        if v108 then
            rule(Attachment, "Position", false, Attachment.Position, "Scale", {
                Power = 1
            });
        else
            rule(Attachment, "WorldPosition", false, Attachment.WorldPosition, "AboutPivot", {
                Pivot = v.Pivot
            });
        end;
    end;

    for _, v in u79 do
        local Parent = v.Parent;
        local v109;

        if u59[Parent] == nil then
            v109 = false;
        else
            v109 = u59[Parent][".Size"] == true;
        end;

        if v109 then
            rule(v, "Scale", false, v.Scale, "MeshOnFlooredPart", {
                PartSize = Parent.Size
            });
        else
            rule(v, "Scale", false, v.Scale, "Scale", {
                Power = 1
            });
        end;
    end;

    local v110 = {};

    for _, v in p54.Native do
        local Descendants = v:GetDescendants();
        table.insert(Descendants, 1, v);

        for _, v2 in Descendants do
            if not (v110[v2] or v2:IsA("LuaSourceContainer")) then
                v110[v2] = true;
                local v111;

                if u57 then
                    if EffectRegistry.Kind(v2) == nil then
                        v111 = isRigged(v2);
                    else
                        v111 = false;
                    end;
                else
                    v111 = u57;
                end;

                native(v2, false, false);

                if v2:IsA("Sound") then
                    if u57 then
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

                local v112 = v2;

                for i, v3 in v2:GetAttributes() do
                    local v113 = typeof(v3);

                    if v113 == "number" or (v113 == "NumberRange" or (v113 == "NumberSequence" or (v113 == "Vector3" or v113 == "Vector2"))) then
                        if u57 then
                            if not v111 and isDistanceKey(i, v112) then
                                scaleAttribute(v112, i, 1);
                            end;
                        elseif isTimeKey(i) then
                            scaleAttribute(v112, i, 1);
                        elseif u45[i] or u47[i] and v112:HasTag("RockBurst") then
                            scaleAttribute(v112, i, -1);
                        elseif u46[i] or i == "Gravity" and v112:HasTag("RockBurst") then
                            scaleAttribute(v112, i, -2);
                        end;
                    end;
                end;
            end;
        end;
    end;

    if u57 then
        local v114 = {};
        local v115 = {};

        for _, v in p54.Native do
            local Descendants = v:GetDescendants();
            table.insert(Descendants, v);

            for _, v2 in Descendants do
                if v2:IsA("Beam") or v2:IsA("Trail") then
                    local Attachment0 = v2.Attachment0;
                    local Attachment1 = v2.Attachment1;

                    if Attachment0 and (Attachment1 and Attachment0 ~= Attachment1) then
                        v114[Attachment0] = v114[Attachment0] or {};
                        v114[Attachment1] = v114[Attachment1] or {};
                        v114[Attachment0][Attachment1] = true;
                        v114[Attachment1][Attachment0] = true;
                    end;
                end;
            end;
        end;

        for i in v114 do
            if not v115[i] then
                v115[i] = true;
                local v116 = { i };
                local v117 = 1;
                local v118 = Vector3.new(0, 0, 0);

                while v117 <= #v116 do
                    local v119 = v116[v117];
                    v118 = v118 + v119.WorldPosition;

                    for i2 in v114[v119] do
                        if not v115[i2] then
                            v115[i2] = true;
                            table.insert(v116, i2);
                        end;
                    end;

                    v117 = v117 + 1;
                end;

                local v120 = v118 / #v116;

                for _, v in v116 do
                    local v121;

                    if u59[v] == nil then
                        v121 = false;
                    else
                        v121 = u59[v][".Position"] == true;
                    end;

                    if not (v121 or p54.Rig and p54.Rig[v] or isRigged(v)) then
                        rule(v, "WorldPosition", false, v.WorldPosition, "AboutPivot", {
                            Pivot = v120
                        });
                    end;
                end;
            end;
        end;
    end;

    if u57 then
        local u122 = {};

        for _, v in u58 do
            if v.Key ~= "CFrame" and v.Key ~= "WorldPosition" then
                u122[v.Object] = u122[v.Object] or {};
                u122[v.Object][(v.Attribute and "@" or ".") .. v.Key] = true;
            end;
        end;

        local u123 = {};

        local function tween(p124) -- Line: 738
            -- upvalues: u123 (copy), EffectRegistry (ref), Adornee (ref), u122 (copy), Schema (ref), rule (copy)
            if u123[p124] or not p124:IsA("RayValue") then
                return;
            end;

            u123[p124] = true;
            local v125 = EffectRegistry.Kind(p124);

            if v125 ~= "Tween" and v125 ~= "Randomizer" then
                return;
            end;

            local v126 = Adornee.Target(p124);
            local v127 = p124:HasTag("AttributeTweener") or p124:HasTag("AttributeRandomizer");
            local v128;

            if v126 then
                v128 = u122[v126];
            else
                v128 = v126;
            end;

            if not (v128 and v128[(v127 and "@" or ".") .. p124.Name]) then
                return;
            end;

            local v129 = not v127;

            if v129 then
                if p124.Name == "Size" then
                    v129 = v126:IsA("BasePart");
                else
                    v129 = false;
                end;
            end;

            local v130 = v127 and Schema.IsEffect(v126) and p124.Name:match("^FX_(.+)$");

            for _, v in { "_START_VALUE", "_END_VALUE" } do
                local Attribute = p124:GetAttribute(v);
                local v131 = typeof(Attribute);

                if v129 and v131 == "Vector3" then
                    rule(p124, v, true, Attribute, "FlooredSize");
                elseif v131 == "number" or (v131 == "Vector2" or (v131 == "Vector3" or (v131 == "NumberRange" or v131 == "NumberSequence"))) then
                    if v130 and Schema.Defaults[v130] ~= nil then
                        if pcall(Schema.Validate, v130, Attribute) then
                            rule(p124, v, true, Attribute, "Owned", {
                                Power = 1,
                                OwnedKey = v130
                            });
                        end;
                    else
                        rule(p124, v, true, Attribute, "Scale", {
                            Power = 1
                        });
                    end;
                end;
            end;
        end;

        if not p54.Tweens then
            p54.Tweens = {};
            local v132 = {};
            local v133 = {};

            for _, v in p54.Roots do
                local v134 = v;

                while p54.Climb and (v134.Parent and (v134.Parent ~= game and (v134.Parent ~= workspace and v134.Parent.Parent ~= game))) do
                    v134 = v134.Parent;
                end;

                if not v132[v134] then
                    v132[v134] = true;
                    table.insert(v133, v134);
                end;
            end;

            for _, v in v133 do
                local Descendants = v:GetDescendants();
                table.insert(Descendants, v);

                for _, v2 in Descendants do
                    if v2:IsA("RayValue") then
                        table.insert(p54.Tweens, v2);
                    end;
                end;
            end;
        end;

        for _, v in p54.Tweens do
            if v.Parent then
                tween(v);
            end;
        end;
    end;

    u58.Operation = p55;

    return u58;
end;

local function ownedValue(p135, p136, p137) -- Line: 812
    -- upvalues: Schema (copy)
    local v138 = Schema.Limits[p135];

    if p137 and (v138 and type(p136) == "number") then
        p136 = math.clamp(p136, v138[1], v138[2]);
    end;

    return Schema.Validate(p135, p136);
end;

local function evaluateRule(p139, p140, p141) -- Line: 820
    -- upvalues: u1 (copy), ownedValue (copy)
    local Kind = p139.Kind;
    local Base = p139.Base;

    if Kind == "Scale" then
        return u1.ScaleValue(Base, p140 ^ p139.Power);
    end;

    if Kind == "Owned" then
        return ownedValue(p139.OwnedKey, u1.ScaleValue(Base, p140 ^ p139.Power), p141);
    end;

    if Kind == "PartSize" then
        local math_max_ret = math.max(Base.X * p140, 0.001);
        local math_max_ret2 = math.max(Base.Y * p140, 0.001);
        local math_max_ret3 = math.max(Base.Z * p140, 0.001);
        local Vector3_new_ret = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
        local v142 = math.max(Vector3_new_ret.X, Vector3_new_ret.Y, Vector3_new_ret.Z) <= 2048;
        assert(v142, "Too big (2048-stud limit)");

        return Vector3_new_ret;
    end;

    if Kind == "FlooredSize" then
        local math_max_ret = math.max(Base.X * p140, 0.001);
        local math_max_ret2 = math.max(Base.Y * p140, 0.001);
        local math_max_ret3 = math.max(Base.Z * p140, 0.001);

        return Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
    end;

    if Kind == "PartFrame" then
        return CFrame.new(p139.Pivot + (p139.Position - p139.Pivot) * p140) * p139.Rotation;
    end;

    if Kind == "AboutPivot" then
        return p139.Pivot + (Base - p139.Pivot) * p140;
    end;

    if Kind == "MeshOnFlooredPart" then
        local PartSize = p139.PartSize;
        local v143;

        if math.min(PartSize.X, PartSize.Y, PartSize.Z) * p140 >= 0.001 then
            v143 = nil;
        else
            local math_min_ret = math.min(1, PartSize.X * p140 / 0.001);
            local math_min_ret2 = math.min(1, PartSize.Y * p140 / 0.001);
            local math_min_ret3 = math.min(1, PartSize.Z * p140 / 0.001);
            v143 = Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
        end;

        if v143 then
            Base = Base * v143 or Base;
        end;

        return Base;
    end;

    error("Unknown rule " .. tostring(Kind));
end;

local function currentValue(p144) -- Line: 841
    if p144.Attribute then
        return p144.Object:GetAttribute(p144.Key);
    end;

    return p144.Object[p144.Key];
end;

local function write(p145, p146) -- Line: 848
    if p145.Attribute then
        p145.Object:SetAttribute(p145.Key, p146);

        return;
    end;

    p145.Object[p145.Key] = p146;
end;

function u1.Evaluate(u147, p148) -- Line: 856
    -- upvalues: evaluateRule (copy), write (copy)
    local v149;

    if typeof(p148) == "number" and (p148 == p148 and p148 >= 0.05) then
        v149 = p148 <= 20;
    else
        v149 = false;
    end;

    assert(v149, "Use 0.05–20");
    local v150 = u147.Operation == "Resize";
    local v151 = v150 and p148 and p148 or 1 / p148;
    local u152 = {};

    for i = 1, #u147 do
        u152[i] = evaluateRule(u147[i], v151, v150);
        local _ = i;
    end;

    return function() -- Line: 864
        -- upvalues: u147 (copy), u152 (copy), write (ref)
        local u153 = {};
        local success, result = pcall(function() -- Line: 866
            -- upvalues: u147 (ref), u152 (ref), u153 (copy)
            for i = 1, #u147 do
                local v154 = u147[i];
                local v155;

                if v154.Object.Parent then
                    local v156;

                    if v154.Attribute then
                        v156 = v154.Object:GetAttribute(v154.Key);
                    else
                        v156 = v154.Object[v154.Key];
                    end;

                    if v156 == u152[i] then
                        v155 = i;
                    else
                        u153[i] = v156;
                        local v157 = u152[i];

                        if v154.Attribute then
                            v154.Object:SetAttribute(v154.Key, v157);
                            v155 = i;
                        else
                            v154.Object[v154.Key] = v157;
                            v155 = i;
                        end;
                    end;
                else
                    v155 = i;
                end;
            end;
        end);

        if not success then
            for i, v in u153 do
                pcall(write, u147[i], v);
            end;

            error(result, 0);
        end;

        return #u147;
    end;
end;

function u1.Plan(p158, p159, p160) -- Line: 889
    -- upvalues: u1 (copy)
    local v161 = u1.Prepare(p158, p159);

    return u1.Evaluate(v161, p160), v161;
end;

return u1;