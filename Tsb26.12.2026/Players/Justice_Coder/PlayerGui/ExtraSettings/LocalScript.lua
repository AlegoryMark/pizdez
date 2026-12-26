-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/ExtraSettings/LocalScript

-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local script_Parent = script.Parent;
local real = script_Parent.real;
local options = real.options;
local template = options.template;
local templatetoggle = options.templatetoggle;
local templatebinding = options.templatebinding;
local reset = real.reset;
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local ContextActionService = game:GetService("ContextActionService");
local Info = require(game.ReplicatedStorage.Info);
template.Parent = script;
templatetoggle.Parent = script;
templatebinding.Parent = script;
real.Visible = false;
local UIListLayout = options.UIListLayout;
local UIPadding = options.UIPadding;
local PaddingTop = UIPadding.PaddingTop;
local PaddingBottom = UIPadding.PaddingBottom;
options.CanvasSize = UDim2.new(0, 0, 0, (math.ceil((UIListLayout.AbsoluteContentSize.Y + PaddingTop.Offset + PaddingBottom.Offset) / (1 - PaddingTop.Scale - PaddingBottom.Scale))));
UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() -- Line: 22, Name: canvas
    -- upvalues: UIPadding (copy), UIListLayout (copy), options (copy)
    local PaddingTop2 = UIPadding.PaddingTop;
    local PaddingBottom2 = UIPadding.PaddingBottom;
    options.CanvasSize = UDim2.new(0, 0, 0, (math.ceil((UIListLayout.AbsoluteContentSize.Y + PaddingTop2.Offset + PaddingBottom2.Offset) / (1 - PaddingTop2.Scale - PaddingBottom2.Scale))));
end);
local u1 = { real.lock, real.camera, real.other };
local u2 = { Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonB };
local u3 = {};
local u4 = nil;
local u5 = 0;
local u6 = {
    ButtonL1 = "LB",
    ButtonL2 = "LT",
    ButtonR1 = "RB",
    ButtonR2 = "RT",
    ButtonL3 = "L3",
    DPadUp = "D-pad up",
    DPadDown = "D-pad down",
    DPadLeft = "D-pad left",
    DPadRight = "D-pad right"
};
local u7 = {};
local u8 = {};
local u9 = "lock";
local u10 = nil;
local u11 = nil;

for _, v in ipairs({ "ButtonX", "ButtonY", "ButtonL1", "ButtonL2", "ButtonR1", "ButtonR2", "ButtonL3", "DPadUp", "DPadDown", "DPadLeft", "DPadRight" }) do
    table.insert(u2, Enum.KeyCode[v]);
end;

