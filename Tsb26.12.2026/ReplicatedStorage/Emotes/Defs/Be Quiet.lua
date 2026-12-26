-- ModuleScript: Be Quiet
-- Path: ReplicatedStorage/Emotes/Defs/Be Quiet

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local createHand = p1.createHand;
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 104651529417410,
        Stun = "Freeze",
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://116993830219499",
                Volume = 0.75,
                Looped = false
            } },

        Startup = function(p8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy), createHand (copy)
            local v11 = props.PhoneBeQuiet:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local PlaneMotor = v11.PlaneMotor;
            PlaneMotor:SetAttribute("EmoteProperty", true);
            table.insert(p8, PlaneMotor);
            cs:AddTag(PlaneMotor, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            PlaneMotor.Part0 = u2["Right Arm"];
            PlaneMotor.Part1 = v11.Plane;
            PlaneMotor.Parent = u2["Right Arm"];
            PlaneMotor.Name = "Plane";
            v11.Parent = u2;
            createHand("Left", p8, u2);
        end
    };
end;