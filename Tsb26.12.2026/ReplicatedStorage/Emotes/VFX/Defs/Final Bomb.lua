-- ModuleScript: Final Bomb
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Final Bomb

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 100366125413969,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            smoothin = true,
            smooth = true,
            NoLerp = true,
            Offset = CFrame.new(0, 0, 0),
            SpecificRig = script.Assets.CameraRigVegetable
        },

        StartupFunction = function(u2) -- Line: 16, Name: StartupFunction
            local Character = game.Players.LocalPlayer.Character;
            local v3;

            if Character then
                v3 = Character.PrimaryPart;
            else
                v3 = Character;
            end;

            local v4;

            if Character == u2.Char or Character == u2.targChar then
                v3 = game.Players.LocalPlayer.PlayerGui;
                v4 = 2;
            else
                v4 = 4;
            end;

            if u2.Char ~= game.Players.LocalPlayer.Character and u2.targChar ~= game.Players.LocalPlayer.Character then
                v3 = u2.Char.PrimaryPart;
            end;

            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://95080574694599",
                TimePosition = 0,
                RollOffMaxDistance = 120,
                Parent = v3,
                Volume = v4
            });
            shared_sfx_ret:Play();
            task.delay(10.5, function() -- Line: 43
                -- upvalues: u2 (copy), shared_sfx_ret (copy)
                if table.find(u2.cleanup, shared_sfx_ret) then
                    table.remove(u2.cleanup, table.find(u2.cleanup, shared_sfx_ret));
                end;

                game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Volume = 0
                }):Play();
            end);
            table.insert(u2.cleanup, shared_sfx_ret);
        end,

        RealModule = script.VfxMods.Vegetable
    };
end;