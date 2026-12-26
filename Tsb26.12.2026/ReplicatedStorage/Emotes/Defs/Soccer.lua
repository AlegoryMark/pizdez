-- ModuleScript: Soccer
-- Path: ReplicatedStorage/Emotes/Defs/Soccer

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local maxdist = p1.maxdist;
    local props = p1.props;

    return {
        Animation = 16592100518,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1845023041",
                Volume = 0.5,
                Looped = true,
                TimePosition = 0.5
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy), maxdist (copy)
            local v11 = props.soccer:Clone();
            v11:SetAttribute("EmoteProperty", true);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Ball = v11.Handle.Ball;
            Ball:SetAttribute("EmoteProperty", true);
            cs:AddTag(Ball, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Ball.Part0 = v11.Handle;
            Ball.Part1 = v11.Ball;
            Ball.Name = "Ball";
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            cs:AddTag(m6d, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            m6d.Part0 = u2.Torso;
            m6d.Part1 = v11.Handle;
            m6d.Name = "Handle";
            m6d.Parent = u2.Torso;
            v11.Parent = u2;
            shared.sfx({
                SoundId = "rbxassetid://16592084595",
                Volume = 1,
                Looped = true,
                Parent = v11.Ball,
                RollOffMaxDistance = maxdist
            }):Play();
        end
    };
end;