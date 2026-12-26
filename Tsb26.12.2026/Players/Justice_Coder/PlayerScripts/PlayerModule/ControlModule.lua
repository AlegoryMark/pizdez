-- ModuleScript: ControlModule
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/ControlModule

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Workspace = game:GetService("Workspace");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local VRService = game:GetService("VRService");
local Keyboard = require(script:WaitForChild("Keyboard"));
local Gamepad = require(script:WaitForChild("Gamepad"));
local DynamicThumbstick = require(script:WaitForChild("DynamicThumbstick"));
local success, result = pcall(function() -- Line: 32
    return UserSettings():IsUserFeatureEnabled("UserHideControlsWhenMenuOpen");
end);
local u2 = success and result;
local TouchThumbstick = require(script:WaitForChild("TouchThumbstick"));
local ClickToMoveController = require(script:WaitForChild("ClickToMoveController"));
local TouchJump = require(script:WaitForChild("TouchJump"));
local VehicleController = require(script:WaitForChild("VehicleController"));
local Value = Enum.ContextActionPriority.Default.Value;
local u3 = {
    [Enum.TouchMovementMode.DPad] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.DPad] = DynamicThumbstick,
    [Enum.TouchMovementMode.Thumbpad] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.Thumbpad] = DynamicThumbstick,
    [Enum.TouchMovementMode.Thumbstick] = TouchThumbstick,
    [Enum.DevTouchMovementMode.Thumbstick] = TouchThumbstick,
    [Enum.TouchMovementMode.DynamicThumbstick] = DynamicThumbstick,
    [Enum.DevTouchMovementMode.DynamicThumbstick] = DynamicThumbstick,
    [Enum.TouchMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.DevTouchMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.TouchMovementMode.Default] = DynamicThumbstick,
    [Enum.ComputerMovementMode.Default] = Keyboard,
    [Enum.ComputerMovementMode.KeyboardMouse] = Keyboard,
    [Enum.DevComputerMovementMode.KeyboardMouse] = Keyboard,
    [Enum.DevComputerMovementMode.Scriptable] = nil,
    [Enum.ComputerMovementMode.ClickToMove] = ClickToMoveController,
    [Enum.DevComputerMovementMode.ClickToMove] = ClickToMoveController
};
local u4 = {
    [Enum.UserInputType.Keyboard] = Keyboard,
    [Enum.UserInputType.MouseButton1] = Keyboard,
    [Enum.UserInputType.MouseButton2] = Keyboard,
    [Enum.UserInputType.MouseButton3] = Keyboard,
    [Enum.UserInputType.MouseWheel] = Keyboard,
    [Enum.UserInputType.MouseMovement] = Keyboard,
    [Enum.UserInputType.Gamepad1] = Gamepad,
    [Enum.UserInputType.Gamepad2] = Gamepad,
    [Enum.UserInputType.Gamepad3] = Gamepad,
    [Enum.UserInputType.Gamepad4] = Gamepad
};
local u5 = nil;

