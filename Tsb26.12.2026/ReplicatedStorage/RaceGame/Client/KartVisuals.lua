-- LocalScript: KartVisuals
-- Path: ReplicatedStorage/RaceGame/Client/KartVisuals

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local CollectionService = game:GetService("CollectionService");
local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartEffects = require(KartShared:WaitForChild("KartEffects"));
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local VfxPlayer = require(KartShared:WaitForChild("VfxPlayer"));
local RiderAnims = require(KartShared:WaitForChild("RiderAnims"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local Surfaces = require(KartShared:WaitForChild("Surfaces"));
local SnowBurstEvent = KartShared:WaitForChild("SnowBurstEvent");
local SnowAssets = RaceGame:WaitForChild("SnowAssets");
local SnowBoulderParts = SnowAssets:WaitForChild("SnowBoulderParts");
local ChunkTrail = SnowAssets:WaitForChild("ChunkTrail");
task.spawn(function() -- Line: 23
    -- upvalues: ChunkTrail (copy)
    local v1 = { ChunkTrail };
    game:GetService("ContentProvider"):PreloadAsync(v1);
end);
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local u2 = {
    Plain = "SledLoop",
    [Surfaces.Ice] = "SledIceLoop",
    [Surfaces.DeepSnow] = "SledDeepSnowLoop"
};
local Falling = RaceGame:WaitForChild("RiderAnimations"):WaitForChild("Falling");
local string_match_ret = string.match(Falling.AnimationId, "%d+");
local v3 = Falling:GetAttribute("SledPivot") or Vector3.new(0, 0, 0);
local u4 = CFrame.new(v3) * (Falling:GetAttribute("SledPose") or CFrame.identity) * CFrame.new(-v3);
local u5 = {};
local Parent = Falling.Parent;
local v6 = {};

local function addActions(p7) -- Line: 55
    -- upvalues: u5 (copy)
    for _, v in p7 do
        local v8 = v:IsA("Animation") and string.match(v.AnimationId, "%d+");

        if v8 then
            u5[v8] = true;
        end;
    end;
end;

for _, v in { "ThrowBegin", "ThrowHold", "ThrowRelease", "Crush", "BreakFree" } do
    table.insert(v6, Parent:FindFirstChild(v));
end;

addActions(v6);
task.spawn(function() -- Line: 70
    -- upvalues: RaceGame (copy), addActions (copy)
    local ItemTools = RaceGame:WaitForChild("ItemTools", 30);

    if ItemTools then
        addActions(ItemTools:GetDescendants());
    end;
end);

local function angleDelta(p9, p10) -- Line: 78
    return (p10 - p9 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

local u11 = math.rad(KartConfig.TurnSpeed) * KartConfig.MaxSpeed;

local function flashHighlight(p12, p13) -- Line: 100
    -- upvalues: KartConfig (copy), TweenService (copy), Debris (copy)
    local v14 = p13 or KartConfig.BoulderHighlightTime;
    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p12;
    Highlight.FillColor = Color3.new(1, 1, 1);
    Highlight.OutlineColor = Color3.new(1, 1, 1);
    Highlight.FillTransparency = 0;
    Highlight.OutlineTransparency = 0;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Parent = p12;
    TweenService:Create(Highlight, TweenInfo.new(v14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play();
    Debris:AddItem(Highlight, v14 + 0.05);
end;

local function worldOnly(p15) -- Line: 115
    -- upvalues: Karts (copy), Players (copy)
    local v16 = { Karts };

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v16, v.Character);
        end;
    end;

    if p15 then
        table.insert(v16, p15);
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v16;
    RaycastParams_new_ret.RespectCanCollide = true;

    return RaycastParams_new_ret;
end;

local function makeSmoke(p17, p18, p19, p20, p21) -- Line: 132
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds";
    ParticleEmitter.Enabled = false;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.SpreadAngle = Vector2.new(80, 80);
    ParticleEmitter.Speed = p20;
    ParticleEmitter.Drag = 3;
    ParticleEmitter.Acceleration = Vector3.new(0, -2, 0);
    ParticleEmitter.Lifetime = p21;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p18), NumberSequenceKeypoint.new(1, p19) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1));
    ParticleEmitter.LightInfluence = 0.6;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-60, 60);
    ParticleEmitter.Parent = p17;

    return ParticleEmitter;
end;

local function groundPuff(p22, p23) -- Line: 152
    -- upvalues: makeSmoke (copy), Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "SnowPuff";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(p23 * 2, 0.2, p23 * 2);
    Part.CFrame = CFrame.new(p22 + Vector3.new(0, 0.5, 0));
    local v24 = makeSmoke(Part, 2.5, 6, NumberRange.new(8, 16), NumberRange.new(0.7, 1.2));
    v24.Shape = Enum.ParticleEmitterShape.Box;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = Part;
    local v25 = makeSmoke(Attachment, 5, 11, NumberRange.new(2, 6), NumberRange.new(0.9, 1.5));
    Part.Parent = workspace;
    v24:Emit(30);
    v25:Emit(10);
    Debris:AddItem(Part, 2);
end;

local u26 = {};

local function startSledCatch(p27, p28) -- Line: 177
    -- upvalues: KartConfig (copy), worldOnly (copy)
    local Sled = p27:FindFirstChild("Sled");
    local v29;

    if Sled then
        v29 = Sled:FindFirstChild("SledMotor");
    else
        v29 = Sled;
    end;

    if not v29 then
        return;
    end;

    Sled.Transparency = 1;
    p28.sledCatch = {
        sled = Sled,
        motor = v29,
        start = os.clock(),
        duration = 2 * KartConfig.BoulderEndKick / workspace.Gravity,
        params = worldOnly()
    };
end;

local function stopSledCatch(p30) -- Line: 193
    local sledCatch = p30.sledCatch;

    if sledCatch then
        sledCatch.motor.Transform = CFrame.identity;
        p30.sledCatch = nil;
    end;
end;

local function releaseLegs(p31) -- Line: 201
    local legs = p31.legs;

    if not legs then
        return;
    end;

    for _, v in legs.joints do
        if v.written and v.motor.Transform == v.written then
            v.motor.Transform = v.base;
        end;
    end;

    p31.legs = nil;
end;

local function rigOf(p32, p33) -- Line: 215
    local os_clock_ret = os.clock();
    local rig = p32.rig;

    if rig and (rig.character == p33 and os_clock_ret - rig.at < 0.5) then
        return rig;
    end;

    local Torso = p33:FindFirstChild("Torso");
    local HumanoidRootPart = p33:FindFirstChild("HumanoidRootPart");
    local v34 = {
        ok = false,
        character = p33,
        at = os_clock_ret,
        torso = Torso
    };
    p32.rig = v34;
    local seat = p32.seat;
    local seatMotor = p32.seatMotor;
    local v35;

    if seat then
        v35 = seat:FindFirstChild("SeatWeld");
    else
        v35 = seat;
    end;

    local v36;

    if HumanoidRootPart then
        v36 = HumanoidRootPart:FindFirstChild("RootJoint");
    else
        v36 = HumanoidRootPart;
    end;

    if Torso and (seatMotor and (v35 and (v36 and v36.Part1 == Torso))) then
        local v37 = nil;

        if v35.Part0 == seat and v35.Part1 == HumanoidRootPart then
            v37 = v35.C0 * v35.C1:Inverse();
        elseif v35.Part1 == seat and v35.Part0 == HumanoidRootPart then
            v37 = v35.C1 * v35.C0:Inverse();
        end;

        if v37 then
            v34.ok = true;
            v34.rootJoint = v36;
            v34.seatC0 = seatMotor.C0;
            v34.afterYaw = seatMotor.C1:Inverse() * v37 * v36.C0;
            v34.rootC1Inverse = v36.C1:Inverse();
        end;
    end;

    return v34;
end;

