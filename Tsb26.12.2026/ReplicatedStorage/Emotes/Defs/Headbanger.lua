-- ModuleScript: Headbanger
-- Path: ReplicatedStorage/Emotes/Defs/Headbanger

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Animation = 18897492506,
        Looped = true,
        Stun = "Freeze",
        Sounds = {},
        Keyframes = {},

        Startup = function() -- Line: 13, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            ogsfx({
                SoundId = "rbxassetid://1836270048",
                Volume = 1,
                TimePosition = 0.25,
                Looped = true,
                Parent = u2.Head
            }):Resume();
        end
    };
end;