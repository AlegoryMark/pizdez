-- ModuleScript: GameInput
-- Path: ReplicatedStorage/Icon/GameInput

-- Decompiled with Potassium's decompiler.

return function(u1) -- Line: 2
    local UserInputService = game:GetService("UserInputService");
    local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
    local u2 = {};
    local u3 = {
        [Enum.UserInputType.MouseButton1] = true,
        [Enum.UserInputType.MouseButton2] = true,
        [Enum.UserInputType.Touch] = true
    };

    local function inputKey(p4) -- Line: 11
        return p4.UserInputType == Enum.UserInputType.Touch and p4 and p4 or p4.UserInputType;
    end;

    local function contains(p5, p6) -- Line: 14
        local AbsolutePosition = p5.AbsolutePosition;
        local AbsoluteSize = p5.AbsoluteSize;
        local v7;

        if AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (p6.X >= AbsolutePosition.X and (p6.X <= AbsolutePosition.X + AbsoluteSize.X and p6.Y >= AbsolutePosition.Y))) then
            v7 = p6.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
        else
            v7 = false;
        end;

        return v7;
    end;

    local function visibleAt(p8, p9) -- Line: 19
        -- upvalues: PlayerGui (copy)
        while true do
            if not p8 or p8 == PlayerGui then
                return p8 == PlayerGui;
            end;

            if p8:IsA("GuiObject") then
                if not p8.Visible then
                    return false;
                end;

                if p8.ClipsDescendants then
                    local AbsolutePosition = p8.AbsolutePosition;
                    local AbsoluteSize = p8.AbsoluteSize;
                    local v10;

                    if AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (p9.X >= AbsolutePosition.X and (p9.X <= AbsolutePosition.X + AbsoluteSize.X and p9.Y >= AbsolutePosition.Y))) then
                        v10 = p9.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
                    else
                        v10 = false;
                    end;

                    if not v10 then
                        return false;
                    end;
                end;
            elseif p8:IsA("ScreenGui") and not p8.Enabled then
                return false;
            end;

            p8 = p8.Parent;
        end;
    end;

    UserInputService.InputBegan:Connect(function(p11) -- Line: 31
        -- upvalues: u3 (copy), u2 (copy)
        if u3[p11.UserInputType] then
            u2[p11.UserInputType == Enum.UserInputType.Touch and p11 and p11 or p11.UserInputType] = p11.Position;
        end;
    end);
    UserInputService.InputEnded:Connect(function(u12) -- Line: 36
        -- upvalues: u3 (copy), u2 (copy), u1 (copy), visibleAt (copy), PlayerGui (copy)
        if not u3[u12.UserInputType] then
            return;
        end;

        local v13 = u12.UserInputType == Enum.UserInputType.Touch and u12 and u12 or u12.UserInputType;
        local v14 = u2[v13];
        u2[v13] = nil;
        local Position = u12.Position;

        if not v14 or (Vector2.new(Position.X, Position.Y) - Vector2.new(v14.X, v14.Y)).Magnitude > 10 then
            return;
        end;

        local os_clock_ret = os.clock();
        local v15 = {};

        for _, v in pairs(u1.getIcons()) do
            local IconByUID = u1.getIconByUID(v.parentIconUID);

            if IconByUID and (IconByUID._clickFallbackEnabled and (IconByUID.isSelected and (v.isEnabled and not v.locked))) then
                local Instance = v:getInstance("ClickRegion");
                local AbsolutePosition = Instance.AbsolutePosition;
                local AbsoluteSize = Instance.AbsoluteSize;
                local v16;

                if AbsoluteSize.X > 0 and (AbsoluteSize.Y > 0 and (v14.X >= AbsolutePosition.X and (v14.X <= AbsolutePosition.X + AbsoluteSize.X and v14.Y >= AbsolutePosition.Y))) then
                    v16 = v14.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
                else
                    v16 = false;
                end;

                if v16 then
                    local AbsolutePosition2 = Instance.AbsolutePosition;
                    local AbsoluteSize2 = Instance.AbsoluteSize;
                    local v17;

                    if AbsoluteSize2.X > 0 and (AbsoluteSize2.Y > 0 and (Position.X >= AbsolutePosition2.X and (Position.X <= AbsolutePosition2.X + AbsoluteSize2.X and Position.Y >= AbsolutePosition2.Y))) then
                        v17 = Position.Y <= AbsolutePosition2.Y + AbsoluteSize2.Y;
                    else
                        v17 = false;
                    end;

                    if v17 and visibleAt(Instance, Position) then
                        table.insert(v15, v);
                    end;
                end;
            end;
        end;

        if #v15 == 0 then
            return;
        end;

        local GuiObjectsAtPosition = PlayerGui:GetGuiObjectsAtPosition(Position.X, Position.Y);
        local u18 = nil;

        for _, v in ipairs(GuiObjectsAtPosition) do
            if v:IsA("TextBox") then
                return;
            end;

            if v:IsA("GuiButton") and v.Visible then
                local v19 = v;

                for _, v2 in ipairs(v15) do
                    if v2:getInstance("ClickRegion") == v19 then
                        u18 = v2;
                        break;
                    end;
                end;

                if u18 or v19.Active then
                    break;
                end;
            end;
        end;

        if not u18 then
            for _, v in ipairs(GuiObjectsAtPosition) do
                if v:IsA("GuiButton") and (v.Active and v.Visible) then
                    return;
                end;
            end;

            if #v15 == 1 then
                u18 = v15[1] or nil;
            else
                u18 = nil;
            end;
        end;

        if not u18 then
            return;
        end;

        task.delay(0.05, function() -- Line: 75
            -- upvalues: u1 (ref), u18 (ref), os_clock_ret (copy), visibleAt (ref), Position (copy), u12 (copy)
            local IconByUID = u1.getIconByUID(u18.parentIconUID);

            if u18.isDestroyed or (u18.locked or not (u18.isEnabled and (IconByUID and IconByUID.isSelected))) then
                return;
            end;

            if (u18._lastInputToggleTime or (-1 / 0)) >= os_clock_ret - 0.15 then
                return;
            end;

            if not visibleAt(u18:getInstance("ClickRegion"), Position) then
                return;
            end;

            u18:_handleGameInput(u12.UserInputType == Enum.UserInputType.MouseButton2 and "RightClick" or "User");
        end);
    end);
end;