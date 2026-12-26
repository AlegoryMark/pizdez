-- ModuleScript: Eye Pop
-- Path: ReplicatedStorage/Emotes/Defs/Eye Pop

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Fix = true,
        Animation = 17097409396,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://17097414525",
                Volume = 1,
                ParentTorso = true,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Leye1:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            m6d.Part0 = u2.Head;
            m6d.Part1 = v11;
            m6d.Name = "Leye1";
            m6d.Parent = u2.Head;
            v11.Parent = u2;
            local v12 = props.Reye1:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            p10.Handle = v12;
            local m6d2 = v12.m6d;
            m6d2:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d2);
            p10.md = m6d2;
            m6d2.Part0 = u2.Head;
            m6d2.Part1 = v12;
            m6d2.Name = "Reye1";
            m6d2.Parent = u2.Head;
            v12.Parent = u2;
        end
    };
end;