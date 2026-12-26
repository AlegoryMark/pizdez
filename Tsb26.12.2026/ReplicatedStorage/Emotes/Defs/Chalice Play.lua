-- ModuleScript: Chalice Play
-- Path: ReplicatedStorage/Emotes/Defs/Chalice Play

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Idle = 108719443641457,
        Animation = 102159604911972,
        HideWeapon = true,
        Stun = "Freeze",
        Looped = true,
        Sounds = { {
                SoundId = "rbxassetid://89041127733848",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.chalice:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Motor = v11.Motor;
            Motor:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor);
            cs:AddTag(Motor, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Motor.Part0 = u2["Left Arm"];
            Motor.Part1 = v11.Handle;
            Motor.Parent = u2["Left Arm"];
            Motor.Name = "Handle";
            v11.Parent = u2;
        end
    };
end;