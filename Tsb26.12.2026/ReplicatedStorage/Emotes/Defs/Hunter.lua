-- ModuleScript: Hunter
-- Path: ReplicatedStorage/Emotes/Defs/Hunter

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 15962326593,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 2,
        Keyframes = {
            clap = function(p8) -- Line: 6
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                if not p8.turn then
                    p8.turn = 0;
                end;

                p8.turn = p8.turn + 1;
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.5,
                    SoundId = ({ "rbxassetid://15962163599", "rbxassetid://15962163752", "rbxassetid://15962163891", "rbxassetid://15962164060" })[math.random(1, 4)],
                    Parent = p8.turn % 2 == 0 and u2["Left Leg"] or u2["Right Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;