-- ModuleScript: Kneel
-- Path: ReplicatedStorage/Emotes/Defs/Kneel

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 13721154327,
        Stun = "Freeze",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://12332099688",
                Volume = 1
            },
            [0.25] = {
                SoundId = "rbxassetid://12332220659",
                Volume = 0.5,
                PlaybackSpeed = 2
            },
            [0.26] = {
                SoundId = "rbxassetid://13631231525",
                PlaybackSpeed = 1.25,
                Volume = 0.9
            }
        },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 24
                p10:AdjustSpeed(0);
            end
        }
    };
end;