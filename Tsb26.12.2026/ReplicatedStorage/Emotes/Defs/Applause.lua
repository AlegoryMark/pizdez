-- ModuleScript: Applause
-- Path: ReplicatedStorage/Emotes/Defs/Applause

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 14056379526,
        Looped = true,
        Stun = "Slowed",
        Keyframes = {
            claploop = function() -- Line: 6
                -- upvalues: ogsfx (copy), u2 (copy)
                local v8 = ogsfx({
                    SoundId = "rbxassetid://1840084272",
                    PlaybackSpeed = 1,
                    Volume = 0.5,
                    Parent = u2.PrimaryPart
                });
                v8:Play();
                game:service("TweenService"):Create(v8, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Volume = 0
                }):Play();
            end
        }
    };
end;