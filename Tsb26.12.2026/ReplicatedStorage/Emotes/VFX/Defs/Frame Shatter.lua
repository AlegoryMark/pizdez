-- ModuleScript: Frame Shatter
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Frame Shatter

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local ContentProvider = game:GetService("ContentProvider");
    local TweenService = game:GetService("TweenService");
    local HttpService = game:GetService("HttpService");
    local KillHandoff = require(script.VfxMods.KillHandoff);
    local FrameShatter = require(script.VfxMods.FrameShatter);
    local u2 = script.RealAssets["Frame Shatter"];
    local u3 = 0;
    task.spawn(function() -- Line: 19
        -- upvalues: FrameShatter (copy), u2 (copy), ContentProvider (copy)
        local v4 = FrameShatter.preload();

        for _, descendant in ipairs(u2:GetDescendants()) do
            if descendant:IsA("Animation") or (descendant:IsA("ParticleEmitter") or descendant:IsA("Beam")) then
                table.insert(v4, descendant);
            end;
        end;

        pcall(ContentProvider.PreloadAsync, ContentProvider, v4);
    end);

    local function returnCamera(u5, u6, u7, p8) -- Line: 26
        -- upvalues: Players (copy), u3 (ref), HttpService (copy), RunService (copy), TweenService (copy)
        local LocalPlayer = Players.LocalPlayer;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not (workspace_CurrentCamera and (LocalPlayer.Character == u5 and u6 == u3)) then
            return;
        end;

        local v9 = HttpService:GenerateGUID(false);
        local u10 = "FrameShatterReturnAim_" .. v9;
        local u11 = "FrameShatterReturnBlend_" .. v9;
        local os_clock_ret = os.clock();
        local u12 = LocalPlayer:GetAttribute("S_FOV") or 70;
        local v13 = p8 * Vector3.new(1, 0, 1);
        local u14 = CFrame.lookAlong(Vector3.new(0, 0, 0), v13.Magnitude > 0.001 and v13.Unit or Vector3.new(0, 0, -1)) * CFrame.Angles(-0.17453292519943295, 0, 0);
        local u15 = nil;

        local function raised(p16, p17, p18) -- Line: 36
            local v19 = math.min(p17 / 8, 1) * 2.5 * p18;

            return (p16 + Vector3.new(0, v19, 0)) * CFrame.Angles(0.13962634015954636 * p18, 0, 0);
        end;

        local v20 = u5:FindFirstChild("Head") or u5.PrimaryPart;

        if v20 then
            workspace_CurrentCamera.CFrame = (CFrame.new(v20.Position) * u14 * CFrame.new(0, 0, 12.5) + Vector3.new(0, 2.5, 0)) * CFrame.Angles(0.13962634015954636, 0, 0);
            workspace_CurrentCamera.FieldOfView = u12 * 0.85;
        end;

        local function unbind() -- Line: 45
            -- upvalues: RunService (ref), u10 (copy), u11 (copy)
            RunService:UnbindFromRenderStep(u10);
            RunService:UnbindFromRenderStep(u11);
        end;

        local function invalid() -- Line: 49
            -- upvalues: u5 (copy), u6 (copy), u3 (ref), LocalPlayer (copy), workspace_CurrentCamera (copy), u7 (copy)
            local v21 = u5:FindFirstChildOfClass("Humanoid");
            local DoingEmote = u5:FindFirstChild("DoingEmote");

            if u6 == u3 and LocalPlayer.Character == u5 then
                local v22 = not v21;

                if v22 then
                    DoingEmote = v22;
                elseif v21.Health <= 0 or (workspace.CurrentCamera ~= workspace_CurrentCamera or workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable) then
                    DoingEmote = true;
                elseif DoingEmote then
                    DoingEmote = DoingEmote ~= u7;
                end;
            else
                DoingEmote = true;
            end;

            return DoingEmote;
        end;

        RunService:BindToRenderStep(u10, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 57
            -- upvalues: invalid (copy), RunService (ref), u10 (copy), u11 (copy), u15 (ref), workspace_CurrentCamera (copy), u14 (copy)
            if invalid() then
                RunService:UnbindFromRenderStep(u10);
                RunService:UnbindFromRenderStep(u11);

                return;
            end;

            if u15 then
                workspace_CurrentCamera.CFrame = u15;

                return;
            end;

            workspace_CurrentCamera.CFrame = CFrame.new(workspace_CurrentCamera.CFrame.Position) * u14;
        end);
        RunService:BindToRenderStep(u11, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 65
            -- upvalues: invalid (copy), RunService (ref), u10 (copy), u11 (copy), u15 (ref), workspace_CurrentCamera (copy), os_clock_ret (copy), u12 (copy), TweenService (ref)
            if invalid() then
                RunService:UnbindFromRenderStep(u10);
                RunService:UnbindFromRenderStep(u11);

                return;
            end;

            u15 = workspace_CurrentCamera.CFrame;
            local v23 = (os.clock() - os_clock_ret) / 1.1;
            local math_clamp_ret = math.clamp(v23, 0, 1);

            if math_clamp_ret >= 1 then
                workspace_CurrentCamera.FieldOfView = u12;
                RunService:UnbindFromRenderStep(u10);
                RunService:UnbindFromRenderStep(u11);

                return;
            end;

            local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            local v24 = 1 - Value;
            local v25 = math.min((u15.Position - workspace_CurrentCamera.Focus.Position).Magnitude / 8, 1) * 2.5 * v24;
            workspace_CurrentCamera.CFrame = (u15 + Vector3.new(0, v25, 0)) * CFrame.Angles(0.13962634015954636 * v24, 0, 0);
            workspace_CurrentCamera.FieldOfView = u12 * (1 - (1 - math_clamp_ret) ^ 4 * 0.15000000000000002);
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u26) -- Line: 81, Name: StartupFunction
            -- upvalues: Players (copy), u3 (ref), u2 (copy), FrameShatter (copy), KillHandoff (copy), RunService (copy), TweenService (copy), HttpService (copy), returnCamera (copy), u1 (copy)
            task.spawn(function() -- Line: 82
                -- upvalues: u26 (copy), Players (ref), u3 (ref), u2 (ref), FrameShatter (ref), KillHandoff (ref), RunService (ref), TweenService (ref), HttpService (ref), returnCamera (ref), u1 (ref)
                local Char = u26.Char;
                local targChar = u26.targChar;
                local Bind = u26.Bind;
                local RealAnim = u26.RealAnim;
                local u27;

                if Char then
                    u27 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u27 = Char;
                end;

                local v28;

                if Char then
                    v28 = Char:FindFirstChildOfClass("Humanoid");
                else
                    v28 = Char;
                end;

                if not (u27 and (v28 and (targChar and (Bind and not Bind:GetAttribute("ImportedKillCutsceneActive"))))) then
                    return;
                end;

                Bind:SetAttribute("ImportedKillCutsceneActive", true);

                if not (RealAnim and (RealAnim.IsPlaying and Bind.Parent == Char)) then
                    return;
                end;

                local LocalPlayer = Players.LocalPlayer;
                local u29 = (LocalPlayer.Character == Char or LocalPlayer.Character == targChar) and true or LocalPlayer.Character == u26.CutsceneBind;
                local Character = LocalPlayer.Character;
                local u30 = u3;
                local u31;

                if u29 then
                    u3 = u3 + 1;
                    u30 = u3;
                    u31 = Character:FindFirstChild("DoingEmote");
                else
                    u31 = nil;
                end;

                local CFrame2 = u27.CFrame;
                local u32 = LocalPlayer.Character == Char;
                local u33 = u2:GetAttribute("VictimReleaseTime") * 60;
                local u34 = nil;
                local TimePosition = RealAnim.TimePosition;
                local u35 = {};
                local u36 = false;
                local u37 = nil;
                local u38 = nil;
                local u39 = nil;
                local u40 = false;
                local u41 = false;
                local u42 = false;
                local u43 = FrameShatter.new({
                    Victim = targChar,
                    Participant = u29,
                    Killer = Char,
                    Root = u27
                });
                local u44, u45, u46 = KillHandoff(targChar, "Frame Shatter", u27.CFrame, Char);
                local u47 = false;
                local u48 = nil;
                local u49 = nil;
                local u50 = nil;
                u50 = RunService.RenderStepped:Connect(function(p51) -- Line: 107
                    -- upvalues: u47 (ref), targChar (copy), RealAnim (copy), u48 (ref), u49 (ref), u2 (ref), u44 (copy), u27 (copy), u45 (copy), u50 (ref)
                    if u47 then
                        if u45(p51) then
                            u50:Disconnect();
                        end;
                    else
                        if not (targChar.Parent and targChar:FindFirstChild("Torso")) then
                            return;
                        end;

                        local Position = targChar.Torso.Position;
                        local TimePosition2 = RealAnim.TimePosition;
                        local v52 = u48;

                        if v52 then
                            if u49 < TimePosition2 then
                                v52 = (Position - u48) / (TimePosition2 - u49);
                            else
                                v52 = false;
                            end;
                        end;

                        u48 = Position;
                        u49 = TimePosition2;

                        if RealAnim.IsPlaying and (u2:GetAttribute("VictimReleaseTime") <= TimePosition2 and TimePosition2 < u2:GetAttribute("VictimReleaseTime") + 0.12) then
                            u47 = true;
                            u44(v52, u27.CFrame);
                        end;
                    end;
                end);
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = {
                    workspace:FindFirstChild("Live"),
                    workspace:FindFirstChild("Thrown"),
                    Char,
                    targChar
                };

                local function groundY(p53, p54) -- Line: 123
                    -- upvalues: RaycastParams_new_ret (copy)
                    local v55 = workspace:Raycast(Vector3.new(p53.X, p54 + 6, p53.Z), Vector3.new(0, -40, 0), RaycastParams_new_ret);

                    if v55 then
                        v55 = v55.Position.Y;
                    end;

                    return v55;
                end;

                local Position = CFrame2.Position;
                local v56 = workspace:Raycast(Vector3.new(Position.X, CFrame2.Y + 6, Position.Z), Vector3.new(0, -40, 0), RaycastParams_new_ret);
                local v57 = v56 and v56.Position.Y;
                local u58 = v57 and (CFrame2.Y - v57 or 3) or 3;
                local Position2 = CFrame2.Position;
                local u59 = 0;
                local LookVector = CFrame2.LookVector;
                local u60 = nil;

                local function moveRoot(p61) -- Line: 130
                    -- upvalues: FrameShatter (ref), LookVector (ref), u27 (copy), u60 (ref), Char (copy), u59 (ref), Position2 (ref), RaycastParams_new_ret (copy), u58 (copy)
                    if p61 < FrameShatter.CAMERA_FRAME then
                        LookVector = u27.CFrame.LookVector;
                    elseif not u60 then
                        u60 = Instance.new("Accessory");
                        u60.Name = "NoRotate";
                        u60.Parent = Char;
                        task.delay(6, function() -- Line: 137
                            -- upvalues: u60 (ref)
                            u60:Destroy();
                        end);
                    end;

                    local v62 = LookVector * Vector3.new(1, 0, 1);
                    local v63 = v62.Magnitude > 0.001 and v62.Unit or Vector3.new(0, 0, -1);
                    local v64 = FrameShatter.distance(p61);
                    local v65 = v63 * (v64 - u59);
                    u59 = v64;

                    if v65.Magnitude > 0.001 then
                        local v66 = workspace:Raycast(Position2, v65 + v63 * 5, RaycastParams_new_ret);

                        if not v66 or math.abs(v66.Normal.Y) >= 0.6 then
                            Position2 = Position2 + v65;
                        end;
                    end;

                    local v67 = Position2;
                    local v68 = workspace:Raycast(Vector3.new(v67.X, Position2.Y + 6, v67.Z), Vector3.new(0, -40, 0), RaycastParams_new_ret);

                    if v68 then
                        v68 = v68.Position.Y;
                    end;

                    if v68 then
                        Position2 = Vector3.new(Position2.X, Position2.Y + (v68 + u58 - Position2.Y) * 0.5, Position2.Z);
                    end;

                    u27.CFrame = CFrame.lookAlong(Position2, v63);
                    u27.AssemblyLinearVelocity = Vector3.new(0, 0, 0);

                    if u60 then
                        u27.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    end;
                end;

                local os_clock_ret = os.clock();
                local v69 = targChar.PrimaryPart and (targChar.PrimaryPart.Position - CFrame2.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                local u70 = v69.Magnitude > 14 and Vector3.new(0, 0, 0) or v69;

                local function carried() -- Line: 160
                    -- upvalues: os_clock_ret (copy), u27 (copy), u70 (ref), TweenService (ref)
                    local v71 = (os.clock() - os_clock_ret) / 0.8;

                    if v71 >= 1 then
                        return u27.CFrame;
                    end;

                    return u27.CFrame + u70 * (1 - TweenService:GetValue(v71, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out));
                end;

                local u72 = "FrameShatterScene_" .. HttpService:GenerateGUID(false);
                RunService:BindToRenderStep(u72, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 166
                    -- upvalues: u36 (ref), u27 (copy), TimePosition (ref), RealAnim (copy), u32 (copy), moveRoot (copy), targChar (copy), os_clock_ret (copy), u70 (ref), TweenService (ref)
                    if u36 or not u27.Parent then
                        return;
                    end;

                    local v73 = math.max(TimePosition, RealAnim.TimePosition) * 60;

                    if u32 then
                        moveRoot(v73);
                    end;

                    local PrimaryPart = targChar.PrimaryPart;

                    if PrimaryPart and (PrimaryPart.Anchored and targChar:FindFirstChild("RootAnchor")) then
                        local v74 = (os.clock() - os_clock_ret) / 0.8;
                        local v75;

                        if v74 >= 1 then
                            v75 = u27.CFrame;
                        else
                            v75 = u27.CFrame + u70 * (1 - TweenService:GetValue(v74, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out));
                        end;

                        PrimaryPart.CFrame = v75;
                    end;
                end);
                local u76;

                if u29 and not u32 then
                    u76 = "FrameShatterFollow_" .. HttpService:GenerateGUID(false);
                    RunService:BindToRenderStep(u76, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 177
                        -- upvalues: u36 (ref), u41 (ref), u27 (copy)
                        local workspace_CurrentCamera = workspace.CurrentCamera;

                        if u36 or (u41 or not workspace_CurrentCamera) then
                            return;
                        end;

                        local CFrame3 = u27.CFrame;
                        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        workspace_CurrentCamera.CFrame = CFrame.lookAt((CFrame3 * CFrame.new(11.5, 5.2, -1.5)).Position, (CFrame3 * CFrame.new(0, 1.5, -1.7)).Position);
                    end);
                else
                    u76 = nil;
                end;

                local function releaseFollow() -- Line: 185
                    -- upvalues: u76 (ref), RunService (ref)
                    if not u76 then
                        return;
                    end;

                    RunService:UnbindFromRenderStep(u76);
                    u76 = nil;
                end;

                local function connect(p77, p78) -- Line: 190
                    -- upvalues: u35 (copy)
                    table.insert(u35, p77:Connect(p78));
                end;

                local function alive() -- Line: 191
                    -- upvalues: u36 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy)
                    local v79 = not u36;

                    if v79 then
                        if Bind.Parent == Char then
                            v79 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                        else
                            v79 = false;
                        end;
                    end;

                    return v79;
                end;

                local function handBackCamera(u80) -- Line: 195
                    -- upvalues: u42 (ref), u76 (ref), RunService (ref), u43 (copy), u37 (ref), u38 (ref), u39 (ref), u29 (copy), Character (copy), Char (copy), LocalPlayer (copy), u30 (ref), u3 (ref), targChar (copy), u34 (ref), returnCamera (ref), u31 (ref), u27 (copy)
                    if u42 then
                        return;
                    end;

                    u42 = true;

                    if u76 then
                        RunService:UnbindFromRenderStep(u76);
                        u76 = nil;
                    end;

                    u43.fadeLook(u80 and 0.2 or 0.6);
                    local u81 = u37;
                    local u82 = u38;
                    local u83 = u39;
                    u37 = nil;
                    u38 = nil;
                    u39 = nil;
                    task.spawn(function() -- Line: 202
                        -- upvalues: u81 (copy), u83 (copy), u82 (copy), u29 (ref), Character (ref), Char (ref), LocalPlayer (ref), u30 (ref), u3 (ref), targChar (ref), u80 (copy), u34 (ref), returnCamera (ref), u31 (ref), u27 (ref)
                        if u81 then
                            pcall(u81);
                        end;

                        if u83 then
                            u83:Stop(0);
                        end;

                        if u82 and u82.Parent then
                            u82:Destroy();
                        end;

                        if u29 and (Character ~= Char and (LocalPlayer.Character == Character and u30 == u3)) then
                            local workspace_CurrentCamera = workspace.CurrentCamera;
                            local v84 = targChar:IsDescendantOf(workspace) and targChar or Character;
                            local v85 = v84:FindFirstChild("Head") or (v84:FindFirstChild("Torso") or Character:FindFirstChildOfClass("Humanoid"));

                            if workspace_CurrentCamera and v85 then
                                workspace_CurrentCamera.CameraType = (shared.isconsole or shared.ismobile) and Enum.CameraType.Track or Enum.CameraType.Custom;
                                workspace_CurrentCamera.CameraSubject = v85;
                            end;
                        elseif u29 and (u80 and u34) then
                            returnCamera(Character, u30, u31, u27.CFrame.LookVector);
                        end;
                    end);
                end;

                local function finish() -- Line: 218
                    -- upvalues: u36 (ref), RunService (ref), u72 (copy), u60 (ref), u47 (ref), u40 (ref), u50 (ref), u46 (copy), u35 (copy), TimePosition (ref), RealAnim (copy), u2 (ref), u43 (copy), u42 (ref), handBackCamera (copy)
                    if u36 then
                        return;
                    end;

                    u36 = true;
                    RunService:UnbindFromRenderStep(u72);

                    if u60 then
                        u60:Destroy();
                    end;

                    if u47 and not u40 then
                        task.delay(1.2, function() -- Line: 226
                            -- upvalues: u50 (ref), u46 (ref)
                            u50:Disconnect();
                            u46();
                        end);
                    else
                        u50:Disconnect();
                        u46();
                    end;

                    for _, v in ipairs(u35) do
                        v:Disconnect();
                    end;

                    TimePosition = math.max(TimePosition, RealAnim.TimePosition);
                    local v86 = not u40 and TimePosition >= u2:GetAttribute("PlayerLength") - 0.5;
                    local stop = u43.stop;
                    local v87 = not v86 and TimePosition < u2:GetAttribute("VictimReleaseTime");
                    stop(v87);

                    if not u42 then
                        handBackCamera(v86);
                    end;

                    u43.clearLook();
                end;

                local function startCamera() -- Line: 237
                    -- upvalues: u41 (ref), u76 (ref), RunService (ref), u29 (copy), u36 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy), u1 (ref), u26 (ref), u27 (copy), u2 (ref), u42 (ref), u37 (ref), u38 (ref), u39 (ref), u43 (copy)
                    u41 = true;

                    if u76 then
                        RunService:UnbindFromRenderStep(u76);
                        u76 = nil;
                    end;

                    if u29 then
                        local v88 = not u36;

                        if v88 then
                            if Bind.Parent == Char then
                                v88 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                            else
                                v88 = false;
                            end;
                        end;

                        if v88 then
                            task.spawn(function() -- Line: 241
                                -- upvalues: u1 (ref), Char (ref), targChar (ref), u26 (ref), u27 (ref), RealAnim (ref), Bind (ref), u2 (ref), u42 (ref), u36 (ref), u37 (ref), u38 (ref), u39 (ref), u43 (ref)
                                local v89, v90, u91, _, v92 = pcall(function() -- Line: 242
                                    -- upvalues: u1 (ref), Char (ref), targChar (ref), u26 (ref), u27 (ref), RealAnim (ref), Bind (ref), u2 (ref)
                                    return u1.cutsceneEvent({
                                        ActualPart = "CamPart",
                                        Time = true,
                                        NoLerp = true,
                                        smoothin = true,
                                        smoothinTime = 0.65,
                                        smoothinFov = true,
                                        EnableShakeAfter = 0,
                                        smooth = false,
                                        deletiontime = 15,
                                        Char = Char,
                                        Victim = targChar,
                                        CutsceneBind = u26.CutsceneBind,
                                        From = u27,
                                        AnimSent = RealAnim,
                                        Bind = Bind,
                                        SpecificRig = u2.CameraRig,
                                        Anim = tonumber(u2.CameraAnimation.AnimationId:match("%d+")),
                                        Offset = u2:GetAttribute("CameraOffset"),
                                        TimePosition = RealAnim.TimePosition,
                                        CustomSpeed = RealAnim.Speed
                                    });
                                end);

                                if v89 then
                                    if u42 then
                                        if v90 then
                                            pcall(v90);
                                        end;

                                        if v92 then
                                            v92:Stop(0);
                                        end;

                                        if u91 and u91.Parent then
                                            task.delay(0.65, function() -- Line: 255
                                                -- upvalues: u91 (copy)
                                                u91:Destroy();
                                            end);
                                        end;

                                        return;
                                    end;

                                    local v93 = not u36;

                                    if v93 then
                                        if Bind.Parent == Char then
                                            v93 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                                        else
                                            v93 = false;
                                        end;
                                    end;

                                    if not v93 then
                                        if v90 then
                                            pcall(v90);
                                        end;

                                        if v92 then
                                            v92:Stop(0);
                                        end;

                                        if u91 and u91.Parent then
                                            task.delay(0.65, function() -- Line: 255
                                                -- upvalues: u91 (copy)
                                                u91:Destroy();
                                            end);
                                        end;

                                        return;
                                    end;

                                    u37 = v90;
                                    u38 = u91;
                                    u39 = v92;

                                    if v92 then
                                        v92.Looped = false;
                                    end;

                                    if u91 then
                                        u43.attachCamera(u91);
                                    end;
                                else
                                    warn("[" .. "Frame Shatter" .. "] Camera: " .. tostring(v90));
                                end;
                            end);
                        end;
                    end;
                end;

                table.insert(u35, Bind.AncestryChanged:Connect(function() -- Line: 264
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish();
                    end;
                end));
                table.insert(u35, RealAnim.Stopped:Connect(finish));
                table.insert(u35, RealAnim.DidLoop:Connect(finish));
                table.insert(u35, v28.Died:Connect(function() -- Line: 267
                    -- upvalues: u40 (ref), finish (copy)
                    u40 = true;
                    finish();
                end));
                table.insert(u35, Char.Destroying:Connect(finish));
                table.insert(u35, targChar.Destroying:Connect(finish));
                table.insert(u35, LocalPlayer.CharacterAdded:Connect(finish));
                table.insert(u35, Char.ChildAdded:Connect(function(p94) -- Line: 271
                    -- upvalues: u40 (ref)
                    local v95 = p94:GetAttribute("DontInterrupt") or p94:GetAttribute("DontInterupt");

                    if p94.Name == "CancelEmote" or (p94.Name == "CancelEmote2" or p94.Name == "Ragdoll") or not (p94.Name ~= "Freeze" and (p94.Name ~= "Slowed" and p94.Name ~= "Stunned") or v95) then
                        u40 = true;
                    end;
                end));
                table.insert(u35, RunService.RenderStepped:Connect(function() -- Line: 278
                    -- upvalues: u36 (ref), TimePosition (ref), RealAnim (copy), u43 (copy), u38 (ref), u42 (ref), u34 (ref), u41 (ref), u2 (ref), u33 (copy), u76 (ref), RunService (ref), u29 (copy), Bind (copy), Char (copy), targChar (copy), u1 (ref), u26 (ref), u27 (copy), u37 (ref), u39 (ref), Character (copy), LocalPlayer (copy), u30 (ref), u3 (ref), returnCamera (ref), u31 (ref)
                    if u36 then
                        return;
                    end;

                    local v96 = math.max(TimePosition, RealAnim.TimePosition) * 60;
                    u43.update(v96);

                    if u38 and not u42 then
                        local workspace_CurrentCamera = workspace.CurrentCamera;

                        if workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                            u34 = workspace_CurrentCamera.CFrame;
                        end;
                    end;

                    if not (u41 or (u2:GetAttribute("CameraStart") * 60 > v96 or v96 >= u33)) then
                        u41 = true;

                        if u76 then
                            RunService:UnbindFromRenderStep(u76);
                            u76 = nil;
                        end;

                        if u29 then
                            local v97 = not u36;

                            if v97 then
                                if Bind.Parent == Char then
                                    v97 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                                else
                                    v97 = false;
                                end;
                            end;

                            if v97 then
                                task.spawn(function() -- Line: 241
                                    -- upvalues: u1 (ref), Char (ref), targChar (ref), u26 (ref), u27 (ref), RealAnim (ref), Bind (ref), u2 (ref), u42 (ref), u36 (ref), u37 (ref), u38 (ref), u39 (ref), u43 (ref)
                                    local v98, v99, u100, _, v101 = pcall(function() -- Line: 242
                                        -- upvalues: u1 (ref), Char (ref), targChar (ref), u26 (ref), u27 (ref), RealAnim (ref), Bind (ref), u2 (ref)
                                        return u1.cutsceneEvent({
                                            ActualPart = "CamPart",
                                            Time = true,
                                            NoLerp = true,
                                            smoothin = true,
                                            smoothinTime = 0.65,
                                            smoothinFov = true,
                                            EnableShakeAfter = 0,
                                            smooth = false,
                                            deletiontime = 15,
                                            Char = Char,
                                            Victim = targChar,
                                            CutsceneBind = u26.CutsceneBind,
                                            From = u27,
                                            AnimSent = RealAnim,
                                            Bind = Bind,
                                            SpecificRig = u2.CameraRig,
                                            Anim = tonumber(u2.CameraAnimation.AnimationId:match("%d+")),
                                            Offset = u2:GetAttribute("CameraOffset"),
                                            TimePosition = RealAnim.TimePosition,
                                            CustomSpeed = RealAnim.Speed
                                        });
                                    end);

                                    if v98 then
                                        if u42 then
                                            if v99 then
                                                pcall(v99);
                                            end;

                                            if v101 then
                                                v101:Stop(0);
                                            end;

                                            if u100 and u100.Parent then
                                                task.delay(0.65, function() -- Line: 255
                                                    -- upvalues: u100 (copy)
                                                    u100:Destroy();
                                                end);
                                            end;

                                            return;
                                        end;

                                        local v102 = not u36;

                                        if v102 then
                                            if Bind.Parent == Char then
                                                v102 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                                            else
                                                v102 = false;
                                            end;
                                        end;

                                        if not v102 then
                                            if v99 then
                                                pcall(v99);
                                            end;

                                            if v101 then
                                                v101:Stop(0);
                                            end;

                                            if u100 and u100.Parent then
                                                task.delay(0.65, function() -- Line: 255
                                                    -- upvalues: u100 (copy)
                                                    u100:Destroy();
                                                end);
                                            end;

                                            return;
                                        end;

                                        u37 = v99;
                                        u38 = u100;
                                        u39 = v101;

                                        if v101 then
                                            v101.Looped = false;
                                        end;

                                        if u100 then
                                            u43.attachCamera(u100);
                                        end;
                                    else
                                        warn("[" .. "Frame Shatter" .. "] Camera: " .. tostring(v99));
                                    end;
                                end);
                            end;
                        end;
                    end;

                    if not u42 and u33 <= v96 then
                        if u42 then
                            return;
                        end;

                        u42 = true;

                        if u76 then
                            RunService:UnbindFromRenderStep(u76);
                            u76 = nil;
                        end;

                        u43.fadeLook(0.2);
                        local u103 = u37;
                        local u104 = u38;
                        local u105 = u39;
                        u37 = nil;
                        u38 = nil;
                        u39 = nil;
                        local u106 = true;
                        task.spawn(function() -- Line: 202
                            -- upvalues: u103 (copy), u105 (copy), u104 (copy), u29 (ref), Character (ref), Char (ref), LocalPlayer (ref), u30 (ref), u3 (ref), targChar (ref), u106 (copy), u34 (ref), returnCamera (ref), u31 (ref), u27 (ref)
                            if u103 then
                                pcall(u103);
                            end;

                            if u105 then
                                u105:Stop(0);
                            end;

                            if u104 and u104.Parent then
                                u104:Destroy();
                            end;

                            if u29 and (Character ~= Char and (LocalPlayer.Character == Character and u30 == u3)) then
                                local workspace_CurrentCamera = workspace.CurrentCamera;
                                local v107 = targChar:IsDescendantOf(workspace) and targChar or Character;
                                local v108 = v107:FindFirstChild("Head") or (v107:FindFirstChild("Torso") or Character:FindFirstChildOfClass("Humanoid"));

                                if workspace_CurrentCamera and v108 then
                                    workspace_CurrentCamera.CameraType = (shared.isconsole or shared.ismobile) and Enum.CameraType.Track or Enum.CameraType.Custom;
                                    workspace_CurrentCamera.CameraSubject = v108;
                                end;
                            elseif u29 and (u106 and u34) then
                                returnCamera(Character, u30, u31, u27.CFrame.LookVector);
                            end;
                        end);
                    end;
                end));
                table.insert(u35, RunService.Heartbeat:Connect(function() -- Line: 289
                    -- upvalues: u36 (ref), Bind (copy), Char (copy), RealAnim (copy), targChar (copy), finish (copy), TimePosition (ref), u39 (ref)
                    local v109 = not u36;

                    if v109 then
                        if Bind.Parent == Char then
                            v109 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace) and targChar:IsDescendantOf(workspace);
                        else
                            v109 = false;
                        end;
                    end;

                    if not v109 then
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

                    if u39 and u39.IsPlaying then
                        u39:AdjustSpeed(math_max_ret);

                        if TimePosition2 < u39.Length - 0.04 and math.abs(u39.TimePosition - TimePosition2) > 0.04 then
                            u39.TimePosition = TimePosition2;
                        end;
                    end;
                end));
            end);
        end
    };
end;