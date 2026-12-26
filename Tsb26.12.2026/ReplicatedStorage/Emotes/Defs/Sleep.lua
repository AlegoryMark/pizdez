-- ModuleScript: Sleep
-- Path: ReplicatedStorage/Emotes/Defs/Sleep

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        HideWeapon = true,
        FixRotation = true,
        Idle = 17108973561,
        Animation = 17108971736,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17108967672",
                Volume = 1
            } },
        End = { 17108974875, 2.533, {
                SoundId = "rbxassetid://17108967908",
                Volume = 1
            } },
        IdleSound = {
            SoundId = "rbxassetid://9114663740",
            Volume = 0.25,
            Looped = true
        }
    };
end;