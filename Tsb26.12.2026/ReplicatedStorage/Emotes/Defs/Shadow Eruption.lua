-- ModuleScript: Shadow Eruption
-- Path: ReplicatedStorage/Emotes/Defs/Shadow Eruption

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, u4, p5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local cs = p1.cs;
    local u8 = nil;
    u8 = {
        CanRotate = true,
        AuraEffect = true,
        Preview = 104041899061636,
        Animation = 121032789756540,
        Limited = true,
        Cooldown = 20,
        HideWeapon = true,
        Stun = "Freeze",
        Sounds = { {
                SoundId = "rbxassetid://117425361961655",
                ParentTorso = true,
                Volume = 0
            } },

        Startup = function(p9, p10, p11) -- Line: 25, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), cs (copy), u4 (copy), u3 (copy), script (copy), u8 (ref)
            clean(u2, u6);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            cs:AddTag(Accessory, "emoteendstuff" .. (u4 or (u3 or u2)).Name);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Shadow Eruption",
                AnimSent = 121032789756540,
                NoInsertion = true,
                Character = u2,
                RealBind = Accessory
            });
            local u12 = false;

            local function give() -- Line: 44
                -- upvalues: u12 (ref), u2 (ref), u6 (ref), script (ref)
                if u12 then
                    return;
                end;

                u12 = true;
                local v13 = u2;
                local u14 = {};

                local function parent(p15, p16) -- Line: 58
                    -- upvalues: u6 (ref), u14 (copy), u2 (ref)
                    local v17 = p16[tostring(p15)];

                    if not v17 then
                        return;
                    end;

                    for _, child in pairs(p15:GetChildren()) do
                        local v18 = child:Clone();
                        v18.Parent = v17;
                        v18:SetAttribute("LimitedAura", true);
                        v18:SetAttribute("EmoteAura", u6);

                        for _, descendant in pairs(v18:GetDescendants()) do
                            if (descendant:IsA("Trail") or descendant:IsA("Beam")) and (descendant.Attachment0 and descendant.Attachment1) then
                                u14[descendant] = {
                                    Attachment0 = descendant.Attachment0.CFrame,
                                    Attachment1 = descendant.Attachment1.CFrame
                                };
                            end;
                        end;
                    end;

                    if next(u14) then
                        for i, v in pairs(u14) do
                            local Attachment0 = v.Attachment0;
                            local Attachment1 = v.Attachment1;
                            local Parent = i.Parent.Parent;
                            local v19 = i;

                            for _, descendant in pairs(u2:GetDescendants()) do
                                if descendant:IsA("Attachment") then
                                    local Parent2 = descendant.Parent;

                                    if Parent2 and (Parent2:IsA("BasePart") and Parent2 == Parent) then
                                        local CFrame = descendant.CFrame;

                                        if CFrame == Attachment0 then
                                            v19.Attachment0 = descendant;
                                        elseif CFrame == Attachment1 then
                                            v19.Attachment1 = descendant;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;

                for _, child in pairs(script.auraNew:GetChildren()) do
                    local v20 = script.auraNew:FindFirstChild((tostring(child)));

                    if v20 then
                        parent(v20, v13);
                    end;
                end;
            end;

            function u8.EndState(p21) -- Line: 135
                -- upvalues: give (copy), u12 (ref), Accessory (copy)
                if p21 then
                    give();
                else
                    u12 = true;
                end;

                Accessory:Destroy();
            end;

            task.delay(8.1, function() -- Line: 143
                -- upvalues: Accessory (copy), u2 (ref), give (copy)
                if Accessory.Parent and workspace.Live:FindFirstChild((tostring(u2))) then
                    give();
                end;
            end);
        end
    };

    return u8;
end;