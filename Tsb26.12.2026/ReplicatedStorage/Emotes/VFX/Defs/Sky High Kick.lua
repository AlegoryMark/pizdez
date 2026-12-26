-- ModuleScript: Sky High Kick
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Sky High Kick

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local ContentProvider = game:GetService("ContentProvider");
    local TweenService = game:GetService("TweenService");
    local HttpService = game:GetService("HttpService");
    local KillHandoff = require(script.VfxMods.KillHandoff);
    local u2 = script.RealAssets["Sky High Kick"];
    local u3 = 0;
    task.spawn(function() -- Line: 12
        -- upvalues: u2 (copy), ContentProvider (copy)
        local v4 = {};

        for _, descendant in ipairs(u2:GetDescendants()) do
            if descendant:IsA("Animation") or (descendant:IsA("Sound") or descendant:IsA("ParticleEmitter")) then
                table.insert(v4, descendant);
            end;
        end;

        pcall(ContentProvider.PreloadAsync, ContentProvider, v4);
    end);

    local function returnCamera(u5, u6, u7, u8, u9) -- Line: 19
        -- upvalues: Players (copy), u3 (ref), HttpService (copy), RunService (copy), TweenService (copy)
        local LocalPlayer = Players.LocalPlayer;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not (u8 and (workspace_CurrentCamera and (LocalPlayer.Character == u5 and u6 == u3))) then
            return;
        end;

        local u10 = "ImportedKillCameraReturn_" .. HttpService:GenerateGUID(false);
        local os_clock_ret = os.clock();
        local u11 = LocalPlayer:GetAttribute("S_FOV") or 70;
        RunService:BindToRenderStep(u10, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 24
            -- upvalues: u5 (copy), u6 (copy), u3 (ref), LocalPlayer (copy), workspace_CurrentCamera (copy), u7 (copy), RunService (ref), u10 (copy), os_clock_ret (copy), u11 (copy), TweenService (ref), u8 (copy), u9 (copy)
            local v12 = u5:FindFirstChildOfClass("Humanoid");
            local DoingEmote = u5:FindFirstChild("DoingEmote");

            if u6 ~= u3 or (LocalPlayer.Character ~= u5 or not (v12 and (v12.Health > 0 and (workspace.CurrentCamera == workspace_CurrentCamera and (workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and (not DoingEmote or DoingEmote == u7)))))) then
                RunService:UnbindFromRenderStep(u10);

                return;
            end;

            local v13 = (os.clock() - os_clock_ret) / 0.6;
            local math_clamp_ret = math.clamp(v13, 0, 1);

            if math_clamp_ret >= 1 then
                workspace_CurrentCamera.FieldOfView = u11;
                RunService:UnbindFromRenderStep(u10);

                return;
            end;

            local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            workspace_CurrentCamera.CFrame = u8:Lerp(workspace_CurrentCamera.CFrame, Value);
            workspace_CurrentCamera.FieldOfView = u9 + (u11 - u9) * Value;
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u14) -- Line: 47, Name: StartupFunction
            -- upvalues: Players (copy), u3 (ref), KillHandoff (copy), RunService (copy), u2 (copy), returnCamera (copy), u1 (copy)
            task.spawn(function() -- Line: 48
                -- upvalues: u14 (copy), Players (ref), u3 (ref), KillHandoff (ref), RunService (ref), u2 (ref), returnCamera (ref), u1 (ref)
                local Char = u14.Char;
                local targChar = u14.targChar;
                local Bind = u14.Bind;
                local RealAnim = u14.RealAnim;
                local u15;

                if Char then
                    u15 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u15 = Char;
                end;

                local v16;

                if Char then
                    v16 = Char:FindFirstChildOfClass("Humanoid");
                else
                    v16 = Char;
                end;

                if not (u15 and (v16 and (targChar and (Bind and not Bind:GetAttribute("ImportedKillCutsceneActive"))))) then
                    return;
                end;

                Bind:SetAttribute("ImportedKillCutsceneActive", true);

                if not (RealAnim and (RealAnim.IsPlaying and Bind.Parent == Char)) then
                    return;
                end;

                local LocalPlayer = Players.LocalPlayer;
                local u17 = (LocalPlayer.Character == Char or LocalPlayer.Character == targChar) and true or LocalPlayer.Character == u14.CutsceneBind;
                local Character = LocalPlayer.Character;
                local u18 = u3;
                local u19;

                if u17 then
                    u3 = u3 + 1;
                    u18 = u3;
                    u19 = Character:FindFirstChild("DoingEmote");
                else
                    u19 = nil;
                end;

                local u20 = nil;
                local FieldOfView = workspace.CurrentCamera.FieldOfView;
                local TimePosition = RealAnim.TimePosition;
                local u21 = {};
                local u22 = {};
                local u23 = false;
                local u24 = nil;
                local u25 = nil;
                local u26 = nil;
                local u27, u28, u29 = KillHandoff(targChar, "Sky High Kick", u15.CFrame, Char);
                local u30 = false;
                local u31 = nil;
                local u32 = nil;
                local u33 = nil;
                u33 = RunService.RenderStepped:Connect(function(p34) -- Line: 68
                    -- upvalues: u30 (ref), targChar (copy), RealAnim (copy), u31 (ref), u32 (ref), u2 (ref), u27 (copy), u28 (copy), u33 (ref)
                    if u30 then
                        if u28(p34) then
                            u33:Disconnect();
                        end;
                    else
                        if not (targChar.Parent and targChar:FindFirstChild("Torso")) then
                            return;
                        end;

                        local Position = targChar.Torso.Position;
                        local TimePosition2 = RealAnim.TimePosition;
                        local v35 = u31;

                        if v35 then
                            if u32 < TimePosition2 then
                                v35 = (Position - u31) / (TimePosition2 - u32);
                            else
                                v35 = false;
                            end;
                        end;

                        u31 = Position;
                        u32 = TimePosition2;

                        if RealAnim.IsPlaying and (u2:GetAttribute("VictimReleaseTime") <= TimePosition2 and TimePosition2 < u2:GetAttribute("VictimReleaseTime") + 0.12) then
                            u30 = true;
                            u27(v35);
                        end;
                    end;
                end);
                local u36 = u2.Sound:Clone();
                u36.Looped = false;
                u36.Name = ("Sky High Kick"):gsub(" ", "") .. (u17 and "_CutsceneAudio" or "_OutsideAudio");
                u36.Parent = u17 and game:GetService("SoundService") or (Char:FindFirstChild("Torso") or u15);
                local u37 = false;
                local u38 = false;
                local u39 = false;
                local u40 = {};
                local Name = Bind.Name;

                local function stopAudio() -- Line: 87
                    -- upvalues: u40 (copy), u36 (copy)
                    for _, v in ipairs(u40) do
                        v:Disconnect();
                    end;

                    table.clear(u40);
                    u36:Destroy();
                end;

                table.insert(u40, u36.Destroying:Connect(function() -- Line: 92
                    -- upvalues: u40 (copy)
                    for _, v in ipairs(u40) do
                        v:Disconnect();
                    end;

                    table.clear(u40);
                end));
                table.insert(u40, u36.Ended:Connect(function() -- Line: 96
                    -- upvalues: u38 (ref), u40 (copy), u36 (copy)
                    u38 = true;

                    for _, v in ipairs(u40) do
                        v:Disconnect();
                    end;

                    table.clear(u40);
                    u36:Destroy();
                end));
                table.insert(u40, v16.Died:Connect(stopAudio));
                table.insert(u40, Char.Destroying:Connect(stopAudio));
                table.insert(u40, LocalPlayer.CharacterAdded:Connect(stopAudio));

                local function connect(p41, p42) -- Line: 100
                    -- upvalues: u21 (copy)
                    table.insert(u21, p41:Connect(p42));
                end;

                local function alive() -- Line: 101
                    -- upvalues: u23 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy)
                    local v43 = not u23;

                    if v43 then
                        if Bind.Parent == Char then
                            v43 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                        else
                            v43 = false;
                        end;
                    end;

                    return v43;
                end;

                local function finish() -- Line: 105
                    -- upvalues: u23 (ref), u30 (ref), u39 (ref), u33 (ref), u29 (copy), u21 (copy), TimePosition (ref), RealAnim (copy), u2 (ref), u24 (ref), u25 (ref), u26 (ref), u17 (copy), Character (copy), Char (copy), LocalPlayer (copy), u18 (ref), u3 (ref), targChar (copy), returnCamera (ref), u19 (ref), u20 (ref), FieldOfView (ref), u36 (copy), Name (copy), Bind (copy), RunService (ref), u40 (copy), u22 (copy)
                    if u23 then
                        return;
                    end;

                    u23 = true;

                    if u30 and not u39 then
                        task.delay(1.2, function() -- Line: 111
                            -- upvalues: u33 (ref), u29 (ref)
                            u33:Disconnect();
                            u29();
                        end);
                    else
                        u33:Disconnect();
                        u29();
                    end;

                    for _, v in ipairs(u21) do
                        v:Disconnect();
                    end;

                    TimePosition = math.max(TimePosition, RealAnim.TimePosition);
                    local u44 = not u39 and TimePosition >= u2:GetAttribute("PlayerLength") - 0.12;
                    local u45 = u24;
                    local u46 = u25;
                    local u47 = u26;
                    task.spawn(function() -- Line: 117
                        -- upvalues: u45 (copy), u47 (copy), u46 (copy), u17 (ref), Character (ref), Char (ref), LocalPlayer (ref), u18 (ref), u3 (ref), targChar (ref), u44 (copy), returnCamera (ref), u19 (ref), u20 (ref), FieldOfView (ref)
                        if u45 then
                            pcall(u45);
                        end;

                        if u47 then
                            u47:Stop(0);
                        end;

                        if u46 and u46.Parent then
                            u46:Destroy();
                        end;

                        if u17 and (Character ~= Char and (LocalPlayer.Character == Character and u18 == u3)) then
                            local workspace_CurrentCamera = workspace.CurrentCamera;
                            local v48 = targChar:IsDescendantOf(workspace) and targChar or Character;
                            local v49 = v48:FindFirstChild("Head") or (v48:FindFirstChild("Torso") or Character:FindFirstChildOfClass("Humanoid"));

                            if workspace_CurrentCamera and v49 then
                                workspace_CurrentCamera.CameraType = (shared.isconsole or shared.ismobile) and Enum.CameraType.Track or Enum.CameraType.Custom;
                                workspace_CurrentCamera.CameraSubject = v49;
                            end;
                        elseif u17 and u44 then
                            returnCamera(Character, u18, u19, u20, FieldOfView);
                        end;
                    end);
                    task.spawn(function() -- Line: 132
                        -- upvalues: u39 (ref), Char (ref), u36 (ref), Name (ref), RealAnim (ref), Bind (ref), RunService (ref), u33 (ref), u29 (ref), u40 (ref), TimePosition (ref)
                        local v50 = os.clock() + 0.4;

                        while not u39 and (Char.Parent and (u36.Parent and (Char:GetAttribute("ImportedKillCutsceneCompleted") ~= Name and (os.clock() < v50 or RealAnim.IsPlaying and (Bind.Parent == Char and os.clock() < v50 + 1.6))))) do
                            RunService.Heartbeat:Wait();
                        end;

                        if not (u39 or (not u36.Parent or Char:GetAttribute("ImportedKillCutsceneCompleted") ~= Name)) then
                            if u36.TimePosition < TimePosition - 0.5 then
                                for _, v in ipairs(u40) do
                                    v:Disconnect();
                                end;

                                table.clear(u40);
                                u36:Destroy();

                                return;
                            end;

                            u36.PlaybackSpeed = 1;

                            if u36.IsPaused then
                                u36:Resume();
                            end;

                            game:GetService("Debris"):AddItem(u36, math.max(u36.TimeLength - u36.TimePosition, 0) + 1);

                            return;
                        end;

                        u33:Disconnect();
                        u29();

                        for _, v in ipairs(u40) do
                            v:Disconnect();
                        end;

                        table.clear(u40);
                        u36:Destroy();
                    end);

                    for _, v in ipairs(u22) do
                        v:Destroy();
                    end;
                end;

                table.insert(u21, Bind.AncestryChanged:Connect(function() -- Line: 150
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish();
                    end;
                end));
                table.insert(u21, RealAnim.Stopped:Connect(finish));
                table.insert(u21, RealAnim.DidLoop:Connect(finish));
                table.insert(u21, v16.Died:Connect(function() -- Line: 153
                    -- upvalues: u39 (ref), finish (copy)
                    u39 = true;
                    finish();
                end));
                table.insert(u21, Char.Destroying:Connect(finish));
                table.insert(u21, targChar.Destroying:Connect(finish));
                table.insert(u21, LocalPlayer.CharacterAdded:Connect(finish));
                table.insert(u21, Char.ChildAdded:Connect(function(p51) -- Line: 157
                    -- upvalues: u39 (ref), u40 (copy), u36 (copy)
                    local v52 = p51:GetAttribute("DontInterrupt") or p51:GetAttribute("DontInterupt");

                    if p51.Name == "CancelEmote" or (p51.Name == "CancelEmote2" or p51.Name == "Ragdoll") or not (p51.Name ~= "Freeze" and (p51.Name ~= "Slowed" and p51.Name ~= "Stunned") or v52) then
                        u39 = true;

                        for _, v in ipairs(u40) do
                            v:Disconnect();
                        end;

                        table.clear(u40);
                        u36:Destroy();
                    end;
                end));

                local function emitEffect(p53, p54) -- Line: 164
                    -- upvalues: u2 (ref), u22 (copy)
                    local v55 = u2:FindFirstChild(p53);

                    if not v55 then
                        return;
                    end;

                    local v56 = v55:Clone();
                    local v57 = workspace:FindFirstChild("Thrown") or workspace;
                    v56.CFrame = p54;
                    v56.Parent = v57;
                    table.insert(u22, v56);
                    game:GetService("Debris"):AddItem(v56, 3);

                    for _, descendant in ipairs(v56:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;
                end;

                if u17 then
                    task.spawn(function() -- Line: 176
                        -- upvalues: u23 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy), u1 (ref), u14 (ref), u15 (copy), u2 (ref), u20 (ref), FieldOfView (ref), u24 (ref), u25 (ref), u26 (ref)
                        local v58 = not u23;

                        if v58 then
                            if Bind.Parent == Char then
                                v58 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                            else
                                v58 = false;
                            end;
                        end;

                        if not v58 then
                            return;
                        end;

                        local v63, v64, v65, _, v66 = pcall(function() -- Line: 178
                            -- upvalues: u1 (ref), Char (ref), targChar (ref), u14 (ref), u15 (ref), RealAnim (ref), Bind (ref), u2 (ref), u20 (ref), FieldOfView (ref)
                            return u1.cutsceneEvent({
                                ActualPart = "camera",
                                Time = true,
                                NoLerp = true,
                                NoFov = true,
                                smoothin = true,
                                smoothinTime = 0.5,
                                smooth = true,
                                smoothtime = 0.6,
                                deletiontime = 15,
                                Char = Char,
                                Victim = targChar,
                                CutsceneBind = u14.CutsceneBind,
                                From = u15,
                                AnimSent = RealAnim,
                                Bind = Bind,
                                SpecificRig = u2.CameraRig,
                                Anim = tonumber(u2.CameraAnimation.AnimationId:match("%d+")),
                                Offset = u2:GetAttribute("CameraOffset"),
                                TimePosition = RealAnim.TimePosition,
                                CustomSpeed = RealAnim.Speed,

                                CameraOverride = function(p59, p60, p61, p62) -- Line: 185, Name: CameraOverride
                                    -- upvalues: u20 (ref), FieldOfView (ref)
                                    u20 = p62.CFrame;
                                    FieldOfView = workspace.CurrentCamera.FieldOfView;

                                    return nil;
                                end
                            });
                        end);

                        if v63 then
                            u24 = v64;
                            u25 = v65;
                            u26 = v66;

                            if v66 then
                                v66.Looped = false;
                            end;

                            local v67 = not u23;

                            if v67 then
                                if Bind.Parent == Char then
                                    v67 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                                else
                                    v67 = false;
                                end;
                            end;

                            if not v67 then
                                if v64 then
                                    pcall(v64);
                                end;

                                if v65 and v65.Parent then
                                    game:GetService("Debris"):AddItem(v65, 0.65);
                                end;
                            end;
                        else
                            warn("[" .. "Sky High Kick" .. "] Camera: " .. tostring(v64));
                        end;
                    end);
                end;

                table.insert(u21, RunService.Heartbeat:Connect(function() -- Line: 200
                    -- upvalues: u23 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy), finish (copy), TimePosition (ref), u26 (ref), u36 (copy), u38 (ref), u37 (ref)
                    local v68 = not u23;

                    if v68 then
                        if Bind.Parent == Char then
                            v68 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                        else
                            v68 = false;
                        end;
                    end;

                    if not v68 then
                        finish();

                        return;
                    end;

                    local TimePosition2 = RealAnim.TimePosition;
                    local math_max_ret = math.max(RealAnim.Speed, 0);

                    if RealAnim.Length > 0 and (TimePosition >= RealAnim.Length - 0.25 and TimePosition2 < TimePosition - 0.25) then
                        finish();

                        return;
                    end;

                    TimePosition = math.max(TimePosition, TimePosition2);

                    if u26 and u26.IsPlaying then
                        u26:AdjustSpeed(math_max_ret);

                        if TimePosition2 < u26.Length - 0.04 and math.abs(u26.TimePosition - TimePosition2) > 0.04 then
                            u26.TimePosition = TimePosition2;
                        end;
                    end;

                    if u36.IsLoaded and (not u38 and TimePosition2 < u36.TimeLength) then
                        if not u37 and math_max_ret > 0 then
                            u36.TimePosition = TimePosition2;
                            u36.PlaybackSpeed = math_max_ret;
                            u36:Play();
                            u37 = true;

                            return;
                        end;

                        if u37 then
                            if math_max_ret == 0 and u36.Playing then
                                u36:Pause();

                                return;
                            end;

                            if math_max_ret > 0 then
                                if u36.IsPaused then
                                    u36:Resume();
                                end;

                                u36.PlaybackSpeed = math_max_ret;

                                if u36.Playing and math.abs(u36.TimePosition - TimePosition2) > 0.1 then
                                    u36.TimePosition = TimePosition2;
                                end;
                            end;
                        end;
                    end;
                end));
            end);
        end
    };
end;