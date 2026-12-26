-- ModuleScript: Kitchen
-- Path: ReplicatedStorage/Emotes/Defs/Kitchen

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Idle = 18459220516,
        Animation = 18459215845,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://18459227961",
                Volume = 4.5
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end,

        IdleSound = {
            SoundId = "rbxassetid://18459227438",
            Volume = 0.5,
            Looped = true
        }
    };
end;