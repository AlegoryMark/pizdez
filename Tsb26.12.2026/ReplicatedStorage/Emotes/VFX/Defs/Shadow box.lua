-- ModuleScript: Shadow box
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Shadow box

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local TweenService = game:GetService("TweenService");
    local ContextActionService = game:GetService("ContextActionService");
    local SoundService = game:GetService("SoundService");
    local u2 = {
        HitsToWin = 3,
        ChooseTime = 4.5,
        Animations = {
            Point = {
                Up = 140707450778810,
                Down = 90038626407184,
                Left = 92833033109011,
                Right = 83348006502477
            },
            Look = {
                Up = 102561541149032,
                Down = 117964608116755,
                Left = 113497264155507,
                Right = 120686352297992
            }
        },
        MoveFade = 0.05,
        Images = {
            Wedge = "rbxassetid://78893205195408",
            Arrow = "rbxassetid://96660213684152",
            Heart = "rbxassetid://87105728407585",
            HeartLeft = "rbxassetid://94008787814426",
            HeartRight = "rbxassetid://133618351516919",
            Vignette = "rbxassetid://122370196604416"
        },
        HeadSize = Vector2.new(4.6, 3.2),
        HeadLift = 2,
        ViewDistance = 80,
        PickHold = 0.9,
        ArrowTween = 0.22,
        FadeOut = 0.35,
        FadeIn = 0.35,
        WheelStuds = 2.6,
        WheelSide = 3.1,
        WheelLift = 2,
        WheelHeight = 0.3,
        WheelTween = 0.3,
        WheelGap = 2.5,
        WheelPush = 8,
        WheelTransparency = 0.4,
        WheelHoverTransparency = 0.25,
        WheelPickTransparency = 0.15,
        WheelTakenTransparency = 0.85,
        TakenFade = 0.35,
        HitColor = Color3.fromRGB(255, 40, 40),
        GoodColor = Color3.fromRGB(60, 255, 110),
        VignetteStrength = 0.85,
        HitShake = 0.6,
        HitSound = 119766557926630,
        HitSoundVolume = 0.55,
        HitSoundPitch = { 0.9, 1.1 },
        HitSoundSkip = 0.14,
        HitSoundFadeAt = 0.3,
        HitSoundFade = 0.2,
        LastHeartSound = 136793148302997,
        LastHeartVolume = 0.55,
        LastHeartSkip = 0.32,
        LastHeartFadeAt = 1,
        LastHeartFade = 0.6,
        ClothVolume = 0.7,
        ClothHeadVolume = 0.5,
        ClothSounds = { {
                Id = 82618897719710,
                Skip = 0.1,
                Volume = 0.65
            }, {
                Id = 114138225542099,
                Skip = 0.04,
                Volume = 1
            }, {
                Id = 113353198610701,
                Skip = 0,
                Volume = 1
            }, {
                Id = 90712765616194,
                Skip = 0.05,
                Volume = 1.6
            }, {
                Id = 83090514986994,
                Skip = 0.1,
                Volume = 1
            } },
        ReplaySpeed = 2,
        ReplayStep = 0.34,
        ReplayHold = 0.08,
        ReplayFade = 0
    };
    local u3 = { "Up", "Right", "Down", "Left" };
    local u4 = {
        Up = 0,
        Right = 90,
        Down = 180,
        Left = 270
    };
    local u5 = {
        Up = "Up",
        Down = "Down",
        Left = "Right",
        Right = "Left"
    };
    local u6 = {
        [Enum.KeyCode.W] = "Up",
        [Enum.KeyCode.Up] = "Up",
        [Enum.KeyCode.S] = "Down",
        [Enum.KeyCode.Down] = "Down",
        [Enum.KeyCode.A] = "Left",
        [Enum.KeyCode.Left] = "Left",
        [Enum.KeyCode.D] = "Right",
        [Enum.KeyCode.Right] = "Right"
    };
    local u7 = {
        Up = Vector2.new(0, -1),
        Right = Vector2.new(1, 0),
        Down = Vector2.new(0, 1),
        Left = Vector2.new(-1, 0)
    };
    local Quad = Enum.EasingStyle.Quad;
    local Linear = Enum.EasingStyle.Linear;
    local In = Enum.EasingDirection.In;
    local Out = Enum.EasingDirection.Out;

    local function split(p8) -- Line: 90
        return (p8 == nil or p8 == "") and {} or string.split(p8, ",");
    end;

    local function tween(p9, p10, p11, p12, p13) -- Line: 94
        -- upvalues: TweenService (copy)
        local v14 = TweenService:Create(p9, TweenInfo.new(p10, p11, p12), p13);
        v14:Play();

        return v14;
    end;

    local function image(p15, p16, p17, p18, p19, p20) -- Line: 100
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = p16;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = p18 or UDim2.fromScale(1, 1);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = p17;
        ImageLabel.ZIndex = p20 or 1;

        if p19 then
            local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
            UIAspectRatioConstraint.AspectRatio = p19;
            UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height;
            UIAspectRatioConstraint.Parent = ImageLabel;
        end;

        ImageLabel.Parent = p15;

        return ImageLabel;
    end;

    local function popArrow(p21, p22, p23, p24) -- Line: 119
        -- upvalues: u2 (copy), Quad (copy), Out (copy), TweenService (copy), In (copy)
        local v25 = p24 or u2.ArrowTween;

        if not p23 then
            TweenService:Create(p22, TweenInfo.new(v25, Quad, In), {
                Scale = 0
            }):Play();
            TweenService:Create(p21, TweenInfo.new(v25, Quad, In), {
                ImageTransparency = 1
            }):Play();

            return;
        end;

        p22.Scale = 0;
        p21.ImageTransparency = 1;
        TweenService:Create(p22, TweenInfo.new(v25, Quad, Out), {
            Scale = 1
        }):Play();
        TweenService:Create(p21, TweenInfo.new(v25, Quad, Out), {
            ImageTransparency = 0
        }):Play();
    end;

    local function fadeOut(p26, p27) -- Line: 132
        -- upvalues: Linear (copy), Out (copy), TweenService (copy)
        for _, descendant in p26:GetDescendants() do
            if descendant:IsA("ImageLabel") then
                TweenService:Create(descendant, TweenInfo.new(p27, Linear, Out), {
                    ImageTransparency = 1
                }):Play();
            elseif descendant:IsA("Frame") and descendant.BackgroundTransparency < 1 then
                TweenService:Create(descendant, TweenInfo.new(p27, Linear, Out), {
                    BackgroundTransparency = 1
                }):Play();
            end;
        end;
    end;

    local function vignette(p28, p29) -- Line: 142
        -- upvalues: u2 (copy), Quad (copy), Out (copy), TweenService (copy), In (copy)
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "ShadowBoxVignette";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.DisplayOrder = 50;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Size = UDim2.fromScale(1, 1);
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = u2.Images.Vignette;
        ImageLabel.ImageColor3 = p28;
        ImageLabel.ImageTransparency = 1;
        ImageLabel.Parent = ScreenGui;
        ScreenGui.Parent = p29;
        local v30 = {
            ImageTransparency = u2.VignetteStrength
        };
        local v31 = TweenService:Create(ImageLabel, TweenInfo.new(0.08, Quad, Out), v30);
        v31:Play();
        v31.Completed:Once(function() -- Line: 156
            -- upvalues: ImageLabel (copy), Quad (ref), In (ref), TweenService (ref), ScreenGui (copy)
            local v32 = TweenService:Create(ImageLabel, TweenInfo.new(0.6, Quad, In), {
                ImageTransparency = 1
            });
            v32:Play();
            v32.Completed:Once(function() -- Line: 157
                -- upvalues: ScreenGui (ref)
                ScreenGui:Destroy();
            end);
        end);

        if shared.addshake then
            shared.addshake(u2.HitShake);
        end;
    end;

    local function makeHead(p33, p34) -- Line: 166
        -- upvalues: u2 (copy), image (copy), u4 (copy), Quad (copy), Out (copy), TweenService (copy), In (copy), Linear (copy), fadeOut (copy)
        local Images = u2.Images;
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "ShadowBoxHead";
        BillboardGui.Adornee = p33:FindFirstChild("HumanoidRootPart");
        BillboardGui.Size = UDim2.fromScale(u2.HeadSize.X, u2.HeadSize.Y);
        BillboardGui.SizeOffset = Vector2.new(0, 0.5);
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 1.5 + u2.HeadLift, 0);
        BillboardGui.LightInfluence = 0;
        BillboardGui.MaxDistance = u2.ViewDistance;
        BillboardGui.ResetOnSpawn = false;
        BillboardGui.Parent = p34;
        local u35 = image(BillboardGui, "Pick", Images.Arrow, UDim2.fromScale(1, 0.46), 0.916923076923077, 5);
        u35.Position = UDim2.fromScale(0.5, 0.25);
        u35.ImageTransparency = 1;
        local UIScale = Instance.new("UIScale");
        UIScale.Scale = 0;
        UIScale.Parent = u35;
        local Frame = Instance.new("Frame");
        Frame.Name = "Hearts";
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(0.5, 0.72);
        Frame.Size = UDim2.fromScale(1, 0.3);
        Frame.BackgroundTransparency = 1;
        Frame.Parent = BillboardGui;
        local UIListLayout = Instance.new("UIListLayout");
        UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
        UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
        UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center;
        UIListLayout.Padding = UDim.new(0.03, 0);
        UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
        UIListLayout.Parent = Frame;
        local u36 = {};

        for i = 1, 3 do
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Heart" .. i;
            Frame2.LayoutOrder = i;
            Frame2.Size = UDim2.fromScale(0.3, 1);
            Frame2.BackgroundTransparency = 1;
            local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
            UIAspectRatioConstraint.AspectRatio = 1.2097378277153559;
            UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height;
            UIAspectRatioConstraint.Parent = Frame2;
            Frame2.Parent = Frame;
            local v37 = image(Frame2, "Arrow", Images.Arrow, nil, 0.916923076923077, 4);
            v37.ImageTransparency = 1;
            local UIScale2 = Instance.new("UIScale");
            UIScale2.Scale = 0;
            UIScale2.Parent = v37;
            local HeartLeft = Images.HeartLeft;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = "Left";
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
            ImageLabel.Size = UDim2.fromScale(1, 1);
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = HeartLeft;
            ImageLabel.ZIndex = 2;
            ImageLabel.Parent = Frame2;
            ImageLabel.Visible = false;
            local HeartRight = Images.HeartRight;
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.Name = "Right";
            ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
            ImageLabel2.Size = UDim2.fromScale(1, 1);
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.Image = HeartRight;
            ImageLabel2.ZIndex = 2;
            ImageLabel2.Parent = Frame2;
            ImageLabel2.Visible = false;
            local Heart = Images.Heart;
            local ImageLabel3 = Instance.new("ImageLabel");
            ImageLabel3.Name = "Full";
            ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel3.Position = UDim2.fromScale(0.5, 0.5);
            ImageLabel3.Size = UDim2.fromScale(1, 1);
            ImageLabel3.BackgroundTransparency = 1;
            ImageLabel3.Image = Heart;
            ImageLabel3.ZIndex = 3;
            ImageLabel3.Parent = Frame2;
            local UIScale3 = Instance.new("UIScale");
            UIScale3.Parent = ImageLabel3;
            u36[i] = {
                Full = ImageLabel3,
                FullScale = UIScale3,
                Left = ImageLabel,
                Right = ImageLabel2,
                Arrow = v37,
                ArrowScale = UIScale2
            };
            local _ = i;
        end;

        local Frame2 = Instance.new("Frame");
        Frame2.Name = "Timer";
        Frame2.AnchorPoint = Vector2.new(0.5, 1);
        Frame2.Position = UDim2.fromScale(0.5, 1);
        Frame2.Size = UDim2.fromScale(0.42, 0.035);
        Frame2.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame2.BackgroundTransparency = 1;
        Frame2.BorderSizePixel = 0;
        Frame2.Parent = BillboardGui;
        local Frame3 = Instance.new("Frame");
        Frame3.Name = "Fill";
        Frame3.Size = UDim2.fromScale(1, 1);
        Frame3.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame2;
        local v38 = {};
        local u39 = 0;
        local u40 = 0;

        local function breakHeart(u41, p42, p43, p44) -- Line: 248
            -- upvalues: u4 (ref), Quad (ref), Out (ref), TweenService (ref), u2 (ref)
            u41.Arrow.Rotation = u4[p42] or 0;

            if not p43 then
                u41.Full.Visible = false;
                u41.Arrow.ImageTransparency = 0;
                u41.ArrowScale.Scale = 1;

                return;
            end;

            local u45 = p44 and 1.8 or 1;
            TweenService:Create(u41.FullScale, TweenInfo.new(0.1, Quad, Out), {
                Scale = p44 and 1.45 or 1.18
            }):Play();
            task.delay(0.12, function() -- Line: 258
                -- upvalues: u41 (copy), Quad (ref), Out (ref), u45 (copy), TweenService (ref)
                u41.Full.Visible = false;
                u41.FullScale.Scale = 1;

                for i, v in {
                    [-1] = u41.Left,
                    [1] = u41.Right
                } do
                    v.Position = UDim2.fromScale(0.5, 0.5);
                    v.Rotation = 0;
                    v.ImageTransparency = 0;
                    v.Visible = true;
                    local v46 = {
                        ImageTransparency = 1,
                        Position = UDim2.fromScale(0.5 + i * 0.32 * u45, 0.5 + 0.45 * u45),
                        Rotation = i * 30 * u45
                    };
                    local v47 = TweenService:Create(v, TweenInfo.new(0.3, Quad, Out), v46);
                    v47:Play();
                    v47.Completed:Once(function() -- Line: 270
                        -- upvalues: v (copy)
                        v.Visible = false;
                    end);
                end;
            end);
            task.delay(0.42, function() -- Line: 275
                -- upvalues: u41 (copy), u2 (ref), Quad (ref), Out (ref), TweenService (ref)
                local Arrow = u41.Arrow;
                local ArrowScale = u41.ArrowScale;
                local v48 = nil or u2.ArrowTween;
                ArrowScale.Scale = 0;
                Arrow.ImageTransparency = 1;
                TweenService:Create(ArrowScale, TweenInfo.new(v48, Quad, Out), {
                    Scale = 1
                }):Play();
                TweenService:Create(Arrow, TweenInfo.new(v48, Quad, Out), {
                    ImageTransparency = 0
                }):Play();
            end);
        end;

        function v38.setBroken(p49, p50) -- Line: 280
            -- upvalues: u39 (ref), u36 (copy), u2 (ref), Quad (ref), In (ref), TweenService (ref), Out (ref), breakHeart (copy)
            local math_min_ret = math.min(#p49, 3);

            if math_min_ret < u39 then
                for i, v in u36 do
                    v.Left.Visible = false;
                    v.Right.Visible = false;

                    if p50 then
                        if v.Arrow.ImageTransparency < 1 then
                            local Arrow = v.Arrow;
                            local v51 = nil or u2.ArrowTween;
                            TweenService:Create(v.ArrowScale, TweenInfo.new(v51, Quad, In), {
                                Scale = 0
                            }):Play();
                            TweenService:Create(Arrow, TweenInfo.new(v51, Quad, In), {
                                ImageTransparency = 1
                            }):Play();
                        end;

                        task.delay(u2.ArrowTween + (i - 1) * 0.06, function() -- Line: 290
                            -- upvalues: v (copy), Quad (ref), Out (ref), TweenService (ref)
                            v.Full.Visible = true;
                            v.FullScale.Scale = 0;
                            TweenService:Create(v.FullScale, TweenInfo.new(0.25, Quad, Out), {
                                Scale = 1
                            }):Play();
                        end);
                    else
                        v.Arrow.ImageTransparency = 1;
                        v.ArrowScale.Scale = 0;
                        v.Full.Visible = true;
                        v.FullScale.Scale = 1;
                    end;
                end;

                u39 = 0;
            end;

            for i = u39 + 1, math_min_ret do
                breakHeart(u36[4 - i], p49[i], p50, i == 3);
                local _ = i;
            end;

            u39 = math.max(u39, math_min_ret);
        end;

        local u52 = false;

        function v38.setTimer(p53) -- Line: 311
            -- upvalues: Frame3 (copy), u52 (ref), Frame2 (copy), Linear (ref), Out (ref), TweenService (ref)
            if p53 then
                Frame3.Size = UDim2.fromScale(p53, 1);
            end;

            if p53 ~= nil == u52 then
                return;
            end;

            u52 = p53 ~= nil;
            local v54 = {
                BackgroundTransparency = u52 and 0.5 or 1
            };
            TweenService:Create(Frame2, TweenInfo.new(0.2, Linear, Out), v54):Play();
            local v55 = {
                BackgroundTransparency = u52 and 0 or 1
            };
            TweenService:Create(Frame3, TweenInfo.new(0.2, Linear, Out), v55):Play();
        end;

        function v38.flashPick(p56, p57, p58) -- Line: 323
            -- upvalues: u40 (ref), u2 (ref), u35 (copy), u4 (ref), UIScale (copy), Quad (ref), Out (ref), TweenService (ref), In (ref)
            u40 = u40 + 1;
            local u59 = u40;
            local u60 = p58 or u2.ArrowTween;
            u35.Rotation = u4[p56] or 0;
            local v61 = u35;
            local v62 = UIScale;
            local v63 = u60 or u2.ArrowTween;
            v62.Scale = 0;
            v61.ImageTransparency = 1;
            TweenService:Create(v62, TweenInfo.new(v63, Quad, Out), {
                Scale = 1
            }):Play();
            TweenService:Create(v61, TweenInfo.new(v63, Quad, Out), {
                ImageTransparency = 0
            }):Play();
            task.delay(u60 + (p57 or u2.PickHold), function() -- Line: 329
                -- upvalues: u40 (ref), u59 (copy), u35 (ref), UIScale (ref), u60 (ref), u2 (ref), Quad (ref), In (ref), TweenService (ref)
                if u40 == u59 then
                    local v64 = u60 or u2.ArrowTween;
                    TweenService:Create(UIScale, TweenInfo.new(v64, Quad, In), {
                        Scale = 0
                    }):Play();
                    TweenService:Create(u35, TweenInfo.new(v64, Quad, In), {
                        ImageTransparency = 1
                    }):Play();
                end;
            end);
        end;

        function v38.appear() -- Line: 336
            -- upvalues: u36 (copy), u2 (ref), Quad (ref), Out (ref), TweenService (ref)
            for i, v in u36 do
                if v.Full.Visible then
                    v.Full.ImageTransparency = 1;
                    v.FullScale.Scale = 0.6;
                    task.delay((i - 1) * 0.05, function() -- Line: 341
                        -- upvalues: v (copy), u2 (ref), Quad (ref), Out (ref), TweenService (ref)
                        TweenService:Create(v.Full, TweenInfo.new(u2.FadeIn, Quad, Out), {
                            ImageTransparency = 0
                        }):Play();
                        TweenService:Create(v.FullScale, TweenInfo.new(u2.FadeIn, Quad, Out), {
                            Scale = 1
                        }):Play();
                    end);
                elseif v.Arrow.ImageTransparency < 1 then
                    v.Arrow.ImageTransparency = 1;
                    TweenService:Create(v.Arrow, TweenInfo.new(u2.FadeIn, Quad, Out), {
                        ImageTransparency = 0
                    }):Play();
                end;
            end;
        end;

        function v38.destroy() -- Line: 352
            -- upvalues: u40 (ref), fadeOut (ref), BillboardGui (copy), u2 (ref)
            u40 = u40 + 1;
            fadeOut(BillboardGui, u2.FadeOut);
            task.delay(u2.FadeOut, function() -- Line: 355
                -- upvalues: BillboardGui (ref)
                BillboardGui:Destroy();
            end);
        end;

        return v38;
    end;

    local function makeWheel(p65, p66, u67) -- Line: 363
        -- upvalues: u2 (copy), u7 (copy), u3 (copy), u4 (copy), Quad (copy), Out (copy), TweenService (copy), Linear (copy), u6 (copy), ContextActionService (copy), In (copy)
        local Images = u2.Images;
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "ShadowBoxWheel";
        BillboardGui.Adornee = p66;
        BillboardGui.Size = UDim2.fromScale(u2.WheelStuds * 1.25, u2.WheelStuds * 1.25);
        BillboardGui.LightInfluence = 0;
        BillboardGui.ResetOnSpawn = false;
        BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
        BillboardGui.Enabled = false;
        local Vector3_new_ret = Vector3.new(0, u2.WheelHeight, 0);
        local Vector3_new_ret2 = Vector3.new(-u2.WheelSide, u2.WheelHeight, u2.WheelLift);
        BillboardGui.StudsOffset = Vector3_new_ret;
        BillboardGui.Parent = p65;
        local CanvasGroup = Instance.new("CanvasGroup");
        CanvasGroup.Name = "Wheel";
        CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5);
        CanvasGroup.Position = UDim2.fromScale(0.5, 0.5);
        CanvasGroup.Size = UDim2.fromScale(1, 1);
        CanvasGroup.BackgroundTransparency = 1;
        CanvasGroup.GroupTransparency = 1;
        CanvasGroup.Parent = BillboardGui;
        local UIScale = Instance.new("UIScale");
        UIScale.Parent = CanvasGroup;
        local Frame = Instance.new("Frame");
        Frame.Name = "Inner";
        Frame.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame.Position = UDim2.fromScale(0.5, 0.5);
        Frame.Size = UDim2.fromScale(0.8, 0.8);
        Frame.BackgroundTransparency = 1;
        Frame.Parent = CanvasGroup;

        local function offset(p68, p69) -- Line: 396
            -- upvalues: u7 (ref)
            local v70 = u7[p68] * p69 / 200;

            return UDim2.fromScale(0.5 + v70.X, 0.5 + v70.Y);
        end;

        local u71 = {};
        local u72 = {};

        for _, v in u3 do
            local Wedge = Images.Wedge;
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Name = v;
            ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
            ImageLabel.Size = UDim2.fromScale(1, 1);
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Image = Wedge;
            ImageLabel.ZIndex = 1;
            ImageLabel.Parent = Frame;
            local v73 = u7[v] * u2.WheelGap / 200;
            ImageLabel.Position = UDim2.fromScale(0.5 + v73.X, 0.5 + v73.Y);
            ImageLabel.Rotation = u4[v];
            ImageLabel.ImageColor3 = Color3.new(0, 0, 0);
            local Arrow = Images.Arrow;
            local UDim2_fromScale_ret = UDim2.fromScale(0.33, 0.35989932885906034);
            local ImageLabel2 = Instance.new("ImageLabel");
            ImageLabel2.Name = "Arrow";
            ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
            ImageLabel2.Position = UDim2.fromScale(0.5, 0.5);
            ImageLabel2.Size = UDim2_fromScale_ret or UDim2.fromScale(1, 1);
            ImageLabel2.BackgroundTransparency = 1;
            ImageLabel2.Image = Arrow;
            ImageLabel2.ZIndex = 2;
            ImageLabel2.Parent = ImageLabel;
            ImageLabel2.Position = UDim2.fromScale(0.5, 0.19);
            u71[v] = ImageLabel;
            u72[v] = ImageLabel2;
        end;

        local u74 = false;
        local u75 = false;
        local u76 = nil;
        local u77 = nil;
        local u78 = {};
        local u79 = nil;
        local u80 = nil;
        local u81 = (-1 / 0);

        local function restTransparency(p82) -- Line: 413
            -- upvalues: u78 (ref), u2 (ref), u77 (ref)
            if table.find(u78, p82) then
                return u2.WheelTakenTransparency;
            end;

            return u77 == p82 and u2.WheelHoverTransparency or u2.WheelTransparency;
        end;

        local u83 = {};

        local function choose(u84) -- Line: 421
            -- upvalues: u75 (ref), u78 (ref), u76 (ref), u81 (ref), u83 (copy), u67 (copy), u71 (copy), Quad (ref), Out (ref), u2 (ref), u7 (ref), TweenService (ref), u3 (ref), Linear (ref), u80 (ref)
            if not (u75 and (u84 and not table.find(u78, u84))) then
                return;
            end;

            local os_clock_ret = os.clock();
            u76 = u84;
            u81 = os_clock_ret;
            u83.stop();
            u67(u84);
            local v85 = u71[u84];
            local v86 = {};
            local v87 = u7[u84] * (u2.WheelGap + u2.WheelPush) / 200;
            v86.Position = UDim2.fromScale(0.5 + v87.X, 0.5 + v87.Y);
            v86.Size = UDim2.fromScale(1.04, 1.04);
            v86.ImageTransparency = u2.WheelPickTransparency;
            TweenService:Create(v85, TweenInfo.new(0.08, Quad, Out), v86):Play();

            for _, v in u3 do
                if v ~= u84 then
                    TweenService:Create(u71[v], TweenInfo.new(0.12, Linear, Out), {
                        ImageTransparency = 0.8
                    }):Play();
                end;
            end;

            local u88 = u80;
            task.delay(0.3, function() -- Line: 439
                -- upvalues: u76 (ref), u84 (copy), u80 (ref), u88 (copy), u83 (ref)
                if u76 == u84 and u80 == u88 then
                    u83.hide();
                end;
            end);
        end;

        local BillboardGui2 = Instance.new("BillboardGui");
        BillboardGui2.Name = "ShadowBoxWheelClicks";
        BillboardGui2.Adornee = p66;
        BillboardGui2.Size = BillboardGui.Size;
        BillboardGui2.StudsOffset = Vector3_new_ret2;
        BillboardGui2.LightInfluence = 0;
        BillboardGui2.ResetOnSpawn = false;
        BillboardGui2.Active = true;
        BillboardGui2.Parent = p65;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Hit";
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.BackgroundTransparency = 1;
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.Parent = BillboardGui2;

        local function directionAt(p89) -- Line: 462
            -- upvalues: TextButton (copy)
            local v90 = TextButton.AbsolutePosition + TextButton.AbsoluteSize / 2;
            local v91 = Vector2.new(p89.X, p89.Y) - v90;

            return v91.Magnitude <= TextButton.AbsoluteSize.X / 2 / 1.25 and (math.abs(v91.X) > math.abs(v91.Y) and (v91.X > 0 and "Right" or "Left") or (v91.Y > 0 and "Down" or "Up")) or nil;
        end;

        TextButton.InputBegan:Connect(function(p92) -- Line: 473
            -- upvalues: choose (copy), directionAt (copy)
            if p92.UserInputType == Enum.UserInputType.MouseButton1 or p92.UserInputType == Enum.UserInputType.Touch then
                choose((directionAt(p92.Position)));
            end;
        end);

        local function setHover(p93) -- Line: 478
            -- upvalues: u77 (ref), u75 (ref), u71 (copy), Linear (ref), Out (ref), u78 (ref), u2 (ref), TweenService (ref)
            if p93 == u77 or not u75 then
                return;
            end;

            local v94 = u77;
            u77 = p93;

            for _, v in { v94, p93 } do
                if v then
                    local v95 = u71[v];
                    local v96 = {};
                    local v97;

                    if table.find(u78, v) then
                        v97 = u2.WheelTakenTransparency;
                    else
                        v97 = u77 == v and u2.WheelHoverTransparency or u2.WheelTransparency;
                    end;

                    v96.ImageTransparency = v97;
                    TweenService:Create(v95, TweenInfo.new(0.12, Linear, Out), v96):Play();
                end;
            end;
        end;

        TextButton.InputChanged:Connect(function(p98) -- Line: 490
            -- upvalues: setHover (copy), directionAt (copy)
            if p98.UserInputType == Enum.UserInputType.MouseMovement then
                setHover((directionAt(p98.Position)));
            end;
        end);
        TextButton.MouseLeave:Connect(function() -- Line: 495
            -- upvalues: setHover (copy)
            setHover(nil);
        end);
        local u99 = {};
        local u100 = {};

        for i in u6 do
            table.insert(u99, i);
        end;

        local u101 = 0;
        local u102 = (-1 / 0);

        function u83.ready(p103, p104, p105) -- Line: 505
            -- upvalues: u80 (ref), u76 (ref), u77 (ref), u78 (ref), u100 (ref), u74 (ref), u79 (ref), u3 (ref), u71 (copy), Quad (ref), Out (ref), u2 (ref), u7 (ref), TweenService (ref), u72 (copy), u101 (ref), u102 (ref), BillboardGui (copy), Vector3_new_ret (copy), UIScale (copy), Vector3_new_ret2 (copy), CanvasGroup (copy), u75 (ref), ContextActionService (ref), choose (copy), u6 (ref), u99 (copy)
            if p105 == u80 then
                return;
            end;

            u80 = p105;
            u76 = nil;
            u77 = nil;
            u78 = p103 or {};
            local u106 = u100;

            if u74 and p104 == u79 then
                for _, v in u3 do
                    local v107 = u71[v];
                    local v108 = {};
                    local v109 = u7[v] * u2.WheelGap / 200;
                    v108.Position = UDim2.fromScale(0.5 + v109.X, 0.5 + v109.Y);
                    v108.Size = UDim2.fromScale(1, 1);
                    TweenService:Create(v107, TweenInfo.new(0.15, Quad, Out), v108):Play();
                    local v110 = u71[v];
                    local TakenFade = u2.TakenFade;
                    local v111 = {};
                    local v112;

                    if table.find(u78, v) then
                        v112 = u2.WheelTakenTransparency;
                    else
                        v112 = u77 == v and u2.WheelHoverTransparency or u2.WheelTransparency;
                    end;

                    v111.ImageTransparency = v112;
                    TweenService:Create(v110, TweenInfo.new(TakenFade, Quad, Out), v111):Play();
                    local v113 = u72[v];
                    local TakenFade2 = u2.TakenFade;
                    local v114 = {
                        ImageTransparency = table.find(u78, v) and 0.75 or 0
                    };
                    TweenService:Create(v113, TweenInfo.new(TakenFade2, Quad, Out), v114):Play();
                end;
            else
                u74 = true;
                u101 = u101 + 1;
                local u115 = u101;
                local task_delay = task.delay;
                local v116 = u102 + u2.WheelTween - os.clock();
                task_delay(math.max(0, v116), function() -- Line: 522
                    -- upvalues: u101 (ref), u115 (copy), u3 (ref), u78 (ref), u106 (copy), u71 (ref), u2 (ref), u7 (ref), u77 (ref), u72 (ref), Quad (ref), Out (ref), TweenService (ref), BillboardGui (ref), Vector3_new_ret (ref), UIScale (ref), Vector3_new_ret2 (ref), CanvasGroup (ref)
                    if u101 ~= u115 then
                        return;
                    end;

                    for _, v in u3 do
                        local v117 = table.find(u78, v) ~= nil;
                        local v118;

                        if v117 then
                            v118 = not table.find(u106, v);
                        else
                            v118 = v117;
                        end;

                        local v119 = u7[v] * u2.WheelGap / 200;
                        u71[v].Position = UDim2.fromScale(0.5 + v119.X, 0.5 + v119.Y);
                        u71[v].Size = UDim2.fromScale(1, 1);
                        local v120 = u71[v];
                        local v121 = v118 and u2.WheelTransparency;

                        if not v121 then
                            if table.find(u78, v) then
                                v121 = u2.WheelTakenTransparency;
                            else
                                v121 = u77 == v and u2.WheelHoverTransparency or u2.WheelTransparency;
                            end;
                        end;

                        v120.ImageTransparency = v121;
                        u72[v].ImageTransparency = v117 and not v118 and 0.75 or 0;

                        if v118 then
                            task.delay(u2.WheelTween, function() -- Line: 534
                                -- upvalues: u101 (ref), u115 (ref), u71 (ref), v (copy), u2 (ref), Quad (ref), Out (ref), TweenService (ref), u72 (ref)
                                if u101 ~= u115 then
                                    return;
                                end;

                                local v122 = {
                                    ImageTransparency = u2.WheelTakenTransparency
                                };
                                TweenService:Create(u71[v], TweenInfo.new(u2.TakenFade, Quad, Out), v122):Play();
                                TweenService:Create(u72[v], TweenInfo.new(u2.TakenFade, Quad, Out), {
                                    ImageTransparency = 0.75
                                }):Play();
                            end);
                        end;
                    end;

                    BillboardGui.Enabled = true;
                    BillboardGui.StudsOffset = Vector3_new_ret;
                    UIScale.Scale = 0.3;
                    local v123 = {
                        StudsOffset = Vector3_new_ret2
                    };
                    TweenService:Create(BillboardGui, TweenInfo.new(u2.WheelTween, Quad, Out), v123):Play();
                    TweenService:Create(UIScale, TweenInfo.new(u2.WheelTween, Quad, Out), {
                        Scale = 1
                    }):Play();
                    TweenService:Create(CanvasGroup, TweenInfo.new(u2.WheelTween, Quad, Out), {
                        GroupTransparency = 0
                    }):Play();
                end);
            end;

            u79 = p104;
            u100 = table.clone(u78);
            u75 = true;
            ContextActionService:BindActionAtPriority("ShadowBoxChoose", function(p124, p125, p126) -- Line: 554
                -- upvalues: choose (ref), u6 (ref)
                if p125 == Enum.UserInputState.Begin then
                    choose(u6[p126.KeyCode]);
                end;

                return Enum.ContextActionResult.Sink;
            end, false, Enum.ContextActionPriority.High.Value, table.unpack(u99));
        end;

        function u83.stop() -- Line: 562
            -- upvalues: u75 (ref), ContextActionService (ref)
            if not u75 then
                return;
            end;

            u75 = false;
            ContextActionService:UnbindAction("ShadowBoxChoose");
        end;

        function u83.done() -- Line: 570
            -- upvalues: u83 (copy), u81 (ref)
            u83.stop();

            if os.clock() - u81 >= 0.3 then
                u83.hide();
            end;
        end;

        function u83.hide() -- Line: 577
            -- upvalues: u83 (copy), u74 (ref), u80 (ref), u102 (ref), u101 (ref), BillboardGui (copy), u2 (ref), Quad (ref), In (ref), Vector3_new_ret (copy), TweenService (ref), UIScale (copy), CanvasGroup (copy)
            u83.stop();

            if not u74 then
                return;
            end;

            u74 = false;
            u80 = nil;
            u102 = os.clock();
            u101 = u101 + 1;
            local u127 = u101;
            local v128 = {
                StudsOffset = Vector3_new_ret
            };
            TweenService:Create(BillboardGui, TweenInfo.new(u2.WheelTween, Quad, In), v128):Play();
            TweenService:Create(UIScale, TweenInfo.new(u2.WheelTween, Quad, In), {
                Scale = 0.3
            }):Play();
            local v129 = TweenService:Create(CanvasGroup, TweenInfo.new(u2.WheelTween, Quad, In), {
                GroupTransparency = 1
            });
            v129:Play();
            v129.Completed:Once(function() -- Line: 589
                -- upvalues: u101 (ref), u127 (copy), BillboardGui (ref)
                if u101 == u127 then
                    BillboardGui.Enabled = false;
                end;
            end);
        end;

        function u83.destroy() -- Line: 596
            -- upvalues: u83 (copy), BillboardGui2 (copy), u2 (ref), BillboardGui (copy)
            u83.hide();
            BillboardGui2:Destroy();
            task.delay(u2.FadeOut, function() -- Line: 599
                -- upvalues: BillboardGui (ref)
                BillboardGui:Destroy();
            end);
        end;

        return u83;
    end;

    local u130 = {};

    local function visuals(u131) -- Line: 609
        -- upvalues: Players (copy), u130 (copy), makeHead (copy), makeWheel (copy), u2 (copy), SoundService (copy), Linear (copy), Out (copy), TweenService (copy), u5 (copy), vignette (copy), RunService (copy)
        local LocalPlayer = Players.LocalPlayer;
        local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

        if not (u131 and (u131:IsDescendantOf(game) and not u130[u131])) then
            return;
        end;

        u130[u131] = true;
        local A = u131:WaitForChild("A", 5);
        local B = u131:WaitForChild("B", 5);
        local Choose = u131:WaitForChild("Choose", 5);

        if not (A and (B and (A.Value and (B.Value and (Choose and u131:IsDescendantOf(game)))))) then
            u130[u131] = nil;

            return;
        end;

        local u132 = {
            A = A.Value,
            B = B.Value
        };
        local u133 = {
            A = makeHead(u132.A, PlayerGui),
            B = makeHead(u132.B, PlayerGui)
        };
        local u134 = u132.A == LocalPlayer.Character and "A" or (u132.B == LocalPlayer.Character and "B" or nil);
        local u135;

        if u134 then
            u135 = makeWheel(PlayerGui, u132[u134]:FindFirstChild("HumanoidRootPart"), function(p136) -- Line: 625
                -- upvalues: Choose (copy)
                Choose:FireServer(p136);
            end);
        else
            u135 = u134;
        end;

        local u137 = {};

        local function swapped(p138, p139, p140, p141, p142) -- Line: 631
            -- upvalues: u2 (ref), u137 (copy)
            local v143 = u2.Animations[p139][p140];
            local v144 = p138:FindFirstChildOfClass("Humanoid");

            if v144 then
                v144 = v144:FindFirstChildOfClass("Animator");
            end;

            if not (v143 and v144) then
                return;
            end;

            u137[p138] = u137[p138] or {};
            local v145 = u137[p138][v143];

            if not v145 then
                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://" .. v143;
                v145 = v144:LoadAnimation(Animation);
                v145.Looped = false;
                v145.Priority = Enum.AnimationPriority.Action4;
                u137[p138][v143] = v145;
            end;

            v145:Play(p142 or u2.MoveFade, 1, p141 or 1);
        end;

        local u146 = {};
        local u147 = {};

        for _, v in u2.Animations do
            for _, v2 in v do
                u146[tostring(v2)] = true;
            end;
        end;

        local u148 = {};

        local function waiting(p149, p150, p151, p152) -- Line: 673
            -- upvalues: SoundService (ref), u148 (copy)
            local Sound = Instance.new("Sound");
            Sound.Name = p150;
            Sound.SoundId = "rbxassetid://" .. p151;
            Sound.Volume = p152;
            Sound.SoundGroup = SoundService:FindFirstChild("Sounds");
            Sound.Parent = p149:FindFirstChild("Head") or p149:FindFirstChild("HumanoidRootPart");
            table.insert(u148, Sound);

            return Sound;
        end;

        local u153 = {};
        local u154 = {};
        local u155 = {};

        local function cut(p156) -- Line: 656
            -- upvalues: u137 (copy), u146 (copy)
            for _, v in u137[p156] or {} do
                v:Stop(0);
            end;

            local v157 = p156:FindFirstChildOfClass("Humanoid");

            if v157 then
                v157 = v157:FindFirstChildOfClass("Animator");
            end;

            if not v157 then
                return;
            end;

            for _, v in v157:GetPlayingAnimationTracks() do
                if u146[v.Animation.AnimationId:match("%d+$") or ""] and (not v.IsPlaying or v.TimePosition > 0.15) then
                    v:Stop(0);
                end;
            end;
        end;

        for i, v in u132 do
            u153[i] = {};
            u154[i] = 1;
            local v158 = v;
            local v159 = i;

            for i2 = 1, u2.HitsToWin do
                local v160 = u153[v159];
                local v161 = waiting(v158, "ShadowBoxHit", u2.HitSound, u2.HitSoundVolume);
                table.insert(v160, v161);
                local _ = i2;
            end;

            u155[v159] = waiting(v158, "ShadowBoxLastHeart", u2.LastHeartSound, u2.LastHeartVolume);
        end;

        local u162 = {};

        for i, v in u132 do
            u162[i] = {};
            local v163 = v;
            local v164 = i;

            for i2, v2 in u2.ClothSounds do
                u162[v164][i2] = waiting(v163, "ShadowBoxCloth", v2.Id, v2.Volume * u2.ClothVolume);
            end;
        end;

        local function playCloth(p165, p166, p167) -- Line: 698
            -- upvalues: u162 (copy), u2 (ref)
            local v168 = u162[p165][p166];
            v168.Volume = u2.ClothSounds[p166].Volume * u2.ClothVolume * p167;
            v168.TimePosition = u2.ClothSounds[p166].Skip;
            v168:Play();
        end;

        local u169 = {};

        local function pickCloth(p170, p171, p172) -- Line: 705
            -- upvalues: u2 (ref), u169 (copy)
            local v173 = {};
            local v174 = {};

            for i = 1, #u2.ClothSounds do
                local v175;

                if i == u169[p171] then
                    v175 = i;
                else
                    table.insert(v173, i);

                    if p172[i] then
                        v175 = i;
                    else
                        table.insert(v174, i);
                        v175 = i;
                    end;
                end;
            end;

            if #v174 ~= 0 then
                v173 = v174;
            end;

            return v173[p170:NextInteger(1, #v173)];
        end;

        local u176 = {};
        local u177 = {};

        local function playFaded(u178, p179, p180, p181, u182) -- Line: 721
            -- upvalues: u177 (copy), u176 (copy), Linear (ref), Out (ref), TweenService (ref)
            if u177[u178] then
                u177[u178]:Cancel();
            end;

            local u183 = {};
            u176[u178] = u183;
            u178.Volume = p179;
            u178.TimePosition = p180;
            u178:Play();
            local PlaybackSpeed = u178.PlaybackSpeed;
            task.delay(math.max(0, p181 - p180) / PlaybackSpeed, function() -- Line: 731
                -- upvalues: u176 (ref), u178 (copy), u183 (copy), u177 (ref), u182 (copy), PlaybackSpeed (copy), Linear (ref), Out (ref), TweenService (ref)
                if u176[u178] == u183 and u178.Parent then
                    local v184 = TweenService:Create(u178, TweenInfo.new(u182 / PlaybackSpeed, Linear, Out), {
                        Volume = 0
                    });
                    v184:Play();
                    u177[u178] = v184;
                end;
            end);
        end;

        local function hitSound(p185, p186) -- Line: 737
            -- upvalues: u153 (copy), u154 (copy), u2 (ref), playFaded (copy)
            local v187 = u153[p185];
            local v188 = v187[u154[p185]];
            u154[p185] = u154[p185] % #v187 + 1;
            v188.PlaybackSpeed = Random.new(p186):NextNumber(u2.HitSoundPitch[1], u2.HitSoundPitch[2]);
            playFaded(v188, u2.HitSoundVolume, u2.HitSoundSkip, u2.HitSoundFadeAt, u2.HitSoundFade);
        end;

        local function refresh() -- Line: 745
            -- upvalues: u135 (copy), u131 (copy), u134 (copy)
            if not u135 then
                return;
            end;

            local Attribute = u131:GetAttribute("Phase");
            local Attribute2 = u131:GetAttribute("Attacker");

            if Attribute ~= "Choosing" or u131:GetAttribute("Ready" .. u134) then
                u135.done();

                return;
            end;

            local ready = u135.ready;
            local Attribute3 = u131:GetAttribute(Attribute2 == "A" and "BrokenB" or "BrokenA");
            ready((Attribute3 == nil or Attribute3 == "") and {} or string.split(Attribute3, ","), Attribute2 == u134 and "Attack" or "Defend", u131:GetAttribute("Exchange"));
        end;

        local u189 = {};
        local u190 = {};

        local function lastHeart(p191) -- Line: 760
            -- upvalues: u190 (copy), playFaded (copy), u155 (copy), u2 (ref)
            if u190[p191] then
                return;
            end;

            u190[p191] = true;
            playFaded(u155[p191], u2.LastHeartVolume, u2.LastHeartSkip, u2.LastHeartFadeAt, u2.LastHeartFade);
        end;

        local function hearts(p192) -- Line: 767
            -- upvalues: u133 (copy), u131 (copy), u189 (copy), u2 (ref), u190 (copy), playFaded (copy), u155 (copy)
            for i, v in u133 do
                local Attribute = u131:GetAttribute("Broken" .. i);
                local v193 = (Attribute == nil or Attribute == "") and {} or string.split(Attribute, ",");
                v.setBroken(v193, p192);

                if p192 and (#v193 > (u189[i] or 0) and (#v193 >= u2.HitsToWin and not u190[i])) then
                    u190[i] = true;
                    playFaded(u155[i], u2.LastHeartVolume, u2.LastHeartSkip, u2.LastHeartFadeAt, u2.LastHeartFade);
                end;

                u189[i] = #v193;
            end;
        end;

        refresh();
        hearts(false);

        for _, v in u133 do
            v.appear();
        end;

        for _, v in { "Phase", "Attacker", "ReadyA", "ReadyB" } do
            local AttributeChangedSignal = u131:GetAttributeChangedSignal(v);
            table.insert(u147, AttributeChangedSignal:Connect(refresh));
        end;

        for _, v in { "BrokenA", "BrokenB" } do
            local AttributeChangedSignal = u131:GetAttributeChangedSignal(v);
            table.insert(u147, AttributeChangedSignal:Connect(function() -- Line: 789
                -- upvalues: hearts (copy)
                hearts(true);
            end));
        end;

        local AttributeChangedSignal = u131:GetAttributeChangedSignal("Exchange");
        table.insert(u147, AttributeChangedSignal:Connect(function() -- Line: 793
            -- upvalues: u131 (copy), u2 (ref), u134 (copy), u5 (ref), pickCloth (copy), u169 (copy), u162 (copy), u133 (copy), cut (copy), u132 (copy), swapped (copy), u130 (ref), hitSound (copy), u190 (copy), playFaded (copy), u155 (copy), vignette (ref), PlayerGui (copy)
            local Attribute = u131:GetAttribute("Attacker");
            local u194 = Attribute == "A" and "B" or "A";
            local Attribute2 = u131:GetAttribute("Replay");
            local u195 = (Attribute2 == nil or Attribute2 == "") and {} or string.split(Attribute2, ",");
            local u196 = u131:GetAttribute("Exchange") or 0;
            local u197 = {
                A = u131:GetAttribute("PickA"),
                B = u131:GetAttribute("PickB")
            };
            local ReplaySpeed = u2.ReplaySpeed;

            local function seen(p198, p199) -- Line: 800
                -- upvalues: u134 (ref), Attribute (copy), u5 (ref)
                local v200;

                if u134 and p198 == u134 then
                    v200 = true;
                else
                    v200 = not u134 and p198 == Attribute;
                end;

                return v200 and p199 and p199 or u5[p199];
            end;

            local Random_new_ret = Random.new(u196);
            local u201 = {
                [Attribute] = {},
                [u194] = {}
            };

            local function cloth() -- Line: 806
                -- upvalues: pickCloth (ref), Random_new_ret (copy), Attribute (copy), u201 (copy), u194 (copy), u169 (ref), u162 (ref), u2 (ref)
                local v202 = pickCloth(Random_new_ret, Attribute, u201[Attribute]);
                local table_clone_ret = table.clone(u201[u194]);
                table_clone_ret[v202] = true;
                local v203 = pickCloth(Random_new_ret, u194, table_clone_ret);
                local v204 = u201[u194];
                u201[Attribute][v202] = true;
                v204[v203] = true;
                u169[Attribute] = v202;
                u169[u194] = v203;
                local v205 = u162[Attribute][v202];
                v205.Volume = u2.ClothSounds[v202].Volume * u2.ClothVolume * 1;
                v205.TimePosition = u2.ClothSounds[v202].Skip;
                v205:Play();
                local v206 = u162[u194][v203];
                v206.Volume = u2.ClothSounds[v203].Volume * u2.ClothVolume * u2.ClothHeadVolume;
                v206.TimePosition = u2.ClothSounds[v203].Skip;
                v206:Play();
            end;

            local function play(p207, p208, p209, p210, p211, p212) -- Line: 816
                -- upvalues: u133 (ref), Attribute (copy), cut (ref), u132 (ref), u194 (copy), u134 (ref), u5 (ref), swapped (ref)
                for i, v in u133 do
                    v.flashPick(i == Attribute and p207 and p207 or p208, p209, p210);
                end;

                cut(u132[Attribute]);
                cut(u132[u194]);
                local v213 = Attribute;
                local v214;

                if u134 and v213 == u134 then
                    v214 = true;
                else
                    v214 = not u134 and v213 == Attribute;
                end;

                local v215 = v214 and p207 and p207 or u5[p207];
                local v216 = u194;
                local v217;

                if u134 and v216 == u134 then
                    v217 = true;
                else
                    v217 = not u134 and v216 == Attribute;
                end;

                local v218 = v217 and p208 and p208 or u5[p208];

                if v215 ~= p207 then
                    swapped(u132[Attribute], "Point", v215, p211, p212);
                end;

                if v218 ~= p208 then
                    swapped(u132[u194], "Look", v218, p211, p212);
                end;
            end;

            for i, v in u195 do
                task.delay((i - 1) * u2.ReplayStep, function() -- Line: 831
                    -- upvalues: u130 (ref), u131 (ref), play (copy), v (copy), u2 (ref), ReplaySpeed (copy), cloth (copy), hitSound (ref), u194 (copy), u196 (copy), i (copy)
                    if not u130[u131] then
                        return;
                    end;

                    play(v, v, u2.ReplayHold, u2.ArrowTween / ReplaySpeed, ReplaySpeed, u2.ReplayFade);
                    cloth();
                    hitSound(u194, u196 * 10 + i);
                end);
            end;

            local u219 = u131:GetAttribute("Result") == "Hit";
            local u220 = u131:GetAttribute("Phase") == "Finale";
            local Attribute3 = u131:GetAttribute("Broken" .. u194);
            local u221 = (Attribute3 == nil or Attribute3 == "") and {} or string.split(Attribute3, ",");
            task.delay(#u195 * u2.ReplayStep, function() -- Line: 843
                -- upvalues: u130 (ref), u131 (ref), play (copy), u197 (copy), Attribute (copy), u194 (copy), u195 (copy), u2 (ref), cloth (copy), u219 (copy), hitSound (ref), u196 (copy), u220 (copy), u190 (ref), playFaded (ref), u155 (ref), u134 (ref), vignette (ref), PlayerGui (ref), u221 (copy), u133 (ref)
                if not u130[u131] then
                    return;
                end;

                play(u197[Attribute], u197[u194], nil, nil, 1, #u195 > 0 and u2.ReplayFade or u2.MoveFade);
                cloth();

                if u219 then
                    hitSound(u194, u196 * 10);
                end;

                if u219 and u220 then
                    local v222 = u194;

                    if not u190[v222] then
                        u190[v222] = true;
                        playFaded(u155[v222], u2.LastHeartVolume, u2.LastHeartSkip, u2.LastHeartFadeAt, u2.LastHeartFade);
                    end;
                end;

                if u219 and u134 then
                    vignette(u194 == u134 and u2.HitColor or u2.GoodColor, PlayerGui);
                end;

                if u219 then
                    local table_clone_ret = table.clone(u221);
                    table.insert(table_clone_ret, u197[u194]);
                    u133[u194].setBroken(table_clone_ret, true);
                end;
            end);
        end));
        table.insert(u147, RunService.RenderStepped:Connect(function() -- Line: 865
            -- upvalues: u131 (copy), u2 (ref), u133 (copy)
            local v223 = u131:GetAttribute("Phase") == "Choosing";
            local v224;

            if v223 then
                local v225 = ((u131:GetAttribute("Deadline") or 0) - workspace:GetServerTimeNow()) / u2.ChooseTime;
                v224 = math.clamp(v225, 0, 1);
            else
                v224 = v223;
            end;

            local Attribute = u131:GetAttribute("Attacker");

            for i, v in u133 do
                local v226;

                if v223 and (i == Attribute and v224) then
                    v226 = v224;
                else
                    v226 = nil;
                end;

                v.setTimer(v226);
            end;
        end));
        local u227 = nil;
        local u228 = nil;

        local function finish() -- Line: 875
            -- upvalues: u228 (ref), u227 (ref), u130 (ref), u131 (copy), u147 (copy), u133 (copy), u135 (copy), u137 (copy), u148 (copy)
            if u228 then
                return;
            end;

            u228 = true;

            if u227 then
                u227:Disconnect();
            end;

            u130[u131] = nil;

            for _, v in u147 do
                v:Disconnect();
            end;

            for _, v in u133 do
                v.destroy();
            end;

            if u135 then
                u135.destroy();
            end;

            for _, v in u137 do
                for _, v2 in v do
                    task.delay(2, function() -- Line: 895
                        -- upvalues: v2 (copy)
                        v2:Destroy();
                    end);
                end;
            end;

            for _, v in u148 do
                task.delay(math.max(3, v.TimeLength), function() -- Line: 901
                    -- upvalues: v (copy)
                    v:Destroy();
                end);
            end;
        end;

        u227 = u131.AncestryChanged:Connect(function() -- Line: 906
            -- upvalues: u131 (copy), finish (copy)
            if not u131:IsDescendantOf(game) then
                finish();
            end;
        end);

        if not u131:IsDescendantOf(game) then
            finish();
        end;
    end;

    return {
        CanRotate = true,

        StartupFunction = function(p229) -- Line: 918, Name: StartupFunction
            -- upvalues: visuals (copy)
            if p229.Bind then
                task.spawn(visuals, p229.Bind);
            end;
        end
    };
end;