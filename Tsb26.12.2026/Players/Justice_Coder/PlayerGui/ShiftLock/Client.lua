-- LocalScript: Client
-- Path: Players/Justice_Coder/PlayerGui/ShiftLock/Client

-- Decompiled with Potassium's decompiler.

local _ = Enum.KeyCode.ButtonR2;
local UserInputService = game:GetService("UserInputService");
local RunService = game:GetService("RunService");
local GuiService = game:GetService("GuiService");
local LocalPlayer = game.Players.LocalPlayer;
local CameraInput = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("CameraModule"):WaitForChild("CameraInput"));
local u1 = UserInputService.PreferredInput == Enum.PreferredInput.Touch;
local u2 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
local UserGameSettings = UserSettings():GetService("UserGameSettings");

local function buildOffset() -- Line: 20
    -- upvalues: LocalPlayer (copy)
    local Attribute = LocalPlayer:GetAttribute("S_ShiftlockX");
    local Attribute2 = LocalPlayer:GetAttribute("S_ShiftlockY");
    local Attribute3 = LocalPlayer:GetAttribute("S_ShiftlockZ");

    return CFrame.new(typeof(Attribute) == "number" and Attribute and Attribute or 1.75, typeof(Attribute2) == "number" and Attribute2 and Attribute2 or 0, typeof(Attribute3) == "number" and Attribute3 and Attribute3 or 0);
end;

local u3 = buildOffset();
LocalPlayer:GetAttributeChangedSignal("S_ShiftlockX"):Connect(function() -- Line: 31
    -- upvalues: u3 (ref), buildOffset (copy)
    u3 = buildOffset();
end);
LocalPlayer:GetAttributeChangedSignal("S_ShiftlockY"):Connect(function() -- Line: 32
    -- upvalues: u3 (ref), buildOffset (copy)
    u3 = buildOffset();
end);
LocalPlayer:GetAttributeChangedSignal("S_ShiftlockZ"):Connect(function() -- Line: 33
    -- upvalues: u3 (ref), buildOffset (copy)
    u3 = buildOffset();
end);
local script_BillboardGui = script.BillboardGui;
script_BillboardGui.Parent = workspace.Cutscenes.Billboard;
script_BillboardGui.Enabled = true;
local u4 = nil;
local Mouse = LocalPlayer:GetMouse();

local function u9() -- Line: 41
    -- upvalues: LocalPlayer (copy)
    local v5 = nil;
    local v6 = 100;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Character = LocalPlayer.Character;

    if Character and Character.PrimaryPart then
        local PrimaryPart = Character.PrimaryPart;
        local Vector2_new_ret = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2);

        for _, v in pairs(workspace.Live:children()) do
            if v ~= Character and v:IsA("Model") then
                local PrimaryPart2 = v.PrimaryPart;
                local v7 = v:FindFirstChild("HumanoidRootPart") or PrimaryPart2;

                if v:FindFirstChild("Humanoid") and (v.Humanoid.Health ~= 0 and PrimaryPart2) then
                    local v8 = workspace_CurrentCamera:WorldToViewportPoint(v7.Position);
                    local magnitude = (Vector2.new(v8.X, v8.Y) - Vector2_new_ret).magnitude;

                    if magnitude < v6 and (PrimaryPart2.Position - PrimaryPart.Position).magnitude <= 100 then
                        v5 = v;
                        v6 = magnitude;
                    end;
                end;
            end;
        end;

        return v5;
    end;
end;

local u10 = nil;
local u11 = nil;
local u12 = nil;

local function isShiftlockActive() -- Line: 78
    -- upvalues: u1 (ref), LocalPlayer (copy), u2 (ref)
    if u1 then
        local v13;

        if LocalPlayer:GetAttribute("S_ShiftLocks") == false then
            v13 = false;
        else
            v13 = LocalPlayer:GetAttribute("ShiftLockOn") ~= true;
        end;

        return v13;
    end;

    if u2 then
        return LocalPlayer:GetAttribute("S_ShiftLocks") ~= false;
    end;

    return false;
