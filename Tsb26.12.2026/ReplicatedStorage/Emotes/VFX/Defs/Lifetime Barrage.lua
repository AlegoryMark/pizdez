-- ModuleScript: Lifetime Barrage
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Lifetime Barrage

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 113675038459828,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            smoothin = true,
            smooth = true,
            Offset = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            SpecificRig = script.Assets.CameraRig25,
            shake = {
                intensity = 15,
                amount = 0.15
            }
        },

        StartupFunction = function(p2) -- Line: 20, Name: StartupFunction
            local Character = game.Players.LocalPlayer.Character;
            local v3;

            if Character then
                v3 = Character.PrimaryPart;
            else
                v3 = Character;
            end;

            local v4;

            if Character == p2.Char or Character == p2.targChar then
                v3 = game.Players.LocalPlayer.PlayerGui;
                v4 = 1.35;
            else
                v4 = 2;
            end;

            if p2.Char ~= game.Players.LocalPlayer.Character and p2.targChar ~= game.Players.LocalPlayer.Character then
                v3 = p2.Char.PrimaryPart;
            end;

            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://138037259932921",
                Parent = v3,
                Volume = v4 - 0.2
            });
            shared_sfx_ret:Play();
            table.insert(p2.cleanup, shared_sfx_ret);
            local shared_sfx_ret2 = shared.sfx({
                SoundId = "rbxassetid://122891228249030",
                RollOffMaxDistance = 120,
                Parent = v3,
                Volume = v4
            });
            shared_sfx_ret2:Play();
            table.insert(p2.cleanup, shared_sfx_ret2);
        end,

        RealModule = script.VfxMods["7 Page"]
    };
end;