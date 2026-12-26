-- ModuleScript: Kitty Cat
-- Path: ReplicatedStorage/Emotes/Defs/Kitty Cat

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Infinite = true,
        Animation = 15099900787,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15099918372",
                Volume = 0.35,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Maxwell:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            m6d.Part0 = u2["Left Arm"];
            m6d.Part1 = v11.maxwell;
            m6d.Name = "maxwell";
            m6d.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end,

        Keyframes = {
            clap = function() -- Line: 25, Name: clap
                -- upvalues: ogsfx (copy), u2 (copy)
                if math.random(1, 3) == 1 then
                    ogsfx({
                        Volume = 0.4,
                        SoundId = ({ "rbxassetid://15099947619", "rbxassetid://15099947876", "rbxassetid://15099948214" })[math.random(1, 3)],
                        Parent = u2.PrimaryPart
                    }):Play();
                end;
            end
        }
    };
end;