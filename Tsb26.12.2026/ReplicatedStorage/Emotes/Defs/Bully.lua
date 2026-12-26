-- ModuleScript: Bully
-- Path: ReplicatedStorage/Emotes/Defs/Bully

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 14014580605,
        Looped = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://1847174988",
                Volume = 0.6,
                TimePosition = 0.6,
                Looped = true
            } },
        Keyframes = {
            claploop = function() -- Line: 15
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://2704706975",
                    Volume = 1,
                    Parent = u2.Head
                }):Play();
            end
        }
    };
end;