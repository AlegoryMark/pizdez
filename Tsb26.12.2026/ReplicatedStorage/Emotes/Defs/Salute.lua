-- ModuleScript: Salute
-- Path: ReplicatedStorage/Emotes/Defs/Salute

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 15674141176,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://15674156835",
                Volume = 0.65
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 12
                p10:AdjustSpeed(0);
            end
        }
    };
end;