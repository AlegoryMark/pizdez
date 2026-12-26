-- ModuleScript: Brooming
-- Path: ReplicatedStorage/Emotes/Defs/Brooming

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;

    return {
        HideWeapon = true,
        Infinite = true,
        Animation = 15297647499,
        Looped = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://15297645043",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: script (copy), u2 (copy)
            local v11 = script.Broom:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            v11.Name = "Part";
            m6d.Part0 = u2["Left Arm"];
            m6d.Part1 = v11;
            m6d.Name = "Part";
            m6d.Parent = u2["Left Arm"];
            v11.Parent = u2;
        end
    };
end;