-- ModuleScript: InkSplat
-- Path: ReplicatedStorage/RaceGame/KartShared/InkSplat

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ContentProvider = game:GetService("ContentProvider");
local SoundService = game:GetService("SoundService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local v1 = {};

local function soundTemplate() -- Line: 15
    -- upvalues: RaceGame (copy)
    local InkAssets = RaceGame:FindFirstChild("InkAssets");

    if InkAssets then
        InkAssets = InkAssets:FindFirstChild("Sounds");
    end;

    if InkAssets then
        InkAssets = InkAssets:FindFirstChild("ScreenSplat");
    end;

    return InkAssets;
end;

local function playSound() -- Line: 21
    -- upvalues: RaceGame (copy), SoundService (copy)
    local InkAssets = RaceGame:FindFirstChild("InkAssets");

    if InkAssets then
        InkAssets = InkAssets:FindFirstChild("Sounds");
    end;

    if InkAssets then
        InkAssets = InkAssets:FindFirstChild("ScreenSplat");
    end;

    if not InkAssets then
        return;
    end;

    local u2 = InkAssets:Clone();
    u2.Parent = SoundService;
    u2:Play();
    u2.Ended:Once(function() -- Line: 29
        -- upvalues: u2 (copy)
        u2:Destroy();
    end);
    task.delay((u2.TimeLength <= 0 and 5 or u2.TimeLength) / math.max(u2.PlaybackSpeed, 0.1) + 1, function() -- Line: 33
        -- upvalues: u2 (copy)
        u2:Destroy();
    end);
end;

local u3 = nil;
local u4 = {};

local function getGui() -- Line: 41
    -- upvalues: u3 (ref), Players (copy)
    if u3 and u3.Parent then
        return u3;
    end;

    u3 = Instance.new("ScreenGui");
    u3.Name = "InkSplat";
    u3.ScreenInsets = Enum.ScreenInsets.None;
    u3.ClipToDeviceSafeArea = false;
    u3.ResetOnSpawn = false;
    u3.DisplayOrder = 60;
    u3.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");

    return u3;
end;

local function jolt(u5, u6, u7) -- Line: 55
    -- upvalues: KartConfig (copy), RunService (copy)
    local InkSplatJolt = KartConfig.InkSplatJolt;

    if not InkSplatJolt or InkSplatJolt.Time <= 0 then
        return;
    end;

    local u8 = math.random() * 100 + 0.5;
    local os_clock_ret = os.clock();
    local u9 = nil;
    u9 = RunService.RenderStepped:Connect(function() -- Line: 63
        -- upvalues: os_clock_ret (copy), InkSplatJolt (copy), u5 (copy), u9 (ref), u6 (copy), u7 (copy), u8 (copy)
        local v10 = os.clock() - os_clock_ret;

        if InkSplatJolt.Time <= v10 or not u5.Parent then
            u9:Disconnect();

            if u5.Parent then
                u5.Position = UDim2.fromScale(u6, u7);
                u5.Rotation = 0;
            end;

            return;
        end;

        local v11 = (1 - v10 / InkSplatJolt.Time) ^ 2;
        local v12 = v10 * InkSplatJolt.Speed;
        local v13 = math.noise(v12, u8, 0.3) * 2 * InkSplatJolt.Amount * v11;
        local v14 = math.noise(u8, v12, 1.7) * 2 * InkSplatJolt.Amount * v11;
        u5.Position = UDim2.fromScale(u6 + v13, u7 + v14);
        u5.Rotation = math.noise(v12, 2.3, u8) * 2 * InkSplatJolt.Turn * v11;
    end);
end;

function v1.splat() -- Line: 82
    -- upvalues: KartConfig (copy), u3 (ref), Players (copy), u4 (copy), playSound (copy), TweenService (copy), jolt (copy)
    local InkSplatSize = KartConfig.InkSplatSize;
    local u15 = 0.5 + KartConfig.InkSplatDrop;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Splat";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = KartConfig.InkSplatImage;
    ImageLabel.ImageColor3 = KartConfig.InkSplatColor or Color3.new(1, 1, 1);
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, u15);
    ImageLabel.Rotation = 0;
    ImageLabel.Size = UDim2.fromScale(InkSplatSize * 0.12, InkSplatSize * 0.12);
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
    UIAspectRatioConstraint.AspectRatio = 1;
    UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Width;
    UIAspectRatioConstraint.Parent = ImageLabel;
    local v16;

    if u3 and u3.Parent then
        v16 = u3;
    else
        u3 = Instance.new("ScreenGui");
        u3.Name = "InkSplat";
        u3.ScreenInsets = Enum.ScreenInsets.None;
        u3.ClipToDeviceSafeArea = false;
        u3.ResetOnSpawn = false;
        u3.DisplayOrder = 60;
        u3.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
        v16 = u3;
    end;

    ImageLabel.Parent = v16;
    u4[ImageLabel] = true;
    playSound();
    TweenService:Create(ImageLabel, TweenInfo.new(KartConfig.InkSplatGrowTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(InkSplatSize, InkSplatSize)
    }):Play();
    jolt(ImageLabel, 0.5, u15);
    task.delay(KartConfig.InkSplatGrowTime + KartConfig.InkSplatHoldTime, function() -- Line: 107
        -- upvalues: u4 (ref), ImageLabel (copy), KartConfig (ref), TweenService (ref), u15 (copy)
        if not u4[ImageLabel] then
            return;
        end;

        u4[ImageLabel] = nil;
        TweenService:Create(ImageLabel, TweenInfo.new(KartConfig.InkSplatFadeTime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            ImageTransparency = 1,
            Position = UDim2.fromScale(0.5, u15 + KartConfig.InkSplatSlide)
        }):Play();
    end);
    task.delay(KartConfig.InkSplatGrowTime + KartConfig.InkSplatHoldTime + KartConfig.InkSplatFadeTime + 0.1, function() -- Line: 118
        -- upvalues: ImageLabel (copy)
        ImageLabel:Destroy();
    end);
end;

function v1.wipe() -- Line: 123
    -- upvalues: KartConfig (copy), u4 (copy), TweenService (copy)
    local TweenInfo_new_ret = TweenInfo.new(KartConfig.CookieInkWipe, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    for i in u4 do
        TweenService:Create(i, TweenInfo_new_ret, {
            ImageTransparency = 1
        }):Play();
    end;

    table.clear(u4);
end;

task.spawn(function() -- Line: 131
    -- upvalues: KartConfig (copy), RaceGame (copy), ContentProvider (copy)
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Image = KartConfig.InkSplatImage;
    local v17 = { ImageLabel };
    local ScreenSplat = RaceGame:WaitForChild("InkAssets"):WaitForChild("Sounds"):WaitForChild("ScreenSplat", 10);

    if ScreenSplat then
        table.insert(v17, ScreenSplat);
    end;

    pcall(ContentProvider.PreloadAsync, ContentProvider, v17);
end);

return v1;