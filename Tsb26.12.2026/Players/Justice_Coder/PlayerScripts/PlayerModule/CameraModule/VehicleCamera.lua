-- ModuleScript: VehicleCamera
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/VehicleCamera

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"));
local CameraInput = require(script.Parent:WaitForChild("CameraInput"));
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"));
local ZoomController = require(script.Parent:WaitForChild("ZoomController"));
local VehicleCameraCore = require(script:WaitForChild("VehicleCameraCore"));
local VehicleCameraConfig = require(script:WaitForChild("VehicleCameraConfig"));
local LocalPlayer = Players.LocalPlayer;
local _ = CameraUtils.map;
local Spring = CameraUtils.Spring;
local mapClamp = CameraUtils.mapClamp;
local sanitizeAngle = CameraUtils.sanitizeAngle;

local function pitchVelocity(p1, p2) -- Line: 26
    local v3 = p2.XVector:Dot(p1);

    return math.abs(v3);
end;

local function yawVelocity(p4, p5) -- Line: 31
    local v6 = p5.YVector:Dot(p4);

    return math.abs(v6);
end;

local u7 = 0.016666666666666666;
RunService.Stepped:Connect(function(p8, p9) -- Line: 37
    -- upvalues: u7 (ref)
    u7 = p9;
end);
local u10 = setmetatable({}, BaseCamera);
u10.__index = u10;

function u10.new() -- Line: 44
    -- upvalues: BaseCamera (copy), u10 (copy)
    local v11 = BaseCamera.new();
    local v12 = setmetatable(v11, u10);
    v12:Reset();

    return v12;
end;

function u10.Reset(p13) -- Line: 50
    -- upvalues: VehicleCameraCore (copy), Spring (copy), VehicleCameraConfig (copy), CameraUtils (copy)
    p13.vehicleCameraCore = VehicleCameraCore.new(p13:GetSubjectCFrame());
    p13.pitchSpring = Spring.new(0, -math.rad(VehicleCameraConfig.pitchBaseAngle));
    p13.yawSpring = Spring.new(0, 0);
    p13.lastPanTick = 0;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v14;

    if workspace_CurrentCamera then
        v14 = workspace_CurrentCamera.CameraSubject;
    else
        v14 = workspace_CurrentCamera;
    end;

    assert(workspace_CurrentCamera);
    assert(v14);
    assert(v14:IsA("VehicleSeat"));
    local ConnectedParts = v14:GetConnectedParts(true);
    local LooseBoundingSphere, v15 = CameraUtils.getLooseBoundingSphere(ConnectedParts);
    p13.assemblyRadius = math.max(v15, 0.001);
    p13.assemblyOffset = v14.CFrame:Inverse() * LooseBoundingSphere;
    p13:_StepInitialZoom();
end;

function u10._StepInitialZoom(p16) -- Line: 74
    -- upvalues: ZoomController (copy), VehicleCameraConfig (copy)
    local ZoomRadius = ZoomController.GetZoomRadius();
    p16:SetCameraToSubjectDistance((math.max(ZoomRadius, p16.assemblyRadius * VehicleCameraConfig.initialZoomRadiusMul)));
end;

