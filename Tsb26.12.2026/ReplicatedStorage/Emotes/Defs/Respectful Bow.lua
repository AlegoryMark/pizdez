-- ModuleScript: Respectful Bow
-- Path: ReplicatedStorage/Emotes/Defs/Respectful Bow

-- Decompiled with Potassium's decompiler.

return function(p1, p2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Tag = "respbow",
        Animation = 16584194737,
        Looped = false,
        Stun = "Freeze",

        Startup = function() -- Line: 5, Name: Startup
        end,

        Keyframes = {},
        Dual = {
            DoBoth = false,
            Dist = 7,
            NoRotate = 1.45,

            Callback = function(p8, p9, p10, p11) -- Line: 17, Name: Callback
                -- upvalues: ogsfx (copy)
                local v12, v13 = ogsfx({
                    SoundId = "rbxassetid://16584014240",
                    Volume = 1,
                    CFrame = CFrame.new()
                });
                v13.Parent = p8.PrimaryPart;
                v13.WorldPosition = (p8.PrimaryPart.CFrame * CFrame.new(0, 0, -p11 / 2)).Position;
                v12:Play();
            end
        }
    };
end;