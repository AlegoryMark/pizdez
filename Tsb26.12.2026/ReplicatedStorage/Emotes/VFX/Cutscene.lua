-- ModuleScript: Cutscene
-- Path: ReplicatedStorage/Emotes/VFX/Cutscene

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local lerp = p1.lerp;
    local ts = p1.ts;

    return function(u2, p3) -- Line: 4
        -- upvalues: script (copy), ts (copy), lerp (copy)
        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local RunService = game:GetService("RunService");

        local function rideRig(p4) -- Line: 7
            -- upvalues: LocalPlayer (copy), u2 (copy)
            local Destruction = game:GetService("ReplicatedStorage"):FindFirstChild("Destruction");
            local success, result = pcall(require, Destruction);

            if p4 then
                p4 = p4.PrimaryPart;
            end;

            local Character = LocalPlayer.Character;

            if not (Destruction and (success and (type(result) == "table" and (result.RideOf and (result.RideFollow and (p4 and (Character and Character.PrimaryPart))))))) then
                return;
            end;

            local v5, v6 = result.RideOf(Character.PrimaryPart);

            if v5 and v6 then
                local CFrameValue = Instance.new("CFrameValue");
                CFrameValue.Value = p4.CFrame;
                result.RideFollow(p4, CFrameValue, v5, v6:Inverse(), u2.deletiontime or 32, "adopt");
            end;
        end;

        local function _() -- Line: 23
            -- upvalues: u2 (copy), LocalPlayer (copy)
            for _, v in pairs(u2) do
                if v == LocalPlayer.Character then
                    return true;
                end;
            end;
        end;

        if u2.Char == LocalPlayer.Character then
            u2.ForOthers = nil;
        else
            local v7 = nil;

            for _, v in pairs(u2) do
                if v == LocalPlayer.Character then
                    v7 = true;
                    break;
                end;
            end;

            if v7 then
                u2.ForOthers = nil;
            end;
        end;

        if not u2.Char or u2.Force then
            u2.Char = LocalPlayer.Character;
        end;

        if u2.EmoteCall and LocalPlayer.Character ~= u2.Char then
            return;
        end;

        local FindPart = u2.FindPart;
        local u8 = nil;
        local u9 = nil;

        if FindPart then
            local u10 = nil;

            local function v11() -- Line: 50
                -- upvalues: u2 (copy), FindPart (ref), u9 (ref), u10 (ref)
                for _, child in pairs(u2.Char.PrimaryPart:GetChildren()) do
                    if child:IsA("Part") and (tostring(child) == FindPart and not child:GetAttribute("Done")) then
                        child:SetAttribute("Done", true);
                        child:SetAttribute("Custom2V1CAM", true);
                        u9 = child;
                        u10 = u9;

                        return;
                    end;
                end;
            end;

            local v12 = tick();

            repeat
                task.wait();
                v11();
            until tick() - v12 >= 0.15 or u10 ~= nil;

            if not u10 then
                return;
            end;

            table.insert(p3, u10);
            FindPart = u10;
            u8 = u10;
            u9 = u10;
        end;

        local Bind = u2.Bind;
        local u13 = Bind ~= nil;

        if u2.StopOthers then
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "StopOthers";
            Accessory:SetAttribute("customstop", u2.customstop or nil);
            Accessory.Parent = LocalPlayer.Character;
            game.Debris:AddItem(Accessory, 1);
        end;

        local UserChar = u2.UserChar;
        local Character = LocalPlayer.Character;
        Character:SetAttribute("Ticker", (math.random(1, 100000)));

        if u2.Time == true then
            u2.smooth = true;
        end;

        local ForceAco = u2.ForceAco;

        if not FindPart then
            if u2.SpecificRig then
                u8 = u2.SpecificRig:Clone();

                if u2.ActualPart and u8:IsA("Model") then
                    u9 = u8[u2.ActualPart];
                end;
            else
                u8 = script.Assets.CamRigWithLetterBox:Clone();
                u9 = u8.camera;
            end;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not FindPart then
            u8.Parent = u2.Char;

            if u8:IsA("Model") then
                u8:SetAttribute("CameraModel", true);

                if u2.From then
                    u8:SetPrimaryPartCFrame(u2.From.CFrame * u2.Offset);
                else
                    u8:SetPrimaryPartCFrame(u2.SpoofedCFrame * u2.Offset);
                end;
            end;
        end;

        if p3 then
            table.insert(p3, u8);
        end;

        local v14 = u2.Fov or u2.FOV;
        local u15 = nil;

        if v14 then
            for _, child in pairs(workspace_CurrentCamera:GetChildren()) do
                if tostring(child) == "FieldOfView" then
                    child:Destroy();
                end;
            end;

            if v14:IsA("ModuleScript") then
                u15 = require(v14);
            else
                local v16 = v14:Clone();
                v16.Name = "FieldOfView";
                v16.Parent = u8;
            end;
        end;

        local v17 = not u2.deletiontime and 32 or u2.deletiontime;
        game:GetService("CollectionService"):AddTag(u8, (u2.Id or "camwork_") .. u2.Char.Name);
        game.Debris:AddItem(u8, v17);
        local u18 = nil;
        local u19 = nil;
        local u20 = nil;
        local u21 = false;
        (function() -- Line: 173
            -- upvalues: script (ref), u2 (copy), u18 (ref)
            for _, child in pairs(script.prels:GetChildren()) do
                if child.AnimationId == u2.Anim then
                    u18 = child;

                    return;
                end;
            end;
        end)();

        if not FindPart then
            if not u18 and u2.Anim then
                u18 = Instance.new("Animation");
                game.Debris:AddItem(u18, v17);
                u18.AnimationId = "rbxassetid://" .. u2.Anim;
            end;

            if u8:IsA("Model") then
                if u2.SpoofedCFrame then
                    u8.PrimaryPart.Anchored = true;
                    u8:PivotTo(u2.SpoofedCFrame * u2.Offset);
                    rideRig(u8);
                    task.delay(1, function() -- Line: 198
                        -- upvalues: u8 (ref), u21 (ref)
                        if u8 and u8.Parent then
                            u21 = u8:GetPivot();
                        end;
                    end);
                else
                    u20 = Instance.new("Weld");
                    u20.Parent = u8;
                    u20.Part0 = u2.From;
                    u20.Part1 = u8.PrimaryPart;
                    u20.C0 = u2.Offset;
                end;

                local v22 = u8:FindFirstChildOfClass("AnimationController");
                local v23 = u8:FindFirstChildOfClass("Humanoid");

                if v22 or not v23 then
                    v23 = v22;
                end;

                u19 = v23:LoadAnimation(u18);
                u19.Looped = false;

                for _, v in pairs(v23:GetPlayingAnimationTracks()) do
                    v:Stop(0);
                end;
            elseif u18 and u18.Parent then
                u18:Destroy();
            end;
        end;

        local u24 = nil;

        if u2.UseCFrameEventually then
            task.delay(u2.CFrameUsageTime or 5, function() -- Line: 227
                -- upvalues: u2 (copy), u20 (ref), u8 (ref), rideRig (copy)
                u2.SpoofedCFrame = u2.From.CFrame;
                u2.From = nil;

                if u20 and u20.Parent then
                    u20:Destroy();
                end;

                u8.PrimaryPart.Anchored = true;
                u8:PivotTo(u2.SpoofedCFrame * u2.Offset);
                rideRig(u8);
            end);
        end;

        local NumberValue = Instance.new("NumberValue");
        game.Debris:AddItem(NumberValue, v17);
        NumberValue.Value = 0.1;
        ts:Create(NumberValue, TweenInfo.new(u2.LerpTime or 3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Value = 0.5
        }):Play();

        if u2.preload then
            if not game.Players.LocalPlayer.Character:WaitForChild("cutscenefire", 15) then
                return;
            end;

            if u2.customdata == "portal" then
                local guide = u2.guide;

                if guide and guide.Parent then
                    task.delay(1.5, function() -- Line: 261
                        -- upvalues: guide (copy), u2 (copy)
                        task.spawn(function() -- Line: 262
                            -- upvalues: guide (ref), u2 (ref)
                            for i = 1, 35 do
                                guide:PivotTo(u2.From.CFrame * CFrame.new(0, -3, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1));
                                task.wait();
                                local _ = i;
                            end;
                        end);
                    end);
                end;
            end;
        end;

        shared.SetCore(false, 3);
        local Accessory = Instance.new("Accessory");
        Accessory.Name = "NoRotate";
        Accessory.Parent = u2.Char;
        game.Debris:AddItem(Accessory, 35);

        if p3 then
            table.insert(p3, Accessory);
        end;

        local u25 = false;
        local CameraSubject = workspace_CurrentCamera.CameraSubject;
        local Attribute = Character:GetAttribute("CloneOwner");
        local CFrame2 = workspace_CurrentCamera.CFrame;

        local function u40(p26, p27) -- Line: 290
            -- upvalues: u25 (ref), CFrame2 (ref), workspace_CurrentCamera (copy), u2 (copy), LocalPlayer (copy), u24 (ref), Character (copy), Accessory (copy), NumberValue (copy), u8 (ref), u40 (ref), CameraSubject (ref), Attribute (copy), RunService (copy), ts (ref)
            if u25 then
                return;
            end;

            CFrame2 = workspace_CurrentCamera.CFrame;

            if u2.ForOthers then
                return;
            end;

            local CameraSmoothTransition = LocalPlayer.Character:FindFirstChild("CameraSmoothTransition");

            if u24 then
                u24:Disconnect();
            end;

            u25 = true;
            local v28 = not (p27 and p27.specialcall);
            local StopOthers = Character:FindFirstChild("StopOthers");

            if StopOthers and not (StopOthers:GetAttribute("customstop") or StopOthers:GetAttribute("ultimateforce")) then
                v28 = false;
            end;

            if u2.EndShake and Character == game.Players.LocalPlayer.Character then
                shared.repfire({
                    Effect = "Camshake",
                    Intensity = u2.EndShake,
                    Last = u2.EndShakeLast or nil
                });
            end;

            if u2.dontfix and v28 or StopOthers and StopOthers:GetAttribute("ultimateforce") then
                workspace.CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;

                if Accessory then
                    Accessory:Destroy();
                end;

                for _, v in pairs({ NumberValue, u8 }) do
                    if v and v.Parent then
                        v:Destroy();
                    end;
                end;

                if not (StopOthers and StopOthers:GetAttribute("ultimateforce")) then
                    task.delay(0.2, function() -- Line: 349
                        -- upvalues: LocalPlayer (ref), u25 (ref), u2 (ref), u40 (ref)
                        local CFrame3 = workspace.CurrentCamera.CFrame;
                        task.wait(0.75);

                        if workspace.CurrentCamera.CFrame == CFrame3 and (workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable and not (LocalPlayer.Character:FindFirstChild("RootAnchor") or LocalPlayer.Character:FindFirstChild("Freeze"))) then
                            u25 = false;
                            u2.dontfix = false;
                            u2.smooth = false;
                            u2.smoothin = false;
                            u40();
                        end;
                    end);

                    return;
                end;

                StopOthers:Destroy();
                u25 = true;
                workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                workspace_CurrentCamera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid;
                workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                shared.SetCore(true, 3);

                return;
            end;

            if u2.pauseothers then
                Character:SetAttribute("PausedCutscene", nil);

                if Accessory then
                    Accessory:Destroy();
                end;

                for _, v in pairs({ NumberValue, u8 }) do
                    if v and v.Parent then
                        v:Destroy();
                    end;
                end;

                return;
            end;

            if not LocalPlayer:FindFirstChild("SkippedEmote") then
                task.spawn(function() -- Line: 383
                    -- upvalues: Character (ref), workspace_CurrentCamera (ref)
                    local StopCutsceneFire = Character:FindFirstChild("StopCutsceneFire");
                    local v29 = not StopCutsceneFire and 0 or tonumber(StopCutsceneFire:GetAttribute("CoreDelay"));
                    workspace_CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                    task.delay(v29, function() -- Line: 392
                        shared.SetCore(true, 3);
                    end);

                    local function v30() -- Line: 396
                        -- upvalues: Character (ref)
                        if not Character:FindFirstChild("Freeze") then
                            return true;
                        end;
                    end;

                    if v30 then
                        local v31 = tick();

                        repeat
                            task.wait();

                            if v30 then
                                workspace.CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                            end;
                        until workspace.CurrentCamera.FieldOfView == 70 or (Character:FindFirstChild("Freeze") or tick() - v31 >= 0.1);
                    end;
                end);

                if tostring(u2.Anim) == "112471633691073" and u2.Char == LocalPlayer.Character then
                    for _, v in pairs(u2.Char.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://107649573628906" then
                            v:Play(0);
                            v:Stop(0);
                        end;
                    end;
                end;

                Accessory:Destroy();
                local Custom = Enum.CameraType.Custom;

                if shared.isconsole or shared.ismobile then
                    Custom = Enum.CameraType.Track;
                end;

                local NoSmoothTransition = Character:FindFirstChild("NoSmoothTransition");

                if (u2.smooth or CameraSmoothTransition) and (not NoSmoothTransition and u2.Char == LocalPlayer.Character) then
                    if CameraSmoothTransition then
                        CameraSmoothTransition:Destroy("");
                    end;

                    if Character:GetAttribute("CloneOwner") then
                        local v32 = nil;

                        for _, child in pairs(workspace.Live:GetChildren()) do
                            if child.Name == Character:GetAttribute("CloneOwner") then
                                CameraSubject = child.Torso;
                                v32 = child;
                                break;
                            end;
                        end;

                        if v32 and v32:GetAttribute("TooSlow") then
                            return;
                        end;
                    end;

                    if Attribute and Character:GetAttribute("Old") == Attribute then
                        return;
                    end;

                    if not (u2.CutsceneBind or u2.DontDestroy) then
                        for _, v in pairs({ NumberValue, u8 }) do
                            if v and v.Parent then
                                v:Destroy();
                            end;
                        end;
                    end;

                    local u33 = {
                        Timeduration = 1,
                        EasingStyle = Enum.EasingStyle.Exponential,
                        EasingDirection = Enum.EasingDirection.Out
                    };
                    local os_clock_ret = os.clock();
                    local u34 = false;
                    local CFrame3 = workspace_CurrentCamera.CFrame;
                    local u35 = false;
                    RunService:BindToRenderStep("CutsceneCameraSmoothOut" .. os_clock_ret, Enum.RenderPriority.Camera.Value, function() -- Line: 495
                        -- upvalues: workspace_CurrentCamera (ref), os_clock_ret (copy), u2 (ref), CFrame3 (copy), u34 (ref), u35 (ref), RunService (ref), CFrame2 (ref), ts (ref), u33 (copy)
                        local CFrame4 = workspace_CurrentCamera.CFrame;
                        local v36 = (os.clock() - os_clock_ret) / (u2.smoothtime or 0.6);
                        local v37 = CFrame4.LookVector:Dot(CFrame3.LookVector);
                        local math_clamp_ret = math.clamp(v37, -1, 1);
                        local math_acos_ret = math.acos(math_clamp_ret);
                        local math_deg_ret = math.deg(math_acos_ret);

                        if math.abs(math_deg_ret) > 1.75 then
                            u34 = true;
                        end;

                        if u34 or u35 and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                            RunService:UnbindFromRenderStep("CutsceneCameraSmoothOut" .. os_clock_ret);

                            return;
                        end;

                        if v36 >= 1 then
                            RunService:UnbindFromRenderStep("CutsceneCameraSmoothOut" .. os_clock_ret);

                            return;
                        end;

                        workspace_CurrentCamera.CFrame = CFrame2:Lerp(CFrame4, ts:GetValue(v36, u33.EasingStyle, u33.EasingDirection));
                    end);
                    workspace_CurrentCamera.CameraType = Custom;
                    workspace_CurrentCamera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid;
                    u35 = true;
                    local StopCutsceneFire = u2.Char:FindFirstChild("StopCutsceneFire");
                    local v38;

                    if StopCutsceneFire then
                        v38 = tonumber(StopCutsceneFire:GetAttribute("CoreDelay"));
                    else
                        v38 = nil;
                    end;

                    if v38 then
                        task.wait(v38);
                    end;

                    shared.SetCore(true, nil, true);

                    return;
                end;

                if Character:GetAttribute("CloneOwner") then
                    local v39 = nil;

                    for _, child in pairs(workspace.Live:GetChildren()) do
                        if child.Name == Character:GetAttribute("CloneOwner") then
                            CameraSubject = child.Torso;
                            v39 = child;
                            break;
                        end;
                    end;

                    if v39 and v39:GetAttribute("TooSlow") then
                        return;
                    end;
                end;

                if Attribute and Character:GetAttribute("Old") == Attribute then
                    return;
                end;

                workspace_CurrentCamera.CameraType = Custom;
                workspace_CurrentCamera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid;
            end;

            if not (u2.CutsceneBind or u2.DontDestroy) then
                for _, v in pairs({ NumberValue, u8 }) do
                    if v and v.Parent then
                        v:Destroy();
                    end;
                end;
            end;

            shared.SetCore(true, nil, true);
        end;

        local u41 = tick();
        local u42 = 0;

        if u19 then
            if u2.notinstant then
                u19:Play();
            else
                u19:Play(0);
            end;
        end;

        if u2.synchronise then
            task.delay(0.5, function() -- Line: 586
                -- upvalues: u2 (copy), u19 (ref)
                if u2.TimePosition then
                    u19.TimePosition = u2.TimePosition + 0.5;

                    return;
                end;

                u19.TimePosition = 0.5;
            end);
        end;

        if u2.TimePosition then
            u19.TimePosition = u2.TimePosition;
        end;

        local u43;

        if u2.portal then
            u43 = script.Fovs.CoscFOV;
        else
            u43 = nil;
        end;

        if u2.CustomSpeed then
            u19:AdjustSpeed(u2.CustomSpeed);
        end;

        local u44 = false;

        if u2.SpecificStart then
            u42 = u2.SpecificStart;
            ForceAco = true;
        end;

        local u45 = tick();
        local u46 = false;
        local u47 = nil;

        if not u8:GetAttribute("AnimSpeedAdjustment") then
            u8:SetAttribute("AnimSpeedAdjustment", 1);
        end;

        if u2.CustomSpeed then
            u8:SetAttribute("AnimSpeedAdjustment", u2.CustomSpeed);
        end;

        if u2.EmberDelay then
            task.delay(3, function() -- Line: 632
                -- upvalues: u19 (ref)
                u19:AdjustSpeed(0.8);
            end);
        end;

        local Attribute2 = u8:GetAttribute("AnimSpeedAdjustment");

        for _, descendant in pairs(u8:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Transparency = 1;
            end;
        end;

        if not u2.ForOthers then
            workspace.Camera:SetAttribute("paused", false);
        end;

        local u48;

        if UserChar then
            u48 = UserChar:FindFirstChild("DoingEmote");
        else
            u48 = nil;
        end;

        local u49 = nil;
        local u50 = false;
        local Name = u2.Name;

        if Name and not LocalPlayer.Character:FindFirstChild("DelayRespawn") then
            Name = nil;

            for _, v in pairs(LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
                if v.Animation.AnimationId == "rbxassetid://113450724032380" then
                    u49 = v;
                    u50 = true;
                    break;
                end;
            end;
        end;

        if u2.NoLerpFast then
            task.delay(u2.NoLerpFast, function() -- Line: 670
                -- upvalues: u2 (copy)
                u2.NoLerp = true;

                if u2.Relerp then
                    task.delay(0.5, function() -- Line: 673
                        -- upvalues: u2 (ref)
                        u2.NoLerp = false;
                    end);
                end;
            end);
        end;

        local Subject = u2.Subject;
        local u51 = nil;

        if Subject then
            if typeof(Subject) == "string" then
                u51 = u8:FindFirstChild(Subject) or u51;
            end;

            u51 = u51 or u9;
            workspace_CurrentCamera.CameraSubject = u51;
        end;

        local os_clock_ret = os.clock();
        local CFrame3 = workspace_CurrentCamera.CFrame;
        local FieldOfView = workspace_CurrentCamera.FieldOfView;

        local function easeFov(p52) -- Line: 697
            -- upvalues: u2 (copy), os_clock_ret (copy), lerp (ref), FieldOfView (copy), ts (ref)
            local v53 = u2.smoothinFov and (os.clock() - os_clock_ret) / (u2.smoothinTime or 0.75) or 1;

            if v53 >= 1 then
                return p52;
            end;

            return lerp(FieldOfView, p52, ts:GetValue(v53, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out));
        end;

        local CFrame_new_ret = CFrame.new();

        if u2.ManualOffset and u8:FindFirstChild("ManualFrames") then
            local SpecificStart = u2.SpecificStart;
            local ManualFrames = u8.ManualFrames;
            local v54;

            if ManualFrames:IsA("ModuleScript") then
                v54 = require(ManualFrames)[math.ceil(SpecificStart)];
            else
                local math_ceil_ret = math.ceil(SpecificStart);
                local v55 = ManualFrames:FindFirstChild((tostring(math_ceil_ret)));
                v54 = v55 and v55.Value;
            end;

            if v54 then
                CFrame_new_ret = v54:Inverse();
            end;
        end;

        local u56;

        if u2.FirstCFrame then
            u56 = u2.Char.PrimaryPart.CFrame;
        else
            u56 = nil;
        end;

        local pauseothers = u2.pauseothers;

        if pauseothers then
            Character:SetAttribute("PausedCutscene", true);
        end;

        local u57 = false;

        if u2.stoptime then
            task.delay(u2.stoptime, function() -- Line: 733
                -- upvalues: u40 (ref)
                return u40();
            end);
        end;

        local ManualFrames = u8:FindFirstChild("ManualFrames");
        local u58;

        if ManualFrames and ManualFrames:IsA("ModuleScript") then
            u58 = require(ManualFrames);
            ManualFrames = nil;
        else
            u58 = nil;
        end;

        local u59 = nil;
        local u60 = u8:FindFirstChild("FieldOfView") or u8:FindFirstChild("FOV");

        if u60 and u60:IsA("ModuleScript") then
            local v61 = not FindPart and u2.SpecificRig and u2.SpecificRig:FindFirstChild(u60.Name);

            if v61 and v61:IsA("ModuleScript") then
                u60 = v61;
            end;

            u15 = u15 or require(u60);
            u60 = nil;
        end;

        u24 = RunService.RenderStepped:Connect(function(p62) -- Line: 755
            -- upvalues: Character (copy), pauseothers (copy), u57 (ref), u2 (copy), u19 (ref), Attribute2 (ref), u25 (ref), u24 (ref), LocalPlayer (copy), u40 (ref), u50 (ref), u49 (ref), Name (ref), u48 (ref), UserChar (copy), u13 (ref), Bind (copy), u9 (ref), ForceAco (ref), workspace_CurrentCamera (copy), u51 (ref), u8 (ref), u42 (ref), u21 (ref), u15 (ref), u60 (ref), u43 (ref), u41 (copy), u46 (ref), u47 (ref), NumberValue (copy), ManualFrames (ref), u58 (ref), u44 (ref), u56 (ref), CFrame_new_ret (ref), u45 (copy), os_clock_ret (copy), CFrame3 (copy), ts (ref), u59 (ref), easeFov (copy), lerp (ref)
            if Character:GetAttribute("PausedCutscene") and not pauseothers then
                if not u57 then
                    if not u2.keepcutscenemoving then
                        u19:AdjustSpeed(0);
                    end;

                    u57 = true;
                end;

                return;
            end;

            if u57 then
                u19:AdjustSpeed(Attribute2 or 1);
                u57 = false;
            end;

            if u25 then
                return u24:Disconnect();
            end;

            if u2.ForOthers then
                return u24:Disconnect();
            end;

            local Character2 = LocalPlayer.Character;
            local v63;

            if Character2 then
                v63 = Character2:FindFirstChild("StopOthers");
            else
                v63 = Character2;
            end;

            if v63 and v63:GetAttribute("customstop") then
                v63 = nil;
            end;

            if v63 and v63:GetAttribute("ultimateforce") then
                return u40(nil, {
                    specialcall = true
                });
            end;

            if Character2 and Character2:FindFirstChild("Ragdoll") or v63 and not u2.StopOthers then
                return u40(nil, {
                    specialcall = true
                });
            end;

            if not (Character and (Character.Parent and not Character:FindFirstChild("CancelEmote"))) then
                u40();

                return u24:Disconnect();
            end;

            if u50 and not (u49 and u49.IsPlaying) then
                u40(nil, {
                    specialcall = true
                });

                return u24:Disconnect();
            end;

            if Name and (Name == "Last Will" and (Character2 and not Character2:FindFirstChild("DelayRespawn"))) then
                u40();

                return u24:Disconnect();
            end;

            if not (Character2 and Character2.Parent) then
                u40(nil, {
                    specialcall = true
                });

                return u24:Disconnect();
            end;

            if workspace:FindFirstChild("CancelCutscene") then
                u40();

                return u24:Disconnect();
            end;

            if u48 and (UserChar and (UserChar:FindFirstChild("CancelEmote2") or UserChar:FindFirstChild("CancelEmote"))) then
                u40();

                return u24:Disconnect();
            end;

            local Attribute3 = workspace.Camera:GetAttribute("Paused");

            if Attribute3 and workspace:FindFirstChild("ForceStopCutscenes") then
                u40();

                return;
            end;

            if u13 and not (Bind and (Bind.Parent and not (Bind.Parent and Bind:GetAttribute("ForceDestroy")))) then
                u24:Disconnect();

                return u40();
            end;

            if not (Attribute3 or (u25 or Character:FindFirstChild("Distorting"))) then
                if not (u9 and (u9.Parent or ForceAco) or ForceAco) then
                    u24:Disconnect();

                    return u40();
                end;

                if u2.Subject and workspace_CurrentCamera.CameraSubject ~= u51 then
                    workspace_CurrentCamera.CameraSubject = u51;
                end;

                local Attribute4 = u8:GetAttribute("AnimSpeedAdjustment");

                if Attribute4 ~= Attribute2 then
                    Attribute2 = Attribute4;
                    u19:AdjustSpeed(Attribute2);
                end;

                u42 = u42 + p62 * 60;
                local v64;

                if u2.Time then
                    v64 = math.ceil(u19.TimePosition * 60);
                else
                    v64 = math.ceil(u42);
                end;

                local v65 = Vector3.new(0, 0, 0);

                if u8:IsA("Model") and (not u8.Parent or (u8:GetAttribute("ForceDestroy") or u2.AnimSent and not u2.AnimSent.IsPlaying)) then
                    u24:Disconnect();

                    return u40();
                end;

                if u2.CFrameRetain and (u9.CFrame ~= u21 and typeof(u21) == "CFrame") then
                    u8:PivotTo(u21);
                end;

                if shared.currenttopbar and shared.currenttopbar.b ~= false then
                    shared.SetCore(false, 3);
                end;

                local v66 = u15 or (u60 and (u60.Parent and u60) or nil);

                if not v66 and u43 then
                    if typeof(u43) == "Instance" and u43:IsA("ModuleScript") then
                        v66 = require(u43);
                    else
                        v66 = u43;
                    end;
                end;

                if u2.NoFov then
                    v66 = false;
                end;

                if u2.StopFOVAfter and tick() - u41 > u2.StopFOVAfter then
                    v66 = nil;
                end;

                if u2.SlowAfter and (tick() - u41 > u2.SlowAfter and not u46) then
                    u46 = true;
                    u19:AdjustSpeed(0.1);
                    u47 = true;
                end;

                if u2.EnableShakeAfter and tick() - u41 > u2.EnableShakeAfter then
                    local v67 = shared.shakes or { 0, 0, 0 };
                    v65 = Vector3.new(v67[1], v67[2], v67[3]);
                    NumberValue.Value = 1 - 2.5e-7 ^ p62;
                end;

                if ManualFrames and ManualFrames.Parent or u58 then
                    local v68, v69;

                    if u58 then
                        v68 = u58[math.ceil(u42)];
                        v69 = v68 ~= nil and 1 or nil;
                    else
                        v69 = ManualFrames:FindFirstChild((math.ceil(u42)));

                        if v69 then
                            v68 = v69.Value;
                        else
                            v68 = v69;
                        end;
                    end;

                    if v69 then
                        u44 = true;

                        if u2.ManualOffset then
                            local CFrame4 = u2.Char.PrimaryPart.CFrame;

                            if u2.UseCFrame then
                                CFrame4 = u2.UseCFrame;
                            end;

                            if u2.FirstCFrame and u56 then
                                CFrame4 = u56;
                            end;

                            workspace_CurrentCamera.CFrame = CFrame4 * (u2.ManualOffset or CFrame.new()) * CFrame_new_ret * v68;
                        else
                            workspace_CurrentCamera.CFrame = u2.Char.PrimaryPart.CFrame * v68;
                        end;

                        if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        end;
                    end;

                    if not v69 and u44 or Character2 and Character2:FindFirstChild("stoprncam") then
                        u40();
                    end;
                else
                    if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                    end;

                    if u2.basic then
                        if tick() - u45 >= 0.25 then
                            workspace_CurrentCamera.CFrame = u9.CFrame + v65;
                        else
                            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:Lerp(u9.CFrame, 1 - 0.00001 ^ p62);
                        end;
                    else
                        local v70;

                        if u2.NoLerp then
                            v70 = not u47;
                        else
                            v70 = u2.NoLerpAfter;

                            if v70 then
                                if NumberValue.Value == 0.5 then
                                    v70 = not u47;
                                else
                                    v70 = false;
                                end;
                            end;
                        end;

                        if u2.LerpAfter and NumberValue.Value == 0.5 then
                            v70 = false;
                        end;

                        if v70 then
                            workspace_CurrentCamera.CFrame = u9.CFrame + v65;
                        else
                            local v71 = u9.CFrame + v65;

                            if u47 then
                                if u47 == true then
                                    u47 = CFrame.lookAlong(v71.Position, v71.LookVector * Vector3.new(1, 0, 1));
                                end;

                                if u47 ~= true then
                                    v71 = v71 - u47.lookVector * 35 + Vector3.new(0, 7, 0);
                                end;
                            end;

                            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:Lerp(v71, 1 - 0.00001 ^ p62);
                        end;
                    end;
                end;

                if u2.smoothin then
                    local v72 = u2.smoothinTime or 0.75;
                    local v73 = (os.clock() - os_clock_ret) / v72;

                    if v73 < 0.75 then
                        workspace_CurrentCamera.CFrame = CFrame3:Lerp(workspace_CurrentCamera.CFrame, ts:GetValue(v73, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out));
                    end;
                end;

                if v66 and not u25 then
                    if type(v66) == "table" then
                        local v74 = v66[v64];

                        if v74 == nil and (u59 and v64 - u59 > 1) then
                            for i = v64 - 1, u59 + 1, -1 do
                                if v66[i] ~= nil then
                                    v74 = v66[i];
                                    break;
                                end;

                                local _ = i;
                            end;
                        end;

                        u59 = v64;

                        if v74 ~= nil then
                            if u2.NoLerp and not u2.fovlerp or u2.NoLerpAfter and NumberValue.Value == 0.5 then
                                workspace_CurrentCamera.FieldOfView = easeFov((tonumber(v74)));

                                return;
                            end;

                            workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, tonumber(v74), 1 - 0.75 ^ math.min(p62 * 60, 1));
                        end;
                    else
                        local start = v66:FindFirstChild("start");
                        local v75 = v66:FindFirstChild((tostring(v64)));
                        local v76;

                        if start and not v75 then
                            v75 = start.Values;
                            v76 = true;
                        else
                            v76 = false;
                        end;

                        if v75 then
                            if not v75:IsA("NumberValue") then
                                if v76 then
                                    v75 = v75:FindFirstChild((tostring(v64)));
                                else
                                    v75 = v75.Values:FindFirstChildOfClass("NumberValue");
                                end;
                            end;

                            if v75 and v75:IsA("NumberValue") then
                                if u2.NoLerp and not u2.fovlerp or u2.NoLerpAfter and NumberValue.Value == 0.5 then
                                    workspace_CurrentCamera.FieldOfView = tonumber(v75.Value);

                                    return;
                                end;

                                workspace_CurrentCamera.FieldOfView = lerp(workspace_CurrentCamera.FieldOfView, tonumber(v75.Value), 0.25);
                            end;
                        end;
                    end;
                end;
            end;
        end);
        local u77;

        if u19 then
            u77 = u19.Stopped:Connect(function() -- Line: 1054
                -- upvalues: u40 (ref)
                u40();
            end);
        else
            u77 = nil;
        end;

        u8:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1059
            -- upvalues: u8 (ref), u25 (ref), u40 (ref)
            if u8.Parent or u25 then
                return;
            end;

            wait(1);

            if u25 then
                return;
            end;

            u40(nil, {
                specialcall = true
            });
        end);
        local u78 = u2.Char:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 1072
            -- upvalues: u2 (copy), u40 (ref)
            if not u2.Char.Parent then
                u40(nil, {
                    specialcall = true
                });
            end;
        end);
        task.delay(v17, function() -- Line: 1078
            -- upvalues: u77 (ref), u78 (copy), u24 (ref), u40 (ref)
            if u77 then
                u77:Disconnect();
            end;

            if u78 then
                u78:Disconnect();
            end;

            if u24 then
                u40(nil, {
                    specialcall = true
                });
            end;
        end);

        return u40, u8, u20, u19;
    end;
end;