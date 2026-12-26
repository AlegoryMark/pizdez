-- ModuleScript: GameCompatibility
-- Path: ReplicatedStorage/Icon/GameCompatibility

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 3
    local GoodSignal = require(script.Parent.Packages.GoodSignal);
    local new = u1.new;
    local getInstance = u1.getInstance;
    local disableOverlay = u1.disableOverlay;
    local setCornerRadius = u1.setCornerRadius;
    local u2 = {
        iconContainer = "Widget",
        iconButton = "ClickRegion",
        iconImage = "IconImage",
        iconLabel = "IconLabel",
        iconGradient = "IconGradient",
        iconOverlay = "IconOverlay",
        iconOverlayCorner = "OverlayUICorner",
        dropdownContainer = "Dropdown",
        dropdownFrame = "DropdownScroller",
        dropdownList = "DropdownList",
        menuFrame = "Menu",
        menuList = "MenuUIListLayout"
    };
    local u3 = {
        iconBackgroundColor = { "IconButton", "BackgroundColor3" },
        iconBackgroundTransparency = { "IconButton", "BackgroundTransparency" },
        iconImage = { "IconImage", "Image" },
        iconImageColor = { "IconImage", "ImageColor3" },
        iconImageTransparency = { "IconImage", "ImageTransparency" },
        iconImageYScale = { "IconImageScale", "Value" },
        iconImageRatio = { "IconImageRatio", "AspectRatio" },
        iconLabelVisible = { "IconLabel", "Visible" },
        iconText = { "IconLabel", "Text" },
        iconTextColor = { "IconLabel", "TextColor3" },
        iconLabelTextSize = { "IconLabel", "TextSize" },
        iconCornerRadius = { "IconCorners", "CornerRadius" },
        dropdownMaxIconsBeforeScroll = { "Dropdown", "MaxIcons" },
        dropdownScrollBarColor = { "DropdownScroller", "ScrollBarImageColor3" },
        dropdownScrollBarTransparency = { "DropdownScroller", "ScrollBarImageTransparency" },
        dropdownScrollBarThickness = { "DropdownScroller", "ScrollBarThickness" },
        menuMaxIconsBeforeScroll = { "Menu", "MaxIcons" }
    };
    local u4 = { "Deselected", "Selected", "Viewing" };
    local u5 = {
        dropdownSquareCorners = false,
        dropdownToggleOnRightClick = false,
        dropdownMaxIconsBeforeScroll = 3,
        iconLabelVisible = true,
        iconLabelYScale = 0.45
    };

    local function normalizeState(p6) -- Line: 50
        if p6 == nil then
            return nil;
        end;

        local string_lower_ret = string.lower(p6);

        if string_lower_ret == "both" then
            return nil;
        end;

        if string_lower_ret == "hovering" or string_lower_ret == "viewing" then
            return "Viewing";
        end;

        if string_lower_ret == "selected" then
            return "Selected";
        end;

        if string_lower_ret == "deselected" then
            return "Deselected";
        end;

        error("Unsupported icon state: " .. string_lower_ret, 3);
    end;

    local function currentState(p7, p8) -- Line: 59
        local v9;

        if p8 == nil then
            v9 = nil;
        else
            local string_lower_ret = string.lower(p8);

            if string_lower_ret == "both" then
                v9 = nil;
            elseif string_lower_ret == "hovering" or string_lower_ret == "viewing" then
                v9 = "Viewing";
            elseif string_lower_ret == "selected" then
                v9 = "Selected";
            elseif string_lower_ret == "deselected" then
                v9 = "Deselected";
            else
                error("Unsupported icon state: " .. string_lower_ret, 3);
                v9 = nil;
            end;
        end;

        if not v9 then
            if p7.isSelected then
                return "Selected";
            end;

            v9 = "Deselected";
        end;

        return v9;
    end;

    local function remember(p10, p11, p12, p13) -- Line: 62
        -- upvalues: u4 (copy)
        local v14 = p10._gameSettings[p11];

        if not v14 then
            v14 = {};
            p10._gameSettings[p11] = v14;
        end;

        if p13 then
            v14[p13] = p12;

            return;
        end;

        for _, v in ipairs(u4) do
            v14[v] = p12;
        end;
    end;

    local function recorded(p15, p16, p17) -- Line: 74
        local v18 = p15._gameSettings and p15._gameSettings[p16];

        if not v18 then
            return nil;
        end;

        local v19 = v18[p17];

        if v19 == nil and p17 ~= "Deselected" then
            v19 = v18.Deselected;
        end;

        return v19;
    end;

    local function themeValue(p20, p21, p22, p23) -- Line: 81
        for _, v in pairs(p20:getStateGroup(p23)) do
            if v[1] == p21 and v[2] == p22 then
                return v[3];
            end;
        end;
    end;

    function u1.getInstance(p24, p25) -- Line: 87
        -- upvalues: u2 (copy), getInstance (copy)
        local v26 = u2[p25] or p25;

        if u2[p25] and string.sub(p25, 1, 8) == "dropdown" then
            p24:getDropdown();
        end;

        return getInstance(p24, v26);
    end;

    function u1.get(p27, p28, p29) -- Line: 93
        -- upvalues: u3 (copy), themeValue (copy), u5 (copy)
        local v30;

        if p29 == nil then
            v30 = nil;
        else
            local string_lower_ret = string.lower(p29);

            if string_lower_ret == "both" then
                v30 = nil;
            elseif string_lower_ret == "hovering" or string_lower_ret == "viewing" then
                v30 = "Viewing";
            elseif string_lower_ret == "selected" then
                v30 = "Selected";
            elseif string_lower_ret == "deselected" then
                v30 = "Deselected";
            else
                error("Unsupported icon state: " .. string_lower_ret, 3);
                v30 = nil;
            end;
        end;

        local v31 = v30 or (p27.isSelected and "Selected" or "Deselected");
        local v32 = p27._gameSettings and p27._gameSettings[p28];
        local v33;

        if v32 then
            v33 = v32[v31];

            if v33 == nil and v31 ~= "Deselected" then
                v33 = v32.Deselected;
            end;
        else
            v33 = nil;
        end;

        if v33 ~= nil then
            return v33;
        end;

        local v34 = u3[p28];

        if v34 then
            local v35 = themeValue(p27, v34[1], v34[2], v31);

            if v35 ~= nil then
                return v35;
            end;
        end;

        if p28 == "forcedIconSizeX" then
            return themeValue(p27, "Widget", "MinimumWidth", v31);
        end;

        if p28 == "forcedIconSizeY" then
            return themeValue(p27, "Widget", "MinimumHeight", v31);
        end;

        if p28 == "iconSize" then
            return UDim2.fromOffset(p27:get("forcedIconSizeX", v31), p27:get("forcedIconSizeY", v31));
        end;

        if p28 == "iconFont" then
            return p27:getInstance("IconLabel").Font;
        end;

        if p28 == "order" then
            return themeValue(p27, "Widget", "LayoutOrder", v31);
        end;

        if p28 == "alignment" then
            return string.lower(p27.alignment);
        end;

        return u5[p28];
    end;

    function u1._applyGameSizing(p36) -- Line: 115
        -- upvalues: u1 (copy), u4 (copy)
        if not p36._gameSettings or p36.isDestroyed then
            return p36;
        end;

        local IconByUID = u1.getIconByUID(p36.parentIconUID);
        local v37 = {};

        for _, v in ipairs(u4) do
            local v38 = p36._gameSettings and p36._gameSettings.iconSize;
            local v39;

            if v38 then
                v39 = v38[v];

                if v39 == nil and v ~= "Deselected" then
                    v39 = v38.Deselected;
                end;
            else
                v39 = nil;
            end;

            local v40 = p36._gameSettings and p36._gameSettings.forcedIconSizeX;
            local v41;

            if v40 then
                v41 = v40[v];

                if v41 == nil and v ~= "Deselected" then
                    v41 = v40.Deselected;
                end;
            else
                v41 = nil;
            end;

            local v42 = p36._gameSettings and p36._gameSettings.forcedIconSizeY;
            local v43;

            if v42 then
                v43 = v42[v];

                if v43 == nil and v ~= "Deselected" then
                    v43 = v42.Deselected;
                end;
            else
                v43 = nil;
            end;

            if v39 then
                v41 = v41 or v39.X.Offset;
                v43 = v39.Y.Offset;
                table.insert(v37, {
                    "Widget",
                    "DesiredWidth",
                    v39.X.Offset,
                    v
                });
            end;

            if v41 then
                table.insert(v37, {
                    "Widget",
                    "MinimumWidth",
                    v41,
                    v
                });
            end;

            if v43 then
                table.insert(v37, {
                    "Widget",
                    "MinimumHeight",
                    v43,
                    v
                });
                local v44 = {};
                local v45 = p36._gameSettings and p36._gameSettings.iconLabelYScale;
                local v46;

                if v45 then
                    v46 = v45[v];

                    if v46 == nil and v ~= "Deselected" then
                        v46 = v45.Deselected;
                    end;
                else
                    v46 = nil;
                end;

                v44[1], v44[2], v44[3], v44[4] = "IconLabel", "TextSize", v43 * (v46 or 0.45), v;
                table.insert(v37, v44);
            end;

            if v39 or v43 then
                table.insert(v37, {
                    "Widget",
                    "BorderSize",
                    0,
                    v
                });
            end;

            if IconByUID and IconByUID:get("dropdownSquareCorners", v) then
                local v47 = {
                    "IconCorners",
                    "CornerRadius",
                    UDim.new(0, 0),
                    v
                };
                table.insert(v37, v47);
            end;
        end;

        if #v37 > 0 then
            p36:modifyTheme(v37);
        end;

        return p36;
    end;

    function u1.set(p48, p49, p50, p51) -- Line: 145
        -- upvalues: remember (copy), u3 (copy)
        local v52;

        if p51 == nil then
            v52 = nil;
        else
            local string_lower_ret = string.lower(p51);

            if string_lower_ret == "both" then
                v52 = nil;
            elseif string_lower_ret == "hovering" or string_lower_ret == "viewing" then
                v52 = "Viewing";
            elseif string_lower_ret == "selected" then
                v52 = "Selected";
            elseif string_lower_ret == "deselected" then
                v52 = "Deselected";
            else
                error("Unsupported icon state: " .. string_lower_ret, 3);
                v52 = nil;
            end;
        end;

        remember(p48, p49, p50, v52);
        local v53 = u3[p49];

        if v53 then
            if string.sub(p49, 1, 8) == "dropdown" then
                p48:getDropdown();
            end;

            p48:modifyTheme({
                v53[1],
                v53[2],
                p50,
                v52
            });

            return p48;
        end;

        if p49 == "forcedIconSizeX" or (p49 == "forcedIconSizeY" or (p49 == "iconSize" or p49 == "iconLabelYScale")) then
            p48:_applyGameSizing();

            return p48;
        end;

        if p49 == "iconFont" then
            p48:setTextFont(p50, nil, nil, v52);

            return p48;
        end;

        if p49 == "dropdownSquareCorners" then
            p48:getDropdown();
            local UDim_new_ret = UDim.new(0, p50 and 0 or 10);
            p48:modifyTheme({
                "DropdownCorner",
                "CornerRadius",
                UDim_new_ret,
                v52
            });
            p48:modifyChildTheme({
                "IconCorners",
                "CornerRadius",
                UDim_new_ret,
                v52
            });

            return p48;
        end;

        if p49 == "dropdownToggleOnRightClick" then
            return p48;
        end;

        if p49 == "order" then
            p48:setOrder(p50, v52);

            return p48;
        end;

        if p49 == "alignment" then
            p48:align(p50 == "mid" and "Center" or p50);

            return p48;
        end;

        error("Unsupported legacy topbar setting: " .. tostring(p49), 2);

        return p48;
    end;

    function u1.setSize(p54, p55, p56, p57) -- Line: 173
        local v58 = tonumber(p55) or 32;
        local v59 = tonumber(p56) or (p56 == "_NIL" and 32 or v58);
        p54.forcefullyAppliedXSize = tonumber(p55) ~= nil;
        p54.forcefullyAppliedYSize = tonumber(p56) ~= nil;
        p54:set("forcedIconSizeX", v58, p57);
        p54:set("forcedIconSizeY", v59, p57);

        return p54:set("iconSize", UDim2.fromOffset(v58, v59), p57);
    end;

    function u1.setGameSize(p60, p61, p62, p63) -- Line: 184
        -- upvalues: remember (copy)
        local v64;

        if p63 == nil then
            v64 = nil;
        else
            local string_lower_ret = string.lower(p63);

            if string_lower_ret == "both" then
                v64 = nil;
            elseif string_lower_ret == "hovering" or string_lower_ret == "viewing" then
                v64 = "Viewing";
            elseif string_lower_ret == "selected" then
                v64 = "Selected";
            elseif string_lower_ret == "deselected" then
                v64 = "Deselected";
            else
                error("Unsupported icon state: " .. string_lower_ret, 3);
                v64 = nil;
            end;
        end;

        remember(p60, "forcedIconSizeX", p61, v64);
        remember(p60, "forcedIconSizeY", p62, v64);
        remember(p60, "iconSize", UDim2.fromOffset(p61, p62), v64);

        return p60:_applyGameSizing();
    end;

    function u1.setXSize(p65, p66, p67) -- Line: 191
        return p65:setSize(p66, "_NIL", p67);
    end;

    function u1.setYSize(p68, p69, p70) -- Line: 192
        return p68:setSize("_NIL", p69, p70);
    end;

    function u1.setImageYScale(p71, p72, p73) -- Line: 193
        return p71:set("iconImageYScale", p72, p73);
    end;

    function u1.setLabelYScale(p74, p75, p76) -- Line: 194
        return p74:set("iconLabelYScale", p75, p76);
    end;

    function u1.setTip(p77, p78) -- Line: 195
        return p77:setCaption(p78);
    end;

    function u1.setProperty(p79, p80, p81) -- Line: 196
        p79[p80] = p81;

        return p79;
    end;

    function u1.give(p82, p83) -- Line: 197
        p82.janitor:add(p83);

        return p82;
    end;

    function u1.disableStateOverlay(p84, p85) -- Line: 198
        -- upvalues: disableOverlay (copy)
        local v86 = p85 == nil and true or p85;
        disableOverlay(p84, v86);

        if v86 and p84._overlay then
            p84._overlay.Visible = false;
        end;

        return p84;
    end;

    function u1.setCornerRadius(p87, p88, p89, p90) -- Line: 204
        -- upvalues: setCornerRadius (copy), normalizeState (copy)
        if typeof(p88) == "UDim" then
            return setCornerRadius(p87, p88, normalizeState(p89));
        end;

        return setCornerRadius(p87, UDim.new(p88 or 0, p89 or 0), normalizeState(p90));
    end;

    function u1._syncGameFeatureState(p91) -- Line: 211
        for _, v in ipairs({ "dropdown", "menu" }) do
            local v92 = p91.isSelected and #p91[v .. "Icons"] > 0;

            if p91[v .. "Open"] ~= v92 then
                p91[v .. "Open"] = v92;
                p91[v .. (v92 and "Opened" or "Closed")]:Fire();
            end;
        end;
    end;

    function u1.new(...) -- Line: 221
        -- upvalues: new (copy), GoodSignal (copy), u2 (copy), u1 (copy)
        local u93 = new(...);
        u93._gameSettings = {};
        u93.dropdownOpen = false;
        u93.menuOpen = false;
        u93.hoverStarted = u93.viewingStarted;
        u93.hoverEnded = u93.viewingEnded;
        u93.updated = u93.updateSize;

        for _, v in ipairs({ "dropdownOpened", "dropdownClosed", "menuOpened", "menuClosed", "userSelected", "userDeselected", "userToggled" }) do
            u93[v] = u93.janitor:add(GoodSignal.new());
        end;

        u93.instances = setmetatable({}, {
            __index = function(p94, p95) -- Line: 233, Name: __index
                -- upvalues: u2 (ref), u93 (copy)
                if u2[p95] then
                    return u93:getInstance(p95);
                end;
            end
        });
        u93.janitor:add(u93.toggled:Connect(function(p96, p97) -- Line: 237
            -- upvalues: u93 (copy)
            u93:_syncGameFeatureState();

            if p97 == "User" or p97 == "RightClick" then
                u93[p96 and "userSelected" or "userDeselected"]:Fire();
                u93.userToggled:Fire(p96);
            end;
        end));

        local function syncAfterChildrenChanged() -- Line: 244
            -- upvalues: u93 (copy)
            task.defer(function() -- Line: 245
                -- upvalues: u93 (ref)
                if not u93.isDestroyed then
                    u93:_syncGameFeatureState();
                end;
            end);
        end;

        u93.janitor:add(u93.dropdownSet:Connect(syncAfterChildrenChanged));
        u93.janitor:add(u93.menuSet:Connect(syncAfterChildrenChanged));
        u93:setTextFont(Enum.Font.GothamSemibold);
        u93:setImageScale(u1.isOldTopbar and 0.63 or 0.5454);
        u93:setTextSize((u1.isOldTopbar and 32 or 44) * 0.45);
        u93:modifyTheme({
            { "Widget", "BorderSize", 0 },
            { "Widget", "GameLegacyLayout", true },
            { "ContentsList", "Padding", UDim.new(0, 0) },
            { "PaddingLeft", "Size", UDim2.fromOffset(12, 0) },
            { "PaddingCenter", "Size", UDim2.fromOffset(8, 0) },
            { "PaddingRight", "Size", UDim2.fromOffset(12, 0) },
            { "Selection", "Size", UDim2.new(1, -8, 1, -7) },
            { "Selection", "Position", UDim2.fromOffset(4, 4) }
        });
        local Instance = u93:getInstance("ClickRegion");

        local function updateControlReserve() -- Line: 269
            -- upvalues: u93 (copy), Instance (copy)
            if u93.isDestroyed then
                return;
            end;

            local v98 = 0;

            for _, child in ipairs(Instance:GetChildren()) do
                if child:IsA("GuiButton") and (child.Visible and child.Position.X.Scale == 1) then
                    v98 = math.max(v98, -child.Position.X.Offset + (child.Size.X.Scale == 0 and child.Size.X.Offset or child.AbsoluteSize.X) * child.AnchorPoint.X + 8);
                end;
            end;

            u93.widget:SetAttribute("GameControlReserveWidth", (math.max(0, v98 - 12)));
        end;

        local u99 = {};
        u93.janitor:add(Instance.ChildAdded:Connect(function(p100) -- Line: 281, Name: watchControl
            -- upvalues: u99 (copy), updateControlReserve (copy)
            if not p100:IsA("GuiButton") then
                return;
            end;

            local v101 = {};
            u99[p100] = v101;

            for _, v in ipairs({ "Size", "Position", "AnchorPoint", "Visible" }) do
                local PropertyChangedSignal = p100:GetPropertyChangedSignal(v);
                table.insert(v101, PropertyChangedSignal:Connect(updateControlReserve));
            end;

            updateControlReserve();
        end));
        u93.janitor:add(Instance.ChildRemoved:Connect(function(p102) -- Line: 291
            -- upvalues: u99 (copy), updateControlReserve (copy)
            for _, v in ipairs(u99[p102] or {}) do
                v:Disconnect();
            end;

            u99[p102] = nil;
            updateControlReserve();
        end));
        u93.janitor:add(function() -- Line: 296
            -- upvalues: u99 (copy)
            for _, v in pairs(u99) do
                for _, v2 in ipairs(v) do
                    v2:Disconnect();
                end;
            end;
        end);

        return u93;
    end;

    return u1;
end;