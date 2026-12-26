-- ModuleScript: Controls
-- Path: ReplicatedStorage/RaceGame/KartShared/Controls

-- Decompiled with Potassium's decompiler.

local GuiService = game:GetService("GuiService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local DriveInput = script.Parent:WaitForChild("DriveInput");
local u1 = {};

for _, v in { "Drive", "Brake", "Drift", "Item", "Steer" } do
    u1[v] = DriveInput:WaitForChild(v);
end;

local LocalPlayer = Players.LocalPlayer;
local BindableEvent = Instance.new("BindableEvent");
local u2 = {
    driving = false,
    steerOnly = false,
    menu = false,
    Changed = BindableEvent.Event
};
local v3 = {
    X = 0.125,
    Y = 0.125,
    W = 0.75,
    H = 0.75,
    Round = 0.22
};
local v4 = {
    X = 0.16,
    Y = 0.16,
    W = 0.68,
    H = 0.68,
    Round = 0.5
};
local v5 = {
    X = 0.19,
    Y = 0.11,
    W = 0.62,
    H = 0.74,
    Round = 0.25
};

local function icon(p6, p7, p8, p9, p10) -- Line: 26
    return {
        Image = p6,
        Offset = Vector2.new(p7, p8),
        Size = Vector2.new(p9, 128),
        Shape = p10
    };
end;

u2.Icons = {
    W = icon("rbxassetid://85389544177023", 384, 0, 128, v3),
    S = {
        Key = "S",
        Size = Vector2.new(128, 128),
        Shape = v3
    },
    E = icon("rbxassetid://85389544177023", 0, 0, 128, v3),
    Space = icon(
        "rbxassetid://85389544177023",
        0,
        128,
        224,
        {
            X = 0.07,
            Y = 0.125,
            W = 0.86,
            H = 0.75,
            Round = 0.22
        }
    ),
    MouseLeft = icon(
        "rbxassetid://85389544177023",
        512,
        0,
        128,
        {
            X = 0.27,
            Y = 0.13,
            W = 0.46,
            H = 0.74,
            Round = 0.5
        }
    ),
    XboxA = icon("rbxassetid://79538520854232", 128, 0, 128, v4),
    XboxB = icon("rbxassetid://79538520854232", 256, 0, 128, v4),
    XboxLT = icon("rbxassetid://79538520854232", 384, 0, 128, v5),
    XboxRT = icon("rbxassetid://79538520854232", 512, 0, 128, v5),
    PSCross = icon("rbxassetid://79538520854232", 128, 128, 128, v4),
    PSCircle = icon("rbxassetid://79538520854232", 256, 128, 128, v4),
    PSL2 = icon("rbxassetid://79538520854232", 384, 128, 128, v5),
    PSR2 = icon("rbxassetid://79538520854232", 512, 128, 128, v5)
};
u2.Sheets = { "rbxassetid://85389544177023", "rbxassetid://79538520854232" };
u2.List = { {
        Name = "Use",
        Keyboard = { "E" },
        Xbox = { "XboxLT" },
        PlayStation = { "PSL2" }
    }, {
        Name = "Throw",
        Keyboard = { "MouseLeft" },
        Xbox = { "XboxLT" },
        PlayStation = { "PSL2" }
    }, {
        Name = "Drive",
        Keyboard = { "W" },
        Xbox = { "XboxA" },
        PlayStation = { "PSCross" }
    }, {
        Name = "Brake",
        Keyboard = { "S" },
        Xbox = { "XboxB" },
        PlayStation = { "PSCircle" }
    }, {
        Name = "Drift",
        Keyboard = { "Space" },
        Xbox = { "XboxRT" },
        PlayStation = { "PSR2" }
    } };
local u11 = {
    Keyboard = true,
    Xbox = true,
    PlayStation = true,
    Touch = true
};

local function isPlayStation() -- Line: 56
    -- upvalues: UserInputService (copy)
    local success, result = pcall(UserInputService.GetStringForKeyCode, UserInputService, Enum.KeyCode.ButtonA);

    if success then
        success = result == "ButtonCross";
    end;

    return success;
end;

local function findScheme() -- Line: 61
    -- upvalues: RunService (copy), LocalPlayer (copy), u11 (copy), UserInputService (copy)
    local v12 = RunService:IsStudio() and LocalPlayer:GetAttribute("ControlsScheme");

    if u11[v12] then
        return v12;
    end;

    local PreferredInput = UserInputService.PreferredInput;

    if PreferredInput ~= Enum.PreferredInput.Gamepad and not string.find(UserInputService:GetLastInputType().Name, "^Gamepad%d") then
        return PreferredInput == Enum.PreferredInput.Touch and "Touch" or "Keyboard";
    end;

    local success, result = pcall(UserInputService.GetStringForKeyCode, UserInputService, Enum.KeyCode.ButtonA);

    if success then
        success = result == "ButtonCross";
    end;

    return success and "PlayStation" or "Xbox";
end;

local u13 = findScheme();

function u2.scheme() -- Line: 77
    -- upvalues: u13 (ref)
    return u13;
end;

function u2.onPad() -- Line: 81
    -- upvalues: u13 (ref)
    return u13 == "Xbox" and true or u13 == "PlayStation";
end;

local function recheck() -- Line: 85
    -- upvalues: findScheme (copy), u13 (ref), BindableEvent (copy)
    local v14 = findScheme();

    if v14 ~= u13 then
        u13 = v14;
        BindableEvent:Fire();
    end;
end;

UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(recheck);
UserInputService.LastInputTypeChanged:Connect(recheck);
UserInputService.GamepadConnected:Connect(recheck);
LocalPlayer:GetAttributeChangedSignal("ControlsScheme"):Connect(recheck);
local u15 = {};

function u2.held(p16) -- Line: 99
    -- upvalues: u15 (copy), u1 (copy)
    return u15[p16] == true and true or u1[p16]:GetState() == true;
end;

function u2.touch(p17, p18) -- Line: 103
    -- upvalues: u15 (copy)
    u15[p17] = p18 and true or nil;
end;

function u2.steer() -- Line: 107
    -- upvalues: u1 (copy)
    local X = u1.Steer:GetState().X;

    return math.abs(X) < 0.15 and 0 or math.clamp(X, -1, 1);
end;

GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function() -- Line: 112, Name: setInput
    -- upvalues: DriveInput (copy), u2 (copy), GuiService (copy)
    DriveInput.Enabled = u2.driving and GuiService.SelectedObject == nil;
end);

