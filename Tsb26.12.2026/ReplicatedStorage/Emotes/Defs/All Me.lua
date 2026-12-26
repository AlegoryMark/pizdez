-- ModuleScript: All Me
-- Path: ReplicatedStorage/Emotes/Defs/All Me

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 110694817344709,
        Stun = "Slowed",
        StunAttribute = 1,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://137124741132218",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 17, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;