-- ModuleScript: Embers
-- Path: ReplicatedStorage/Emotes/Defs/Embers

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cs = p1.cs;

    return {
        Animation = 83905432418191,
        HideWeapon = true,
        Stun = "Freeze",
        KillEmote = true,
        Sounds = { {
                SoundId = "rbxassetid://94529938730886",
                Volume = 3.45,
                ParentTorso = true
            } },

        Startup = function(u8, p9, p10) -- Line: 15, Name: Startup
            -- upvalues: script (copy), cs (copy), u4 (copy), u3 (copy), u2 (copy)
            local function _(p11) -- Line: 18
                -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p11:SetAttribute("EmoteProperty", true);
                table.insert(u8, p11);
                cs:AddTag(p11, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                game.Debris:AddItem(p11, 15);
            end;

            local Part = script.CinderAssets.Part;
            local u12 = nil;

            for _, child in pairs(Part:GetChildren()) do
                u12 = child:Clone();
                u12:SetAttribute("EmoteProperty", true);
                table.insert(u8, u12);
                cs:AddTag(u12, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                game.Debris:AddItem(u12, 15);
                u12.Parent = u2.Head;
            end;

            local function cloneBeamsAndTrails(p13, p14) -- Line: 34
                -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                local v15 = {};

                for _, child in ipairs(p13:GetChildren()) do
                    if child:IsA("Attachment") then
                        local v16 = child:Clone();
                        v16:SetAttribute("EmoteProperty", true);
                        table.insert(u8, v16);
                        cs:AddTag(v16, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                        game.Debris:AddItem(v16, 15);
                        v16:SetAttribute("canme", true);
                        v16.Parent = p14;
                        v15[child.Name] = v16;
                    end;
                end;

                for _, child in ipairs(p13:GetChildren()) do
                    if child:IsA("Trail") then
                        local v17 = child:Clone();
                        v17:SetAttribute("EmoteProperty", true);
                        table.insert(u8, v17);
                        cs:AddTag(v17, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                        game.Debris:AddItem(v17, 15);
                        v17.Attachment0 = v15[child.Attachment0.Name];
                        v17.Attachment1 = v15[child.Attachment1.Name];
                        v17.Parent = p14;
                    end;
                end;

                for _, child in ipairs(p14:GetChildren()) do
                    if child:IsA("Attachment") and child:GetAttribute("canme") then
                        for _, child2 in ipairs(child:GetChildren()) do
                            if child2:IsA("Beam") then
                                local v18 = p13:FindFirstChild(child2.Attachment0.Name);
                                local v19 = p13:FindFirstChild(child2.Attachment1.Name);

                                if v18 and v19 then
                                    child2.Attachment0 = v15[v18.Name];
                                    child2.Attachment1 = v15[v19.Name];
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            cloneBeamsAndTrails(Part.Parent.Head, u2.Head);
            task.delay(0.25, function() -- Line: 75
                -- upvalues: u12 (ref), cloneBeamsAndTrails (copy), Part (copy), u2 (ref)
                if u12 and u12.Parent then
                    cloneBeamsAndTrails(Part.Parent["Right Arm"], u2["Right Arm"]);
                    cloneBeamsAndTrails(Part.Parent["Left Arm"], u2["Left Arm"]);
                end;
            end);
        end
    };
end;