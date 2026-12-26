-- ModuleScript: Odd Apple
-- Path: ReplicatedStorage/Emotes/Defs/Odd Apple

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 137363237552306,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://80723452180580",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Apple:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Apple = v11.Apple;
            Apple:SetAttribute("EmoteProperty", true);
            table.insert(p8, Apple);
            cs:AddTag(Apple, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Apple.Part0 = u2.PrimaryPart;
            Apple.Part1 = v11;
            Apple.Parent = u2.PrimaryPart;
            v11.Parent = u2;
        end
    };
end;