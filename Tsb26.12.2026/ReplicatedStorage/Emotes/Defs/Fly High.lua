-- ModuleScript: Fly High
-- Path: ReplicatedStorage/Emotes/Defs/Fly High

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Animation = 80293430011221,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 10, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            ogsfx({
                SoundId = "rbxassetid://78462595468736",
                Volume = 2,
                Parent = u2.Torso
            }):Play();
            local v11 = ogsfx({
                SoundId = "rbxassetid://93204259658665",
                Volume = 2,
                CFrame = u2.PrimaryPart.CFrame * CFrame.new(-0.591, 1, 8.396)
            });
            v11:Play();
            table.insert(p8, v11);
        end
    };
end;