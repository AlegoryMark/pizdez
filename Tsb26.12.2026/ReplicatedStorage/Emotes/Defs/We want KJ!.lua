-- ModuleScript: We want KJ!
-- Path: ReplicatedStorage/Emotes/Defs/We want KJ!

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 131920426725963,
        HideWeapon = true,
        Stun = "Slowed",
        Looped = true,
        Sounds = { {
                SoundId = "rbxassetid://103072512876625",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.signkj:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local sign = v11.sign;
            sign:SetAttribute("EmoteProperty", true);
            table.insert(p8, sign);
            cs:AddTag(sign, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v11.Name = "sign";
            sign.Part0 = u2["Right Arm"];
            sign.Part1 = v11;
            sign.Parent = u2["Right Arm"];
            v11.Parent = u2;
        end
    };
end;