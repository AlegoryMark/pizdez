-- ModuleScript: Nekorei dance
-- Path: ReplicatedStorage/Emotes/Defs/Nekorei dance

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        Animation = 93123946488819,
        Looped = true,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://95877830629893",
                ParentTorso = true,
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9) -- Line: 11, Name: Startup
            p9:AdjustSpeed(0.9777833333333333);
        end
    };
end;