local u12 = {
    lock = {
        {
            name = "VerticalFollow",
            setting = "S_LockOnVertical",
            default = -1,
            on = 1,
            title = "Vertical Follow",
            description = "How much the camera follows your target up and down.",
            min = 0,
            max = 1,
            step = 0.1,
            suffix = "x"
        },
        {
            name = "ManualAim",
            setting = "S_ManualAim",
            default = false,
            off = true,
            title = "Manual Aim",
            description = "Use the right stick to look around while locked on."
        },
        {
            name = "ManualAimTime",
            setting = "S_ManualAimTime",
            default = -1,
            on = 0.25,
            title = "Manual Aim Time",
            description = "Time before lock-on resumes after releasing the stick.",
            min = 0,
            max = 2,
            step = 0.05,
            suffix = "s"
        },
        {
            name = "RestZone",
            setting = "S_LockOnRestZone",
            default = -1,
            on = 1,
            title = "Rest Zone",
            description = "Lets the target move around the screen before the camera follows.",
            min = 0,
            max = 20,
            step = 1,
            suffix = "",
            divisor = 20
        },
        {
            name = "BlockMode",
            setting = "S_ControllerBlockMode",
            default = "Hold",
            title = "Block Mode",
            description = "Hold to block, or press once to toggle blocking."
        },
        {
            name = "ControlHints",
            setting = "S_ControllerHints",
            default = true,
            title = "Show Control Hints",
            description = "Show controller buttons on screen."
        },
        {
            name = "ShiftLockToggle",
            setting = "S_ShiftLocks",
            default = true,
            title = "Enable Shiftlock",
            description = "Face the camera and show the centered shiftlock cursor."
        }
    },
    camera = { {
            name = "Sensitivity",
            setting = "S_Sensitivity",
            default = 1,
            title = "Camera Sensitivity",
            description = "How quickly the right stick turns your camera.",
            min = 1,
            max = 20,
            step = 0.1,
            suffix = "x"
        }, {
            name = "InvertY",
            setting = "S_InvertCameraY",
            default = false,
            title = "Invert Camera Y",
            description = "Reverse up and down on the right stick."
        }, {
            name = "Deadzone",
            setting = "S_StickDeadzone",
            default = -1,
            on = 0.1,
            title = "Stick Deadzone",
            description = "Ignore small right-stick movements. Raise this for drift.",
            min = 0,
            max = 0.5,
            step = 0.01,
            suffix = ""
        } },
    other = {
        {
            name = "Attack",
            setting = "S_ControllerAttack",
            default = "ButtonB",
            title = "Attack",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Block",
            setting = "S_ControllerBlock",
            default = "ButtonX",
            title = "Block",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Dash",
            setting = "S_ControllerDash",
            default = "ButtonY",
            title = "Dash",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Awakening",
            setting = "S_ControllerAwakening",
            default = "DPadUp",
            title = "Awakening",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "LockOn",
            setting = "S_ControllerLockOn",
            default = "ButtonL3",
            title = "Lock On",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Emotes",
            setting = "S_ControllerEmotes",
            default = "DPadRight",
            title = "Emote Wheel",
            description = "Hold to open emotes.",
            kind = "bind"
        },
        {
            name = "ShiftLock",
            setting = "S_ControllerShiftLock",
            default = "DPadLeft",
            title = "Shift Lock",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Skill1",
            setting = "S_ControllerSkill1",
            default = "ButtonL1",
            title = "Skill 1",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Skill2",
            setting = "S_ControllerSkill2",
            default = "ButtonL2",
            title = "Skill 2",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Skill3",
            setting = "S_ControllerSkill3",
            default = "ButtonR2",
            title = "Skill 3",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Skill4",
            setting = "S_ControllerSkill4",
            default = "ButtonR1",
            title = "Skill 4",
            description = "Select, then press a controller button.",
            kind = "bind"
        },
        {
            name = "Special",
            setting = "S_ControllerSpecial",
            default = "DPadDown",
            title = "Special",
            description = "Select, then press a controller button.",
            kind = "bind"
        }
    }
};

local function get(p13) -- Line: 208
    -- upvalues: u3 (copy), LocalPlayer (copy)
    if u3[p13] then
        return u3[p13].value;
    end;

    local Attribute = LocalPlayer:GetAttribute(p13.setting);

    if Attribute == nil then
        Attribute = p13.default;
    end;

    return Attribute;
end;

local u14 = nil;

for _, v in ipairs(u12.lock) do
    if v.name == "ManualAim" then
        u14 = v;
    end;
end;

local function enabled(p15) -- Line: 228
    -- upvalues: u14 (ref), u3 (copy), LocalPlayer (copy)
    local v16;

    if p15.name == "ManualAimTime" then
        local v17 = u14;
        local v18;

        if u3[v17] then
            v18 = u3[v17].value;
        else
            v18 = LocalPlayer:GetAttribute(v17.setting);

            if v18 == nil then
                v18 = v17.default;
            end;
        end;

        v16 = v18 == true;
    else
        v16 = true;
    end;

    return v16;
end;

local function off(p19) -- Line: 232
    -- upvalues: u3 (copy), LocalPlayer (copy)
    local v20;

    if u3[p19] then
        v20 = u3[p19].value;
    else
        v20 = LocalPlayer:GetAttribute(p19.setting);

        if v20 == nil then
            v20 = p19.default;
        end;
    end;

    if p19.on then
        return typeof(v20) ~= "number" and true or v20 < 0;
    end;

    return p19.off and v20 ~= true;
end;

