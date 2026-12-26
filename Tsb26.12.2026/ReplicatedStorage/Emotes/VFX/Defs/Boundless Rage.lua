-- ModuleScript: Boundless Rage
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Boundless Rage

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 112471633691073,
            From = "HumanoidRootPart",
            ActualPart = "CamPart",
            NoLerpAfter = true,
            Offset = CFrame.new(0, -2.5, 0),
            SpecificRig = script.Assets.Cam
        },
        RealModule = script.VfxMods.Boundless
    };
end;