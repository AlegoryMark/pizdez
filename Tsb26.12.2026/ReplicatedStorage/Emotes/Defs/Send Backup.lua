-- ModuleScript: Send Backup
-- Path: ReplicatedStorage/Emotes/Defs/Send Backup

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 102938209711074,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://117092445671019",
                Volume = 2,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.WalkieTalkie:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Motor6D = v11.Motor6D;
            Motor6D:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor6D);
            cs:AddTag(Motor6D, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v11.Name = "Handle";
            Motor6D.Part0 = u2["Left Arm"];
            Motor6D.Part1 = v11;
            Motor6D.Parent = u2.PrimaryPart;
            v11.Parent = u2.PrimaryPart;
        end
    };
end;