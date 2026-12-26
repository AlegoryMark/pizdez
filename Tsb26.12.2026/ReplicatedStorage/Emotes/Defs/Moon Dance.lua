-- ModuleScript: Moon Dance
-- Path: ReplicatedStorage/Emotes/Defs/Moon Dance

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 86991820101391,
        Looped = true,
        Stun = "Slowed",
        Fix = true,
        Sounds = { {
                SoundId = "rbxassetid://1836261338",
                Volume = 0.85,
                TimePosition = 0,
                ParentTorso = true,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.FedoraProp:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            m6d.Parent = u2.Head;
            m6d.Part0 = u2.Head;
            m6d.Part1 = v11.FedoraHolder;
            m6d.Name = "FedoraHolder";
            v11.Parent = u2;
        end
    };
end;