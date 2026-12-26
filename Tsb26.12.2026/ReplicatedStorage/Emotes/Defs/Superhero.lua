-- ModuleScript: Superhero
-- Path: ReplicatedStorage/Emotes/Defs/Superhero

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        HideWeapon = true,
        Idle = 17109012516,
        Animation = 17109009771,
        Looped = false,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://9042798921",
                TimePosition = 1,
                Volume = 1
            },
            [0.01] = {
                SoundId = "rbxassetid://17109047369",
                Volume = 1
            }
        },
        End = { 17109013631, 0.933, {
                SoundId = "rbxassetid://17109047546",
                Volume = 1
            } },
        IdleSound = {
            SoundId = "rbxassetid://9114663740",
            Volume = 0.25,
            Looped = true
        }
    };
end;