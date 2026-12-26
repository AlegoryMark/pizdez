-- LocalScript: LocalScript
-- Path: StarterGui/Panel/BuilderClient/ColorFrame/LocalScript

-- Decompiled with Potassium's decompiler.

local LocalPlayer = game.Players.LocalPlayer;
local script_Parent = script.Parent;
local Wheel = script_Parent.Wheel;
local Slider = script_Parent.Slider;
local Cursor = Wheel.Cursor;
local UserInputService = game:GetService("UserInputService");
local u1 = false;
local u2 = false;
script_Parent:GetAttribute("Color");
local u3 = 0;
local Color3_new_ret = Color3.new(1, 1, 1);
local Preview = script_Parent.Preview;
local u4 = {};

local function getPositionsFromFinalColor(p5) -- Line: 16
    -- upvalues: Wheel (copy)
    local math_max_ret = math.max(p5.R, p5.G, p5.B);
    local v6;

    if math_max_ret > 0 then
        v6 = Color3.new(p5.R / math_max_ret, p5.G / math_max_ret, p5.B / math_max_ret);
    else
        v6 = Color3.new(1, 0, 0);
    end;

    local v7, v8, _ = v6:ToHSV();
    local v9 = 3.141592653589793 - v7 * 2 * 3.141592653589793;
    local v10 = Wheel.AbsoluteSize.X / 2;
    local v11 = Vector2.new(math.cos(v9), (math.sin(v9))) * (v8 * v10);

    return Vector2.new(Wheel.AbsoluteSize.X / 2, Wheel.AbsoluteSize.Y / 2) + v11, 1 - math_max_ret;
end;

if not script.Value.Value then
    return;
end;

local Color = script.Value.Value.Color;
local v12, v13 = getPositionsFromFinalColor(Color);
Cursor.Position = UDim2.new(0, v12.X, 0, v12.Y);
Slider.TextButton.Position = UDim2.new(0, 0, v13, 0);
Preview.BackgroundColor3 = Color;
local u14 = 1 - v13;

local function u19(p15, p16) -- Line: 58
    -- upvalues: Wheel (copy)
    local Vector2_new_ret = Vector2.new(p16.X + Wheel.Cursor.AbsoluteSize.X * 0.5, p16.Y + Wheel.Cursor.AbsoluteSize.Y * 0.5);
    local v17 = (3.141592653589793 - math.atan2(Vector2_new_ret.Y - p15.Y, Vector2_new_ret.X - p15.X)) / 6.283185307179586;
    local v18 = (p15 - Vector2_new_ret).Magnitude / (Wheel.AbsoluteSize.X / 2);

    return Color3.fromHSV(math.clamp(v17, 0, 1), math.clamp(v18, 0, 1), 1);
end;

local function _() -- Line: 71
    -- upvalues: Color3_new_ret (ref), u14 (ref), Preview (copy)
    local v20 = Color3_new_ret;
    local Color3_new_ret2 = Color3.new(v20.R * u14, v20.G * u14, v20.B * u14);
    Preview.BackgroundColor3 = Color3_new_ret2;

    return Color3_new_ret2;
end;

Slider.MouseButton1Down:Connect(function() -- Line: 78
    -- upvalues: u2 (ref), LocalPlayer (copy)
    if not u2 then
        u2 = true;
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = LocalPlayer.PlayerGui
        }):Play();
    end;
end);
Wheel.MouseButton1Down:Connect(function() -- Line: 90
    -- upvalues: u1 (ref), LocalPlayer (copy)
    if not u1 then
        u1 = true;
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = LocalPlayer.PlayerGui
        }):Play();
    end;
end);
UserInputService.InputEnded:Connect(function(p21, p22) -- Line: 102
    -- upvalues: u1 (ref), u2 (ref), LocalPlayer (copy)
    if p21.UserInputType ~= Enum.UserInputType.MouseButton1 and p21.UserInputType ~= Enum.UserInputType.Touch then
        return;
    end;

    if u1 or u2 then
        u1 = false;
        u2 = false;
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = LocalPlayer.PlayerGui
        }):Play();
    end;
end);
UserInputService.InputChanged:Connect(function(p23) -- Line: 116
    -- upvalues: u3 (ref), u2 (ref), Slider (copy), LocalPlayer (copy), u14 (ref), u4 (copy), Color3_new_ret (ref), Preview (copy), UserInputService (copy), Wheel (copy), u1 (ref), Cursor (copy), u19 (copy)
    if p23.UserInputType ~= Enum.UserInputType.MouseMovement and (p23.UserInputType ~= Enum.UserInputType.Touch and p23.UserInputType ~= Enum.UserInputType.MouseButton1) then
        return;
    end;

    if tick() - u3 < 0.06 then
        return;
    end;

    u3 = tick();

    if not u2 and p23.UserInputType ~= Enum.UserInputType.MouseButton1 then
        local v24 = UserInputService:GetMouseLocation() - Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y);
        local Vector2_new_ret = Vector2.new(Wheel.AbsolutePosition.X + Wheel.AbsoluteSize.X / 2, Wheel.AbsolutePosition.Y + Wheel.AbsoluteSize.Y / 2);
        local Magnitude = (v24 - Vector2_new_ret).Magnitude;
        local unit = (v24 - Vector2_new_ret).unit;

        if u1 or p23.UserInputType == Enum.UserInputType.MouseButton1 then
            local v25 = v24.X - Wheel.AbsolutePosition.X;
            local v26 = v24.Y - Wheel.AbsolutePosition.Y;
            local v27 = Wheel.AbsoluteSize.X / 2;
            shared.sfx({
                SoundId = "rbxassetid://7198717057",
                Volume = 0.5,
                Parent = LocalPlayer.PlayerGui
            }):Play();
            local v28;

            if Magnitude <= Wheel.AbsoluteSize.X * 0.5 then
                v28 = UDim2.new(0, v25, 0, v26);
            else
                v28 = UDim2.new(0, v27 + unit.X * v27, 0, v27 + unit.Y * v27);
            end;

            Cursor:TweenPosition(v28, nil, nil, 0.1, true);
            u4.Cursor = { v28.X.Offset, v28.Y.Offset };
            local AbsolutePosition = Cursor.Parent.AbsolutePosition;
            local AbsoluteSize = Cursor.Parent.AbsoluteSize;
            Color3_new_ret = u19(Vector2_new_ret, Vector2.new(AbsolutePosition.X + v28.X.Scale * AbsoluteSize.X + v28.X.Offset, AbsolutePosition.Y + v28.Y.Scale * AbsoluteSize.Y + v28.Y.Offset));
            local v29 = Color3_new_ret;
            Preview.BackgroundColor3 = Color3.new(v29.R * u14, v29.G * u14, v29.B * u14);
        end;

        return;
    end;

    local v30 = (p23.Position.Y - Slider.AbsolutePosition.Y) / Slider.AbsoluteSize.Y;
    local math_clamp_ret = math.clamp(v30, 0, 1);

    if math_clamp_ret == v30 then
        shared.sfx({
            SoundId = "rbxassetid://7198717057",
            Volume = 0.5,
            Parent = LocalPlayer.PlayerGui
        }):Play();
    end;

    Slider.TextButton:TweenPosition(UDim2.new(0, 0, math_clamp_ret, 0), nil, nil, 0.1, true);
    u14 = 1 - math_clamp_ret;
    u4.Slider = math_clamp_ret;
    local v31 = Color3_new_ret;
    Preview.BackgroundColor3 = Color3.new(v31.R * u14, v31.G * u14, v31.B * u14);
end);