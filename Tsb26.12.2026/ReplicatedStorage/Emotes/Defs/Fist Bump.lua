-- ModuleScript: Fist Bump
-- Path: ReplicatedStorage/Emotes/Defs/Fist Bump

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        HideWeapon = true,
        Tag = "fistbupm",
        Animation = 15290322193,
        Looped = false,
        Stun = "Freeze",

        Startup = function(p8, p9, p10, p11) -- Line: 6, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            ogsfx({
                SoundId = "rbxassetid://3929467449",
                Volume = 0.5,
                PlaybackSpeed = 1.5,
                Parent = u2.PrimaryPart
            }):Play();
        end,

        Dual = {
            DoBoth = false,
            Dist = 4.8,

            Callback = function(p12, p13, p14, p15) -- Line: 18, Name: Callback
                -- upvalues: ogsfx (copy)
                local v16, v17 = ogsfx({
                    SoundId = "rbxassetid://15290318024",
                    Volume = 1.5,
                    CFrame = CFrame.new()
                });
                v17.Parent = p12.PrimaryPart;
                v17.WorldPosition = (p12.PrimaryPart.CFrame * CFrame.new(0, 0, -p15 / 2)).Position;
                v16:Play();
            end
        }
    };
end;