local function plantLegs(p38, p39, p40, p41, p42, p43) -- Line: 247
    -- upvalues: releaseLegs (copy), KartConfig (copy)
    local v44;

    if p39 then
        v44 = p39.torso;
    else
        v44 = p39;
    end;

    if p38.legs and p38.legs.torso ~= v44 then
        releaseLegs(p38);
    end;

    if p43 <= 0 or not (p39 and p39.ok) then
        releaseLegs(p38);

        return p40;
    end;

    local v45 = p39.seatC0 * CFrame.Angles(0, p38.riderYaw, 0) * p39.afterYaw * p39.rootJoint.Transform * p39.rootC1Inverse;
    local legs = p38.legs;

    if not legs then
        legs = {
            torso = v44,
            joints = {}
        };

        for _, v in { "Right Hip", "Left Hip" } do
            local v46 = v44:FindFirstChild(v);

            if v46 and (v46:IsA("Motor6D") and v46.Part1) then
                local C0 = v46.C0;
                local C1 = v46.C1;
                local joints = legs.joints;
                local v47 = {
                    motor = v46,
                    length = v46.Part1.Size.Y,
                    c0 = C0,
                    c0Inverse = C0:Inverse(),
                    c1 = C1,
                    c1Inverse = C1:Inverse()
                };
                table.insert(joints, v47);
            end;
        end;

        p38.legs = legs;
    end;

    local v48 = p41 * v45;
    local v49 = p42 * v45;
    local v50 = 0;

    for _, v in legs.joints do
        local Transform = v.motor.Transform;

        if v.written and Transform == v.written then
            Transform = v.base;
        end;

        v.base = Transform;
        local length = v.length;
        local v51 = v.c0 * Transform * v.c1Inverse;
        v.leg = v51;
        local v52 = v51.UpVector * (length / 2);
        local v53 = v51.Position - v52;
        v.top = v51.Position + v52;
        v.bottom = v53;
        v.sole = v49 * v.bottom;
        local v54 = v48 * v.top - v.sole;
        local v55 = v54.X * v54.X + v54.Z * v54.Z;

        if v55 < length * length then
            local v56 = v54.Y - math.sqrt(length * length - v55);
            v50 = math.max(v50, v56);
        end;
    end;

    local math_max_ret = math.max(p40, v50 * p43);
    local v57 = CFrame.new(0, -math_max_ret, 0) * v48;
    local CFrame_identity = CFrame.identity;
    local v58 = math.rad(KartConfig.RiderHopKneeTilt) * math.min(p40 / KartConfig.RiderHopAbsorbMax, 1);

    if v58 > 0 then
        local v59 = v57:VectorToObjectSpace(Vector3.new(0, 1, 0));
        local v60 = Vector3.new(0, 0, -1) + v59 * v59.Z;

        if v60.Magnitude > 0.1 then
            CFrame_identity = CFrame.fromAxisAngle(v59:Cross(v60.Unit).Unit, v58);
        end;
    end;

    for _, v in legs.joints do
        local motor = v.motor;
        local leg = v.leg;
        local v61 = v.length / 2;
        local top = v.top;
        local bottom = v.bottom;
        local v62 = bottom:Lerp(v57:PointToObjectSpace(v.sole), p43);
        local v63 = top - bottom;
        local v64 = top - v62;
        local v65 = v63:Cross(v64);
        local v66;

        if v65.Magnitude > 1e-6 then
            local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
            local Unit = v65.Unit;
            local Magnitude = v65.Magnitude;
            local v67 = v63:Dot(v64);
            v66 = CFrame_fromAxisAngle(Unit, (math.atan2(Magnitude, v67)));
        else
            v66 = CFrame.identity;
        end;

        local v68 = CFrame.new(v62) * CFrame_identity * v66 * leg.Rotation * CFrame.new(0, v61, 0);
        v.written = v.c0Inverse * v68 * v.c1;
        motor.Transform = v.written;
    end;

    return math_max_ret;
end;

local u69 = nil;
local u70 = 0;

local function hopGroundParams() -- Line: 331
    -- upvalues: u69 (ref), u70 (ref), worldOnly (copy)
    if not u69 or os.clock() - u70 > 1 then
        u69 = worldOnly();
        u70 = os.clock();
    end;

    return u69;
end;

local function newSway() -- Line: 339
    return {
        weight = 0,
        lastVelocity = nil,
        accel = Vector3.new(0, 0, 0),
        pitch = 0,
        pitchSpeed = 0,
        roll = 0,
        rollSpeed = 0,
        armPitch = 0,
        armPitchSpeed = 0,
        armRoll = 0,
        armRollSpeed = 0,
        look = 0,
        fallLift = 0,
        fallLiftSpeed = 0,
        fallLook = 0,
        action = 0,
        pivot = nil,
        pivotTime = 0
    };
end;

local function spring(p71, p72, p73, p74, p75, p76) -- Line: 357
    local v77 = 6.283185307179586 * p74;
    local v78 = p72 + (v77 * v77 * (p73 - p71) - 2 * p75 * v77 * p72) * p76;

    return p71 + v78 * p76, v78;
end;

local function releaseUpper(p79) -- Line: 363
    local upper = p79.upper;

    if not upper then
        return;
    end;

    for _, v in upper.joints do
        if v.written and v.motor.Transform == v.written then
            v.motor.Transform = v.base;
        end;
    end;

    p79.upper = nil;
end;

local function turnJoint(p80, p81) -- Line: 376
    local motor = p80.motor;
    local Transform = motor.Transform;

    if p80.written and Transform == p80.written then
        Transform = p80.base;
    end;

    p80.base = Transform;
    local axes = p80.axes;

    if not axes then
        axes = motor.C0.Rotation;
        local v82 = axes:Inverse();
        p80.axes = axes;
        p80.axesInverse = v82;
    end;

    p80.written = p80.axesInverse * p81 * axes * Transform;
    motor.Transform = p80.written;
end;

local function swayRider(p83, p84, p85, p86, p87, p88, p89, p90, p91) -- Line: 390
    -- upvalues: KartConfig (copy), releaseUpper (copy), u11 (copy), RiderAnims (copy), turnJoint (copy)
    local sway = p83.sway;
    local lastVelocity = sway.lastVelocity;
    sway.lastVelocity = p85;

    if lastVelocity and p90 > 0 then
        local v92 = p85 - lastVelocity;

        if v92.Magnitude < 300 then
            local v93 = p84:VectorToObjectSpace(v92 / p90):Max(Vector3.new(-400, -2000, -400)):Min(Vector3.new(400, 2000, 400));
            sway.accel = sway.accel + (v93 - sway.accel) * (1 - math.exp(-KartConfig.RiderSwayFollow * p90));
        end;
    end;

    local v94;

    if p88 then
        v94 = p90;
    else
        v94 = -p90;
    end;

    sway.weight = math.clamp(sway.weight + v94 * 4, 0, 1);

    if sway.weight <= 0 or not p87 then
        sway.weight = 0;
        sway.pitch = 0;
        sway.pitchSpeed = 0;
        sway.roll = 0;
        sway.rollSpeed = 0;
        sway.armPitch = 0;
        sway.armPitchSpeed = 0;
        sway.armRoll = 0;
        sway.armRollSpeed = 0;
        sway.look = 0;
        sway.pivot = nil;
        sway.fallLift = 0;
        sway.fallLiftSpeed = 0;
        sway.fallLook = 0;
        releaseUpper(p83);

        return nil;
    end;

    local math_min_ret = math.min(p90, 0.05);
    local accel = sway.accel;
    local v95 = -accel.Z;
    local X = accel.X;
    local math_rad_ret = math.rad(KartConfig.RiderSwayMax);
    local v96;

    if v95 > 0 then
        v96 = v95 / KartConfig.Acceleration * math.rad(KartConfig.RiderSwayAccel);
    else
        v96 = v95 / KartConfig.Braking * math.rad(KartConfig.RiderSwayBrake);
    end;

    local v97 = math.max(accel.Y, 0) / 250;
    local v98 = v96 - math.min(v97, 1.5) * math.rad(KartConfig.RiderSwayLand) + p89 * math.clamp(p85.Y / KartConfig.RiderFallFlySpeed, -1, 1) * math.rad(KartConfig.RiderFallLean);
    local v99 = (-X / u11 * math.rad(KartConfig.RiderSwayTurn) - (RiderAnims.steer or 0) * math.rad(KartConfig.RiderSwaySteer)) * (1 - 0.5 * p83.sledShake);
    local pitch = sway.pitch;
    local pitchSpeed = sway.pitchSpeed;
    local math_clamp_ret = math.clamp(v98, -math_rad_ret, math_rad_ret);
    local v100 = 6.283185307179586 * KartConfig.RiderSwaySpring;
    local v101 = pitchSpeed + (v100 * v100 * (math_clamp_ret - pitch) - 2 * KartConfig.RiderSwayDamping * v100 * pitchSpeed) * math_min_ret;
    sway.pitch = pitch + v101 * math_min_ret;
    sway.pitchSpeed = v101;
    local roll = sway.roll;
    local rollSpeed = sway.rollSpeed;
    local math_clamp_ret2 = math.clamp(v99, -math_rad_ret, math_rad_ret);
    local v102 = 6.283185307179586 * KartConfig.RiderSwaySpring;
    local v103 = rollSpeed + (v102 * v102 * (math_clamp_ret2 - roll) - 2 * KartConfig.RiderSwayDamping * v102 * rollSpeed) * math_min_ret;
    sway.roll = roll + v103 * math_min_ret;
    sway.rollSpeed = v103;
    local math_rad_ret2 = math.rad(KartConfig.RiderSwayArms);
    local v104 = math.clamp(-v95 / KartConfig.Braking, -1, 1) * math_rad_ret2 - sway.pitchSpeed * 0.08;
    local v105 = math.clamp(-X / u11, -1, 1) * math_rad_ret2 - sway.rollSpeed * 0.08;
    local armPitch = sway.armPitch;
    local armPitchSpeed = sway.armPitchSpeed;
    local v106 = 6.283185307179586 * KartConfig.RiderSwayArmSpring;
    local v107 = armPitchSpeed + (v106 * v106 * (v104 - armPitch) - 2 * KartConfig.RiderSwayArmDamping * v106 * armPitchSpeed) * math_min_ret;
    sway.armPitch = armPitch + v107 * math_min_ret;
    sway.armPitchSpeed = v107;
    local armRoll = sway.armRoll;
    local armRollSpeed = sway.armRollSpeed;
    local v108 = 6.283185307179586 * KartConfig.RiderSwayArmSpring;
    local v109 = armRollSpeed + (v108 * v108 * (v105 - armRoll) - 2 * KartConfig.RiderSwayArmDamping * v108 * armRollSpeed) * math_min_ret;
    sway.armRoll = armRoll + v109 * math_min_ret;
    sway.armRollSpeed = v109;
    local math_clamp_ret3 = math.clamp(-p85.Y / KartConfig.RiderFallFlySpeed, 0, 1);
    local fallLift = sway.fallLift;
    local fallLiftSpeed = sway.fallLiftSpeed;
    local v110 = fallLiftSpeed + (101.06474906715502 * (p89 * (math_clamp_ret3 * 0.65 + 0.35) - fallLift) - 7.037167544041136 * fallLiftSpeed) * math_min_ret;
    sway.fallLift = fallLift + v110 * math_min_ret;
    sway.fallLiftSpeed = v110;
    sway.fallLook = sway.fallLook + (p89 * math_clamp_ret3 - sway.fallLook) * (1 - math.exp(-4 * p90));
    local v111 = math.clamp(p86 / 2, -1, 1) * math.rad(KartConfig.RiderSwayLook);
    sway.look = sway.look + (v111 - sway.look) * (1 - math.exp(-6 * p90));
    local v112 = 0;

    for i in p83.actionTracks do
        if i.IsPlaying or i.WeightCurrent > 0.001 then
            local math_min_ret2 = math.min(i.WeightCurrent, 1);
            v112 = math.max(v112, math_min_ret2);
        else
            p83.actionTracks[i] = nil;
        end;
    end;

    sway.action = sway.action + (v112 - sway.action) * (1 - math.exp(-10 * p90));
    sway.pivotTime = sway.pivotTime - p90;

    if not sway.pivot or sway.pivotTime <= 0 then
        sway.pivotTime = 0.5;
        local v113 = Vector3.new(0, 0, 0);
        local v114 = 0;

        for _, v in { "Left Leg", "Right Leg" } do
            local v115 = p87:FindFirstChild(v);

            if v115 and v115:IsA("BasePart") then
                v113 = v113 + p84:PointToObjectSpace(v115.CFrame * Vector3.new(0, -v115.Size.Y / 2, 0));
                v114 = v114 + 1;
            end;
        end;

        local v116;

        if v114 > 0 then
            v116 = v113 / v114;
        else
            v116 = Vector3.new(0, p83.root.Size.Y / 2, 0);
        end;

        sway.pivot = v116;
    end;

    local weight = sway.weight;
    local v117;

    if p91 then
        v117 = p91.torso;
    else
        v117 = p87:FindFirstChild("Torso");
    end;

    if p83.upper and p83.upper.torso ~= v117 then
        releaseUpper(p83);
    end;

    if v117 then
        local upper = p83.upper;

        if not upper then
            upper = {
                torso = v117,
                joints = {}
            };

            for _, v in { "Neck", "Right Shoulder", "Left Shoulder" } do
                local v118 = v117:FindFirstChild(v);

                if v118 and v118:IsA("Motor6D") then
                    upper.joints[v] = {
                        motor = v118
                    };
                end;
            end;

            p83.upper = upper;
        end;

        local CFrame2 = v117.CFrame;
        local v119 = CFrame2:VectorToObjectSpace(p84.RightVector);
        local v120 = CFrame2:VectorToObjectSpace(-p84.LookVector);
        local v121 = CFrame2:VectorToObjectSpace(p84.UpVector);
        local v122 = weight * (1 - sway.action);
        local Neck = upper.joints.Neck;

        if Neck then
            local v123 = -KartConfig.RiderSwayHead * weight;
            turnJoint(Neck, CFrame.fromAxisAngle(Vector3.new(1, 0, 0), -math.rad(KartConfig.RiderFallLook) * sway.fallLook * v122) * CFrame.fromAxisAngle(v121, sway.look * v122) * CFrame.fromAxisAngle(v119, sway.pitch * v123) * CFrame.fromAxisAngle(v120, sway.roll * v123));
        end;

        local v124 = math.rad(KartConfig.RiderFallArmLift) * sway.fallLift * v122;
        local v125 = math.rad(KartConfig.RiderFallArmFlail) * math.clamp(sway.fallLift, 0, 1) * v122 * 2;
        local v126 = v125 == 0 and 0 or os.clock() * 1.4;
        local v127 = math.abs(X) / u11;
        local v128 = math.clamp(v127, 0, 1) * math.rad(KartConfig.RiderSwayArmSpread);
        local v129 = upper.joints["Right Shoulder"];

        if v129 then
            local v130 = math.max(sway.armRoll, -0.05235987755982989) + v128;
            local v131;

            if v125 == 0 and v124 == 0 then
                v131 = CFrame.identity;
            else
                v131 = CFrame.fromAxisAngle(Vector3.new(0, 0, 1), v124 + math.noise(v126, p83.seed) * v125) * CFrame.fromAxisAngle(Vector3.new(1, 0, 0), math.noise(v126, p83.seed + 3.7) * v125);
            end;

            turnJoint(v129, v131 * CFrame.fromAxisAngle(v119, sway.armPitch * v122) * CFrame.fromAxisAngle(v120, v130 * v122));
        end;

        local v132 = upper.joints["Left Shoulder"];

        if v132 then
            local v133 = math.min(sway.armRoll, 0.05235987755982989) - v128;
            local v134;

            if v125 == 0 and v124 == 0 then
                v134 = CFrame.identity;
            else
                v134 = CFrame.fromAxisAngle(Vector3.new(0, 0, 1), -v124 + math.noise(v126, p83.seed + 7.1) * v125) * CFrame.fromAxisAngle(Vector3.new(1, 0, 0), math.noise(v126, p83.seed + 11.3) * v125);
            end;

            turnJoint(v132, v134 * CFrame.fromAxisAngle(v119, sway.armPitch * v122) * CFrame.fromAxisAngle(v120, v133 * v122));
        end;
    end;

    local pivot = sway.pivot;

    return CFrame.new(pivot) * CFrame.Angles(sway.pitch * weight, 0, sway.roll * weight) * CFrame.new(-pivot);
