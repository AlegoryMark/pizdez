-- ModuleScript: Wallet Check
-- Path: ReplicatedStorage/Emotes/Defs/Wallet Check

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 16592787958,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://16592761699",
                Volume = 2,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.wollet:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local v12 = v11.LeftHandle:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            v12.Cube.Part0 = v12;
            v12.Cube.Part1 = v11.Cube;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            m6d.Part0 = u2["Left Arm"];
            m6d.Part1 = v12;
            m6d.Name = "LeftHandle";
            v12.Parent = u2;
            v11.Parent = u2;
            m6d.Parent = u2["Left Arm"];
        end
    };
end;