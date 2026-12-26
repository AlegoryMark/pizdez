-- ModuleScript: Gamepad
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/ControlModule/Gamepad

-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local GuiService = game:GetService("GuiService");
local None = Enum.UserInputType.None;
local BaseCharacterController = require(script.Parent:WaitForChild("BaseCharacterController"));
local u1 = setmetatable({}, BaseCharacterController);
u1.__index = u1;

function u1.new(p2) -- Line: 23
    -- upvalues: BaseCharacterController (copy), u1 (copy), None (copy), LocalPlayer (copy)
    local v3 = BaseCharacterController.new();
    local u4 = setmetatable(v3, u1);
    u4.CONTROL_ACTION_PRIORITY = p2;
    u4.forwardValue = 0;
    u4.backwardValue = 0;
    u4.leftValue = 0;
    u4.rightValue = 0;
    u4.activeGamepad = None;
    u4.gamepadConnectedConn = nil;
    u4.gamepadDisconnectedConn = nil;
    LocalPlayer:GetAttributeChangedSignal("S_ControllerJump"):Connect(function() -- Line: 36
        -- upvalues: u4 (copy), None (ref)
        if u4.enabled and u4.activeGamepad ~= None then
            u4:BindContextActions();
        end;
    end);

    for _, v in ipairs({ "GameExtraSettingsOpen", "GameControllerRebinding", "GameTopbarMenuOpen", "GameTopbarFocused" }) do
        LocalPlayer:GetAttributeChangedSignal(v):Connect(function() -- Line: 40
            -- upvalues: LocalPlayer (ref), v (copy), u4 (copy)
            if LocalPlayer:GetAttribute(v) then
                u4.isJumping = false;
            end;
        end);
    end;

    return u4;
end;

function u1.Enable(p5: table, p6: boolean) -- Line: 47
    -- upvalues: UserInputService (copy), None (copy)
    if not UserInputService.GamepadEnabled then
        return false;
    end;

    if p6 == p5.enabled then
        return true;
    end;

    p5.forwardValue = 0;
    p5.backwardValue = 0;
    p5.leftValue = 0;
    p5.rightValue = 0;
    p5.moveVector = Vector3.new(0, 0, 0);
    p5.isJumping = false;

    if p6 then
        p5.activeGamepad = p5:GetHighestPriorityGamepad();

        if p5.activeGamepad == None then
            return false;
        end;

        p5:BindContextActions();
        p5:ConnectGamepadConnectionListeners();
    else
        p5:UnbindContextActions();
        p5:DisconnectGamepadConnectionListeners();
        p5.activeGamepad = None;
    end;

    p5.enabled = p6;

    return true;
end;

function u1.GetHighestPriorityGamepad(p7) -- Line: 87
    -- upvalues: UserInputService (copy), None (copy)
    local ConnectedGamepads = UserInputService:GetConnectedGamepads();
    local v8 = None;

    for _, v in pairs(ConnectedGamepads) do
        if v.Value < v8.Value then
            v8 = v;
        end;
    end;

    return v8;
end;

function u1.BindContextActions(u9) -- Line: 98
    -- upvalues: None (copy), LocalPlayer (copy), GuiService (copy), ContextActionService (copy)
    if u9.activeGamepad == None then
        return false;
    end;

    local function v13(p10, p11, p12) -- Line: 105
        -- upvalues: LocalPlayer (ref), u9 (copy), GuiService (ref)
        if LocalPlayer:GetAttribute("InRace") then
            u9.isJumping = false;

            return Enum.ContextActionResult.Pass;
        end;

        if p11 == Enum.UserInputState.Begin and (u9.activeGamepad ~= p12.UserInputType or (GuiService.MenuIsOpen or (GuiService.SelectedObject or (LocalPlayer:GetAttribute("GameExtraSettingsOpen") or (LocalPlayer:GetAttribute("GameControllerRebinding") or (LocalPlayer:GetAttribute("GameTopbarMenuOpen") or LocalPlayer:GetAttribute("GameTopbarFocused"))))))) then
            return Enum.ContextActionResult.Pass;
        end;

        u9.isJumping = p11 == Enum.UserInputState.Begin;

        return Enum.ContextActionResult.Sink;
    end;

    local function v17(p14, p15, p16) -- Line: 117
        -- upvalues: u9 (copy), LocalPlayer (ref)
        if p15 == Enum.UserInputState.Cancel then
            u9.moveVector = Vector3.new(0, 0, 0);

            return Enum.ContextActionResult.Sink;
        end;

        if u9.activeGamepad ~= p16.UserInputType then
            return Enum.ContextActionResult.Pass;
        end;

        if LocalPlayer:GetAttribute("InRace") then
            u9.moveVector = Vector3.new(0, 0, 0);

            return Enum.ContextActionResult.Pass;
        end;

        if p16.KeyCode == Enum.KeyCode.Thumbstick1 then
            if p16.Position.magnitude > 0.2 then
                u9.moveVector = Vector3.new(p16.Position.X, 0, -p16.Position.Y);
            else
                u9.moveVector = Vector3.new(0, 0, 0);
            end;

            return Enum.ContextActionResult.Sink;
        end;
    end;

    ContextActionService:UnbindActivate(u9.activeGamepad, Enum.KeyCode.ButtonR2);
    u9.isJumping = false;
    ContextActionService:UnbindAction("jumpAction");
    ContextActionService:BindActionAtPriority("jumpAction", v13, false, u9.CONTROL_ACTION_PRIORITY, Enum.KeyCode[LocalPlayer:GetAttribute("S_ControllerJump") or "ButtonA"]);
    ContextActionService:BindActionAtPriority("moveThumbstick", v17, false, u9.CONTROL_ACTION_PRIORITY, Enum.KeyCode.Thumbstick1);

    return true;
