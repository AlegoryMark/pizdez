-- ModuleScript: Last Will
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Last Will

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local shake = p1.shake;

    return {
        StartupFunction = function(u2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy)
            local task_delay_ret = task.delay(2.2, function() -- Line: 6
                -- upvalues: u2 (copy), script (ref)
                if not (u2.RealBind and u2.RealBind.Parent) then
                    return;
                end;

                if u2.Char ~= game.Players.LocalPlayer.Character and (u2.targChar ~= game.Players.LocalPlayer.Character and u2.CutsceneBind ~= game.Players.LocalPlayer.Character) then
                    return;
                end;

                u2.CameraPart = shared.CutsceneEvent({
                    Anim = 103941810523228,
                    ActualPart = "camera",
                    DontDestroy = true,
                    Name = "Last Will",
                    smooth = true,
                    Offset = CFrame.new(0, -2.5, 0) * CFrame.Angles(0, 3.141592653589793, 0),
                    From = u2.Char.PrimaryPart,
                    SpecificRig = script.Assets.CamRigWithLetterBox,
                    Fov = script.Fovs["Last Will"],
                    Bind = u2.Bind,
                    Char = u2.Char
                });
            end);
            table.insert(u2.cleanup, task_delay_ret);
            local PrimaryPart = u2.Char.PrimaryPart;
            local Character = game.Players.LocalPlayer.Character;

            if Character == u2.Char or Character == u2.targChar then
                PrimaryPart = game.Players.LocalPlayer.PlayerGui;
            end;

            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://93643832854840",
                Parent = PrimaryPart,
                Volume = PrimaryPart == game.Players.LocalPlayer.PlayerGui and 3 or 5
            });
            shared_sfx_ret:Play();
            table.insert(u2.cleanup, shared_sfx_ret);
        end,

        RealModule = script.VfxMods.LastWill,
        ManualVfxMarkers = {
            send = function(u3) -- Line: 61
                -- upvalues: shake (copy)
                local Char = u3.Char;
                local targChar = u3.targChar;

                if Char == game.Players.LocalPlayer.Character or targChar == game.Players.LocalPlayer.Character then
                    wait(0.1);

                    for _, child in pairs(Char:GetChildren()) do
                        if tostring(child) == "CamRigWithLetterBox" then
                            child:Destroy("");
                        end;
                    end;

                    local Position = targChar.PrimaryPart.Position;
                    local u4 = tick();
                    local u5 = nil;
                    u5 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 76
                        -- upvalues: u4 (copy), u5 (ref), Char (copy), Position (copy)
                        if tick() - u4 > 0.1 then
                            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
                            game.Players.LocalPlayer.CameraMinZoomDistance = 0.5;
                            game.Players.LocalPlayer.CameraMaxZoomDistance = 128;

                            return u5:Disconnect();
                        end;

                        workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        workspace.CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                        game.Players.LocalPlayer.CameraMaxZoomDistance = 45;
                        workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(CFrame.new(Char.PrimaryPart.Position, Position), 0.15);
                    end);
                    task.delay(0.1, function() -- Line: 93
                        -- upvalues: shake (ref), Char (copy), u3 (copy)
                        shake({ Char, u3.CutsceneBind }, 4, 0.5);
                    end);
                end;
            end
        }
    };
end;