-- ModuleScript: March
-- Path: ReplicatedStorage/Emotes/Defs/March

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 15962443652,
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
                    SoundId = ({ "rbxassetid://15962454798", "rbxassetid://15962454626", "rbxassetid://15962454516" })[math.random(1, 3)],
                    Parent = p8.turn % 2 == 0 and u2["Left Leg"] or u2["Right Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
                game.ReplicatedStorage.Replication:FireAllClients({
                    Effect = "Ninja Sprint Step",
                    Emote = true,
                    Type = p8.turn % 2 == 0 and "Left" or "Right",
                    Char = u2,
                    Root = root
                });
            end
        }
    };
end;