end;

function u1.UnbindContextActions(p18) -- Line: 152
    -- upvalues: None (copy), ContextActionService (copy)
    if p18.activeGamepad ~= None then
        ContextActionService:UnbindActivate(p18.activeGamepad, Enum.KeyCode.ButtonR2);
    end;

    ContextActionService:UnbindAction("moveThumbstick");
    ContextActionService:UnbindAction("jumpAction");
end;

function u1.OnNewGamepadConnected(p19) -- Line: 160
    -- upvalues: None (copy)
    local HighestPriorityGamepad = p19:GetHighestPriorityGamepad();

    if HighestPriorityGamepad == p19.activeGamepad then
        return;
    end;

    if HighestPriorityGamepad == None then
        warn("Gamepad:OnNewGamepadConnected found no connected gamepads");
        p19:UnbindContextActions();

        return;
    end;

    if p19.activeGamepad ~= None then
        p19:UnbindContextActions();
    end;

    p19.activeGamepad = HighestPriorityGamepad;
    p19:BindContextActions();
end;

function u1.OnCurrentGamepadDisconnected(p20) -- Line: 187
    -- upvalues: None (copy), ContextActionService (copy)
    if p20.activeGamepad ~= None then
        ContextActionService:UnbindActivate(p20.activeGamepad, Enum.KeyCode.ButtonR2);
    end;

    local HighestPriorityGamepad = p20:GetHighestPriorityGamepad();

    if p20.activeGamepad == None or HighestPriorityGamepad ~= p20.activeGamepad then
        if HighestPriorityGamepad == None then
            p20:UnbindContextActions();
            p20.activeGamepad = None;

            return;
        end;

        p20.activeGamepad = HighestPriorityGamepad;
        ContextActionService:UnbindActivate(p20.activeGamepad, Enum.KeyCode.ButtonR2);

        return;
    end;

    warn("Gamepad:OnCurrentGamepadDisconnected found the supposedly disconnected gamepad in connectedGamepads.");
    p20:UnbindContextActions();
    p20.activeGamepad = None;
end;

function u1.ConnectGamepadConnectionListeners(u21) -- Line: 212
    -- upvalues: UserInputService (copy)
    u21.gamepadConnectedConn = UserInputService.GamepadConnected:Connect(function(p22) -- Line: 213
        -- upvalues: u21 (copy)
        u21:OnNewGamepadConnected();
    end);
    u21.gamepadDisconnectedConn = UserInputService.GamepadDisconnected:Connect(function(p23) -- Line: 217
        -- upvalues: u21 (copy)
        if u21.activeGamepad == p23 then
            u21:OnCurrentGamepadDisconnected();
        end;
    end);
end;

function u1.DisconnectGamepadConnectionListeners(p24) -- Line: 225
    if p24.gamepadConnectedConn then
        p24.gamepadConnectedConn:Disconnect();
        p24.gamepadConnectedConn = nil;
    end;

    if p24.gamepadDisconnectedConn then
        p24.gamepadDisconnectedConn:Disconnect();
        p24.gamepadDisconnectedConn = nil;
    end;
end;

return u1;