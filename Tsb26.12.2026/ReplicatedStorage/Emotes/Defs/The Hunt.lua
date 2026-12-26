-- ModuleScript: The Hunt
-- Path: ReplicatedStorage/Emotes/Defs/The Hunt

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Animation = 16719053698,

        Startup = function(p8, p9, p10) -- Line: 5, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            ogsfx({
                SoundId = "rbxassetid://16749048896",
                Volume = 0.65,
                Parent = u2.PrimaryPart
            }):Play();
        end,

        Keyframes = {}
    };
end;