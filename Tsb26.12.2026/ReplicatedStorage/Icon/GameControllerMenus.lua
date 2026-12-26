-- ModuleScript: GameControllerMenus
-- Path: ReplicatedStorage/Icon/GameControllerMenus

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 3
    if u1._gameControllerMenusInstalled then
        return u1;
    end;

    u1._gameControllerMenusInstalled = true;
    local ContextActionService = game:GetService("ContextActionService");
    local GuiService = game:GetService("GuiService");
    local StarterGui = game:GetService("StarterGui");
    local Players = game:GetService("Players");
    local UserInputService = game:GetService("UserInputService");
    local LocalPlayer = Players.LocalPlayer;
    local Selection = require(script.Parent.Elements.Selection);
    local setIndicator = u1.setIndicator;
    local setEnabled = u1.setEnabled;
    local u2 = {};
    local u3 = {};
    local u4 = 0;
    local u5 = false;
    local u6 = {};
    local u7 = {};
    local u8 = 0;
    local u9 = 0;
    local u10 = false;
    local u11 = nil;
    local u12 = 0;
    local u13 = 0;
    local u14 = 0;
    local u15 = 0;
    local u16 = nil;
    local u17 = nil;
    LocalPlayer:SetAttribute("GameTopbarMenuOpen", false);
    LocalPlayer:SetAttribute("GameTopbarFocused", false);
    LocalPlayer:SetAttribute("GameTopbarBackHeld", false);

    local function panelopen(p18) -- Line: 36
        if p18.attribute then
            return p18.gui:GetAttribute(p18.attribute) == true;
        end;

        if not p18.gui[p18.property] then
            return false;
        end;

        local Parent = p18.gui.Parent;

        while Parent and not Parent:IsA("PlayerGui") do
            if Parent:IsA("ScreenGui") and not Parent.Enabled or Parent:IsA("GuiObject") and not Parent.Visible then
                return false;
            end;

            Parent = Parent.Parent;
        end;

        return true;
    end;

    local function linkedopen(p19) -- Line: 47
        -- upvalues: panelopen (copy)
        if p19.panels then
            for _, v in ipairs(p19.panels) do
                if panelopen(v) then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    local function menuIsOpen(p20) -- Line: 56
        -- upvalues: u2 (copy), UserInputService (copy), panelopen (copy)
        local v21 = u2[p20];

        if not (v21 and (not p20.isDestroyed and (p20.isEnabled and p20.widget.Visible))) then
            return false;
        end;

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            local v22;

            if v21.panels then
                v22 = false;

                for _, v in ipairs(v21.panels) do
                    if panelopen(v) then
                        v22 = true;
                        break;
                    end;
                end;
            end;

            if v22 then
                return true;
            end;
        end;

        return not v21.gui and p20.isSelected;
    end;

    local function usingGamepad() -- Line: 63
        -- upvalues: UserInputService (copy)
        return UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;
    end;

    local function focusedIcon(p23) -- Line: 67
        -- upvalues: u1 (copy)
        while p23 do
            local v24 = p23:GetAttribute("CorrespondingIconUID") or p23:GetAttribute("WidgetUID");

            if v24 then
                return u1.getIconByUID(v24);
            end;

            p23 = p23.Parent;
        end;
    end;

    local function controllerFocusedIcon() -- Line: 76
        -- upvalues: UserInputService (copy), focusedIcon (copy), GuiService (copy)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
            return;
        end;

        local v25 = focusedIcon(GuiService.SelectedObject);

        if v25 and (not v25.isDestroyed and (v25.isEnabled and v25.widget.Visible)) then
            return v25;
        end;
    end;

    local function ownsFocus(p26, p27) -- Line: 84
        -- upvalues: u1 (copy)
        local v28 = {};

        while p27 and not v28[p27] do
            if p27 == p26 then
                return true;
            end;

            v28[p27] = true;
            local parentIconUID = p27.parentIconUID;

            if parentIconUID then
                p27 = u1.getIconByUID(p27.parentIconUID);
            else
                p27 = parentIconUID;
            end;
        end;

        return false;
    end;

    local function setRetained(p29, p30) -- Line: 94
        p29._gameControllerMenuRetained = p30;

        if p29.widget:GetAttribute("GameControllerMenuRetained") ~= p30 then
            p29.widget:SetAttribute("GameControllerMenuRetained", p30);
        end;
    end;

    local function restoreNativeIndicator(p31) -- Line: 101
        -- upvalues: UserInputService (copy), GuiService (copy), setIndicator (copy)
        if not p31.indicator then
            return;
        end;

        local v32 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and GuiService.SelectedObject == p31:getInstance("ClickRegion");
        local v33;

        if v32 and not p31.parentIconUID then
            v33 = Enum.KeyCode.ButtonB or nil;
        else
            v33 = nil;
        end;

        setIndicator(p31, v33);
    end;

    local function ensureSelection(p34) -- Line: 108
        -- upvalues: Selection (copy), u1 (copy)
        local selection = p34.selection;

        if not selection then
            selection = p34.janitor:add(Selection(u1));
            selection:SetAttribute("IgnoreVisibilityUpdater", true);
            selection.Parent = p34.widget;
            p34.selection = selection;
            p34:refreshAppearance(selection);
        end;

        local Instance = p34:getInstance("ClickRegion");
        selection.BackgroundTransparency = 1;
        selection.BorderSizePixel = 0;
        selection.Size = UDim2.fromScale(1, 1);
        selection.Position = UDim2.fromOffset(0, 0);
        selection.ZIndex = Instance.ZIndex + 1;
        selection.Selection.ZIndex = selection.ZIndex;
        Instance.SelectionImageObject = selection.Selection;

        return selection, Instance;
    end;

    function u1.setIndicator(p35, p36) -- Line: 131
        -- upvalues: u2 (copy), UserInputService (copy), panelopen (copy), setIndicator (copy)
        if p35._gameControllerMenuRetained then
            local v37 = u2[p35];
            local v38;

            if v37 and (not p35.isDestroyed and (p35.isEnabled and p35.widget.Visible)) then
                if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                    local v39;

                    if v37.panels then
                        v39 = false;

                        for _, v in ipairs(v37.panels) do
                            if panelopen(v) then
                                v39 = true;
                                break;
                            end;
                        end;
                    end;

                    if v39 then
                        v38 = true;
                    else
                        v38 = not v37.gui and p35.isSelected;
                    end;
                else
                    v38 = not v37.gui and p35.isSelected;
                end;
            else
                v38 = false;
            end;

            if v38 and UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                p36 = Enum.KeyCode.ButtonB;
            end;
        end;

        if p35._gameHideBackIndicator and p36 == Enum.KeyCode.ButtonB then
            p36 = nil;
        end;

        return setIndicator(p35, p36);
    end;

    local function restorechat() -- Line: 141
        -- upvalues: u17 (ref), u1 (copy), UserInputService (copy), u2 (copy), LocalPlayer (copy), StarterGui (copy)
        if not u17 then
            return;
        end;

        local enabled = u17.enabled;
        local active = u17.active;
        u17 = nil;
        u1._gameControllerChat = nil;

        if active and UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
            for i in pairs(u2) do
                if not i.isDestroyed and (i.isSelected and (#i.dropdownIcons > 0 and i.alignment ~= "Right")) then
                    i.chatWasPreviouslyActive = true;
                    active = false;
                end;
            end;
        end;

        if UserInputService.TouchEnabled and LocalPlayer:GetAttribute("Open") then
            enabled = false;
        end;

        StarterGui:SetCore("ChatActive", active);
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, enabled);
    end;

    local function refresh() -- Line: 168
        -- upvalues: u10 (ref), u2 (copy), panelopen (copy), UserInputService (copy), u17 (ref), StarterGui (copy), u1 (copy), restorechat (copy), u11 (ref), u13 (ref), LocalPlayer (copy), focusedIcon (copy), GuiService (copy), ownsFocus (copy), ensureSelection (copy), setIndicator (copy)
        if u10 then
            return;
        end;

        local v40 = nil;
        local v41 = false;
        local v42 = false;

        for i, v in pairs(u2) do
            local v43, v44, v45;

            if v.panels then
                v43 = v;
                v44 = i;
                v45 = false;

                for _, v2 in ipairs(v.panels) do
                    if panelopen(v2) then
                        v45 = true;
                        break;
                    end;
                end;
            else
                v43 = v;
                v44 = i;
            end;

            v42 = v45 and true or v42;
            local v46 = u2[v44];
            local v47;

            if v46 and (not v44.isDestroyed and (v44.isEnabled and v44.widget.Visible)) then
                if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                    local v48;

                    if v46.panels then
                        v48 = false;

                        for _, v2 in ipairs(v46.panels) do
                            if panelopen(v2) then
                                v48 = true;
                                break;
                            end;
                        end;
                    end;

                    if v48 then
                        v47 = true;
                    else
                        v47 = not v46.gui and v44.isSelected;
                    end;
                else
                    v47 = not v46.gui and v44.isSelected;
                end;
            else
                v47 = false;
            end;

            if v47 then
                v41 = true;

                if not v40 or v43.order > v40.order then
                    v40 = v43;
                end;
            end;
        end;

        local v49 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad;

        if v49 and (v41 or v42) then
            if not u17 then
                u17 = {
                    enabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Chat),
                    active = StarterGui:GetCore("ChatActive")
                };

                for i in pairs(u2) do
                    if i.chatWasPreviouslyActive then
                        u17.active = true;
                        i.chatWasPreviouslyActive = nil;
                    end;
                end;

                u1._gameControllerChat = u17;
            end;

            StarterGui:SetCore("ChatActive", false);
            StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false);
        else
            restorechat();
        end;

        if not (v40 and (v40.scroll and v40)) then
            v40 = nil;
        end;

        if u11 ~= v40 then
            u13 = 0;
        end;

        u11 = v40;
        LocalPlayer:SetAttribute("GameTopbarMenuOpen", v41);
        local v50;

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            v50 = focusedIcon(GuiService.SelectedObject);

            if not (v50 and (not v50.isDestroyed and (v50.isEnabled and v50.widget.Visible))) then
                v50 = nil;
            end;
        else
            v50 = nil;
        end;

        LocalPlayer:SetAttribute("GameTopbarFocused", v50 ~= nil);
        local SelectedObject = GuiService.SelectedObject;
        local v51 = focusedIcon(SelectedObject);

        for i, v in pairs(u2) do
            if not i.isDestroyed then
                if SelectedObject and not v.gui then
                    v.suspended = not ownsFocus(i, v51);
                end;

                local v52, v53, v54;

                if v49 then
                    local v52, v53;
                    local v55 = 0;

                    while true do
                        if v55 == 0 then
                            v55 = -1;
                            local v56 = u2[i];

                            if v56 and (not i.isDestroyed and (i.isEnabled and i.widget.Visible)) then
                                if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                                    local v57;

                                    if v56.panels then
                                        v54 = i;
                                        v53 = v;
                                        v57 = false;

                                        for _, v2 in ipairs(v56.panels) do
                                            if panelopen(v2) then
                                                v57 = true;
                                                break;
                                            end;
                                        end;
                                    else
                                        v54 = i;
                                        v53 = v;
                                    end;

                                    if v57 then
                                        v52 = true;
                                        v55 = 1;
                                        continue;
                                    end;
                                else
                                    v54 = i;
                                    v53 = v;
                                end;

                                v52 = not v56.gui and v54.isSelected;
                            else
                                v54 = i;
                                v53 = v;
                                v52 = false;
                            end;

                            v55 = 1;
                            continue;
                        elseif v55 == 1 then
                            v55 = -1;

                            if v52 then
                                if v53.panels then
                                    v52 = false;

                                    for _, v2 in ipairs(v53.panels) do
                                        if panelopen(v2) then
                                            v52 = true;
                                            break;
                                        end;
                                    end;
                                end;

                                if not v52 then
                                    v52 = not v53.suspended;
                                end;
                            end;

                            break;
                        else
                            break;
                        end;
                    end;
                else
                    v53 = v;
                    v52 = v49;
                    v54 = i;
                end;

                v54._gameControllerMenuRetained = v52;

                if v54.widget:GetAttribute("GameControllerMenuRetained") ~= v52 then
                    v54.widget:SetAttribute("GameControllerMenuRetained", v52);
                end;

                if v52 then
                    local v58, v59 = ensureSelection(v54);
                    v58.Selection.UIStroke.Color = Color3.fromRGB(255, 190, 190);
                    v58.Visible = SelectedObject ~= v59;
                elseif v54.selection then
                    v54.selection.Selection.UIStroke.Color = Color3.fromRGB(255, 255, 255);
                    v54.selection.Visible = false;
                end;

                if v52 ~= v53.showing then
                    v53.showing = v52;

                    if v52 then
                        v54:setIndicator(Enum.KeyCode.ButtonB);
                    elseif v54.indicator then
                        local v60 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and GuiService.SelectedObject == v54:getInstance("ClickRegion");
                        local v61;

                        if v60 and not v54.parentIconUID then
                            v61 = Enum.KeyCode.ButtonB or nil;
                        else
                            v61 = nil;
                        end;

                        setIndicator(v54, v61);
                    end;
                end;
            end;
        end;
    end;

    function u1.setEnabled(p62, ...) -- Line: 241
        -- upvalues: setEnabled (copy), u2 (copy), focusedIcon (copy), GuiService (copy), refresh (copy)
        local v63 = setEnabled(p62, ...);

        if u2[p62] or focusedIcon(GuiService.SelectedObject) == p62 then
            refresh();
        end;

        return v63;
    end;

    function u1.enableControllerMenu(u64) -- Line: 247
        -- upvalues: u2 (copy), u4 (ref), refresh (copy)
        if u2[u64] or u64.isDestroyed then
            return u64;
        end;

        u4 = u4 + 1;
        u2[u64] = {
            showing = false,
            suspended = false,
            order = u4
        };
        u64._gameControllerMenuRetained = false;

        if u64.widget:GetAttribute("GameControllerMenuRetained") ~= false then
            u64.widget:SetAttribute("GameControllerMenuRetained", false);
        end;

        u64.janitor:add(u64.toggled:Connect(function(p65) -- Line: 252
            -- upvalues: u2 (ref), u64 (copy), u4 (ref), refresh (ref)
            local v66 = u2[u64];

            if not v66 then
                return;
            end;

            if p65 then
                u4 = u4 + 1;
                v66.order = u4;

                for i, v in pairs(u2) do
                    v.suspended = i ~= u64;
                end;
            end;

            refresh();
        end));
        u64.janitor:add(u64.widget:GetPropertyChangedSignal("Visible"):Connect(refresh));
        u64.janitor:add(function() -- Line: 265
            -- upvalues: u64 (copy), u2 (ref), refresh (ref)
            local v67 = u64;
            v67._gameControllerMenuRetained = false;

            if v67.widget:GetAttribute("GameControllerMenuRetained") ~= false then
                v67.widget:SetAttribute("GameControllerMenuRetained", false);
            end;

            u2[u64] = nil;
            refresh();
        end);
        refresh();

        return u64;
    end;

    function u1.bindControllerBack(u68, p69, p70, p71, p72) -- Line: 274
        -- upvalues: u2 (copy), u4 (ref), refresh (copy), panelopen (copy)
        if u68.isDestroyed then
            return u68;
        end;

        local u73 = u2[u68];

        if not u73 then
            u4 = u4 + 1;
            u73 = {
                showing = false,
                gui = p69,
                scroll = p71,
                order = u4
            };
            u2[u68] = u73;
            u68._gameControllerMenuRetained = false;

            if u68.widget:GetAttribute("GameControllerMenuRetained") ~= false then
                u68.widget:SetAttribute("GameControllerMenuRetained", false);
            end;

            u68.janitor:add(u68.widget:GetPropertyChangedSignal("Visible"):Connect(refresh));
            u68.janitor:add(function() -- Line: 283
                -- upvalues: u68 (copy), u2 (ref), refresh (ref)
                local v74 = u68;
                v74._gameControllerMenuRetained = false;

                if v74.widget:GetAttribute("GameControllerMenuRetained") ~= false then
                    v74.widget:SetAttribute("GameControllerMenuRetained", false);
                end;

                u2[u68] = nil;
                refresh();
            end);
        end;

        u73.panels = u73.panels or {};

        for _, v in ipairs(u73.panels) do
            if v.gui == p69 and v.attribute == p72 then
                return u68;
            end;
        end;

        local v75 = not p72;
        local v76 = v75 and (p69:IsA("GuiObject") and "Visible" or "Enabled") or v75;
        local u77 = {
            gui = p69,
            property = v76,
            attribute = p72,
            close = p70
        };
        table.insert(u73.panels, u77);
        u68:getInstance("ClickRegion"):SetAttribute("GameTopbarKeepFocus", true);
        local v78 = p72 and p69:GetAttributeChangedSignal(p72) or p69:GetPropertyChangedSignal(v76);
        u68.janitor:add(v78:Connect(function() -- Line: 298
            -- upvalues: panelopen (ref), u77 (copy), u4 (ref), u73 (ref), refresh (ref)
            if panelopen(u77) then
                u4 = u4 + 1;
                u73.order = u4;
            end;

            refresh();
        end));
        refresh();

        return u68;
    end;

    function u1.closeControllerMenu(p79) -- Line: 309
        -- upvalues: u2 (copy), panelopen (copy), UserInputService (copy)
        local v80 = u2[p79];

        if v80 then
            local v81;

            if v80.panels then
                v81 = false;

                for _, v in ipairs(v80.panels) do
                    if panelopen(v) then
                        v81 = true;
                        break;
                    end;
                end;
            end;

            if v81 then
                local v82 = u2[p79];
                local v83;

                if v82 and (not p79.isDestroyed and (p79.isEnabled and p79.widget.Visible)) then
                    if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                        local v84;

                        if v82.panels then
                            v84 = false;

                            for _, v in ipairs(v82.panels) do
                                if panelopen(v) then
                                    v84 = true;
                                    break;
                                end;
                            end;
                        end;

                        if v84 then
                            v83 = true;
                        else
                            v83 = not v82.gui and p79.isSelected;
                        end;
                    else
                        v83 = not v82.gui and p79.isSelected;
                    end;
                else
                    v83 = false;
                end;

                if v83 then
                    for _, v in ipairs(v80.panels) do
                        if panelopen(v) then
                            v.close();
                        end;
                    end;

                    return;
                end;
            end;
        end;

        if p79.isSelected then
            p79:deselect("User");
        end;
    end;

    local function activeMenu() -- Line: 320
        -- upvalues: u2 (copy), UserInputService (copy), panelopen (copy)
        local v85 = -1;
        local v86 = nil;

        for i, v in pairs(u2) do
            local v87, v88, v89;
            local v90 = 0;

            while true do
                if v90 == 0 then
                    v90 = -1;
                    local v91 = u2[i];

                    if v91 and (not i.isDestroyed and (i.isEnabled and i.widget.Visible)) then
                        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                            local v92;

                            if v91.panels then
                                v88 = i;
                                v89 = v;
                                v92 = false;

                                for _, v2 in ipairs(v91.panels) do
                                    if panelopen(v2) then
                                        v92 = true;
                                        break;
                                    end;
                                end;
                            else
                                v88 = i;
                                v89 = v;
                            end;

                            if v92 then
                                v87 = true;
                                v90 = 1;
                                continue;
                            end;
                        else
                            v88 = i;
                            v89 = v;
                        end;

                        v87 = not v91.gui and v88.isSelected;
                    else
                        v88 = i;
                        v89 = v;
                        v87 = false;
                    end;

                    v90 = 1;
                    continue;
                elseif v90 == 1 then
                    v90 = -1;

                    if v87 and v85 < v89.order then
                        v85 = v89.order;
                        v86 = v88;
                    end;

                    break;
                else
                    break;
                end;
            end;
        end;

        return v86;
    end;

    local function releaseBack(p93) -- Line: 332
        -- upvalues: u6 (copy), u7 (copy), u8 (ref), u9 (ref), u10 (ref), u5 (ref), LocalPlayer (copy)
        if not u6[p93.UserInputType] then
            return false;
        end;

        u6[p93.UserInputType] = nil;
        u7[p93.UserInputType] = true;

        if next(u6) == nil then
            u8 = u8 + 1;
            local u94 = u8;
            local task_delay = task.delay;
            local v95 = u9 - os.clock();
            task_delay(math.max(0, v95), function() -- Line: 339
                -- upvalues: u10 (ref), u8 (ref), u94 (copy), u6 (ref), u5 (ref), LocalPlayer (ref)
                if u10 or (u8 ~= u94 or next(u6) ~= nil) then
                    return;
                end;

                u5 = false;
                LocalPlayer:SetAttribute("GameTopbarBackHeld", false);
            end);
        end;

        return true;
    end;

    local function consumeBack(p96) -- Line: 348
        -- upvalues: u6 (copy), u7 (copy), LocalPlayer (copy), activeMenu (copy), UserInputService (copy), focusedIcon (copy), GuiService (copy), u1 (copy), u5 (ref), u8 (ref), u9 (ref), u2 (copy), panelopen (copy), refresh (copy)
        if u6[p96.UserInputType] then
            return true;
        end;

        u7[p96.UserInputType] = nil;
        local Attribute = LocalPlayer:GetAttribute("GameControllerRebinding");
        local v97 = activeMenu();

        if not v97 then
            if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                v97 = focusedIcon(GuiService.SelectedObject);

                if not (v97 and (not v97.isDestroyed and (v97.isEnabled and v97.widget.Visible))) then
                    v97 = nil;
                end;
            else
                v97 = nil;
            end;

            while v97 and v97.parentIconUID do
                local IconByUID = u1.getIconByUID(v97.parentIconUID);

                if not IconByUID then
                    break;
                end;

                v97 = IconByUID;
            end;
        end;

        if not (v97 or (u5 or Attribute)) then
            return false;
        end;

        u8 = u8 + 1;
        u6[p96.UserInputType] = true;
        u5 = true;
        local v98 = os.clock() + 0.15;
        u9 = math.max(u9, v98);
        LocalPlayer:SetAttribute("GameTopbarBackHeld", true);

        if v97 and not Attribute then
            local v99 = u2[v97];
            local v100;

            if v99 and (not v97.isDestroyed and (v97.isEnabled and v97.widget.Visible)) then
                if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
                    local v101;

                    if v99.panels then
                        v101 = false;

                        for _, v in ipairs(v99.panels) do
                            if panelopen(v) then
                                v101 = true;
                                break;
                            end;
                        end;
                    end;

                    if v101 then
                        v100 = true;
                    else
                        v100 = not v99.gui and v97.isSelected;
                    end;
                else
                    v100 = not v99.gui and v97.isSelected;
                end;
            else
                v100 = false;
            end;

            local v102 = v100 or v97.isSelected;
            v97:closeControllerMenu();
            game:GetService("GamepadService"):DisableGamepadCursor();
            local v103;

            if v102 and (not v97.isDestroyed and (v97.isEnabled and v97.widget.Visible)) then
                v103 = v97:getInstance("ClickRegion") or nil;
            else
                v103 = nil;
            end;

            GuiService.SelectedObject = v103;
            refresh();
        end;

        return true;
    end;

    local function visible(p104) -- Line: 393
        if not (p104 and p104.Parent) then
            return false;
        end;

        while p104 do
            if p104:IsA("GuiObject") and not p104.Visible or p104:IsA("ScreenGui") and not p104.Enabled then
                return false;
            end;

            p104 = p104.Parent;
        end;

        return true;
    end;

    local function dropdown() -- Line: 402
        -- upvalues: UserInputService (copy), focusedIcon (copy), GuiService (copy), u1 (copy)
        local v105;

        if UserInputService.PreferredInput == Enum.PreferredInput.Gamepad then
            v105 = focusedIcon(GuiService.SelectedObject);

            if not (v105 and (not v105.isDestroyed and (v105.isEnabled and v105.widget.Visible))) then
                v105 = nil;
            end;
        else
            v105 = nil;
        end;

        while v105 do
            if v105.isSelected and #v105.dropdownIcons > 0 then
                return v105;
            end;

            local parentIconUID = v105.parentIconUID;

            if parentIconUID then
                v105 = u1.getIconByUID(v105.parentIconUID);
            else
                v105 = parentIconUID;
            end;
        end;
    end;

    local function resetnav() -- Line: 410
        -- upvalues: u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref)
        u12 = 0;
        u13 = 0;
        u14 = 0;
        u15 = 0;
        u16 = nil;
    end;

    local function scrollframe(p106, p107) -- Line: 416
        -- upvalues: visible (copy)
        while p106 and (p106 == p107 or p106:IsDescendantOf(p107)) do
            if p106:IsA("ScrollingFrame") and (p106.ScrollingEnabled and visible(p106)) then
                return p106;
            end;

            p106 = p106.Parent;
        end;
    end;

    local function scrolltarget(p108) -- Line: 423
        -- upvalues: UserInputService (copy), LocalPlayer (copy), scrollframe (copy), GuiService (copy), visible (copy)
        if game:GetService("GamepadService").GamepadCursorEnabled then
            local MouseLocation = UserInputService:GetMouseLocation();

            for _, v in ipairs(LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(MouseLocation.X, MouseLocation.Y)) do
                local v109 = scrollframe(v, p108);

                if v109 then
                    return v109;
                end;
            end;
        end;

        local v110 = scrollframe(GuiService.SelectedObject, p108);

        if v110 then
            return v110;
        end;

        for _, descendant in ipairs(p108:GetDescendants()) do
            if descendant:IsA("ScrollingFrame") and (descendant.ScrollingEnabled and (visible(descendant) and descendant.AbsoluteCanvasSize.Y > descendant.AbsoluteWindowSize.Y)) then
                return descendant;
            end;
        end;
    end;

    local function stepnav(p111) -- Line: 438
        -- upvalues: UserInputService (copy), GuiService (copy), LocalPlayer (copy), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u11 (ref), scrolltarget (copy), dropdown (copy), visible (copy), u1 (copy)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or (GuiService.MenuIsOpen or (UserInputService:GetFocusedTextBox() or LocalPlayer:GetAttribute("GameControllerRebinding"))) then
            u12 = 0;
            u13 = 0;
            u14 = 0;
            u15 = 0;
            u16 = nil;

            return;
        end;

        local v112 = u13 ~= 0 and (u11 and scrolltarget(u11.gui));

        if v112 then
            local v113 = -math.sign(u13) * (math.abs(u13) - 0.25) / 0.75;
            local math_max_ret = math.max(0, v112.AbsoluteCanvasSize.Y - v112.AbsoluteWindowSize.Y);
            local Vector2_new = Vector2.new;
            local X = v112.CanvasPosition.X;
            local v114 = v112.CanvasPosition.Y + v113 * v112.AbsoluteWindowSize.Y * 1.5 * math.min(p111, 0.1);
            v112.CanvasPosition = Vector2_new(X, (math.clamp(v114, 0, math_max_ret)));
        end;

        if u12 == 0 then
            return;
        end;

        local v115 = dropdown();

        if not v115 or v115 ~= u16 then
            u12 = 0;

            return;
        end;

        local os_clock_ret = os.clock();

        if os_clock_ret < u15 then
            return;
        end;

        u15 = os_clock_ret + math.max(0.07, 0.24 - (os_clock_ret - u14 - 0.5) * 0.085);
        local SelectedObject = GuiService.SelectedObject;
        local u116 = SelectedObject.AbsolutePosition.Y + SelectedObject.AbsoluteSize.Y / 2;
        local u117 = nil;
        local u118 = (1 / 0);

        local function consider(p119) -- Line: 460
            -- upvalues: visible (ref), SelectedObject (copy), u116 (copy), u12 (ref), u118 (ref), u117 (ref)
            if not (p119 and (not p119.isDestroyed and (p119.isEnabled and visible(p119.widget)))) then
                return;
            end;

            local Instance = p119:getInstance("ClickRegion");

            if Instance == SelectedObject or not (Instance.Selectable and (Instance.Active and (visible(Instance) and Instance.AbsoluteSize.Y > 0))) then
                return;
            end;

            local v120 = (Instance.AbsolutePosition.Y + Instance.AbsoluteSize.Y / 2 - u116) * u12;

            if v120 > 1 and v120 < u118 then
                u117 = Instance;
                u118 = v120;
            end;
        end;

        consider(v115);

        for _, v in ipairs(v115.dropdownIcons) do
            consider(u1.getIconByUID(v));
        end;

        if u117 then
            local Instance = v115:getInstance("DropdownScroller");

            if u117:IsDescendantOf(Instance) then
                local v121 = u117.AbsolutePosition.Y - Instance.AbsolutePosition.Y;
                local v122 = v121 < 0 and v121 and v121 or math.max(0, v121 + u117.AbsoluteSize.Y - Instance.AbsoluteWindowSize.Y);
                local Vector2_new = Vector2.new;
                local X = Instance.CanvasPosition.X;
                local v123 = Instance.CanvasPosition.Y + v122;
                local math_max_ret = math.max(0, Instance.AbsoluteCanvasSize.Y - Instance.AbsoluteWindowSize.Y);
                Instance.CanvasPosition = Vector2_new(X, (math.clamp(v123, 0, math_max_ret)));
            end;

            GuiService.SelectedObject = u117;
        end;
    end;

    table.insert(u3, UserInputService.InputChanged:Connect(function(p124) -- Line: 482
        -- upvalues: UserInputService (copy), GuiService (copy), LocalPlayer (copy), u13 (ref), u11 (ref), dropdown (copy), u12 (ref), u16 (ref), u14 (ref), u15 (ref)
        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad or (GuiService.MenuIsOpen or LocalPlayer:GetAttribute("GameControllerRebinding")) then
            return;
        end;

        if p124.KeyCode == Enum.KeyCode.Thumbstick2 then
            u13 = u11 and (math.abs(p124.Position.Y) >= 0.25 and p124.Position.Y) or 0;

            return;
        end;

        if p124.KeyCode == Enum.KeyCode.Thumbstick1 then
            local v125 = math.abs(p124.Position.Y) >= 0.5 and (math.abs(p124.Position.Y) > math.abs(p124.Position.X) and -math.sign(p124.Position.Y)) or 0;
            local v126;

            if v125 == 0 then
                v126 = nil;
            else
                v126 = dropdown() or nil;
            end;

            if v125 ~= u12 or v126 ~= u16 then
                u14 = os.clock();
                u15 = u14 + 0.5;
            end;

            u12 = v126 and v125 and v125 or 0;
            u16 = v126;
        end;
    end));
    table.insert(u3, UserInputService.InputEnded:Connect(function(p127) -- Line: 499
        -- upvalues: u12 (ref), u16 (ref), u13 (ref)
        if p127.KeyCode == Enum.KeyCode.Thumbstick1 then
            u12 = 0;
            u16 = nil;
        end;

        if p127.KeyCode == Enum.KeyCode.Thumbstick2 then
            u13 = 0;
        end;
    end));
    local Heartbeat = game:GetService("RunService").Heartbeat;
    table.insert(u3, Heartbeat:Connect(stepnav));
    table.insert(u3, GuiService.MenuOpened:Connect(resetnav));
    local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal("GameControllerRebinding");
    table.insert(u3, AttributeChangedSignal:Connect(resetnav));
    table.insert(u3, UserInputService.WindowFocusReleased:Connect(function() -- Line: 506
        -- upvalues: u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u6 (copy), releaseBack (copy)
        u12 = 0;
        u13 = 0;
        u14 = 0;
        u15 = 0;
        u16 = nil;

        for i in pairs(u6) do
            releaseBack({
                UserInputType = i
            });
        end;
    end));
    table.insert(u3, UserInputService.GamepadDisconnected:Connect(resetnav));
    ContextActionService:BindActionAtPriority("GameTopbarMenusBack", function(p128, p129, p130) -- Line: 380, Name: handleBack
        -- upvalues: consumeBack (copy), releaseBack (copy), u7 (copy), u6 (copy)
        if p129 == Enum.UserInputState.Begin then
            if consumeBack(p130) then
                return Enum.ContextActionResult.Sink;
            end;
        elseif p129 == Enum.UserInputState.End or p129 == Enum.UserInputState.Cancel then
            if releaseBack(p130) or u7[p130.UserInputType] then
                return Enum.ContextActionResult.Sink;
            end;
        elseif u6[p130.UserInputType] then
            return Enum.ContextActionResult.Sink;
        end;

        return Enum.ContextActionResult.Pass;
    end, false, Enum.ContextActionPriority.High.Value + 100, Enum.KeyCode.ButtonB);
    local PropertyChangedSignal = GuiService:GetPropertyChangedSignal("SelectedObject");
    table.insert(u3, PropertyChangedSignal:Connect(refresh));
    local PropertyChangedSignal2 = UserInputService:GetPropertyChangedSignal("PreferredInput");
    table.insert(u3, PropertyChangedSignal2:Connect(function() -- Line: 517
        -- upvalues: u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), UserInputService (copy), u6 (copy), releaseBack (copy), refresh (copy)
        u12 = 0;
        u13 = 0;
        u14 = 0;
        u15 = 0;
        u16 = nil;

        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad then
            for i in pairs(u6) do
                releaseBack({
                    UserInputType = i
                });
            end;
        end;

        refresh();
    end));
    table.insert(u3, UserInputService.InputBegan:Connect(function(p131) -- Line: 526
        -- upvalues: consumeBack (copy)
        if p131.KeyCode == Enum.KeyCode.ButtonB then
            consumeBack(p131);
        end;
    end));
    table.insert(u3, UserInputService.InputEnded:Connect(function(p132) -- Line: 530
        -- upvalues: releaseBack (copy)
        if p132.KeyCode == Enum.KeyCode.ButtonB then
            releaseBack(p132);
        end;
    end));
    table.insert(u3, UserInputService.GamepadDisconnected:Connect(function(p133) -- Line: 533
        -- upvalues: releaseBack (copy)
        releaseBack({
            UserInputType = p133
        });
    end));
    script.Destroying:Connect(function() -- Line: 536
        -- upvalues: u10 (ref), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref), u11 (ref), u8 (ref), ContextActionService (copy), u3 (copy), u2 (copy), UserInputService (copy), GuiService (copy), setIndicator (copy), restorechat (copy), LocalPlayer (copy)
        u10 = true;
        u12 = 0;
        u13 = 0;
        u14 = 0;
        u15 = 0;
        u16 = nil;
        u11 = nil;
        u8 = u8 + 1;
        ContextActionService:UnbindAction("GameTopbarMenusBack");

        for _, v in ipairs(u3) do
            v:Disconnect();
        end;

        for i in pairs(u2) do
            if not i.isDestroyed then
                i._gameControllerMenuRetained = false;

                if i.widget:GetAttribute("GameControllerMenuRetained") ~= false then
                    i.widget:SetAttribute("GameControllerMenuRetained", false);
                end;

                if i.selection then
                    i.selection.Selection.UIStroke.Color = Color3.fromRGB(255, 255, 255);
                    i.selection.Visible = false;
                end;

                if i.indicator then
                    local v134 = UserInputService.PreferredInput == Enum.PreferredInput.Gamepad and GuiService.SelectedObject == i:getInstance("ClickRegion");
                    local v135;

                    if v134 and not i.parentIconUID then
                        v135 = Enum.KeyCode.ButtonB or nil;
                    else
                        v135 = nil;
                    end;

                    setIndicator(i, v135);
                end;
            end;
        end;

        restorechat();
        table.clear(u2);
        LocalPlayer:SetAttribute("GameTopbarMenuOpen", false);
        LocalPlayer:SetAttribute("GameTopbarFocused", false);
        LocalPlayer:SetAttribute("GameTopbarBackHeld", false);
    end);

    return u1;
end;