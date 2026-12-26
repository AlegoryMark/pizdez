-- ModuleScript: Over Heaven
-- Path: ReplicatedStorage/Emotes/Defs/Over Heaven

-- Decompiled with Potassium's decompiler.

return function(p1, u2, u3, p4, p5, u6, p7) -- Line: 1
    local _ = p1.script;
    local clean = p1.clean;

    return {
        Animation = 125313364273402,
        Looped = false,
        Limited = true,
        AuraEffect = true,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(p8, u9, p10, p11, p12) -- Line: 13, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), u3 (copy)
            clean(u2, u6);
            local HttpService = game:GetService("HttpService");
            u9.Looped = false;
            u9.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_OverHeaven_" .. HttpService:GenerateGUID(false);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory.Parent = u2;
            table.insert(p8, Accessory);
            game:GetService("CollectionService"):AddTag(Accessory, "emoteendstuff" .. u2.Name);

            if not u2:FindFirstChild("HideWeapon") then
                for _, child in ipairs(u2:GetChildren()) do
                    if child:GetAttribute("ZombieWeapon") then
                        local shared_cfolder_ret = shared.cfolder({
                            Name = "HideWeapon",
                            Parent = u2
                        });
                        game:GetService("CollectionService"):AddTag(shared_cfolder_ret, "emotestun" .. (u3 or u2).Name);
                        table.insert(p8, shared_cfolder_ret);
                        break;
                    end;
                end;
            end;

            task.spawn(function() -- Line: 37
                -- upvalues: u9 (copy), u2 (ref), u6 (ref)
                local RunService = game:GetService("RunService");
                local v13 = 0;

                while u9.IsPlaying do
                    v13 = u9.TimePosition;

                    if u9.Length > 0 and u9.Length - 0.1 <= v13 then
                        break;
                    end;

                    RunService.Heartbeat:Wait();
                end;

                if u9.Length <= 0 or (v13 < u9.Length - 0.5 or not u2:IsDescendantOf(workspace)) then
                    return;
                end;

                local Actor = game.ReplicatedStorage.Emotes.VFX.RealAssets["Over Heaven"]:FindFirstChild("Actor");
                local v14 = Actor and Actor:FindFirstChild("DioOH") and Actor.DioOH:FindFirstChild("OverHeavenAura");

                if v14 then
                    local v15 = v14:Clone();

                    for _, descendant in ipairs(v15:GetDescendants()) do
                        if descendant:IsA("JointInstance") then
                            local v16 = descendant.Part0 and u2:FindFirstChild(descendant.Part0.Name);

                            if v16 and v16:IsA("BasePart") then
                                descendant.Part0 = v16;
                            elseif descendant.Parent then
                                descendant.Parent:Destroy();
                            end;
                        elseif descendant:IsA("BasePart") then
                            descendant.Anchored = false;
                            descendant.CanCollide = false;
                            descendant.CanQuery = false;
                            descendant.CanTouch = false;
                            descendant.Massless = true;
                        end;
                    end;

                    v15:SetAttribute("EmoteAura", u6);
                    v15.Parent = u2;
                end;
            end);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Over Heaven",
                AnimSent = 125313364273402,
                Character = u2,
                RealBind = Accessory
            });
            task.spawn(function() -- Line: 74
                -- upvalues: u9 (copy)
                local RunService = game:GetService("RunService");
                local v17 = nil;

                while u9.IsPlaying do
                    local TimePosition = u9.TimePosition;

                    if TimePosition >= 10.416666666666666 then
                        if v17 and math.abs(u9.Speed - v17 * 0.7444444444444445) < 0.001 then
                            u9:AdjustSpeed(v17);

                            return;
                        end;

                        break;
                    end;

                    if not (v17 or (TimePosition < 7.766666666666667 or u9.Speed <= 0)) then
                        v17 = u9.Speed;
                        u9:AdjustSpeed(v17 * 0.7444444444444445);
                    end;

                    RunService.Heartbeat:Wait();
                end;
            end);
        end
    };
end;