end;

local function updateShiftlockOverlay() -- Line: 87
    -- upvalues: LocalPlayer (copy), u1 (ref), u2 (ref), GuiService (copy), UserInputService (copy), u12 (ref), u10 (ref), u11 (ref)
    local Attribute = LocalPlayer:GetAttribute("S_ShiftlockSkin");
    local v14 = typeof(Attribute) == "string" and Attribute and Attribute or "";
    local v15 = v14:sub(1, 1) == "H";

    if v15 then
        v14 = v14:sub(2) or v14;
    end;

    local Attribute2 = LocalPlayer:GetAttribute("S_ShiftlockScale");
    local v16 = typeof(Attribute2) ~= "number" and 1 or Attribute2;
    local v17;

    if u1 then
        if LocalPlayer:GetAttribute("S_ShiftLocks") == false then
            v17 = false;
        else
            v17 = LocalPlayer:GetAttribute("ShiftLockOn") ~= true;
        end;
    elseif u2 then
        v17 = LocalPlayer:GetAttribute("S_ShiftLocks") ~= false;
    else
        v17 = false;
    end;

    local v18 = game:GetService("GamepadService").GamepadCursorEnabled or GuiService.MenuIsOpen;

    if UserInputService.TouchEnabled then
        if u2 then
            if u12 == nil then
                u12 = UserInputService.MouseIconEnabled;
            end;

            UserInputService.MouseIconEnabled = v18;
        elseif u12 ~= nil then
            UserInputService.MouseIconEnabled = u12;
            u12 = nil;
        end;
    end;

    if not (v17 and not v15 and not (u2 and v18)) then
        if u10 then
            u10.Enabled = false;
        end;

        return;
    end;

    if not (u10 and u10.Parent) then
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "MobileShiftlockCursor";
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.DisplayOrder = 2147483646;
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        ScreenGui.Parent = PlayerGui;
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
        u10 = ScreenGui;
        u11 = ImageLabel;
    end;

    if v14 == "" then
        v14 = "rbxasset://textures/MouseLockedCursor.png";
    elseif not (v14:match("^rbx") or v14:match("^http")) then
        v14 = "rbxassetid://" .. v14;
    end;

    u11.Image = v14;
    local math_abs_ret = math.abs(v16);
    local v19 = math.max(math_abs_ret, 0.05) * 0.04;
    u11.Size = UDim2.new(v19, 0, v19, 0);
    u11.Visible = true;
    u10.Enabled = true;
end;

LocalPlayer:GetAttributeChangedSignal("ShiftLockOn"):Connect(updateShiftlockOverlay);
LocalPlayer:GetAttributeChangedSignal("S_ShiftLocks"):Connect(updateShiftlockOverlay);
LocalPlayer:GetAttributeChangedSignal("S_ShiftlockSkin"):Connect(updateShiftlockOverlay);
LocalPlayer:GetAttributeChangedSignal("S_ShiftlockScale"):Connect(updateShiftlockOverlay);
task.spawn(updateShiftlockOverlay);
local ImageLabel = game.Players.LocalPlayer.PlayerGui:WaitForChild("Emotes"):WaitForChild("ImageLabel");
ImageLabel:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 169
    -- upvalues: u2 (ref), ImageLabel (copy), LocalPlayer (copy), GuiService (copy)
    if not u2 then
        return;
    end;

    if not ImageLabel.Visible then
        game:GetService("GamepadService"):DisableGamepadCursor();

        return;
    end;

    if LocalPlayer:GetAttribute("GameEmotesNavigation") then
        return;
    end;

    local SelectedObject = GuiService.SelectedObject;

    if SelectedObject and SelectedObject:GetAttribute("GameTopbarKeepFocus") then
        return;
    end;

    game:GetService("GamepadService"):EnableGamepadCursor(ImageLabel);
