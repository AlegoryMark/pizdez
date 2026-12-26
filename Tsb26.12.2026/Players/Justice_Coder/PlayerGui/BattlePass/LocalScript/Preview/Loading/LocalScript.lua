-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/BattlePass/LocalScript/Preview/Loading/LocalScript

-- Decompiled with Potassium's decompiler.

local script_Parent = script.Parent;
local TweenService = game:GetService("TweenService");
local workspace_CurrentCamera = workspace.CurrentCamera;
local One = script_Parent.One;
local Two = script_Parent.Two;
local Three = script_Parent.Three;
local VideoFrame = script_Parent.Parent.VideoFrame;
local Middle = script_Parent.Middle;
local Value = script_Parent.Parent.Origin.Value;
local Circle = script_Parent.Parent.Circle;

for _, v in pairs({ One, Two, Three }) do
    v.Position = UDim2.new(v.Position.X.Scale, v.Position.X.Offset, 1.1, 0);
end;

local function u8(p1, p2) -- Line: 14
    local v3 = p2.AbsolutePosition + p2.AbsoluteSize / 2;
    local AbsolutePosition = p1.Parent.AbsolutePosition;
    local AbsoluteSize = p1.AbsoluteSize;
    local v4 = v3.X - AbsolutePosition.X - AbsoluteSize.X / 2;
    local v5 = v3.Y - AbsolutePosition.Y - AbsoluteSize.Y / 2;
    local Parent = p1.Parent;
    local v6 = 1;

    while Parent do
        local v7 = Parent:FindFirstChildOfClass("UIScale");

        if v7 then
            v6 = v6 * v7.Scale;
        end;

        Parent = Parent.Parent;
    end;

    p1.Position = UDim2.fromOffset(v4 / v6, v5 / v6);
end;

u8(Circle, Value);
TweenService:Create(Circle, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
    Size = UDim2.new(4, 0, 4, 0)
}):Play();
Circle.Changed:Connect(function() -- Line: 39
    -- upvalues: u8 (copy), Circle (copy), Value (copy)
    u8(Circle, Value);
end);
script_Parent.Parent.VideoFrame.Video = "rbxassetid://" .. script_Parent.Parent:GetAttribute("ID");
TweenService:Create(script_Parent.Background, TweenInfo.new(20, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
    Position = UDim2.new(1.5, 0, 1.5, 0)
}):Play();
shared.sfx({
    SoundId = "rbxassetid://115029957019425",
    Volume = 0.4,
    Parent = workspace
}):Play();
local u9 = false;
task.delay(0.35, function() -- Line: 54
    -- upvalues: One (copy), Two (copy), Three (copy), TweenService (copy), u9 (ref)
    for _, v in pairs({ One, Two, Three }) do
        TweenService:Create(v, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 0
        }):Play();
    end;

    shared.sfx({
        SoundId = "rbxassetid://140293237528426",
        Volume = 0.75,
        Parent = workspace
    }):Play();

    for i, v in pairs({ One, Two, Three }) do
        TweenService:Create(v, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Position = UDim2.new(v.Position.X.Scale, v.Position.X.Offset, 0.5, 0)
        }):Play();
        task.delay(0.65, function() -- Line: 71
            -- upvalues: u9 (ref), i (copy)
            if u9 then
                return;
            end;

            shared.sfx({
                Volume = 0.35,
                SoundId = ({ "rbxassetid://97631984908199", "rbxassetid://108687700865434", "rbxassetid://76172048519874" })[i],
                Parent = workspace
            }):Play();
        end);
        task.wait(0.125);
    end;
end);
task.wait(0.5);
VideoFrame.Visible = true;
script_Parent.Background.Visible = true;
TweenService:Create(Circle, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    BackgroundTransparency = 1
}):Play();
tick();

