-- ModuleScript: Slick Back
-- Path: ReplicatedStorage/Emotes/Defs/Slick Back

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 16746808371,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://16746806682",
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