-- ModuleScript: Burst
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/BulletsOfDoom/Burst

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local Random_new_ret = Random.new();

local function choose(p1: number, p2: number) -- Line: 79
    -- upvalues: Random_new_ret (copy)
    return Random_new_ret:NextNumber(p1, p2);
end;

local function unitXZ(p3: vector) -- Line: 83
    local Vector3_new_ret = Vector3.new(p3.X, 0, p3.Z);
    local Magnitude = Vector3_new_ret.Magnitude;

    return Magnitude > 1e-6 and Vector3_new_ret / Magnitude or Vector3.new(1, 0, 0);
end;

local function quadBezier(p4: vector, p5: vector, p6: vector, p7: number) -- Line: 89
    local v8 = 1 - p7;

    return p4 * (v8 * v8) + p5 * (v8 * 2 * p7) + p6 * (p7 * p7);
end;

local function quadBezierDeriv(p9: vector, p10: vector, p11: vector, p12: number) -- Line: 94
    return (1 - p12) * 2 * (p10 - p9) + p12 * 2 * (p11 - p10);
end;

local function rayDown(p13: vector, p14: number, p15: userdata?) -- Line: 98
    return workspace:Raycast(p13, Vector3.new(0, -p14, 0), p15);
end;

local function rayDownAround(p16: vector, p17: number, p18: number, p19: userdata?) -- Line: 102
    return workspace:Raycast(p16 + Vector3.new(0, p17, 0), Vector3.new(0, -p17 - p18, 0), p19);
end;

local function ensureTrail(p20: userdata) -- Line: 106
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

local function cloneOrBuild(p23: userdata?, p24: number, p25: number, p26: string?) -- Line: 128
    -- upvalues: ensureTrail (copy)
    local v27;

    if p23 then
        v27 = p23:Clone();
        v27.Parent = workspace:FindFirstChild("Effects") or workspace;
        v27.Size = Vector3.new(p24, p24, p24);
    else
        v27 = Instance.new("Part");
        v27.Shape = Enum.PartType.Block;
        v27.Size = Vector3.new(p24, p24, p24);
        v27.TopSurface = Enum.SurfaceType.Smooth;
        v27.BottomSurface = Enum.SurfaceType.Smooth;
        v27.Name = "VFX_Cube";
        v27.Parent = workspace:FindFirstChild("Effects") or workspace;
    end;

    v27.Transparency = p25;
    v27.Anchored = true;
    v27.CanCollide = false;

    if p26 then
        v27.CollisionGroup = p26;
    end;

    ensureTrail(v27);

    return v27;
end;

local function outwardLanding(p28: vector, p29: vector, p30: number, p31: number, p32: number, p33: userdata?, p34: vector?, p35: number?) -- Line: 154
    -- upvalues: Random_new_ret (copy)
    local v36;

    if p34 and (p35 and p35 < 360) then
        local Vector3_new_ret = Vector3.new(p34.X, 0, p34.Z);
        local Magnitude = Vector3_new_ret.Magnitude;
        local math_rad_ret = math.rad(p35 / 2);
        local v37 = Random_new_ret:NextNumber(-math_rad_ret, math_rad_ret);
        v36 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v37):VectorToWorldSpace(Magnitude > 1e-6 and Vector3_new_ret / Magnitude or Vector3.new(1, 0, 0)).Unit;
    else
        local v38 = p28 - p29;
        local Vector3_new_ret = Vector3.new(v38.X, 0, v38.Z);
        local Magnitude = Vector3_new_ret.Magnitude;
        local v39 = Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793);
        v36 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), v39):VectorToWorldSpace(Magnitude > 1e-6 and Vector3_new_ret / Magnitude or Vector3.new(1, 0, 0)).Unit;
    end;

    local v40 = p28 + (v36.Magnitude < 1e-6 and Vector3.new(1, 0, 0) or v36) * Random_new_ret:NextNumber(p30, p31);
    local v41 = workspace:Raycast(v40 + Vector3.new(0, 120, 0), Vector3.new(0, -120 - p32, 0), p33);

    if v41 then
        return v41.Position, v41.Normal, v41.Instance;
    end;

    return v40, Vector3.new(0, 1, 0), nil;
end;

local function controlPoint(p42: vector, p43: vector, p44: number) -- Line: 191
    return (p42 + p43) * 0.5 + Vector3.new(0, p44, 0);
end;

local function rotationOnly(p45) -- Line: 195
    return CFrame.fromMatrix(Vector3.new(0, 0, 0), p45.XVector, p45.YVector, p45.ZVector);
end;

local function randomOrientation() -- Line: 199
    -- upvalues: Random_new_ret (copy), choose (copy)
    return CFrame.fromEulerAnglesXYZ(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), choose(-3.141592653589793, 3.141592653589793));
