-- ModuleScript: True Aura
-- Path: ReplicatedStorage/Emotes/VFX/Defs/True Aura

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 77272264662660,
            From = "HumanoidRootPart",
            ActualPart = "CameraPart",
            NoLerpAfter = true,
            Offset = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
            SpecificRig = script.Assets.CamRigDook
        },

        StartupFunction = function(p2) -- Line: 13, Name: StartupFunction
        end,

        RealModule = script.VfxMods.TrueRage
    };
end;