-- ModuleScript: Demon King
-- Path: ReplicatedStorage/Emotes/Defs/Demon King

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, p7) -- Line: 1
    local script = p1.script;
    local u8 = nil;
    u8 = {
        Animation = 104148487735403,
        CameraAnimation = 106395142029223,
        Looped = false,
        Limited = true,
        AuraEffect = true,
        Preview = 135684914079277,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(p9, u10, p11, p12, u13) -- Line: 14, Name: Startup
            -- upvalues: u2 (copy), script (copy), u8 (ref)
            local RunService = game:GetService("RunService");
            local HttpService = game:GetService("HttpService");

            local function isInterruption(p14) -- Line: 17
                if p14.Name == "CancelEmote" or (p14.Name == "CancelEmote2" or p14.Name == "Ragdoll") then
                    return true;
                end;

                local v15;

                if p14.Name == "Freeze" or p14.Name == "Slowed" then
                    local v16 = p14:GetAttribute("DontInterrupt") or p14:GetAttribute("DontInterupt");
                    v15 = not v16;
                else
                    v15 = false;
                end;

                return v15;
            end;

            u10.Looped = false;
            u10.Priority = Enum.AnimationPriority.Action4;
            local u17 = HttpService:GenerateGUID(false);
            local DemonKingState = u2:FindFirstChild("DemonKingState");

            if DemonKingState then
                DemonKingState:Destroy();
            end;

            local Folder = Instance.new("Folder");
            Folder.Name = "DemonKingState";
            Folder:SetAttribute("SessionId", u17);
            Folder:SetAttribute("Outcome", "Playing");
            Folder:SetAttribute("AudioActive", true);
            Folder.Parent = u2;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_DemonKing_" .. u17;
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("DemonKingSession", u17);
            Accessory.Parent = u2;
            table.insert(p9, Accessory);
            game:GetService("CollectionService"):AddTag(Accessory, "emoteendstuff" .. u2.Name);
            local u18 = u2:FindFirstChildOfClass("Humanoid");
            local u19 = {};
            local TimePosition = u10.TimePosition;
            local math_max_ret = math.max(u10.Speed, 0.01);
            local os_clock_ret = os.clock();
            local Speed = u10.Speed;

            local function connect(p20, p21) -- Line: 43
                -- upvalues: u19 (copy)
                table.insert(u19, p20:Connect(p21));
            end;

            local function stopAudio(p22) -- Line: 44
                -- upvalues: Folder (copy)
                if not Folder.Parent then
                    return;
                end;

                Folder:SetAttribute("StopReason", p22);
                Folder:SetAttribute("AudioActive", false);

                if Folder:GetAttribute("Outcome") == "Playing" then
                    Folder:SetAttribute("Outcome", "Cancelled");
                end;
            end;

            local u23 = false;

            local function awardWings() -- Line: 51
                -- upvalues: u2 (ref), u23 (ref), script (ref), u17 (copy)
                local Torso = u2:FindFirstChild("Torso");

                if u23 or not Torso then
                    return;
                end;

                u23 = true;
                local v24 = script.VFX.RealAssets["Demon King"].Wings:Clone();
                v24.Name = "DemonKingWings";
                v24:SetAttribute("DemonKingPersistent", true);
                v24:SetAttribute("SessionId", u17);
                v24:SetAttribute("CompletedAt", workspace:GetServerTimeNow());
                v24:SetAttribute("EmoteAura", "Demon King");
                v24:SetPrimaryPartCFrame(Torso.CFrame);

                for _, descendant in v24:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Anchored = false;
                        descendant.CanCollide = false;
                        descendant.CanTouch = false;
                        descendant.CanQuery = false;
                        descendant.Massless = true;
                    elseif descendant:IsA("Beam") then
                        descendant.Width0 = descendant:GetAttribute("Width0") or descendant.Width0;
                        descendant.Width1 = descendant:GetAttribute("Width1") or descendant.Width1;
                        descendant.Enabled = true;
                    elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                        descendant.Enabled = true;
                    end;
                end;

                v24.PrimaryPart.TorsoWeld.Part0 = Torso;
                local DemonKingWings = u2:FindFirstChild("DemonKingWings");

                if DemonKingWings then
                    DemonKingWings:Destroy();
                end;

                v24.Parent = u2;
            end;

            function u8.EndState(p25) -- Line: 78
                -- upvalues: awardWings (copy), u23 (ref)
                if p25 then
                    awardWings();

                    return;
                end;

                u23 = true;
            end;

            local u26 = RunService.Heartbeat:Connect(function() -- Line: 85
                -- upvalues: Folder (copy), u10 (copy), TimePosition (ref), os_clock_ret (ref), Speed (ref), math_max_ret (ref)
                if Folder:GetAttribute("Outcome") == "Playing" and u10.IsPlaying then
                    local TimePosition2 = u10.TimePosition;
                    local os_clock_ret2 = os.clock();
                    TimePosition = TimePosition2;
                    os_clock_ret = os_clock_ret2;
                    Speed = u10.Speed;

                    if u10.Speed > 0 then
                        math_max_ret = u10.Speed;
                    end;
                end;
            end);
            table.insert(u19, u26);
            table.insert(u19, u10.Stopped:Connect(function() -- Line: 92
                -- upvalues: u26 (ref), Folder (copy), u13 (copy), TimePosition (ref), u10 (copy), os_clock_ret (ref), Speed (ref), u18 (copy), stopAudio (copy), awardWings (copy), math_max_ret (ref)
                u26:Disconnect();

                if Folder:GetAttribute("Outcome") ~= "Playing" then
                    return;
                end;

                local v27 = u13 and u13.interrupted;
                local math_max_ret2 = math.max(TimePosition, u10.TimePosition);
                local v28 = os.clock() - os_clock_ret;
                local v29 = math_max_ret2 + math.min(v28, 2) * math.max(Speed, 0);

                if type(v27) == "string" or not (u18 and (u18.Health > 0 and v29 >= 13.530000000000001)) then
                    stopAudio(type(v27) == "string" and v27 and v27 or "Interrupted");

                    return;
                end;

                awardWings();
                Folder:SetAttribute("Outcome", "Completed");
                Folder:SetAttribute("CompletedAt", workspace:GetServerTimeNow());
                task.delay(math.max(0, 16 - TimePosition) / math_max_ret + 1, function() -- Line: 106
                    -- upvalues: Folder (ref)
                    if Folder.Parent then
                        Folder:SetAttribute("AudioActive", false);
                    end;
                end);
            end));
            table.insert(u19, Accessory.Destroying:Connect(function() -- Line: 110
                -- upvalues: Folder (copy), stopAudio (copy)
                task.defer(function() -- Line: 111
                    -- upvalues: Folder (ref), stopAudio (ref)
                    if Folder.Parent and Folder:GetAttribute("Outcome") == "Playing" then
                        stopAudio("Cancelled");
                    end;
                end);
            end));
            table.insert(u19, u2.ChildAdded:Connect(function(p30) -- Line: 115
                -- upvalues: stopAudio (copy)
                local v31;

                if p30.Name == "CancelEmote" or (p30.Name == "CancelEmote2" or p30.Name == "Ragdoll") then
                    v31 = true;
                elseif p30.Name == "Freeze" or p30.Name == "Slowed" then
                    local v32 = p30:GetAttribute("DontInterrupt") or p30:GetAttribute("DontInterupt");
                    v31 = not v32;
                else
                    v31 = false;
                end;

                if v31 then
                    stopAudio(p30.Name);
                end;
            end));

            if u18 then
                local Health = u18.Health;
                table.insert(u19, u18.HealthChanged:Connect(function(p33) -- Line: 120
                    -- upvalues: Health (ref), stopAudio (copy)
                    if p33 < Health then
                        stopAudio("Damage");
                    end;

                    Health = p33;
                end));
                table.insert(u19, u18.Died:Connect(function() -- Line: 124
                    -- upvalues: stopAudio (copy), u2 (ref), Folder (copy)
                    stopAudio("Death");
                    local DemonKingWings = u2:FindFirstChild("DemonKingWings");

                    if DemonKingWings then
                        DemonKingWings:Destroy();
                    end;

                    Folder:Destroy();
                end));
            end;

            table.insert(u19, u2.Destroying:Connect(function() -- Line: 131
                -- upvalues: Folder (copy)
                Folder:Destroy();
            end));
            table.insert(u19, u2.AncestryChanged:Connect(function() -- Line: 132
                -- upvalues: u2 (ref), Folder (copy)
                if not u2:IsDescendantOf(workspace) then
                    local DemonKingWings = u2:FindFirstChild("DemonKingWings");

                    if DemonKingWings then
                        DemonKingWings:Destroy();
                    end;

                    Folder:Destroy();
                end;
            end));
            table.insert(u19, Folder.Destroying:Connect(function() -- Line: 139
                -- upvalues: u19 (copy)
                for _, v in u19 do
                    v:Disconnect();
                end;
            end));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Demon King",
                AnimSent = 104148487735403,
                Character = u2,
                RealBind = Accessory,
                LifecycleState = Folder,
                SessionId = u17
            });
        end,

        PerspectiveSounds = {
            Cutscene = {
                SoundId = "rbxassetid://136521116747876"
            },
            Outside = {
                SoundId = "rbxassetid://121305663085079"
            }
        }
    };

    return u8;
end;