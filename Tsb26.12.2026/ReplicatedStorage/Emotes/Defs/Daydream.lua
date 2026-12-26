-- ModuleScript: Daydream
-- Path: ReplicatedStorage/Emotes/Defs/Daydream

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        HideWeapon = true,
        Animation = 18897563773,
        Looped = true,
        Stun = "Freeze",
        Sounds = {},
        Keyframes = {},

        Startup = function() -- Line: 13, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            ogsfx({
                SoundId = "rbxassetid://1842247841",
                Volume = 1,
                TimePosition = 5,
                Parent = u2.Head
            }):Resume();
        end
    };
end;