-- ModuleScript: Bring It
-- Path: ReplicatedStorage/Emotes/Defs/Bring It

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Animation = 13801083337,
        Looped = false,
        Stun = "Freeze",
        Keyframes = {
            start = function() -- Line: 6
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://12981991293",
                    PlaybackSpeed = 1,
                    Volume = 0.4,
                    Parent = u2.PrimaryPart
                }):Play();
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 0.45,
                    PlaybackSpeed = 1,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            one = function() -- Line: 22
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://9117373365",
                    Volume = 0.75,
                    PlaybackSpeed = 1.45,
                    Parent = u2.PrimaryPart
                }):Play();
            end,

            two = function() -- Line: 31
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://12332220659",
                    Volume = 1.35,
                    PlaybackSpeed = 1.9,
                    Parent = u2.PrimaryPart
                }):Play();
            end
        }
    };
end;