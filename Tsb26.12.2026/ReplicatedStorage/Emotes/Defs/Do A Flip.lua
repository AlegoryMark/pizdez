-- ModuleScript: Do A Flip
-- Path: ReplicatedStorage/Emotes/Defs/Do A Flip

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Fix = true,
        FixRotation = true,
        Animation = 17292855624,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17292863583",
                Volume = 1,
                TimePosition = 0.15,
                ParentTorso = true
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 14
                p10:AdjustSpeed(0);
            end
        }
    };
end;