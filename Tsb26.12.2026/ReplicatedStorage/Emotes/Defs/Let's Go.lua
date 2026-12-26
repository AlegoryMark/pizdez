-- ModuleScript: Let's Go
-- Path: ReplicatedStorage/Emotes/Defs/Let's Go

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 18450770138,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://9045588592",
                Volume = 0.75,
                Looped = true
            } },
        Keyframes = {
            clap = function() -- Line: 14
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://2704706975",
                    Volume = 1,
                    Parent = u2.Head
                }):Play();
            end
        }
    };
end;