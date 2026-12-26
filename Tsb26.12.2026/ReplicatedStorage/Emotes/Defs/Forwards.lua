-- ModuleScript: Forwards
-- Path: ReplicatedStorage/Emotes/Defs/Forwards

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        HideWeapon = true,
        Animation = 17862100862,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1839850227",
                Volume = 1,
                Looped = true
            } },
        Keyframes = {
            clap = function() -- Line: 14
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