-- ModuleScript: Stone Slayer
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Stone Slayer

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 137517489531952,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            smoothin = true,
            smooth = true,
            Offset = CFrame.new(0, -3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            SpecificRig = script.Assets.DemonCam
        },

        StartupFunction = function(p2) -- Line: 15, Name: StartupFunction
            local Character = game.Players.LocalPlayer.Character;
            local v3;

            if Character == nil then
                v3 = false;
            else
                v3 = (Character == p2.Char or Character == p2.targChar) and true or Character == p2.CutsceneBind;
            end;

            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://76170020766060",
                RollOffMaxDistance = 250,
                RollOffMinDistance = 15,
                Parent = v3 and game.Players.LocalPlayer.PlayerGui or (p2.Char:FindFirstChild("Torso") or p2.Char.PrimaryPart),
                Volume = v3 and 2 or 4,
                RollOffMode = Enum.RollOffMode.InverseTapered
            });
            shared_sfx_ret:Play();
            table.insert(p2.cleanup, shared_sfx_ret);
        end,

        RealModule = script.VfxMods.Stone
    };
end;