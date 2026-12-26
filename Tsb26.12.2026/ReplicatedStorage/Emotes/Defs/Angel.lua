-- ModuleScript: Angel
-- Path: ReplicatedStorage/Emotes/Defs/Angel

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        Animation = 136571320124330,
        Looped = true,
        Infinite = true,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.untitled:Clone();
            v11:SetAttribute("EmoteProperty", true);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            cs:AddTag(m6d, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            m6d.Part1 = v11["Cube.007"];
            m6d.Name = "Cube.007";
            m6d.Part0 = u2.Torso;
            m6d.Parent = u2.Torso;
            v11.Parent = u2;
        end,

        Keyframes = {
            clap = function() -- Line: 19
                -- upvalues: ogsfx (copy), u2 (copy)
                ogsfx({
                    Volume = 0.4,
                    PlaybackSpeed = 1.15,
                    SoundId = ({ "rbxassetid://137024005187459", "rbxassetid://76278400824030", "rbxassetid://94509235587766" })[math.random(1, 3)],
                    Parent = u2.Torso
                }):Play();
            end
        }
    };
end;