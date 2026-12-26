-- ModuleScript: Pocket Dimension
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Pocket Dimension

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 89179955166459,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            NoLerp = true,
            Offset = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            SpecificRig = script.Assets.kakashicamrig,
            Fov = script.Fovs.lightningemote
        },

        StartupFunction = function(p2) -- Line: 13, Name: StartupFunction
            local Character = game.Players.LocalPlayer.Character;
            local v3 = Character == p2.Char and true or Character == p2.targChar;
            local cleanup = p2.cleanup;

            for _, v in pairs({ "rbxassetid://105476342835741" }) do
                local Torso = p2.Char.Torso;

                if v3 then
                    Torso = game.Players.LocalPlayer.PlayerGui;
                end;

                local shared_sfx_ret = shared.sfx({
                    SoundId = v,
                    Parent = Torso,
                    Volume = v3 and 2.5 or 4.5
                });
                shared_sfx_ret:Play();
                table.insert(cleanup, shared_sfx_ret);
                task.delay(0.5, function() -- Line: 42
                    -- upvalues: shared_sfx_ret (copy)
                    shared_sfx_ret.TimePosition = 0.5;
                    wait(0.5);
                    shared_sfx_ret.TimePosition = 1;
                end);
            end;
        end,

        RealModule = script.VfxMods.LightningEmote
    };
end;