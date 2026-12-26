-- ModuleScript: Heart breaker
-- Path: ReplicatedStorage/Emotes/Defs/Heart breaker

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 98409296625553,
        VictimAnimation = 97313969438542,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://138996217864912",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9) -- Line: 14, Name: Startup
            p9.Priority = Enum.AnimationPriority.Action4;
        end
    };
end;