end);
local _ = script.ImageLabel;
local u20 = false;
local u21 = 0;
UserInputService.InputEnded:Connect(function(p22, p23) -- Line: 198
    -- upvalues: u20 (ref)
    if p22.KeyCode == u20 then
        u20 = false;
    end;
end);
UserInputService.InputBegan:Connect(function(p24, p25) -- Line: 206
    -- upvalues: u2 (ref), GuiService (copy), LocalPlayer (copy), u20 (ref), u21 (ref), u9 (copy), u4 (ref), script_BillboardGui (copy)
    if p25 or (not u2 or (GuiService.MenuIsOpen or (game:GetService("GamepadService").GamepadCursorEnabled or (GuiService.SelectedObject or (LocalPlayer:GetAttribute("GameTopbarMenuOpen") or (LocalPlayer:GetAttribute("GameExtraSettingsOpen") or LocalPlayer:GetAttribute("GameControllerRebinding"))))))) then
        return;
    end;

    if p24.KeyCode.Name == (LocalPlayer:GetAttribute("S_ControllerShiftLock") or "DPadLeft") then
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("Communicate");
        end;

        if Character then
            local v26 = LocalPlayer:GetAttribute("S_ShiftLocks") == false;
            LocalPlayer:SetAttribute("S_ShiftLocks", v26);
            Character:FireServer({
                Goal = "Adjust Setting",
                setting = "S_ShiftLocks",
                set = v26
            });
        end;
    elseif p24.KeyCode.Name == (LocalPlayer:GetAttribute("S_ControllerEmotes") or "DPadRight") then
        local _ = game.Players.LocalPlayer.PlayerGui.Emotes.ImageLabel;
        u20 = p24.KeyCode;
        spawn(function() -- Line: 229
            -- upvalues: u20 (ref), u2 (ref), LocalPlayer (ref)
            local v27 = tick();

            repeat
                task.wait();
            until tick() - v27 >= 0.5;

            if not (u20 and (u2 and not (LocalPlayer:GetAttribute("GameExtraSettingsOpen") or LocalPlayer:GetAttribute("GameControllerRebinding")))) then
                return;
            end;

            if shared.emotegui then
                shared.emotegui();
            end;
        end);
    end;

    if p24.KeyCode.Name == (LocalPlayer:GetAttribute("S_ControllerLockOn") or "ButtonL3") then
        u21 = 0;
        local v28 = u9();
        local v29;

        if v28 then
            v29 = v28.PrimaryPart;
        else
            v29 = v28;
        end;

        if u4 or not v29 then
            u4 = nil;
            script_BillboardGui.Adornee = nil;

            return;
        end;

        u4 = v28;
        script_BillboardGui.Adornee = v29;
    end;
end);

for _, v in ipairs({ script.Xbox, script.PS }) do
    v.Parent = script.Parent;
    v.Visible = false;
    v.Size = UDim2.new(0, 125, 0, 260);
    v.Position = UDim2.new(0, 0, 1, -265);
end;

local function _(p30) -- Line: 271
    -- upvalues: LocalPlayer (copy)
    local Attribute = LocalPlayer:GetAttribute(p30);

    if typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (Attribute < 0 or not Attribute)) then
        Attribute = nil;
    end;

    return Attribute;
end;

