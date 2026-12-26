-- LocalScript: ControlsHUDClient
-- Path: ReplicatedStorage/RaceGame/Gui/ControlsHUD/ControlsHUDClient

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local TweenService = game:GetService("TweenService");
local KartShared = RaceGame:WaitForChild("KartShared");
local Controls = require(KartShared:WaitForChild("Controls"));
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local script_Parent = script.Parent;
local Rows = script_Parent:WaitForChild("Rows");
local ScreenScale = Rows:WaitForChild("ScreenScale");
local Row = Rows:WaitForChild("Row");
local Offset = Row.Size.Y.Offset;
local ImageTransparency = Row:WaitForChild("Icon"):WaitForChild("Shadow").ImageTransparency;
RaceHud.withRest(Rows);

local function rescale() -- Line: 30
    -- upvalues: script_Parent (copy), ScreenScale (copy), Controls (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local ViewportSize = workspace_CurrentCamera.ViewportSize;
        local v1 = ViewportSize.Y / script_Parent:GetAttribute("ReferenceHeight");
        local math_min_ret = math.min(v1, ViewportSize.X / 1200);
        ScreenScale.Scale = math.max(math_min_ret, 0.6) * script_Parent:GetAttribute("Scale") * (Controls.onPad() and 1.15 or 1);
    end;
end;

local u2 = nil;

local function watchCamera() -- Line: 39
    -- upvalues: u2 (ref), rescale (copy)
    if u2 then
        u2:Disconnect();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
    end;

    u2 = workspace_CurrentCamera;
    rescale();
end;

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera);
script_Parent:GetAttributeChangedSignal("ReferenceHeight"):Connect(rescale);
script_Parent:GetAttributeChangedSignal("Scale"):Connect(rescale);

if u2 then
    u2:Disconnect();
end;

local workspace_CurrentCamera = workspace.CurrentCamera;

if workspace_CurrentCamera then
    workspace_CurrentCamera = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
end;

u2 = workspace_CurrentCamera;
rescale();

local function tween(p3, p4, p5, p6, p7) -- Line: 52
    -- upvalues: TweenService (copy)
    TweenService:Create(p3, TweenInfo.new(p4, p6 or Enum.EasingStyle.Quad, p7 or Enum.EasingDirection.Out), p5):Play();
end;

local function fitShape(p8, p9) -- Line: 56
    p8.Position = UDim2.fromScale(p9.X, p9.Y);
    p8.Size = UDim2.fromScale(p9.W, p9.H);
    p8:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(p9.Round, 0);
end;

local function newRow(p10, p11) -- Line: 62
    -- upvalues: Row (copy), Controls (copy), Offset (copy), fitShape (copy)
    local v12 = Row:Clone();
    v12.Name = p10.Name;
    local Icon = v12.Icon;
    local v13 = Controls.Icons[p10[p11][1]];
    Icon.Size = UDim2.fromOffset(Offset * v13.Size.X / v13.Size.Y, Offset);

    for _, v in { Icon.Shadow, Icon.Picture } do
        v.Visible = v13.Image ~= nil;
        v.Image = v13.Image or "";
        v.ImageRectOffset = v13.Offset or Vector2.zero;
        v.ImageRectSize = v13.Size;
    end;

    local KeyShadow = Icon.KeyShadow;
    local v14 = v13.Key ~= nil;
    Icon.Key.Visible = v13.Key ~= nil;
    KeyShadow.Visible = v14;

    if v13.Key then
        Icon.Key.Letter.Text = v13.Key;
        fitShape(Icon.Key, v13.Shape);
        fitShape(Icon.KeyShadow, v13.Shape);
        local KeyShadow2 = Icon.KeyShadow;
        KeyShadow2.Position = KeyShadow2.Position + Icon.Shadow.Position;
    end;

    fitShape(Icon.Flash, v13.Shape);
    v12.Words.Text = p10.Name;
    v12.Words.Position = UDim2.new(1, -(Icon.Size.X.Offset + 8), 0.5, 0);

    return v12;
end;

