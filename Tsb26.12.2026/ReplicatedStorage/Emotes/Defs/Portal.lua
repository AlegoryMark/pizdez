-- ModuleScript: Portal
-- Path: ReplicatedStorage/Emotes/Defs/Portal

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 75433136544663,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        KillEmote = true,

        Startup = function(p8, p9) -- Line: 10, Name: Startup
            p9.Priority = Enum.AnimationPriority.Action4;
        end
    };
end;