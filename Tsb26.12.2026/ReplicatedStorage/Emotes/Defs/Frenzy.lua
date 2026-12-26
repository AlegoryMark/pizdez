-- ModuleScript: Frenzy
-- Path: ReplicatedStorage/Emotes/Defs/Frenzy

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Looped = true,
        Animation = 17097370518,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1847412527",
                Volume = 0.75,
                Looped = true,
                TimePosition = 2
            } },
        Keyframes = {
            clap = function() -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://2704706975",
                    Volume = 0.5,
                    Parent = u2.Head
                }):Play();
            end
        }
    };
end;