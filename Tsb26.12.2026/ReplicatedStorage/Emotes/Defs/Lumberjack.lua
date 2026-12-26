-- ModuleScript: Lumberjack
-- Path: ReplicatedStorage/Emotes/Defs/Lumberjack

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 94964377173355,
        HideWeapon = true,
        Looped = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://101458069909807",
                Volume = 2,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props["Meshes/axe"]:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v12.Part0 = u2["Right Arm"];
            v12.Part1 = v11;
            v12.Parent = u2["Right Arm"];
            v11.Parent = u2;
            local v13 = props["Wood Log"]:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v13.Parent = u2;
            local Weld = Instance.new("Weld");
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v13;
            Weld.Parent = v13;
            Weld.C0 = CFrame.new(0, 1, -5) * CFrame.Angles(1.5707963267948966, 0, 0);
        end
    };
end;