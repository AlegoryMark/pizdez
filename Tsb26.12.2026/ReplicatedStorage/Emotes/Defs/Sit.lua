-- ModuleScript: Sit
-- Path: ReplicatedStorage/Emotes/Defs/Sit

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        FixRotation = true,
        Animation = 15090101157,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15090067278",
                Volume = 0.65,
                TimePosition = 0.125,
                Looped = false
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 14
                p10:AdjustSpeed(0);
            end
        }
    };
end;