function u1.new() -- Line: 89
    -- upvalues: u1 (copy), Players (copy), u2 (ref), GuiService (copy), VehicleController (copy), Value (copy), RunService (copy), UserInputService (copy), UserGameSettings (copy)
    local u6 = setmetatable({}, u1);
    u6.controllers = {};
    u6.activeControlModule = nil;
    u6.activeController = nil;
    u6.touchJumpController = nil;
    u6.moveFunction = Players.LocalPlayer.Move;
    u6.humanoid = nil;
    u6.lastInputType = Enum.UserInputType.None;
    u6.controlsEnabled = true;
    u6.humanoidSeatedConn = nil;
    u6.vehicleController = nil;
    u6.touchControlFrame = nil;

    if u2 then
        GuiService.MenuOpened:Connect(function() -- Line: 111
            -- upvalues: u6 (copy)
            if u6.touchControlFrame and u6.touchControlFrame.Visible then
                u6.touchControlFrame.Visible = false;
            end;
        end);
        GuiService.MenuClosed:Connect(function() -- Line: 117
            -- upvalues: u6 (copy)
            if u6.touchControlFrame then
                u6.touchControlFrame.Visible = true;
            end;
        end);
    end;

    u6.vehicleController = VehicleController.new(Value);
    Players.LocalPlayer.CharacterAdded:Connect(function(p7) -- Line: 126
        -- upvalues: u6 (copy)
        u6:OnCharacterAdded(p7);
    end);
    Players.LocalPlayer.CharacterRemoving:Connect(function(p8) -- Line: 127
        -- upvalues: u6 (copy)
        u6:OnCharacterRemoving(p8);
    end);

    if Players.LocalPlayer.Character then
        u6:OnCharacterAdded(Players.LocalPlayer.Character);
    end;

    RunService:BindToRenderStep("ControlScriptRenderstep", Enum.RenderPriority.Input.Value, function(p9) -- Line: 132
        -- upvalues: u6 (copy)
        u6:OnRenderStepped(p9);
    end);
    UserInputService.LastInputTypeChanged:Connect(function(p10) -- Line: 136
        -- upvalues: u6 (copy)
        u6:OnLastInputTypeChanged(p10);
    end);
    UserGameSettings:GetPropertyChangedSignal("TouchMovementMode"):Connect(function() -- Line: 141
        -- upvalues: u6 (copy)
        u6:OnTouchMovementModeChange();
    end);
    Players.LocalPlayer:GetPropertyChangedSignal("DevTouchMovementMode"):Connect(function() -- Line: 144
        -- upvalues: u6 (copy)
        u6:OnTouchMovementModeChange();
    end);
    UserGameSettings:GetPropertyChangedSignal("ComputerMovementMode"):Connect(function() -- Line: 148
        -- upvalues: u6 (copy)
        u6:OnComputerMovementModeChange();
    end);
    Players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() -- Line: 151
        -- upvalues: u6 (copy)
        u6:OnComputerMovementModeChange();
    end);
    u6.playerGui = nil;
    u6.touchGui = nil;
    u6.playerGuiAddedConn = nil;
    GuiService:GetPropertyChangedSignal("TouchControlsEnabled"):Connect(function() -- Line: 160
        -- upvalues: u6 (copy)
        u6:UpdateTouchGuiVisibility();
        u6:UpdateActiveControlModuleEnabled();
    end);

    if not UserInputService.TouchEnabled then
        u6:OnLastInputTypeChanged(UserInputService:GetLastInputType());

        return u6;
    end;

    u6.playerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not u6.playerGui then
        u6.playerGuiAddedConn = Players.LocalPlayer.ChildAdded:Connect(function(p11) -- Line: 171
            -- upvalues: u6 (copy), UserInputService (ref)
            if p11:IsA("PlayerGui") then
                u6.playerGui = p11;
                u6:CreateTouchGuiContainer();
                u6.playerGuiAddedConn:Disconnect();
                u6.playerGuiAddedConn = nil;
                u6:OnLastInputTypeChanged(UserInputService:GetLastInputType());
            end;
        end);

        return u6;
    end;

    u6:CreateTouchGuiContainer();
    u6:OnLastInputTypeChanged(UserInputService:GetLastInputType());

    return u6;
end;

function u1.GetMoveVector(p12) -- Line: 191
    return not p12.activeController and Vector3.new(0, 0, 0) or p12.activeController:GetMoveVector();
end;

function u1.GetActiveController(p13) -- Line: 198
    return p13.activeController;
end;

