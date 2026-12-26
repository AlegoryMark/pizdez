-- ModuleScript: Isagi
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Isagi

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 71352315444179,
            From = "HumanoidRootPart",
            ActualPart = "camera",
            basic = true,
            Offset = CFrame.new(0, -3, 0) * CFrame.Angles(0, 3.141592653589793, 0),
            SpecificRig = script.Assets.CamRigWithLetterBox,
            FOV = script.Fovs.BallKick
        },
        RealModule = script.VfxMods.Isagi
    };
end;