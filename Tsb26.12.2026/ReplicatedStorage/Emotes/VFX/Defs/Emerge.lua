-- ModuleScript: Emerge
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Emerge

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 97448479871185,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            NoLerpAfter = true,
            Offset = CFrame.new(0, -3, 0),
            SpecificRig = script.Assets.EmergeCamera
        },

        StartupFunction = function(p2) -- Line: 13, Name: StartupFunction
            local PrimaryPart = p2.Char.PrimaryPart;
            local Character = game.Players.LocalPlayer.Character;

            if Character == p2.Char or Character == p2.targChar then
                PrimaryPart = game.Players.LocalPlayer.PlayerGui;
            end;

            for _, v in pairs({ "rbxassetid://129247679395265", "rbxassetid://115016991259746" }) do
                local shared_sfx_ret = shared.sfx({
                    SoundId = v,
                    Parent = PrimaryPart,
                    Volume = v == "rbxassetid://129247679395265" and 1.75 or 2.25
                });
                shared_sfx_ret:Play();
                table.insert(p2.cleanup, shared_sfx_ret);
            end;
        end,

        RealModule = script.VfxMods.Emerge
    };
end;