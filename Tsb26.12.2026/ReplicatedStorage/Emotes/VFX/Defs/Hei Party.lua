-- ModuleScript: Hei Party
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Hei Party

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local RunService = game:GetService("RunService");
    local CollectionService = game:GetService("CollectionService");
    local TweenService = game:GetService("TweenService");
    local GuiService = game:GetService("GuiService");
    local Debris = game:GetService("Debris");
    local Players = game:GetService("Players");
    local u2 = {
        Tag = "HeiPartyEmote",
        Animation = "rbxassetid://82776956030104",
        Music = "105425873561357",
        Beat = 0.375,
        Pulse = 0.05,
        Shards = 28,
        ShardRest = 2,
        ShardShrink = 1,
        Drift = 0.1,
        Offsets = { CFrame.new(-2, 0, 2), CFrame.new(-4, 0, 4) },
        Color = Color3.fromRGB(0, 153, 255)
    };
    local u3 = {
        Humanoid = true,
        Shirt = true,
        Pants = true,
        ShirtGraphic = true,
        BodyColors = true,
        CharacterMesh = true,
        Accessory = true
    };
    local u4 = { "HumanoidRootPart", "Torso", "Head", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "FakeHead" };
    local Animation = Instance.new("Animation");
    Animation.AnimationId = u2.Animation;
    local u5 = {};
    local u6 = false;

    local function fresh(p7) -- Line: 30
        return workspace:GetServerTimeNow() - (p7:GetAttribute("SpawnedAt") or 0) < 1.5;
    end;

    local function settle(p8) -- Line: 34
        for _, descendant in p8:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.CanCollide = false;
                descendant.CanTouch = false;
                descendant.CanQuery = false;
                descendant.Massless = true;
                descendant.CollisionGroup = "nocol";
                descendant.Anchored = descendant.Name == "HumanoidRootPart";
            end;
        end;
    end;

    local function isWorn(p9, p10) -- Line: 44
        if not p9:IsA("Model") or string.find(p9.Name, "WEAPON", 1, true) then
            return false;
        end;

        for _, v in p9:GetTags() do
            if string.sub(v, 1, 11) == "WeaponModel" then
                return false;
            end;
        end;

        for _, descendant in p9:GetDescendants() do
            if descendant:IsA("JointInstance") and (descendant.Part0 and descendant.Part1) then
                local v11 = descendant.Part0:IsDescendantOf(p9);

                if v11 ~= descendant.Part1:IsDescendantOf(p9) and (v11 and descendant.Part1 or descendant.Part0):IsDescendantOf(p10) then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    local function wornTracks(p12) -- Line: 64
        local v13 = {};

        for _, child in p12:GetChildren() do
            local v14 = child:IsA("Model") and child:FindFirstChildOfClass("AnimationController");

            if v14 then
                v14 = v14:FindFirstChildOfClass("Animator");
            end;

            local v15 = child;

            for _, v in v14 and v14:GetPlayingAnimationTracks() or {} do
                if v.Looped and v.Animation then
                    table.insert(v13, {
                        Name = v15.Name,
                        Animation = v.Animation,
                        TimePosition = v.TimePosition
                    });
                end;
            end;
        end;

        return v13;
    end;

    local function playWorn(p16, p17) -- Line: 78
        for _, v in p17 do
            local v18 = p16:FindFirstChild(v.Name);

            if v18 then
                v18 = v18:FindFirstChildOfClass("AnimationController");
            end;

            if v18 then
                v18 = v18:FindFirstChildOfClass("Animator");
            end;

            if v18 then
                local v19 = v18:LoadAnimation(v.Animation);
                v19.Looped = true;
                v19:Play(0);
                v19.TimePosition = v.TimePosition;
            end;
        end;
    end;

    local function makeCopy(p20) -- Line: 92
        -- upvalues: u3 (copy), u4 (copy), isWorn (copy), settle (copy)
        local Archivable = p20.Archivable;
        p20.Archivable = true;
        local v21 = p20:Clone();
        p20.Archivable = Archivable;

        if not v21 then
            return;
        end;

        for _, child in v21:GetChildren() do
            if not (u3[child.ClassName] or (child:IsA("BasePart") and table.find(u4, child.Name) or isWorn(child, v21))) or (child:GetAttribute("EmoteProperty") or child:GetAttribute("Cfoldered")) then
                child:Destroy();
            end;
        end;

        for _, descendant in v21:GetDescendants() do
            local v22 = descendant;

            for _, v in descendant:GetTags() do
                v22:RemoveTag(v);
            end;

            if v22:IsA("LuaSourceContainer") or (v22:IsA("Sound") or (v22:IsA("ParticleEmitter") or (v22:IsA("Beam") or (v22:IsA("Trail") or (v22:IsA("Light") or (v22:IsA("GuiBase") or (v22:IsA("BodyMover") or (v22:IsA("Highlight") or v22:GetAttribute("EmoteProperty"))))))))) then
                v22:Destroy();
            elseif (v22:IsA("BasePart") or v22:IsA("Decal")) and v22:GetAttribute("HiddenTransparency") ~= nil then
                v22.Transparency = v22:GetAttribute("HiddenTransparency");
            end;
        end;

        for _, v in v21:GetTags() do
            v21:RemoveTag(v);
        end;

        local HumanoidRootPart = v21:FindFirstChild("HumanoidRootPart");
        local v23 = v21:FindFirstChildOfClass("Humanoid");

        if HumanoidRootPart and v23 then
            v23.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            v23.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
            v23.BreakJointsOnDeath = false;
            v23.RequiresNeck = false;
            v23.AutoRotate = false;
            v23.EvaluateStateMachine = false;
            v21.PrimaryPart = HumanoidRootPart;
            settle(v21);

            return v21, HumanoidRootPart, v23:FindFirstChildOfClass("Animator") or Instance.new("Animator", v23);
        end;

        v21:Destroy();
    end;

    local function danceTrack(p24) -- Line: 137
        -- upvalues: u2 (copy)
        local track = p24.track;

        if track and track.IsPlaying then
            return track;
        end;

        local v25 = p24.char:FindFirstChildOfClass("Humanoid");

        if v25 then
            v25 = v25:FindFirstChildOfClass("Animator");
        end;

        for _, v in v25 and v25:GetPlayingAnimationTracks() or {} do
            if v.Animation and v.Animation.AnimationId == u2.Animation then
                p24.track = v;

                return v;
            end;
        end;
    end;

    local function step() -- Line: 152
        -- upvalues: u5 (copy), danceTrack (copy), u2 (copy), u6 (ref), RunService (copy)
        for _, v in u5 do
            local root = v.root;

            if root.Parent then
                local v26 = danceTrack(v);

                for i, v2 in v.list do
                    v2.root.CFrame = root.CFrame * u2.Offsets[i];
                    local track = v2.track;

                    if v26 and (v26.Length > 0 and track.Length > 0) then
                        local math_abs_ret = math.abs(track.TimePosition - v26.TimePosition % track.Length);

                        if u2.Drift < math_abs_ret and math_abs_ret < track.Length - u2.Drift then
                            track.TimePosition = v26.TimePosition % track.Length;
                        end;
                    end;
                end;
            end;
        end;

        if not next(u5) then
            u6 = false;
            RunService:UnbindFromRenderStep("HeiPartyCopies");
        end;
    end;

    local function addCopies(p27, p28) -- Line: 175
        -- upvalues: wornTracks (copy), u2 (copy), makeCopy (copy), settle (copy), Animation (copy), playWorn (copy), u5 (copy), u6 (ref), RunService (copy), step (copy)
        local HumanoidRootPart = p27:FindFirstChild("HumanoidRootPart");

        if not HumanoidRootPart then
            return;
        end;

        local Model = Instance.new("Model");
        Model.Name = "HeiPartyCopies";
        local v29 = wornTracks(p27);
        local v30 = {};

        for i, v in u2.Offsets do
            local v31, v32, v33 = makeCopy(p27);

            if v31 then
                v31.Name = "HeiPartyCopy" .. i;
                v32.CFrame = HumanoidRootPart.CFrame * v;
                v31.Parent = Model;
                v30[i] = {
                    copy = v31,
                    root = v32,
                    animator = v33
                };
            end;
        end;

        local Highlight = Instance.new("Highlight");
        local Color = u2.Color;
        Highlight.FillColor = u2.Color;
        Highlight.OutlineColor = Color;
        Highlight.FillTransparency = 0.5;
        Highlight.OutlineTransparency = 0.5;
        Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight.Adornee = Model;
        Highlight.Parent = Model;
        Model.Parent = workspace:FindFirstChild("Thrown") or workspace;

        for _, v in v30 do
            settle(v.copy);
            local v34 = v.animator:LoadAnimation(Animation);
            v34.Looped = true;
            v34.Priority = Enum.AnimationPriority.Action4;
            v34:Play(0);
            v.track = v34;
            playWorn(v.copy, v29);
        end;

        u5[p28] = {
            char = p27,
            root = HumanoidRootPart,
            list = v30,
            model = Model
        };

        if not u6 then
            u6 = true;
            RunService:BindToRenderStep("HeiPartyCopies", Enum.RenderPriority.Camera.Value - 1, step);
        end;
    end;

    local function findMusic(p35) -- Line: 215
        -- upvalues: u2 (copy)
        for _, descendant in p35:GetDescendants() do
            if descendant:IsA("Sound") and string.find(descendant.SoundId, u2.Music, 1, true) then
                return descendant;
            end;
        end;
    end;

    local function pulse(u36, p37) -- Line: 223
        -- upvalues: Players (copy), RunService (copy), findMusic (copy), GuiService (copy), u2 (copy), TweenService (copy)
        local u38 = "HeiPartyPulse" .. p37.Name;
        local LocalPlayer = Players.LocalPlayer;
        local u39 = nil;
        local u40 = 0;
        local u41 = nil;

        local function base() -- Line: 227
            -- upvalues: LocalPlayer (copy)
            return LocalPlayer:GetAttribute("S_FOV") or 70;
        end;

        RunService:BindToRenderStep(u38, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 230
            -- upvalues: u39 (ref), u40 (ref), findMusic (ref), u36 (copy), GuiService (ref), u2 (ref), TweenService (ref), u41 (ref), LocalPlayer (copy)
            if not (u39 and u39.Parent) and os.clock() - u40 > 0.25 then
                u40 = os.clock();
                u39 = findMusic(u36);
            end;

            if u39 and (u39.Parent and (u39.IsPlaying and not GuiService.ReducedMotionEnabled)) then
                local Value = TweenService:GetValue(1 - math.abs(1 - 2 * (u39.TimePosition % u2.Beat / u2.Beat)), Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                u41 = (LocalPlayer:GetAttribute("S_FOV") or 70) * (1 - u2.Pulse * Value);
                workspace.CurrentCamera.FieldOfView = u41;
            end;
        end);

        return function() -- Line: 242
            -- upvalues: RunService (ref), u38 (copy), u41 (ref), LocalPlayer (copy)
            RunService:UnbindFromRenderStep(u38);

            if u41 then
                workspace.CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;
            end;
        end;
    end;

    local function breakGlass() -- Line: 250
        -- upvalues: u2 (copy), Debris (copy), TweenService (copy)
        local CFrame2 = workspace.CurrentCamera.CFrame;
        local LookVector = CFrame2.LookVector;
        local CFrame_lookAt_ret = CFrame.lookAt(CFrame2.Position, CFrame2.Position + LookVector);
        local Random_new_ret = Random.new();
        local v42 = workspace:FindFirstChild("Thrown") or workspace;

        for i = 1, u2.Shards do
            local WedgePart = Instance.new("WedgePart");
            WedgePart.Name = "HeiPartyGlass";
            WedgePart.Material = Enum.Material.Glass;
            WedgePart.Color = Color3.new(1, 1, 1);
            WedgePart.Transparency = 0.5;
            WedgePart.CastShadow = false;
            WedgePart.CanTouch = false;
            WedgePart.CanQuery = false;
            WedgePart.CollisionGroup = "untouchable";
            local v43 = Random_new_ret:NextNumber(0.1, 0.25);
            local v44 = Random_new_ret:NextNumber(0.5, 1.5);
            WedgePart.Size = Vector3.new(v43, v44, Random_new_ret:NextNumber(0.5, 3));
            WedgePart.CFrame = CFrame_lookAt_ret * CFrame.new(Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(-5, 5), 0);
            WedgePart.Parent = v42;
            WedgePart.AssemblyLinearVelocity = (LookVector + Vector3.new(0, 1, 0) * Random_new_ret:NextNumber(0.4, 1)).Unit * Random_new_ret:NextNumber(20, 35);
            WedgePart.AssemblyAngularVelocity = LookVector * Random_new_ret:NextNumber(-20, 20);
            Debris:AddItem(WedgePart, u2.ShardRest + u2.ShardShrink + 0.1);
            task.delay(u2.ShardRest, function() -- Line: 271
                -- upvalues: WedgePart (copy), TweenService (ref), u2 (ref)
                if WedgePart.Parent then
                    TweenService:Create(WedgePart, TweenInfo.new(u2.ShardShrink, Enum.EasingStyle.Linear), {
                        Size = Vector3.new(0, 0, 0)
                    }):Play();
                end;
            end);
            local _ = i;
        end;
    end;

    local function visuals(u45) -- Line: 279
        -- upvalues: u5 (copy), addCopies (copy), Players (copy), pulse (copy), breakGlass (copy)
        local Parent = u45.Parent;

        if not (Parent and (u45:IsDescendantOf(workspace) and not u5[u45])) then
            return;
        end;

        local u46 = nil;
        local u47 = nil;
        u47 = u45.AncestryChanged:Connect(function() -- Line: 286
            -- upvalues: u45 (copy), u47 (ref), u5 (ref), u46 (ref)
            if u45:IsDescendantOf(workspace) then
                return;
            end;

            u47:Disconnect();
            local v48 = u5[u45];
            u5[u45] = nil;

            if v48 then
                v48.model:Destroy();
            end;

            if u46 then
                u46();
            end;
        end);
        addCopies(Parent, u45);

        if Parent == Players.LocalPlayer.Character then
            u46 = pulse(Parent, u45);

            if workspace:GetServerTimeNow() - (u45:GetAttribute("SpawnedAt") or 0) < 1.5 and u45:GetAttribute("Glass") then
                breakGlass();
            end;
        end;
    end;

    local u49 = false;

    return {
        CanRotate = true,

        Watch = function() -- Line: 310, Name: watch
            -- upvalues: u49 (ref), RunService (copy), Animation (copy), CollectionService (copy), u2 (copy), visuals (copy)
            if u49 or not RunService:IsClient() then
                return;
            end;

            u49 = true;
            task.spawn(function() -- Line: 315
                -- upvalues: Animation (ref)
                pcall(function() -- Line: 316
                    -- upvalues: Animation (ref)
                    local v50 = { Animation };
                    game:GetService("ContentProvider"):PreloadAsync(v50);
                end);
            end);
            CollectionService:GetInstanceAddedSignal(u2.Tag):Connect(function(p51) -- Line: 320
                -- upvalues: visuals (ref)
                task.spawn(visuals, p51);
            end);

            for _, v in CollectionService:GetTagged(u2.Tag) do
                task.spawn(visuals, v);
            end;
        end
    };
end;