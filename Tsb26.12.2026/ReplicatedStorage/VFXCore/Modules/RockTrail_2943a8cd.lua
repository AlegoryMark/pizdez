-- ModuleScript: RockTrail_2943a8cd
-- Path: ReplicatedStorage/VFXCore/Modules/RockTrail_2943a8cd

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local v1 = {
    CastScale = true
};

local function rnum(p2, p3) -- Line: 15
    return p2 + math.random() * (p3 - p2);
end;

local function buildRaycastParams(p4, p5, p6) -- Line: 17
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.IgnoreWater = true;

    if p4 and #p4 > 0 then
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = p4;

        return RaycastParams_new_ret;
    end;

    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v7 = {};

    if p5 and p5 ~= workspace then
        v7[#v7 + 1] = p5;
    end;

    if type(p6) == "table" then
        for _, v in ipairs(p6) do
            if typeof(v) == "Instance" and v ~= workspace then
                v7[#v7 + 1] = v;
            end;
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v7;

    return RaycastParams_new_ret;
end;

local function getSmokeTemplate() -- Line: 47
    local RockTrail = game:GetService("ReplicatedStorage"):FindFirstChild("RockTrail");

    if RockTrail then
        RockTrail = RockTrail:FindFirstChild("UpSmoke");
    end;

    if RockTrail and RockTrail:IsA("ParticleEmitter") then
        return RockTrail:Clone();
    end;

    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Name = "UpSmoke";
    ParticleEmitter.Texture = "rbxassetid://7216851605";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(91, 93, 105));
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.196, 3.005, 1.202),
        NumberSequenceKeypoint.new(0.87, 4.153, 0.601),
        NumberSequenceKeypoint.new(1, 4.208)
    });
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.606),
        NumberSequenceKeypoint.new(0.214, 0.756),
        NumberSequenceKeypoint.new(0.721, 0.75),
        NumberSequenceKeypoint.new(0.86, 0.85),
        NumberSequenceKeypoint.new(1, 1)
    });
    ParticleEmitter.Lifetime = NumberRange.new(1.6, 2.25);
    ParticleEmitter.Speed = NumberRange.new(0, 95);
    ParticleEmitter.Rate = 20;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-25, 25);
    ParticleEmitter.SpreadAngle = Vector2.new(-20, 20);
    ParticleEmitter.Acceleration = Vector3.new(0, -15, 0);
    ParticleEmitter.Drag = 8;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.Orientation = Enum.ParticleOrientation.FacingCamera;
    ParticleEmitter.ZOffset = 1;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume;
    ParticleEmitter.ShapeInOut = Enum.ParticleEmitterShapeInOut.Outward;
    ParticleEmitter.Enabled = false;

    return ParticleEmitter;
end;

local function resizeParticle(p8, p9) -- Line: 86
    local v10 = {};

    for _, v in ipairs(p8.Size.Keypoints) do
        table.insert(v10, NumberSequenceKeypoint.new(v.Time, v.Value * p9, v.Envelope * p9));
    end;

    p8.Size = NumberSequence.new(v10);
end;

local function makeRock(p11, p12) -- Line: 94
    local Part = Instance.new("Part");
    Part.Size = p11;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = p12 == true;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part:SetAttribute("CanGoThroughCamera", true);

    return Part;
end;

