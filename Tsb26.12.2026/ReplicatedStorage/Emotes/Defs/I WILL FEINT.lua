-- ModuleScript: I WILL FEINT
-- Path: ReplicatedStorage/Emotes/Defs/I WILL FEINT

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        Animation = 17861869602,
        HideWeapon = true,
        Looped = false,
        Stun = "Freeze",
        Fix = true,
        Sounds = { {
                SoundId = "rbxassetid://17830548577",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy)
            local v11 = props.KickChair:Clone();
            v11.Name = "Chair";
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            p10.Handle = v11;
            local Chair = v11.Chair;
            Chair:SetAttribute("EmoteProperty", true);
            table.insert(p8, Chair);
            p10.md = Chair;
            Chair.Part0 = u2.HumanoidRootPart;
            Chair.Part1 = v11;
            Chair.Parent = u2.HumanoidRootPart;
            v11.Parent = u2;
        end
    };
end;