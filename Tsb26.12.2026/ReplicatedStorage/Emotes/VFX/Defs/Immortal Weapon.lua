-- ModuleScript: Immortal Weapon
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Immortal Weapon

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local HttpService = game:GetService("HttpService");
    local ImmortalWeapon = require(script.VfxMods.ImmortalWeapon);
    local Kit = script.VfxMods.ImmortalWeapon.Kit;
    local u2 = 0;

    local function marker(p3) -- Line: 12
        local Folder = Instance.new("Folder");
        Folder.Name = "NoSmoothTransition";
        Folder.Parent = p3;
        task.delay(16, function() -- Line: 16
            -- upvalues: Folder (copy)
            Folder:Destroy();
        end);

        return Folder;
    end;

    return {
        StartupFunction = function(u4) -- Line: 21, Name: StartupFunction
            -- upvalues: Players (copy), u2 (ref), HttpService (copy), ImmortalWeapon (copy), RunService (copy), u1 (copy), Kit (copy)
            task.spawn(function() -- Line: 22
                -- upvalues: u4 (copy), Players (ref), u2 (ref), HttpService (ref), ImmortalWeapon (ref), RunService (ref), u1 (ref), Kit (ref)
                local Char = u4.Char;
                local Bind = u4.Bind;
                local RealAnim = u4.RealAnim;
                local u5;

                if Char then
                    u5 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u5 = Char;
                end;

                local u6;

                if Char then
                    u6 = Char:FindFirstChildOfClass("Humanoid");
                else
                    u6 = Char;
                end;

                if not (u5 and (u6 and (Bind and not Bind:GetAttribute("ImmortalWeaponActive")))) then
                    return;
                end;

                Bind:SetAttribute("ImmortalWeaponActive", true);

                if not (RealAnim and RealAnim.IsPlaying) then
                    return;
                end;

                local LocalPlayer = Players.LocalPlayer;
                local u7 = LocalPlayer.Character == Char;
                local TimePosition = RealAnim.TimePosition;
                local u8 = {};
                local u9 = false;
                local u10 = nil;
                local u11 = nil;
                local u12 = nil;
                local u13 = nil;
                local u14 = u2;
                local u15 = "ImmortalWeapon_" .. HttpService:GenerateGUID(false);

                local function returnCamera(p16) -- Line: 37
                    -- upvalues: u10 (ref), u11 (ref), u12 (ref), LocalPlayer (copy), Char (copy), u14 (ref), u2 (ref), u5 (copy), ImmortalWeapon (ref), u13 (ref)
                    local v17 = u10;
                    local v18 = u11;
                    local v19 = u12;
                    u10 = nil;
                    u11 = nil;
                    u12 = nil;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local v20;

                    if LocalPlayer.Character == Char then
                        v20 = u14 == u2;
                    else
                        v20 = false;
                    end;

                    local v21 = u5.CFrame.LookVector * Vector3.new(1, 0, 1);
                    local v22 = CFrame.lookAlong(u5.Position, v21.Magnitude > 0.001 and v21.Unit or Vector3.new(0, 0, -1)) * CFrame.Angles(ImmortalWeapon.RETURN_PITCH, 0, 0);

                    if p16 and u13 then
                        u13:Destroy();
                    end;

                    if v20 and workspace_CurrentCamera then
                        workspace_CurrentCamera.CFrame = v22;
                        workspace_CurrentCamera.Focus = v22;
                    end;

                    if v17 then
                        task.spawn(pcall, v17);
                    end;

                    if v19 then
                        v19:Stop(0);
                    end;

                    if v18 and v18.Parent then
                        v18:Destroy();
                    end;

                    if v20 and (workspace_CurrentCamera and not p16) then
                        workspace_CurrentCamera.CFrame = v22;
                        workspace_CurrentCamera.FieldOfView = LocalPlayer:GetAttribute("S_FOV") or 70;
                    end;

                    if u13 then
                        local u23 = u13;
                        task.delay(0.2, function() -- Line: 59
                            -- upvalues: u23 (copy)
                            u23:Destroy();
                        end);
                    end;
                end;

                if u7 then
                    u2 = u2 + 1;
                    u14 = u2;
                end;

                local success, result = pcall(u7 and ImmortalWeapon.performer or ImmortalWeapon.bystander, {
                    Char = Char,
                    Root = u5,
                    Track = RealAnim,
                    OnReturn = returnCamera
                });

                if not (success and result) then
                    warn("[" .. "Immortal Weapon" .. "] " .. tostring(result));

                    return;
                end;

                local function connect(p24, p25) -- Line: 74
                    -- upvalues: u8 (copy)
                    table.insert(u8, p24:Connect(p25));
                end;

                local function alive() -- Line: 75
                    -- upvalues: u9 (ref), Bind (copy), Char (copy), RealAnim (copy)
                    local v26 = not u9;

                    if v26 then
                        if Bind.Parent == Char then
                            v26 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace);
                        else
                            v26 = false;
                        end;
                    end;

                    return v26;
                end;

                local function finish() -- Line: 78
                    -- upvalues: u9 (ref), RunService (ref), u15 (copy), u8 (copy), TimePosition (ref), RealAnim (copy), result (copy), u6 (copy)
                    if u9 then
                        return;
                    end;

                    u9 = true;
                    RunService:UnbindFromRenderStep(u15);

                    for _, v in ipairs(u8) do
                        v:Disconnect();
                    end;

                    TimePosition = math.max(TimePosition, RealAnim.TimePosition);
                    result.stop(u6.Health > 0 and TimePosition or 0);
                end;

                RunService:BindToRenderStep(u15, Enum.RenderPriority.Camera.Value - 1, function() -- Line: 87
                    -- upvalues: u9 (ref), TimePosition (ref), RealAnim (copy), result (copy), u7 (copy), u10 (ref)
                    if u9 then
                        return;
                    end;

                    TimePosition = math.max(TimePosition, RealAnim.TimePosition);
                    local success2, result2 = pcall(result.update, TimePosition);

                    if not success2 then
                        warn("[" .. "Immortal Weapon" .. "] " .. tostring(result2));
                    end;

                    if u7 and u10 then
                        workspace.CurrentCamera.Focus = result.Stage;
                    end;
                end);

                if u7 then
                    local Folder = Instance.new("Folder");
                    Folder.Name = "NoSmoothTransition";
                    Folder.Parent = Char;
                    task.delay(16, function() -- Line: 16
                        -- upvalues: Folder (copy)
                        Folder:Destroy();
                    end);
                    u13 = Folder;
                    task.spawn(function() -- Line: 98
                        -- upvalues: u1 (ref), Char (copy), RealAnim (copy), Bind (copy), Kit (ref), result (copy), ImmortalWeapon (ref), finish (copy), u9 (ref), u10 (ref), u11 (ref), u12 (ref)
                        local v27, v28, v29, _, v30 = pcall(function() -- Line: 99
                            -- upvalues: u1 (ref), Char (ref), RealAnim (ref), Bind (ref), Kit (ref), result (ref), ImmortalWeapon (ref)
                            return u1.cutsceneEvent({
                                ActualPart = "Camera",
                                Anim = 80968277206562,
                                Time = true,
                                NoLerp = true,
                                EnableShakeAfter = 0,
                                deletiontime = 13,
                                Char = Char,
                                AnimSent = RealAnim,
                                Bind = Bind,
                                SpecificRig = Kit.CameraRig,
                                SpoofedCFrame = result.Stage,
                                Offset = ImmortalWeapon.CAMERA_OFFSET,
                                TimePosition = RealAnim.TimePosition,
                                CustomSpeed = RealAnim.Speed
                            });
                        end);

                        if not v27 then
                            warn("[" .. "Immortal Weapon" .. "] Camera: " .. tostring(v28));
                            finish();

                            return;
                        end;

                        local v31 = not u9;

                        if v31 then
                            if Bind.Parent == Char then
                                v31 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace);
                            else
                                v31 = false;
                            end;
                        end;

                        if not v31 then
                            if v28 then
                                pcall(v28);
                            end;

                            if v30 then
                                v30:Stop(0);
                            end;

                            if v29 and v29.Parent then
                                v29:Destroy();
                            end;

                            return;
                        end;

                        u10 = v28;
                        u11 = v29;
                        u12 = v30;

                        if v30 then
                            v30.Looped = false;
                        end;

                        result.setCamera(v29);
                    end);
                end;

                table.insert(u8, Bind.AncestryChanged:Connect(function() -- Line: 122
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish();
                    end;
                end));
                table.insert(u8, RealAnim.Stopped:Connect(finish));
                table.insert(u8, RealAnim.DidLoop:Connect(finish));
                table.insert(u8, u6.Died:Connect(finish));
                table.insert(u8, Char.Destroying:Connect(finish));

                if u7 then
                    table.insert(u8, LocalPlayer.CharacterAdded:Connect(finish));
                end;

                table.insert(u8, RunService.Heartbeat:Connect(function() -- Line: 128
                    -- upvalues: u9 (ref), Bind (copy), Char (copy), RealAnim (copy), finish (copy), u12 (ref)
                    local v32 = not u9;

                    if v32 then
                        if Bind.Parent == Char then
                            v32 = RealAnim.IsPlaying and Char:IsDescendantOf(workspace);
                        else
                            v32 = false;
                        end;
                    end;

                    if v32 then
                        if u12 and u12.IsPlaying then
                            local TimePosition2 = RealAnim.TimePosition;
                            u12:AdjustSpeed((math.max(RealAnim.Speed, 0)));

                            if TimePosition2 < u12.Length - 0.04 and math.abs(u12.TimePosition - TimePosition2) > 0.04 then
                                u12.TimePosition = TimePosition2;
                            end;
                        end;

                        return;
                    end;

                    finish();
                end));
            end);
        end
    };
end;