local function propsAt(p13, p14, p15) -- Line: 127
    if type(p13) ~= "table" or #p13 == 0 then
        return p15;
    end;

    local v16 = p13[1];

    if p14 <= v16.t then
        return v16;
    end;

    for i = 2, #p13 do
        local v17 = p13[i];

        if p14 <= v17.t then
            local v18 = v17.t - v16.t;
            local v19 = v18 > 0 and ((p14 - v16.t) / v18 or 0) or 0;
            local v20 = {};

            for i2, v in pairs(v16) do
                local v21 = v17[i2];

                if i2 == "t" or (type(v) ~= "number" or type(v21) ~= "number") then
                    v20[i2] = v;
                else
                    v20[i2] = v + (v21 - v) * v19;
                end;
            end;

            return v20;
        end;

        v16 = v17;
        local _ = i;
    end;

    return p13[#p13];
end;

local function timedPuffKill(u22, u23) -- Line: 158
    task.spawn(function() -- Line: 159
        -- upvalues: u23 (copy), u22 (copy)
        local v24 = u23;

        while v24 > 0 do
            local task_wait_ret = task.wait(0.25);

            if not (u22 and u22.Parent) then
                return;
            end;

            v24 = v24 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
        end;

        if u22 and u22.Parent then
            u22:Destroy();
        end;
    end);
end;

function v1.Play(p25) -- Line: 174
    -- upvalues: buildRaycastParams (copy), TweenService (copy), propsAt (copy), getSmokeTemplate (copy), resizeParticle (copy), RunService (copy)
    local u26 = p25 or {};
    local GetOrigin = u26.GetOrigin;

    if not GetOrigin then
        local Origin = u26.Origin;

        if typeof(Origin) == "Instance" then
            GetOrigin = function() -- Line: 180
                -- upvalues: Origin (copy)
                if Origin:IsA("Attachment") then
                    return Origin.WorldCFrame;
                end;

                if Origin:IsA("BasePart") then
                    return Origin.CFrame;
                end;

                return nil;
            end;
        elseif typeof(Origin) == "CFrame" then
            GetOrigin = function() -- Line: 186
                -- upvalues: Origin (copy)
                return Origin;
            end;
        else
            if typeof(Origin) ~= "Vector3" then
                return;
            end;

            GetOrigin = function() -- Line: 188
                -- upvalues: Origin (copy)
                return CFrame.new(Origin);
            end;
        end;
    end;

    local u27 = u26.Duration or 3;
    local v28 = u26.Rate or 60;
    local u29 = v28 <= 0 and 1 or v28;
    local u30 = u26.LingerMin or 5;
    local u31 = u26.LingerMax or 8;
    local u32 = {
        rate = u29,
        rayDepth = u26.RayDepth or 7,
        scatter = u26.Scatter or 3,
        sizeMin = u26.SizeMin or 0.6,
        sizeMax = u26.SizeMax or 2,
        popChance = u26.PopChance or 0.5,
        smokeChance = u26.SmokeChance or 0.33,
        smokeScale = u26.SmokeScale or 1,
        lingerMin = u30,
        lingerMax = u31
    };
    local PropsPath = u26.PropsPath;
    local u33 = u26.SurfaceMode == true;
    local u34 = {};
    local u35 = {};

    local function castScaleNow() -- Line: 213
        -- upvalues: u26 (ref)
        local v36 = tonumber(u26.castScale);

        return not (v36 and (v36 > 0 and v36 < (1 / 0))) and 1 or v36;
    end;

    local Parent = u26.Parent;

    if Parent == nil or Parent == workspace then
        Parent = workspace:FindFirstChild("Effects");

        if not Parent then
            Parent = Instance.new("Folder");
            Parent.Name = "Effects";
            Parent.Parent = workspace;
        end;
    end;

    local u37 = buildRaycastParams(u26.Whitelist, Parent, u26.Ignore);
    local u38 = {};
    local u39 = {};
    local u40 = true;
    local u41 = false;
    local u42 = 0;
    local u43 = 0;
    local u44 = nil;
    shared.__VFXCoreRockTrailActive = shared.__VFXCoreRockTrailActive or {};
    local u45 = tostring(math.random(1, 2147483647)) .. "_" .. tostring(os.clock());

    local function cleanup(u46) -- Line: 243
        -- upvalues: u41 (ref), u38 (copy), u35 (copy), u30 (copy), u31 (copy), u34 (copy), TweenService (ref)
        if u41 then
            return;
        end;

        u41 = true;

        for _, v in ipairs(u38) do
            if v and v.Parent then
                local v47 = u46 and 0.05 + math.random() * 0.3 or u35[v];

                if not v47 then
                    local v48 = u30;
                    v47 = v48 + math.random() * (u31 - v48);
                end;

                task.delay(v47, function() -- Line: 249
                    -- upvalues: v (copy), u46 (copy), u34 (ref), TweenService (ref)
                    if v and v.Parent then
                        local v49 = u46 and 0.15 + math.random() * 0.15 or 0.45 + math.random() * 0.35000000000000003;
                        local v50 = u34[v] and u34[v] * v.Size.Magnitude or Vector3.new(0, v.Size.Magnitude, 0);
                        TweenService:Create(v, TweenInfo.new(v49, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                            CFrame = v.CFrame - v50
                        }):Play();
                        task.delay(v49 + 0.05, function() -- Line: 259
                            -- upvalues: v (ref)
                            if v then
                                v:Destroy();
                            end;
                        end);
                    end;
                end);
            end;
        end;
    end;

    shared.__VFXCoreRockTrailActive[u45] = {
        stop = function(p51) -- Line: 266, Name: stop
            -- upvalues: u40 (ref), u44 (ref), u45 (copy), cleanup (copy)
            u40 = false;

            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            shared.__VFXCoreRockTrailActive[u45] = nil;
            cleanup(p51);
        end,

        finish = function() -- Line: 276, Name: finishSoft
            -- upvalues: u40 (ref), cleanup (copy)
            if not u40 then
                return;
            end;

            u40 = false;
            cleanup(false);
        end
    };

    local function spawnOne() -- Line: 283
        -- upvalues: propsAt (ref), PropsPath (copy), u42 (ref), u32 (copy), GetOrigin (ref), u26 (ref), u33 (copy), u37 (copy), u34 (copy), Parent (ref), u38 (copy), u35 (copy), TweenService (ref), u39 (copy), getSmokeTemplate (ref), resizeParticle (ref)
        local v52 = propsAt(PropsPath, u42, u32);
        local v53 = GetOrigin();

        if not v53 then
            return;
        end;

        local v54 = tonumber(u26.castScale);
        local v55 = not (v54 and (v54 > 0 and v54 < (1 / 0))) and 1 or v54;
        local u56;

        if u33 then
            u56 = workspace:Raycast(v53.Position, -v53.UpVector * v52.rayDepth, u37);
        else
            u56 = workspace:Raycast(v53.Position, Vector3.new(0, -v52.rayDepth, 0), u37);
        end;

        if not u56 then
            return;
        end;

        local Instance2 = u56.Instance;
        local Position = u56.Position;
        local v57, v58, v59;

        if u33 then
            v57 = u56.Normal;
            local v60 = v53.RightVector - v57 * v53.RightVector:Dot(v57);

            if v60.Magnitude < 0.0001 then
                v60 = v53.LookVector - v57 * v53.LookVector:Dot(v57);
            end;

            v58 = v60.Magnitude > 0.0001 and v60.Unit or Vector3.new(1, 0, 0);
            v59 = v57:Cross(v58);
        else
            v57 = nil;
            v58 = nil;
            v59 = nil;
        end;

        local sizeMin = v52.sizeMin;
        local sizeMax = v52.sizeMax;
        local v61 = sizeMin + math.random() * (sizeMax - sizeMin);
        local Vector3_new_ret = Vector3.new(v61, v61, v61);
        local CastShadow = u26.CastShadow;
        local Part = Instance.new("Part");
        Part.Size = Vector3_new_ret;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = CastShadow == true;
        Part.TopSurface = Enum.SurfaceType.Smooth;
        Part.BottomSurface = Enum.SurfaceType.Smooth;
        Part:SetAttribute("CanGoThroughCamera", true);

        if Instance2 == workspace.Terrain then
            Part.Material = Enum.Material.Sand;
            Part.Color = Color3.fromRGB(227, 206, 157);

            if u56.Material and u56.Material ~= Enum.Material.Water then
                Part.Material = u56.Material;
                local success, result = pcall(function() -- Line: 312
                    -- upvalues: u56 (ref)
                    return workspace.Terrain:GetMaterialColor(u56.Material);
                end);

                if success and result then
                    Part.Color = result;
                end;
            end;
        else
            Part.Color = Instance2.Color;
            Part.Material = Instance2.Material;
        end;

        if u33 then
            local CFrame_new = CFrame.new;
            local v62 = -v52.scatter;
            local scatter = v52.scatter;
            local v63 = Position + v58 * (v62 + math.random() * (scatter - v62));
            local v64 = -v52.scatter;
            local scatter2 = v52.scatter;
            local v65 = CFrame_new(v63 + v59 * (v64 + math.random() * (scatter2 - v64)));
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(-360, 360);
            local math_rad_ret2 = math.rad(math_random_ret2);
            local math_random_ret3 = math.random(-360, 360);
            Part.CFrame = v65 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
        else
            local CFrame_new = CFrame.new;
            local v66 = -v52.scatter;
            local scatter = v52.scatter;
            local v67 = Position.X + (v66 + math.random() * (scatter - v66));
            local v68 = -v52.scatter;
            local scatter2 = v52.scatter;
            local v69 = CFrame_new(v67, Position.Y, Position.Z + (v68 + math.random() * (scatter2 - v68)));
            local CFrame_Angles = CFrame.Angles;
            local math_random_ret = math.random(-360, 360);
            local math_rad_ret = math.rad(math_random_ret);
            local math_random_ret2 = math.random(-360, 360);
            local math_rad_ret2 = math.rad(math_random_ret2);
            local math_random_ret3 = math.random(-360, 360);
            Part.CFrame = v69 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
        end;

        local CFrame2 = Part.CFrame;

        if u33 then
            Part.CFrame = Part.CFrame - v57 * (Part.Size.Y / 2);
            u34[Part] = v57;
        else
            Part.CFrame = Part.CFrame - Vector3.new(0, Part.Size.Y / 2, 0);
        end;

        Part.Parent = Parent;
        table.insert(u38, Part);
        local lingerMin = v52.lingerMin;
        local lingerMax = v52.lingerMax;
        u35[Part] = lingerMin + math.random() * (lingerMax - lingerMin);
        TweenService:Create(Part, TweenInfo.new(0.2 + math.random() * 0.09999999999999998, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            CFrame = CFrame2
        }):Play();

        if math.random() < v52.popChance then
            local v70 = Part:Clone();
            v70.Size = v70.Size * (0.3 + math.random() * 0.3);
            v70.CFrame = CFrame2;
            v70.Parent = Parent;
            table.insert(u38, v70);
            local lingerMin2 = v52.lingerMin;
            local lingerMax2 = v52.lingerMax;
            u35[v70] = lingerMin2 + math.random() * (lingerMax2 - lingerMin2);
            local v71 = {
                boost = 0.15,
                part = v70
            };
            local math_random_ret = math.random(-2, 2);
            local math_random_ret2 = math.random(6, 10);
            v71.vel = Vector3.new(math_random_ret, math_random_ret2, math.random(-2, 2)) * (3 + math.random() * 1);
            local v72 = -6 + math.random() * 12;
            local v73 = -6 + math.random() * 12;
            local v74 = -6 + math.random() * 12;
            v71.spin = Vector3.new(v72, v73, v74);
            v71.floor = Position.Y;
            table.insert(u39, v71);

            if u33 then
                local v75 = u39[#u39];
                local vel = v75.vel;
                v75.vel = v58 * vel.X + v57 * vel.Y + v59 * vel.Z;
                v75.surf = true;
            end;

            if v55 ~= 1 then
                local v76 = u39[#u39];
                v76.vel = v76.vel * v55;
                v76.gravScale = v55;
            end;
        end;

        if math.random() < v52.smokeChance then
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = workspace.Terrain;
            Attachment.WorldPosition = Position;
            local v77 = getSmokeTemplate();
            v77.Parent = Attachment;
            v77.Color = ColorSequence.new(Instance2 == workspace.Terrain and Part.Color or Instance2.Color);
            v77.Lifetime = NumberRange.new(1.5, 3.5);

            if v55 == 1 then
                v77.Acceleration = Vector3.new(0, -2, 0);
                v77.Speed = NumberRange.new(0, 0 + math.random() * 35);
            else
                v77.Acceleration = Vector3.new(0, -2 * v55, 0);
                v77.Speed = NumberRange.new(0, (0 + math.random() * 35) * v55);
            end;

            resizeParticle(v77, (0.4 + math.random() * 0.19999999999999996) * v52.smokeScale);
            shared.__VFXCoreEmitters = shared.__VFXCoreEmitters or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreEmitters[v77] = v77.TimeScale;
            v77:Emit(3);
            local u78 = 10;
            task.spawn(function() -- Line: 159
                -- upvalues: u78 (copy), Attachment (copy)
                local v79 = u78;

                while v79 > 0 do
                    local task_wait_ret = task.wait(0.25);

                    if not (Attachment and Attachment.Parent) then
                        return;
                    end;

                    v79 = v79 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
                end;

                if Attachment and Attachment.Parent then
                    Attachment:Destroy();
                end;
            end);
        end;
    end;

    local GetTime = u26.GetTime;
    u44 = RunService.Heartbeat:Connect(function(p80) -- Line: 400
        -- upvalues: GetTime (copy), u42 (ref), u39 (copy), u37 (copy), u34 (copy), u40 (ref), u27 (copy), cleanup (copy), u43 (ref), propsAt (ref), PropsPath (copy), u32 (copy), u29 (ref), spawnOne (copy), u44 (ref), u45 (copy)
        if GetTime then
            local success, result = pcall(GetTime);

            if success and type(result) == "number" then
                p80 = math.max(result - u42, 0);
                u42 = math.max(result, u42);
            else
                u42 = u42 + p80;
            end;
        else
            u42 = u42 + p80;
        end;

        local workspace_Gravity = workspace.Gravity;

        for i = #u39, 1, -1 do
            local v81 = u39[i];
            local part = v81.part;
            local v82;

            if part and part.Parent then
                if v81.boost > 0 then
                    v81.boost = v81.boost - p80;
                elseif v81.gravScale then
                    v81.vel = v81.vel - Vector3.new(0, workspace_Gravity * v81.gravScale * p80, 0);
                else
                    v81.vel = v81.vel - Vector3.new(0, workspace_Gravity * p80, 0);
                end;

                if v81.surf then
                    local v83 = v81.vel * p80;
                    local v84;

                    if v81.boost <= 0 and v83.Magnitude > 0 then
                        v84 = workspace:Raycast(part.Position, v83, u37) or nil;
                    else
                        v84 = nil;
                    end;

                    v81.age = (v81.age or 0) + p80;

                    if v84 then
                        part.CFrame = CFrame.new(v84.Position + v84.Normal * (part.Size.Y / 2)) * (part.CFrame - part.Position);
                        u34[part] = v84.Normal;
                        table.remove(u39, i);
                        v82 = i;
                    elseif v81.age > 6 then
                        table.remove(u39, i);
                        v82 = i;
                    else
                        part.CFrame = CFrame.new(part.Position + v83) * (part.CFrame - part.Position) * CFrame.Angles(v81.spin.X * p80, v81.spin.Y * p80, v81.spin.Z * p80);
                        v82 = i;
                    end;
                else
                    part.CFrame = CFrame.new(part.Position + v81.vel * p80) * (part.CFrame - part.Position) * CFrame.Angles(v81.spin.X * p80, v81.spin.Y * p80, v81.spin.Z * p80);

                    if v81.vel.Y < 0 and part.Position.Y <= v81.floor + part.Size.Y / 2 then
                        part.CFrame = CFrame.new(part.Position.X, v81.floor + part.Size.Y / 2, part.Position.Z) * (part.CFrame - part.Position);
                        table.remove(u39, i);
                        v82 = i;
                    else
                        v82 = i;
                    end;
                end;
            else
                table.remove(u39, i);
                v82 = i;
            end;
        end;

        if u40 and u27 <= u42 then
            u40 = false;
            cleanup(false);
        end;

        if u40 then
            u43 = u43 + p80;
            local v85 = propsAt(PropsPath, u42, u32).rate or u29;
            local v86 = 1 / math.max(v85, 0.05);

            while v86 <= u43 do
                u43 = u43 - v86;
                spawnOne();
            end;
        elseif #u39 == 0 then
            if u44 then
                u44:Disconnect();
                u44 = nil;
            end;

            shared.__VFXCoreRockTrailActive[u45] = nil;
        end;
    end);
end;

function v1.CreateSim(p87) -- Line: 484
    -- upvalues: buildRaycastParams (copy), getSmokeTemplate (copy), propsAt (copy), resizeParticle (copy)
    local u88 = p87 or {};
    local Random_new_ret = Random.new(u88.Seed or 1);

    local function rr(p89, p90) -- Line: 488
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextNumber(p89, p90);
    end;

    local function ri(p91, p92) -- Line: 489
        -- upvalues: Random_new_ret (copy)
        return Random_new_ret:NextInteger(p91, p92);
    end;

    local v93 = u88.Duration or 1;
    local v94 = u88.Rate or 10;
    local v95 = v94 <= 0 and 1 or v94;

    if v93 / (1 / v95) > 240 then
        local _ = v93 / 240;
    end;

    local v96 = u88.RayDepth or 7;
    local v97 = {
        rate = v95,
        rayDepth = v96,
        scatter = u88.Scatter or 3,
        sizeMin = u88.SizeMin or 0.6,
        sizeMax = u88.SizeMax or 2,
        popChance = u88.PopChance or 0.5,
        smokeChance = u88.SmokeChance or 0.33,
        smokeScale = u88.SmokeScale or 1,
        lingerMin = u88.LingerMin or 5,
        lingerMax = u88.LingerMax or 8
    };
    local PropsPath = u88.PropsPath;
    local Parent = u88.Parent;

    if Parent == nil or Parent == workspace then
        Parent = workspace:FindFirstChild("Effects");

        if not Parent then
            Parent = Instance.new("Folder");
            Parent.Name = "Effects";
            Parent.Parent = workspace;
        end;
    end;

    local u98 = buildRaycastParams(u88.Whitelist, Parent, u88.Ignore);
    local u99 = u88.OriginPath or {};
    local u100 = u88.SurfaceMode == true;
    local u101 = getSmokeTemplate();
    local v102 = 0;

    local function originAt(p103) -- Line: 525
        -- upvalues: u99 (copy)
        if #u99 == 0 then
            return nil;
        end;

        if #u99 == 1 then
            return u99[1].pos;
        end;

        local v104 = u99[1];

        for i = 2, #u99 do
            local v105 = u99[i];

            if p103 <= v105.t then
                local v106 = v105.t - v104.t;

                return v104.pos:Lerp(v105.pos, (math.clamp(v106 > 0 and ((p103 - v104.t) / v106 or 0) or 0, 0, 1)));
            end;

            v104 = v105;
            local _ = i;
        end;

        return u99[#u99].pos;
    end;

    local function surfAt(p107) -- Line: 541
        -- upvalues: u99 (copy)
        local function pick(p108) -- Line: 542
            return p108.up or Vector3.new(0, 1, 0), p108.look or Vector3.new(0, 0, 1);
        end;

        if #u99 == 0 then
            return Vector3.new(0, 1, 0), Vector3.new(0, 0, 1);
        end;

        if #u99 == 1 then
            return pick(u99[1]);
        end;

        local v109 = u99[1];

        for i = 2, #u99 do
            local v110 = u99[i];

            if p107 <= v110.t then
                local v111 = v110.t - v109.t;
                local math_clamp_ret = math.clamp(v111 > 0 and ((p107 - v109.t) / v111 or 0) or 0, 0, 1);
                local v112 = v109.look or Vector3.new(0, 0, 1);
                local v113 = v110.look or Vector3.new(0, 0, 1);
                local v114 = (v109.up or Vector3.new(0, 1, 0)):Lerp(v110.up or Vector3.new(0, 1, 0), math_clamp_ret);
                local v115 = v112:Lerp(v113, math_clamp_ret);

                return v114.Magnitude > 0.0001 and v114.Unit or Vector3.new(0, 1, 0), v115.Magnitude > 0.0001 and v115.Unit or Vector3.new(0, 0, 1);
            end;

            v109 = v110;
            local _ = i;
        end;

        return pick(u99[#u99]);
    end;

    local u116 = {};
    local v117 = 0;
    local u118 = {};
    local u119 = {};

    local function bakeChunk(p120) -- Line: 563
        -- upvalues: u100 (copy), u98 (copy)
        local fly = p120.fly;
        local vel = fly.vel;
        local pos = fly.pos;
        local rotCF = fly.rotCF;
        local spin = fly.spin;
        local size = p120.size;
        local v121 = { CFrame.new(pos) * rotCF };
        local v122 = false;
        local v123 = 0;
        local v124 = nil;
        local v125 = 0.15;

        while not v122 and v123 < 6 do
            if v125 > 0 then
                v125 = v125 - 0.016666666666666666;
            else
                vel = vel - Vector3.new(0, workspace.Gravity * 0.016666666666666666, 0);
            end;

            if u100 then
                local v126 = vel * 0.016666666666666666;
                local v127;

                if v125 <= 0 and v126.Magnitude > 0 then
                    v127 = workspace:Raycast(pos, v126, u98) or nil;
                else
                    v127 = nil;
                end;

                if v127 then
                    pos = v127.Position + v127.Normal * (size.Y / 2);
                    v124 = v127.Normal;
                    v122 = true;
                else
                    pos = pos + v126;
                end;
            else
                pos = pos + vel * 0.016666666666666666;
            end;

            rotCF = rotCF * CFrame.Angles(spin.X * 0.016666666666666666, spin.Y * 0.016666666666666666, spin.Z * 0.016666666666666666);

            if not (u100 or (vel.Y >= 0 or pos.Y > fly.gy + size.Y / 2)) then
                pos = Vector3.new(pos.X, fly.gy + size.Y / 2, pos.Z);
                v122 = true;
            end;

            v123 = v123 + 0.016666666666666666;
            local v128 = CFrame.new(pos) * rotCF;
            table.insert(v121, v128);
        end;

        p120.snaps = v121;
        p120.flightDur = v123;
        p120.sinkDir = v124;
        p120.fly = nil;
    end;

    while v102 < v93 do
        local v129 = propsAt(PropsPath, v102, v97);
        local v130 = originAt(v102);

        if v130 then
            local v131 = nil;
            local v132 = nil;
            local v133 = nil;
            local u134;

            if u100 then
                local v135, v136 = surfAt(v102);
                u134 = workspace:Raycast(v130, -v135 * v129.rayDepth, u98);

                if u134 then
                    v131 = u134.Normal;
                    local v137 = v136:Cross(v135);
                    local v138 = v137 - v131 * v137:Dot(v131);

                    if v138.Magnitude < 0.0001 then
                        v138 = v136 - v131 * v136:Dot(v131);
                    end;

                    v132 = v138.Magnitude > 0.0001 and v138.Unit or Vector3.new(1, 0, 0);
                    v133 = v131:Cross(v132);
                end;
            else
                u134 = workspace:Raycast(v130, Vector3.new(0, -v129.rayDepth, 0), u98);
            end;

            if u134 then
                local Instance2 = u134.Instance;
                local Position = u134.Position;
                local v139 = Random_new_ret:NextNumber(v129.sizeMin, v129.sizeMax);
                local Vector3_new_ret = Vector3.new(v139, v139, v139);
                local v140, v141;

                if Instance2 == workspace.Terrain then
                    v140 = Enum.Material.Sand;
                    local Color3_fromRGB_ret = Color3.fromRGB(227, 206, 157);

                    if u134.Material and u134.Material ~= Enum.Material.Water then
                        v140 = u134.Material;
                        local v142;
                        v142, v141 = pcall(function() -- Line: 644
                            -- upvalues: u134 (ref)
                            return workspace.Terrain:GetMaterialColor(u134.Material);
                        end);

                        if v142 then
                            if not v141 then
                                v141 = Color3_fromRGB_ret;
                            end;
                        else
                            v141 = Color3_fromRGB_ret;
                        end;
                    else
                        v141 = Color3_fromRGB_ret;
                    end;
                else
                    v141 = Instance2.Color;
                    v140 = Instance2.Material;
                end;

                local v143, v144;

                if u100 then
                    local CFrame_new_ret = CFrame.new(Position + v132 * Random_new_ret:NextNumber(-v129.scatter, v129.scatter) + v133 * Random_new_ret:NextNumber(-v129.scatter, v129.scatter));
                    local CFrame_Angles = CFrame.Angles;
                    local v145 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret = math.rad(v145);
                    local v146 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret2 = math.rad(v146);
                    local v147 = Random_new_ret:NextInteger(-360, 360);
                    v143 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v147)));
                    v144 = v143 - v131 * (v139 / 2);
                else
                    local CFrame_new_ret = CFrame.new(Position.X + Random_new_ret:NextNumber(-v129.scatter, v129.scatter), Position.Y, Position.Z + Random_new_ret:NextNumber(-v129.scatter, v129.scatter));
                    local CFrame_Angles = CFrame.Angles;
                    local v148 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret = math.rad(v148);
                    local v149 = Random_new_ret:NextInteger(-360, 360);
                    local math_rad_ret2 = math.rad(v149);
                    local v150 = Random_new_ret:NextInteger(-360, 360);
                    v143 = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v150)));
                    v144 = v143 - Vector3.new(0, v139 / 2, 0);
                end;

                local v151 = {
                    part = nil,
                    mat = v140,
                    col = v141,
                    ogcfr = v143,
                    sunkCF = v144,
                    size = Vector3_new_ret,
                    t0 = v102,
                    popDur = Random_new_ret:NextNumber(0.2, 0.3),
                    sinkStart = v93 + Random_new_ret:NextNumber(v129.lingerMin, v129.lingerMax),
                    sinkDur = Random_new_ret:NextNumber(0.45, 0.8),
                    sinkDepth = Vector3_new_ret.Magnitude,
                    sinkDir = v131
                };
                v151.endT = v151.sinkStart + v151.sinkDur;

                if v117 < v151.endT then
                    v117 = v151.endT;
                end;

                table.insert(u118, v151);

                if Random_new_ret:NextNumber(0, 1) < v129.popChance then
                    local v152 = Vector3_new_ret * Random_new_ret:NextNumber(0.3, 0.6);
                    local v153 = Random_new_ret:NextInteger(-2, 2);
                    local v154 = Random_new_ret:NextInteger(6, 10);
                    local v155 = Vector3.new(v153, v154, ri(-2, 2)) * Random_new_ret:NextNumber(3, 4);

                    if u100 then
                        v155 = v132 * v155.X + v131 * v155.Y + v133 * v155.Z;
                    end;

                    local v156 = Random_new_ret:NextNumber(-6, 6);
                    local v157 = Random_new_ret:NextNumber(-6, 6);
                    local Vector3_new_ret2 = Vector3.new(v156, v157, rr(-6, 6));
                    local v158 = {
                        part = nil,
                        snaps = nil,
                        flightDur = nil,
                        sinkDir = nil,
                        mat = v140,
                        col = v141,
                        size = v152,
                        t0 = v102,
                        fly = {
                            pos = v143.Position,
                            vel = v155,
                            spin = Vector3_new_ret2,
                            rotCF = v143 - v143.Position,
                            gy = Position.Y
                        },
                        sinkStart = v93 + Random_new_ret:NextNumber(v129.lingerMin, v129.lingerMax),
                        sinkDur = Random_new_ret:NextNumber(0.45, 0.8),
                        sinkDepth = v152.Magnitude
                    };
                    v158.endT = v158.sinkStart + v158.sinkDur;

                    if v117 < v158.endT then
                        v117 = v158.endT;
                    end;

                    table.insert(u116, v158);
                end;

                if Random_new_ret:NextNumber(0, 1) < v129.smokeChance then
                    local v159 = {
                        t = v102,
                        pos = Position,
                        color = Instance2 == workspace.Terrain and v141 and v141 or Instance2.Color,
                        scale = Random_new_ret:NextNumber(0.4, 0.6) * v129.smokeScale,
                        speedMax = Random_new_ret:NextNumber(0, 35)
                    };
                    table.insert(u119, v159);
                end;
            end;
        end;

        local v160 = 1 / math.max(v129.rate or v95, 0.05);

        if v160 < v93 / 240 then
            v160 = v93 / 240;
        end;

        v102 = v102 + v160;
    end;

    if v117 <= 0 then
        v117 = v93 + 0.5;
    end;

    if #u118 == 0 and #u116 == 0 then
        warn(string.format("[RockTrail.Sim] baked 0 rocks (path samples=%d, rate=%.1f, rayDepth=%.1f)", #u99, v95, v96));
    end;

    local v161 = {
        Frontier = v117,
        Length = v117
    };
    local u162 = nil;
    local u163 = {};
    local u164 = false;
    local u165 = 0;
    local u166 = false;
    local u167 = nil;

    local function clearPuffs() -- Line: 740
        -- upvalues: u163 (copy)
        for i, v in pairs(u163) do
            if v.att then
                v.att:Destroy();
            end;

            u163[i] = nil;
        end;
    end;

    local function spawnPuff(p168, p169, p170) -- Line: 746
        -- upvalues: getSmokeTemplate (ref), resizeParticle (ref), u163 (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = p168.pos;
        local v171 = getSmokeTemplate();
        v171.Parent = Attachment;
        v171.Color = ColorSequence.new(p168.color);

        if p169 and p169 > 1 then
            v171.Lifetime = NumberRange.new(1.5 / p169, 3.5 / p169);
            v171.Speed = NumberRange.new(0, p168.speedMax * p169);
            v171.Acceleration = Vector3.new(0, -2, 0) * p169 * p169;
            v171.Drag = v171.Drag * p169;
            v171.RotSpeed = NumberRange.new(v171.RotSpeed.Min * p169, v171.RotSpeed.Max * p169);
        else
            v171.Lifetime = NumberRange.new(1.5, 3.5);
            v171.Speed = NumberRange.new(0, p168.speedMax);
            v171.Acceleration = Vector3.new(0, -2, 0);
        end;

        resizeParticle(v171, p168.scale);
        shared.__VFXCoreEmitters = shared.__VFXCoreEmitters or setmetatable({}, {
            __mode = "k"
        });
        shared.__VFXCoreEmitters[v171] = 1;

        if p169 then
            shared.__VFXCoreGovOverride = shared.__VFXCoreGovOverride or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreFFDirty = shared.__VFXCoreFFDirty or setmetatable({}, {
                __mode = "k"
            });
            shared.__VFXCoreGovOverride[v171] = {
                ts = 1,
                untilT = os.clock() + (p170 or 0.15)
            };

            if p169 > 1 then
                shared.__VFXCoreFFDirty[v171] = p169;
            end;
        end;

        v171:Emit(3);
        u163[p168] = {
            att = Attachment,
            em = v171
        };
        local u172 = 15;
        task.spawn(function() -- Line: 159
            -- upvalues: u172 (copy), Attachment (copy)
            local v173 = u172;

            while v173 > 0 do
                local task_wait_ret = task.wait(0.25);

                if not (Attachment and Attachment.Parent) then
                    return;
                end;

                v173 = v173 - (task_wait_ret or 0.25) * (shared.__VFXCoreSyncFX == true and (tonumber(shared.__VFXCorePartScale) or 0) or 1);
            end;

            if Attachment and Attachment.Parent then
                Attachment:Destroy();
            end;
        end);
    end;

    local function reconstructSmoke(p174) -- Line: 779
        -- upvalues: clearPuffs (copy), u119 (copy), spawnPuff (copy)
        clearPuffs();

        for _, v in ipairs(u119) do
            if v.t < p174 then
                local v175 = p174 - v.t;

                if v175 < 4 then
                    local v176 = 0.15;
                    local v177 = v175 / v176;

                    if v177 < 1 then
                        v176 = math.max(v175, 0.03);
                        v177 = 1;
                    end;

                    if v177 > 80 then
                        v177 = 80;
                        v176 = v175 / v177;
                    end;

                    spawnPuff(v, v177, v176);
                end;
            end;
        end;
    end;

    local function backOut(p178) -- Line: 795
        return 1 + 2.70158 * (p178 - 1) ^ 3 + 1.70158 * (p178 - 1) ^ 2;
    end;

    local function sineIn(p179) -- Line: 800
        return 1 - math.cos(p179 * 3.141592653589793 / 2);
    end;

    local function applySink(p180, p181, p182) -- Line: 802
        if p180.endT <= p181 then
            return nil;
        end;

        if p180.sinkStart >= p181 then
            return p182;
        end;

        local v183 = (p181 - p180.sinkStart) / math.max(p180.sinkDur, 0.001);
        local v184 = math.clamp(v183, 0, 1) * 3.141592653589793 / 2;
        local v185 = 1 - math.cos(v184);

        if p180.sinkDir then
            return p182 - p180.sinkDir * (p180.sinkDepth * v185);
        end;

        return p182 - Vector3.new(0, p180.sinkDepth * v185, 0);
    end;

    function v161.Advance() -- Line: 813
    end;

    function v161.Seek(p186, p187) -- Line: 815
        -- upvalues: u118 (ref), applySink (copy), u88 (ref), Parent (ref), u116 (ref), bakeChunk (copy), u162 (ref), u163 (copy), u164 (ref), u166 (ref), u167 (ref), u119 (copy), spawnPuff (copy), u165 (ref), reconstructSmoke (copy)
        for _, v in ipairs(u118) do
            local part = v.part;

            if not part or part.Parent then
                if p187 < v.t0 or v.endT <= p187 then
                    if part and v.tr ~= 1 then
                        part.Transparency = 1;
                        v.tr = 1;
                    end;
                else
                    local v188 = p187 - v.t0;
                    local v189;

                    if v188 <= v.popDur then
                        local sunkCF = v.sunkCF;
                        local ogcfr = v.ogcfr;
                        local v190 = v188 / math.max(v.popDur, 0.001);
                        local math_clamp_ret = math.clamp(v190, 0, 1);
                        v189 = sunkCF:Lerp(ogcfr, 1 + 2.70158 * (math_clamp_ret - 1) ^ 3 + 1.70158 * (math_clamp_ret - 1) ^ 2);
                    else
                        v189 = v.ogcfr;
                    end;

                    local v191 = applySink(v, p187, v189) or v189;

                    if part then
                        if v.tr ~= 0 then
                            part.Transparency = 0;
                            v.tr = 0;
                        end;

                        if v191 ~= v.cf then
                            part.CFrame = v191;
                            v.cf = v191;
                        end;
                    else
                        local size = v.size;
                        local CastShadow = u88.CastShadow;
                        local Part = Instance.new("Part");
                        Part.Size = size;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.CastShadow = CastShadow == true;
                        Part.TopSurface = Enum.SurfaceType.Smooth;
                        Part.BottomSurface = Enum.SurfaceType.Smooth;
                        Part:SetAttribute("CanGoThroughCamera", true);
                        Part.Material = v.mat;
                        Part.Color = v.col;
                        Part.CFrame = v191;
                        Part.Transparency = 0;
                        Part.Parent = Parent;
                        v.part = Part;
                        v.cf = v191;
                        v.tr = 0;
                    end;
                end;
            end;
        end;

        for _, v in ipairs(u116) do
            local part = v.part;

            if not part or part.Parent then
                if p187 < v.t0 or v.endT <= p187 then
                    if part and v.tr ~= 1 then
                        part.Transparency = 1;
                        v.tr = 1;
                    end;
                else
                    if not v.snaps then
                        bakeChunk(v);
                    end;

                    local v192 = p187 - v.t0;
                    local v193;

                    if v192 <= v.flightDur then
                        local v194 = v192 / 0.016666666666666666;
                        local v195 = math.floor(v194) + 1;

                        if #v.snaps <= v195 then
                            v193 = v.snaps[#v.snaps];
                        else
                            v193 = v.snaps[v195]:Lerp(v.snaps[v195 + 1], v194 - math.floor(v194));
                        end;
                    else
                        v193 = v.snaps[#v.snaps];
                    end;

                    local v196 = applySink(v, p187, v193) or v193;

                    if part then
                        if v.tr ~= 0 then
                            part.Transparency = 0;
                            v.tr = 0;
                        end;

                        if v196 ~= v.cf then
                            part.CFrame = v196;
                            v.cf = v196;
                        end;
                    else
                        local size = v.size;
                        local CastShadow = u88.CastShadow;
                        local Part = Instance.new("Part");
                        Part.Size = size;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanQuery = false;
                        Part.CanTouch = false;
                        Part.CastShadow = CastShadow == true;
                        Part.TopSurface = Enum.SurfaceType.Smooth;
                        Part.BottomSurface = Enum.SurfaceType.Smooth;
                        Part:SetAttribute("CanGoThroughCamera", true);
                        Part.Material = v.mat;
                        Part.Color = v.col;
                        Part.CFrame = v196;
                        Part.Transparency = 0;
                        Part.Parent = Parent;
                        v.part = Part;
                        v.cf = v196;
                        v.tr = 0;
                    end;
                end;
            end;
        end;

        if u162 ~= nil and p187 < u162 - 0.0001 then
            for i, v in pairs(u163) do
                if p187 < i.t then
                    if v.att then
                        v.att:Destroy();
                    end;

                    u163[i] = nil;
                end;
            end;
        end;

        if (tonumber(shared.__VFXCorePartScale) or 0) > 0 then
            u164 = true;
            u166 = false;
            u167 = nil;

            if u162 ~= nil and (u162 < p187 and p187 - u162 < 0.25) then
                for _, v in ipairs(u119) do
                    if u162 < v.t and (v.t <= p187 and not u163[v]) then
                        spawnPuff(v, nil, nil);
                    end;
                end;
            end;
        else
            if u164 then
                u164 = false;
                u166 = false;
                u167 = p187;
            elseif u162 == nil or math.abs(p187 - u162) > 0.0001 then
                u165 = os.clock();
                u166 = true;
            end;

            if u166 and os.clock() - u165 > 0.25 then
                u166 = false;

                if u167 == nil or math.abs(p187 - u167) > 0.02 then
                    u167 = p187;
                    reconstructSmoke(p187);
                end;
            end;
        end;

        u162 = p187;
    end;

    function v161.Destroy(p197) -- Line: 946
        -- upvalues: clearPuffs (copy), u101 (copy), u118 (ref), u116 (ref)
        clearPuffs();

        if u101 then
            u101:Destroy();
        end;

        for _, v in ipairs(u118) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        for _, v in ipairs(u116) do
            if v.part then
                v.part:Destroy();
            end;
        end;

        u118 = {};
        u116 = {};
    end;

    return v161;
end;

return v1;