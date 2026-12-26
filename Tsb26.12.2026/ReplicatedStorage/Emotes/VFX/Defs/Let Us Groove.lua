-- ModuleScript: Let Us Groove
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Let Us Groove

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local Debris = game:GetService("Debris");
    local script = p1.script;

    local function flash(p2) -- Line: 11
        -- upvalues: script (copy), Debris (copy)
        local Part = Instance.new("Part");
        Part.Name = "FriendAvatarFlash";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanTouch = false;
        Part.CanQuery = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(1, 1, 1);
        Part.CFrame = CFrame.new(p2);
        Part.Parent = workspace.Thrown;
        local v3 = script.Parent.CloneGlow:Clone();
        v3.Size = NumberSequence.new(11, 0);
        v3.Parent = Part;
        v3:Emit(5);
        Debris:AddItem(Part, v3.Lifetime.Max + 1);
    end;

    local function sanitize(p4) -- Line: 27
        for _, descendant in p4:GetDescendants() do
            if descendant:IsA("LuaSourceContainer") or descendant:IsA("BodyMover") then
                descendant:Destroy();
            elseif descendant:IsA("BasePart") then
                descendant.Anchored = false;
                descendant.CanCollide = false;
                descendant.CanTouch = false;
                descendant.CanQuery = false;
                descendant.CollisionGroup = "untouchable";
                descendant.Massless = true;
            end;
        end;

        local v5 = p4:FindFirstChildOfClass("Humanoid");
        v5.EvaluateStateMachine = false;
        v5.AutoRotate = false;
        v5.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;

        if not v5:FindFirstChildOfClass("Animator") then
            Instance.new("Animator", v5);
        end;

        p4.PrimaryPart = p4:FindFirstChild("HumanoidRootPart");
        p4.PrimaryPart.Anchored = true;

        return p4;
    end;

    local function numbers(p6) -- Line: 48
        local v7 = {};

        for i in string.gmatch(p6 or "", "[^,]+") do
            local v8 = tonumber(i);
            table.insert(v7, v8);
        end;

        return v7;
    end;

    local function callFriends(p9, u10) -- Line: 56
        -- upvalues: numbers (copy), Players (copy), RunService (copy), flash (copy), sanitize (copy)
        local Char = p9.Char;
        local Bind = p9.Bind;
        local RealAnim = p9.RealAnim;
        local v11;

        if Char then
            v11 = Char:FindFirstChildOfClass("Humanoid");
        else
            v11 = Char;
        end;

        local u12;

        if Char then
            u12 = Char:FindFirstChild("HumanoidRootPart");
        else
            u12 = Char;
        end;

        if not (v11 and (u12 and (Bind and (RealAnim and Bind:IsDescendantOf(game))))) then
            return;
        end;

        local u13 = numbers(Bind:GetAttribute("Friends"));
        local u14 = numbers(Bind:GetAttribute("FriendAnimations"));
        local u15 = (Bind:GetAttribute("BodyOffset") or CFrame.identity):Inverse();

        if u10 then
            u12 = u10.Root or u12;
        end;

        local u16;

        if u10 then
            u16 = u10.Once;
        else
            u16 = u10;
        end;

        local u17 = u10 and (u10.HoldAt or (1 / 0)) or (1 / 0);
        local v18;

        if u10 then
            v18 = u10.NoFlash;
        else
            v18 = u10;
        end;

        local u19 = not v18;
        local Folder = Instance.new("Folder");
        Folder.Name = "FriendAvatars_" .. Char.Name;
        Folder.Parent = workspace.Thrown;
        local u20 = {};
        local u21 = {};
        local u22 = {};
        local u23 = false;
        local Torso = Char:FindFirstChild("Torso");
        local Head = Char:FindFirstChild("Head");
        local Attribute = Bind:GetAttribute("LowBody");

        if Attribute then
            if Char == Players.LocalPlayer.Character then
                if Torso then
                    Attribute = Head;
                else
                    Attribute = Torso;
                end;
            else
                Attribute = false;
            end;
        end;

        if Attribute then
            table.insert(u20, RunService.Stepped:Connect(function() -- Line: 80
                -- upvalues: Torso (copy), Head (copy)
                Torso.CanCollide = false;
                Head.CanCollide = false;
            end));
        end;

        local function stop() -- Line: 84
            -- upvalues: u23 (ref), u20 (copy), Attribute (copy), Torso (copy), Head (copy), u21 (copy), u19 (copy), flash (ref), Folder (copy)
            if u23 then
                return;
            end;

            u23 = true;

            for _, v in u20 do
                v:Disconnect();
            end;

            if Attribute then
                Torso.CanCollide = true;
                Head.CanCollide = true;
            end;

            for _, v in u21 do
                if u19 and (v.shown and v.torso.Parent) then
                    flash(v.torso.Position);
                end;

                v.track:Stop(0);
                v.track:Destroy();
            end;

            Folder:Destroy();
        end;

        table.insert(u20, Bind.Destroying:Connect(stop));
        table.insert(u20, Bind.AncestryChanged:Connect(function() -- Line: 105
            -- upvalues: Bind (copy), stop (copy)
            if not Bind:IsDescendantOf(game) then
                stop();
            end;
        end));
        table.insert(u20, Char.Destroying:Connect(stop));
        table.insert(u20, v11.Died:Connect(stop));
        local os_clock_ret = os.clock();
        local u24 = nil;
        local u25 = false;
        table.insert(u20, RunService.PreAnimation:Connect(function() -- Line: 116
            -- upvalues: RealAnim (copy), u16 (copy), u24 (ref), u21 (copy), u25 (ref), u17 (copy), os_clock_ret (copy), u12 (copy)
            if not RealAnim.IsPlaying then
                if u16 and u24 then
                    for _, v in u21 do
                        v.track:AdjustSpeed(0);
                    end;
                end;

                return;
            end;

            local TimePosition = RealAnim.TimePosition;
            local v26 = u24 and u24 - TimePosition > 0.5;
            u24 = TimePosition;
            u25 = u25 or u17 <= TimePosition;

            for _, v in u21 do
                local track = v.track;

                if track.Length > 0 then
                    if not v.placed and os.clock() >= os_clock_ret + v.wait then
                        v.placed = true;
                    end;

                    if v.placed then
                        v.root.CFrame = u12.CFrame * v.spot;

                        if u16 then
                            track:AdjustSpeed(0);
                            local v27;

                            if u25 then
                                v27 = u17 or TimePosition;
                            else
                                v27 = TimePosition;
                            end;

                            track.TimePosition = math.min(v27, track.Length - 0.016666666666666666);
                        else
                            local v28 = TimePosition % track.Length;
                            track:AdjustSpeed(RealAnim.Speed);

                            if v26 or math.abs(track.TimePosition - v28) > 0.016666666666666666 then
                                track.TimePosition = v28;
                            end;
                        end;
                    end;
                end;
            end;
        end));
        table.insert(u20, RunService.PostSimulation:Connect(function() -- Line: 151
            -- upvalues: u21 (copy), u19 (copy), flash (ref), u22 (copy)
            for _, v in u21 do
                if v.placed and not v.shown then
                    v.shown = true;

                    if u19 then
                        flash(v.torso.Position);
                    end;

                    if v.arrive then
                        v.arrive();
                    end;
                end;
            end;

            for _, v in u22 do
                if v.Parent then
                    v.CanCollide = false;
                end;
            end;
        end));

        local function load(p29, p30) -- Line: 170
            -- upvalues: u23 (ref), sanitize (ref), Folder (copy), u13 (copy), Players (ref), u10 (copy), u22 (copy), u21 (copy), u15 (copy)
            if u23 then
                return;
            end;

            local v31 = sanitize(game.ReplicatedStorage.Resources.Clone_Rig:Clone());
            v31:PivotTo(CFrame.new(0, 10000, 0));
            v31.Parent = Folder;
            local v32 = u13[p29] or (u13[1] or 0);

            if v32 > 0 then
                local success, result = pcall(Players.GetHumanoidDescriptionFromUserIdAsync, Players, v32);

                if u23 then
                    return;
                end;

                if success and (result and v31.Parent) then
                    pcall(v31.Humanoid.ApplyDescriptionResetAsync, v31.Humanoid, result);
                end;
            end;

            if u23 or not v31.Parent then
                return;
            end;

            sanitize(v31);
            local v33 = u10 and u10.Dress and u10.Dress(p29, v31);

            for _, descendant in v31:GetDescendants() do
                if descendant:IsA("BasePart") then
                    table.insert(u22, descendant);
                end;
            end;

            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. p30;
            local v34 = v31.Humanoid:FindFirstChildOfClass("Animator"):LoadAnimation(Animation);
            Animation:Destroy();
            v34.Priority = Enum.AnimationPriority.Action4;
            v34.Looped = true;
            v34:Play(0, 1, 0);
            local HumanoidRootPart = v31.HumanoidRootPart;
            local v35 = {
                root = HumanoidRootPart,
                torso = v31:FindFirstChild("Torso") or HumanoidRootPart,
                track = v34,
                spot = u10 and u10.Spots and u10.Spots[p29] or u15,
                wait = u10 and p29 * (u10.Gap or 0) or (p29 - 1) * 0.1,
                arrive = v33
            };
            table.insert(u21, v35);
        end;

        task.spawn(function() -- Line: 213
            -- upvalues: u14 (copy), u10 (copy), load (copy)
            for i, v in u14 do
                if u10 then
                    task.spawn(load, i, v);
                else
                    load(i, v);
                end;
            end;
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p36) -- Line: 226, Name: StartupFunction
            -- upvalues: callFriends (copy)
            callFriends(p36);
        end,

        CallFriends = callFriends,
        Flash = flash,
        Sanitize = sanitize
    };
end;