-- LocalScript: LocalScript
-- Path: Players/Justice_Coder/PlayerGui/Emotes/LocalScript/ColorFrame/LocalScript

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
local u4 = 1;
local Preview = script_Parent.Preview;
local u5 = {};
local u6 = {};

local function u9(p7) -- Line: 17
    -- upvalues: LocalPlayer (copy)
    local v8 = game:GetService("HttpService"):JSONDecode(LocalPlayer:GetAttribute("EmoteColors") or "[]")[p7];

    return v8 and Color3.new(v8[1] / 255, v8[2] / 255, v8[3] / 255) or Color3.new(1, 1, 1);
end;

local function getPositionsFromFinalColor(p10) -- Line: 23
    -- upvalues: Wheel (copy)
    local math_max_ret = math.max(p10.R, p10.G, p10.B);
    local v11;

    if math_max_ret > 0 then
        v11 = Color3.new(p10.R / math_max_ret, p10.G / math_max_ret, p10.B / math_max_ret);
    else
        v11 = Color3.new(1, 0, 0);
    end;

    local v12, v13, _ = v11:ToHSV();
    local v14 = 3.141592653589793 - v12 * 2 * 3.141592653589793;
    local v15 = Wheel.AbsoluteSize.X / 2;
    local v16 = Vector2.new(math.cos(v14), (math.sin(v14))) * (v13 * v15);

    return Vector2.new(Wheel.AbsoluteSize.X / 2, Wheel.AbsoluteSize.Y / 2) + v16, 1 - math_max_ret, v11;
end;

script_Parent:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 57
    -- upvalues: script_Parent (copy), u9 (copy), getPositionsFromFinalColor (copy), Cursor (copy), Slider (copy), Preview (copy), u4 (ref), Color3_new_ret (ref)
    local Attribute = script_Parent.Parent:GetAttribute("Emote");

    if Attribute then
        local v17 = u9(Attribute);
        local v18, v19, v20 = getPositionsFromFinalColor(v17);
        Cursor.Position = UDim2.new(0, v18.X, 0, v18.Y);
        Slider.TextButton.Position = UDim2.new(0, 0, v19, 0);
        Preview.BackgroundColor3 = v17;
        u4 = 1 - v19;
        Color3_new_ret = v20;
    end;
end);

local function u25(p21, p22) -- Line: 71
    -- upvalues: Wheel (copy)
    local Vector2_new_ret = Vector2.new(p22.X + Wheel.Cursor.AbsoluteSize.X * 0.5, p22.Y + Wheel.Cursor.AbsoluteSize.Y * 0.5);
    local v23 = (3.141592653589793 - math.atan2(Vector2_new_ret.Y - p21.Y, Vector2_new_ret.X - p21.X)) / 6.283185307179586;
    local v24 = (p21 - Vector2_new_ret).Magnitude / (Wheel.AbsoluteSize.X / 2);

    return Color3.fromHSV(math.clamp(v23, 0, 1), math.clamp(v24, 0, 1), 1);
end;

local function _() -- Line: 84
    -- upvalues: Color3_new_ret (ref), u4 (ref), Preview (copy), script_Parent (copy), u6 (copy)
    local v26 = Color3_new_ret;
    local Color3_new_ret2 = Color3.new(v26.R * u4, v26.G * u4, v26.B * u4);
    Preview.BackgroundColor3 = Color3_new_ret2;
    local Attribute = script_Parent.Parent:GetAttribute("Emote");

    if Attribute then
        u6[Attribute] = Color3_new_ret2;
    end;

    return Color3_new_ret2;
end;

