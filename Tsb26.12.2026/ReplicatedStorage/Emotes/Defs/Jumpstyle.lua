-- ModuleScript: Jumpstyle
-- Path: ReplicatedStorage/Emotes/Defs/Jumpstyle

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 71134656113164,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 3,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://93007253979557",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9) -- Line: 12, Name: Startup
            p9.Priority = Enum.AnimationPriority.Action4;
        end
    };
end;