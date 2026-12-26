-- ModuleScript: Relaxed
-- Path: ReplicatedStorage/Emotes/Defs/Relaxed

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 15684849948,
        Stun = "Slowed",
        StunAttribute = 1.5,
        Sounds = { {
                SoundId = "rbxassetid://15684856602",
                Volume = 1.25
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 12
                p10:AdjustSpeed(0);
            end
        }
    };
end;