local function u40(p31, p32) -- Line: 276
    -- upvalues: LocalPlayer (copy), CameraInput (copy), u21 (ref)
    local v33 = p31.Position + Vector3.new(0, 0.75, 0);
    local Unit = (p32.Position - v33).Unit;

    if LocalPlayer:GetAttribute("S_ManualAim") == true then
        if CameraInput.getgamepadinput().Magnitude > 0 then
            local os_clock_ret = os.clock();
            local Attribute = LocalPlayer:GetAttribute("S_ManualAimTime");

            if typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (Attribute < 0 or not Attribute)) then
                Attribute = nil;
            end;

            u21 = os_clock_ret + (Attribute or 0.25);
        end;

        if os.clock() < u21 then
            Unit = p31.LookVector;
        end;
    end;

    local Attribute = LocalPlayer:GetAttribute("S_LockOnVertical");

    if typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (Attribute < 0 or not Attribute)) then
        Attribute = nil;
    end;

    if Attribute and (Attribute < 1 and Unit ~= p31.LookVector) then
        local v34 = p31:ToEulerAnglesYXZ();
        local v35, v36 = CFrame.new(Vector3.new(0, 0, 0), Unit):ToEulerAnglesYXZ();
        Unit = CFrame.fromEulerAnglesYXZ(v34 + (v35 - v34) * math.min(Attribute, 1), v36, 0).LookVector;
    end;

    local Attribute2 = LocalPlayer:GetAttribute("S_LockOnRestZone");

    if typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (Attribute2 < 0 or not Attribute2)) then
        Attribute2 = nil;
    end;

    if Attribute2 and (Attribute2 > 0 and Unit ~= p31.LookVector) then
        local math_min_ret = math.min(Attribute2, 20);
        local math_rad_ret = math.rad(math_min_ret);
        local v37 = p31.LookVector:Dot(Unit);
        local math_clamp_ret = math.clamp(v37, -1, 1);
        local math_acos_ret = math.acos(math_clamp_ret);
        local v38 = math_acos_ret > 0 and math.max(math_acos_ret - math_rad_ret, 0) / math_acos_ret or 0;
        local v39 = p31.LookVector:Lerp(Unit, v38);

        if v39.Magnitude > 0.001 then
            Unit = v39.Unit;
        end;
    end;

    if Unit ~= Unit then
        Unit = p31.LookVector;
    end;

    return CFrame.new(v33, v33 + Unit) * CFrame.new(0.35, 0, 0);
end;

local function OnStep(p41) -- Line: 313
    -- upvalues: LocalPlayer (copy), u4 (ref), script_BillboardGui (copy), u40 (copy), u2 (ref), u1 (ref), UserGameSettings (copy), u3 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and (workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable and (not LocalPlayer:GetAttribute("NoShiftlock") or (LocalPlayer:GetAttribute("DiedTime") or 0) <= 1)) and (workspace_CurrentCamera.Focus.Position - workspace_CurrentCamera.CFrame.Position).Magnitude >= 0.99 then
        local CFrame2 = workspace_CurrentCamera.CFrame;
        local v42 = false;

        if u4 and u4.Parent then
            local PrimaryPart = u4.PrimaryPart;

            if PrimaryPart then
                if (PrimaryPart.Position - workspace_CurrentCamera.CFrame.Position).magnitude > 165 then
                    u4 = nil;
                    script_BillboardGui.Adornee = nil;
                elseif not u4:FindFirstChild("BeingGrabbed") then
                    CFrame2 = u40(CFrame2, PrimaryPart);
                    v42 = true;
                end;
            else
                script_BillboardGui.Adornee = nil;
                u4 = nil;
            end;
        else
            u4 = nil;
            script_BillboardGui.Adornee = nil;
        end;

        local v43 = false;

        if u2 then
            v43 = LocalPlayer:GetAttribute("S_ShiftLocks") ~= false;
        elseif u1 then
            if LocalPlayer:GetAttribute("S_ShiftLocks") == false then
                v43 = false;
            else
                v43 = not LocalPlayer:GetAttribute("ShiftLockOn");
            end;
        end;

        if v43 or v42 then
            UserGameSettings.RotationType = LocalPlayer:GetAttribute("CosmeticEditing") and Enum.RotationType.MovementRelative or Enum.RotationType.CameraRelative;
            local v44 = CFrame2 * u3;
            local v45 = CFrame.fromMatrix(workspace_CurrentCamera.Focus.Position, workspace_CurrentCamera.CFrame.RightVector, workspace_CurrentCamera.CFrame.UpVector) * u3;
            local v46 = LocalPlayer.Character and LocalPlayer.Character.PrimaryPart;
            local v47 = v46 and ((v46.Position - v44.Position).Magnitude or 0) or 0;
            local v48 = v46 and ((v46.Position - v45.Position).Magnitude or 0) or 0;

            if v44 == v44 and (v45 == v45 and not (v46 and ((v47 ~= v47 and 2000000000 or v47) >= 2000 or (v48 ~= v48 and 2000000000 or v48) >= 2000))) then
                workspace_CurrentCamera.CFrame = v44;
                workspace_CurrentCamera.Focus = v45;
            end;
        else
            UserGameSettings.RotationType = Enum.RotationType.MovementRelative;
        end;
    end;
