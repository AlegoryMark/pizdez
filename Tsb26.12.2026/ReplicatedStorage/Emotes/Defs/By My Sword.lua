-- ModuleScript: By My Sword
-- Path: ReplicatedStorage/Emotes/Defs/By My Sword

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Idle = 102174454129081,
        Animation = 110359958284400,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://114386873150174",
                Volume = 1
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Maniac.MeshPart:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local Motor = v11.Motor;
            Motor:SetAttribute("EmoteProperty", true);
            table.insert(p8, Motor);
            cs:AddTag(Motor, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            Motor.Part0 = u2["Right Arm"];
            Motor.Part1 = v11.Handle;
            Motor.Parent = u2["Right Arm"];
            Motor.Name = "Handle";
            v11.Parent = u2;
        end
    };
end;