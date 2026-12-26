-- ModuleScript: Magic Carpet
-- Path: ReplicatedStorage/Emotes/Defs/Magic Carpet

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Looped = true,
        Animation = 17268716692,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://1837365487",
                Volume = 0.5,
                TimePosition = 0.5,
                ParentTorso = true,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.carpet:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local carpet = v11.carpet;
            carpet:SetAttribute("EmoteProperty", true);
            table.insert(p8, carpet);
            p10.md = carpet;
            carpet.Part0 = u2.PrimaryPart;
            carpet.Part1 = v11;
            carpet.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            p10.handle = v11;
        end
    };
end;