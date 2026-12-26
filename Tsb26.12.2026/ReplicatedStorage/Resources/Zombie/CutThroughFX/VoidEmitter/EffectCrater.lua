-- ModuleScript: EffectCrater
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectCrater

-- Decompiled with Potassium's decompiler.

local EffectMath = require(script.Parent.EffectMath);
local CurveMath = require(script.Parent.CurveMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local RayFilter = require(script.Parent.Runtime.RayFilter);
local Surface = require(script.Parent.Runtime.Surface);
local Flight = require(script.Parent.Runtime.Flight);
local u1 = {
    Kit = nil
};
local u2 = {};
local u3 = {};
local u4 = false;
local NumberRange_new_ret = NumberRange.new(2, 3);
local NumberRange_new_ret2 = NumberRange.new(5, 10);
local NumberRange_new_ret3 = NumberRange.new(0.5, 0.5);
local NumberRange_new_ret4 = NumberRange.new(15, 25);
local NumberRange_new_ret5 = NumberRange.new(5, 15);
local NumberRange_new_ret6 = NumberRange.new(-180, 180);
local u5 = CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, "Quad", "Out");
local u6 = CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, "Quint", "Out");
local NumberRange_new_ret7 = NumberRange.new(30, 50);
local NumberRange_new_ret8 = NumberRange.new(2, 6);
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;
local u7 = {
    Crater2 = {
        Radius = 8,
        RadiusSpread = 1,
        Amount = 12,
        Angle = 30,
        MinSize = Vector3.new(3, 2.5, 0.4),
        MaxSize = Vector3.new(4.25, 3.5, 2.5),
        BuryDepth = 0,
        DebrisAmount = 15,
        DebrisShrinkDuration = (1 / 0),
        DebrisFade = false,
        Lifetime = NumberRange.new(1, 2.5),
        SinkDuration = NumberRange.new(1, 3),
        DebrisSize = NumberRange.new(2, 4),
        DebrisLift = NumberRange.new(20, 50)
    },
    Crater3 = {
        Radius = 35,
        RadiusSpread = -1.5,
        Amount = 30,
        Angle = 35,
        MinSize = Vector3.new(4.5, 3.5, 1),
        MaxSize = Vector3.new(7.25, 4.5, 5.5),
        BuryDepth = 0.29,
        DebrisAmount = 7,
        DebrisShrinkDuration = 1,
        DebrisFade = true,
        Lifetime = NumberRange.new(3, 5),
        SinkDuration = NumberRange.new(5, 10),
        DebrisSize = NumberRange.new(1, 2),
        DebrisLift = NumberRange.new(10, 20)
    }
};
local u8 = {
    OrbitDuration = 3,
    StartAmount = 10,
    SpawnInterval = 0.15,
    StartHeight = -3,
    RiseDuration = 1.5,
    OrbitSpeed = 90,
    SpinSpeed = 300,
    MinSize = Vector3.new(1.5, 1.2, 1.5),
    MaxSize = Vector3.new(3, 2.5, 3),
    BlastSpeed = 35,
    BlastGravity = 40,
    BlastLifetime = 1.5,
    FadeDuration = 1,
    Radius = NumberRange.new(6, 12),
    Height = NumberRange.new(4, 10)
};

local function attr(p9, p10, p11) -- Line: 88
    -- upvalues: Get (copy)
    local v12 = Get(p9, p10);

    if v12 == nil then
        return p11;
    end;

    return v12;
end;

local function vector(p13, p14, p15) -- Line: 96
    -- upvalues: Get (copy)
    local v16 = Get(p13, p14);

    return typeof(v16) == "Vector3" and v16 and v16 or p15;
end;

local function most(p17, p18, p19) -- Line: 101
    -- upvalues: Get (copy)
    local v20 = Get(p17, p18);

    if typeof(v20) == "number" then
        return v20;
    end;

    if typeof(v20) == "NumberRange" then
        return v20.Max;
    end;

    return p19.Max;
end;

local function originOf(p21) -- Line: 112
    local Parent = p21.Parent;

    while Parent do
        if Parent:IsA("Attachment") and Parent:HasTag("Shockwave") then
            return Parent;
        end;

        Parent = Parent.Parent;
    end;

    for _, child in p21:GetChildren() do
        if child:IsA("Attachment") and child:HasTag("Shockwave") then
            return child;
        end;
    end;

    local Parent2 = p21.Parent;

    while Parent2 do
        if Parent2:HasTag("Shockwave") then
            return Parent2;
        end;

        Parent2 = Parent2.Parent;
    end;

    return p21;
end;

local function modeOf(p22) -- Line: 135
    -- upvalues: u7 (copy)
    local v23 = p22.Parent and p22.Parent.Name or "Rings";

    return v23 ~= "Lines" and (v23 ~= "Debris" and (v23 ~= "SpinBomb" and not u7[v23])) and "Rings" or v23;
end;

local function voidMade(p24) -- Line: 143
    -- upvalues: Get (copy)
    if Get(p24, "EffectDuration") ~= nil then
        return true;
    end;

    local Parent = p24.Parent;

    while Parent do
        if Get(Parent, "VFXGodCreator") ~= nil then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function sizeKey(p25, p26, p27, p28) -- Line: 157
    -- upvalues: Get (copy)
    local v29 = Get(p25, p26 .. p27);

    if v29 == nil then
        v29 = Get(p25, "Size" .. p27);
    end;

    if v29 == nil then
        return p28;
    end;

    return v29;
end;

function u1.Duration(p30, p31, p32) -- Line: 168
    -- upvalues: u7 (copy), EffectMath (copy), u8 (copy), Get (copy), NumberRange_new_ret (copy)
    if not p32 then
        local v33 = p30.Parent and (p30.Parent.Name or "Rings") or "Rings";
        p32 = v33 ~= "Lines" and (v33 ~= "Debris" and (v33 ~= "SpinBomb" and not u7[v33])) and "Rings" or v33;
    end;

    if p32 == "SpinBomb" then
        local v34 = EffectMath.Number(p30, "OrbitDuration", u8.OrbitDuration) + EffectMath.Number(p30, "BlastLifetime", u8.BlastLifetime);

        return math.clamp(v34, 0.01, 600);
    end;

    local v35 = u7[p32];

    if not v35 then
        local v36 = NumberRange_new_ret;
        local v37 = Get(p30, "Lifetime");

        if typeof(v37) ~= "number" then
            if typeof(v37) == "NumberRange" then
                v37 = v37.Max;
            else
                v37 = v36.Max;
            end;
        end;

        if p32 == "Debris" then
            local v38 = EffectMath.Number(p30, "Transparency_Duration", 0.5);
            local v39 = v37 + math.max(v38, EffectMath.Number(p30, "Size_Duration", 0.5));

            return math.clamp(v39, 0.01, 600);
        end;

        local v40 = EffectMath.Number(p30, "Size_End_Duration", EffectMath.Number(p30, "Size_Duration", 0.5));
        local math_max_ret = math.max(v40, EffectMath.Number(p30, "Offset_End_Duration", 0.5));
        local v41 = p32 == "Lines" and (math.max(0.001, EffectMath.Number(p30, "Duration", 1)) or 0) or 0;

        return math.clamp(v37 + v41 + math_max_ret, 0.01, 600);
    end;

    local v42 = EffectMath.Number(p30, "RiseDuration", 0.1);
    local Lifetime = v35.Lifetime;
    local v43 = Get(p30, "Lifetime");

    if typeof(v43) ~= "number" then
        if typeof(v43) == "NumberRange" then
            v43 = v43.Max;
        else
            v43 = Lifetime.Max;
        end;
    end;

    local math_max_ret = math.max(v42, v43);
    local SinkDuration = v35.SinkDuration;
    local v44 = Get(p30, "SinkDuration");

    if typeof(v44) ~= "number" then
        if typeof(v44) == "NumberRange" then
            v44 = v44.Max;
        else
            v44 = SinkDuration.Max;
        end;
    end;

    local math_max_ret2 = math.max(math_max_ret + v44, EffectMath.Number(p30, "DebrisLifetime", 3));

    return math.clamp(math_max_ret2, 0.01, 600);
end;

