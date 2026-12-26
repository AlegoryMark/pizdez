-- ModuleScript: Saunter
-- Path: ReplicatedStorage/Emotes/Defs/Saunter

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Infinite = true,
        Looped = true,
        Animation = 17086054994,
        Stun = "Slowed",
        StunAttribute = 1.5,
        Sounds = {},
        Keyframes = {
            clap = function(p8, p9, p10) -- Line: 9
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1.25,
                    Volume = 0.3,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            claploop = function(p11, p12, p13) -- Line: 19
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1.25,
                    Volume = 0.3,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Right Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;