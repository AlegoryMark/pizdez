-- ModuleScript: Your Grave
-- Path: ReplicatedStorage/Emotes/Defs/Your Grave

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Looped = true,
        Animation = 16598916589,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://16599031707",
                Volume = 1,
                Looped = true,
                ParentTorso = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Dig.Handle:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local m6d = v11.m6d;
            m6d:SetAttribute("EmoteProperty", true);
            table.insert(p8, m6d);
            cs:AddTag(m6d, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            m6d.Name = "Handle";
            m6d.Part0 = u2["Right Arm"];
            m6d.Part1 = v11;
            m6d.Parent = u2["Right Arm"];
            v11.Parent = u2;
            local v12 = props.Dig.Grave:Clone();
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            local Weld = Instance.new("Weld");
            Weld:SetAttribute("EmoteProperty", true);
            table.insert(p8, Weld);
            Weld.Part0 = u2.PrimaryPart;
            Weld.Part1 = v12.Headstone;
            Weld.Parent = v12;
            Weld.C0 = CFrame.new(
                1.59004211,
                -1.53838396,
                -5.02381897,
                -0.999934554,
                -0.0114461109,
                0,
                -0.0114019588,
                0.996077538,
                -0.0877478421,
                0.00100437133,
                -0.0877420902,
                -0.996142864
            );
            v12.Parent = u2;
        end
    };
end;