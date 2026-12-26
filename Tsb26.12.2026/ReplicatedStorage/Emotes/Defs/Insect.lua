-- ModuleScript: Insect
-- Path: ReplicatedStorage/Emotes/Defs/Insect

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        Animation = 139229122563753,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://95402001280762",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 18, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Right", p8, u2);
        end
    };
end;