function u1.UpdateActiveControlModuleEnabled(u14) -- Line: 203
    -- upvalues: Players (copy), ClickToMoveController (copy), GuiService (copy), UserInputService (copy), TouchThumbstick (copy), DynamicThumbstick (copy)
    local function _() -- Line: 205
        -- upvalues: u14 (copy), Players (ref)
        u14.activeController:Enable(false);

        if u14.moveFunction then
            u14.moveFunction(Players.LocalPlayer, Vector3.new(0, 0, 0), true);
        end;
    end;

    local function v15() -- Line: 213
        -- upvalues: u14 (copy), ClickToMoveController (ref), Players (ref)
        if u14.activeControlModule == ClickToMoveController then
            u14.activeController:Enable(true, Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice, u14.touchJumpController);

            return;
        end;

        if u14.touchControlFrame then
            u14.activeController:Enable(true, u14.touchControlFrame);

            return;
        end;

        u14.activeController:Enable(true);
    end;

    if not u14.activeController then
        return;
    end;

    if not u14.controlsEnabled then
        u14.activeController:Enable(false);

        if u14.moveFunction then
            u14.moveFunction(Players.LocalPlayer, Vector3.new(0, 0, 0), true);
        end;

        return;
    end;

    if GuiService.TouchControlsEnabled or not (UserInputService.TouchEnabled and (u14.activeControlModule == ClickToMoveController or (u14.activeControlModule == TouchThumbstick or u14.activeControlModule == DynamicThumbstick))) then
        v15();

        return;
    end;

    u14.activeController:Enable(false);

    if u14.moveFunction then
        u14.moveFunction(Players.LocalPlayer, Vector3.new(0, 0, 0), true);
    end;
end;

function u1.Enable(p16: table, p17: boolean?) -- Line: 253
    p16.controlsEnabled = p17 == nil and true or p17;

    if not p16.activeController then
        return;
    end;

    p16:UpdateActiveControlModuleEnabled();
end;

function u1.Disable(p18) -- Line: 267
    p18.controlsEnabled = false;
    p18:UpdateActiveControlModuleEnabled();
end;

function u1.SelectComputerMovementModule(p19) -- Line: 275
    -- upvalues: UserInputService (copy), Players (copy), u4 (copy), u5 (ref), UserGameSettings (copy), Keyboard (copy), ClickToMoveController (copy), u3 (copy)
    if not (UserInputService.KeyboardEnabled or UserInputService.GamepadEnabled) then
        return nil, false;
    end;

    local DevComputerMovementMode = Players.LocalPlayer.DevComputerMovementMode;
    local v20;

    if DevComputerMovementMode == Enum.DevComputerMovementMode.UserChoice then
        v20 = u4[u5];

        if UserGameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove and v20 == Keyboard then
            v20 = ClickToMoveController;
        end;
    else
        v20 = u3[DevComputerMovementMode];

        if not v20 and DevComputerMovementMode ~= Enum.DevComputerMovementMode.Scriptable then
            warn("No character control module is associated with DevComputerMovementMode ", DevComputerMovementMode);
        end;
    end;

    if v20 then
        return v20, true;
    end;

    if DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable then
        return nil, true;
    end;

    return nil, false;
end;

function u1.SelectTouchModule(p21) -- Line: 313
    -- upvalues: UserInputService (copy), Players (copy), u3 (copy), UserGameSettings (copy)
    if not UserInputService.TouchEnabled then
        return nil, false;
    end;

    local DevTouchMovementMode = Players.LocalPlayer.DevTouchMovementMode;
    local v22;

    if DevTouchMovementMode == Enum.DevTouchMovementMode.UserChoice then
        v22 = u3[UserGameSettings.TouchMovementMode];
    else
        if DevTouchMovementMode == Enum.DevTouchMovementMode.Scriptable then
            return nil, true;
        end;

        v22 = u3[DevTouchMovementMode];
    end;

    return v22, true;
end;

