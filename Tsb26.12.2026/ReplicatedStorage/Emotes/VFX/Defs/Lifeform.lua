-- ModuleScript: Lifeform
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Lifeform

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        StartupFunction = function(u2) -- Line: 5, Name: StartupFunction
            -- upvalues: script (copy)
            local cleanup = u2.cleanup;
            local Char = u2.Char;
            local v3 = Char == game.Players.LocalPlayer.Character;
            local u4 = v3 and game.Players.LocalPlayer.PlayerGui or Char.PrimaryPart;

            local function v6(p5) -- Line: 12
                -- upvalues: u4 (copy)
                for _, child in pairs(u4:GetChildren()) do
                    if child:IsA("Sound") and child.SoundId == p5 then
                        return child;
                    end;
                end;
            end;

            for _, v in pairs({ "rbxassetid://78904320114772", "rbxassetid://104373031451162" }) do
                local v7 = v6(v);

                if v7 then
                    game:GetService("TweenService"):Create(v7, TweenInfo.new(0.45), {
                        Volume = 0
                    }):Play();
                    game.Debris:AddItem(v7, 0.5);
                end;

                local v8 = v3 and 1.35 or 2.25;

                if not v:find("78904320114772") then
                    v8 = v8 * 1.4;
                end;

                local shared_sfx_ret = shared.sfx({
                    SoundId = v,
                    Parent = u4,
                    Volume = v8
                });
                shared_sfx_ret:Play();
                table.insert(cleanup, shared_sfx_ret);
                task.delay(0.5, function() -- Line: 50
                    -- upvalues: shared_sfx_ret (copy)
                    shared_sfx_ret.TimePosition = 0.5;
                    wait(0.5);
                    shared_sfx_ret.TimePosition = 1;
                end);
                task.delay(14, function() -- Line: 55
                    -- upvalues: shared_sfx_ret (copy)
                    if shared_sfx_ret and shared_sfx_ret.Parent then
                        task.delay(math.random(3, 6), function() -- Line: 59
                            -- upvalues: shared_sfx_ret (ref)
                            if shared_sfx_ret and shared_sfx_ret.Parent then
                                game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(1), {
                                    Volume = shared_sfx_ret.Volume / 5
                                }):Play();
                            end;
                        end);
                    end;
                end);
            end;

            if Char ~= game.Players.LocalPlayer.Character then
                return;
            end;

            local task_delay_ret = task.delay(3.1, function() -- Line: 73
                -- upvalues: u2 (copy), Char (copy), script (ref)
                if not (u2.Bind and u2.Bind.Parent) then
                    return;
                end;

                if Char ~= game.Players.LocalPlayer.Character then
                    return;
                end;

                local _, _ = shared.CutsceneEvent({
                    Anim = 123782653232583,
                    ActualPart = "Camera",
                    NoLerpAfter = true,
                    smooth = true,
                    SpecificStart = 190,
                    Offset = CFrame.new(0, -3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                    From = game.Players.LocalPlayer.Character.PrimaryPart,
                    SpecificRig = script.Assets.CameraRigK,
                    Bind = u2.Bind
                });
            end);
            table.insert(u2.cleanup, task_delay_ret);
        end,

        RealModule = script.VfxMods.LifeformVfx
    };
end;