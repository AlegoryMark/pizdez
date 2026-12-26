-- ModuleScript: Can't See Me
-- Path: ReplicatedStorage/Emotes/Defs/Can't See Me

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        HideWeapon = true,
        Animation = 17862366649,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://17813330585",
                Volume = 1,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 16, Name: Startup
            -- upvalues: createHand (copy), u2 (copy)
            createHand("Left", p8, u2);
            createHand("Right", p8, u2);
        end
    };
end;