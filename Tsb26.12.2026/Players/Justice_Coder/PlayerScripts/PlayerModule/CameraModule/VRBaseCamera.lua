-- ModuleScript: VRBaseCamera
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/VRBaseCamera

-- Decompiled with Potassium's decompiler.

local VRService = game:GetService("VRService");
local CameraInput = require(script.Parent:WaitForChild("CameraInput"));
local ZoomController = require(script.Parent:WaitForChild("ZoomController"));
local LocalPlayer = game:GetService("Players").LocalPlayer;
local Lighting = game:GetService("Lighting");
local RunService = game:GetService("RunService");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local success, result = pcall(function() -- Line: 29
    return UserSettings():IsUserFeatureEnabled("UserVRApplyHeadScaleToHandPositions");
end);
local u1 = success and result;
local BaseCamera = require(script.Parent:WaitForChild("BaseCamera"));
local u2 = setmetatable({}, BaseCamera);
u2.__index = u2;

function u2.new() -- Line: 40
    -- upvalues: BaseCamera (copy), u2 (copy), LocalPlayer (copy)
    local v3 = BaseCamera.new();
    local v4 = setmetatable(v3, u2);
    v4.defaultDistance = 7;
    v4.defaultSubjectDistance = math.clamp(v4.defaultDistance, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);
    v4.currentSubjectDistance = math.clamp(v4.defaultDistance, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);
    v4.VRFadeResetTimer = 0;
    v4.VREdgeBlurTimer = 0;
    v4.gamepadResetConnection = nil;
    v4.needsReset = true;

    return v4;
end;

function u2.GetModuleName(p5) -- Line: 59
    return "VRBaseCamera";
end;

function u2.GamepadZoomPress(p6) -- Line: 63
    if p6:GetCameraToSubjectDistance() > 3.5 then
        p6:SetCameraToSubjectDistance(0);
        p6.currentSubjectDistance = 0;
    else
        p6:SetCameraToSubjectDistance(7);
        p6.currentSubjectDistance = 7;
    end;

    p6:GamepadReset();
    p6:ResetZoom();
end;

function u2.GamepadReset(p7) -- Line: 78
    p7.needsReset = true;
end;

function u2.ResetZoom(p8) -- Line: 82
    -- upvalues: ZoomController (copy)
    ZoomController.SetZoomParameters(p8.currentSubjectDistance, 0);
    ZoomController.ReleaseSpring();
end;

function u2.OnEnable(u9: table, p10: boolean) -- Line: 87
    -- upvalues: CameraInput (copy), LocalPlayer (copy), Lighting (copy)
    if p10 then
        u9.gamepadResetConnection = CameraInput.gamepadReset:Connect(function() -- Line: 89
            -- upvalues: u9 (copy)
            u9:GamepadReset();
        end);

        return;
    end;

    if u9.inFirstPerson then
        u9:GamepadZoomPress();
    end;

    if u9.gamepadResetConnection then
        u9.gamepadResetConnection:Disconnect();
        u9.gamepadResetConnection = nil;
    end;

    u9.VREdgeBlurTimer = 0;
    u9:UpdateEdgeBlur(LocalPlayer, 1);
    local VRFade = Lighting:FindFirstChild("VRFade");

    if VRFade then
        VRFade.Brightness = 0;
    end;
end;

function u2.UpdateDefaultSubjectDistance(p11) -- Line: 113
    -- upvalues: LocalPlayer (copy)
    p11.defaultSubjectDistance = math.clamp(7, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);
end;

function u2.GetCameraToSubjectDistance(p12) -- Line: 118
    return p12.currentSubjectDistance;
end;

function u2.SetCameraToSubjectDistance(p13: table, p14: number) -- Line: 123
    -- upvalues: LocalPlayer (copy), ZoomController (copy)
    local currentSubjectDistance = p13.currentSubjectDistance;
    local math_clamp_ret = math.clamp(p14, 0, LocalPlayer.CameraMaxZoomDistance);

    if math_clamp_ret < 1 then
        p13.currentSubjectDistance = 0.5;

        if not p13.inFirstPerson then
            p13:EnterFirstPerson();
        end;
    else
        p13.currentSubjectDistance = math_clamp_ret;

        if p13.inFirstPerson then
            p13:LeaveFirstPerson();
        end;
    end;

    ZoomController.SetZoomParameters(p13.currentSubjectDistance, (math.sign(p14 - currentSubjectDistance)));

    return p13.currentSubjectDistance;
