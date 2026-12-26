-- ModuleScript: Clean Fight
-- Path: ReplicatedStorage/Emotes/Defs/Clean Fight

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 133121061492478,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://139711598002213",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 16, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;