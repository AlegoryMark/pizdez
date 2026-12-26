-- ModuleScript: I love TSB
-- Path: ReplicatedStorage/Emotes/Defs/I love TSB

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 18450373829,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://18450377533",
                Volume = 1.25
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;