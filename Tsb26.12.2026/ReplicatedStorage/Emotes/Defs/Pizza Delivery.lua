-- ModuleScript: Pizza Delivery
-- Path: ReplicatedStorage/Emotes/Defs/Pizza Delivery

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Looped = true,
        Animation = 17268742277,
        Stun = "Slowed",
        StunAttribute = 1,
        Sounds = { {
                SoundId = "rbxassetid://122292723",
                Volume = 0.5,
                ParentTorso = true,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.Pizza:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Pizza = v11.Pizza;
            Pizza:SetAttribute("EmoteProperty", true);
            table.insert(p8, Pizza);
            p10.md = Pizza;
            Pizza.Part0 = u2.PrimaryPart;
            Pizza.Part1 = v11.Base;
            Pizza.Name = "Base";
            Pizza.Parent = u2.PrimaryPart;
            v11.Parent = u2;
            p10.handle = v11;
        end
    };
end;