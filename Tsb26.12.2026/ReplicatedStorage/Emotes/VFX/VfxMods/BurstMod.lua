-- ModuleScript: BurstMod
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/BurstMod

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local Random_new_ret = Random.new();

local function choose(p1: number, p2: number) -- Line: 92
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextNumber(p1, p2);
end;

local function unitXZ(p3: vector) -- Line: 96
    local Vector3_new_ret = Vector3.new(p3.X, 0, p3.Z);
    local Magnitude = Vector3_new_ret.Magnitude;

    return Magnitude > 1e-6 and Vector3_new_ret / Magnitude or Vector3.new(1, 0, 0);
end;

local function quadBezier(p4: vector, p5: vector, p6: vector, p7: number) -- Line: 102
    local v8 = 1 - p7;

    return p4 * (v8 * v8) + p5 * (v8 * 2 * p7) + p6 * (p7 * p7);
end;

local function quadBezierDeriv(p9: vector, p10: vector, p11: vector, p12: number) -- Line: 107
    return (1 - p12) * 2 * (p10 - p9) + p12 * 2 * (p11 - p10);
end;

local function rayDown(p13: vector, p14: number, p15: userdata?) -- Line: 112
    return workspace:Raycast(p13, Vector3.new(0, -p14, 0), p15);
end;

local function rayDownAround(p16: vector, p17: number, p18: number, p19: userdata?) -- Line: 116
    return workspace:Raycast(p16 + Vector3.new(0, p17, 0), Vector3.new(0, -p17 - p18, 0), p19);
end;

local function ensureTrail(p20: userdata) -- Line: 121
    local v21 = {};

    for _, descendant in ipairs(p20:GetDescendants()) do
        if descendant:IsA("Trail") then
            table.insert(v21, descendant);
        end;
    end;

    if #v21 == 0 then
        return;
    end;

    local TrailAttachment0 = p20:FindFirstChild("TrailAttachment0");
    local TrailAttachment1 = p20:FindFirstChild("TrailAttachment1");

    if not TrailAttachment0 then
        TrailAttachment0 = Instance.new("Attachment");
        TrailAttachment0.Name = "TrailAttachment0";
        TrailAttachment0.Parent = p20;
    end;

    if not TrailAttachment1 then
        TrailAttachment1 = Instance.new("Attachment");
        TrailAttachment1.Name = "TrailAttachment1";
        TrailAttachment1.Parent = p20;
    end;

    local v22 = p20.Size * 0.5;
    TrailAttachment0.Position = Vector3.new(0, v22.Y - 0.01, 0);
    TrailAttachment1.Position = Vector3.new(0, -v22.Y + 0.01, 0);

    for _, v in ipairs(v21) do
        if not v.Attachment0 then
            v.Attachment0 = TrailAttachment0;
        end;

        if not v.Attachment1 then
            v.Attachment1 = TrailAttachment1;
        end;
    end;
end;

local function cloneOrBuild(p23: userdata?, p24: number, p25: number, p26: string?) -- Line: 143
    -- upvalues: ensureTrail (copy)
    local v27;

    if p23 then
        v27 = p23:Clone();
        v27.Parent = workspace.Thrown;
        v27.Size = Vector3.new(p24, p24, p24);
    else
        v27 = Instance.new("Part");
        v27.Shape = Enum.PartType.Block;
        v27.Size = Vector3.new(p24, p24, p24);
        v27.TopSurface = Enum.SurfaceType.Smooth;
        v27.BottomSurface = Enum.SurfaceType.Smooth;
        v27.Name = "VFX_Cube";
        v27.Parent = workspace.Thrown;
    end;

    game.Debris:AddItem(v27, 25);
    v27.Transparency = p25;
    v27.Anchored = true;
    v27.CanCollide = false;

    if p26 then
        v27.CollisionGroup = p26;
    end;

    ensureTrail(v27);

    return v27;
end;

local function outwardLanding(p28: vector, p29: vector, p30: number, p31: number, p32: number, p33: userdata?) -- Line: 171
    -- upvalues: Random_new_ret (copy)
    local v34 = p28 - p29;
    local Vector3_new_ret = Vector3.new(v34.X, 0, v34.Z);
    local Magnitude = Vector3_new_ret.Magnitude;
    local v35 = Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793);
    local Unit = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v35):VectorToWorldSpace(Magnitude > 1e-6 and Vector3_new_ret / Magnitude or Vector3.new(1, 0, 0)).Unit;
    local v36 = p28 + (Unit.Magnitude < 1e-6 and Vector3.new(1, 0, 0) or Unit) * Random_new_ret:NextNumber(p30, p31);
    local v37 = workspace:Raycast(v36 + Vector3.new(0, 120, 0), Vector3.new(0, -120 - p32, 0), p33);

    if v37 then
        return v37.Position, v37.Normal, v37.Instance;
    end;

    return v36, Vector3.new(0, 1, 0), nil;
