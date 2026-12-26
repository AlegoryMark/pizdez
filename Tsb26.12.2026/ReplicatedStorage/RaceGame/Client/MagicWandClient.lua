-- LocalScript: MagicWandClient
-- Path: ReplicatedStorage/RaceGame/Client/MagicWandClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local CollectionService = game:GetService("CollectionService");
local UserInputService = game:GetService("UserInputService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local TargetWarning = require(KartShared:WaitForChild("TargetWarning"));
local WandSwapEvent = KartShared:WaitForChild("WandSwapEvent");
local WandAimEvent = KartShared:WaitForChild("WandAimEvent");
local u1 = RaceGame:WaitForChild("GemAssets"):WaitForChild("StarAura"):FindFirstChildWhichIsA("ParticleEmitter", true);
local WindTime = RaceGame:WaitForChild("WandAssets"):WaitForChild("WindTime");
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local ButtonX = Enum.KeyCode.ButtonX;
local u2 = { "Glint", "Glow", "Light", "Trail", "Charge" };
local u3 = { "CastGlint", "CastGlow" };
local u4 = {};

local function kartOf(p5) -- Line: 42
    -- upvalues: Karts (copy)
    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == p5 then
            return child;
        end;
    end;

    return nil;
end;

local function castTrack(p6) -- Line: 51
    -- upvalues: u4 (copy), LocalPlayer (copy)
    local v7 = u4[p6];
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character = Character:FindFirstChildOfClass("Animator");
    end;

    local Cast = p6:FindFirstChild("Cast");

    if not (v7 and (Character and Cast)) then
        return nil;
    end;

    if v7.animator ~= Character then
        v7.animator = Character;
        v7.track = Character:LoadAnimation(Cast);
        v7.track.Looped = false;
        v7.track.Priority = Enum.AnimationPriority.Action2;
    end;

    return v7.track;
end;

local function cast(p8) -- Line: 69
    -- upvalues: u4 (copy), LocalPlayer (copy), castTrack (copy)
    if not u4[p8] or p8.Parent ~= LocalPlayer.Character then
        return;
    end;

    local v9 = castTrack(p8);

    if v9 and not v9.IsPlaying then
        v9:Play(0.1);
    end;
end;

local function showTip(p10, p11) -- Line: 79
    -- upvalues: u2 (copy)
    for _, v in u2 do
        local v12 = p10:FindFirstChild(v);

        if v12 and (v12:IsA("ParticleEmitter") or (v12:IsA("Trail") or v12:IsA("Light"))) then
            if v12:IsA("ParticleEmitter") or v12:IsA("Trail") then
                v12:Clear();
            end;

            v12.Enabled = p11;

            if p11 and v12.Name == "Glint" then
                v12:Emit(1);
            end;
        end;
    end;
end;

local function burst(p13, p14) -- Line: 94
    -- upvalues: u3 (copy), Debris (copy)
    if p14 then
        p14 = p14:FindFirstChild("Right Arm") or (p14:FindFirstChild("RightHand") or p14:FindFirstChild("HumanoidRootPart"));
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "WandCastBurst";

    if not (p14 and p14:IsA("BasePart")) then
        p14 = workspace.Terrain;
    end;

    Attachment.Parent = p14;
    local v15;

    if p13:IsA("Attachment") then
        v15 = p13.WorldCFrame;
    else
        v15 = p13.CFrame;
    end;

    Attachment.WorldCFrame = v15;
    local v16 = 0;

    for _, v in u3 do
        local v17 = p13:FindFirstChild(v);

        if v17 and v17:IsA("ParticleEmitter") then
            local v18 = v17:Clone();
            v18.Enabled = false;
            v18.Parent = Attachment;
            v18:Emit(v17:GetAttribute("EmitCount") or 1);
            v16 = math.max(v16, v18.Lifetime.Max);
        end;
    end;

    Debris:AddItem(Attachment, v16 + 0.2);
end;

local NumberValue = Instance.new("NumberValue");
local u19 = nil;
local u20 = false;
local u21 = 0;
local u22 = nil;

local function applyFov() -- Line: 121
    -- upvalues: u22 (ref), u21 (ref), NumberValue (copy), u19 (ref), RunService (copy), u20 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local FieldOfView = workspace_CurrentCamera.FieldOfView;

    if u22 and math.abs(FieldOfView - u22) < 0.001 then
        FieldOfView = FieldOfView - u21;
    end;

    u21 = NumberValue.Value;
    u22 = math.clamp(FieldOfView + u21, 1, 120);
    workspace_CurrentCamera.FieldOfView = u22;

    if not u19 and NumberValue.Value <= 0.001 then
        RunService:UnbindFromRenderStep("WandChargeFov");
        u20 = false;
        u21 = 0;
        u22 = nil;
    end;
end;

local function easeFov(p23, p24, p25) -- Line: 137
    -- upvalues: u19 (ref), u20 (ref), RunService (copy), applyFov (copy), TweenService (copy), NumberValue (copy)
    if u19 then
        u19:Cancel();
    end;

    if not u20 then
        u20 = true;
        RunService:BindToRenderStep("WandChargeFov", Enum.RenderPriority.Camera.Value + 4, applyFov);
    end;

    local u26 = TweenService:Create(NumberValue, TweenInfo.new(p24, Enum.EasingStyle.Sine, p25), {
        Value = p23
    });
    u19 = u26;
    u26.Completed:Once(function() -- Line: 147
        -- upvalues: u19 (ref), u26 (copy)
        if u19 == u26 then
            u19 = nil;
        end;
    end);
    u26:Play();
end;

local u27 = {
    charge = 0,
    victim = 0
};

local function wantFov(p28, p29, p30) -- Line: 156
    -- upvalues: u27 (copy), easeFov (copy)
    u27[p28] = p29;
    easeFov(math.max(u27.charge, u27.victim), p30, Enum.EasingDirection.InOut);
end;

local u31 = nil;

local function chargeCamera(p32) -- Line: 162
    -- upvalues: u31 (ref), CameraShake (copy), KartConfig (copy), u27 (copy), easeFov (copy)
    if u31 then
        CameraShake.stop(u31);
        u31 = nil;
    end;

    if not p32 then
        local WandChargeFovBackTime = KartConfig.WandChargeFovBackTime;
        u27.charge = 0;
        easeFov(math.max(u27.charge, u27.victim), WandChargeFovBackTime, Enum.EasingDirection.InOut);

        return;
    end;

    local table_clone_ret = table.clone(KartConfig.WandChargeShake);
    table_clone_ret.Sustain = (1 / 0);
    u31 = CameraShake.add(table_clone_ret);
    local WandChargeFovOutTime = KartConfig.WandChargeFovOutTime;
    u27.charge = KartConfig.WandChargeFov;
    easeFov(math.max(u27.charge, u27.victim), WandChargeFovOutTime, Enum.EasingDirection.InOut);
end;

local function onWave(u33, p34, u35) -- Line: 177
    -- upvalues: KartSfx (copy), showTip (copy), LocalPlayer (copy), u31 (ref), CameraShake (copy), KartConfig (copy), u27 (copy), easeFov (copy), WandAimEvent (copy), burst (copy), ScreenFlash (copy), WandSwapEvent (copy)
    local HumanoidRootPart = u35:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart then
        KartSfx.play("WandCast", HumanoidRootPart);
    end;

    local Tip = u33:FindFirstChild("Tip", true);

    if not Tip then
        return;
    end;

    showTip(Tip, true);
    local u36 = u35 == LocalPlayer.Character;

    if u36 then
        if u31 then
            CameraShake.stop(u31);
            u31 = nil;
        end;

        local table_clone_ret = table.clone(KartConfig.WandChargeShake);
        table_clone_ret.Sustain = (1 / 0);
        u31 = CameraShake.add(table_clone_ret);
        local WandChargeFovOutTime = KartConfig.WandChargeFovOutTime;
        u27.charge = KartConfig.WandChargeFov;
        easeFov(math.max(u27.charge, u27.victim), WandChargeFovOutTime, Enum.EasingDirection.InOut);
        WandAimEvent:FireServer(true);
    end;

    local u37 = {};
    local u38 = false;

    local function finish(p39) -- Line: 194
        -- upvalues: u38 (ref), u37 (copy), showTip (ref), Tip (copy), u36 (copy), u31 (ref), CameraShake (ref), KartConfig (ref), u27 (ref), easeFov (ref), WandAimEvent (ref), burst (ref), u35 (copy), ScreenFlash (ref), WandSwapEvent (ref)
        if u38 then
            return;
        end;

        u38 = true;

        for _, v in u37 do
            v:Disconnect();
        end;

        showTip(Tip, false);

        if u36 then
            if u31 then
                CameraShake.stop(u31);
                u31 = nil;
            end;

            local WandChargeFovBackTime = KartConfig.WandChargeFovBackTime;
            u27.charge = 0;
            easeFov(math.max(u27.charge, u27.victim), WandChargeFovBackTime, Enum.EasingDirection.InOut);

            if not p39 then
                WandAimEvent:FireServer(false);
            end;
        end;

        if p39 then
            burst(Tip, u35);

            if u36 then
                ScreenFlash.flash(KartConfig.WandCastFlash);
                CameraShake.add(KartConfig.WandCastShake);
                WandSwapEvent:FireServer();
            end;
        end;
    end;

    local MarkerReachedSignal = p34:GetMarkerReachedSignal("Cast");
    table.insert(u37, MarkerReachedSignal:Connect(function() -- Line: 218
        -- upvalues: finish (copy)
        finish(true);
    end));
    table.insert(u37, p34.Stopped:Connect(function() -- Line: 221
        -- upvalues: u38 (ref), u37 (copy), showTip (ref), Tip (copy), u36 (copy), u31 (ref), CameraShake (ref), KartConfig (ref), u27 (ref), easeFov (ref), WandAimEvent (ref)
        if u38 then
            return;
        end;

        u38 = true;

        for _, v in u37 do
            v:Disconnect();
        end;

        showTip(Tip, false);

        if u36 then
            if u31 then
                CameraShake.stop(u31);
                u31 = nil;
            end;

            local WandChargeFovBackTime = KartConfig.WandChargeFovBackTime;
            u27.charge = 0;
            easeFov(math.max(u27.charge, u27.victim), WandChargeFovBackTime, Enum.EasingDirection.InOut);
            WandAimEvent:FireServer(false);
        end;
    end));
    table.insert(u37, u33.AncestryChanged:Connect(function() -- Line: 224
        -- upvalues: u33 (copy), u35 (copy), u38 (ref), u37 (copy), showTip (ref), Tip (copy), u36 (copy), u31 (ref), CameraShake (ref), KartConfig (ref), u27 (ref), easeFov (ref), WandAimEvent (ref)
        if u33.Parent ~= u35 then
            if u38 then
                return;
            end;

            u38 = true;

            for _, v in u37 do
                v:Disconnect();
            end;

            showTip(Tip, false);

            if u36 then
                if u31 then
                    CameraShake.stop(u31);
                    u31 = nil;
                end;

                local WandChargeFovBackTime = KartConfig.WandChargeFovBackTime;
                u27.charge = 0;
                easeFov(math.max(u27.charge, u27.victim), WandChargeFovBackTime, Enum.EasingDirection.InOut);
                WandAimEvent:FireServer(false);
            end;
        end;
    end));
end;

local function animationNumber(p40) -- Line: 231
    if p40 then
        p40 = string.match(p40, "%d+");
    end;

    return p40;
end;

local function watchHolder(u41) -- Line: 235
    -- upvalues: u4 (copy), onWave (copy)
    local v42 = u4[u41];

    if not v42 then
        return;
    end;

    if v42.holderConnection then
        v42.holderConnection:Disconnect();
        v42.holderConnection = nil;
    end;

    local Parent = u41.Parent;
    local v43;

    if Parent then
        v43 = Parent:FindFirstChildOfClass("Humanoid");
    else
        v43 = Parent;
    end;

    if v43 then
        v43 = v43:FindFirstChildOfClass("Animator");
    end;

    local Cast = u41:FindFirstChild("Cast");

    if not (v43 and Cast) then
        return;
    end;

    local AnimationId = Cast.AnimationId;

    if AnimationId then
        AnimationId = string.match(AnimationId, "%d+");
    end;

    v42.holderConnection = v43.AnimationPlayed:Connect(function(p44) -- Line: 252
        -- upvalues: u41 (copy), Parent (copy), AnimationId (copy), onWave (ref)
        if u41.Parent == Parent and p44.Animation then
            local AnimationId2 = p44.Animation.AnimationId;

            if AnimationId2 then
                AnimationId2 = string.match(AnimationId2, "%d+");
            end;

            if AnimationId2 == AnimationId then
                onWave(u41, p44, Parent);
            end;
        end;
    end);
end;

local function trackWand(u45) -- Line: 259
    -- upvalues: u4 (copy), watchHolder (copy), UserInputService (copy), LocalPlayer (copy), castTrack (copy), kartOf (copy)
    if not u45:IsA("Tool") or u4[u45] then
        return;
    end;

    u4[u45] = {};
    u45.AncestryChanged:Connect(function() -- Line: 264
        -- upvalues: u45 (copy), u4 (ref), watchHolder (ref)
        if u45:IsDescendantOf(game) then
            watchHolder(u45);

            return;
        end;

        local v46 = u4[u45];

        if v46 and v46.holderConnection then
            v46.holderConnection:Disconnect();
        end;

        u4[u45] = nil;
    end);
    watchHolder(u45);
    u45.Activated:Connect(function() -- Line: 277
        -- upvalues: UserInputService (ref), u45 (copy), u4 (ref), LocalPlayer (ref), castTrack (ref)
        if string.find(UserInputService:GetLastInputType().Name, "Gamepad") then
            return;
        end;

        local v47 = u45;

        if u4[v47] then
            if v47.Parent ~= LocalPlayer.Character then
                return;
            end;

            local v48 = castTrack(v47);

            if v48 and not v48.IsPlaying then
                v48:Play(0.1);
            end;
        end;
    end);
    u45.Equipped:Connect(function() -- Line: 284
        -- upvalues: kartOf (ref), LocalPlayer (ref), u45 (copy)
        local v49 = kartOf(LocalPlayer.UserId);

        if v49 and (v49:GetAttribute("Boulder") and u45.Parent == LocalPlayer.Character) then
            task.defer(function() -- Line: 287
                -- upvalues: LocalPlayer (ref)
                local v50 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

                if v50 then
                    v50:UnequipTools();
                end;
            end);
        end;
    end);
    u45.Unequipped:Connect(function() -- Line: 295
        -- upvalues: u4 (ref), u45 (copy)
        local v51 = u4[u45];

        if v51 and (v51.track and v51.track.IsPlaying) then
            v51.track:Stop(0.2);
        end;
    end);
end;

CollectionService:GetInstanceAddedSignal("MagicWand"):Connect(trackWand);

for _, v in CollectionService:GetTagged("MagicWand") do
    trackWand(v);
end;

local u52 = nil;

local function whiteScreen() -- Line: 309
    -- upvalues: u52 (ref), LocalPlayer (copy), KartConfig (copy), TweenService (copy)
    if not (u52 and u52.Parent) then
        u52 = Instance.new("ScreenGui");
        u52.Name = "WandSwapFlash";
        u52.ScreenInsets = Enum.ScreenInsets.None;
        u52.ClipToDeviceSafeArea = false;
        u52.ResetOnSpawn = false;
        u52.DisplayOrder = 49;
        local Frame = Instance.new("Frame");
        Frame.Name = "White";
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.Parent = u52;
        u52.Parent = LocalPlayer:WaitForChild("PlayerGui");
    end;

    local White = u52.White;
    White.BackgroundTransparency = 1 - KartConfig.WandSwapScreenFlash;
    TweenService:Create(White, TweenInfo.new(KartConfig.WandSwapScreenFlashTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    }):Play();
end;

local function flashWhite(p53) -- Line: 333
    -- upvalues: KartConfig (copy), TweenService (copy), Debris (copy)
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "WandSwapFlash";
    Highlight.Adornee = p53;
    Highlight.FillColor = KartConfig.WandColor;
    Highlight.OutlineColor = KartConfig.WandColor;
    Highlight.FillTransparency = 0;
    Highlight.OutlineTransparency = 0;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Parent = p53;
    local WandSwapHighlightTime = KartConfig.WandSwapHighlightTime;
    TweenService:Create(Highlight, TweenInfo.new(WandSwapHighlightTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play();
    Debris:AddItem(Highlight, WandSwapHighlightTime + 0.05);
end;

local function lightFlash(p54) -- Line: 351
    -- upvalues: KartConfig (copy), TweenService (copy), Debris (copy)
    local PointLight = Instance.new("PointLight");
    PointLight.Name = "WandSwapLight";
    PointLight.Color = KartConfig.WandColor;
    PointLight.Brightness = KartConfig.WandSwapLightBrightness;
    PointLight.Range = KartConfig.WandSwapLightRange;
    PointLight.Shadows = false;
    PointLight.Parent = p54;
    local WandSwapLightTime = KartConfig.WandSwapLightTime;
    TweenService:Create(PointLight, TweenInfo.new(WandSwapLightTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    Debris:AddItem(PointLight, WandSwapLightTime + 0.05);
end;

local function glintBurst(p55) -- Line: 364
    -- upvalues: u1 (copy), KartConfig (copy), Debris (copy)
    if not u1 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "WandSwapGlints";
    local v56 = u1:Clone();
    v56.Enabled = false;
    v56.Color = ColorSequence.new(KartConfig.WandColor);
    v56.Brightness = 4;
    v56.LockedToPart = true;
    v56.EmissionDirection = Enum.NormalId.Top;
    v56.SpreadAngle = Vector2.new(180, 180);
    v56.Speed = KartConfig.WandSwapGlintSpeed;
    v56.Drag = KartConfig.WandSwapGlintDrag;
    v56.Lifetime = KartConfig.WandSwapGlintLife;
    v56.Acceleration = Vector3.new(0, 0, 0);
    v56.Parent = Attachment;
    Attachment.Parent = p55;
    v56:Emit(KartConfig.WandSwapGlints);
    Debris:AddItem(Attachment, v56.Lifetime.Max + 0.2);
end;

local u57 = nil;

local function windBurst(u58) -- Line: 388
    -- upvalues: WindTime (copy), u57 (ref), KartConfig (copy), RunService (copy)
    local Start = WindTime:FindFirstChild("Start");

    if not (Start and Start:IsA("BasePart")) then
        return;
    end;

    if not (u57 and u57.Parent) then
        u57 = Instance.new("Folder");
        u57.Name = "WandEffects";
        u57.Parent = workspace;
    end;

    local math_rad_ret = math.rad(KartConfig.WandSwapWindTurn);
    local u59 = {};

    for _, child in WindTime:GetChildren() do
        if child:IsA("BasePart") then
            local v60 = child:Clone();
            v60.Anchored = true;
            v60.CanCollide = false;
            v60.CanQuery = false;
            v60.CanTouch = false;
            v60.CastShadow = false;
            local v61 = {
                part = v60,
                offset = Start.CFrame:ToObjectSpace(child.CFrame),
                size = child.Size,
                transparency = child.Transparency
            };
            local v62;

            if string.find(child.Name, "^End") then
                v62 = -math_rad_ret;
            else
                v62 = math_rad_ret;
            end;

            v61.turn = v62;
            table.insert(u59, v61);
        end;
    end;

    local CFrame_new_ret = CFrame.new(KartConfig.WandSwapWindOffset);
    local math_max_ret = math.max(KartConfig.WandSwapWindTime, 0.05);
    local u63 = KartConfig.WandSwapWindGrow - 1;
    local os_clock_ret = os.clock();

    local function place() -- Line: 421
        -- upvalues: os_clock_ret (copy), math_max_ret (copy), u58 (copy), CFrame_new_ret (copy), u59 (copy), u63 (copy)
        local v64 = (os.clock() - os_clock_ret) / math_max_ret;
        local math_min_ret = math.min(v64, 1);
        local math_sqrt_ret = math.sqrt(math_min_ret);
        local v65 = math_min_ret ^ 1.5;
        local v66 = u58.CFrame * CFrame_new_ret;

        for _, v in u59 do
            v.part.Size = v.size * (1 + u63 * math_sqrt_ret);
            v.part.CFrame = v66 * v.offset * CFrame.Angles(0, v.turn * math_min_ret, 0);
            v.part.Transparency = v.transparency + (1 - v.transparency) * v65;
        end;

        return math_min_ret;
    end;

    place();

    for _, v in u59 do
        v.part.Parent = u57;
    end;

    local u67 = nil;
    u67 = RunService.RenderStepped:Connect(function() -- Line: 438
        -- upvalues: u58 (copy), place (copy), u67 (ref), u59 (copy)
        if not u58.Parent or place() >= 1 then
            u67:Disconnect();

            for _, v in u59 do
                v.part:Destroy();
            end;
        end;
    end);
end;

local function whenThere(u68, u69) -- Line: 450
    -- upvalues: Targeting (copy), LocalPlayer (copy), RunService (copy)
    local v70 = Targeting.userIdOf(u68);
    local u71 = Targeting.rootOf(u68);

    if not (u71 and (v70 and v70 ~= LocalPlayer.UserId)) then
        u69();

        return;
    end;

    local Position = u71.Position;
    local os_clock_ret = os.clock();
    local u72 = nil;
    u72 = RunService.Heartbeat:Connect(function(p73) -- Line: 460
        -- upvalues: u71 (copy), Position (ref), os_clock_ret (copy), u72 (ref), u68 (copy), u69 (copy)
        local Position2 = u71.Position;
        local v74 = (Position2 - Position - u71.AssemblyLinearVelocity * p73).Magnitude > 3;
        Position = Position2;

        if v74 or (not u71.Parent or os.clock() - os_clock_ret > 0.6) then
            u72:Disconnect();

            if u68.Parent then
                u69();
            end;
        end;
    end);
end;

local function showSwapped(u75, u76) -- Line: 473
    -- upvalues: flashWhite (copy), Targeting (copy), whenThere (copy), KartSfx (copy), lightFlash (copy), glintBurst (copy), windBurst (copy), VfxPlayer (copy)
    if not (u75 and u75.Parent) then
        return;
    end;

    flashWhite(u75);
    local v77 = Targeting.riderOf(u75);

    if v77 and not v77:IsDescendantOf(u75) then
        flashWhite(v77);
    end;

    local u78 = v77 and v77:FindFirstChild("HumanoidRootPart") or Targeting.rootOf(u75);

    if u78 then
        whenThere(u75, function() -- Line: 484
            -- upvalues: u76 (copy), KartSfx (ref), u78 (copy), lightFlash (ref), glintBurst (ref), windBurst (ref), Targeting (ref), u75 (copy), VfxPlayer (ref)
            if u76 then
                KartSfx.play("WandSwapVictim", u78);
            end;

            lightFlash(u78);
            glintBurst(u78);
            windBurst(u78);
            local v79 = Targeting.rootOf(u75);

            if v79 then
                VfxPlayer.play("0250", v79, CFrame.new(0, -v79.Size.Y / 2, 0));
            end;

            VfxPlayer.play("0273", u78, CFrame.new(0, -1, 0));
        end);
    end;
end;

local u80 = {};

local function endWarnings(p81) -- Line: 503
    -- upvalues: u80 (copy), KartConfig (copy), u27 (copy), easeFov (copy)
    for i = #u80, 1, -1 do
        local v82 = u80[i];
        local v83;

        if p81(v82) then
            table.remove(u80, i);
            v82.warning:Stop();

            if v82.mine then
                local WandVictimFovBackTime = KartConfig.WandVictimFovBackTime;
                u27.victim = 0;
                easeFov(math.max(u27.charge, u27.victim), WandVictimFovBackTime, Enum.EasingDirection.InOut);
                v83 = i;
            else
                v83 = i;
            end;
        else
            v83 = i;
        end;
    end;
end;

WandAimEvent.OnClientEvent:Connect(function(u84, p85, p86) -- Line: 516
    -- upvalues: endWarnings (copy), KartConfig (copy), TargetWarning (copy), Targeting (copy), LocalPlayer (copy), u80 (copy), u27 (copy), easeFov (copy)
    endWarnings(function(p87) -- Line: 517
        -- upvalues: u84 (copy)
        return p87.caster == u84;
    end);

    if typeof(p85) ~= "Instance" or not p85.Parent then
        return;
    end;

    local v88 = tonumber(p86) or KartConfig.WandVictimWarnTime;
    local u89 = {
        caster = u84,
        target = p85,
        warning = TargetWarning.show(p85, v88, {
            buildUp = true,
            color = KartConfig.WandVictimColor,
            fill = KartConfig.WandVictimFill,
            outline = KartConfig.WandVictimOutline
        }),
        mine = Targeting.userIdOf(p85) == LocalPlayer.UserId
    };
    table.insert(u80, u89);

    if u89.mine then
        u27.victim = KartConfig.WandVictimFov;
        easeFov(math.max(u27.charge, u27.victim), v88, Enum.EasingDirection.InOut);
    end;

    task.delay(v88 + 1.5, function() -- Line: 539
        -- upvalues: endWarnings (ref), u89 (copy)
        endWarnings(function(p90) -- Line: 540
            -- upvalues: u89 (ref)
            return p90 == u89;
        end);
    end);
end);
WandSwapEvent.OnClientEvent:Connect(function(u91, p92, u93) -- Line: 546
    -- upvalues: endWarnings (copy), showSwapped (copy), LocalPlayer (copy), Targeting (copy), whiteScreen (copy), ScreenFlash (copy), KartConfig (copy), CameraShake (copy)
    endWarnings(function(p94) -- Line: 547
        -- upvalues: u91 (copy), u93 (copy)
        return p94.caster == u91 and true or p94.target == u93;
    end);
    showSwapped(p92);
    showSwapped(u93, true);

    if u91 == LocalPlayer.UserId then
        u93 = true;
    elseif u93 then
        u93 = Targeting.userIdOf(u93) == LocalPlayer.UserId;
    end;

    if u93 then
        whiteScreen();
        ScreenFlash.flash(KartConfig.WandSwapFlash);
        CameraShake.add(KartConfig.WandSwapShake);
    end;
end);
UserInputService.InputBegan:Connect(function(p95) -- Line: 560
    -- upvalues: ButtonX (copy), UserInputService (copy), LocalPlayer (copy), CollectionService (copy), u4 (copy), castTrack (copy)
    if p95.KeyCode ~= ButtonX or UserInputService:GetFocusedTextBox() then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Tool");
    end;

    if Character and (CollectionService:HasTag(Character, "MagicWand") and u4[Character]) then
        if Character.Parent ~= LocalPlayer.Character then
            return;
        end;

        local v96 = castTrack(Character);

        if v96 and not v96.IsPlaying then
            v96:Play(0.1);
        end;
    end;
end);

require(KartShared:WaitForChild("ItemUse")).handlers.MagicWand = function(p97) -- Line: 571
    -- upvalues: u4 (copy), LocalPlayer (copy), castTrack (copy)
    if not u4[p97] then
        return false;
    end;

    if u4[p97] and p97.Parent == LocalPlayer.Character then
        local v98 = castTrack(p97);

        if v98 and not v98.IsPlaying then
            v98:Play(0.1);
        end;
    end;

    return true;
end;