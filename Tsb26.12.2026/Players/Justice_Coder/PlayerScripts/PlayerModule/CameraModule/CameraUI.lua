-- ModuleScript: CameraUI
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/CameraModule/CameraUI

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait();
    LocalPlayer = Players.LocalPlayer;
end;

local u4 = (function(p1: userdata, p2: string) -- Line: 11, Name: waitForChildOfClass
    local v3 = p1:FindFirstChildOfClass(p2);

    while not v3 or v3.ClassName ~= p2 do
        v3 = p1.ChildAdded:Wait();
    end;

    return v3;
end)(LocalPlayer, "PlayerGui");
local UDim2_new_ret = UDim2.new(0, 326, 0, 58);
local UDim2_new_ret2 = UDim2.new(0, 80, 0, 58);
local Color3_fromRGB_ret = Color3.fromRGB(32, 32, 32);
local Color3_fromRGB_ret2 = Color3.fromRGB(200, 200, 200);

local function create(u5: string) -- Line: 29
    return function(p6) -- Line: 30
        -- upvalues: u5 (copy)
        local Instance_new_ret = Instance.new(u5);
        local Parent = p6.Parent;
        p6.Parent = nil;

        for i, v in pairs(p6) do
            if type(i) == "string" then
                Instance_new_ret[i] = v;
            else
                v.Parent = Instance_new_ret;
            end;
        end;

        Instance_new_ret.Parent = Parent;

        return Instance_new_ret;
    end;
end;

local u7 = false;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = nil;