end;

local function isValidPart(p46: userdata?) -- Line: 203
    local v47;

    if p46 == nil or p46.Parent == nil then
        v47 = false;
    else
        v47 = p46:IsDescendantOf(workspace);
    end;

    return v47;
end;

local function startGhostVelocity(p48: table, p49: vector, p50: vector, p51: number, p52: vector, p53: table) -- Line: 227
    -- upvalues: Random_new_ret (copy)
    local v54 = p50.Magnitude > 1e-6 and p50.Unit or Vector3.new(-0, -1, -0);
    local v55;

    if p53.ghostDistanceMin == nil then
        v55 = false;
    else
        v55 = p53.ghostDistanceMax ~= nil;
    end;

    p48.ghostDistMode = v55;
    p48.ghostDir = v54;

    if v55 then
        local math_max_ret = math.max(0.01, p53.ghostDistanceMin or 5);
        p48.ghostRemainingDist = Random_new_ret:NextNumber(math_max_ret, (math.max(math_max_ret, p53.ghostDistanceMax or 10)));
        p48.ghostSecondsLeft = 0;
    else
        local v56 = p53.ghostSecondsMin or 0.25;
        p48.ghostSecondsLeft = Random_new_ret:NextNumber(v56, (math.max(v56 + 0.001, p53.ghostSecondsMax or 0.6)));
        p48.ghostRemainingDist = 0;

        if p53.ghostSpeedMin and p53.ghostSpeedMax then
            p48.ghostSpeed = Random_new_ret:NextNumber(p53.ghostSpeedMin, p53.ghostSpeedMax);
        else
            p48.ghostSpeed = math.clamp(p51, 0.01, 500);
        end;
    end;

    p48.phase = "ghost";
    p48.part.CanCollide = false;
    local part = p48.part;
    local CFrame_new_ret = CFrame.new(p49 + v54 * 0.03);
    local CFrame2 = p48.part.CFrame;
    part.CFrame = CFrame_new_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame2.XVector, CFrame2.YVector, CFrame2.ZVector);
end;

local function finishShard(p57: table) -- Line: 257
    p57.part.Anchored = p57.anchorOnLand;
    p57.part.CanCollide = p57.canCollideOnLand;
    p57.phase = "done";
end;

