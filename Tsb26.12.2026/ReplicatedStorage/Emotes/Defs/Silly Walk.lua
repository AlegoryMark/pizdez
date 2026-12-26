-- ModuleScript: Silly Walk
-- Path: ReplicatedStorage/Emotes/Defs/Silly Walk

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Looped = true,
        Animation = 16585974532,
        Stun = "Slowed",
        StunAttribute = 2,
        Sounds = {},
        Keyframes = {
            clap = function(p8, p9, p10) -- Line: 9
                -- upvalues: ogsfx (copy), u2 (copy)
                if not p8.num or p8.num > 2 then
                    p8.num = 1;
                end;

                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.11,
                    SoundId = "rbxassetid://" .. ({ 16584838006, 16584838984 })[p8.num],
                    Parent = u2["Left Leg"]
                }):Play();
                p8.num = p8.num + 1;
            end
        }
    };
end;