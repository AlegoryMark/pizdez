-- ModuleScript: BezierUtils
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Beziers/BezierUtils

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local ParticleScheduler = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("ParticleScheduler"));
local Shared = require(script.Parent.Parent:WaitForChild("Shared"));
local TimeUtils = Shared.TimeUtils;
local MoveBatch = Shared.MoveBatch;
local InstanceUtils = Shared.InstanceUtils;
local MathUtils = Shared.MathUtils;
local Random = MathUtils.Random;
local BoatTween = script.Parent.Parent.Tweens.BoatTween;
local TweenFunctions = require(BoatTween:WaitForChild("TweenFunctions"));
local Bezier = require(BoatTween:WaitForChild("Bezier"));
local Thrown = workspace:WaitForChild("Thrown");
local u1 = {};
local u2 = {
    Destroy = function() -- Line: 73, Name: Destroy
    end,

    IsAlive = function() -- Line: 74, Name: IsAlive
        return false;
    end,

    GetParts = function() -- Line: 75, Name: GetParts
        return {};
    end
};
u1.DeadHandle = u2;
u1.ResolveCFrame = InstanceUtils.ResolveCFrame;
u1.ResolvePosition = InstanceUtils.ResolvePosition;

function u1.ResolveDirection(p3: any, p4, p5: vector?) -- Line: 83
    -- upvalues: MathUtils (copy)
    if typeof(p3) == "Vector3" then
        if p3.Magnitude > 0.0001 then
            return p3.Unit;
        end;

        return p4.LookVector;
    end;

    if type(p3) == "string" then
        local string_lower_ret = string.lower(p3);

        if string_lower_ret == "forward" or string_lower_ret == "look" then
            return p4.LookVector;
        end;

        if string_lower_ret == "backward" or string_lower_ret == "back" then
            return -p4.LookVector;
        end;

        if string_lower_ret == "up" then
            return Vector3.new(0, 1, 0);
        end;

        if string_lower_ret == "down" then
            return Vector3.new(-0, -1, -0);
        end;

        if string_lower_ret == "left" then
            return -p4.RightVector;
        end;

        if string_lower_ret == "right" then
            return p4.RightVector;
        end;

        if string_lower_ret == "random" then
            return MathUtils.RandomUnit();
        end;

        if (string_lower_ret == "target" or string_lower_ret == "mouse") and p5 then
            local v6 = p5 - p4.Position;

            if v6.Magnitude > 0.0001 then
                return v6.Unit;
            end;

            return p4.LookVector;
        end;
    end;

    return p4.LookVector;
end;

local u7 = {};

for _, v in Enum.EasingStyle:GetEnumItems() do
    u7[v.Name] = v;
end;

local u8 = {};

for _, v in Enum.EasingDirection:GetEnumItems() do
    u8[v.Name] = v;
end;

function u1.ResolveEase(p9: any, p10: string?) -- Line: 109
    -- upvalues: Bezier (copy), u7 (copy), u8 (copy), TweenService (copy), TweenFunctions (copy)
    local v11 = type(p10) ~= "string" and "Out" or p10;

    if type(p9) == "table" and type(p9[1]) == "number" then
        local success, result = pcall(Bezier, p9[1], p9[2], p9[3], p9[4]);

        if success then
            return result;
        end;
    elseif type(p9) == "string" then
        local u12 = u7[p9];
        local u13 = u8[v11];

        if u12 and u13 then
            return function(p14) -- Line: 118
                -- upvalues: TweenService (ref), u12 (copy), u13 (copy)
                return TweenService:GetValue(p14, u12, u13);
            end;
        end;

        local v15 = rawget(TweenFunctions, v11 .. p9) or rawget(TweenFunctions, p9);

        if v15 then
            return v15;
        end;
    end;

    local u16 = u8[v11] or Enum.EasingDirection.Out;

    return function(p17) -- Line: 124
        -- upvalues: TweenService (ref), u16 (copy)
        return TweenService:GetValue(p17, Enum.EasingStyle.Quad, u16);
    end;
end;

