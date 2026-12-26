-- ModuleScript: Void
-- Path: ReplicatedStorage/Emotes/Defs/Void

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Idle = 18459183268,
        Animation = 18459178353,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://18459160241",
                Volume = 4.5
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Right", p8, u2);
        end,

        IdleSound = {
            SoundId = "rbxassetid://18459159579",
            Volume = 0.5,
            Looped = true
        }
    };
end;