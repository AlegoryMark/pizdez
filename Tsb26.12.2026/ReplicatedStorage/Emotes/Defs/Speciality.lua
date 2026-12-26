-- ModuleScript: Speciality
-- Path: ReplicatedStorage/Emotes/Defs/Speciality

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 90760942344050,
        Idle = 124162115547826,
        HideWeapon = true,
        Stun = "Slowed",
        Sounds = {
            [0] = {
                SoundId = "rbxassetid://125915996063620",
                Volume = 2
            },
            [1] = {
                SoundId = "rbxassetid://140297441659064",
                Volume = 2,
                Looped = true
            }
        },

        Startup = function(p8, p9, p10) -- Line: 18, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local v11 = props.Food:Clone();
            v11:SetAttribute("EmoteProperty", true);
            table.insert(p8, v11);
            cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            local v12 = v11:FindFirstChildOfClass("Motor6D");
            v12:SetAttribute("EmoteProperty", true);
            table.insert(p8, v12);
            cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            v12.Part0 = u2["Left Arm"];
            v12.Part1 = v11;
            v12.Parent = u2["Left Arm"];
            v11.Parent = u2["Left Arm"];
        end
    };
end;