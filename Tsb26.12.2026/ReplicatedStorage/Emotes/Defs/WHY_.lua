-- ModuleScript: WHY?
-- Path: ReplicatedStorage/Emotes/Defs/WHY_

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Fix = true,
        Animation = 15285521399,
        Looped = false,
        Stun = "Freeze",
        Sounds = {},

        Startup = function() -- Line: 9, Name: Startup
            -- upvalues: ogsfx (copy), u2 (copy)
            ogsfx({
                SoundId = "rbxassetid://15285526846",
                Volume = 0.65,
                Looped = false,
                Parent = u2["Right Arm"]
            }):Play();
            ogsfx({
                SoundId = "rbxassetid://1840489462",
                Volume = 0.4,
                TimePosition = 0.5,
                Looped = true,
                Parent = u2.Torso
            }):Resume();
        end,

        Keyframes = {
            freeze = function(p8, p9, p10) -- Line: 27
                p10:AdjustSpeed(0);
            end
        }
    };
end;