function u10._StepRotation(p17, p18, p19) -- Line: 81
    -- upvalues: CameraInput (copy), sanitizeAngle (copy), VehicleCameraConfig (copy), mapClamp (copy)
    local yawSpring = p17.yawSpring;
    local pitchSpring = p17.pitchSpring;
    local Rotation = CameraInput.getRotation(true);
    local v20 = -Rotation.Y;
    yawSpring.pos = sanitizeAngle(yawSpring.pos + -Rotation.X);
    pitchSpring.pos = sanitizeAngle((math.clamp(pitchSpring.pos + v20, -1.3962634015954636, 1.3962634015954636)));

    if CameraInput.getRotationActivated() then
        p17.lastPanTick = os.clock();
    end;

    local v21 = -math.rad(VehicleCameraConfig.pitchBaseAngle);
    local math_rad_ret = math.rad(VehicleCameraConfig.pitchDeadzoneAngle);

    if os.clock() - p17.lastPanTick > VehicleCameraConfig.autocorrectDelay then
        local v22 = mapClamp(p19, VehicleCameraConfig.autocorrectMinCarSpeed, VehicleCameraConfig.autocorrectMaxCarSpeed, 0, VehicleCameraConfig.autocorrectResponse);
        yawSpring.freq = v22;
        pitchSpring.freq = v22;

        if yawSpring.freq < 0.001 then
            yawSpring.vel = 0;
        end;

        if pitchSpring.freq < 0.001 then
            pitchSpring.vel = 0;
        end;

        local v23 = sanitizeAngle(v21 - pitchSpring.pos);

        if math.abs(v23) <= math_rad_ret then
            pitchSpring.goal = pitchSpring.pos;
        else
            pitchSpring.goal = v21;
        end;
    else
        yawSpring.freq = 0;
        yawSpring.vel = 0;
        pitchSpring.freq = 0;
        pitchSpring.vel = 0;
        pitchSpring.goal = v21;
    end;

    return CFrame.fromEulerAnglesYXZ(pitchSpring:step(p18), yawSpring:step(p18), 0);
end;

function u10._GetThirdPersonLocalOffset(p24) -- Line: 144
    -- upvalues: VehicleCameraConfig (copy)
    return p24.assemblyOffset + Vector3.new(0, p24.assemblyRadius * VehicleCameraConfig.verticalCenterOffset, 0);
end;

function u10._GetFirstPersonLocalOffset(p25: table, p26) -- Line: 148
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character and Character.Parent then
        local Head = Character:FindFirstChild("Head");

        if Head and Head:IsA("BasePart") then
            return p26:Inverse() * Head.Position;
        end;
    end;

    return p25:_GetThirdPersonLocalOffset();
end;

function u10.Update(p27) -- Line: 162
    -- upvalues: u7 (ref), mapClamp (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v28;

    if workspace_CurrentCamera then
        v28 = workspace_CurrentCamera.CameraSubject;
    else
        v28 = workspace_CurrentCamera;
    end;

    local vehicleCameraCore = p27.vehicleCameraCore;
    assert(workspace_CurrentCamera);
    assert(v28);
    assert(v28:IsA("VehicleSeat"));
    local v29 = u7;
    u7 = 0;
    local SubjectCFrame = p27:GetSubjectCFrame();
    local SubjectVelocity = p27:GetSubjectVelocity();
    local SubjectRotVelocity = p27:GetSubjectRotVelocity();
    local v30 = SubjectVelocity:Dot(SubjectCFrame.ZVector);
    local math_abs_ret = math.abs(v30);
    local v31 = SubjectCFrame.YVector:Dot(SubjectRotVelocity);
    local math_abs_ret2 = math.abs(v31);
    local v32 = SubjectCFrame.XVector:Dot(SubjectRotVelocity);
    local math_abs_ret3 = math.abs(v32);
    local v33 = p27:StepZoom();
    local v34 = p27:_StepRotation(v29, math_abs_ret);
    local v35 = mapClamp(v33, 0.5, p27.assemblyRadius, 1, 0);
    local v36 = p27:_GetThirdPersonLocalOffset():Lerp(p27:_GetFirstPersonLocalOffset(SubjectCFrame), v35);
    vehicleCameraCore:setTransform(SubjectCFrame);
    local v37 = vehicleCameraCore:step(v29, math_abs_ret3, math_abs_ret2, v35);
    local v38 = CFrame.new(SubjectCFrame * v36) * v37 * v34;

    return v38 * CFrame.new(0, 0, v33), v38;
end;

function u10.ApplyVRTransform(p39) -- Line: 207
end;

function u10.EnterFirstPerson(p40) -- Line: 211
    p40.inFirstPerson = true;
    p40:UpdateMouseBehavior();
end;

function u10.LeaveFirstPerson(p41) -- Line: 216
    p41.inFirstPerson = false;
    p41:UpdateMouseBehavior();
end;

return u10;