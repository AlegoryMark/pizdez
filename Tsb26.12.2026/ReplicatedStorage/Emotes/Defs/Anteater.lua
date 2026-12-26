-- ModuleScript: Anteater
-- Path: ReplicatedStorage/Emotes/Defs/Anteater

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 126729542613743,
        Looped = false,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://85846521324149",
                Volume = 0.6
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.TongueThree:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            v11.Name = "Tongue";
            local Tongue = v11.Tongue;
            Tongue:SetAttribute("EmoteProperty", true);
            table.insert(p8, Tongue);
            p10.md = Tongue;
            Tongue.Part0 = u2.Head;
            Tongue.Part1 = v11;
            Tongue.Parent = u2.Head;
            v11.Parent = u2;
        end
    };
end;