-- ModuleScript: Facepalm
-- Path: ReplicatedStorage/Emotes/Defs/Facepalm

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Animation = 14056367009,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://10456925537",
                Volume = 0.25
            } },
        Keyframes = {
            facepalm = function() -- Line: 13
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://511340819",
                    TimePosition = 0.1,
                    Volume = 1.5,
                    Parent = u2.Head
                }):Resume();
                task.delay(1, function() -- Line: 21
                    -- upvalues: ogsfx (ref), u2 (ref)
                    ogsfx({
                        SoundId = "rbxassetid://3848835272",
                        Volume = 0.4,
                        PlaybackSpeed = 1.25,
                        Parent = u2.Head
                    }):Play();
                end);
            end,

            sway = function() -- Line: 31
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://3929467229",
                    PlaybackSpeed = 1.5,
                    Volume = 0.5,
                    Parent = u2.Head
                }):Play();
            end
        }
    };
end;