local function initializeUI() -- Line: 55
    -- upvalues: u7 (ref), u8 (ref), UDim2_new_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u4 (copy), u9 (ref), u10 (ref), u11 (ref), u12 (ref)
    assert(not u7, "initializeUI called when already initialized");
    local u13 = "ScreenGui";

    local function v15(p14) -- Line: 30
        -- upvalues: u13 (copy)
        local Instance_new_ret = Instance.new(u13);
        local Parent = p14.Parent;
        p14.Parent = nil;

        for i, v in pairs(p14) do
            if type(i) == "string" then
                Instance_new_ret[i] = v;
            else
                v.Parent = Instance_new_ret;
            end;
        end;

        Instance_new_ret.Parent = Parent;

        return Instance_new_ret;
    end;

    local v16 = {
        Name = "RbxCameraUI",
        AutoLocalize = false,
        Enabled = true,
        DisplayOrder = -1,
        IgnoreGuiInset = false,
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    };
    local u17 = "ImageLabel";

    local function v19(p18) -- Line: 30
        -- upvalues: u17 (copy)
        local Instance_new_ret = Instance.new(u17);
        local Parent = p18.Parent;
        p18.Parent = nil;

        for i, v in pairs(p18) do
            if type(i) == "string" then
                Instance_new_ret[i] = v;
            else
                v.Parent = Instance_new_ret;
            end;
        end;

        Instance_new_ret.Parent = Parent;

        return Instance_new_ret;
    end;

    local v20 = {
        Name = "Toast",
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0.5, 0, 0, 8),
        Size = UDim2_new_ret2,
        Image = "rbxasset://textures/ui/Camera/CameraToast9Slice.png",
        ImageColor3 = Color3_fromRGB_ret,
        ImageRectSize = Vector2.new(6, 6),
        ImageTransparency = 1,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(3, 3, 3, 3),
        ClipsDescendants = true
    };
    local u21 = "Frame";

    local function v23(p22) -- Line: 30
        -- upvalues: u21 (copy)
        local Instance_new_ret = Instance.new(u21);
        local Parent = p22.Parent;
        p22.Parent = nil;

        for i, v in pairs(p22) do
            if type(i) == "string" then
                Instance_new_ret[i] = v;
            else
                v.Parent = Instance_new_ret;
            end;
        end;

        Instance_new_ret.Parent = Parent;

        return Instance_new_ret;
    end;

    local v24 = {
        Name = "IconBuffer",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(0, 80, 1, 0)
    };
    local u25 = "ImageLabel";
    v24[1] = (function(p26) -- Line: 30
    -- upvalues: u25 (copy)
    local Instance_new_ret = Instance.new(u25);
    local Parent = p26.Parent;
    p26.Parent = nil;

    for i, v in pairs(p26) do
        if type(i) == "string" then
            Instance_new_ret[i] = v;
        else
            v.Parent = Instance_new_ret;
        end;
    end;

    Instance_new_ret.Parent = Parent;

    return Instance_new_ret;
end)({
    Name = "Icon",
    BackgroundTransparency = 1,
    ZIndex = 2,
    Image = "rbxasset://textures/ui/Camera/CameraToastIcon.png",
    ImageTransparency = 1,
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 48, 0, 48),
    ImageColor3 = Color3_fromRGB_ret2
});
    local v27 = v23(v24);
    local u28 = "Frame";

    local function v30(p29) -- Line: 30
        -- upvalues: u28 (copy)
        local Instance_new_ret = Instance.new(u28);
        local Parent = p29.Parent;
        p29.Parent = nil;

        for i, v in pairs(p29) do
            if type(i) == "string" then
                Instance_new_ret[i] = v;
            else
                v.Parent = Instance_new_ret;
            end;
        end;

        Instance_new_ret.Parent = Parent;

        return Instance_new_ret;
    end;

    local v31 = {
        Name = "TextBuffer",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 80, 0, 0),
        Size = UDim2.new(1, -80, 1, 0),
        ClipsDescendants = true
    };
    local u32 = "TextLabel";
    local u33 = "TextLabel";
    v31[1], v31[2] = (function(p34) -- Line: 30
    -- upvalues: u32 (copy)
    local Instance_new_ret = Instance.new(u32);
    local Parent = p34.Parent;
    p34.Parent = nil;

    for i, v in pairs(p34) do
        if type(i) == "string" then
            Instance_new_ret[i] = v;
        else
            v.Parent = Instance_new_ret;
        end;
    end;

    Instance_new_ret.Parent = Parent;

    return Instance_new_ret;
end)({
    Name = "Upper",
    BackgroundTransparency = 1,
    Text = "Camera control enabled",
    TextTransparency = 1,
    TextSize = 19,
    AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 0, 0.5, 0),
    Size = UDim2.new(1, 0, 0, 19),
    Font = Enum.Font.GothamMedium,
    TextColor3 = Color3_fromRGB_ret2,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center
}), (function(p35) -- Line: 30
    -- upvalues: u33 (copy)
    local Instance_new_ret = Instance.new(u33);
    local Parent = p35.Parent;
    p35.Parent = nil;

    for i, v in pairs(p35) do
        if type(i) == "string" then
            Instance_new_ret[i] = v;
        else
            v.Parent = Instance_new_ret;
        end;
    end;

    Instance_new_ret.Parent = Parent;

    return Instance_new_ret;
end)({
    Name = "Lower",
    BackgroundTransparency = 1,
    Text = "Right mouse button to toggle",
    TextTransparency = 1,
    TextSize = 15,
    AnchorPoint = Vector2.new(0, 0),
    Position = UDim2.new(0, 0, 0.5, 3),
    Size = UDim2.new(1, 0, 0, 15),
    Font = Enum.Font.Gotham,
    TextColor3 = Color3_fromRGB_ret2,
    TextXAlignment = Enum.TextXAlignment.Left,
    TextYAlignment = Enum.TextYAlignment.Center
});
    v20[1], v20[2] = v27, v30(v31);
    v16[1] = v19(v20);
    v16.Parent = u4;
    u8 = v15(v16);
    u9 = u8.Toast;
    u10 = u9.IconBuffer.Icon;
    u11 = u9.TextBuffer.Upper;
    u12 = u9.TextBuffer.Lower;
    u7 = true;
end;

local u36 = {};

function u36.setCameraModeToastEnabled(p37: boolean) -- Line: 158
    -- upvalues: u7 (ref), initializeUI (copy), u9 (ref), u36 (copy)
    if not (p37 or u7) then
        return;
    end;

    if not u7 then
        initializeUI();
    end;

    u9.Visible = p37;

    if not p37 then
        u36.setCameraModeToastOpen(false);
    end;
end;

local TweenInfo_new_ret = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

function u36.setCameraModeToastOpen(p38: boolean) -- Line: 176
    -- upvalues: u7 (ref), TweenService (copy), u9 (ref), TweenInfo_new_ret (copy), UDim2_new_ret (copy), UDim2_new_ret2 (copy), u10 (ref), u11 (ref), u12 (ref)
    assert(u7);
    TweenService:Create(u9, TweenInfo_new_ret, {
        Size = p38 and UDim2_new_ret or UDim2_new_ret2,
        ImageTransparency = p38 and 0.4 or 1
    }):Play();
    TweenService:Create(u10, TweenInfo_new_ret, {
        ImageTransparency = p38 and 0 or 1
    }):Play();
    TweenService:Create(u11, TweenInfo_new_ret, {
        TextTransparency = p38 and 0 or 1
    }):Play();
    TweenService:Create(u12, TweenInfo_new_ret, {
        TextTransparency = p38 and 0 or 1
    }):Play();
end;

return u36;