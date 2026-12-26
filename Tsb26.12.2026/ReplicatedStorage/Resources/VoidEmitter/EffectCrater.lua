-- ModuleScript: EffectCrater
-- Path: ReplicatedStorage/Resources/VoidEmitter/EffectCrater

-- Decompiled with Potassium's decompiler.

game:GetService("CollectionService");
local PhysicsService = game:GetService("PhysicsService");
local RunService = game:GetService("RunService");
local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local RayFilter = require(script.Parent.Runtime.RayFilter);
local Surface = require(script.Parent.Runtime.Surface);
local u1 = {
    Kit = nil
};
local NumberRange_new_ret = NumberRange.new(2, 3);
local NumberRange_new_ret2 = NumberRange.new(5, 10);
local NumberRange_new_ret3 = NumberRange.new(0.5, 0.5);
local NumberRange_new_ret4 = NumberRange.new(15, 25);
local NumberRange_new_ret5 = NumberRange.new(5, 15);
local NumberRange_new_ret6 = NumberRange.new(-180, 180);

local function attr(p2, p3, p4) -- Line: 22
    -- upvalues: Get (copy)
    local v5 = Get(p2, p3);

    if v5 == nil then
        return p4;
    end;

    return v5;
end;

local function vector(p6, p7, p8) -- Line: 28
    -- upvalues: Get (copy)
    local v9 = Get(p6, p7);

    return typeof(v9) == "Vector3" and v9 and v9 or p8;
end;

local function most(p10, p11, p12) -- Line: 33
    -- upvalues: Get (copy)
    local v13 = Get(p10, p11);

    if typeof(v13) == "number" then
        return v13;
    end;

    if typeof(v13) == "NumberRange" then
        return v13.Max;
    end;

    return p12.Max;
end;

local function originOf(p14) -- Line: 40
    local Parent = p14.Parent;

    while Parent do
        if Parent:IsA("Attachment") and Parent:HasTag("Shockwave") then
            return Parent;
        end;

        Parent = Parent.Parent;
    end;

    for _, child in p14:GetChildren() do
        if child:IsA("Attachment") and child:HasTag("Shockwave") then
            return child;
        end;
    end;

    local Parent2 = p14.Parent;

    while Parent2 do
        if Parent2:HasTag("Shockwave") then
            return Parent2;
        end;

        Parent2 = Parent2.Parent;
    end;

    return p14;
end;

local function modeOf(p15) -- Line: 57
    local v16 = p15.Parent and p15.Parent.Name or "Rings";

    return v16 == "Lines" and "Lines" or (v16 == "Debris" and "Debris" or "Rings");
end;

local function voidMade(p17) -- Line: 63
    -- upvalues: Get (copy)
    if Get(p17, "EffectDuration") ~= nil then
        return true;
    end;

    local Parent = p17.Parent;

    while Parent do
        if Get(Parent, "VFXGodCreator") ~= nil then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function sizeKey(p18, p19, p20, p21) -- Line: 73
    -- upvalues: Get (copy)
    local v22 = Get(p18, p19 .. p20);

    if v22 == nil then
        v22 = Get(p18, "Size" .. p20);
    end;

    if v22 == nil then
        return p21;
    end;

    return v22;
end;

function u1.Duration(p23, p24, p25) -- Line: 81
    -- upvalues: NumberRange_new_ret (copy), Get (copy), EffectMath (copy)
    if not p25 then
        local v26 = p23.Parent and (p23.Parent.Name or "Rings") or "Rings";
        p25 = v26 == "Lines" and "Lines" or (v26 == "Debris" and "Debris" or "Rings");
    end;

    local v27 = NumberRange_new_ret;
    local v28 = Get(p23, "Lifetime");

    if typeof(v28) ~= "number" then
        if typeof(v28) == "NumberRange" then
            v28 = v28.Max;
        else
            v28 = v27.Max;
        end;
    end;

    if p25 == "Debris" then
        local v29 = EffectMath.Number(p23, "Transparency_Duration", 0.5);
        local v30 = v28 + math.max(v29, EffectMath.Number(p23, "Size_Duration", 0.5));

        return math.clamp(v30, 0.01, 600);
    end;

    local v31 = EffectMath.Number(p23, "Size_End_Duration", EffectMath.Number(p23, "Size_Duration", 0.5));
    local math_max_ret = math.max(v31, EffectMath.Number(p23, "Offset_End_Duration", 0.5));
    local v32 = p25 == "Lines" and (math.max(0.001, EffectMath.Number(p23, "Duration", 1)) or 0) or 0;

    return math.clamp(v28 + v32 + math_max_ret, 0.01, 600);
