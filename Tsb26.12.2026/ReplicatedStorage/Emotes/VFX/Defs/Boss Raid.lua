-- ModuleScript: Boss Raid
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Boss Raid

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local shake = p1.shake;
    local ts = p1.ts;
    local tween = p1.tween;

    return {
        CanRotate = true,

        StartupFunction = function(u2) -- Line: 7, Name: StartupFunction
            -- upvalues: script (copy), tween (copy), shake (copy), ts (copy)
            local Char = u2.Char;
            local PrimaryPart = u2.Char.PrimaryPart;
            local cleanup = u2.cleanup;
            local Bossraid = script.RealAssets.Bossraid;
            local u3 = Char["Right Arm"];
            local u4 = nil;
            local EmoteBind = u2.EmoteBind;
            local u5 = nil;
            local Part = Instance.new("Part");
            game:GetService("Debris"):AddItem(Part, 60);
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.Transparency = 1;
            Part:SetAttribute("Name", u2.Char.Name);
            Part:SetAttribute("DeletionImmunity", true);
            Part.Color = Color3.new(1, 1, 1);
            Part.Name = "InfBall";
            Part.Material = Enum.Material.Neon;
            Part.Shape = "Ball";
            Part.Massless = true;
            Part.Size = Vector3.new(20, 20, 20);
            local Weld = Instance.new("Weld");
            Weld.Part0 = PrimaryPart;
            Weld.Part1 = Part;
            Weld.Parent = Part;
            Part.Parent = Char;
            Part:AddTag("InfinityBall");

            local function _(p6) -- Line: 39
                -- upvalues: u3 (copy), u4 (ref), Bossraid (copy), u5 (ref), u2 (copy), Char (copy)
                if not p6 then
                    u3.Transparency = 0;

                    if u4 then
                        task.cancel(u4);
                    end;

                    return;
                end;

                u3.Transparency = 1;
                u4 = task.delay(1.5, function() -- Line: 43
                    -- upvalues: Bossraid (ref), u5 (ref), u2 (ref), Char (ref), u3 (ref)
                    local v7 = Bossraid.ArmRegen:Clone();
                    u5 = v7;
                    table.insert(u2.cleanup, v7);
                    game.Debris:AddItem(v7, 5);
                    v7.Parent = Char;
                    local v8 = v7:FindFirstChildOfClass("Motor6D");
                    table.insert(u2.cleanup, v8);
                    v8.Part0 = u3;
                    v8.Part1 = v7.PrimaryPart;
                    v8.Parent = u3;
                    local Animation = Instance.new("Animation");
                    Animation.AnimationId = "rbxassetid://106040706115347";
                    Char.Humanoid:LoadAnimation(Animation):Play();
                    shared.sfx({
                        SoundId = "rbxassetid://71793661471749",
                        Volume = 1.35,
                        Parent = u3,
                        PlaybackSpeed = Random.new():NextNumber(1, 1.075)
                    }):Play();
                end);
                table.insert(u2.cleanup, u4);
            end;

            u3.Transparency = 1;
            u4 = task.delay(1.5, function() -- Line: 43
                -- upvalues: Bossraid (copy), u5 (ref), u2 (copy), Char (copy), u3 (copy)
                local v9 = Bossraid.ArmRegen:Clone();
                u5 = v9;
                table.insert(u2.cleanup, v9);
                game.Debris:AddItem(v9, 5);
                v9.Parent = Char;
                local v10 = v9:FindFirstChildOfClass("Motor6D");
                table.insert(u2.cleanup, v10);
                v10.Part0 = u3;
                v10.Part1 = v9.PrimaryPart;
                v10.Parent = u3;
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://106040706115347";
                Char.Humanoid:LoadAnimation(Animation):Play();
                shared.sfx({
                    SoundId = "rbxassetid://71793661471749",
                    Volume = 1.35,
                    Parent = u3,
                    PlaybackSpeed = Random.new():NextNumber(1, 1.075)
                }):Play();
            end);
            table.insert(u2.cleanup, u4);

            if EmoteBind then
                EmoteBind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 85
                    -- upvalues: EmoteBind (copy), u3 (copy), u4 (ref)
                    if not EmoteBind.Parent then
                        u3.Transparency = 0;

                        if u4 then
                            task.cancel(u4);
                        end;
                    end;
                end);

                if not EmoteBind.Parent then
                    u3.Transparency = 0;

                    if u4 then
                        task.cancel(u4);
                    end;
                end;
            end;

            local u11 = {
                Texts = CFrame.new(
                    1.39596558,
                    -0.870697021,
                    -0.397636414,
                    0.923880339,
                    3.17196898e-13,
                    -0.382681459,
                    -2.46100503e-13,
                    1,
                    2.3473698e-13,
                    0.382681459,
                    -1.22690798e-13,
                    0.923880339
                ),
                Blue = CFrame.new(
                    -0.128771782,
                    -0.946416378,
                    -1.34786582,
                    0.109281771,
                    -0.460234433,
                    -0.881046772,
                    -0.148396462,
                    0.868868649,
                    -0.472279489,
                    0.982872725,
                    0.182355583,
                    0.0266542491
                ),
                Activate = CFrame.new(
                    -0.468925238,
                    -2.06283092,
                    0.227512807,
                    1.00000036,
                    -2.04890966e-8,
                    -2.98023224e-8,
                    -2.04890966e-8,
                    1.00000036,
                    -5.21540642e-8,
                    -2.98023224e-8,
                    -5.21540642e-8,
                    1.0000006
                ),
                Slam = CFrame.new(
                    -0.440316439,
                    -3.11318493,
                    -0.973331332,
                    1.00000036,
                    -2.04890966e-8,
                    -2.98023224e-8,
                    -2.04890966e-8,
                    1.00000036,
                    -5.21540642e-8,
                    -2.98023224e-8,
                    -5.21540642e-8,
                    1.0000006
                ),
                FloorEnable = CFrame.new(
                    -0.940292835,
                    -3.11318469,
                    -0.895578265,
                    1.00000036,
                    -2.04890966e-8,
                    -2.98023224e-8,
                    -2.04890966e-8,
                    1.00000036,
                    -5.21540642e-8,
                    -2.98023224e-8,
                    -5.21540642e-8,
                    1.0000006
                ),
                Phase2 = CFrame.new(
                    -0.77883029,
                    -2.97686553,
                    -0.781239569,
                    0.49037835,
                    -0.687594295,
                    -0.535485148,
                    0.206855595,
                    0.688705623,
                    -0.694907486,
                    0.846605718,
                    0.229999408,
                    0.479958862
                ),
                FloorPart = CFrame.new(
                    -1.01313972,
                    -2.90322304,
                    -1.35118687,
                    1.00000036,
                    -2.04890966e-8,
                    -2.98023224e-8,
                    -2.04890966e-8,
                    1.00000036,
                    -5.21540642e-8,
                    -2.98023224e-8,
                    -5.21540642e-8,
                    1.0000006
                ),
                Land = CFrame.new(
                    -0.285525084,
                    -2.90988469,
                    0.227512926,
                    1.00000036,
                    -2.04890966e-8,
                    -2.98023224e-8,
                    -2.04890966e-8,
                    1.00000036,
                    -5.21540642e-8,
                    -2.98023224e-8,
                    -5.21540642e-8,
                    1.0000006
                )
            };

            local function u14(p12) -- Line: 106
                -- upvalues: u11 (copy), PrimaryPart (copy), Char (copy)
                if p12:IsA("Model") and p12.PrimaryPart then
                    p12 = p12.PrimaryPart;
                end;

                if p12:IsA("Part") or p12:IsA("MeshPart") and u11[tostring(p12)] then
                    p12.CFrame = PrimaryPart.CFrame * u11[tostring(p12)];
                end;

                if tostring(p12) == "Blue" then
                    p12.Anchored = false;
                    p12.Massless = true;
                    p12.CanTouch = false;
                    p12.CanQuery = false;

                    if tostring(p12) == "Blue" then
                        p12.Parent.Parent = Char;
                    else
                        p12.Parent = Char;
                    end;

                    local v13 = p12.Parent:FindFirstChildOfClass("Motor6D") or p12:FindFirstChildOfClass("Motor6D");
                    v13.Part0 = Char.PrimaryPart;
                    v13.Part1 = p12;
                    v13.Parent = Char.PrimaryPart;
                end;
            end;

            local u15 = nil;

            local function u18(p16) -- Line: 138
                -- upvalues: u15 (ref), cleanup (copy), u14 (copy), u2 (copy), Char (copy)
                local v17 = p16:Clone();

                if not u15 then
                    u15 = v17;
                end;

                v17.Parent = workspace.Thrown;
                table.insert(cleanup, v17);

                if tostring(p16) ~= "SteamArm" then
                    u14(v17);
                    table.insert(u2.cleanup, v17);

                    if p16.Name ~= "Texts" then
                        game.Debris:AddItem(v17, 10);

                        return v17;
                    end;

                    v17.Parent = Char;
                end;

                return v17;
            end;

            local function _(p19, u20) -- Line: 163
                return task.delay(p19 + 0.15, function() -- Line: 164
                    -- upvalues: u20 (copy)
                    u20();
                end);
            end;

            local function u22() -- Line: 171
                -- upvalues: u18 (copy), Bossraid (copy), u2 (copy)
                local u21 = u18(Bossraid.Texts);
                local EmoteBind2 = u2.EmoteBind;

                if EmoteBind2 then
                    EmoteBind2:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 175
                        -- upvalues: EmoteBind2 (copy), u21 (copy)
                        if not EmoteBind2.Parent then
                            game:GetService("Debris"):AddItem(u21, 0);
                        end;
                    end);

                    if not EmoteBind2.Parent then
                        game:GetService("Debris"):AddItem(u21, 0);
                    end;
                else
                    game:GetService("Debris"):AddItem(u21, 0);
                end;

                for _, descendant in pairs(u21:GetDescendants()) do
                    if (descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam"))) and descendant:GetAttribute("EmitDelay") then
                        task.delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 190
                            -- upvalues: descendant (copy)
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            task.delay(5, function() -- Line: 192
                                -- upvalues: descendant (ref)
                                descendant.TimeScale = 0;
                            end);
                        end);
                    end;
                end;
            end;

            task.delay(2.15, function() -- Line: 164
                -- upvalues: u22 (copy)
                u22();
            end);
            local u23 = nil;
            local u24 = nil;
            local u25 = nil;
            local u26 = nil;
            local v27 = {};

            for i, v in pairs({
                [0.07] = function() -- Line: 210
                    -- upvalues: u18 (copy), Bossraid (copy), u23 (ref), tween (ref)
                    local v28 = u18(Bossraid.Blue);
                    u23 = v28;
                    v28:ScaleTo(1);
                    local PrimaryPart2 = v28.PrimaryPart;
                    local v29 = u18(Bossraid.Activate);

                    for _, descendant in pairs(v29:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    for _, descendant in pairs(PrimaryPart2:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                            descendant.Enabled = true;
                        end;
                    end;

                    PrimaryPart2.PointLight.Brightness = 7;
                    tween:Create(PrimaryPart2.PointLight, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Brightness = 1
                    }):Play();
                end,

                [0.647] = function() -- Line: 238
                    -- upvalues: shake (ref), Char (copy), u23 (ref), u18 (copy), Bossraid (copy), u24 (ref)
                    spawn(function() -- Line: 239
                        -- upvalues: shake (ref), Char (ref)
                        for i = 1, 5 do
                            shake({ Char }, 2);
                            task.wait(0.02);
                            local _ = i;
                        end;
                    end);
                    u23:ScaleTo(1.8);
                    local v30 = u18(Bossraid.Slam);

                    for _, descendant in pairs(v30:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    local v31 = u18(Bossraid.FloorEnable);
                    u24 = v31;

                    for _, descendant in pairs(v31:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            descendant.Enabled = true;
                        end;
                    end;
                end,

                [1.25] = function() -- Line: 265
                    -- upvalues: u23 (ref), u18 (copy), Bossraid (copy), u25 (ref), tween (ref), u24 (ref), u26 (ref), PrimaryPart (copy), cleanup (copy)
                    local u32 = u23;
                    local u33 = 1;
                    local v34 = u18(Bossraid.Phase2);
                    u25 = v34;
                    v34.PointLight.Brightness = 0;
                    tween:Create(v34.PointLight, TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Brightness = 2
                    }):Play();

                    for _, descendant in pairs(v34:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                            descendant.Enabled = true;
                        end;
                    end;

                    for _, descendant in pairs(u24:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            descendant.Enabled = false;
                        end;
                    end;

                    local u35 = u18(Bossraid.FloorPart);
                    u26 = u35;

                    for _, descendant in pairs(u35:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            descendant.Enabled = true;
                        end;
                    end;

                    local task_delay_ret = task.delay(0.2, function() -- Line: 297
                        -- upvalues: PrimaryPart (ref), u23 (ref), u35 (copy), cleanup (ref)
                        local function _(p36) -- Line: 298
                            local _, v37 = workspace:FindFirstChildOfClass("Camera"):WorldToScreenPoint(p36);

                            return v37;
                        end;

                        local Position = PrimaryPart.Position;
                        local _, v38 = workspace:FindFirstChildOfClass("Camera"):WorldToScreenPoint(Position);

                        if v38 then
                            local u39 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 304
                                -- upvalues: u23 (ref), u35 (ref)
                                if u23 and (u23.Parent and (u35 and u35.Parent)) then
                                    u35.CFrame = CFrame.new(u35.Position:Lerp(Vector3.new(u23.PrimaryPart.Position.X, u35.Position.Y, u23.PrimaryPart.Position.Z), 0.25)) * CFrame.Angles(0, 1.5707963267948966, 0);
                                end;
                            end);
                            task.delay(1, function() -- Line: 310
                                -- upvalues: u39 (ref)
                                if u39 then
                                    return u39:Disconnect();
                                end;
                            end);
                            table.insert(cleanup, u39);
                        end;
                    end);
                    table.insert(cleanup, task_delay_ret);
                    task.spawn(function() -- Line: 321
                        -- upvalues: u32 (copy), u33 (ref)
                        for i = 1, 7 do
                            if not (u32 and u32.Parent) then
                                return;
                            end;

                            u32:ScaleTo(u33);
                            u33 = u33 + 0.4;
                            wait(0.02);
                            local _ = i;
                        end;
                    end);
                end,

                [1.4] = function() -- Line: 335
                    -- upvalues: u23 (ref), u26 (ref), u25 (ref), tween (ref)
                    for _, descendant in pairs(u23:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                            descendant.Enabled = false;
                        end;
                    end;

                    task.delay(0.325, function() -- Line: 342
                        -- upvalues: u26 (ref)
                        for _, descendant in pairs(u26:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);

                    for _, descendant in pairs(u25:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                            descendant.Enabled = false;
                        end;
                    end;

                    tween:Create(u23.Blue.PointLight, TweenInfo.new(0.65, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                    tween:Create(u25.PointLight, TweenInfo.new(0.76, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Brightness = 0
                    }):Play();
                end,

                [2.09] = function() -- Line: 360
                    -- upvalues: u18 (copy), Bossraid (copy)
                    local v40 = u18(Bossraid.Land);

                    for _, descendant in pairs(v40:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            shared.smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;
                end,

                [2.29] = function() -- Line: 369
                    -- upvalues: u23 (ref), ts (ref), u3 (copy), u5 (ref), PrimaryPart (copy), Bossraid (copy), Char (copy), u2 (copy)
                    if u23 and u23.Parent then
                        ts:Create(u3, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = 0
                        }):Play();
                    end;

                    if u5 then
                        if shared.OnScreen(PrimaryPart.Position) then
                            for _, descendant in pairs(u5:GetDescendants()) do
                                if descendant:IsA("Part") or descendant:IsA("MeshPart") then
                                    ts:Create(descendant, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;

                            game.Debris:AddItem(u5, 1);
                        else
                            u5:Destroy();
                        end;
                    end;

                    local u41 = Bossraid.SteamArm.ParticleEmitter:Clone();
                    u41.Parent = Char["Right Arm"];
                    local EmoteBind2 = u2.EmoteBind;

                    if EmoteBind2 then
                        EmoteBind2:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 398
                            -- upvalues: EmoteBind2 (copy), u41 (copy)
                            if not EmoteBind2.Parent then
                                game:GetService("Debris"):AddItem(u41, 0);
                            end;
                        end);

                        if not EmoteBind2.Parent then
                            game:GetService("Debris"):AddItem(u41, 0);
                        end;
                    else
                        game:GetService("Debris"):AddItem(u41, 0);
                    end;

                    task.delay(0.12, function() -- Line: 410
                        -- upvalues: u41 (copy)
                        if u41 and u41.Parent then
                            u41.Enabled = true;
                        end;
                    end);
                end
            }) do
                local task_delay_ret = task.delay(i + 0.15, function() -- Line: 164
                    -- upvalues: v (copy)
                    v();
                end);
                table.insert(v27, task_delay_ret);
                table.insert(cleanup, task_delay_ret);
            end;
        end
    };
end;