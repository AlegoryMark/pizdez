-- ModuleScript: Jujutsu Walk
-- Path: ReplicatedStorage/Emotes/Defs/Jujutsu Walk

-- Decompiled with Potassium's decompiler.

return function(p1, u2, p3, p4, p5, p6, u7) -- Line: 1
    return {
        Animation = 74063579300430,
        Idle = 135796074930122,
        Looped = false,
        Stun = "Slowed",
        StunAttribute = 2,
        HideWeapon = true,
        Sounds = { {
                SoundId = "rbxassetid://71040381122753",
                ParentTorso = true,
                Volume = 1,
                Looped = false
            } },

        Startup = function(u8, u9, p10, p11, u12) -- Line: 13, Name: Startup
            -- upvalues: u2 (copy), u7 (copy)
            local u13 = u2:FindFirstChildOfClass("Humanoid");
            local HumanoidRootPart = u2:FindFirstChild("HumanoidRootPart");

            if not (u13 and (HumanoidRootPart and not u12.interrupted)) then
                return;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            Accessory:SetAttribute("StartedAt", workspace:GetServerTimeNow());
            local RemoteEvent = Instance.new("RemoteEvent");
            RemoteEvent.Name = "MovementIntent";
            RemoteEvent.Parent = Accessory;
            table.insert(u8, Accessory);
            Accessory.Parent = u2;
            local u14 = {};
            local u15 = nil;
            local u16 = nil;
            local u17 = false;
            local u18 = false;
            local u19 = false;
            local u20 = false;
            local PlayerFromCharacter = game.Players:GetPlayerFromCharacter(u2);
            local Accessory2 = Instance.new("Accessory");
            Accessory2.Name = "Freeze";
            Accessory2:SetAttribute("DontInterrupt", true);
            Accessory2:SetAttribute("NoStop", true);
            Accessory2:SetAttribute("EmoteProperty", true);
            table.insert(u8, Accessory2);
            Accessory2.Parent = u2;

            local function alive() -- Line: 45
                -- upvalues: u17 (ref), u12 (copy), Accessory (copy), u2 (ref)
                local v21 = not (u17 or u12.interrupted);

                if v21 then
                    if Accessory.Parent == u2 then
                        v21 = u2:IsDescendantOf(workspace);
                    else
                        v21 = false;
                    end;
                end;

                return v21;
            end;

            local function connect(p22, p23) -- Line: 48
                -- upvalues: u14 (copy), u8 (copy)
                local v24 = p22:Connect(p23);
                table.insert(u14, v24);
                table.insert(u8, v24);

                return v24;
            end;

            local function finish() -- Line: 54
                -- upvalues: u17 (ref), u14 (copy), Accessory2 (copy), u9 (copy), u16 (ref), u15 (ref)
                if u17 then
                    return;
                end;

                u17 = true;

                for _, v in ipairs(u14) do
                    v:Disconnect();
                end;

                Accessory2:Destroy();

                if u9.IsPlaying then
                    u9:Stop(0.15);
                end;

                if u16 then
                    u16:Stop(0.15);
                end;

                if u15 and u15.IsPlaying then
                    u15:Stop(0.15);
                end;
            end;

            local v25 = Accessory.Destroying:Connect(finish);
            table.insert(u14, v25);
            table.insert(u8, v25);
            local v26 = u2.Destroying:Connect(function() -- Line: 74
                -- upvalues: finish (copy), Accessory (copy)
                finish();

                if Accessory.Parent then
                    Accessory:Destroy();
                end;
            end);
            table.insert(u14, v26);
            table.insert(u8, v26);
            local v28 = u13.Died:Connect(function() -- Line: 80
                -- upvalues: u17 (ref), u12 (copy), Accessory (copy), u2 (ref), finish (copy)
                local v27 = not (u17 or u12.interrupted);

                if v27 then
                    if Accessory.Parent == u2 then
                        v27 = u2:IsDescendantOf(workspace);
                    else
                        v27 = false;
                    end;
                end;

                if v27 then
                    u12();
                end;

                finish();
            end);
            table.insert(u14, v28);
            table.insert(u8, v28);

            local function setMoving(p29) -- Line: 87
                -- upvalues: u18 (ref), u17 (ref), u12 (copy), Accessory (copy), u2 (ref), u19 (ref), Accessory2 (copy), u16 (ref), u15 (ref)
                if u18 then
                    local v30 = not (u17 or u12.interrupted);

                    if v30 then
                        if Accessory.Parent == u2 then
                            v30 = u2:IsDescendantOf(workspace);
                        else
                            v30 = false;
                        end;
                    end;

                    if v30 and u19 ~= p29 then
                        u19 = p29;

                        if p29 then
                            Accessory2.Parent = nil;
                            u16:Play(0.15, 1, 1);
                            u15:AdjustWeight(0.001, 0.15);

                            return;
                        end;

                        Accessory2.Parent = u2;
                        u16:Stop(0.15);
                        u15:AdjustWeight(1, 0.15);
                    end;
                end;
            end;

            local v34 = RemoteEvent.OnServerEvent:Connect(function(p31, p32) -- Line: 102
                -- upvalues: PlayerFromCharacter (copy), u17 (ref), u12 (copy), Accessory (copy), u2 (ref), u20 (ref), setMoving (copy)
                if p31 == PlayerFromCharacter and typeof(p32) == "boolean" then
                    local v33 = not (u17 or u12.interrupted);

                    if v33 then
                        if Accessory.Parent == u2 then
                            v33 = u2:IsDescendantOf(workspace);
                        else
                            v33 = false;
                        end;
                    end;

                    if v33 then
                        u20 = p32;
                        setMoving(p32);
                    end;
                end;
            end);
            table.insert(u14, v34);
            table.insert(u8, v34);
            local v36 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 109
                -- upvalues: u17 (ref), u12 (copy), Accessory (copy), u2 (ref), finish (copy), u18 (ref), u15 (ref), PlayerFromCharacter (copy), u20 (ref), u13 (copy), setMoving (copy)
                local v35 = not (u17 or u12.interrupted);

                if v35 then
                    if Accessory.Parent == u2 then
                        v35 = u2:IsDescendantOf(workspace);
                    else
                        v35 = false;
                    end;
                end;

                if not v35 then
                    finish();

                    return;
                end;

                if not (u18 and u15.IsPlaying) then
                    return;
                end;

                if not PlayerFromCharacter then
                    u20 = u13.MoveDirection.Magnitude > 0.01;
                end;

                setMoving(u20);
            end);
            table.insert(u14, v36);
            table.insert(u8, v36);
            local v41 = u9.Stopped:Connect(function() -- Line: 122
                -- upvalues: u17 (ref), u12 (copy), Accessory (copy), u2 (ref), u15 (ref), u7 (ref), u16 (ref), u8 (copy), u18 (ref), setMoving (copy), u20 (ref), HumanoidRootPart (copy)
                local v37 = not (u17 or u12.interrupted);

                if v37 then
                    if Accessory.Parent == u2 then
                        v37 = u2:IsDescendantOf(workspace);
                    else
                        v37 = false;
                    end;
                end;

                if not v37 then
                    return;
                end;

                task.defer(function() -- Line: 126
                    -- upvalues: u17 (ref), u12 (ref), Accessory (ref), u2 (ref), u15 (ref), u7 (ref), u16 (ref), u8 (ref), u18 (ref), setMoving (ref), u20 (ref), HumanoidRootPart (ref)
                    local v38 = not (u17 or u12.interrupted);

                    if v38 then
                        if Accessory.Parent == u2 then
                            v38 = u2:IsDescendantOf(workspace);
                        else
                            v38 = false;
                        end;
                    end;

                    if not v38 then
                        return;
                    end;

                    u15 = u7(135796074930122);
                    u16 = u7(100655233810199);
                    local v39 = not (u17 or u12.interrupted);

                    if v39 then
                        if Accessory.Parent == u2 then
                            v39 = u2:IsDescendantOf(workspace);
                        else
                            v39 = false;
                        end;
                    end;

                    if not v39 then
                        return;
                    end;

                    if typeof(u15) ~= "Instance" or typeof(u16) ~= "Instance" then
                        u12();

                        return;
                    end;

                    u15.Looped = true;
                    u16.Looped = true;
                    u15.Priority = Enum.AnimationPriority.Action;
                    u16.Priority = Enum.AnimationPriority.Action2;
                    table.insert(u8, u16);
                    u18 = true;
                    Accessory:SetAttribute("Activated", true);
                    setMoving(u20);

                    for _, v in ipairs({ 94738335938474, 89100191063249, 128603489978470 }) do
                        local v40 = not (u17 or u12.interrupted);

                        if v40 then
                            if Accessory.Parent == u2 then
                                v40 = u2:IsDescendantOf(workspace);
                            else
                                v40 = false;
                            end;
                        end;

                        if not v40 then
                            break;
                        end;

                        local Sound = Instance.new("Sound");
                        Sound.Name = "EmoteSFX";
                        Sound.SoundId = "rbxassetid://" .. v;
                        Sound.Volume = 0.5;
                        Sound.Looped = true;
                        Sound.RollOffMaxDistance = 85;
                        Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                        Sound:SetAttribute("EmoteProperty", true);
                        table.insert(u8, Sound);
                        Sound.Parent = u2:FindFirstChild("Torso") or HumanoidRootPart;
                        Sound:Play();
                    end;
                end);
            end);
            table.insert(u14, v41);
            table.insert(u8, v41);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Jujutsu Walk",
                AnimSent = 74063579300430,
                Character = u2,
                RealBind = Accessory
            });
        end
    };
end;