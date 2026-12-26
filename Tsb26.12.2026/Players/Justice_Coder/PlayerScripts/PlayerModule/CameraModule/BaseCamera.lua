-- ModuleScript: BaseCamera
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/BaseCamera

-- Decompiled with Potassium's decompiler.

Vector2.new(0.2617993877991494, 0);
Vector2.new(0.7853981633974483, 0);
Vector2.new(0, 0);
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"));
local ZoomController = require(script.Parent:WaitForChild("ZoomController"));
local CameraToggleStateController = require(script.Parent:WaitForChild("CameraToggleStateController"));
local CameraInput = require(script.Parent:WaitForChild("CameraInput"));
local CameraUI = require(script.Parent:WaitForChild("CameraUI"));
local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
game:GetService("StarterGui");
local VRService = game:GetService("VRService");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local LocalPlayer = Players.LocalPlayer;
local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 63
    -- upvalues: u1 (copy), LocalPlayer (copy), UserGameSettings (copy)
    local u2 = setmetatable({}, u1);
    u2.FIRST_PERSON_DISTANCE_THRESHOLD = 1;
    u2.cameraType = nil;
    u2.cameraMovementMode = nil;
    u2.lastCameraTransform = nil;
    u2.lastUserPanCamera = tick();
    u2.humanoidRootPart = nil;
    u2.humanoidCache = {};
    u2.lastSubject = nil;
    u2.lastSubjectPosition = Vector3.new(0, 5, 0);
    u2.lastSubjectCFrame = CFrame.new(u2.lastSubjectPosition);
    u2.defaultSubjectDistance = math.clamp(12.5, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);
    u2.currentSubjectDistance = math.clamp(12.5, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);
    u2.inFirstPerson = false;
    u2.inMouseLockedMode = false;
    u2.portraitMode = false;
    u2.isSmallTouchScreen = false;
    u2.resetCameraAngle = true;
    u2.enabled = false;
    u2.PlayerGui = nil;
    u2.cameraChangedConn = nil;
    u2.viewportSizeChangedConn = nil;
    u2.shouldUseVRRotation = false;
    u2.VRRotationIntensityAvailable = false;
    u2.lastVRRotationIntensityCheckTime = 0;
    u2.lastVRRotationTime = 0;
    u2.vrRotateKeyCooldown = {};
    u2.cameraTranslationConstraints = Vector3.new(1, 1, 1);
    u2.humanoidJumpOrigin = nil;
    u2.trackingHumanoid = nil;
    u2.cameraFrozen = false;
    u2.subjectStateChangedConn = nil;
    u2.gamepadZoomPressConnection = nil;
    u2.mouseLockOffset = Vector3.new(0, 0, 0);

    if LocalPlayer.Character then
        u2:OnCharacterAdded(LocalPlayer.Character);
    end;

    LocalPlayer.CharacterAdded:Connect(function(p3) -- Line: 131
        -- upvalues: u2 (copy)
        u2:OnCharacterAdded(p3);
    end);

    if u2.cameraChangedConn then
        u2.cameraChangedConn:Disconnect();
    end;

    u2.cameraChangedConn = workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function() -- Line: 136
        -- upvalues: u2 (copy)
        u2:OnCurrentCameraChanged();
    end);
    u2:OnCurrentCameraChanged();

    if u2.playerCameraModeChangeConn then
        u2.playerCameraModeChangeConn:Disconnect();
    end;

    u2.playerCameraModeChangeConn = LocalPlayer:GetPropertyChangedSignal("CameraMode"):Connect(function() -- Line: 142
        -- upvalues: u2 (copy)
        u2:OnPlayerCameraPropertyChange();
    end);

    if u2.minDistanceChangeConn then
        u2.minDistanceChangeConn:Disconnect();
    end;

    u2.minDistanceChangeConn = LocalPlayer:GetPropertyChangedSignal("CameraMinZoomDistance"):Connect(function() -- Line: 147
        -- upvalues: u2 (copy)
        u2:OnPlayerCameraPropertyChange();
    end);

    if u2.maxDistanceChangeConn then
        u2.maxDistanceChangeConn:Disconnect();
    end;

    u2.maxDistanceChangeConn = LocalPlayer:GetPropertyChangedSignal("CameraMaxZoomDistance"):Connect(function() -- Line: 152
        -- upvalues: u2 (copy)
        u2:OnPlayerCameraPropertyChange();
    end);

    if u2.playerDevTouchMoveModeChangeConn then
        u2.playerDevTouchMoveModeChangeConn:Disconnect();
    end;

    u2.playerDevTouchMoveModeChangeConn = LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function() -- Line: 157
        -- upvalues: u2 (copy)
        u2:OnDevTouchMovementModeChanged();
    end);
    u2:OnDevTouchMovementModeChanged();

    if u2.gameSettingsTouchMoveMoveChangeConn then
        u2.gameSettingsTouchMoveMoveChangeConn:Disconnect();
    end;

    u2.gameSettingsTouchMoveMoveChangeConn = UserGameSettings:GetPropertyChangedSignal("TouchMovementMode"):Connect(function() -- Line: 163
        -- upvalues: u2 (copy)
        u2:OnGameSettingsTouchMovementModeChanged();
    end);
    u2:OnGameSettingsTouchMovementModeChanged();
    UserGameSettings:SetCameraYInvertVisible();
    UserGameSettings:SetGamepadCameraSensitivityVisible();
    u2.hasGameLoaded = game:IsLoaded();

    if not u2.hasGameLoaded then
        u2.gameLoadedConn = game.Loaded:Connect(function() -- Line: 173
            -- upvalues: u2 (copy)
            u2.hasGameLoaded = true;
            u2.gameLoadedConn:Disconnect();
            u2.gameLoadedConn = nil;
        end);
    end;

    u2:OnPlayerCameraPropertyChange();

    return u2;
