-- ModuleScript: Final Stand
-- Path: ReplicatedStorage/Emotes/Defs/Final Stand

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local u8 = nil;
    u8 = {
        Cooldown = 20,
        Limited = true,
        AuraEffect = true,
        Preview = 109527502104358,
        Animation = 113876851900426,
        Stun = "Freeze",
        Sounds = {},

        Startup = function(p9, p10, p11) -- Line: 17, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), script (copy), u8 (ref)
            clean(u2, u6);
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory.Parent = u2;
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p9, Accessory);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                AnimSent = 113876851900426,
                Character = u2,
                vfxName = u6,
                SpecificModule = script.VFX,
                RealBind = Accessory
            });
            local u12 = false;

            local function give() -- Line: 38
                -- upvalues: u12 (ref), u2 (ref), u6 (ref), script (ref)
                if u12 then
                    return;
                end;

                u12 = true;
                local u13 = {};

                for i, v in pairs({ "rbxassetid://112446641141594", "rbxassetid://98080224862986" }) do
                    local shared_sfx_ret = shared.sfx({
                        Name = "CrushEmoteAmbience",
                        Looped = true,
                        SoundId = v,
                        Parent = u2.Torso,
                        Volume = i == 2 and 0.3 or 1
                    });
                    shared_sfx_ret:Play();
                    shared_sfx_ret:SetAttribute("EmoteAura", u6);
                    table.insert(u13, shared_sfx_ret);
                end;

                task.delay(60, function() -- Line: 61
                    -- upvalues: u13 (copy)
                    for _, v in pairs(u13) do
                        if v and v.Parent then
                            game:GetService("TweenService"):Create(v, TweenInfo.new(0.5), {
                                Volume = 0
                            }):Play();
                            task.delay(0.75, function() -- Line: 66
                                -- upvalues: v (copy)
                                if v and v.Parent then
                                    v:Destroy();
                                end;
                            end);
                        end;
                    end;
                end);
                local v14 = u2;
                local v15 = script.VFX.VfxMods.FS.vfx.Aura:Clone();

                for _, child in pairs(v15:GetChildren()) do
                    local v16 = v14:FindFirstChild(child.Name);

                    if v16 then
                        local v17 = child;

                        for _, child2 in pairs(child:GetChildren()) do
                            if v17.Name == "HumanoidRootPart" then
                                v16 = v14.Torso;
                            end;

                            if child2:IsA("ParticleEmitter") then
                                child2.LockedToPart = true;
                            end;

                            child2.Parent = v16;
                            child2:SetAttribute("LimitedAura", true);
                            child2:SetAttribute("EmoteAura", u6);
                        end;
                    end;
                end;

                v15:Destroy();
            end;

            function u8.EndState(p18) -- Line: 97
                -- upvalues: give (copy), u12 (ref)
                if p18 then
                    give();

                    return;
                end;

                u12 = true;
            end;

            task.delay(9, function() -- Line: 104
                -- upvalues: Accessory (copy), u2 (ref), give (copy)
                if Accessory.Parent and workspace.Live:FindFirstChild((tostring(u2))) then
                    give();
                end;
            end);
        end
    };

    return u8;
end;