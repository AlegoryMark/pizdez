-- ModuleScript: Widget
-- Path: ReplicatedStorage/Icon/Elements/Widget

-- Decompiled with Potassium's decompiler.

return function(u1, u2) -- Line: 6
    local Frame = Instance.new("Frame");
    Frame:SetAttribute("WidgetUID", u1.UID);
    Frame.Name = "Widget";
    Frame.BackgroundTransparency = 1;
    Frame.Visible = true;
    Frame.ZIndex = 20;
    Frame.Active = false;
    Frame.ClipsDescendants = true;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "IconButton";
    Frame2.Visible = true;
    Frame2.ZIndex = 2;
    Frame2.BorderSizePixel = 0;
    Frame2.Parent = Frame;
    Frame2.ClipsDescendants = true;
    Frame2.Active = false;
    u1.deselected:Connect(function() -- Line: 25
        -- upvalues: Frame2 (copy), u1 (copy)
        Frame2.ClipsDescendants = true;
        task.delay(0.2, function() -- Line: 27
            -- upvalues: u1 (ref), Frame2 (ref)
            if u1.isSelected then
                Frame2.ClipsDescendants = false;
            end;
        end);
    end);
    local GuiService = game:GetService("GuiService");
    u1:setBehaviour("IconButton", "BackgroundTransparency", function(p3) -- Line: 36
        -- upvalues: GuiService (copy)
        if p3 == 1 then
            return p3;
        end;

        return p3 * GuiService.PreferredTransparency;
    end);
    u1.janitor:add(GuiService:GetPropertyChangedSignal("PreferredTransparency"):Connect(function() -- Line: 44
        -- upvalues: u1 (copy), Frame2 (copy)
        u1:refreshAppearance(Frame2, "BackgroundTransparency");
    end));
    local UICorner = Instance.new("UICorner");
    UICorner:SetAttribute("Collective", "IconCorners");
    UICorner.Name = "UICorner";
    UICorner.Parent = Frame2;
    local u4 = require(script.Parent.Menu)(u1);
    local MenuUIListLayout = u4.MenuUIListLayout;
    local MenuGap = u4.MenuGap;
    u4.Parent = Frame2;
    local Frame3 = Instance.new("Frame");
    Frame3.Name = "IconSpot";
    Frame3.BackgroundColor3 = Color3.fromRGB(225, 225, 225);
    Frame3.BackgroundTransparency = 0.9;
    Frame3.Visible = true;
    Frame3.AnchorPoint = Vector2.new(0, 0.5);
    Frame3.ZIndex = 5;
    Frame3.Parent = u4;
    UICorner:Clone().Parent = Frame3;
    local u5 = nil;

    function u1._makeOverlay() -- Line: 74
        -- upvalues: u5 (ref), Frame3 (copy), UICorner (copy), u1 (copy)
        if u5 then
            return u5;
        end;

        u5 = Instance.new("Frame");
        u5.Name = "IconOverlay";
        u5.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
        u5.BackgroundTransparency = 0.85;
        u5.BorderSizePixel = Frame3.BorderSizePixel;
        u5.ZIndex = Frame3.ZIndex + 1;
        u5.Size = UDim2.new(1, 0, 1, 0);
        u5.Position = UDim2.new(0, 0, 0, 0);
        u5.AnchorPoint = Vector2.new(0, 0);
        u5.Visible = false;
        local v6 = UICorner:Clone();
        v6.Name = "OverlayUICorner";
        v6.Parent = u5;
        local IconCorners = u1.cachedCollectives.IconCorners;

        if IconCorners then
            table.insert(IconCorners, v6);
        end;

        u5.Parent = Frame3;
        u1._overlay = u5;
        u1:refreshAppearance(u5);

        return u5;
    end;

    local TextButton = Instance.new("TextButton");
    TextButton:SetAttribute("CorrespondingIconUID", u1.UID);
    TextButton.Name = "ClickRegion";
    TextButton.BackgroundTransparency = 1;
    TextButton.Visible = true;
    TextButton.Text = "";
    TextButton.ZIndex = 20;
    TextButton.Selectable = true;
    TextButton.SelectionGroup = true;
    TextButton.Parent = Frame3;
    require(script.Parent.Parent.Features.Gamepad).registerButton(TextButton);
    UICorner:Clone().Parent = TextButton;
    local Frame4 = Instance.new("Frame");
    Frame4.Name = "Contents";
    Frame4.BackgroundTransparency = 1;
    Frame4.Size = UDim2.fromScale(1, 1);
    Frame4.Parent = Frame3;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.Name = "ContentsList";
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.VerticalFlex = Enum.UIFlexAlignment.SpaceEvenly;
    UIListLayout.Padding = UDim.new(0, 3);
    UIListLayout.Parent = Frame4;
    local Frame5 = Instance.new("Frame");
    Frame5.Name = "PaddingLeft";
    Frame5.LayoutOrder = 1;
    Frame5.ZIndex = 5;
    Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0);
    Frame5.BackgroundTransparency = 1;
    Frame5.BorderSizePixel = 0;
    Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
    Frame5.Parent = Frame4;
    local Frame6 = Instance.new("Frame");
    Frame6.Name = "PaddingCenter";
    Frame6.LayoutOrder = 3;
    Frame6.ZIndex = 5;
    Frame6.Size = UDim2.new(0, 0, 1, 0);
    Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0);
    Frame6.BackgroundTransparency = 1;
    Frame6.BorderSizePixel = 0;
    Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
    Frame6.Parent = Frame4;
    local Frame7 = Instance.new("Frame");
    Frame7.Name = "PaddingRight";
    Frame7.LayoutOrder = 5;
    Frame7.ZIndex = 5;
    Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0);
    Frame7.BackgroundTransparency = 1;
    Frame7.BorderSizePixel = 0;
    Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
    Frame7.Parent = Frame4;
    local Frame8 = Instance.new("Frame");
    Frame8.Name = "IconLabelContainer";
    Frame8.LayoutOrder = 4;
    Frame8.ZIndex = 3;
    Frame8.AnchorPoint = Vector2.new(0, 0.5);
    Frame8.Size = UDim2.new(0, 0, 0.5, 0);
    Frame8.BackgroundTransparency = 1;
    Frame8.Position = UDim2.new(0.5, 0, 0.5, 0);
    Frame8.Parent = Frame4;
    local TextLabel = Instance.new("TextLabel");
    local u7 = workspace.CurrentCamera.ViewportSize.X + 200;
    TextLabel.Name = "IconLabel";
    TextLabel.LayoutOrder = 4;
    TextLabel.ZIndex = 15;
    TextLabel.AnchorPoint = Vector2.new(0, 0);
    TextLabel.Size = UDim2.new(0, u7, 1, 0);
    TextLabel.ClipsDescendants = false;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Position = UDim2.fromScale(0, 0);
    TextLabel.RichText = true;
    TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255);
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left;
    TextLabel.Text = "";
    TextLabel.TextWrapped = true;
    TextLabel.TextWrap = true;
    TextLabel.TextScaled = false;
    TextLabel.Active = false;
    TextLabel.AutoLocalize = true;
    TextLabel.Parent = Frame8;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "IconImage";
    ImageLabel.LayoutOrder = 2;
    ImageLabel.ZIndex = 15;
    ImageLabel.AnchorPoint = Vector2.new(0, 0.5);
    ImageLabel.Size = UDim2.new(0, 0, 0.5, 0);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Position = UDim2.new(0, 11, 0.5, 0);
    ImageLabel.ScaleType = Enum.ScaleType.Fit;
    ImageLabel.Active = false;
    ImageLabel.Parent = Frame4;
    local u8 = {
        ["12343172715"] = Color3.fromRGB(204, 89, 87),
        ["12343172777"] = Color3.fromRGB(143, 204, 140)
    };
    local u9 = nil;

    local function updateToggleFallback() -- Line: 214
        -- upvalues: ImageLabel (copy), u8 (copy), u9 (ref)
        local v10 = ImageLabel.Image:match("rbxassetid://(%d+)") or ImageLabel.Image:match("[?&]id=(%d+)");

        if v10 then
            v10 = u8[v10];
        end;

        local v11;

        if v10 == nil then
            v11 = false;
        else
            v11 = not ImageLabel.IsLoaded;
        end;

        if u9 and (not v11 and ImageLabel.IsLoaded) then
            u9:Destroy();
            u9 = nil;

            return;
        end;

        if v11 and not u9 then
            u9 = Instance.new("Frame");
            u9.Name = "ToggleAssetFallback";
            u9.AnchorPoint = Vector2.new(0.5, 0.5);
            u9.Position = UDim2.fromScale(0.5, 0.5);
            u9.Size = UDim2.fromScale(1, 1);
            u9.BorderSizePixel = 0;
            u9.Active = false;
            u9.ZIndex = ImageLabel.ZIndex + 1;
            local UICorner2 = Instance.new("UICorner");
            UICorner2.CornerRadius = UDim.new(0.12, 0);
            UICorner2.Parent = u9;
            local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
            UIAspectRatioConstraint.AspectRatio = 1;
            UIAspectRatioConstraint.AspectType = Enum.AspectType.FitWithinMaxSize;
            UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height;
            UIAspectRatioConstraint.Parent = u9;
            u9.Parent = ImageLabel;
        end;

        if u9 then
            u9.Visible = v11;
            u9.BackgroundTransparency = ImageLabel.ImageTransparency;

            if v10 then
                local ImageColor3 = ImageLabel.ImageColor3;
                u9.BackgroundColor3 = Color3.new(v10.R * ImageColor3.R, v10.G * ImageColor3.G, v10.B * ImageColor3.B);
            end;
        end;
    end;

    for _, v in ipairs({ "Image", "IsLoaded", "ImageTransparency", "ImageColor3" }) do
        u1.janitor:add(ImageLabel:GetPropertyChangedSignal(v):Connect(updateToggleFallback));
    end;

    updateToggleFallback();

    local function getItemWidth(p12) -- Line: 257
        return p12:GetAttribute("TargetWidth") or p12.AbsoluteSize.X;
    end;

    local u13 = nil;
    local u14 = nil;

    local function measureContentsWidth() -- Line: 264
        -- upvalues: UIListLayout (copy), Frame4 (copy)
        local Offset = UIListLayout.Padding.Offset;
        local v15 = Offset;

        for _, child in pairs(Frame4:GetChildren()) do
            if child:IsA("GuiObject") and child.Visible == true then
                v15 = v15 + ((child:GetAttribute("TargetWidth") or child.AbsoluteSize.X) + Offset);
            end;
        end;

        return v15;
    end;

    local TweenService = game:GetService("TweenService");
    local u16 = 0;
    local u17 = {};

    function u1._cancelWidthTweens() -- Line: 277
        -- upvalues: u17 (copy)
        for i, v in pairs(u17) do
            v:Cancel();
            u17[i] = nil;
        end;
    end;

    local function handleLabelAndImageChangesUnstaggered(p18) -- Line: 283
        -- upvalues: u1 (copy), TextLabel (copy), ImageLabel (copy), Frame8 (copy), Frame5 (copy), Frame6 (copy), Frame7 (copy), Frame (copy), UIListLayout (copy), Frame2 (copy), measureContentsWidth (copy), u13 (ref), u14 (ref), u7 (copy), u4 (copy), Frame3 (copy), MenuUIListLayout (copy), MenuGap (copy), TextButton (copy), u17 (copy), TweenService (copy), u16 (ref), u2 (copy)
        task.defer(function() -- Line: 290
            -- upvalues: u1 (ref), TextLabel (ref), ImageLabel (ref), Frame8 (ref), Frame5 (ref), Frame6 (ref), Frame7 (ref), Frame (ref), UIListLayout (ref), Frame2 (ref), measureContentsWidth (ref), u13 (ref), u14 (ref), u7 (ref), u4 (ref), Frame3 (ref), MenuUIListLayout (ref), MenuGap (ref), TextButton (ref), u17 (ref), TweenService (ref), u16 (ref), u2 (ref)
            local indicator = u1.indicator;

            if indicator then
                indicator = indicator.Visible;
            end;

            local v19 = indicator or TextLabel.Text ~= "";
            local v20;

            if ImageLabel.Image == "" then
                v20 = false;
            else
                v20 = ImageLabel.Image ~= nil;
            end;

            local Center = Enum.HorizontalAlignment.Center;
            local UDim2_fromScale_ret = UDim2.fromScale(1, 1);

            if v20 and not v19 then
                Frame8.Visible = false;
                ImageLabel.Visible = true;
                Frame5.Visible = false;
                Frame6.Visible = false;
                Frame7.Visible = false;
            elseif v20 or not v19 then
                if v20 and v19 then
                    Frame8.Visible = true;
                    ImageLabel.Visible = true;
                    Frame5.Visible = true;
                    Frame6.Visible = not indicator;
                    Frame7.Visible = not indicator;
                    Center = Enum.HorizontalAlignment.Left;
                end;
            else
                Frame8.Visible = true;
                ImageLabel.Visible = false;
                Frame5.Visible = true;
                Frame6.Visible = false;
                Frame7.Visible = true;
            end;

            if Frame:GetAttribute("GameLegacyLayout") then
                UIListLayout.HorizontalAlignment = Center;
            end;

            Frame2.Size = UDim2_fromScale_ret;
            local IconImageScale = ImageLabel:FindFirstChild("IconImageScale");
            local IconImageRatio = ImageLabel:FindFirstChild("IconImageRatio");

            if IconImageScale and IconImageRatio then
                local v21 = (Frame:GetAttribute("MinimumHeight") or 44) - (Frame:GetAttribute("BorderSize") or 0) * 2;
                local v22 = math.max(0, v21) * math.max(0, IconImageScale.Value);
                local math_round_ret = math.round(v22);
                local math_round_ret2 = math.round(v22 * IconImageRatio.AspectRatio);
                ImageLabel.Size = UDim2.fromOffset(math_round_ret2, math_round_ret);
                ImageLabel:SetAttribute("TargetWidth", math_round_ret2);
            end;

            local X = TextLabel.TextBounds.X;
            Frame8.Size = UDim2.new(0, X, TextLabel.Size.Y.Scale, 0);
            local v23 = measureContentsWidth();
            u13 = X;
            u14 = v23;
            local Attribute = Frame:GetAttribute("MinimumWidth");
            local Attribute2 = Frame:GetAttribute("MinimumHeight");
            local Attribute3 = Frame:GetAttribute("BorderSize");
            local v24 = Frame:GetAttribute("GameControlReserveWidth") or 0;
            local v25 = v23 + math.max(0, v24);
            local math_clamp_ret = math.clamp(v25, Attribute, u7);
            local menuIcons = u1.menuIcons;
            local v26 = 0;
            local v27 = #menuIcons > 0 and u1.isSelected;

            if v27 then
                for _, child in pairs(u4:GetChildren()) do
                    if child ~= Frame3 and (child:IsA("GuiObject") and child.Visible) then
                        v26 = v26 + ((child:GetAttribute("TargetWidth") or child.AbsoluteSize.X) + MenuUIListLayout.Padding.Offset);
                    end;
                end;

                if not Frame3.Visible then
                    local v28 = Frame3;
                    math_clamp_ret = math_clamp_ret - ((v28:GetAttribute("TargetWidth") or v28.AbsoluteSize.X) + MenuUIListLayout.Padding.Offset * 2 + Attribute3);
                end;

                v26 = v26 - Attribute3 * 0.5;
                math_clamp_ret = math_clamp_ret + (v26 - Attribute3 * 0.75);
            end;

            if v27 then
                v27 = Frame3.Visible;
            end;

            MenuGap.Visible = v27;
            local Attribute4 = Frame:GetAttribute("DesiredWidth");

            if Attribute4 then
                if math_clamp_ret >= Attribute4 then
                    Attribute4 = math_clamp_ret;
                end;
            else
                Attribute4 = math_clamp_ret;
            end;

            local math_ceil_ret = math.ceil(Attribute4);

            if Frame:GetAttribute("GameNaturalWidth") ~= math_ceil_ret then
                Frame:SetAttribute("GameNaturalWidth", math_ceil_ret);
            end;

            local Attribute5 = Frame:GetAttribute("GameDropdownWidth");

            if not (Attribute5 and Frame:GetAttribute("GameDropdownWidthScale")) then
                Attribute5 = math.max(Attribute4, Attribute5 or 0);
            end;

            u1.updateMenu:Fire();
            local v29 = math.max(Attribute5 - v26, Attribute) - Attribute3 * 2;
            local Attribute6 = u4:GetAttribute("MenuWidth");

            if Attribute6 then
                Attribute6 = Attribute6 + v29 + MenuUIListLayout.Padding.Offset + 10;
            end;

            if Attribute6 then
                local Attribute7 = u4:GetAttribute("MaxWidth");

                if Attribute7 then
                    Attribute6 = math.max(Attribute7, Attribute);
                end;

                u4:SetAttribute("MenuCanvasWidth", Attribute5);

                if Attribute6 >= Attribute5 then
                    Attribute6 = Attribute5;
                end;
            else
                Attribute6 = Attribute5;
            end;

            local Quint = Enum.EasingStyle.Quint;
            local Out = Enum.EasingDirection.Out;
            local v30 = Frame3;
            local v31 = v30:GetAttribute("TargetWidth") or v30.AbsoluteSize.X;
            local math_max_ret = math.max(v29, v31, Frame3.AbsoluteSize.X);
            local v32 = Frame;
            local v33 = v32:GetAttribute("TargetWidth") or v32.AbsoluteSize.X;
            local math_max_ret2 = math.max(Attribute6, v33, Frame.AbsoluteSize.X);
            local v34 = Frame:GetAttribute("GameDropdownWidthOwner") ~= nil;
            local TweenInfo_new_ret = TweenInfo.new((v34 or Frame:GetAttribute("GameAnimatedHeight") ~= nil) and 0 or math_max_ret / 750, Quint, Out);
            local TweenInfo_new_ret2 = TweenInfo.new(v34 and 0 or math_max_ret2 / 750, Quint, Out);
            local v35 = Frame:GetAttribute("GameLegacyLayout") and #menuIcons == 0 and 1 or 0;
            u1._cancelWidthTweens();
            local v36 = {
                Position = UDim2.new(0, Attribute3, 0.5, v35 / 2),
                Size = UDim2.new(0, v29, 1, -Attribute3 * 2 + v35)
            };

            if TweenInfo_new_ret.Time == 0 then
                Frame3.Position = v36.Position;
                Frame3.Size = v36.Size;
                TextButton.Size = UDim2.new(0, v29, 1, 0);
            else
                u17[1] = TweenService:Create(Frame3, TweenInfo_new_ret, v36);
                u17[2] = TweenService:Create(TextButton, TweenInfo_new_ret, {
                    Size = UDim2.new(0, v29, 1, 0)
                });
                u17[1]:Play();
                u17[2]:Play();
            end;

            local Attribute7 = Frame:GetAttribute("GameAnimatedHeight");
            local UDim2_fromOffset_ret = UDim2.fromOffset(Attribute6, Attribute7 or Attribute2);

            if v34 or Frame.Size.Y.Offset ~= Attribute2 then
                Frame.Size = UDim2_fromOffset_ret;
            end;

            Frame:SetAttribute("TargetWidth", UDim2_fromOffset_ret.X.Offset);

            if Attribute7 == nil and not v34 then
                u17[3] = TweenService:Create(Frame, TweenInfo_new_ret2, {
                    Size = UDim2_fromOffset_ret
                });
                u17[3]:Play();
            else
                Frame.Size = UDim2_fromOffset_ret;
            end;

            u16 = u16 + 1;
            local v37 = u1.parentIconUID and u2.getIconByUID(u1.parentIconUID);

            if not v37 or v37.isAnOverflow then
                for i = 1, math.ceil(TweenInfo_new_ret2.Time * 10) do
                    task.delay(i / 10, function() -- Line: 450
                        -- upvalues: u2 (ref), u1 (ref)
                        u2.iconChanged:Fire(u1);
                    end);
                    local _ = i;
                end;
            end;

            task.delay(TweenInfo_new_ret2.Time - 0.2, function() -- Line: 455
                -- upvalues: u16 (ref), u1 (ref)
                u16 = u16 - 1;
                task.defer(function() -- Line: 457
                    -- upvalues: u16 (ref), u1 (ref)
                    if u16 == 0 then
                        u1.resizingComplete:Fire();
                    end;
                end);
            end);
            u1:updateParent();
        end);
    end;

    local u38 = require(script.Parent.Parent.Utility).createStagger(0.01, handleLabelAndImageChangesUnstaggered);
    local u39 = true;
    u1:setBehaviour("IconLabel", "Text", u38);
    u1:setBehaviour("IconLabel", "FontFace", function(p40) -- Line: 470
        -- upvalues: TextLabel (copy), u38 (copy), u39 (ref), u1 (copy), u13 (ref), measureContentsWidth (copy), u14 (ref)
        if TextLabel.FontFace == p40 then
            return;
        end;

        task.spawn(function() -- Line: 475
            -- upvalues: u38 (ref), u39 (ref), u1 (ref), TextLabel (ref), u13 (ref), measureContentsWidth (ref), u14 (ref)
            u38();

            if u39 then
                u39 = false;

                for i = 1, 10 do
                    task.wait(1);

                    if u1.isDestroyed then
                        break;
                    end;

                    local v41;

                    if #u1.menuIcons > 0 or (TextLabel.TextBounds.X ~= u13 or measureContentsWidth() ~= u14) then
                        u38();
                        v41 = i;
                    else
                        v41 = i;
                    end;
                end;
            end;
        end);
    end);

    local function updateBorderSize() -- Line: 499
        -- upvalues: Frame (copy), u1 (copy), Frame3 (copy), u4 (copy), MenuGap (copy), MenuUIListLayout (copy), u38 (copy)
        task.defer(function() -- Line: 500
            -- upvalues: Frame (ref), u1 (ref), Frame3 (ref), u4 (ref), MenuGap (ref), MenuUIListLayout (ref), u38 (ref)
            local Attribute = Frame:GetAttribute("BorderSize");
            local alignment = u1.alignment;
            local v42;

            if Frame3.Visible == false then
                v42 = 0;
            elseif alignment == "Right" then
                v42 = -Attribute or Attribute;
            else
                v42 = Attribute;
            end;

            u4.Position = UDim2.new(0, v42, 0, 0);
            MenuGap.Size = UDim2.fromOffset(Attribute, 0);
            MenuUIListLayout.Padding = UDim.new(0, 0);
            u38();
        end);
    end;

    u1:setBehaviour("Widget", "BorderSize", updateBorderSize);
    u1:setBehaviour("IconSpot", "Visible", updateBorderSize);
    u1.startMenuUpdate:Connect(u38);
    u1.updateSize:Connect(u38);
    u1.janitor:add(TextLabel:GetPropertyChangedSignal("TextBounds"):Connect(u38));
    u1.janitor:add(Frame:GetAttributeChangedSignal("GameDropdownWidth"):Connect(u38));
    u1.janitor:add(Frame:GetAttributeChangedSignal("GameControlReserveWidth"):Connect(u38));
    u1:setBehaviour("ContentsList", "HorizontalAlignment", u38);
    u1:setBehaviour("Widget", "Visible", u38);
    u1:setBehaviour("Widget", "DesiredWidth", u38);
    u1:setBehaviour("Widget", "MinimumWidth", u38);
    u1:setBehaviour("Widget", "MinimumHeight", u38);
    u1:setBehaviour("Indicator", "Visible", u38);
    u1:setBehaviour("IconImageRatio", "AspectRatio", u38);
    u1:setBehaviour("IconImage", "Image", function(p43) -- Line: 526
        -- upvalues: ImageLabel (copy), u38 (copy)
        local v44 = tonumber(p43) and "http://www.roblox.com/asset/?id=" .. p43 or (p43 or "");

        if ImageLabel.Image ~= v44 then
            u38();
        end;

        return v44;
    end);
    u1.alignmentChanged:Connect(function(p45) -- Line: 533
        -- upvalues: MenuUIListLayout (copy), Frame (copy), u1 (copy), Frame3 (copy), u4 (copy), MenuGap (copy), u38 (copy)
        MenuUIListLayout.HorizontalAlignment = Enum.HorizontalAlignment[p45 == "Center" and "Left" or p45];
        task.defer(function() -- Line: 500
            -- upvalues: Frame (ref), u1 (ref), Frame3 (ref), u4 (ref), MenuGap (ref), MenuUIListLayout (ref), u38 (ref)
            local Attribute = Frame:GetAttribute("BorderSize");
            local alignment = u1.alignment;
            local v46;

            if Frame3.Visible == false then
                v46 = 0;
            elseif alignment == "Right" then
                v46 = -Attribute or Attribute;
            else
                v46 = Attribute;
            end;

            u4.Position = UDim2.new(0, v46, 0, 0);
            MenuGap.Size = UDim2.fromOffset(Attribute, 0);
            MenuUIListLayout.Padding = UDim.new(0, 0);
            u38();
        end);
    end);
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local LocaleId = LocalPlayer.LocaleId;
    u1.janitor:add(LocalPlayer:GetPropertyChangedSignal("LocaleId"):Connect(function() -- Line: 545
        -- upvalues: LocalPlayer (copy), LocaleId (ref), u1 (copy)
        task.delay(0.2, function() -- Line: 546
            -- upvalues: LocalPlayer (ref), LocaleId (ref), u1 (ref)
            local LocaleId2 = LocalPlayer.LocaleId;

            if LocaleId2 ~= LocaleId then
                LocaleId = LocaleId2;
                u1:refresh();
                task.wait(0.5);
                u1:refresh();
            end;
        end);
    end));
    local NumberValue = Instance.new("NumberValue");
    NumberValue.Name = "IconImageScale";
    NumberValue.Parent = ImageLabel;
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 560
        -- upvalues: u38 (copy)
        u38();
    end);
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
    UIAspectRatioConstraint.Name = "IconImageRatio";
    UIAspectRatioConstraint.AspectType = Enum.AspectType.FitWithinMaxSize;
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height;
    UIAspectRatioConstraint.Parent = ImageLabel;
    local Themes = require(script.Parent.Parent.Features.Themes);
    local u47 = nil;
    u1.selected:Connect(function() -- Line: 575
        -- upvalues: u47 (ref), u1 (copy), Themes (copy), Frame3 (copy)
        if u47 or u1.isDestroyed then
            return;
        end;

        if Themes.getThemeValue(u1:getStateGroup("Selected"), "IconSpotGradient", "Enabled") ~= true then
            return;
        end;

        u47 = Instance.new("UIGradient");
        u47.Name = "IconSpotGradient";
        u47.Enabled = true;
        u47.Parent = Frame3;
        u1:refreshAppearance(u47);
    end);

    return Frame;
end;