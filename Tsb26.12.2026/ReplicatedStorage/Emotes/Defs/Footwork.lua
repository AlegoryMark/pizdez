-- ModuleScript: Footwork
-- Path: ReplicatedStorage/Emotes/Defs/Footwork

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Idle = 16599253604,
        Animation = 16599248351,
        Stun = "Slowed",
        StunAttribute = 2,
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://16599237654",
                Volume = 2,
                Looped = false,
                ParentTorso = true
            },
            [0.01] = {
                SoundId = "rbxassetid://1846142716",
                Volume = 0.9,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 20, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.hat:Clone();
            table.insert(p8, v11);
            v11:SetAttribute("EmoteProperty", true);
            v11.Name = "Handle";
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Handle = v11.Handle;
            table.insert(p8, Handle);
            Handle:SetAttribute("EmoteProperty", true);
            Handle.Part0 = u2["Left Arm"];
            Handle.Part1 = v11;
            Handle.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end
    };
end;