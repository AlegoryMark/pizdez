-- ModuleScript: Relax
-- Path: ReplicatedStorage/Emotes/Defs/Relax

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        Animation = 13736196609,
        Stun = "Freeze",
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 6
                p10:AdjustSpeed(0);
            end,

            start = function() -- Line: 10
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://12332099688",
                    Volume = 1,
                    Parent = u2.PrimaryPart
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://13631231525",
                    PlaybackSpeed = 1.25,
                    Volume = 0.9,
                    Parent = u2.PrimaryPart
                }):Play();
                task.delay(0.4, function() -- Line: 24
                    -- upvalues: ogsfx (ref), u2 (ref), maxdist (ref)
                    ogsfx({
                        SoundId = "rbxassetid://12332220659",
                        Volume = 0.95,
                        PlaybackSpeed = 1.85,
                        Parent = u2.PrimaryPart,
                        RollOffMaxDistance = maxdist
                    }):Play();
                    ogsfx({
                        SoundId = "rbxassetid://4953436541",
                        Volume = 1.15,
                        PlaybackSpeed = 1.85,
                        Parent = u2.PrimaryPart,
                        RollOffMaxDistance = maxdist
                    }):Play();
                end);
            end,

            step = function() -- Line: 43
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    PlaybackSpeed = 1,
                    Volume = 0.5,
                    SoundId = "rbxassetid://" .. ({ 7455224144, 7455246815, 7455224490 })[math.random(1, 3)],
                    Parent = u2["Left Arm"],
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;