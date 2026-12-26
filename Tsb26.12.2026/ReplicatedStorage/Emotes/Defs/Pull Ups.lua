-- ModuleScript: Pull Ups
-- Path: ReplicatedStorage/Emotes/Defs/Pull Ups

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local props = p1.props;

    return {
        Infinite = true,
        Animation = 75393073390365,
        Looped = true,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.bar:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local bar = v11.bar;
            bar:SetAttribute("EmoteProperty", true);
            table.insert(p8, bar);
            p10.md = bar;
            bar.Part0 = u2.PrimaryPart;
            bar.Part1 = v11;
            bar.Parent = u2.PrimaryPart;
            v11.Parent = u2;
        end,

        Keyframes = {
            clap = function(p12, p13, p14) -- Line: 19
                -- upvalues: u2 (copy), maxdist (copy)
                shared.sfx({
                    SoundId = "rbxassetid://77085840183045",
                    Volume = 0.2,
                    Parent = u2.Torso,
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;