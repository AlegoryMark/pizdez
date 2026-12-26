-- ModuleScript: Horn
-- Path: ReplicatedStorage/Emotes/Defs/Horn

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 18897636555,
        Stun = "Slowed",
        StunAttribute = 1.5,
        Keyframes = {},
        Sounds = { {
                SoundId = "rbxassetid://18844027402",
                ParentTorso = true,
                Volume = 1.85
            } },

        Startup = function(p8, p9, p10) -- Line: 17, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.horn:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local horn = v11.horn;
            horn:SetAttribute("EmoteProperty", true);
            table.insert(p8, horn);
            p10.md = horn;
            horn.Part0 = u2["Right Arm"];
            horn.Part1 = v11;
            horn.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;