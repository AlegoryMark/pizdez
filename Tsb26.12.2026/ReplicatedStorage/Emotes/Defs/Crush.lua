-- ModuleScript: Crush
-- Path: ReplicatedStorage/Emotes/Defs/Crush

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 13716964686,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            start = function() -- Line: 6
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://12981991293",
                    Volume = 0.3,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            point = function() -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://13631231525",
                    Volume = 0.9,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            cloth2 = function() -- Line: 24
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://12982203916",
                    Volume = 0.3,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                task.delay(0.5, function() -- Line: 32
                    -- upvalues: ogsfx (ref), u2 (ref), maxdist (ref)
                    ogsfx({
                        SoundId = "rbxassetid://13716998561",
                        Volume = 2,
                        Parent = u2.PrimaryPart,
                        RollOffMaxDistance = maxdist
                    }):Play();
                end);
            end,

            distort = function() -- Line: 42
            end,

            snap = function() -- Line: 46
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://9125818080",
                    Volume = 0.9,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://9113542363",
                    Volume = 0.8,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://13717046717",
                    Volume = 1,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            step = function() -- Line: 69
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.2,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;