-- ModuleScript: Fine Drink
-- Path: ReplicatedStorage/Emotes/Defs/Fine Drink

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 92219871615475,
        Idle = 114499085231058,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.ArmChair:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v12.Part0 = u2.PrimaryPart;
            v12.Part1 = v11.ArmChair;
            v12.Parent = u2.PrimaryPart;
            v12.Name = "ArmChairz";
            v11.Parent = u2;
            local v13 = props.Glass:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            cs:AddTag(v13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v14 = v13:FindFirstChildOfClass("Motor6D");
            v14:SetAttribute("EmoteProperty", true);
            table.insert(p8, v14);
            cs:AddTag(v14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v14.Parent = u2.PrimaryPart;
            v14.Part0 = u2.PrimaryPart;
            v14.Part1 = v13.Wine;
            v13.Parent = u2;
        end
    };
end;