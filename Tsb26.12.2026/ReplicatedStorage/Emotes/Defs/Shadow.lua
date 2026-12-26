-- ModuleScript: Shadow
-- Path: ReplicatedStorage/Emotes/Defs/Shadow

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Idle = 18897705219,
        Animation = 18897703230,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://18835841306",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;