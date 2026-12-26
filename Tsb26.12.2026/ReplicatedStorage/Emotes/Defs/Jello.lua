-- ModuleScript: Jello
-- Path: ReplicatedStorage/Emotes/Defs/Jello

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 18459402335,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://18459375906",
                Volume = 1,
                Looped = false,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.catjello:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            m6d.Part0 = u2.HumanoidRootPart;
            m6d.Part1 = v11.main;
            m6d.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end
    };
end;