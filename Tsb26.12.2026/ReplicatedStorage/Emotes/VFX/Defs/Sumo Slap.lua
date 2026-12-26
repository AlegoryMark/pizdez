-- ModuleScript: Sumo Slap
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Sumo Slap

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        DontDisconnectMarkers = true,

        StartupFunction = function(p2) -- Line: 6, Name: StartupFunction
            local _ = p2.cleanup;
            local _ = p2.Char;
        end,

        RealModule = script.VfxMods.SumoSlap,
        CutsceneData = {
            Anim = 89699265607908,
            From = "HumanoidRootPart",
            ActualPart = "camera",
            NoLerpAfter = true,
            Offset = CFrame.new(0, -3, 0) * CFrame.Angles(0, 3.141592653589793, 0),
            SpecificRig = script.Assets.CamRigWIthLetterBoxSumo
        }
    };
end;