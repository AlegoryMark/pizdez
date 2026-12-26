-- ModuleScript: Shadow Eruption
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Shadow Eruption

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CanRotate = true,

        StartupFunction = function(p2) -- Line: 4, Name: StartupFunction
            local v3 = p2.Char == game.Players.LocalPlayer.Character;
            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://126167683979349",
                PlaybackSpeed = 1,
                Parent = v3 and game.Players.LocalPlayer.PlayerGui or p2.Char.Torso,
                Volume = v3 and 3 or 6
            });
            shared_sfx_ret:Play();
            table.insert(p2.cleanup, shared_sfx_ret);
        end,

        RealModule = script.VfxMods.ShadowEruption,
        CutsceneData = {
            Anim = 103566103210307,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            NoLerpAfter = true,
            Offset = CFrame.new(0, -3, 0, 0.999999881, 0, 2.98023224e-8, 0, 1, 0, 2.98023224e-8, 0, 1.00000024),
            SpecificRig = script.Assets.CamEzee
        }
    };
end;