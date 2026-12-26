-- ModuleScript: Not Human
-- Path: ReplicatedStorage/Emotes/Defs/Not Human

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 102201408849991,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://93844955761839",
                Volume = 1.25,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;