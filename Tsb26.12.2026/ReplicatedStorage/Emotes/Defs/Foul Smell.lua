-- ModuleScript: Foul Smell
-- Path: ReplicatedStorage/Emotes/Defs/Foul Smell

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 139039401196042,
        Stun = "Slowed",
        StunAttribute = 1,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://87571878180836",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;