-- ModuleScript: Divine Form
-- Path: ReplicatedStorage/Emotes/Defs/Divine Form

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local u8 = nil;
    u8 = {
        AuraEffect = true,
        Limited = true,
        NoHeadLerp = true,
        Preview = 110962684776643,
        Cooldown = 20,
        HideWeapon = true,
        Animation = 116187503451999,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p9, p10, p11) -- Line: 23, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), script (copy), u8 (ref)
            clean(u2, u6);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p9, Accessory);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Divine Form",
                AnimSent = 116187503451999,
                Character = u2,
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

            local function give() -- Line: 52
                -- upvalues: u12 (ref), u2 (ref), script (ref), u6 (ref)
                if u12 then
                    return;
                end;

                u12 = true;
                local u13 = u2;
                local Folder = script.VFX.VfxMods.Evolved.vfx.Folder;
                local Folder2 = Instance.new("Folder");
                Folder2.Name = "AuraHolder";
                Folder2:SetAttribute("DivineForm", true);
                Folder2:SetAttribute("LimAura", true);
                Folder2:SetAttribute("EmoteEffect", true);
                Folder2:SetAttribute("EmoteAura", u6);
                Folder2.Parent = u2;
                task.spawn(function() -- Line: 71
                    -- upvalues: Folder (copy), u13 (copy), Folder2 (copy)
                    for _, child in pairs(Folder:GetChildren()) do
                        if child:IsA("BasePart") then
                            local v14 = u13:FindFirstChild(child.Name);

                            if v14 then
                                local v15 = child:Clone();
                                v15:SetAttribute("LimAura", true);
                                v15.Transparency = 1;
                                v15.Massless = true;
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = v14;
                                Weld.Part1 = v15;
                                Weld.Parent = v15;
                                v15.Name = math.random(1, 1000);
                                v15.Parent = Folder2;

                                for _, descendant in pairs(v15:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                                        descendant:SetAttribute("LimitedAura", true);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end);
            end;

            function u8.EndState(p16) -- Line: 99
                -- upvalues: give (copy), u12 (ref)
                if p16 then
                    give();

                    return;
                end;

                u12 = true;
            end;

            task.delay(7.21, function() -- Line: 106
                -- upvalues: Accessory (copy), u2 (ref), give (copy)
                if Accessory.Parent and workspace.Live:FindFirstChild((tostring(u2))) then
                    give();
                end;
            end);
        end
    };

    return u8;
end;