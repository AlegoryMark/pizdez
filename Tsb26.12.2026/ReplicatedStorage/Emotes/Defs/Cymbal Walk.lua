-- ModuleScript: Cymbal Walk
-- Path: ReplicatedStorage/Emotes/Defs/Cymbal Walk

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 81416134930511,
        HideWeapon = true,
        Stun = "Slowed",
        Looped = true,
        Sounds = { {
                SoundId = "rbxassetid://137380821099041",
                Volume = 1,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            for _, v in pairs({ props.Circle1, props.Circle2 }) do
                local v11 = v:Clone();
                v11:SetAttribute("EmoteProperty", true);
                table.insert(p8, v11);
                cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                local v12 = v11:FindFirstChildOfClass("Motor6D");
                v12:SetAttribute("EmoteProperty", true);
                table.insert(p8, v12);
                cs:AddTag(v12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                local v13 = u2["Right Arm"];

                if v.Name == "Circle2" then
                    v13 = u2["Left Arm"];
                end;

                v12.Part0 = v13;
                v12.Part1 = v11;
                v12.Parent = v13;
                v11.Parent = u2;
            end;
        end
    };
end;