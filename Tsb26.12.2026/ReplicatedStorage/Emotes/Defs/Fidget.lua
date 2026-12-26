-- ModuleScript: Fidget
-- Path: ReplicatedStorage/Emotes/Defs/Fidget

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Looped = true,
        HideWeapon = true,
        Animation = 16524848169,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://16524816499",
                Volume = 0.15,
                Looped = true,
                TimePosition = 0.033,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;