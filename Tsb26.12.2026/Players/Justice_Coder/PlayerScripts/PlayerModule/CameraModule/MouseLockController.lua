-- ModuleScript: MouseLockController
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/MouseLockController

-- Decompiled with Potassium's decompiler.

local Value = Enum.ContextActionPriority.Default.Value;
local Players = game:GetService("Players");
local ContextActionService = game:GetService("ContextActionService");
local UserInputService = game:GetService("UserInputService");
local GamepadService = game:GetService("GamepadService");
local GuiService = game:GetService("GuiService");
local GameSettings = UserSettings().GameSettings;
local CameraUtils = require(script.Parent:WaitForChild("CameraUtils"));
local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 34
    -- upvalues: u1 (copy), GameSettings (copy), Players (copy), UserInputService (copy), GamepadService (copy), GuiService (copy)
    local u2 = setmetatable({}, u1);
    u2.isMouseLocked = false;
    u2.savedMouseCursor = nil;
    u2.boundKeys = { Enum.KeyCode.LeftShift, Enum.KeyCode.RightShift };
    u2.mouseLockToggledEvent = Instance.new("BindableEvent");
    local BoundKeys = script:FindFirstChild("BoundKeys");

    if not (BoundKeys and BoundKeys:IsA("StringValue")) then
        if BoundKeys then
            BoundKeys:Destroy();
        end;

        BoundKeys = Instance.new("StringValue");
        assert(BoundKeys, "");
        BoundKeys.Name = "BoundKeys";
        BoundKeys.Value = "LeftShift,RightShift";
        BoundKeys.Parent = script;
    end;

    if BoundKeys then
        BoundKeys.Changed:Connect(function(p3) -- Line: 59
            -- upvalues: u2 (copy)
            u2:OnBoundKeysObjectChanged(p3);
        end);
        u2:OnBoundKeysObjectChanged(BoundKeys.Value);
    end;

    GameSettings.Changed:Connect(function(p4) -- Line: 66
        -- upvalues: u2 (copy)
        if p4 == "ControlMode" or p4 == "ComputerMovementMode" then
            u2:UpdateMouseLockAvailability();
        end;
    end);
    Players.LocalPlayer:GetPropertyChangedSignal("DevEnableMouseLock"):Connect(function() -- Line: 73
        -- upvalues: u2 (copy)
        u2:UpdateMouseLockAvailability();
    end);
    Players.LocalPlayer:GetPropertyChangedSignal("DevComputerMovementMode"):Connect(function() -- Line: 78
        -- upvalues: u2 (copy)
        u2:UpdateMouseLockAvailability();
    end);
    Players.LocalPlayer:GetAttributeChangedSignal("S_ShiftlockSkin"):Connect(function() -- Line: 84
        -- upvalues: u2 (copy)
        u2:_updateShiftlockOverlay();
    end);
    Players.LocalPlayer:GetAttributeChangedSignal("S_ShiftlockScale"):Connect(function() -- Line: 87
        -- upvalues: u2 (copy)
        u2:_updateShiftlockOverlay();
    end);
    local PreferredInput = UserInputService.PreferredInput;
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(function() -- Line: 92
        -- upvalues: UserInputService (ref), PreferredInput (ref), u2 (copy)
        local PreferredInput2 = UserInputService.PreferredInput;

        if PreferredInput2 == PreferredInput then
            return;
        end;

        local v5 = PreferredInput2 == Enum.PreferredInput.Touch and true or PreferredInput == Enum.PreferredInput.Touch;
        PreferredInput = PreferredInput2;
        u2:UpdateMouseLockAvailability();

        if v5 then
            return;
        end;

        u2:_updateShiftlockOverlay();
        u2.mouseLockToggledEvent:Fire();
    end);
    GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(function() -- Line: 102
        -- upvalues: UserInputService (ref), u2 (copy)
        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            u2:_updateShiftlockOverlay();
        end;
    end);
    GuiService:GetPropertyChangedSignal("MenuIsOpen"):Connect(function() -- Line: 105
        -- upvalues: UserInputService (ref), u2 (copy)
        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            u2:_updateShiftlockOverlay();
        end;
    end);
    u2:UpdateMouseLockAvailability();

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
        u2:_updateShiftlockOverlay();
    end;

    return u2;
end;

