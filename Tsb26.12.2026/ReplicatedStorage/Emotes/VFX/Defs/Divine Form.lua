-- ModuleScript: Divine Form
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Divine Form

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 123321332402974,
            From = "HumanoidRootPart",
            ActualPart = "CameraPart",
            NoLerpAfter = true,
            Offset = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            SpecificRig = script.Assets.CamRigNy
        },

        StartupFunction = function(p2) -- Line: 14, Name: StartupFunction
            local cleanup = p2.cleanup;
            local Char = p2.Char;
            local v3 = Char == game.Players.LocalPlayer.Character;
            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://110842657631060",
                Parent = v3 and game.Players.LocalPlayer.PlayerGui or Char.PrimaryPart,
                Volume = v3 and 1.35 or 3.25
            });
            shared_sfx_ret:Play();
            table.insert(cleanup, shared_sfx_ret);
            task.delay(14, function() -- Line: 28
                -- upvalues: shared_sfx_ret (copy), cleanup (copy)
                if shared_sfx_ret and shared_sfx_ret.Parent then
                    table.remove(cleanup, table.find(cleanup, shared_sfx_ret));
                end;
            end);
        end,

        RealModule = script.VfxMods.Evolved
    };
end;