end;

local function controlPoint(p38: vector, p39: vector, p40: number) -- Line: 188
    return (p38 + p39) * 0.5 + Vector3.new(0, p40, 0);
end;

local function randomOrientation() -- Line: 192
    -- upvalues: Random_new_ret (copy), choose (copy)
    return CFrame.fromEulerAnglesXYZ(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), choose(-3.141592653589793, 3.141592653589793));
end;

local function rotationOnly(p41) -- Line: 197
    return CFrame.fromMatrix(Vector3.new(0, 0, 0), p41.XVector, p41.YVector, p41.ZVector);
end;

local function isValidPart(p42: userdata?) -- Line: 201
    local v43;

    if p42 == nil or p42.Parent == nil then
        v43 = false;
    else
        v43 = p42:IsDescendantOf(workspace);
    end;

    return v43;
end;

local function startGhostVelocity(p44: table, p45: vector, p46: vector, p47: number, p48: vector, p49: table) -- Line: 233
    -- upvalues: Random_new_ret (copy)
    local v50 = p46.Magnitude > 1e-6 and p46.Unit or Vector3.new(-0, -1, -0);
    local _ = p48.Magnitude > 0 and p48.Unit;
    local v51;

    if p49.ghostDistanceMin == nil then
        v51 = false;
    else
        v51 = p49.ghostDistanceMax ~= nil;
    end;

    p44.ghostDistMode = v51;

    if v51 then
        local math_max_ret = math.max(0.01, p49.ghostDistanceMin);
        p44.ghostRemainingDist = Random_new_ret:NextNumber(math_max_ret, (math.max(math_max_ret, p49.ghostDistanceMax)));
    else
        local v52 = p49.ghostSecondsMin or 0.25;
        p44.ghostSecondsLeft = Random_new_ret:NextNumber(v52, (math.max(v52 + 0.001, p49.ghostSecondsMax or 0.6)));
        local ghostSpeedMin = p49.ghostSpeedMin;
        local ghostSpeedMax = p49.ghostSpeedMax;

        if ghostSpeedMin == nil or ghostSpeedMax == nil then
            p44.ghostSpeed = math.clamp(p47, 0.01, 500);
        else
            p44.ghostSpeed = Random_new_ret:NextNumber(ghostSpeedMin, (math.max(ghostSpeedMin, ghostSpeedMax)));
        end;
    end;

    p44.phase = "ghost";
    p44.part.CanCollide = false;
    p44.ghostDir = v50;
    local part = p44.part;
    local CFrame_new_ret = CFrame.new(p45 + v50 * 0.03);
    local CFrame2 = p44.part.CFrame;
    part.CFrame = CFrame_new_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame2.XVector, CFrame2.YVector, CFrame2.ZVector);
end;

local function finishShard(p53: table) -- Line: 271
    p53.part.Anchored = p53.anchorOnLand;
    p53.part.CanCollide = p53.canCollideOnLand;
    p53.phase = "done";
end;

