-- ModuleScript: Overtime
-- Path: ReplicatedStorage/Emotes/Defs/Overtime

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 74861323886379,
        HideWeapon = true,
        Looped = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://114806220109865",
                Volume = 2,
                Looped = true
            } },

        Startup = function(p8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: props (copy), u2 (copy), cs (copy), u4 (copy), u3 (copy)
            for _, v in pairs({ props.ChairDD, props.gamersetup }) do
                local v11 = v:Clone();

                if tostring(v11) == "ChairDD" then
                    v11.Name = "Chair";
                end;

                v11.Parent = u2;
                v11:SetAttribute("EmoteProperty", true);
                table.insert(p8, v11);
                cs:AddTag(v11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);

                for _, descendant in pairs(v11:GetDescendants()) do
                    if descendant:IsA("Motor6D") and descendant:GetAttribute("real") then
                        descendant:SetAttribute("EmoteProperty", true);
                        table.insert(p8, descendant);
                        cs:AddTag(descendant, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                        descendant.Part0 = u2.PrimaryPart;
                        descendant.Part1 = descendant.Parent;
                        descendant.Parent = u2.PrimaryPart;
                    end;
                end;
            end;
        end
    };
end;