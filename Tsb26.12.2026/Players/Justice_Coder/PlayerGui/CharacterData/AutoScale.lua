-- LocalScript: AutoScale
-- Path: Players/Justice_Coder/PlayerGui/CharacterData/AutoScale

-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local workspace_CurrentCamera = workspace.CurrentCamera;
local u1 = script_Parent:WaitForChild("Character Data");
local Bg = u1:WaitForChild("Bg");
local Frame = u1:WaitForChild("Frame");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local Stats = u1:WaitForChild("Stats");
local Position = Bg.Position;
local Position2 = Stats.Position;

local function update() -- Line: 13
    -- upvalues: workspace_CurrentCamera (copy), UserInputService (copy), Frame (copy), Bg (copy), GuiService (copy), Position (copy), Stats (copy), Position2 (copy), script_Parent (copy)
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v2 = ViewportSize.Y / 884;

    if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
        local TextLabel = Frame:FindFirstChild("TextLabel");
        local v3 = Frame.Size.Y.Offset - (TextLabel and TextLabel.Position.Y.Scale * Frame.Size.Y.Offset + TextLabel.Position.Y.Offset or 0);
        local v4 = v3 + Bg.Size.Y.Offset;
        local v5 = ViewportSize.Y - GuiService:GetGuiInset().Y - 70 - 8;

        if v5 > 0 then
            v2 = math.min(v2, v5 / v4);
        end;

        local v6 = 8 + v3 * v2 + Bg.Size.Y.Offset * v2 / 2;
        Bg.Position = UDim2.new(Position.X.Scale, Position.X.Offset, 0, v6);
        Stats.Position = UDim2.new(Position2.X.Scale, Position2.X.Offset, 0, v6);
    end;

    for _, descendant in ipairs(script_Parent:GetDescendants()) do
        if descendant:IsA("UIScale") and descendant.Name == "AutoScale" then
            descendant.Scale = v2;
        end;
    end;
end;

local function dock() -- Line: 34
    -- upvalues: Frame (copy), Bg (copy), u1 (copy)
    Frame.Position = UDim2.new(Frame.Position.X.Scale, Frame.Position.X.Offset, 0, Bg.AbsolutePosition.Y - u1.AbsolutePosition.Y);
end;

workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(update);
Bg:GetPropertyChangedSignal("AbsolutePosition"):Connect(dock);
Bg:GetPropertyChangedSignal("AbsoluteSize"):Connect(dock);
u1:GetPropertyChangedSignal("AbsolutePosition"):Connect(dock);
update();
Frame.Position = UDim2.new(Frame.Position.X.Scale, Frame.Position.X.Offset, 0, Bg.AbsolutePosition.Y - u1.AbsolutePosition.Y);