-- ModuleScript: Boundless Rage
-- Path: ReplicatedStorage/Emotes/Defs/Boundless Rage

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local u8 = nil;
    u8 = {
        AuraEffect = true,
        Limited = true,
        Cooldown = 20,
        Preview = 80531366520745,
        Animation = 107649573628906,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p9, p10, p11) -- Line: 18, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), script (copy), u8 (ref)
            clean(u2, u6);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p9, Accessory);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                AnimSent = 107649573628906,
                Character = u2,
                vfxName = u6,
                SpecificModule = script.VFX,
                RealBind = Accessory
            });
            local shared_cfolder_ret = shared.cfolder({
                Name = "NoRotate",
                Parent = u2
            }, 10);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p9, shared_cfolder_ret);
            local u12 = false;

            local function give() -- Line: 46
                -- upvalues: u12 (ref), u2 (ref), script (ref), u6 (ref)
                if u12 then
                    return;
                end;

                u12 = true;
                local v13 = u2;
                local v14 = script.VFX.VfxMods.Boundless.vfx.AuraChar:Clone();
                game.Debris:AddItem(v14, 5);
                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://81055990581650",
                    Name = "CrushEmoteAmbience",
                    Volume = 1,
                    Looped = true,
                    Parent = v13.Torso
                });
                shared_sfx_ret:Play();
                shared_sfx_ret:SetAttribute("EmoteAura", u6);
                task.delay(60, function() -- Line: 69
                    -- upvalues: shared_sfx_ret (copy)
                    if shared_sfx_ret and shared_sfx_ret.Parent then
                        game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(0.5), {
                            Volume = 0
                        }):Play();
                        task.delay(0.75, function() -- Line: 73
                            -- upvalues: shared_sfx_ret (ref)
                            if shared_sfx_ret and shared_sfx_ret.Parent then
                                shared_sfx_ret:Destroy();
                            end;
                        end);
                    end;
                end);

                for _, child in pairs(v14:GetChildren()) do
                    if child:IsA("BasePart") then
                        local v15 = v13:FindFirstChild(child.Name);

                        for _, child2 in pairs(child:GetChildren()) do
                            if v15 and (child2:IsA("Attachment") or child2:IsA("ParticleEmitter")) then
                                local v16 = child2:Clone();
                                v16.Parent = v15;
                                v16:SetAttribute("LimitedAura", true);
                                v16:SetAttribute("EmoteAura", u6);
                            end;
                        end;
                    end;
                end;

                v14:Destroy();
            end;

            function u8.EndState(p17) -- Line: 96
                -- upvalues: give (copy), u12 (ref)
                if p17 then
                    give();

                    return;
                end;

                u12 = true;
            end;

            task.delay(4, function() -- Line: 103
                -- upvalues: Accessory (copy), u2 (ref), give (copy)
                if Accessory.Parent and workspace.Live:FindFirstChild((tostring(u2))) then
                    give();
                end;
            end);
        end
    };

    return u8;
end;