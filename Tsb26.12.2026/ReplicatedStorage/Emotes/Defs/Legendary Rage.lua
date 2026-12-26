-- ModuleScript: Legendary Rage
-- Path: ReplicatedStorage/Emotes/Defs/Legendary Rage

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, u6, p7) -- Line: 1
    local script = p1.script;
    local clean = p1.clean;
    local u8 = nil;
    u8 = {
        Animation = 71981732471365,
        CameraAnimation = 125611138121307,
        Looped = false,
        Limited = true,
        AuraEffect = true,
        Preview = 76345738491725,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,
        Sounds = {
            {
                SoundId = "rbxassetid://98573549588668",
                ParentTorso = true,
                Volume = 2,
                Looped = false,
                exclude = { p3 }
            }
        },

        Startup = function(p9, p10, p11, p12, p13) -- Line: 18, Name: Startup
            -- upvalues: clean (copy), u2 (copy), u6 (copy), script (copy), u8 (ref)
            clean(u2, u6);
            local TweenService = game:GetService("TweenService");
            local HttpService = game:GetService("HttpService");
            local Debris = game:GetService("Debris");
            local u14 = script.VFX.RealAssets["Legendary Rage"];
            local u15 = {
                HRP = "HumanoidRootPart"
            };
            local u16 = false;

            local function grantEndAura(p17) -- Line: 28
                -- upvalues: u16 (ref), u14 (copy), u15 (copy), TweenService (copy), Debris (copy)
                if u16 then
                    return;
                end;

                u16 = true;
                local EndAura = u14:FindFirstChild("EndAura");
                local v18;

                if EndAura then
                    v18 = EndAura:FindFirstChild("Aura");
                else
                    v18 = EndAura;
                end;

                if not v18 then
                    return;
                end;

                local Model = Instance.new("Model");
                Model.Name = "LegendaryRageAura";
                Model:SetAttribute("EmoteEffect", true);
                Model:SetAttribute("LimitedAura", true);
                Model:SetAttribute("EmoteAura", "Legendary Rage");

                for _, child in ipairs(v18:GetChildren()) do
                    local v19 = u15[child.Name] or child.Name;
                    local v20 = child:IsA("BasePart") and EndAura:FindFirstChild(v19);
                    local v21 = p17:FindFirstChild(v19);

                    if v20 and (v21 and v21:IsA("BasePart")) then
                        local v22 = v20.CFrame:ToObjectSpace(child.CFrame);
                        local v23 = child:Clone();
                        v23.Anchored = false;
                        v23.CanCollide = false;
                        v23.CanQuery = false;
                        v23.CanTouch = false;
                        v23.Massless = true;
                        v23.CFrame = v21.CFrame * v22;
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = v21;
                        Weld.Part1 = v23;
                        Weld.C0 = v22;
                        Weld.Parent = v23;
                        v23.Parent = Model;
                    end;
                end;

                Model.Parent = p17;
                local u24 = Model:FindFirstChildWhichIsA("BasePart");

                if u24 then
                    u24 = shared.sfx({
                        Name = "LegendaryRageAuraLoop",
                        SoundId = "rbxassetid://134892484803571",
                        Looped = true,
                        Volume = 0,
                        RollOffMaxDistance = 60,
                        Parent = u24
                    });
                end;

                if u24 then
                    u24:Play();
                    TweenService:Create(u24, TweenInfo.new(1.5), {
                        Volume = 0.15
                    }):Play();
                end;

                task.delay(120, function() -- Line: 74
                    -- upvalues: u24 (copy), TweenService (ref), Debris (ref)
                    if u24 and u24.Parent then
                        TweenService:Create(u24, TweenInfo.new(4), {
                            Volume = 0
                        }):Play();
                        Debris:AddItem(u24, 4);
                    end;
                end);
            end;

            local function releaseSound(p25, p26) -- Line: 81
                -- upvalues: TweenService (copy), Debris (copy)
                for i = #p26, 1, -1 do
                    local v27 = p26[i];
                    local v28;

                    if typeof(v27) == "Instance" and (v27:IsA("Sound") and (v27.SoundId == "rbxassetid://98573549588668" and v27:IsDescendantOf(p25))) then
                        table.remove(p26, i);
                        TweenService:Create(v27, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 0, false, 0.3), {
                            Volume = 0
                        }):Play();
                        Debris:AddItem(v27, 2.3);
                        v28 = i;
                    else
                        v28 = i;
                    end;
                end;
            end;

            local function watchEnd(p29, p30, p31, p32) -- Line: 91
                -- upvalues: grantEndAura (copy), releaseSound (copy)
                local v33 = os.clock() + 3;

                while (p30.Length <= 0 or not p30.IsPlaying) and (p31.Parent == p29 and os.clock() < v33) do
                    task.wait();
                end;

                local Length = p30.Length;

                if Length <= 0 then
                    return;
                end;

                while p31.Parent == p29 and p30.IsPlaying do
                    if p30.TimePosition >= Length - 0.3 then
                        grantEndAura(p29);
                        releaseSound(p29, p32);

                        return;
                    end;

                    task.wait(0.05);
                end;
            end;

            function u8.EndState(p34) -- Line: 107
                -- upvalues: grantEndAura (copy), u2 (ref), u16 (ref)
                if p34 then
                    grantEndAura(u2);

                    return;
                end;

                u16 = true;
            end;

            p10.Looped = false;
            p10.Priority = Enum.AnimationPriority.Action4;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_LegendaryRage_" .. HttpService:GenerateGUID(false);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory.Parent = u2;
            table.insert(p9, Accessory);
            game:GetService("CollectionService"):AddTag(Accessory, "emoteendstuff" .. u2.Name);
            local Torso = u2:FindFirstChild("Torso");

            if Torso then
                local u35 = nil;
                u35 = Torso.ChildAdded:Connect(function(p36) -- Line: 125
                    -- upvalues: u35 (ref)
                    if p36:IsA("Sound") and p36.SoundId == "rbxassetid://98573549588668" then
                        u35:Disconnect();
                        p36.RollOffMode = Enum.RollOffMode.InverseTapered;
                        p36.RollOffMinDistance = 40;
                        p36.RollOffMaxDistance = 160;
                    end;
                end);
                table.insert(p9, u35);
                task.delay(3, function() -- Line: 134
                    -- upvalues: u35 (ref)
                    if u35.Connected then
                        u35:Disconnect();
                    end;
                end);
            end;

            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Legendary Rage",
                AnimSent = 71981732471365,
                Character = u2,
                RealBind = Accessory
            });
            task.spawn(watchEnd, u2, p10, Accessory, p9);
        end
    };

    return u8;
end;