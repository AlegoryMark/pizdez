-- ModuleScript: Heartful Salute
-- Path: ReplicatedStorage/Emotes/Defs/Heartful Salute

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    return {
        HideWeapon = true,
        Animation = 17097486020,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17097492489",
                Volume = 1,
                TimePosition = 0.1,
                Looped = false
            } },
        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 14
                p10:AdjustSpeed(0);
            end
        }
    };
end;