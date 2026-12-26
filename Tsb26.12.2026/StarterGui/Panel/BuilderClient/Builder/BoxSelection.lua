-- ModuleScript: BoxSelection
-- Path: StarterGui/Panel/BuilderClient/Builder/BoxSelection

-- Decompiled with Potassium's decompiler.

local u1 = {
    active = false
};
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local PlayerGui = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui");
local v2 = script.BuildBoxSelection:Clone();
local Area = v2.Area;
local u3 = nil;
v2.Parent = PlayerGui;

local function coordIsInBox(p4, p5, p6) -- Line: 18
    local v7;

    if p4.X > p5.X and (p4.X < p6.X and p4.Y > p5.Y) then
        v7 = p4.Y < p6.Y;
    else
        v7 = false;
    end;

    return v7;
end;

local function dragAreaUpdate() -- Line: 22
    -- upvalues: Area (copy), u1 (copy), u3 (ref), UserInputService (copy)
    while true do
        task.wait();

        if not Area.Visible then
            break;
        end;

        if not u1.active then
            u3 = nil;
            Area.Size = UDim2.new();
            Area.Visible = false;

            return;
        end;

        local MouseLocation = UserInputService:GetMouseLocation();
        local v8 = MouseLocation.X - u3.X;
        local v9 = MouseLocation.Y - u3.Y;
        local v10 = Vector2.new(v8 < 0 and v8 and v8 or 0, v9 < 0 and v9 and v9 or 0) + u3;
        Area.Size = UDim2.fromOffset(math.abs(v8), (math.abs(v9)));
        Area.Position = UDim2.fromOffset(v10.X, v10.Y);
    end;
end;

local function captureDragSelection() -- Line: 44
    -- upvalues: Area (copy), GuiService (copy), u3 (ref)
    local script_Parent = require(script.Parent);
    local v11 = Area.AbsolutePosition + GuiService:GetGuiInset();
    local v12 = v11 + Area.AbsoluteSize;
    local Magnitude = (v11 - v12).Magnitude;
    Area.Size = UDim2.new();
    Area.Visible = false;
    u3 = nil;

    if Magnitude < 6 then
        return;
    end;

    local v13 = false;

    for _, v in script_Parent.GetSelectable() do
        if v.Parent and v ~= script_Parent.base then
            local v14, v15 = workspace.CurrentCamera:WorldToViewportPoint(v.Position);

            if v15 then
                local v16;

                if v14.X > v11.X and (v14.X < v12.X and v14.Y > v11.Y) then
                    v16 = v14.Y < v12.Y;
                else
                    v16 = false;
                end;

                if v16 then
                    if script_Parent.mode == "delete" then
                        script_Parent.PartRemoved:Fire(v);
                    else
                        script_Parent.AddSelection(v);
                        v13 = script_Parent.updateConnection;
                    end;
                end;
            end;
        end;
    end;

    if v13 then
        v13();
    end;
end;

function u1.SetColor(p17) -- Line: 77
    -- upvalues: Area (copy)
    Area.BackgroundColor3 = p17;
end;

UserInputService.InputBegan:Connect(function(p18: userdata, p19: any) -- Line: 81
    -- upvalues: u1 (copy), UserInputService (copy), u3 (ref), Area (copy), dragAreaUpdate (copy)
    if p19 or not u1.active then
        return;
    end;

    UserInputService:IsKeyDown(Enum.KeyCode.LeftShift);

    if p18.UserInputType == Enum.UserInputType.Touch or p18.UserInputType == Enum.UserInputType.MouseButton1 then
        u3 = UserInputService:GetMouseLocation();
        Area.Size = UDim2.new();
        Area.Position = UDim2.fromOffset(u3.X, u3.Y);
        Area.Visible = true;
        task.spawn(dragAreaUpdate);
    end;
end);
UserInputService.InputEnded:Connect(function(p20: userdata, p21: any) -- Line: 93
    -- upvalues: Area (copy), captureDragSelection (copy)
    if (p20.UserInputType == Enum.UserInputType.MouseButton1 or p20.UserInputType == Enum.UserInputType.Touch) and Area.Visible then
        captureDragSelection();
    end;
end);
UserInputService.WindowFocusReleased:Connect(function() -- Line: 100
    -- upvalues: Area (copy), captureDragSelection (copy)
    if Area.Visible then
        captureDragSelection();
    end;
end);

return u1;