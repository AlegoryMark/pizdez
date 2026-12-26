-- LocalScript: KartController
-- Path: ReplicatedStorage/RaceGame/Client/KartController

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local CollectionService = game:GetService("CollectionService");
local TextChatService = game:GetService("TextChatService");
local TweenService = game:GetService("TweenService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local KartEffects = require(KartShared:WaitForChild("KartEffects"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local KartStateEvent = KartShared:WaitForChild("KartStateEvent");
local KartShiftEvent = KartShared:WaitForChild("KartShiftEvent");
local KartHitEvent = KartShared:WaitForChild("KartHitEvent");
local KartTeleportEvent = KartShared:WaitForChild("KartTeleportEvent");
local GapFallEvent = KartShared:WaitForChild("GapFallEvent");
local SpeedLines = require(RaceGame:WaitForChild("SpeedLines"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local InkSplat = require(KartShared:WaitForChild("InkSplat"));
local RiderAnims = require(KartShared:WaitForChild("RiderAnims"));
local Trees = require(KartShared:WaitForChild("Trees"));
local Letterbox = require(KartShared:WaitForChild("Letterbox"));
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local Course = require(KartShared:WaitForChild("Course"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local KartContact = require(KartShared:WaitForChild("KartContact"));
local BoostPads = require(KartShared:WaitForChild("BoostPads"));
local Surfaces = require(KartShared:WaitForChild("Surfaces"));
local RocketStart = require(KartShared:WaitForChild("RocketStart"));
local InkPotion = require(KartShared:WaitForChild("InkPotion"));
local Ledges = require(KartShared:WaitForChild("Ledges"));
local Slipstream = require(KartShared:WaitForChild("Slipstream"));
local RaceFinish = require(KartShared:WaitForChild("RaceFinish"));
local Controls = require(KartShared:WaitForChild("Controls"));
local CameraCue = require(KartShared:WaitForChild("CameraCue"));
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local MouseButton2 = Enum.UserInputType.MouseButton2;
local u1 = Vector2.new(1, 0.77) * 0.008726646259971648;
local u2 = nil;
local Random_new_ret = Random.new();

local function approach(p3, p4, p5) -- Line: 99
    if p3 < p4 then
        return math.min(p3 + p5, p4);
    end;

    return math.max(p3 - p5, p4);
end;

local function smoothing(p6, p7) -- Line: 106
    return 1 - math.exp(-p6 * p7);
end;

local function angleDelta(p8, p9) -- Line: 110
    return (p9 - p8 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

local function yawOf(p10) -- Line: 114
    return math.atan2(-p10.X, -p10.Z);
end;

local function directionOf(p11) -- Line: 118
    local v12 = -math.sin(p11);
    local v13 = -math.cos(p11);

    return Vector3.new(v12, 0, v13);
end;

local function readTouch(p14) -- Line: 122
    -- upvalues: Controls (copy)
    if Controls.menu then
        return 0, 0;
    end;

    local MoveDirection = p14.MoveDirection;

    if MoveDirection.Magnitude < 0.1 then
        return 0, 0;
    end;

    local CFrame2 = workspace.CurrentCamera.CFrame;
    local Unit = Vector3.new(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z).Unit;
    local Unit2 = Vector3.new(CFrame2.RightVector.X, 0, CFrame2.RightVector.Z).Unit;
    local v15 = MoveDirection:Dot(Unit);
    local v16 = MoveDirection:Dot(Unit2);

    return v15 > 0.2 and 1 or (v15 < -0.35 and -1 or 0), math.clamp(v16, -1, 1);
end;

local GamepadConnected = UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1);

local function gamepadChanged(p17) -- Line: 138
    -- upvalues: GamepadConnected (ref), UserInputService (copy)
    if p17 == Enum.UserInputType.Gamepad1 then
        GamepadConnected = UserInputService:GetGamepadConnected(Enum.UserInputType.Gamepad1);
    end;
end;

UserInputService.GamepadConnected:Connect(gamepadChanged);
UserInputService.GamepadDisconnected:Connect(gamepadChanged);

local function readLookStick() -- Line: 146
    -- upvalues: GamepadConnected (ref), UserInputService (copy)
    if not GamepadConnected then
        return 0, 0;
    end;

    for _, v in UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1) do
        if v.KeyCode == Enum.KeyCode.Thumbstick2 then
            local X = v.Position.X;
            local Y = v.Position.Y;
            local v18 = math.abs(X) < 0.15 and 0 or X;

            if math.abs(Y) < 0.15 then
                return v18, 0;
            end;

            return v18, Y;
        end;
    end;

    return 0, 0;
end;

local function readInput(p19) -- Line: 159
    -- upvalues: UserInputService (copy), Controls (copy), readTouch (copy)
    if UserInputService:GetFocusedTextBox() then
        return 0, 0;
    end;

    if Controls.scheme() == "Touch" then
        return readTouch(p19);
    end;

    local v20 = 0;

    if Controls.held("Drive") then
        v20 = v20 + 1;
    end;

    if Controls.held("Brake") then
        v20 = v20 - 1;
    end;

    return v20, Controls.steer();
end;

local function finishInput(p21) -- Line: 173
    -- upvalues: Course (copy), RaceFinish (copy), KartConfig (copy)
    local root = p21.root;
    local Magnitude = (root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude;
    local v22 = Magnitude > 4 and -1 or 0;
    local v23, v24, v25 = Course.locate(root.Position, p21.finishLeg);
    p21.finishLeg = v24;
    local v26 = Course.length();
    local v27 = RaceFinish.mode == "lap";

    if not (v23 and (v27 or RaceFinish.mode == "finish" and v23 <= v26 + KartConfig.FinishRunOff)) then
        return v22, 0;
    end;

    local v28 = v23 + math.clamp(Magnitude * 0.55, 24, 70);
    local v29, v30 = Course.sample((math.min(v28, v26)));
    local FinishLane = KartConfig.FinishLane;

    if v27 then
        if v26 < v23 then
            local v31, v32 = Course.onward(v23);
            v25 = (root.Position - v31):Dot(v32:Cross(Vector3.new(0, 1, 0)));
        end;

        if v26 < v28 then
            v29, v30 = Course.onward(v28);
        end;

        FinishLane = FinishLane + (KartConfig.LapLane - FinishLane) * math.clamp((v28 - v26) / KartConfig.FinishAssist + 1, 0, 1);
    else
        v29 = v29 + v30 * math.max(v28 - v26, 0);
    end;

    local v33 = v29 + v30:Cross(Vector3.new(0, 1, 0)) * math.clamp(v25, -FinishLane, FinishLane);
    local LookVector = root.CFrame.LookVector;
    local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
    local v34 = (v33 - root.Position) * Vector3.new(1, 0, 1);
    local v35 = -((math.atan2(-v34.X, -v34.Z) - math_atan2_ret + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * 2.6;

    return 1, math.clamp(v35, -1, 1);
end;

local u36 = false;
local Vector2_zero = Vector2.zero;

local function releaseLookMouse() -- Line: 209
    -- upvalues: UserInputService (copy)
    if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    end;
end;

UserInputService.InputBegan:Connect(function(p37, p38) -- Line: 215
    -- upvalues: MouseButton2 (copy), u36 (ref)
    if p37.UserInputType == MouseButton2 and not p38 then
        u36 = true;
    end;
end);
UserInputService.InputEnded:Connect(function(p39) -- Line: 220
    -- upvalues: MouseButton2 (copy), u36 (ref), Vector2_zero (ref), UserInputService (copy)
    if p39.UserInputType == MouseButton2 and u36 then
        u36 = false;
        Vector2_zero = Vector2.zero;

        if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        end;
    end;
end);
UserInputService.InputChanged:Connect(function(p40) -- Line: 227
    -- upvalues: u36 (ref), RiderAnims (copy), Vector2_zero (ref)
    if u36 and (not RiderAnims.potionLook and p40.UserInputType == Enum.UserInputType.MouseMovement) then
        Vector2_zero = Vector2_zero + Vector2.new(p40.Delta.X, p40.Delta.Y);
    end;
end);

local function isDriftHeld() -- Line: 233
    -- upvalues: Controls (copy), UserInputService (copy)
    local v41 = Controls.held("Drift") and not UserInputService:GetFocusedTextBox();

    return v41;
end;

local function isStarKart(p42) -- Line: 237
    local Attribute = p42:GetAttribute("StarStart");
    local Attribute2 = p42:GetAttribute("StarEnd");
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v43;

    if Attribute == nil or (Attribute2 == nil or Attribute > ServerTimeNow) then
        v43 = false;
    else
        v43 = ServerTimeNow < Attribute2;
    end;

    return v43;
end;

local function cookieLeft(p44) -- Line: 243
    local Attribute = p44:GetAttribute("CookieStart");
    local Attribute2 = p44:GetAttribute("CookieEnd");
    local ServerTimeNow = workspace:GetServerTimeNow();

    if Attribute and (Attribute2 and (Attribute <= ServerTimeNow and ServerTimeNow < Attribute2)) then
        return Attribute2 - ServerTimeNow;
    end;

    return nil;
end;

local function isStar(p45) -- Line: 249
    local kart = p45.kart;
    local Attribute = kart:GetAttribute("StarStart");
    local Attribute2 = kart:GetAttribute("StarEnd");
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v46;

    if Attribute == nil or (Attribute2 == nil or Attribute > ServerTimeNow) then
        v46 = false;
    else
        v46 = ServerTimeNow < Attribute2;
    end;

    return v46;
end;

local u47 = (KartConfig.MaxSpeed - KartConfig.InkPoolSpeed) / (KartConfig.MaxSpeed - KartConfig.DeepSnowSpeed);

local function updateSpeed(p48, p49, p50, p51, p52, p53, p54) -- Line: 255
    -- upvalues: KartConfig (copy)
    if p50 and p49 >= 0 then
        local v55 = KartConfig.BoostAcceleration * p51;

        if p48 < p50 then
            return math.min(p48 + v55, p50);
        end;

        return math.max(p48 - v55, p50);
    end;

    local v56 = p52 and 0 or (p53 or 0);

    if p49 <= 0.05 then
        if p49 >= -0.05 then
            local v57 = KartConfig.CoastDeceleration * p51;

            if p48 < 0 then
                return math.min(p48 + v57, 0);
            end;

            return math.max(p48 - v57, 0);
        end;

        if p48 > 0.5 then
            local v58 = KartConfig.Braking * p51;

            if p48 < 0 then
                return math.min(p48 + v58, 0);
            end;

            return math.max(p48 - v58, 0);
        end;

        local math_min_ret = math.min(p48, 0);
        local v59 = KartConfig.MaxReverseSpeed * p49;
        local v60 = KartConfig.ReverseAcceleration * p51;

        if math_min_ret < v59 then
            return math.min(math_min_ret + v60, v59);
        end;

        return math.max(math_min_ret - v60, v59);
    end;

    if p48 < -0.5 then
        local v61 = KartConfig.Braking * p51;

        if p48 < 0 then
            return math.min(p48 + v61, 0);
        end;

        return math.max(p48 - v61, 0);
    end;

    local math_max_ret = math.max(p48, 0);
    local v62;

    if p52 then
        v62 = KartConfig.MaxSpeed + KartConfig.StarSpeedBonus;
    else
        v62 = KartConfig.MaxSpeed;
    end;

    local v63 = v62 - (KartConfig.MaxSpeed - KartConfig.DeepSnowSpeed) * v56 + (p54 or 0);
    local v64 = v63 * p49;

    if math_max_ret >= v64 then
        local v65 = (KartConfig.CoastDeceleration + (KartConfig.DeepSnowDrag - KartConfig.CoastDeceleration) * v56) * p51;

        if math_max_ret < v64 then
            return math.min(math_max_ret + v65, v64);
        end;

        return math.max(math_max_ret - v65, v64);
    end;

    local math_clamp_ret = math.clamp(math_max_ret / v63, 0, 1);
    local v66 = KartConfig.Acceleration * (1 - (1 - KartConfig.TopEndAcceleration) * math_clamp_ret) * (1 - (1 - KartConfig.DeepSnowAcceleration) * v56);

    if p52 then
        v66 = v66 * KartConfig.StarAcceleration;
    end;

    return math.min(math_max_ret + v66 * p51, v64);
end;

local function smoothstep(p67, p68, p69) -- Line: 291
    local math_clamp_ret = math.clamp((p69 - p67) / (p68 - p67), 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
end;

local function forwardLean(p70) -- Line: 296
    -- upvalues: KartConfig (copy)
    local RiderLeanCruise = KartConfig.RiderLeanCruise;

    if p70 <= KartConfig.MaxSpeed then
        local RiderLeanStartSpeed = KartConfig.RiderLeanStartSpeed;
        local math_clamp_ret = math.clamp((p70 - RiderLeanStartSpeed) / (KartConfig.MaxSpeed - RiderLeanStartSpeed), 0, 1);

        return RiderLeanCruise * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
    end;

    local MaxSpeed = KartConfig.MaxSpeed;
    local math_clamp_ret = math.clamp((p70 - MaxSpeed) / (KartConfig.MaxSpeed + KartConfig.BoostSpeedBonus - MaxSpeed), 0, 1);

    return RiderLeanCruise + (1 - RiderLeanCruise) * (math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
end;

local function startDrift(p71, p72, p73) -- Line: 304
    p71.driftDir = p72;
    p71.driftLanded = p73;
    p71.driftCharge = 0;
    p71.driftTier = 0;
    p71.driftAngle = 0;
    local AssemblyLinearVelocity = p71.root.AssemblyLinearVelocity;
    local Vector3_new_ret = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);
    local v74;

    if Vector3_new_ret.Magnitude > 1 then
        v74 = math.atan2(-Vector3_new_ret.X, -Vector3_new_ret.Z);
    else
        local LookVector = p71.root.CFrame.LookVector;
        v74 = math.atan2(-LookVector.X, -LookVector.Z);
    end;

    p71.travelYaw = v74;
    p71.driftSpeed = Vector3_new_ret.Magnitude;
end;

local function endDrift(p75, p76) -- Line: 316
    -- upvalues: KartConfig (copy)
    if p76 and p75.driftTier > 0 then
        p75.boostSpeed = math.max(p75.boostTime <= 0 and 0 or p75.boostSpeed, KartConfig.MaxSpeed + KartConfig.BoostSpeedBonus);
        p75.boostTime = math.max(p75.boostTime, KartConfig.BoostDurations[p75.driftTier]);
        p75.boostTier = p75.driftTier;
    end;

    local root = p75.root;
    local LookVector = root.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
    local AssemblyLinearVelocity = root.AssemblyLinearVelocity;

    if Vector3_new_ret.Magnitude > 0.1 then
        local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
        local math_min_ret = math.min(Magnitude, p75.driftSpeed);
        root.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
    end;

    p75.yaw = math.atan2(-LookVector.X, -LookVector.Z);
    p75.driftDir = 0;
    p75.driftCharge = 0;
    p75.driftTier = 0;
    p75.driftAngle = 0;
    p75.driftLanded = false;
end;

local function syncEffects(p77) -- Line: 341
    -- upvalues: CameraShake (copy), KartConfig (copy), KartEffects (copy), ScreenFlash (copy), KartStateEvent (copy)
    local v78 = not p77.driftLanded and 0 or p77.driftDir;
    local v79 = p77.boostTime <= 0 and 0 or p77.boostTier;
    local effects = p77.effects;

    if effects.driftDir == v78 and (effects.driftTier == p77.driftTier and (effects.boostTier == v79 and (effects.revving == p77.revving and effects.revGrade == p77.revGrade))) then
        return;
    end;

    local v80;

    if v78 == 0 then
        v80 = false;
    else
        v80 = p77.driftTier > effects.driftTier;
    end;

    if v79 > 0 and v79 ~= effects.boostTier then
        CameraShake.add(KartConfig.BoostShake);

        if not p77.boulderExitBoost then
            local v81;

            if p77.startGrade then
                v81 = KartConfig.RocketStartFlash;
            else
                v81 = KartConfig.BoostFlash;
            end;

            local table_clone_ret = table.clone(v81);
            local v82;

            if p77.startGrade then
                v82 = KartConfig.RocketStartFlashColors[p77.startGrade];
            else
                v82 = KartEffects.TierColors[v79];
            end;

            table_clone_ret.Color = v82;
            ScreenFlash.flash(table_clone_ret);
        end;
    end;

    p77.boulderExitBoost = false;
    p77.startGrade = nil;
    p77.effects = {
        driftDir = v78,
        driftTier = p77.driftTier,
        boostTier = v79,
        revving = p77.revving,
        revGrade = p77.revGrade
    };
    KartEffects.apply(p77.kart, v78, p77.driftTier, v79, p77.revGrade);

    if v80 then
        KartEffects.burst(p77.kart);
    end;

    KartStateEvent:FireServer(v78, p77.driftTier, v79, p77.revving, p77.revGrade);
end;

local function drivingVelocity(p83) -- Line: 370
    local AssemblyLinearVelocity = p83.root.AssemblyLinearVelocity;
    local bumpVelocity = p83.bumpVelocity;
    local Magnitude = bumpVelocity.Magnitude;

    if Magnitude < 0.01 then
        return AssemblyLinearVelocity;
    end;

    local v84 = bumpVelocity / Magnitude;
    local v85 = AssemblyLinearVelocity:Dot(v84);

    return AssemblyLinearVelocity - v84 * math.clamp(v85, 0, Magnitude);
end;

local function reportHit(p86, p87) -- Line: 381
    -- upvalues: KartHitEvent (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - (p86.reportedAt[p87] or (-1 / 0)) >= 0.5 then
        p86.reportedAt[p87] = os_clock_ret;
        KartHitEvent:FireServer(p87);
    end;
end;

local function shove(p88, p89, p90, p91, p92) -- Line: 389
    local v93 = p90 * p91:Dot(p90);
    p88.bumpVelocity = p88.bumpVelocity + (p91 - v93 + p92);

    return p89 + v93;
end;

local function bumpKarts(p94, p95, p96, p97) -- Line: 395
    -- upvalues: Targeting (copy), KartConfig (copy), CollectionService (copy), KartContact (copy), KartHitEvent (copy), CameraShake (copy)
    local os_clock_ret = os.clock();
    local ServerTimeNow = workspace:GetServerTimeNow();
    local Attribute = p94.kart:GetAttribute("ShiftedAt");

    if Targeting.isProtected(p94.kart) or (Targeting.hasFinished(p94.kart) or Attribute and ServerTimeNow - Attribute < KartConfig.KartShiftSettle) then
        return p95, false;
    end;

    local v98 = 0;
    local v99 = Vector3.new(0, 0, 0);
    local v100 = p97 and 0 or KartConfig.KartBumpInset;
    local Position = p94.root.Position;
    local nearKarts = p94.nearKarts;

    if not nearKarts or os_clock_ret - p94.nearAt >= 0.1 then
        nearKarts = nearKarts or {};
        p94.nearKarts = nearKarts;
        p94.nearAt = os_clock_ret;
        table.clear(nearKarts);

        for _, v in Targeting.all() do
            local v101;

            if v == p94.kart then
                v101 = false;
            else
                v101 = Targeting.rootOf(v);
            end;

            if v101 and (v101.Position - Position).Magnitude <= 60 then
                table.insert(nearKarts, v);
            end;
        end;
    end;

    for _, v in nearKarts do
        local v102 = Targeting.rootOf(v);

        if v102 and (v102:IsDescendantOf(workspace) and ((v102.Position - Position).Magnitude <= 24 and not (v:GetAttribute("Boulder") or (CollectionService:HasTag(v, "SledWrecked") or (Targeting.isProtected(v) or Targeting.hasFinished(v)))))) then
            local Attribute2 = v:GetAttribute("ShiftedAt");

            if not Attribute2 or ServerTimeNow - Attribute2 >= KartConfig.KartShiftSettle then
                local v103 = KartContact.touch(p94.root, v102, -v100, KartConfig.BumpGlanceOverlap);

                if v103 then
                    local Attribute3 = v:GetAttribute("StarStart");
                    local Attribute4 = v:GetAttribute("StarEnd");
                    local ServerTimeNow2 = workspace:GetServerTimeNow();
                    local v104;

                    if Attribute3 == nil or (Attribute4 == nil or Attribute3 > ServerTimeNow2) then
                        v104 = false;
                    else
                        v104 = ServerTimeNow2 < Attribute4;
                    end;

                    if p97 and not v104 then
                        local os_clock_ret2 = os.clock();

                        if os_clock_ret2 - (p94.reportedAt[v] or (-1 / 0)) >= 0.5 then
                            p94.reportedAt[v] = os_clock_ret2;
                            KartHitEvent:FireServer(v);
                        end;
                    else
                        local v105 = ((v102.Anchored and Vector3.new(0, 0, 0) or v102.AssemblyLinearVelocity * Vector3.new(1, 0, 1)) - p95 - p94.bumpVelocity):Dot(v103);
                        local v106 = KartContact.bumpStrength(p94, v, v105, os_clock_ret, KartConfig);

                        if v98 < v106 then
                            v99 = v103 * v106;
                            v98 = v106;
                        end;
                    end;
                end;
            end;
        end;
    end;

    if v98 == 0 then
        return p95, false;
    end;

    p94.lastKartBump = os_clock_ret;

    if KartConfig.KartBumpPush * 0.5 <= v98 then
        CameraShake.add(KartConfig.KartBumpShake);
    end;

    local v107 = KartContact.softenLongitudinal(v99, p96, KartConfig);
    local v108 = p96 * v107:Dot(p96);
    p94.bumpVelocity = p94.bumpVelocity + (v107 - v108 + Vector3.new(0, 0, 0));

    return p95 + v108, true;
end;

local function smashTrees(p109, p110, p111, p112, p113) -- Line: 464
    -- upvalues: KartConfig (copy), Trees (copy)
    local v114 = (p110 + p109.bumpVelocity) * Vector3.new(1, 0, 1);
    local v115;

    if p111 then
        v115 = KartConfig.WallBumpMinSpeed;
    else
        v115 = KartConfig.TreeSmashSpeed;
    end;

    if v114.Magnitude < v115 then
        return p110;
    end;

    local v116 = Trees.ahead(p109.kart, p109.root, v114, p113);

    if not v116 then
        return p110;
    end;

    Trees.hit(v116, Trees.push(p109.root, v116, v114));

    if not (p111 or p112) then
        p110 = p110 - p110 * Vector3.new(1, 0, 1) * KartConfig.TreeSmashSlow;
        p109.root.AssemblyLinearVelocity = p110 + p109.bumpVelocity;
    end;

    return p110;
end;

local function bumpWalls(p117, p118, p119, p120) -- Line: 481
    -- upvalues: KartConfig (copy), CameraShake (copy)
    local v121 = (p118 + p117.bumpVelocity) * Vector3.new(1, 0, 1);
    local Magnitude = v121.Magnitude;

    if Magnitude < KartConfig.WallBumpMinSpeed then
        return p118, false;
    end;

    local root = p117.root;
    local WallBumpHeight = KartConfig.WallBumpHeight;
    local X = root.Size.X;
    local math_max_ret = math.max(root.Size.Y - WallBumpHeight, 0.2);
    local Vector3_new_ret = Vector3.new(X, math_max_ret, root.Size.Z);
    local v122 = v121 / Magnitude;
    local v123 = root.CFrame * CFrame.new(0, WallBumpHeight / 2, 0) - v122 * 0.5;
    local v124 = workspace:Blockcast(v123, Vector3_new_ret, v122 * (0.5 + Magnitude * p120 + 0.1), p117.wallParams);

    if not v124 or math.abs(v124.Normal.Y) > KartConfig.WallBumpSteepness then
        return p118, false;
    end;

    local v125 = v124.Normal * Vector3.new(1, 0, 1);

    if v125.Magnitude < 0.1 then
        return p118, false;
    end;

    local Unit = v125.Unit;
    local v126 = -v121:Dot(Unit);

    if v126 < KartConfig.WallBumpMinSpeed then
        return p118, false;
    end;

    local os_clock_ret = os.clock();
    local v127;

    if os_clock_ret - p117.wallBumpedAt >= KartConfig.BumpCooldown then
        p117.wallBumpedAt = os_clock_ret;
        v126 = v126 * (1 + KartConfig.BumpBounce);
        v127 = KartConfig.WallBumpPush;
        CameraShake.add(KartConfig.BumpShake);
    else
        v127 = 0;
    end;

    local v128 = Unit * v126;
    local v129 = p119 * v128:Dot(p119);
    p117.bumpVelocity = p117.bumpVelocity + (v128 - v129 + Unit * v127);

    return p118 + v129, true;
end;

local function bump(p130, p131, p132, p133, p134) -- Line: 517
    -- upvalues: bumpKarts (copy), bumpWalls (copy), KartConfig (copy)
    local v135 = p131:Dot(p132);
    local v136, v137 = bumpKarts(p130, p131, p132, p133);
    local v138, v139 = bumpWalls(p130, v136, p132, p134);

    if not (v137 or v139) then
        return v138;
    end;

    local v140 = v138:Dot(p132);
    local math_min_ret = math.min(v135, -KartConfig.BumpMaxRebound);

    if v140 < math_min_ret then
        v138 = v138 + p132 * (math_min_ret - v140);
    end;

    p130.root.AssemblyLinearVelocity = v138 + p130.bumpVelocity;

    return v138;
end;

local function unsnag(p141, p142, p143) -- Line: 534
    -- upvalues: KartConfig (copy)
    local root = p141.root;
    local CFrame2 = root.CFrame;
    local UpVector = CFrame2.UpVector;
    local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
    local v144 = p142 - UpVector * p142:Dot(UpVector);
    local Magnitude = v144.Magnitude;
    local v145 = Magnitude - (AssemblyLinearVelocity - UpVector * AssemblyLinearVelocity:Dot(UpVector)).Magnitude;

    if Magnitude < 15 or v145 < math.max(10, Magnitude * 0.3) then
        return false;
    end;

    local v146 = v144 / Magnitude;
    local v147 = CFrame2.Rotation + (CFrame2.Position + UpVector * 0.025 - v146 * 0.5);
    local Vector3_new_ret = Vector3.new(root.Size.X, root.Size.Y - 0.05, root.Size.Z);
    local v148 = workspace:Blockcast(v147, Vector3_new_ret, v146 * (0.5 + Magnitude * p143 + 0.5), p141.wallParams);

    if v148 then
        local v149 = v148.Normal:Dot(UpVector);

        if math.abs(v149) < KartConfig.WallBumpSteepness then
            return false;
        end;
    end;

    root.CFrame = CFrame2 + UpVector * 0.05;
    local v150 = AssemblyLinearVelocity:Dot(UpVector);
    root.AssemblyLinearVelocity = v144 + UpVector * math.max(v150, 0);

    return true;
end;

local function stepUp(p151, p152, p153) -- Line: 558
    -- upvalues: KartConfig (copy)
    local root = p151.root;
    local CFrame2 = root.CFrame;
    local UpVector = CFrame2.UpVector;
    local v154 = p152 - UpVector * p152:Dot(UpVector);
    local Magnitude = v154.Magnitude;

    if Magnitude < 0.5 then
        return 0;
    end;

    local v155 = v154 / Magnitude;
    local WallBumpHeight = KartConfig.WallBumpHeight;
    local v156 = CFrame2.Position - UpVector * (root.Size.Y / 2);
    local v157 = WallBumpHeight - 0.04;
    local v158 = workspace:Blockcast(CFrame2.Rotation + (v156 + UpVector * (0.04 + v157 / 2) - v155 * 0.5), Vector3.new(root.Size.X, v157, root.Size.Z), v155 * (0.5 + Magnitude * p153 + 0.25), p151.wallParams);

    if v158 then
        local v159 = v158.Normal:Dot(UpVector);

        if math.abs(v159) <= KartConfig.WallBumpSteepness then
            local v160 = (v158.Position - v156):Dot(UpVector);
            local v161 = workspace:Raycast(v158.Position + v155 * 0.3 + UpVector * (WallBumpHeight + 0.3 - v160), -UpVector * (WallBumpHeight + 0.3), p151.wallParams);

            if not v161 or v161.Normal:Dot(UpVector) < KartConfig.WallBumpSteepness then
                return 0;
            end;

            local v162 = (v161.Position - v156):Dot(UpVector);

            if v162 < 0.01 or WallBumpHeight < v162 then
                return 0;
            end;

            local v163 = v162 + 0.03;
            root.CFrame = CFrame2 + UpVector * v163;
            local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
            local v164 = AssemblyLinearVelocity:Dot(UpVector);

            if v164 < 0 then
                root.AssemblyLinearVelocity = AssemblyLinearVelocity - UpVector * v164;
            end;

            return v163;
        end;
    end;

    return 0;
end;

local function setRampLift(p165, p166) -- Line: 597
    -- upvalues: KartConfig (copy)
    p165.rampLift.Force = not p166 and Vector3.new(0, 0, 0) or Vector3.new(0, p165.root.AssemblyMass * workspace.Gravity * (1 - KartConfig.RampAirGravity), 0);
end;

local function endRampFlight(p167) -- Line: 603
    if p167.rampFlight then
        p167.rampFlight = false;
        p167.rampLift.Force = Vector3.new(0, 0, 0);
    end;

    p167.rampTarget = nil;
end;

local u168 = setmetatable({}, {
    __mode = "k"
});

local function lipOf(p169) -- Line: 612
    -- upvalues: u168 (copy)
    if p169:GetAttribute("RampLip") then
        return p169;
    end;

    local v170 = u168[p169];

    if v170 == nil then
        v170 = false;

        for _, child in p169.Parent:GetChildren() do
            if child:IsA("BasePart") and child:GetAttribute("RampLip") then
                v170 = child;
                break;
            end;
        end;

        u168[p169] = v170;
    end;

    return v170 or nil;
end;

local function pastLip(p171, p172) -- Line: 630
    local v173 = -(p171.rampNormal * Vector3.new(1, 0, 1));

    if v173.Magnitude < 0.01 then
        return false;
    end;

    local Unit = v173.Unit;
    local CFrame2 = p172.CFrame;
    local Size = p172.Size;
    local v174 = 0;
    local v175 = -1;
    local v176 = 0;

    for i, v in {
        [CFrame2.RightVector] = Size.X / 2,
        [CFrame2.UpVector] = Size.Y / 2,
        [CFrame2.LookVector] = Size.Z / 2
    } do
        local v177 = Unit:Dot(i) * v;
        local v178 = p171.rampNormal:Dot(i);
        v174 = v174 + math.abs(v177);

        if v175 < math.abs(v178) then
            v175 = math.abs(v178);
            local v179;

            if v178 > 0 then
                v179 = v177;
            else
                v179 = -v177;
            end;

            v176 = v179 - math.abs(v177);
        end;
    end;

    return (p171.root.Position - CFrame2.Position):Dot(Unit) > v174 + v176 - 2;
end;

local function overTop(p180, p181) -- Line: 651
    if p181.Instance.Parent ~= p180.rampModel or not p181.Instance:GetAttribute("BoostRamp") then
        return false;
    end;

    local v182 = -(p180.rampNormal * Vector3.new(1, 0, 1));
    local v183;

    if v182.Magnitude > 0.1 then
        v183 = p181.Normal:Dot(v182.Unit) > 0.3;
    else
        v183 = false;
    end;

    return v183;
end;

local function launchOffRamp(p184) -- Line: 659
    -- upvalues: endDrift (copy), KartConfig (copy)
    local root = p184.root;

    if p184.driftDir ~= 0 then
        endDrift(p184, true);
    end;

    local Unit = (root.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;
    local v185 = -(p184.rampNormal * Vector3.new(1, 0, 1));
    local v186;

    if v185.Magnitude > 0.01 then
        v186 = v185.Unit;
    else
        v186 = Unit;
    end;

    local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
    local v187 = KartConfig.RampBoostMaxSpeed / math.max(AssemblyLinearVelocity.Magnitude, 1);
    local v188 = AssemblyLinearVelocity * math.min(v187, 1);
    local v189 = v188 * Vector3.new(1, 0, 1);

    if v189.Magnitude > 1 then
        Unit = v189.Unit;
    end;

    local math_rad_ret = math.rad(KartConfig.RampLaunchMaxTurn);
    local math_atan2_ret = math.atan2(-v186.X, -v186.Z);
    local math_atan2_ret2 = math.atan2(-v186.X, -v186.Z);
    local v190 = (math.atan2(-Unit.X, -Unit.Z) - math_atan2_ret2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
    local v191 = math_atan2_ret + math.clamp(v190, -math_rad_ret, math_rad_ret);
    local v192 = -math.sin(v191);
    local v193 = -math.cos(v191);
    root.AssemblyLinearVelocity = Vector3.new(v192, 0, v193) * v189.Magnitude + Vector3.new(0, v188.Y, 0);
    p184.bumpVelocity = Vector3.new(0, 0, 0);
    p184.hopTimer = 0;
    p184.rampFlight = 0;
    p184.rampLaunchY = root.Position.Y;
    p184.ramp = nil;
    p184.rampLift.Force = Vector3.new(0, p184.root.AssemblyMass * workspace.Gravity * (1 - KartConfig.RampAirGravity), 0);
end;

local function stopAir(p194, p195) -- Line: 682
    if p194.airSound then
        p194.airSound.stop(p195);
        p194.airSound = nil;
    end;

    p194.airTime = 0;
end;

local function stepAir(p196, p197) -- Line: 690
    -- upvalues: KartSfx (copy), KartConfig (copy)
    if p196.grounded then
        if p196.airSound then
            if p196.airSound then
                p196.airSound.stop(0.15);
                p196.airSound = nil;
            end;

            p196.airTime = 0;
            KartSfx.play("RampLand", p196.root);
        end;

        p196.airTime = 0;

        return;
    end;

    if p196.airHigh and not (p196.kickLanding or (p196.wrecked or p196.boulder)) then
        p196.airTime = p196.airTime + p197;
    end;

    if not (p196.airSound or not p196.rampFlight and p196.airTime < KartConfig.RiderFallDelay) then
        p196.airSound = KartSfx.loop("RampAir", p196.root, 0.12);
    end;
end;

local function placeKart(p198, p199) -- Line: 707
    if p198.driftDir ~= 0 then
        local root = p198.root;
        local LookVector = root.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local AssemblyLinearVelocity = root.AssemblyLinearVelocity;

        if Vector3_new_ret.Magnitude > 0.1 then
            local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
            local math_min_ret = math.min(Magnitude, p198.driftSpeed);
            root.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
        end;

        p198.yaw = math.atan2(-LookVector.X, -LookVector.Z);
        p198.driftDir = 0;
        p198.driftCharge = 0;
        p198.driftTier = 0;
        p198.driftAngle = 0;
        p198.driftLanded = false;
    end;

    if p198.rampFlight then
        p198.rampFlight = false;
        p198.rampLift.Force = Vector3.new(0, 0, 0);
    end;

    p198.rampTarget = nil;

    if p198.airSound then
        p198.airSound.stop(0);
        p198.airSound = nil;
    end;

    p198.airTime = 0;
    p198.airHigh = false;
    p198.ramp = nil;
    p198.boostTime = 0;
    p198.landingBoostTier = nil;
    p198.kickLanding = false;
    p198.finishLeg = nil;
    p198.airFromY = p199.Position.Y;
    p198.kart:PivotTo(p199);
    p198.root.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    p198.root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    p198.lastVelocity = nil;
    p198.bumpVelocity = Vector3.new(0, 0, 0);
    local LookVector = p199.LookVector;
    local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
    p198.yaw = math_atan2_ret;
    p198.travelYaw = math_atan2_ret;
    p198.cameraYaw = math_atan2_ret;
    p198.speed = 0;
    p198.driftSpeed = 0;
    p198.steer = 0;
    p198.hopTimer = 0;
    local Y = p199.Position.Y;
    p198.hopBaseY = p199.Position.Y;
    p198.cameraY = Y;
    p198.lookYaw = 0;
    p198.lookPitch = 0;
    p198.align.CFrame = p199.Rotation;
end;

function RaceFinish.through() -- Line: 734
    -- upvalues: u2 (ref), Course (copy), KartConfig (copy)
    local v200 = u2;

    if not (v200 and (v200.root.Parent and not (v200.wrecked or v200.gapFall))) then
        return false;
    end;

    if v200.driftDir ~= 0 then
        local root = v200.root;
        local LookVector = root.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local AssemblyLinearVelocity = root.AssemblyLinearVelocity;

        if Vector3_new_ret.Magnitude > 0.1 then
            local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
            local math_min_ret = math.min(Magnitude, v200.driftSpeed);
            root.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
        end;

        v200.yaw = math.atan2(-LookVector.X, -LookVector.Z);
        v200.driftDir = 0;
        v200.driftCharge = 0;
        v200.driftTier = 0;
        v200.driftAngle = 0;
        v200.driftLanded = false;
    end;

    local root = v200.root;
    local Pivot = v200.kart:GetPivot();
    local v201, v202 = Course.through(Pivot, root.AssemblyLinearVelocity);
    local LookVector = Pivot.LookVector;
    local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
    local LookVector2 = v201.LookVector;
    local v203 = (math.atan2(-LookVector2.X, -LookVector2.Z) - math_atan2_ret + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
    local v204 = v201.Position.Y - Pivot.Position.Y;
    v200.kart:PivotTo(v201);
    root.AssemblyLinearVelocity = v202;
    root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    v200.align.CFrame = CFrame.Angles(0, v203, 0) * v200.align.CFrame.Rotation;
    v200.yaw = v200.yaw + v203;
    v200.travelYaw = v200.travelYaw + v203;
    v200.cameraYaw = v200.cameraYaw + v203;
    v200.cameraY = v200.cameraY + v204;
    v200.hopBaseY = v200.hopBaseY + v204;
    v200.airFromY = v200.airFromY + v204;
    v200.bumpVelocity = Vector3.new(0, 0, 0);
    v200.lastVelocity = nil;
    v200.finishLeg = nil;
    v200.fovKick = KartConfig.LapFovKick;

    return true;
end;

local function groundBelow(p205, p206) -- Line: 764
    -- upvalues: KartConfig (copy)
    local v207 = workspace:Raycast(p205.root.Position, Vector3.new(0, -p206, 0), p205.wallParams);

    if v207 and v207.Normal.Y > KartConfig.WallBumpSteepness then
        return v207;
    end;

    return nil;
end;

local function followGround(p208, p209) -- Line: 769
    -- upvalues: KartConfig (copy)
    local root = p208.root;
    local Normal = p209.Normal;
    local v210 = (root.Position - p209.Position):Dot(Normal) - root.Size.Y / 2;

    if KartConfig.GroundStickDrop < v210 or Normal:Dot(p208.groundNormal) < 0.766044443118978 then
        return false;
    end;

    local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
    local v211 = AssemblyLinearVelocity:Dot(Normal);
    local v212 = AssemblyLinearVelocity - Normal * v211;

    if v211 > 0 and v212.Magnitude > 1 then
        v212 = v212.Unit * AssemblyLinearVelocity.Magnitude;
    end;

    local v213 = -math.min(v210 * 20, KartConfig.GroundStickPull);
    root.AssemblyLinearVelocity = v212 + Normal * math.min(v211, v213);

    return true;
end;

local function slopeAhead(p214, p215) -- Line: 786
    -- upvalues: KartConfig (copy)
    local root = p214.root;
    local v216 = workspace:Raycast(root.Position + root.AssemblyLinearVelocity * KartConfig.GroundAhead + Vector3.new(0, 3, 0), Vector3.new(0, -9, 0), p214.wallParams);

    if v216 and (v216.Normal.Y > KartConfig.WallBumpSteepness and v216.Normal:Dot(p215.Normal) > 0.766044443118978) then
        local v217 = (v216.Position - p215.Position):Dot(p215.Normal);

        if math.abs(v217) < 1.5 and not v216.Instance:GetAttribute("BoostRamp") then
            return v216.Normal;
        end;
    end;

    return nil;
end;

local function driftWay(p218) -- Line: 798
    local travelYaw = p218.travelYaw;
    local v219 = -math.sin(travelYaw);
    local v220 = -math.cos(travelYaw);
    local Vector3_new_ret = Vector3.new(v219, 0, v220);

    return (Vector3_new_ret - p218.groundNormal * Vector3_new_ret:Dot(p218.groundNormal)).Unit;
end;

local u221 = nil;
local u222 = nil;

local function fadeScreen(p223, p224, p225) -- Line: 805
    -- upvalues: u221 (ref), LocalPlayer (copy), u222 (ref), TweenService (copy)
    if not u221 then
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "GapFallFade";
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
        ScreenGui.ClipToDeviceSafeArea = false;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.DisplayOrder = 100;
        u221 = Instance.new("Frame");
        u221.Size = UDim2.fromScale(1, 1);
        u221.BackgroundColor3 = Color3.new(0, 0, 0);
        u221.BackgroundTransparency = 1;
        u221.BorderSizePixel = 0;
        u221.Parent = ScreenGui;
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    end;

    if u222 then
        u222:Cancel();
    end;

    u222 = TweenService:Create(u221, TweenInfo.new(p224, Enum.EasingStyle.Quad, p225), {
        BackgroundTransparency = p223
    });
    u222:Play();
end;

local u226 = false;

local function fallBars(p227, p228) -- Line: 829
    -- upvalues: u226 (ref), Letterbox (copy), KartConfig (copy), RaceHud (copy)
    if p227 == u226 then
        return;
    end;

    u226 = p227;

    if p227 then
        Letterbox.slide(true, KartConfig.QuakeBars.In, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, "Fall");
        RaceHud.stepAside(KartConfig.QuakeHud.Out, "Fall");

        return;
    end;

    Letterbox.slide(false, p228 or KartConfig.QuakeBars.Out, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, "Fall");
    RaceHud.comeBack(p228 or KartConfig.QuakeHud.In, "Fall");
end;

local function underTrack(p229) -- Line: 843
    -- upvalues: Course (copy), KartConfig (copy)
    local v230 = Course.under(p229);
    local v231;

    if v230 == nil then
        v231 = false;
    else
        v231 = KartConfig.GapFallUnder <= v230;
    end;

    return v231;
end;

local function onLedge(p232) -- Line: 848
    -- upvalues: Course (copy), KartConfig (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - p232.underAt < 0.2 then
        return false;
    end;

    local v233 = Course.under(p232.root.Position);
    local v234;

    if v233 == nil then
        v234 = false;
    else
        v234 = KartConfig.GapFallUnder <= v233;
    end;

    if v234 then
        return true;
    end;

    p232.underAt = os_clock_ret;

    return false;
end;

local function landingParams(p235) -- Line: 860
    -- upvalues: LocalPlayer (copy)
    if not p235.gapParams then
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
        RaycastParams_new_ret.FilterDescendantsInstances = { p235.kart, LocalPlayer.Character };
        RaycastParams_new_ret.CollisionGroup = "Karts";
        RaycastParams_new_ret.RespectCanCollide = true;
        p235.gapParams = RaycastParams_new_ret;
    end;

    return p235.gapParams;
end;

local function overGap(p236, p237) -- Line: 872
    -- upvalues: landingParams (copy), Course (copy), KartConfig (copy)
    local v238 = workspace:Raycast(p237, Vector3.new(0, -600, 0), (landingParams(p236)));
    local v239;

    if v238 == nil or v238.Instance.Name == "Void" then
        v239 = true;
    else
        local v240 = Course.under(v238.Position);

        if v240 == nil then
            v239 = false;
        else
            v239 = KartConfig.GapFallUnder <= v240;
        end;
    end;

    return v239;
end;

local function startGapFall(p241, p242) -- Line: 877
    -- upvalues: KartConfig (copy), Random_new_ret (copy), RiderAnims (copy), syncEffects (copy), u226 (ref), Letterbox (copy), RaceHud (copy), GapFallEvent (copy)
    local root = p241.root;

    if p241.driftDir ~= 0 then
        local root2 = p241.root;
        local LookVector = root2.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local AssemblyLinearVelocity = root2.AssemblyLinearVelocity;

        if Vector3_new_ret.Magnitude > 0.1 then
            local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
            local math_min_ret = math.min(Magnitude, p241.driftSpeed);
            root2.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
        end;

        p241.yaw = math.atan2(-LookVector.X, -LookVector.Z);
        p241.driftDir = 0;
        p241.driftCharge = 0;
        p241.driftTier = 0;
        p241.driftAngle = 0;
        p241.driftLanded = false;
    end;

    if p241.rampFlight then
        p241.rampFlight = false;
        p241.rampLift.Force = Vector3.new(0, 0, 0);
    end;

    p241.rampTarget = nil;
    p241.ramp = nil;
    p241.boostTime = 0;
    p241.landingBoostTier = nil;
    p241.hopTimer = 0;
    p241.bumpVelocity = Vector3.new(0, 0, 0);
    p241.drive.Enabled = false;
    p241.align.Enabled = false;
    local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
    local v243;

    if p242 then
        v243 = p242;
    else
        local v244 = AssemblyLinearVelocity * Vector3.new(1, 0, 1) * KartConfig.GapFallCarry;
        local math_max_ret = math.max(AssemblyLinearVelocity.Y, -KartConfig.GapFallMaxDrop);
        v243 = v244 + Vector3.new(0, math_max_ret, 0);
    end;

    root.AssemblyLinearVelocity = v243;
    root.AssemblyAngularVelocity = Random_new_ret:NextUnitVector() * KartConfig.GapFallSledSpin;
    RiderAnims.airborne = false;
    RiderAnims.flying = false;
    local CFrame2 = workspace.CurrentCamera.CFrame;
    p241.gapFall = {
        time = 0,
        faded = false,
        asked = false,
        cameraPosition = CFrame2.Position + Vector3.new(0, 3, 0),
        lookAt = CFrame2.Position + CFrame2.LookVector * (root.Position - CFrame2.Position).Magnitude,
        hold = CFrame2
    };
    syncEffects(p241);

    if u226 ~= true then
        u226 = true;
        Letterbox.slide(true, KartConfig.QuakeBars.In, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, "Fall");
        RaceHud.stepAside(KartConfig.QuakeHud.Out, "Fall");
    end;

    GapFallEvent:FireServer("fall", p241.lastGround, AssemblyLinearVelocity, p242);
end;

local function watchFall(p245, p246, p247, p248, p249) -- Line: 910
    -- upvalues: Ledges (copy), Course (copy), KartConfig (copy), landingParams (copy), startGapFall (copy)
    local root = p245.root;
    local v250 = Ledges.stuck(p245, p248, p249);
    local v251;

    if v250 then
        v251 = v250;
    else
        v251 = p245.grounded;

        if v251 then
            local os_clock_ret = os.clock();

            if os_clock_ret - p245.underAt < 0.2 then
                v251 = false;
            else
                local v252 = Course.under(p245.root.Position);
                local v253;

                if v252 == nil then
                    v253 = false;
                else
                    v253 = KartConfig.GapFallUnder <= v252;
                end;

                if v253 then
                    v251 = true;
                else
                    p245.underAt = os_clock_ret;
                    v251 = false;
                end;
            end;
        end;
    end;

    if p245.grounded and not v251 then
        p245.airFromY = root.Position.Y;
        local v254 = root.CFrame.LookVector * Vector3.new(1, 0, 1);

        if v254.Magnitude > 0.1 then
            p245.lastGround = CFrame.lookAt(root.Position, root.Position + v254);
        end;
    elseif not (not p247 or (p245.wrecked or (p245.boulder or not v251 and root.Position.Y >= p245.airFromY - KartConfig.GapFallDrop)) or (root.Anchored or (p246:GetAttribute("IceFrozen") or (p246:FindFirstChild("Ragdoll") or os.clock() < p245.gapRetryAt)))) then
        local v255, v256;

        if v251 then
            v255 = startGapFall;

            if v250 then
                v256 = Ledges.throw(root.Position, root.AssemblyLinearVelocity, (landingParams(p245)));
            else
                v256 = nil;
            end;

            v255(p245, v256);

            return true;
        end;

        local v257 = workspace:Raycast(root.Position, Vector3.new(0, -600, 0), (landingParams(p245)));
        local v258;

        if v257 == nil or v257.Instance.Name == "Void" then
            v258 = true;
        else
            local v259 = Course.under(v257.Position);

            if v259 == nil then
                v258 = false;
            else
                v258 = KartConfig.GapFallUnder <= v259;
            end;
        end;

        if v258 then
            v255 = startGapFall;

            if v250 then
                v256 = Ledges.throw(root.Position, root.AssemblyLinearVelocity, (landingParams(p245)));
            else
                v256 = nil;
            end;

            v255(p245, v256);

            return true;
        end;
    end;

    return false;
end;

local function stepGapFall(p260, p261) -- Line: 929
    -- upvalues: KartConfig (copy), fadeScreen (copy), GapFallEvent (copy)
    local gapFall = p260.gapFall;
    gapFall.time = gapFall.time + p261;

    if not gapFall.faded and gapFall.time >= KartConfig.GapFallWatchTime then
        gapFall.faded = true;
        fadeScreen(0, KartConfig.GapFallFadeOut, Enum.EasingDirection.In);
        local GapFallFadeOut = KartConfig.GapFallFadeOut;

        if p260.airSound then
            p260.airSound.stop(GapFallFadeOut);
            p260.airSound = nil;
        end;

        p260.airTime = 0;
    end;

    if not gapFall.asked and gapFall.time >= KartConfig.GapFallWatchTime + KartConfig.GapFallFadeOut then
        gapFall.asked = true;
        GapFallEvent:FireServer("respawn");
    end;
end;

local function endGapFall(p262, p263) -- Line: 943
    -- upvalues: placeKart (copy), KartConfig (copy), u2 (ref), fadeScreen (copy), u226 (ref), Letterbox (copy), RaceHud (copy)
    p262.gapFall = nil;
    p262.drive.Enabled = true;
    p262.align.Enabled = true;

    if p263 then
        placeKart(p262, p263);
    end;

    p262.wreckBlend = 0;
    task.delay(not p263 and 0 or KartConfig.GapFallBlackTime, function() -- Line: 951
        -- upvalues: u2 (ref), fadeScreen (ref), KartConfig (ref), u226 (ref), Letterbox (ref), RaceHud (ref)
        if not (u2 and u2.gapFall) then
            fadeScreen(1, KartConfig.GapFallFadeIn, Enum.EasingDirection.Out);

            if u226 == false then
                return;
            end;

            u226 = false;
            Letterbox.slide(false, KartConfig.QuakeBars.Out, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, "Fall");
            RaceHud.comeBack(KartConfig.QuakeHud.In, "Fall");
        end;
    end);
end;

local function raceHeld() -- Line: 959
    -- upvalues: LocalPlayer (copy)
    local Attribute = workspace:GetAttribute("RaceState");
    local v264;

    if LocalPlayer:GetAttribute("InRace") == true then
        v264 = Attribute == "Intro" and true or Attribute == "Countdown";
    else
        v264 = false;
    end;

    return v264;
end;

local function stopRevving(p265, p266) -- Line: 964
    -- upvalues: CameraShake (copy)
    if p265.revShake then
        CameraShake.stop(p265.revShake, p266);
        p265.revShake = nil;
    end;
end;

local function holdForStart(p267, p268, p269) -- Line: 971
    -- upvalues: KartConfig (copy), RocketStart (copy), KartSfx (copy), CameraShake (copy), syncEffects (copy), RiderAnims (copy)
    local root = p267.root;

    if p267.driftDir ~= 0 then
        local root2 = p267.root;
        local LookVector = root2.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local AssemblyLinearVelocity = root2.AssemblyLinearVelocity;

        if Vector3_new_ret.Magnitude > 0.1 then
            local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
            local math_min_ret = math.min(Magnitude, p267.driftSpeed);
            root2.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
        end;

        p267.yaw = math.atan2(-LookVector.X, -LookVector.Z);
        p267.driftDir = 0;
        p267.driftCharge = 0;
        p267.driftTier = 0;
        p267.driftAngle = 0;
        p267.driftLanded = false;
    end;

    if p267.rampFlight then
        p267.rampFlight = false;
        p267.rampLift.Force = Vector3.new(0, 0, 0);
    end;

    p267.rampTarget = nil;
    p267.held = true;
    p267.boostTime = 0;
    p267.speed = 0;
    p267.driftSpeed = 0;
    p267.steer = 0;
    p267.hopTimer = 0;
    p267.bumpVelocity = Vector3.new(0, 0, 0);
    p267.lastVelocity = nil;
    local v270;

    if p269 > 0.05 then
        v270 = workspace:GetAttribute("RaceState") == "Countdown";
    else
        v270 = false;
    end;

    p267.revving = v270;
    local rev = p267.rev;
    local v271 = v270 and 1 or 0;
    local v272 = KartConfig.RaceRevSpeed * p268;
    local v273;

    if rev < v271 then
        v273 = math.min(rev + v272, v271);
    else
        v273 = math.max(rev - v272, v271);
    end;

    p267.rev = v273;

    if v270 and not p267.revSince then
        p267.revSince = workspace:GetServerTimeNow();
        local Attribute = workspace:GetAttribute("RaceGoAt");
        local v274;

        if typeof(Attribute) == "number" then
            v274 = RocketStart.grade(Attribute - p267.revSince);
        else
            v274 = nil;
        end;

        p267.revGrade = v274;

        if p267.revGrade then
            KartSfx.play("DriftStart" .. p267.revGrade, root);
        end;
    elseif not v270 then
        p267.revSince = nil;
        p267.revGrade = nil;
    end;

    if v270 and not p267.revShake then
        p267.revShake = CameraShake.add(KartConfig.RaceRevShake);
    elseif not v270 and p267.revShake then
        CameraShake.stop(p267.revShake, 0.25);
        p267.revShake = nil;
    end;

    local v275 = root.AssemblyMass * KartConfig.DriveForce;
    p267.drive.MaxAxesForce = Vector3.new(v275, 0, v275);
    p267.drive.VectorVelocity = Vector3.new(0, 0, 0);
    local yaw = p267.yaw;
    local v276 = -math.sin(yaw);
    local v277 = -math.cos(yaw);
    local Vector3_new_ret = Vector3.new(v276, 0, v277);
    local groundNormal = p267.groundNormal;
    local Unit = Vector3_new_ret:Cross(groundNormal).Unit;
    local Unit2 = groundNormal:Cross(Unit).Unit;
    p267.align.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit, groundNormal, -Unit2);
    syncEffects(p267);
    RiderAnims.rev = p267.rev;
    RiderAnims.revRock = math.rad(KartConfig.RaceRevWobble) * p267.rev * (not p267.revGrade and 1 or KartConfig.RocketStartRevWobble);
    RiderAnims.airborne = false;
    RiderAnims.flying = false;
    RiderAnims.drift = 0;
    RiderAnims.forwardLean = p267.rev * 0.5;
    RiderAnims.steer = 0;
end;

local function releaseFromStart(p278) -- Line: 1022
    -- upvalues: RiderAnims (copy), CameraShake (copy), KartConfig (copy), RocketStart (copy)
    p278.held = false;
    local revGrade = p278.revGrade;
    p278.rev = 0;
    p278.revving = false;
    RiderAnims.rev = 0;
    RiderAnims.revRock = 0;
    p278.revSince = nil;
    p278.revGrade = nil;

    if p278.revShake then
        CameraShake.stop(p278.revShake, 0.15);
        p278.revShake = nil;
    end;

    if workspace:GetAttribute("RaceState") == "Racing" then
        CameraShake.add(KartConfig.RaceGoShake);

        if revGrade then
            RocketStart.grant(p278, revGrade);
            p278.startGrade = revGrade;
        end;
    end;
end;

local function inSomeWake(u279, u280, u281, p282) -- Line: 1041
    -- upvalues: KartConfig (copy), Targeting (copy), Slipstream (copy), CollectionService (copy)
    local draftSeen = u279.draftSeen;
    local u283 = p282 - u279.draftLookedAt;
    u279.draftLookedAt = p282;
    local u284 = KartConfig.SlipstreamRange[2] + 15;
    local u285 = false;
    local u286 = {};

    local function look(p287) -- Line: 1048
        -- upvalues: u279 (copy), Targeting (ref), u280 (copy), u284 (copy), u286 (copy), draftSeen (copy), u285 (ref), u283 (copy), Slipstream (ref), u281 (copy)
        local v288;

        if p287 == u279.kart then
            v288 = false;
        else
            v288 = Targeting.rootOf(p287);
        end;

        if not (v288 and v288:IsDescendantOf(workspace)) then
            return;
        end;

        local Position = v288.Position;

        if u284 < (Position - u280).Magnitude then
            return;
        end;

        u286[p287] = Position;
        local v289 = draftSeen[p287];

        if v289 and not (u285 or (u283 <= 0 or u283 >= 0.5)) then
            u285 = Slipstream.inWake(u280, u281, Position, (Position - v289) / u283);
        end;
    end;

    for _, v in Targeting.all() do
        look(v);
    end;

    for _, v in CollectionService:GetTagged(Slipstream.PaceTag) do
        if v:IsA("Model") then
            look(v);
        end;
    end;

    u279.draftSeen = u286;

    return u285;
end;

local function updateSlipstream(p290, p291, p292, p293) -- Line: 1075
    -- upvalues: inSomeWake (copy), KartConfig (copy)
    local os_clock_ret = os.clock();
    local v294;

    if p290.driftDir == 0 then
        v294 = Vector3.new(p292.LookVector.X, 0, p292.LookVector.Z);
    else
        local travelYaw = p290.travelYaw;
        local v295 = -math.sin(travelYaw);
        local v296 = -math.cos(travelYaw);
        v294 = Vector3.new(v295, 0, v296);
    end;

    local v297 = v294.Magnitude > 0.1;

    if os_clock_ret - p290.draftLookedAt >= 0.1 then
        local v298;

        if v297 then
            v298 = inSomeWake(p290, p290.root.Position, v294.Unit, os_clock_ret);
        else
            v298 = v297;
        end;

        p290.draftTucked = v298;
    end;

    if p293 then
        if v297 then
            v297 = p290.root.AssemblyLinearVelocity:Dot(v294.Unit) >= KartConfig.SlipstreamMinSpeed;
        end;
    else
        v297 = p293;
    end;

    if v297 and p290.draftTucked then
        p290.draft = math.min(p290.draft + p291 / KartConfig.SlipstreamTime, 1);

        return;
    end;

    p290.draft = math.max(p290.draft - p291 / KartConfig.SlipstreamFade, 0);
end;

local function stepDriving(p299) -- Line: 1090
    -- upvalues: u2 (ref), Controls (copy), RaceFinish (copy), stepGapFall (copy), LocalPlayer (copy), finishInput (copy), readInput (copy), UserInputService (copy), KartConfig (copy), followGround (copy), slopeAhead (copy), watchFall (copy), holdForStart (copy), releaseFromStart (copy), CameraShake (copy), stepAir (copy), unsnag (copy), lipOf (copy), pastLip (copy), launchOffRamp (copy), BoostPads (copy), KartEffects (copy), InkSplat (copy), KartSfx (copy), RiderAnims (copy), startDrift (copy), endDrift (copy), Surfaces (copy), InkPotion (copy), u47 (copy), updateSlipstream (copy), smashTrees (copy), bump (copy), updateSpeed (copy), Slipstream (copy), stepUp (copy), syncEffects (copy)
    local v300 = u2;

    if not (v300 and v300.root.Parent) then
        return;
    end;

    Controls.setDriving(not RaceFinish.done, v300.boulder);
    local root = v300.root;

    if v300.gapFall then
        stepGapFall(v300, p299);

        return;
    end;

    local Character = LocalPlayer.Character;
    local v301;

    if Character then
        v301 = Character:FindFirstChildOfClass("Humanoid");
    else
        v301 = Character;
    end;

    local v302;

    if v301 == nil then
        v302 = false;
    else
        v302 = v301.SeatPart == v300.seat;
    end;

    local v303 = false;
    local v304, v305;

    if v302 then
        if RaceFinish.mode then
            v304, v305 = finishInput(v300);
        else
            v300.finishLeg = nil;
            v304, v305 = readInput(v301);
            v303 = Controls.held("Drift") and not UserInputService:GetFocusedTextBox() and not v300.boulder;
        end;
    else
        v305 = 0;
        v304 = 0;
    end;

    local CFrame2 = root.CFrame;
    local v306 = workspace:Raycast(CFrame2.Position, -CFrame2.UpVector * KartConfig.GroundRayLength, v300.rayParams);

    if v306 then
        local v307;

        if v306.Instance.Parent == v300.rampModel and v306.Instance:GetAttribute("BoostRamp") then
            local v308 = -(v300.rampNormal * Vector3.new(1, 0, 1));

            if v308.Magnitude > 0.1 then
                v307 = v306.Normal:Dot(v308.Unit) > 0.3;
            else
                v307 = false;
            end;
        else
            v307 = false;
        end;

        if v307 then
            v306 = nil;
        end;
    end;

    local v309;

    if v306 or (not v300.ramp or v300.rampFlight) then
        v309 = v306;
    else
        v309 = workspace:Raycast(CFrame2.Position, -v300.rampNormal * KartConfig.RampGroundRay, v300.rayParams);

        if v309 and v309.Instance:GetAttribute("BoostRamp") then
            local v310;

            if v309.Instance.Parent == v300.rampModel and v309.Instance:GetAttribute("BoostRamp") then
                local v311 = -(v300.rampNormal * Vector3.new(1, 0, 1));

                if v311.Magnitude > 0.1 then
                    v310 = v309.Normal:Dot(v311.Unit) > 0.3;
                else
                    v310 = false;
                end;
            else
                v310 = false;
            end;

            if v310 then
                v309 = v306;
            end;
        else
            v309 = v306;
        end;
    end;

    local v312;

    if v309 or v300.rampFlight then
        v312 = nil;
    else
        v312 = workspace:Raycast(v300.root.Position, Vector3.new(0, -KartConfig.GroundFeel, 0), v300.wallParams);

        if not v312 or v312.Normal.Y <= KartConfig.WallBumpSteepness then
            v312 = nil;
        end;

        if v300.hopTimer <= 0 and not (v300.airHigh or (v300.ramp or (v300.kickLanding or v300.wrecked))) then
            if v312 and followGround(v300, v312) then
                v309 = v312;
            else
                v300.airHigh = true;
            end;
        end;
    end;

    if v309 then
        v300.airHigh = false;
    end;

    v300.grounded = v309 ~= nil;
    local v313 = v309 or v312;
    local v314 = not v313 and Vector3.new(0, 1, 0) or v313.Normal;

    if v309 and (not v309.Instance:GetAttribute("BoostRamp") and root.AssemblyLinearVelocity.Magnitude > 10) then
        local v315 = slopeAhead(v300, v309);

        if v315 then
            v314 = (v314 + v315).Unit;
        end;
    end;

    if v313 and (v300.hopTimer > 0 and not v300.kickLanding) then
        v300.hopBaseY = v313.Position.Y + root.Size.Y / 2;
    end;

    if v300.rampFlight and not v309 then
        local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
        local v316 = AssemblyLinearVelocity * Vector3.new(1, 0, 1);

        if v316.Magnitude > 1 then
            local v317 = math.atan2(AssemblyLinearVelocity.Y, v316.Magnitude) * KartConfig.RampFlightPitch;
            v314 = Vector3.new(0, 1, 0) * math.cos(v317) - v316.Unit * math.sin(v317);
        end;

        if AssemblyLinearVelocity.Y < 0 then
            local v318 = AssemblyLinearVelocity * KartConfig.RampLandLevel;
            local v319 = workspace:Raycast(CFrame2.Position, v318, v300.rayParams);

            if v319 and v319.Normal.Y > KartConfig.WallBumpSteepness then
                v314 = v314:Lerp(v319.Normal, (math.clamp(2 * (1 - v319.Distance / v318.Magnitude), 0, 1))).Unit;
            end;
        end;
    end;

    local v320;

    if v309 and v309.Instance:GetAttribute("BoostRamp") then
        v320 = KartConfig.RampAlignSpeed;
    else
        v320 = KartConfig.SurfaceAlignSpeed;
    end;

    v300.groundNormal = v300.groundNormal:Lerp(v314, 1 - math.exp(-v320 * p299)).Unit;
    local Attribute = workspace:GetAttribute("RaceState");
    local v321;

    if LocalPlayer:GetAttribute("InRace") == true then
        v321 = Attribute == "Intro" and true or Attribute == "Countdown";
    else
        v321 = false;
    end;

    if v321 and not (v300.wrecked or v300.gapFall) then
        if not watchFall(v300, Character, v302, v309, p299) then
            holdForStart(v300, p299, v304);
        end;

        return;
    end;

    if v300.held then
        releaseFromStart(v300);
    end;

    if v300.rampFlight then
        v300.rampFlight = v300.rampFlight + p299;

        if v300.grounded and v300.rampFlight > 0.15 then
            if v300.rampFlight then
                v300.rampFlight = false;
                v300.rampLift.Force = Vector3.new(0, 0, 0);
            end;

            v300.rampTarget = nil;
            CameraShake.add(KartConfig.RampLandShake);
        elseif root.Position.Y < v300.rampLaunchY - KartConfig.RampFailDrop then
            if v300.rampFlight then
                v300.rampFlight = false;
                v300.rampLift.Force = Vector3.new(0, 0, 0);
            end;

            v300.rampTarget = nil;
        elseif v300.rampFlight > 8 then
            if v300.rampFlight then
                v300.rampFlight = false;
                v300.rampLift.Force = Vector3.new(0, 0, 0);
            end;

            v300.rampTarget = nil;
        end;
    end;

    stepAir(v300, p299);

    if watchFall(v300, Character, v302, v309, p299) then
        return;
    end;

    local v322 = v302 and not v300.wrecked and not v300.boulder;
    local v323;

    if v322 then
        local kart = v300.kart;
        local Attribute2 = kart:GetAttribute("CookieStart");
        local Attribute3 = kart:GetAttribute("CookieEnd");
        local ServerTimeNow = workspace:GetServerTimeNow();

        if Attribute2 and (Attribute3 and (Attribute2 <= ServerTimeNow and ServerTimeNow < Attribute3)) then
            v323 = Attribute3 - ServerTimeNow;
        else
            v323 = nil;
        end;
    else
        v323 = nil;
    end;

    local lastVelocity = v300.lastVelocity;
    v300.lastVelocity = nil;

    if lastVelocity and (v322 and (v300.grounded and not (v300.rampFlight or v309.Instance:GetAttribute("BoostRamp")))) then
        unsnag(v300, lastVelocity, p299);
    end;

    local v324;

    if v302 then
        v324 = not v300.wrecked;
    else
        v324 = v302;
    end;

    local v325;

    if v309 == nil then
        v325 = false;
    elseif v309.Instance:GetAttribute("BoostRamp") == true then
        v325 = v324;
    else
        v325 = false;
    end;

    if v325 then
        v300.rampNormal = v309.Normal;

        if not (v300.ramp and v300.rampTarget) then
            local v326 = -(v309.Normal * Vector3.new(1, 0, 1));
            local v327;

            if v326.Magnitude > 0.01 then
                v327 = v326.Unit;
            else
                v327 = (CFrame2.LookVector * Vector3.new(1, 0, 1)).Unit;
            end;

            local v328 = (root.AssemblyLinearVelocity * Vector3.new(1, 0, 1)):Dot(v327);
            local v329 = math.max(v328, 0) + KartConfig.RampBoostBonus;
            v300.rampTarget = math.min(v329, KartConfig.RampBoostMaxSpeed);
            v300.rampTier = KartConfig.RampBoostTier;
        end;

        if v323 then
            local rampTarget = v300.rampTarget;
            local math_min_ret = math.min(KartConfig.MaxSpeed + KartConfig.CookieBoostBonus, KartConfig.RampBoostMaxSpeed);
            v300.rampTarget = math.max(rampTarget, math_min_ret);
        end;

        v300.ramp = lipOf(v309.Instance);
        v300.rampModel = v309.Instance.Parent;
        v300.rampAgo = 0;
    elseif v300.ramp then
        v300.rampAgo = v300.rampAgo + p299;

        if v300.rampAgo > 1 or not v300.ramp.Parent then
            v300.ramp = nil;

            if not v300.rampFlight then
                v300.rampTarget = nil;
            end;
        end;
    end;

    if not v300.grounded and (v300.ramp and (v324 and (not v300.rampFlight and pastLip(v300, v300.ramp)))) then
        launchOffRamp(v300);
    end;

    if v300.rampTarget and (v325 or v300.rampFlight) then
        v300.boostSpeed = v300.rampTarget;
        v300.boostTier = v300.rampTier;
        v300.boostTime = math.max(v300.boostTime, KartConfig.RampLandBoost);
    end;

    if v325 and v300.rampTarget then
        local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
        local v330 = AssemblyLinearVelocity:Dot(v309.Normal);
        local v331 = AssemblyLinearVelocity - v309.Normal * v330;

        if v330 > 0 then
            if v300.hopTimer <= 0 then
                AssemblyLinearVelocity = v331;
            end;
        end;

        local Magnitude = v331.Magnitude;

        if Magnitude > 1 and Magnitude < v300.rampTarget then
            local math_min_ret = math.min(Magnitude + KartConfig.RampBoostAcceleration * p299, v300.rampTarget);
            AssemblyLinearVelocity = AssemblyLinearVelocity + v331.Unit * (math_min_ret - Magnitude);
        end;

        root.AssemblyLinearVelocity = AssemblyLinearVelocity;
    end;

    local v332;

    if v302 and not (v300.wrecked or (v325 or (v300.rampFlight or root.AssemblyLinearVelocity:Dot(CFrame2.LookVector) <= -0.5))) then
        v332 = BoostPads.under(root.Position, CFrame2.LookVector);
    else
        v332 = nil;
    end;

    if v332 then
        if v332 ~= v300.pad then
            BoostPads.flare(v332);
            KartEffects.boostAgain(v300.kart);
            v300.effects.boostTier = 0;
        end;

        local v333;

        if v300.boulder then
            v333 = KartConfig.BoulderSpeed;
        else
            v333 = KartConfig.MaxSpeed;
        end;

        v300.boostSpeed = math.max(v300.boostTime <= 0 and 0 or v300.boostSpeed, v333 + KartConfig.PadBoostBonus);

        if v332 ~= v300.pad or not v323 then
            v300.boostTier = KartConfig.PadBoostTier;
        end;

        v300.boostTime = math.max(v300.boostTime, KartConfig.PadBoostTime);

        if v304 >= 0 then
            local v334;

            if v300.driftDir == 0 then
                local LookVector = CFrame2.LookVector;
                local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
                local v335 = -math.sin(math_atan2_ret);
                local v336 = -math.cos(math_atan2_ret);
                v334 = Vector3.new(v335, 0, v336);
            else
                local travelYaw = v300.travelYaw;
                local v337 = -math.sin(travelYaw);
                local v338 = -math.cos(travelYaw);
                v334 = Vector3.new(v337, 0, v338);
            end;

            local v339 = root.AssemblyLinearVelocity:Dot(v334);
            local math_min_ret = math.min(KartConfig.PadBoostAcceleration * p299, v300.boostSpeed - v339);

            if math_min_ret > 0 then
                root.AssemblyLinearVelocity = root.AssemblyLinearVelocity + v334 * math_min_ret;
                v300.driftSpeed = v300.driftSpeed + math_min_ret;
            end;
        end;
    end;

    v300.pad = v332;

    if v323 then
        local Attribute2 = v300.kart:GetAttribute("CookieStart");

        if v300.cookieStart ~= Attribute2 then
            v300.cookieStart = Attribute2;
            v300.cookiePush = KartConfig.CookiePushTime;
            v300.boostTier = KartConfig.CookieBoostTier;
            v300.rampTier = KartConfig.CookieBoostTier;
            KartEffects.boostAgain(v300.kart);
            v300.effects.boostTier = 0;
            InkSplat.wipe();
        end;

        v300.boostSpeed = math.max(v300.boostTime <= 0 and 0 or v300.boostSpeed, KartConfig.MaxSpeed + KartConfig.CookieBoostBonus);
        v300.boostTime = math.max(v300.boostTime, v323);

        if v300.cookiePush > 0 and (v304 >= 0 and not v325) then
            v300.cookiePush = v300.cookiePush - p299;
            local v340;

            if v300.driftDir == 0 then
                local LookVector = CFrame2.LookVector;
                local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
                local v341 = -math.sin(math_atan2_ret);
                local v342 = -math.cos(math_atan2_ret);
                v340 = Vector3.new(v341, 0, v342);
            else
                local travelYaw = v300.travelYaw;
                local v343 = -math.sin(travelYaw);
                local v344 = -math.cos(travelYaw);
                v340 = Vector3.new(v343, 0, v344);
            end;

            local v345 = root.AssemblyLinearVelocity:Dot(v340);
            local math_min_ret = math.min(KartConfig.CookieBoostAcceleration * p299, v300.boostSpeed - v345);

            if math_min_ret > 0 then
                root.AssemblyLinearVelocity = root.AssemblyLinearVelocity + v340 * math_min_ret;
                v300.driftSpeed = v300.driftSpeed + math_min_ret;
            end;
        end;
    end;

    local v346 = root.AssemblyLinearVelocity:Dot(CFrame2.LookVector) >= KartConfig.DriftMinSpeed;

    if v303 and (not v300.driftWasHeld and (v300.grounded and (v300.hopTimer <= 0 and v346))) then
        root.AssemblyLinearVelocity = root.AssemblyLinearVelocity + v300.groundNormal * KartConfig.HopVelocity;
        v300.hopTimer = 2 * KartConfig.HopVelocity / (workspace.Gravity * v300.groundNormal.Y);
        v300.hopBaseY = root.Position.Y;
        KartSfx.play("DriftHop", root);
    end;

    v300.driftWasHeld = v303;
    local v347 = v300.hopTimer > 0;

    if v347 then
        v300.hopTimer = math.max(v300.hopTimer - p299, 0);
    end;

    if v300.kickLanding and (not v347 and v300.grounded) then
        v300.kickLanding = false;
        CameraShake.add(KartConfig.BoulderLandShake);
        RiderAnims.landed();

        if v300.landingBoostTier and v300.boostTime > 0 then
            v300.boostTier = v300.landingBoostTier;
            v300.boulderExitBoost = true;
        end;

        v300.landingBoostTier = nil;
    end;

    if v300.driftDir == 0 then
        if not v347 then
            local grounded = v300.grounded;

            if not grounded then
                v346 = grounded;
            end;
        end;

        if v303 and (v346 and math.abs(v305) >= KartConfig.DriftSteerThreshold) then
            startDrift(v300, v305 > 0 and 1 or -1, not v347);
        end;
    elseif v303 then
        local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
        local travelYaw = v300.travelYaw;
        local v348 = -math.sin(travelYaw);
        local v349 = -math.cos(travelYaw);
        local Vector3_new_ret = Vector3.new(v348, 0, v349);

        if AssemblyLinearVelocity:Dot((Vector3_new_ret - v300.groundNormal * Vector3_new_ret:Dot(v300.groundNormal)).Unit) < KartConfig.DriftCancelSpeed then
            local root2 = v300.root;
            local LookVector = root2.CFrame.LookVector;
            local Vector3_new_ret2 = Vector3.new(LookVector.X, 0, LookVector.Z);
            local AssemblyLinearVelocity2 = root2.AssemblyLinearVelocity;

            if Vector3_new_ret2.Magnitude > 0.1 then
                local Magnitude = Vector3.new(AssemblyLinearVelocity2.X, 0, AssemblyLinearVelocity2.Z).Magnitude;
                local math_min_ret = math.min(Magnitude, v300.driftSpeed);
                root2.AssemblyLinearVelocity = Vector3_new_ret2.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity2.Y, 0);
            end;

            v300.yaw = math.atan2(-LookVector.X, -LookVector.Z);
            v300.driftDir = 0;
            v300.driftCharge = 0;
            v300.driftTier = 0;
            v300.driftAngle = 0;
            v300.driftLanded = false;
        end;
    else
        endDrift(v300, true);
    end;

    if v300.driftDir ~= 0 and not (v300.driftLanded or (not v300.grounded or v347)) then
        v300.driftLanded = true;
    end;

    local v350;

    if v300.grounded and v309 then
        v350 = Surfaces.of(v309.Instance);
    else
        v350 = nil;
    end;

    if v300.grounded then
        local v351 = v350 == Surfaces.DeepSnow;
        local snow = v300.snow;
        local v352 = v351 and 1 or 0;
        local v353;

        if v351 then
            v353 = KartConfig.DeepSnowSinkTime;
        else
            v353 = KartConfig.DeepSnowClimbTime;
        end;

        local v354 = p299 / v353;
        local v355;

        if snow < v352 then
            v355 = math.min(snow + v354, v352);
        else
            v355 = math.max(snow - v354, v352);
        end;

        v300.snow = v355;
        local v356 = InkPotion.inInk(v300.kart);
        local ink = v300.ink;
        local v357 = v356 and 1 or 0;
        local v358;

        if v356 then
            v358 = KartConfig.InkPoolSinkTime;
        else
            v358 = KartConfig.InkPoolClearTime;
        end;

        local v359 = p299 / v358;
        local v360;

        if ink < v357 then
            v360 = math.min(ink + v359, v357);
        else
            v360 = math.max(ink - v359, v357);
        end;

        v300.ink = v360;
    end;

    local math_max_ret = math.max(v300.snow, v300.ink * u47);
    local v361 = v350 == Surfaces.Ice;
    local v362;

    if v361 then
        v362 = KartConfig.IceGrip;
    else
        v362 = KartConfig.Grip;
    end;

    v300.grip = v300.grip + (v362 - v300.grip) * (1 - math.exp(-KartConfig.IceGripBlend * p299));
    local math_clamp_ret = math.clamp((KartConfig.Grip - v300.grip) / (KartConfig.Grip - KartConfig.IceGrip), 0, 1);
    updateSlipstream(v300, p299, CFrame2, v302 and not v300.wrecked and not v300.boulder);
    local kart = v300.kart;
    local Attribute2 = kart:GetAttribute("StarStart");
    local Attribute3 = kart:GetAttribute("StarEnd");
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v363;

    if Attribute2 == nil or (Attribute3 == nil or Attribute2 > ServerTimeNow) then
        v363 = false;
    else
        v363 = ServerTimeNow < Attribute3;
    end;

    if v363 then
        v363 = not v300.boulder;
    end;

    local v364;

    if v300.boostTime > 0 then
        v364 = v300.boostSpeed;
    else
        v364 = nil;
    end;

    if v363 and v364 then
        v364 = math.max(v364, KartConfig.MaxSpeed + KartConfig.StarSpeedBonus);
    end;

    local AssemblyLinearVelocity = v300.root.AssemblyLinearVelocity;
    local bumpVelocity = v300.bumpVelocity;
    local Magnitude = bumpVelocity.Magnitude;

    if Magnitude >= 0.01 then
        local v365 = bumpVelocity / Magnitude;
        local v366 = AssemblyLinearVelocity:Dot(v365);
        AssemblyLinearVelocity = AssemblyLinearVelocity - v365 * math.clamp(v366, 0, Magnitude);
    end;

    v300.bumpVelocity = v300.bumpVelocity * math.exp(-KartConfig.BumpSlideDecay * p299);

    if v302 and not v300.wrecked then
        AssemblyLinearVelocity = smashTrees(v300, AssemblyLinearVelocity, v363 or v300.boulder, v323 ~= nil, p299);
    end;

    if v302 and not (v300.wrecked or v300.boulder) then
        local Vector3_new_ret = Vector3.new(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z);
        local v367;

        if v300.driftDir == 0 then
            if Vector3_new_ret.Magnitude > 0.01 then
                v367 = Vector3_new_ret.Unit;
            else
                local yaw = v300.yaw;
                local v368 = -math.sin(yaw);
                local v369 = -math.cos(yaw);
                v367 = Vector3.new(v368, 0, v369);
            end;
        else
            local travelYaw = v300.travelYaw;
            local v370 = -math.sin(travelYaw);
            local v371 = -math.cos(travelYaw);
            v367 = Vector3.new(v370, 0, v371);
        end;

        AssemblyLinearVelocity = bump(v300, AssemblyLinearVelocity, v367, v363, p299);
    end;

    local LookVector = CFrame2.LookVector;
    local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
    local steer = v300.steer;
    local v372 = (KartConfig.SteerResponse + (KartConfig.IceSteerResponse - KartConfig.SteerResponse) * math_clamp_ret) * p299;
    local v373;

    if steer < v305 then
        v373 = math.min(steer + v372, v305);
    else
        v373 = math.max(steer - v372, v305);
    end;

    v300.steer = v373;
    local v374, v375;

    if v300.driftDir == 0 then
        local v376 = AssemblyLinearVelocity:Dot(CFrame2.LookVector);
        local v377 = AssemblyLinearVelocity:Dot(CFrame2.RightVector);
        local v378, v379;

        if v300.grounded then
            if v300.boulder then
                local v380;

                if v300.boulderBoostTime > 0 then
                    v380 = KartConfig.BoulderStartBoostSpeed;
                else
                    v380 = KartConfig.BoulderSpeed;
                end;

                if v364 then
                    v380 = math.max(v380, v364);
                end;

                local v381;

                if v380 < v376 then
                    v381 = KartConfig.CoastDeceleration;
                elseif v364 then
                    v381 = KartConfig.BoostAcceleration;
                else
                    v381 = KartConfig.BoulderAcceleration;
                end;

                local v382 = v381 * p299;

                if v376 < v380 then
                    v378 = math.min(v376 + v382, v380);
                else
                    v378 = math.max(v376 - v382, v380);
                end;
            else
                v378 = updateSpeed(v376, v304, v364, p299, v363, math_max_ret, Slipstream.pull(v300.draft));
            end;

            v379 = v377 * math.exp(-v300.grip * p299);
        else
            local v383 = KartConfig.AirDrag * p299;

            if v376 < 0 then
                v378 = math.min(v376 + v383, 0);
            else
                v378 = math.max(v376 - v383, 0);
            end;

            v379 = v377 * math.exp(-KartConfig.AirGrip * p299);
        end;

        local math_abs_ret = math.abs(v378);
        local math_clamp_ret2 = math.clamp(math_abs_ret / KartConfig.FullSteerSpeed, 0, 1);
        local v384 = 1 - KartConfig.TopSpeedSteerReduction * math.clamp(math_abs_ret / KartConfig.MaxSpeed, 0, 1);
        local v385 = math.rad(KartConfig.TurnSpeed) * v300.steer * math_clamp_ret2 * v384 * (v378 < -0.5 and -1 or 1) * (1 - (1 - KartConfig.IceTurn) * math_clamp_ret);

        if not v300.grounded then
            v385 = v385 * KartConfig.AirSteerFactor;
        end;

        v374 = v300.yaw - v385 * p299;
        v375 = CFrame2.LookVector * v378 + CFrame2.RightVector * v379;
        v300.speed = v378;
    else
        local driftDir = v300.driftDir;
        local v386 = v305 * driftDir;
        local travelYaw = v300.travelYaw;
        local v387 = -math.sin(travelYaw);
        local v388 = -math.cos(travelYaw);
        local Vector3_new_ret = Vector3.new(v387, 0, v388);
        local v389 = AssemblyLinearVelocity:Dot((Vector3_new_ret - v300.groundNormal * Vector3_new_ret:Dot(v300.groundNormal)).Unit);
        local math_min_ret = math.min(v389, v300.driftSpeed);
        local v390;

        if v300.grounded then
            v390 = updateSpeed(math_min_ret, v304, v364, p299, v363, math_max_ret, Slipstream.pull(v300.draft));
        else
            local v391 = KartConfig.AirDrag * p299;

            if math_min_ret < 0 then
                v390 = math.min(math_min_ret + v391, 0);
            else
                v390 = math.max(math_min_ret - v391, 0);
            end;
        end;

        local v392 = KartConfig.DriftTurnMin + (KartConfig.DriftTurnMax - KartConfig.DriftTurnMin) * (v386 + 1) / 2;
        local v393 = math.rad(KartConfig.DriftTurnSpeed) * v392 * driftDir;

        if v361 and v300.grounded then
            v393 = v393 * KartConfig.IceDriftTurn;
        end;

        if not (v300.grounded and v300.driftLanded) then
            v393 = v393 * KartConfig.AirSteerFactor;
        end;

        v300.travelYaw = v300.travelYaw - v393 * p299;
        local v394 = v300.driftLanded and 1 or KartConfig.DriftHopAngleShare;
        local v395 = math.rad(KartConfig.DriftAngle) * v394;
        v300.driftAngle = v300.driftAngle + (v395 - v300.driftAngle) * (1 - math.exp(-KartConfig.DriftAngleSpeed * p299));
        v374 = v300.travelYaw - driftDir * v300.driftAngle;

        if v300.grounded and v300.driftLanded then
            v300.driftCharge = v300.driftCharge + p299 * (1 + KartConfig.DriftChargeBonus * math.max(v386, 0));
        end;

        local v396 = 0;

        for i, v in KartConfig.DriftTierTimes do
            if v <= v300.driftCharge then
                v396 = i;
            end;
        end;

        v300.driftTier = v396;
        local travelYaw2 = v300.travelYaw;
        local v397 = -math.sin(travelYaw2);
        local v398 = -math.cos(travelYaw2);
        local Vector3_new_ret2 = Vector3.new(v397, 0, v398);
        v375 = (Vector3_new_ret2 - v300.groundNormal * Vector3_new_ret2:Dot(v300.groundNormal)).Unit * v390;
        v300.driftSpeed = v390;
        v300.speed = v390;
    end;

    local v399 = v375 + v300.bumpVelocity;

    if v322 and (v300.grounded and not v347) then
        stepUp(v300, v399, p299);
    end;

    v300.yaw = math_atan2_ret + math.clamp((v374 - math_atan2_ret + 3.141592653589793) % 6.283185307179586 - 3.141592653589793, -0.35, 0.35);
    local v400 = root.AssemblyMass * KartConfig.DriveForce;

    if v300.driveForceSet ~= v400 or v300.driveForceOn ~= v300.drive then
        local drive = v300.drive;
        v300.driveForceSet = v400;
        v300.driveForceOn = drive;
        v300.drive.MaxAxesForce = Vector3.new(v400, 0, v400);
    end;

    local drive = v300.drive;
    local v401 = v399:Dot(CFrame2.RightVector);
    local v402 = -v399:Dot(CFrame2.LookVector);
    drive.VectorVelocity = Vector3.new(v401, 0, v402);
    local yaw = v300.yaw;
    local v403 = -math.sin(yaw);
    local v404 = -math.cos(yaw);
    local Vector3_new_ret = Vector3.new(v403, 0, v404);
    local groundNormal = v300.groundNormal;
    local Unit = Vector3_new_ret:Cross(groundNormal).Unit;
    local Unit2 = groundNormal:Cross(Unit).Unit;
    v300.align.CFrame = CFrame.fromMatrix(Vector3.new(0, 0, 0), Unit, groundNormal, -Unit2);

    if v300.boostTime > 0 then
        v300.boostTime = math.max(v300.boostTime - p299, 0);
    end;

    if v300.boulderBoostTime > 0 then
        v300.boulderBoostTime = math.max(v300.boulderBoostTime - p299, 0);
    end;

    syncEffects(v300);
    RiderAnims.airborne = not v300.grounded;
    RiderAnims.flying = v300.rampFlight and true or false;
    RiderAnims.drift = v300.driftDir;
    local v405;

    if v300.boulder then
        v405 = 0;
    else
        local speed = v300.speed;
        local RiderLeanCruise = KartConfig.RiderLeanCruise;

        if speed <= KartConfig.MaxSpeed then
            local RiderLeanStartSpeed = KartConfig.RiderLeanStartSpeed;
            local math_clamp_ret2 = math.clamp((speed - RiderLeanStartSpeed) / (KartConfig.MaxSpeed - RiderLeanStartSpeed), 0, 1);
            v405 = RiderLeanCruise * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
        else
            local MaxSpeed = KartConfig.MaxSpeed;
            local math_clamp_ret2 = math.clamp((speed - MaxSpeed) / (KartConfig.MaxSpeed + KartConfig.BoostSpeedBonus - MaxSpeed), 0, 1);
            v405 = RiderLeanCruise + (1 - RiderLeanCruise) * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
        end;
    end;

    RiderAnims.forwardLean = v405;
    RiderAnims.steer = (not v302 or v300.boulder) and 0 or v300.steer;
    v300.lastVelocity = root.AssemblyLinearVelocity;
end;

local function updateCamera(p406) -- Line: 1512
    -- upvalues: u2 (ref), LocalPlayer (copy), KartConfig (copy), readLookStick (copy), RiderAnims (copy), u36 (ref), UserInputService (copy), Vector2_zero (ref), u1 (copy), UserGameSettings (copy), CameraCue (copy)
    local v407 = u2;

    if not (v407 and v407.root.Parent) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera:GetAttribute("Cutscene") then
        v407.speedLines:SetSpeed(0);

        return;
    end;

    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

    if v407.gapFall and not (v407.wrecked or v407.kart:GetAttribute("GapFall")) then
        workspace_CurrentCamera.CFrame = v407.gapFall.hold;

        return;
    end;

    if v407.gapFall and v407.kart:GetAttribute("GapFall") then
        local gapFall = v407.gapFall;
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("Torso") or Character:FindFirstChild("HumanoidRootPart");
        end;

        local v408;

        if Character then
            v408 = Character.Position;
        else
            v408 = v407.root.Position;
        end;

        gapFall.lookAt = gapFall.lookAt:Lerp(v408, 1 - math.exp(-10 * p406));
        workspace_CurrentCamera.CFrame = CFrame.lookAt(gapFall.cameraPosition, gapFall.lookAt);
        workspace_CurrentCamera.FieldOfView = workspace_CurrentCamera.FieldOfView + (KartConfig.GapFallFov - workspace_CurrentCamera.FieldOfView) * (1 - math.exp(-1.5 * p406));
        v407.speedLines:SetSpeed(0);

        return;
    end;

    local root = v407.root;
    local LookVector = root.CFrame.LookVector;
    local v409 = nil;

    if v407.driftDir == 0 then
        if math.abs(LookVector.X) + math.abs(LookVector.Z) > 0.05 then
            v409 = math.atan2(-LookVector.X, -LookVector.Z);
        end;
    else
        v409 = v407.travelYaw - v407.driftDir * v407.driftAngle * KartConfig.CameraDriftFollow;
    end;

    if v409 then
        v407.cameraYaw = v407.cameraYaw + ((v409 - v407.cameraYaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (1 - math.exp(-KartConfig.CameraTurnSpeed * p406));
    end;

    local math_clamp_ret = math.clamp(root.AssemblyLinearVelocity.Magnitude / KartConfig.MaxSpeed, 0, 1.4);
    local v410;

    if v407.hopTimer > 0 then
        v410 = v407.hopBaseY;
    else
        v410 = root.Position.Y;
    end;

    v407.boulderBlend = v407.boulderBlend + ((v407.boulder and 1 or 0) - v407.boulderBlend) * (1 - math.exp(-4 * p406));
    v407.wreckBlend = v407.wreckBlend + ((v407.wrecked and 1 or 0) - v407.wreckBlend) * (1 - math.exp(-6 * p406));
    local Position = root.Position;

    if v407.wreckBlend > 0.001 then
        local Character = LocalPlayer.Character;
        local v411;

        if Character then
            v411 = Character:FindFirstChild("Torso") or Character:FindFirstChild("HumanoidRootPart");
        else
            v411 = Character;
        end;

        if v411 then
            if v407.wrecked and Character:GetAttribute("IceFrozen") then
                v407.iceCameraFloor = root.Position.Y - 3;
            end;

            local Position2 = v411.Position;

            if v407.iceCameraFloor and Position2.Y < v407.iceCameraFloor then
                Position2 = Vector3.new(Position2.X, v407.iceCameraFloor, Position2.Z);
            end;

            Position = root.Position:Lerp(Position2, v407.wreckBlend);

            if v407.hopTimer <= 0 then
                v410 = Position.Y;
            end;
        end;
    else
        v407.iceCameraFloor = nil;
    end;

    v407.cameraY = v407.cameraY + (v410 - v407.cameraY) * (1 - math.exp(-KartConfig.CameraHeightFollow * p406));
    local v412, v413 = readLookStick();
    local potionLook = RiderAnims.potionLook;

    if v407.potionLooked and not potionLook then
        v407.lookIdle = KartConfig.CameraLookReturnDelay;
    end;

    v407.potionLooked = potionLook;

    if u36 or potionLook then
        if not potionLook then
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;
        end;

        local v414;

        if potionLook then
            v414 = RiderAnims.potionDrag;
        else
            v414 = Vector2_zero;
        end;

        local v415 = v414 * u1;
        Vector2_zero = Vector2.zero;
        RiderAnims.potionDrag = Vector2.zero;
        v407.lookYaw = (v407.lookYaw - v415.X - 0 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
        local lookPitch = v407.lookPitch;
        v407.lookPitch = v407.lookPitch + v415.Y * UserGameSettings:GetCameraYInvertValue();

        if potionLook then
            local v416 = math.rad(KartConfig.PotionLook.Up) - math.atan2(KartConfig.CameraHeight, KartConfig.CameraDistance + KartConfig.CameraSpeedDistance * math_clamp_ret);
            local lookPitch2 = v407.lookPitch;
            local math_min_ret = math.min(v416, lookPitch);
            v407.lookPitch = math.max(lookPitch2, math_min_ret);
        end;

        v407.lookIdle = 0;
    elseif v412 == 0 and v413 == 0 then
        v407.lookIdle = v407.lookIdle + p406;

        if v407.lookIdle > KartConfig.CameraLookReturnDelay then
            local v417 = 1 - math.exp(-KartConfig.CameraLookReturnSpeed * p406);
            v407.lookYaw = v407.lookYaw + ((0 - v407.lookYaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v417;
            v407.lookPitch = v407.lookPitch - v407.lookPitch * v417;
        end;
    else
        local v418 = KartConfig.CameraLookStickSpeed * p406;
        v407.lookYaw = (v407.lookYaw - v412 * v418 - 0 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
        v407.lookPitch = v407.lookPitch - v413 * v418 * UserGameSettings:GetCameraYInvertValue();
        v407.lookIdle = 0;
    end;

    v407.cueEase = v407.cueEase + (((u36 or (potionLook or (v412 ~= 0 and true or v413 ~= 0))) and 0 or 1) - v407.cueEase) * (1 - math.exp(-6 * p406));
    local cueEase = v407.cueEase;
    local v419 = (math.abs(v407.lookYaw) + math.abs(v407.lookPitch)) / 0.6;
    local v420 = cueEase * (1 - math.min(v419, 1));
    local v421 = CameraCue.share * v420;
    local v422 = CameraCue.ride * v420;
    local v423 = v407.cameraYaw + v407.lookYaw;

    if v421 > 0 then
        local v424 = (CameraCue.at - Position) * Vector3.new(1, 0, 1);
        v423 = v423 + ((math.atan2(-v424.X, -v424.Z) - v423 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * v421 * CameraCue.turn;
    end;

    local math_sin_ret = math.sin(v423);
    local math_cos_ret = math.cos(v423);
    local Vector3_new_ret = Vector3.new(math_sin_ret, 0, math_cos_ret);
    local Vector3_new_ret2 = Vector3.new(Position.X, v407.cameraY + (KartConfig.CameraFocusHeight + KartConfig.CameraBoulderHeight * v407.boulderBlend), Position.Z);
    local v425 = KartConfig.CameraDistance + KartConfig.CameraSpeedDistance * math_clamp_ret + KartConfig.CameraBoulderDistance * v407.boulderBlend;
    local math_atan2_ret = math.atan2(KartConfig.CameraHeight, v425);
    local lookPitch = v407.lookPitch;
    local v426 = math.rad(KartConfig.CameraLookMinPitch) - math_atan2_ret;
    local v427 = math.rad(KartConfig.CameraLookMaxPitch) - math_atan2_ret;
    v407.lookPitch = math.clamp(lookPitch, v426, v427);
    local v428 = math_atan2_ret + v407.lookPitch;
    RiderAnims.lookPitch = math.deg(v428);
    local math_sqrt_ret = math.sqrt(v425 * v425 + KartConfig.CameraHeight * KartConfig.CameraHeight);
    local v429 = Vector3_new_ret2 + Vector3_new_ret * (math_sqrt_ret * math.cos(v428));
    local v430 = math_sqrt_ret * math.sin(v428);
    local v431 = v429 + Vector3.new(0, v430, 0);
    workspace_CurrentCamera.CFrame = CFrame.lookAt(v431, Vector3_new_ret2 - Vector3_new_ret * KartConfig.CameraLookAhead);

    if v421 > 0 then
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:Lerp(CFrame.lookAt(v431, CameraCue.at), v421 * CameraCue.tilt);
    end;

    if v422 > 0 then
        local v432 = CFrame.lookAlong(Vector3_new_ret2, CameraCue.way) * CameraCue.place;
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:Lerp(CFrame.lookAlong(v432, (Vector3_new_ret2 - v432).Unit:Lerp((CameraCue.sight - v432).Unit, CameraCue.lead)), v422);
    end;

    local kart = v407.kart;
    local Attribute = kart:GetAttribute("StarStart");
    local Attribute2 = kart:GetAttribute("StarEnd");
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v433;

    if Attribute == nil or (Attribute2 == nil or Attribute > ServerTimeNow) then
        v433 = false;
    else
        v433 = ServerTimeNow < Attribute2;
    end;

    if v433 and not v407.wasStar then
        v407.fovKick = KartConfig.StarFovKick;
    end;

    v407.wasStar = v433;
    v407.fovKick = v407.fovKick * math.exp(-4 * p406 / KartConfig.StarFovKickTime);
    local v434 = 0;

    if v407.breakFovTime then
        v407.breakFovTime = v407.breakFovTime + p406;
        local breakFovTime = v407.breakFovTime;
        local BoulderBreakFovOutTime = KartConfig.BoulderBreakFovOutTime;
        local BoulderBreakFovReturnTime = KartConfig.BoulderBreakFovReturnTime;

        if breakFovTime < BoulderBreakFovOutTime then
            v434 = KartConfig.BoulderBreakFov * (1 - (1 - breakFovTime / BoulderBreakFovOutTime) ^ 2);
        elseif breakFovTime < BoulderBreakFovOutTime + BoulderBreakFovReturnTime then
            v434 = KartConfig.BoulderBreakFov * (math.cos((breakFovTime - BoulderBreakFovOutTime) / BoulderBreakFovReturnTime * 3.141592653589793) + 1) / 2;
        else
            v407.breakFovTime = false;
        end;
    end;

    local v435 = v407.boostTime > 0;
    local v436;

    if v435 then
        v436 = KartConfig.BoostFovIn;
    else
        v436 = KartConfig.BoostFovOut;
    end;

    v407.boostFovBlend = v407.boostFovBlend + ((v435 and 1 or 0) - v407.boostFovBlend) * (1 - math.exp(-v436 * p406));
    local BoostFov = KartConfig.BoostFov;
    local math_clamp_ret2 = math.clamp((v407.boostFovBlend - 0) / 1, 0, 1);
    local v437 = KartConfig.CameraFOV + KartConfig.CameraSpeedFOV * math_clamp_ret + (not v433 and 0 or KartConfig.StarFov);
    v407.baseFov = v407.baseFov + (v437 - v407.baseFov) * (1 - math.exp(-(v437 >= v407.baseFov and 4 or KartConfig.CameraFovEaseOut) * p406));
    local v438 = math.min(v407.baseFov + BoostFov * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2)) + v407.fovKick + v434, 120) - CameraCue.zoom * v421;
    workspace_CurrentCamera.FieldOfView = v438 + (CameraCue.fov - v438) * v422;
    local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
    local v439 = (Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude - KartConfig.SpeedLinesStartSpeed) / (KartConfig.SpeedLinesFullSpeed - KartConfig.SpeedLinesStartSpeed);
    local math_clamp_ret3 = math.clamp(v439, 0, 1);
    v407.speedLines:SetSpeed(math_clamp_ret3 * KartConfig.SpeedLinesStrength * 140);
    local emitter = v407.speedLines.emitter;

    if not v433 then
        if v407.rainbowLines then
            emitter.Color = ColorSequence.new(Color3.new(1, 1, 1));
            v407.rainbowLines = false;
        end;

        return;
    end;

    emitter.Color = ColorSequence.new(Color3.fromHSV(os.clock() * KartConfig.StarHueSpeed % 1, 0.6, 1));
    v407.rainbowLines = true;
end;

local function createSpeedLines() -- Line: 1707
    -- upvalues: SpeedLines (copy), KartConfig (copy)
    local v440 = SpeedLines.new();
    local v441 = {};

    for _, v in v440.emitter.Transparency.Keypoints do
        table.insert(v441, NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * KartConfig.SpeedLinesOpacity, v.Envelope));
    end;

    v440.emitter.Transparency = NumberSequence.new(v441);

    return v440;
end;

local function setJumpEnabled(p442) -- Line: 1719
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character:SetStateEnabled(Enum.HumanoidStateType.Jumping, p442);
    end;
end;

local function kickUp(p443, p444, p445) -- Line: 1727
    local root = p443.root;
    local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
    local Vector3_new_ret = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);

    if p445 then
        local LookVector = root.CFrame.LookVector;
        local Unit = Vector3.new(LookVector.X, 0, LookVector.Z).Unit;
        local v446 = Vector3_new_ret:Dot(Unit);

        if v446 < p445 then
            Vector3_new_ret = Vector3_new_ret + Unit * (p445 - v446);
        end;
    end;

    local v447 = math.max(AssemblyLinearVelocity.Y, 0) + p444;
    root.AssemblyLinearVelocity = Vector3_new_ret + Vector3.new(0, v447, 0);
    p443.hopTimer = 2 * p444 / workspace.Gravity;
    p443.hopBaseY = root.Position.Y;
    p443.kickLanding = true;
end;

local function setBoulder(p448, p449) -- Line: 1745
    -- upvalues: ScreenFlash (copy), KartConfig (copy), kickUp (copy), landingParams (copy), Course (copy), RiderAnims (copy), CameraShake (copy)
    if p448.boulder == p449 then
        return;
    end;

    p448.boulder = p449;

    if p448.rampFlight then
        p448.rampFlight = false;
        p448.rampLift.Force = Vector3.new(0, 0, 0);
    end;

    p448.rampTarget = nil;

    if p448.airSound then
        p448.airSound.stop(0.15);
        p448.airSound = nil;
    end;

    p448.airTime = 0;
    ScreenFlash.flash(KartConfig.BoulderFlash);

    if p449 then
        ScreenFlash.startPulse(KartConfig.BoulderPulse);
    else
        ScreenFlash.stopPulse(KartConfig.BoulderPulse.FadeOut);
    end;

    if p449 then
        kickUp(p448, KartConfig.BoulderStartKick, KartConfig.BoulderStartBoostSpeed);
        p448.boulderBoostTime = KartConfig.BoulderStartBoostTime;
    elseif p448.ledgeTime > 0 then
        p448.boulderBoostTime = 0;
    elseif p448.grounded or p448.root.Position.Y >= p448.airFromY - KartConfig.GapFallDrop then
        p448.boulderBoostTime = 0;
        RiderAnims.breakFree();
        p448.breakFovTime = 0;
        kickUp(p448, KartConfig.BoulderEndKick, KartConfig.BoulderExitBoostSpeed);
        p448.boostSpeed = KartConfig.BoulderExitBoostSpeed;
        p448.boostTime = KartConfig.BoulderExitBoostTime + p448.hopTimer;
        p448.boostTier = 0;
        p448.landingBoostTier = 3;
    else
        local v450 = workspace:Raycast(p448.root.Position, Vector3.new(0, -600, 0), (landingParams(p448)));
        local v451;

        if v450 == nil or v450.Instance.Name == "Void" then
            v451 = true;
        else
            local v452 = Course.under(v450.Position);

            if v452 == nil then
                v451 = false;
            else
                v451 = KartConfig.GapFallUnder <= v452;
            end;
        end;

        if v451 then
            p448.boulderBoostTime = 0;
        else
            p448.boulderBoostTime = 0;
            RiderAnims.breakFree();
            p448.breakFovTime = 0;
            kickUp(p448, KartConfig.BoulderEndKick, KartConfig.BoulderExitBoostSpeed);
            p448.boostSpeed = KartConfig.BoulderExitBoostSpeed;
            p448.boostTime = KartConfig.BoulderExitBoostTime + p448.hopTimer;
            p448.boostTier = 0;
            p448.landingBoostTier = 3;
        end;
    end;

    if not p449 then
        CameraShake.add(KartConfig.BoulderEndShake);

        if p448.boulderRumble then
            CameraShake.stop(p448.boulderRumble, KartConfig.BoulderRumbleShake.FadeOut);
            p448.boulderRumble = nil;
        end;

        return;
    end;

    if p448.driftDir ~= 0 then
        local root = p448.root;
        local LookVector = root.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local AssemblyLinearVelocity = root.AssemblyLinearVelocity;

        if Vector3_new_ret.Magnitude > 0.1 then
            local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
            local math_min_ret = math.min(Magnitude, p448.driftSpeed);
            root.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
        end;

        p448.yaw = math.atan2(-LookVector.X, -LookVector.Z);
        p448.driftDir = 0;
        p448.driftCharge = 0;
        p448.driftTier = 0;
        p448.driftAngle = 0;
        p448.driftLanded = false;
    end;

    p448.boostTime = 0;
    CameraShake.add(KartConfig.BoulderStartShake);
    local table_clone_ret = table.clone(KartConfig.BoulderRumbleShake);
    table_clone_ret.Sustain = (1 / 0);
    p448.boulderRumble = CameraShake.add(table_clone_ret);
end;

local function setWrecked(p453, p454) -- Line: 1794
    -- upvalues: placeKart (copy)
    if p453.wrecked == p454 then
        return;
    end;

    p453.wrecked = p454;

    if p454 then
        p453.iceCameraFloor = nil;
    end;

    p453.airFromY = p453.root.Position.Y;

    if not (p454 or p453.gapFall) then
        p453.gapRetryAt = os.clock() + 0.35;
        p453.lastVelocity = nil;
    end;

    if p454 then
        if not p453.gapFall then
            if p453.airSound then
                p453.airSound.stop(0.15);
                p453.airSound = nil;
            end;

            p453.airTime = 0;
        end;

        if p453.rampFlight then
            p453.rampFlight = false;
            p453.rampLift.Force = Vector3.new(0, 0, 0);
        end;

        p453.rampTarget = nil;

        if p453.driftDir ~= 0 then
            local root = p453.root;
            local LookVector = root.CFrame.LookVector;
            local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
            local AssemblyLinearVelocity = root.AssemblyLinearVelocity;

            if Vector3_new_ret.Magnitude > 0.1 then
                local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
                local math_min_ret = math.min(Magnitude, p453.driftSpeed);
                root.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
            end;

            p453.yaw = math.atan2(-LookVector.X, -LookVector.Z);
            p453.driftDir = 0;
            p453.driftCharge = 0;
            p453.driftTier = 0;
            p453.driftAngle = 0;
            p453.driftLanded = false;
        end;

        p453.boostTime = 0;
        p453.landingBoostTier = nil;
        p453.kickLanding = false;
        p453.hopTimer = 0;
    end;

    p453.bumpVelocity = Vector3.new(0, 0, 0);

    if not p454 and p453.pendingSpot then
        local pendingSpot = p453.pendingSpot;
        p453.pendingSpot = nil;
        placeKart(p453, pendingSpot);
    end;
end;

local function stopSession() -- Line: 1829
    -- upvalues: u2 (ref), RiderAnims (copy), CameraShake (copy), ScreenFlash (copy), RunService (copy), Controls (copy), UserInputService (copy), u221 (ref), fadeScreen (copy), u226 (ref), Letterbox (copy), RaceHud (copy), KartConfig (copy), LocalPlayer (copy)
    local v455 = u2;

    if not v455 then
        return;
    end;

    u2 = nil;
    RiderAnims.airborne = false;
    RiderAnims.flying = false;
    RiderAnims.drift = 0;
    RiderAnims.forwardLean = 0;
    RiderAnims.steer = 0;
    RiderAnims.rev = 0;
    RiderAnims.revRock = 0;

    if v455.revShake then
        CameraShake.stop(v455.revShake, 0.2);
        v455.revShake = nil;
    end;

    if v455.boulderRumble then
        CameraShake.stop(v455.boulderRumble, 0.2);
    end;

    if v455.airSound then
        v455.airSound.stop(0.2);
        v455.airSound = nil;
    end;

    v455.airTime = 0;
    ScreenFlash.stopPulse(0.2);

    for _, v in v455.connections do
        v:Disconnect();
    end;

    RunService:UnbindFromRenderStep("KartCamera");
    Controls.setDriving(false);

    if UserInputService.MouseBehavior == Enum.MouseBehavior.LockCurrentPosition then
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
    end;

    if v455.speedLines then
        v455.speedLines:Destroy();
    end;

    if v455.rampLift then
        v455.rampLift:Destroy();
    end;

    if u221 then
        fadeScreen(1, 0.3, Enum.EasingDirection.Out);
    end;

    if u226 ~= false then
        u226 = false;
        Letterbox.slide(false, 0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, "Fall");
        RaceHud.comeBack(0.3, "Fall");
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
    workspace_CurrentCamera.FieldOfView = KartConfig.CameraFOV;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character:SetStateEnabled(Enum.HumanoidStateType.Jumping, true);
    end;
end;

local function startSession(u456) -- Line: 1871
    -- upvalues: stopSession (copy), LocalPlayer (copy), KartConfig (copy), createSpeedLines (copy), u2 (ref), RunService (copy), stepDriving (copy), setBoulder (copy), CollectionService (copy), placeKart (copy), setWrecked (copy), updateCamera (copy)
    stopSession();
    local Root = u456:WaitForChild("Root");
    local LookVector = Root.CFrame.LookVector;
    local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { u456, LocalPlayer.Character };
    RaycastParams_new_ret.CollisionGroup = "Karts";
    local RaycastParams_new_ret2 = RaycastParams.new();
    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret2.FilterDescendantsInstances = { u456, LocalPlayer.Character };
    RaycastParams_new_ret2.CollisionGroup = "Karts";
    RaycastParams_new_ret2.RespectCanCollide = true;
    local u457 = {
        kart = u456,
        root = Root,
        seat = u456:WaitForChild("Seat"),
        drive = Root:WaitForChild("DriveVelocity"),
        align = Root:WaitForChild("UprightAlign"),
        rayParams = RaycastParams_new_ret,
        yaw = math_atan2_ret,
        cameraYaw = math_atan2_ret,
        steer = 0,
        speed = 0,
        grounded = false,
        groundNormal = Vector3.new(0, 1, 0),
        driftWasHeld = false,
        hopTimer = 0,
        hopBaseY = Root.Position.Y,
        cameraY = Root.Position.Y,
        driftDir = 0,
        driftLanded = false,
        driftCharge = 0,
        driftTier = 0,
        driftAngle = 0,
        travelYaw = math_atan2_ret,
        driftSpeed = 0,
        boostTime = 0,
        boostTier = 0,
        boostSpeed = 0,
        snow = 0,
        ink = 0,
        grip = KartConfig.Grip,
        draft = 0,
        draftTucked = false,
        draftLookedAt = 0,
        draftSeen = {},
        effects = {
            driftDir = 0,
            driftTier = 0,
            boostTier = 0
        },
        boulder = false,
        boulderBlend = 0,
        boulderRumble = nil,
        kickLanding = false,
        landingBoostTier = nil,
        boulderExitBoost = false,
        boulderBoostTime = 0,
        wasStar = false,
        fovKick = 0,
        breakFovTime = false,
        baseFov = workspace.CurrentCamera.FieldOfView,
        boostFovBlend = 0,
        rainbowLines = false,
        cueEase = 1,
        lookYaw = 0,
        lookPitch = 0,
        lookIdle = 0,
        potionLooked = false,
        wrecked = false,
        pendingSpot = nil,
        wreckBlend = 0,
        bumpVelocity = Vector3.new(0, 0, 0),
        wallParams = RaycastParams_new_ret2,
        wallBumpedAt = (-1 / 0),
        bumpedAt = setmetatable({}, {
            __mode = "k"
        }),
        ramp = nil,
        rampModel = nil,
        rampAgo = 0,
        rampNormal = Vector3.new(0, 1, 0),
        rampFlight = false,
        rampTarget = nil,
        rampLaunchY = 0,
        rampLift = nil,
        rampTier = KartConfig.RampBoostTier,
        pad = nil,
        cookieStart = nil,
        cookiePush = 0,
        airTime = 0,
        airSound = nil,
        finishLeg = nil,
        airHigh = false,
        airFromY = Root.Position.Y,
        lastGround = nil,
        gapFall = nil,
        gapParams = nil,
        underAt = 0,
        ledgeTime = 0,
        gapRetryAt = 0,
        lastVelocity = nil,
        reportedAt = setmetatable({}, {
            __mode = "k"
        }),
        held = false,
        revving = false,
        rev = 0,
        connections = {},
        speedLines = createSpeedLines()
    };
    local VectorForce = Instance.new("VectorForce");
    VectorForce.Name = "RampLift";
    VectorForce.Attachment0 = u457.drive.Attachment0;
    VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World;
    VectorForce.ApplyAtCenterOfMass = true;
    VectorForce.Force = Vector3.new(0, 0, 0);
    VectorForce.Parent = Root;
    u457.rampLift = VectorForce;
    u2 = u457;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        Character:SetStateEnabled(Enum.HumanoidStateType.Jumping, false);
    end;

    table.insert(u457.connections, RunService.PreSimulation:Connect(stepDriving));
    local connections = u457.connections;
    local AttributeChangedSignal = u456:GetAttributeChangedSignal("Boulder");
    table.insert(connections, AttributeChangedSignal:Connect(function() -- Line: 1993
        -- upvalues: setBoulder (ref), u457 (copy), u456 (copy)
        setBoulder(u457, u456:GetAttribute("Boulder") == true);
    end));
    local connections2 = u457.connections;
    local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal("SledWrecked");
    table.insert(connections2, InstanceAddedSignal:Connect(function(p458) -- Line: 1996
        -- upvalues: u456 (copy), u457 (copy)
        if p458 == u456 then
            local v459 = u457;

            if v459.wrecked == true then
                return;
            end;

            v459.wrecked = true;
            v459.iceCameraFloor = nil;
            v459.airFromY = v459.root.Position.Y;

            if not v459.gapFall then
                if v459.airSound then
                    v459.airSound.stop(0.15);
                    v459.airSound = nil;
                end;

                v459.airTime = 0;
            end;

            if v459.rampFlight then
                v459.rampFlight = false;
                v459.rampLift.Force = Vector3.new(0, 0, 0);
            end;

            v459.rampTarget = nil;

            if v459.driftDir ~= 0 then
                local root = v459.root;
                local LookVector2 = root.CFrame.LookVector;
                local Vector3_new_ret = Vector3.new(LookVector2.X, 0, LookVector2.Z);
                local AssemblyLinearVelocity = root.AssemblyLinearVelocity;

                if Vector3_new_ret.Magnitude > 0.1 then
                    local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
                    local math_min_ret = math.min(Magnitude, v459.driftSpeed);
                    root.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
                end;

                v459.yaw = math.atan2(-LookVector2.X, -LookVector2.Z);
                v459.driftDir = 0;
                v459.driftCharge = 0;
                v459.driftTier = 0;
                v459.driftAngle = 0;
                v459.driftLanded = false;
            end;

            v459.boostTime = 0;
            v459.landingBoostTier = nil;
            v459.kickLanding = false;
            v459.hopTimer = 0;
            v459.bumpVelocity = Vector3.new(0, 0, 0);
        end;
    end));
    local connections3 = u457.connections;
    local InstanceRemovedSignal = CollectionService:GetInstanceRemovedSignal("SledWrecked");
    table.insert(connections3, InstanceRemovedSignal:Connect(function(p460) -- Line: 2001
        -- upvalues: u456 (copy), u457 (copy), placeKart (ref)
        if p460 == u456 then
            local v461 = u457;

            if v461.wrecked == false then
                return;
            end;

            v461.wrecked = false;
            v461.airFromY = v461.root.Position.Y;

            if not v461.gapFall then
                v461.gapRetryAt = os.clock() + 0.35;
                v461.lastVelocity = nil;
            end;

            v461.bumpVelocity = Vector3.new(0, 0, 0);

            if v461.pendingSpot then
                local pendingSpot = v461.pendingSpot;
                v461.pendingSpot = nil;
                placeKart(v461, pendingSpot);
            end;
        end;
    end));
    setWrecked(u457, CollectionService:HasTag(u456, "SledWrecked"));
    RunService:BindToRenderStep("KartCamera", Enum.RenderPriority.Camera.Value + 1, updateCamera);
end;

local function isMyKart(p462) -- Line: 2010
    -- upvalues: LocalPlayer (copy)
    local v463 = p462:IsA("Model") and p462:GetAttribute("OwnerUserId") == LocalPlayer.UserId;

    return v463;
end;

KartShiftEvent.OnClientEvent:Connect(function(p464, p465, p466) -- Line: 2014
    -- upvalues: u2 (ref), Course (copy), KartConfig (copy)
    local v467 = u2;

    if not (v467 and (v467.kart == p464 and typeof(p465) == "Vector3")) then
        return;
    end;

    local root = v467.root;
    local v468 = p465.Y - root.Position.Y;
    v467.ramp = nil;
    v467.ledgeTime = 0;
    v467.lastVelocity = nil;

    if v467.rampFlight then
        v467.rampFlight = false;
        v467.rampLift.Force = Vector3.new(0, 0, 0);
    end;

    v467.rampTarget = nil;
    p464:PivotTo(p464:GetPivot() + (p465 - root.Position));
    v467.cameraY = v467.cameraY + v468;
    v467.hopBaseY = v467.hopBaseY + v468;
    v467.airFromY = p465.Y;
    local v469 = (typeof(p466) ~= "table" or typeof(p466.look) ~= "Vector3") and Vector3.new(0, 0, 0) or p466.look * Vector3.new(1, 0, 1);

    if v469.Magnitude < 0.1 or (typeof(p466.velocity) ~= "Vector3" or (v467.gapFall or v467.wrecked)) then
        return;
    end;

    if v467.driftDir ~= 0 then
        local root2 = v467.root;
        local LookVector = root2.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
        local AssemblyLinearVelocity = root2.AssemblyLinearVelocity;

        if Vector3_new_ret.Magnitude > 0.1 then
            local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude;
            local math_min_ret = math.min(Magnitude, v467.driftSpeed);
            root2.AssemblyLinearVelocity = Vector3_new_ret.Unit * math_min_ret + Vector3.new(0, AssemblyLinearVelocity.Y, 0);
        end;

        v467.yaw = math.atan2(-LookVector.X, -LookVector.Z);
        v467.driftDir = 0;
        v467.driftCharge = 0;
        v467.driftTier = 0;
        v467.driftAngle = 0;
        v467.driftLanded = false;
    end;

    local LookVector = root.CFrame.LookVector;
    local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
    local v470 = (math.atan2(-v469.X, -v469.Z) - math_atan2_ret + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
    p464:PivotTo(CFrame.lookAlong(p465, v469) * root.CFrame:ToObjectSpace(p464:GetPivot()));
    root.AssemblyLinearVelocity = p466.velocity;
    root.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    v467.align.CFrame = CFrame.lookAlong(Vector3.new(0, 0, 0), v469);
    v467.yaw = v467.yaw + v470;
    v467.travelYaw = v467.travelYaw + v470;
    v467.cameraYaw = v467.cameraYaw + v470;
    v467.bumpVelocity = Vector3.new(0, 0, 0);
    v467.hopTimer = 0;
    v467.airHigh = true;
    local Y = p465.Y;
    local v471 = Course.under(p465) or 0;
    v467.airFromY = Y + math.min(v471, 0);
    v467.rampLaunchY = v467.airFromY;
    v467.rampFlight = 0;
    v467.rampLift.Force = Vector3.new(0, v467.root.AssemblyMass * workspace.Gravity * (1 - KartConfig.RampAirGravity), 0);
end);

local function tellMe(p472) -- Line: 2054
    -- upvalues: TextChatService (copy)
    local TextChannels = TextChatService:FindFirstChild("TextChannels");

    if TextChannels then
        TextChannels = TextChannels:FindFirstChild("RBXGeneral");
    end;

    if TextChannels then
        TextChannels:DisplaySystemMessage(p472);
    end;
end;

KartTeleportEvent.OnClientEvent:Connect(function(p473, p474) -- Line: 2062
    -- upvalues: TextChatService (copy), u2 (ref), endGapFall (copy), placeKart (copy)
    if p473 == nil and typeof(p474) == "string" then
        local TextChannels = TextChatService:FindFirstChild("TextChannels");

        if TextChannels then
            TextChannels = TextChannels:FindFirstChild("RBXGeneral");
        end;

        if TextChannels then
            TextChannels:DisplaySystemMessage(p474);
        end;

        return;
    end;

    local v475 = u2;

    if not (v475 and (v475.kart == p473 and typeof(p474) == "CFrame")) then
        return;
    end;

    if v475.gapFall then
        endGapFall(v475, p474);

        return;
    end;

    if v475.wrecked then
        v475.pendingSpot = p474;

        return;
    end;

    placeKart(v475, p474);
end);
GapFallEvent.OnClientEvent:Connect(function(p476, p477, p478) -- Line: 2080
    -- upvalues: u2 (ref), endGapFall (copy), fadeScreen (copy), KartConfig (copy), u226 (ref), Letterbox (copy), RaceHud (copy)
    local v479 = u2;

    if not v479 or v479.kart ~= p477 then
        return;
    end;

    if p476 == "respawn" and typeof(p478) == "CFrame" then
        endGapFall(v479, p478);

        return;
    end;

    if p476 == "cancel" then
        v479.gapRetryAt = os.clock() + 1;

        if v479.gapFall then
            v479.gapFall = nil;
            v479.drive.Enabled = true;
            v479.align.Enabled = true;
            v479.wreckBlend = 0;
            task.delay(0, function() -- Line: 951
                -- upvalues: u2 (ref), fadeScreen (ref), KartConfig (ref), u226 (ref), Letterbox (ref), RaceHud (ref)
                if not (u2 and u2.gapFall) then
                    fadeScreen(1, KartConfig.GapFallFadeIn, Enum.EasingDirection.Out);

                    if u226 == false then
                        return;
                    end;

                    u226 = false;
                    Letterbox.slide(false, KartConfig.QuakeBars.Out, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut, "Fall");
                    RaceHud.comeBack(KartConfig.QuakeHud.In, "Fall");
                end;
            end);
        end;
    end;
end);
Karts.ChildAdded:Connect(function(p480) -- Line: 2095
    -- upvalues: LocalPlayer (copy), startSession (copy)
    local v481 = p480:IsA("Model") and p480:GetAttribute("OwnerUserId") == LocalPlayer.UserId;

    if v481 then
        startSession(p480);
    end;
end);
Karts.ChildRemoved:Connect(function(p482) -- Line: 2101
    -- upvalues: u2 (ref), stopSession (copy)
    if u2 and u2.kart == p482 then
        stopSession();
    end;
end);

for _, child in Karts:GetChildren() do
    local v483 = child:IsA("Model") and child:GetAttribute("OwnerUserId") == LocalPlayer.UserId;

    if v483 then
        startSession(child);
    end;
end;

LocalPlayer.CharacterAdded:Connect(function(p484) -- Line: 2113
    -- upvalues: LocalPlayer (copy), RunService (copy)
    if not LocalPlayer:GetAttribute("InRace") then
        return;
    end;

    local Humanoid = p484:WaitForChild("Humanoid", 10);
    local HumanoidRootPart = p484:WaitForChild("HumanoidRootPart", 10);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    while Humanoid and (HumanoidRootPart and LocalPlayer.Character == p484) do
        if workspace_CurrentCamera.CameraType == Enum.CameraType.Custom then
            if workspace_CurrentCamera.CameraSubject ~= Humanoid then
                workspace_CurrentCamera.CameraSubject = Humanoid;
                workspace_CurrentCamera.CFrame = CFrame.lookAt(HumanoidRootPart.Position - HumanoidRootPart.CFrame.LookVector * 12 + Vector3.new(0, 5, 0), HumanoidRootPart.Position + Vector3.new(0, 1.5, 0));
            end;

            return;
        end;

        RunService.Heartbeat:Wait();
    end;
end);