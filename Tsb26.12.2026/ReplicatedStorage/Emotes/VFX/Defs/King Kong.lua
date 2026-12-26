-- ModuleScript: King Kong
-- Path: ReplicatedStorage/Emotes/VFX/Defs/King Kong

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local ContentProvider = game:GetService("ContentProvider");
    local TweenService = game:GetService("TweenService");
    local HttpService = game:GetService("HttpService");
    local KillHandoff = require(script.VfxMods.KillHandoff);
    local u2 = script.RealAssets["King Kong"];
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
                local u27, u28, u29 = KillHandoff(targChar, "King Kong", u15.CFrame, Char);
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
                local u36 = false;
                local u37 = false;
                local u38 = u2.Sound:Clone();
                u38.Looped = false;
                u38.Name = ("King Kong"):gsub(" ", "") .. (u17 and "_CutsceneAudio" or "_OutsideAudio");
                u38.Parent = u17 and game:GetService("SoundService") or (Char:FindFirstChild("Torso") or u15);
                local u39 = false;
                local u40 = false;
                local u41 = false;
                local u42 = {};
                local Name = Bind.Name;

                local function stopAudio() -- Line: 88
                    -- upvalues: u42 (copy), u38 (copy)
                    for _, v in ipairs(u42) do
                        v:Disconnect();
                    end;

                    table.clear(u42);
                    u38:Destroy();
                end;

                table.insert(u42, u38.Destroying:Connect(function() -- Line: 93
                    -- upvalues: u42 (copy)
                    for _, v in ipairs(u42) do
                        v:Disconnect();
                    end;

                    table.clear(u42);
                end));
                table.insert(u42, u38.Ended:Connect(function() -- Line: 97
                    -- upvalues: u40 (ref), u42 (copy), u38 (copy)
                    u40 = true;

                    for _, v in ipairs(u42) do
                        v:Disconnect();
                    end;

                    table.clear(u42);
                    u38:Destroy();
                end));
                table.insert(u42, v16.Died:Connect(stopAudio));
                table.insert(u42, Char.Destroying:Connect(stopAudio));
                table.insert(u42, LocalPlayer.CharacterAdded:Connect(stopAudio));

                local function connect(p43, p44) -- Line: 101
                    -- upvalues: u21 (copy)
                    table.insert(u21, p43:Connect(p44));
                end;

                local function alive() -- Line: 102
                    -- upvalues: u23 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy)
                    local v45 = not u23;

                    if v45 then
                        if Bind.Parent == Char then
                            v45 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                        else
                            v45 = false;
                        end;
                    end;

                    return v45;
                end;

                local function finish() -- Line: 106
                    -- upvalues: u23 (ref), u30 (ref), u41 (ref), u33 (ref), u29 (copy), u21 (copy), TimePosition (ref), RealAnim (copy), u2 (ref), u24 (ref), u25 (ref), u26 (ref), u17 (copy), Character (copy), Char (copy), LocalPlayer (copy), u18 (ref), u3 (ref), targChar (copy), returnCamera (ref), u19 (ref), u20 (ref), FieldOfView (ref), u38 (copy), Name (copy), Bind (copy), RunService (ref), u42 (copy), u22 (copy)
                    if u23 then
                        return;
                    end;

                    u23 = true;

                    if u30 and not u41 then
                        task.delay(1.2, function() -- Line: 112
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
                    local u46 = not u41 and TimePosition >= u2:GetAttribute("PlayerLength") - 0.12;
                    local u47 = u24;
                    local u48 = u25;
                    local u49 = u26;
                    task.spawn(function() -- Line: 118
                        -- upvalues: u47 (copy), u49 (copy), u48 (copy), u17 (ref), Character (ref), Char (ref), LocalPlayer (ref), u18 (ref), u3 (ref), targChar (ref), u46 (copy), returnCamera (ref), u19 (ref), u20 (ref), FieldOfView (ref)
                        if u47 then
                            pcall(u47);
                        end;

                        if u49 then
                            u49:Stop(0);
                        end;

                        if u48 and u48.Parent then
                            u48:Destroy();
                        end;

                        if u17 and (Character ~= Char and (LocalPlayer.Character == Character and u18 == u3)) then
                            local workspace_CurrentCamera = workspace.CurrentCamera;
                            local v50 = targChar:IsDescendantOf(workspace) and targChar or Character;
                            local v51 = v50:FindFirstChild("Head") or (v50:FindFirstChild("Torso") or Character:FindFirstChildOfClass("Humanoid"));

                            if workspace_CurrentCamera and v51 then
                                workspace_CurrentCamera.CameraType = (shared.isconsole or shared.ismobile) and Enum.CameraType.Track or Enum.CameraType.Custom;
                                workspace_CurrentCamera.CameraSubject = v51;
                            end;
                        elseif u17 and u46 then
                            returnCamera(Character, u18, u19, u20, FieldOfView);
                        end;
                    end);
                    task.spawn(function() -- Line: 133
                        -- upvalues: u41 (ref), Char (ref), u38 (ref), Name (ref), RealAnim (ref), Bind (ref), RunService (ref), u33 (ref), u29 (ref), u42 (ref), TimePosition (ref)
                        local v52 = os.clock() + 0.4;

                        while not u41 and (Char.Parent and (u38.Parent and (Char:GetAttribute("ImportedKillCutsceneCompleted") ~= Name and (os.clock() < v52 or RealAnim.IsPlaying and (Bind.Parent == Char and os.clock() < v52 + 1.6))))) do
                            RunService.Heartbeat:Wait();
                        end;

                        if not (u41 or (not u38.Parent or Char:GetAttribute("ImportedKillCutsceneCompleted") ~= Name)) then
                            if u38.TimePosition < TimePosition - 0.5 then
                                for _, v in ipairs(u42) do
                                    v:Disconnect();
                                end;

                                table.clear(u42);
                                u38:Destroy();

                                return;
                            end;

                            u38.PlaybackSpeed = 1;

                            if u38.IsPaused then
                                u38:Resume();
                            end;

                            game:GetService("Debris"):AddItem(u38, math.max(u38.TimeLength - u38.TimePosition, 0) + 1);

                            return;
                        end;

                        u33:Disconnect();
                        u29();

                        for _, v in ipairs(u42) do
                            v:Disconnect();
                        end;

                        table.clear(u42);
                        u38:Destroy();
                    end);

                    for _, v in ipairs(u22) do
                        v:Destroy();
                    end;
                end;

                table.insert(u21, Bind.AncestryChanged:Connect(function() -- Line: 151
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish();
                    end;
                end));
                table.insert(u21, RealAnim.Stopped:Connect(finish));
                table.insert(u21, RealAnim.DidLoop:Connect(finish));
                table.insert(u21, v16.Died:Connect(function() -- Line: 154
                    -- upvalues: u41 (ref), finish (copy)
                    u41 = true;
                    finish();
                end));
                table.insert(u21, Char.Destroying:Connect(finish));
                table.insert(u21, targChar.Destroying:Connect(finish));
                table.insert(u21, LocalPlayer.CharacterAdded:Connect(finish));
                table.insert(u21, Char.ChildAdded:Connect(function(p53) -- Line: 158
                    -- upvalues: u41 (ref), u42 (copy), u38 (copy)
                    local v54 = p53:GetAttribute("DontInterrupt") or p53:GetAttribute("DontInterupt");

                    if p53.Name == "CancelEmote" or (p53.Name == "CancelEmote2" or p53.Name == "Ragdoll") or not (p53.Name ~= "Freeze" and (p53.Name ~= "Slowed" and p53.Name ~= "Stunned") or v54) then
                        u41 = true;

                        for _, v in ipairs(u42) do
                            v:Disconnect();
                        end;

                        table.clear(u42);
                        u38:Destroy();
                    end;
                end));

                local function emitEffect(p55, p56) -- Line: 165
                    -- upvalues: u2 (ref), u22 (copy)
                    local v57 = u2:FindFirstChild(p55);

                    if not v57 then
                        return;
                    end;

                    local v58 = v57:Clone();
                    local v59 = workspace:FindFirstChild("Thrown") or workspace;
                    v58.CFrame = p56;
                    v58.Parent = v59;
                    table.insert(u22, v58);
                    game:GetService("Debris"):AddItem(v58, 3);

                    for _, descendant in ipairs(v58:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;
                end;

                if u17 then
                    task.spawn(function() -- Line: 177
                        -- upvalues: u23 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy), u1 (ref), u14 (ref), u15 (copy), u2 (ref), u20 (ref), FieldOfView (ref), u24 (ref), u25 (ref), u26 (ref)
                        local v60 = not u23;

                        if v60 then
                            if Bind.Parent == Char then
                                v60 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                            else
                                v60 = false;
                            end;
                        end;

                        if not v60 then
                            return;
                        end;

                        local v65, v66, v67, _, v68 = pcall(function() -- Line: 179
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

                                CameraOverride = function(p61, p62, p63, p64) -- Line: 186, Name: CameraOverride
                                    -- upvalues: u20 (ref), FieldOfView (ref)
                                    u20 = p64.CFrame;
                                    FieldOfView = workspace.CurrentCamera.FieldOfView;

                                    return nil;
                                end
                            });
                        end);

                        if v65 then
                            u24 = v66;
                            u25 = v67;
                            u26 = v68;

                            if v68 then
                                v68.Looped = false;
                            end;

                            local v69 = not u23;

                            if v69 then
                                if Bind.Parent == Char then
                                    v69 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                                else
                                    v69 = false;
                                end;
                            end;

                            if not v69 then
                                if v66 then
                                    pcall(v66);
                                end;

                                if v67 and v67.Parent then
                                    game:GetService("Debris"):AddItem(v67, 0.65);
                                end;
                            end;
                        else
                            warn("[" .. "King Kong" .. "] Camera: " .. tostring(v66));
                        end;
                    end);
                end;

                table.insert(u21, RunService.Heartbeat:Connect(function() -- Line: 201
                    -- upvalues: u23 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy), finish (copy), TimePosition (ref), u36 (ref), emitEffect (copy), u37 (ref), u2 (ref), u15 (copy), u26 (ref), u38 (copy), u40 (ref), u39 (ref)
                    local v70 = not u23;

                    if v70 then
                        if Bind.Parent == Char then
                            v70 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                        else
                            v70 = false;
                        end;
                    end;

                    if not v70 then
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

                    if not u36 and TimePosition2 >= 1 then
                        u36 = true;

                        if TimePosition2 < 1.3 then
                            local Position = Char.Torso.Position;
                            local RaycastParams_new_ret = RaycastParams.new();
                            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                            RaycastParams_new_ret.FilterDescendantsInstances = { Char, targChar, workspace:FindFirstChild("Thrown") };
                            local v71 = workspace:Raycast(Position + Vector3.new(0, 3, 0), Vector3.new(0, -12, 0), RaycastParams_new_ret);
                            emitEffect("GroundBurst", CFrame.new(v71 and v71.Position + Vector3.new(0, 0.08, 0) or Position - Vector3.new(0, 2.8, 0)));
                            Bind:SetAttribute("KingKongGroundBurstTime", TimePosition2);
                        end;
                    end;

                    if not u37 and u2:GetAttribute("VictimReleaseTime") <= TimePosition2 then
                        u37 = true;

                        if TimePosition2 < 1.85 then
                            local Position = targChar.Torso.Position;
                            local v72 = Position - Char.Torso.Position;

                            if v72.Magnitude < 0.01 then
                                v72 = u15.CFrame.LookVector;
                            end;

                            emitEffect("LaunchBurst", CFrame.lookAt(Position, Position + v72.Unit));
                            Bind:SetAttribute("KingKongLaunchBurstTime", TimePosition2);
                        end;
                    end;

                    if u26 and u26.IsPlaying then
                        u26:AdjustSpeed(math_max_ret);

                        if TimePosition2 < u26.Length - 0.04 and math.abs(u26.TimePosition - TimePosition2) > 0.04 then
                            u26.TimePosition = TimePosition2;
                        end;
                    end;

                    if u38.IsLoaded and (not u40 and TimePosition2 < u38.TimeLength) then
                        if not u39 and math_max_ret > 0 then
                            u38.TimePosition = TimePosition2;
                            u38.PlaybackSpeed = math_max_ret;
                            u38:Play();
                            u39 = true;

                            return;
                        end;

                        if u39 then
                            if math_max_ret == 0 and u38.Playing then
                                u38:Pause();

                                return;
                            end;

                            if math_max_ret > 0 then
                                if u38.IsPaused then
                                    u38:Resume();
                                end;

                                u38.PlaybackSpeed = math_max_ret;

                                if u38.Playing and math.abs(u38.TimePosition - TimePosition2) > 0.1 then
                                    u38.TimePosition = TimePosition2;
                                end;
                            end;
                        end;
                    end;
                end));
            end);
        end
    };
end;