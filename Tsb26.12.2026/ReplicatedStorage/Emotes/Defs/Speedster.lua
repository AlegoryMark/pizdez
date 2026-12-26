-- ModuleScript: Speedster
-- Path: ReplicatedStorage/Emotes/Defs/Speedster

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local props = p1.props;

    return {
        AuraEffect = true,
        Limited = true,
        Preview = 82535683894728,
        Cooldown = 20,
        HideWeapon = true,
        Animation = 116013799321855,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p8, p9, p10) -- Line: 23, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), script (copy), props (copy)
            clean(u2, u6);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p8, Accessory);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Speedster",
                AnimSent = 116013799321855,
                Character = u2,
                SpecificModule = script.VFX,
                RealBind = Accessory
            });
            local shared_cfolder_ret = shared.cfolder({
                Name = "NoRotate",
                Parent = u2
            }, 17);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
            local u11 = props.cheekymask:Clone();
            u11:SetAttribute("EmoteEffect", true);
            u11.Parent = u2;
            local u12 = u11:FindFirstChildOfClass("Motor6D");
            u12.Parent = u2.Head;
            u12.Part0 = u2.Head;
            u12.Part1 = u11.RootPart;
            u12:SetAttribute("EmoteEffect", true);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://71755044809098";
            game.Debris:AddItem(Animation, 15);
            local AnimationController = Instance.new("AnimationController");
            AnimationController.Parent = u11;
            local u13 = AnimationController:LoadAnimation(Animation);
            u13.Looped = false;
            local u14 = false;

            local function u18(p15) -- Line: 74
                -- upvalues: u14 (ref), u11 (copy), u6 (ref), u12 (copy), u2 (ref), u13 (copy)
                if u14 then
                    return;
                end;

                u14 = true;
                u11:SetAttribute("EmoteAura", u6);
                u12:SetAttribute("EmoteAura", u6);

                for _, descendant in pairs(u11:GetDescendants()) do
                    if descendant:IsA("MeshPart") then
                        descendant.Transparency = 0;
                    end;
                end;

                local aurarignew = game.ReplicatedStorage.Resources.aurarignew;

                if aurarignew then
                    for _, child in pairs(aurarignew:GetChildren()) do
                        if child:IsA("BasePart") then
                            local v16 = u2:FindFirstChild(child.Name);

                            if v16 then
                                for _, child2 in pairs(child:GetChildren()) do
                                    if child2:IsA("Attachment") or (child2:IsA("ParticleEmitter") or (child2:IsA("Beam") or (child2:IsA("Trail") or child2:IsA("PointLight")))) then
                                        local v17 = child2:Clone();
                                        v17.Parent = v16;
                                        v17:SetAttribute("LimitedAura", true);
                                        v17:SetAttribute("EmoteEffect", true);
                                        v17:SetAttribute("EmoteAura", u6);

                                        if child2:IsA("ParticleEmitter") then
                                            v17.Enabled = true;
                                        end;

                                        for _, descendant in pairs(v17:GetDescendants()) do
                                            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("PointLight"))) then
                                                descendant:SetAttribute("LimitedAura", true);
                                                descendant:SetAttribute("EmoteEffect", true);

                                                if descendant:IsA("ParticleEmitter") then
                                                    descendant.Enabled = true;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;

                if p15 then
                    return;
                end;

                u13:Play();
            end;

            local u19 = nil;
            Accessory.Destroying:Once(function() -- Line: 131
                -- upvalues: u19 (ref), u18 (copy)
                if u19 then
                    task.cancel(u19);
                end;

                u18(true);
            end);
            u19 = task.delay(14.35, function() -- Line: 138
                -- upvalues: u18 (copy)
                u18();
            end);
        end
    };
end;