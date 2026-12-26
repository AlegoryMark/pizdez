-- ModuleScript: Vibin'
-- Path: ReplicatedStorage/Emotes/Defs/Vibin'

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Looped = true,
        Animation = 93316268189441,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://124934820850788",
                Volume = 0.6,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 17, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;