end;

local function watchRider(u135, p136) -- Line: 529
    -- upvalues: string_match_ret (copy), u5 (copy)
    if u135.riderConnection then
        u135.riderConnection:Disconnect();
        u135.riderConnection = nil;
    end;

    u135.riderHumanoid = p136;
    local v137;

    if p136 then
        v137 = p136.Parent;
    else
        v137 = p136;
    end;

    u135.riderCharacter = v137;
    u135.rig = nil;
    u135.fallTrack = nil;
    u135.actionTracks = {};

    if p136 then
        p136 = p136:FindFirstChildOfClass("Animator");
    end;

    if not p136 then
        return;
    end;

    u135.riderConnection = p136.AnimationPlayed:Connect(function(p138) -- Line: 543, Name: check
        -- upvalues: string_match_ret (ref), u135 (copy), u5 (ref)
        local v139 = p138.Animation and string.match(p138.Animation.AnimationId, "%d+");

        if v139 == string_match_ret then
            u135.fallTrack = p138;

            return;
        end;

        if v139 and (u5[v139] and u135.ours) then
            u135.actionTracks[p138] = true;
        end;
    end);

    for _, v in p136:GetPlayingAnimationTracks() do
        local v140 = v.Animation and string.match(v.Animation.AnimationId, "%d+");

        if v140 == string_match_ret then
            u135.fallTrack = v;
        elseif v140 and (u5[v140] and u135.ours) then
            u135.actionTracks[v] = true;
        end;
    end;
end;

local function startRolling(p141, p142) -- Line: 557
    -- upvalues: KartSfx (copy)
    if not p142.rollSound then
        p142.rollSound = KartSfx.loop("SnowBoulderRolling", p142.root, 1.5, {
            life = p141
        });
    end;
end;

local function stopRolling(p143) -- Line: 563
    if p143.rollSound then
        p143.rollSound.stop(0.6);
        p143.rollSound = nil;
    end;
end;

local function startSledLoop(p144, p145, p146) -- Line: 570
    -- upvalues: KartSfx (copy), u2 (copy)
    local v147 = KartSfx.loop(u2[p146], p145.root, 0, {
        life = p144
    });
    local v148;

    if v147 then
        v148 = {
            share = 0,
            volume = 0,
            pitch = -1,
            handle = v147,
            sound = v147.sound,
            base = v147.sound.Volume
        };
        v147.sound.Volume = 0;
    else
        v148 = false;
    end;

    p145.sledLoops[p146] = v148;

    return v148;
end;

local function setSledLoop(p149, p150, p151) -- Line: 588
    local v152 = p150 < 0.002 and 0 or p150;

    if math.abs(v152 - p149.volume) > 0.004 or v152 == 0 ~= (p149.volume == 0) then
        if v152 == 0 then
            p149.sound:Pause();
        elseif p149.volume == 0 then
            p149.sound:Resume();
        end;

        p149.volume = v152;
        p149.sound.Volume = v152;
    end;

    if v152 > 0 and (p151 and math.abs(p151 - p149.pitch) > 0.004) then
        p149.pitch = p151;
        p149.sound.PlaybackSpeed = p151;
    end;
end;

local function mixSledLoops(p153, p154, p155, p156) -- Line: 607
    -- upvalues: KartConfig (copy), startSledLoop (copy), setSledLoop (copy)
    local v157 = 1 - math.exp(-KartConfig.SledSound.SurfaceBlend * p156);

    if p154.sledLoops[p154.sledGround] == nil and p154.sledLoud > 0.01 then
        startSledLoop(p153, p154, p154.sledGround);
    end;

    for i, v in p154.sledLoops do
        if v then
            v.share = v.share + ((i == p154.sledGround and 1 or 0) - v.share) * v157;
            setSledLoop(v, v.base * p154.sledLoud * v.share, p155);
        end;
    end;
end;

local u158 = 0;