end;

local function updhint(p49) -- Line: 374
    -- upvalues: u2 (ref), LocalPlayer (copy)
    if p49:IsA("ImageLabel") and p49.Name == "EmoteControllerIndicator" then
        local v50 = u2 and LocalPlayer:GetAttribute("S_ControllerHints") ~= false;
        p49.Visible = v50;
    end;
end;

local function updinput() -- Line: 380
    -- upvalues: UserInputService (copy), u2 (ref), u20 (ref), u21 (ref), u4 (ref), script_BillboardGui (copy), UserGameSettings (copy), LocalPlayer (copy), u1 (ref), RunService (copy), OnStep (copy), updateShiftlockOverlay (copy)
    local v51 = UserInputService.GamepadEnabled and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
    local v52 = UserInputService.PreferredInput == Enum.PreferredInput.Touch;

    if v51 ~= u2 then
        u20 = false;
        u21 = 0;
        u4 = nil;
        script_BillboardGui.Adornee = nil;

        if v51 then
            UserGameSettings.RotationType = LocalPlayer:GetAttribute("S_ShiftLocks") ~= false and Enum.RotationType.CameraRelative or Enum.RotationType.MovementRelative;
        else
            UserGameSettings.RotationType = Enum.RotationType.MovementRelative;
        end;
    end;

    u2 = v51;
    u1 = v52;
    local v53 = UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonA) == "ButtonCross" and "PS" or "Xbox";
    local v54 = {
        Jump = { "S_ControllerJump", "ButtonA" },
        Block = { "S_ControllerBlock", "ButtonX" },
        Dash = { "S_ControllerDash", "ButtonY" },
        ["Lock On"] = { "S_ControllerLockOn", "ButtonL3" },
        Attack = { "S_ControllerAttack", "ButtonB" }
    };

    for _, v in ipairs({ script.Parent.Xbox, script.Parent.PS }) do
        local v55;

        if v51 then
            if v.Name == v53 then
                v55 = LocalPlayer:GetAttribute("S_ControllerHints") ~= false;
            else
                v55 = false;
            end;
        else
            v55 = v51;
        end;

        v.Visible = v55;

        for _, child in ipairs(v:GetChildren()) do
            local TextLabel = child:FindFirstChild("TextLabel");
            local ImageLabel2 = child:FindFirstChild("ImageLabel");

            if TextLabel then
                TextLabel = v54[TextLabel.Text];
            end;

            if ImageLabel2 and TextLabel then
                ImageLabel2.Image = UserInputService:GetImageForKeyCode(Enum.KeyCode[LocalPlayer:GetAttribute(TextLabel[1]) or TextLabel[2]]);
            end;
        end;
    end;

    script_BillboardGui.Enabled = v51;

    if not v51 then
        game:GetService("GamepadService"):DisableGamepadCursor();
    end;

    for _, descendant in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
        if descendant:IsA("ImageLabel") and descendant.Name == "EmoteControllerIndicator" then
            local v56 = u2 and LocalPlayer:GetAttribute("S_ControllerHints") ~= false;
            descendant.Visible = v56;
        end;
    end;

    RunService:UnbindFromRenderStep("ShiftlockMobile");

    if v51 or v52 then
        RunService:BindToRenderStep("ShiftlockMobile", Enum.RenderPriority.Camera.Value + 1, OnStep);
    end;

    updateShiftlockOverlay();