end;

local function rayParams(u33) -- Line: 93
    -- upvalues: RayFilter (copy), Get (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = RayFilter.Type(u33);
    RaycastParams_new_ret.FilterDescendantsInstances = RayFilter.List(u33, nil, { workspace.Terrain, workspace:FindFirstChild("Live") });
    local v34 = Get(u33, "IgnoreWater");
    RaycastParams_new_ret.IgnoreWater = v34 == nil and true or v34;
    local v35 = Get(u33, "IgnoreCanCollide");

    if v35 == nil then
        v35 = false;
    end;

    RaycastParams_new_ret.RespectCanCollide = not v35;
    pcall(function() -- Line: 100
        -- upvalues: RaycastParams_new_ret (copy), u33 (copy), Get (ref)
        local v36 = Get(u33, "RayCollisionGroup");
        RaycastParams_new_ret.CollisionGroup = v36 == nil and "Default" or v36;
    end);

    return RaycastParams_new_ret;
end;

local function nearbyParts(p37, u38, p39) -- Line: 104
    -- upvalues: Get (copy), EffectMath (copy), RayFilter (copy), Surface (copy)
    local v40 = {};
    local v41 = Get(p37, "InheritanceEnabled");

    if (v41 == nil and true or v41) == false then
        return v40;
    end;

    local OverlapParams_new_ret = OverlapParams.new();
    local v42 = EffectMath.Number(p37, "InheritanceMaxResults", 5);
    local math_floor_ret = math.floor(v42);
    OverlapParams_new_ret.MaxParts = math.clamp(math_floor_ret, 1, 100);
    pcall(function() -- Line: 109
        -- upvalues: OverlapParams_new_ret (copy), u38 (copy), Get (ref)
        local v43 = Get(u38, "RayCollisionGroup");
        OverlapParams_new_ret.CollisionGroup = v43 == nil and "Default" or v43;
    end);
    local v44 = Get(u38, "IgnoreCanCollide");

    if v44 == nil then
        v44 = false;
    end;

    OverlapParams_new_ret.RespectCanCollide = not v44;
    OverlapParams_new_ret.FilterType = RayFilter.Type(u38);
    OverlapParams_new_ret.FilterDescendantsInstances = RayFilter.List(u38, nil, { workspace.Terrain, workspace:FindFirstChild("Live") });

    for _, v in workspace:GetPartBoundsInRadius(p39.Position, EffectMath.Number(p37, "InheritanceRadius", 5), OverlapParams_new_ret) do
        if v.Transparency ~= 1 and Surface.Usable(v) then
            table.insert(v40, v);
        end;
    end;

    return v40;
end;

local function newRock(p45, p46) -- Line: 120
    -- upvalues: u1 (copy), EffectMath (copy), NumberRange_new_ret (copy)
    local v47, v48 = u1.Kit.Clone(p45.source, p45.holder);
    v47.Name = "Rock";

    for _, v in v47:GetTags() do
        v47:RemoveTag(v);
    end;

    for _, v in { "EmitOnFinish", "EmitOnImpact" } do
        local v49 = v47:FindFirstChild(v);

        if v49 then
            v49:Destroy();
        end;
    end;

    local v50 = {
        part = v47,
        map = v48,
        size = p46,
        born = p45.clock,
        lifetime = EffectMath.Range(p45.source, "Lifetime", NumberRange_new_ret, p45.random),
        state = {
            age = 0,
            continuous = false,
            source = p45.source,
            copyRoot = p45.source,
            map = v48,
            EmitNested = p45.EmitNested
        }
    };
    table.insert(p45.rocks, v50);

    return v50;
end;

local function playRock(p51) -- Line: 136
    -- upvalues: u1 (copy)
    u1.Kit.Children(p51.state);
end;

local function folderOf(p52, p53) -- Line: 140
    local v54 = p52.source:FindFirstChild(p53);

    if not (v54 or p52.source.Parent) then
        v54 = p52.kept and p52.kept[p53];
    end;

    if v54 and (v54:IsA("Folder") and #v54:GetChildren() > 0) then
        return v54;
    end;

    return nil;
end;

local function playFrom(p55, p56, p57) -- Line: 147
    if not (p57 and p55.PlayFolder) then
        return;
    end;

    local part = p56.part;
    local v58 = p55.PlayFolder(p57, part.CFrame, part.Size, part);

    if typeof(v58) == "Instance" and (v58 ~= part and v58:IsA("BasePart")) then
        p56.followers = p56.followers or {};
        table.insert(p56.followers, v58);
    end;
end;

local function following(p59) -- Line: 158
    local env = p59.env;

    if not env then
        return false;
    end;

    for _, v in env.records do
        if v.parentRecord == p59 and not (v.dead or (v.kind == "Randomizer" or v.kind == "Native" and v.source:IsA("Trail"))) then
            return true;
        end;
    end;

    for _, v in env.schedules or {} do
        if v.parentRecord == p59 and not v.dead then
            return true;
        end;
    end;

    return false;
end;

local function placeRim(p60, p61, p62, p63) -- Line: 170
    -- upvalues: newRock (copy), Surface (copy), EffectMath (copy), Get (copy), u1 (copy)
    local source = p60.source;
    local v64 = newRock(p60, p63);
    local part = v64.part;

    if source:IsA("BasePart") and not p60.voidMade then
        local CanQuery = source.CanQuery;
        local CanTouch = source.CanTouch;
        part.CanCollide = source.CanCollide;
        part.CanQuery = CanQuery;
        part.CanTouch = CanTouch;
    end;

    local v65 = Surface.Usable(p61.Instance);

    if v65 then
        Surface.Apply(part, p61.Instance, p61.Material);
    end;

    local v66 = v65 and (p61.Instance.Transparency or 0) or 0;

    if v66 == 0 then
        v66 = EffectMath.Number(source, "Transparency_Start", 0);
    end;

    part.Transparency = v66;
    local v67 = p62:Cross(p61.Normal);
    local v68 = v67.Magnitude > 0.00001 and v67.Unit or p61.Normal:Cross(Vector3.new(1, 0, 0)).Unit;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(p61.Position, v68, p61.Normal);
    local CFrame_fromOrientation = CFrame.fromOrientation;
    local v69 = p63.Y / math.max(1e-6, p63.Z);
    v64.turn = CFrame_fromMatrix_ret * CFrame_fromOrientation(-math.atan(v69), 0, 0);
    v64.offset = Vector3.new(0, 0, 0);
    local v70 = Get(source, "SizeScaleStart");
    local v71 = p63 * (typeof(v70) == "Vector3" and v70 and v70 or Vector3.new(0, 0, 0));
    local v72 = Get(source, "PartOffset");
    local v73 = typeof(v72) == "Vector3" and v72 and v72 or Vector3.new(0, 0, 0);
    local v74 = Get(source, "Offset_Start");
    local v75 = typeof(v74) == "Vector3" and v74 and v74 or v73;
    local v76 = CFrame.new(v75) * v64.turn;
    part.Size = v71;
    part.CFrame = v76;
    v64.sized = v71 == p63;
    local v77 = Get(source, "PartOffset");
    local v78 = typeof(v77) == "Vector3" and v77 and v77 or Vector3.new(0, 0, 0);
    local v79 = Get(source, "BaseOffset");
    v64.placed = v75 == (typeof(v79) == "Vector3" and v79 and v79 or v78);
    u1.Kit.Children(v64.state);

    return v64;
end;

local function drawSize(p80) -- Line: 194
    -- upvalues: Get (copy)
    local random = p80.random;
    local v81 = Get(p80.source, "MinSize");
    local v82 = typeof(v81) == "Vector3" and v81 and v81 or Vector3.new(2, 1, 2);
    local v83 = Get(p80.source, "MaxSize");
    local v84 = typeof(v83) == "Vector3" and v83 and v83 or Vector3.new(3, 2, 3);
    local v85 = random:NextNumber(v82.X, v84.X);
    local v86 = random:NextNumber(v82.Y, v84.Y);

    return Vector3.new(v85, v86, random:NextNumber(v82.Z, v84.Z));
end;

local function spawnRing(p87) -- Line: 199
    -- upvalues: EffectMath (copy), Get (copy), drawSize (copy), placeRim (copy)
    local source = p87.source;
    local craterOrigin = p87.craterOrigin;
    local frame = p87.frame;
    local v88 = EffectMath.Number(source, "Radius", 5);
    local v89 = EffectMath.Number(source, "Segments", 7);
    local v90 = Get(craterOrigin, "RayDirection");
    local v91 = frame:VectorToWorldSpace(typeof(v90) == "Vector3" and v90 and v90 or Vector3.new(0, -50, 0));

    for i = 0, math.min(v89, 2000) - 1 do
        local v92 = i / v89 * 3.141592653589793 * 2;
        local v93 = workspace:Raycast((frame * CFrame.new(v88 * math.cos(v92), 0, v88 * math.sin(v92))).Position, v91, p87.params);
        local v94;

        if v93 then
            local v95 = drawSize(p87);
            local v96 = -math.cos(v92);
            local v97 = -math.sin(v92);
            placeRim(p87, v93, frame:VectorToWorldSpace((Vector3.new(v96, 0, v97))), v95);
            v94 = i;
        else
            v94 = i;
        end;
    end;
end;

local function spawnLine(p98, p99, p100) -- Line: 214
    -- upvalues: EffectMath (copy), Get (copy), drawSize (copy), NumberRange_new_ret6 (copy), placeRim (copy)
    local source = p98.source;
    local craterOrigin = p98.craterOrigin;
    local v101 = EffectMath.Origin(craterOrigin);
    local v102 = Get(source, "SyncPosition");

    if v102 == nil then
        v102 = false;
    end;

    if v102 == true then
        p98.lineStart = v101;
    end;

    local lineStart = p98.lineStart;
    local v103 = Get(source, "Direction");
    local v104 = typeof(v103) == "Vector3" and v103 and v103 or Vector3.new(0, 0, -1);
    local v105 = v104.Magnitude > 0.00001 and v104.Unit or Vector3.new(0, 0, -1);
    local v106 = EffectMath.Ease(Get(source, "Path_Curve"), math.clamp(p99 / p100, 0, 1), source, "Path");
    local v107 = lineStart.Position + lineStart:VectorToWorldSpace(v105) * EffectMath.Number(source, "Length", 50) * v106;
    local l_workspace = workspace;
    local v108 = Get(craterOrigin, "RayDirection");
    local v109 = l_workspace:Raycast(v107, v101:VectorToWorldSpace(typeof(v108) == "Vector3" and v108 and v108 or Vector3.new(0, -50, 0)), p98.params);

    if not v109 then
        return false;
    end;

    local v110 = drawSize(p98) * p98.lineScale;
    local v111 = EffectMath.Range(source, "Rotation", NumberRange_new_ret6, p98.random);
    local v112 = -math.cos(v111);
    local v113 = -math.sin(v111);
    placeRim(p98, v109, v101:VectorToWorldSpace((Vector3.new(v112, 0, v113))), v110);

    return true;
end;

local u114 = nil;

local function noCollide(p115, p116, p117) -- Line: 232
    local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
    NoCollisionConstraint.Part0 = p115;
    NoCollisionConstraint.Part1 = p116;
    NoCollisionConstraint.Parent = p117;
end;

local function spawnDebris(u118) -- Line: 238
    -- upvalues: EffectMath (copy), NumberRange_new_ret2 (copy), Get (copy), u114 (ref), PhysicsService (copy), drawSize (copy), newRock (copy), Surface (copy), NumberRange_new_ret4 (copy), NumberRange_new_ret3 (copy), NumberRange_new_ret5 (copy), folderOf (copy), RayFilter (copy), playFrom (copy), u1 (copy)
    local source = u118.source;
    local craterOrigin = u118.craterOrigin;
    local random = u118.random;
    local frame = u118.frame;
    local v119 = EffectMath.Range(source, "Amount", NumberRange_new_ret2, random) + 0.5;
    local math_floor_ret = math.floor(v119);
    local v120 = Get(source, "Amount");

    if typeof(v120) == "NumberRange" then
        local math_floor_ret2 = math.floor(v120.Min);
        local math_floor_ret3 = math.floor(v120.Min);
        local math_floor_ret4 = math.floor(v120.Max);
        math_floor_ret = random:NextInteger(math_floor_ret2, (math.max(math_floor_ret3, math_floor_ret4)));
    end;

    local v121 = Get(source, "MinDirection");
    local v122 = typeof(v121) == "Vector3" and v121 and v121 or Vector3.new(-1, -1, -1);
    local v123 = Get(source, "MaxDirection");
    local v124 = typeof(v123) == "Vector3" and v123 and v123 or Vector3.new(1, 1, 1);

    if u114 == nil then
        local success, result = pcall(PhysicsService.IsCollisionGroupRegistered, PhysicsService, "ForgeDebris");
        u114 = success and result and result or false;
    end;

    local v125 = {};

    for i = 1, math.clamp(math_floor_ret, 0, 2000) do
        local v126;

        if #u118.nearby > 0 then
            v126 = u118.nearby[random:NextInteger(1, #u118.nearby)] or nil;
        else
            v126 = nil;
        end;

        local v127 = drawSize(u118);
        local u128 = newRock(u118, v127);
        local part = u128.part;

        if u118.voidMade then
            part.CanTouch = true;
        elseif source:IsA("BasePart") then
            local CanTouch = source.CanTouch;
            part.CanQuery = source.CanQuery;
            part.CanTouch = CanTouch;
        end;

        part.Anchored = false;
        part.CanCollide = true;

        if u114 and part.CollisionGroup == "Default" then
            part.CollisionGroup = "ForgeDebris";
        end;

        local CFrame_new_ret = CFrame.new(frame.Position);
        part.Size = v127;
        part.CFrame = CFrame_new_ret;

        if v126 then
            Surface.Apply(part, v126);
            part.Transparency = v126.Transparency;
        else
            part.Transparency = EffectMath.Number(source, "Transparency_Start", 0);
        end;

        if source:IsA("BasePart") then
            local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
            NoCollisionConstraint.Part0 = part;
            NoCollisionConstraint.Part1 = source;
            NoCollisionConstraint.Parent = part;
        end;

        local v129;

        if u114 then
            v129 = i;
        else
            v129 = i;

            for _, v in v125 do
                local NoCollisionConstraint = Instance.new("NoCollisionConstraint");
                NoCollisionConstraint.Part0 = part;
                NoCollisionConstraint.Part1 = v;
                NoCollisionConstraint.Parent = part;
            end;
        end;

        table.insert(v125, part);
        local v130 = random:NextNumber(v122.X, v124.X);
        local v131 = random:NextNumber(v122.Y, v124.Y);
        local v132 = frame:VectorToWorldSpace((Vector3.new(v130, v131, random:NextNumber(v122.Z, v124.Z))));
        local v133 = v132.Magnitude > 0.00001 and v132.Unit or Vector3.new(0, 1, 0);
        local v134 = EffectMath.Range(source, "LinearMagnitude", NumberRange_new_ret4, random);
        local math_max_ret = math.max(0.001, EffectMath.Range(source, "Airtime", NumberRange_new_ret3, random));
        part.AssemblyLinearVelocity = v133 * v134 / math_max_ret + Vector3.new(0, 1, 0) * workspace.Gravity * math_max_ret * 0.5;
        part:ApplyAngularImpulse(part.AssemblyMass * random:NextUnitVector() * EffectMath.Range(source, "AngularMagnitude", NumberRange_new_ret5, random));
        table.insert(u118.physics, part);

        if folderOf(u118, "EmitOnImpact") and u118.PlayFolder then
            local u135 = nil;
            u135 = part.Touched:Connect(function(p136) -- Line: 278
                -- upvalues: craterOrigin (copy), Get (ref), part (copy), RayFilter (ref), u135 (ref), playFrom (ref), u118 (copy), u128 (copy), folderOf (ref)
                if not p136:IsDescendantOf(workspace.Terrain) then
                    local v137 = Get(craterOrigin, "IgnoreCanCollide");

                    if v137 == nil then
                        v137 = false;
                    end;

                    if v137 or p136:CanCollideWith(part) then
                        if not RayFilter.Allows(craterOrigin, nil, p136) then
                            return;
                        end;

                        u135:Disconnect();
                        playFrom(u118, u128, (folderOf(u118, "EmitOnImpact")));
                    end;
                end;
            end);
            table.insert(u118.connections, u135);
        end;

        u1.Kit.Children(u128.state);
    end;
end;

function u1.Prepare(u138) -- Line: 292
    -- upvalues: voidMade (copy), originOf (copy), EffectMath (copy), nearbyParts (copy)
    local source = u138.source;
    local v139 = source.Parent and (source.Parent.Name or "Rings") or "Rings";

    if (v139 == "Lines" and "Lines" or (v139 == "Debris" and "Debris" or "Rings")) ~= "Debris" or voidMade(source) then
        return;
    end;

    pcall(function() -- Line: 295
        -- upvalues: originOf (ref), source (copy), EffectMath (ref), u138 (copy), nearbyParts (ref)
        local v140 = originOf(source);
        local v141 = EffectMath.Origin(v140);
        u138.emitNearby = nearbyParts(source, v140, v141);
        u138.emitFrame = v141;
    end);
end;

function u1.Create(p142) -- Line: 303
    -- upvalues: voidMade (copy), originOf (copy), rayParams (copy), EffectMath (copy), spawnRing (copy), nearbyParts (copy), spawnDebris (copy)
    local source = p142.source;
    p142.managed = true;
    p142.voidMade = voidMade(source);
    p142.finishPlayed = not p142.voidMade;
    p142.craterOrigin = originOf(source);
    local v143 = source.Parent and (source.Parent.Name or "Rings") or "Rings";
    p142.mode = v143 == "Lines" and "Lines" or (v143 == "Debris" and "Debris" or "Rings");
    p142.rocks = {};
    p142.physics = {};
    p142.connections = {};
    p142.kept = {};

    if p142.mode ~= "Rings" then
        for _, v in p142.mode == "Debris" and ({ "EmitOnFinish", "EmitOnImpact" } or { "EmitOnFinish" }) or { "EmitOnFinish" } do
            local v144 = source:FindFirstChild(v);

            if v144 and (v144:IsA("Folder") and #v144:GetChildren() > 0) then
                p142.kept[v] = v144:Clone();
            end;
        end;
    end;

    p142.random = Random.new((math.floor(p142.seed * 1000000)));
    p142.params = rayParams(p142.craterOrigin);
    p142.frame = p142.emitFrame or EffectMath.Origin(p142.craterOrigin);
    p142.origin = p142.frame;
    p142.clock = 0;
    p142.holder = Instance.new("Folder");
    p142.holder.Name = "VoidEmitterDebris";
    p142.holder.Parent = p142.folder;

    if p142.mode == "Rings" then
        spawnRing(p142);
    elseif p142.mode == "Debris" then
        p142.nearby = p142.emitNearby or nearbyParts(source, p142.craterOrigin, p142.frame);
        spawnDebris(p142);
    else
        local frame = p142.frame;
        local v145 = EffectMath.Number(source, "Scale_Start", 1);
        p142.lineStart = frame;
        p142.lineTotal = 0;
        p142.lineWait = 0;
        p142.lineScale = v145;
    end;

    p142.emitFrame = nil;
    p142.emitNearby = nil;
end;

local function eased(p146, p147, p148, p149) -- Line: 336
    -- upvalues: EffectMath (copy), Get (copy)
    return EffectMath.Ease(Get(p146, p147), p148 / math.max(1e-6, p149), nil, nil, EffectMath.OUT_CUBIC);
end;

local function updateRock(p150, p151, p152) -- Line: 341
    -- upvalues: playFrom (copy), folderOf (copy), Get (copy), eased (copy), EffectMath (copy), u1 (copy)
    local source = p150.source;
    local part = p151.part;
    local v153 = p150.clock - p151.born;
    local v154 = p150.mode == "Debris";

    if p152 then
        p151.sized = nil;
        p151.placed = nil;

        if p151.ending then
            p151.ending.done = {};
        end;
    end;

    if not p151.ending and p151.lifetime <= v153 then
        p151.ending = {
            size = part.Size,
            transparency = part.Transparency,
            offset = p151.offset,
            done = {}
        };

        if p150.mode ~= "Rings" then
            playFrom(p150, p151, (folderOf(p150, "EmitOnFinish")));
        end;
    end;

    if p151.ending then
        local v155 = v153 - p151.lifetime;
        local ending = p151.ending;
        local done = ending.done;
        local size = p151.size;
        local v156 = Get(source, "SizeScaleEnd");
        local v157 = size * (typeof(v156) == "Vector3" and v156 and v156 or Vector3.new(0, 0, 0));

        if not done.size and ending.size ~= v157 then
            local v158 = v154 and "Size_Curve" or (Get(source, "Size_End_Curve") == nil and "Size_Curve" or "Size_End_Curve");
            local v159 = v154 and EffectMath.Number(source, "Size_Duration", 0.5);

            if not v159 then
                local v160 = Get(source, "Size_End_Duration");

                if v160 == nil then
                    v160 = Get(source, "Size_Duration");
                end;

                v159 = v160 == nil and 0.5 or v160;
            end;

            part.Size = ending.size:Lerp(v157, eased(source, v158, v155, v159));
            done.size = v159 <= v155;
        end;

        if not (v154 or done.offset) then
            local v161 = Get(source, "PartOffset");
            local v162 = typeof(v161) == "Vector3" and v161 and v161 or Vector3.new(0, 0, 0);
            local v163 = Get(source, "Offset_End");
            local v164 = typeof(v163) == "Vector3" and v163 and v163 or v162;

            if ending.offset ~= v164 then
                local v165 = EffectMath.Number(source, "Offset_End_Duration", 0.5);
                part.CFrame = CFrame.new(ending.offset:Lerp(v164, eased(source, "Offset_End_Curve", v155, v165))) * p151.turn;
                done.offset = v165 <= v155;
            end;
        end;

        local v166 = EffectMath.Number(source, "Transparency_End", v154 and 1 or 0);

        if not done.transparency and ending.transparency ~= v166 then
            local v167 = EffectMath.Number(source, "Transparency_Duration", 0.5);
            part.Transparency = EffectMath.Lerp(ending.transparency, v166, eased(source, "Transparency_Curve", v155, v167));
            done.transparency = v167 <= v155;
        end;
    elseif not v154 then
        if not p151.sized then
            local v168 = Get(source, "Size_Start_Duration");

            if v168 == nil then
                v168 = Get(source, "Size_Duration");
            end;

            local v169 = v168 == nil and 0.5 or v168;
            local size = p151.size;
            local v170 = Get(source, "SizeScaleStart");
            local v171 = size * (typeof(v170) == "Vector3" and v170 and v170 or Vector3.new(0, 0, 0));

            if v171 ~= p151.size then
                v171 = v171:Lerp(p151.size, eased(source, Get(source, "Size_Start_Curve") == nil and "Size_Curve" or "Size_Start_Curve", v153, v169));
            end;

            part.Size = v171;
            p151.sized = v171 == p151.size and true or v169 <= v153;
        end;

        if not p151.placed then
            local v172 = Get(source, "PartOffset");
            local v173 = typeof(v172) == "Vector3" and v172 and v172 or Vector3.new(0, 0, 0);
            local v174 = Get(source, "Offset_Start");
            local v175 = typeof(v174) == "Vector3" and v174 and v174 or v173;
            local v176 = Get(source, "PartOffset");
            local v177 = typeof(v176) == "Vector3" and v176 and v176 or Vector3.new(0, 0, 0);
            local v178 = Get(source, "BaseOffset");
            local v179 = typeof(v178) == "Vector3" and v178 and v178 or v177;
            local v180 = EffectMath.Number(source, "Offset_Start_Duration", 0.5);
            local v181;

            if v175 == v179 then
                v181 = v175;
            else
                p151.offset = v175:Lerp(v179, eased(source, "Offset_Start_Curve", v153, v180));
                v181 = p151.offset;
            end;

            part.CFrame = CFrame.new(v181) * p151.turn;
            p151.placed = v175 == v179 and true or v180 <= v153;
        end;
    end;

    for _, v in p151.followers or {} do
        if v.Parent then
            local CFrame2 = part.CFrame;
            v.Size = part.Size;
            v.CFrame = CFrame2;
        end;
    end;

    p151.state.age = v153;
    u1.Kit.UpdateChildren(p151.state);
end;

function u1.Update(p182, p183, p184, p185) -- Line: 409
    -- upvalues: rayParams (copy), EffectMath (copy), spawnLine (copy), RunService (copy), updateRock (copy), u1 (copy), following (copy)
    local source = p182.source;
    local v186 = p185 or p183;
    p182.clock = p182.clock + v186;

    if p184 then
        p182.params = rayParams(p182.craterOrigin);
    end;

    if p182.mode == "Lines" then
        local math_max_ret = math.max(0.001, EffectMath.Number(source, "Duration", 1));
        local v187 = EffectMath.Number(source, "FixedAmount", 0);
        local math_clamp_ret = math.clamp(p182.clock / math_max_ret, 0, 1);
        local v188 = EffectMath.Number(source, "Rate_Start", 30);
        local v189 = EffectMath.Number(source, "Rate_End", 30);

        if v187 > 0 then
            v188 = v187 / math_max_ret;
            v189 = v187 / math_max_ret;
        end;

        local v190 = v188 == v189 and v188 and v188 or EffectMath.Lerp(v188, v189, EffectMath.Curve(source, "Rate", math_clamp_ret, EffectMath.OUT_CUBIC));
        local v191 = EffectMath.Number(source, "Scale_Start", 1);
        local v192 = EffectMath.Number(source, "Scale_End", 1);
        p182.lineScale = v191 == v192 and v191 and v191 or EffectMath.Lerp(v191, v192, EffectMath.Curve(source, "Scale", math_clamp_ret, EffectMath.OUT_CUBIC));

        if p182.clock - v186 < math_max_ret and v190 > 0 then
            p182.lineWait = p182.lineWait + v186;
            local v193 = 1 / v190;
            local v194 = math_max_ret * v190;

            if v193 <= p182.lineWait and p182.lineTotal < v194 then
                for i = 1, p182.lineWait // v193 do
                    if v194 <= p182.lineTotal or #p182.rocks >= 2000 then
                        break;
                    end;

                    p182.lineTotal = p182.lineTotal + 1;

                    if not spawnLine(p182, p182.lineTotal, v194) then
                        p182.lineWait = 0;
                        break;
                    end;

                    local _ = i;
                end;

                p182.lineWait = p182.lineWait % v193;
            end;
        end;
    end;

    if #p182.physics > 0 and not RunService:IsRunning() then
        pcall(workspace.StepPhysics, workspace, v186, p182.physics);
    end;

    local v195;

    if p184 == true then
        v195 = true;
    elseif type(p184) == "table" then
        v195 = p184[source] ~= nil;
    else
        v195 = false;
    end;

    for _, v in p182.rocks do
        if v.part.Parent then
            updateRock(p182, v, v195);
        end;
    end;

    local v196 = 0;

    for _, v in p182.rocks do
        local v197 = v.born + u1.Kit.Tail(v.state);
        v196 = math.max(v196, v197);
    end;

    local clock = p182.clock;
    local v198 = u1.Duration(source, nil, p182.mode);
    local v199;

    if math.max(v198, v196) <= clock then
        v199 = not following(p182);
    else
        v199 = false;
    end;

    p182.ready = v199;
end;

function u1.Remove(p200) -- Line: 446
    -- upvalues: u1 (copy)
    for _, v in p200.connections or {} do
        v:Disconnect();
    end;

    for _, v in p200.rocks or {} do
        u1.Kit.Forget(v.map);
    end;

    for _, v in p200.kept or {} do
        v:Destroy();
    end;

    p200.kept = nil;
end;

return u1;