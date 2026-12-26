-- ModuleScript: Run
-- Path: ReplicatedStorage/Emotes/Defs/Run

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;

    return {
        Infinite = true,
        Animation = 18897700236,
        Looped = true,
        Stun = "Slowed",
        StunAttribute = 0.825,
        Keyframes = {
            clap = function(p8) -- Line: 6
                -- upvalues: ogsfx (copy), u2 (copy)
                if not p8.x then
                    p8.x = 1;
                end;

                ogsfx({
                    Volume = 0.3,
                    PlaybackSpeed = 1,
                    SoundId = ({ "rbxassetid://18844121515", "rbxassetid://18844121774", "rbxassetid://18844122004", "rbxassetid://18844122195" })[math.random(1, 4)],
                    Parent = p8.x % 2 == 0 and u2["Left Leg"] or u2["Right Leg"]
                }):Play();
                p8.x = p8.x + 1;
            end
        },
        Sounds = {},

        Startup = function(p9, p10, p11) -- Line: 24, Name: Startup
        end
    };
end;