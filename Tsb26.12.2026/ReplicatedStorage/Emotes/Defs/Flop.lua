-- ModuleScript: Flop
-- Path: ReplicatedStorage/Emotes/Defs/Flop

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        FixRotation = true,
        Animation = 16522110024,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://16522115283",
                Volume = 1.25,
                ParentTorso = true
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 13
                p10:AdjustSpeed(0);
            end
        }
    };
end;