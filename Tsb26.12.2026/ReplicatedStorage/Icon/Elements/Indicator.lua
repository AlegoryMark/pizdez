-- ModuleScript: Indicator
-- Path: ReplicatedStorage/Icon/Elements/Indicator

-- Decompiled with Potassium's decompiler.

return function(u1, p2) -- Line: 1
    local widget = u1.widget;
    local Instance2 = u1:getInstance("Contents");
    local Frame = Instance.new("Frame");
    Frame.Name = "Indicator";
    Frame.LayoutOrder = 9999999;
    Frame.ZIndex = 6;
    Frame.Size = UDim2.new(0, 42, 0, 42);
    Frame.BorderColor3 = Color3.fromRGB(0, 0, 0);
    Frame.BackgroundTransparency = 1;
    Frame.Position = UDim2.new(1, 0, 0.5, 0);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    Frame.Parent = Instance2;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "IndicatorButton";
    Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0);
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.BorderSizePixel = 0;
    Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    Frame2.Parent = Frame;
    local GuiService = game:GetService("GuiService");
    local GamepadService = game:GetService("GamepadService");
    local Instance3 = u1:getInstance("ClickRegion");

    local function selectionChanged() -- Line: 28
        -- upvalues: GuiService (copy), Instance3 (copy), widget (copy), Frame2 (copy)
        if GuiService.SelectedObject == Instance3 or widget:GetAttribute("GameControllerMenuRetained") == true then
            Frame2.BackgroundTransparency = 1;
            Frame2.Position = UDim2.new(0.5, -2, 0.5, 0);
            Frame2.Size = UDim2.fromScale(1.2, 1.2);

            return;
        end;

        Frame2.BackgroundTransparency = 0.75;
        Frame2.Position = UDim2.new(0.5, 2, 0.5, 0);
        Frame2.Size = UDim2.fromScale(1, 1);
    end;

    u1.janitor:add(GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(selectionChanged));
    u1.janitor:add(widget:GetAttributeChangedSignal("GameControllerMenuRetained"):Connect(selectionChanged));
    selectionChanged();
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.LayoutOrder = 2;
    ImageLabel.ZIndex = 15;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Size = UDim2.new(0.5, 0, 0.5, 0);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0);
    ImageLabel.Image = "rbxasset://textures/ui/Controls/XboxController/DPadUp@2x.png";
    ImageLabel.Parent = Frame2;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(1, 0);
    UICorner.Parent = Frame2;
    local UserInputService = game:GetService("UserInputService");
    local u3 = false;

    local function setIndicatorVisible(p4) -- Line: 60
        -- upvalues: u3 (ref), GamepadService (copy), widget (copy), u1 (copy), Frame (copy)
        if p4 ~= nil then
            u3 = p4;
        end;

        local v5 = u3;

        if GamepadService.GamepadCursorEnabled and widget:GetAttribute("GameControllerMenuRetained") ~= true then
            v5 = false;
        end;

        if v5 then
            u1:modifyTheme({ "PaddingRight", "Size", UDim2.new(0, 0, 1, 0) }, "IndicatorPadding");
        elseif Frame.Visible then
            u1:removeModification("IndicatorPadding");
        end;

        u1:modifyTheme({ "Indicator", "Visible", v5 });
        u1.updateSize:Fire();
    end;

    u1.janitor:add(GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled"):Connect(setIndicatorVisible));
    u1.indicatorSet:Connect(function(p6) -- Line: 75
        -- upvalues: ImageLabel (copy), UserInputService (copy), setIndicatorVisible (copy)
        local v7;

        if p6 then
            ImageLabel.Image = UserInputService:GetImageForKeyCode(p6);
            v7 = true;
        else
            v7 = false;
        end;

        setIndicatorVisible(v7);
    end);
    widget:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 84, Name: updateSize
        -- upvalues: widget (copy), Frame (copy)
        local v8 = widget.AbsoluteSize.Y * 0.96;
        Frame.Size = UDim2.new(0, v8, 0, v8);
    end);
    local v9 = widget.AbsoluteSize.Y * 0.96;
    Frame.Size = UDim2.new(0, v9, 0, v9);

    return Frame;
end;