function u1.ResolveBasis(p18: table, p19, p20: vector?) -- Line: 127
    -- upvalues: u1 (copy)
    if p18.Direction == nil then
        return p19;
    end;

    local v21 = u1.ResolveDirection(p18.Direction, p19, p20);
    local LookVector = p19.LookVector;
    local v22 = LookVector:Dot(v21);

    if math.abs(v22) > 0.999 then
        LookVector = p19.UpVector;
    end;

    local v23 = LookVector - v21 * LookVector:Dot(v21);

    if v23.Magnitude < 0.0001 then
        return p19;
    end;

    return CFrame.fromMatrix(p19.Position, v23.Unit:Cross(v21), v21);
end;

function u1.Tracker(p24: table, p25, p26) -- Line: 138
    -- upvalues: InstanceUtils (copy)
    if p24.LockToPart ~= true or typeof(p24.Origin) ~= "Instance" then
        return nil;
    end;

    local Origin = p24.Origin;
    local u27 = p25:ToObjectSpace(p26);

    return function() -- Line: 142
        -- upvalues: InstanceUtils (ref), Origin (copy), u27 (copy)
        return InstanceUtils.ResolveCFrame(Origin) * u27;
    end;
end;

function u1.Quadratic(u28: vector, u29: vector, u30: vector) -- Line: 147
    return function(p31) -- Line: 148
        -- upvalues: u28 (copy), u29 (copy), u30 (copy)
        local v32 = 1 - p31;

        return v32 * v32 * u28 + 2 * v32 * p31 * u29 + p31 * p31 * u30;
    end;
end;

function u1.Cubic(u33: vector, u34: vector, u35: vector, u36: vector) -- Line: 154
    return function(p37) -- Line: 155
        -- upvalues: u33 (copy), u34 (copy), u35 (copy), u36 (copy)
        local v38 = 1 - p37;

        return v38 * v38 * v38 * u33 + 3 * v38 * v38 * p37 * u34 + 3 * v38 * p37 * p37 * u35 + p37 * p37 * p37 * u36;
    end;
end;

function u1.ArcPath(p39: vector, p40: vector, p41: number, p42: number, p43: vector?) -- Line: 161
    -- upvalues: MathUtils (copy), u1 (copy)
    local v44 = p43 or Vector3.new(0, 1, 0);
    local v45 = p40 - p39;
    local v46 = v45 - v44 * v45:Dot(v44);
    local v47;

    if v46.Magnitude > 0.0001 then
        v47 = v46.Unit:Cross(v44);
    else
        v47 = MathUtils.GetPerpendiculars(v44);
    end;

    return u1.Quadratic(p39, (p39 + p40) * 0.5 + v44 * p41 + v47 * p42, p40);
end;

function u1.SpiralPath(u48: vector, u49: number, u50: number, u51: number, u52: number, p53: number, u54: number, p55) -- Line: 171
    local u56 = 6.283185307179586 * p53;
    local u57 = not p55 and Vector3.new(1, 0, 0) or p55.RightVector;
    local u58 = not p55 and Vector3.new(0, 1, 0) or p55.UpVector;
    local u59 = not p55 and Vector3.new(0, 0, 1) or -p55.LookVector;

    return function(p60) -- Line: 176
        -- upvalues: u54 (copy), u56 (copy), u49 (copy), u50 (copy), u51 (copy), u52 (copy), u48 (copy), u57 (copy), u58 (copy), u59 (copy)
        local v61 = u54 + u56 * p60;
        local v62 = u49 + (u50 - u49) * p60;

        return u48 + u57 * (math.cos(v61) * v62) + u58 * (u51 + (u52 - u51) * p60) + u59 * (math.sin(v61) * v62);
    end;
end;

function u1.RandomConeDir(p63: vector, p64: number) -- Line: 184
    -- upvalues: Random (copy), MathUtils (copy)
    if p64 <= 0 then
        return p63;
    end;

    local math_rad_ret = math.rad(p64);
    local v65 = Random:NextNumber(math.cos(math_rad_ret), 1);
    local v66 = Random:NextNumber(0, 6.283185307179586);
    local math_max_ret = math.max(0, 1 - v65 * v65);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local Perpendiculars, v67 = MathUtils.GetPerpendiculars(p63.Unit);

    return (Perpendiculars * (math_sqrt_ret * math.cos(v66)) + v67 * (math_sqrt_ret * math.sin(v66)) + p63.Unit * v65).Unit;
end;