local function upd() -- Line: 240
    -- upvalues: u7 (copy), u14 (ref), u3 (copy), LocalPlayer (copy), u9 (ref), u10 (ref), u11 (ref), UserInputService (copy), u6 (copy), GuiService (copy), real (copy), reset (copy), u1 (copy)
    local v21 = {};

    for _, v in ipairs(u7) do
        local row = v.row;
        local button = v.button;
        local v22;

        if v.name == "ManualAimTime" then
            local v23 = u14;
            local v24;

            if u3[v23] then
                v24 = u3[v23].value;
            else
                v24 = LocalPlayer:GetAttribute(v23.setting);

                if v24 == nil then
                    v24 = v23.default;
                end;
            end;

            v22 = v24 == true;
        else
            v22 = true;
        end;

        local v25;

        if u3[v] then
            v25 = u3[v].value;
        else
            v25 = LocalPlayer:GetAttribute(v.setting);

            if v25 == nil then
                v25 = v.default;
            end;
        end;

        local v26;

        if u3[v] then
            v26 = u3[v].value;
        else
            v26 = LocalPlayer:GetAttribute(v.setting);

            if v26 == nil then
                v26 = v.default;
            end;
        end;

        local v27;

        if v.on then
            v27 = typeof(v26) ~= "number" and true or v26 < 0;
        else
            v27 = v.off and v26 ~= true;
        end;

        if v.pm then
            v.pm[1].Visible = not v27;
            v.pm[2].Visible = not v27;
            v.buttons = v27 and { button } or v.pm;

            if v27 then
                if v22 then
                    v27 = row.Visible;
                else
                    v27 = v22;
                end;
            end;

            button.Selectable = v27;
            button.Active = v27 and v22;
            button.AutoButtonColor = v27 and v22;
        end;

        row.Visible = v.page == u9;
        row.Info.TextColor3 = v22 and Color3.new(1, 1, 1) or Color3.fromRGB(115, 115, 115);
        row.Description.TextColor3 = v22 and Color3.fromRGB(195, 195, 195) or Color3.fromRGB(100, 100, 100);
        row.Description.Text = v == u10 and "Press a button. Used buttons swap. B cancels." or v.description;
        button.Icon.Visible = false;

        if v == u10 and u11 == Enum.KeyCode.ButtonB then
            button.Text = "Cancelled";
        elseif v == u10 and not u11 then
            button.Text = "Press a button";
        elseif v27 then
            button.Text = "Disabled";
        elseif v.kind == "bind" then
            local v28 = v == u10 and u11 or Enum.KeyCode[v25];
            local ImageForKeyCode = UserInputService:GetImageForKeyCode(v28);
            button.Icon.Image = ImageForKeyCode;
            button.Icon.Visible = ImageForKeyCode ~= "";
            button.Text = ImageForKeyCode ~= "" and "" or (u6[v28.Name] or v28.Name:gsub("Button", ""));
        elseif typeof(v25) == "boolean" then
            button.Text = v25 and "On" or "Off";
        elseif typeof(v25) == "number" then
            button.Text = string.format("%.2f", v25 / (v.divisor or 1)):gsub("0+$", ""):gsub("%.$", "") .. (v.suffix or "");
        else
            button.Text = v25;
        end;

        button.TextTransparency = v22 and 0 or 0.6;
        button.BackgroundTransparency = v22 and 0.5 or 0.8;
        local v29 = v;

        for _, v2 in ipairs(v.buttons) do
            local v30;

            if v22 then
                v30 = row.Visible;
            else
                v30 = v22;
            end;

            v2.Selectable = v30;
            v2.Active = v22;
            v2.AutoButtonColor = v22;
            v2.TextTransparency = v22 and 0 or 0.6;
            v2.BackgroundTransparency = v22 and 0.5 or 0.8;
        end;

        if row.Visible and v22 then
            table.insert(v21, v29.buttons);
        end;

        if row.Visible or not (GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(row)) then
            if not v22 and (GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(row)) then
                local v31;

                if u14.name == "ManualAimTime" then
                    local v32 = u14;
                    local v33;

                    if u3[v32] then
                        v33 = u3[v32].value;
                    else
                        v33 = LocalPlayer:GetAttribute(v32.setting);

                        if v33 == nil then
                            v33 = v32.default;
                        end;
                    end;

                    v31 = v33 == true;
                else
                    v31 = true;
                end;

                GuiService.SelectedObject = v31 and u14.button or real[u9];
            end;
        else
            GuiService.SelectedObject = real[u9];
        end;
    end;

    for i, v in ipairs(v21) do
        local v34 = v;
        local v35 = i;

        for i2, v2 in ipairs(v) do
            local v36 = v21[v35 - 1];
            local v37 = v21[v35 + 1];
            v2.NextSelectionUp = v36 and v36[math.min(i2, #v36)] or real[u9];
            v2.NextSelectionDown = v37 and v37[math.min(i2, #v37)] or real[u9];
            v2.NextSelectionLeft = v34[i2 - 1] or v2;
            v2.NextSelectionRight = v34[i2 + 1] or v2;
        end;
    end;

    local v38 = v21[1] and v21[1][1];
    local v39 = v21[#v21];
    reset.Visible = true;
    reset.Selectable = reset.Visible and not u10;

    if reset.Visible and v39 then
        for _, v in ipairs(v39) do
            v.NextSelectionDown = reset;
        end;

        reset.NextSelectionUp = v39[1];
        reset.NextSelectionDown = real[u9];
        reset.NextSelectionLeft = reset;
        reset.NextSelectionRight = reset;
    end;

    if not reset.Visible and GuiService.SelectedObject == reset then
        GuiService.SelectedObject = real[u9];
    end;

    for i, v in ipairs(u1) do
        v.BackgroundTransparency = v.Name == u9 and 0.2 or 0.35;
        v.NextSelectionDown = v38;
        v.NextSelectionLeft = u1[i - 1] or v;
        v.NextSelectionRight = u1[i + 1] or v;
    end;

    return v38;
end;

local function cancel() -- Line: 345
    -- upvalues: ContextActionService (copy), u10 (ref), u11 (ref), LocalPlayer (copy), u4 (ref), GuiService (copy), real (copy), UserInputService (copy), upd (copy)
    ContextActionService:UnbindAction("ExtraSettingsBind");
    u10 = nil;
    u11 = nil;
    LocalPlayer:SetAttribute("GameControllerRebinding", false);

    if u4 then
        GuiService.GuiNavigationEnabled = u4[1];
        GuiService.CoreGuiNavigationEnabled = u4[2];
        local v40 = u4[3];

        if real.Visible and not (GuiService.MenuIsOpen or (UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or not (UserInputService.GamepadEnabled and (v40 and (v40.Parent and v40.Selectable))))) then
            GuiService.SelectedObject = v40;
        end;

        u4 = nil;
    end;

    upd();
end;

local function set(u41, p42) -- Line: 366
    -- upvalues: real (copy), u14 (ref), u3 (copy), LocalPlayer (copy), upd (copy)
    if real.Visible and u41.row.Visible then
        local v43;

        if u41.name == "ManualAimTime" then
            local v44 = u14;
            local v45;

            if u3[v44] then
                v45 = u3[v44].value;
            else
                v45 = LocalPlayer:GetAttribute(v44.setting);

                if v45 == nil then
                    v45 = v44.default;
                end;
            end;

            v43 = v45 == true;
        else
            v43 = true;
        end;

        if v43 then
            local Character = LocalPlayer.Character;

            if Character then
                Character = Character:FindFirstChild("Communicate");
            end;

            if not Character then
                return;
            end;

            local u46 = {
                value = p42
            };
            u3[u41] = u46;
            upd();
            shared.sfx({
                SoundId = "rbxassetid://6895079853",
                Volume = 0.5,
                Parent = workspace
            }):Play();
            Character:FireServer({
                Goal = "Adjust Setting",
                setting = u41.setting,
                set = p42
            });
            task.delay(2, function() -- Line: 393
                -- upvalues: u3 (ref), u41 (copy), u46 (copy), upd (ref)
                if u3[u41] ~= u46 then
                    return;
                end;

                u3[u41] = nil;
                upd();
            end);
        end;
    end;
end;

local function resetbinds() -- Line: 403
    -- upvalues: real (copy), u10 (ref), u5 (ref), LocalPlayer (copy), u12 (copy), u3 (copy), upd (copy)
    if not (real.Visible and (not u10 and os.clock() >= u5)) then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("Communicate");
    end;

    if not Character then
        return;
    end;

    local v47 = {};

    for _, v in ipairs(u12.other) do
        if v.setting:sub(1, 17) == "S_ControllerSkill" then
            table.insert(v47, v);
        end;
    end;

    for _, v in ipairs(u12.other) do
        if v.setting:sub(1, 17) ~= "S_ControllerSkill" then
            table.insert(v47, v);
        end;
    end;

    for _, v in ipairs({ "lock", "camera" }) do
        for _, v2 in ipairs(u12[v]) do
            table.insert(v47, v2);
        end;
    end;

    local v48 = false;

    for _, v in ipairs(v47) do
        local v49;

        if u3[v] then
            v49 = u3[v].value;
        else
            v49 = LocalPlayer:GetAttribute(v.setting);

            if v49 == nil then
                v49 = v.default;
            end;
        end;

        if v49 ~= v.default then
            v48 = true;
        end;
    end;

    if not v48 then
        return;
    end;

    for _, v in ipairs(v47) do
        local u50 = {
            value = v.default
        };
        u3[v] = u50;
        Character:FireServer({
            Goal = "Adjust Setting",
            setting = v.setting,
            set = v.default
        });
        task.delay(2, function() -- Line: 449
            -- upvalues: u3 (ref), v (copy), u50 (copy), upd (ref)
            if u3[v] ~= u50 then
                return;
            end;

            u3[v] = nil;
            upd();
        end);
    end;

    shared.sfx({
        SoundId = "rbxassetid://6895079853",
        Volume = 0.5,
        Parent = workspace
    }):Play();
    upd();
end;

reset.Visible = false;
reset.Activated:Connect(resetbinds);

local function capture(p51, p52, p53) -- Line: 471
    -- upvalues: u10 (ref), u2 (copy), u11 (ref), upd (copy), u3 (copy), LocalPlayer (copy), u12 (copy), set (copy), u5 (ref), cancel (copy)
    if not (u10 and p53.UserInputType.Name:find("Gamepad")) then
        return Enum.ContextActionResult.Pass;
    end;

    local KeyCode = p53.KeyCode;

    if not table.find(u2, KeyCode) then
        return Enum.ContextActionResult.Pass;
    end;

    if p52 == Enum.UserInputState.Begin and not u11 then
        if KeyCode == Enum.KeyCode.ButtonB then
            u11 = KeyCode;
            upd();
        elseif KeyCode ~= Enum.KeyCode.ButtonA then
            if u10.setting:sub(1, 17) == "S_ControllerSkill" and KeyCode.Name:sub(1, 4) == "DPad" then
                u10.row.Description.Text = "Skills cannot use D-pad buttons.";

                return Enum.ContextActionResult.Sink;
            end;

            local v54 = u10;
            local v55;

            if u3[v54] then
                v55 = u3[v54].value;
            else
                v55 = LocalPlayer:GetAttribute(v54.setting);

                if v55 == nil then
                    v55 = v54.default;
                end;
            end;

            if v55:sub(1, 4) == "DPad" then
                for _, v in ipairs(u12.other) do
                    if v.setting:sub(1, 17) == "S_ControllerSkill" then
                        local v56;

                        if u3[v] then
                            v56 = u3[v].value;
                        else
                            v56 = LocalPlayer:GetAttribute(v.setting);

                            if v56 == nil then
                                v56 = v.default;
                            end;
                        end;

                        if v56 == KeyCode.Name then
                            u10.row.Description.Text = "This swap would put a D-pad button on a skill.";

                            return Enum.ContextActionResult.Sink;
                        end;
                    end;
                end;
            end;

            u11 = KeyCode;
            set(u10, KeyCode.Name);
        end;
    elseif (p52 == Enum.UserInputState.End or p52 == Enum.UserInputState.Cancel) and KeyCode == u11 then
        u5 = os.clock() + 0.2;
        cancel();
    end;

    return Enum.ContextActionResult.Sink;
end;

UserInputService.InputBegan:Connect(function(p57) -- Line: 511
    -- upvalues: capture (copy)
    capture(nil, Enum.UserInputState.Begin, p57);
end);
UserInputService.InputEnded:Connect(function(p58) -- Line: 515
    -- upvalues: capture (copy)
    capture(nil, Enum.UserInputState.End, p58);
end);

local function change(p59, p60) -- Line: 519
    -- upvalues: real (copy), UserInputService (copy), u10 (ref), u5 (ref), u14 (ref), u3 (copy), LocalPlayer (copy), u4 (ref), GuiService (copy), upd (copy), ContextActionService (copy), capture (copy), u2 (copy), set (copy)
    if not (real.Visible and (p59.row.Visible and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad)) then
        return;
    end;

    if not u10 and os.clock() >= u5 then
        local v61;

        if p59.name == "ManualAimTime" then
            local v62 = u14;
            local v63;

            if u3[v62] then
                v63 = u3[v62].value;
            else
                v63 = LocalPlayer:GetAttribute(v62.setting);

                if v63 == nil then
                    v63 = v62.default;
                end;
            end;

            v61 = v63 == true;
        else
            v61 = true;
        end;

        if v61 then
            local v64;

            if u3[p59] then
                v64 = u3[p59].value;
            else
                v64 = LocalPlayer:GetAttribute(p59.setting);

                if v64 == nil then
                    v64 = p59.default;
                end;
            end;

            if p59.kind ~= "bind" then
                if p59.on then
                    local v65;

                    if u3[p59] then
                        v65 = u3[p59].value;
                    else
                        v65 = LocalPlayer:GetAttribute(p59.setting);

                        if v65 == nil then
                            v65 = p59.default;
                        end;
                    end;

                    local v66;

                    if p59.on then
                        v66 = typeof(v65) ~= "number" and true or v65 < 0;
                    else
                        v66 = p59.off and v65 ~= true;
                    end;

                    if v66 then
                        set(p59, p59.on);

                        return;
                    end;
                end;

                if typeof(v64) ~= "number" then
                    if typeof(v64) == "boolean" then
                        set(p59, not v64);

                        return;
                    end;

                    set(p59, v64 == "Hold" and "Toggle" or "Hold");

                    return;
                end;

                if p59.on and (p60 < 0 and v64 <= p59.min) then
                    return set(p59, -1);
                end;

                local v67 = math.round((v64 + p59.step * p60) / p59.step) * p59.step;
                set(p59, (math.clamp(v67, p59.min, p59.max)));

                return;
            end;

            u10 = p59;
            u4 = { GuiService.GuiNavigationEnabled, GuiService.CoreGuiNavigationEnabled, GuiService.SelectedObject or p59.button };
            LocalPlayer:SetAttribute("GameControllerRebinding", true);
            GuiService.GuiNavigationEnabled = false;
            GuiService.CoreGuiNavigationEnabled = false;
            GuiService.SelectedObject = nil;
            upd();
            ContextActionService:BindActionAtPriority("ExtraSettingsBind", capture, false, Enum.ContextActionPriority.High.Value + 200, table.unpack(u2));
        end;
    end;
end;

local function build() -- Line: 555
    -- upvalues: u8 (copy), u9 (ref), u12 (copy), templatebinding (copy), template (copy), templatetoggle (copy), u3 (copy), LocalPlayer (copy), change (copy), upd (copy), u7 (copy), options (copy)
    if u8[u9] then
        return;
    end;

    u8[u9] = true;

    for i, v in ipairs(u12[u9]) do
        local v68 = (v.kind == "bind" and templatebinding or (typeof(v.default) == "number" and template or templatetoggle)):Clone();
        local v69 = v68:FindFirstChild("Value") or v68.toggle;
        v68.Name = v.name;
        v68.Visible = true;
        v68.LayoutOrder = i;
        v68.Info.Text = v.title;
        v68.Description.Text = v.description;
        v.row = v68;
        v.button = v69;
        v.page = u9;
        v.buttons = { v69 };

        if v68:FindFirstChild("decrease") then
            v69.Selectable = false;
            v69.Active = false;
            v69.AutoButtonColor = false;
            v.buttons = { v68.decrease, v68.increase };

            if v.on then
                v.pm = v.buttons;
                v69.Activated:Connect(function() -- Line: 583
                    -- upvalues: v (copy), u3 (ref), LocalPlayer (ref), change (ref)
                    local v70 = v;
                    local v71;

                    if u3[v70] then
                        v71 = u3[v70].value;
                    else
                        v71 = LocalPlayer:GetAttribute(v70.setting);

                        if v71 == nil then
                            v71 = v70.default;
                        end;
                    end;

                    local v72;

                    if v70.on then
                        v72 = typeof(v71) ~= "number" and true or v71 < 0;
                    else
                        v72 = v70.off and v71 ~= true;
                    end;

                    if v72 then
                        change(v, 1);
                    end;
                end);
            end;

            v68.decrease.Activated:Connect(function() -- Line: 590
                -- upvalues: change (ref), v (copy)
                change(v, -1);
            end);
            v68.increase.Activated:Connect(function() -- Line: 594
                -- upvalues: change (ref), v (copy)
                change(v, 1);
            end);
        else
            v69.Activated:Connect(function() -- Line: 598
                -- upvalues: change (ref), v (copy)
                change(v, 1);
            end);
        end;

        LocalPlayer:GetAttributeChangedSignal(v.setting):Connect(function() -- Line: 603
            -- upvalues: u3 (ref), v (copy), LocalPlayer (ref), upd (ref)
            if not u3[v] or LocalPlayer:GetAttribute(v.setting) == u3[v].value then
                u3[v] = nil;
            end;

            upd();
        end);
        table.insert(u7, v);
        v68.Parent = options;
    end;
end;

for _, v in ipairs(u1) do
    v.Activated:Connect(function() -- Line: 617
        -- upvalues: real (copy), u9 (ref), v (copy), cancel (copy), build (copy), options (copy), upd (copy)
        if not real.Visible or u9 == v.Name then
            return;
        end;

        cancel();
        u9 = v.Name;
        build();
        options.CanvasPosition = Vector2.zero;
        upd();
        shared.sfx({
            SoundId = "rbxassetid://15675032796",
            Volume = 0.5,
            Parent = workspace
        }):Play();
    end);
end;

function shared.extrasettings() -- Line: 636
    -- upvalues: real (copy), UserInputService (copy), LocalPlayer (copy), Info (copy), script_Parent (copy), build (copy), GuiService (copy), upd (copy)
    if real.Visible then
        real.Visible = false;

        return;
    end;

    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and UserInputService.GamepadEnabled then
        if LocalPlayer.Character then
            Info.hideGUI(script_Parent);
        end;

        build();
        real.Visible = true;
        GuiService.SelectedObject = upd();
    end;
end;

real:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 650
    -- upvalues: LocalPlayer (copy), real (copy), build (copy), upd (copy), cancel (copy), GuiService (copy)
    LocalPlayer:SetAttribute("GameExtraSettingsOpen", real.Visible);

    if real.Visible then
        build();
        upd();

        return;
    end;

    cancel();

    if GuiService.SelectedObject and GuiService.SelectedObject:IsDescendantOf(real) then
        GuiService.SelectedObject = nil;
    end;
end);

local function device() -- Line: 665
    -- upvalues: UserInputService (copy), real (copy), cancel (copy), upd (copy)
    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or not UserInputService.GamepadEnabled then
        real.Visible = false;
        cancel();
    end;

    upd();
end;

UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(device);
UserInputService.GamepadConnected:Connect(device);
UserInputService.GamepadDisconnected:Connect(function() -- Line: 676
    -- upvalues: cancel (copy), UserInputService (copy), real (copy), upd (copy)
    cancel();

    if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or not UserInputService.GamepadEnabled then
        real.Visible = false;
        cancel();
    end;

    upd();
end);
UserInputService.WindowFocusReleased:Connect(cancel);
GuiService.MenuOpened:Connect(cancel);
script.Destroying:Connect(cancel);
LocalPlayer.CharacterAdded:Connect(function() -- Line: 684
    -- upvalues: real (copy)
    real.Visible = false;
end);
LocalPlayer:SetAttribute("GameExtraSettingsOpen", false);
LocalPlayer:SetAttribute("GameControllerRebinding", false);

if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or not UserInputService.GamepadEnabled then
    real.Visible = false;
    cancel();
end;

upd();