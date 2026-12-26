-- ModuleScript: Those Who Know
-- Path: ReplicatedStorage/Emotes/Defs/Those Who Know

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        FixRotation = true,
        Animation = 78259177692699,
        Idle = 120789866363939,
        Looped = false,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://106095843660280",
                Volume = 1,
                Looped = false
            },
            [0.35] = {
                SoundId = "rbxassetid://129084829698643",
                Volume = 0.75,
                Looped = true
            }
        },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 19
                p10:AdjustSpeed(0);
            end
        }
    };
end;