end;

local u57 = {
    UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(updinput),
    UserInputService:GetPropertyChangedSignal("GamepadEnabled"):Connect(updinput),
    UserInputService.GamepadConnected:Connect(updinput),
    UserInputService.GamepadDisconnected:Connect(updinput),
    game:GetService("GamepadService"):GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(updateShiftlockOverlay),
    GuiService:GetPropertyChangedSignal("MenuIsOpen"):Connect(updateShiftlockOverlay),
    LocalPlayer.PlayerGui.DescendantAdded:Connect(updhint),
    LocalPlayer.CharacterAdded:Connect(function() -- Line: 449
        -- upvalues: u20 (ref), u21 (ref), u4 (ref), script_BillboardGui (copy)
        u20 = false;
        u21 = 0;
        u4 = nil;
        script_BillboardGui.Adornee = nil;
    end)
};

for _, v in ipairs({ "S_ControllerHints", "S_ControllerJump", "S_ControllerBlock", "S_ControllerDash", "S_ControllerLockOn", "S_ControllerEmotes", "S_ControllerAttack" }) do
    local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal(v);
    table.insert(u57, AttributeChangedSignal:Connect(updinput));
end;

u2 = false;
updinput();
script.Destroying:Once(function() -- Line: 464
    -- upvalues: u2 (ref), UserGameSettings (copy), u12 (ref), UserInputService (copy), u57 (copy), RunService (copy)
    if u2 then
        UserGameSettings.RotationType = Enum.RotationType.MovementRelative;
    end;

    if u12 ~= nil then
        UserInputService.MouseIconEnabled = u12;
    end;

    for _, v in ipairs(u57) do
        v:Disconnect();
    end;

    RunService:UnbindFromRenderStep("ShiftlockMobile");
end);
local u58 = nil;
task.spawn(function() -- Line: 482
    -- upvalues: LocalPlayer (copy), u58 (ref)
    local PlayerScripts = LocalPlayer:WaitForChild("PlayerScripts", 10);

    if PlayerScripts then
        PlayerScripts = PlayerScripts:WaitForChild("PlayerModule", 10);
    end;

    if PlayerScripts then
        PlayerScripts = PlayerScripts:WaitForChild("CameraModule", 10);
    end;

    if PlayerScripts then
        PlayerScripts = PlayerScripts:WaitForChild("MouseLockController", 10);
    end;

    u58 = PlayerScripts;
end);
local u59 = false;
local u60 = true;
RunService.RenderStepped:Connect(function() -- Line: 489
    -- upvalues: Mouse (copy), u58 (ref), LocalPlayer (copy), u59 (ref), u60 (ref), UserInputService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v61;

    if workspace_CurrentCamera and workspace_CurrentCamera.CameraType == Enum.CameraType.Scriptable then
        local Icon = Mouse.Icon;
        local v62 = u58 and u58:FindFirstChild("CursorImage");

        if Icon == "" then
            v61 = false;
        elseif Icon == "rbxasset://textures/MouseLockedCursor.png" then
            v61 = true;
        elseif v62 == nil then
            v61 = false;
        else
            v61 = Icon == v62.Value;
        end;

        local v63 = script.Parent and script.Parent:FindFirstChild("SkipButton");
        local v64 = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("CircusSpectate");

        if v61 then
            if v63 then
                v63 = v63.Visible;
            end;

            v61 = not v63;

            if v61 then
                if v64 then
                    v64 = v64.Enabled;
                end;

                v61 = not v64;
            end;
        end;
    else
        v61 = false;
    end;

    if not v61 or u59 then
        if not v61 and u59 then
            u59 = false;

            if not UserInputService.MouseIconEnabled then
                UserInputService.MouseIconEnabled = u60;
            end;
        end;

        return;
    end;

    u59 = true;
    u60 = UserInputService.MouseIconEnabled;
    UserInputService.MouseIconEnabled = false;
end);