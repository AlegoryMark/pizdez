-- ModuleScript: VRCamera
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/VRCamera

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local VRService = game:GetService("VRService");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local CameraInput = require(script.Parent:WaitForChild("CameraInput"));
require(script.Parent:WaitForChild("CameraUtils"));
local VRBaseCamera = require(script.Parent:WaitForChild("VRBaseCamera"));
local u1 = setmetatable({}, VRBaseCamera);
u1.__index = u1;
local success, result = pcall(function() -- Line: 26
    return UserSettings():IsUserFeatureEnabled("UserFlagEnableVRUpdate3");
end);
local u2 = success and result;

function u1.new() -- Line: 32
    -- upvalues: VRBaseCamera (copy), u1 (copy)
    local v3 = VRBaseCamera.new();
    local v4 = setmetatable(v3, u1);
    v4.lastUpdate = tick();
    v4:Reset();

    return v4;
end;

function u1.Reset(p5) -- Line: 41
    p5.needsReset = true;
    p5.needsBlackout = true;
    p5.motionDetTime = 0;
    p5.blackOutTimer = 0;
    p5.lastCameraResetPosition = nil;
    p5.stepRotateTimeout = 0;
    p5.cameraOffsetRotation = 0;
    p5.cameraOffsetRotationDiscrete = 0;
end;

