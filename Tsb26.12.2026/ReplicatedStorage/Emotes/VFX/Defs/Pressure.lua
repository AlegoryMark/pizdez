-- ModuleScript: Pressure
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Pressure

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local Lighting = game:GetService("Lighting");
    local HttpService = game:GetService("HttpService");
    local CollectionService = game:GetService("CollectionService");
    local Debris = game:GetService("Debris");
    local u2 = require(script.Defs["Let Us Groove"])(u1);
    local u3 = {
        Brightness = 2,
        ClockTime = 0,
        GeographicLatitude = -0.41,
        EnvironmentDiffuseScale = 0,
        EnvironmentSpecularScale = 0,
        ExposureCompensation = 0.2,
        FogStart = 0,
        FogEnd = 100000,
        GlobalShadows = true,
        Ambient = Color3.new(0.486275, 0.635294, 0.709804),
        OutdoorAmbient = Color3.new(),
        ColorShift_Top = Color3.new(),
        ColorShift_Bottom = Color3.new(),
        FogColor = Color3.new(0.752941, 0.752941, 0.752941)
    };
    local u4 = nil;
    local u5 = 0;

    local function addMusic(p6) -- Line: 42
        -- upvalues: SoundService (copy), CollectionService (copy)
        local Sound = Instance.new("Sound");
        Sound.Name = "PressureMusic";
        Sound.SoundId = "rbxassetid://" .. 115449508032450;
        Sound.Looped = true;
        Sound.Volume = 1;
        Sound.RollOffMaxDistance = 85;
        Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound.Parent = p6;
        CollectionService:AddTag(Sound, "EmoteMusic");

        return Sound;
    end;

    local function endMusic(p7) -- Line: 55
        -- upvalues: TweenService (copy), Debris (copy)
        if p7.Parent then
            TweenService:Create(p7, TweenInfo.new(0.4), {
                Volume = 0
            }):Play();
            Debris:AddItem(p7, 0.5);
        end;
    end;

    local function addTimed(p8, p9) -- Line: 62
        for _, descendant in p9:GetDescendants() do
            local Attribute = descendant:GetAttribute("Frames");

            if Attribute then
                local v10 = {};

                for i, v in string.gmatch(Attribute, "(%d+)%-(%d*)") do
                    local v11 = { tonumber(i), tonumber(v) or (1 / 0) };
                    table.insert(v10, v11);
                end;

                table.insert(p8.timed, {
                    object = descendant,
                    ranges = v10
                });
            end;
        end;
    end;

    local function addFace(p12, p13, p14) -- Line: 75
        -- upvalues: script (copy)
        local Faces = script.RealAssets.Pressure.Faces;
        local Head = p14:FindFirstChild("Head");

        if not (Head and Faces:FindFirstChild(p13)) then
            return;
        end;

        for _, child in Faces[p13]:GetChildren() do
            local v15 = child:Clone();
            v15.Parent = Head;
            local Attribute = v15:GetAttribute("Frame");

            if Attribute then
                local Descendants = v15:GetDescendants();
                table.insert(Descendants, v15);

                for _, v in Descendants do
                    if v:IsA("ParticleEmitter") then
                        local bursts = p12.bursts;
                        local v16 = {
                            emitter = v,
                            from = Attribute,
                            to = Attribute + (v:GetAttribute("EmitDuration") or 0) * 60,
                            count = v:GetAttribute("EmitCount") or 0
                        };
                        table.insert(bursts, v16);
                    end;
                end;
            end;
        end;
    end;

    local function addGlints(p17, p18) -- Line: 102
        -- upvalues: script (copy)
        local v19 = {};
        local Head = p18:FindFirstChild("Head");

        if not Head then
            return v19;
        end;

        for _, v in { "FX1", "FX2" } do
            local v20 = script.RealAssets.Pressure.Faces[p17][v]:Clone();

            for _, descendant in v20:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant.ZOffset = math.min(descendant.ZOffset, 0.6);
                    descendant.Enabled = true;
                end;
            end;

            v20.Parent = Head;
            table.insert(v19, v20);
        end;

        return v19;
    end;

    local function copyOf(p21) -- Line: 122
        -- upvalues: CollectionService (copy), u2 (copy)
        local Archivable = p21.Archivable;
        p21.Archivable = true;
        local v22 = p21:Clone();
        p21.Archivable = Archivable;
        v22.Name = "You";

        for _, descendant in v22:GetDescendants() do
            local v23 = descendant;

            for _, v in CollectionService:GetTags(descendant) do
                CollectionService:RemoveTag(v23, v);
            end;

            if v23:IsA("Sound") or (v23:IsA("ForceField") or (v23:GetAttribute("EmoteProperty") or v23:GetAttribute("Cfoldered"))) then
                v23:Destroy();
            end;
        end;

        return u2.Sanitize(v22);
    end;

    local function swapLighting() -- Line: 139
        -- upvalues: u3 (copy), Lighting (copy), script (copy)
        local u24 = {};
        local u25 = {};
        local u26 = {};

        local function hold() -- Line: 141
            -- upvalues: u3 (ref), Lighting (ref), u25 (copy), u24 (copy)
            for i, v in u3 do
                local v27 = Lighting[i];

                if u25[i] == nil or v27 ~= u25[i] then
                    u24[i] = v27;
                    Lighting[i] = v;
                    u25[i] = Lighting[i];
                end;
            end;
        end;

        hold();

        local function hide(u28) -- Line: 152
            -- upvalues: u26 (copy)
            for _, child in u28:GetChildren() do
                if child:IsA("PostEffect") and child.Enabled then
                    child.Enabled = false;
                    table.insert(u26, function() -- Line: 156
                        -- upvalues: child (copy)
                        child.Enabled = true;
                    end);
                elseif child:IsA("Atmosphere") then
                    child.Parent = nil;
                    table.insert(u26, function() -- Line: 161
                        -- upvalues: child (copy), u28 (copy)
                        child.Parent = u28;
                    end);
                end;
            end;
        end;

        hide(Lighting);
        hide(workspace.CurrentCamera);
        local u29 = {};

        for _, child in script.RealAssets.Pressure.Lighting:GetChildren() do
            local v30 = child:Clone();
            v30.Parent = Lighting;
            table.insert(u29, v30);
        end;

        return hold, function() -- Line: 174
            -- upvalues: u29 (copy), u26 (copy), u24 (copy), Lighting (ref), u25 (copy)
            for _, v in u29 do
                v:Destroy();
            end;

            for _, v in u26 do
                pcall(v);
            end;

            for i, v in u24 do
                if Lighting[i] == u25[i] then
                    Lighting[i] = v;
                end;
            end;
        end;
    end;

    local function easeBack(u31, u32, u33, u34) -- Line: 189
        -- upvalues: u5 (ref), Players (copy), HttpService (copy), RunService (copy), TweenService (copy)
        if u32 ~= u5 or Players.LocalPlayer.Character ~= u31 then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local u35 = "Pressure_CameraReturn_" .. HttpService:GenerateGUID(false);
        local os_clock_ret = os.clock();
        local u36 = Players.LocalPlayer:GetAttribute("S_FOV") or 70;
        RunService:BindToRenderStep(u35, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 196
            -- upvalues: u31 (copy), u32 (copy), u5 (ref), Players (ref), workspace_CurrentCamera (copy), u33 (copy), RunService (ref), u35 (copy), os_clock_ret (copy), u36 (copy), TweenService (ref), u34 (copy)
            local v37 = u31:FindFirstChildOfClass("Humanoid");
            local DoingEmote = u31:FindFirstChild("DoingEmote");

            if u32 ~= u5 or (Players.LocalPlayer.Character ~= u31 or not (v37 and (v37.Health > 0 and (workspace.CurrentCamera == workspace_CurrentCamera and (workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and (not DoingEmote or DoingEmote == u33)))))) then
                RunService:UnbindFromRenderStep(u35);

                return;
            end;

            local v38 = (os.clock() - os_clock_ret) / 0.6;
            local math_clamp_ret = math.clamp(v38, 0, 1);

            if math_clamp_ret >= 1 then
                workspace_CurrentCamera.FieldOfView = u36;
                RunService:UnbindFromRenderStep(u35);

                return;
            end;

            local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            workspace_CurrentCamera.CFrame = u34:Lerp(workspace_CurrentCamera.CFrame, Value);
            workspace_CurrentCamera.FieldOfView = 19.344579696655273 + (u36 - 19.344579696655273) * Value;
        end);
    end;

    local function play(p39, p40) -- Line: 217
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. p40;
        local v41 = p39:FindFirstChildOfClass("Animator"):LoadAnimation(Animation);
        Animation:Destroy();
        v41.Priority = Enum.AnimationPriority.Action4;
        v41.Looped = false;
        v41:Play(0, 1, 0);

        return v41;
    end;

    local function openStage(p42, u43) -- Line: 227
        -- upvalues: u4 (ref), u5 (ref), script (copy), addTimed (copy), copyOf (copy), addFace (copy), play (copy), SoundService (copy), CollectionService (copy), endMusic (copy), easeBack (copy), u1 (copy), swapLighting (copy), Players (copy), RunService (copy)
        local Char = p42.Char;
        local Bind = p42.Bind;
        local RealAnim = p42.RealAnim;
        local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
        local v44 = Char:FindFirstChildOfClass("Humanoid");

        if not (HumanoidRootPart and v44) then
            return;
        end;

        if u4 then
            u4.close();
        end;

        u5 = u5 + 1;
        local Pressure = script.RealAssets.Pressure;
        local Folder = Instance.new("Folder");
        Folder.Name = "PressureStage";
        local v45 = Pressure.Set:Clone();
        v45:PivotTo(CFrame.new(0, 5000, 0));
        v45.Parent = Folder;
        local u46 = {
            arrived = 0,
            bind = Bind,
            root = v45.PrimaryPart,
            timed = {},
            bursts = {}
        };
        u4 = u46;
        addTimed(u46, v45);
        local v47 = copyOf(Char);
        v47.HumanoidRootPart.CFrame = u46.root.CFrame;
        addFace(u46, "Lead", v47);
        v47.Parent = Folder;
        local v48 = Pressure.CameraRig:Clone();
        v48.PrimaryPart.Anchored = true;
        v48:PivotTo(u46.root.CFrame);
        v48.Parent = Folder;
        Folder.Parent = workspace.Thrown;
        local u49 = play(v47:FindFirstChildOfClass("Humanoid"), 140349692975109);
        local u50 = play(v48:FindFirstChildOfClass("AnimationController"), 78841508653890);
        local u51 = u5;
        local DoingEmote = Char:FindFirstChild("DoingEmote");
        local u52 = {};
        local u53 = false;
        local u54 = false;
        local u55 = nil;
        local u56 = nil;
        local u57 = nil;
        local u58 = nil;
        local u59 = nil;
        local u60 = nil;
        local u61 = nil;
        local u62 = nil;
        local Sound = Instance.new("Sound");
        Sound.Name = "PressureMusic";
        Sound.SoundId = "rbxassetid://" .. 115449508032450;
        Sound.Looped = true;
        Sound.Volume = 1;
        Sound.RollOffMaxDistance = 85;
        Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound.Parent = Char;
        CollectionService:AddTag(Sound, "EmoteMusic");
        local os_clock_ret = os.clock();
        local u63 = 0;
        local CFrame2 = workspace.CurrentCamera.CFrame;

        local function update() -- Line: 268
            -- upvalues: u46 (copy), u63 (ref)
            for _, v in u46.timed do
                local v64 = v;
                local v65 = false;

                for _, v2 in v.ranges do
                    if u63 >= v2[1] and u63 < v2[2] then
                        v65 = true;
                    end;
                end;

                if v64.object.Enabled ~= v65 then
                    v64.object.Enabled = v65;
                end;
            end;

            for _, v in u46.bursts do
                if v.played or u63 < v.from then
                    if v.played and (v.emitter.Enabled and u63 >= v.to) then
                        v.emitter.Enabled = false;
                    end;
                else
                    v.played = true;

                    if v.count > 0 then
                        shared.smartEmit(v.emitter, v.count);
                    end;

                    v.emitter.Enabled = u63 < v.to;
                end;
            end;
        end;

        function u46.close() -- Line: 293
            -- upvalues: u53 (ref), u4 (ref), u46 (copy), u52 (copy), endMusic (ref), Sound (copy), u60 (ref), u61 (ref), u62 (ref), SoundService (ref), HumanoidRootPart (copy), CFrame2 (ref), Folder (copy), u54 (ref), u63 (ref), u56 (ref), u57 (ref), easeBack (ref), Char (copy), u51 (copy), DoingEmote (copy)
            if u53 then
                return;
            end;

            u53 = true;

            if u4 == u46 then
                u4 = nil;
            end;

            for _, v in u52 do
                v:Disconnect();
            end;

            endMusic(Sound);

            if u60 then
                u60();
            end;

            if u61 then
                u61:Destroy();
            end;

            if u62 then
                SoundService:SetListener(table.unpack(u62));
            end;

            local u66 = HumanoidRootPart.CFrame * u46.root.CFrame:ToObjectSpace(CFrame2);
            Folder:Destroy();
            local u67 = u54 and u63 >= 872;
            task.spawn(function() -- Line: 317
                -- upvalues: u56 (ref), u57 (ref), u67 (copy), easeBack (ref), Char (ref), u51 (ref), DoingEmote (ref), u66 (copy)
                if u56 then
                    pcall(u56);
                end;

                if u57 and u57.Parent then
                    u57:Destroy();
                end;

                if u67 then
                    easeBack(Char, u51, DoingEmote, u66);
                end;
            end);
        end;

        local function startCamera() -- Line: 330
            -- upvalues: Char (copy), u46 (copy), Pressure (copy), RealAnim (copy), Bind (copy), u1 (ref), u56 (ref), u57 (ref), u55 (ref), u58 (ref), addTimed (ref), u59 (ref), u60 (ref), swapLighting (ref), u61 (ref), Players (ref), u62 (ref), SoundService (ref), HumanoidRootPart (copy), Sound (copy), u54 (ref)
            local v68 = {
                EmoteCall = true,
                ActualPart = "CamPart",
                Anim = 78841508653890,
                NoLerp = true,
                NoFov = true,
                Time = true,
                deletiontime = 3600,
                Char = Char,
                From = u46.root,
                Offset = Pressure.CameraRig:GetAttribute("Offset"),
                SpecificRig = Pressure.CameraRig,
                AnimSent = RealAnim,
                Bind = Bind,
                TimePosition = RealAnim.TimePosition
            };
            local v69, v70, _, v71 = u1.cutsceneEvent(v68);

            if not v70 then
                return;
            end;

            v68.smooth = false;
            u56 = v69;
            u57 = v70;
            u55 = v71;
            u58 = v70:FindFirstChild("CamPart");
            addTimed(u46, v70);
            u55:AdjustSpeed(0);
            u55.TimePosition = math.min(RealAnim.TimePosition, 14.65);
            local v72, v73 = swapLighting();
            u59 = v72;
            u60 = v73;
            u61 = Pressure.Vignette:Clone();
            u61.Parent = Players.LocalPlayer.PlayerGui;
            u62 = { SoundService:GetListener() };
            SoundService:SetListener(Enum.ListenerType.ObjectCFrame, HumanoidRootPart);
            Sound:Play();
            u54 = true;
        end;

        table.insert(u52, Bind.AncestryChanged:Connect(function() -- Line: 356
            -- upvalues: Bind (copy), Char (copy), u46 (copy)
            if Bind.Parent ~= Char then
                u46.close();
            end;
        end));
        table.insert(u52, v44.Died:Connect(u46.close));
        table.insert(u52, Char.Destroying:Connect(u46.close));
        table.insert(u52, RealAnim.Stopped:Connect(u46.close));
        table.insert(u52, RunService.PreAnimation:Connect(function() -- Line: 364
            -- upvalues: u54 (ref), u57 (ref), u46 (copy), RealAnim (copy), u49 (copy), u55 (ref), u63 (ref), u50 (copy), u43 (copy), os_clock_ret (copy), u53 (ref), startCamera (copy)
            if u54 and not (u57 and u57.Parent) then
                return u46.close();
            end;

            local math_min_ret = math.min(RealAnim.TimePosition, 14.65);

            if u49.Length > 0 then
                u49.TimePosition = math_min_ret;
            end;

            if u55 and u55.Length > 0 then
                u55:AdjustSpeed(0);
                u55.TimePosition = math_min_ret;
            end;

            local v74 = math_min_ret * 60 + 0.001;

            if v74 < u63 - 30 then
                for _, v in u46.bursts do
                    v.played = false;
                    v.emitter.Enabled = false;
                end;
            end;

            u63 = v74;

            if not (u46.started or (u49.Length <= 0 or (u50.Length <= 0 or u43 > u46.arrived and os.clock() - os_clock_ret <= 1))) then
                u46.started = true;
                task.defer(function() -- Line: 387
                    -- upvalues: u53 (ref), startCamera (ref)
                    if not u53 then
                        startCamera();
                    end;
                end);
            end;
        end));
        table.insert(u52, RunService.PreRender:Connect(function() -- Line: 394
            -- upvalues: u54 (ref), u59 (ref), update (copy), u58 (ref), CFrame2 (ref)
            if not u54 then
                return;
            end;

            u59();
            update();
            workspace.CurrentCamera.FieldOfView = 19.344579696655273;

            if u58 and u58.Parent then
                CFrame2 = u58.CFrame;
            end;
        end));
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p75) -- Line: 409, Name: StartupFunction
            -- upvalues: Players (copy), openStage (copy), u4 (ref), u2 (copy), addFace (copy), addGlints (copy), SoundService (copy), CollectionService (copy), endMusic (copy)
            local Char = p75.Char;
            local Bind = p75.Bind;

            if not (Char and (Bind and (p75.RealAnim and Bind.Parent == Char))) then
                return;
            end;

            local _, v76 = string.gsub(Bind:GetAttribute("FriendAnimations") or "", "%d+", "");

            if Char == Players.LocalPlayer.Character then
                openStage(p75, v76);
            end;

            local u77 = u4;

            if u77 and u77.bind == Bind then
                u2.CallFriends(p75, {
                    Once = true,
                    NoFlash = true,
                    Root = u77.root,

                    Dress = function(p78, p79) -- Line: 424, Name: Dress
                        -- upvalues: addFace (ref), u77 (copy)
                        addFace(u77, "Friend" .. p78, p79);

                        return function() -- Line: 426
                            -- upvalues: u77 (ref)
                            local v80 = u77;
                            v80.arrived = v80.arrived + 1;
                        end;
                    end
                });

                return;
            end;

            local u81 = addGlints("Lead", Char);
            local v82 = Char:FindFirstChild("Torso") or Char;
            local Sound = Instance.new("Sound");
            Sound.Name = "PressureMusic";
            Sound.SoundId = "rbxassetid://" .. 115449508032450;
            Sound.Looped = true;
            Sound.Volume = 1;
            Sound.RollOffMaxDistance = 85;
            Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound.Parent = v82;
            CollectionService:AddTag(Sound, "EmoteMusic");
            Sound:Play();

            local function clear() -- Line: 436
                -- upvalues: endMusic (ref), Sound (copy), u81 (copy)
                endMusic(Sound);

                for _, v in u81 do
                    v:Destroy();
                end;
            end;

            Bind.AncestryChanged:Connect(function() -- Line: 442
                -- upvalues: Bind (copy), Char (copy), endMusic (ref), Sound (copy), u81 (copy)
                if Bind.Parent ~= Char then
                    endMusic(Sound);

                    for _, v in u81 do
                        v:Destroy();
                    end;
                end;
            end);
            local v83 = Char:FindFirstChildOfClass("Humanoid");

            if v83 then
                v83.Died:Once(clear);
            end;

            u2.CallFriends(p75, {
                Once = true,
                NoFlash = true,
                HoldAt = 1,

                Dress = function(p84, p85) -- Line: 455, Name: Dress
                    -- upvalues: addGlints (ref)
                    addGlints("Friend" .. p84, p85);
                end
            });
        end
    };
end;