function u1._updateShiftlockOverlay(p6) -- Line: 119
    -- upvalues: Players (copy), UserInputService (copy), GamepadService (copy), GuiService (copy), CameraUtils (copy)
    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer then
        return;
    end;

    local Attribute = LocalPlayer:GetAttribute("S_ShiftlockSkin");
    local v7 = typeof(Attribute) == "string" and Attribute and Attribute or "";
    local v8 = v7:sub(1, 1) == "H";

    if v8 then
        v7 = v7:sub(2) or v7;
    end;

    local Attribute2 = LocalPlayer:GetAttribute("S_ShiftlockScale");
    local v9 = typeof(Attribute2) ~= "number" and 1 or Attribute2;
    local v10 = v7 ~= "";
    local v11 = UserInputService.GamepadEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
    local v12 = not v11;

    if v12 then
        if p6.isMouseLocked == true then
            if v10 then
                v12 = not v8;
            else
                v12 = v10;
            end;
        else
            v12 = false;
        end;
    end;

    local v13;

    if p6.isMouseLocked == true then
        v13 = v8 or v10;
    else
        v13 = false;
    end;

    if v11 then
        v13 = not GamepadService.GamepadCursorEnabled and not GuiService.MenuIsOpen;
        CameraUtils.restoreMouseIcon();
    elseif p6.isMouseLocked and not (v8 or v10) then
        local CursorImage = script:FindFirstChild("CursorImage");
        local v14 = CursorImage and (CursorImage:IsA("StringValue") and CursorImage.Value) or "rbxasset://textures/MouseLockedCursor.png";
        CameraUtils.setMouseIconOverride(v14);
    end;

    if v12 then
        if not (p6._shiftlockGui and p6._shiftlockGui.Parent) then
            local v15 = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 5);

            if not v15 then
                return;
            end;

            local ScreenGui = Instance.new("ScreenGui");
            ScreenGui.Name = "ShiftlockCursorOverlay";
            ScreenGui.ResetOnSpawn = false;
            ScreenGui.IgnoreGuiInset = true;
            ScreenGui.DisplayOrder = 2147483646;
            ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
            ScreenGui.Parent = v15;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "CursorImage";
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.BorderSizePixel = 0;
            ImageLabel.ScaleType = Enum.ScaleType.Fit;
            ImageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY;
            ImageLabel.ZIndex = 999;
            ImageLabel.Parent = ScreenGui;
            p6._shiftlockGui = ScreenGui;
            p6._shiftlockImg = ImageLabel;
        end;

        if not (v7:match("^rbx") or v7:match("^http")) then
            v7 = "rbxassetid://" .. v7;
        end;

        p6._shiftlockImg.Image = v7;
        local math_abs_ret = math.abs(v9);
        local v16 = math.max(math_abs_ret, 0.05) * 0.04;
        p6._shiftlockImg.Size = UDim2.new(v16, 0, v16, 0);
        p6._shiftlockImg.Visible = true;
        p6._shiftlockGui.Enabled = true;
    elseif p6._shiftlockGui then
        p6._shiftlockGui.Enabled = false;
    end;

    UserInputService.MouseIconEnabled = not v13;
end;

function u1.GetIsMouseLocked(p17) -- Line: 195
    -- upvalues: UserInputService (copy)
    return p17.isMouseLocked and UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad;
end;

function u1.GetBindableToggleEvent(p18) -- Line: 199
    return p18.mouseLockToggledEvent.Event;
end;

function u1.GetMouseLockOffset(p19) -- Line: 203
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;
    local v20;

    if LocalPlayer then
        v20 = LocalPlayer:GetAttribute("S_ShiftlockX");
    else
        v20 = LocalPlayer;
    end;

    local v21;

    if LocalPlayer then
        v21 = LocalPlayer:GetAttribute("S_ShiftlockY");
    else
        v21 = LocalPlayer;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:GetAttribute("S_ShiftlockZ");
    end;

    if typeof(v20) == "number" or (typeof(v21) == "number" or typeof(LocalPlayer) == "number") then
        local v22 = typeof(v20) == "number" and v20 and v20 or 1.75;
        local v23 = typeof(v21) == "number" and v21 and v21 or 0;
        local v24 = typeof(LocalPlayer) == "number" and LocalPlayer and LocalPlayer or 0;

        return Vector3.new(v22, v23, v24);
    end;

    local CameraOffset = script:FindFirstChild("CameraOffset");

    if CameraOffset and CameraOffset:IsA("Vector3Value") then
        return CameraOffset.Value;
    end;

    if CameraOffset then
        CameraOffset:Destroy();
    end;

    local Vector3Value = Instance.new("Vector3Value");
    assert(Vector3Value, "");
    Vector3Value.Name = "CameraOffset";
    Vector3Value.Value = Vector3.new(1.75, 0, 0);
    Vector3Value.Parent = script;

    return not (Vector3Value and Vector3Value.Value) and Vector3.new(1.75, 0, 0) or Vector3Value.Value;