end;

function u2.GetVRFocus(p15, p16, p17) -- Line: 147
    local v18 = p15.lastCameraFocus or p16;
    local x = p15.cameraTranslationConstraints.x;
    local math_min_ret = math.min(1, p15.cameraTranslationConstraints.y + p17);
    p15.cameraTranslationConstraints = Vector3.new(x, math_min_ret, p15.cameraTranslationConstraints.z);
    local CameraHeight = p15:GetCameraHeight();
    local Vector3_new_ret = Vector3.new(0, CameraHeight, 0);

    return CFrame.new(Vector3.new(p16.x, v18.y, p16.z):Lerp(p16 + Vector3_new_ret, p15.cameraTranslationConstraints.y));
end;

function u2.StartFadeFromBlack(p19) -- Line: 163
    -- upvalues: UserGameSettings (copy), Lighting (copy)
    if UserGameSettings.VignetteEnabled == false then
        return;
    end;

    local VRFade = Lighting:FindFirstChild("VRFade");

    if not VRFade then
        VRFade = Instance.new("ColorCorrectionEffect");
        VRFade.Name = "VRFade";
        VRFade.Parent = Lighting;
    end;

    VRFade.Brightness = -1;
    p19.VRFadeResetTimer = 0.1;
end;

function u2.UpdateFadeFromBlack(p20: table, p21: number) -- Line: 178
    -- upvalues: Lighting (copy)
    local VRFade = Lighting:FindFirstChild("VRFade");

    if p20.VRFadeResetTimer > 0 then
        p20.VRFadeResetTimer = math.max(p20.VRFadeResetTimer - p21, 0);
        local VRFade2 = Lighting:FindFirstChild("VRFade");

        if VRFade2 and VRFade2.Brightness < 0 then
            VRFade2.Brightness = math.min(VRFade2.Brightness + p21 * 10, 0);
        end;
    elseif VRFade then
        VRFade.Brightness = 0;
    end;
end;

function u2.StartVREdgeBlur(p22, p23) -- Line: 194
    -- upvalues: UserGameSettings (copy), RunService (copy), VRService (copy), u1 (ref)
    if UserGameSettings.VignetteEnabled == false then
        return;
    end;

    local VRBlurPart = workspace.CurrentCamera:FindFirstChild("VRBlurPart");

    if not VRBlurPart then
        VRBlurPart = Instance.new("Part");
        VRBlurPart.Name = "VRBlurPart";
        VRBlurPart.Parent = workspace.CurrentCamera;
        VRBlurPart.CanTouch = false;
        VRBlurPart.CanCollide = false;
        VRBlurPart.CanQuery = false;
        VRBlurPart.Anchored = true;
        VRBlurPart.Size = Vector3.new(0.44, 0.47, 1);
        VRBlurPart.Transparency = 1;
        VRBlurPart.CastShadow = false;
        RunService.RenderStepped:Connect(function(p24) -- Line: 214
            -- upvalues: VRService (ref), u1 (ref), VRBlurPart (ref)
            local UserCFrame = VRService:GetUserCFrame(Enum.UserCFrame.Head);

            if not u1 then
                local v25 = workspace.Camera.CFrame * UserCFrame;
                VRBlurPart.CFrame = v25 * CFrame.Angles(0, 3.141592653589793, 0) + v25.LookVector * 1.05;

                return;
            end;

            local v26 = workspace.CurrentCamera.CFrame * (CFrame.new(UserCFrame.p * workspace.CurrentCamera.HeadScale) * (UserCFrame - UserCFrame.p));
            VRBlurPart.CFrame = v26 * CFrame.Angles(0, 3.141592653589793, 0) + v26.LookVector * (1.05 * workspace.CurrentCamera.HeadScale);
            VRBlurPart.Size = Vector3.new(0.44, 0.47, 1) * workspace.CurrentCamera.HeadScale;
        end);
    end;

    local VRBlurScreen = p23.PlayerGui:FindFirstChild("VRBlurScreen");
    local v27;

    if VRBlurScreen then
        v27 = VRBlurScreen:FindFirstChild("VRBlur");
    else
        v27 = nil;
    end;

    if not v27 then
        local v28 = VRBlurScreen or (Instance.new("SurfaceGui") or Instance.new("ScreenGui"));
        v28.Name = "VRBlurScreen";
        v28.Parent = p23.PlayerGui;
        v28.Adornee = VRBlurPart;
        v27 = Instance.new("ImageLabel");
        v27.Name = "VRBlur";
        v27.Parent = v28;
        v27.Image = "rbxasset://textures/ui/VR/edgeBlur.png";
        v27.AnchorPoint = Vector2.new(0.5, 0.5);
        v27.Position = UDim2.new(0.5, 0, 0.5, 0);
        v27.Size = UDim2.fromScale(workspace.CurrentCamera.ViewportSize.X * 2.3 / 512, workspace.CurrentCamera.ViewportSize.Y * 2.3 / 512);
        v27.BackgroundTransparency = 1;
        v27.Active = true;
        v27.ScaleType = Enum.ScaleType.Stretch;
    end;

    v27.Visible = true;
    v27.ImageTransparency = 0;
    p22.VREdgeBlurTimer = 0.14;