Slider.MouseButton1Down:Connect(function() -- Line: 95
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
Wheel.MouseButton1Down:Connect(function() -- Line: 107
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
UserInputService.InputEnded:Connect(function(p27, p28) -- Line: 119
    -- upvalues: u1 (ref), u2 (ref), LocalPlayer (copy), u6 (copy)
    if p27.UserInputType ~= Enum.UserInputType.MouseButton1 and p27.UserInputType ~= Enum.UserInputType.Touch then
        return;
    end;

    if u1 or u2 then
        u1 = false;
        u2 = false;

        if LocalPlayer.Character then
            for i, v in pairs(u6) do
                LocalPlayer.Character.Communicate:FireServer({
                    Goal = "EmoteColor",
                    Emote = i,
                    Color = v
                });
            end;
        end;

        table.clear(u6);
        shared.sfx({
            SoundId = "rbxassetid://6895079853",
            Volume = 0.5,
            Parent = LocalPlayer.PlayerGui
        }):Play();
    end;
end);
UserInputService.InputChanged:Connect(function(p29) -- Line: 143
    -- upvalues: u3 (ref), u2 (ref), Slider (copy), LocalPlayer (copy), u4 (ref), u5 (copy), Color3_new_ret (ref), Preview (copy), script_Parent (copy), u6 (copy), UserInputService (copy), Wheel (copy), u1 (ref), Cursor (copy), u25 (copy)
    if p29.UserInputType ~= Enum.UserInputType.MouseMovement and (p29.UserInputType ~= Enum.UserInputType.Touch and p29.UserInputType ~= Enum.UserInputType.MouseButton1) then
        return;
    end;

    if tick() - u3 < 0.06 then
        return;
    end;

    u3 = tick();

    if not u2 and p29.UserInputType ~= Enum.UserInputType.MouseButton1 then
        local v30 = UserInputService:GetMouseLocation() - Vector2.new(0, game:GetService("GuiService"):GetGuiInset().Y);
        local Vector2_new_ret = Vector2.new(Wheel.AbsolutePosition.X + Wheel.AbsoluteSize.X / 2, Wheel.AbsolutePosition.Y + Wheel.AbsoluteSize.Y / 2);
        local Magnitude = (v30 - Vector2_new_ret).Magnitude;
        local unit = (v30 - Vector2_new_ret).unit;

        if u1 or p29.UserInputType == Enum.UserInputType.MouseButton1 then
            local v31 = v30.X - Wheel.AbsolutePosition.X;
            local v32 = v30.Y - Wheel.AbsolutePosition.Y;
            local v33 = Wheel.AbsoluteSize.X / 2;
            shared.sfx({
                SoundId = "rbxassetid://7198717057",
                Volume = 0.5,
                Parent = LocalPlayer.PlayerGui
            }):Play();
            local v34;

            if Magnitude <= Wheel.AbsoluteSize.X * 0.5 then
                v34 = UDim2.new(0, v31, 0, v32);
            else
                v34 = UDim2.new(0, v33 + unit.X * v33, 0, v33 + unit.Y * v33);
            end;

            Cursor:TweenPosition(v34, nil, nil, 0.1, true);
            u5.Cursor = { v34.X.Offset, v34.Y.Offset };
            local AbsolutePosition = Cursor.Parent.AbsolutePosition;
            local AbsoluteSize = Cursor.Parent.AbsoluteSize;
            Color3_new_ret = u25(Vector2_new_ret, Vector2.new(AbsolutePosition.X + v34.X.Scale * AbsoluteSize.X + v34.X.Offset, AbsolutePosition.Y + v34.Y.Scale * AbsoluteSize.Y + v34.Y.Offset));
            local v35 = Color3_new_ret;
            local Color3_new_ret2 = Color3.new(v35.R * u4, v35.G * u4, v35.B * u4);
            Preview.BackgroundColor3 = Color3_new_ret2;
            local Attribute = script_Parent.Parent:GetAttribute("Emote");

            if Attribute then
                u6[Attribute] = Color3_new_ret2;
            end;
        end;

        return;
    end;

    local v36 = (p29.Position.Y - Slider.AbsolutePosition.Y) / Slider.AbsoluteSize.Y;
    local math_clamp_ret = math.clamp(v36, 0, 1);

    if math_clamp_ret == v36 then
        shared.sfx({
            SoundId = "rbxassetid://7198717057",
            Volume = 0.5,
            Parent = LocalPlayer.PlayerGui
        }):Play();
    end;

    Slider.TextButton:TweenPosition(UDim2.new(0, 0, math_clamp_ret, 0), nil, nil, 0.1, true);
    u4 = 1 - math_clamp_ret;
    u5.Slider = math_clamp_ret;
    local v37 = Color3_new_ret;
    local Color3_new_ret2 = Color3.new(v37.R * u4, v37.G * u4, v37.B * u4);
    Preview.BackgroundColor3 = Color3_new_ret2;
    local Attribute = script_Parent.Parent:GetAttribute("Emote");

    if Attribute then
        u6[Attribute] = Color3_new_ret2;
    end;
end);