end;

function u1.UpdateMouseLockAvailability(p25) -- Line: 238
    -- upvalues: Players (copy), GameSettings (copy), UserInputService (copy)
    local v26;

    if GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch then
        v26 = true;
    else
        v26 = UserInputService.TouchEnabled and UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse;
    end;

    local v27 = Players.LocalPlayer.DevEnableMouseLock and (v26 and GameSettings.ComputerMovementMode ~= Enum.ComputerMovementMode.ClickToMove) and not (Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable);

    if v27 ~= p25.enabled then
        p25:EnableMouseLock(v27);
    end;
end;

function u1.OnBoundKeysObjectChanged(p28: table, p29: string) -- Line: 250
    p28.boundKeys = {};

    for i in string.gmatch(p29, "[^%s,]+") do
        local v30 = i;

        for _, v in pairs(Enum.KeyCode:GetEnumItems()) do
            if v30 == v.Name then
                p28.boundKeys[#p28.boundKeys + 1] = v;
                break;
            end;
        end;
    end;

    p28:UnbindContextActions();
    p28:BindContextActions();
end;

function u1.OnMouseLockToggled(p31) -- Line: 265
    -- upvalues: UserInputService (copy), Players (copy), CameraUtils (copy)
    p31.isMouseLocked = not p31.isMouseLocked;

    if p31.isMouseLocked and UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:GetAttribute("S_ShiftlockSkin");
        end;

        local v32 = typeof(LocalPlayer) == "string" and LocalPlayer and LocalPlayer or "";
        local v33 = v32:sub(1, 1) == "H";

        if v33 then
            v32 = v32:sub(2) or v32;
        end;

        if not v33 then
            if v32 == "" then
                local CursorImage = script:FindFirstChild("CursorImage");

                if CursorImage and (CursorImage:IsA("StringValue") and CursorImage.Value) then
                    CameraUtils.setMouseIconOverride(CursorImage.Value);
                else
                    if CursorImage then
                        CursorImage:Destroy();
                    end;

                    local StringValue = Instance.new("StringValue");
                    assert(StringValue, "");
                    StringValue.Name = "CursorImage";
                    StringValue.Value = "rbxasset://textures/MouseLockedCursor.png";
                    StringValue.Parent = script;
                    CameraUtils.setMouseIconOverride("rbxasset://textures/MouseLockedCursor.png");
                end;
            else
                if not (v32:match("^rbx") or v32:match("^http")) then
                    v32 = "rbxassetid://" .. v32;
                end;

                CameraUtils.setMouseIconOverride(v32);
            end;
        end;
    else
        CameraUtils.restoreMouseIcon();
    end;

    p31:_updateShiftlockOverlay();
    p31.mouseLockToggledEvent:Fire();
end;

function u1.DoMouseLockSwitch(p34, p35, p36, p37) -- Line: 310
    if p36 ~= Enum.UserInputState.Begin then
        return Enum.ContextActionResult.Pass;
    end;

    p34:OnMouseLockToggled();

    return Enum.ContextActionResult.Sink;
end;

function u1.BindContextActions(u38) -- Line: 318
    -- upvalues: ContextActionService (copy), Value (copy)
    ContextActionService:BindActionAtPriority("MouseLockSwitchAction", function(p39, p40, p41) -- Line: 319
        -- upvalues: u38 (copy)
        return u38:DoMouseLockSwitch(p39, p40, p41);
    end, false, Value, unpack(u38.boundKeys));
end;

function u1.UnbindContextActions(p42) -- Line: 324
    -- upvalues: ContextActionService (copy)
    ContextActionService:UnbindAction("MouseLockSwitchAction");
end;

function u1.IsMouseLocked(p43) -- Line: 328
    local v44 = p43.enabled and p43:GetIsMouseLocked();

    return v44;
end;

function u1.EnableMouseLock(p45: table, p46: boolean) -- Line: 332
    -- upvalues: CameraUtils (copy)
    if p46 ~= p45.enabled then
        p45.enabled = p46;

        if p45.enabled then
            p45:BindContextActions();

            return;
        end;

        CameraUtils.restoreMouseIcon();
        p45:UnbindContextActions();

        if p45.isMouseLocked then
            p45.mouseLockToggledEvent:Fire();
        end;

        p45.isMouseLocked = false;
        p45:_updateShiftlockOverlay();
    end;
end;

return u1;