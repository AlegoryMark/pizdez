-- ModuleScript: Ruthless
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Ruthless

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local emitAll = p1.emitAll;
    local ts = p1.ts;

    return {
        DontDisconnectMarkers = true,
        CutsceneData = {
            Anim = 126468024889342,
            From = "HumanoidRootPart",
            ActualPart = "camera",
            NoLerpAfter = true,
            Offset = CFrame.new() * CFrame.Angles(0, 3.141592653589793, 0),
            SpecificRig = script.Assets.CamRigWithLetterBox3
        },

        StartupFunction = function(p2) -- Line: 16, Name: StartupFunction
            -- upvalues: script (copy)
            local cleanup = p2.cleanup;
            local Char = p2.Char;
            local u3 = script.RealAssets.RuthlessCombo["Stone Wall"]:Clone();
            game.Debris:AddItem(u3, 5);
            table.insert(cleanup, u3);
            u3.Parent = workspace.Thrown;
            u3:SetAttribute("Owner", (tostring(Char)));
            u3:SetPrimaryPartCFrame(Char.PrimaryPart.CFrame * CFrame.new(0, 0, -0.25));
            local shared_sfx_ret = shared.sfx({
                SoundId = "rbxassetid://115070297337427",
                Volume = 4,
                Parent = u3.handle,
                RollOffMaxDistance = Char == game.Players.LocalPlayer.Character and 150 or 80
            });
            shared_sfx_ret:Play();
            table.insert(cleanup, shared_sfx_ret);
            local Animation = Instance.new("Animation");
            game.Debris:AddItem(Animation, 6);
            Animation.AnimationId = "rbxassetid://81929189800796";
            Animation.Parent = workspace.Thrown;
            table.insert(cleanup, Animation);
            local v4 = u3.AnimationController:LoadAnimation(Animation);
            v4:Play();
            local u5 = v4.Stopped:Connect(function() -- Line: 46
                -- upvalues: u3 (copy), Char (copy)
                if not (u3 and u3.Parent) then
                    return;
                end;

                u3:SetPrimaryPartCFrame(Char.PrimaryPart.CFrame * CFrame.new(0, 0, -4.5));
            end);
            task.delay(5, function() -- Line: 53
                -- upvalues: u5 (ref)
                if u5 then
                    return u5:Disconnect();
                end;
            end);
        end,

        ManualVfxMarkers = {
            punch = function(p6) -- Line: 61
                -- upvalues: script (copy), emitAll (copy)
                local cleanup = p6.cleanup;
                local Char = p6.Char;
                local v7;

                if Char:FindFirstChild("RuthlessComboPart") then
                    v7 = Char:FindFirstChild("RuthlessComboPart");
                else
                    v7 = script.RealAssets.RuthlessCombo.RuthlessComboPart:Clone();
                    game.Debris:AddItem(v7, 5);
                    table.insert(cleanup, v7);
                    v7.Parent = Char;
                    v7.CFrame = Char.PrimaryPart.CFrame * CFrame.new(0.115600586, 0.263999939, -3.45088959, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1);
                end;

                if not (v7 and v7.Parent) then
                    return;
                end;

                emitAll(v7, Char, {
                    Exclude = v7.BigHit
                });
            end,

            heavypunch = function(p8) -- Line: 88
                -- upvalues: script (copy), ts (copy)
                local _ = p8.cleanup;
                local Char = p8.Char;

                if Char:FindFirstChild("RuthlessComboPart") then
                    local v9 = script.RealAssets.RuthlessCombo.Wide:Clone();
                    v9.CFrame = Char.PrimaryPart.CFrame * CFrame.new(2, 0, -3.65) * CFrame.Angles(0, 1.5707963267948966, 0);
                    v9.Parent = workspace.Thrown;
                    game:GetService("Debris"):AddItem(v9, 5);

                    for _, descendant in pairs(v9:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.resizeparticle(descendant, 2);
                            descendant.Speed = NumberRange.new(descendant.Speed.Min * 1.85, descendant.Speed.Max * 1.85);
                            descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 0.5, descendant.Lifetime.Max * 0.5);
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount") * 2);
                        end;
                    end;

                    local v10 = nil;

                    for _, child in pairs(workspace.Thrown:GetChildren()) do
                        if tostring(child) == "Stone Wall" and child:GetAttribute("Owner") == tostring(Char) then
                            v10 = child;
                            break;
                        end;
                    end;

                    table.remove(p8.cleanup, table.find(p8.cleanup, v10));

                    for _, descendant in pairs(v10:GetDescendants()) do
                        if descendant:IsA("Motor6D") then
                            descendant:Destroy();
                        elseif descendant:IsA("MeshPart") then
                            task.delay(0.6, function() -- Line: 122
                                -- upvalues: descendant (copy), ts (ref)
                                if descendant and descendant.Parent then
                                    ts:Create(descendant, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                        Size = Vector3.new(0, 0, 0)
                                    }):Play();
                                end;
                            end);
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.Parent = descendant;
                            local v11 = Char.PrimaryPart.CFrame.lookVector * math.random(80, 120);
                            local math_random_ret = math.random(10, 30);
                            BodyVelocity.Velocity = v11 + Vector3.new(0, math_random_ret, 0) * Random.new():NextNumber(1.2, 1.35);
                            BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                            game.Debris:AddItem(BodyVelocity, Random.new():NextNumber(0.1, 0.2));
                            local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                            local math_random_ret2 = math.random(-10, 10);
                            local math_random_ret3 = math.random(-5, 5);
                            BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret2, math_random_ret3, math.random(-6, 6)) * Random.new():NextNumber(0.5, 1);
                            BodyAngularVelocity.MaxTorque = Vector3.new(2000000000, 2000000000, 2000000000);
                            BodyAngularVelocity.Parent = descendant;
                            game:service("Debris"):AddItem(BodyAngularVelocity, 0.15);
                        end;
                    end;
                end;
            end
        }
    };
end;