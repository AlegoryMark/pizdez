-- ModuleScript: Bow
-- Path: ReplicatedStorage/Emotes/Defs/Bow

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 13773998974,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://12332099688",
                PlaybackSpeed = 0.8,
                Volume = 1
            },
            [0.5] = {
                SoundId = "rbxassetid://12981991293",
                Volume = 0.5,
                PlaybackSpeed = 0.8
            }
        },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 19
                p10:AdjustSpeed(0);
            end
        }
    };
end;