return {
    Spawn = function(u54: table) -- Line: 277, Name: spawnBurst
        -- upvalues: Random_new_ret (copy), cloneOrBuild (copy), outwardLanding (copy), choose (copy), RunService (copy), startGhostVelocity (copy), Debris (copy)
        local v55 = u54.raycastDownMax or 1000;
        local v56 = u54.radiusMin or 6;
        local math_max_ret = math.max(u54.radiusMax or 18, v56 + 0.01);
        local v57 = u54.arcHeightMin or 6;
        local math_max_ret2 = math.max(u54.arcHeightMax or 14, v57 + 0.01);
        local v58 = u54.durationMin or 0.45;
        local math_max_ret3 = math.max(u54.durationMax or 0.95, v58 + 0.01);
        local v59 = u54.sizeMin or 0.6;
        local math_max_ret4 = math.max(u54.sizeMax or 2, v59 + 0.01);
        local v60 = u54.transparency or 0;
        local v61;

        if u54.canCollideInFlight == nil then
            v61 = false;
        else
            v61 = u54.canCollideInFlight or false;
        end;

        local v62 = u54.canCollideOnLand == nil and true or (u54.canCollideOnLand or true);
        local v63 = u54.anchorOnLand == nil and true or (u54.anchorOnLand or true);
        local v64 = u54.randomSpawnOrientation == nil and true or (u54.randomSpawnOrientation or true);
        local v65 = u54.spinDuringFlight == nil and true or (u54.spinDuringFlight or true);
        local v66 = u54.spinSpeedMin or 2;
        local math_max_ret5 = math.max(u54.spinSpeedMax or 6, v66 + 0.001);
        local v67 = u54.copyFloorAppearance == nil and true or (u54.copyFloorAppearance or true);
        local v68 = u54.cleanupAfter or 8;
        local u69 = u54.maxFlightSeconds or 2.5;
        local v70;

        if u54.ghostThroughOnLand == nil then
            v70 = false;
        else
            v70 = u54.ghostThroughOnLand or false;
        end;

        local math_floor_ret = math.floor(u54.amount);
        local math_max_ret6 = math.max(0, math_floor_ret);

        if math_max_ret6 == 0 then
            return;
        end;

        local origin = u54.origin;
        local raycastParams = u54.raycastParams;
        local v71 = workspace:Raycast(origin, Vector3.new(0, -v55, 0), raycastParams);

        if not v71 then
            return;
        end;

        local v72 = v71.Position + v71.Normal * 0.05;
        local Vector3_new_ret = Vector3.new(origin.X, v72.Y, origin.Z);
        local u73 = {};

        for i = 1, math_max_ret6 do
            local v74 = Random_new_ret:NextNumber(v59, math_max_ret4);
            local v75 = cloneOrBuild(u54.templatePart, v74, v60, u54.collisionGroup);
            v75.CanCollide = v61;
            local v76, v77, v78 = outwardLanding(v72, Vector3_new_ret, v56, math_max_ret, v55, raycastParams);
            local v79 = Random_new_ret:NextNumber(1.5, 3);
            local v80 = v72 + Vector3.new(0, v79, 0);
            local v81 = Random_new_ret:NextNumber(v57, math_max_ret2);
            local v82 = (v80 + v76) * 0.5 + Vector3.new(0, v81, 0);
            local v83 = Random_new_ret:NextNumber(v58, math_max_ret3);
            local v84 = 1 / math.max(0.004166666666666667, v83);
            v75.CFrame = v64 and CFrame.fromEulerAnglesXYZ(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), choose(-3.141592653589793, 3.141592653589793)) + v80 or CFrame.new(v80);
            local v85;

            if v67 then
                local v86;

                if v71.Instance and v71.Instance:IsA("BasePart") then
                    v86 = v71.Instance or nil;
                else
                    v86 = nil;
                end;

                if v86 then
                    if v86.Material == Enum.Material.Grass then
                        v75.Material = game.Workspace.Preload.Dirt.Material;
                        v75.Color = game.Workspace.Preload.Dirt.Color;
                    else
                        v75.Material = v86.Material;
                        v75.Color = v86.Color;
                    end;
                end;

                v85 = i;

                for _, descendant in pairs(v75:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Color = ColorSequence.new(v75.Color);
                    end;
                end;
            else
                v85 = i;
            end;

            local v87 = Random_new_ret:NextNumber(v66, math_max_ret5) * (Random_new_ret:NextNumber() < 0.5 and -1 or 1);
            local v88 = Random_new_ret:NextNumber(v66, math_max_ret5) * (Random_new_ret:NextNumber() < 0.5 and -1 or 1);
            local v89 = Random_new_ret:NextNumber(v66, math_max_ret5);
            local v90 = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
            local v91 = {
                t = 0,
                elapsed = 0,
                ghostDistMode = false,
                ghostRemainingDist = 0,
                ghostSecondsLeft = 0,
                ghostSpeed = 0,
                ghostDir = Vector3.new(-0, -1, -0),
                phase = "air",
                part = v75,
                p0 = v80,
                p1 = v82,
                p2 = v76,
                tSpeed = v84,
                spin = Vector3.new(v87, v88, v89 * v90),
                spinDuring = v65,
                onLand = u54.onLand,
                canCollideOnLand = v62,
                anchorOnLand = v63,
                landTarget = v76,
                landNormal = v77,
                landHit = v78,
                cleanupAfter = v68,
                ghostEnabled = v70
            };
            table.insert(u73, v91);
        end;

        local u92 = nil;
        u92 = RunService.Heartbeat:Connect(function(u93) -- Line: 387
            -- upvalues: u73 (copy), u92 (ref), raycastParams (copy), u54 (copy), startGhostVelocity (ref), Debris (ref), u69 (copy)
            if #u73 == 0 then
                if u92 then
                    u92:Disconnect();
                end;

                return;
            end;

            for i = #u73, 1, -1 do
                local u94 = u73[i];
                local part = u94.part;
                local v95;

                if part == nil or part.Parent == nil then
                    v95 = false;
                else
                    v95 = part:IsDescendantOf(workspace);
                end;

                local v96;

                if v95 then
                    local success, result = pcall(function() -- Line: 400
                        -- upvalues: u94 (copy), u93 (copy), raycastParams (ref), u54 (ref), startGhostVelocity (ref), Debris (ref), u73 (ref), i (copy), u69 (ref)
                        if u94.phase == "air" then
                            local v97 = u94;
                            v97.elapsed = v97.elapsed + u93;
                            local v98 = u94;
                            v98.t = v98.t + u94.tSpeed * u93;
                            local math_clamp_ret = math.clamp(u94.t, 0, 1);
                            local v99 = 1 - math_clamp_ret;
                            local v100 = u94.p0 * (v99 * v99) + u94.p1 * (v99 * 2 * math_clamp_ret) + u94.p2 * (math_clamp_ret * math_clamp_ret);

                            if v100 ~= v100 then
                                v100 = u94.landTarget;
                                math_clamp_ret = 1;
                            end;

                            local CFrame2 = u94.part.CFrame;
                            local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame2.XVector, CFrame2.YVector, CFrame2.ZVector);

                            if u94.spinDuring and u94.spin.Magnitude > 0 then
                                CFrame_fromMatrix_ret = CFrame_fromMatrix_ret * CFrame.fromAxisAngle(Vector3.new(1, 0, 0), u94.spin.X * u93) * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), u94.spin.Y * u93) * CFrame.fromAxisAngle(Vector3.new(0, 0, 1), u94.spin.Z * u93);
                            end;

                            u94.part.CFrame = CFrame.new(v100) * CFrame_fromMatrix_ret;

                            if math_clamp_ret >= 0.6 then
                                local u101 = workspace:Raycast(v100 + Vector3.new(0, 2, 0), Vector3.new(0, -6, 0), raycastParams);

                                if u101 and (v100.Y - u101.Position.Y <= u94.part.Size.Y * 0.5 + 0.08 or math_clamp_ret >= 1) then
                                    if u54.copyFloorAppearance ~= false and (u101.Instance and u101.Instance:IsA("BasePart")) then
                                        local Instance2 = u101.Instance;
                                        u94.part.Material = Instance2.Material;
                                        u94.part.Color = Instance2.Color;
                                    end;

                                    if u94.onLand then
                                        task.spawn(function() -- Line: 432
                                            -- upvalues: u94 (ref), u101 (copy)
                                            local success, result = pcall(u94.onLand, u94.part, u101.Position, u101.Normal, u101.Instance);

                                            if not success then
                                                warn("BezierBurst onLand error: ", result);
                                            end;
                                        end);
                                    end;

                                    if u94.ghostEnabled then
                                        local p1 = u94.p1;
                                        local v102 = ((1 - math_clamp_ret) * 2 * (p1 - u94.p0) + math_clamp_ret * 2 * (u94.p2 - p1)) * u94.tSpeed;
                                        local Magnitude = v102.Magnitude;
                                        startGhostVelocity(u94, u101.Position, Magnitude > 1e-6 and (v102 / Magnitude or Vector3.new(-0, -1, -0)) or Vector3.new(-0, -1, -0), Magnitude, u101.Normal, u54);

                                        return;
                                    end;

                                    local part2 = u94.part;
                                    local CFrame_new_ret = CFrame.new(u101.Position + u101.Normal * (u94.part.Size.Y * 0.5 + 0.02));
                                    local CFrame3 = u94.part.CFrame;
                                    part2.CFrame = CFrame_new_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame3.XVector, CFrame3.YVector, CFrame3.ZVector);
                                    local v103 = u94;
                                    v103.part.Anchored = v103.anchorOnLand;
                                    v103.part.CanCollide = v103.canCollideOnLand;
                                    v103.phase = "done";

                                    if u94.cleanupAfter and u94.cleanupAfter > 0 then
                                        Debris:AddItem(u94.part, u94.cleanupAfter);
                                    end;

                                    table.remove(u73, i);

                                    return;
                                end;
                            end;

                            if math_clamp_ret >= 1 or u69 <= u94.elapsed then
                                if u94.onLand then
                                    task.spawn(function() -- Line: 463
                                        -- upvalues: u94 (ref)
                                        local success, result = pcall(u94.onLand, u94.part, u94.landTarget, u94.landNormal, u94.landHit);

                                        if not success then
                                            warn("BezierBurst onLand error: ", result);
                                        end;
                                    end);
                                end;

                                if u94.ghostEnabled then
                                    local p1 = u94.p1;
                                    local v104 = math_clamp_ret >= 1 and 1 or math_clamp_ret;
                                    local v105 = ((1 - v104) * 2 * (p1 - u94.p0) + v104 * 2 * (u94.p2 - p1)) * u94.tSpeed;
                                    local Magnitude = v105.Magnitude;
                                    startGhostVelocity(u94, u94.landTarget, Magnitude > 1e-6 and (v105 / Magnitude or Vector3.new(-0, -1, -0)) or Vector3.new(-0, -1, -0), Magnitude, u94.landNormal.Magnitude > 0 and u94.landNormal or Vector3.new(0, 1, 0), u54);

                                    return;
                                end;

                                local part2 = u94.part;
                                local CFrame_new_ret = CFrame.new(u94.landTarget + u94.landNormal * (u94.part.Size.Y * 0.5 + 0.02));
                                local CFrame3 = u94.part.CFrame;
                                part2.CFrame = CFrame_new_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame3.XVector, CFrame3.YVector, CFrame3.ZVector);
                                local v106 = u94;
                                v106.part.Anchored = v106.anchorOnLand;
                                v106.part.CanCollide = v106.canCollideOnLand;
                                v106.phase = "done";

                                if u94.cleanupAfter and u94.cleanupAfter > 0 then
                                    Debris:AddItem(u94.part, u94.cleanupAfter);
                                end;

                                table.remove(u73, i);
                            end;
                        elseif u94.phase == "ghost" then
                            local CFrame2 = u94.part.CFrame;
                            local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame2.XVector, CFrame2.YVector, CFrame2.ZVector);

                            if u94.spinDuring and u94.spin.Magnitude > 0 then
                                CFrame_fromMatrix_ret = CFrame_fromMatrix_ret * CFrame.fromAxisAngle(Vector3.new(1, 0, 0), u94.spin.X * u93) * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), u94.spin.Y * u93) * CFrame.fromAxisAngle(Vector3.new(0, 0, 1), u94.spin.Z * u93);
                            end;

                            local Position = u94.part.Position;

                            if u94.ghostDistMode then
                                local math_max_ret7 = math.max(0.01, u94.ghostSpeed > 0 and u94.ghostSpeed or 60);
                                local math_min_ret = math.min(u94.ghostRemainingDist, math_max_ret7 * u93);
                                local v107 = u94;
                                v107.ghostRemainingDist = v107.ghostRemainingDist - math_min_ret;
                                u94.part.CFrame = CFrame.new(Position + u94.ghostDir * math_min_ret) * CFrame_fromMatrix_ret;

                                if u94.ghostRemainingDist <= 0 then
                                    local v108 = u94;
                                    v108.part.Anchored = v108.anchorOnLand;
                                    v108.part.CanCollide = v108.canCollideOnLand;
                                    v108.phase = "done";

                                    if u94.cleanupAfter and u94.cleanupAfter > 0 then
                                        Debris:AddItem(u94.part, u94.cleanupAfter);
                                    end;

                                    table.remove(u73, i);
                                end;
                            else
                                local v109 = (u94.ghostSpeed > 0 and u94.ghostSpeed or 60) * u93;
                                local v110 = u94;
                                v110.ghostSecondsLeft = v110.ghostSecondsLeft - u93;
                                u94.part.CFrame = CFrame.new(Position + u94.ghostDir * v109) * CFrame_fromMatrix_ret;

                                if u94.ghostSecondsLeft <= 0 then
                                    local v111 = u94;
                                    v111.part.Anchored = v111.anchorOnLand;
                                    v111.part.CanCollide = v111.canCollideOnLand;
                                    v111.phase = "done";

                                    if u94.cleanupAfter and u94.cleanupAfter > 0 then
                                        Debris:AddItem(u94.part, u94.cleanupAfter);
                                    end;

                                    table.remove(u73, i);
                                end;
                            end;
                        end;
                    end);

                    if success then
                        v96 = i;
                    else
                        warn("BezierBurst flight error: ", result);
                        local v112;

                        if u73[i] then
                            v112 = u73[i].part or nil;
                        else
                            v112 = nil;
                        end;

                        local v113;

                        if v112 == nil or v112.Parent == nil then
                            v113 = false;
                        else
                            v113 = v112:IsDescendantOf(workspace);
                        end;

                        if v113 then
                            v112.Anchored = true;
                            v112.CanCollide = true;
                            Debris:AddItem(v112, 2);
                        end;

                        table.remove(u73, i);
                        v96 = i;
                    end;
                else
                    table.remove(u73, i);
                    v96 = i;
                end;
            end;
        end);
    end
};