end;

function u1.GetModuleName(p4) -- Line: 185
    return "BaseCamera";
end;

function u1.OnCharacterAdded(u5, p6) -- Line: 189
    -- upvalues: UserInputService (copy), LocalPlayer (copy)
    u5.resetCameraAngle = u5.resetCameraAngle or u5:GetEnabled();
    u5.humanoidRootPart = nil;

    if UserInputService.TouchEnabled then
        u5.PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

        for _, child in ipairs(p6:GetChildren()) do
            if child:IsA("Tool") then
                u5.isAToolEquipped = true;
            end;
        end;

        p6.ChildAdded:Connect(function(p7) -- Line: 199
            -- upvalues: u5 (copy)
            if p7:IsA("Tool") then
                u5.isAToolEquipped = true;
            end;
        end);
        p6.ChildRemoved:Connect(function(p8) -- Line: 204
            -- upvalues: u5 (copy)
            if p8:IsA("Tool") then
                u5.isAToolEquipped = false;
            end;
        end);
    end;
end;

function u1.GetHumanoidRootPart(p9) -- Line: 212
    -- upvalues: LocalPlayer (copy)
    local v10 = (not p9.humanoidRootPart and LocalPlayer.Character and true or false) and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

    if v10 then
        p9.humanoidRootPart = v10.RootPart;
    end;

    return p9.humanoidRootPart;
end;

function u1.GetBodyPartToFollow(p11: table, p12: userdata, p13: boolean) -- Line: 224
    if p12:GetState() == Enum.HumanoidStateType.Dead then
        local Parent = p12.Parent;

        if Parent and Parent:IsA("Model") then
            return Parent:FindFirstChild("Head") or p12.RootPart;
        end;
    end;

    return p12.RootPart;
end;

