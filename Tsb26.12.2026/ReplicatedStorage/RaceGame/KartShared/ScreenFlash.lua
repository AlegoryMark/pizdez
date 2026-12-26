-- ModuleScript: ScreenFlash
-- Path: ReplicatedStorage/RaceGame/KartShared/ScreenFlash

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local Color3_new_ret = Color3.new(1, 1, 1);
local v1 = {};
local u2 = nil;
local u3 = {};
local u4 = nil;
local u5 = nil;
local u6 = 0;
local u7 = nil;
local u8 = Color3_new_ret;

local function ease(p9) -- Line: 19
    local v10 = 3.141592653589793 * math.clamp(p9, 0, 1);

    return 0.5 - math.cos(v10) * 0.5;
end;

local function build() -- Line: 23
    -- upvalues: u2 (ref), u3 (ref), u8 (ref), Color3_new_ret (copy), Players (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ScreenFlash";
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
    ScreenGui.ClipToDeviceSafeArea = false;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 50;
    u2 = Instance.new("Frame");
    u2.Name = "Vignette";
    u2.Size = UDim2.fromScale(1, 1);
    u2.BackgroundTransparency = 1;
    u2.Visible = false;
    u2.Parent = ScreenGui;
    local v11 = {};

    for _, v in { 0, 0.1, 0.2, 0.35, 0.5, 0.65, 0.8, 1 } do
        table.insert(v11, NumberSequenceKeypoint.new(v, 1 - (1 - v) ^ 2));
    end;

    local NumberSequence_new_ret = NumberSequence.new(v11);
    local v12 = {
        { UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.45), 90 },
        { UDim2.fromScale(0, 0.55), UDim2.fromScale(1, 0.45), -90 },
        { UDim2.fromScale(0, 0), UDim2.fromScale(0.45, 1), 0 },
        { UDim2.fromScale(0.55, 0), UDim2.fromScale(0.45, 1), 180 }
    };
    u3 = {};
    u8 = Color3_new_ret;

    for _, v in v12 do
        local Frame = Instance.new("Frame");
        Frame.Position = v[1];
        Frame.Size = v[2];
        Frame.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Rotation = v[3];
        UIGradient.Transparency = NumberSequence_new_ret;
        UIGradient.Parent = Frame;
        Frame.Parent = u2;
        table.insert(u3, Frame);
    end;

    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
end;

local function setBrightness(p13) -- Line: 70
    -- upvalues: u3 (ref)
    for _, v in u3 do
        v.BackgroundTransparency = 1 - p13;
    end;
end;

local function setColor(p14) -- Line: 76
    -- upvalues: u8 (ref), u3 (ref)
    if p14 == u8 then
        return;
    end;

    u8 = p14;

    for _, v in u3 do
        v.BackgroundColor3 = p14;
    end;
end;

local function flashBrightness(p15) -- Line: 86
    -- upvalues: u5 (ref), u6 (ref)
    local v16 = u5;

    if not v16 then
        return 0;
    end;

    local v17 = p15 - v16.start;

    if v17 < v16.fadeIn then
        local from = v16.from;
        local v18 = v16.peak - v16.from;
        local v19 = 3.141592653589793 * math.clamp(v17 / v16.fadeIn, 0, 1);
        u6 = from + v18 * (0.5 - math.cos(v19) * 0.5);
    elseif v17 < v16.fadeIn + v16.hold then
        u6 = v16.peak;
    elseif v17 < v16.fadeIn + v16.hold + v16.fadeOut then
        local peak = v16.peak;
        local v20 = 3.141592653589793 * math.clamp((v17 - v16.fadeIn - v16.hold) / v16.fadeOut, 0, 1);
        u6 = peak * (1 - (0.5 - math.cos(v20) * 0.5));
    else
        u6 = 0;
        u5 = nil;
    end;

    return u6;
end;

local function pulseBrightness(p21) -- Line: 105
    -- upvalues: u7 (ref)
    local v22 = u7;

    if not v22 then
        return 0;
    end;

    local v23 = p21 - v22.start;
    local v24 = v22.low + (v22.high - v22.low) * (0.5 - math.cos(6.283185307179586 * v23 / v22.period) * 0.5);
    local v25 = 3.141592653589793 * math.clamp(v23 / v22.fadeIn, 0, 1);
    local v26 = 0.5 - math.cos(v25) * 0.5;

    if v22.stopAt then
        local v27 = (p21 - v22.stopAt) / v22.fadeOut;

        if v27 >= 1 then
            u7 = nil;

            return 0;
        end;

        local v28 = 3.141592653589793 * math.clamp(v27, 0, 1);
        v26 = v26 * (1 - (0.5 - math.cos(v28) * 0.5));
    end;

    return v24 * v26;
