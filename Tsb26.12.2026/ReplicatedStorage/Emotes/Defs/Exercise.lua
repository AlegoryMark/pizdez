-- ModuleScript: Exercise
-- Path: ReplicatedStorage/Emotes/Defs/Exercise

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 15017946867,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1843271056",
                Volume = 0.6,
                TimePosition = 3,
                Looped = true
            } },
        Keyframes = {
            clap = function() -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://9114760154",
                    Volume = 0.25,
                    Parent = u2.Head
                }):Play();
            end
        }
    };
end;