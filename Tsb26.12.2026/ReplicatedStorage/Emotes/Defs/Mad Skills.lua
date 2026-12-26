-- ModuleScript: Mad Skills
-- Path: ReplicatedStorage/Emotes/Defs/Mad Skills

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local ogsfx = p1.ogsfx;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 18897639790,
        Looped = true,
        Stun = "Freeze",
        Keyframes = {},
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), ogsfx (copy)
            local v11 = props.boombox:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            p10.md = m6d;
            m6d.Part0 = u2.PrimaryPart;
            m6d.Part1 = v11;
            m6d.Parent = u2.PrimaryPart;
            m6d.Name = "Motor6D";
            v11.Name = "Part";
            v11.Parent = u2.PrimaryPart;
            ogsfx({
                SoundId = "rbxassetid://1846329169",
                Volume = 1,
                Looped = true,
                Parent = v11
            }):Play();
        end
    };
end;