-- ModuleScript: CameraInput
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/CameraInput

-- Decompiled with Potassium's decompiler.

local ContextActionService = game:GetService("ContextActionService");
local UserInputService = game:GetService("UserInputService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserGameSettings = UserSettings():GetService("UserGameSettings");
local VRService = game:GetService("VRService");
game:GetService("StarterGui");
local GuiService = game:GetService("GuiService");
local LocalPlayer = Players.LocalPlayer;
local Value = Enum.ContextActionPriority.Default.Value;
local u1 = Vector2.new(1, 0.77) * 0.008726646259971648;
local u2 = Vector2.new(1, 0.77) * 0.12217304763960307;
local u3 = Vector2.new(1, 0.66) * 0.017453292519943295;
local u4 = Vector2.new(1, 0.77) * 0.06981317007977318;

local function v5() -- Line: 22
    -- upvalues: LocalPlayer (copy), u4 (ref)
    local Attribute = LocalPlayer:GetAttribute("S_Sensitivity");

    if not (Attribute and LocalPlayer:GetAttribute("Console")) then
        u4 = Vector2.new(1, 0.77) * 0.06981317007977318;

        return;
    end;

    u4 = Vector2.new(1, 0.77) * math.rad(4 + (Attribute - 1));
end;

v5();
LocalPlayer:GetAttributeChangedSignal("S_Sensitivity"):Connect(v5);
LocalPlayer:GetAttributeChangedSignal("Console"):Connect(v5);
v5();
local u6 = Vector2.new(1, 0.66) * 0.017453292519943295;

local function v8() -- Line: 37
    -- upvalues: LocalPlayer (copy), u3 (ref), u6 (copy)
    local Attribute = LocalPlayer:GetAttribute("S_MobileSensitivity");
    local v7 = (typeof(Attribute) ~= "number" or Attribute ~= Attribute) and 0 or Attribute;
    u3 = u6 * math.max(0.1, 1 + v7 / 2);
end;

local Attribute = LocalPlayer:GetAttribute("S_MobileSensitivity");
local v9 = (typeof(Attribute) ~= "number" or Attribute ~= Attribute) and 0 or Attribute;
u3 = u6 * math.max(0.1, 1 + v9 / 2);
LocalPlayer:GetAttributeChangedSignal("S_MobileSensitivity"):Connect(v8);
local Attribute2 = LocalPlayer:GetAttribute("S_InvertCameraY");
LocalPlayer:GetAttributeChangedSignal("S_InvertCameraY"):Connect(function() -- Line: 47
    -- upvalues: Attribute2 (ref), LocalPlayer (copy)
    Attribute2 = LocalPlayer:GetAttribute("S_InvertCameraY");
end);
local success, result = pcall(function() -- Line: 59
    return UserSettings():IsUserFeatureEnabled("UserResetTouchStateOnMenuOpen");
end);
local u10 = success and result;
local BindableEvent = Instance.new("BindableEvent");
local BindableEvent2 = Instance.new("BindableEvent");
local Event = BindableEvent.Event;
local Event2 = BindableEvent2.Event;
UserInputService.InputBegan:Connect(function(p11, p12) -- Line: 73
    -- upvalues: BindableEvent (copy)
    if not p12 and p11.UserInputType == Enum.UserInputType.MouseButton2 then
        BindableEvent:Fire();
    end;
end);
UserInputService.InputEnded:Connect(function(p13, p14) -- Line: 79
    -- upvalues: BindableEvent2 (copy)
    if p13.UserInputType == Enum.UserInputType.MouseButton2 then
        BindableEvent2:Fire();
    end;
end);
local u15 = 0.1;

local function upddeadzone() -- Line: 90
    -- upvalues: LocalPlayer (copy), u15 (ref)
    local Attribute3 = LocalPlayer:GetAttribute("S_StickDeadzone");
    u15 = typeof(Attribute3) == "number" and (Attribute3 >= 0 and math.min(Attribute3, 0.5)) or 0.1;
end;

local Attribute3 = LocalPlayer:GetAttribute("S_StickDeadzone");
u15 = typeof(Attribute3) == "number" and Attribute3 >= 0 and (math.min(Attribute3, 0.5) or 0.1) or 0.1;
LocalPlayer:GetAttributeChangedSignal("S_StickDeadzone"):Connect(upddeadzone);

local function thumbstickCurve(p16) -- Line: 98
    -- upvalues: u15 (ref)
    local v17 = (math.abs(p16) - u15) / (1 - u15) * 2;
    local v18 = (math.exp(v17) - 1) / 6.38905609893065;

    return math.sign(p16) * math.clamp(v18, 0, 1);
end;

local function adjustTouchPitchSensitivity(p19) -- Line: 112
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return p19;
    end;

    local v20 = workspace_CurrentCamera.CFrame:ToEulerAnglesYXZ();

    if p19.Y * v20 >= 0 then
        return p19;
    end;

    local v21 = (1 - (math.abs(v20) * 2 / 3.141592653589793) ^ 0.75) * 0.75 + 0.25;

    return Vector2.new(1, v21) * p19;
end;

local function isInDynamicThumbstickArea(p22: vector) -- Line: 138
    -- upvalues: LocalPlayer (copy)
    local v23 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v23 then
        v23 = v23:FindFirstChild("TouchGui");
    end;

    local v24;

    if v23 then
        v24 = v23:FindFirstChild("TouchControlFrame");
    else
        v24 = v23;
    end;

    if v24 then
        v24 = v24:FindFirstChild("DynamicThumbstickFrame");
    end;

    if not v24 then
        return false;
    end;

    if not v23.Enabled then
        return false;
    end;

    local AbsolutePosition = v24.AbsolutePosition;
    local v25 = AbsolutePosition + v24.AbsoluteSize;
    local v26;

    if p22.X >= AbsolutePosition.X and (p22.Y >= AbsolutePosition.Y and p22.X <= v25.X) then
        v26 = p22.Y <= v25.Y;
    else
        v26 = false;
    end;

    return v26;
end;

local u27 = 0.016666666666666666;
RunService.Stepped:Connect(function(p28, p29) -- Line: 163
    -- upvalues: u27 (ref)
    u27 = p29;
end);
local u30 = {};
local u31 = {};
local u32 = 0;

local function incPanInputCount() -- Line: 173
    -- upvalues: u32 (ref)
    u32 = math.max(0, u32 + 1);
end;

local function decPanInputCount() -- Line: 177
    -- upvalues: u32 (ref)
    u32 = math.max(0, u32 - 1);
end;

local function resetPanInputCount() -- Line: 181
    -- upvalues: u32 (ref)
    u32 = 0;
end;

local u33 = {
    Thumbstick2 = Vector2.new()
};
local u34 = {
    Left = 0,
    Right = 0,
    I = 0,
    O = 0
};
local u35 = {
    Wheel = 0,
    Pinch = 0,
    Movement = Vector2.new(),
    Pan = Vector2.new()
};
local u36 = {
    Pinch = 0,
    Move = Vector2.new()
};
local BindableEvent3 = Instance.new("BindableEvent");
u30.gamepadZoomPress = BindableEvent3.Event;
local u37 = nil;
local u38 = nil;
local u39 = nil;

local function guinavigation() -- Line: 210
    -- upvalues: GuiService (copy), LocalPlayer (copy)
    return GuiService.MenuIsOpen or (GuiService.SelectedObject ~= nil and true or (LocalPlayer:GetAttribute("GameTopbarMenuOpen") or (LocalPlayer:GetAttribute("GameEmotesNavigation") == true and true or (LocalPlayer:GetAttribute("GameExtraSettingsOpen") or LocalPlayer:GetAttribute("GameControllerRebinding")))));
end;

function u30.getGamepadZoomHold() -- Line: 216
    -- upvalues: u37 (ref), guinavigation (copy), UserInputService (copy), VRService (copy), u38 (ref), u39 (ref)
    if not u37 then
        return 0;
    end;

    if guinavigation() or (UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or VRService.VREnabled) then
        u37 = nil;
        u38 = nil;
        u39 = nil;

        return 0;
    end;

    local os_clock_ret = os.clock();
    local v40 = os_clock_ret - math.max(u37 + 0.35, u38 or u37 + 0.35);
    u38 = os_clock_ret;

    return math.clamp(v40, 0, 0.1) * 12, u37;
end;

local u41 = VRService.VREnabled and Instance.new("BindableEvent") or nil;

if VRService.VREnabled then
    u30.gamepadReset = u41.Event;
end;

function u30.getgamepadinput() -- Line: 239
    -- upvalues: UserInputService (copy), guinavigation (copy), u33 (copy)
    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and not guinavigation() then
        return u33.Thumbstick2;
    end;

    return Vector2.zero;
end;

function u30.getRotationActivated() -- Line: 247
    -- upvalues: u32 (ref), u30 (copy)
    return u32 > 0 and true or u30.getgamepadinput().Magnitude > 0;
end;

function u30.getRotation(p42: boolean?) -- Line: 251
    -- upvalues: UserGameSettings (copy), u34 (copy), u27 (ref), u30 (copy), Attribute2 (ref), u35 (copy), adjustTouchPitchSensitivity (copy), u36 (copy), u4 (ref), u1 (copy), u2 (copy), u3 (ref)
    local Vector2_new_ret = Vector2.new(1, UserGameSettings:GetCameraYInvertValue());
    local v43 = Vector2.new(u34.Right - u34.Left, 0) * u27;
    local v44 = u30.getgamepadinput() * Vector2.new(1, Attribute2 and -1 or 1);
    local Movement = u35.Movement;
    local Pan = u35.Pan;
    local v45 = adjustTouchPitchSensitivity(u36.Move);

    if p42 then
        v43 = Vector2.new();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v46 = workspace_CurrentCamera and (workspace_CurrentCamera:GetAttribute("AimSensitivity") or 1) or 1;
    local v47 = v43 * 2.0943951023931953 + v44 * u4 * v46 + Movement * u1 + Pan * u2 + v45 * u3 * v46;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera:GetAttribute("AimAssist");
    end;

    if typeof(workspace_CurrentCamera) == "Vector2" then
        return v47 * Vector2_new_ret + workspace_CurrentCamera;
    end;

    return v47 * Vector2_new_ret;
end;

function u30.getZoomDelta() -- Line: 282
    -- upvalues: u34 (copy), u35 (copy), u36 (copy)
    return (u34.O - u34.I) * 0.1 + (-u35.Wheel + u35.Pinch) * 1 + -u36.Pinch * 0.04;
end;

local function thumbstick(p48, p49, p50) -- Line: 290
    -- upvalues: u33 (copy), guinavigation (copy), thumbstickCurve (ref)
    local Position = p50.Position;
    local Name = p50.KeyCode.Name;
    local v51;

    if guinavigation() or (p49 == Enum.UserInputState.Cancel or p49 == Enum.UserInputState.End) then
        v51 = Vector2.zero;
    else
        v51 = Vector2.new(thumbstickCurve(Position.X), -thumbstickCurve(Position.Y));
    end;

    u33[Name] = v51;

    return Enum.ContextActionResult.Pass;
end;

local function mouseMovement(p52) -- Line: 300
    -- upvalues: u35 (copy)
    local Delta = p52.Delta;
    u35.Movement = Vector2.new(Delta.X, Delta.Y);
end;

local function mouseWheel(p53, p54, p55) -- Line: 305
    -- upvalues: u35 (copy)
    u35.Wheel = p55.Position.Z;

    return Enum.ContextActionResult.Pass;
end;

local function keypress(p56, p57, p58) -- Line: 310
    -- upvalues: u34 (copy)
    u34[p58.KeyCode.Name] = p57 == Enum.UserInputState.Begin and 1 or 0;
end;

local function gamepadZoomPress(p59, p60, p61) -- Line: 314
    -- upvalues: VRService (copy), BindableEvent3 (copy), guinavigation (copy), UserInputService (copy), u37 (ref), u38 (ref), u39 (ref)
    if VRService.VREnabled then
        if p60 == Enum.UserInputState.Begin then
            BindableEvent3:Fire();
        end;

        return;
    end;

    if p60 ~= Enum.UserInputState.Begin then
        if p60 == Enum.UserInputState.End or p60 == Enum.UserInputState.Cancel then
            if u39 and p61.UserInputType ~= u39 then
                return Enum.ContextActionResult.Pass;
            end;

            local v62 = u37;

            if v62 then
                if p61.UserInputType == u39 and p60 == Enum.UserInputState.End then
                    v62 = os.clock() - u37 < 0.35;
                else
                    v62 = false;
                end;
            end;

            u37 = nil;
            u38 = nil;
            u39 = nil;

            if v62 and (not guinavigation() and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad) then
                BindableEvent3:Fire();
            end;
        end;

        return;
    end;

    if guinavigation() or UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
        return Enum.ContextActionResult.Pass;
    end;

    local os_clock_ret = os.clock();
    u37 = os_clock_ret;
    u38 = nil;
    u39 = p61.UserInputType;
end;

local function gamepadReset(p63, p64, p65) -- Line: 344
    -- upvalues: u41 (copy)
    if p64 == Enum.UserInputState.Begin then
        u41:Fire();
    end;
end;

local function resetInputDevices() -- Line: 350
    -- upvalues: u37 (ref), u38 (ref), u39 (ref), u33 (copy), u34 (copy), u35 (copy), u36 (copy)
    u37 = nil;
    u38 = nil;
    u39 = nil;

    for _, v in pairs({
        u33,
        u34,
        u35,
        u36
    }) do
        local v66 = v;

        for i, v2 in pairs(v) do
            if type(v2) == "boolean" then
                v66[i] = false;
            else
                v66[i] = v66[i] * 0;
            end;
        end;
    end;
end;

local u67 = {};
local u68 = nil;
local u69 = nil;

local function touchBegan(p70: userdata, p71: boolean) -- Line: 376
    -- upvalues: u68 (ref), isInDynamicThumbstickArea (copy), u32 (ref), u67 (ref)
    assert(p70.UserInputType == Enum.UserInputType.Touch);
    assert(p70.UserInputState == Enum.UserInputState.Begin);

    if u68 == nil and (isInDynamicThumbstickArea(p70.Position) and not p71) then
        u68 = p70;

        return;
    end;

    if not p71 then
        u32 = math.max(0, u32 + 1);
    end;

    u67[p70] = p71;
end;

local function touchEnded(p72: userdata, p73: boolean) -- Line: 396
    -- upvalues: u68 (ref), u67 (ref), u69 (ref), u32 (ref)
    assert(p72.UserInputType == Enum.UserInputType.Touch);
    assert(p72.UserInputState == Enum.UserInputState.End);

    if p72 == u68 then
        u68 = nil;
    end;

    if u67[p72] == false then
        u69 = nil;
        u32 = math.max(0, u32 - 1);
    end;

    u67[p72] = nil;
end;

local u74 = true;

function u30.changePanState(p75) -- Line: 416
    -- upvalues: u74 (ref)
    u74 = p75;
end;

local function touchChanged(p76, p77) -- Line: 420
    -- upvalues: u68 (ref), u67 (ref), u74 (ref), u36 (copy), u69 (ref)
    assert(p76.UserInputType == Enum.UserInputType.Touch);
    assert(p76.UserInputState == Enum.UserInputState.Change);

    if p76 == u68 then
        return;
    end;

    if u67[p76] == nil then
        u67[p76] = p77;
    end;

    local v78 = {};

    for i, v in pairs(u67) do
        if not v then
            table.insert(v78, i);
        end;
    end;

    if #v78 == 1 and (u74 and u67[p76] == false) then
        local Delta = p76.Delta;
        local v79 = u36;
        v79.Move = v79.Move + Vector2.new(Delta.X, Delta.Y);
    end;

    if #v78 ~= 2 then
        u69 = nil;

        return;
    end;

    local Magnitude = (v78[1].Position - v78[2].Position).Magnitude;

    if u69 then
        local v80 = u36;
        v80.Pinch = v80.Pinch + (Magnitude - u69);
    end;

    u69 = Magnitude;
end;

local function resetTouchState() -- Line: 464
    -- upvalues: u67 (ref), u68 (ref), u69 (ref), u10 (ref), u32 (ref)
    u67 = {};
    u68 = nil;
    u69 = nil;

    if u10 then
        u32 = 0;
    end;
end;

local function pointerAction(p81, p82, p83, p84) -- Line: 474
    -- upvalues: u35 (copy)
    if not p84 then
        u35.Wheel = p81;
        u35.Pan = p82;
        u35.Pinch = -p83;
    end;
end;

local function inputBegan(p85, p86) -- Line: 482
    -- upvalues: touchBegan (ref), u32 (ref)
    if p85.UserInputType == Enum.UserInputType.Touch then
        touchBegan(p85, p86);

        return;
    end;

    if p85.UserInputType == Enum.UserInputType.MouseButton2 and not p86 then
        u32 = math.max(0, u32 + 1);
    end;
end;

local function inputChanged(p87, p88) -- Line: 491
    -- upvalues: touchChanged (ref), u35 (copy)
    if p87.UserInputType == Enum.UserInputType.Touch then
        touchChanged(p87, p88);

        return;
    end;

    if p87.UserInputType == Enum.UserInputType.MouseMovement then
        local Delta = p87.Delta;
        u35.Movement = Vector2.new(Delta.X, Delta.Y);
    end;
end;

local function inputEnded(p89, p90) -- Line: 500
    -- upvalues: touchEnded (ref), u32 (ref)
    if p89.UserInputType == Enum.UserInputType.Touch then
        touchEnded(p89, p90);

        return;
    end;

    if p89.UserInputType == Enum.UserInputType.MouseButton2 then
        u32 = math.max(0, u32 - 1);
    end;
end;

local u91 = false;

function u30.setInputEnabled(p92) -- Line: 511
    -- upvalues: u91 (ref), resetInputDevices (copy), resetTouchState (ref), ContextActionService (copy), thumbstick (copy), Value (copy), keypress (copy), VRService (copy), gamepadReset (copy), gamepadZoomPress (copy), u31 (ref), UserInputService (copy), inputBegan (copy), inputChanged (copy), inputEnded (copy), u33 (copy), u39 (ref), u37 (ref), u38 (ref), LocalPlayer (copy), GuiService (copy), pointerAction (copy), u10 (ref)
    if u91 == p92 then
        return;
    end;

    u91 = p92;
    resetInputDevices();
    resetTouchState();

    if u91 then
        ContextActionService:BindActionAtPriority("RbxCameraThumbstick", thumbstick, false, Value, Enum.KeyCode.Thumbstick2);
        ContextActionService:BindActionAtPriority("RbxCameraKeypress", keypress, false, Value, Enum.KeyCode.Left, Enum.KeyCode.Right, Enum.KeyCode.I, Enum.KeyCode.O);

        if VRService.VREnabled then
            ContextActionService:BindAction("RbxCameraGamepadReset", gamepadReset, false, Enum.KeyCode.ButtonL3);
        end;

        ContextActionService:BindAction("RbxCameraGamepadZoom", gamepadZoomPress, false, Enum.KeyCode.ButtonR3);
        table.insert(u31, UserInputService.InputBegan:Connect(inputBegan));
        table.insert(u31, UserInputService.InputChanged:Connect(inputChanged));
        table.insert(u31, UserInputService.InputEnded:Connect(inputEnded));
        table.insert(u31, UserInputService.GamepadDisconnected:Connect(function(p93) -- Line: 559
            -- upvalues: u33 (ref), u39 (ref), u37 (ref), u38 (ref)
            u33.Thumbstick2 = Vector2.zero;

            if p93 == u39 then
                u37 = nil;
                u38 = nil;
                u39 = nil;
            end;
        end));

        local function clearcontroller() -- Line: 567
            -- upvalues: u33 (ref), u37 (ref), u38 (ref), u39 (ref)
            u33.Thumbstick2 = Vector2.zero;
            u37 = nil;
            u38 = nil;
            u39 = nil;
        end;

        local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal("GameEmotesNavigation");
        table.insert(u31, AttributeChangedSignal:Connect(clearcontroller));
        local AttributeChangedSignal2 = LocalPlayer:GetAttributeChangedSignal("GameTopbarMenuOpen");
        table.insert(u31, AttributeChangedSignal2:Connect(clearcontroller));
        local AttributeChangedSignal3 = LocalPlayer:GetAttributeChangedSignal("GameExtraSettingsOpen");
        table.insert(u31, AttributeChangedSignal3:Connect(clearcontroller));
        local AttributeChangedSignal4 = LocalPlayer:GetAttributeChangedSignal("GameControllerRebinding");
        table.insert(u31, AttributeChangedSignal4:Connect(clearcontroller));
        local PropertyChangedSignal = GuiService:GetPropertyChangedSignal("SelectedObject");
        table.insert(u31, PropertyChangedSignal:Connect(function() -- Line: 577
            -- upvalues: GuiService (ref), u33 (ref), u37 (ref), u38 (ref), u39 (ref)
            if GuiService.SelectedObject then
                u33.Thumbstick2 = Vector2.zero;
                u37 = nil;
                u38 = nil;
                u39 = nil;
            end;
        end));
        table.insert(u31, GuiService.MenuOpened:Connect(clearcontroller));
        local PropertyChangedSignal2 = UserInputService:GetPropertyChangedSignal("PreferredInput");
        table.insert(u31, PropertyChangedSignal2:Connect(function() -- Line: 584
            -- upvalues: UserInputService (ref), u33 (ref), u37 (ref), u38 (ref), u39 (ref)
            if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
                u33.Thumbstick2 = Vector2.zero;
                u37 = nil;
                u38 = nil;
                u39 = nil;
            end;
        end));
        table.insert(u31, UserInputService.PointerAction:Connect(pointerAction));

        if u10 then
            local MenuOpened = game:GetService("GuiService").MenuOpened;
            table.insert(u31, MenuOpened:connect(resetTouchState));
        end;
    else
        ContextActionService:UnbindAction("RbxCameraThumbstick");
        ContextActionService:UnbindAction("RbxCameraMouseMove");
        ContextActionService:UnbindAction("RbxCameraMouseWheel");
        ContextActionService:UnbindAction("RbxCameraKeypress");
        ContextActionService:UnbindAction("RbxCameraGamepadZoom");

        if VRService.VREnabled then
            ContextActionService:UnbindAction("RbxCameraGamepadReset");
        end;

        for _, v in pairs(u31) do
            v:Disconnect();
        end;

        u31 = {};
    end;
end;

function u30.getInputEnabled() -- Line: 613
    -- upvalues: u91 (ref)
    return u91;
end;

function u30.resetInputForFrameEnd() -- Line: 617
    -- upvalues: u35 (copy), u36 (copy)
    u35.Movement = Vector2.new();
    u36.Move = Vector2.new();
    u36.Pinch = 0;
    u35.Wheel = 0;
    u35.Pan = Vector2.new();
    u35.Pinch = 0;
end;

UserInputService.WindowFocused:Connect(resetInputDevices);
UserInputService.WindowFocusReleased:Connect(resetInputDevices);
local u94 = false;
local u95 = false;
local u96 = 0;

function u30.getHoldPan() -- Line: 638
    -- upvalues: u94 (ref)
    return u94;
end;

function u30.getTogglePan() -- Line: 642
    -- upvalues: u95 (ref)
    return u95;
end;

function u30.getPanning() -- Line: 646
    -- upvalues: u95 (ref), u94 (ref)
    return u95 or u94;
end;

function u30.setTogglePan(p97: boolean) -- Line: 650
    -- upvalues: u95 (ref)
    u95 = p97;
end;

local u98 = false;
local u99 = nil;
local u100 = nil;

function u30.enableCameraToggleInput() -- Line: 658
    -- upvalues: u98 (ref), u94 (ref), u95 (ref), u99 (ref), u100 (ref), Event (ref), u96 (ref), Event2 (ref), UserInputService (copy)
    if u98 then
        return;
    end;

    u98 = true;
    u94 = false;
    u95 = false;

    if u99 then
        u99:Disconnect();
    end;

    if u100 then
        u100:Disconnect();
    end;

    u99 = Event:Connect(function() -- Line: 675
        -- upvalues: u94 (ref), u96 (ref)
        u94 = true;
        u96 = tick();
    end);
    u100 = Event2:Connect(function() -- Line: 680
        -- upvalues: u94 (ref), u96 (ref), u95 (ref), UserInputService (ref)
        u94 = false;

        if tick() - u96 < 0.3 and (u95 or UserInputService:GetMouseDelta().Magnitude < 2) then
            u95 = not u95;
        end;
    end);
end;

function u30.disableCameraToggleInput() -- Line: 688
    -- upvalues: u98 (ref), u99 (ref), u100 (ref)
    if not u98 then
        return;
    end;

    u98 = false;

    if u99 then
        u99:Disconnect();
        u99 = nil;
    end;

    if u100 then
        u100:Disconnect();
        u100 = nil;
    end;
end;

return u30;