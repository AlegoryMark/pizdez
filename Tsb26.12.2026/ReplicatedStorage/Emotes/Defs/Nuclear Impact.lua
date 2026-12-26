-- ModuleScript: Nuclear Impact
-- Path: ReplicatedStorage/Emotes/Defs/Nuclear Impact

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, u6, p7) -- Line: 1
    local script = p1.script;

    return {
        Animation = 81764031798103,
        DelayTime = 40,
        Stun = "Freeze",
        KillEmote = true,
        HideWeapon = true,
        Limited = true,
        AuraEffect = true,
        MeleeEffects = true,
        Preview = 80527003220550,
        Cooldown = 11,

        Startup = function(p8, p9, p10) -- Line: 17, Name: Startup
            -- upvalues: u2 (copy), u6 (copy), script (copy)
            local DismantleEffect = u2:FindFirstChild("DismantleEffect");

            if DismantleEffect then
                DismantleEffect:Destroy();
            end;

            local Folder = Instance.new("Folder");
            Folder.Name = "NuclearAuraHolder";
            Folder:SetAttribute("LimAura", true);
            Folder:SetAttribute("EmoteEffect", true);
            Folder:SetAttribute("EmoteAura", u6);
            Folder.Parent = u2;

            for _, child in pairs(script.VFX.VfxMods.Atomic.Misc.Atomaura:GetChildren()) do
                local v11 = u2:FindFirstChild(child.Name);

                if v11 then
                    local v12 = child:Clone();
                    v12:SetAttribute("LimAura", true);
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v11;
                    Weld.Part1 = v12;
                    Weld.Parent = v12;
                    v12.Name = math.random(1, 1000);
                    v12.Parent = Folder;

                    for _, descendant in pairs(v12:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant:SetAttribute("LimitedAura", true);
                        end;
                    end;
                end;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "DismantleEffect";
            Accessory:SetAttribute("EmoteAura", u6);
            Accessory:SetAttribute("Custom", "AtomHit");
            Accessory.Parent = u2;
            local v13 = u2;
            local ShadowSwordMesh = script.VFX.VfxMods.Atomic.Misc.ShadowSwordMesh;

            if not (v13 and (ShadowSwordMesh and ShadowSwordMesh:IsA("BasePart"))) then
                return nil;
            end;

            local u14 = ShadowSwordMesh:Clone();
            u14.Name = "Meshes/Shadow sword";
            u14.Anchored = false;
            u14.CanCollide = false;
            u14.Massless = true;
            u14.Parent = v13;
            local v15 = u2["Right Arm"];
            local v16 = u14:FindFirstChildOfClass("Motor6D");
            v16.Part1 = u14;
            v16.Parent = v15;

            if not (v15 and v15:IsA("BasePart")) then
                v15 = nil;
            end;

            v16.Part0 = v15;
            v16:SetAttribute("EmoteProperty", true);
            table.insert(p8, v16);
            p10.Handle = v16;
            task.delay(50, function() -- Line: 76
                -- upvalues: u14 (copy)
                if u14 and u14.Parent then
                    u14:Destroy();
                end;
            end);
            table.insert(p8, u14);
            u14:SetAttribute("EmoteProperty", true);
            table.insert(p8, u14);
            p10.Handle = u14;
            task.delay(24.8, function() -- Line: 90
                -- upvalues: u14 (copy), u2 (ref)
                if u14 and u14.Parent then
                    for _, v in pairs(u2.Humanoid:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://81764031798103" then
                            v:Stop(0.6);
                        end;
                    end;
                end;
            end);
            local shared_cfolder_ret = shared.cfolder({
                Name = "RootAnchor",
                Parent = u2
            }, 35);
            shared_cfolder_ret:SetAttribute("EmoteProperty", true);
            table.insert(p8, shared_cfolder_ret);
        end
    };
end;