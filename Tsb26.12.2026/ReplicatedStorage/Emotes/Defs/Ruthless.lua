-- ModuleScript: Ruthless
-- Path: ReplicatedStorage/Emotes/Defs/Ruthless

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local cs = p1.cs;
    local props = p1.props;

    return {
        Animation = 129295156336675,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://108336805340224",
                ParentTorso = true,
                Volume = 2
            } },

        Startup = function(u8, p9, p10) -- Line: 18, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), props (copy)
            local function _(p11) -- Line: 19
                -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p11:SetAttribute("EmoteProperty", true);
                table.insert(u8, p11);
                cs:AddTag(p11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            end;

            local Part = props.Ruthless.Part;
            local v12 = u2["Right Arm"];

            for i = 1, 2 do
                local _ = i;
                local v13 = {};
                local v14 = nil;

                for _, child in pairs(Part:GetChildren()) do
                    local v15 = child:Clone();
                    v15:SetAttribute("EmoteProperty", true);
                    table.insert(u8, v15);
                    cs:AddTag(v15, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                    v15.Parent = v12;

                    if v15:FindFirstChildOfClass("Trail") then
                        v14 = v15;
                    end;

                    v13[tostring(v15):find("1") and 1 or 2] = v15;
                end;

                for _, child in pairs(v14:GetChildren()) do
                    child.Attachment0 = v13[1];
                    child.Attachment1 = v13[2];
                end;

                v12 = u2["Left Arm"];
            end;
        end
    };
end;