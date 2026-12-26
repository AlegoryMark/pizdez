-- ModuleScript: Wombo Combo
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Wombo Combo

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local shake = p1.shake;

    return {
        CutsceneData = {
            FindPart = "Cam"
        },

        StartupFunction = function(p2) -- Line: 9, Name: StartupFunction
            local PrimaryPart = p2.Char.PrimaryPart;
            local Character = game.Players.LocalPlayer.Character;
            local v3;

            if Character == p2.Char or Character == p2.targChar then
                PrimaryPart = game.Players.LocalPlayer.PlayerGui;
                v3 = true;
                Character = 3;
            else
                v3 = false;
            end;

            if not v3 then
                p2.swapped = true;

                local function _(u4) -- Line: 24
                    spawn(function() -- Line: 25
                        -- upvalues: u4 (copy)
                        local v5 = tick();
                        local v6 = false;

                        while true do
                            task.wait();

                            for _, v in pairs(u4.Humanoid:GetPlayingAnimationTracks()) do
                                if v.Animation.AnimationId == "rbxassetid://138962769294666" or v.Animation.AnimationId == "rbxassetid://89772127095146" then
                                    v:Stop(0);
                                    v6 = true;
                                end;
                            end;

                            if v6 or tick() - v5 >= 0.01 then
                                return;
                            end;
                        end;
                    end);
                end;

                for _, v in pairs({ p2.Char, p2.targChar }) do
                    spawn(function() -- Line: 25
                        -- upvalues: v (copy)
                        local v7 = tick();
                        local v8 = false;

                        while true do
                            task.wait();

                            for _, v2 in pairs(v.Humanoid:GetPlayingAnimationTracks()) do
                                if v2.Animation.AnimationId == "rbxassetid://138962769294666" or v2.Animation.AnimationId == "rbxassetid://89772127095146" then
                                    v2:Stop(0);
                                    v8 = true;
                                end;
                            end;

                            if v8 or tick() - v7 >= 0.01 then
                                return;
                            end;
                        end;
                    end);
                end;

                for _, descendant in pairs(p2.Char:GetDescendants()) do
                    if descendant:GetAttribute("EmoteProperty") and descendant ~= p2.Bind then
                        descendant:Destroy("");
                    end;
                end;

                local Char = p2.Char;
                local u9 = require(Char.CharacterHandler:FindFirstChild("AnimationPlayer") or Char.CharacterHandler:WaitForChild("AnimationPlayer"));
                (function(p10) -- Line: 54
                    -- upvalues: u9 (copy), Char (copy)
                    return u9.playAnimation(Char:FindFirstChild("Humanoid"), p10);
                end)(140492523431668):Play();
            end;

            for _, v in pairs({ "rbxassetid://82448766175600", "rbxassetid://134921734559342" }) do
                local shared_sfx_ret = shared.sfx({
                    SoundId = v,
                    Parent = PrimaryPart,
                    Volume = v == "rbxassetid://134921734559342" and 3 or (Character == 3 and 2.5 or 4.5)
                });
                shared_sfx_ret:Play();
                table.insert(p2.cleanup, shared_sfx_ret);
            end;
        end,

        RealModule = p1.script.VfxMods["2v1"],
        ManualVfxMarkers = {
            kick = function(p11) -- Line: 87
                -- upvalues: shake (copy)
                local targChar = p11.targChar;
                local Char = p11.Char;
                local Character = game.Players.LocalPlayer.Character;

                if Character == Char or targChar == Character then
                    for _, descendant in pairs(Char:GetDescendants()) do
                        if descendant:IsA("Part") and descendant:GetAttribute("Custom2V1CAM") then
                            descendant:Destroy("");
                        end;
                    end;
                end;

                if Char == game.Players.LocalPlayer.Character then
                    local Position = targChar.PrimaryPart.Position;
                    local u12 = tick();
                    local u13 = nil;
                    u13 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 107
                        -- upvalues: u12 (copy), u13 (ref), Char (copy), Position (copy)
                        if tick() - u12 > 0.1 then
                            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
                            game.Players.LocalPlayer.CameraMinZoomDistance = 0.5;
                            game.Players.LocalPlayer.CameraMaxZoomDistance = 128;

                            return u13:Disconnect();
                        end;

                        workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                        workspace.CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                        game.Players.LocalPlayer.CameraMaxZoomDistance = 45;
                        workspace.CurrentCamera.CFrame = CFrame.new(Char.PrimaryPart.Position, Position);
                    end);
                    task.delay(0.1, function() -- Line: 122
                        -- upvalues: shake (ref), Char (copy), targChar (copy)
                        shake({ Char, targChar }, 4, 0.5);
                    end);
                end;

                p11.RealAnim:Stop(0.8);
            end
        }
    };
end;