local function calculateRawMoveVector(p23: userdata, p24: vector) -- Line: 329
    -- upvalues: Workspace (copy), VRService (copy)
    local CurrentCamera = Workspace.CurrentCamera;

    if not CurrentCamera then
        return p24;
    end;

    if p23:GetState() == Enum.HumanoidStateType.Swimming then
        return CurrentCamera.CFrame:VectorToWorldSpace(p24);
    end;

    local CFrame = CurrentCamera.CFrame;

    if VRService.VREnabled and (p23.RootPart and (p23.RootPart.CFrame.Position - CFrame.Position).Magnitude < 3) then
        CFrame = CFrame * VRService:GetUserCFrame(Enum.UserCFrame.Head);
    end;

    local _, _, _, v25, v26, v27, _, _, v28, _, _, v25 = CFrame:GetComponents();

    if v28 >= 1 or v28 <= -1 then
        v27 = -v26 * math.sign(v28);
    end;

    local math_sqrt_ret = math.sqrt(v25 * v25 + v27 * v27);

    return Vector3.new((v25 * p24.X + v27 * p24.Z) / math_sqrt_ret, 0, (v25 * p24.Z - v27 * p24.X) / math_sqrt_ret);
end;

function u1.OnRenderStepped(p29, p30) -- Line: 370
    -- upvalues: Gamepad (copy), calculateRawMoveVector (copy), Players (copy)
    if p29.activeController and (p29.activeController.enabled and p29.humanoid) then
        p29.activeController:OnRenderStepped(p30);
        local MoveVector = p29.activeController:GetMoveVector();
        local v31 = p29.activeController:IsMoveVectorCameraRelative();
        local ClickToMoveController2 = p29:GetClickToMoveController();

        if p29.activeController ~= ClickToMoveController2 then
            if MoveVector.magnitude > 0 then
                ClickToMoveController2:CleanupPath();
            else
                ClickToMoveController2:OnRenderStepped(p30);
                MoveVector = ClickToMoveController2:GetMoveVector();
                v31 = ClickToMoveController2:IsMoveVectorCameraRelative();
            end;
        end;

        if p29.vehicleController then
            local v32;
            MoveVector, v32 = p29.vehicleController:Update(MoveVector, v31, p29.activeControlModule == Gamepad);
        end;

        if v31 then
            MoveVector = calculateRawMoveVector(p29.humanoid, MoveVector);
        end;

        p29.moveFunction(Players.LocalPlayer, MoveVector, false);
        local humanoid = p29.humanoid;
        local v33 = p29.activeController:GetIsJumping() or p29.touchJumpController and p29.touchJumpController:GetIsJumping();
        humanoid.Jump = v33;
    end;
end;

function u1.OnHumanoidSeated(p34: table, p35: boolean, p36: userdata) -- Line: 413
    -- upvalues: Value (copy)
    if p35 then
        if p36 and p36:IsA("VehicleSeat") then
            if not p34.vehicleController then
                p34.vehicleController = p34.vehicleController.new(Value);
            end;

            p34.vehicleController:Enable(true, p36);
        end;
    elseif p34.vehicleController then
        p34.vehicleController:Enable(false, p36);
    end;
end;

function u1.OnCharacterAdded(u37, p38) -- Line: 428
    u37.humanoid = p38:FindFirstChildOfClass("Humanoid");

    while not u37.humanoid do
        p38.ChildAdded:wait();
        u37.humanoid = p38:FindFirstChildOfClass("Humanoid");
    end;

    u37:UpdateTouchGuiVisibility();

    if u37.humanoidSeatedConn then
        u37.humanoidSeatedConn:Disconnect();
        u37.humanoidSeatedConn = nil;
    end;

    u37.humanoidSeatedConn = u37.humanoid.Seated:Connect(function(p39, p40) -- Line: 441
        -- upvalues: u37 (copy)
        u37:OnHumanoidSeated(p39, p40);
    end);
end;

function u1.OnCharacterRemoving(p41, p42) -- Line: 446
    p41.humanoid = nil;
    p41:UpdateTouchGuiVisibility();
end;

