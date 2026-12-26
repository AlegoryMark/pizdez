-- ModuleScript: Magical Sword
-- Path: ReplicatedStorage/Emotes/Defs/Magical Sword

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 94975523583657,
        HideWeapon = true,
        Looped = true,
        Stun = "Slowed",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 8, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.SwordHandle:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Handle = v11.Handle;
            Handle:SetAttribute("EmoteProperty", true);
            table.insert(p8, Handle);
            cs:AddTag(Handle, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Handle.Part0 = u2.PrimaryPart;
            Handle.Part1 = v11;
            Handle.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            v11.Name = "Handle";
        end
    };
end;