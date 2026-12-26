-- ModuleScript: Skewed
-- Path: ReplicatedStorage/Emotes/Defs/Skewed

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Looped = true,
        Animation = 14405440932,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1844765268",
                PlaybackSpeed = 1,
                Volume = 0.25,
                Looped = true
            } },
        Keyframes = {
            claploop = function(p8, p9, p10) -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.8,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        },

        Startup = function() -- Line: 26, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
            ogsfx({
                PlaybackSpeed = 1,
                Volume = 0.8,
                SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                Parent = u2["Left Leg"],
                RollOffMaxDistance = maxdist
            }):Play();
        end
    };
end;