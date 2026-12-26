-- ModuleScript: Dribble
-- Path: ReplicatedStorage/Emotes/Defs/Dribble

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local maxdist = p1.maxdist;
    local props = p1.props;

    return {
        HideWeapon = true,
        Looped = true,
        Infinite = true,
        Animation = 17268369862,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 9, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.basklektball:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local basklektball = v11.basklektball;
            basklektball:SetAttribute("EmoteProperty", true);
            table.insert(p8, basklektball);
            p10.md = basklektball;
            basklektball.Part0 = u2.PrimaryPart;
            basklektball.Part1 = v11;
            basklektball.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            p10.handle = v11;
        end,

        Keyframes = {
            clap = function(p12, p13, p14) -- Line: 20
                -- upvalues: maxdist (copy)
                shared.sfx({
                    SoundId = "rbxassetid://14404844095",
                    Volume = 1,
                    PlaybackSpeed = Random.new():NextNumber(0.9, 1.1),
                    Parent = p12.handle,
                    RollOffMaxDistance = maxdist
                }):Play();
            end
        }
    };
end;