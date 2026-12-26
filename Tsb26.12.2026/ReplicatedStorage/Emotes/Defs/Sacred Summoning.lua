-- ModuleScript: Sacred Summoning
-- Path: ReplicatedStorage/Emotes/Defs/Sacred Summoning

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Idle = 17862993552,
        Animation = 17862992081,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://17842803002",
                Volume = 1,
                Looped = false
            } },
        IdleSound = {
            SoundId = "rbxassetid://17842803226",
            Volume = 1,
            Looped = true
        },

        Startup = function(p8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;