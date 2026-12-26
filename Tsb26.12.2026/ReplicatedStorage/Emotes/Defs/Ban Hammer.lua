-- ModuleScript: Ban Hammer
-- Path: ReplicatedStorage/Emotes/Defs/Ban Hammer

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 71063727733290,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://120472586857703",
                ParentTorso = true,
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.BanHammer:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v13 = u2["Right Arm"];
            v12.Part0 = v13;
            v12.Part1 = v11;
            v12.Parent = v13;
            v11.Parent = u2["Right Arm"];
            v12.Parent = u2["Right Arm"];
            v11.Name = "Handle";
        end
    };
end;