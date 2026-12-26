-- ModuleScript: Phonk
-- Path: ReplicatedStorage/Emotes/Defs/Phonk

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Looped = true,
        Animation = 16526164064,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://14145620056",
                Volume = 0.85,
                Looped = true,
                TimePosition = 5,
                ParentTorso = true
            } },
        Keyframes = {
            clap = function(p8) -- Line: 16
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://2704706975",
                    Volume = p8.first and 0.65 or 1,
                    Parent = u2.Head
                }):Play();

                if not p8.first then
                    p8.first = true;
                end;
            end
        }
    };
end;