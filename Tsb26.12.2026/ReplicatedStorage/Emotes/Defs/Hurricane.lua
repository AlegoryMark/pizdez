-- ModuleScript: Hurricane
-- Path: ReplicatedStorage/Emotes/Defs/Hurricane

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Looped = true,
        Animation = 17097909230,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1837711983",
                Volume = 0.8,
                Looped = true
            } },
        Keyframes = {
            clap = function() -- Line: 14
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://17097894260",
                    Volume = 1.2,
                    Parent = u2.Torso
                }):Play();
            end
        }
    };
end;