function u1.GetSubjectCFrame(p14) -- Line: 236
    local lastSubjectCFrame = p14.lastSubjectCFrame;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CameraSubject;
    end;

    if not workspace_CurrentCamera then
        return lastSubjectCFrame;
    end;

    if workspace_CurrentCamera:IsA("Humanoid") then
        local v15 = workspace_CurrentCamera:GetState() == Enum.HumanoidStateType.Dead;
        local RootPart = workspace_CurrentCamera.RootPart;

        if v15 and (workspace_CurrentCamera.Parent and workspace_CurrentCamera.Parent:IsA("Model")) then
            RootPart = workspace_CurrentCamera.Parent:FindFirstChild("Head") or RootPart;
        end;

        if RootPart and RootPart:IsA("BasePart") then
            local v16;

            if workspace_CurrentCamera.RigType == Enum.HumanoidRigType.R15 then
                if workspace_CurrentCamera.AutomaticScalingEnabled then
                    v16 = Vector3.new(0, 1.5, 0);
                    local RootPart2 = workspace_CurrentCamera.RootPart;

                    if RootPart == RootPart2 then
                        v16 = v16 + Vector3.new(0, (RootPart2.Size.Y - 2) / 2, 0);
                    end;
                else
                    v16 = Vector3.new(0, 2, 0);
                end;
            else
                v16 = Vector3.new(0, 1.5, 0);
            end;

            lastSubjectCFrame = RootPart.CFrame * CFrame.new((v15 and Vector3.new(0, 0, 0) or v16) + workspace_CurrentCamera.CameraOffset);
        end;
    elseif workspace_CurrentCamera:IsA("BasePart") then
        lastSubjectCFrame = workspace_CurrentCamera.CFrame;
    elseif workspace_CurrentCamera:IsA("Model") then
        if workspace_CurrentCamera.PrimaryPart then
            lastSubjectCFrame = workspace_CurrentCamera:GetPrimaryPartCFrame();
        else
            lastSubjectCFrame = CFrame.new();
        end;
    end;

    if lastSubjectCFrame then
        p14.lastSubjectCFrame = lastSubjectCFrame;
    end;

    return lastSubjectCFrame;
end;

function u1.GetSubjectVelocity(p17) -- Line: 302
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CameraSubject;
    end;

    if not workspace_CurrentCamera then
        return Vector3.new(0, 0, 0);
    end;

    if workspace_CurrentCamera:IsA("BasePart") then
        return workspace_CurrentCamera.Velocity;
    end;

    if workspace_CurrentCamera:IsA("Humanoid") then
        local RootPart = workspace_CurrentCamera.RootPart;

        if RootPart then
            return RootPart.Velocity;
        end;
    else
        local v18 = workspace_CurrentCamera:IsA("Model") and workspace_CurrentCamera.PrimaryPart;

        if v18 then
            return v18.Velocity;
        end;
    end;

    return Vector3.new(0, 0, 0);
end;

function u1.GetSubjectRotVelocity(p19) -- Line: 331
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CameraSubject;
    end;

    if not workspace_CurrentCamera then
        return Vector3.new(0, 0, 0);
    end;

    if workspace_CurrentCamera:IsA("BasePart") then
        return workspace_CurrentCamera.RotVelocity;
    end;

    if workspace_CurrentCamera:IsA("Humanoid") then
        local RootPart = workspace_CurrentCamera.RootPart;

        if RootPart then
            return RootPart.RotVelocity;
        end;
    else
        local v20 = workspace_CurrentCamera:IsA("Model") and workspace_CurrentCamera.PrimaryPart;

        if v20 then
            return v20.RotVelocity;
        end;
    end;

    return Vector3.new(0, 0, 0);
end;

function u1.StepZoom(p21) -- Line: 360
    -- upvalues: CameraInput (copy), LocalPlayer (copy), ZoomController (copy)
    local currentSubjectDistance = p21.currentSubjectDistance;
    local ZoomDelta = CameraInput.getZoomDelta();
    local GamepadZoomHold, v22 = CameraInput.getGamepadZoomHold();

    if not v22 or v22 ~= p21.zoompress then
        p21.zoomlimit = nil;
    end;

    p21.zoompress = v22;

    if GamepadZoomHold <= 0 then
        if math.abs(ZoomDelta) > 0 then
            local v23;

            if ZoomDelta > 0 then
                v23 = math.max(currentSubjectDistance + ZoomDelta * (currentSubjectDistance * 0.5 + 1), p21.FIRST_PERSON_DISTANCE_THRESHOLD);
            else
                v23 = math.max((currentSubjectDistance + ZoomDelta) / (1 - ZoomDelta * 0.5), 0.5);
            end;

            p21:SetCameraToSubjectDistance(v23 < p21.FIRST_PERSON_DISTANCE_THRESHOLD and 0.5 or v23);
        end;

        return ZoomController.GetZoomRadius();
    end;

    local CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance;
    local math_max_ret = math.max(p21.FIRST_PERSON_DISTANCE_THRESHOLD, currentSubjectDistance + GamepadZoomHold);
    local math_min_ret = math.min(CameraMaxZoomDistance, math_max_ret);
    local os_clock_ret = os.clock();

    if CameraMaxZoomDistance <= currentSubjectDistance then
        p21.zoomlimit = p21.zoomlimit or os_clock_ret;

        if os_clock_ret - p21.zoomlimit >= 1 then
            math_min_ret = LocalPlayer.CameraMinZoomDistance;
            p21.zoomlimit = nil;
        end;
    else
        p21.zoomlimit = CameraMaxZoomDistance <= math_min_ret and os_clock_ret and os_clock_ret or nil;
    end;

    p21:SetCameraToSubjectDistance(math_min_ret);

    return ZoomController.GetZoomRadius();
