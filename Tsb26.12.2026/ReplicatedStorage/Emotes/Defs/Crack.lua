-- ModuleScript: Crack
-- Path: ReplicatedStorage/Emotes/Defs/Crack

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Animation = 14056370647,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://12332220659",
                Volume = 0.375,
                PlaybackSpeed = 1.5
            } },
        Keyframes = {
            crack1 = function() -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://9113541085",
                    Volume = 0.75,
                    Parent = u2.Head
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 0.375,
                    PlaybackSpeed = 2,
                    Parent = u2.Head
                }):Play();
            end,

            crack2 = function() -- Line: 30
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://9113538220",
                    Volume = 0.75,
                    Parent = u2.Head
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://12981991293",
                    PlaybackSpeed = 1.5,
                    Volume = 0.375,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            crack3 = function() -- Line: 46
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://6930015332",
                    Volume = 0.75,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            crack4 = function(p8, p9, p10) -- Line: 54
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://9113538216",
                    Volume = 0.75,
                    Parent = u2.PrimaryPart
                }):Play();
                p10:AdjustSpeed(1.5);
                ogsfx({
                    SoundId = "rbxassetid://12981991293",
                    PlaybackSpeed = 1.25,
                    Volume = 0.375,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            fist = function() -- Line: 71
                -- upvalues: ogsfx (copy), u2 (copy), maxdist (copy)
                ogsfx({
                    SoundId = "rbxassetid://7543903290",
                    Volume = 0.9,
                    Parent = u2.PrimaryPart
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://296072089",
                    Volume = 0.9,
                    Parent = u2.PrimaryPart
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://8595975458",
                    Volume = 0.9,
                    Parent = u2.PrimaryPart
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 0.5,
                    PlaybackSpeed = 1.5,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            fist2 = function() -- Line: 99
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://7515452875",
                    Volume = 0.75,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;