local function track(u159) -- Line: 621
    -- upvalues: u158 (ref), LocalPlayer (copy), newSway (copy), u26 (copy), startSledLoop (copy), VfxPlayer (copy), flashHighlight (copy), KartSfx (copy), startSledCatch (copy), Players (copy), KartEffects (copy)
    if not u159:IsA("Model") then
        return;
    end;

    local Root = u159:WaitForChild("Root", 10);

    if not (Root and u159.Parent) then
        return;
    end;

    local v160 = {};

    for _, child in u159:GetChildren() do
        local Attribute = child:GetAttribute("WheelRadius");
        local WheelMotor = child:FindFirstChild("WheelMotor");

        if Attribute and WheelMotor then
            local v161 = {
                spin = 0,
                motor = WheelMotor,
                radius = Attribute,
                steers = child:GetAttribute("Steers") == true
            };
            table.insert(v160, v161);
        end;
    end;

    u158 = (u158 + 0.618034) % 1;
    local u162 = {
        phase = u158,
        owed = 0,
        audible = 150,
        root = Root,
        ours = u159:GetAttribute("OwnerUserId") == LocalPlayer.UserId,
        wheels = v160,
        steer = 0,
        lastTier = 0,
        boulderSpin = 0,
        boulderSpinRate = 0,
        boulderGroundParams = nil,
        sledCatch = nil
    };
    local v163 = u159:FindFirstChild("Sled") and u159.Sled:FindFirstChild("SledMotor");
    u162.sledMotor = v163;
    local v164 = u159:FindFirstChild("Seat") and u159.Seat:FindFirstChild("SeatMotor");
    u162.seatMotor = v164;
    u162.seat = u159:FindFirstChild("Seat");
    u162.riderYaw = 0;
    u162.riderHumanoid = nil;
    u162.riderConnection = nil;
    u162.fallTrack = nil;
    u162.fallBrace = 0;
    u162.seed = math.random() * 100;
    u162.dip = 0;
    u162.legs = nil;
    u162.sway = newSway();
    u162.upper = nil;
    u162.actionTracks = {};
    u162.sledShake = 0;
    u162.rev = 0;
    u162.sledLean = 0;
    u162.sledPosed = false;
    u162.seatPosed = false;
    u162.sledLoops = {};
    u162.sledGround = "Plain";
    u162.sledLoud = 0;
    u26[u159] = u162;
    u162.boulder = u159:FindFirstChild("BoulderVisual");
    u159.ChildAdded:Connect(function(p165) -- Line: 683
        -- upvalues: u162 (copy)
        if p165.Name == "BoulderVisual" then
            u162.boulder = p165;
        end;
    end);
    u159.ChildRemoved:Connect(function(p166) -- Line: 688
        -- upvalues: u162 (copy), u159 (copy)
        if p166 == u162.boulder then
            u162.boulder = u159:FindFirstChild("BoulderVisual");
        end;
    end);
    local seat = u162.seat;

    if seat then
        u162.occupant = seat.Occupant;
        seat:GetPropertyChangedSignal("Occupant"):Connect(function() -- Line: 696
            -- upvalues: u162 (copy), seat (copy)
            u162.occupant = seat.Occupant;
        end);
    end;

    u162.revving = u159:GetAttribute("Revving") == true;
    u159:GetAttributeChangedSignal("Revving"):Connect(function() -- Line: 701
        -- upvalues: u162 (copy), u159 (copy)
        u162.revving = u159:GetAttribute("Revving") == true;
    end);
    u162.riderYawTarget = u159:GetAttribute("RiderYaw");
    u159:GetAttributeChangedSignal("RiderYaw"):Connect(function() -- Line: 705
        -- upvalues: u162 (copy), u159 (copy)
        u162.riderYawTarget = u159:GetAttribute("RiderYaw");
    end);
    local v167 = startSledLoop(u159, u162, "Plain");

    if v167 then
        u162.audible = v167.sound.RollOffMaxDistance;
    end;

    u159:GetAttributeChangedSignal("Boulder"):Connect(function() -- Line: 714
        -- upvalues: VfxPlayer (ref), Root (copy), u159 (copy), u162 (copy), flashHighlight (ref), KartSfx (ref), startSledCatch (ref), Players (ref)
        VfxPlayer.play("1102", Root, CFrame.new(0, -Root.Size.Y / 2, 0));

        if u159:GetAttribute("Boulder") then
            local v168 = u162;
            local sledCatch = v168.sledCatch;

            if sledCatch then
                sledCatch.motor.Transform = CFrame.identity;
                v168.sledCatch = nil;
            end;

            local BoulderVisual = u159:FindFirstChild("BoulderVisual");

            if BoulderVisual then
                flashHighlight(BoulderVisual);
            end;

            KartSfx.play("SnowBoulderStart", Root);
            local v169 = u159;
            local v170 = u162;

            if not v170.rollSound then
                v170.rollSound = KartSfx.loop("SnowBoulderRolling", v170.root, 1.5, {
                    life = v169
                });
            end;
        else
            local v171 = u162;

            if v171.rollSound then
                v171.rollSound.stop(0.6);
                v171.rollSound = nil;
            end;

            KartSfx.play("SnowBoulderEnd", Root);
            startSledCatch(u159, u162);
            flashHighlight(u159);
            local PlayerByUserId = Players:GetPlayerByUserId(u159:GetAttribute("OwnerUserId") or 0);

            if PlayerByUserId and PlayerByUserId.Character then
                flashHighlight(PlayerByUserId.Character);
            end;
        end;
    end);

    if u159:GetAttribute("Boulder") and not u162.rollSound then
        u162.rollSound = KartSfx.loop("SnowBoulderRolling", u162.root, 1.5, {
            life = u159
        });
    end;

    if not u162.ours then
        local function refreshEffects() -- Line: 740
            -- upvalues: u159 (copy), KartEffects (ref), u162 (copy)
            local v172 = u159:GetAttribute("DriftDir") or 0;
            local v173 = u159:GetAttribute("DriftTier") or 0;
            KartEffects.apply(u159, v172, v173, u159:GetAttribute("BoostTier") or 0, u159:GetAttribute("RevGrade"));

            if v172 ~= 0 and u162.lastTier < v173 then
                KartEffects.burst(u159);
            end;

            u162.lastTier = v173;
        end;

        local u174 = false;

        local function queueRefresh() -- Line: 751
            -- upvalues: u174 (ref), u26 (ref), u159 (copy), u162 (copy), Root (copy), refreshEffects (copy)
            if u174 then
                return;
            end;

            u174 = true;
            task.defer(function() -- Line: 756
                -- upvalues: u174 (ref), u26 (ref), u159 (ref), u162 (ref), Root (ref), refreshEffects (ref)
                u174 = false;

                if u26[u159] == u162 and Root.Parent then
                    refreshEffects();
                end;
            end);
        end;

        for _, v in { "DriftDir", "DriftTier", "BoostTier", "RevGrade" } do
            u159:GetAttributeChangedSignal(v):Connect(queueRefresh);
        end;

        refreshEffects();
    end;
end;

Karts.ChildAdded:Connect(track);
Karts.ChildRemoved:Connect(function(p175) -- Line: 771
    -- upvalues: u26 (copy), releaseLegs (copy), releaseUpper (copy)
    local v176 = u26[p175];

    if v176 and v176.riderConnection then
        v176.riderConnection:Disconnect();
    end;

    if v176 then
        releaseLegs(v176);
        releaseUpper(v176);

        if v176.rollSound then
            v176.rollSound.stop(0.6);
            v176.rollSound = nil;
        end;

        for _, v in v176.sledLoops do
            if v then
                v.handle.stop(0.2);
            end;
        end;
    end;

    u26[p175] = nil;
end);

for _, child in Karts:GetChildren() do
    task.spawn(track, child);
end;

local u177 = 0;

local function keypoints(...) -- Line: 800
    local v178 = { ... };
    local v179 = {};

    for i = 1, #v178, 2 do
        table.insert(v179, NumberSequenceKeypoint.new(v178[i], v178[i + 1]));
        local _ = i;
    end;

    return NumberSequence.new(v179);
end;

local function runnerSpray(p180, p181) -- Line: 809
    -- upvalues: KartConfig (copy), keypoints (copy)
    local spray = p181.spray;

    if spray ~= nil then
        return spray or nil;
    end;

    local Sled = p180:FindFirstChild("Sled");

    if not Sled then
        p181.spray = false;

        return nil;
    end;

    local root = p181.root;
    local DeepSnowPowder = KartConfig.DeepSnowPowder;
    local RaceRevDust = KartConfig.RaceRevDust;
    local v182 = {
        powder = {},
        flecks = {},
        dust = {},
        rates = {}
    };

    for _, v in { -1, 1 } do
        local Unit = (Vector3.new(0.5, 0.8, 0.5) * Vector3.new(v, 1, 1)).Unit;
        local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(1.6 * v, -root.Size.Y / 2 + 0.15, 2.4), Unit:Cross(Vector3.new(0, 0, 1)).Unit, Unit);
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "RunnerSpray";
        Attachment.CFrame = Sled.CFrame:ToObjectSpace(root.CFrame * CFrame_fromMatrix_ret);
        Attachment.Parent = Sled;
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Name = "Powder";
        ParticleEmitter.Texture = "rbxassetid://73151107154076";
        ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(200, 224, 252), Color3.fromRGB(244, 249, 255));
        ParticleEmitter.Brightness = 2;
        ParticleEmitter.LightInfluence = 0.2;
        ParticleEmitter.Size = keypoints(0, DeepSnowPowder.Size[1], 0.3, DeepSnowPowder.Size[1] + (DeepSnowPowder.Size[2] - DeepSnowPowder.Size[1]) * 0.62, 1, DeepSnowPowder.Size[2]);
        ParticleEmitter.Transparency = keypoints(0, 0.45, 0.5, 0.7, 1, 1);
        ParticleEmitter.Lifetime = NumberRange.new(DeepSnowPowder.Lifetime[1], DeepSnowPowder.Lifetime[2]);
        ParticleEmitter.Speed = NumberRange.new(DeepSnowPowder.Speed[1], DeepSnowPowder.Speed[2]);
        ParticleEmitter.SpreadAngle = Vector2.new(22, 22);
        ParticleEmitter.Drag = 2;
        ParticleEmitter.Acceleration = Vector3.new(0, -26, 0);
        ParticleEmitter.Rotation = NumberRange.new(0, 360);
        ParticleEmitter.RotSpeed = NumberRange.new(-70, 70);
        ParticleEmitter.VelocityInheritance = 0.3;
        ParticleEmitter.Rate = 0;
        ParticleEmitter.Parent = Attachment;
        local ParticleEmitter2 = Instance.new("ParticleEmitter");
        ParticleEmitter2.Name = "Flecks";
        ParticleEmitter2.Texture = "rbxasset://textures/particles/sparkles_main.dds";
        ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(215, 235, 255));
        ParticleEmitter2.LightEmission = 0.3;
        ParticleEmitter2.LightInfluence = 0.4;
        ParticleEmitter2.Size = keypoints(0, 0.42, 1, 0.08);
        ParticleEmitter2.Transparency = keypoints(0, 0.25, 0.7, 0.4, 1, 1);
        ParticleEmitter2.Lifetime = NumberRange.new(0.4, 0.75);
        ParticleEmitter2.Speed = NumberRange.new(20, 38);
        ParticleEmitter2.SpreadAngle = Vector2.new(34, 34);
        ParticleEmitter2.Drag = 1;
        ParticleEmitter2.Acceleration = Vector3.new(0, -55, 0);
        ParticleEmitter2.VelocityInheritance = 0.5;
        ParticleEmitter2.Rate = 0;
        ParticleEmitter2.Parent = Attachment;
        local v183 = ParticleEmitter:Clone();
        v183.Name = "RevDust";
        v183.Size = keypoints(0, RaceRevDust.Size[1], 1, RaceRevDust.Size[2]);
        v183.Speed = NumberRange.new(RaceRevDust.Speed[1], RaceRevDust.Speed[2]);
        v183.Lifetime = NumberRange.new(RaceRevDust.Lifetime[1], RaceRevDust.Lifetime[2]);
        v183.SpreadAngle = Vector2.new(32, 32);
        v183.Acceleration = Vector3.new(0, -12, 0);
        v183.Parent = Attachment;
        table.insert(v182.powder, ParticleEmitter);
        table.insert(v182.flecks, ParticleEmitter2);
        table.insert(v182.dust, v183);
    end;

    p181.spray = v182;

    return v182;
