-- ModuleScript: Demon King
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Demon King

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 1
    local script = u1.script;
    local RunService = game:GetService("RunService");
    local Players = game:GetService("Players");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local Lighting = game:GetService("Lighting");
    local Debris = game:GetService("Debris");
    local HttpService = game:GetService("HttpService");
    local ContentProvider = game:GetService("ContentProvider");
    local u2 = script.RealAssets["Demon King"];
    local u3 = {
        PlayerAnimation = 104148487735403,
        CameraAnimation = 106395142029223,
        Duration = 13.65,
        WingsLifetime = 120,
        WingsFade = 2,
        SoundDuration = 16,
        SoundOffset = 0,
        CameraReturnDuration = 0.6,
        VignetteFadeDuration = 1,
        CutsceneSoundId = "rbxassetid://136521116747876",
        OutsideSoundId = "rbxassetid://121305663085079",
        Markers = { {
                Name = "Frame50",
                Time = 0.8333333333333334
            }, {
                Name = "Frame70",
                Time = 1.1666666666666667
            }, {
                Name = "Frame112",
                Time = 1.8666666666666667
            }, {
                Name = "Frame249",
                Time = 4.15
            }, {
                Name = "Frame446",
                Time = 7.433333333333334
            } }
    };
    task.spawn(function() -- Line: 32
        -- upvalues: u2 (copy), ContentProvider (copy)
        local v4 = { "rbxassetid://104148487735403", "rbxassetid://106395142029223", "rbxassetid://136521116747876", "rbxassetid://121305663085079", "rbxassetid://122370196604416" };

        for _, descendant in ipairs(u2:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or (descendant:IsA("Decal") or (descendant:IsA("Texture") or (descendant:IsA("ImageLabel") or (descendant:IsA("Sound") or (descendant:IsA("Animation") or (descendant:IsA("MeshPart") or (descendant:IsA("SpecialMesh") or descendant:IsA("Sky")))))))))) then
                table.insert(v4, descendant);
            end;
        end;

        pcall(ContentProvider.PreloadAsync, ContentProvider, v4);
    end);

    local function isInterruption(p5) -- Line: 43
        if p5.Name == "CancelEmote" or (p5.Name == "CancelEmote2" or p5.Name == "Ragdoll") then
            return true;
        end;

        local v6;

        if p5.Name == "Freeze" or p5.Name == "Slowed" then
            local v7 = p5:GetAttribute("DontInterrupt") or p5:GetAttribute("DontInterupt");
            v6 = not v7;
        else
            v6 = false;
        end;

        return v6;
    end;

    local function sampleSequence(p8, p9) -- Line: 49
        local Keypoints = p8.Keypoints;

        for i = 2, #Keypoints do
            if p9 <= Keypoints[i].Time then
                local v10 = Keypoints[i - 1];
                local v11 = Keypoints[i];
                local v12 = (p9 - v10.Time) / math.max(v11.Time - v10.Time, 1e-6);

                return v10.Value + (v11.Value - v10.Value) * v12, v10.Envelope + (v11.Envelope - v10.Envelope) * v12;
            end;

            local _ = i;
        end;

        return Keypoints[#Keypoints].Value, Keypoints[#Keypoints].Envelope;
    end;

    local function interpolate(p13, p14, p15) -- Line: 62
        -- upvalues: sampleSequence (copy)
        local v16 = typeof(p13);

        if v16 == "number" then
            return p13 + (p14 - p13) * p15;
        end;

        if v16 == "CFrame" or (v16 == "Vector3" or v16 == "Color3") then
            return p13:Lerp(p14, p15);
        end;

        if v16 == "NumberRange" then
            return NumberRange.new(p13.Min + (p14.Min - p13.Min) * p15, p13.Max + (p14.Max - p13.Max) * p15);
        end;

        if v16 ~= "NumberSequence" then
            if p15 >= 1 then
                p13 = p14 or p13;
            end;

            return p13;
        end;

        local v17 = {};
        local v18 = {};

        for _, v in ipairs({ p13, p14 }) do
            for _, v2 in ipairs(v.Keypoints) do
                if not v17[v2.Time] then
                    v17[v2.Time] = true;
                    table.insert(v18, v2.Time);
                end;
            end;
        end;

        table.sort(v18);
        local v19 = {};

        for _, v in ipairs(v18) do
            local v20, v21 = sampleSequence(p13, v);
            local v22, v23 = sampleSequence(p14, v);
            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
            local math_max_ret = math.max(0, v21 + (v23 - v21) * p15);
            table.insert(v19, NumberSequenceKeypoint_new(v, v20 + (v22 - v20) * p15, math_max_ret));
        end;

        return NumberSequence.new(v19);
    end;

    local function prepare(p24) -- Line: 89
        local Descendants = p24:GetDescendants();

        if p24:IsA("BasePart") then
            table.insert(Descendants, p24);
        end;

        for _, v in ipairs(Descendants) do
            if v:IsA("BasePart") then
                v.CanCollide = false;
                v.CanTouch = false;
                v.CanQuery = false;
                v.Massless = true;
            end;
        end;
    end;

    local u25 = 0;
    local u26 = setmetatable({}, {
        __mode = "k"
    });
    local u27 = false;

    local function watchPersistentWings() -- Line: 103
        -- upvalues: RunService (copy), u27 (ref), u26 (copy), u3 (copy)
        if not RunService:IsClient() or u27 then
            return;
        end;

        u27 = true;

        local function watch(u28) -- Line: 106
            -- upvalues: u26 (ref), RunService (ref), u3 (ref)
            if not (u28:IsA("Model") and (u28.Name == "DemonKingWings" and not u26[u28])) then
                return;
            end;

            u26[u28] = true;
            task.spawn(function() -- Line: 109
                -- upvalues: u28 (copy), RunService (ref), u3 (ref)
                local v29 = os.clock() + 3;

                while u28.Parent and (not u28.PrimaryPart or #u28:GetDescendants() < 68) and os.clock() < v29 do
                    RunService.Heartbeat:Wait();
                end;

                local Parent = u28.Parent;
                local u30;

                if Parent then
                    u30 = Parent:FindFirstChildOfClass("Humanoid");
                else
                    u30 = Parent;
                end;

                if not (u28.PrimaryPart and u30) then
                    return;
                end;

                local u31 = {};
                local u32 = {};

                for _, descendant in u28:GetDescendants() do
                    if descendant:IsA("Attachment") and descendant.Parent ~= u28.PrimaryPart then
                        table.insert(u31, {
                            Object = descendant,
                            Base = descendant.Position
                        });
                    end;
                end;

                local function stop() -- Line: 122
                    -- upvalues: u32 (copy)
                    for _, v in u32 do
                        v:Disconnect();
                    end;

                    table.clear(u32);
                end;

                table.insert(u32, u28.Destroying:Connect(stop));
                table.insert(u32, u30.Died:Connect(stop));
                table.insert(u32, RunService.Heartbeat:Connect(function() -- Line: 128
                    -- upvalues: u28 (ref), Parent (copy), u30 (copy), u32 (copy), u3 (ref), u31 (copy)
                    if u28.Parent == Parent and (Parent:IsDescendantOf(workspace) and u30.Health > 0) then
                        local v33 = u3.Duration + workspace:GetServerTimeNow() - (u28:GetAttribute("CompletedAt") or workspace:GetServerTimeNow());

                        for i, v in u31 do
                            local v34 = (v33 + i * 0.5) * 4;
                            local Object = v.Object;
                            local Base = v.Base;
                            local math_sin_ret = math.sin(v34);
                            local math_cos_ret = math.cos(v34 * 1.2);
                            local math_sin_ret2 = math.sin(v34 * 0.7);
                            Object.Position = Base + Vector3.new(math_sin_ret, math_cos_ret, math_sin_ret2) * 0.25;
                        end;

                        return;
                    end;

                    for _, v in u32 do
                        v:Disconnect();
                    end;

                    table.clear(u32);
                end));
            end);
        end;

        local Live = workspace:WaitForChild("Live");
        Live.ChildAdded:Connect(function(p35) -- Line: 140, Name: bind
            -- upvalues: watch (copy)
            p35.ChildAdded:Connect(watch);

            for _, child in p35:GetChildren() do
                watch(child);
            end;
        end);

        for _, child in Live:GetChildren() do
            child.ChildAdded:Connect(watch);

            for _, child2 in child:GetChildren() do
                watch(child2);
            end;
        end;
    end;

    local function easeBackToPlayer(u36, u37, u38, u39, u40, u41) -- Line: 149
        -- upvalues: u25 (ref), Players (copy), HttpService (copy), RunService (copy), u3 (copy), TweenService (copy)
        if u38 ~= u25 or Players.LocalPlayer.Character ~= u36 then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local u42 = "DemonKing_CameraReturn_" .. HttpService:GenerateGUID(false);
        local os_clock_ret = os.clock();
        local u43 = Players.LocalPlayer:GetAttribute("S_FOV") or 70;
        RunService:BindToRenderStep(u42, Enum.RenderPriority.Camera.Value + 1, function() -- Line: 154
            -- upvalues: u36 (copy), u38 (copy), u25 (ref), Players (ref), workspace_CurrentCamera (copy), u37 (copy), u39 (copy), RunService (ref), u42 (copy), os_clock_ret (copy), u3 (ref), u43 (copy), TweenService (ref), u40 (copy), u41 (copy)
            local v44 = u36:FindFirstChildOfClass("Humanoid");

            if u38 ~= u25 or (Players.LocalPlayer.Character ~= u36 or not (v44 and (v44.Health > 0 and (workspace.CurrentCamera == workspace_CurrentCamera and (workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and (u37.Parent and (u37:GetAttribute("Outcome") ~= "Cancelled" and (not u36:FindFirstChild("DoingEmote") or u36:FindFirstChild("DoingEmote") == u39)))))))) then
                RunService:UnbindFromRenderStep(u42);

                return;
            end;

            local v45 = (os.clock() - os_clock_ret) / u3.CameraReturnDuration;
            local math_clamp_ret = math.clamp(v45, 0, 1);

            if math_clamp_ret >= 1 then
                workspace_CurrentCamera.FieldOfView = u43;
                RunService:UnbindFromRenderStep(u42);

                return;
            end;

            local Value = TweenService:GetValue(math_clamp_ret, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
            workspace_CurrentCamera.CFrame = u40:Lerp(workspace_CurrentCamera.CFrame, Value);
            workspace_CurrentCamera.FieldOfView = u41 + (u43 - u41) * Value;
        end);
    end;

    return {
        CanRotate = true,

        StartupFunction = function(u46) -- Line: 173, Name: StartupFunction
            -- upvalues: RunService (copy), watchPersistentWings (copy), Players (copy), u25 (ref), TweenService (copy), interpolate (copy), u2 (copy), prepare (copy), u3 (copy), easeBackToPlayer (copy), Debris (copy), SoundService (copy), u1 (copy), Lighting (copy)
            task.spawn(function() -- Line: 174
                -- upvalues: u46 (copy), RunService (ref), watchPersistentWings (ref), Players (ref), u25 (ref), TweenService (ref), interpolate (ref), u2 (ref), prepare (ref), u3 (ref), easeBackToPlayer (ref), Debris (ref), SoundService (ref), u1 (ref), Lighting (ref)
                local Char = u46.Char;
                local Bind = u46.Bind;
                local RealAnim = u46.RealAnim;
                local u47;

                if Char then
                    u47 = Char:FindFirstChild("HumanoidRootPart");
                else
                    u47 = Char;
                end;

                local u48;

                if Char then
                    u48 = Char:FindFirstChildOfClass("Humanoid");
                else
                    u48 = Char;
                end;

                local u49;

                if Char then
                    u49 = Char:FindFirstChild("Torso");
                else
                    u49 = Char;
                end;

                if not (u47 and (u48 and (u49 and (Bind and Bind.Parent == Char)))) then
                    return;
                end;

                local Attribute = Bind:GetAttribute("DemonKingSession");
                local DemonKingState = Char:FindFirstChild("DemonKingState");
                local v50 = os.clock() + 2;

                while (not DemonKingState or DemonKingState:GetAttribute("SessionId") ~= Attribute) and (Bind.Parent == Char and (u48.Health > 0 and os.clock() < v50)) do
                    RunService.Heartbeat:Wait();
                    DemonKingState = Char:FindFirstChild("DemonKingState");
                end;

                if not DemonKingState or DemonKingState:GetAttribute("SessionId") ~= Attribute then
                    return;
                end;

                watchPersistentWings();

                if Bind:GetAttribute("DemonKingClientActive") then
                    return;
                end;

                Bind:SetAttribute("DemonKingClientActive", true);

                if not (RealAnim and (RealAnim.IsPlaying and Bind.Parent == Char)) then
                    Bind:SetAttribute("DemonKingClientActive", nil);

                    return;
                end;

                local u51 = Players.LocalPlayer.Character == Char;
                local DoingEmote = Char:FindFirstChild("DoingEmote");
                local u52;

                if u51 then
                    u25 = u25 + 1;
                    u52 = u25;
                else
                    u52 = nil;
                end;

                local Folder = Instance.new("Folder");
                Folder.Name = "DemonKing_ClientEffects";
                Folder:SetAttribute("EmoteProperty", true);
                Folder.Parent = workspace.Thrown;
                local u53 = {};
                local u54 = {};
                local u55 = {};
                local u56 = {};
                local u57 = {};
                local u58 = false;
                local u59 = nil;
                local u60 = nil;
                local u61 = nil;
                local u62 = nil;
                local u63 = nil;
                local u64 = nil;
                local u65 = nil;
                local u66 = false;
                local u67 = false;
                local u68 = nil;
                local u69 = nil;
                local u70 = nil;
                local u71 = nil;
                local u72 = {};
                local TimePosition = RealAnim.TimePosition;
                local os_clock_ret = os.clock();
                local CFrame2 = workspace.CurrentCamera.CFrame;
                local FieldOfView = workspace.CurrentCamera.FieldOfView;
                local math_max_ret = math.max(RealAnim.Speed, 0.01);
                local u73 = nil;

                local function hidePreviousWings() -- Line: 217
                    -- upvalues: Char (copy), u72 (copy)
                    local DemonKingWings = Char:FindFirstChild("DemonKingWings");

                    if not DemonKingWings then
                        return;
                    end;

                    for _, descendant in DemonKingWings:GetDescendants() do
                        if descendant:IsA("Beam") or (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) then
                            if u72[descendant] == nil then
                                u72[descendant] = descendant.Enabled;
                            end;

                            descendant.Enabled = false;

                            if descendant:IsA("ParticleEmitter") then
                                descendant:Clear();
                            end;
                        end;
                    end;
                end;

                hidePreviousWings();

                local function restorePreviousWings() -- Line: 231
                    -- upvalues: u72 (copy)
                    for i, v in pairs(u72) do
                        if i.Parent then
                            i.Enabled = v;
                        end;
                    end;

                    table.clear(u72);
                end;

                local function connect(p74, p75) -- Line: 238
                    -- upvalues: u53 (copy)
                    local v76 = p74:Connect(p75);
                    table.insert(u53, v76);

                    return v76;
                end;

                local function alive() -- Line: 243
                    -- upvalues: u58 (ref), Bind (copy), Char (copy), u48 (copy), RealAnim (copy)
                    local v77 = not u58;

                    if v77 then
                        if Bind.Parent == Char then
                            v77 = Char:IsDescendantOf(workspace);

                            if v77 then
                                if u48.Health > 0 then
                                    v77 = RealAnim.IsPlaying;
                                else
                                    v77 = false;
                                end;
                            end;
                        else
                            v77 = false;
                        end;
                    end;

                    return v77;
                end;

                local function queue(p78, p79) -- Line: 247
                    -- upvalues: u54 (copy)
                    table.insert(u54, {
                        Done = false,
                        Time = p78,
                        Callback = p79
                    });
                end;

                local function eased(p80, p81) -- Line: 250
                    -- upvalues: TweenService (ref)
                    local v82 = (p81 - p80.Time) / math.max(p80.Duration, 1e-6);

                    return TweenService:GetValue(math.clamp(v82, 0, 1), p80.Style, p80.Direction);
                end;

                local function tween(p83, p84, p85, p86, p87, p88, p89) -- Line: 254
                    -- upvalues: u55 (copy), interpolate (ref), eased (copy)
                    if not (p83 and p83.Parent) then
                        return;
                    end;

                    local v90 = u55[p83];

                    if not v90 then
                        v90 = {};
                        u55[p83] = v90;
                    end;

                    local v91 = v90[p84];
                    v90[p84] = {
                        From = v91 and interpolate(v91.From, v91.To, eased(v91, p87)) or p83[p84],
                        To = p85,
                        Time = p87,
                        Duration = p86,
                        Style = p88 or Enum.EasingStyle.Sine,
                        Direction = p89 or Enum.EasingDirection.InOut
                    };
                end;

                local function allEffects(p92) -- Line: 266
                    if not p92 then
                        return {};
                    end;

                    local Descendants = p92:GetDescendants();

                    if p92:IsA("ParticleEmitter") or (p92:IsA("Beam") or p92:IsA("Trail")) then
                        table.insert(Descendants, p92);
                    end;

                    return Descendants;
                end;

                local function cache(p93) -- Line: 274
                    -- upvalues: allEffects (copy), u56 (copy)
                    for _, v in ipairs((allEffects(p93))) do
                        if v:IsA("Beam") or (v:IsA("ParticleEmitter") or v:IsA("Trail")) then
                            u56[v] = {
                                Transparency = v.Transparency
                            };

                            if v:IsA("ParticleEmitter") then
                                u56[v].Size = v.Size;
                            end;

                            v.Enabled = false;
                        end;
                    end;
                end;

                local function setEnabled(p94, p95, p96) -- Line: 283
                    -- upvalues: allEffects (copy), u56 (copy), tween (copy), u54 (copy)
                    for _, v in ipairs((allEffects(p94))) do
                        if v:IsA("ParticleEmitter") or v:IsA("Trail") then
                            v.Enabled = p95;
                        elseif v:IsA("Beam") then
                            local v97 = u56[v];

                            if not v97 then
                                v97 = {
                                    Transparency = v.Transparency
                                };
                                u56[v] = v97;
                            end;

                            if p95 then
                                v.Transparency = NumberSequence.new(1);
                                v.Enabled = true;
                                tween(v, "Transparency", v97.Transparency, 0.25, p96);
                            else
                                tween(v, "Transparency", NumberSequence.new(1), 0.25, p96);
                                table.insert(u54, {
                                    Done = false,
                                    Time = p96 + 0.25,

                                    Callback = function() -- Line: 296
                                        -- upvalues: v (copy)
                                        if v.Parent then
                                            v.Enabled = false;
                                        end;
                                    end
                                });
                            end;
                        end;
                    end;
                end;

                local function pulse(p98, p99) -- Line: 301
                    -- upvalues: allEffects (copy), u54 (copy), TimePosition (ref), tween (copy), u56 (copy)
                    for _, v in ipairs((allEffects(p98))) do
                        if v:IsA("ParticleEmitter") then
                            local v100 = v:GetAttribute("EmitDelay") or 0;
                            local v101 = v:GetAttribute("EmitDuration") or 0;
                            local u102 = v:GetAttribute("EmitCount") or 0;
                            local u103 = p99 + v100;

                            if v101 > 0 then
                                table.insert(u54, {
                                    Done = false,
                                    Time = u103,

                                    Callback = function() -- Line: 310
                                        -- upvalues: v (copy)
                                        if v.Parent then
                                            v.Enabled = true;
                                        end;
                                    end
                                });
                                table.insert(u54, {
                                    Done = false,
                                    Time = u103 + v101,

                                    Callback = function() -- Line: 311
                                        -- upvalues: v (copy)
                                        if v.Parent then
                                            v.Enabled = false;
                                        end;
                                    end
                                });
                            elseif u102 > 0 then
                                table.insert(u54, {
                                    Done = false,
                                    Time = u103,

                                    Callback = function() -- Line: 313
                                        -- upvalues: v (copy), TimePosition (ref), u103 (copy), u102 (copy)
                                        if v.Parent and TimePosition - u103 < v.Lifetime.Max then
                                            v:Emit(u102);
                                        end;
                                    end
                                });
                            end;
                        elseif v:IsA("Beam") then
                            local u104 = p99 + (v:GetAttribute("EmitDelay") or 0);
                            local u105 = v:GetAttribute("EmitDuration") or 1;
                            table.insert(u54, {
                                Done = false,
                                Time = u104,

                                Callback = function() -- Line: 321
                                    -- upvalues: v (copy), tween (ref), u56 (ref), u105 (copy), u104 (copy)
                                    v.Enabled = true;
                                    v.Transparency = NumberSequence.new(1);
                                    tween(v, "Transparency", u56[v].Transparency, u105 / 2, u104);
                                end
                            });
                            table.insert(u54, {
                                Done = false,
                                Time = u104 + 0.5,

                                Callback = function() -- Line: 326
                                    -- upvalues: tween (ref), v (copy), u104 (copy)
                                    tween(v, "Transparency", NumberSequence.new(1), 0.5, u104 + 0.5);
                                end
                            });
                            table.insert(u54, {
                                Done = false,
                                Time = u104 + 1,

                                Callback = function() -- Line: 329
                                    -- upvalues: v (copy)
                                    if v.Parent then
                                        v.Enabled = false;
                                    end;
                                end
                            });
                        elseif v:IsA("PointLight") and v.Name == "SpecialLight" then
                            v.Enabled = true;
                            tween(v, "Brightness", v:GetAttribute("Brightness") or v.Brightness, v:GetAttribute("Tween") or 0.25, p99);
                            tween(v, "Range", v:GetAttribute("Range") or v.Range, v:GetAttribute("Tween") or 0.25, p99);
                        end;
                    end;
                end;

                local function scaleParticles(p106, p107, p108, p109) -- Line: 340
                    -- upvalues: allEffects (copy), tween (copy)
                    for _, v in ipairs((allEffects(p106))) do
                        if v:IsA("ParticleEmitter") then
                            local v110 = {};

                            for _, v2 in ipairs(v.Size.Keypoints) do
                                table.insert(v110, NumberSequenceKeypoint.new(v2.Time, v2.Value * p107, v2.Envelope * p107));
                            end;

                            tween(v, "Size", NumberSequence.new(v110), p108, p109);
                        end;
                    end;
                end;

                local function fadeTransparency(p111, p112, p113, p114) -- Line: 352
                    -- upvalues: allEffects (copy), tween (copy)
                    for _, v in ipairs((allEffects(p111))) do
                        if v:IsA("ParticleEmitter") or v:IsA("Beam") then
                            tween(v, "Transparency", NumberSequence.new(p112), p113, p114, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                        end;
                    end;
                end;

                local function clone(p115, p116) -- Line: 360
                    -- upvalues: u2 (ref), prepare (ref), Folder (copy), cache (copy)
                    local v117 = u2[p115]:Clone();
                    prepare(v117);
                    v117.Parent = Folder;

                    if p116 then
                        if v117:IsA("Model") then
                            v117:SetPrimaryPartCFrame(p116);
                        elseif v117:IsA("BasePart") then
                            v117.CFrame = p116;
                        end;
                    end;

                    cache(v117);

                    return v117;
                end;

                local function attach(p118, p119) -- Line: 371
                    if not p119 then
                        return;
                    end;

                    p118.Anchored = false;
                    p118.CFrame = p119.CFrame;
                    local Weld = Instance.new("Weld");
                    Weld.Name = "DemonKingBodyWeld";
                    Weld.Part0 = p119;
                    Weld.Part1 = p118;
                    Weld.Parent = p118;
                end;

                local function finish(p120) -- Line: 381
                    -- upvalues: u58 (ref), TimePosition (ref), RealAnim (copy), DemonKingState (ref), u48 (copy), Char (copy), u3 (ref), u53 (copy), u72 (copy), u62 (ref), u57 (copy), u59 (ref), u61 (ref), u60 (ref), u51 (copy), easeBackToPlayer (ref), u52 (ref), DoingEmote (copy), CFrame2 (ref), FieldOfView (ref), Bind (copy), u68 (ref), Attribute (copy), RunService (ref), u65 (ref), math_max_ret (ref), u66 (ref), Players (ref), u67 (ref), Folder (copy), interpolate (ref), Debris (ref)
                    if u58 then
                        return;
                    end;

                    u58 = true;
                    TimePosition = math.max(TimePosition, RealAnim.TimePosition);
                    local Attribute2 = DemonKingState:GetAttribute("Outcome");
                    local u121;

                    if p120 == "Cancelled" or u48.Health <= 0 then
                        u121 = false;
                    else
                        u121 = Char:IsDescendantOf(workspace);

                        if u121 then
                            if Attribute2 == "Completed" then
                                u121 = true;
                            elseif Attribute2 == "Playing" then
                                u121 = TimePosition >= u3.Duration - 0.12;
                            else
                                u121 = false;
                            end;
                        end;
                    end;

                    for _, v in ipairs(u53) do
                        v:Disconnect();
                    end;

                    if not u121 then
                        for i, v in pairs(u72) do
                            if i.Parent then
                                i.Enabled = v;
                            end;
                        end;

                        table.clear(u72);
                    end;

                    if u62 then
                        u62:Destroy();
                    end;

                    for _, v in ipairs(u57) do
                        v:Destroy();
                    end;

                    local u122 = u59;
                    local u123 = u61;
                    local u124 = u60;
                    task.spawn(function() -- Line: 394
                        -- upvalues: u122 (copy), u123 (copy), u124 (copy), u51 (ref), u121 (copy), easeBackToPlayer (ref), Char (ref), DemonKingState (ref), u52 (ref), DoingEmote (ref), CFrame2 (ref), FieldOfView (ref)
                        if u122 then
                            local success, result = pcall(u122);

                            if not success then
                                warn("[Demon King] Camera cleanup: " .. tostring(result));
                            end;
                        end;

                        if u123 then
                            u123:Stop(0);
                        end;

                        if u124 and u124.Parent then
                            u124:Destroy();
                        end;

                        if u51 and u121 then
                            easeBackToPlayer(Char, DemonKingState, u52, DoingEmote, CFrame2, FieldOfView);
                        end;
                    end);

                    if Bind.Parent == Char then
                        Bind:SetAttribute("DemonKingClientActive", nil);
                    end;

                    if u68 and u121 then
                        u68.Name = "DemonKingWingBridge";
                        u68.Parent = Char;
                    end;

                    local u125 = {};
                    local u126 = {};
                    local u127 = false;

                    local function clearBridge() -- Line: 408
                        -- upvalues: u125 (copy), u68 (ref), u72 (ref)
                        for _, v in u125 do
                            v:Disconnect();
                        end;

                        table.clear(u125);

                        if u68 and u68.Name == "DemonKingWingBridge" then
                            u68:Destroy();
                        end;

                        for i, v in pairs(u72) do
                            if i.Parent then
                                i.Enabled = v;
                            end;
                        end;

                        table.clear(u72);
                    end;

                    local function handoffWings() -- Line: 414
                        -- upvalues: Char (ref), Attribute (ref), clearBridge (copy)
                        local DemonKingWings = Char:FindFirstChild("DemonKingWings");

                        if not DemonKingWings or DemonKingWings:GetAttribute("SessionId") ~= Attribute then
                            return false;
                        end;

                        clearBridge();

                        return true;
                    end;

                    if u68 and u121 then
                        table.insert(u125, Char.ChildAdded:Connect(function(p128) -- Line: 420
                            -- upvalues: Char (ref), Attribute (ref), clearBridge (copy)
                            if p128.Name == "DemonKingWings" then
                                local DemonKingWings = Char:FindFirstChild("DemonKingWings");

                                if DemonKingWings and DemonKingWings:GetAttribute("SessionId") == Attribute then
                                    clearBridge();
                                end;
                            end;
                        end));
                        table.insert(u125, u48.Died:Connect(clearBridge));
                        table.insert(u125, Char.Destroying:Connect(clearBridge));
                        table.insert(u125, DemonKingState.Destroying:Connect(clearBridge));
                        table.insert(u125, RunService.Heartbeat:Connect(handoffWings));
                        local DemonKingWings = Char:FindFirstChild("DemonKingWings");

                        if DemonKingWings and DemonKingWings:GetAttribute("SessionId") == Attribute then
                            clearBridge();
                        end;
                    end;

                    local function stopTail() -- Line: 429
                        -- upvalues: u127 (ref), u126 (copy), u65 (ref)
                        if u127 then
                            return;
                        end;

                        u127 = true;

                        for _, v in u126 do
                            v:Disconnect();
                        end;

                        table.clear(u126);

                        if u65 then
                            u65:Destroy();
                        end;
                    end;

                    local function resolveOutcome() -- Line: 436
                        -- upvalues: DemonKingState (ref), clearBridge (copy), u127 (ref), u126 (copy), u65 (ref), Char (ref), Attribute (ref), math_max_ret (ref)
                        if DemonKingState.Parent and DemonKingState:GetAttribute("Outcome") ~= "Cancelled" then
                            if DemonKingState:GetAttribute("Outcome") == "Completed" then
                                local DemonKingWings = Char:FindFirstChild("DemonKingWings");

                                if DemonKingWings and DemonKingWings:GetAttribute("SessionId") == Attribute then
                                    clearBridge();
                                end;

                                if u65 and u65.Parent then
                                    u65.PlaybackSpeed = math_max_ret;

                                    if u65.IsPaused then
                                        u65:Resume();
                                    end;
                                end;

                                if DemonKingState:GetAttribute("StopReason") then
                                    if u127 then
                                        return;
                                    end;

                                    u127 = true;

                                    for _, v in u126 do
                                        v:Disconnect();
                                    end;

                                    table.clear(u126);

                                    if u65 then
                                        u65:Destroy();
                                    end;
                                end;
                            end;
                        else
                            clearBridge();

                            if u127 then
                                return;
                            end;

                            u127 = true;

                            for _, v in u126 do
                                v:Disconnect();
                            end;

                            table.clear(u126);

                            if u65 then
                                u65:Destroy();
                            end;
                        end;
                    end;

                    if u121 then
                        local AttributeChangedSignal = DemonKingState:GetAttributeChangedSignal("Outcome");
                        table.insert(u125, AttributeChangedSignal:Connect(resolveOutcome));
                        resolveOutcome();
                        task.delay(0.75, function() -- Line: 451
                            -- upvalues: DemonKingState (ref), clearBridge (copy), u127 (ref), u126 (copy), u65 (ref)
                            if DemonKingState.Parent and DemonKingState:GetAttribute("Outcome") == "Playing" then
                                clearBridge();

                                if u127 then
                                    return;
                                end;

                                u127 = true;

                                for _, v in u126 do
                                    v:Disconnect();
                                end;

                                table.clear(u126);

                                if u65 then
                                    u65:Destroy();
                                end;
                            end;
                        end);
                    end;

                    if u121 and (u65 and u65.Parent) then
                        local Health = u48.Health;
                        local os_clock_ret2 = os.clock();

                        local function startLoadedTail() -- Line: 458
                            -- upvalues: u127 (ref), u65 (ref), u66 (ref), TimePosition (ref), u3 (ref), os_clock_ret2 (copy), math_max_ret (ref), u126 (copy)
                            if u127 or not (u65.Parent and (u65.IsLoaded and not u66)) then
                                return;
                            end;

                            local v129 = math.max(TimePosition, u3.Duration) + u3.SoundOffset + (os.clock() - os_clock_ret2) * math_max_ret;

                            if u65.TimeLength <= v129 then
                                if u127 then
                                    return;
                                end;

                                u127 = true;

                                for _, v in u126 do
                                    v:Disconnect();
                                end;

                                table.clear(u126);

                                if u65 then
                                    u65:Destroy();
                                end;

                                return;
                            end;

                            local math_max_ret2 = math.max(0, v129);
                            u65.PlaybackSpeed = math_max_ret;
                            u65.TimePosition = math_max_ret2;
                            u65:Play();
                            u66 = true;
                        end;

                        table.insert(u126, u65.Ended:Connect(stopTail));
                        table.insert(u126, u65.Loaded:Connect(startLoadedTail));
                        local AttributeChangedSignal = DemonKingState:GetAttributeChangedSignal("Outcome");
                        table.insert(u126, AttributeChangedSignal:Connect(resolveOutcome));
                        local AttributeChangedSignal2 = DemonKingState:GetAttributeChangedSignal("AudioActive");
                        table.insert(u126, AttributeChangedSignal2:Connect(function() -- Line: 469
                            -- upvalues: DemonKingState (ref), u127 (ref), u126 (copy), u65 (ref)
                            if DemonKingState:GetAttribute("StopReason") then
                                if u127 then
                                    return;
                                end;

                                u127 = true;

                                for _, v in u126 do
                                    v:Disconnect();
                                end;

                                table.clear(u126);

                                if u65 then
                                    u65:Destroy();
                                end;
                            end;
                        end));
                        local AttributeChangedSignal3 = DemonKingState:GetAttributeChangedSignal("StopReason");
                        table.insert(u126, AttributeChangedSignal3:Connect(stopTail));
                        table.insert(u126, DemonKingState.Destroying:Connect(stopTail));
                        table.insert(u126, Char.ChildAdded:Connect(function(p130) -- Line: 474
                            -- upvalues: u127 (ref), u126 (copy), u65 (ref)
                            local v131;

                            if p130.Name == "CancelEmote" or (p130.Name == "CancelEmote2" or p130.Name == "Ragdoll") then
                                v131 = true;
                            elseif p130.Name == "Freeze" or p130.Name == "Slowed" then
                                local v132 = p130:GetAttribute("DontInterrupt") or p130:GetAttribute("DontInterupt");
                                v131 = not v132;
                            else
                                v131 = false;
                            end;

                            if v131 then
                                if u127 then
                                    return;
                                end;

                                u127 = true;

                                for _, v in u126 do
                                    v:Disconnect();
                                end;

                                table.clear(u126);

                                if u65 then
                                    u65:Destroy();
                                end;
                            end;
                        end));
                        table.insert(u126, u48.HealthChanged:Connect(function(p133) -- Line: 477
                            -- upvalues: Health (ref), u127 (ref), u126 (copy), u65 (ref)
                            if p133 < Health and not u127 then
                                u127 = true;

                                for _, v in u126 do
                                    v:Disconnect();
                                end;

                                table.clear(u126);

                                if u65 then
                                    u65:Destroy();
                                end;
                            end;

                            Health = p133;
                        end));
                        table.insert(u126, u48.Died:Connect(stopTail));
                        table.insert(u126, Char.Destroying:Connect(stopTail));
                        table.insert(u126, Players.LocalPlayer.CharacterAdded:Connect(function() -- Line: 482
                            -- upvalues: u51 (ref), u127 (ref), u126 (copy), u65 (ref), clearBridge (copy)
                            if u51 then
                                if not u127 then
                                    u127 = true;

                                    for _, v in u126 do
                                        v:Disconnect();
                                    end;

                                    table.clear(u126);

                                    if u65 then
                                        u65:Destroy();
                                    end;
                                end;

                                clearBridge();
                            end;
                        end));
                        resolveOutcome();
                        startLoadedTail();

                        if u66 and (u65.Parent and not (u65.Playing or (u67 or u127))) then
                            u127 = true;

                            for _, v in u126 do
                                v:Disconnect();
                            end;

                            table.clear(u126);

                            if u65 then
                                u65:Destroy();
                            end;
                        end;
                    else
                        if not u121 then
                            clearBridge();
                        end;

                        if not u127 then
                            u127 = true;

                            for _, v in u126 do
                                v:Disconnect();
                            end;

                            table.clear(u126);

                            if u65 then
                                u65:Destroy();
                            end;
                        end;
                    end;

                    if not u121 then
                        Folder:Destroy();

                        return;
                    end;

                    local v134 = 0;
                    local u135 = {};

                    for _, descendant in ipairs(Folder:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                            v134 = math.max(v134, descendant.Lifetime.Max);
                        elseif descendant:IsA("Trail") or descendant:IsA("Light") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("Beam") then
                            table.insert(u135, {
                                Object = descendant,
                                From = descendant.Transparency
                            });
                        elseif descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
                            descendant:Destroy();
                        elseif descendant:IsA("BasePart") then
                            descendant.Anchored = true;
                        end;
                    end;

                    local os_clock_ret2 = os.clock();
                    local u136 = nil;
                    u136 = RunService.Heartbeat:Connect(function() -- Line: 513
                        -- upvalues: os_clock_ret2 (copy), u135 (copy), interpolate (ref), Folder (ref), u136 (ref)
                        local v137 = (os.clock() - os_clock_ret2) / 0.25;
                        local math_clamp_ret = math.clamp(v137, 0, 1);

                        for _, v in ipairs(u135) do
                            if v.Object.Parent then
                                v.Object.Transparency = interpolate(v.From, NumberSequence.new(1), math_clamp_ret);
                            end;
                        end;

                        if math_clamp_ret >= 1 or not Folder.Parent then
                            u136:Disconnect();

                            for _, v in ipairs(u135) do
                                if v.Object.Parent then
                                    v.Object.Enabled = false;
                                end;
                            end;
                        end;
                    end);
                    Debris:AddItem(Folder, (math.clamp(v134, 0.3, 4)));
                end;

                local v138 = Bind.Destroying:Connect(function() -- Line: 526
                    -- upvalues: finish (copy)
                    finish("Stopped");
                end);
                table.insert(u53, v138);
                local v139 = Bind.AncestryChanged:Connect(function() -- Line: 527
                    -- upvalues: Bind (copy), Char (copy), finish (copy)
                    if Bind.Parent ~= Char then
                        finish("Stopped");
                    end;
                end);
                table.insert(u53, v139);
                local v140 = Char.Destroying:Connect(function() -- Line: 528
                    -- upvalues: finish (copy)
                    finish("Cancelled");
                end);
                table.insert(u53, v140);
                local v141 = u48.Died:Connect(function() -- Line: 529
                    -- upvalues: finish (copy)
                    finish("Cancelled");
                end);
                table.insert(u53, v141);
                local v142 = RealAnim.Stopped:Connect(function() -- Line: 530
                    -- upvalues: finish (copy)
                    finish("Stopped");
                end);
                table.insert(u53, v142);
                local v143 = DemonKingState:GetAttributeChangedSignal("Outcome"):Connect(function() -- Line: 531
                    -- upvalues: DemonKingState (ref), finish (copy)
                    local Attribute2 = DemonKingState:GetAttribute("Outcome");

                    if Attribute2 ~= "Playing" then
                        finish(Attribute2 == "Completed" and "Completed" or "Cancelled");
                    end;
                end);
                table.insert(u53, v143);
                local v144 = DemonKingState.Destroying:Connect(function() -- Line: 535
                    -- upvalues: finish (copy)
                    finish("Cancelled");
                end);
                table.insert(u53, v144);
                local v148 = Char.ChildAdded:Connect(function(p145) -- Line: 536
                    -- upvalues: finish (copy)
                    local v146;

                    if p145.Name == "CancelEmote" or (p145.Name == "CancelEmote2" or p145.Name == "Ragdoll") then
                        v146 = true;
                    elseif p145.Name == "Freeze" or p145.Name == "Slowed" then
                        local v147 = p145:GetAttribute("DontInterrupt") or p145:GetAttribute("DontInterupt");
                        v146 = not v147;
                    else
                        v146 = false;
                    end;

                    if v146 then
                        finish("Cancelled");
                    end;
                end);
                table.insert(u53, v148);
                local Health = u48.Health;
                local v150 = u48.HealthChanged:Connect(function(p149) -- Line: 538
                    -- upvalues: Health (ref), finish (copy)
                    if p149 < Health then
                        finish("Cancelled");
                    end;

                    Health = p149;
                end);
                table.insert(u53, v150);
                local v151 = Players.LocalPlayer.CharacterAdded:Connect(function() -- Line: 541
                    -- upvalues: u51 (copy), finish (copy)
                    if u51 then
                        finish("Cancelled");
                    end;
                end);
                table.insert(u53, v151);
                local u152 = u2.Aura:Clone();
                prepare(u152);
                u152.Parent = Folder;
                cache(u152);

                for i, v in pairs({
                    Head = "Head",
                    LeftArm = "Left Arm",
                    RightArm = "Right Arm",
                    LeftLeg = "Left Leg",
                    RightLeg = "Right Leg",
                    Torso = "Torso"
                }) do
                    local v153 = u152[i];
                    local v154 = Char:FindFirstChild(v);

                    if v154 then
                        v153.Anchored = false;
                        v153.CFrame = v154.CFrame;
                        local Weld = Instance.new("Weld");
                        Weld.Name = "DemonKingBodyWeld";
                        Weld.Part0 = v154;
                        Weld.Part1 = v153;
                        Weld.Parent = v153;
                    end;
                end;

                local u155 = clone("AreaStart1", u47.CFrame * CFrame.new(0, -3, 0));
                local u156 = clone("ChargeWing", u47.CFrame);
                u156:FindFirstChild("TorsoWeld", true).Part0 = u49;
                local u157 = clone("ChargeWingAura", u47.CFrame);
                local u158 = clone("End1", u47.CFrame * CFrame.new(0, -3, 0));
                u65 = Instance.new("Sound");
                u65.Name = u51 and "DemonKing_CutsceneSound" or "DemonKing_OutsideSound";
                u65.SoundId = u51 and u3.CutsceneSoundId or u3.OutsideSoundId;
                u65.Volume = 1;
                u65.Looped = false;
                u65.RollOffMode = Enum.RollOffMode.InverseTapered;
                u65.RollOffMinDistance = 8;
                u65.RollOffMaxDistance = 85;
                u65.SoundGroup = SoundService:FindFirstChild("Sounds");
                local v159;

                if u51 then
                    v159 = SoundService or u49;
                else
                    v159 = u49;
                end;

                u65.Parent = v159;

                local function syncSound(p160) -- Line: 563
                    -- upvalues: u65 (ref), u58 (ref), RealAnim (copy), u3 (ref), u67 (ref), u66 (ref)
                    if not (u65 and (u65.Parent and (u65.IsLoaded and not u58))) then
                        return;
                    end;

                    local math_max_ret2 = math.max(0, RealAnim.Speed);
                    local v161 = RealAnim.TimePosition + u3.SoundOffset;
                    local math_max_ret3 = math.max(0, u65.TimeLength - 0.001);
                    local math_clamp_ret = math.clamp(v161, 0, math_max_ret3);

                    if math_max_ret2 == 0 then
                        if u65.Playing then
                            u65:Pause();
                            u67 = true;
                        end;

                        return;
                    end;

                    u65.PlaybackSpeed = math_max_ret2;

                    if not u66 then
                        u65.TimePosition = math_clamp_ret;
                        u65:Play();
                        u66 = true;

                        return;
                    end;

                    if not u67 then
                        if u65.Playing then
                            local v162 = math_clamp_ret - u65.TimePosition;

                            if p160 or math.abs(v162) > 0.12 then
                                u65.TimePosition = math_clamp_ret;

                                return;
                            end;

                            if math.abs(v162) > 0.025 then
                                u65.PlaybackSpeed = math_max_ret2 + math.clamp(v162 * 0.8, -math_max_ret2 * 0.06, math_max_ret2 * 0.06);
                            end;
                        end;

                        return;
                    end;

                    u65.TimePosition = math_clamp_ret;
                    u65:Resume();
                    u67 = false;
                end;

                local v163 = u65.Loaded:Connect(function() -- Line: 590
                    -- upvalues: syncSound (copy)
                    syncSound(true);
                end);
                table.insert(u53, v163);
                syncSound(true);

                if u51 then
                    local cutsceneEvent = u1.cutsceneEvent;
                    local v171 = {
                        EmoteCall = true,
                        ActualPart = "camera",
                        NoLerp = true,
                        NoFov = true,
                        Time = true,
                        deletiontime = 180,
                        Char = Char,
                        From = u47,
                        Offset = CFrame.new(0, -3.344, 0.141) * CFrame.Angles(0, 3.141592653589793, 0),
                        SpecificRig = u2.CamRigWithLetterBox,
                        Anim = u3.CameraAnimation,
                        AnimSent = RealAnim,
                        Bind = Bind,
                        TimePosition = RealAnim.TimePosition,
                        CustomSpeed = RealAnim.Speed,

                        CameraOverride = function(p164, p165, p166, p167) -- Line: 601, Name: CameraOverride
                            -- upvalues: RealAnim (copy), u73 (ref), u58 (ref), Bind (copy), Char (copy), u48 (copy), u3 (ref), u70 (ref), CFrame2 (ref), FieldOfView (ref)
                            local TimePosition2 = RealAnim.TimePosition;

                            if u73 then
                                u73(TimePosition2);
                            end;

                            if not u58 then
                                local v168 = not u58;

                                if v168 then
                                    if Bind.Parent == Char then
                                        v168 = Char:IsDescendantOf(workspace);

                                        if v168 then
                                            if u48.Health > 0 then
                                                v168 = RealAnim.IsPlaying;
                                            else
                                                v168 = false;
                                            end;
                                        end;
                                    else
                                        v168 = false;
                                    end;
                                end;

                                if v168 then
                                    if p166 and p166.IsPlaying then
                                        p165:SetAttribute("AnimSpeedAdjustment", RealAnim.Speed);

                                        if math.abs(p166.TimePosition - TimePosition2) > 0.016666666666666666 then
                                            p166.TimePosition = math.min(TimePosition2, u3.Duration - 0.001);
                                        end;

                                        p166:AdjustSpeed(RealAnim.Speed);
                                    end;

                                    local CFrame3 = p167.CFrame;

                                    if TimePosition2 >= 2.8166666666666664 and TimePosition2 < 3.416666666666667 then
                                        if u70 and u70.Parent then
                                            local v169 = 3.141592653589793 * math.clamp(TimePosition2 - 2.8166666666666664, 0, 1);
                                            local v170 = -(math.cos(v169) - 1) / 2;
                                            CFrame3 = u70.CamStart.CFrame:Lerp(u70.CamEnd.CFrame, v170);
                                        else
                                            CFrame3 = CFrame2;
                                        end;
                                    end;

                                    CFrame2 = CFrame3;
                                    FieldOfView = workspace.CurrentCamera.FieldOfView;

                                    return CFrame3;
                                end;
                            end;

                            return nil;
                        end
                    };
                    local v172, v173, v174, _, v175 = pcall(cutsceneEvent, v171);

                    if v172 and v174 then
                        u59 = v173;
                        u60 = v174;
                        u61 = v175;
                        prepare(u60);
                        cache(u60);
                        local v176 = not u58;

                        if v176 then
                            if Bind.Parent == Char then
                                v176 = Char:IsDescendantOf(workspace);

                                if v176 then
                                    if u48.Health > 0 then
                                        v176 = RealAnim.IsPlaying;
                                    else
                                        v176 = false;
                                    end;
                                end;
                            else
                                v176 = false;
                            end;
                        end;

                        if not v176 then
                            if v173 then
                                pcall(v173);
                            end;

                            if v174.Parent then
                                v174:Destroy();
                            end;

                            return;
                        end;

                        local v177 = u60.Destroying:Connect(finish);
                        table.insert(u53, v177);

                        if u61 then
                            u61.Looped = false;
                            u61.TimePosition = math.min(RealAnim.TimePosition, u3.Duration - 0.001);
                            u61:AdjustSpeed(RealAnim.Speed);
                        end;

                        u62 = Instance.new("ScreenGui");
                        u62.Name = "DemonKing_CinematicOverlay";
                        u62.IgnoreGuiInset = true;
                        u62.ResetOnSpawn = false;
                        u62.DisplayOrder = 100;
                        u63 = Instance.new("ImageLabel");
                        u63.Name = "Vignette";
                        u63.Size = UDim2.fromScale(1, 1);
                        u63.BackgroundTransparency = 1;
                        u63.ImageColor3 = Color3.new(0, 0, 0);
                        u63.ImageTransparency = 0;
                        u63.Image = "rbxassetid://122370196604416";
                        u63.Parent = u62;
                        u64 = Instance.new("Frame");
                        u64.Name = "Black";
                        u64.Size = UDim2.fromScale(1, 1);
                        u64.BackgroundColor3 = Color3.new(0, 0, 0);
                        u64.BackgroundTransparency = 0;
                        u64.BorderSizePixel = 0;
                        u64.ZIndex = 2;
                        u64.Parent = u62;
                        u62.Parent = Players.LocalPlayer.PlayerGui;
                    else
                        warn("[Demon King] Camera setup: " .. tostring(v173));
                    end;
                end;

                table.insert(u54, {
                    Time = 0,
                    Done = false,

                    Callback = function() -- Line: 669
                        -- upvalues: setEnabled (copy), u155 (copy), u152 (copy), u60 (ref), tween (copy), u64 (ref)
                        setEnabled(u155, true, 0);
                        setEnabled(u152, true, 0);

                        if u60 then
                            setEnabled(u60.camera.Windstuff, true, 0);
                            setEnabled(u60.cameraFX, true, 0);
                            tween(workspace.CurrentCamera, "FieldOfView", 55, 1, 0);
                            tween(u64, "BackgroundTransparency", 1, 2.5, 0);
                        end;
                    end
                });
                table.insert(u54, {
                    Time = 0.8333333333333334,
                    Done = false,

                    Callback = function() -- Line: 679
                        -- upvalues: setEnabled (copy), u156 (copy), u60 (ref), tween (copy)
                        setEnabled(u156.Stage1, true, 0.8333333333333334);

                        if u60 then
                            setEnabled(u60.Stage1, true, 0.8333333333333334);
                            tween(workspace.CurrentCamera, "FieldOfView", 60, 0.2, 0.8333333333333334);
                        end;
                    end
                });
                table.insert(u54, {
                    Time = 1.1666666666666667,
                    Done = false,

                    Callback = function() -- Line: 686
                        -- upvalues: setEnabled (copy), u156 (copy), u157 (copy), u60 (ref), tween (copy)
                        setEnabled(u156.Stage2, true, 1.1666666666666667);
                        setEnabled(u157, true, 1.1666666666666667);

                        if u60 then
                            setEnabled(u60.cameraFX.Firestuff, false, 1.1666666666666667);
                            setEnabled(u60.camera.C, true, 1.1666666666666667);
                            tween(workspace.CurrentCamera, "FieldOfView", 70, 0.1, 1.1666666666666667);
                        end;
                    end
                });
                table.insert(u54, {
                    Time = 1.8666666666666667,
                    Done = false,

                    Callback = function() -- Line: 695
                        -- upvalues: pulse (copy), u156 (copy), u158 (copy), u155 (copy), setEnabled (copy), u157 (copy), u152 (copy), clone (copy), u47 (copy), u51 (copy), u68 (ref), u49 (copy), hidePreviousWings (copy), tween (copy), u69 (ref), u60 (ref), u2 (ref), Lighting (ref), u57 (copy), u54 (copy), scaleParticles (copy), u64 (ref), u70 (ref), fadeTransparency (copy)
                        pulse(u156.Emit, 1.8666666666666667);
                        pulse(u158, 1.8666666666666667);
                        pulse(u155, 1.8666666666666667);
                        setEnabled(u155, false, 1.8666666666666667);
                        setEnabled(u156.Stage1, false, 1.8666666666666667);
                        setEnabled(u156.Stage2, false, 1.8666666666666667);
                        setEnabled(u157, false, 1.8666666666666667);
                        setEnabled(u152, false, 1.8666666666666667);
                        local v178 = clone("VoidCrater", u47.CFrame * CFrame.new(0, -3, 0));
                        local v179 = not u51 and v178:FindFirstChild("Crater", true);

                        if v179 then
                            v179:Destroy();
                        end;

                        pulse(v178, 1.8666666666666667);
                        u68 = clone("Wings", u49.CFrame);
                        hidePreviousWings();
                        local PrimaryPart = u68.PrimaryPart;
                        PrimaryPart.TorsoWeld.Part0 = u49;

                        for _, descendant in ipairs(u68:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                descendant.Width0 = 0;
                                descendant.Width1 = 0;
                                descendant.Enabled = true;
                                tween(descendant, "Width0", descendant:GetAttribute("Width0"), 0.5, 1.8666666666666667, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out);
                                tween(descendant, "Width1", descendant:GetAttribute("Width1"), 0.5, 1.8666666666666667, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out);
                            elseif descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = true;
                            end;
                        end;

                        for _, v in ipairs({ "LeftWing1", "RightWing1", "LeftWing2", "RightWing2" }) do
                            local v180 = PrimaryPart[v];
                            local C0 = v180.C0;
                            v180.C0 = PrimaryPart.TorsoWeld.C0;
                            tween(v180, "C0", C0, 0.25, 1.8666666666666667 + (v:sub(-1) == "2" and 0.15 or 0), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                        end;

                        u69 = {};

                        for _, descendant in ipairs(u68:GetDescendants()) do
                            if descendant:IsA("Attachment") and descendant.Parent ~= PrimaryPart then
                                table.insert(u69, {
                                    Object = descendant,
                                    Base = descendant.Position
                                });
                            end;
                        end;

                        if not u60 then
                            return;
                        end;

                        for _, v in ipairs({ "Test", "Test2" }) do
                            local u181 = u2[v]:Clone();
                            u181.Parent = Lighting;
                            table.insert(u57, u181);
                            table.insert(u54, {
                                Time = 6.866666666666667,
                                Done = false,

                                Callback = function() -- Line: 738
                                    -- upvalues: u181 (copy)
                                    u181:Destroy();
                                end
                            });
                        end;

                        setEnabled(u60.cameraFX, false, 1.8666666666666667);
                        setEnabled(u60.camera.C, false, 1.8666666666666667);
                        setEnabled(u60.Stage1, false, 1.8666666666666667);
                        setEnabled(u60.camera.Windstuff, false, 1.8666666666666667);
                        local Void = u60.Void;
                        setEnabled(Void.Loop, true, 1.8666666666666667);
                        pulse(Void.Cast, 1.8666666666666667);
                        scaleParticles(Void, 8, 1, 1.8666666666666667);
                        table.insert(u54, {
                            Time = 2.5666666666666664,
                            Done = false,

                            Callback = function() -- Line: 746
                                -- upvalues: tween (ref), u64 (ref)
                                tween(u64, "BackgroundTransparency", 0, 0.25, 2.5666666666666664);
                            end
                        });
                        table.insert(u54, {
                            Time = 2.8166666666666664,
                            Done = false,

                            Callback = function() -- Line: 747
                                -- upvalues: setEnabled (ref), Void (copy), u70 (ref), clone (ref), u47 (ref), tween (ref), u64 (ref)
                                setEnabled(Void, false, 2.8166666666666664);
                                u70 = clone("Vortex", u47.CFrame * CFrame.new(0, 200, 0));
                                setEnabled(u70, true, 2.8166666666666664);
                                tween(u64, "BackgroundTransparency", 1, 0.2, 2.8166666666666664);
                            end
                        });
                        table.insert(u54, {
                            Time = 3.2666666666666666,
                            Done = false,

                            Callback = function() -- Line: 753
                                -- upvalues: setEnabled (ref), u70 (ref)
                                setEnabled(u70, false, 3.2666666666666666);
                            end
                        });
                        table.insert(u54, {
                            Time = 3.416666666666667,
                            Done = false,

                            Callback = function() -- Line: 754
                                -- upvalues: u60 (ref), pulse (ref), setEnabled (ref), tween (ref)
                                local Screen = u60.Screen;
                                local Screen2 = u60.Screen2;
                                Screen2.BG.Transparency = 0;
                                pulse(Screen.Root.Emit, 3.416666666666667);
                                setEnabled(Screen, true, 3.416666666666667);
                                setEnabled(Screen2, true, 3.416666666666667);

                                for _, descendant in ipairs(Screen:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local Width0 = descendant.Width0;
                                        local Width1 = descendant.Width1;
                                        descendant.Width0 = 0;
                                        descendant.Width1 = 0;
                                        tween(descendant, "Width0", Width0, 0.15, 3.416666666666667, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                                        tween(descendant, "Width1", Width1, 0.15, 3.416666666666667, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                                    end;
                                end;
                            end
                        });
                        table.insert(u54, {
                            Time = 4.416666666666666,
                            Done = false,

                            Callback = function() -- Line: 769
                                -- upvalues: u60 (ref), scaleParticles (ref), tween (ref), fadeTransparency (ref)
                                local Screen2 = u60.Screen2;
                                scaleParticles(Screen2.Fire, 6, 2, 4.416666666666666);

                                for _, descendant in ipairs(Screen2.Fire:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        tween(descendant, "Speed", NumberRange.new(6), 2, 4.416666666666666, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                                    end;
                                end;

                                fadeTransparency(Screen2.BG.X1, 0, 2, 4.416666666666666);
                            end
                        });
                        table.insert(u54, {
                            Time = 5.416666666666666,
                            Done = false,

                            Callback = function() -- Line: 781
                                -- upvalues: fadeTransparency (ref), u60 (ref), setEnabled (ref)
                                fadeTransparency(u60.Screen.Root.Main, 1, 0.3, 5.416666666666666);
                                setEnabled(u60.Screen, false, 5.416666666666666);
                            end
                        });
                        table.insert(u54, {
                            Time = 7.416666666666666,
                            Done = false,

                            Callback = function() -- Line: 785
                                -- upvalues: setEnabled (ref), u60 (ref), tween (ref)
                                setEnabled(u60.Screen2, false, 7.416666666666666);
                                tween(u60.Screen2.BG, "Transparency", 1, 0.15, 7.416666666666666, Enum.EasingStyle.Sine, Enum.EasingDirection.In);
                            end
                        });
                        table.insert(u54, {
                            Time = 7.916666666666666,
                            Done = false,

                            Callback = function() -- Line: 790
                                -- upvalues: u60 (ref), setEnabled (ref)
                                u60.Screen:Destroy();
                                u60.Screen2:Destroy();
                                setEnabled(u60.camera.Windstuff, true, 7.916666666666666);
                            end
                        });
                    end
                });
                table.insert(u54, {
                    Time = 4.15,
                    Done = false,

                    Callback = function() -- Line: 795
                        -- upvalues: u60 (ref), setEnabled (copy)
                        if u60 then
                            setEnabled(u60.Stage3, true, 4.15);
                        end;
                    end
                });
                table.insert(u54, {
                    Time = 7.433333333333334,
                    Done = false,

                    Callback = function() -- Line: 798
                        -- upvalues: u71 (ref), clone (copy), u47 (copy), setEnabled (copy), u60 (ref), u54 (copy)
                        u71 = clone("ChargeupEnd", u47.CFrame);
                        setEnabled(u71, true, 7.433333333333334);

                        if u60 then
                            setEnabled(u60.Stage3, false, 7.433333333333334);
                            setEnabled(u60.camera.D, true, 7.433333333333334);
                        end;

                        table.insert(u54, {
                            Time = 11.433333333333334,
                            Done = false,

                            Callback = function() -- Line: 806
                                -- upvalues: setEnabled (ref), u71 (ref), u60 (ref)
                                setEnabled(u71, false, 11.433333333333334);

                                if u60 then
                                    setEnabled(u60.camera.D, false, 11.433333333333334);
                                end;

                                u71:SetAttribute("DemonKingRotationFinished", true);
                            end
                        });
                    end
                });
                local u182 = u3.Duration - u3.VignetteFadeDuration;
                table.insert(u54, {
                    Done = false,
                    Time = u182,

                    Callback = function() -- Line: 814
                        -- upvalues: tween (copy), u63 (ref), u3 (ref), u182 (copy)
                        tween(u63, "ImageTransparency", 1, u3.VignetteFadeDuration, u182, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
                    end
                });

                u73 = function(p183) -- Line: 819
                    -- upvalues: u58 (ref), Bind (copy), Char (copy), u48 (copy), RealAnim (copy), finish (copy), TimePosition (ref), u60 (ref), CFrame2 (ref), FieldOfView (ref), math_max_ret (ref), u54 (copy), u55 (copy), interpolate (ref), eased (copy), u69 (ref), u71 (ref), u47 (copy), syncSound (copy), u3 (ref), os_clock_ret (copy)
                    local v184 = not u58;

                    if v184 then
                        if Bind.Parent == Char then
                            v184 = Char:IsDescendantOf(workspace);

                            if v184 then
                                if u48.Health > 0 then
                                    v184 = RealAnim.IsPlaying;
                                else
                                    v184 = false;
                                end;
                            end;
                        else
                            v184 = false;
                        end;
                    end;

                    if not v184 then
                        finish();

                        return;
                    end;

                    TimePosition = p183;

                    if u60 and workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable then
                        CFrame2 = workspace.CurrentCamera.CFrame;
                        FieldOfView = workspace.CurrentCamera.FieldOfView;
                    end;

                    if RealAnim.Speed > 0 then
                        math_max_ret = RealAnim.Speed;
                    end;

                    while true do
                        local v185 = nil;

                        for _, v in ipairs(u54) do
                            if not (v.Done or (v.Time > p183 or v185 and v.Time >= v185.Time)) then
                                v185 = v;
                            end;
                        end;

                        if not v185 then
                            for i, v in pairs(u55) do
                                if i.Parent then
                                    local v186 = v;
                                    local v187 = i;

                                    for i2, v2 in pairs(v) do
                                        if v2.Time <= p183 then
                                            v187[i2] = interpolate(v2.From, v2.To, eased(v2, p183));

                                            if v2.Time + v2.Duration <= p183 then
                                                v186[i2] = nil;
                                            end;
                                        end;
                                    end;
                                else
                                    u55[i] = nil;
                                end;
                            end;

                            if u69 then
                                for i, v in ipairs(u69) do
                                    if v.Object.Parent then
                                        local v188 = (p183 + i * 0.5) * 4;
                                        local Object = v.Object;
                                        local Base = v.Base;
                                        local math_sin_ret = math.sin(v188);
                                        local math_cos_ret = math.cos(v188 * 1.2);
                                        local math_sin_ret2 = math.sin(v188 * 0.7);
                                        Object.Position = Base + Vector3.new(math_sin_ret, math_cos_ret, math_sin_ret2) * 0.25;
                                    end;
                                end;
                            end;

                            if u71 and (u71.Parent and not u71:GetAttribute("DemonKingRotationFinished")) then
                                u71:SetPrimaryPartCFrame(u47.CFrame * CFrame.Angles(0, math.clamp(p183 - 7.433333333333334, 0, 4) * 1.2217304763960306, 0));
                            end;

                            syncSound(false);

                            if u3.Duration <= p183 or os.clock() - os_clock_ret > 180 then
                                finish();
                            end;

                            return;
                        end;

                        v185.Done = true;
                        v185.Callback();
                    end;
                end;

                for _, v in ipairs(u3.Markers) do
                    local v190 = RealAnim:GetMarkerReachedSignal(v.Name):Connect(function() -- Line: 865
                        -- upvalues: u58 (ref), Bind (copy), Char (copy), u48 (copy), RealAnim (copy), u73 (ref), v (copy)
                        local v189 = not u58;

                        if v189 then
                            if Bind.Parent == Char then
                                v189 = Char:IsDescendantOf(workspace);

                                if v189 then
                                    if u48.Health > 0 then
                                        v189 = RealAnim.IsPlaying;
                                    else
                                        v189 = false;
                                    end;
                                end;
                            else
                                v189 = false;
                            end;
                        end;

                        if v189 then
                            u73((math.max(RealAnim.TimePosition, v.Time)));
                        end;
                    end);
                    table.insert(u53, v190);
                end;

                local v191 = RunService.Heartbeat:Connect(function() -- Line: 869
                    -- upvalues: u73 (ref), RealAnim (copy)
                    u73(RealAnim.TimePosition);
                end);
                table.insert(u53, v191);
                u73(RealAnim.TimePosition);
            end);
        end
    };
end;