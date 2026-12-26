-- ModuleScript: Look!
-- Path: ReplicatedStorage/Emotes/Defs/Look!

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 17086291067,
        Looped = true,
        Stun = "Freeze",
        Sounds = {},
        Keyframes = {
            clap = function(p8) -- Line: 9
                -- upvalues: ogsfx (copy), maxdist (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://17086269758",
                    Volume = 0.85,
                    RollOffMaxDistance = maxdist,
                    Parent = u2.Head
                }):Play();
            end
        }
    };
end;