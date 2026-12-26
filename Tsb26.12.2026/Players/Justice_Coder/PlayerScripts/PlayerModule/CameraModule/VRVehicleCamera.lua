-- ModuleScript: VRVehicleCamera
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/VRVehicleCamera

-- Decompiled with Potassium's decompiler.

local VRBaseCamera = require(script.Parent:WaitForChild("VRBaseCamera"));
require(script.Parent:WaitForChild("CameraInput"));
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"));
local ZoomController = require(script.Parent:WaitForChild("ZoomController"));
require(script.Parent:WaitForChild("VehicleCamera"));
local VehicleCameraCore = require(script.Parent.VehicleCamera:FindFirstChild("VehicleCameraCore"));
local VehicleCameraConfig = require(script.Parent.VehicleCamera:FindFirstChild("VehicleCameraConfig"));
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
game:GetService("VRService");
local LocalPlayer = Players.LocalPlayer;
local Spring = CameraUtils.Spring;
local mapClamp = CameraUtils.mapClamp;
local _ = CameraUtils.sanitizeAngle;

local function pitchVelocity(p1, p2) -- Line: 35
    local v3 = p2.XVector:Dot(p1);

    return math.abs(v3);
end;

local function yawVelocity(p4, p5) -- Line: 40
    local v6 = p5.YVector:Dot(p4);

    return math.abs(v6);
end;

local u7 = 0.016666666666666666;
local u8 = setmetatable({}, VRBaseCamera);
u8.__index = u8;

function u8.new() -- Line: 48
    -- upvalues: VRBaseCamera (copy), u8 (copy), RunService (copy), u7 (ref)
    local v9 = VRBaseCamera.new();
    local v10 = setmetatable(v9, u8);
    v10:Reset();
    RunService.Stepped:Connect(function(p11, p12) -- Line: 53
        -- upvalues: u7 (ref)
        u7 = p12;
    end);

    return v10;
end;

function u8.Reset(p13) -- Line: 60
    -- upvalues: VehicleCameraCore (copy), Spring (copy), VehicleCameraConfig (copy), CameraUtils (copy)
    p13.vehicleCameraCore = VehicleCameraCore.new(p13:GetSubjectCFrame());
    p13.pitchSpring = Spring.new(0, -math.rad(VehicleCameraConfig.pitchBaseAngle));
    p13.yawSpring = Spring.new(0, 0);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v14;

    if workspace_CurrentCamera then
        v14 = workspace_CurrentCamera.CameraSubject;
    else
        v14 = workspace_CurrentCamera;
    end;

    assert(workspace_CurrentCamera, "VRVehicleCamera initialization error");
    assert(v14);
    assert(v14:IsA("VehicleSeat"));
    local ConnectedParts = v14:GetConnectedParts(true);
    local LooseBoundingSphere, v15 = CameraUtils.getLooseBoundingSphere(ConnectedParts);
    p13.assemblyRadius = math.max(v15, 0.001);
    p13.assemblyOffset = v14.CFrame:Inverse() * LooseBoundingSphere;
    p13.lastCameraFocus = nil;
    p13:_StepInitialZoom();
end;

function u8._StepInitialZoom(p16) -- Line: 85
    -- upvalues: ZoomController (copy), VehicleCameraConfig (copy)
    local ZoomRadius = ZoomController.GetZoomRadius();
    p16:SetCameraToSubjectDistance((math.max(ZoomRadius, p16.assemblyRadius * VehicleCameraConfig.initialZoomRadiusMul)));
end;

function u8._GetThirdPersonLocalOffset(p17) -- Line: 92
    -- upvalues: VehicleCameraConfig (copy)
    return p17.assemblyOffset + Vector3.new(0, p17.assemblyRadius * VehicleCameraConfig.verticalCenterOffset, 0);
end;