return {
    Spawn = function(u58: table) -- Line: 263, Name: spawnBurst
        -- upvalues: Random_new_ret (copy), cloneOrBuild (copy), outwardLanding (copy), choose (copy), RunService (copy), startGhostVelocity (copy), Debris (copy)
        local v59 = u58.raycastDownMax or 1000;
        local v60 = u58.radiusMin or 6;
        local math_max_ret = math.max(u58.radiusMax or 18, v60 + 0.01);
        local v61 = u58.arcHeightMin or 6;
        local math_max_ret2 = math.max(u58.arcHeightMax or 14, v61 + 0.01);
        local v62 = u58.durationMin or 0.45;
        local math_max_ret3 = math.max(u58.durationMax or 0.95, v62 + 0.01);
        local v63 = u58.sizeMin or 0.6;
        local math_max_ret4 = math.max(u58.sizeMax or 2, v63 + 0.01);
        local v64 = u58.transparency or 0;
        local v65;

        if u58.canCollideInFlight == nil then
            v65 = false;
        else
            v65 = u58.canCollideInFlight or false;
        end;

        local v66 = u58.canCollideOnLand == nil and true or (u58.canCollideOnLand or true);
        local v67 = u58.anchorOnLand == nil and true or (u58.anchorOnLand or true);
        local v68 = u58.randomSpawnOrientation == nil and true or (u58.randomSpawnOrientation or true);
        local v69 = u58.spinDuringFlight == nil and true or (u58.spinDuringFlight or true);
        local v70 = u58.spinSpeedMin or 2;
        local math_max_ret5 = math.max(u58.spinSpeedMax or 6, v70 + 0.001);
        local u71;

        if u58.copyFloorAppearance == nil then
            u71 = false;
        else
            u71 = u58.copyFloorAppearance or false;
        end;

        local v72 = u58.cleanupAfter or 8;
        local u73 = u58.maxFlightSeconds or 2.5;
        local v74;

        if u58.ghostThroughOnLand == nil then
            v74 = false;
        else
            v74 = u58.ghostThroughOnLand or false;
        end;

        local math_floor_ret = math.floor(u58.amount);
        local math_max_ret6 = math.max(0, math_floor_ret);

        if math_max_ret6 == 0 then
            return;
        end;

        local origin = u58.origin;
        local raycastParams = u58.raycastParams;
        local v75 = workspace:Raycast(origin, Vector3.new(0, -v59, 0), raycastParams);

        if not v75 then
            return;
        end;

        local v76 = v75.Position + v75.Normal * 0.05;
        local Vector3_new_ret = Vector3.new(origin.X, v76.Y, origin.Z);
        local u77 = {};

        for i = 1, math_max_ret6 do
            local v78 = Random_new_ret:NextNumber(v63, math_max_ret4);
            local v79 = cloneOrBuild(u58.templatePart, v78, v64, u58.collisionGroup);
            v79.CanCollide = v65;
            local v80, v81, v82 = outwardLanding(v76, Vector3_new_ret, v60, math_max_ret, v59, raycastParams, u58.direction, u58.spreadAngle);
            local v83 = Random_new_ret:NextNumber(1.5, 3);
            local v84 = v76 + Vector3.new(0, v83, 0);
            local v85 = Random_new_ret:NextNumber(v61, math_max_ret2);
            local v86 = (v84 + v80) * 0.5 + Vector3.new(0, v85, 0);
            local v87 = Random_new_ret:NextNumber(v62, math_max_ret3);
            local v88 = 1 / math.max(0.004166666666666667, v87);
            v79.CFrame = v68 and CFrame.fromEulerAnglesXYZ(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), choose(-3.141592653589793, 3.141592653589793)) + v84 or CFrame.new(v84);

            if u71 and v75.Instance:IsA("BasePart") then
                v79.Material = v75.Instance.Material;
                v79.Color = v75.Instance.Color;
            end;

            local v89 = Random_new_ret:NextNumber(v70, math_max_ret5) * (Random_new_ret:NextNumber() < 0.5 and -1 or 1);
            local v90 = Random_new_ret:NextNumber(v70, math_max_ret5) * (Random_new_ret:NextNumber() < 0.5 and -1 or 1);
            local v91 = Random_new_ret:NextNumber(v70, math_max_ret5);
            local v92 = Random_new_ret:NextNumber() < 0.5 and -1 or 1;
            local v93 = {
                t = 0,
                elapsed = 0,
                ghostDistMode = false,
                ghostRemainingDist = 0,
                ghostSecondsLeft = 0,
                ghostSpeed = 0,
                ghostDir = Vector3.new(-0, -1, -0),
                phase = "air",
                part = v79,
                p0 = v84,
                p1 = v86,
                p2 = v80,
                tSpeed = v88,
                spin = Vector3.new(v89, v90, v91 * v92),
                spinDuring = v69,
                onLand = u58.onLand,
                canCollideOnLand = v66,
                anchorOnLand = v67,
                landTarget = v80,
                landNormal = v81,
                landHit = v82,
                cleanupAfter = v72,
                ghostEnabled = v74
            };
            table.insert(u77, v93);
            local _ = i;
        end;

        local u94 = nil;
        u94 = RunService.Heartbeat:Connect(function(u95) -- Line: 349
            -- upvalues: u77 (copy), u94 (ref), raycastParams (copy), u71 (copy), startGhostVelocity (ref), u58 (copy), Debris (ref), u73 (copy)
            if #u77 == 0 then
                if u94 then
                    u94:Disconnect();
                end;

                return;
            end;

            for i = #u77, 1, -1 do
                local u96 = u77[i];
                local part = u96.part;
                local v97;

                if part == nil or part.Parent == nil then
                    v97 = false;
                else
                    v97 = part:IsDescendantOf(workspace);
                end;

                local v98;

                if v97 then
                    local success, result = pcall(function() -- Line: 356
                        -- upvalues: u96 (copy), u95 (copy), raycastParams (ref), u71 (ref), startGhostVelocity (ref), u58 (ref), Debris (ref), u77 (ref), i (copy), u73 (ref)
                        if u96.phase == "air" then
                            local v99 = u96;
                            v99.elapsed = v99.elapsed + u95;
                            local v100 = u96;
                            v100.t = v100.t + u96.tSpeed * u95;
                            local math_clamp_ret = math.clamp(u96.t, 0, 1);
                            local v101 = 1 - math_clamp_ret;
                            local v102 = u96.p0 * (v101 * v101) + u96.p1 * (v101 * 2 * math_clamp_ret) + u96.p2 * (math_clamp_ret * math_clamp_ret);
                            local CFrame2 = u96.part.CFrame;
                            local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame2.XVector, CFrame2.YVector, CFrame2.ZVector);

                            if u96.spinDuring then
                                CFrame_fromMatrix_ret = CFrame_fromMatrix_ret * CFrame.fromEulerAnglesXYZ(u96.spin.X * u95, u96.spin.Y * u95, u96.spin.Z * u95);
                            end;

                            u96.part.CFrame = CFrame.new(v102) * CFrame_fromMatrix_ret;

                            if math_clamp_ret >= 0.6 then
                                local v103 = workspace:Raycast(v102 + Vector3.new(0, 2, 0), Vector3.new(0, -6, 0), raycastParams);

                                if v103 and (v102.Y - v103.Position.Y <= u96.part.Size.Y * 0.5 + 0.08 or math_clamp_ret >= 1) then
                                    if u71 and v103.Instance:IsA("BasePart") then
                                        u96.part.Material = v103.Instance.Material;
                                        u96.part.Color = v103.Instance.Color;
                                    end;

                                    if u96.onLand then
                                        task.spawn(u96.onLand, u96.part, v103.Position, v103.Normal, v103.Instance);
                                    end;

                                    if u96.ghostEnabled then
                                        local p1 = u96.p1;
                                        local v104 = (1 - math_clamp_ret) * 2 * (p1 - u96.p0) + math_clamp_ret * 2 * (u96.p2 - p1);
                                        startGhostVelocity(u96, v103.Position, v104.Unit, (v104 * u96.tSpeed).Magnitude, v103.Normal, u58);

                                        return;
                                    end;

                                    local part2 = u96.part;
                                    local CFrame_new_ret = CFrame.new(v103.Position + v103.Normal * (u96.part.Size.Y * 0.5));
                                    local CFrame3 = u96.part.CFrame;
                                    part2.CFrame = CFrame_new_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame3.XVector, CFrame3.YVector, CFrame3.ZVector);
                                    local v105 = u96;
                                    v105.part.Anchored = v105.anchorOnLand;
                                    v105.part.CanCollide = v105.canCollideOnLand;
                                    v105.phase = "done";

                                    if u96.cleanupAfter then
                                        Debris:AddItem(u96.part, u96.cleanupAfter);
                                    end;

                                    table.remove(u77, i);

                                    return;
                                end;
                            end;

                            if math_clamp_ret >= 1 or u73 <= u96.elapsed then
                                if u96.onLand then
                                    task.spawn(u96.onLand, u96.part, u96.landTarget, u96.landNormal, u96.landHit);
                                end;

                                if u96.ghostEnabled then
                                    startGhostVelocity(u96, u96.landTarget, (u96.p2 - u96.p1).Unit, 20, u96.landNormal, u58);

                                    return;
                                end;

                                local part2 = u96.part;
                                local CFrame_new_ret = CFrame.new(u96.landTarget);
                                local CFrame3 = u96.part.CFrame;
                                part2.CFrame = CFrame_new_ret * CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame3.XVector, CFrame3.YVector, CFrame3.ZVector);
                                local v106 = u96;
                                v106.part.Anchored = v106.anchorOnLand;
                                v106.part.CanCollide = v106.canCollideOnLand;
                                v106.phase = "done";

                                if u96.cleanupAfter then
                                    Debris:AddItem(u96.part, u96.cleanupAfter);
                                end;

                                table.remove(u77, i);
                            end;
                        elseif u96.phase == "ghost" then
                            local v107 = (u96.ghostSpeed > 0 and u96.ghostSpeed or 60) * u95;
                            local CFrame2 = u96.part.CFrame;
                            local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), CFrame2.XVector, CFrame2.YVector, CFrame2.ZVector);

                            if u96.spinDuring then
                                CFrame_fromMatrix_ret = CFrame_fromMatrix_ret * CFrame.fromEulerAnglesXYZ(u96.spin.X * u95, u96.spin.Y * u95, u96.spin.Z * u95);
                            end;

                            u96.part.CFrame = CFrame.new(u96.part.Position + u96.ghostDir * v107) * CFrame_fromMatrix_ret;
                            local v108 = false;
                            local v109;

                            if u96.ghostDistMode then
                                u96.ghostRemainingDist = (u96.ghostRemainingDist or 0) - v107;
                                v109 = u96.ghostRemainingDist <= 0 and true or v108;
                            else
                                u96.ghostSecondsLeft = (u96.ghostSecondsLeft or 0) - u95;
                                v109 = u96.ghostSecondsLeft <= 0 and true or v108;
                            end;

                            if v109 then
                                local v110 = u96;
                                v110.part.Anchored = v110.anchorOnLand;
                                v110.part.CanCollide = v110.canCollideOnLand;
                                v110.phase = "done";

                                if u96.cleanupAfter then
                                    Debris:AddItem(u96.part, u96.cleanupAfter);
                                end;

                                table.remove(u77, i);
                            end;
                        end;
                    end);

                    if success then
                        v98 = i;
                    else
                        warn("Burst Error:", result);
                        table.remove(u77, i);
                        v98 = i;
                    end;
                else
                    table.remove(u77, i);
                    v98 = i;
                end;
            end;
        end);
    end
};