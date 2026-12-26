-- ModuleScript: Confused
-- Path: ReplicatedStorage/Emotes/Defs/Confused

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 13735938143,
        Stun = "Freeze",
        Looped = false,
        Sounds = { {
                SoundId = "rbxassetid://12332099688",
                Volume = 0.6,
                PlaybackSpeed = 0.9
            } },
        Keyframes = {
            look = function() -- Line: 14
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://5031986894",
                    Volume = 0.65,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            step = function() -- Line: 23
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.2,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            step2 = function() -- Line: 33
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.3,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            step3 = function() -- Line: 43
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.3,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Leg"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            cloth = function() -- Line: 54
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://12982203916",
                    Volume = 0.35,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            cloth2 = function() -- Line: 63
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://12981981352",
                    Volume = 0.35,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;