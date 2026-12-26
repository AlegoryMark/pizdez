-- ModuleScript: Doodle Dance
-- Path: ReplicatedStorage/Emotes/Defs/Doodle Dance

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 133225663180459,
        Stun = "Slowed",
        StunAttribute = 1,
        HideWeapon = true,
        Looped = true,
        Sounds = { {
                SoundId = "rbxassetid://120837088679745",
                Volume = 0.65,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;