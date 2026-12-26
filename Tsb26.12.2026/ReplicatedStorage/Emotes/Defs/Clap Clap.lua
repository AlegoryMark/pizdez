-- ModuleScript: Clap Clap
-- Path: ReplicatedStorage/Emotes/Defs/Clap Clap

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;

    return {
        HideWeapon = true,
        Infinite = true,
        Tag = "ptycake",
        Animation = 16038562573,
        Looped = true,
        Stun = "Freeze",
        Keyframes = {
            clap = function(p8, p9, p10) -- Line: 6
                -- upvalues: u2 (copy), maxdist (copy)
                if not p8.speed then
                    p8.speed = 1;
                end;

                p10:AdjustSpeed((math.clamp(p8.speed, 1, 10)));
                p8.speed = p8.speed + 0.025;

                if tick() - (p8.lastclap or 0) < 0.12 then
                    return;
                end;

                p8.lastclap = tick();
                shared.sfx({
                    SoundId = "rbxassetid://9099667351",
                    Volume = 0.2,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            claploop = function(p11) -- Line: 27
                -- upvalues: u2 (copy), maxdist (copy)
                if tick() - (p11.lastloop or 0) < 0.12 then
                    return;
                end;

                p11.lastloop = tick();
                shared.sfx({
                    SoundId = "rbxassetid://16038515606",
                    Volume = 0.2,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end,

            snap = function(p12) -- Line: 41
                -- upvalues: u2 (copy), maxdist (copy)
                if tick() - (p12.lastsnap or 0) < 0.12 then
                    return;
                end;

                p12.lastsnap = tick();
                shared.sfx({
                    SoundId = "rbxassetid://9099667351",
                    Volume = 0.2,
                    Parent = u2.PrimaryPart,
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        },

        Startup = function() -- Line: 56, Name: Startup
        end,

        Dual = {
            DoBoth = false,
            Dist = 3.5,

            Callback = function(p13, p14, p15, p16) -- Line: 63, Name: Callback
            end
        }
    };
end;