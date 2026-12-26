-- ModuleScript: Dropdown
-- Path: ReplicatedStorage/Icon/Elements/Dropdown

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Themes = require(script.Parent.Parent.Features.Themes);

return function(u1) -- Line: 5
    -- upvalues: Themes (copy), TweenService (copy), RunService (copy)
    local Frame = Instance.new("Frame");
    Frame.Name = "Dropdown";
    Frame.AutomaticSize = Enum.AutomaticSize.X;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.AnchorPoint = Vector2.new(0, 0);
    Frame.Position = UDim2.new(0, 0, 1, 2);
    Frame.ZIndex = -2;
    Frame.ClipsDescendants = true;
    Frame.Parent = u1.widget;
    local GuiService = game:GetService("GuiService");
    u1:setBehaviour("Dropdown", "BackgroundTransparency", function() -- Line: 20
        return 1;
    end);
    u1.janitor:add(GuiService:GetPropertyChangedSignal("PreferredTransparency"):Connect(function() -- Line: 24
        -- upvalues: u1 (copy), Frame (copy)
        u1:refreshAppearance(Frame, "BackgroundTransparency");
    end));
    local UICorner = Instance.new("UICorner");
    UICorner.Name = "DropdownCorner";
    UICorner.CornerRadius = UDim.new(0, 10);
    UICorner.Parent = Frame;
    local ScrollingFrame = Instance.new("ScrollingFrame");
    ScrollingFrame.Name = "DropdownScroller";
    ScrollingFrame.AutomaticSize = Enum.AutomaticSize.X;
    ScrollingFrame.BackgroundTransparency = 1;
    ScrollingFrame.BorderSizePixel = 0;
    ScrollingFrame.AnchorPoint = Vector2.new(0, 0);
    ScrollingFrame.Position = UDim2.new(0, 0, 0, 0);
    ScrollingFrame.ZIndex = -1;
    ScrollingFrame.ClipsDescendants = true;
    ScrollingFrame.Visible = true;
    ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.None;
    ScrollingFrame.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right;
    ScrollingFrame.Active = false;
    ScrollingFrame.ScrollingEnabled = true;
    ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y;
    ScrollingFrame.ScrollBarThickness = 4;
    ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(25, 25, 25);
    ScrollingFrame.ScrollBarImageTransparency = 0.2;
    ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0);
    ScrollingFrame.Selectable = false;
    ScrollingFrame.Active = true;
    ScrollingFrame.Parent = Frame;
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Name = "DropdownSpeed";
    NumberValue.Value = 0.15;
    NumberValue.Parent = Frame;
    local UIPadding = Instance.new("UIPadding");
    UIPadding.Name = "DropdownPadding";
    UIPadding.PaddingTop = UDim.new(0, 0);
    UIPadding.PaddingBottom = UDim.new(0, 0);
    UIPadding.PaddingRight = UDim.new(0, 6);
    UIPadding.Parent = ScrollingFrame;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Name = "DropdownList";
    UIListLayout.FillDirection = Enum.FillDirection.Vertical;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right;
    UIListLayout.HorizontalFlex = Enum.UIFlexAlignment.None;
    UIListLayout.Parent = ScrollingFrame;
    UIListLayout.Padding = UDim.new(0, 2);
    local dropdownJanitor = u1.dropdownJanitor;
    local iconModule = require(u1.iconModule);

    local function updateDropdownAlignment() -- Line: 80
        -- upvalues: u1 (copy), Themes (ref), Frame (copy)
        local v2 = u1.alignment == "Right" and 1 or (u1.alignment == "Center" and 0.5 or 0);
        local ClippedClone = Themes.getClippedClone(Frame);
        local v3 = ClippedClone or Frame;
        v3.AnchorPoint = Vector2.new(v2, 0);
        v3.Position = UDim2.new(v2, 0, 1, 2);

        if ClippedClone then
            Frame.AnchorPoint = Vector2.new(0, 0);
        end;
    end;

    dropdownJanitor:add(u1.alignmentChanged:Connect(updateDropdownAlignment));
    updateDropdownAlignment();
    local u4 = false;

    local function queueRowWidths() -- Line: 91
        -- upvalues: u4 (ref), u1 (copy), Frame (copy), ScrollingFrame (copy)
        if u4 or u1.isDestroyed then
            return;
        end;

        u4 = true;
        task.defer(function() -- Line: 94
            -- upvalues: u4 (ref), u1 (ref), Frame (ref), ScrollingFrame (ref)
            u4 = false;

            if u1.isDestroyed or not Frame.Parent then
                return;
            end;

            local v5 = Frame:GetAttribute("GameStableWidth") or 0;

            for _, child in ipairs(ScrollingFrame:GetChildren()) do
                if child:IsA("GuiObject") and child:GetAttribute("GameAnimatedHeight") == nil then
                    local Attribute = child:GetAttribute("GameNaturalWidth");

                    if type(Attribute) == "number" then
                        v5 = math.max(v5, Attribute);
                    end;
                end;
            end;

            local math_ceil_ret = math.ceil(v5);
            Frame:SetAttribute("GameStableWidth", math_ceil_ret);

            for _, child in ipairs(ScrollingFrame:GetChildren()) do
                if child:IsA("GuiObject") and child:GetAttribute("GameDropdownWidthOwner") == u1.UID then
                    local v6 = math_ceil_ret * (child:GetAttribute("GameDropdownWidthScale") or 1);

                    if child:GetAttribute("GameDropdownWidth") ~= v6 then
                        child:SetAttribute("GameDropdownWidth", v6);
                    end;
                end;
            end;
        end);
    end;

    dropdownJanitor:add(ScrollingFrame.ChildAdded:Connect(queueRowWidths));
    dropdownJanitor:add(ScrollingFrame.ChildRemoved:Connect(queueRowWidths));
    u1.dropdownChildAdded:Connect(function(u7) -- Line: 119
        -- upvalues: u1 (copy), Frame (copy), queueRowWidths (copy), u4 (ref), ScrollingFrame (copy), iconModule (copy)
        local widget = u7.widget;
        widget:SetAttribute("GameDropdownWidthOwner", u1.UID);
        local Attribute = Frame:GetAttribute("GameStableWidth");

        if Attribute and Attribute > 0 then
            local v8 = Attribute * (widget:GetAttribute("GameDropdownWidthScale") or 1);
            widget:SetAttribute("GameDropdownWidth", v8);

            if widget:GetAttribute("GameAnimatedHeight") == nil then
                if u7._cancelWidthTweens then
                    u7._cancelWidthTweens();
                end;

                local v9 = widget:GetAttribute("BorderSize") or 0;
                local Instance2 = u7:getInstance("IconSpot");
                local Instance3 = u7:getInstance("ClickRegion");
                widget.Size = UDim2.new(0, v8, widget.Size.Y.Scale, widget.Size.Y.Offset);

                if Instance2 then
                    Instance2.Size = UDim2.new(0, v8 - v9 * 2, Instance2.Size.Y.Scale, Instance2.Size.Y.Offset);
                end;

                if Instance3 then
                    Instance3.Size = UDim2.new(0, v8 - v9 * 2, 1, 0);
                end;
            end;
        end;

        u7.joinJanitor:add(widget:GetAttributeChangedSignal("GameNaturalWidth"):Connect(queueRowWidths));
        u7.joinJanitor:add(widget:GetPropertyChangedSignal("Visible"):Connect(queueRowWidths));
        u7.joinJanitor:add(function() -- Line: 140
            -- upvalues: widget (copy), u1 (ref), u4 (ref), Frame (ref), ScrollingFrame (ref)
            if widget:GetAttribute("GameDropdownWidthOwner") == u1.UID then
                widget:SetAttribute("GameDropdownWidthOwner", nil);
                widget:SetAttribute("GameDropdownWidth", nil);
            end;

            if not u4 then
                if u1.isDestroyed then
                    return;
                end;

                u4 = true;
                task.defer(function() -- Line: 94
                    -- upvalues: u4 (ref), u1 (ref), Frame (ref), ScrollingFrame (ref)
                    u4 = false;

                    if u1.isDestroyed or not Frame.Parent then
                        return;
                    end;

                    local v10 = Frame:GetAttribute("GameStableWidth") or 0;

                    for _, child in ipairs(ScrollingFrame:GetChildren()) do
                        if child:IsA("GuiObject") and child:GetAttribute("GameAnimatedHeight") == nil then
                            local Attribute2 = child:GetAttribute("GameNaturalWidth");

                            if type(Attribute2) == "number" then
                                v10 = math.max(v10, Attribute2);
                            end;
                        end;
                    end;

                    local math_ceil_ret = math.ceil(v10);
                    Frame:SetAttribute("GameStableWidth", math_ceil_ret);

                    for _, child in ipairs(ScrollingFrame:GetChildren()) do
                        if child:IsA("GuiObject") and child:GetAttribute("GameDropdownWidthOwner") == u1.UID then
                            local v11 = math_ceil_ret * (child:GetAttribute("GameDropdownWidthScale") or 1);

                            if child:GetAttribute("GameDropdownWidth") ~= v11 then
                                child:SetAttribute("GameDropdownWidth", v11);
                            end;
                        end;
                    end;
                end);
            end;
        end);

        if not (u4 or u1.isDestroyed) then
            u4 = true;
            task.defer(function() -- Line: 94
                -- upvalues: u4 (ref), u1 (ref), Frame (ref), ScrollingFrame (ref)
                u4 = false;

                if u1.isDestroyed or not Frame.Parent then
                    return;
                end;

                local v12 = Frame:GetAttribute("GameStableWidth") or 0;

                for _, child in ipairs(ScrollingFrame:GetChildren()) do
                    if child:IsA("GuiObject") and child:GetAttribute("GameAnimatedHeight") == nil then
                        local Attribute2 = child:GetAttribute("GameNaturalWidth");

                        if type(Attribute2) == "number" then
                            v12 = math.max(v12, Attribute2);
                        end;
                    end;
                end;

                local math_ceil_ret = math.ceil(v12);
                Frame:SetAttribute("GameStableWidth", math_ceil_ret);

                for _, child in ipairs(ScrollingFrame:GetChildren()) do
                    if child:IsA("GuiObject") and child:GetAttribute("GameDropdownWidthOwner") == u1.UID then
                        local v13 = math_ceil_ret * (child:GetAttribute("GameDropdownWidthScale") or 1);

                        if child:GetAttribute("GameDropdownWidth") ~= v13 then
                            child:SetAttribute("GameDropdownWidth", v13);
                        end;
                    end;
                end;
            end);
        end;

        local _, u14 = u7:modifyTheme({
            { "Widget", "BorderSize", 0 },
            { "IconCorners", "CornerRadius", UDim.new(0, 10) },
            { "Widget", "MinimumWidth", 190 },
            { "Widget", "MinimumHeight", 58 },
            { "IconLabel", "TextSize", 20 },
            { "IconOverlay", "Size", UDim2.new(1, 0, 1, 0) },
            { "PaddingLeft", "Size", UDim2.fromOffset(12, 0) },
            { "PaddingCenter", "Size", UDim2.fromOffset(8, 0) },
            { "PaddingRight", "Size", UDim2.fromOffset(12, 0) },
            { "ContentsList", "Padding", UDim.new(0, 0) },
            { "IconOverlay", "BackgroundTransparency", 0.9 },
            { "IconSpot", "BackgroundTransparency", 1 },
            { "IconSpotGradient", "Enabled", false },
            { "IconButton", "BackgroundColor3", iconModule.isOldTopbar and Color3.new(0, 0, 0) or Color3.fromRGB(18, 18, 21) },
            { "IconButton", "BackgroundTransparency", iconModule.isOldTopbar and 0.5 or 0.08 },
            {
                "IconButton",
                "BackgroundColor3",
                iconModule.isOldTopbar and Color3.fromRGB(245, 245, 245) or Color3.new(0, 0, 0),
                "Selected"
            },
            {
                "IconButton",
                "BackgroundTransparency",
                iconModule.isOldTopbar and 0.1 or 0.3,
                "Selected"
            },
            { "Notice", "Position", UDim2.new(1, -24, 0, 5) },
            { "ContentsList", "HorizontalAlignment", Enum.HorizontalAlignment.Left },
            { "Selection", "Size", UDim2.new(1, -0, 1, -0) },
            { "Selection", "Position", UDim2.new(0, 0, 0, 0) }
        });

        if u7._applyGameSizing then
            u7:_applyGameSizing();
        end;

        task.defer(function() -- Line: 172
            -- upvalues: u7 (copy), u14 (copy)
            if u7.isDestroyed then
                return;
            end;

            u7.joinJanitor:add(function() -- Line: 174
                -- upvalues: u7 (ref), u14 (ref)
                u7:removeModification(u14);
            end);
        end);
    end);
    u1.dropdownSet:Connect(function(p15) -- Line: 179
        -- upvalues: u1 (copy), iconModule (copy)
        local v16 = {};

        for _, v in ipairs(p15 or {}) do
            if not v.isDestroyed then
                v16[v.UID] = true;
            end;
        end;

        for _, v in ipairs(table.clone(u1.dropdownIcons)) do
            local IconByUID = iconModule.getIconByUID(v);

            if IconByUID and not v16[v] then
                IconByUID:setEnabled(false);
                IconByUID:leave();
            end;
        end;

        u1._gameOwnedChildren = u1._gameOwnedChildren or {};

        for i, v in ipairs(p15 or {}) do
            if not v.isDestroyed then
                u1._gameOwnedChildren[v.UID] = true;
                v:setOrder(i);

                if v.parentIconUID ~= u1.UID or v.joinedFrame ~= u1:getInstance("DropdownScroller") then
                    v:joinDropdown(u1);
                end;
            end;
        end;
    end);

    local function updateMaxIcons() -- Line: 204
        -- upvalues: Frame (copy), ScrollingFrame (copy), UIListLayout (copy), UIPadding (copy)
        local Attribute = Frame:GetAttribute("MaxIcons");

        if not Attribute then
            return 0;
        end;

        local v17 = {};

        for _, child in pairs(ScrollingFrame:GetChildren()) do
            if child:IsA("GuiObject") and (child.Visible and child:GetAttribute("GameAnimatedHeight") == nil) then
                table.insert(v17, child);
            end;
        end;

        table.sort(v17, function(p18, p19) -- Line: 215
            return p18.AbsolutePosition.Y < p19.AbsolutePosition.Y;
        end);
        local math_ceil_ret = math.ceil(Attribute);
        local v20 = 0;

        for i = 1, math_ceil_ret do
            local v21 = v17[i];

            if not v21 then
                break;
            end;

            local v22 = v21.AbsoluteSize.Y + UIListLayout.Padding.Offset;
            local v23;

            if i == math_ceil_ret then
                v23 = math_ceil_ret ~= Attribute;
            else
                v23 = false;
            end;

            if v23 then
                v22 = v22 * (Attribute - math_ceil_ret + 1);
            end;

            v20 = v20 + v22;
            local _ = i;
        end;

        if #v17 > 0 then
            v20 = v20 + (v17[#v17].AbsoluteSize.Y + UIListLayout.Padding.Offset) / 4;
        end;

        return v20 + (UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset);
    end;

    local u24 = nil;
    local u25 = nil;
    local u26 = false;

    local function animateHeight(u27) -- Line: 238
        -- upvalues: u25 (ref), u24 (ref), TweenService (ref), Frame (copy), NumberValue (copy), u1 (copy)
        if u25 == u27 then
            return;
        end;

        u25 = u27;

        if u24 then
            u24:Cancel();
        end;

        local u28 = TweenService:Create(Frame, TweenInfo.new(NumberValue.Value, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, Frame.Size.X.Offset, 0, u27)
        });
        u24 = u28;
        u28.Completed:Once(function(p29) -- Line: 246
            -- upvalues: u24 (ref), u28 (copy), u27 (copy), u1 (ref), Frame (ref)
            if u24 ~= u28 then
                return;
            end;

            u24 = nil;

            if p29 == Enum.PlaybackState.Completed and (u27 == 0 and not u1.isSelected) then
                Frame.Visible = false;
            end;
        end);
        u28:Play();
    end;

    dropdownJanitor:add(u1.toggled:Connect(function() -- Line: 255, Name: updateVisibility
        -- upvalues: u1 (copy), Frame (copy), animateHeight (copy), updateMaxIcons (copy)
        if not u1.isSelected then
            animateHeight(0);

            return;
        end;

        Frame.Visible = true;
        Frame.BackgroundTransparency = 1;
        animateHeight((updateMaxIcons()));
    end));
    dropdownJanitor:add(function() -- Line: 266
        -- upvalues: u24 (ref)
        if u24 then
            u24:Cancel();
        end;
    end);

    if u1.isSelected then
        Frame.Visible = true;
        Frame.BackgroundTransparency = 1;
        animateHeight((updateMaxIcons()));
    else
        animateHeight(0);
    end;

    local function updateChildSize() -- Line: 269
        -- upvalues: u26 (ref), u1 (copy), animateHeight (copy), updateMaxIcons (copy)
        if u26 or (not u1.isSelected or u1.isDestroyed) then
            return;
        end;

        u26 = true;
        task.defer(function() -- Line: 272
            -- upvalues: u26 (ref), u1 (ref), animateHeight (ref), updateMaxIcons (ref)
            u26 = false;

            if not u1.isDestroyed and u1.isSelected then
                animateHeight((updateMaxIcons()));
            end;
        end);
    end;

    local u30 = 0;
    local u31 = false;

    local function updateMaxIconsListener() -- Line: 284
        -- upvalues: u30 (ref), u31 (ref), updateMaxIconsListener (copy), Frame (copy), ScrollingFrame (copy), UIListLayout (copy), iconModule (copy), u1 (copy), UIPadding (copy)
        u30 = u30 + 1;

        if u31 then
            return;
        end;

        local u32 = u30;
        u31 = true;
        task.defer(function() -- Line: 289
            -- upvalues: u31 (ref), u30 (ref), u32 (copy), updateMaxIconsListener (ref)
            u31 = false;

            if u30 ~= u32 then
                updateMaxIconsListener();
            end;
        end);
        local Attribute = Frame:GetAttribute("MaxIcons");

        if not Attribute then
            return;
        end;

        local v33 = {};

        for _, child in pairs(ScrollingFrame:GetChildren()) do
            if child:IsA("GuiObject") and (child.Visible and child:GetAttribute("GameAnimatedHeight") == nil) then
                table.insert(v33, { child, child.AbsolutePosition.Y });
            end;
        end;

        table.sort(v33, function(p34, p35) -- Line: 304
            return p34[2] < p35[2];
        end);
        local math_ceil_ret = math.ceil(Attribute);
        local v36 = 0;
        local v37 = false;

        for i = 1, math_ceil_ret do
            local v38 = v33[i];

            if not v38 then
                break;
            end;

            local v39 = v38[1];
            local v40 = v39.AbsoluteSize.Y + UIListLayout.Padding.Offset;
            local v41;

            if i == math_ceil_ret then
                v41 = math_ceil_ret ~= Attribute;
            else
                v41 = false;
            end;

            if v41 then
                v40 = v40 * (Attribute - math_ceil_ret + 1);
            end;

            v36 = v36 + v40;
            local v42;

            if v41 then
                v42 = i;
            else
                local Attribute2 = v39:GetAttribute("WidgetUID");

                if Attribute2 then
                    Attribute2 = iconModule.getIconByUID(Attribute2);
                end;

                if Attribute2 then
                    local v43;

                    if v37 then
                        v43 = nil;
                    else
                        v43 = u1:getInstance("ClickRegion");
                        v37 = true;
                    end;

                    Attribute2:getInstance("ClickRegion").NextSelectionUp = v43;
                    v42 = i;
                else
                    v42 = i;
                end;
            end;
        end;

        if #v33 > 0 then
            v36 = v36 + (v33[#v33][1].AbsoluteSize.Y + UIListLayout.Padding.Offset) / 4;
        end;

        ScrollingFrame.Size = UDim2.fromOffset(0, v36 + (UIPadding.PaddingTop.Offset + UIPadding.PaddingBottom.Offset));
    end;

    dropdownJanitor:add(ScrollingFrame:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateMaxIconsListener));
    dropdownJanitor:add(ScrollingFrame.ChildAdded:Connect(updateMaxIconsListener));
    dropdownJanitor:add(ScrollingFrame.ChildRemoved:Connect(updateChildSize));
    dropdownJanitor:add(ScrollingFrame.ChildRemoved:Connect(updateMaxIconsListener));
    dropdownJanitor:add(Frame:GetAttributeChangedSignal("MaxIcons"):Connect(updateMaxIconsListener));
    dropdownJanitor:add(Frame:GetAttributeChangedSignal("MaxIcons"):Connect(updateChildSize));
    dropdownJanitor:add(u1.childThemeModified:Connect(updateMaxIconsListener));
    updateMaxIconsListener();
    local u44 = {};

    local function connectVisibilityListeners(p45) -- Line: 363
        -- upvalues: u44 (copy), ScrollingFrame (copy), updateChildSize (copy)
        if p45:IsA("GuiObject") and (not u44[p45] and p45.Parent == ScrollingFrame) then
            u44[p45] = { p45:GetPropertyChangedSignal("Visible"):Connect(updateChildSize), p45:GetPropertyChangedSignal("Size"):Connect(updateChildSize) };
        end;
    end;

    local function disconnectVisibilityListeners(p46) -- Line: 355
        -- upvalues: u44 (copy)
        local v47 = u44[p46];

        if v47 then
            u44[p46] = nil;
            v47[1]:Disconnect();
            v47[2]:Disconnect();
        end;
    end;

    for _, child in pairs(ScrollingFrame:GetChildren()) do
        connectVisibilityListeners(child);
    end;

    dropdownJanitor:add(ScrollingFrame.ChildAdded:Connect(function(p48) -- Line: 377
        -- upvalues: RunService (ref), connectVisibilityListeners (copy), u26 (ref), u1 (copy), animateHeight (copy), updateMaxIcons (copy)
        RunService.Heartbeat:Wait();
        connectVisibilityListeners(p48);

        if not u26 and u1.isSelected then
            if u1.isDestroyed then
                return;
            end;

            u26 = true;
            task.defer(function() -- Line: 272
                -- upvalues: u26 (ref), u1 (ref), animateHeight (ref), updateMaxIcons (ref)
                u26 = false;

                if not u1.isDestroyed and u1.isSelected then
                    animateHeight((updateMaxIcons()));
                end;
            end);
        end;
    end));
    dropdownJanitor:add(ScrollingFrame.ChildRemoved:Connect(disconnectVisibilityListeners));
    dropdownJanitor:add(function() -- Line: 383
        -- upvalues: u44 (copy)
        for i in pairs(u44) do
            local v49 = u44[i];

            if v49 then
                u44[i] = nil;
                v49[1]:Disconnect();
                v49[2]:Disconnect();
            end;
        end;
    end);
    Frame.Visible = false;

    return Frame;
end;