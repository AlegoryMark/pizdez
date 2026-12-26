-- ModuleScript: Speedster
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Speedster

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 92523816230897,
            From = "HumanoidRootPart",
            ActualPart = "Camera",
            smoothin = true,
            smooth = true,
            Offset = CFrame.new(0, -3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            SpecificRig = script.Assets.CameraRigbasic
        },

        StartupFunction = function(p2) -- Line: 15, Name: StartupFunction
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
                v4 = 2;
            else
                v4 = 2;
            end;

            if p2.Char ~= game.Players.LocalPlayer.Character and p2.targChar ~= game.Players.LocalPlayer.Character then
                v3 = p2.Char.PrimaryPart;
            end;

            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://127599988870711",
                RollOffMaxDistance = 120,
                Parent = v3,
                Volume = v4
            });
            shared_sfx_ret:Play();
            table.insert(p2.cleanup, shared_sfx_ret);
        end,

        RealModule = script.VfxMods.Speedster
    };
end;