end;

local function colorOf(p29, p30) -- Line: 124
    if p29.rainbow then
        return Color3.fromHSV(p30 * p29.rainbow % 1, 0.7, 1);
    end;

    return p29.color;
end;

local function update() -- Line: 131
    -- upvalues: u5 (ref), u7 (ref), flashBrightness (copy), pulseBrightness (copy), Color3_new_ret (copy), u8 (ref), u3 (ref), u2 (ref), u4 (ref)
    local os_clock_ret = os.clock();
    local v31 = u5;
    local v32 = u7;
    local v33 = flashBrightness(os_clock_ret);
    local v34 = pulseBrightness(os_clock_ret);

    if v34 <= v33 and v33 > 0 then
        v32 = v31;
    end;

    local v35;

    if v32 then
        if v32.rainbow then
            v35 = Color3.fromHSV(os_clock_ret * v32.rainbow % 1, 0.7, 1);
        else
            v35 = v32.color;
        end;
    else
        v35 = Color3_new_ret;
    end;

    if v35 ~= u8 then
        u8 = v35;

        for _, v in u3 do
            v.BackgroundColor3 = v35;
        end;
    end;

    local math_max_ret = math.max(v33, v34);

    for _, v in u3 do
        v.BackgroundTransparency = 1 - math_max_ret;
    end;

    if not (u5 or u7) then
        for _, v in u3 do
            v.BackgroundTransparency = 1;
        end;

        u2.Visible = false;
        u4:Disconnect();
        u4 = nil;
    end;
end;

local function run() -- Line: 148
    -- upvalues: u2 (ref), build (copy), u4 (ref), RunService (copy), update (copy)
    if not (u2 and u2:IsDescendantOf(game)) then
        build();
    end;

    u2.Visible = true;

    if not u4 then
        u4 = RunService.RenderStepped:Connect(update);
    end;
end;

function v1.flash(p36) -- Line: 158
    -- upvalues: u5 (ref), u6 (ref), Color3_new_ret (copy), u2 (ref), build (copy), u4 (ref), RunService (copy), update (copy)
    u5 = {
        start = os.clock(),
        from = u6,
        peak = math.clamp(p36.Strength or 0.85, 0, 1),
        color = p36.Color or Color3_new_ret,
        rainbow = p36.Rainbow and (p36.RainbowSpeed or 1.2) or nil,
        fadeIn = math.max(p36.FadeIn or 0.18, 0.001),
        hold = p36.Hold or 0.08,
        fadeOut = math.max(p36.FadeOut or 0.6, 0.001)
    };

    if not (u2 and u2:IsDescendantOf(game)) then
        build();
    end;

    u2.Visible = true;

    if not u4 then
        u4 = RunService.RenderStepped:Connect(update);
    end;
end;

function v1.startPulse(p37) -- Line: 172
    -- upvalues: u7 (ref), Color3_new_ret (copy), u2 (ref), build (copy), u4 (ref), RunService (copy), update (copy)
    u7 = {
        start = os.clock(),
        low = math.clamp(p37.Low or 0.08, 0, 1),
        high = math.clamp(p37.High or 0.28, 0, 1),
        period = math.max(p37.Period or 0.9, 0.05),
        fadeIn = math.max(p37.FadeIn or 0.5, 0.001),
        fadeOut = math.max(p37.FadeOut or 0.5, 0.001),
        color = p37.Color or Color3_new_ret,
        rainbow = p37.Rainbow and (p37.RainbowSpeed or 1.2) or nil
    };

    if not (u2 and u2:IsDescendantOf(game)) then
        build();
    end;

    u2.Visible = true;

    if not u4 then
        u4 = RunService.RenderStepped:Connect(update);
    end;

    return u7;
end;

function v1.stopPulse(p38, p39) -- Line: 187
    -- upvalues: u7 (ref)
    if p39 and p39 ~= u7 then
        return;
    end;

    if u7 and not u7.stopAt then
        u7.stopAt = os.clock();

        if p38 then
            u7.fadeOut = math.max(p38, 0.001);
        end;
    end;
end;

return v1;