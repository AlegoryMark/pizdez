-- ModuleScript: Gamepad
-- Path: ReplicatedStorage/Icon/Features/Gamepad

-- Decompiled with Potassium's decompiler.

local GamepadService = game:GetService("GamepadService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local ButtonSelect = Enum.KeyCode.ButtonSelect;
local Gamepad = Enum.PreferredInput.Gamepad;
local u1 = {};
local u2 = nil;

function u1.start(p3) -- Line: 26
    -- upvalues: u2 (ref), ButtonSelect (copy), GuiService (copy), UserInputService (copy), Gamepad (copy), u1 (copy), GamepadService (copy)
    u2 = p3;
    local v4;

    if u2.highlightKey == nil then
        v4 = ButtonSelect;
    else
        v4 = u2.highlightKey;
    end;

    u2.highlightKey = v4;
    u2.highlightIcon = false;
    task.delay(1, function() -- Line: 35
        -- upvalues: u2 (ref), GuiService (ref), ButtonSelect (ref), UserInputService (ref), Gamepad (ref), u1 (ref), GamepadService (ref)
        local iconsDictionary = u2.iconsDictionary;

        local function getIconFromSelectedObject() -- Line: 38
            -- upvalues: GuiService (ref), iconsDictionary (copy)
            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject then
                SelectedObject = SelectedObject:GetAttribute("CorrespondingIconUID");
            end;

            if SelectedObject then
                SelectedObject = iconsDictionary[SelectedObject];
            end;

            return SelectedObject;
        end;

        local u5 = nil;
        local u6 = ButtonSelect ~= u2.highlightKey;
        local Selection = require(script.Parent.Parent.Elements.Selection);

        local function updateSelectedObject() -- Line: 49
            -- upvalues: GuiService (ref), iconsDictionary (copy), UserInputService (ref), Gamepad (ref), Selection (copy), u2 (ref), u5 (ref), u6 (ref), u1 (ref)
            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject then
                SelectedObject = SelectedObject:GetAttribute("CorrespondingIconUID");
            end;

            if SelectedObject then
                SelectedObject = iconsDictionary[SelectedObject];
            end;

            local v7 = UserInputService.PreferredInput == Gamepad;

            if not SelectedObject then
                if not u5 then
                    u5 = u1.getIconToHighlight();
                end;

                if u5 then
                    u5:setIndicator(nil);
                end;

                return;
            end;

            if v7 then
                local Instance = SelectedObject:getInstance("ClickRegion");
                local selection = SelectedObject.selection;

                if not selection then
                    selection = SelectedObject.janitor:add(Selection(u2));
                    selection:SetAttribute("IgnoreVisibilityUpdater", true);
                    selection.Parent = SelectedObject.widget;
                    SelectedObject.selection = selection;
                    SelectedObject:refreshAppearance(selection);
                end;

                Instance.SelectionImageObject = selection.Selection;
            end;

            if u5 and u5 ~= SelectedObject then
                u5:setIndicator();
            end;

            local v8;

            if v7 and not (u6 or SelectedObject.parentIconUID) then
                v8 = Enum.KeyCode.ButtonB;
            else
                v8 = nil;
            end;

            u5 = SelectedObject;
            u2.lastHighlightedIcon = SelectedObject;
            SelectedObject:setIndicator(v8);
        end;

        GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(updateSelectedObject);
        local AutoSelectGuiEnabled = GuiService.AutoSelectGuiEnabled;

        local function preferredInputChanged() -- Line: 86
            -- upvalues: UserInputService (ref), Gamepad (ref), GuiService (ref), u2 (ref), AutoSelectGuiEnabled (copy), iconsDictionary (copy), u6 (ref), updateSelectedObject (copy)
            local v9 = UserInputService.PreferredInput == Gamepad;
            local v10;

            if v9 and u2.highlightKey == Enum.KeyCode.ButtonSelect then
                v10 = false;
            else
                v10 = AutoSelectGuiEnabled;
            end;

            GuiService.AutoSelectGuiEnabled = v10;

            if not v9 then
                local SelectedObject = GuiService.SelectedObject;

                if SelectedObject then
                    SelectedObject = SelectedObject:GetAttribute("CorrespondingIconUID");
                end;

                if SelectedObject then
                    SelectedObject = iconsDictionary[SelectedObject];
                end;

                if SelectedObject then
                    GuiService.SelectedObject = nil;
                end;

                u6 = false;
            end;

            updateSelectedObject();
        end;

        UserInputService:GetPropertyChangedSignal("PreferredInput"):Connect(preferredInputChanged);
        local v11 = UserInputService.PreferredInput == Gamepad;

        if v11 and u2.highlightKey == Enum.KeyCode.ButtonSelect then
            AutoSelectGuiEnabled = false;
        end;

        GuiService.AutoSelectGuiEnabled = AutoSelectGuiEnabled;

        if not v11 then
            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject then
                SelectedObject = SelectedObject:GetAttribute("CorrespondingIconUID");
            end;

            if SelectedObject then
                SelectedObject = iconsDictionary[SelectedObject];
            end;

            if SelectedObject then
                GuiService.SelectedObject = nil;
            end;

            u6 = false;
        end;

        updateSelectedObject();
        UserInputService.InputBegan:Connect(function(p12, p13) -- Line: 101
            -- upvalues: GuiService (ref), iconsDictionary (copy), u2 (ref), GamepadService (ref), u1 (ref)
            if p12.UserInputType == Enum.UserInputType.MouseButton1 then
                local SelectedObject = GuiService.SelectedObject;

                if SelectedObject then
                    SelectedObject = SelectedObject:GetAttribute("CorrespondingIconUID");
                end;

                if SelectedObject then
                    SelectedObject = iconsDictionary[SelectedObject];
                end;

                if SelectedObject then
                    GuiService.SelectedObject = nil;
                end;

                return;
            end;

            if p12.KeyCode ~= u2.highlightKey or GuiService.MenuIsOpen then
                return;
            end;

            local SelectedObject = GuiService.SelectedObject;

            if SelectedObject then
                SelectedObject = SelectedObject:GetAttribute("CorrespondingIconUID");
            end;

            if SelectedObject then
                SelectedObject = iconsDictionary[SelectedObject];
            end;

            if not SelectedObject then
                local IconToHighlight = u1.getIconToHighlight();

                if IconToHighlight then
                    if GamepadService.GamepadCursorEnabled then
                        task.wait(0.2);
                        GamepadService:DisableGamepadCursor();
                    end;

                    GuiService.SelectedObject = IconToHighlight:getInstance("ClickRegion");
                end;

                return;
            end;

            while SelectedObject.parentIconUID and iconsDictionary[SelectedObject.parentIconUID] do
                SelectedObject = iconsDictionary[SelectedObject.parentIconUID];
            end;

            SelectedObject:closeControllerMenu();
            GamepadService:DisableGamepadCursor();
            GuiService.SelectedObject = nil;
        end);
    end);
end;

function u1.getIconToHighlight() -- Line: 138
    -- upvalues: u2 (ref)
    local iconsDictionary = u2.iconsDictionary;
    local v14 = u2.highlightIcon or u2.lastHighlightedIcon;

    while v14 and v14.parentIconUID do
        v14 = iconsDictionary[v14.parentIconUID];
    end;

    if v14 and (v14.isDestroyed or not (v14.isEnabled and v14.widget.Visible)) then
        v14 = nil;
    end;

    if not v14 then
        local v15 = nil;

        for _, v in pairs(iconsDictionary) do
            if not (v.parentIconUID or (v.isDestroyed or not (v.isEnabled and v.widget.Visible)) or v15 and v.widget.AbsolutePosition.X >= v15) then
                v15 = v.widget.AbsolutePosition.X;
                v14 = v;
            end;
        end;
    end;

    return v14;
end;

local ButtonA = Enum.KeyCode.ButtonA;
local ButtonB = Enum.KeyCode.ButtonB;
local ButtonSelect2 = Enum.KeyCode.ButtonSelect;
local u16 = {};
local u17 = nil;

local function handleButtonInput(p18, p19, p20) -- Line: 174
    -- upvalues: ButtonA (copy), GamepadService (copy), GuiService (copy), ButtonB (copy), ButtonSelect2 (copy)
    task.wait();

    if p20.KeyCode == ButtonA and (p19.inputBegan and GamepadService.GamepadCursorEnabled) then
        task.wait(0.2);
        GamepadService:DisableGamepadCursor();
        GuiService.SelectedObject = p18;

        return;
    end;

    local KeyCode = p20.KeyCode;

    if (KeyCode == ButtonB or KeyCode == ButtonSelect2) and (GuiService.SelectedObject == p18 and (KeyCode ~= ButtonSelect2 or GamepadService.GamepadCursorEnabled)) then
        GuiService.SelectedObject = nil;
    end;
end;

local function onRegisteredInputBegan(p21) -- Line: 195
    -- upvalues: ButtonA (copy), ButtonB (copy), ButtonSelect2 (copy), u2 (ref), u16 (copy), handleButtonInput (copy)
    local KeyCode = p21.KeyCode;

    if KeyCode ~= ButtonA and (KeyCode ~= ButtonB and KeyCode ~= ButtonSelect2) then
        return;
    end;

    if KeyCode == ButtonB and u2._gameControllerMenusInstalled then
        return;
    end;

    for i, v in pairs(u16) do
        task.spawn(handleButtonInput, i, v, p21);
    end;
end;

function u1.registerButton(u22) -- Line: 210
    -- upvalues: u16 (copy), u17 (ref), UserInputService (copy), onRegisteredInputBegan (copy)
    local u23 = {
        inputBegan = false
    };
    u22.InputBegan:Connect(function() -- Line: 216
        -- upvalues: u23 (copy)
        u23.inputBegan = true;
        task.wait();
        task.wait();
        u23.inputBegan = false;
    end);
    u16[u22] = u23;

    if not u17 then
        u17 = UserInputService.InputBegan:Connect(onRegisteredInputBegan);
    end;

    u22.Destroying:Once(function() -- Line: 229
        -- upvalues: u16 (ref), u22 (copy)
        u16[u22] = nil;
    end);
end;

return u1;