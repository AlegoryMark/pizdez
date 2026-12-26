-- ModuleScript: AfterImages
-- Path: ReplicatedStorage/Resources/AfterImages

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local StarterGui = game:GetService("StarterGui");

local function Tween(...) -- Line: 11
    -- upvalues: TweenService (copy)
    local v1 = TweenService:Create(...);
    v1:Play();
    v1:Destroy();
end;

local function Debris(p2: userdata, p3: number?) -- Line: 17
    return task.delay(p3 or 0, p2.Destroy, p2);
end;

local ScreenGuiTemplate = script:WaitForChild("ScreenGuiTemplate");
local u4 = {};
u4.__index = u4;

function u4.new(p5: userdata, p6: userdata, p7: table) -- Line: 45
    -- upvalues: ScreenGuiTemplate (copy), HttpService (copy), StarterGui (copy), u4 (copy)
    p5.Archivable = true;
    local Player = p7.Player;
    local v8 = ScreenGuiTemplate:Clone();
    v8.Name = `AfterImages-{HttpService:GenerateGUID()}`;
    v8.Enabled = true;
    v8.Parent = Player and Player.PlayerGui or StarterGui;
    local v9 = setmetatable({
        Model = p5,
        ScreenGui = v8,
        ViewportFrame = v8.ViewportFrame
    }, u4);
    v9:Toggle(false);
    v9:SetCamera(p6);
    v9:SetOptions(p7);

    return v9;
end;

function u4.SetOptions(p10: table, p11: table) -- Line: 71
    p10.Options = p11;
end;

function u4.GetOptions(p12) -- Line: 75
    return p12.Options;
end;

function u4.SetCamera(p13: table, p14: userdata?) -- Line: 79
    p13.Camera = p14;
    p13.ViewportFrame.CurrentCamera = p14;
end;

function u4.Toggle(u15: table, p16: boolean) -- Line: 84
    -- upvalues: RunService (copy)
    if p16 == u15.Enabled then
        return;
    end;

    u15.Enabled = p16;

    if not p16 then
        if u15.Connection then
            u15.Connection:Disconnect();
            u15.Connection = nil;
        end;

        return;
    end;

    local u17 = 0;
    u15.Connection = RunService.Heartbeat:Connect(function(p18) -- Line: 91
        -- upvalues: u17 (ref), u15 (copy)
        u17 = u17 + p18;

        if u17 < u15:GetOptions().TimeBetween then
            return;
        end;

        u17 = 0;
        u15:Create();
    end);
end;

function u4.Create(p19) -- Line: 104
    -- upvalues: Tween (copy)
    local Options = p19:GetOptions();
    local v20 = p19.ViewportFrame:Clone();
    v20.CurrentCamera = p19.ViewportFrame.CurrentCamera;
    v20.ImageTransparency = Options.StartTransparency;
    v20.ImageColor3 = Options.StartColor;
    v20.Parent = p19.ScreenGui;
    local v21 = p19.Model:Clone();

    for _, child in v21:GetChildren() do
        if not (child:IsA("BasePart") or (child:IsA("Accessory") or (child:IsA("Pants") or (child:IsA("Shirt") or child:IsA("Humanoid"))))) then
            child:Destroy();
        end;
    end;

    v21.Parent = v20;
    Tween(v20, TweenInfo.new(Options.LifeTime / 2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        ImageColor3 = Options.EndColor
    });
    Tween(v20, TweenInfo.new(Options.LifeTime, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
        ImageTransparency = 1
    });
    task.delay(Options.LifeTime or 0, v20.Destroy, v20);
end;

function u4.Destroy(p22) -- Line: 129
    local _ = p22.ScreenGui;
    local ScreenGui = p22.ScreenGui;
    local v23 = p22:GetOptions().LifeTime + 1.5;
    task.delay(v23 or 0, ScreenGui.Destroy, ScreenGui);
    p22:Toggle(false);
    table.clear(p22);
end;

return u4;