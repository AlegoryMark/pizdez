-- ModuleScript: Final Spark
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Final Spark

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 81703661217800,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            NoLerpAfter = true,
            Offset = CFrame.new(0, -3, 0),
            SpecificRig = script.Assets.CamEntire
        },

        StartupFunction = function(p2) -- Line: 13, Name: StartupFunction
            local PrimaryPart = p2.Char.PrimaryPart;
            local Character = game.Players.LocalPlayer.Character;

            if Character == p2.Char or Character == p2.targChar then
                PrimaryPart = game.Players.LocalPlayer.PlayerGui;
                Character = 3;
            end;

            for _, v in pairs({ "rbxassetid://115522807511223", "rbxassetid://115659241517024" }) do
                local shared_sfx_ret = shared.sfx({
                    SoundId = v,
                    Parent = PrimaryPart,
                    Volume = v == "rbxassetid://115659241517024" and 1.75 or (Character == 3 and 2.5 or 4.5)
                });
                shared_sfx_ret:Play();
                table.insert(p2.cleanup, shared_sfx_ret);
            end;
        end,

        RealModule = script.VfxMods.Flasher
    };
end;