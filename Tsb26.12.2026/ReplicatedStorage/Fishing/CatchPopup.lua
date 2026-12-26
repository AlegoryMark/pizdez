-- ModuleScript: CatchPopup
-- Path: ReplicatedStorage/Fishing/CatchPopup

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Config = require(script.Parent:WaitForChild("Config"));
local v1 = {};
local Font_new_ret = Font.new("rbxasset://fonts/families/Balthazar.json", Enum.FontWeight.Bold);
local Color3_new_ret = Color3.new(0, 0, 0);

local function backOut(p2) -- Line: 15
    local v3 = p2 - 1;

    return 1 + 3.382212 * v3 * v3 * v3 + 2.382212 * v3 * v3;
end;

local function easeOut(p4) -- Line: 21
    return 1 - (1 - p4) ^ 3;
end;

local function easeIn(p5) -- Line: 22
    return p5 * p5 * p5;
end;

local function label(p6, p7, p8, p9, p10) -- Line: 24
    -- upvalues: Font_new_ret (copy), Color3_new_ret (copy)
    local TextLabel = Instance.new("TextLabel");
    TextLabel.Name = p6;
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = p9;
    TextLabel.Size = p8;
    TextLabel.BackgroundTransparency = 1;
    TextLabel.Text = p7;
    TextLabel.TextScaled = true;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.TextColor3 = Color3.new(1, 1, 1);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_new_ret;
    UIStroke.LineJoinMode = Enum.LineJoinMode.Round;
    UIStroke.Parent = TextLabel;
    TextLabel.Parent = p10;

    return TextLabel, UIStroke;
end;

local u11 = nil;

