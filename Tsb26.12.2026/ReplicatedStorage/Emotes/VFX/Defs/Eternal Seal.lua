-- ModuleScript: Eternal Seal
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Eternal Seal

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 137845184446346,
            From = "HumanoidRootPart",
            ActualPart = "CameraPart",
            NoLerp = true,
            Offset = CFrame.new(0, 0, 0),
            SpecificRig = script.Assets.CamRig
        },
        Tasks = {
            [9] = function(p2) -- Line: 16
                for _, v in pairs(p2.cleanup) do
                    if typeof(v) == "Instance" and (v.Parent and (v:IsA("Model") and (v.Parent == p2.Char and v:GetAttribute("CameraModel")))) then
                        v:SetAttribute("ForceDestroy", true);
                        local PrimaryPart = p2.Char.PrimaryPart;

                        if game.Players.LocalPlayer.Character == p2.Char then
                            local workspace_CurrentCamera = workspace.CurrentCamera;
                            local u3 = PrimaryPart.CFrame * CFrame.new(
                                0.121032715,
                                4.415802,
                                15.8661346,
                                0.999988973,
                                -0.000791892409,
                                0.00464361906,
                                -2.88034645e-8,
                                0.985767841,
                                0.168112651,
                                -0.00471064448,
                                -0.168110803,
                                0.985756874
                            );
                            workspace_CurrentCamera.CFrame = CFrame.new(u3.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position + Vector3.new(0, 2, 0));
                            workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
                            local u4 = tick();
                            local u5 = nil;
                            u5 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 33
                                -- upvalues: u4 (copy), u5 (ref), workspace_CurrentCamera (copy), u3 (copy), PrimaryPart (copy)
                                if tick() - u4 > 0.15 then
                                    return u5:Disconnect();
                                end;

                                workspace_CurrentCamera.CFrame = CFrame.new(u3.Position, (PrimaryPart.CFrame + PrimaryPart.CFrame.lookVector * 10).Position);
                            end);
                        end;

                        return;
                    end;
                end;
            end
        }
    };
end;