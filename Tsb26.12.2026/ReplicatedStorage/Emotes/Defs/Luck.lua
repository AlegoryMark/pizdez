-- ModuleScript: Luck
-- Path: ReplicatedStorage/Emotes/Defs/Luck

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Idle = 18897669629,
        Animation = 18897667042,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://18843324948",
                Volume = 1.5
            },
            [0.5] = {
                SoundId = "rbxassetid://18843324678",
                Volume = 0.95,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 18, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;