end;

local function setSprayRate(p184, p185, p186) -- Line: 886
    local math_floor_ret = math.floor(p186 + 0.5);

    for _, v in p185 do
        if p184.rates[v] ~= math_floor_ret then
            p184.rates[v] = math_floor_ret;
            v.Rate = math_floor_ret;
        end;
    end;
end;

local function stopRunnerSpray(p187, p188) -- Line: 896
    -- upvalues: KartEffects (copy)
    KartEffects.iceTrails(p187, false);
    local spray = p188.spray;

    if spray then
        local powder = spray.powder;
        local math_floor_ret = math.floor(0 + 0.5);

        for _, v in powder do
            if spray.rates[v] ~= math_floor_ret then
                spray.rates[v] = math_floor_ret;
                v.Rate = math_floor_ret;
            end;
        end;

        local flecks = spray.flecks;
        local math_floor_ret2 = math.floor(0 + 0.5);

        for _, v in flecks do
            if spray.rates[v] ~= math_floor_ret2 then
                spray.rates[v] = math_floor_ret2;
                v.Rate = math_floor_ret2;
            end;
        end;

        local dust = spray.dust;
        local math_floor_ret3 = math.floor(0 + 0.5);

        for _, v in dust do
            if spray.rates[v] ~= math_floor_ret3 then
                spray.rates[v] = math_floor_ret3;
                v.Rate = math_floor_ret3;
            end;
        end;
    end;
end;

local function updateRunnerSpray(p189, p190, p191, p192, p193) -- Line: 906
    -- upvalues: KartEffects (copy), Surfaces (copy), KartConfig (copy), CollectionService (copy), runnerSpray (copy)
    local iceTrails = KartEffects.iceTrails;
    local v194;

    if p191 == Surfaces.Ice and p192.Magnitude > KartConfig.IceTrail.MinSpeed then
        v194 = not CollectionService:HasTag(p189, "SledWrecked");
    else
        v194 = false;
    end;

    iceTrails(p189, v194);
    local v195 = 0;
    local v196 = 0;

    if p191 == Surfaces.DeepSnow then
        local DeepSnowPowder = KartConfig.DeepSnowPowder;
        local Magnitude = p192.Magnitude;

        if DeepSnowPowder.MinSpeed < Magnitude then
            local v197 = (Magnitude - DeepSnowPowder.MinSpeed) / math.max(KartConfig.MaxSpeed - DeepSnowPowder.MinSpeed, 1);
            local math_clamp_ret = math.clamp(v197, 0, 1);
            v195 = DeepSnowPowder.Rate[1] + (DeepSnowPowder.Rate[2] - DeepSnowPowder.Rate[1]) * math_clamp_ret;
            v196 = DeepSnowPowder.Flecks * math_clamp_ret;
        end;
    end;

    local v198 = KartConfig.RaceRevDust.Rate * p193;

    if not (p190.spray or (v195 ~= 0 or v198 ~= 0)) then
        return;
    end;

    local v199 = runnerSpray(p189, p190);

    if v199 then
        local powder = v199.powder;
        local math_floor_ret = math.floor(v195 + 0.5);

        for _, v in powder do
            if v199.rates[v] ~= math_floor_ret then
                v199.rates[v] = math_floor_ret;
                v.Rate = math_floor_ret;
            end;
        end;

        local flecks = v199.flecks;
        local math_floor_ret2 = math.floor(v196 + 0.5);

        for _, v in flecks do
            if v199.rates[v] ~= math_floor_ret2 then
                v199.rates[v] = math_floor_ret2;
                v.Rate = math_floor_ret2;
            end;
        end;

        local dust = v199.dust;
        local math_floor_ret3 = math.floor(v198 + 0.5);

        for _, v in dust do
            if v199.rates[v] ~= math_floor_ret3 then
                v199.rates[v] = math_floor_ret3;
                v.Rate = math_floor_ret3;
            end;
        end;
    end;
end;

local function groundUnderSled(p200, p201, p202) -- Line: 931
    -- upvalues: u177 (ref), u69 (ref), u70 (ref), worldOnly (copy)
    if not p200.ours and u177 < (p200.probeAt or 0) then
        return p200.groundDistance;
    end;

    local l_workspace = workspace;
    local Position = p201.Position;
    local v203 = -p201.UpVector * p202;

    if not u69 or os.clock() - u70 > 1 then
        u69 = worldOnly();
        u70 = os.clock();
    end;

    local v204 = l_workspace:Raycast(Position, v203, u69);
    p200.probeAt = u177 + (p200.detail and 0.06 or 0.14);
    local v205;

    if v204 then
        v205 = v204.Distance;
    else
        v205 = v204;
    end;

    p200.groundDistance = v205;

    if v204 then
        v204 = v204.Instance;
    end;

    p200.groundPart = v204;

    return p200.groundDistance;
end;

