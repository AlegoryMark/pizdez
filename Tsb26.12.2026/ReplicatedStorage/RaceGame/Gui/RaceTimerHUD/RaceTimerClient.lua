-- LocalScript: RaceTimerClient
-- Path: ReplicatedStorage/RaceGame/Gui/RaceTimerHUD/RaceTimerClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local KartConfig = require(RaceGame:WaitForChild("KartShared"):WaitForChild("KartConfig"));
local RaceHud = require(RaceGame.KartShared:WaitForChild("RaceHud"));
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local Timer = script_Parent:WaitForChild("Timer");
local ScreenScale = Timer:WaitForChild("ScreenScale");
local Minutes = Timer:WaitForChild("Minutes");
local Tens = Timer:WaitForChild("Tens");
local Ones = Timer:WaitForChild("Ones");
Timer:WaitForChild("Colon");
local Tracker = LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("PositionTracker"):WaitForChild("Tracker");
local u1 = false;

local function rescale() -- Line: 22
    -- upvalues: script_Parent (copy), ScreenScale (copy), Timer (copy), Tracker (copy), u1 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local v2 = workspace_CurrentCamera.ViewportSize.Y / (tonumber(script_Parent:GetAttribute("ReferenceHeight")) or 1080);
    local math_min_ret = math.min(v2, workspace_CurrentCamera.ViewportSize.X / 1200);
    ScreenScale.Scale = math_min_ret * (tonumber(script_Parent:GetAttribute("Scale")) or 1);

    for _, child in Timer:GetChildren() do
        local v3 = child:FindFirstChildOfClass("UIStroke");

        if v3 then
            v3.Thickness = 2.3;
        end;
    end;

    local v4 = Tracker.Size.Y.Offset * Tracker:WaitForChild("ScreenScale").Scale + math_min_ret * 8;
    Timer.Position = UDim2.new(0.5, 0, 0, (math.round(Tracker.Position.Y.Offset + (u1 and 0 or v4))));
end;

local function place() -- Line: 39
    -- upvalues: RaceHud (copy), u1 (ref), rescale (copy)
    local v5 = RaceHud.watching or u1 and not RaceHud.shown;

    if v5 ~= u1 then
        u1 = v5;
        rescale();
    end;
end;

local u6 = nil;

local function step() -- Line: 48
    -- upvalues: RaceHud (copy), KartConfig (copy), u6 (ref), Minutes (copy), Tens (copy), Ones (copy)
    local Attribute = workspace:GetAttribute("RaceState");
    local Attribute2 = workspace:GetAttribute("RaceEndsAt");

    if not ((RaceHud.shown or RaceHud.watching) and (typeof(Attribute2) == "number" and (Attribute == "Countdown" or Attribute == "Racing"))) then
        return;
    end;

    local v7 = Attribute2 - workspace:GetServerTimeNow();
    local math_clamp_ret = math.clamp(v7, 0, KartConfig.RaceTimeLimit);
    local math_ceil_ret = math.ceil(math_clamp_ret);

    if math_ceil_ret ~= u6 then
        u6 = math_ceil_ret;
        Minutes.Text = tostring(math_ceil_ret // 60);
        Tens.Text = tostring(math_ceil_ret % 60 // 10);
        Ones.Text = tostring(math_ceil_ret % 10);
    end;
end;

local u8 = nil;

local function watchCamera() -- Line: 64
    -- upvalues: u8 (ref), rescale (copy)
    if u8 then
        u8:Disconnect();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- Line: 69
            -- upvalues: rescale (ref)
            task.defer(rescale);
        end);
    end;

    u8 = workspace_CurrentCamera;
    rescale();
end;

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera);
Tracker:WaitForChild("ScreenScale"):GetPropertyChangedSignal("Scale"):Connect(rescale);
script_Parent:GetAttributeChangedSignal("Scale"):Connect(rescale);
script_Parent:GetAttributeChangedSignal("ReferenceHeight"):Connect(rescale);
watchCamera();
RaceHud.Changed:Connect(place);
local v9 = RaceHud.watching or u1 and not RaceHud.shown;

if v9 ~= u1 then
    u1 = v9;
    rescale();
end;

RaceHud.follow(Timer, true);
RunService.Heartbeat:Connect(step);