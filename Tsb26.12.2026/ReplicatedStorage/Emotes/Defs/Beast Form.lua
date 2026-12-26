-- ModuleScript: Beast Form
-- Path: ReplicatedStorage/Emotes/Defs/Beast Form

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, u5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local props = p1.props;

    return {
        Preview = 72385565295818,
        Cooldown = 15,
        Animation = 129750616972225,
        Stun = "Freeze",
        Limited = true,
        AuraEffect = true,
        Sounds = {},
        extraoptions = {
            Tail = {
                defaultenabled = true
            }
        },

        Startup = function(p8, p9, p10, p11, p12) -- Line: 26, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), script (copy), u5 (copy), props (copy)
            clean(u2, u6);

            if p12 and p12.interrupted then
                return;
            end;

            tick();
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p8, Accessory);
            local BeastEffect = u2:FindFirstChild("BeastEffect");

            if BeastEffect then
                BeastEffect:Destroy();
            end;

            local Accessory2 = Instance.new("Accessory");
            Accessory2.Name = "DismantleEffect";
            Accessory2:SetAttribute("EmoteEffect", true);
            Accessory2:SetAttribute("Custom", "BeastEffect");
            Accessory2:SetAttribute("EmoteAura", u6);
            Accessory2.Parent = u2;
            local BeastFormAura = script:FindFirstChild("BeastFormAura");

            if BeastFormAura then
                for _, child in pairs(BeastFormAura:GetChildren()) do
                    if child:IsA("BasePart") then
                        local v13 = u2:FindFirstChild(child.Name);

                        if v13 then
                            for _, child2 in pairs(child:GetChildren()) do
                                if child2:IsA("Attachment") or (child2:IsA("ParticleEmitter") or (child2:IsA("Beam") or (child2:IsA("Trail") or child2:IsA("PointLight")))) then
                                    local v14 = child2:Clone();
                                    v14.Parent = v13;
                                    v14:SetAttribute("LimitedAura", true);
                                    v14:SetAttribute("EmoteEffect", true);
                                    v14:SetAttribute("EmoteAura", u6);

                                    for _, descendant in pairs(v14:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("PointLight"))) then
                                            descendant:SetAttribute("LimitedAura", true);
                                            descendant:SetAttribute("EmoteEffect", true);
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            if u5:GetExtraOption("Tail") then
                local function dropTails() -- Line: 90
                    -- upvalues: u2 (ref)
                    for _, child in ipairs(u2:GetChildren()) do
                        if child:GetAttribute("BeastTails") then
                            child:Destroy();
                        end;
                    end;
                end;

                dropTails();
                local u15 = props.tails:Clone();
                u15:SetAttribute("BeastTails", true);
                u15.Parent = u2;
                u15.RootPart.Torso.Part1 = u2.Torso;
                u15:SetAttribute("EmoteEffect", true);
                u15:SetAttribute("EmoteAura", u6);
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://73100251351770";
                Animation.Parent = u15;
                local v16 = u15.AnimationController:LoadAnimation(Animation);
                v16.Looped = false;
                v16:Play();
                Accessory.Destroying:Once(function() -- Line: 114
                    -- upvalues: u15 (copy), u6 (ref), dropTails (copy), props (ref), u2 (ref)
                    if not u15.Parent or u15:GetAttribute("EmoteAura") ~= u6 then
                        return;
                    end;

                    dropTails();
                    local v17 = props.tails:Clone();
                    v17:SetAttribute("BeastTails", true);
                    v17.Parent = u2;
                    v17.RootPart.Torso.Part1 = u2.Torso;
                    v17:SetAttribute("EmoteEffect", true);
                    v17:SetAttribute("EmoteAura", u6);
                    local Animation2 = Instance.new("Animation");
                    Animation2.AnimationId = "rbxassetid://119426299039398";
                    Animation2.Parent = v17;
                    v17.AnimationController:LoadAnimation(Animation2):Play(0);
                end);
            end;

            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                AnimSent = 129750616972225,
                Character = u2,
                vfxName = u6,
                SpecificModule = script.VFX,
                RealBind = Accessory
            });
        end
    };
end;