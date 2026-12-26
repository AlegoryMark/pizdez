-- ModuleScript: Sleigh Ride
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Sleigh Ride

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local Debris = game:GetService("Debris");
    local CollectionService = game:GetService("CollectionService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local Players = game:GetService("Players");
    local u2 = script.RealAssets["Sleigh Ride"];
    local u3 = { 99119264431459, 105497178712628, 84380757269978, 137888223789545, 104784891303203, 101909774050477 };
    local u4 = { 130030668419112, 98325527108426, 108115239544208, 117272235274813 };
    local u5 = { 81592681849865, 123788168822537, 92689706221724, 110840043638698 };
    local u6 = { "rbxassetid://74795975600529", 1.2 };
    local u7 = { "rbxassetid://103153234346526", 1.2 };
    local u8 = { 93242707502903, 136332819224594, 119648402448563, 105106709112775 };
    local u9 = { 1, 3, 5, 8 };
    local u10 = { "rbxassetid://93854674544240", 1 };
    local u11 = {};
    local u12 = {};
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.RespectCanCollide = true;

    local function aim() -- Line: 40
        -- upvalues: RaycastParams_new_ret (copy)
        local v13 = {};

        for _, v in { "Map", "Built" } do
            table.insert(v13, workspace:FindFirstChild(v));
        end;

        RaycastParams_new_ret.FilterDescendantsInstances = v13;
    end;

    local function track(p14, p15, p16) -- Line: 48
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. p15;
        local v17 = p14:LoadAnimation(Animation);
        v17.Looped = true;
        v17.Priority = p16;

        return v17;
    end;

    local function sound(p18, p19, p20) -- Line: 57
        -- upvalues: SoundService (copy)
        local Sound = Instance.new("Sound");
        Sound.SoundId = p18[1];
        Sound.Volume = p18[2];
        Sound.Looped = p20;
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = 20;
        Sound.RollOffMaxDistance = 220;
        Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound.Parent = p19;

        return Sound;
    end;

    local function band(p21, u22) -- Line: 70
        -- upvalues: u8 (copy), SoundService (copy), CollectionService (copy)
        local u23 = {};

        for i, v in u8 do
            local SoundGroup = Instance.new("SoundGroup");
            SoundGroup.Name = "SleighMusic";
            SoundGroup.Volume = 0;
            SoundGroup.Parent = SoundService:FindFirstChild("Sounds") or SoundService;
            local v24 = { "rbxassetid://" .. v, 1 };
            local Sound = Instance.new("Sound");
            Sound.SoundId = v24[1];
            Sound.Volume = v24[2];
            Sound.Looped = true;
            Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
            Sound.RollOffMinDistance = 20;
            Sound.RollOffMaxDistance = 220;
            Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound.Parent = p21;
            Sound.SoundGroup = SoundGroup;
            CollectionService:AddTag(Sound, "EmoteMusic");
            u23[i] = {
                sound = Sound,
                group = SoundGroup
            };
        end;

        task.spawn(function() -- Line: 82
            -- upvalues: u23 (copy), u22 (copy)
            local v25 = os.clock() + 8;

            while true do
                task.wait();
                local v26 = true;

                for _, v in u23 do
                    if v26 then
                        v26 = v.sound.IsLoaded;
                    end;
                end;

                if v26 or (v25 < os.clock() or not u22.Parent) then
                    local v27 = workspace:GetServerTimeNow() - (u22:GetAttribute("SpawnedAt") or 0);
                    local math_max_ret = math.max(v27, 0);

                    for _, v in u23 do
                        if v.sound.Parent then
                            v.sound:Play();

                            if v.sound.TimeLength > 0 then
                                v.sound.TimePosition = math_max_ret % v.sound.TimeLength;
                            end;
                        end;
                    end;

                    return;
                end;
            end;
        end);

        return u23;
    end;

    local function mix(p28, p29) -- Line: 105
        -- upvalues: u9 (copy)
        local v30 = p28.bind:GetAttribute("Crew") or 1;
        local v31 = 1;

        for i, v in u9 do
            if v <= v30 then
                v31 = i;
            end;
        end;

        if v31 ~= p28.tier then
            local v32 = p28.music[p28.tier];

            if v32 and v32.sound.IsPlaying then
                p28.music[v31].sound.TimePosition = v32.sound.TimePosition;
            end;

            p28.tier = v31;
        end;

        for i, v in p28.music do
            local group = v.group;
            group.Volume = group.Volume + ((i == v31 and 1 or 0) - v.group.Volume) * math.min(p29 * 4, 1);
        end;
    end;

    local function burst(p33) -- Line: 124
        -- upvalues: u2 (copy), Debris (copy)
        local v34 = u2.Spawn:Clone();
        v34.Anchored = true;
        v34.CanCollide = false;
        v34.CanQuery = false;
        v34.CanTouch = false;
        v34.Transparency = 1;
        v34.CFrame = p33;
        v34.Parent = workspace.Thrown;

        for _, descendant in v34:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
            end;
        end;

        Debris:AddItem(v34, 5);
    end;

    local function level(p35) -- Line: 141
        local v36 = p35.CFrame.LookVector * Vector3.new(1, 0, 1);

        return CFrame.lookAlong(p35.Position, (v36.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v36).Unit);
    end;

    local function groundUnder(p37, p38, p39) -- Line: 149
        -- upvalues: RaycastParams_new_ret (copy)
        return workspace:Raycast(p37 + Vector3.new(0, p38, 0), Vector3.new(0, -p38 - p39, 0), RaycastParams_new_ret);
    end;

    local function drive(u40) -- Line: 153
        -- upvalues: RunService (copy), RaycastParams_new_ret (copy)
        local root = u40.root;
        local hum = u40.hum;
        local char = u40.char;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "SleighDrive";
        Attachment.Parent = root;
        local LinearVelocity = Instance.new("LinearVelocity");
        LinearVelocity.Attachment0 = Attachment;
        LinearVelocity.RelativeTo = Enum.ActuatorRelativeTo.World;
        LinearVelocity.ForceLimitMode = Enum.ForceLimitMode.PerAxis;
        LinearVelocity.MaxAxesForce = Vector3.new(100000, 0, 100000);
        LinearVelocity.VectorVelocity = Vector3.new(0, 0, 0);
        LinearVelocity.Parent = root;
        local AlignOrientation = Instance.new("AlignOrientation");
        AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment;
        AlignOrientation.Attachment0 = Attachment;
        AlignOrientation.MaxTorque = 1000000;
        AlignOrientation.Responsiveness = 45;
        local v41 = root.CFrame.LookVector * Vector3.new(1, 0, 1);
        AlignOrientation.CFrame = CFrame.lookAlong(root.Position, (v41.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v41).Unit).Rotation;
        AlignOrientation.Parent = root;
        char:SetAttribute("Balloon", true);
        local v42 = root.CFrame.LookVector * Vector3.new(1, 0, 1);
        local LookVector = CFrame.lookAlong(root.Position, (v42.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v42).Unit).LookVector;
        local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
        local u43 = 0;
        local u44 = 0;
        local u45 = 0;
        local u46 = false;
        local u47 = 0;
        local u48 = 0;
        local u49 = false;
        local u50 = (1 / 0);
        local Map = workspace:FindFirstChild("Map");

        if Map then
            Map = Map:FindFirstChild("WallBarrier");
        end;

        for _, v in Map and Map:GetDescendants() or {} do
            if v:IsA("BasePart") then
                u50 = math.min(u50, v.Position.Y + v.Size.Y / 2 - 25);
            end;
        end;

        local function takeOff(p51) -- Line: 189
            -- upvalues: u46 (ref), u47 (ref), u48 (ref)
            local os_clock_ret = os.clock();
            u46 = true;
            u47 = os_clock_ret;
            u48 = u47 + p51;
        end;

        local u72 = RunService.PreSimulation:Connect(function(p52) -- Line: 193
            -- upvalues: u40 (copy), u49 (ref), u46 (ref), u47 (ref), u48 (ref), hum (copy), math_atan2_ret (ref), root (copy), RaycastParams_new_ret (ref), u43 (ref), u50 (ref), u44 (ref), u45 (ref), LinearVelocity (copy), AlignOrientation (copy)
            local v53 = u40.bind:GetAttribute("Crew") or 1;
            local Y = workspace.CurrentCamera.CFrame.LookVector.Y;

            if v53 >= 8 == u49 then
                if u49 and (not u46 and Y > 0.1) then
                    local os_clock_ret = os.clock();
                    u46 = true;
                    u47 = os_clock_ret;
                    u48 = u47 + 0.5;
                end;
            else
                u49 = v53 >= 8;

                if u49 and not u46 then
                    local os_clock_ret = os.clock();
                    u46 = true;
                    u47 = os_clock_ret;
                    u48 = u47 + 1.3;
                end;
            end;

            local math_clamp_ret = math.clamp((v53 - 1) / 7, 0, 1);
            local v54 = 12 + 42 * math_clamp_ret;
            local v55 = hum.MoveDirection * Vector3.new(1, 0, 1);
            local LookVector2 = CFrame.Angles(0, math_atan2_ret, 0).LookVector;
            local v56;

            if v55.Magnitude > 0.1 then
                local Unit = v55.Unit;
                local math_atan2_ret2 = math.atan2(-Unit.X, -Unit.Z);
                local v57 = math.rad(140 + -45 * math_clamp_ret) * p52;
                math_atan2_ret = math_atan2_ret + math.clamp((math_atan2_ret2 - math_atan2_ret + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -v57, v57);
                LookVector2 = CFrame.Angles(0, math_atan2_ret, 0).LookVector;
                local v58 = v54 * math.min(v55.Magnitude, 1);
                local v59 = 0.25 + 0.75 * LookVector2:Dot(Unit);
                v56 = v58 * math.clamp(v59, 0.15, 1);
            else
                v56 = 0;
            end;

            local v60 = v53 > 1 and 16 or 8;
            local v61 = workspace:Blockcast(CFrame.lookAlong(root.Position + Vector3.new(0, 1.5, 0), LookVector2), Vector3.new(5, 2, 1), LookVector2 * (v60 + 14), RaycastParams_new_ret);

            if v61 and v61.Normal.Y < 0.5 then
                local v62 = v54 * math.clamp((v61.Distance - v60) / 14, 0, 1);
                v56 = math.min(v56, v62);
            end;

            u43 = u43 + math.clamp(v56 - u43, -48 * p52, 26 * p52);
            local v63 = workspace:Raycast(root.Position + Vector3.new(0, 2, 0), Vector3.new(0, -172, 0), RaycastParams_new_ret);
            local v64 = v63 and (v63.Distance - 2 - 3 or 130) or 130;
            local v65 = 0;

            if u46 then
                local v66;

                if u49 then
                    if os.clock() < u48 then
                        v66 = 22;
                    else
                        local v67 = Y - -0.2;
                        local math_sign_ret = math.sign(v67);
                        local v68 = math.abs(v67) - 0.12;
                        local v69 = math_sign_ret * math.max(v68, 0) * 2;
                        v66 = math.clamp(v69, -1, 1) * (u43 * 0.4 + 14);
                    end;
                else
                    v66 = -14;
                end;

                if v64 > 130 or u50 < root.Position.Y then
                    v66 = math.min(v66, -4);
                end;

                u44 = u44 + (v66 - u44) * math.min(p52 * 4, 1);
                local math_max_ret = math.max(u43, 14);
                local math_atan2_ret2 = math.atan2(u44, math_max_ret);
                v65 = math.clamp(math_atan2_ret2, -0.4886921905584123, 0.4886921905584123);

                if os.clock() - u47 > 1 and (v64 < 0.8 and u44 <= 0) then
                    u46 = false;
                    u44 = 0;
                end;
            else
                u44 = 0;

                if v63 and v64 < 1.5 then
                    local v70 = workspace:Raycast(root.Position + LookVector2 * 4 + Vector3.new(0, 4, 0), Vector3.new(0, -10, 0), RaycastParams_new_ret);
                    local v71 = workspace:Raycast(root.Position - LookVector2 * 4 + Vector3.new(0, 4, 0), Vector3.new(0, -10, 0), RaycastParams_new_ret);

                    if v70 and v71 then
                        local math_atan2_ret2 = math.atan2(v70.Position.Y - v71.Position.Y, 8);
                        v65 = math.clamp(math_atan2_ret2, -0.4886921905584123, 0.4886921905584123);
                    end;
                end;
            end;

            u45 = u45 + (v65 - u45) * math.min(p52 * 6, 1);
            LinearVelocity.MaxAxesForce = Vector3.new(100000, u46 and 100000 or 0, 100000);
            LinearVelocity.VectorVelocity = LookVector2 * u43 + Vector3.new(0, u44, 0);
            AlignOrientation.CFrame = CFrame.Angles(0, math_atan2_ret, 0) * CFrame.Angles(u45, 0, 0);
        end);

        return function() -- Line: 262
            -- upvalues: u72 (copy), LinearVelocity (copy), AlignOrientation (copy), Attachment (copy), char (copy), root (copy)
            u72:Disconnect();
            LinearVelocity:Destroy();
            AlignOrientation:Destroy();
            Attachment:Destroy();
            char:SetAttribute("Balloon", nil);

            if root.Parent then
                local v73 = root;
                local v74 = v73.CFrame.LookVector * Vector3.new(1, 0, 1);
                root.CFrame = CFrame.lookAlong(v73.Position, (v74.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v74).Unit);
                root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            end;
        end;
    end;

    local function addPuller(p75, p76) -- Line: 275
        -- upvalues: Players (copy), u3 (copy), u10 (copy), SoundService (copy), Debris (copy)
        local Parent = p76.Parent;
        local v77;

        if Parent then
            v77 = Parent:FindFirstChild("HumanoidRootPart");
        else
            v77 = Parent;
        end;

        local v78;

        if Parent then
            v78 = Parent:FindFirstChildOfClass("Humanoid");
        else
            v78 = Parent;
        end;

        if v78 then
            v78 = v78:FindFirstChildOfClass("Animator");
        end;

        if not v77 then
            return;
        end;

        local Attribute = p76:GetAttribute("Seat");
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(Parent);
        local v79 = {
            char = Parent,
            root = v77,
            bind = p76,
            animator = v78,
            slot = p76:GetAttribute("Slot"),
            from = v77.CFrame,
            at = os.clock(),
            mine = PlayerFromCharacter == Players.LocalPlayer
        };

        if v78 and (v79.mine or not PlayerFromCharacter) then
            local v80 = u3[(Attribute - 1) % #u3 + 1];
            local Action4 = Enum.AnimationPriority.Action4;
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. v80;
            local v81 = v78:LoadAnimation(Animation);
            v81.Looped = true;
            v81.Priority = Action4;
            v79.walk = v81;
        end;

        p75.pullers[Attribute] = v79;

        if workspace:GetServerTimeNow() - (p76:GetAttribute("SpawnedAt") or 0) < 2 then
            local v82 = 0;

            for _ in p75.pullers do
                v82 = v82 + 1;
            end;

            local v83 = u10;
            local root = p75.root;
            local Sound = Instance.new("Sound");
            Sound.SoundId = v83[1];
            Sound.Volume = v83[2];
            Sound.Looped = false;
            Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
            Sound.RollOffMinDistance = 20;
            Sound.RollOffMaxDistance = 220;
            Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound.Parent = root;
            Sound.PlaybackSpeed = math.min(v82 - 1, 6) * 0.07 + 1;
            Sound:Play();
            Debris:AddItem(Sound, 6);
        end;
    end;

    local function place(p84, p85, p86, p87, p88) -- Line: 311
        -- upvalues: RaycastParams_new_ret (copy)
        local root = p85.root;

        if not root.Parent then
            return;
        end;

        local slot = p85.slot;
        local v89 = p84.root.CFrame * slot;
        local v90 = p86 * slot;
        local v91 = p86.Position + Vector3.new(0, 1, 0);
        local v92 = v90.Position + Vector3.new(0, 1, 0) - v91;
        local v93 = workspace:Raycast(v91, v92, RaycastParams_new_ret);

        if v93 and v93.Normal.Y < 0.5 then
            local math_max_ret = math.max(v93.Distance - 2, 1.5);
            v90 = v90.Rotation + v91 + v92.Unit * math_max_ret - Vector3.new(0, 1, 0);
            v89 = v90;
        end;

        local v94 = workspace:Raycast(v90.Position + Vector3.new(0, 5, 0), Vector3.new(0, -13, 0), RaycastParams_new_ret);
        local v95 = v94 and v94.Position.Y + 3 or v90.Y;
        local v96;

        if p85.y then
            v96 = p85.y + (v95 - p85.y) * math.min(p88 * 14, 1) or v95;
        else
            v96 = v95;
        end;

        p85.y = v96;

        if math.abs(p85.y - v95) > 6 then
            p85.y = v95;
        end;

        local v97 = (v90.Rotation + Vector3.new(v90.X, p85.y, v90.Z)):Lerp(v89, p87);
        local v98 = (os.clock() - p85.at) / 0.35;
        local math_clamp_ret = math.clamp(v98, 0, 1);

        if math_clamp_ret < 1 then
            v97 = p85.from:Lerp(v97, 1 - (1 - math_clamp_ret) ^ 3);
        end;

        root.CFrame = v97;

        if p85.mine then
            root.AssemblyLinearVelocity = p84.root.AssemblyLinearVelocity;
            root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
        end;

        p85.high = v97.Y - p86.Y;
    end;

    local function setWalk(p99, p100, p101) -- Line: 347
        if p100 and not p99.IsPlaying then
            p99:Play(0.25);
        elseif not p100 and p99.IsPlaying then
            p99:Stop(0.25);
        end;

        if p100 then
            p99:AdjustSpeed(p101);
        end;
    end;

    local function follow(p102, p103) -- Line: 358
        if not (p102 and (p102 ~= p103 and (p102.IsPlaying and p102.Length ~= 0))) then
            return;
        end;

        local math_abs_ret = math.abs(p102.TimePosition - p103.TimePosition);

        if math.min(math_abs_ret, p103.Length - math_abs_ret) > 0.05 then
            p102.TimePosition = p103.TimePosition;
        end;
    end;

    local function inStep(p104) -- Line: 368
        -- upvalues: u3 (copy)
        local v105 = nil;

        for _, v in p104.ropes do
            if v.shown and (v.walk.IsPlaying and v.walk.Length > 0) then
                v105 = v105 or v.walk;
                local walk = v.walk;

                if walk and (walk ~= v105 and walk.IsPlaying) then
                    if walk.Length ~= 0 then
                        local math_abs_ret = math.abs(walk.TimePosition - v105.TimePosition);

                        if math.min(math_abs_ret, v105.Length - math_abs_ret) > 0.05 then
                            walk.TimePosition = v105.TimePosition;
                        end;
                    end;
                end;
            end;
        end;

        if not v105 then
            return;
        end;

        for i, v in p104.pullers do
            local v106 = v.walk or v.seen;

            if not (v.walk or v106 and v106.IsPlaying or (not v.animator or os.clock() <= (v.look or 0))) then
                v.look = os.clock() + 0.2;
                local v107 = tostring(u3[(i - 1) % #u3 + 1]);
                local v108 = v;

                for _, v2 in v.animator:GetPlayingAnimationTracks() do
                    if v2.Animation and v2.Animation.AnimationId:find(v107, 1, true) then
                        v108.seen = v2;
                        v106 = v2;
                    end;
                end;
            end;

            if v106 and (v106 ~= v105 and v106.IsPlaying) then
                if v106.Length ~= 0 then
                    local math_abs_ret = math.abs(v106.TimePosition - v105.TimePosition);

                    if math.min(math_abs_ret, v105.Length - math_abs_ret) > 0.05 then
                        v106.TimePosition = v105.TimePosition;
                    end;
                end;
            end;
        end;
    end;

    local function step(p109, p110) -- Line: 394
        -- upvalues: RaycastParams_new_ret (copy), place (copy), inStep (copy), u7 (copy), mix (copy)
        local root = p109.root;

        if not root.Parent then
            return;
        end;

        if (workspace.CurrentCamera.CFrame.Position - root.Position).Magnitude > 500 and not p109.driving then
            return;
        end;

        local Magnitude = (root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude;
        local v111 = workspace:Raycast(root.Position + Vector3.new(0, 2, 0), Vector3.new(0, -10, 0), RaycastParams_new_ret);
        local v112 = v111 == nil and true or v111.Distance - 2 - 3 > 2.5;
        p109.air = p109.air + ((v112 and 1 or 0) - p109.air) * math.min(p110 * 5, 1);
        p109.still = Magnitude > 2 and 0 or p109.still + p110;
        local v113 = p109.still < 0.15 and true or v112;
        local math_clamp_ret = math.clamp(Magnitude / 14, 0.8, 2.4);
        local v114 = root.CFrame.LookVector * Vector3.new(1, 0, 1);
        local CFrame_lookAlong_ret = CFrame.lookAlong(root.Position, (v114.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v114).Unit);

        for _, v in p109.pullers do
            place(p109, v, CFrame_lookAlong_ret, p109.air, p110);

            if v.walk then
                local walk = v.walk;

                if v113 and not walk.IsPlaying then
                    walk:Play(0.25);
                elseif not v113 and walk.IsPlaying then
                    walk:Stop(0.25);
                end;

                if v113 then
                    walk:AdjustSpeed(math_clamp_ret);
                end;
            end;
        end;

        for i, v in p109.ropes do
            local v115 = v;
            local v116 = i;
            local v117 = nil;
            local v118 = nil;

            for _, v2 in p109.pullers do
                local X = v2.slot.X;
                local Z = v2.slot.Z;

                if math.abs(X) < 4 and Z > -16 and (X > 0 == (v116 <= 2) and os.clock() - v2.at > 0.21) then
                    v118 = (not v118 or v118.slot.Z < Z) and v2 and v2 or v118;
                    v117 = math.min(v117 or Z, Z);
                end;
            end;

            local v119 = v118 ~= nil;
            v115.cut = v117 and (v117 > -10 and 10 or (v117 > -13 and 13 or 16)) or 16;

            if v119 ~= v115.shown then
                v115.shown = v119;
                v115.part.Transparency = v119 and 0 or 1;
            end;

            if v119 then
                local CFrame_Angles_ret = CFrame.Angles(math.atan2((v118.high or 0) * (1 - p109.air), -v118.slot.Z), 0, 0);
                v115.part.CFrame = CFrame_lookAlong_ret:Lerp(root.CFrame, p109.air) * CFrame_Angles_ret * v115.offset;
                local walk = v115.walk;

                if v113 and not walk.IsPlaying then
                    walk:Play(0.25);
                elseif not v113 and walk.IsPlaying then
                    walk:Stop(0.25);
                end;

                if v113 then
                    walk:AdjustSpeed(math_clamp_ret);
                end;
            end;
        end;

        inStep(p109);
        local v120;

        if v113 then
            v120 = not v112;
        else
            v120 = v113;
        end;

        if v120 ~= p109.smoking then
            p109.smoking = v120;

            for _, v in p109.smoke do
                v.Enabled = v120;
            end;
        end;

        local v121 = v113 and u7[2] * math.clamp(0.35 + Magnitude / 60, 0.35, 1) or 0;
        local slide = p109.slide;
        slide.Volume = slide.Volume + (v121 - p109.slide.Volume) * math.min(p110 * 5, 1);
        mix(p109, p110);
    end;

    local function stop(p122) -- Line: 454
        -- upvalues: u11 (copy), RunService (copy), TweenService (copy), Debris (copy), burst (copy)
        if p122.over then
            return;
        end;

        p122.over = true;
        u11[p122.char] = nil;
        RunService:UnbindFromRenderStep(p122.key);

        if p122.release then
            p122.release();
        end;

        for _, v in p122.pullers do
            if v.walk then
                v.walk:Stop(0.15);
            end;
        end;

        p122.trim:Disconnect();

        for _, v in p122.ropes do
            v.model:Destroy();
        end;

        TweenService:Create(p122.slide, TweenInfo.new(0.4), {
            Volume = 0
        }):Play();
        Debris:AddItem(p122.slide, 0.5);

        for _, v in p122.music do
            TweenService:Create(v.group, TweenInfo.new(0.5), {
                Volume = 0
            }):Play();
            Debris:AddItem(v.sound, 0.6);
            Debris:AddItem(v.group, 0.6);
        end;

        local model = p122.model;
        burst(model.PrimaryPart.CFrame * CFrame.new(0, -2, 0));
        model.PrimaryPart.Anchored = true;
        p122.weld:Destroy();

        for _, descendant in model:GetDescendants() do
            if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                descendant.Enabled = false;
            elseif descendant:IsA("BasePart") and descendant.Transparency < 1 then
                TweenService:Create(descendant, TweenInfo.new(0.2), {
                    Transparency = 1
                }):Play();
            end;
        end;

        Debris:AddItem(model, 5);
    end;

    local function begin(u123) -- Line: 494
        -- upvalues: u11 (copy), aim (copy), u2 (copy), Players (copy), u4 (copy), u5 (copy), RunService (copy), u7 (copy), SoundService (copy), band (copy), burst (copy), u6 (copy), Debris (copy), drive (copy), u12 (copy), addPuller (copy), step (copy), stop (copy)
        local Parent = u123.Parent;
        local v124;

        if Parent then
            v124 = Parent:FindFirstChild("HumanoidRootPart");
        else
            v124 = Parent;
        end;

        local v125;

        if Parent then
            v125 = Parent:FindFirstChildOfClass("Humanoid");
        else
            v125 = Parent;
        end;

        if not (v124 and (v125 and (u123:IsDescendantOf(workspace) and not u11[Parent]))) then
            return;
        end;

        aim();
        local v126 = u2.Sleigh:Clone();
        local Attribute = v126:GetAttribute("Offset");
        local Weld = Instance.new("Weld");
        local PrimaryPart = v126.PrimaryPart;
        Weld.Part0 = v124;
        Weld.Part1 = PrimaryPart;
        Weld.C0 = Attribute;
        v126.PrimaryPart.CFrame = v124.CFrame * Attribute;
        Weld.Parent = v126.PrimaryPart;
        v126.Parent = workspace.Thrown;
        local u127 = {
            air = 0,
            still = 1,
            bind = u123,
            char = Parent,
            root = v124,
            hum = v125,
            model = v126,
            weld = Weld,
            pullers = {},
            ropes = {},
            smoke = {},
            key = "SleighRide_" .. u123.Name,
            driving = Parent == Players.LocalPlayer.Character
        };

        for _, descendant in v126:GetDescendants() do
            if descendant.Name == "EnableSmoke" then
                table.insert(u127.smoke, descendant);
            end;
        end;

        for i = 1, 4 do
            local v128 = u2["Rope" .. i]:Clone();
            local Rope = v128.Rope;
            Rope.Anchored = true;
            Rope.CanCollide = false;
            Rope.CanQuery = false;
            Rope.CanTouch = false;
            Rope.Transparency = 1;
            v128.Parent = workspace.Thrown;
            local Animator = v128.AnimationController.Animator;
            local v129 = u4[i];
            local Idle = Enum.AnimationPriority.Idle;
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. v129;
            local v130 = Animator:LoadAnimation(Animation);
            v130.Looped = true;
            v130.Priority = Idle;
            v130:Play(0);
            local ropes = u127.ropes;
            local v131 = {
                shown = false,
                cut = 16,
                model = v128,
                part = Rope,
                offset = v128:GetAttribute("Offset")
            };
            local v132 = u5[i];
            local Action = Enum.AnimationPriority.Action;
            local Animation2 = Instance.new("Animation");
            Animation2.AnimationId = "rbxassetid://" .. v132;
            local v133 = Animator:LoadAnimation(Animation2);
            v133.Looped = true;
            v133.Priority = Action;
            v131.walk = v133;
            v131.bones = {};
            ropes[i] = v131;
            local v134 = i;

            for _, descendant in Rope:GetDescendants() do
                local v135 = descendant:IsA("Bone") and tonumber(descendant.Name:match("%d+$"));

                if v135 then
                    u127.ropes[v134].bones[v135] = descendant;
                end;
            end;
        end;

        u127.trim = RunService.PreSimulation:Connect(function() -- Line: 558
            -- upvalues: u127 (copy)
            for _, v in u127.ropes do
                local v136 = v;

                for i = v.shown and (v.cut + 1 or 17) or 17, 16 do
                    local v137 = v136.bones[i];
                    local v138;

                    if v137 then
                        v137.Transform = v137.CFrame:Inverse();
                        v138 = i;
                    else
                        v138 = i;
                    end;
                end;
            end;
        end);
        local v139 = { u7[1], 0 };
        local Sound = Instance.new("Sound");
        Sound.SoundId = v139[1];
        Sound.Volume = v139[2];
        Sound.Looped = true;
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = 20;
        Sound.RollOffMaxDistance = 220;
        Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound.Parent = v124;
        u127.slide = Sound;
        u127.slide:Play();
        u127.music = band(v124, u123);

        if workspace:GetServerTimeNow() - (u123:GetAttribute("SpawnedAt") or 0) < 1 then
            burst(v124.CFrame * CFrame.new(0, -2.5, 0));
            local v140 = u6;
            local Sound2 = Instance.new("Sound");
            Sound2.SoundId = v140[1];
            Sound2.Volume = v140[2];
            Sound2.Looped = false;
            Sound2.RollOffMode = Enum.RollOffMode.InverseTapered;
            Sound2.RollOffMinDistance = 20;
            Sound2.RollOffMaxDistance = 220;
            Sound2.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound2.Parent = v124;
            Sound2:Play();
            Debris:AddItem(Sound2, 6);
        end;

        u11[Parent] = u127;

        if u127.driving then
            u127.release = drive(u127);
        end;

        for i in u12 do
            if i.Host.Value == Parent then
                u12[i] = nil;
                addPuller(u127, i);
            end;
        end;

        RunService:BindToRenderStep(u127.key, Enum.RenderPriority.Camera.Value - 1, function(p141) -- Line: 587
            -- upvalues: step (ref), u127 (copy)
            step(u127, p141);
        end);
        local u142 = nil;
        u142 = u123.AncestryChanged:Connect(function() -- Line: 591
            -- upvalues: u123 (copy), u142 (ref), stop (ref), u127 (copy)
            if not u123:IsDescendantOf(workspace) then
                u142:Disconnect();
                stop(u127);
            end;
        end);
    end;

    local function pull(u143) -- Line: 599
        -- upvalues: u12 (copy), u11 (copy), addPuller (copy)
        local Host = u143:WaitForChild("Host", 5);

        if not (Host and (Host.Value and u143:IsDescendantOf(workspace))) then
            return;
        end;

        local u144 = nil;
        u144 = u143.AncestryChanged:Connect(function() -- Line: 605
            -- upvalues: u143 (copy), u144 (ref), u12 (ref), u11 (ref), Host (copy)
            if u143:IsDescendantOf(workspace) then
                return;
            end;

            u144:Disconnect();
            u12[u143] = nil;
            local v145 = u11[Host.Value];

            for i, v in v145 and (v145.pullers or {}) or {} do
                if v.bind == u143 then
                    v145.pullers[i] = nil;

                    if v.walk then
                        v.walk:Stop(0.15);
                    end;

                    if v.mine and v.root.Parent then
                        local root = v.root;
                        local v146 = root.CFrame.LookVector * Vector3.new(1, 0, 1);
                        v.root.CFrame = CFrame.lookAlong(root.Position, (v146.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v146).Unit);
                    end;
                end;
            end;
        end);
        local v147 = u11[Host.Value];

        if v147 then
            addPuller(v147, u143);
        else
            u12[u143] = true;
        end;
    end;

    local u148 = false;

    return {
        CanRotate = true,

        Watch = function() -- Line: 633, Name: watch
            -- upvalues: u148 (ref), RunService (copy), u2 (copy), begin (copy), pull (copy), CollectionService (copy)
            if u148 or not RunService:IsClient() then
                return;
            end;

            u148 = true;
            task.spawn(function() -- Line: 638
                -- upvalues: u2 (ref)
                pcall(function() -- Line: 639
                    -- upvalues: u2 (ref)
                    local v149 = { u2 };
                    game:GetService("ContentProvider"):PreloadAsync(v149);
                end);
            end);

            for i, v in {
                SleighRide = begin,
                SleighRidePull = pull
            } do
                CollectionService:GetInstanceAddedSignal(i):Connect(function(p150) -- Line: 644
                    -- upvalues: v (copy)
                    task.spawn(v, p150);
                end);
                local v151 = v;

                for _, v2 in CollectionService:GetTagged(i) do
                    task.spawn(v151, v2);
                end;
            end;
        end
    };
end;