local function MakeRenderOnly(p68: userdata) -- Line: 195
    p68.Anchored = true;
    p68.CanCollide = false;
    p68.CanQuery = false;
    p68.CanTouch = false;
    p68.CastShadow = false;
    p68.Massless = true;
    p68.EnableFluidForces = false;
end;

local u69 = nil;
local u70 = {};

function u1.ClonePart(p71: userdata, p72: boolean?) -- Line: 208
    -- upvalues: u69 (ref), u70 (copy), Thrown (copy)
    if not (p72 and (p71:IsA("Part") and (p71.Transparency == 1 and #p71:QueryDescendants("BasePart") == 0))) then
        local v73 = p71:Clone();

        if v73:IsA("BasePart") then
            v73.Anchored = true;
            v73.CanCollide = false;
            v73.CanQuery = false;
            v73.CanTouch = false;
            v73.CastShadow = false;
            v73.Massless = true;
            v73.EnableFluidForces = false;
        end;

        for _, v in v73:QueryDescendants("BasePart") do
            v.Anchored = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;
            v.CastShadow = false;
            v.Massless = true;
            v.EnableFluidForces = false;
        end;

        v73.Parent = Thrown;

        return v73;
    end;

    u69 = u69 or require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers").PartCache).newIsolated(0, require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Caches")).Parts, "BezierCarriers");
    local Part = u69:GetPart();
    Part.Size = p71.Size;
    Part.Transparency = 1;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.EnableFluidForces = false;
    Part:ClearAllChildren();
    local v74 = p71:Clone();

    for _, child in v74:GetChildren() do
        child.Parent = Part;
    end;

    v74:Destroy();
    u70[Part] = true;

    return Part;
end;

function u1.Num(p75: any, p76: number) -- Line: 235
    -- upvalues: Random (copy)
    if type(p75) == "number" then
        return p75;
    end;

    if typeof(p75) == "NumberRange" then
        return Random:NextNumber(p75.Min, p75.Max);
    end;

    if type(p75) ~= "table" or type(p75[1]) ~= "number" then
        return p76;
    end;

    local v77 = p75[1];
    local v78;

    if type(p75[2]) == "number" then
        v78 = p75[2];
    else
        v78 = p75[1];
    end;

    if v78 >= v77 then
        local v79 = v77;
        v77 = v78;
        v78 = v79;
    end;

    return Random:NextNumber(v78, v77);
end;

local u80 = {};

local function HighlightKey(p81: table) -- Line: 250
    local FillColor = p81.FillColor;
    local OutlineColor = p81.OutlineColor;
    local DepthMode = p81.DepthMode;

    return table.concat({
        not FillColor and "-" or FillColor:ToHex(),
        not OutlineColor and "-" or OutlineColor:ToHex(),
        tostring(p81.FillTransparency or "-"),
        tostring(p81.OutlineTransparency or "-"),
        not DepthMode and "-" or DepthMode.Name
    }, "|");
end;

local function AcquireHighlightGroup(p82: table, p83: table) -- Line: 263
    -- upvalues: HighlightKey (copy), u80 (copy), Thrown (copy)
    local v84 = HighlightKey(p83);
    local v85 = u80[v84];

    if not v85 or v85.Group.Parent == nil then
        local Highlight = Instance.new("Highlight");

        if p83.FillColor then
            Highlight.FillColor = p83.FillColor;
        end;

        if p83.OutlineColor then
            Highlight.OutlineColor = p83.OutlineColor;
        end;

        if p83.FillTransparency then
            Highlight.FillTransparency = p83.FillTransparency;
        end;

        if p83.OutlineTransparency then
            Highlight.OutlineTransparency = p83.OutlineTransparency;
        end;

        if p83.DepthMode then
            Highlight.DepthMode = p83.DepthMode;
        end;

        local Model = Instance.new("Model");
        Highlight.Parent = Model;
        Model.Parent = Thrown;
        v85 = {
            Live = 0,
            Group = Model
        };
        u80[v84] = v85;
    end;

    for i = 1, #p82 do
        p82[i].Object.Parent = v85.Group;
        local _ = i;
    end;

    v85.Live = v85.Live + 1;

    return v85;
end;

