-- ModuleScript: Giant
-- Path: ReplicatedStorage/Emotes/Defs/Giant

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Looped = true,
        Animation = 16526624122,
        Stun = "Slowed",
        Sounds = {},
        Keyframes = {
            clap = function(p8) -- Line: 9
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://16526736324",
                    Volume = 0.8,
                    Parent = u2.Torso
                }):Play();
            end
        }
    };
end;