local function rayParams(u45) -- Line: 196
    -- upvalues: RayFilter (copy), Get (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = RayFilter.Type(u45);
    RaycastParams_new_ret.FilterDescendantsInstances = RayFilter.List(u45, nil, { workspace.Terrain, workspace:FindFirstChild("Thrown") or workspace.Terrain, workspace:FindFirstChild("Live") or workspace.Terrain });
    local v46 = Get(u45, "IgnoreWater");
    RaycastParams_new_ret.IgnoreWater = v46 == nil and true or v46;
    local v47 = Get(u45, "IgnoreCanCollide");

    if v47 == nil then
        v47 = false;
    end;

    RaycastParams_new_ret.RespectCanCollide = not v47;
    pcall(function() -- Line: 202
        -- upvalues: RaycastParams_new_ret (copy), u45 (copy), Get (ref)
        local v48 = Get(u45, "RayCollisionGroup");
        RaycastParams_new_ret.CollisionGroup = v48 == nil and "Default" or v48;
    end);

    return RaycastParams_new_ret;
end;

local function nearbyParts(p49, u50, p51) -- Line: 208
    -- upvalues: Get (copy), EffectMath (copy), RayFilter (copy), Surface (copy)
    local v52 = {};
    local v53 = Get(p49, "InheritanceEnabled");

    if (v53 == nil and true or v53) == false then
        return v52;
    end;

    local OverlapParams_new_ret = OverlapParams.new();
    local v54 = EffectMath.Number(p49, "InheritanceMaxResults", 5);
    local math_floor_ret = math.floor(v54);
    OverlapParams_new_ret.MaxParts = math.clamp(math_floor_ret, 1, 100);
    pcall(function() -- Line: 215
        -- upvalues: OverlapParams_new_ret (copy), u50 (copy), Get (ref)
        local v55 = Get(u50, "RayCollisionGroup");
        OverlapParams_new_ret.CollisionGroup = v55 == nil and "Default" or v55;
    end);
    local v56 = Get(u50, "IgnoreCanCollide");

    if v56 == nil then
        v56 = false;
    end;

    OverlapParams_new_ret.RespectCanCollide = not v56;
    OverlapParams_new_ret.FilterType = RayFilter.Type(u50);
    OverlapParams_new_ret.FilterDescendantsInstances = RayFilter.List(u50, nil, { workspace.Terrain, workspace:FindFirstChild("Thrown") or workspace.Terrain, workspace:FindFirstChild("Live") or workspace.Terrain });

    for _, v in workspace:GetPartBoundsInRadius(p51.Position, EffectMath.Number(p49, "InheritanceRadius", 5), OverlapParams_new_ret) do
        if v.Transparency ~= 1 and Surface.Usable(v) then
            table.insert(v52, v);
        end;
    end;

    return v52;
end;

local function newRock(p57, p58, p59) -- Line: 230
    -- upvalues: u1 (copy), EffectMath (copy), NumberRange_new_ret (copy)
    local v60, v61 = u1.Kit.Clone(p57.source, p57.holder);
    v60.Name = "Rock";

    for _, v in v60:GetTags() do
        v60:RemoveTag(v);
    end;

    for _, v in { "EmitOnFinish", "EmitOnImpact" } do
        local v62 = v60:FindFirstChild(v);

        if v62 then
            v62:Destroy();
        end;
    end;

    local v63 = {
        part = v60,
        map = v61,
        size = p58,
        born = p57.clock,
        lifetime = EffectMath.Range(p57.source, "Lifetime", p59 or NumberRange_new_ret, p57.random),
        state = {
            age = 0,
            continuous = false,
            source = p57.source,
            copyRoot = p57.source,
            map = v61,
            EmitNested = p57.EmitNested
        }
    };
    table.insert(p57.rocks, v63);

    return v63;
end;

local function playRock(p64) -- Line: 256
    -- upvalues: u4 (ref), u1 (copy)
    if not u4 then
        u1.Kit.Children(p64.state);
    end;
end;

local function folderOf(p65, p66) -- Line: 262
    local v67 = p65.source:FindFirstChild(p66);

    if not (v67 or p65.source.Parent) then
        v67 = p65.kept and p65.kept[p66];
    end;

    if v67 and (v67:IsA("Folder") and #v67:GetChildren() > 0) then
        return v67;
    end;

    return nil;
end;

local function playFrom(p68, p69, p70) -- Line: 273
    -- upvalues: u4 (ref)
    if u4 or not (p70 and p68.PlayFolder) then
        return;
    end;

    local part = p69.part;
    local v71 = p68.PlayFolder(p70, part.CFrame, part.Size, part);

    if typeof(v71) == "Instance" and (v71 ~= part and v71:IsA("BasePart")) then
        p69.followers = p69.followers or {};
        table.insert(p69.followers, v71);
    end;
end;

local function following(p72) -- Line: 285
    local env = p72.env;

    if not env then
        return false;
    end;

    for _, v in env.records do
        if v.parentRecord == p72 and not (v.dead or (v.kind == "Randomizer" or v.kind == "Native" and v.source:IsA("Trail"))) then
            return true;
        end;
    end;

    for _, v in env.schedules or {} do
        if v.parentRecord == p72 and not v.dead then
            return true;
        end;
    end;

    return false;
end;

local function placeRim(p73, p74, p75, p76) -- Line: 308
    -- upvalues: newRock (copy), Surface (copy), EffectMath (copy), Get (copy), u4 (ref), u1 (copy)
    local source = p73.source;
    local v77 = newRock(p73, p76);
    local part = v77.part;

    if source:IsA("BasePart") and not p73.voidMade then
        local CanQuery = source.CanQuery;
        local CanTouch = source.CanTouch;
        part.CanCollide = source.CanCollide;
        part.CanQuery = CanQuery;
        part.CanTouch = CanTouch;
    end;

    local v78 = Surface.Usable(p74.Instance);

    if v78 then
        Surface.Apply(part, p74.Instance, p74.Material);
    end;

    local v79 = v78 and (p74.Instance.Transparency or 0) or 0;

    if v79 == 0 then
        v79 = EffectMath.Number(source, "Transparency_Start", 0);
    end;

    part.Transparency = v79;
    v77.coverings = Surface.Coverings(part);
    Surface.Fade(v77.coverings, v79);
    local v80 = p75:Cross(p74.Normal);
    local v81 = v80.Magnitude > 0.00001 and v80.Unit or p74.Normal:Cross(Vector3.new(1, 0, 0)).Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(p74.Position, v81, p74.Normal);
    local CFrame_fromOrientation = CFrame.fromOrientation;
    local v82 = p76.Y / math.max(1e-6, p76.Z);
    v77.turn = CFrame_fromMatrix_ret * CFrame_fromOrientation(-math.atan(v82), 0, 0);
    v77.offset = Vector3.new(0, 0, 0);
    local v83 = Get(source, "SizeScaleStart");
    local v84 = p76 * (typeof(v83) == "Vector3" and v83 and v83 or Vector3.new(0, 0, 0));
    local v85 = Get(source, "PartOffset");
    local v86 = typeof(v85) == "Vector3" and v85 and v85 or Vector3.new(0, 0, 0);
    local v87 = Get(source, "Offset_Start");
    local v88 = typeof(v87) == "Vector3" and v87 and v87 or v86;
    local v89 = CFrame.new(v88) * v77.turn;
    part.Size = v84;
    part.CFrame = v89;
    v77.sized = v84 == p76;
    local v90 = Get(source, "PartOffset");
    local v91 = typeof(v90) == "Vector3" and v90 and v90 or Vector3.new(0, 0, 0);
    local v92 = Get(source, "BaseOffset");
    v77.placed = v88 == (typeof(v92) == "Vector3" and v92 and v92 or v91);

    if not u4 then
        u1.Kit.Children(v77.state);
    end;

    return v77;
end;

local function drawSize(p93) -- Line: 340
    -- upvalues: Get (copy)
    local random = p93.random;
    local v94 = Get(p93.source, "MinSize");
    local v95 = typeof(v94) == "Vector3" and v94 and v94 or Vector3.new(2, 1, 2);
    local v96 = Get(p93.source, "MaxSize");
    local v97 = typeof(v96) == "Vector3" and v96 and v96 or Vector3.new(3, 2, 3);
    local v98 = random:NextNumber(v95.X, v97.X);
    local v99 = random:NextNumber(v95.Y, v97.Y);

    return Vector3.new(v98, v99, random:NextNumber(v95.Z, v97.Z));
end;

local function spawnRing(p100) -- Line: 345
    -- upvalues: EffectMath (copy), Get (copy), drawSize (copy), placeRim (copy)
    local source = p100.source;
    local craterOrigin = p100.craterOrigin;
    local frame = p100.frame;
    local v101 = EffectMath.Number(source, "Radius", 5);
    local v102 = EffectMath.Number(source, "Segments", 7);
    local v103 = Get(craterOrigin, "RayDirection");
    local v104 = frame:VectorToWorldSpace(typeof(v103) == "Vector3" and v103 and v103 or Vector3.new(0, -50, 0));

    for i = 0, math.min(v102, 2000) - 1 do
        local v105 = i / v102 * 3.141592653589793 * 2;
        local v106 = workspace:Raycast((frame * CFrame.new(v101 * math.cos(v105), 0, v101 * math.sin(v105))).Position, v104, p100.params);
        local v107;

        if v106 then
            local v108 = drawSize(p100);
            local v109 = -math.cos(v105);
            local v110 = -math.sin(v105);
            placeRim(p100, v106, frame:VectorToWorldSpace((Vector3.new(v109, 0, v110))), v108);
            v107 = i;
        else
            v107 = i;
        end;
    end;
end;

local function spawnLine(p111, p112, p113) -- Line: 360
    -- upvalues: EffectMath (copy), Get (copy), drawSize (copy), NumberRange_new_ret6 (copy), placeRim (copy)
    local source = p111.source;
    local craterOrigin = p111.craterOrigin;
    local v114 = EffectMath.Origin(craterOrigin);
    local v115 = Get(source, "SyncPosition");

    if v115 == nil then
        v115 = false;
    end;

    if v115 == true then
        p111.lineStart = v114;
    end;

    local lineStart = p111.lineStart;
    local v116 = Get(source, "Direction");
    local v117 = typeof(v116) == "Vector3" and v116 and v116 or Vector3.new(0, 0, -1);
    local v118 = v117.Magnitude > 0.00001 and v117.Unit or Vector3.new(0, 0, -1);
    local v119 = EffectMath.Ease(Get(source, "Path_Curve"), math.clamp(p112 / p113, 0, 1), source, "Path");
    local v120 = lineStart.Position + lineStart:VectorToWorldSpace(v118) * EffectMath.Number(source, "Length", 50) * v119;
    local l_workspace = workspace;
    local v121 = Get(craterOrigin, "RayDirection");
    local v122 = l_workspace:Raycast(v120, v114:VectorToWorldSpace(typeof(v121) == "Vector3" and v121 and v121 or Vector3.new(0, -50, 0)), p111.params);

    if not v122 then
        return false;
    end;

    local v123 = drawSize(p111) * p111.lineScale;
    local v124 = EffectMath.Range(source, "Rotation", NumberRange_new_ret6, p111.random);
    local v125 = -math.cos(v124);
    local v126 = -math.sin(v124);
    placeRim(p111, v122, v114:VectorToWorldSpace((Vector3.new(v125, 0, v126))), v123);

    return true;
end;

local function noCollide(p127, p128, p129) -- Line: 381
    local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
    NoCollisionConstraint.Part0 = p127;
    NoCollisionConstraint.Part1 = p128;
    NoCollisionConstraint.Parent = p129;
end;

local function spawnDebris(u130) -- Line: 387
    -- upvalues: EffectMath (copy), NumberRange_new_ret2 (copy), Get (copy), drawSize (copy), newRock (copy), Surface (copy), NumberRange_new_ret4 (copy), NumberRange_new_ret3 (copy), Flight (copy), NumberRange_new_ret5 (copy), folderOf (copy), RayFilter (copy), playFrom (copy), u4 (ref), u1 (copy)
    local source = u130.source;
    local craterOrigin = u130.craterOrigin;
    local random = u130.random;
    local frame = u130.frame;
    local v131 = EffectMath.Range(source, "Amount", NumberRange_new_ret2, random) + 0.5;
    local math_floor_ret = math.floor(v131);
    local v132 = Get(source, "Amount");

    if typeof(v132) == "NumberRange" then
        local math_floor_ret2 = math.floor(v132.Min);
        local math_floor_ret3 = math.floor(v132.Min);
        local math_floor_ret4 = math.floor(v132.Max);
        math_floor_ret = random:NextInteger(math_floor_ret2, (math.max(math_floor_ret3, math_floor_ret4)));
    end;

    local v133 = Get(source, "MinDirection");
    local v134 = typeof(v133) == "Vector3" and v133 and v133 or Vector3.new(-1, -1, -1);
    local v135 = Get(source, "MaxDirection");
    local v136 = typeof(v135) == "Vector3" and v135 and v135 or Vector3.new(1, 1, 1);
    local flight = u130.flight;

    for i = 1, math.clamp(math_floor_ret, 0, 2000) do
        local v137;

        if #u130.nearby > 0 then
            v137 = u130.nearby[random:NextInteger(1, #u130.nearby)] or nil;
        else
            v137 = nil;
        end;

        local v138 = drawSize(u130);
        local u139 = newRock(u130, v138);
        local part = u139.part;

        if u130.voidMade then
            part.CanTouch = true;
        elseif source:IsA("BasePart") then
            local CanTouch = source.CanTouch;
            part.CanQuery = source.CanQuery;
            part.CanTouch = CanTouch;
        end;

        local CFrame_new_ret = CFrame.new(frame.Position);
        part.Size = v138;
        part.CFrame = CFrame_new_ret;

        if v137 then
            Surface.Apply(part, v137);
            part.Transparency = v137.Transparency;
        else
            part.Transparency = EffectMath.Number(source, "Transparency_Start", 0);
        end;

        u139.coverings = Surface.Coverings(part);
        Surface.Fade(u139.coverings, part.Transparency);
        local v140 = random:NextNumber(v134.X, v136.X);
        local v141 = random:NextNumber(v134.Y, v136.Y);
        local v142 = frame:VectorToWorldSpace((Vector3.new(v140, v141, random:NextNumber(v134.Z, v136.Z))));
        local v143 = v142.Magnitude > 0.00001 and v142.Unit or Vector3.new(0, 1, 0);
        local v144 = EffectMath.Range(source, "LinearMagnitude", NumberRange_new_ret4, random);
        local math_max_ret = math.max(0.001, EffectMath.Range(source, "Airtime", NumberRange_new_ret3, random));
        u139.body = flight:Launch(part, v143 * v144 / math_max_ret + Vector3.new(0, 1, 0) * flight.gravity * math_max_ret * 0.5, random:NextUnitVector() * Flight.SpinFor(v138, EffectMath.Range(source, "AngularMagnitude", NumberRange_new_ret5, random)));
        u139.body.rock = u139;

        if flight.live and source:IsA("BasePart") then
            local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
            NoCollisionConstraint.Part0 = part;
            NoCollisionConstraint.Part1 = source;
            NoCollisionConstraint.Parent = part;
        end;

        if flight.live and (folderOf(u130, "EmitOnImpact") and u130.PlayFolder) then
            local u145 = nil;
            u145 = part.Touched:Connect(function(p146) -- Line: 432
                -- upvalues: craterOrigin (copy), Get (ref), part (copy), RayFilter (ref), u145 (ref), playFrom (ref), u130 (copy), u139 (copy), folderOf (ref)
                if not (p146:IsDescendantOf(workspace.Terrain) or p146:IsDescendantOf(workspace:FindFirstChild("Thrown") or workspace.Terrain)) then
                    local v147 = Get(craterOrigin, "IgnoreCanCollide");

                    if v147 == nil then
                        v147 = false;
                    end;

                    if v147 or p146:CanCollideWith(part) then
                        if not RayFilter.Allows(craterOrigin, nil, p146) then
                            return;
                        end;

                        u145:Disconnect();
                        playFrom(u130, u139, (folderOf(u130, "EmitOnImpact")));
                    end;
                end;
            end);
            table.insert(u130.connections, u145);
        end;

        local v148;

        if u4 then
            v148 = i;
        else
            u1.Kit.Children(u139.state);
            v148 = i;
        end;
    end;
end;

local function inheritGround(p149, p150, p151) -- Line: 452
    -- upvalues: Get (copy), Surface (copy), EffectMath (copy)
    local source = p149.source;
    local v152 = Get(source, "InheritanceEnabled");
    local v153;

    if (v152 == nil and true or v152) == false then
        v153 = false;
    else
        v153 = Surface.Usable(p151.Instance);
    end;

    if v153 then
        Surface.Apply(p150, p151.Instance, p151.Material);
    end;

    local v154 = not v153 and 0 or p151.Instance.Transparency;

    if v154 == 0 then
        v154 = EffectMath.Number(source, "Transparency_Start", 0);
    end;

    p150.Transparency = v154;

    return v154;
end;

local function groundColor(p155, p156) -- Line: 466
    for _, descendant in p155:GetDescendants() do
        if descendant:IsA("ParticleEmitter") and descendant.Name == "Raycast" then
            descendant.Color = ColorSequence.new(p156);
        end;
    end;
end;

local function groundFrame(p157, p158) -- Line: 474
    local Normal = p158.Normal;
    local v159 = p157.XVector - Normal * p157.XVector:Dot(Normal);

    if v159.Magnitude < 0.0001 then
        v159 = Normal:Cross(Vector3.new(0, 0, 1));
    end;

    return CFrame.fromMatrix(p158.Position, v159.Unit, Normal);
end;

local function spawnCraterImpact(p160) -- Line: 483
    -- upvalues: folderOf (copy), u4 (ref), Get (copy), Surface (copy), groundColor (copy)
    local v161 = folderOf(p160, "EmitOnImpact");

    if u4 or not (v161 and p160.PlayFolder) then
        return;
    end;

    local frame = p160.frame;
    local v162 = Get(p160.craterOrigin, "RayDirection");
    local v163 = frame:VectorToWorldSpace(typeof(v162) == "Vector3" and v162 and v162 or Vector3.new(0, -50, 0));
    local v164 = workspace:Raycast((frame * CFrame.new(0, 5, 0)).Position, v163, p160.params);

    if not v164 then
        return;
    end;

    local PlayFolder = p160.PlayFolder;
    local Normal = v164.Normal;
    local v165 = frame.XVector - Normal * frame.XVector:Dot(Normal);

    if v165.Magnitude < 0.0001 then
        v165 = Normal:Cross(Vector3.new(0, 0, 1));
    end;

    local v166 = PlayFolder(v161, CFrame.fromMatrix(v164.Position, v165.Unit, Normal), Vector3.new(1, 1, 1), nil);

    if typeof(v166) == "Instance" and Surface.Usable(v164.Instance) then
        groundColor(v166, v164.Instance.Color);
    end;
end;

local function spawnCraterRim(p167) -- Line: 500
    -- upvalues: EffectMath (copy), Get (copy), newRock (copy), inheritGround (copy), Surface (copy), NumberRange_new_ret7 (copy), groundColor (copy), u4 (ref), u1 (copy)
    local source = p167.source;
    local frame = p167.frame;
    local random = p167.random;
    local defaults = p167.defaults;
    local v168 = EffectMath.Number(source, "Radius", defaults.Radius);
    local v169 = EffectMath.Number(source, "RadiusSpread", defaults.RadiusSpread);
    local v170 = EffectMath.Number(source, "Amount", defaults.Amount);
    local math_floor_ret = math.floor(v170);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 2000);
    local v171 = EffectMath.Number(source, "Angle", defaults.Angle);
    local math_rad_ret = math.rad(v171);
    local v172 = Get(p167.craterOrigin, "RayDirection");
    local v173 = frame:VectorToWorldSpace(typeof(v172) == "Vector3" and v172 and v172 or Vector3.new(0, -50, 0));
    local MinSize = defaults.MinSize;
    local v174 = Get(source, "MinSize");
    local v175 = typeof(v174) == "Vector3" and v174 and v174 or MinSize;
    local MaxSize = defaults.MaxSize;
    local v176 = Get(source, "MaxSize");
    local v177 = typeof(v176) == "Vector3" and v176 and v176 or MaxSize;
    local math_max_ret = math.max(0, EffectMath.Number(source, "RiseDuration", 0.1));
    local v178 = Get(source, "RiseOffset");
    local v179 = typeof(v178) == "Vector3" and v178 and v178 or Vector3.new(0, -5, -10);
    local v180 = EffectMath.Number(source, "SinkDepth", 2.5);
    local v181 = EffectMath.Number(source, "BuryDepth", defaults.BuryDepth);
    local UpVector = frame.UpVector;

    for i = 0, math_clamp_ret - 1 do
        local v182 = frame * CFrame.Angles(0, math_rad_ret * i, 0);
        local v183 = v168 + random:NextNumber(v168 / 4, v168 / 2) * v169;
        local v184 = workspace:Raycast((v182 * CFrame.new(v183, 5, 0)).Position, v173, p167.params);
        local v185;

        if v184 then
            local v186 = random:NextNumber(v175.X, v177.X);
            local v187 = random:NextNumber(v175.Y, v177.Y);
            local Vector3_new_ret = Vector3.new(v186, v187, random:NextNumber(v175.Z, v177.Z));
            local v188 = newRock(p167, Vector3_new_ret, defaults.Lifetime);
            local part = v188.part;
            local CFrame_fromMatrix_ret = CFrame.fromMatrix(v184.Position, UpVector:Cross(v182.XVector), UpVector);
            local v189 = CFrame_fromMatrix_ret - UpVector * (Vector3_new_ret.Y * v181);
            v188.rim = true;
            v188.transparency = inheritGround(p167, part, v184);
            v188.coverings = Surface.Coverings(part);
            Surface.Fade(v188.coverings, v188.transparency);
            local CFrame_Angles = CFrame.Angles;
            local v190 = EffectMath.Range(source, "Tilt", NumberRange_new_ret7, random);
            v188.to = v189 * CFrame_Angles(-math.rad(v190), 0, 0);
            v188.from = CFrame_fromMatrix_ret * CFrame.new(v179);
            v188.rise = math_max_ret;
            v188.sinkAt = math.max(math_max_ret, v188.lifetime);
            v188.sink = math.max(0.001, EffectMath.Range(source, "SinkDuration", defaults.SinkDuration, random));
            v188.depth = Vector3_new_ret.Y * v180;
            part.Size = Vector3_new_ret;
            local v191;

            if math_max_ret > 0 then
                v191 = v188.from;
            else
                v191 = v188.to;
            end;

            part.CFrame = v191;
            groundColor(part, part.Color);

            if u4 then
                v185 = i;
            else
                u1.Kit.Children(v188.state);
                v185 = i;
            end;
        else
            v185 = i;
        end;
    end;
end;

local function spawnCraterDebris(p192) -- Line: 541
    -- upvalues: EffectMath (copy), Get (copy), newRock (copy), inheritGround (copy), Surface (copy), Flight (copy), NumberRange_new_ret8 (copy), groundColor (copy), u4 (ref), u1 (copy)
    local source = p192.source;
    local frame = p192.frame;
    local random = p192.random;
    local flight = p192.flight;
    local defaults = p192.defaults;
    local v193 = EffectMath.Number(source, "Radius", defaults.Radius);
    local v194 = EffectMath.Number(source, "RadiusSpread", defaults.RadiusSpread);
    local v195 = EffectMath.Number(source, "DebrisForce", 1);
    local v196 = EffectMath.Number(source, "DebrisAmount", defaults.DebrisAmount);
    local math_floor_ret = math.floor(v196);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 2000);
    local math_max_ret = math.max(0.01, EffectMath.Number(source, "DebrisLifetime", 3));
    local v197 = EffectMath.Number(source, "DebrisShrinkDuration", defaults.DebrisShrinkDuration);
    local math_clamp_ret2 = math.clamp(v197, 0, math_max_ret);
    local DebrisFade = defaults.DebrisFade;
    local v198 = Get(source, "DebrisFade");

    if v198 ~= nil then
        DebrisFade = v198;
    end;

    local v199 = DebrisFade == true;
    local v200 = Get(p192.craterOrigin, "RayDirection");
    local v201 = frame:VectorToWorldSpace(typeof(v200) == "Vector3" and v200 and v200 or Vector3.new(0, -50, 0));

    for i = 1, math_clamp_ret do
        local v202 = frame * CFrame.new(random:NextNumber(-v193 / 2, v193 / 2), 3, random:NextNumber(-v193 / 2, v193 / 2));
        local v203 = workspace:Raycast(v202.Position, v201, p192.params);
        local v204;

        if v203 then
            local v205 = EffectMath.Range(source, "DebrisSize", defaults.DebrisSize, random);
            local Vector3_new_ret = Vector3.new(v205, v205, v205);
            local v206 = newRock(p192, Vector3_new_ret);
            local part = v206.part;
            v206.life = math_max_ret;
            v206.shrink = math_clamp_ret2;
            v206.fade = v199;
            v206.transparency = inheritGround(p192, part, v203);
            v206.coverings = Surface.Coverings(part);
            Surface.Fade(v206.coverings, v206.transparency);
            part.Size = Vector3_new_ret;
            part.CFrame = CFrame.new(v202.Position) * CFrame.fromOrientation(random:NextNumber(-3.141592653589793, 3.141592653589793), random:NextNumber(-3.141592653589793, 3.141592653589793), random:NextNumber(-3.141592653589793, 3.141592653589793));
            local v207 = (v193 + random:NextNumber(v193 / 4, v193 / 2) * v194 / 3) / 9 * v195;
            local v208 = random:NextNumber(-10, 10);
            local v209 = EffectMath.Range(source, "DebrisLift", defaults.DebrisLift, random);
            local v210 = random:NextNumber(-10, 10);
            local v211 = Vector3.new(v208, v209, v210) * v207;
            local v212 = part.CFrame.LookVector + frame:VectorToWorldSpace(v211) + Vector3.new(0, 1, 0) * (flight.gravity * 0.1);
            local v213 = random:NextUnitVector() * Flight.SpinFor(Vector3_new_ret, EffectMath.Range(source, "AngularMagnitude", NumberRange_new_ret8, random));
            groundColor(part, part.Color);
            v206.body = flight:Launch(part, v212, v213);
            v206.body.rock = v206;

            if u4 then
                v204 = i;
            else
                u1.Kit.Children(v206.state);
                v204 = i;
            end;
        else
            v204 = i;
        end;
    end;
end;

local function orbitPoint(p214, p215) -- Line: 588
    local v216 = math.cos(p215.angle) * p215.radius;
    local height = p215.height;
    local v217 = math.sin(p215.angle) * p215.radius;

    return p214 * Vector3.new(v216, height, v217);
end;

local function spawnBombRock(p218, p219) -- Line: 592
    -- upvalues: u8 (copy), Get (copy), EffectMath (copy), newRock (copy), inheritGround (copy), groundColor (copy), Surface (copy), u4 (ref), u1 (copy)
    local source = p218.source;
    local random = p218.random;
    local v220 = u8;
    local MinSize = v220.MinSize;
    local v221 = Get(source, "MinSize");
    local v222 = typeof(v221) == "Vector3" and v221 and v221 or MinSize;
    local MaxSize = v220.MaxSize;
    local v223 = Get(source, "MaxSize");
    local v224 = typeof(v223) == "Vector3" and v223 and v223 or MaxSize;
    local v225 = random:NextNumber(v222.X, v224.X);
    local v226 = random:NextNumber(v222.Y, v224.Y);
    local Vector3_new_ret = Vector3.new(v225, v226, random:NextNumber(v222.Z, v224.Z));
    local v227 = EffectMath.Number(source, "SpinSpeed", v220.SpinSpeed);
    local math_rad_ret = math.rad(v227);
    local v228 = random:NextNumber() < 0.5 and -1 or 1;
    local v229 = newRock(p218, Vector3_new_ret);
    local part = v229.part;
    v229.radius = EffectMath.Range(source, "Radius", v220.Radius, random);
    v229.angle = random:NextNumber(0, 6.283185307179586);
    local v230 = EffectMath.Number(source, "OrbitSpeed", v220.OrbitSpeed);
    v229.orbitSpeed = math.rad(v230) * v228;
    v229.height = EffectMath.Number(source, "StartHeight", v220.StartHeight);
    v229.targetHeight = EffectMath.Range(source, "Height", v220.Height, random);
    local v231 = random:NextNumber(-math_rad_ret, math_rad_ret);
    local v232 = random:NextNumber(-math_rad_ret, math_rad_ret);
    v229.spin = Vector3.new(v231, v232, random:NextNumber(-math_rad_ret, math_rad_ret));
    v229.rotation = p219.Rotation;
    local v233 = math.cos(v229.angle) * v229.radius;
    local height = v229.height;
    local v234 = math.sin(v229.angle) * v229.radius;
    v229.position = p219 * Vector3.new(v233, height, v234);
    local v235 = math.cos(v229.angle) * v229.radius;
    local v236 = math.sin(v229.angle) * v229.radius;
    local v237 = p219 * Vector3.new(v235, 5, v236);
    local v238 = Get(p218.craterOrigin, "RayDirection");
    local v239 = p219:VectorToWorldSpace(typeof(v238) == "Vector3" and v238 and v238 or Vector3.new(0, -50, 0));
    local v240 = workspace:Raycast(v237, v239, p218.params);

    if v240 then
        v229.transparency = inheritGround(p218, part, v240);
        groundColor(part, part.Color);
    else
        v229.transparency = EffectMath.Number(source, "Transparency_Start", 0);
        part.Transparency = v229.transparency;
    end;

    part.Size = Vector3_new_ret;
    v229.coverings = Surface.Coverings(part);
    Surface.Fade(v229.coverings, v229.transparency);
    part.CFrame = CFrame.new(v229.position) * v229.rotation;

    if not u4 then
        u1.Kit.Children(v229.state);
    end;

    return v229;
end;

function u1.Prepare(u241) -- Line: 627
    -- upvalues: u7 (copy), voidMade (copy), originOf (copy), EffectMath (copy), nearbyParts (copy)
    local source = u241.source;
    local v242 = source.Parent and (source.Parent.Name or "Rings") or "Rings";

    if (v242 ~= "Lines" and (v242 ~= "Debris" and (v242 ~= "SpinBomb" and not u7[v242])) and "Rings" or v242) ~= "Debris" or voidMade(source) then
        return;
    end;

    pcall(function() -- Line: 632
        -- upvalues: originOf (ref), source (copy), EffectMath (ref), u241 (copy), nearbyParts (ref)
        local v243 = originOf(source);
        local v244 = EffectMath.Origin(v243);
        u241.emitNearby = nearbyParts(source, v243, v244);
        u241.emitFrame = v244;
    end);
end;

function u1.Create(u245) -- Line: 640
    -- upvalues: u3 (copy), voidMade (copy), originOf (copy), u7 (copy), rayParams (copy), EffectMath (copy), Flight (copy), Get (copy), playFrom (copy), folderOf (copy), spawnRing (copy), nearbyParts (copy), spawnDebris (copy), spawnCraterImpact (copy), spawnCraterRim (copy), u4 (ref), spawnCraterDebris (copy), u8 (copy), spawnBombRock (copy)
    local source = u245.source;
    u3[u245] = true;
    u245.managed = true;
    u245.voidMade = voidMade(source);
    u245.finishPlayed = not u245.voidMade;
    u245.craterOrigin = originOf(source);
    local v246 = source.Parent and (source.Parent.Name or "Rings") or "Rings";
    u245.mode = v246 ~= "Lines" and (v246 ~= "Debris" and (v246 ~= "SpinBomb" and not u7[v246])) and "Rings" or v246;
    u245.rocks = {};
    u245.connections = {};
    u245.linesDone = nil;
    u245.kept = {};

    if u245.mode == "Lines" or u245.mode == "Debris" then
        for _, v in u245.mode == "Debris" and ({ "EmitOnFinish", "EmitOnImpact" } or { "EmitOnFinish" }) or { "EmitOnFinish" } do
            local v247 = source:FindFirstChild(v);

            if v247 and (v247:IsA("Folder") and #v247:GetChildren() > 0) then
                u245.kept[v] = v247:Clone();
            end;
        end;
    end;

    u245.random = Random.new((math.floor(u245.seed * 1000000)));
    u245.params = rayParams(u245.craterOrigin);
    u245.frame = u245.emitFrame or EffectMath.Origin(u245.craterOrigin);
    u245.origin = u245.frame;
    u245.clock = 0;
    u245.holder = Instance.new("Folder");
    u245.holder.Name = "VoidEmitterDebris";
    u245.holder.Parent = u245.folder;

    if u245.mode == "Debris" or u7[u245.mode] then
        local new = Flight.new;
        local v248 = {
            params = u245.params,
            gravity = EffectMath.Number(source, "Gravity", workspace.Gravity),
            bounce = EffectMath.Number(source, "Bounciness", 0.3)
        };
        local v249 = Get(source, "CollisionGroup");
        v248.group = v249 == nil and "" or v249;

        function v248.onLand(p250) -- Line: 672
            -- upvalues: u245 (copy), playFrom (ref), folderOf (ref)
            if u245.mode == "Debris" then
                playFrom(u245, p250.rock, (folderOf(u245, "EmitOnImpact")));
            end;
        end;

        u245.flight = new(v248);
    end;

    if u245.mode == "Rings" then
        spawnRing(u245);
    elseif u245.mode == "Debris" then
        u245.nearby = u245.emitNearby or nearbyParts(source, u245.craterOrigin, u245.frame);
        spawnDebris(u245);
    elseif u7[u245.mode] then
        u245.defaults = u7[u245.mode];
        u245.moves = {};
        u245.frames = {};
        spawnCraterImpact(u245);
        spawnCraterRim(u245);

        if not u4 then
            spawnCraterDebris(u245);
        end;
    elseif u245.mode == "SpinBomb" then
        u245.moves = {};
        u245.frames = {};
        u245.center = u245.frame;
        u245.nextSpawn = EffectMath.Number(source, "SpawnInterval", u8.SpawnInterval);
        local v251 = EffectMath.Number(source, "StartAmount", u8.StartAmount);
        local math_floor_ret = math.floor(v251);

        for i = 1, math.clamp(math_floor_ret, 0, 2000) do
            spawnBombRock(u245, u245.center);
            local _ = i;
        end;
    else
        local frame = u245.frame;
        local v252 = EffectMath.Number(source, "Scale_Start", 1);
        u245.lineStart = frame;
        u245.lineTotal = 0;
        u245.lineWait = 0;
        u245.lineScale = v252;
    end;

    u245.emitFrame = nil;
    u245.emitNearby = nil;
end;

local function eased(p253, p254, p255, p256) -- Line: 707
    -- upvalues: EffectMath (copy), Get (copy)
    return EffectMath.Ease(Get(p253, p254), p255 / math.max(1e-6, p256), nil, nil, EffectMath.OUT_CUBIC);
end;

local function bare(p257) -- Line: 711
    local children = p257.state.children;

    return not p257.followers and (children == nil and true or #children == 0);
end;

local function updateRock(p258, p259, p260) -- Line: 716
    -- upvalues: u4 (ref), playFrom (copy), folderOf (copy), Get (copy), eased (copy), EffectMath (copy), Surface (copy), u1 (copy)
    local source = p258.source;
    local part = p259.part;
    local v261 = p258.clock - p259.born;
    local v262 = p258.mode == "Debris";

    if not (p260 or (v262 or not (p259.settled or p259.sized and (p259.placed and (not p259.ending and v261 < p259.lifetime))))) then
        local children = p259.state.children;

        if not p259.followers and (children == nil and true or #children == 0) then
            p259.state.age = v261;

            return;
        end;
    end;

    if p260 then
        p259.settled = nil;
        p259.sized = nil;
        p259.placed = nil;

        if p259.ending then
            p259.ending.done = {};
        end;
    end;

    if not (p259.ending or (u4 or p259.lifetime > v261)) then
        p259.ending = {
            size = part.Size,
            transparency = part.Transparency,
            offset = p259.offset,
            done = {}
        };

        if p258.mode ~= "Rings" then
            playFrom(p258, p259, (folderOf(p258, "EmitOnFinish")));
        end;
    end;

    if p259.ending then
        local v263 = v261 - p259.lifetime;
        local ending = p259.ending;
        local done = ending.done;
        local size = p259.size;
        local v264 = Get(source, "SizeScaleEnd");
        local v265 = size * (typeof(v264) == "Vector3" and v264 and v264 or Vector3.new(0, 0, 0));
        local v266;

        if done.size or ending.size == v265 then
            v266 = v262;
        else
            local v267 = v262 and "Size_Curve" or (Get(source, "Size_End_Curve") == nil and "Size_Curve" or "Size_End_Curve");
            local v268 = v262 and EffectMath.Number(source, "Size_Duration", 0.5);

            if not v268 then
                local v269 = Get(source, "Size_End_Duration");

                if v269 == nil then
                    v269 = Get(source, "Size_Duration");
                end;

                v268 = v269 == nil and 0.5 or v269;
            end;

            part.Size = ending.size:Lerp(v265, eased(source, v267, v263, v268));
            done.size = v268 <= v263;
            v266 = v262 or not done.size;
        end;

        if not (v262 or done.offset) then
            local v270 = Get(source, "PartOffset");
            local v271 = typeof(v270) == "Vector3" and v270 and v270 or Vector3.new(0, 0, 0);
            local v272 = Get(source, "Offset_End");
            local v273 = typeof(v272) == "Vector3" and v272 and v272 or v271;

            if ending.offset ~= v273 then
                local v274 = EffectMath.Number(source, "Offset_End_Duration", 0.5);
                part.CFrame = CFrame.new(ending.offset:Lerp(v273, eased(source, "Offset_End_Curve", v263, v274))) * p259.turn;
                done.offset = v274 <= v263;
                v266 = v266 or not done.offset;
            end;
        end;

        local v275 = EffectMath.Number(source, "Transparency_End", v262 and 1 or 0);

        if not done.transparency and ending.transparency ~= v275 then
            local v276 = EffectMath.Number(source, "Transparency_Duration", 0.5);
            part.Transparency = EffectMath.Lerp(ending.transparency, v275, eased(source, "Transparency_Curve", v263, v276));
            Surface.Fade(p259.coverings, part.Transparency);
            done.transparency = v276 <= v263;
            v266 = v266 or not done.transparency;
        end;

        p259.settled = not v266;
    elseif not v262 then
        if not p259.sized then
            local v277 = Get(source, "Size_Start_Duration");

            if v277 == nil then
                v277 = Get(source, "Size_Duration");
            end;

            local v278 = v277 == nil and 0.5 or v277;
            local size = p259.size;
            local v279 = Get(source, "SizeScaleStart");
            local v280 = size * (typeof(v279) == "Vector3" and v279 and v279 or Vector3.new(0, 0, 0));

            if v280 ~= p259.size then
                v280 = v280:Lerp(p259.size, eased(source, Get(source, "Size_Start_Curve") == nil and "Size_Curve" or "Size_Start_Curve", v261, v278));
            end;

            part.Size = v280;
            p259.sized = v280 == p259.size and true or v278 <= v261;
        end;

        if not p259.placed then
            local v281 = Get(source, "PartOffset");
            local v282 = typeof(v281) == "Vector3" and v281 and v281 or Vector3.new(0, 0, 0);
            local v283 = Get(source, "Offset_Start");
            local v284 = typeof(v283) == "Vector3" and v283 and v283 or v282;
            local v285 = Get(source, "PartOffset");
            local v286 = typeof(v285) == "Vector3" and v285 and v285 or Vector3.new(0, 0, 0);
            local v287 = Get(source, "BaseOffset");
            local v288 = typeof(v287) == "Vector3" and v287 and v287 or v286;
            local v289 = EffectMath.Number(source, "Offset_Start_Duration", 0.5);
            local v290;

            if v284 == v288 then
                v290 = v284;
            else
                p259.offset = v284:Lerp(v288, eased(source, "Offset_Start_Curve", v261, v289));
                v290 = p259.offset;
            end;

            part.CFrame = CFrame.new(v290) * p259.turn;
            p259.placed = v284 == v288 and true or v289 <= v261;
        end;
    end;

    for _, v in p259.followers or {} do
        if v.Parent then
            local CFrame2 = part.CFrame;
            v.Size = part.Size;
            v.CFrame = CFrame2;
        end;
    end;

    p259.state.age = v261;
    u1.Kit.UpdateChildren(p259.state);
end;

local function moveRock(p291, p292, p293) -- Line: 805
    table.insert(p291.moves, p292);
    table.insert(p291.frames, p293);
end;

local function flushMoves(p294) -- Line: 810
    -- upvalues: FireCFrameChanged (copy)
    local moves = p294.moves;
    local frames = p294.frames;

    if #moves == 0 then
        return;
    end;

    if not pcall(workspace.BulkMoveTo, workspace, moves, frames, FireCFrameChanged) then
        for i, v in moves do
            v.CFrame = frames[i];
        end;
    end;

    table.clear(moves);
    table.clear(frames);
end;

local function updateCraterRim(p295, p296, p297) -- Line: 824
    -- upvalues: EffectMath (copy), u5 (copy), u4 (ref), Get (copy), u6 (copy), Surface (copy)
    local source = p295.source;
    local part = p296.part;

    if p297 < p296.rise then
        local v298 = p296.from:Lerp(p296.to, EffectMath.Ease(u5, p297 / p296.rise));
        table.insert(p295.moves, part);
        table.insert(p295.frames, v298);

        return;
    end;

    if p297 < p296.sinkAt or u4 then
        if not p296.placed then
            p296.placed = true;
            local to = p296.to;
            table.insert(p295.moves, part);
            table.insert(p295.frames, to);
        end;

        return;
    end;

    local v299 = p297 - p296.sinkAt;
    local v300 = EffectMath.Ease(Get(source, "Sink_Curve"), v299 / p296.sink, nil, nil, u6);
    local v301 = p296.to * CFrame.new(0, -p296.depth * v300, 0);
    table.insert(p295.moves, part);
    table.insert(p295.frames, v301);
    part.Transparency = EffectMath.Lerp(p296.transparency, EffectMath.Number(source, "Transparency_End", 1), v300);
    Surface.Fade(p296.coverings, part.Transparency);
    p296.finished = p296.sink <= v299;
end;

local function updateCraterDebris(p302, p303, p304) -- Line: 845
    -- upvalues: EffectMath (copy), Get (copy), u5 (copy), Surface (copy)
    local source = p302.source;
    local part = p303.part;

    if p304 < p303.life then
        local v305 = p304 - (p303.life - p303.shrink);

        if v305 > 0 then
            local v306 = EffectMath.Ease(Get(source, "Size_Curve"), v305 / p303.shrink, nil, nil, u5);
            part.Size = EffectMath.Size(p303.size * (1 - v306));

            if p303.fade then
                part.Transparency = EffectMath.Lerp(p303.transparency, EffectMath.Number(source, "Transparency_End", 1), v306);
                Surface.Fade(p303.coverings, part.Transparency);
            end;
        end;

        return;
    end;

    part.Transparency = 1;
    Surface.Fade(p303.coverings, 1);

    if p302.flight.live then
        part.Anchored = true;
    end;

    p303.finished = true;
end;

local function updateCraterRock(p307, p308) -- Line: 867
    -- upvalues: updateCraterRim (copy), updateCraterDebris (copy), u1 (copy)
    local v309 = p307.clock - p308.born;

    if not p308.finished then
        if p308.rim then
            updateCraterRim(p307, p308, v309);
        else
            updateCraterDebris(p307, p308, v309);
        end;
    end;

    for _, v in p308.followers or {} do
        if v.Parent then
            local CFrame2 = p308.part.CFrame;
            v.Size = p308.part.Size;
            v.CFrame = CFrame2;
        end;
    end;

    p308.state.age = v309;
    u1.Kit.UpdateChildren(p308.state);
end;

local function orbitBombRock(p310, p311, p312, p313, p314) -- Line: 885
    p311.angle = p311.angle + p311.orbitSpeed * p312;
    p311.height = p311.height + (p311.targetHeight - p311.height) * p314;
    p311.rotation = p311.rotation * CFrame.Angles(p311.spin.X * p312, p311.spin.Y * p312, p311.spin.Z * p312);
    local v315 = math.cos(p311.angle) * p311.radius;
    local height = p311.height;
    local v316 = math.sin(p311.angle) * p311.radius;
    p311.position = p313 * Vector3.new(v315, height, v316);
    local part = p311.part;
    local v317 = CFrame.new(p311.position) * p311.rotation;
    table.insert(p310.moves, part);
    table.insert(p310.frames, v317);
end;

local function blastBombRock(p318, p319, p320) -- Line: 893
    -- upvalues: EffectMath (copy), u8 (copy)
    local UpVector = p320.UpVector;
    local v321 = p319.position - p320.Position;
    local v322 = v321 - UpVector * v321:Dot(UpVector);

    if v322.Magnitude < 0.001 then
        local v323 = p318.random:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v323);
        local math_sin_ret = math.sin(v323);
        v322 = p320:VectorToWorldSpace((Vector3.new(math_cos_ret, 0, math_sin_ret)));
    end;

    p319.velocity = v322.Unit * EffectMath.Number(p318.source, "BlastSpeed", u8.BlastSpeed);
    p319.blastAt = p318.clock;
end;

local function flyBombRock(p324, p325, p326) -- Line: 905
    -- upvalues: EffectMath (copy), u8 (copy), Get (copy), u5 (copy), Surface (copy)
    local source = p324.source;
    local part = p325.part;
    local v327 = p324.clock - p325.blastAt;
    local math_max_ret = math.max(0.001, EffectMath.Number(source, "FadeDuration", u8.FadeDuration));
    local v328 = EffectMath.Ease(Get(source, "Fade_Curve"), v327 / math_max_ret, nil, nil, u5);
    local v329 = EffectMath.Number(source, "BlastGravity", u8.BlastGravity);
    local v330 = Get(source, "SizeScaleEnd");
    local v331 = typeof(v330) == "Vector3" and v330 and v330 or Vector3.new(1, 1, 1);
    local v332 = p325.spin * (p326 * 0.175);
    p325.velocity = p325.velocity - Vector3.new(0, 1, 0) * (v329 * p326);
    p325.position = p325.position + p325.velocity * p326;
    p325.rotation = p325.rotation * CFrame.Angles(v332.X, v332.Y, v332.Z);

    if v331 ~= Vector3.new(1, 1, 1) then
        part.Size = EffectMath.Size(p325.size:Lerp(p325.size * v331, v328));
    end;

    part.Transparency = EffectMath.Lerp(p325.transparency, EffectMath.Number(source, "Transparency_End", 1), v328);
    Surface.Fade(p325.coverings, part.Transparency);
    local v333 = CFrame.new(p325.position) * p325.rotation;
    table.insert(p324.moves, part);
    table.insert(p324.frames, v333);

    if EffectMath.Number(source, "BlastLifetime", u8.BlastLifetime) <= v327 then
        part.Transparency = 1;
        Surface.Fade(p325.coverings, 1);
        p325.finished = true;
    end;
end;

local function updateSpinBomb(p334, p335) -- Line: 929
    -- upvalues: EffectMath (copy), u8 (copy), blastBombRock (copy), flyBombRock (copy), orbitBombRock (copy), u1 (copy), spawnBombRock (copy)
    local source = p334.source;

    if p334.craterOrigin.Parent then
        p334.center = EffectMath.Origin(p334.craterOrigin);
    end;

    local center = p334.center;

    if EffectMath.Number(source, "OrbitDuration", u8.OrbitDuration) <= p334.clock and not p334.blasted then
        p334.blasted = true;

        for _, v in p334.rocks do
            blastBombRock(p334, v, center);
        end;
    end;

    local math_max_ret = math.max(0.001, EffectMath.Number(source, "RiseDuration", u8.RiseDuration));
    local v336 = 1 - math.exp(-2.995732273553991 * p335 / math_max_ret);

    for _, v in p334.rocks do
        if v.part.Parent then
            if not v.finished then
                if v.blastAt then
                    flyBombRock(p334, v, p335);
                else
                    orbitBombRock(p334, v, p335, center, v336);
                end;
            end;

            v.state.age = p334.clock - v.born;
            u1.Kit.UpdateChildren(v.state);
        end;
    end;

    if p334.blasted then
        return;
    end;

    local v337 = EffectMath.Number(source, "SpawnInterval", u8.SpawnInterval);

    while v337 > 0 and (p334.clock >= p334.nextSpawn and #p334.rocks < 2000) do
        p334.nextSpawn = p334.nextSpawn + v337;
        spawnBombRock(p334, center);
    end;
end;

local function quietUntil(p338) -- Line: 967
    -- upvalues: u7 (copy), u4 (ref), EffectMath (copy)
    local mode = p338.mode;
    local v339 = u7[mode] ~= nil;

    if u4 or (mode == "SpinBomb" or mode == "Debris") then
        return nil;
    end;

    if mode == "Lines" and p338.clock < math.max(0.001, EffectMath.Number(p338.source, "Duration", 1)) then
        return nil;
    end;

    if p338.flight and not p338.flight.live then
        return nil;
    end;

    local craterDuration = p338.craterDuration;

    for _, v in p338.rocks do
        if v.followers or v.state.children and #v.state.children > 0 then
            return nil;
        end;

        if not (v.finished or (v.settled or not v.part.Parent)) then
            local v340;

            if v339 then
                if v.rim then
                    if not v.placed then
                        return nil;
                    end;

                    v340 = v.sinkAt;
                else
                    v340 = v.life - v.shrink;
                end;
            else
                if v.ending or not (v.sized and v.placed) then
                    return nil;
                end;

                v340 = v.lifetime;
            end;

            craterDuration = math.min(craterDuration, v.born + v340);
        end;
    end;

    if p338.clock < craterDuration then
        return craterDuration;
    end;

    return nil;
end;

local function step(p341, p342, p343) -- Line: 1006
    -- upvalues: rayParams (copy), EffectMath (copy), spawnLine (copy), updateSpinBomb (copy), flushMoves (copy), u7 (copy), updateCraterRock (copy), updateRock (copy), u1 (copy), following (copy), quietUntil (copy)
    local source = p341.source;
    p341.clock = p341.clock + p342;

    if p343 then
        p341.params = rayParams(p341.craterOrigin);

        if p341.flight then
            p341.flight.params = p341.params;
        end;
    end;

    if p341.mode == "Lines" and (p343 or not p341.linesDone) then
        local math_max_ret = math.max(0.001, EffectMath.Number(source, "Duration", 1));
        p341.linesDone = math_max_ret <= p341.clock - p342;
        local v344 = EffectMath.Number(source, "FixedAmount", 0);
        local math_clamp_ret = math.clamp(p341.clock / math_max_ret, 0, 1);
        local v345 = EffectMath.Number(source, "Rate_Start", 30);
        local v346 = EffectMath.Number(source, "Rate_End", 30);

        if v344 > 0 then
            v345 = v344 / math_max_ret;
            v346 = v344 / math_max_ret;
        end;

        local v347 = v345 == v346 and v345 and v345 or EffectMath.Lerp(v345, v346, EffectMath.Curve(source, "Rate", math_clamp_ret, EffectMath.OUT_CUBIC));
        local v348 = EffectMath.Number(source, "Scale_Start", 1);
        local v349 = EffectMath.Number(source, "Scale_End", 1);
        p341.lineScale = v348 == v349 and v348 and v348 or EffectMath.Lerp(v348, v349, EffectMath.Curve(source, "Scale", math_clamp_ret, EffectMath.OUT_CUBIC));

        if p341.clock - p342 < math_max_ret and v347 > 0 then
            p341.lineWait = p341.lineWait + p342;
            local v350 = 1 / v347;
            local v351 = math_max_ret * v347;

            if v350 <= p341.lineWait and p341.lineTotal < v351 then
                for i = 1, p341.lineWait // v350 do
                    if v351 <= p341.lineTotal or #p341.rocks >= 2000 then
                        break;
                    end;

                    p341.lineTotal = p341.lineTotal + 1;

                    if not spawnLine(p341, p341.lineTotal, v351) then
                        p341.lineWait = 0;
                        break;
                    end;

                    local _ = i;
                end;

                p341.lineWait = p341.lineWait % v350;
            end;
        end;
    end;

    if p341.flight then
        p341.flight:Step(p342, p341.pace);
    end;

    if p341.mode == "SpinBomb" then
        updateSpinBomb(p341, p342);
        flushMoves(p341);
    elseif u7[p341.mode] then
        for _, v in p341.rocks do
            if v.part.Parent then
                updateCraterRock(p341, v);
            end;
        end;

        flushMoves(p341);
    else
        local v352;

        if p343 == true then
            v352 = true;
        elseif type(p343) == "table" then
            v352 = p343[source] ~= nil;
        else
            v352 = false;
        end;

        for _, v in p341.rocks do
            if v.part.Parent then
                updateRock(p341, v, v352);
            end;
        end;
    end;

    p341.craterDuration = p341.craterDuration or u1.Duration(source, nil, p341.mode);
    p341.ready = false;

    if p341.clock >= p341.craterDuration then
        local v353 = 0;

        for _, v in p341.rocks do
            local v354 = v.born + u1.Kit.Tail(v.state);
            v353 = math.max(v353, v354);
        end;

        local v355;

        if v353 <= p341.clock then
            v355 = not following(p341);
        else
            v355 = false;
        end;

        p341.ready = v355;
    end;

    p341.quiet = quietUntil(p341);
    p341.quietPace = p341.pace;
end;

local function middle(p356, p357, p358) -- Line: 1080
    -- upvalues: Get (copy)
    local v359 = Get(p356, p357);

    if typeof(v359) == "number" then
        return v359;
    end;

    if typeof(v359) == "NumberRange" then
        return (v359.Min + v359.Max) / 2;
    end;

    return (p358.Min + p358.Max) / 2;
end;

local function peakTime(p360) -- Line: 1091
    -- upvalues: EffectMath (copy), u8 (copy), u7 (copy), NumberRange_new_ret3 (copy), Get (copy)
    local source = p360.source;
    local mode = p360.mode;

    if mode == "SpinBomb" then
        return EffectMath.Number(source, "OrbitDuration", u8.OrbitDuration) - 0.03333333333333333;
    end;

    if u7[mode] then
        return EffectMath.Number(source, "RiseDuration", 0.1);
    end;

    if mode == "Debris" then
        local v361 = NumberRange_new_ret3;
        local v362 = Get(source, "Airtime");

        if typeof(v362) == "number" then
            return v362;
        end;

        if typeof(v362) == "NumberRange" then
            return (v362.Min + v362.Max) / 2;
        end;

        return (v361.Min + v361.Max) / 2;
    end;

    local Finite = EffectMath.Finite;
    local v363 = Get(source, "Size_Start_Duration");

    if v363 == nil then
        v363 = Get(source, "Size_Duration");
    end;

    local v364 = Finite(v363 == nil and 0.5 or v363, 0.5);
    local math_max_ret = math.max(v364, EffectMath.Number(source, "Offset_Start_Duration", 0.5));

    if mode == "Lines" then
        return math.max(0.001, EffectMath.Number(source, "Duration", 1)) + math_max_ret;
    end;

    return math_max_ret;
end;

local function clearRocks(p365) -- Line: 1109
    -- upvalues: u1 (copy)
    for _, v in p365.connections or {} do
        v:Disconnect();
    end;

    for _, v in p365.rocks or {} do
        u1.Kit.Forget(v.map);
    end;

    for _, v in p365.kept or {} do
        v:Destroy();
    end;

    if p365.holder then
        p365.holder:Destroy();
    end;

    p365.blasted = nil;
end;

local function holdPeak(u366, p367) -- Line: 1125
    -- upvalues: EffectMath (copy), u4 (ref), clearRocks (copy), u1 (copy), peakTime (copy), step (copy)
    u366.ready = false;
    local v368 = EffectMath.Origin(u366.craterOrigin);

    if u366.peaked and (not p367 and v368 == u366.peakFrame) then
        return;
    end;

    u366.peaked = true;
    u4 = true;
    local success, result = pcall(function() -- Line: 1133
        -- upvalues: clearRocks (ref), u366 (copy), u1 (ref), peakTime (ref), step (ref)
        clearRocks(u366);
        u1.Create(u366);
        u366.peakFrame = u366.frame;
        local v369 = peakTime(u366);
        local math_clamp_ret = math.clamp(v369, 0, 30);

        while math_clamp_ret > 0 do
            local math_min_ret = math.min(0.03333333333333333, math_clamp_ret);
            math_clamp_ret = math_clamp_ret - math_min_ret;
            step(u366, math_min_ret, false);
        end;
    end);
    u4 = false;
    u366.ready = false;

    if not success then
        error(result, 0);
    end;
end;

function u1.Peak(p370, p371) -- Line: 1151
    -- upvalues: u3 (copy), u2 (copy)
    for i in u3 do
        if i.source == p370 then
            i.quiet = nil;
        end;
    end;

    u2[p370] = p371 and true or nil;
end;

function u1.Running(p372) -- Line: 1160
    -- upvalues: u3 (copy)
    for i in u3 do
        if i.source == p372 and not i.dead then
            return true;
        end;
    end;

    return false;
end;

function u1.Update(p373, p374, p375, p376) -- Line: 1169
    -- upvalues: u2 (copy), holdPeak (copy), step (copy)
    if u2[p373.source] then
        holdPeak(p373, p375);

        return;
    end;

    p373.peaked = nil;
    step(p373, p376 or p374, p375);
end;

function u1.Remove(p377) -- Line: 1178
    -- upvalues: u3 (copy), u1 (copy)
    u3[p377] = nil;

    for _, v in p377.connections or {} do
        v:Disconnect();
    end;

    for _, v in p377.rocks or {} do
        u1.Kit.Forget(v.map);
    end;

    for _, v in p377.kept or {} do
        v:Destroy();
    end;

    p377.kept = nil;
end;

return u1;