function u1.UpdateTouchGuiVisibility(p43) -- Line: 452
    -- upvalues: GuiService (copy)
    if p43.touchGui then
        p43.touchGui.Enabled = p43.humanoid and GuiService.TouchControlsEnabled and true or false;
    end;
end;

function u1.SwitchToController(p44, p45) -- Line: 466
    -- upvalues: Value (copy), ClickToMoveController (copy), TouchThumbstick (copy), DynamicThumbstick (copy), TouchJump (copy)
    if p45 then
        if not p44.controllers[p45] then
            p44.controllers[p45] = p45.new(Value);
        end;

        if p44.activeController ~= p44.controllers[p45] then
            if p44.activeController then
                p44.activeController:Enable(false);
            end;

            p44.activeController = p44.controllers[p45];
            p44.activeControlModule = p45;

            if p44.touchControlFrame and (p44.activeControlModule == ClickToMoveController or (p44.activeControlModule == TouchThumbstick or p44.activeControlModule == DynamicThumbstick)) then
                if not p44.controllers[TouchJump] then
                    p44.controllers[TouchJump] = TouchJump.new();
                end;

                p44.touchJumpController = p44.controllers[TouchJump];
                p44.touchJumpController:Enable(true, p44.touchControlFrame);
            elseif p44.touchJumpController then
                p44.touchJumpController:Enable(false);
            end;

            p44:UpdateActiveControlModuleEnabled();
        end;

        return;
    end;

    if p44.activeController then
        p44.activeController:Enable(false);
    end;

    p44.activeController = nil;
    p44.activeControlModule = nil;
end;

function u1.OnLastInputTypeChanged(p46, p47) -- Line: 508
    -- upvalues: u5 (ref), u4 (copy)
    if u5 == p47 then
        warn("LastInputType Change listener called with current type.");
    end;

    u5 = p47;

    if u5 == Enum.UserInputType.Touch then
        local v48, v49 = p46:SelectTouchModule();

        if v49 then
            while not p46.touchControlFrame do
                wait();
            end;

            p46:SwitchToController(v48);
        end;
    elseif u4[u5] ~= nil then
        local v50 = p46:SelectComputerMovementModule();

        if v50 then
            p46:SwitchToController(v50);
        end;
    end;

    p46:UpdateTouchGuiVisibility();
end;

function u1.OnComputerMovementModeChange(p51) -- Line: 535
    local v52, v53 = p51:SelectComputerMovementModule();

    if v53 then
        p51:SwitchToController(v52);
    end;
end;

function u1.OnTouchMovementModeChange(p54) -- Line: 542
    local v55, v56 = p54:SelectTouchModule();

    if v56 then
        while not p54.touchControlFrame do
            wait();
        end;

        p54:SwitchToController(v55);
    end;
end;

function u1.CreateTouchGuiContainer(p57) -- Line: 552
    if p57.touchGui then
        p57.touchGui:Destroy();
    end;

    p57.touchGui = Instance.new("ScreenGui");
    p57.touchGui.Name = "TouchGui";
    p57.touchGui.ResetOnSpawn = false;
    p57.touchGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    p57:UpdateTouchGuiVisibility();
    p57.touchControlFrame = Instance.new("Frame");
    p57.touchControlFrame.Name = "TouchControlFrame";
    p57.touchControlFrame.Size = UDim2.new(1, 0, 1, 0);
    p57.touchControlFrame.BackgroundTransparency = 1;
    p57.touchControlFrame.Parent = p57.touchGui;
    p57.touchGui.Parent = p57.playerGui;
end;

function u1.GetClickToMoveController(p58) -- Line: 571
    -- upvalues: ClickToMoveController (copy), Value (copy)
    if not p58.controllers[ClickToMoveController] then
        p58.controllers[ClickToMoveController] = ClickToMoveController.new(Value);
    end;

    return p58.controllers[ClickToMoveController];
end;

return u1.new();