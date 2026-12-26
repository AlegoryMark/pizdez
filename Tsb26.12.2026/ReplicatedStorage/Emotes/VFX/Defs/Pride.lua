-- ModuleScript: Pride
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Pride

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;

    return {
        StartupFunction = function(u2) -- Line: 4, Name: StartupFunction
            -- upvalues: script (copy)
            local Char = u2.Char;
            local PrimaryPart = u2.Char.PrimaryPart;
            local cleanup = u2.cleanup;
            local Pride = script.RealAssets.Pride;
            local u3 = {
                Text = CFrame.new(-1.50000036, -0.225896835, 0.129238129, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                Symbol = CFrame.new(
                    0.1771698,
                    -3,
                    -0.999992371,
                    0.99999994,
                    -2.48277008e-8,
                    0,
                    2.4827699e-8,
                    1,
                    8.72372894e-8,
                    0,
                    -8.72372894e-8,
                    0.99999994
                ),
                Lines = CFrame.new(0.0299999993, -1.18527019, -0.107999802, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                Head = CFrame.new(0, 1.5, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
                LinesTwo = CFrame.new(
                    -1.67300415,
                    -0.711456299,
                    0.0506057739,
                    0.99999994,
                    3.17196898e-13,
                    0.0000116825104,
                    -3.17198335e-13,
                    1,
                    1.22687085e-13,
                    -0.0000116825104,
                    -1.22690798e-13,
                    0.99999994
                )
            };

            local function u5(p4) -- Line: 18
                -- upvalues: u3 (copy), PrimaryPart (copy)
                if p4:IsA("Model") and p4.PrimaryPart then
                    p4 = p4.PrimaryPart;
                end;

                if p4:IsA("Part") or p4:IsA("MeshPart") and u3[tostring(p4)] then
                    p4.Anchored = false;
                    p4.Massless = true;
                    p4.CanCollide = false;
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = PrimaryPart;
                    Weld.Part1 = p4;
                    Weld.C0 = u3[p4.Name];
                    Weld.Parent = p4;
                end;
            end;

            local function u8(p6) -- Line: 36
                -- upvalues: u2 (copy), Char (copy), cleanup (copy), u5 (copy)
                local u7 = p6:Clone();
                table.insert(u2.cleanup, u7);

                if p6.Name ~= "Text" and p6.Name ~= "LinesTwo" then
                    task.delay(5, function() -- Line: 41
                        -- upvalues: u7 (copy)
                        if u7 and u7.Parent then
                            u7:Destroy("");
                        end;
                    end);
                end;

                u7.Parent = p6.Name == "Text" and Char or workspace.Thrown;

                if p6.Name ~= "Text" and p6.Name ~= "LinesTwo" then
                    table.insert(cleanup, u7);
                end;

                if tostring(p6) ~= "SteamArm" then
                    u5(u7);
                end;

                return u7;
            end;

            local u9 = u8(Pride.Lines);

            local function _(p10, u11) -- Line: 63
                -- upvalues: u2 (copy)
                task.delay(p10 + 0.15, function() -- Line: 64
                    -- upvalues: u2 (ref), u11 (copy)
                    if not (u2.EmoteBind and u2.EmoteBind.Parent) then
                        return;
                    end;

                    u11();
                end);
            end;

            local TweenService = game:GetService("TweenService");
            local u12 = false;
            local u13 = nil;

            local function u14() -- Line: 78
                -- upvalues: u12 (ref), u9 (copy), TweenService (copy), u13 (ref)
                if not u12 then
                    u12 = true;

                    if u9 then
                        TweenService:Create(u9.BeamUp, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            CFrame = lastpos
                        }):Play();
                        TweenService:Create(u9.PointLight, TweenInfo.new(0.5), {
                            Brightness = 0
                        }):Play();

                        for _, descendant in pairs(u9:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    TextureSpeed = 0.175
                                }):Play();
                                TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                    Width0 = 0
                                }):Play();
                                TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                    Width1 = 0
                                }):Play();
                                TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                    Brightness = 0
                                }):Play();
                            end;
                        end;
                    end;

                    if u13 then
                        for _, descendant in pairs(u13:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                    TimeScale = 0.75
                                }):Play();
                            end;
                        end;
                    end;
                end;
            end;

            local function u16() -- Line: 108
                -- upvalues: u2 (copy), u14 (copy), u8 (copy), Pride (copy)
                if not (u2.EmoteBind and u2.EmoteBind.Parent) then
                    return u14();
                end;

                local u15 = u8(Pride.Text);
                local EmoteBind = u2.EmoteBind;

                if EmoteBind then
                    EmoteBind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 116
                        -- upvalues: EmoteBind (copy), u15 (copy)
                        if not EmoteBind.Parent then
                            game:GetService("Debris"):AddItem(u15, 0);
                        end;
                    end);

                    if not EmoteBind.Parent then
                        game:GetService("Debris"):AddItem(u15, 0);
                    end;
                else
                    game:GetService("Debris"):AddItem(u15, 0);
                end;

                for _, descendant in pairs(u15:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDelay") then
                        task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 130
                            -- upvalues: descendant (copy)
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            task.delay(5, function() -- Line: 132
                                -- upvalues: descendant (ref)
                                if not (descendant and descendant.Parent) then
                                    return;
                                end;

                                descendant.TimeScale = 0;
                            end);
                        end);
                    end;
                end;
            end;

            task.delay(1.3399999999999999, function() -- Line: 64
                -- upvalues: u2 (copy), u16 (copy)
                if not (u2.EmoteBind and u2.EmoteBind.Parent) then
                    return;
                end;

                u16();
            end);
            u9.Floor.CFrame = PrimaryPart.CFrame * CFrame.new(0.0299999993, -2.8024292, -0.108000003, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            u9.BeamUp.CFrame = CFrame.new(0, 8.388, 0);
            u9.PointLight.Brightness = 10;
            local v17 = u8(Pride.Symbol);

            for _, descendant in pairs(v17:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant:GetAttribute("EmitDelay") then
                    task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 154
                        -- upvalues: descendant (copy)
                        if descendant:GetAttribute("EmitDuration") then
                            task.spawn(function() -- Line: 156
                                -- upvalues: descendant (ref)
                                descendant.Enabled = true;
                                task.wait(descendant:GetAttribute("EmitDuration"));
                                descendant.Enabled = false;
                            end);
                        end;

                        shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                    end);
                end;
            end;

            TweenService:Create(u9.PointLight, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Brightness = 2
            }):Play();
            u13 = u9;

            for _, descendant in pairs(u13:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.TimeScale = 1;
                end;
            end;

            for _, descendant in pairs(u9:GetDescendants()) do
                if descendant:IsA("Beam") and descendant:GetAttribute("EmitDuration") then
                    task.spawn(function() -- Line: 178
                        -- upvalues: u2 (copy), u14 (copy), descendant (copy), TweenService (copy)
                        if not (u2.EmoteBind and u2.EmoteBind.Parent) then
                            return u14();
                        end;

                        descendant.Enabled = true;
                        descendant.TextureSpeed = 2.6;
                        descendant.Width1 = 0;
                        descendant.Width0 = 0;
                        descendant.Brightness = 1;
                        TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Width1 = 10
                        }):Play();
                        TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Width0 = 14
                        }):Play();
                        task.wait(descendant:GetAttribute("EmitDuration"));
                        descendant.Enabled = false;
                    end);
                end;
            end;

            for _, descendant in pairs(u9:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    if descendant:GetAttribute("EmitDelay") then
                        task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 199
                            -- upvalues: descendant (copy)
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end);
                    end;

                    if descendant:GetAttribute("EmitDuration") then
                        task.spawn(function() -- Line: 204
                            -- upvalues: descendant (copy)
                            descendant.Enabled = true;
                            task.wait(descendant:GetAttribute("EmitDuration"));
                            descendant.Enabled = false;
                        end);
                    end;
                end;
            end;

            task.wait(0.2);

            if not (u2.EmoteBind and u2.EmoteBind.Parent) then
                return u14();
            end;

            local CFrame_new_ret = CFrame.new(0, 12, 0);

            for _, descendant in pairs(u9:GetDescendants()) do
                if descendant:IsA("Beam") then
                    TweenService:Create(descendant, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        TextureSpeed = 0.175
                    }):Play();
                    TweenService:Create(descendant, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Width0 = 0
                    }):Play();
                    TweenService:Create(descendant, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        Width1 = 0
                    }):Play();
                    TweenService:Create(descendant, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Brightness = 0
                    }):Play();
                end;
            end;

            task.wait(0.2);

            if not (u2.EmoteBind and u2.EmoteBind.Parent) then
                return u14();
            end;

            for _, descendant in pairs(u9:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                        TimeScale = 0.75
                    }):Play();
                end;
            end;

            TweenService:Create(u9.BeamUp, TweenInfo.new(1.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                CFrame = CFrame_new_ret
            }):Play();
            task.delay(1, function() -- Line: 240
                -- upvalues: u9 (copy), TweenService (copy)
                if u9 and u9.Parent then
                    TweenService:Create(u9.PointLight, TweenInfo.new(0.65), {
                        Brightness = 0
                    }):Play();
                end;
            end);
        end
    };
end;