function u2.setDriving(p19, p20) -- Line: 117
    -- upvalues: u2 (copy), DriveInput (copy), GuiService (copy), u15 (copy), BindableEvent (copy)
    local v21;

    if p19 then
        v21 = p20 == true;
    else
        v21 = p19;
    end;

    if u2.driving == p19 and u2.steerOnly == v21 then
        return;
    end;

    u2.driving = p19;
    u2.steerOnly = v21;
    DriveInput.Enabled = u2.driving and GuiService.SelectedObject == nil;

    if not p19 then
        table.clear(u15);
    end;

    BindableEvent:Fire();
end;

function u2.setMenu(p22) -- Line: 130
    -- upvalues: u2 (copy), BindableEvent (copy)
    if u2.menu ~= p22 then
        u2.menu = p22;
        BindableEvent:Fire();
    end;
end;

local u23 = {};
local u24 = 0;

function u2.item() -- Line: 140
    -- upvalues: u23 (copy), u24 (ref)
    return u23.Throw and "Throw" or (u23.Use and "Use" or (os.clock() < u24 and "Wait" or nil));
end;

function u2.offer(p25, p26, p27) -- Line: 144
    -- upvalues: u23 (copy), u24 (ref), BindableEvent (copy)
    if u23[p25] == p26 and not p27 then
        return;
    end;

    u23[p25] = p26;
    u24 = 0;

    if p27 then
        u24 = os.clock() + 1.5;
        task.delay(1.55, function() -- Line: 152
            -- upvalues: u24 (ref), BindableEvent (ref)
            if u24 > 0 and u24 <= os.clock() then
                u24 = 0;
                BindableEvent:Fire();
            end;
        end);
    end;

    BindableEvent:Fire();
end;

function u2.useItem() -- Line: 162
    -- upvalues: u23 (copy), u2 (copy)
    local v28 = u23[u2.item()];

    if v28 then
        v28();
    end;
end;

u1.Item.Pressed:Connect(function() -- Line: 169
    -- upvalues: UserInputService (copy), findScheme (copy), u13 (ref), BindableEvent (copy), u2 (copy)
    if UserInputService:GetFocusedTextBox() then
        return;
    end;

    local v29 = findScheme();

    if v29 ~= u13 then
        u13 = v29;
        BindableEvent:Fire();
    end;

    u2.useItem();
end);

function u2.available() -- Line: 177
    -- upvalues: u2 (copy)
    local v30 = {};

    if u2.driving and not u2.menu then
        if not u2.steerOnly then
            v30.Drive = true;
            v30.Brake = true;
            v30.Drift = true;
        end;

        local v31 = u2.item();

        if v31 == "Use" or v31 == "Throw" then
            v30[v31] = true;
        end;
    end;

    return v30;
end;

return u2;