end;

function u1.GetSubjectPosition(p24) -- Line: 413
    local lastSubjectPosition = p24.lastSubjectPosition;
    local CurrentCamera = game.Workspace.CurrentCamera;

    if CurrentCamera then
        CurrentCamera = CurrentCamera.CameraSubject;
    end;

    if not CurrentCamera then
        return nil;
    end;

    if CurrentCamera:IsA("Humanoid") then
        local v25 = CurrentCamera:GetState() == Enum.HumanoidStateType.Dead;
        local RootPart = CurrentCamera.RootPart;

        if v25 and (CurrentCamera.Parent and CurrentCamera.Parent:IsA("Model")) then
            RootPart = CurrentCamera.Parent:FindFirstChild("Head") or RootPart;
        end;

        if RootPart and RootPart:IsA("BasePart") then
            local v26;

            if CurrentCamera.RigType == Enum.HumanoidRigType.R15 then
                if CurrentCamera.AutomaticScalingEnabled then
                    v26 = Vector3.new(0, 1.5, 0);

                    if RootPart == CurrentCamera.RootPart then
                        v26 = v26 + Vector3.new(0, CurrentCamera.RootPart.Size.Y / 2 - 1, 0);
                    end;
                else
                    v26 = Vector3.new(0, 2, 0);
                end;
            else
                v26 = Vector3.new(0, 1.5, 0);
            end;

            lastSubjectPosition = RootPart.CFrame.p + RootPart.CFrame:vectorToWorldSpace((v25 and Vector3.new(0, 0, 0) or v26) + CurrentCamera.CameraOffset);
        end;
    elseif CurrentCamera:IsA("VehicleSeat") then
        lastSubjectPosition = CurrentCamera.CFrame.p + CurrentCamera.CFrame:vectorToWorldSpace(Vector3.new(0, 5, 0));
    elseif CurrentCamera:IsA("SkateboardPlatform") then
        lastSubjectPosition = CurrentCamera.CFrame.p + Vector3.new(0, 5, 0);
    elseif CurrentCamera:IsA("BasePart") then
        lastSubjectPosition = CurrentCamera.CFrame.p;
    elseif CurrentCamera:IsA("Model") then
        if CurrentCamera.PrimaryPart then
            lastSubjectPosition = CurrentCamera:GetPrimaryPartCFrame().p;
        else
            lastSubjectPosition = CurrentCamera:GetModelCFrame().p;
        end;
    end;

    p24.lastSubject = CurrentCamera;
    p24.lastSubjectPosition = lastSubjectPosition;

    return lastSubjectPosition;
end;

function u1.UpdateDefaultSubjectDistance(p27) -- Line: 483
    -- upvalues: LocalPlayer (copy)
    if p27.portraitMode then
        p27.defaultSubjectDistance = math.clamp(25, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);

        return;
    end;

    p27.defaultSubjectDistance = math.clamp(12.5, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);
end;

function u1.OnViewportSizeChanged(p28) -- Line: 491
    -- upvalues: UserInputService (copy)
    local ViewportSize = game.Workspace.CurrentCamera.ViewportSize;
    p28.portraitMode = ViewportSize.X < ViewportSize.Y;
    p28.isSmallTouchScreen = UserInputService.TouchEnabled and (ViewportSize.Y < 500 and true or ViewportSize.X < 700);
    p28:UpdateDefaultSubjectDistance();
end;