function u1.Update(p6, p7) -- Line: 52
    -- upvalues: Players (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local Focus = workspace_CurrentCamera.Focus;
    local LocalPlayer = Players.LocalPlayer;
    p6:GetHumanoid();
    local _ = workspace_CurrentCamera.CameraSubject;

    if p6.lastUpdate == nil or p7 > 1 then
        p6.lastCameraTransform = nil;
    end;

    p6:StepZoom();
    p6:UpdateFadeFromBlack(p7);
    p6:UpdateEdgeBlur(LocalPlayer, p7);
    local lastSubjectPosition = p6.lastSubjectPosition;
    local SubjectPosition = p6:GetSubjectPosition();

    if p6.needsBlackout then
        p6:StartFadeFromBlack();
        local math_clamp_ret = math.clamp(p7, 0.0001, 0.1);
        p6.blackOutTimer = p6.blackOutTimer + math_clamp_ret;

        if p6.blackOutTimer > 0.1 and game:IsLoaded() then
            p6.needsBlackout = false;
            p6.needsReset = true;
        end;
    end;

    if SubjectPosition and (LocalPlayer and workspace_CurrentCamera) then
        local VRFocus = p6:GetVRFocus(SubjectPosition, p7);

        if p6:IsInFirstPerson() then
            CFrame2, Focus = p6:UpdateFirstPersonTransform(p7, CFrame2, VRFocus, lastSubjectPosition, SubjectPosition);
        else
            CFrame2, Focus = p6:UpdateThirdPersonTransform(p7, CFrame2, VRFocus, lastSubjectPosition, SubjectPosition);
        end;

        p6.lastCameraTransform = CFrame2;
        p6.lastCameraFocus = Focus;
    end;

    p6.lastUpdate = tick();

    return CFrame2, Focus;
end;

function u1.UpdateFirstPersonTransform(p8, p9, p10, p11, p12, p13) -- Line: 105
    -- upvalues: Players (copy), CameraInput (copy), u2 (ref), UserGameSettings (copy)
    if p8.needsReset then
        p8:StartFadeFromBlack();
        p8.needsReset = false;
        p8.stepRotateTimeout = 0.25;
        p8.VRCameraFocusFrozen = true;
        p8.cameraOffsetRotation = 0;
        p8.cameraOffsetRotationDiscrete = 0;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if (p12 - p13).magnitude > 0.01 then
        p8:StartVREdgeBlur(LocalPlayer);
    end;

    local p = p11.p;
    local CameraLookVector = p8:GetCameraLookVector();
    local Unit = Vector3.new(CameraLookVector.X, 0, CameraLookVector.Z).Unit;

    if p8.stepRotateTimeout > 0 then
        p8.stepRotateTimeout = p8.stepRotateTimeout - p9;
    end;

    local Rotation = CameraInput.getRotation();
    local v14 = 0;

    if u2 and UserGameSettings.VRSmoothRotationEnabled then
        v14 = Rotation.X;
    elseif p8.stepRotateTimeout <= 0 and math.abs(Rotation.X) > 0.03 then
        v14 = Rotation.X < 0 and -0.5 or 0.5;
        p8.needsReset = true;
    end;

    local v15 = p8:CalculateNewLookVectorFromArg(Unit, Vector2.new(v14, 0));

    return CFrame.new(p - 0.5 * v15, p), p11;
end;

function u1.UpdateThirdPersonTransform(p16, p17, p18, p19, p20, p21) -- Line: 151
    -- upvalues: Players (copy), CameraInput (copy), u2 (ref), UserGameSettings (copy), VRService (copy)
    local CameraToSubjectDistance = p16:GetCameraToSubjectDistance();
    local v22 = CameraToSubjectDistance < 0.5 and 0.5 or CameraToSubjectDistance;

    if p20 ~= nil and p16.lastCameraFocus ~= nil then
        local MoveVector = require(Players.LocalPlayer:WaitForChild("PlayerScripts").PlayerModule:WaitForChild("ControlModule")):GetMoveVector();
        local v23 = (p20 - p21).magnitude > 0.01 and true or MoveVector.magnitude > 0.01;

        if v23 then
            p16.motionDetTime = 0.1;
        end;

        p16.motionDetTime = p16.motionDetTime - p17;

        if (p16.motionDetTime > 0 and true or v23) and not p16.needsReset then
            local lastCameraFocus = p16.lastCameraFocus;
            p16.VRCameraFocusFrozen = true;

            return p18, lastCameraFocus;
        end;

        local v24 = p16.lastCameraResetPosition == nil and true or (p21 - p16.lastCameraResetPosition).Magnitude > 1;
        local Rotation = CameraInput.getRotation();
        local v25 = u2 and Rotation ~= Vector2.new();
        local v26 = false;

        if v25 and Rotation.X ~= 0 then
            local v27 = p16.cameraOffsetRotation + Rotation.X;

            if v27 < -3.141592653589793 then
                v27 = 3.141592653589793 - (v27 + 3.141592653589793);
            elseif v27 > 3.141592653589793 then
                v27 = -3.141592653589793 + (v27 - 3.141592653589793);
            end;

            p16.cameraOffsetRotation = math.clamp(v27, -3.141592653589793, 3.141592653589793);

            if UserGameSettings.VRSmoothRotationEnabled then
                p16.cameraOffsetRotationDiscrete = p16.cameraOffsetRotation;
                local Humanoid = p16:GetHumanoid();
                local v28 = Humanoid.Torso and Humanoid.Torso.CFrame.lookVector or Vector3.new(1, 0, 0);
                local Vector3_new_ret = Vector3.new(v28.X, 0, v28.Z);
                local v29 = p19.Position - Vector3_new_ret * v22;
                local Vector3_new_ret2 = Vector3.new(p19.Position.X, v29.Y, p19.Position.Z);
                local v30 = Vector3_new_ret2 - (CFrame.new(v29, Vector3_new_ret2) * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), p16.cameraOffsetRotationDiscrete)).LookVector * (Vector3_new_ret2 - v29).Magnitude;
                p18 = CFrame.new(v30, Vector3_new_ret2);
            else
                local math_floor_ret = math.floor(p16.cameraOffsetRotation * 12 / 12);

                if math_floor_ret ~= p16.cameraOffsetRotationDiscrete then
                    p16.cameraOffsetRotationDiscrete = math_floor_ret;
                    v26 = true;
                end;
            end;
        end;

        if p16.VRCameraFocusFrozen and v24 or (p16.needsReset or v26) then
            if not v26 then
                p16.cameraOffsetRotationDiscrete = 0;
                p16.cameraOffsetRotation = 0;
            end;

            VRService:RecenterUserHeadCFrame();
            p16.VRCameraFocusFrozen = false;
            p16.needsReset = false;
            p16.lastCameraResetPosition = p21;
            p16:ResetZoom();
            p16:StartFadeFromBlack();
            local Humanoid = p16:GetHumanoid();
            local v31 = Humanoid.Torso and Humanoid.Torso.CFrame.lookVector or Vector3.new(1, 0, 0);
            local Vector3_new_ret = Vector3.new(v31.X, 0, v31.Z);
            local v32 = p19.Position - Vector3_new_ret * v22;
            local Vector3_new_ret2 = Vector3.new(p19.Position.X, v32.Y, p19.Position.Z);

            if u2 and p16.cameraOffsetRotation ~= 0 then
                v32 = Vector3_new_ret2 - (CFrame.new(v32, Vector3_new_ret2) * CFrame.fromAxisAngle(Vector3.new(0, 1, 0), p16.cameraOffsetRotationDiscrete)).LookVector * (Vector3_new_ret2 - v32).Magnitude;
            end;

            p18 = CFrame.new(v32, Vector3_new_ret2);
        end;
    end;

    return p18, p19;
end;

function u1.EnterFirstPerson(p33) -- Line: 264
    p33.inFirstPerson = true;
    p33:UpdateMouseBehavior();
end;

function u1.LeaveFirstPerson(p34) -- Line: 269
    p34.inFirstPerson = false;
    p34.needsReset = true;
    p34:UpdateMouseBehavior();

    if p34.VRBlur then
        p34.VRBlur.Visible = false;
    end;
end;

return u1;