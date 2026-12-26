-- ModuleScript: Hair Dryer
-- Path: ReplicatedStorage/Emotes/Defs/Hair Dryer

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 17862799431,
        Looped = false,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://17824222206",
                Volume = 1,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: u2 (copy), props (copy)
            local v11 = u2.Head:FindFirstChild("afro") and true or false;
            local v12 = props.afro:Clone();

            if v11 then
                v12:SetAttribute("EmoteProperty", true);
                table.insert(p8, v12);
                p10.Handle = v12;
            end;

            local afro = v12.afro;

            if v11 then
                afro:SetAttribute("EmoteProperty", true);
                table.insert(p8, afro);
                p10.md = afro;
            end;

            afro.Part0 = u2.Head;
            afro.Part1 = v12;
            afro.Parent = u2.Head;
            v12.Parent = u2.Head;
            local v13 = props.HairDryer:Clone();
            v13:SetAttribute("EmoteProperty", true);
            table.insert(p8, v13);
            p10.Handle = v13;
            local HairDryer = v13.HairDryer;
            HairDryer:SetAttribute("EmoteProperty", true);
            table.insert(p8, HairDryer);
            p10.md = HairDryer;
            HairDryer.Part0 = u2["Left Arm"];
            HairDryer.Part1 = v13;
            HairDryer.Parent = u2["Left Arm"];
            v13.Parent = u2;
        end
    };
end;