-- ModuleScript: Sassy
-- Path: ReplicatedStorage/Emotes/Defs/Sassy

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 17861893094,
        Looped = true,
        Stun = "Slowed",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://1841726277",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 14, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Purse:Clone();
            v11:SetAttribute("EmoteProperty", true);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Motor6D = Instance.new("Motor6D");
            Motor6D:SetAttribute("EmoteProperty", true);
            cs:AddTag(Motor6D, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Motor6D.C0 = CFrame.new(0.011, -0.531, 0);
            Motor6D.Part0 = u2["Left Arm"];
            Motor6D.Part1 = v11.PrimaryPart;
            Motor6D.Parent = u2["Left Arm"];
            v11.Parent = u2;
            table.insert(p8, v11);
            table.insert(p8, Motor6D);
        end
    };
end;