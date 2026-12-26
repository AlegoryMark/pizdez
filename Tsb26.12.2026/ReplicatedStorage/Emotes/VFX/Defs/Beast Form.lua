-- ModuleScript: Beast Form
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Beast Form

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 96912364616540,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            smoothin = true,
            smooth = true,
            NoLerp = true,
            smoothtime = 1.25,
            Offset = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            SpecificRig = script.Assets.CameraRigBeast
        },
        RealModule = script.VfxMods.BeastForm,

        StartupFunction = function(p2) -- Line: 17, Name: StartupFunction
            local cleanup = p2.cleanup;
            local Char = p2.Char;
            local v3 = Char == game.Players.LocalPlayer.Character;
            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://88364589044129",
                Parent = v3 and game.Players.LocalPlayer.PlayerGui or Char.PrimaryPart,
                Volume = v3 and 1.35 or 3.25
            });
            shared_sfx_ret:Play();
            table.insert(cleanup, shared_sfx_ret);
            task.delay(14, function() -- Line: 31
                -- upvalues: shared_sfx_ret (copy), cleanup (copy)
                if shared_sfx_ret and shared_sfx_ret.Parent then
                    table.remove(cleanup, table.find(cleanup, shared_sfx_ret));
                end;
            end);
        end
    };
end;