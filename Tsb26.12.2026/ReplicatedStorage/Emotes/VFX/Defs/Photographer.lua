-- ModuleScript: Photographer
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Photographer

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local UserInputService = game:GetService("UserInputService");
    local GuiService = game:GetService("GuiService");
    local SoundService = game:GetService("SoundService");
    local u2 = {
        ButtonSize = 1.25,
        ButtonSide = 2.3,
        ButtonHeight = 0.7,
        ButtonTransparency = 0.6,
        ButtonHoverTransparency = 0.45,
        ButtonTween = 0.35,
        PictureIcon = 126741059860578,
        ZoomIcon = 122374952227802,
        IconSize = 0.5,
        IconTransparency = 0,
        ZoomInFov = 35,
        ZoomInTime = 0.45,
        BlackHold = 0.1,
        ViewFov = 60,
        ViewSettle = 12,
        ViewFadeTime = 0.5,
        ViewOffset = Vector3.new(0, 1.5, -0.6),
        ZoomOutTime = 0.35,
        ZoomOutWiden = 18,
        ReturnSettle = 12,
        ReturnFadeTime = 0.45,
        EndFade = 0.15,
        StaticImage = 96200559128155,
        StaticTransparency = 0.95,
        StaticSpeed = 0.05,
        ViewDisplayOrder = 40,
        HudScale = 0.76,
        HudColor = Color3.fromRGB(235, 235, 235),
        HudTransparency = 0.15,
        HudLine = 2,
        HudCorner = 0.075,
        FocusSize = 0.12,
        FocusAspect = 1.45,
        FocusCorner = 0.22,
        HudFont = Enum.Font.RobotoMono,
        HudTextSize = 0.028,
        HudTextTransparency = 0.35,
        HudText = "YLDCMR / v.120 / TSB",
        HudZoomText = "1.0x",
        PictureSize = 0.12,
        ZoomOutSize = 0.08,
        ButtonGap = 0.025,
        ScreenMargin = 0.13,
        AimSpeed = 0.25,
        AimPitch = 70,
        AimDrag = 9,
        HandheldSway = 0.3,
        HandheldSpeed = 0.5,
        ShotGap = 0.35,
        SaveToCaptures = true,
        CaptureDelay = 0.04,
        CaptureWithUI = false,
        FlashTime = 0.45,
        ShotShake = 0.12,
        ShakeAngle = 1.5,
        FlashOffset = Vector3.new(-0.048, -0.4, 0.07),
        FlashSize = 1.4,
        FlashZOffset = 1,
        FlashCount = 1,
        FlashLifetime = 0.4,
        FlashLightBrightness = 5,
        FlashLightRange = 14,
        FlashLightIn = 0.04,
        FlashLightFade = 0.3,
        SoundVolume = 1,
        ZoomSound = 131064443414573,
        ZoomSkip = 0.19,
        ZoomFadeSound = 123060757729154,
        ZoomFadeSkip = 0.21,
        ZoomFadeUntil = 0.5,
        PictureSound = 120415204521264,
        PictureSkip = 0.07,
        PictureLayerSound = 74823652989124,
        PictureLayerSkip = 0.045,
        ZoomOutSound = 91579823229391,
        ZoomOutSkip = 0.34,
        ZoomOutFadeAt = 1.25,
        ZoomOutEnd = 1.6,
        PictureSoundRange = 80
    };
    local Quad = Enum.EasingStyle.Quad;
    local In = Enum.EasingDirection.In;
    local Out = Enum.EasingDirection.Out;

    local function tween(p3, p4, p5, p6, p7) -- Line: 89
        -- upvalues: TweenService (copy)
        local v8 = TweenService:Create(p3, TweenInfo.new(p4, p5, p6), p7);
        v8:Play();

        return v8;
    end;

    local function makeSound(p9, p10) -- Line: 95
        -- upvalues: u2 (copy), SoundService (copy)
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://" .. p10;
        Sound.Volume = u2.SoundVolume;
        Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound.Parent = p9;

        return Sound;
    end;

    local function playFrom(p11, p12) -- Line: 104
        -- upvalues: u2 (copy)
        p11.Volume = u2.SoundVolume;
        p11.TimePosition = p12;
        p11:Play();
    end;

    local function flashAt(p13, p14) -- Line: 110
        -- upvalues: script (copy), u2 (copy), SoundService (copy), Quad (copy), Out (copy), TweenService (copy)
        if p13 then
            p13 = p13:FindFirstChild("CameraProp");
        end;

        local v15 = nil;

        for _, v in p13 and p13:GetChildren() or {} do
            if v:IsA("BasePart") and v.Name == "Handle" then
                v15 = v;
            end;
        end;

        if not v15 then
            return;
        end;

        local u16 = script.RealAssets.Photographer.FlashVfx:Clone();
        u16.Position = u2.FlashOffset;
        local PointLight = Instance.new("PointLight");
        PointLight.Color = Color3.new(1, 1, 1);
        PointLight.Brightness = 0;
        PointLight.Range = u2.FlashLightRange;
        PointLight.Shadows = false;
        PointLight.Parent = u16;
        local v17 = u2.FlashLightIn + u2.FlashLightFade;

        for _, descendant in u16:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                if p14 then
                    descendant:Destroy();
                else
                    descendant.ZOffset = u2.FlashZOffset;
                    descendant.Size = NumberSequence.new(u2.FlashSize);
                    descendant.Lifetime = NumberRange.new(u2.FlashLifetime);
                    v17 = math.max(v17, u2.FlashLifetime);
                end;
            end;
        end;

        u16.Parent = v15;

        for _, descendant in u16:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant:Emit(u2.FlashCount);
            end;
        end;

        if not p14 then
            for _, v in {
                { u2.PictureSound, u2.PictureSkip },
                { u2.PictureLayerSound, u2.PictureLayerSkip }
            } do
                local v18 = v[1];
                local Sound = Instance.new("Sound");
                Sound.SoundId = "rbxassetid://" .. v18;
                Sound.Volume = u2.SoundVolume;
                Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
                Sound.Parent = u16;
                Sound.RollOffMaxDistance = u2.PictureSoundRange;
                local v19 = v[2];
                Sound.Volume = u2.SoundVolume;
                Sound.TimePosition = v19;
                Sound:Play();
                v17 = math.max(v17, 1.2);
            end;
        end;

        local v20 = {
            Brightness = u2.FlashLightBrightness
        };
        local v21 = TweenService:Create(PointLight, TweenInfo.new(u2.FlashLightIn, Quad, Out), v20);
        v21:Play();
        v21.Completed:Once(function() -- Line: 156
            -- upvalues: PointLight (copy), u2 (ref), Quad (ref), Out (ref), TweenService (ref)
            TweenService:Create(PointLight, TweenInfo.new(u2.FlashLightFade, Quad, Out), {
                Brightness = 0
            }):Play();
        end);
        task.delay(v17 + 0.1, function() -- Line: 159
            -- upvalues: u16 (copy)
            u16:Destroy();
        end);
    end;

    local function circle(p22, p23, p24, u25, u26) -- Line: 164
        -- upvalues: u2 (copy), Quad (copy), Out (copy), TweenService (copy)
        local TextButton = Instance.new("TextButton");
        TextButton.Name = p22;
        TextButton.BackgroundColor3 = Color3.new(0, 0, 0);
        TextButton.BackgroundTransparency = 1;
        TextButton.BorderSizePixel = 0;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0.5, 0);
        UICorner.Parent = TextButton;
        local UIScale = Instance.new("UIScale");
        UIScale.Parent = TextButton;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Icon";
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromScale(u2.IconSize, u2.IconSize);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://" .. p24;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.ScaleType = Enum.ScaleType.Fit;
        ImageLabel.Parent = TextButton;
        TextButton.MouseEnter:Connect(function() -- Line: 187
            -- upvalues: u25 (copy), TextButton (copy), Quad (ref), Out (ref), u2 (ref), TweenService (ref)
            if u25() then
                local v27 = {
                    BackgroundTransparency = u2.ButtonHoverTransparency
                };
                TweenService:Create(TextButton, TweenInfo.new(0.12, Quad, Out), v27):Play();
            end;
        end);
        TextButton.MouseLeave:Connect(function() -- Line: 192
            -- upvalues: u25 (copy), TextButton (copy), Quad (ref), Out (ref), u2 (ref), TweenService (ref)
            if u25() then
                local v28 = {
                    BackgroundTransparency = u2.ButtonTransparency
                };
                TweenService:Create(TextButton, TweenInfo.new(0.12, Quad, Out), v28):Play();
            end;
        end);
        TextButton.Activated:Connect(function() -- Line: 197
            -- upvalues: u25 (copy), UIScale (copy), Quad (ref), Out (ref), TweenService (ref), u26 (copy)
            if not u25() then
                return;
            end;

            UIScale.Scale = 0.85;
            TweenService:Create(UIScale, TweenInfo.new(0.18, Quad, Out), {
                Scale = 1
            }):Play();
            u26();
        end);
        TextButton.Parent = p23;

        return TextButton, UIScale;
    end;

    local function fade(p29, p30, p31, p32) -- Line: 209
        -- upvalues: Quad (copy), u2 (copy), TweenService (copy)
        local v33 = {
            ImageTransparency = p32 and u2.IconTransparency or 1
        };
        TweenService:Create(p29.Icon, TweenInfo.new(p30, Quad, p31), v33):Play();
        local v34 = {
            BackgroundTransparency = p32 and u2.ButtonTransparency or 1
        };
        local v35 = TweenService:Create(p29, TweenInfo.new(p30, Quad, p31), v34);
        v35:Play();

        return v35;
    end;

    local function clear(p36) -- Line: 214
        p36.BackgroundTransparency = 1;
        p36.Icon.ImageTransparency = 1;
    end;

    local function fullScreen(p37, p38, p39, p40) -- Line: 219
        local Instance_new_ret = Instance.new(p37);
        Instance_new_ret.Name = p38;
        Instance_new_ret.Size = UDim2.fromScale(1, 1);
        Instance_new_ret.BackgroundTransparency = 1;
        Instance_new_ret.BorderSizePixel = 0;
        Instance_new_ret.ZIndex = p40;
        Instance_new_ret.Parent = p39;

        return Instance_new_ret;
    end;

    local function hudLine(p41, p42, p43) -- Line: 230
        -- upvalues: u2 (copy)
        local Frame = Instance.new("Frame");
        Frame.BackgroundColor3 = u2.HudColor;
        Frame.BackgroundTransparency = u2.HudTransparency;
        Frame.BorderSizePixel = 0;
        Frame.SizeConstraint = p43 or Enum.SizeConstraint.RelativeXY;
        Frame.Size = p42;
        Frame.Parent = p41;

        return Frame;
    end;

    local function hudCorners(p44, p45) -- Line: 241
        -- upvalues: u2 (copy)
        local HudLine = u2.HudLine;

        for _, v in {
            Vector2.new(0, 0),
            Vector2.new(1, 0),
            Vector2.new(0, 1),
            Vector2.new(1, 1)
        } do
            local UDim2_new_ret = UDim2.new(p45, 0, 0, HudLine);
            local RelativeYY = Enum.SizeConstraint.RelativeYY;
            local Frame = Instance.new("Frame");
            Frame.BackgroundColor3 = u2.HudColor;
            Frame.BackgroundTransparency = u2.HudTransparency;
            Frame.BorderSizePixel = 0;
            Frame.SizeConstraint = RelativeYY or Enum.SizeConstraint.RelativeXY;
            Frame.Size = UDim2_new_ret;
            Frame.Parent = p44;
            local UDim2_new_ret2, v46 = UDim2.new(0, HudLine, p45, 0);
            local Frame2 = Instance.new("Frame");
            Frame2.BackgroundColor3 = u2.HudColor;
            Frame2.BackgroundTransparency = u2.HudTransparency;
            Frame2.BorderSizePixel = 0;
            Frame2.SizeConstraint = v46 or Enum.SizeConstraint.RelativeXY;
            Frame2.Size = UDim2_new_ret2;
            Frame2.Parent = p44;
            local v47 = v;

            for _, v2 in { Frame, Frame2 } do
                v2.AnchorPoint = v47;
                v2.Position = UDim2.fromScale(v47.X, v47.Y);
            end;
        end;
    end;

    local function hudText(p48, p49, p50) -- Line: 253
        -- upvalues: u2 (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.AnchorPoint = Vector2.new(p50, 0.5);
        TextLabel.Position = UDim2.fromScale(p50 == 0 and 0.025 or 0.975, 0.95);
        TextLabel.Size = UDim2.fromScale(0.5, u2.HudTextSize);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.Text = p49;
        TextLabel.TextScaled = true;
        TextLabel.Font = u2.HudFont;
        TextLabel.TextColor3 = u2.HudColor;
        TextLabel.TextTransparency = u2.HudTextTransparency;
        TextLabel.TextXAlignment = p50 == 0 and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right;
        TextLabel.Parent = p48;
    end;

    local function buildHud(p51) -- Line: 268
        -- upvalues: u2 (copy), hudCorners (copy), hudText (copy)
        local Frame = Instance.new("Frame");
        Frame.Name = "Hud";
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(0.5, 0.5);
        Frame.Size = UDim2.fromScale(u2.HudScale, u2.HudScale);
        Frame.BackgroundTransparency = 1;
        Frame.ZIndex = 2;
        Frame.Parent = p51;
        hudCorners(Frame, u2.HudCorner);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Focus";
        Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame2.Position = UDim2.fromScale(0.5, 0.5);
        Frame2.SizeConstraint = Enum.SizeConstraint.RelativeYY;
        Frame2.Size = UDim2.fromScale(u2.FocusSize * u2.FocusAspect, u2.FocusSize);
        Frame2.BackgroundTransparency = 1;
        Frame2.Parent = Frame;
        hudCorners(Frame2, u2.FocusCorner);
        local UDim2_fromOffset_ret, v52 = UDim2.fromOffset(u2.HudLine, u2.HudLine);
        local Frame3 = Instance.new("Frame");
        Frame3.BackgroundColor3 = u2.HudColor;
        Frame3.BackgroundTransparency = u2.HudTransparency;
        Frame3.BorderSizePixel = 0;
        Frame3.SizeConstraint = v52 or Enum.SizeConstraint.RelativeXY;
        Frame3.Size = UDim2_fromOffset_ret;
        Frame3.Parent = Frame2;
        Frame3.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame3.Position = UDim2.fromScale(0.5, 0.5);
        hudText(Frame, u2.HudText, 0);
        hudText(Frame, u2.HudZoomText, 1);

        return Frame;
    end;

    local function ownView(u53, u54) -- Line: 295
        -- upvalues: Players (copy), u2 (copy), circle (copy), Quad (copy), Out (copy), TweenService (copy), fade (copy), In (copy), buildHud (copy), SoundService (copy), UserInputService (copy), RunService (copy), GuiService (copy), flashAt (copy)
        local LocalPlayer = Players.LocalPlayer;
        local HumanoidRootPart = u53:FindFirstChild("HumanoidRootPart");
        local u55 = u53:FindFirstChildOfClass("Humanoid");
        local Zoom = u54:WaitForChild("Zoom", 3);
        local Picture = u54:FindFirstChild("Picture");

        if not (HumanoidRootPart and (u55 and (Zoom and (Picture and u54:IsDescendantOf(game))))) then
            return;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
        local u56 = "Walk";
        local u57 = nil;
        local u58 = nil;
        local u59 = nil;
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "CameraButton";
        BillboardGui.Adornee = HumanoidRootPart;
        BillboardGui.Size = UDim2.fromScale(u2.ButtonSize, u2.ButtonSize);
        BillboardGui.LightInfluence = 0;
        BillboardGui.ResetOnSpawn = false;
        local u60, u61 = circle("Button", BillboardGui, u2.ZoomIcon, function() -- Line: 316
            -- upvalues: u56 (ref)
            return u56 == "Walk";
        end, function() -- Line: 318
            -- upvalues: u57 (ref)
            task.spawn(u57);
        end);
        u60.AnchorPoint = Vector2.new(0.5, 0.5);
        u60.Position = UDim2.fromScale(0.5, 0.5);
        u60.Size = UDim2.fromScale(1, 1);
        local Vector3_new_ret = Vector3.new(0, u2.ButtonHeight, 0);
        local Vector3_new_ret2 = Vector3.new(u2.ButtonSide, u2.ButtonHeight, 0);

        local function showWorld() -- Line: 326
            -- upvalues: BillboardGui (copy), Vector3_new_ret (copy), u61 (copy), u60 (copy), u2 (ref), Quad (ref), Out (ref), Vector3_new_ret2 (copy), TweenService (ref), fade (ref)
            BillboardGui.Active = true;
            BillboardGui.StudsOffset = Vector3_new_ret;
            u61.Scale = 0.3;
            local v62 = u60;
            v62.BackgroundTransparency = 1;
            v62.Icon.ImageTransparency = 1;
            local v63 = {
                StudsOffset = Vector3_new_ret2
            };
            TweenService:Create(BillboardGui, TweenInfo.new(u2.ButtonTween, Quad, Out), v63):Play();
            TweenService:Create(u61, TweenInfo.new(u2.ButtonTween, Quad, Out), {
                Scale = 1
            }):Play();
            fade(u60, u2.ButtonTween, Out, true);
        end;

        local function hideWorld() -- Line: 335
            -- upvalues: BillboardGui (copy), u2 (ref), Quad (ref), In (ref), Vector3_new_ret (copy), TweenService (ref), u61 (copy), fade (ref), u60 (copy)
            BillboardGui.Active = false;
            local v64 = {
                StudsOffset = Vector3_new_ret
            };
            TweenService:Create(BillboardGui, TweenInfo.new(u2.ButtonTween, Quad, In), v64):Play();
            TweenService:Create(u61, TweenInfo.new(u2.ButtonTween, Quad, In), {
                Scale = 0.3
            }):Play();

            return fade(u60, u2.ButtonTween, In, false);
        end;

        BillboardGui.Parent = PlayerGui;
        showWorld();
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "CameraView";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.DisplayOrder = u2.ViewDisplayOrder;
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        local Frame = Instance.new("Frame");
        Frame.Name = "View";
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BackgroundTransparency = 1;
        Frame.BorderSizePixel = 0;
        Frame.ZIndex = 1;
        Frame.Parent = ScreenGui;
        Frame.ClipsDescendants = true;
        Frame.Visible = false;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Sink";
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.BackgroundTransparency = 1;
        TextButton.BorderSizePixel = 0;
        TextButton.ZIndex = 0;
        TextButton.Parent = Frame;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.Selectable = false;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Static";
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.BorderSizePixel = 0;
        ImageLabel.ZIndex = 1;
        ImageLabel.Parent = Frame;
        ImageLabel.Image = "rbxassetid://" .. u2.StaticImage;
        ImageLabel.ImageTransparency = u2.StaticTransparency;
        ImageLabel.ScaleType = Enum.ScaleType.Tile;
        ImageLabel.TileSize = UDim2.fromScale(1, 0.5);
        ImageLabel.Size = UDim2.fromScale(1, 2);
        ImageLabel.Position = UDim2.fromScale(0, -1);
        buildHud(Frame);
        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Buttons";
        Frame2.AnchorPoint = Vector2.new(1, 0.5);
        Frame2.Position = UDim2.fromScale(1 - u2.ScreenMargin, 0.5);
        Frame2.SizeConstraint = Enum.SizeConstraint.RelativeYY;
        Frame2.Size = UDim2.fromScale(u2.PictureSize + u2.ButtonGap + u2.ZoomOutSize, u2.PictureSize);
        Frame2.BackgroundTransparency = 1;
        Frame2.ZIndex = 3;
        Frame2.Parent = Frame;

        local function viewLive() -- Line: 374
            -- upvalues: u56 (ref)
            return u56 == "View";
        end;

        local v65, v66 = circle("TakePicture", Frame2, u2.PictureIcon, viewLive, function() -- Line: 377
            -- upvalues: u59 (ref)
            u59();
        end);
        v65.AnchorPoint = Vector2.new(1, 0.5);
        v65.Position = UDim2.fromScale(1, 0.5);
        v65.SizeConstraint = Enum.SizeConstraint.RelativeYY;
        v65.Size = UDim2.fromScale(1, 1);
        local v67, v68 = circle("ZoomOut", Frame2, u2.ZoomIcon, viewLive, function() -- Line: 384
            -- upvalues: u58 (ref)
            task.spawn(u58);
        end);
        v67.AnchorPoint = Vector2.new(0, 0.5);
        v67.Position = UDim2.fromScale(0, 0.5);
        v67.SizeConstraint = Enum.SizeConstraint.RelativeYY;
        v67.Size = UDim2.fromScale(u2.ZoomOutSize / u2.PictureSize, u2.ZoomOutSize / u2.PictureSize);
        local u69 = {
            { v65, v66 },
            { v67, v68 }
        };
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Flash";
        Frame3.Size = UDim2.fromScale(1, 1);
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 4;
        Frame3.Parent = ScreenGui;
        Frame3.BackgroundColor3 = Color3.new(1, 1, 1);
        local Frame4 = Instance.new("Frame");
        Frame4.Name = "Black";
        Frame4.Size = UDim2.fromScale(1, 1);
        Frame4.BackgroundTransparency = 1;
        Frame4.BorderSizePixel = 0;
        Frame4.ZIndex = 5;
        Frame4.Parent = ScreenGui;
        Frame4.BackgroundColor3 = Color3.new(0, 0, 0);
        local ZoomSound = u2.ZoomSound;
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://" .. ZoomSound;
        Sound.Volume = u2.SoundVolume;
        Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound.Parent = ScreenGui;
        local ZoomFadeSound = u2.ZoomFadeSound;
        local Sound2 = Instance.new("Sound");
        Sound2.SoundId = "rbxassetid://" .. ZoomFadeSound;
        Sound2.Volume = u2.SoundVolume;
        Sound2.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound2.Parent = ScreenGui;
        local ZoomOutSound = u2.ZoomOutSound;
        local Sound3 = Instance.new("Sound");
        Sound3.SoundId = "rbxassetid://" .. ZoomOutSound;
        Sound3.Volume = u2.SoundVolume;
        Sound3.SoundGroup = SoundService:FindFirstChild("Sounds");
        Sound3.Parent = ScreenGui;
        local u70 = 0;
        local u71 = nil;

        local function playZoomOut() -- Line: 400
            -- upvalues: u70 (ref), u71 (ref), Sound3 (copy), u2 (ref), Quad (ref), Out (ref), TweenService (ref)
            u70 = u70 + 1;
            local u72 = u70;

            if u71 then
                u71:Cancel();
            end;

            local v73 = Sound3;
            local ZoomOutSkip = u2.ZoomOutSkip;
            v73.Volume = u2.SoundVolume;
            v73.TimePosition = ZoomOutSkip;
            v73:Play();
            task.delay(u2.ZoomOutFadeAt - u2.ZoomOutSkip, function() -- Line: 407
                -- upvalues: u70 (ref), u72 (copy), u71 (ref), Sound3 (ref), u2 (ref), Quad (ref), Out (ref), TweenService (ref)
                if u70 ~= u72 then
                    return;
                end;

                local v74 = TweenService:Create(Sound3, TweenInfo.new(u2.ZoomOutEnd - u2.ZoomOutFadeAt, Quad, Out), {
                    Volume = 0
                });
                v74:Play();
                u71 = v74;
            end);
            task.delay(u2.ZoomOutEnd - u2.ZoomOutSkip, function() -- Line: 413
                -- upvalues: u70 (ref), u72 (copy), Sound3 (ref)
                if u70 == u72 then
                    Sound3:Stop();
                end;
            end);
        end;

        local u75 = {};
        local u76 = 1;

        for i = 1, 3 do
            local v77 = {};
            local PictureSound = u2.PictureSound;
            local Sound4 = Instance.new("Sound");
            Sound4.SoundId = "rbxassetid://" .. PictureSound;
            Sound4.Volume = u2.SoundVolume;
            Sound4.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound4.Parent = ScreenGui;
            local PictureLayerSound = u2.PictureLayerSound;
            local Sound5 = Instance.new("Sound");
            Sound5.SoundId = "rbxassetid://" .. PictureLayerSound;
            Sound5.Volume = u2.SoundVolume;
            Sound5.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound5.Parent = ScreenGui;
            v77[1], v77[2] = Sound4, Sound5;
            table.insert(u75, v77);
            local _ = i;
        end;

        ScreenGui.Parent = PlayerGui;

        local function showViewButtons() -- Line: 425
            -- upvalues: u69 (copy), fade (ref), u2 (ref), Out (ref), Quad (ref), TweenService (ref)
            for _, v in u69 do
                local v78 = v[1];
                v78.BackgroundTransparency = 1;
                v78.Icon.ImageTransparency = 1;
                v[2].Scale = 0.6;
                fade(v[1], u2.ViewFadeTime, Out, true);
                TweenService:Create(v[2], TweenInfo.new(u2.ViewFadeTime, Quad, Out), {
                    Scale = 1
                }):Play();
            end;
        end;

        local function hideViewButtons() -- Line: 433
            -- upvalues: u69 (copy), fade (ref), u2 (ref), In (ref), Quad (ref), TweenService (ref)
            for _, v in u69 do
                fade(v[1], u2.ZoomOutTime, In, false);
                TweenService:Create(v[2], TweenInfo.new(u2.ZoomOutTime, Quad, In), {
                    Scale = 0.6
                }):Play();
            end;
        end;

        local u79 = nil;

        local function fov(p80, p81, p82) -- Line: 441
            -- upvalues: u79 (ref), workspace_CurrentCamera (copy), Quad (ref), TweenService (ref)
            if u79 then
                u79:Cancel();
            end;

            local v83 = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(p81, Quad, p82), {
                FieldOfView = p80
            });
            v83:Play();
            u79 = v83;
        end;

        local u84 = "CameraEmoteView" .. u54.Name;
        local u85 = false;
        local u86 = 0;
        local u87 = 0;
        local u88 = 0;
        local u89 = 0;
        local u90 = 0;
        local u91 = {};
        local u92 = nil;
        local u93 = false;
        local u94 = nil;
        local u95 = tonumber(LocalPlayer:GetAttribute("S_FOV")) or 70;
        local Custom = Enum.CameraType.Custom;

        local function hide(p96) -- Line: 457
            -- upvalues: u91 (ref)
            if p96:IsA("BasePart") or p96:IsA("Decal") then
                table.insert(u91, p96);
                p96.LocalTransparencyModifier = 1;
            end;
        end;

        local function stepView(p97) -- Line: 464
            -- upvalues: ImageLabel (copy), u2 (ref), u55 (copy), u91 (ref), u93 (ref), UserInputService (ref), u86 (ref), u89 (ref), u87 (ref), u90 (ref), HumanoidRootPart (copy), u88 (ref), workspace_CurrentCamera (copy)
            local os_clock_ret = os.clock();
            ImageLabel.Position = UDim2.fromScale(0, os_clock_ret * u2.StaticSpeed % 1 - 1);
            u55:Move(Vector3.new(0, 0, 0));

            for _, v in u91 do
                v.LocalTransparencyModifier = 1;
            end;

            if u93 then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition;
            end;

            local v98 = 1 - math.exp(-u2.AimDrag * p97);
            u86 = u86 + (u89 - u86) * v98;
            u87 = u87 + (u90 - u87) * v98;
            local Position = HumanoidRootPart.Position;
            local CFrame_Angles_ret = CFrame.Angles(0, u86, 0);

            if math.abs(u86 - u88) > 0.0001 then
                u88 = u86;
                HumanoidRootPart.CFrame = CFrame.new(Position) * CFrame_Angles_ret;
            end;

            local v99 = shared.shakes or { 0, 0, 0 };
            local HandheldSway = u2.HandheldSway;
            local HandheldSpeed = u2.HandheldSpeed;
            local CFrame_Angles = CFrame.Angles;
            local v100 = math.noise(os_clock_ret * HandheldSpeed, 1.7) * HandheldSway + (v99[1] or 0) * u2.ShakeAngle;
            local math_rad_ret = math.rad(v100);
            local v101 = math.noise(os_clock_ret * HandheldSpeed, 9.3) * HandheldSway + (v99[2] or 0) * u2.ShakeAngle;
            local v102 = CFrame_Angles(math_rad_ret, math.rad(v101), (math.rad((v99[3] or 0) * u2.ShakeAngle * 0.5)));
            local v103 = CFrame.new(Position) * CFrame_Angles_ret * CFrame.new(u2.ViewOffset) * CFrame.Angles(u87, 0, 0) * v102;
            workspace_CurrentCamera.CFrame = v103;
            workspace_CurrentCamera.Focus = v103;
        end;

        local function enterView() -- Line: 495
            -- upvalues: u85 (ref), HumanoidRootPart (copy), u86 (ref), u87 (ref), u88 (ref), u89 (ref), u90 (ref), u91 (ref), u53 (copy), u92 (ref), hide (copy), workspace_CurrentCamera (copy), Custom (ref), Frame (copy), RunService (ref), u84 (copy), stepView (copy)
            u85 = true;
            local _, v104 = HumanoidRootPart.CFrame:ToEulerAnglesYXZ();
            u86 = v104;
            u87 = 0;
            u88 = v104;
            u89 = v104;
            u90 = 0;
            u91 = {};

            for _, descendant in u53:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    table.insert(u91, descendant);
                    descendant.LocalTransparencyModifier = 1;
                end;
            end;

            u92 = u53.DescendantAdded:Connect(hide);

            if workspace_CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                Custom = workspace_CurrentCamera.CameraType;
            end;

            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
            Frame.Visible = true;
            RunService:BindToRenderStep(u84, Enum.RenderPriority.Camera.Value + 1, stepView);
            stepView(0);
        end;

        local function exitView() -- Line: 514
            -- upvalues: u85 (ref), RunService (ref), u84 (copy), u92 (ref), u91 (ref), u93 (ref), UserInputService (ref), u94 (ref), Frame (copy), workspace_CurrentCamera (copy), Custom (ref), u55 (copy)
            if not u85 then
                return;
            end;

            u85 = false;
            RunService:UnbindFromRenderStep(u84);

            if u92 then
                u92:Disconnect();
            end;

            for _, v in u91 do
                v.LocalTransparencyModifier = 0;
            end;

            u91 = {};

            if u93 then
                u93 = false;
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
            end;

            u94 = nil;
            Frame.Visible = false;
            workspace_CurrentCamera.CameraType = Custom;

            if u55.Parent then
                workspace_CurrentCamera.CameraSubject = u55;
            end;
        end;

        local function onButton(p105) -- Line: 539
            -- upvalues: GuiService (ref), u69 (copy)
            local v106 = Vector2.new(p105.X, p105.Y) + GuiService:GetGuiInset();

            for _, v in u69 do
                local AbsolutePosition = v[1].AbsolutePosition;
                local AbsoluteSize = v[1].AbsoluteSize;

                if v106.X >= AbsolutePosition.X and (v106.Y >= AbsolutePosition.Y and (v106.X <= AbsolutePosition.X + AbsoluteSize.X and v106.Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
                    return true;
                end;
            end;

            return false;
        end;

        local u107 = {};
        table.insert(u107, UserInputService.InputBegan:Connect(function(p108) -- Line: 550
            -- upvalues: u85 (ref), u93 (ref), u94 (ref), onButton (copy)
            if not u85 then
                return;
            end;

            if p108.UserInputType == Enum.UserInputType.MouseButton2 then
                u93 = true;

                return;
            end;

            if p108.UserInputType == Enum.UserInputType.Touch and not (u94 or onButton(p108.Position)) then
                u94 = p108;
            end;
        end));
        table.insert(u107, UserInputService.InputEnded:Connect(function(p109) -- Line: 560
            -- upvalues: u93 (ref), UserInputService (ref), u94 (ref)
            if p109.UserInputType ~= Enum.UserInputType.MouseButton2 or not u93 then
                if p109 == u94 then
                    u94 = nil;
                end;

                return;
            end;

            u93 = false;
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default;
        end));
        table.insert(u107, UserInputService.InputChanged:Connect(function(p110) -- Line: 568
            -- upvalues: u85 (ref), u93 (ref), u94 (ref), u2 (ref), workspace_CurrentCamera (copy), u89 (ref), u90 (ref)
            if not u85 then
                return;
            end;

            local v111 = nil;

            if u93 and p110.UserInputType == Enum.UserInputType.MouseMovement then
                v111 = p110.Delta;
            elseif p110 == u94 then
                v111 = p110.Delta;
            end;

            if v111 then
                local v112 = math.rad(u2.AimSpeed) * workspace_CurrentCamera.FieldOfView / 70;
                local math_rad_ret = math.rad(u2.AimPitch);
                u89 = u89 - v111.X * v112;
                u90 = math.clamp(u90 - v111.Y * v112, -math_rad_ret, math_rad_ret);
            end;
        end));

        u57 = function() -- Line: 586
            -- upvalues: u56 (ref), Zoom (copy), Sound (copy), u2 (ref), Sound2 (copy), Quad (ref), Out (ref), TweenService (ref), hideWorld (copy), In (ref), u79 (ref), workspace_CurrentCamera (copy), Frame4 (copy), enterView (copy), u69 (copy), showViewButtons (copy)
            if u56 ~= "Walk" then
                return;
            end;

            u56 = "Busy";
            Zoom:FireServer(true);
            local v113 = Sound;
            local ZoomSkip = u2.ZoomSkip;
            v113.Volume = u2.SoundVolume;
            v113.TimePosition = ZoomSkip;
            v113:Play();
            local v114 = Sound2;
            local ZoomFadeSkip = u2.ZoomFadeSkip;
            v114.Volume = u2.SoundVolume;
            v114.TimePosition = ZoomFadeSkip;
            v114:Play();
            TweenService:Create(Sound2, TweenInfo.new(((Sound2.TimeLength > 0 and Sound2.TimeLength or 1) - u2.ZoomFadeSkip) * u2.ZoomFadeUntil, Quad, Out), {
                Volume = 0
            }):Play();
            hideWorld();
            local ZoomInFov = u2.ZoomInFov;
            local ZoomInTime = u2.ZoomInTime;

            if u79 then
                u79:Cancel();
            end;

            local v115 = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(ZoomInTime, Quad, In), {
                FieldOfView = ZoomInFov
            });
            v115:Play();
            u79 = v115;
            local v116 = TweenService:Create(Frame4, TweenInfo.new(u2.ZoomInTime, Quad, In), {
                BackgroundTransparency = 0
            });
            v116:Play();
            v116.Completed:Wait();

            if u56 ~= "Busy" then
                return;
            end;

            enterView();

            if u79 then
                u79:Cancel();
            end;

            workspace_CurrentCamera.FieldOfView = u2.ViewFov + u2.ViewSettle;

            for _, v in u69 do
                local v117 = v[1];
                v117.BackgroundTransparency = 1;
                v117.Icon.ImageTransparency = 1;
            end;

            task.wait(u2.BlackHold);

            if u56 ~= "Busy" then
                return;
            end;

            u56 = "View";
            local ViewFov = u2.ViewFov;
            local ViewFadeTime = u2.ViewFadeTime;

            if u79 then
                u79:Cancel();
            end;

            local v118 = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(ViewFadeTime, Quad, Out), {
                FieldOfView = ViewFov
            });
            v118:Play();
            u79 = v118;
            showViewButtons();
            TweenService:Create(Frame4, TweenInfo.new(u2.ViewFadeTime, Quad, Out), {
                BackgroundTransparency = 1
            }):Play();
        end;

        u58 = function() -- Line: 620
            -- upvalues: u56 (ref), Zoom (copy), playZoomOut (copy), hideViewButtons (copy), u2 (ref), In (ref), u79 (ref), workspace_CurrentCamera (copy), Quad (ref), TweenService (ref), Frame4 (copy), exitView (copy), u95 (copy), Out (ref), showWorld (copy)
            if u56 ~= "View" then
                return;
            end;

            u56 = "Busy";
            Zoom:FireServer(false);
            playZoomOut();
            hideViewButtons();
            local v119 = u2.ViewFov + u2.ZoomOutWiden;
            local ZoomOutTime = u2.ZoomOutTime;

            if u79 then
                u79:Cancel();
            end;

            local v120 = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(ZoomOutTime, Quad, In), {
                FieldOfView = v119
            });
            v120:Play();
            u79 = v120;
            local v121 = TweenService:Create(Frame4, TweenInfo.new(u2.ZoomOutTime, Quad, In), {
                BackgroundTransparency = 0
            });
            v121:Play();
            v121.Completed:Wait();

            if u56 ~= "Busy" then
                return;
            end;

            exitView();

            if u79 then
                u79:Cancel();
            end;

            workspace_CurrentCamera.FieldOfView = u95 - u2.ReturnSettle;
            task.wait(u2.BlackHold);

            if u56 ~= "Busy" then
                return;
            end;

            u56 = "Walk";
            local ReturnFadeTime = u2.ReturnFadeTime;

            if u79 then
                u79:Cancel();
            end;

            local v122 = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(ReturnFadeTime, Quad, Out), {
                FieldOfView = u95
            });
            v122:Play();
            u79 = v122;
            TweenService:Create(Frame4, TweenInfo.new(u2.ReturnFadeTime, Quad, Out), {
                BackgroundTransparency = 1
            }):Play();
            showWorld();
        end;

        local CaptureService = game:GetService("CaptureService");
        local u123 = nil;

        local function capture() -- Line: 650
            -- upvalues: u2 (ref), u123 (ref), ScreenGui (copy), CaptureService (copy), RunService (ref)
            if not (u2.SaveToCaptures and (not u123 or os.clock() - u123 >= 30)) then
                return;
            end;

            u123 = os.clock();
            local u124 = u123;

            local function done() -- Line: 656
                -- upvalues: u123 (ref), u124 (copy)
                if u123 == u124 then
                    u123 = nil;
                end;
            end;

            local function older() -- Line: 661
                -- upvalues: u2 (ref), ScreenGui (ref), CaptureService (ref), done (copy), RunService (ref), u123 (ref), u124 (copy)
                local v125 = not u2.CaptureWithUI;

                if v125 then
                    ScreenGui.Enabled = false;
                end;

                local success, result = pcall(function() -- Line: 666
                    -- upvalues: CaptureService (ref), done (ref)
                    CaptureService:CaptureScreenshot(function(p126) -- Line: 667
                        -- upvalues: CaptureService (ref), done (ref)
                        CaptureService:PromptSaveCapturesToGallery({ p126 }, done);
                    end);
                end);

                if v125 then
                    RunService.RenderStepped:Wait();
                    RunService.RenderStepped:Wait();

                    if ScreenGui.Parent then
                        ScreenGui.Enabled = true;
                    end;
                end;

                if not success then
                    warn("[Camera] the screenshot failed: " .. tostring(result));

                    if u123 == u124 then
                        u123 = nil;
                    end;
                end;
            end;

            if not pcall(function() -- Line: 683
                -- upvalues: CaptureService (ref), done (copy), older (copy), u2 (ref)
                CaptureService:TakeScreenshotCaptureAsync(function(p127, p128) -- Line: 684
                    -- upvalues: CaptureService (ref), done (ref), older (ref)
                    if p127 == Enum.ScreenshotCaptureResult.Success and p128 then
                        CaptureService:PromptSaveCapturesToGallery({ p128 }, done);

                        return;
                    end;

                    task.spawn(older);
                end, {
                    UICaptureMode = u2.CaptureWithUI and Enum.UICaptureMode.All or Enum.UICaptureMode.None
                });
            end) then
                task.spawn(older);
            end;
        end;

        local u129 = (-1 / 0);

        u59 = function() -- Line: 698
            -- upvalues: u56 (ref), u129 (ref), u2 (ref), u75 (copy), u76 (ref), Frame3 (copy), Quad (ref), Out (ref), TweenService (ref), flashAt (ref), u53 (copy), Picture (copy), capture (copy)
            if u56 ~= "View" or os.clock() - u129 < u2.ShotGap then
                return;
            end;

            u129 = os.clock();
            local v130 = u75[u76];
            u76 = u76 % #u75 + 1;
            local v131 = v130[1];
            local PictureSkip = u2.PictureSkip;
            v131.Volume = u2.SoundVolume;
            v131.TimePosition = PictureSkip;
            v131:Play();
            local v132 = v130[2];
            local PictureLayerSkip = u2.PictureLayerSkip;
            v132.Volume = u2.SoundVolume;
            v132.TimePosition = PictureLayerSkip;
            v132:Play();
            Frame3.BackgroundTransparency = 0;
            TweenService:Create(Frame3, TweenInfo.new(u2.FlashTime, Quad, Out), {
                BackgroundTransparency = 1
            }):Play();

            if shared.addshake then
                shared.addshake(u2.ShotShake);
            end;

            flashAt(u53, true);
            Picture:FireServer();
            task.delay(u2.CaptureDelay, capture);
        end;

        local u133 = nil;
        local u134 = nil;

        local function finish() -- Line: 718
            -- upvalues: u134 (ref), u133 (ref), u56 (ref), hideWorld (copy), BillboardGui (copy), hideViewButtons (copy), u85 (ref), Frame4 (copy), u2 (ref), Quad (ref), In (ref), TweenService (ref), exitView (copy), u95 (copy), Out (ref), u79 (ref), workspace_CurrentCamera (copy), u107 (copy), ScreenGui (copy)
            if u134 then
                return;
            end;

            u134 = true;

            if u133 then
                u133:Disconnect();
            end;

            local v135 = u56 ~= "Walk";
            u56 = "Gone";
            hideWorld().Completed:Once(function() -- Line: 728
                -- upvalues: BillboardGui (ref)
                BillboardGui:Destroy();
            end);

            if v135 then
                hideViewButtons();

                if u85 then
                    local v136 = TweenService:Create(Frame4, TweenInfo.new(u2.EndFade, Quad, In), {
                        BackgroundTransparency = 0
                    });
                    v136:Play();
                    v136.Completed:Wait();
                    exitView();
                end;

                local ReturnFadeTime = u2.ReturnFadeTime;

                if u79 then
                    u79:Cancel();
                end;

                local v137 = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(ReturnFadeTime, Quad, Out), {
                    FieldOfView = u95
                });
                v137:Play();
                u79 = v137;
            end;

            if Frame4.BackgroundTransparency < 1 then
                local v138 = TweenService:Create(Frame4, TweenInfo.new(u2.ReturnFadeTime, Quad, Out), {
                    BackgroundTransparency = 1
                });
                v138:Play();
                v138.Completed:Wait();
            end;

            for _, v in u107 do
                v:Disconnect();
            end;

            ScreenGui:Destroy();
        end;

        u133 = u54.AncestryChanged:Connect(function() -- Line: 747
            -- upvalues: u54 (copy), finish (copy)
            if not u54:IsDescendantOf(game) then
                finish();
            end;
        end);

        if not u54:IsDescendantOf(game) then
            finish();
        end;
    end;

    local u139 = setmetatable({}, {
        __mode = "k"
    });

    return {
        CanRotate = true,

        StartupFunction = function(p140) -- Line: 761, Name: StartupFunction
            -- upvalues: u139 (copy), Players (copy), flashAt (copy), ownView (copy)
            local Char = p140.Char;
            local Bind = p140.Bind;

            if not (Char and (Bind and (Bind:IsDescendantOf(game) and not u139[Bind]))) then
                return;
            end;

            u139[Bind] = true;
            local LocalPlayer = Players.LocalPlayer;
            local u141 = nil;
            u141 = Bind:GetAttributeChangedSignal("Shots"):Connect(function() -- Line: 769
                -- upvalues: Bind (copy), u141 (ref), Char (copy), LocalPlayer (copy), flashAt (ref)
                if Bind:IsDescendantOf(game) then
                    if Char ~= LocalPlayer.Character then
                        flashAt(Char, false);
                    end;

                    return;
                end;

                u141:Disconnect();
            end);
            local u142 = nil;
            u142 = Bind.AncestryChanged:Connect(function() -- Line: 777
                -- upvalues: Bind (copy), u141 (ref), u142 (ref)
                if not Bind:IsDescendantOf(game) then
                    u141:Disconnect();
                    u142:Disconnect();
                end;
            end);

            if Char == LocalPlayer.Character then
                task.spawn(ownView, Char, Bind);
            end;
        end
    };
end;