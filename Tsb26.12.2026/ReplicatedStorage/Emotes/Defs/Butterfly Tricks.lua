-- ModuleScript: Butterfly Tricks
-- Path: ReplicatedStorage/Emotes/Defs/Butterfly Tricks

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 117808978646423,
        Idle = 127088655247683,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = { {
                SoundId = "rbxassetid://114786701726765",
                Volume = 2
            } },

        Startup = function(p8, p9, p10) -- Line: 12, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.knife:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v12.Part0 = u2["Left Arm"];
            v12.Parent = u2["Left Arm"];
            v12.Part1 = v11.KnifeHandle2;
            v11.Parent = u2["Left Arm"];
        end
    };
end;