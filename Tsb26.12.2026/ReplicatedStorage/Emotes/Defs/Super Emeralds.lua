-- ModuleScript: Super Emeralds
-- Path: ReplicatedStorage/Emotes/Defs/Super Emeralds

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local u8 = nil;
    u8 = {
        Animation = 132765117991771,
        CameraAnimation = 135111153564781,
        Looped = false,
        Limited = true,
        AuraEffect = true,
        Preview = 86679531331460,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        Sounds = { {
                SoundId = "rbxassetid://132101115759336",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(p9, u10, p11, p12, u13) -- Line: 17, Name: Startup
            -- upvalues: script (copy), u8 (ref), u2 (copy)
            local RunService = game:GetService("RunService");
            local SuperEmeralds = script.VFX.RealAssets.SuperEmeralds;

            local function toggle(p14, p15) -- Line: 20
                for _, descendant in ipairs(p14:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light"))) then
                        descendant.Enabled = p15;
                    end;
                end;
            end;

            local function attachAura(p16) -- Line: 26
                -- upvalues: SuperEmeralds (copy), toggle (copy)
                local v17 = {};

                for _, v in ipairs({ "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do
                    local v18 = p16:FindFirstChild(v);
                    local v19 = SuperEmeralds.Aura[v:find("Arm") and "Arm" or (v:find("Leg") and "Leg" or v)];

                    if v18 and v19 then
                        local v20 = v19:Clone();
                        toggle(v20, true);

                        for _, child in ipairs(v20:GetChildren()) do
                            child:SetAttribute("SuperEmeraldsGoldenAura", true);
                            child:SetAttribute("EmoteAura", "Super Emeralds");
                            child.Parent = v18;
                            table.insert(v17, child);
                        end;

                        v20:Destroy();
                    end;
                end;

                return v17;
            end;

            local u21 = false;

            local function awardAura(p22) -- Line: 47
                -- upvalues: u21 (ref), attachAura (copy)
                if u21 then
                    return;
                end;

                u21 = true;
                local SuperEmeraldsGoldenAura = p22:FindFirstChild("SuperEmeraldsGoldenAura");

                if SuperEmeraldsGoldenAura then
                    SuperEmeraldsGoldenAura:Destroy();
                end;

                local Folder = Instance.new("Folder");
                Folder.Name = "SuperEmeraldsGoldenAura";
                Folder:SetAttribute("EmoteAura", "Super Emeralds");
                Folder.Parent = p22;
                local u23 = attachAura(p22);
                local u24 = nil;
                local u25 = nil;

                local function clear() -- Line: 58
                    -- upvalues: u24 (ref), u25 (ref), u23 (copy)
                    if u24 then
                        u24:Disconnect();
                    end;

                    if u25 then
                        u25:Disconnect();
                    end;

                    for _, v in ipairs(u23) do
                        v:Destroy();
                    end;

                    table.clear(u23);
                end;

                Folder.Destroying:Once(clear);
                u24 = p22.Humanoid.Died:Once(function() -- Line: 65
                    -- upvalues: Folder (copy)
                    Folder:Destroy();
                end);
                u25 = p22.Destroying:Once(clear);
            end;

            function u8.EndState(p26) -- Line: 68
                -- upvalues: awardAura (copy), u2 (ref), u21 (ref)
                if p26 then
                    awardAura(u2);

                    return;
                end;

                u21 = true;
            end;

            u10.Looped = false;
            u10.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_SuperEmeralds";
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory.Parent = u2;
            table.insert(p9, Accessory);
            game:GetService("CollectionService"):AddTag(Accessory, "emoteendstuff" .. u2.Name);
            table.insert(p9, u2.Humanoid.Died:Once(function() -- Line: 83
                -- upvalues: u13 (copy)
                u13();
            end));
            local u27 = nil;
            u27 = RunService.Heartbeat:Connect(function() -- Line: 85
                -- upvalues: u13 (copy), u2 (ref), u27 (ref), u10 (copy), awardAura (copy)
                if u13.interrupted or (not u2.Parent or u2.Humanoid.Health <= 0) then
                    return u27:Disconnect();
                end;

                if u10.TimePosition >= 5.133333333333334 then
                    awardAura(u2);
                    u27:Disconnect();
                end;
            end);
            table.insert(p9, u27);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Super Emeralds",
                AnimSent = 132765117991771,
                Character = u2,
                RealBind = Accessory
            });
        end
    };

    return u8;
end;