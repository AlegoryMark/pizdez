-- ModuleScript: Tear To My Eye
-- Path: ReplicatedStorage/Emotes/Defs/Tear To My Eye

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 134468557091532,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://82594146296970",
                Volume = 0.65,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
        end
    };
end;