end;

function u2.UpdateEdgeBlur(p29, p30, p31) -- Line: 268
    local VRBlurScreen = p30.PlayerGui:FindFirstChild("VRBlurScreen");
    local v32;

    if VRBlurScreen then
        v32 = VRBlurScreen:FindFirstChild("VRBlur");
    else
        v32 = nil;
    end;

    if v32 then
        if p29.VREdgeBlurTimer > 0 then
            p29.VREdgeBlurTimer = p29.VREdgeBlurTimer - p31;
            local VRBlurScreen2 = p30.PlayerGui:FindFirstChild("VRBlurScreen");
            local v33 = VRBlurScreen2 and VRBlurScreen2:FindFirstChild("VRBlur");

            if v33 then
                v33.ImageTransparency = 1 - math.clamp(p29.VREdgeBlurTimer, 0.01, 0.14) * 7.142857142857142;
            end;
        else
            v32.Visible = false;
        end;
    end;
end;

function u2.GetCameraHeight(p34) -- Line: 293
    return p34.inFirstPerson and 0 or 0.25881904510252074 * p34.currentSubjectDistance;
end;

function u2.GetSubjectCFrame(p35) -- Line: 300
    -- upvalues: BaseCamera (copy)
    local SubjectCFrame = BaseCamera.GetSubjectCFrame(p35);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CameraSubject;
    end;

    if not workspace_CurrentCamera then
        return SubjectCFrame;
    end;

    if workspace_CurrentCamera:IsA("Humanoid") and (workspace_CurrentCamera:GetState() == Enum.HumanoidStateType.Dead and workspace_CurrentCamera == p35.lastSubject) then
        SubjectCFrame = p35.lastSubjectCFrame;
    end;

    if SubjectCFrame then
        p35.lastSubjectCFrame = SubjectCFrame;
    end;

    return SubjectCFrame;
end;

function u2.GetSubjectPosition(p36) -- Line: 326
    -- upvalues: BaseCamera (copy)
    local SubjectPosition = BaseCamera.GetSubjectPosition(p36);
    local CurrentCamera = game.Workspace.CurrentCamera;

    if CurrentCamera then
        CurrentCamera = CurrentCamera.CameraSubject;
    end;

    if not CurrentCamera then
        return nil;
    end;

    if CurrentCamera:IsA("Humanoid") then
        if CurrentCamera:GetState() == Enum.HumanoidStateType.Dead and CurrentCamera == p36.lastSubject then
            SubjectPosition = p36.lastSubjectPosition;
        end;
    elseif CurrentCamera:IsA("VehicleSeat") then
        SubjectPosition = CurrentCamera.CFrame.p + CurrentCamera.CFrame:vectorToWorldSpace(Vector3.new(0, 4, 0));
    end;

    p36.lastSubjectPosition = SubjectPosition;

    return SubjectPosition;
end;

return u2;