-- ModuleScript: Clear My Head
-- Path: ReplicatedStorage/Emotes/Defs/Clear My Head

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Animation = 18897628831,
        Looped = false,
        Stun = "Freeze",
        Sounds = {},
        Keyframes = {},

        Startup = function() -- Line: 12, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            ogsfx({
                SoundId = "rbxassetid://18827980294",
                Volume = 1,
                TimePosition = 0.1,
                Parent = u2.Head
            }):Resume();
        end
    };
end;