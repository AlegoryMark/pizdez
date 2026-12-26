-- ModuleScript: Sure Hit
-- Path: ReplicatedStorage/Emotes/Defs/Sure Hit

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Animation = 140145728452253,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 10, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            local v11 = ogsfx({
                SoundId = "rbxassetid://133870782945226",
                Volume = 2,
                Parent = u2["Right Arm"]
            });
            v11:Play();
            table.insert(p8, v11);
        end
    };
end;