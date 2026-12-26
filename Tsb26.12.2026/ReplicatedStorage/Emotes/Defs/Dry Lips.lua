-- ModuleScript: Dry Lips
-- Path: ReplicatedStorage/Emotes/Defs/Dry Lips

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 104081288316829,
        StunAttribute = 1.5,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://9120086770",
                Volume = 0.25
            }, {
                SoundId = "rbxassetid://9120087000",
                Volume = 0.25
            } },

        Startup = function(p8, p9, p10) -- Line: 17, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.tang:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Part = v11.Part;
            Part:SetAttribute("EmoteProperty", true);
            table.insert(p8, Part);
            p10.md = Part;
            v11.Name = "Part";
            Part.Part0 = u2.Head;
            Part.Part1 = v11;
            Part.Parent = u2.Head;
            v11.Parent = u2;
        end
    };
end;