while true do
    task.wait(0.75);

    for i, v in pairs({ One, Two, Three }) do
        TweenService:Create(v, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut, 0, true), {
            Position = UDim2.new(v.Position.X.Scale, v.Position.X.Offset, 0.5, -10)
        }):Play();
        task.delay(0.25, function() -- Line: 99
            -- upvalues: u9 (ref), i (copy)
            if u9 then
                return;
            end;

            shared.sfx({
                Volume = 0.35,
                SoundId = ({ "rbxassetid://97631984908199", "rbxassetid://108687700865434", "rbxassetid://76172048519874" })[i],
                Parent = workspace
            }):Play();
        end);
        task.wait(0.125);
    end;

    if VideoFrame.IsLoaded then
        u9 = true;

        local function _(p10) -- Line: 116
            return math.min(p10.X, p10.Y);
        end;

        local function _() -- Line: 120
            -- upvalues: workspace_CurrentCamera (copy)
            local ViewportSize = workspace_CurrentCamera.ViewportSize;
            local math_min_ret = math.min(ViewportSize.X, ViewportSize.Y);
            local Vector2_new_ret = Vector2.new(1920, 1080);

            return math_min_ret / math.min(Vector2_new_ret.X, Vector2_new_ret.Y);
        end;

        local UIStroke = Middle.UIStroke;
        Middle.Size = UDim2.new(0, 0, 0, 0);
        Middle.UIStroke.Thickness = 0;
        Middle.BackgroundTransparency = 1;
        Middle.Visible = true;
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 0;
        NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 132
            -- upvalues: NumberValue (copy), UIStroke (copy), workspace_CurrentCamera (copy)
            local Value2 = NumberValue.Value;
            local ViewportSize = workspace_CurrentCamera.ViewportSize;
            local math_min_ret = math.min(ViewportSize.X, ViewportSize.Y);
            local Vector2_new_ret = Vector2.new(1920, 1080);
            UIStroke.Thickness = Value2 * (math_min_ret / math.min(Vector2_new_ret.X, Vector2_new_ret.Y));
        end);
        Middle.Position = Two.Position;
        TweenService:Create(NumberValue, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            Value = 4000
        }):Play();
        task.delay(0.075, function() -- Line: 143
            shared.sfx({
                SoundId = "rbxassetid://99670670808304",
                Volume = 0.4,
                Parent = workspace
            }):Play();
        end);
        task.delay(0.6, function() -- Line: 152
            -- upvalues: VideoFrame (copy), TweenService (copy), script_Parent (copy)
            VideoFrame:Play();
            VideoFrame.Ended:Once(function() -- Line: 154
                -- upvalues: TweenService (ref), VideoFrame (ref)
                shared.sfx({
                    SoundId = "rbxassetid://122955908806308",
                    Volume = 0.7,
                    Parent = workspace
                }):Play();
                TweenService:Create(script.Parent.Parent, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Position = UDim2.new(0.5, 0, 2.5, 0)
                }):Play();
                TweenService:Create(VideoFrame.Frame, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    BackgroundTransparency = 0
                }):Play();
                task.delay(0.75, function() -- Line: 166
                    script.Parent.Parent:Destroy();
                end);
            end);
            VideoFrame.Pos.Visible = true;

            while task.wait() and (VideoFrame.Parent and (script_Parent.Parent and script_Parent.Parent.Parent)) do
                VideoFrame.Pos.Size = UDim2.new(VideoFrame.TimePosition / VideoFrame.TimeLength, 0, 0.007, 0);
            end;
        end);
        task.delay(0.5, function() -- Line: 176
            -- upvalues: script_Parent (copy), One (copy), Two (copy), Three (copy), TweenService (copy), Middle (copy)
            script_Parent.Background.Visible = false;

            for _, v in pairs({ One, Two, Three }) do
                v.Visible = false;
            end;

            TweenService:Create(Middle, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.new(1.25, 0, 2.222, 0)
            }):Play();
        end);

        return;
    end;
end;