local function ReleaseHighlightGroup(p86: table) -- Line: 289
    -- upvalues: u80 (copy)
    p86.Live = p86.Live - 1;

    if p86.Live > 0 then
        return;
    end;

    for i, v in u80 do
        if v == p86 then
            u80[i] = nil;
            break;
        end;
    end;

    if p86.Group.Parent then
        p86.Group:Destroy();
    end;
end;

local u87 = {};
local u88 = {};

function u1.Run(u89: table, p90: table, u91: function?) -- Line: 304
    -- upvalues: u2 (copy), u1 (copy), AcquireHighlightGroup (copy), ParticleScheduler (copy), u87 (copy), u88 (copy), u70 (copy), u69 (ref), ReleaseHighlightGroup (copy), TimeUtils (copy), InstanceUtils (copy), MoveBatch (copy)
    local u92 = #u89;

    if u92 == 0 then
        return u2;
    end;

    local u93 = p90.FaceDirection ~= false;
    local u94 = p90.DestroyOnFinish ~= false;
    local u95 = p90.EmitOnEnd == true;
    local Target = p90.Target;
    local u96 = p90.EndLinger == nil and 0.5 or math.max(0, u1.Num(p90.EndLinger, 0));
    local u97 = u1.ResolveEase(p90.Style, p90.EasingDirection);
    local CFrame_identity = CFrame.identity;

    if typeof(p90.Rotation) == "Vector3" then
        CFrame_identity = CFrame.Angles(math.rad(p90.Rotation.X), math.rad(p90.Rotation.Y), (math.rad(p90.Rotation.Z)));
    end;

    local u98;

    if u91 then
        u98 = u91():Inverse();
    else
        u98 = nil;
    end;

    local table_create_ret = table.create(u92);
    local table_create_ret2 = table.create(u92);
    local table_create_ret3 = table.create(u92);
    local table_create_ret4 = table.create(u92);
    local table_create_ret5 = table.create(u92);
    local table_create_ret6 = table.create(u92);
    local v99 = typeof(p90.Spin) == "Vector3";
    local u100 = p90.StartScale ~= nil and true or p90.EndScale ~= nil;
    local table_create_ret7 = table.create(u92);
    local table_create_ret8 = table.create(u92);
    local table_create_ret9 = table.create(u92);
    local table_create_ret10 = table.create(u92);
    local table_create_ret11 = table.create(u92);
    local u101 = 0;
    local u102 = false;

    for i = 1, u92 do
        local math_max_ret = math.max(0.01, u1.Num(p90.Duration, 0.5));
        table_create_ret[i] = math_max_ret;

        if u101 >= math_max_ret then
            math_max_ret = u101;
        end;

        local v103 = 0;
        local v104 = 0;
        local v105 = 0;

        if v99 then
            v103 = p90.Spin.X;
            v104 = p90.Spin.Y;
            v105 = p90.Spin.Z;
        elseif p90.Spin ~= nil then
            v104 = u1.Num(p90.Spin, 0);
        end;

        local math_rad_ret = math.rad(v103);
        local math_rad_ret2 = math.rad(v104);
        local math_rad_ret3 = math.rad(v105);
        table_create_ret2[i] = math_rad_ret;
        table_create_ret3[i] = math_rad_ret2;
        table_create_ret4[i] = math_rad_ret3;
        u102 = (v103 ~= 0 or (v104 ~= 0 or v105 ~= 0)) and true or u102;
        table_create_ret5[i] = false;
        table_create_ret6[i] = u89[i].Path(1);
        table_create_ret11[i] = u89[i].Object:IsA("Model");
        local v106;

        if u100 then
            table_create_ret7[i] = math.max(0, u1.Num(p90.StartScale, 1));
            table_create_ret8[i] = math.max(0, u1.Num(p90.EndScale, 1));
            local Object = u89[i].Object;

            if Object:IsA("BasePart") then
                table_create_ret9[i] = Object.Size;
                Object.Size = Object.Size * table_create_ret7[i];
                u101 = math_max_ret;
                v106 = i;
            elseif Object:IsA("Model") then
                table_create_ret10[i] = Object:GetScale();
                Object:ScaleTo((math.max(0.001, table_create_ret10[i] * table_create_ret7[i])));
                u101 = math_max_ret;
                v106 = i;
            else
                u101 = math_max_ret;
                v106 = i;
            end;
        else
            u101 = math_max_ret;
            v106 = i;
        end;
    end;

    local u107;

    if type(p90.Highlight) == "table" then
        u107 = AcquireHighlightGroup(u89, p90.Highlight);
    else
        u107 = nil;
    end;

    if p90.EmitOnStart then
        for _, v in u89 do
            for _, v2 in v.Object:QueryDescendants("ParticleEmitter") do
                ParticleScheduler.Add(v2);
            end;
        end;
    end;

    local v108 = 0;

    for _, v in u89 do
        local v109 = v.Path(0);
        local v110 = v.Path(0.01) - v109;
        local v111;

        if u93 and v110.Magnitude > 0.0001 then
            v111 = CFrame.lookAlong(v109, v110.Unit);
        else
            v111 = CFrame.new(v109);
        end;

        v108 = v108 + 1;
        u87[v108] = v.Object;
        u88[v108] = v111 * CFrame_identity;
    end;

    workspace:BulkMoveTo(u87, u88, Enum.BulkMoveMode.FireCFrameChanged);
    table.clear(u87);
    table.clear(u88);
    local u112 = false;
    local u113 = false;
    local u114 = 0;

    local function HardClean() -- Line: 400
        -- upvalues: u112 (ref), u92 (copy), u89 (copy), u70 (ref), u69 (ref), u107 (ref), ReleaseHighlightGroup (ref)
        if u112 then
            return;
        end;

        u112 = true;

        for i = 1, u92 do
            local Object = u89[i].Object;
            local v115;

            if u70[Object] then
                u70[Object] = nil;
                Object:ClearAllChildren();
                u69:ReturnPart(Object);
                v115 = i;
            elseif Object.Parent then
                Object:Destroy();
                v115 = i;
            else
                v115 = i;
            end;
        end;

        if u107 then
            ReleaseHighlightGroup(u107);
            u107 = nil;
        end;
    end;

    TimeUtils.ScheduleHot(function(p116) -- Line: 419
        -- upvalues: u112 (ref), u114 (ref), u91 (copy), u98 (copy), InstanceUtils (ref), Target (copy), u92 (copy), u89 (copy), table_create_ret (copy), u97 (copy), u93 (copy), CFrame_identity (ref), table_create_ret6 (copy), u102 (ref), table_create_ret2 (copy), table_create_ret3 (copy), table_create_ret4 (copy), table_create_ret11 (copy), MoveBatch (ref), u100 (copy), table_create_ret7 (copy), table_create_ret8 (copy), table_create_ret9 (copy), table_create_ret10 (copy), u95 (copy), table_create_ret5 (copy), ParticleScheduler (ref), u101 (ref), u113 (ref), u94 (copy), u96 (ref), HardClean (copy)
        if u112 then
            return false;
        end;

        u114 = u114 + p116;
        local v117;

        if u91 then
            v117 = u91() * u98;
        else
            v117 = nil;
        end;

        local v118 = InstanceUtils.ResolvePosition(Target);
        local v119 = true;

        for i = 1, u92 do
            local v120 = u89[i];
            local Object = v120.Object;
            local v121;

            if Object.Parent then
                local math_min_ret = math.min(u114 / table_create_ret[i], 1);
                local v122 = u97(math_min_ret);
                local v123 = v120.Path(v122);
                local v124;

                if u93 then
                    local v125 = v120.Path((math.min(v122 + 0.01, 1))) - v123;

                    if v125.Magnitude > 0.0001 then
                        v124 = CFrame.lookAlong(v123, v125.Unit);
                    else
                        v124 = CFrame.new(v123);
                    end;
                else
                    v124 = CFrame.new(v123);
                end;

                if v117 then
                    v124 = v117 * v124;
                end;

                local v126 = v124 * CFrame_identity;

                if v118 then
                    local v127;

                    if v117 then
                        v127 = v117:PointToWorldSpace(table_create_ret6[i]);
                    else
                        v127 = table_create_ret6[i];
                    end;

                    v126 = v126 + (v118 - v127) * v122;
                end;

                if u102 then
                    v126 = v126 * CFrame.Angles(table_create_ret2[i] * u114, table_create_ret3[i] * u114, table_create_ret4[i] * u114);
                end;

                if table_create_ret11[i] then
                    Object:PivotTo(v126);
                else
                    MoveBatch.Push(Object, v126);
                end;

                if u100 then
                    local v128 = table_create_ret7[i] + (table_create_ret8[i] - table_create_ret7[i]) * math_min_ret;

                    if table_create_ret9[i] then
                        Object.Size = table_create_ret9[i] * v128;
                    elseif table_create_ret10[i] then
                        Object:ScaleTo((math.max(0.001, table_create_ret10[i] * v128)));
                    end;
                end;

                if math_min_ret >= 1 then
                    if u95 and not table_create_ret5[i] then
                        table_create_ret5[i] = true;
                        v121 = i;

                        for _, v in Object:QueryDescendants("ParticleEmitter") do
                            ParticleScheduler.Add(v);
                        end;
                    else
                        v121 = i;
                    end;
                else
                    v121 = i;
                    v119 = false;
                end;
            else
                v121 = i;
            end;
        end;

        if not v119 and u101 > u114 then
            return nil;
        end;

        if not u113 then
            u113 = true;

            if u95 then
                for i = 1, u92 do
                    local v129;

                    if table_create_ret5[i] or not u89[i].Object.Parent then
                        v129 = i;
                    else
                        table_create_ret5[i] = true;
                        v129 = i;

                        for _, v in u89[i].Object:QueryDescendants("ParticleEmitter") do
                            ParticleScheduler.Add(v);
                        end;
                    end;
                end;
            end;

            if u94 then
                if u96 > 0 then
                    task.delay(u96, HardClean);
                else
                    HardClean();
                end;
            end;
        end;

        return false;
    end);

    return {
        Destroy = function(p130) -- Line: 501, Name: Destroy
            -- upvalues: HardClean (copy)
            HardClean();
        end,

        IsAlive = function(p131) -- Line: 504, Name: IsAlive
            -- upvalues: u112 (ref)
            return not u112;
        end,

        GetParts = function(p132) -- Line: 505, Name: GetParts
            -- upvalues: u89 (copy)
            local v133 = {};

            for _, v in u89 do
                if v.Object.Parent then
                    table.insert(v133, v.Object);
                end;
            end;

            return v133;
        end
    };
