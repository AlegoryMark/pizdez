-- ModuleScript: Found You
-- Path: ReplicatedStorage/Emotes/Defs/Found You

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;

    return {
        HideWeapon = true,
        Idle = 124365816989281,
        Animation = 136211118072154,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://111853897255351",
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