function u1.OnCurrentCameraChanged(u29) -- Line: 501
    -- upvalues: UserInputService (copy)
    if UserInputService.TouchEnabled then
        if u29.viewportSizeChangedConn then
            u29.viewportSizeChangedConn:Disconnect();
            u29.viewportSizeChangedConn = nil;
        end;

        local CurrentCamera = game.Workspace.CurrentCamera;

        if CurrentCamera then
            u29:OnViewportSizeChanged();
            u29.viewportSizeChangedConn = CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line: 512
                -- upvalues: u29 (copy)
                u29:OnViewportSizeChanged();
            end);
        end;
    end;

    if u29.cameraSubjectChangedConn then
        u29.cameraSubjectChangedConn:Disconnect();
        u29.cameraSubjectChangedConn = nil;
    end;

    local CurrentCamera = game.Workspace.CurrentCamera;

    if CurrentCamera then
        u29.cameraSubjectChangedConn = CurrentCamera:GetPropertyChangedSignal("CameraSubject"):Connect(function() -- Line: 526
            -- upvalues: u29 (copy)
            u29:OnNewCameraSubject();
        end);
        u29:OnNewCameraSubject();
    end;
end;

function u1.OnDynamicThumbstickEnabled(p30) -- Line: 533
    -- upvalues: UserInputService (copy)
    if UserInputService.TouchEnabled then
        p30.isDynamicThumbstickEnabled = true;
    end;
end;

function u1.OnDynamicThumbstickDisabled(p31) -- Line: 539
    p31.isDynamicThumbstickEnabled = false;
end;

function u1.OnGameSettingsTouchMovementModeChanged(p32) -- Line: 543
    -- upvalues: LocalPlayer (copy), UserGameSettings (copy)
    if LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
        if UserGameSettings.TouchMovementMode == Enum.TouchMovementMode.DynamicThumbstick or UserGameSettings.TouchMovementMode == Enum.TouchMovementMode.Default then
            p32:OnDynamicThumbstickEnabled();

            return;
        end;

        p32:OnDynamicThumbstickDisabled();
    end;
end;

function u1.OnDevTouchMovementModeChanged(p33) -- Line: 554
    -- upvalues: LocalPlayer (copy)
    if LocalPlayer.DevTouchMovementMode == Enum.DevTouchMovementMode.DynamicThumbstick then
        p33:OnDynamicThumbstickEnabled();

        return;
    end;

    p33:OnGameSettingsTouchMovementModeChanged();
end;

function u1.OnPlayerCameraPropertyChange(p34) -- Line: 562
    p34:SetCameraToSubjectDistance(p34.currentSubjectDistance);
end;

function u1.InputTranslationToCameraAngleChange(p35, p36, p37) -- Line: 567
    return p36 * p37;
end;