end;

function u1.Enable(u134: function, u135: table, p136: number?, p137: number?) -- Line: 515
    -- upvalues: TimeUtils (copy)
    local math_max_ret = math.max(0.1, p136 or 5);
    local u138 = not p137 and (1 / 0) or math.max(0, p137);
    local u139 = 1 / math_max_ret;
    local u140 = {};
    local u141 = false;
    local u142 = 0;
    local u143 = 0;
    local u146 = TimeUtils.Schedule(function(p144) -- Line: 524
        -- upvalues: u141 (ref), u142 (ref), u143 (ref), u139 (copy), u140 (copy), u134 (copy), u135 (copy), u138 (copy)
        if u141 then
            return false;
        end;

        u142 = u142 + p144;

        while u143 <= u142 do
            u143 = u143 + u139;
            table.insert(u140, u134(u135));
        end;

        for i = #u140, 1, -1 do
            local v145;

            if u140[i]:IsAlive() then
                v145 = i;
            else
                table.remove(u140, i);
                v145 = i;
            end;
        end;

        if u138 <= u142 then
            return false;
        end;

        return nil;
    end);

    return {
        Destroy = function(p147) -- Line: 538, Name: Destroy
            -- upvalues: u141 (ref), u146 (ref), u140 (copy)
            if u141 then
                return;
            end;

            u141 = true;
            pcall(function() -- Line: 541
                -- upvalues: u146 (ref)
                u146:Cancel();
            end);

            for _, v in u140 do
                pcall(function() -- Line: 542
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;

            table.clear(u140);
        end,

        IsAlive = function(p148) -- Line: 545, Name: IsAlive
            -- upvalues: u141 (ref)
            return not u141;
        end,

        GetParts = function(p149) -- Line: 546, Name: GetParts
            -- upvalues: u140 (copy)
            local v150 = {};

            for _, v in u140 do
                for _, v2 in v:GetParts() do
                    table.insert(v150, v2);
                end;
            end;

            return v150;
        end
    };
end;

return u1;