-- ModuleScript: Angry Riff
-- Path: ReplicatedStorage/Emotes/Defs/Angry Riff

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Looped = true,
        Animation = 17268926242,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://1836019934",
                Volume = 1,
                ParentTorso = true,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Guitar2:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Guitar = v11.Guitar;
            Guitar:SetAttribute("EmoteProperty", true);
            table.insert(p8, Guitar);
            p10.md = Guitar;
            Guitar.Part0 = u2["Right Arm"];
            Guitar.Part1 = v11;
            v11.Name = "Guitar";
            Guitar.Parent = u2["Right Arm"];
            v11.Parent = u2;
            p10.handle = v11;
        end
    };
end;