RunService.PreSimulation:Connect(function(p206) -- Line: 942
    -- upvalues: u177 (ref), u26 (copy), setSledLoop (copy), KartEffects (copy), RiderAnims (copy), KartConfig (copy), worldOnly (copy), CollectionService (copy), flashHighlight (copy), groundUnderSled (copy), Surfaces (copy), mixSledLoops (copy), updateRunnerSpray (copy), watchRider (copy), u69 (ref), u70 (ref), u4 (copy), rigOf (copy), swayRider (copy), plantLegs (copy), releaseLegs (copy)
    u177 = u177 + p206;
    local CFrame2 = workspace.CurrentCamera.CFrame;
    local Position = CFrame2.Position;
    local LookVector = CFrame2.LookVector;

    for i, v in u26 do
        local root = v.root;
        local v207 = p206 + v.owed;

        if v.ours or (v.boulder or not (v.due and (u177 < v.due and not v.sledCatch))) then
            local v208, v209, v210;
            local v211 = 0;

            while true do
                if v211 == 0 then
                    v211 = -1;
                    v.owed = 0;
                    v209 = root.CFrame;
                    local v212 = v209.Position - Position;
                    v208 = v212.Magnitude;

                    if v208 < 120 then
                        v210 = v.ours or v212:Dot(LookVector) > v208 * 0.25 - 8;
                    else
                        v210 = false;
                    end;

                    local v213;

                    if v210 then
                        v213 = v.ours or v208 < 42;
                    else
                        v213 = v210;
                    end;

                    v.detail = v213;

                    if v.ours or v.boulder then
                        v211 = 1;
                        continue;
                    end;

                    local v214 = v.sledCatch and 0 or (v213 and 0.03333333333333333 or (v210 and 0.06666666666666667 or 0.16666666666666666));

                    if v214 == v.step then
                        v.due = math.max(v.due + v214, u177);
                    else
                        v.due = u177 + v214 * v.phase;
                        v.step = v214;
                        v.probeAt = nil;
                    end;

                    if math.max(120, v.audible) + 12 >= v208 or (v.sledCatch or (v.sledPosed or v.seatPosed)) then
                        v211 = 1;
                        continue;
                    end;

                    local v215, v216;

                    if v.sledLoud > 0 then
                        v.sledLoud = 0;
                        v215 = v;
                        v216 = i;

                        for _, v2 in v.sledLoops do
                            if v2 then
                                setSledLoop(v2, 0);
                            end;
                        end;
                    else
                        v215 = v;
                        v216 = i;
                    end;

                    KartEffects.iceTrails(v216, false);
                    local spray = v215.spray;

                    if spray then
                        local powder = spray.powder;
                        local math_floor_ret = math.floor(0 + 0.5);

                        for _, v2 in powder do
                            if spray.rates[v2] ~= math_floor_ret then
                                spray.rates[v2] = math_floor_ret;
                                v2.Rate = math_floor_ret;
                            end;
                        end;

                        local flecks = spray.flecks;
                        local math_floor_ret2 = math.floor(0 + 0.5);

                        for _, v2 in flecks do
                            if spray.rates[v2] ~= math_floor_ret2 then
                                spray.rates[v2] = math_floor_ret2;
                                v2.Rate = math_floor_ret2;
                            end;
                        end;

                        local dust = spray.dust;
                        local math_floor_ret3 = math.floor(0 + 0.5);

                        for _, v2 in dust do
                            if spray.rates[v2] ~= math_floor_ret3 then
                                spray.rates[v2] = math_floor_ret3;
                                v2.Rate = math_floor_ret3;
                            end;
                        end;
                    end;

                    v211 = 2;
                    continue;
                elseif v211 == 1 then
                    v211 = -1;

                    if v.ours then
                        v.rev = RiderAnims.rev or 0;
                    elseif v.revving then
                        v.rev = math.min(v.rev + KartConfig.RaceRevSpeed * v207, 1);
                    elseif v.rev > 0 then
                        v.rev = math.max(v.rev - KartConfig.RaceRevSpeed * v207, 0);
                    end;

                    local AssemblyLinearVelocity = root.AssemblyLinearVelocity;
                    local v217 = AssemblyLinearVelocity:Dot(v209.LookVector);
                    local v218 = root.AssemblyAngularVelocity:Dot(v209.UpVector);
                    local v219, v220;

                    if #v.wheels > 0 and v210 then
                        local v221;

                        if math.abs(v217) > 1 then
                            local v222 = v218 * 0.25 * math.sign(v217);
                            v221 = math.clamp(v222, -0.4886921905584123, 0.4886921905584123);
                        else
                            v221 = 0;
                        end;

                        v.steer = v.steer + (v221 - v.steer) * (1 - math.exp(-12 * v207));
                        local CFrame_Angles_ret = CFrame.Angles(0, v.steer, 0);
                        v219 = i;
                        v220 = v;

                        for _, v2 in v.wheels do
                            v2.spin = (v2.spin - v217 / v2.radius * v207) % 6.283185307179586;
                            local CFrame_Angles_ret2 = CFrame.Angles(v2.spin, 0, 0);

                            if v2.steers then
                                CFrame_Angles_ret2 = CFrame_Angles_ret * CFrame_Angles_ret2;
                            end;

                            v2.motor.Transform = CFrame_Angles_ret2;
                        end;
                    else
                        v219 = i;
                        v220 = v;
                    end;

                    local boulder = v220.boulder;
                    local v223;

                    if boulder then
                        v223 = boulder:FindFirstChild("BoulderMotor");
                    else
                        v223 = boulder;
                    end;

                    if v223 then
                        if not v220.boulderGroundParams then
                            v220.boulderGroundParams = worldOnly();
                            v220.boulderSpinRate = KartConfig.BoulderAirSpin;
                        end;

                        local v224 = workspace:Raycast(v209.Position, Vector3.new(0, -(root.Size.Y / 2 + 0.7), 0), v220.boulderGroundParams) ~= nil and 1 or KartConfig.BoulderAirSpin;
                        v220.boulderSpinRate = v220.boulderSpinRate + (v224 - v220.boulderSpinRate) * (1 - math.exp(-KartConfig.BoulderSpinUpSpeed * v207));
                        v220.boulderSpin = (v220.boulderSpin - v217 / (boulder.Size.Y / 2) * v220.boulderSpinRate * v207) % 6.283185307179586;
                        v223.Transform = CFrame.Angles(v220.boulderSpin, 0, 0);
                    else
                        v220.boulderGroundParams = nil;
                    end;

                    local sledCatch = v220.sledCatch;

                    if sledCatch and CollectionService:HasTag(v219, "SledWrecked") then
                        local sledCatch2 = v220.sledCatch;

                        if sledCatch2 then
                            sledCatch2.motor.Transform = CFrame.identity;
                            v220.sledCatch = nil;
                        end;

                        if v219:GetAttribute("GapFall") then
                            sledCatch.sled.Transparency = 0;
                            sledCatch = nil;
                        else
                            sledCatch = nil;
                        end;
                    end;

                    if sledCatch then
                        local v225 = (os.clock() - sledCatch.start) / sledCatch.duration;
                        local v226 = 1 - (1 - math.clamp(v225, 0, 1)) ^ 2;
                        local v227 = workspace:Raycast(v209.Position, Vector3.new(0, -40, 0), sledCatch.params);
                        local v228 = not v227 and 0 or math.max(v209.Position.Y - (v227.Position.Y + root.Size.Y / 2), 0);
                        local CFrame_new_ret = CFrame.new(0, -v228, KartConfig.SledCatchDistance * (1 - v226));
                        sledCatch.motor.Transform = sledCatch.motor.C0:Inverse() * CFrame_new_ret * sledCatch.motor.C0;
                        sledCatch.sled.Transparency = 1 - v226;

                        if v225 >= 1 and v228 < 0.2 or v225 > 4 then
                            sledCatch.sled.Transparency = 0;
                            local sledCatch2 = v220.sledCatch;

                            if sledCatch2 then
                                sledCatch2.motor.Transform = CFrame.identity;
                                v220.sledCatch = nil;
                            end;

                            flashHighlight(v219, KartConfig.BoulderLandHighlightTime);
                            local v229 = v220.seat and v220.seat:IsA("Seat") and v220.seat.Occupant;

                            if v229 and v229.Parent then
                                flashHighlight(v229.Parent, KartConfig.BoulderLandHighlightTime);
                            end;
                        end;
                    end;

                    local math_max_ret = math.max(KartConfig.GroundRayLength, root.Size.Y / 2 + KartConfig.RiderHopAbsorbHeight * 2);
                    local v230 = nil;
                    local v231 = false;

                    if v220.sledLoops.Plain then
                        local SledSound = KartConfig.SledSound;
                        local Magnitude = AssemblyLinearVelocity.Magnitude;
                        local v232;

                        if boulder or (v220.sledCatch or (SledSound.MinSpeed >= Magnitude or v208 > v220.audible)) then
                            v232 = false;
                        else
                            v230 = groundUnderSled(v220, v209, math_max_ret);
                            v231 = true;

                            if v230 == nil then
                                v232 = false;
                            else
                                v232 = v230 <= KartConfig.GroundRayLength;
                            end;

                            if v232 then
                                v220.sledGround = Surfaces.of(v220.groundPart) or "Plain";
                            end;
                        end;

                        local v233 = (Magnitude - SledSound.MinSpeed) / math.max(SledSound.TopSpeed - SledSound.MinSpeed, 1);
                        local math_clamp_ret = math.clamp(v233, 0, 1);
                        local math_clamp_ret2 = math.clamp((Magnitude - SledSound.MinSpeed) / SledSound.MinSpeed, 0, 1);
                        local v234 = not v232 and 0 or (SledSound.Volume[1] + (SledSound.Volume[2] - SledSound.Volume[1]) * math_clamp_ret) * math_clamp_ret2;

                        if v220.rev > 0 and v208 <= v220.audible then
                            v234 = math.max(v234, SledSound.RevVolume * v220.rev);
                        end;

                        if v234 > 0 or v220.sledLoud > 0 then
                            v220.sledLoud = v220.sledLoud + (v234 - v220.sledLoud) * (1 - math.exp(-SledSound.Follow * v207));

                            if v234 == 0 and v220.sledLoud < 0.002 then
                                v220.sledLoud = 0;
                            end;

                            local v235;

                            if v220.rev > 0 then
                                v235 = SledSound.RevPitch;
                            else
                                v235 = SledSound.Pitch[1] + (SledSound.Pitch[2] - SledSound.Pitch[1]) * math_clamp_ret;
                            end;

                            mixSledLoops(v219, v220, v235, v207);
                        end;
                    end;

                    local v236 = nil;

                    if v210 and not (boulder or (v220.sledCatch or AssemblyLinearVelocity.Magnitude <= 2)) then
                        if not v231 then
                            v230 = groundUnderSled(v220, v209, math_max_ret);
                            v231 = true;
                        end;

                        if v230 and v230 <= KartConfig.GroundRayLength then
                            v236 = Surfaces.of(v220.groundPart);
                        end;
                    end;

                    updateRunnerSpray(v219, v220, v236, AssemblyLinearVelocity, not v210 and 0 or v220.rev);
                    local v237 = false;
                    local CFrame_identity = CFrame.identity;

                    if v220.ours then
                        local v238 = KartEffects.isDrifting(v219);
                        v220.sledShake = v220.sledShake + ((v238 and 1 or 0) - v220.sledShake) * (1 - math.exp(-15 * v207));
                        local v239 = RiderAnims.revRock or 0;

                        if v239 > 0 and not v220.sledCatch then
                            local os_clock_ret = os.clock();
                            CFrame_identity = CFrame.Angles(math.sin(os_clock_ret * 29) * v239 * 0.5, 0, math.sin(os_clock_ret * 23 + 1.3) * v239);
                            v237 = true;
                        end;
                    end;

                    if v220.sledShake > 0.01 and not v220.sledCatch then
                        local v240 = os.clock() * KartConfig.DriftSledShakeSpeed;
                        local v241 = KartConfig.DriftSledShake * v220.sledShake * 2;
                        local v242 = math.rad(KartConfig.DriftSledShakeAngle) * v220.sledShake * 2;
                        CFrame_identity = CFrame_identity * (CFrame.new(math.noise(v240, 1.3) * v241, math.noise(v240, 7.1) * v241, math.noise(v240, 13.7) * v241) * CFrame.Angles(math.noise(v240, 21.1) * v242, math.noise(v240, 31.7) * v242, math.noise(v240, 41.3) * v242));
                        v237 = true;
                    end;

                    local v243 = not v210 and 0 or math.clamp(v218 / 2, -1, 1) * math.rad(KartConfig.SledTurnTilt);
                    v220.sledLean = v220.sledLean + (v243 - v220.sledLean) * (1 - math.exp(-KartConfig.SledTurnTiltSpeed * v207));
                    local occupant = v220.occupant;

                    if occupant ~= v220.riderHumanoid then
                        watchRider(v220, occupant);
                    end;

                    local v244;

                    if v220.ours then
                        v244 = RiderAnims.facingYaw;
                    else
                        v244 = v220.riderYawTarget;
                    end;

                    if not (occupant and v210) then
                        v244 = nil;
                    end;

                    local v245;

                    if v244 then
                        v245 = KartConfig.RiderFaceTurnSpeed;
                    else
                        v245 = KartConfig.RiderFaceReturnSpeed;
                    end;

                    v220.riderYaw = v220.riderYaw + (((v244 or 0) - v220.riderYaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (1 - math.exp(-v245 * v207));

                    if not v244 and math.abs(v220.riderYaw) < 0.001 then
                        v220.riderYaw = 0;
                    end;

                    local v246 = nil;
                    local v247 = not (v210 and v220.fallTrack) and 0 or math.min(v220.fallTrack.WeightCurrent, 1);

                    if v247 <= 0.001 or v220.ours and RiderAnims.flying then
                        v220.fallBrace = 0;
                    else
                        local v248 = 0;

                        if AssemblyLinearVelocity.Y < -1 then
                            local v249 = AssemblyLinearVelocity * KartConfig.RiderFallBrace;
                            local l_workspace = workspace;
                            local Position2 = v209.Position;

                            if not u69 or os.clock() - u70 > 1 then
                                u69 = worldOnly();
                                u70 = os.clock();
                            end;

                            local v250 = l_workspace:Raycast(Position2, v249, u69);

                            if v250 and v250.Normal.Y > 0.5 then
                                v248 = 1 - v250.Distance / v249.Magnitude;
                            end;
                        end;

                        if v220.fallBrace < v248 or AssemblyLinearVelocity.Y > 1 then
                            v220.fallBrace = v220.fallBrace + (v248 - v220.fallBrace) * (1 - math.exp(-14 * v207));
                        end;
                    end;

                    local v251 = v247 * (1 - v220.fallBrace);

                    if v251 > 0.001 and occupant then
                        local v252 = occupant.Parent and occupant.Parent:FindFirstChild("HumanoidRootPart");

                        if v252 then
                            local v253 = v209:ToObjectSpace(v252.CFrame);
                            v246 = v253 * CFrame.identity:Lerp(u4, v251) * v253:Inverse();
                        end;
                    end;

                    local v254;

                    if occupant then
                        v254 = v220.riderCharacter or occupant.Parent;
                    else
                        v254 = occupant;
                    end;

                    local ours = v220.ours;

                    if ours then
                        if v210 then
                            if v254 == nil then
                                v210 = false;
                            else
                                v210 = not v220.sledCatch and not boulder;
                            end;
                        end;
                    else
                        v210 = ours;
                    end;

                    local v255 = 0;

                    if v210 then
                        local RiderHopAbsorbHeight = KartConfig.RiderHopAbsorbHeight;
                        local v256 = root.Size.Y / 2 + RiderHopAbsorbHeight * 2;

                        if not v231 then
                            v230 = groundUnderSled(v220, v209, math_max_ret);
                        end;

                        if v230 and v230 <= v256 then
                            local math_max_ret2 = math.max(v230 - root.Size.Y / 2, 0);
                            local v257 = 1 - math.clamp((math_max_ret2 - RiderHopAbsorbHeight) / RiderHopAbsorbHeight, 0, 1);
                            v255 = math.min(math_max_ret2 * KartConfig.RiderHopAbsorb, KartConfig.RiderHopAbsorbMax) * v257 * (1 - v251);
                        end;
                    end;

                    v220.dip = v220.dip + (v255 - v220.dip) * (1 - math.exp(-40 * v207));

                    if v220.dip < 0.002 then
                        v220.dip = 0;
                    end;

                    if v210 then
                        v210 = occupant.Health > 0;
                    end;

                    local v258 = nil;
                    local v259 = nil;

                    if v210 or (v220.sway.weight > 0 or v220.dip > 0) then
                        if v254 then
                            v258 = rigOf(v220, v254);
                        else
                            v258 = nil;
                        end;

                        v259 = swayRider(v220, v209, AssemblyLinearVelocity, v218, v254, v210, v247, v207, v258);
                    else
                        v220.sway.lastVelocity = nil;
                        v220.sway.accel = Vector3.new(0, 0, 0);
                    end;

                    local dip = v220.dip;
                    local v260;

                    if math.abs(v220.sledLean) > 0.0005 then
                        v260 = CFrame.Angles(0, 0, v220.sledLean) * CFrame_identity;
                    else
                        v260 = CFrame_identity;
                    end;

                    if v254 and not (boulder or (v220.sledCatch or not v259 and v220.dip <= 0)) then
                        dip = plantLegs(v220, v258, v220.dip, CFrame_identity * (v259 or CFrame.identity), v260, 1 - v251);
                    else
                        releaseLegs(v220);
                    end;

                    local sledMotor = v220.sledMotor;

                    if sledMotor and not v220.sledCatch then
                        if math.abs(v220.sledLean) > 0.0005 or (v237 or v246) then
                            local v261 = (v246 or CFrame.identity) * v260;
                            local sledC0 = v220.sledC0;

                            if not sledC0 then
                                sledC0 = sledMotor.C0;
                                local v262 = sledC0:Inverse();
                                v220.sledC0 = sledC0;
                                v220.sledC0Inverse = v262;
                            end;

                            sledMotor.Transform = v220.sledC0Inverse * v261 * sledC0;
                            v220.sledPosed = true;
                        elseif v220.sledPosed then
                            sledMotor.Transform = CFrame.identity;
                            v220.sledPosed = false;
                        end;
                    end;

                    local seatMotor = v220.seatMotor;

                    if seatMotor then
                        if v237 or (v220.riderYaw ~= 0 or (dip > 0 or v259)) then
                            local seatC0 = v220.seatC0;

                            if not seatC0 then
                                seatC0 = seatMotor.C0;
                                local v263 = seatC0:Inverse();
                                v220.seatC0 = seatC0;
                                v220.seatC0Inverse = v263;
                            end;

                            local CFrame_new_ret = CFrame.new(0, -dip, 0);
                            seatMotor.Transform = v220.seatC0Inverse * CFrame_new_ret * CFrame_identity * (v259 or CFrame.identity) * seatC0 * CFrame.Angles(0, v220.riderYaw, 0);
                            v220.seatPosed = true;
                        elseif v220.seatPosed then
                            seatMotor.Transform = CFrame.identity;
                            v220.seatPosed = false;
                        end;
                    end;

                    v211 = 2;
                    continue;
                elseif v211 == 2 then
                    v211 = -1;
                    break;
                else
                    break;
                end;
            end;
        else
            v.owed = v207;
        end;
    end;
end);

local function simulateChunks(u264, u265) -- Line: 1243
    -- upvalues: worldOnly (copy), KartConfig (copy), TweenService (copy), RunService (copy)
    local Random_new_ret = Random.new();

    for _, v in u265 do
        local Size = v.part.Size;
        v.carry = v.carry or Vector3.new(0, 0, 0);
        v.attachments = v.attachments or {};
        v.rest = math.min(Size.X, Size.Y, Size.Z) * 0.4;
        v.radius = math.max(Size.X, Size.Y, Size.Z) * 0.45;
        v.size = Size.Magnitude;
        v.bounces = 0;
        v.rolling = false;
        v.groundY = 0;
        v.groundTime = 0;
        v.shrinking = false;
    end;

    local u266 = worldOnly(u264);
    local Vector3_new_ret = Vector3.new(0, -workspace.Gravity * KartConfig.BoulderDebrisGravity, 0);
    local TweenInfo_new_ret = TweenInfo.new(KartConfig.BoulderDebrisFadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    local u267 = #u265;
    local u268 = 0;
    local u269 = nil;

    local function shrinkAway(p270) -- Line: 1266
        -- upvalues: TweenService (ref), TweenInfo_new_ret (copy), KartConfig (ref), u267 (ref), u269 (ref), u264 (copy)
        p270.shrinking = true;
        TweenService:Create(p270.part, TweenInfo_new_ret, {
            Transparency = 1,
            Size = p270.part.Size * 0.05
        }):Play();

        for _, v in p270.attachments do
            TweenService:Create(v, TweenInfo_new_ret, {
                Position = Vector3.new(0, 0, 0)
            }):Play();
        end;

        task.delay(KartConfig.BoulderDebrisFadeTime, function() -- Line: 1272
            -- upvalues: u267 (ref), u269 (ref), u264 (ref)
            u267 = u267 - 1;

            if u267 == 0 then
                u269:Disconnect();
                u264:Destroy();
            end;
        end);
    end;

    u269 = RunService.Heartbeat:Connect(function(p271) -- Line: 1281
        -- upvalues: u268 (ref), KartConfig (ref), u265 (copy), shrinkAway (copy), Vector3_new_ret (copy), u266 (copy), Random_new_ret (copy)
        u268 = u268 + p271;
        local math_exp_ret = math.exp(-KartConfig.BoulderDebrisDrag * p271);
        local math_exp_ret2 = math.exp(-KartConfig.BoulderDebrisFriction * p271);

        for _, v in u265 do
            local part = v.part;

            if v.rolling then
                v.velocity = v.velocity * math_exp_ret2;
                local Magnitude = v.velocity.Magnitude;
                local Rotation = part.CFrame.Rotation;

                if Magnitude > 0.05 then
                    local v272 = (Vector3.new(0, 1, 0)):Cross(v.velocity / Magnitude);
                    Rotation = CFrame.fromAxisAngle(v272, Magnitude / v.radius * p271) * Rotation;
                end;

                local v273 = part.Position + v.velocity * p271;
                part.CFrame = Rotation + Vector3.new(v273.X, v.groundY + v.rest * (part.Size.Magnitude / v.size), v273.Z);
                v.groundTime = v.groundTime + p271;

                if not v.shrinking and v.groundTime >= KartConfig.BoulderDebrisGroundTime then
                    shrinkAway(v);
                end;
            else
                v.velocity = (v.velocity + Vector3_new_ret * p271) * math_exp_ret;
                local v274 = v.carry + v.velocity;
                local v275 = v274 * p271;
                local v276 = (part.CFrame + v275) * CFrame.fromAxisAngle(v.spinAxis, v.spinRate * p271);

                if v275.Y < 0 then
                    local v277 = workspace:Raycast(part.Position + Vector3.new(0, 1, 0), Vector3.new(0, -(v.rest - v275.Y + 2) - 1, 0), u266);

                    if v277 and v276.Position.Y - v.rest <= v277.Position.Y then
                        local Vector3_new_ret2 = Vector3.new(v276.Position.X, v277.Position.Y + v.rest, v276.Position.Z);
                        v276 = v276.Rotation + Vector3_new_ret2;
                        local v278 = Vector3.new(v274.X, 0, v274.Z) * KartConfig.BoulderDebrisImpactFriction;
                        local v279 = -v274.Y;
                        v.carry = Vector3.new(0, 0, 0);
                        v.bounces = v.bounces + 1;

                        if KartConfig.BoulderDebrisMinBounceSpeed < v279 and v.bounces <= KartConfig.BoulderDebrisMaxBounces then
                            v.velocity = v278 + Vector3.new(0, v279 * KartConfig.BoulderDebrisBounce, 0);
                            v.spinAxis = Random_new_ret:NextUnitVector();
                        else
                            v.velocity = v278;
                            v.rolling = true;
                            v.groundY = v277.Position.Y;
                        end;
                    end;
                end;

                part.CFrame = v276;

                if not v.shrinking and u268 > 4 then
                    shrinkAway(v);
                end;
            end;
        end;
    end);
end;

local function burstChunks(p280, p281, p282) -- Line: 1342
    -- upvalues: SnowBoulderParts (copy), ChunkTrail (copy), KartConfig (copy), flashHighlight (copy), simulateChunks (copy)
    local v283 = SnowBoulderParts:Clone();
    v283:PivotTo(p280);
    local v284 = ChunkTrail:GetAttribute("Width") or 4;
    local Random_new_ret = Random.new();
    local v285 = {};

    for _, descendant in v283:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            local Attachment = Instance.new("Attachment");
            Attachment.Position = Vector3.new(0, v284 / 2, 0);
            Attachment.Parent = descendant;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Position = Vector3.new(0, -v284 / 2, 0);
            Attachment2.Parent = descendant;
            local v286 = ChunkTrail:Clone();
            v286.Attachment0 = Attachment;
            v286.Attachment1 = Attachment2;
            v286.Parent = descendant;
            local v287 = descendant.Position - p280.Position;
            local Vector3_new_ret = Vector3.new(v287.X, v287.Y * 0.3, v287.Z);
            local v288;

            if Vector3_new_ret.Magnitude > 0.01 then
                v288 = Vector3_new_ret.Unit;
            else
                v288 = p282;
            end;

            local v289 = {
                part = descendant,
                attachments = { Attachment, Attachment2 },
                carry = p281
            };
            local v290 = p282 * KartConfig.BoulderBurstForward + v288 * KartConfig.BoulderBurstSpeed * Random_new_ret:NextNumber(0.8, 1.2);
            local v291 = KartConfig.BoulderBurstUp * Random_new_ret:NextNumber(0.8, 1.2);
            v289.velocity = v290 + Vector3.new(0, v291, 0);
            v289.spinAxis = Random_new_ret:NextUnitVector();
            v289.spinRate = Random_new_ret:NextNumber(2, 6);
            table.insert(v285, v289);
        end;
    end;

    v283.Parent = workspace;
    flashHighlight(v283);
    simulateChunks(v283, v285);
end;

SnowBurstEvent.OnClientEvent:Connect(function(p292, p293) -- Line: 1388
    -- upvalues: worldOnly (copy), groundPuff (copy), burstChunks (copy)
    local v294;

    if p292 then
        v294 = p292:FindFirstChild("Root");
    else
        v294 = p292;
    end;

    if p292 then
        p292 = p292:FindFirstChild("BoulderCollider");
    end;

    local v295, v296;

    if v294 and p292 then
        p293 = v294.CFrame * CFrame.new(0, p292:GetAttribute("OffsetY") or 0, 0);
        local AssemblyLinearVelocity = v294.AssemblyLinearVelocity;
        v295 = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);
        v296 = p292.Size.X / 2;
    else
        v296 = 6;
        v295 = Vector3.new(0, 0, 0);
    end;

    if (p293.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 400 then
        return;
    end;

    local v297 = workspace:Raycast(p293.Position, Vector3.new(0, -v296 - 20, 0), (worldOnly()));
    local v298;

    if v297 then
        v298 = v297.Position;
    else
        v298 = p293.Position - Vector3.new(0, v296, 0);
    end;

    groundPuff(v298, v296 * 1.2);
    local Vector3_new_ret = Vector3.new(p293.LookVector.X, 0, p293.LookVector.Z);
    burstChunks(p293, v295, Vector3_new_ret.Magnitude <= 0.01 and Vector3.new(0, 0, -1) or Vector3_new_ret.Unit);
end);
local u299 = {};

for _, descendant in SnowBoulderParts:GetDescendants() do
    if descendant:IsA("BasePart") then
        table.insert(u299, descendant);
    end;
end;

local function pileChunks(p300, p301) -- Line: 1421
    -- upvalues: KartConfig (copy), u299 (copy), simulateChunks (copy)
    local Model = Instance.new("Model");
    Model.Name = "SnowPileChunks";
    local Random_new_ret = Random.new();
    local Position = p300.Position;
    local v302 = Position.Y - p301.Y / 2;
    local v303 = math.min(p301.X, p301.Z) / 2 * 0.5;
    local v304 = {};

    for i = 1, KartConfig.SnowPileChunkCount do
        local v305 = u299[Random_new_ret:NextInteger(1, #u299)]:Clone();
        v305.Size = v305.Size * (KartConfig.SnowPileChunkSize * Random_new_ret:NextNumber(0.7, 1.3));
        v305.Anchored = true;
        v305.CanCollide = false;
        v305.CanQuery = false;
        v305.CanTouch = false;
        local v306 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local math_cos_ret = math.cos(v306);
        local math_sin_ret = math.sin(v306);
        local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
        local X = Position.X;
        local v307 = v302 + Random_new_ret:NextNumber(1, p301.Y * 0.5);
        local v308 = Vector3.new(X, v307, Position.Z) + Vector3_new_ret * Random_new_ret:NextNumber(0, v303);
        v305.CFrame = CFrame.new(v308) * CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(0, 6.283185307179586));
        v305.Parent = Model;
        local v309 = {
            part = v305
        };
        local v310 = Vector3_new_ret * KartConfig.SnowPileChunkSpeed * Random_new_ret:NextNumber(0.6, 1.3);
        local v311 = KartConfig.SnowPileChunkUp * Random_new_ret:NextNumber(0.7, 1.3);
        v309.velocity = v310 + Vector3.new(0, v311, 0);
        v309.spinAxis = Random_new_ret:NextUnitVector();
        v309.spinRate = Random_new_ret:NextNumber(4, 10);
        table.insert(v304, v309);
        local _ = i;
    end;

    Model.Parent = workspace;
    simulateChunks(Model, v304);
end;

CollectionService:GetInstanceAddedSignal("SnowPile"):Connect(function(u312) -- Line: 1455, Name: watchPile
    -- upvalues: groundPuff (copy), pileChunks (copy)
    u312:GetAttributeChangedSignal("Smashed"):Connect(function() -- Line: 1456
        -- upvalues: u312 (copy), groundPuff (ref), pileChunks (ref)
        if not u312:GetAttribute("Smashed") then
            return;
        end;

        local BoundingBox, v313 = u312:GetBoundingBox();

        if (BoundingBox.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 400 then
            return;
        end;

        groundPuff(BoundingBox.Position - Vector3.new(0, v313.Y / 2, 0), math.min(v313.X, v313.Z) / 2 * 0.7);
        pileChunks(BoundingBox, v313);
    end);
end);

for _, v in CollectionService:GetTagged("SnowPile") do
    v:GetAttributeChangedSignal("Smashed"):Connect(function() -- Line: 1456
        -- upvalues: v (copy), groundPuff (copy), pileChunks (copy)
        if not v:GetAttribute("Smashed") then
            return;
        end;

        local BoundingBox, v314 = v:GetBoundingBox();

        if (BoundingBox.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 400 then
            return;
        end;

        groundPuff(BoundingBox.Position - Vector3.new(0, v314.Y / 2, 0), math.min(v314.X, v314.Z) / 2 * 0.7);
        pileChunks(BoundingBox, v314);
    end);
end;