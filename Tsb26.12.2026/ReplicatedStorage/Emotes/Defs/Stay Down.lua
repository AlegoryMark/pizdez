-- ModuleScript: Stay Down
-- Path: ReplicatedStorage/Emotes/Defs/Stay Down

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Animation = 15290114868,
        Looped = false,
        Stun = "Freeze",
        Sounds = {},

        Startup = function() -- Line: 9, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            ogsfx({
                SoundId = "rbxassetid://15290124285",
                Volume = 0.7,
                Looped = false,
                Parent = u2["Right Arm"]
            }):Play();
        end
    };
end;