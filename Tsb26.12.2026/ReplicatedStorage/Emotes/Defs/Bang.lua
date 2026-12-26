-- ModuleScript: Bang
-- Path: ReplicatedStorage/Emotes/Defs/Bang

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        HideWeapon = true,
        Animation = 16746824621,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://16746816646",
                Volume = 1.5,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Right", p8, u2);
            createHand("Left", p8, u2);
        end
    };
end;