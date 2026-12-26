-- ModuleScript: Final Stand
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Final Stand

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        CutsceneData = {
            Anim = 140377514258867,
            From = "HumanoidRootPart",
            NoFov = true,
            SpoofedStart = true,
            ActualPart = "CamPart",
            NoLerp = true,
            Offset = CFrame.new(0, -3, 0),
            SpecificRig = script.Assets.Cam
        },
        RealModule = script.VfxMods.FS
    };
end;