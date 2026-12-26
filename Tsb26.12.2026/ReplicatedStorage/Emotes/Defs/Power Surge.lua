-- ModuleScript: Power Surge
-- Path: ReplicatedStorage/Emotes/Defs/Power Surge

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 93918455870304,
        CameraAnimation = 112661989862180,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        KillEmote = true,

        Startup = function(p8, p9) -- Line: 11, Name: Startup
            p9.Priority = Enum.AnimationPriority.Action4;
        end,

        PerspectiveSounds = {
            Cutscene = {
                SoundId = "rbxassetid://72979616396089"
            },
            Outside = {
                SoundId = "rbxassetid://82577478389701"
            }
        }
    };
end;