function v1.show(p12, p13) -- Line: 45
    -- upvalues: Config (copy), Players (copy), u11 (ref), label (copy), RunService (copy)
    local CatchPopup = Config.CatchPopup;
    local v14 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not (CatchPopup and v14) then
        return;
    end;

    if u11 then
        u11:Destroy();
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "CatchPopup";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 20;
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, CatchPopup.Height or 0.32);
    Frame.Size = UDim2.fromScale(CatchPopup.Size or 0.22, CatchPopup.Size or 0.22);
    Frame.SizeConstraint = Enum.SizeConstraint.RelativeYY;
    Frame.BackgroundTransparency = 1;
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundTransparency = 1;
    Frame2.Parent = Frame;
    local UIScale = Instance.new("UIScale");
    UIScale.Parent = Frame2;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = CatchPopup.Image;
    ImageLabel.Parent = Frame2;
    local u15 = Config.Minigame and Config.Minigame.FishColors;

    if u15 then
        u15 = u15[p12 or "Normal"] or u15.Normal;
    end;

    local u16;

    if u15 and u15.Color then
        u16 = Instance.new("UIGradient");
        u16.Color = typeof(u15.Color) == "Color3" and ColorSequence.new(u15.Color) or u15.Color;
        u16.Rotation = u15.Angle or 90;
        u16.Parent = ImageLabel;
    else
        u16 = nil;
    end;

    local Frame3 = Instance.new("Frame");
    Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame3.Position = UDim2.fromScale(0.5, 0.5);
    Frame3.Size = UDim2.fromScale(1, 1);
    Frame3.BackgroundTransparency = 1;
    Frame3.ZIndex = 2;
    Frame3.Parent = Frame;
    local UIScale2 = Instance.new("UIScale");
    UIScale2.Parent = Frame3;
    local u17 = {};
    local u18 = {};

    local function text(...) -- Line: 99
        -- upvalues: label (ref), u17 (copy), u18 (copy)
        local v19, v20 = label(...);
        table.insert(u17, v19);
        table.insert(u18, v20);
    end;

    local Gingerbread = Config.Gingerbread;
    local v21 = Gingerbread and Gingerbread.Rewards and Config.reward(p12);
    local u22 = nil;
    local v23;

    if Config.Prizes == nil then
        v23 = false;
    else
        v23 = Config.Prizes[p12 or "Normal"] ~= nil;
    end;

    local v24;

    if p13 and (v23 or p13.Icon) then
        v24 = p13.Name or nil;
    else
        v24 = nil;
    end;

    local v25 = p13 and p13.Title or (CatchPopup.Title or "YOU CAUGHT");
    local v26;

    if v24 then
        v26 = v24;
    elseif typeof(v21) == "number" and (p13 or not v23) then
        v26 = "x" .. v21 or nil;
    else
        v26 = nil;
    end;

    if Gingerbread and (Gingerbread.Icon and v26) then
        text("Title", v25, UDim2.fromScale(1.3, 0.15), UDim2.fromScale(0.5, 0.13), Frame3);
        u22 = Instance.new("ImageLabel");
        u22.Name = "Icon";
        u22.AnchorPoint = Vector2.new(0.5, 0.5);
        u22.Position = UDim2.fromScale(0.5, 0.5);
        u22.Size = UDim2.fromScale(0.56, 0.56);
        u22.BackgroundTransparency = 1;
        u22.Image = v24 and (p13.Icon or CatchPopup.Present) or Gingerbread.Icon;

        if Gingerbread.IconRect and not v24 then
            u22.ImageRectOffset = Gingerbread.IconRect.Min;
            u22.ImageRectSize = Gingerbread.IconRect.Max - Gingerbread.IconRect.Min;
        end;

        u22.Parent = Frame3;
        text("Count", v26, UDim2.fromScale(v24 and 2.2 or 1.3, 0.19), UDim2.fromScale(0.5, 0.89), Frame3);
    else
        text("Mark", "?", UDim2.fromScale(0.42, 0.42), UDim2.fromScale(0.5, 0.53), Frame3);
        text("Title", CatchPopup.Title or "YOU CAUGHT", UDim2.fromScale(1.1, 0.11), UDim2.fromScale(0.5, 0.25), Frame3);
    end;

    ScreenGui.Parent = v14;
    u11 = ScreenGui;

    for _, v in ipairs(u18) do
        v.Thickness = math.max(1, Frame.AbsoluteSize.Y * (CatchPopup.Outline or 0.012));
    end;

    local u27 = 0;
    local u28 = nil;
    local u29 = 0.4 + (CatchPopup.Hold or 1.5);

    local function draw() -- Line: 138
        -- upvalues: ImageLabel (copy), u27 (ref), CatchPopup (copy), u16 (ref), u15 (copy), u29 (copy), UIScale (copy), UIScale2 (copy), u17 (copy), u18 (copy), u22 (ref)
        ImageLabel.Rotation = u27 * (CatchPopup.Spin or 40);

        if u16 then
            u16.Rotation = ((u15.Angle or 90) + u27 * (u15.Spin or 0) - ImageLabel.Rotation) % 360;
        end;

        local math_min_ret = math.min(u27 / 0.4, 1);
        local v30 = math_min_ret - 1;
        local v31 = 1 + 3.382212 * v30 * v30 * v30 + 2.382212 * v30 * v30;
        local v32 = 1 - (1 - (1 - math_min_ret) ^ 3);
        local math_clamp_ret = math.clamp((u27 - u29) / 0.35, 0, 1);
        local v33 = math_clamp_ret * math_clamp_ret * math_clamp_ret;
        local math_clamp_ret2 = math.clamp((u27 - u29 - 0.25) / 0.35, 0, 1);
        local v34 = math_clamp_ret2 * math_clamp_ret2 * math_clamp_ret2;
        UIScale.Scale = v31 * (1 - 0.7 * v33);
        ImageLabel.ImageTransparency = math.max(v32, v33);
        UIScale2.Scale = v31 * (1 - 0.5 * v34);
        local math_max_ret = math.max(v32, v34);

        for i, v in ipairs(u17) do
            v.TextTransparency = math_max_ret;
            u18[i].Transparency = math_max_ret;
        end;

        if u22 then
            u22.ImageTransparency = math_max_ret;
        end;
    end;

    draw();
    u28 = RunService.RenderStepped:Connect(function(p35) -- Line: 158
        -- upvalues: u27 (ref), ScreenGui (copy), u28 (ref), draw (copy), u29 (copy), u11 (ref)
        u27 = u27 + p35;

        if not ScreenGui.Parent then
            u28:Disconnect();

            return;
        end;

        draw();

        if u27 >= u29 + 0.25 + 0.35 then
            u28:Disconnect();
            ScreenGui:Destroy();

            if u11 == ScreenGui then
                u11 = nil;
            end;
        end;
    end);
end;

return v1;