function u8._GetFirstPersonLocalOffset(p18: table, p19) -- Line: 96
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;

    if Character and Character.Parent then
        local Head = Character:FindFirstChild("Head");

        if Head and Head:IsA("BasePart") then
            return p19:Inverse() * Head.Position;
        end;
    end;

    return p18:_GetThirdPersonLocalOffset();
end;

function u8.Update(p20) -- Line: 110
    -- upvalues: u7 (ref), mapClamp (copy), LocalPlayer (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v21;

    if workspace_CurrentCamera then
        v21 = workspace_CurrentCamera.CameraSubject;
    else
        v21 = workspace_CurrentCamera;
    end;

    local vehicleCameraCore = p20.vehicleCameraCore;
    assert(workspace_CurrentCamera);
    assert(v21);
    assert(v21:IsA("VehicleSeat"));
    local v22 = u7;
    u7 = 0;
    local SubjectCFrame = p20:GetSubjectCFrame();
    local SubjectVelocity = p20:GetSubjectVelocity();
    local SubjectRotVelocity = p20:GetSubjectRotVelocity();
    local v23 = SubjectVelocity:Dot(SubjectCFrame.ZVector);
    math.abs(v23);
    local v24 = SubjectCFrame.YVector:Dot(SubjectRotVelocity);
    local math_abs_ret = math.abs(v24);
    local v25 = SubjectCFrame.XVector:Dot(SubjectRotVelocity);
    local math_abs_ret2 = math.abs(v25);
    local v26 = p20:StepZoom();
    local v27 = mapClamp(v26, 0.5, p20.assemblyRadius, 1, 0);
    local v28 = p20:_GetThirdPersonLocalOffset():Lerp(p20:_GetFirstPersonLocalOffset(SubjectCFrame), v27);
    vehicleCameraCore:setTransform(SubjectCFrame);
    local v29 = vehicleCameraCore:step(v22, math_abs_ret2, math_abs_ret, v27);
    p20:UpdateFadeFromBlack(v22);

    if p20:IsInFirstPerson() then
        local Unit = Vector3.new(v29.LookVector.X, 0, v29.LookVector.Z).Unit;
        local CFrame_new_ret = CFrame.new(v29.Position, Unit);
        local v30 = CFrame.new(SubjectCFrame * v28) * CFrame_new_ret;
        local v31 = v30 * CFrame.new(0, 0, v26);
        p20:StartVREdgeBlur(LocalPlayer);

        return v31, v30;
    end;

    local v32 = CFrame.new(SubjectCFrame * v28) * v29;
    local v33 = v32 * CFrame.new(0, 0, v26);

    if not p20.lastCameraFocus then
        p20.lastCameraFocus = v32;
        p20.needsReset = true;
    end;

    local v34 = v32.Position - workspace_CurrentCamera.CFrame.Position;
    local magnitude = v34.magnitude;

    if v34.Unit:Dot(workspace_CurrentCamera.CFrame.LookVector) > 0.56 and (magnitude < 200 and not p20.needsReset) then
        v32 = p20.lastCameraFocus;
        local p = v32.p;
        local CameraLookVector = p20:GetCameraLookVector();
        local v35 = p20:CalculateNewLookVectorFromArg(Vector3.new(CameraLookVector.X, 0, CameraLookVector.Z).Unit, Vector2.new(0, 0));
        v33 = CFrame.new(p - v26 * v35, p);
    else
        p20.currentSubjectDistance = 16;
        p20.lastCameraFocus = p20:GetVRFocus(SubjectCFrame.Position, v22);
        p20.needsReset = false;
        p20:StartFadeFromBlack();
        p20:ResetZoom();
    end;

    p20:UpdateEdgeBlur(LocalPlayer, v22);

    return v33, v32;
end;

function u8.EnterFirstPerson(p36) -- Line: 203
    p36.inFirstPerson = true;
    p36:UpdateMouseBehavior();
end;

function u8.LeaveFirstPerson(p37) -- Line: 208
    p37.inFirstPerson = false;
    p37:UpdateMouseBehavior();
end;

return u8;