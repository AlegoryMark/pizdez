-- ModuleScript: Pitchfork Protest!
-- Path: ReplicatedStorage/Emotes/Defs/Pitchfork Protest!

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 84608123283347,
        HideWeapon = true,
        Stun = "Slowed",
        Looped = true,
        Sounds = { {
                SoundId = "rbxassetid://72343803536395",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.pitchfork:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local pitchfork = v11.pitchfork;
            pitchfork:SetAttribute("EmoteProperty", true);
            table.insert(p8, pitchfork);
            cs:AddTag(pitchfork, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            pitchfork.Part0 = u2["Left Arm"];
            pitchfork.Part1 = v11;
            pitchfork.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end
    };
end;