function u1.GamepadZoomPress(p38) -- Line: 571
    -- upvalues: LocalPlayer (copy)
    local CameraToSubjectDistance = p38:GetCameraToSubjectDistance();
    local v39 = { 0, 10, 20, 40, 60 };

    for i = #v39, 2, -1 do
        local math_clamp_ret = math.clamp(v39[i - 1], LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);
        local math_clamp_ret2 = math.clamp(v39[i], LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);

        if math_clamp_ret < math_clamp_ret2 and (math_clamp_ret + math_clamp_ret2) / 2 < CameraToSubjectDistance then
            p38:SetCameraToSubjectDistance(math_clamp_ret);

            return;
        end;

        local _ = i;
    end;

    p38:SetCameraToSubjectDistance(v39[#v39]);
end;

function u1.Enable(u40: table, p41: boolean) -- Line: 588
    -- upvalues: CameraInput (copy), LocalPlayer (copy)
    if u40.enabled ~= p41 then
        u40.enabled = p41;

        if u40.enabled then
            CameraInput.setInputEnabled(true);
            u40.gamepadZoomPressConnection = CameraInput.gamepadZoomPress:Connect(function() -- Line: 594
                -- upvalues: u40 (copy)
                u40:GamepadZoomPress();
            end);

            if LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
                u40.currentSubjectDistance = 0.5;

                if not u40.inFirstPerson then
                    u40:EnterFirstPerson();
                end;
            end;
        else
            CameraInput.setInputEnabled(false);

            if u40.gamepadZoomPressConnection then
                u40.gamepadZoomPressConnection:Disconnect();
                u40.gamepadZoomPressConnection = nil;
            end;

            u40:Cleanup();
        end;

        u40:OnEnable(p41);
    end;
end;

function u1.OnEnable(p42: table, p43: boolean) -- Line: 619
end;

function u1.GetEnabled(p44) -- Line: 623
    return p44.enabled;
end;

function u1.Cleanup(p45) -- Line: 627
    -- upvalues: CameraUtils (copy)
    if p45.subjectStateChangedConn then
        p45.subjectStateChangedConn:Disconnect();
        p45.subjectStateChangedConn = nil;
    end;

    if p45.viewportSizeChangedConn then
        p45.viewportSizeChangedConn:Disconnect();
        p45.viewportSizeChangedConn = nil;
    end;

    p45.lastCameraTransform = nil;
    p45.lastSubjectCFrame = nil;
    CameraUtils.restoreMouseBehavior();
end;

function u1.UpdateMouseBehavior(p46) -- Line: 644
    -- upvalues: UserGameSettings (copy), CameraUI (copy), CameraInput (copy), CameraToggleStateController (copy), CameraUtils (copy)
    if p46.isCameraToggle and UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove == false then
        CameraUI.setCameraModeToastEnabled(true);
        CameraInput.enableCameraToggleInput();
        CameraToggleStateController(p46.inFirstPerson);

        return;
    end;

    CameraUI.setCameraModeToastEnabled(false);
    CameraInput.disableCameraToggleInput();

    if p46.inFirstPerson or p46.inMouseLockedMode then
        CameraUtils.setRotationTypeOverride(Enum.RotationType.CameraRelative);
        CameraUtils.setMouseBehaviorOverride(Enum.MouseBehavior.LockCenter);

        return;
    end;

    CameraUtils.restoreRotationType();
    CameraUtils.restoreMouseBehavior();
end;

function u1.UpdateForDistancePropertyChange(p47) -- Line: 666
    p47:SetCameraToSubjectDistance(p47.currentSubjectDistance);
end;

function u1.SetCameraToSubjectDistance(p48: table, p49: number) -- Line: 672
    -- upvalues: LocalPlayer (copy), ZoomController (copy)
    local currentSubjectDistance = p48.currentSubjectDistance;

    if LocalPlayer.CameraMode == Enum.CameraMode.LockFirstPerson then
        p48.currentSubjectDistance = 0.5;

        if not p48.inFirstPerson then
            p48:EnterFirstPerson();
        end;
    else
        local math_clamp_ret = math.clamp(p49, LocalPlayer.CameraMinZoomDistance, LocalPlayer.CameraMaxZoomDistance);

        if math_clamp_ret < 1 then
            p48.currentSubjectDistance = 0.5;

            if not p48.inFirstPerson then
                p48:EnterFirstPerson();
            end;
        else
            p48.currentSubjectDistance = math_clamp_ret;

            if p48.inFirstPerson then
                p48:LeaveFirstPerson();
            end;
        end;
    end;

    ZoomController.SetZoomParameters(p48.currentSubjectDistance, (math.sign(p49 - currentSubjectDistance)));

    return p48.currentSubjectDistance;
end;

function u1.SetCameraType(p50, p51) -- Line: 706
    p50.cameraType = p51;
end;

function u1.GetCameraType(p52) -- Line: 711
    return p52.cameraType;
end;

function u1.SetCameraMovementMode(p53, p54) -- Line: 716
    p53.cameraMovementMode = p54;
end;

function u1.GetCameraMovementMode(p55) -- Line: 720
    return p55.cameraMovementMode;
end;

function u1.SetIsMouseLocked(p56: table, p57: boolean) -- Line: 724
    p56.inMouseLockedMode = p57;
end;

function u1.GetIsMouseLocked(p58) -- Line: 728
    return p58.inMouseLockedMode;
end;

function u1.SetMouseLockOffset(p59, p60) -- Line: 732
    p59.mouseLockOffset = p60;
end;

function u1.GetMouseLockOffset(p61) -- Line: 736
    return p61.mouseLockOffset;
end;

function u1.InFirstPerson(p62) -- Line: 740
    return p62.inFirstPerson;
end;

function u1.EnterFirstPerson(p63) -- Line: 744
end;

function u1.LeaveFirstPerson(p64) -- Line: 748
end;

function u1.GetCameraToSubjectDistance(p65) -- Line: 753
    return p65.currentSubjectDistance;
end;

function u1.GetMeasuredDistanceToFocus(p66) -- Line: 760
    local CurrentCamera = game.Workspace.CurrentCamera;

    if CurrentCamera then
        return (CurrentCamera.CoordinateFrame.p - CurrentCamera.Focus.p).magnitude;
    end;

    return nil;
end;

function u1.GetCameraLookVector(p67) -- Line: 768
    return game.Workspace.CurrentCamera and game.Workspace.CurrentCamera.CFrame.LookVector or Vector3.new(0, 0, 1);
end;

function u1.CalculateNewLookCFrameFromArg(p68: table, p69: vector?, p70) -- Line: 772
    local v71 = p69 or p68:GetCameraLookVector();
    local math_clamp_ret = math.clamp(v71.Y, -1, 1);
    local math_asin_ret = math.asin(math_clamp_ret);
    local math_clamp_ret2 = math.clamp(p70.Y, math_asin_ret + -1.3962634015954636, math_asin_ret + 1.3962634015954636);
    local Vector2_new_ret = Vector2.new(p70.X, math_clamp_ret2);
    local CFrame_new_ret = CFrame.new(Vector3.new(0, 0, 0), v71);

    return CFrame.Angles(0, -Vector2_new_ret.X, 0) * CFrame_new_ret * CFrame.Angles(-Vector2_new_ret.Y, 0, 0);
end;

function u1.CalculateNewLookVectorFromArg(p72: table, p73: vector?, p74) -- Line: 782
    return p72:CalculateNewLookCFrameFromArg(p73, p74).LookVector;
end;

function u1.CalculateNewLookVectorVRFromArg(p75: table, p76) -- Line: 787
    local unit = ((p75:GetSubjectPosition() - game.Workspace.CurrentCamera.CFrame.p) * Vector3.new(1, 0, 1)).unit;
    local Vector2_new_ret = Vector2.new(p76.X, 0);
    local CFrame_new_ret = CFrame.new(Vector3.new(0, 0, 0), unit);

    return ((CFrame.Angles(0, -Vector2_new_ret.X, 0) * CFrame_new_ret * CFrame.Angles(-Vector2_new_ret.Y, 0, 0)).LookVector * Vector3.new(1, 0, 1)).unit;
end;

function u1.GetHumanoid(p77) -- Line: 797
    -- upvalues: LocalPlayer (copy)
    local v78 = LocalPlayer and LocalPlayer.Character;

    if not v78 then
        return nil;
    end;

    local v79 = p77.humanoidCache[LocalPlayer];

    if v79 and v79.Parent == v78 then
        return v79;
    end;

    p77.humanoidCache[LocalPlayer] = nil;
    local v80 = v78:FindFirstChildOfClass("Humanoid");

    if v80 then
        p77.humanoidCache[LocalPlayer] = v80;
    end;

    return v80;
end;

function u1.GetHumanoidPartToFollow(p81: table, p82: userdata, p83: any) -- Line: 815
    if p83 ~= Enum.HumanoidStateType.Dead then
        return p82.Torso;
    end;

    local Parent = p82.Parent;

    if Parent then
        return Parent:FindFirstChild("Head") or p82.Torso;
    end;

    return p82.Torso;
end;

function u1.OnNewCameraSubject(p84) -- Line: 829
    if p84.subjectStateChangedConn then
        p84.subjectStateChangedConn:Disconnect();
        p84.subjectStateChangedConn = nil;
    end;
end;

function u1.IsInFirstPerson(p85) -- Line: 836
    return p85.inFirstPerson;
end;

function u1.Update(p86, p87) -- Line: 840
    error("BaseCamera:Update() This is a virtual function that should never be getting called.", 2);
end;

function u1.GetCameraHeight(p88) -- Line: 844
    -- upvalues: VRService (copy)
    return (not VRService.VREnabled or p88.inFirstPerson) and 0 or 0.25881904510252074 * p88.currentSubjectDistance;
end;

return u1;