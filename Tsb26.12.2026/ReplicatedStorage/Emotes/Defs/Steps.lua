-- ModuleScript: Steps
-- Path: ReplicatedStorage/Emotes/Defs/Steps

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Looped = true,
        Animation = 14351868272,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://9045623796",
                PlaybackSpeed = 1,
                Volume = 0.35,
                Looped = true
            } },
        Keyframes = {
            claploop = function(p8, p9, p10) -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                if not p8.turn then
                    p8.turn = 1;
                end;

                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.25,
                    SoundId = p8.turn % 2 == 0 and "rbxassetid://14351823273" or "rbxassetid://14351823038",
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
                p8.turn = p8.turn + 1;
            end
        }
    };
end;