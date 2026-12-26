-- ModuleScript: Lightning Blitz
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Lightning Blitz

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 105254849512612,
            From = "HumanoidRootPart",
            ActualPart = "camera",
            NoLerp = true,
            EnableShakeAfter = 7,
            Offset = CFrame.new(0, -3, 0) * CFrame.Angles(0, 3.141592653589793, 0),
            SpecificRig = script.Assets.CamRigWithLetterBox4
        },
        RealModule = script.VfxMods.Electric,

        StartupFunction = function(p2) -- Line: 18, Name: StartupFunction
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
                v4 = 3;
            end;

            if p2.Char ~= game.Players.LocalPlayer.Character and p2.targChar ~= game.Players.LocalPlayer.Character then
                v3 = p2.Char.PrimaryPart;
            end;

            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://128625456789881",
                RollOffMaxDistance = 130,
                Parent = v3,
                Volume = v4
            });
            shared_sfx_ret:Play();
            table.insert(p2.cleanup, shared_sfx_ret);
        end
    };
end;