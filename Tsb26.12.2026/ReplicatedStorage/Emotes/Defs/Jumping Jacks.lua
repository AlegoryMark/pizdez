-- ModuleScript: Jumping Jacks
-- Path: ReplicatedStorage/Emotes/Defs/Jumping Jacks

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Animation = 16002745906,
        Looped = true,
        Stun = "Freeze",
        Infinite = true,
        Sounds = {},
        Keyframes = {
            clap = function(p8, p9, p10) -- Line: 10
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    SoundId = "rbxassetid://16002741222",
                    Volume = 1,
                    Parent = u2.Torso
                }):Play();
            end
        }
    };
end;