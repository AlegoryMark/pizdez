-- ModuleScript: Heart Hands
-- Path: ReplicatedStorage/Emotes/Defs/Heart Hands

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 18897634229,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://18844562542",
                Volume = 1.25,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;