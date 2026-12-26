-- ModuleScript: On That Day
-- Path: ReplicatedStorage/Emotes/Defs/On That Day

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        HideWeapon = true,
        Animation = 84515101199811,
        Looped = false,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://133608543934609",
                Volume = 1,
                PlaybackSpeed = 1
            } },

        Startup = function(u8, p9, p10) -- Line: 13, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), props (copy)
            local function _(p11) -- Line: 14
                -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p11:SetAttribute("EmoteProperty", true);
                table.insert(u8, p11);
                cs:AddTag(p11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            end;

            local u12 = props.ArmSlap:Clone();
            u12.Parent = u2;
            u12:SetAttribute("EmoteProperty", true);
            table.insert(u8, u12);
            cs:AddTag(u12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);

            local function _(p13) -- Line: 22
                -- upvalues: u12 (copy)
                for _, descendant in pairs(u12:GetDescendants()) do
                    if tostring(descendant) == p13 then
                        return descendant;
                    end;
                end;
            end;

            for _, child in pairs(props.kjphone:GetChildren()) do
                local v14 = child:Clone();
                v14:SetAttribute("EmoteProperty", true);
                table.insert(u8, v14);
                cs:AddTag(v14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                game:GetService("Debris"):AddItem(v14, 6.983);
                v14.Parent = u2.PrimaryPart;
                v14.Part0 = u2.PrimaryPart;
                local v15 = tostring(child);
                local v16 = nil;

                for _, descendant in pairs(u12:GetDescendants()) do
                    if tostring(descendant) == v15 then
                        v16 = descendant;
                        break;
                    end;
                end;

                v14.Part1 = v16;
            end;

            game:GetService("Debris"):AddItem(u12, 6.983);
        end
    };
end;