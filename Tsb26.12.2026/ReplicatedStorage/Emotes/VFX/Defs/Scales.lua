-- ModuleScript: Scales
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Scales

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local Debris = game:GetService("Debris");
    local Color3_new_ret = Color3.new(0.317647, 0.317647, 0.345098);
    local u2 = {
        FallOnGround = 0.2,
        SoulsAppear = 0.77,
        ScalesTip = 1.1,
        ArmFromGround1 = 1.63,
        Pull1 = 2.7,
        Arm2 = 3.47,
        Pull2 = 3.97,
        Arm3 = 4.8,
        Pull3 = 5.2
    };

    local function emitAll(p3) -- Line: 19
        for _, descendant in p3:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                local Attribute = descendant:GetAttribute("EmitCount");

                if Attribute then
                    descendant:Emit(Attribute);
                end;
            end;
        end;
    end;

    local function setEmitting(p4, p5) -- Line: 30
        for _, v in p4 do
            if v:IsA("ParticleEmitter") and v.Parent then
                v.Enabled = p5;
            end;
        end;
    end;

    local function findTrack(p6, p7) -- Line: 38
        if not p6 then
            return nil;
        end;

        local v8 = "rbxassetid://" .. tostring(p7);

        for _, v in p6:GetPlayingAnimationTracks() do
            if v.Animation and v.Animation.AnimationId == v8 then
                return v;
            end;
        end;

        return nil;
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u9) -- Line: 53, Name: StartupFunction
            -- upvalues: script (copy), Color3_new_ret (copy), Debris (copy), TweenService (copy), setEmitting (copy), emitAll (copy), RunService (copy), findTrack (copy), u2 (copy)
            local Char = u9.Char;
            local targChar = u9.targChar;
            local Bind = u9.Bind;

            if not (Char and (Bind and Bind:IsDescendantOf(game))) then
                return;
            end;

            local HumanoidRootPart = Char:FindFirstChild("HumanoidRootPart");
            local u10 = Char:FindFirstChildOfClass("Humanoid");

            if targChar then
                targChar = targChar:FindFirstChildOfClass("Humanoid");
            end;

            if not (HumanoidRootPart and u10) then
                return;
            end;

            local function alive() -- Line: 64
                -- upvalues: Bind (copy)
                return Bind:IsDescendantOf(game);
            end;

            task.spawn(function() -- Line: 68
                -- upvalues: script (ref), HumanoidRootPart (copy), Color3_new_ret (ref), Debris (ref), TweenService (ref), setEmitting (ref), Char (copy), Bind (copy), emitAll (ref), RunService (ref), u9 (copy), findTrack (ref), u10 (copy), targChar (copy), u2 (ref)
                local Effects = script.RealAssets.Scales.Effects;
                local CFrame2 = HumanoidRootPart.CFrame;
                local Folder = Instance.new("Folder");
                Folder.Name = "ScalesEffects";
                Folder.Parent = workspace.Thrown;

                local function place(p11) -- Line: 74
                    -- upvalues: Effects (copy), CFrame2 (copy), Folder (copy)
                    local v12 = Effects[p11]:Clone();
                    v12.CFrame = CFrame2 * Effects[p11]:GetAttribute("Offset");
                    v12.Parent = Folder;

                    return v12;
                end;

                local u13 = Effects.LandOnFloor:Clone();
                u13.CFrame = CFrame2 * Effects.LandOnFloor:GetAttribute("Offset");
                u13.Parent = Folder;
                local u14 = Effects.ArmFromGround1:Clone();
                u14.CFrame = CFrame2 * Effects.ArmFromGround1:GetAttribute("Offset");
                u14.Parent = Folder;
                local u15 = Effects.ArmFromGround2:Clone();
                u15.CFrame = CFrame2 * Effects.ArmFromGround2:GetAttribute("Offset");
                u15.Parent = Folder;
                local u16 = Effects.ArmFromGround3:Clone();
                u16.CFrame = CFrame2 * Effects.ArmFromGround3:GetAttribute("Offset");
                u16.Parent = Folder;
                local u17 = Effects.MagicCircle:Clone();
                u17.CFrame = CFrame2 * Effects.MagicCircle:GetAttribute("Offset");
                u17.Parent = Folder;
                local PointLight = u17.LightHolder.PointLight;
                local Descendants = u17.ConstantCircle:GetDescendants();

                for _, child in u17:GetChildren() do
                    table.insert(Descendants, child);
                end;

                local function rocks(p18, p19, p20, p21) -- Line: 89
                    -- upvalues: Color3_new_ret (ref), Folder (copy), Debris (ref), TweenService (ref)
                    local v22 = p18.Position + Vector3.new(0, -0.35, 0);

                    for i = 1, 10 do
                        local Part = Instance.new("Part");
                        local CFrame_new_ret = CFrame.new(v22);
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(0, 360);
                        local v23 = CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0) * CFrame.new(0, 0, -math.random(p19, p20) / 10);
                        local CFrame_new_ret2 = CFrame.new(v23.Position);
                        local CFrame_Angles2 = CFrame.Angles;
                        local math_random_ret2 = math.random(0, 360);
                        local math_rad_ret = math.rad(math_random_ret2);
                        local math_random_ret3 = math.random(0, 360);
                        local math_rad_ret2 = math.rad(math_random_ret3);
                        local math_random_ret4 = math.random(0, 360);
                        Part.CFrame = CFrame_new_ret2 * CFrame_Angles2(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret4)));
                        Part.Size = Vector3.new(1, 1, 1) * p21;
                        Part.Anchored = true;
                        Part.CanCollide = false;
                        Part.CanTouch = false;
                        Part.CanQuery = false;
                        Part.Material = Enum.Material.Rock;
                        Part.Color = Color3_new_ret;
                        Part.Parent = Folder;
                        Debris:AddItem(Part, 3);
                        task.delay(2, function() -- Line: 104
                            -- upvalues: Part (copy), TweenService (ref)
                            if Part.Parent then
                                TweenService:Create(Part, TweenInfo.new(1), {
                                    Position = Part.Position + Vector3.new(0, -1, 0)
                                }):Play();
                            end;
                        end);
                        local _ = i;
                    end;
                end;

                local function openPortal(p24, p25, p26) -- Line: 111
                    -- upvalues: Effects (copy), CFrame2 (copy), Folder (copy), TweenService (ref), setEmitting (ref), Debris (ref)
                    local v27 = Effects[p24]:Clone();
                    v27.CFrame = CFrame2 * Effects[p24]:GetAttribute("Offset");
                    v27.Parent = Folder;
                    local Size = v27.Size;
                    v27.Size = Size * 0.1;
                    v27.Transparency = 0;
                    TweenService:Create(v27, p26, {
                        Size = Size
                    }):Play();
                    setEmitting(v27:GetChildren(), true);
                    Debris:AddItem(v27, p25);

                    return v27;
                end;

                local TweenInfo_new_ret = TweenInfo.new(0.05);
                local u28 = Char:WaitForChild("Scales of Justice", 3);
                local u29;

                if u28 then
                    u29 = u28:WaitForChild("3", 1);
                else
                    u29 = u28;
                end;

                if u28 then
                    u28 = u28:WaitForChild("4", 1);
                end;

                if u29 then
                    u29 = u29:WaitForChild("Feather", 1);
                end;

                if u28 then
                    u28 = u28:WaitForChild("Soul", 1);
                end;

                local function featherTo(p30) -- Line: 128
                    -- upvalues: u29 (copy), TweenService (ref)
                    if u29 and u29.Parent then
                        TweenService:Create(u29, TweenInfo.new(0.25), {
                            Transparency = p30
                        }):Play();
                    end;
                end;

                local function soulEmitting(p31) -- Line: 133
                    -- upvalues: u28 (copy), setEmitting (ref)
                    if u28 and u28.Parent then
                        setEmitting(u28:GetDescendants(), p31);
                    end;
                end;

                if not Bind:IsDescendantOf(game) then
                    Folder:Destroy();

                    return;
                end;

                local u34 = {
                    FallOnGround = function() -- Line: 144, Name: FallOnGround
                        -- upvalues: emitAll (ref), u13 (copy)
                        emitAll(u13);
                    end,

                    SoulsAppear = function() -- Line: 147, Name: SoulsAppear
                        -- upvalues: featherTo (copy), u28 (copy), setEmitting (ref)
                        featherTo(0);

                        if u28 and u28.Parent then
                            setEmitting(u28:GetDescendants(), true);
                        end;
                    end,

                    ScalesTip = function() -- Line: 151, Name: ScalesTip
                        -- upvalues: Bind (ref), Effects (copy), CFrame2 (copy), Folder (copy), Debris (ref), RunService (ref), emitAll (ref), TweenService (ref), setEmitting (ref), Descendants (copy), PointLight (copy)
                        task.wait(0.2);

                        if not Bind:IsDescendantOf(game) then
                            return;
                        end;

                        local v32 = Effects.Beam:Clone();
                        v32.CFrame = CFrame2 * Effects.Beam:GetAttribute("Offset");
                        v32.Parent = Folder;
                        Debris:AddItem(v32, 5);
                        local PointLight2 = v32.LightHolder.PointLight;
                        PointLight2.Enabled = true;
                        RunService.Heartbeat:Wait();

                        if not Bind:IsDescendantOf(game) then
                            return;
                        end;

                        emitAll(v32);
                        TweenService:Create(PointLight2, TweenInfo.new(0.25), {
                            Range = 6,
                            Brightness = 0
                        }):Play();
                        setEmitting(Descendants, true);
                        PointLight.Enabled = true;
                    end,

                    ArmFromGround1 = function() -- Line: 169, Name: ArmFromGround1
                        -- upvalues: rocks (copy), u14 (copy), emitAll (ref)
                        rocks(u14, 13, 16, 1);
                        emitAll(u14);
                    end,

                    Pull1 = function() -- Line: 173, Name: Pull1
                        -- upvalues: openPortal (copy), TweenInfo_new_ret (copy)
                        openPortal("Portal1", 2.5, TweenInfo_new_ret);
                    end,

                    Arm2 = function() -- Line: 176, Name: Arm2
                        -- upvalues: rocks (copy), u15 (copy), emitAll (ref)
                        rocks(u15, 15, 20, 1.3);
                        emitAll(u15);
                    end,

                    Pull2 = function() -- Line: 180, Name: Pull2
                        -- upvalues: openPortal (copy), TweenInfo_new_ret (copy)
                        openPortal("Portal2", 1.25, TweenInfo_new_ret);
                    end,

                    Arm3 = function() -- Line: 183, Name: Arm3
                        -- upvalues: emitAll (ref), u16 (copy), openPortal (copy), Bind (ref), TweenService (ref), setEmitting (ref)
                        emitAll(u16);
                        local v33 = openPortal("Portal3", 5, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out));
                        task.wait(0.6);

                        if not (Bind:IsDescendantOf(game) and v33.Parent) then
                            return;
                        end;

                        TweenService:Create(v33, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            Size = Vector3.new(0, 0, 0)
                        }):Play();
                        setEmitting(v33:GetChildren(), false);
                    end,

                    Pull3 = function() -- Line: 193, Name: Pull3
                        -- upvalues: emitAll (ref), u17 (copy), featherTo (copy), u28 (copy), setEmitting (ref), Bind (ref), TweenService (ref), PointLight (copy), Descendants (copy)
                        emitAll(u17.FinalPull);
                        featherTo(1);

                        if u28 and u28.Parent then
                            setEmitting(u28:GetDescendants(), false);
                        end;

                        task.wait(0.5);

                        if not Bind:IsDescendantOf(game) then
                            return;
                        end;

                        TweenService:Create(PointLight, TweenInfo.new(0.5), {
                            Brightness = 0
                        }):Play();
                        setEmitting(Descendants, false);
                    end
                };
                local u35 = {};

                local function fire(p36) -- Line: 206
                    -- upvalues: u35 (copy), Bind (ref), u34 (copy)
                    if u35[p36] or not Bind:IsDescendantOf(game) then
                        return;
                    end;

                    u35[p36] = true;
                    task.spawn(u34[p36]);
                end;

                local u37 = {};
                local u38 = nil;
                local u39 = nil;

                local function listen(p40, p41) -- Line: 216
                    -- upvalues: u37 (copy), u35 (copy), Bind (ref), u34 (copy)
                    for _, v in p41 do
                        local MarkerReachedSignal = p40:GetMarkerReachedSignal(v);
                        table.insert(u37, MarkerReachedSignal:Connect(function() -- Line: 218
                            -- upvalues: v (copy), u35 (ref), Bind (ref), u34 (ref)
                            local v42 = v;

                            if not u35[v42] then
                                if not Bind:IsDescendantOf(game) then
                                    return;
                                end;

                                u35[v42] = true;
                                task.spawn(u34[v42]);
                            end;
                        end));
                    end;
                end;

                local v44 = RunService.RenderStepped:Connect(function() -- Line: 224
                    -- upvalues: u38 (ref), u9 (ref), findTrack (ref), u10 (ref), listen (copy), u39 (ref), targChar (ref), u2 (ref), u35 (copy), Bind (ref), u34 (copy)
                    u38 = not u38 and (u9.RealAnim or findTrack(u10, u9.AnimSent));

                    if u38 then
                        listen(u38, { "SoulsAppear", "ScalesTip" });
                    end;

                    u39 = not u39 and (targChar and findTrack(targChar, 89416035080589));

                    if u39 then
                        listen(u39, { "FallOnGround", "ArmFromGround1", "Pull1", "Arm2", "Pull2", "Arm3", "Pull3" });
                    end;

                    local v43 = u38 or u39;

                    if v43 and v43.IsPlaying then
                        local TimePosition = v43.TimePosition;

                        for i, v in u2 do
                            if not (u35[i] or (v + 0.15 > TimePosition or u35[i])) then
                                if Bind:IsDescendantOf(game) then
                                    u35[i] = true;
                                    task.spawn(u34[i]);
                                end;
                            end;
                        end;
                    end;
                end);
                table.insert(u37, v44);
                local u45 = nil;
                u45 = Bind.AncestryChanged:Connect(function() -- Line: 250
                    -- upvalues: Bind (ref), u45 (ref), u37 (copy), Folder (copy)
                    if Bind:IsDescendantOf(game) then
                        return;
                    end;

                    u45:Disconnect();

                    for _, v in u37 do
                        v:Disconnect();
                    end;

                    Folder:Destroy();
                end);

                if not Bind:IsDescendantOf(game) then
                    u45:Disconnect();

                    for _, v in u37 do
                        v:Disconnect();
                    end;

                    Folder:Destroy();
                end;
            end);
        end
    };
end;