local function fade(p15, p16, p17) -- Line: 87
    -- upvalues: ImageTransparency (copy), TweenService (copy)
    local Icon = p15.Icon;

    for i, v in {
        [p15.Words] = {
            TextTransparency = p16
        },
        [p15.Words.Outline] = {
            Transparency = p16
        },
        [Icon.Picture] = {
            ImageTransparency = p16
        },
        [Icon.Shadow] = {
            ImageTransparency = ImageTransparency + (1 - ImageTransparency) * p16
        },
        [Icon.Key] = {
            BackgroundTransparency = p16
        },
        [Icon.KeyShadow] = {
            BackgroundTransparency = ImageTransparency + (1 - ImageTransparency) * p16
        },
        [Icon.Key.Letter] = {
            TextTransparency = p16
        }
    } do
        if p17 then
            TweenService:Create(i, TweenInfo.new(p17, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v):Play();
        else
            local v18 = i;

            for i2, v2 in v do
                v18[i2] = v2;
            end;
        end;
    end;
end;

local function at(p19, p20) -- Line: 108
    return UDim2.new(1, p20 or 0, 1, -p19);
end;

local function slideIn(p21, p22) -- Line: 112
    -- upvalues: Rows (copy), fade (copy), TweenService (copy), tween (copy)
    p21.Position = UDim2.new(1, 28, 1, -p22);
    p21.Visible = true;
    p21.Parent = Rows;
    fade(p21, 0);
    p21.Words.TextTransparency = 1;
    p21.Words.Outline.Transparency = 1;
    TweenService:Create(p21.Words, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        TextTransparency = 0
    }):Play();
    TweenService:Create(p21.Words.Outline, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 0
    }):Play();
    local v23 = {
        Position = UDim2.new(1, 0, 1, -p22)
    };
    TweenService:Create(p21, TweenInfo.new(0.28, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v23):Play();
    local Flash = p21.Icon.Flash;
    Flash.BackgroundTransparency = 0;
    task.delay(0.06, tween, Flash, 0.4, {
        BackgroundTransparency = 1
    }, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
end;

local function slideAway(p24, p25) -- Line: 127
    -- upvalues: fade (copy), TweenService (copy)
    p24.Icon.Flash.Visible = false;
    fade(p24, 1, 0.18);
    local v26 = {
        Position = UDim2.new(1, 28, 1, -p25)
    };
    TweenService:Create(p24, TweenInfo.new(0.18, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out), v26):Play();
    task.delay(0.18, p24.Destroy, p24);
end;

local u27 = {};
local u28 = nil;

local function refresh() -- Line: 137
    -- upvalues: Controls (copy), u28 (ref), u27 (copy), rescale (copy), newRow (copy), slideIn (copy), TweenService (copy), Offset (copy), slideAway (copy)
    local v29 = Controls.scheme();

    if v29 ~= u28 then
        u28 = v29;

        for _, v in u27 do
            v.row:Destroy();
        end;

        table.clear(u27);
        rescale();
    end;

    local v30 = v29 == "Touch" and {} or Controls.available();
    local v31 = 176;

    for i = #Controls.List, 1, -1 do
        local v32 = Controls.List[i];
        local v33 = u27[v32.Name];
        local v34;

        if v30[v32.Name] then
            if v33 then
                if v33.up ~= v31 then
                    v33.up = v31;
                    local row = v33.row;
                    local v35 = {
                        Position = UDim2.new(1, 0, 1, -v31)
                    };
                    TweenService:Create(row, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v35):Play();
                end;
            else
                local v36 = {
                    row = newRow(v32, v29),
                    up = v31
                };
                u27[v32.Name] = v36;
                slideIn(v36.row, v31);
            end;

            v31 = v31 + (Offset + 2);
            v34 = i;
        elseif v33 then
            u27[v32.Name] = nil;
            slideAway(v33.row, v33.up);
            v34 = i;
        else
            v34 = i;
        end;
    end;
end;

pcall(ContentProvider.PreloadAsync, ContentProvider, Controls.Sheets);
Controls.Changed:Connect(refresh);
refresh();