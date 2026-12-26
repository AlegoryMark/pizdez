-- ModuleScript: T
-- Path: ReplicatedStorage/Emotes/Defs/T

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 15503004900,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15503011741",
                Volume = 0.4,
                TimePosition = 0,
                Looped = false
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 14
                p10:AdjustSpeed(0);
            end
        }
    };
end;