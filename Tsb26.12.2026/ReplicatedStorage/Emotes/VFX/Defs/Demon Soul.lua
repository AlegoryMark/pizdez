-- ModuleScript: Demon Soul
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Demon Soul

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local HttpService = game:GetService("HttpService");
    local UserInputService = game:GetService("UserInputService");
    local DemonSoul = require(script.VfxMods.DemonSoul);
    local Kit = script.VfxMods.DemonSoul.Kit;
    local CFrame_new_ret = CFrame.new(0, -3, 0);
    local u2 = 0;

    local function cutToGameplay(p3, u4, p5) -- Line: 14
        -- upvalues: Players (copy), u2 (ref), HttpService (copy), RunService (copy)
        local LocalPlayer = Players.LocalPlayer;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not (workspace_CurrentCamera and (LocalPlayer.Character == p3 and u4 == u2)) then
            return;
        end;

        local v6 = p5 * Vector3.new(1, 0, 1);
        local u7 = CFrame.lookAlong(Vector3.new(0, 0, 0), v6.Magnitude > 0.001 and v6.Unit or Vector3.new(0, 0, -1)) * CFrame.Angles(-0.17453292519943295, 0, 0);

        local function apply() -- Line: 20
            -- upvalues: workspace_CurrentCamera (copy), u4 (copy), u2 (ref), u7 (copy), LocalPlayer (copy)
            if workspace.CurrentCamera ~= workspace_CurrentCamera or (workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable or u4 ~= u2) then
                return;
            end;

            workspace_CurrentCamera.CFrame = CFrame.new(workspace_CurrentCamera.CFrame.Position) * u7;
            workspace_CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;
        end;

        apply();
        local u8 = "DemonSoulCut_" .. HttpService:GenerateGUID(false);
        RunService:BindToRenderStep(u8, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 27
            -- upvalues: RunService (ref), u8 (copy), apply (copy)
            RunService:UnbindFromRenderStep(u8);
            apply();
        end);
    end;

    return {
        Watch = DemonSoul.watchCosmetics,

        StartupFunction = function(u9) -- Line: 34, Name: StartupFunction
            -- upvalues: Players (copy), u2 (ref), HttpService (copy), cutToGameplay (copy), RunService (copy), UserInputService (copy), DemonSoul (copy), u1 (copy), Kit (copy), CFrame_new_ret (copy)
            task.spawn(function() -- Line: 35
                -- upvalues: u9 (copy), Players (ref), u2 (ref), HttpService (ref), cutToGameplay (ref), RunService (ref), UserInputService (ref), DemonSoul (ref), u1 (ref), Kit (ref), CFrame_new_ret (ref)
                local Char = u9.Char;
                local Bind = u9.Bind;
                local RealAnim = u9.RealAnim;
                local u10;

                if Char then
                    u10 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u10 = Char;
                end;

                local u11;

                if Char then
                    u11 = Char:FindFirstChildOfClass("Humanoid");
                else
                    u11 = Char;
                end;

                if not (u10 and (u11 and (Bind and not Bind:GetAttribute("DemonSoulActive")))) then
                    return;
                end;

                Bind:SetAttribute("DemonSoulActive", true);

                if not (RealAnim and RealAnim.IsPlaying) then
                    return;
                end;

                local LocalPlayer = Players.LocalPlayer;
                local u12 = LocalPlayer.Character == Char;
                local u13 = u2;

                if u12 then
                    u2 = u2 + 1;
                    u13 = u2;
                end;

                local CFrame2 = u10.CFrame;
                local TimePosition = RealAnim.TimePosition;
                local u14 = {};
                local u15 = false;
                local u16 = false;
                local u17 = nil;
                local u18 = nil;
                local u19 = nil;
                local u20 = "DemonSoulTail_" .. HttpService:GenerateGUID(false);

                local function returnCamera() -- Line: 54
                    -- upvalues: u16 (ref), u17 (ref), u18 (ref), u19 (ref), u12 (copy), u11 (copy), cutToGameplay (ref), Char (copy), u13 (ref), CFrame2 (copy), u15 (ref), RunService (ref), u20 (copy), u10 (copy), UserInputService (ref)
                    if u16 then
                        return;
                    end;

                    u16 = true;
                    local v21 = u17;
                    local v22 = u18;
                    local v23 = u19;
                    u17 = nil;
                    u18 = nil;
                    u19 = nil;

                    if v21 then
                        pcall(v21);
                    end;

                    if v23 then
                        v23:Stop(0);
                    end;

                    if v22 and v22.Parent then
                        v22:Destroy();
                    end;

                    if u12 and u11.Health > 0 then
                        cutToGameplay(Char, u13, CFrame2.LookVector);

                        if not u15 then
                            RunService:BindToRenderStep(u20, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 65
                                -- upvalues: u15 (ref), u10 (ref), RunService (ref), u20 (ref), UserInputService (ref)
                                local workspace_CurrentCamera = workspace.CurrentCamera;

                                if u15 or not (u10.Parent and workspace_CurrentCamera) then
                                    RunService:UnbindFromRenderStep(u20);

                                    return;
                                end;

                                if UserInputService.MouseBehavior ~= Enum.MouseBehavior.LockCenter then
                                    return;
                                end;

                                local v24 = workspace_CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);

                                if v24.Magnitude < 0.001 then
                                    return;
                                end;

                                u10.CFrame = CFrame.lookAlong(u10.Position, v24.Unit);
                            end);
                        end;
                    end;
                end;

                local u25 = DemonSoul.new({
                    Char = Char,
                    Root = u10,
                    Performer = u12,
                    OnReturn = returnCamera
                });
                local u26 = "DemonSoulScene_" .. HttpService:GenerateGUID(false);

                local function connect(p27, p28) -- Line: 78
                    -- upvalues: u14 (copy)
                    table.insert(u14, p27:Connect(p28));
                end;

                local function alive() -- Line: 79
                    -- upvalues: u15 (ref), Bind (copy), Char (copy), RealAnim (copy)
                    local v29 = not u15;

                    if v29 then
                        if Bind.Parent == Char then
                            v29 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace);
                        else
                            v29 = false;
                        end;
                    end;

                    return v29;
                end;

                local function finish() -- Line: 82
                    -- upvalues: u15 (ref), RunService (ref), u26 (copy), u20 (copy), u14 (copy), TimePosition (ref), RealAnim (copy), u25 (copy), returnCamera (copy)
                    if u15 then
                        return;
                    end;

                    u15 = true;
                    RunService:UnbindFromRenderStep(u26);
                    RunService:UnbindFromRenderStep(u20);

                    for _, v in ipairs(u14) do
                        v:Disconnect();
                    end;

                    TimePosition = math.max(TimePosition, RealAnim.TimePosition);
                    u25.stop();
                    task.spawn(returnCamera);
                end;

                RunService:BindToRenderStep(u26, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 92
                    -- upvalues: u15 (ref), TimePosition (ref), RealAnim (copy), u25 (copy)
                    if u15 then
                        return;
                    end;

                    local v30 = math.max(TimePosition, RealAnim.TimePosition) * 60;
                    local success, result = pcall(u25.update, v30);

                    if not success then
                        warn("[" .. "Demon Soul" .. "] " .. tostring(result));
                    end;
                end);

                if u12 then
                    task.spawn(function() -- Line: 99
                        -- upvalues: u1 (ref), Char (copy), u10 (copy), RealAnim (copy), Bind (copy), Kit (ref), CFrame_new_ret (ref), u15 (ref), u16 (ref), u17 (ref), u18 (ref), u19 (ref)
                        local v31, v32, u33, _, v34 = pcall(function() -- Line: 100
                            -- upvalues: u1 (ref), Char (ref), u10 (ref), RealAnim (ref), Bind (ref), Kit (ref), CFrame_new_ret (ref)
                            return u1.cutsceneEvent({
                                ActualPart = "CamPart",
                                Anim = 107220780249817,
                                Time = true,
                                NoLerp = true,
                                smooth = false,
                                deletiontime = 15,
                                Char = Char,
                                From = u10,
                                AnimSent = RealAnim,
                                Bind = Bind,
                                SpecificRig = Kit.CameraRig,
                                Offset = CFrame_new_ret,
                                TimePosition = RealAnim.TimePosition,
                                CustomSpeed = RealAnim.Speed
                            });
                        end);

                        if v31 then
                            local v35 = not u15;

                            if v35 then
                                if Bind.Parent == Char then
                                    v35 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace);
                                else
                                    v35 = false;
                                end;
                            end;

                            if not v35 or u16 then
                                if v32 then
                                    pcall(v32);
                                end;

                                if v34 then
                                    v34:Stop(0);
                                end;

                                if u33 and u33.Parent then
                                    task.delay(0.65, function() -- Line: 111
                                        -- upvalues: u33 (copy)
                                        u33:Destroy();
                                    end);
                                end;

                                return;
                            end;

                            u17 = v32;
                            u18 = u33;
                            u19 = v34;

                            if v34 then
                                v34.Looped = false;
                            end;
                        else
                            warn("[" .. "Demon Soul" .. "] Camera: " .. tostring(v32));
                        end;
                    end);
                end;

                table.insert(u14, Bind.AncestryChanged:Connect(function() -- Line: 119
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish();
                    end;
                end));
                table.insert(u14, RealAnim.Stopped:Connect(finish));
                table.insert(u14, RealAnim.DidLoop:Connect(finish));
                table.insert(u14, u11.Died:Connect(finish));
                table.insert(u14, Char.Destroying:Connect(finish));
                table.insert(u14, LocalPlayer.CharacterAdded:Connect(finish));
                table.insert(u14, RunService.Heartbeat:Connect(function() -- Line: 125
                    -- upvalues: u15 (ref), Bind (copy), Char (copy), RealAnim (copy), finish (copy), TimePosition (ref), u19 (ref)
                    local v36 = not u15;

                    if v36 then
                        if Bind.Parent == Char then
                            v36 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace);
                        else
                            v36 = false;
                        end;
                    end;

                    if not v36 then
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

                    if u19 and u19.IsPlaying then
                        u19:AdjustSpeed(math_max_ret);

                        if TimePosition2 < u19.Length - 0.04 and math.abs(u19.TimePosition - TimePosition2) > 0.04 then
                            u19.TimePosition = TimePosition2;
                        end;
                    end;
                end));
            end);
        end
    };
end;