-- ModuleScript: Perfect Concentration
-- Path: ReplicatedStorage/Emotes/Defs/Perfect Concentration

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local cmshk = p1.cmshk;
    local cs = p1.cs;
    local emitAll = p1.emitAll;

    return {
        Animation = 120577018823573,
        Idle = 102959457211902,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://124276204137474",
                Volume = 2
            } },

        Startup = function(u8, p9, p10, p11, u12) -- Line: 13, Name: Startup
            -- upvalues: cs (copy), u4 (copy), u3 (copy), u2 (copy), script (copy), cmshk (copy), emitAll (copy)
            local function _(p13) -- Line: 29
                -- upvalues: u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref)
                p13:SetAttribute("EmoteProperty", true);
                table.insert(u8, p13);
                cs:AddTag(p13, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            end;

            local Concentration = script.Concentration;
            task.delay(0.35, function() -- Line: 35
                -- upvalues: u12 (copy), cmshk (ref), u2 (ref), Concentration (copy), u8 (copy), cs (ref), u4 (ref), u3 (ref), emitAll (ref)
                if u12.interrupted then
                    return;
                end;

                cmshk({ u2 }, 2);
                local v14 = Concentration.Impact:Clone();
                v14.Parent = workspace.Thrown;
                v14:SetAttribute("EmoteProperty", true);
                table.insert(u8, v14);
                cs:AddTag(v14, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                emitAll(v14);
                v14.CFrame = u2.PrimaryPart.CFrame * v14:GetAttribute("Offset");
                local WeldConstraint = Instance.new("WeldConstraint");
                WeldConstraint.Part0 = u2.PrimaryPart;
                WeldConstraint.Part1 = v14;
                WeldConstraint.Parent = v14;
                local Highlight = Instance.new("Highlight");
                Highlight.Parent = u2;
                Highlight:SetAttribute("EmoteProperty", true);
                table.insert(u8, Highlight);
                cs:AddTag(Highlight, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                Highlight.OutlineColor = Color3.fromRGB(84, 255, 113);
                Highlight.FillTransparency = 1;
                Highlight.OutlineTransparency = 1;
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillTransparency = 1;
                Highlight.FillColor = Color3.fromRGB(255, 255, 255);
                game:GetService("TweenService"):Create(Highlight, TweenInfo.new(0.125, Enum.EasingStyle.Quint), {
                    FillTransparency = 0.55,
                    OutlineTransparency = 0
                }):Play();
                task.delay(0.2, function() -- Line: 70
                    -- upvalues: Highlight (copy)
                    if not (Highlight and Highlight.Parent) then
                        return;
                    end;

                    game:GetService("TweenService"):Create(Highlight, TweenInfo.new(0.35, Enum.EasingStyle.Quart), {
                        FillTransparency = 1,
                        OutlineTransparency = 1
                    }):Play();
                end);
            end);
            task.delay(0.43, function() -- Line: 81
                -- upvalues: u12 (copy), Concentration (copy), u8 (copy), cs (ref), u4 (ref), u3 (ref), u2 (ref), emitAll (ref)
                if u12.interrupted then
                    return;
                end;

                for _, descendant in pairs(Concentration.Puzzle:GetDescendants()) do
                    if descendant:IsA("Part") then
                        local v15 = descendant:Clone();
                        v15.Parent = workspace.Thrown;
                        v15:SetAttribute("EmoteProperty", true);
                        table.insert(u8, v15);
                        cs:AddTag(v15, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
                        v15.CFrame = u2.PrimaryPart.CFrame * v15:GetAttribute("Offset");
                        emitAll(v15);
                        local WeldConstraint = Instance.new("WeldConstraint");
                        WeldConstraint.Part0 = u2.PrimaryPart;
                        WeldConstraint.Part1 = v15;
                        WeldConstraint.Parent = v15;
                    end;
                end;
            end);
        end
    };
end;