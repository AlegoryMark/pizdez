-- ModuleScript: Nuh uh
-- Path: ReplicatedStorage/Emotes/Defs/Nuh uh

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 16054192884,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://16054202674",
                Volume = 1,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;