-- ModuleScript: Dance Party
-- Path: ReplicatedStorage/Emotes/Defs/Dance Party

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 101501716447658,
        HideWeapon = true,
        Looped = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://130703142976519",
                Volume = 2,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Booth:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Boothh = v11.Boothh;
            Boothh:SetAttribute("EmoteProperty", true);
            table.insert(p8, Boothh);
            cs:AddTag(Boothh, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Boothh.Part0 = u2.HumanoidRootPart;
            Boothh.Part1 = v11.PrimaryPart;
            Boothh.Parent = u2.HumanoidRootPart;
            Boothh.Name = "Booth";
            v11.Parent = u2.PrimaryPart;

            for _, descendant in pairs(v11:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Anchored then
                    warn(descendant);
                end;
            end;
        end
    };
end;