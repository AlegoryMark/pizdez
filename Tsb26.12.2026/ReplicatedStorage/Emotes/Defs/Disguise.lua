-- ModuleScript: Disguise
-- Path: ReplicatedStorage/Emotes/Defs/Disguise

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 96185673945954,
        HideWeapon = true,
        Stun = "Freeze",
        Looped = true,
        Sounds = { {
                SoundId = "rbxassetid://80454452438876",
                Volume = 2,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Lamp:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local lampheadm = v11.lampheadm;
            lampheadm:SetAttribute("EmoteProperty", true);
            table.insert(p8, lampheadm);
            cs:AddTag(lampheadm, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v11.Name = "sign";
            lampheadm.Part0 = u2.Head;
            lampheadm.Part1 = v11.lamphead;
            lampheadm.Parent = u2.Head;
            lampheadm.Name = "lamphead";
            v11.Parent = u2;
        end
    };
end;