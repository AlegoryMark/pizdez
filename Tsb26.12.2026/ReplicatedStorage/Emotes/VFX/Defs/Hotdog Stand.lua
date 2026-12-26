-- ModuleScript: Hotdog Stand
-- Path: ReplicatedStorage/Emotes/VFX/Defs/Hotdog Stand

-- Decompiled with Potassium's decompiler.

return function(p1) -- Line: 1
    local script = p1.script;
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local Debris = game:GetService("Debris");
    local TweenService = game:GetService("TweenService");
    local HttpService = game:GetService("HttpService");
    local u2 = script.RealAssets["Hotdog Stand"];
    local u3 = {
        SwapFrame = 30.5,
        HandedFrame = 31,
        PassTime = 0.12,
        WrapperFrame = 103,
        EatButtonText = "EAT",
        EatButtonSize = 1.25,
        EatButtonSide = 2.8,
        EatButtonHeight = 0.7,
        EatButtonTextSize = 0.68,
        EatButtonTransparency = 0.6,
        EatButtonHoverTransparency = 0.45,
        EatButtonTween = 0.35,
        GrowTime = 0.3,
        ShrinkTime = 0.18,
        TossVelocity = Vector3.new(9, 24, 8),
        TossSpin = Vector3.new(7, 3, 9),
        TossRest = 1.5,
        TossFade = 0.3,
        SeenFrame = { 89, 91, 93, 95, 98, 91 },
        EatButtonFont = Font.new("rbxasset://fonts/families/Balthazar.json", Enum.FontWeight.Bold)
    };

    local function animate(p4, p5) -- Line: 35
        -- upvalues: RunService (copy)
        local os_clock_ret = os.clock();

        while true do
            local v6 = (os.clock() - os_clock_ret) / p4;
            local math_min_ret = math.min(v6, 1);

            if p5(math_min_ret) == false then
                break;
            end;

            if math_min_ret < 1 then
                RunService.RenderStepped:Wait();
            end;

            if math_min_ret >= 1 then
                return;
            end;
        end;
    end;

    local function eachFrame(u7) -- Line: 48
        -- upvalues: HttpService (copy), RunService (copy)
        local u8 = "HotdogStand_" .. HttpService:GenerateGUID(false);
        RunService:BindToRenderStep(u8, Enum.RenderPriority.Last.Value, function() -- Line: 50
            -- upvalues: u7 (copy), RunService (ref), u8 (copy)
            if u7() then
                RunService:UnbindFromRenderStep(u8);
            end;
        end);
    end;

    local function getFrame(p9, p10) -- Line: 57
        if p9 then
            p9 = p9:FindFirstChildOfClass("Humanoid");
        end;

        for _, v in p9 and p9:GetPlayingAnimationTracks() or {} do
            if v.Animation and v.Animation.AnimationId == "rbxassetid://" .. tostring(p10) then
                return v.TimePosition * 60;
            end;
        end;
    end;

    local function getWrapper(p11) -- Line: 66
        for _, descendant in p11:GetDescendants() do
            if descendant.Name == "Packaging" and descendant:IsA("BasePart") then
                return descendant;
            end;
        end;
    end;

    local function linked(p12, p13) -- Line: 74
        local v14 = p12:FindFirstChild(p13);

        return v14 and (v14:IsA("ObjectValue") and v14.Value) or nil;
    end;

    local function hide(p15, p16, p17) -- Line: 79
        local v18 = p15:FindFirstChild("Right Arm");

        for _, descendant in p16:GetDescendants() do
            if descendant:IsA("MeshPart") then
                descendant.LocalTransparencyModifier = p17 and 1 or (v18 and (v18.LocalTransparencyModifier or 0) or 0);
            end;
        end;
    end;

    local function sellerHotdogs(u19, u20, u21) -- Line: 88
        -- upvalues: getFrame (copy), u3 (copy), u2 (copy), hide (copy), HttpService (copy), RunService (copy)
        local function u24() -- Line: 89
            -- upvalues: u20 (copy), u21 (copy), getFrame (ref), u19 (copy), u3 (ref), u2 (ref), hide (ref)
            if not u20:IsDescendantOf(game) then
                return true;
            end;

            local v22 = false;

            for i, v in u21 do
                local v23 = getFrame(u19, v);

                if v23 and (u3.SwapFrame <= v23 and v23 < u3.SeenFrame[i]) then
                    v22 = true;
                end;
            end;

            for _, child in u19:GetChildren() do
                if child:IsA("Model") and u2.Hotdogs:FindFirstChild(child.Name) then
                    hide(u19, child, v22);
                end;
            end;
        end;

        local u25 = "HotdogStand_" .. HttpService:GenerateGUID(false);
        RunService:BindToRenderStep(u25, Enum.RenderPriority.Last.Value, function() -- Line: 50
            -- upvalues: u24 (copy), RunService (ref), u25 (copy)
            if u24() then
                RunService:UnbindFromRenderStep(u25);
            end;
        end);
    end;

    local function passHotdog(u26, u27, u28) -- Line: 108
        -- upvalues: getWrapper (copy), getFrame (copy), u3 (copy), hide (copy), TweenService (copy), HttpService (copy), RunService (copy)
        local u29 = u26:FindFirstChild("Right Arm");
        local PrimaryPart = u27.PrimaryPart;
        local u30 = getWrapper(u27);
        local HotdogJoint = u27:FindFirstChild("HotdogJoint");
        local u31 = HotdogJoint and (HotdogJoint:IsA("ObjectValue") and HotdogJoint.Value) or nil;
        local HotdogSeller = u27:FindFirstChild("HotdogSeller");
        local u32 = HotdogSeller and (HotdogSeller:IsA("ObjectValue") and HotdogSeller.Value) or nil;
        local HotdogSellerHotdog = u27:FindFirstChild("HotdogSellerHotdog");
        local u33 = HotdogSellerHotdog and (HotdogSellerHotdog:IsA("ObjectValue") and HotdogSellerHotdog.Value) or nil;
        local Attribute = u27:GetAttribute("GiveAnimation");

        if not (u29 and (PrimaryPart and (u31 and (u30 and (u32 and Attribute))))) then
            return;
        end;

        local C0 = u31.C0;
        local u34 = nil;
        local u35 = nil;
        local u36 = nil;

        local function u43() -- Line: 117
            -- upvalues: PrimaryPart (copy), u31 (copy), getFrame (ref), u32 (copy), Attribute (copy), u26 (copy), u28 (copy), u35 (ref), u3 (ref), u33 (copy), u34 (ref), hide (ref), u27 (copy), u29 (copy), C0 (copy), u36 (ref), u30 (copy), TweenService (ref)
            if not (PrimaryPart:IsDescendantOf(workspace) and u31.Parent) then
                return true;
            end;

            local v37 = getFrame(u32, Attribute);
            local v38 = getFrame(u26, u28);

            if not u35 then
                if v37 and v37 < u3.SwapFrame then
                    local v39 = u33 and u33.PrimaryPart;
                    u34 = v39 and v39.CFrame or u34;
                elseif u34 then
                    u35 = u34;
                elseif v38 and u3.HandedFrame <= v38 then
                    hide(u26, u27, false);

                    return true;
                end;

                hide(u26, u27, not u35);

                if not u35 then
                    return;
                end;
            end;

            local v40 = (u29.CFrame * u31.C0):ToObjectSpace(PrimaryPart.CFrame);
            local v41 = u29.CFrame * C0 * v40;

            if not u36 then
                if v38 and v38 < u3.HandedFrame then
                    u31.C0 = u29.CFrame:ToObjectSpace(u35) * v40:Inverse();

                    return;
                end;

                u36 = os.clock();

                if u35.UpVector:Dot(v41.UpVector) < 0 then
                    local CFrame_new_ret = CFrame.new(PrimaryPart.CFrame:PointToObjectSpace(u30.Position));
                    u35 = u35 * CFrame_new_ret * CFrame.Angles(0, 0, 3.141592653589793) * CFrame_new_ret:Inverse();
                end;
            end;

            local v42 = (os.clock() - u36) / u3.PassTime;

            if v42 >= 1 then
                u31.C0 = C0;

                return true;
            end;

            local Value = TweenService:GetValue(v42, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
            u31.C0 = u29.CFrame:ToObjectSpace(u35:Lerp(v41, Value)) * v40:Inverse();
        end;

        local u44 = "HotdogStand_" .. HttpService:GenerateGUID(false);
        RunService:BindToRenderStep(u44, Enum.RenderPriority.Last.Value, function() -- Line: 50
            -- upvalues: u43 (copy), RunService (ref), u44 (copy)
            if u43() then
                RunService:UnbindFromRenderStep(u44);
            end;
        end);
    end;

    local function standVisuals(p45, u46) -- Line: 161
        -- upvalues: u2 (copy), animate (copy), u3 (copy), TweenService (copy)
        local Stand = u2.Stand;
        local Attribute = Stand:GetAttribute("Offset");
        local Y = Stand.PrimaryPart.Size.Y;
        local Scale = Stand:GetScale();
        local HumanoidRootPart = p45:FindFirstChild("HumanoidRootPart");
        local u47;

        if HumanoidRootPart then
            u47 = p45:WaitForChild("Hotdog Stand", 5);
        else
            u47 = HumanoidRootPart;
        end;

        local u48;

        if u47 then
            u48 = HumanoidRootPart:WaitForChild("Hotdog Stand", 5);
        else
            u48 = u47;
        end;

        if not u48 then
            return;
        end;

        local function sink(p49) -- Line: 170
            -- upvalues: Y (copy)
            return CFrame.new(0, -Y / 2 * (1 - p49), 0);
        end;

        animate(u3.GrowTime, function(p50) -- Line: 174
            -- upvalues: u46 (copy), u47 (copy), TweenService (ref), Scale (copy), u48 (copy), Attribute (copy), Y (copy)
            if not (u46:IsDescendantOf(game) and u47.PrimaryPart) then
                return false;
            end;

            local v51;

            if p50 < 1 then
                local Value = TweenService:GetValue(p50, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
                v51 = math.max(Value, 0.05) or 1;
            else
                v51 = 1;
            end;

            u47:ScaleTo(Scale * v51);
            u48.C0 = Attribute * CFrame.new(0, -Y / 2 * (1 - v51), 0);
        end);

        if u46:IsDescendantOf(game) then
            u46.AncestryChanged:Wait();
        end;

        if not p45:IsDescendantOf(game) then
            return;
        end;

        local u52 = Stand:Clone();
        u52.PrimaryPart.Anchored = true;
        local u53 = HumanoidRootPart.CFrame * Attribute;
        u52:PivotTo(u53);
        u52.Parent = workspace.Thrown;
        animate(u3.ShrinkTime, function(p54) -- Line: 194
            -- upvalues: TweenService (ref), u52 (copy), Scale (copy), u53 (copy), Y (copy)
            local v55 = 1 - TweenService:GetValue(p54, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            local math_max_ret = math.max(v55, 0.05);
            u52:ScaleTo(Scale * math_max_ret);
            u52:PivotTo(u53 * CFrame.new(0, -Y / 2 * (1 - math_max_ret), 0));
        end);
        u52:Destroy();
    end;

    local function eatButton(p56, u57) -- Line: 202
        -- upvalues: u3 (copy), TweenService (copy), Debris (copy), Players (copy)
        local HumanoidRootPart = p56:FindFirstChild("HumanoidRootPart");
        local Eat = u57:WaitForChild("Eat", 5);

        if not (HumanoidRootPart and (Eat and u57:IsDescendantOf(game))) then
            return;
        end;

        local Vector3_new_ret = Vector3.new(0, u3.EatButtonHeight, 0);
        local Vector3_new_ret2 = Vector3.new(-u3.EatButtonSide, u3.EatButtonHeight, 0);
        local u58 = true;

        local function tween(p59, p60, p61) -- Line: 210
            -- upvalues: u58 (ref), TweenService (ref)
            local v62 = TweenService:Create(p59, TweenInfo.new(p60, Enum.EasingStyle.Quad, u58 and Enum.EasingDirection.Out or Enum.EasingDirection.In), p61);
            v62:Play();

            return v62;
        end;

        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "HotdogEatButton";
        BillboardGui.Adornee = HumanoidRootPart;
        BillboardGui.Size = UDim2.fromScale(u3.EatButtonSize, u3.EatButtonSize);
        BillboardGui.StudsOffset = Vector3_new_ret;
        BillboardGui.LightInfluence = 0;
        BillboardGui.Active = true;
        BillboardGui.ResetOnSpawn = false;
        local TextButton = Instance.new("TextButton");
        local Vector2_new_ret = Vector2.new(0.5, 0.5);
        local UDim2_fromScale_ret = UDim2.fromScale(0.5, 0.5);
        TextButton.AnchorPoint = Vector2_new_ret;
        TextButton.Position = UDim2_fromScale_ret;
        TextButton.Size = UDim2.fromScale(1, 1);
        TextButton.BackgroundColor3 = Color3.new(0, 0, 0);
        TextButton.BackgroundTransparency = 1;
        TextButton.AutoButtonColor = false;
        TextButton.Text = "";
        local UICorner = Instance.new("UICorner");
        UICorner.CornerRadius = UDim.new(0.5, 0);
        UICorner.Parent = TextButton;
        local UIScale = Instance.new("UIScale");
        UIScale.Scale = 0.3;
        UIScale.Parent = TextButton;
        local TextLabel = Instance.new("TextLabel");
        local Vector2_new_ret2 = Vector2.new(0.5, 0.5);
        local UDim2_fromScale_ret2 = UDim2.fromScale(0.5, 0.5);
        TextLabel.AnchorPoint = Vector2_new_ret2;
        TextLabel.Position = UDim2_fromScale_ret2;
        TextLabel.Size = UDim2.fromScale(u3.EatButtonTextSize, u3.EatButtonTextSize);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = u3.EatButtonFont;
        TextLabel.Text = u3.EatButtonText;
        TextLabel.TextScaled = true;
        TextLabel.TextColor3 = Color3.new(1, 1, 1);
        TextLabel.TextTransparency = 1;
        TextLabel.Parent = TextButton;
        TextButton.Parent = BillboardGui;
        TextButton.MouseEnter:Connect(function() -- Line: 248
            -- upvalues: u58 (ref), tween (copy), TextButton (copy), u3 (ref)
            if u58 then
                tween(TextButton, 0.12, {
                    BackgroundTransparency = u3.EatButtonHoverTransparency
                });
            end;
        end);
        TextButton.MouseLeave:Connect(function() -- Line: 253
            -- upvalues: u58 (ref), tween (copy), TextButton (copy), u3 (ref)
            if u58 then
                tween(TextButton, 0.12, {
                    BackgroundTransparency = u3.EatButtonTransparency
                });
            end;
        end);
        TextButton.Activated:Connect(function() -- Line: 258
            -- upvalues: u58 (ref), UIScale (copy), tween (copy), Eat (copy)
            if not u58 then
                return;
            end;

            UIScale.Scale = 0.85;
            tween(UIScale, 0.18, {
                Scale = 1
            });
            Eat:FireServer();
        end);
        local u63 = nil;
        u63 = u57.AncestryChanged:Connect(function() -- Line: 267
            -- upvalues: u57 (copy), u63 (ref), u58 (ref), BillboardGui (copy), tween (copy), u3 (ref), Vector3_new_ret (copy), UIScale (copy), TextLabel (copy), TextButton (copy), Debris (ref)
            if u57:IsDescendantOf(game) then
                return;
            end;

            u63:Disconnect();
            u58 = false;
            BillboardGui.Active = false;
            tween(BillboardGui, u3.EatButtonTween, {
                StudsOffset = Vector3_new_ret
            });
            tween(UIScale, u3.EatButtonTween, {
                Scale = 0.3
            });
            tween(TextLabel, u3.EatButtonTween, {
                TextTransparency = 1
            });
            tween(TextButton, u3.EatButtonTween, {
                BackgroundTransparency = 1
            });
            Debris:AddItem(BillboardGui, u3.EatButtonTween);
        end);
        BillboardGui.Parent = Players.LocalPlayer.PlayerGui;
        tween(BillboardGui, u3.EatButtonTween, {
            StudsOffset = Vector3_new_ret2
        });
        tween(UIScale, u3.EatButtonTween, {
            Scale = 1
        });
        tween(TextLabel, u3.EatButtonTween, {
            TextTransparency = 0
        });
        tween(TextButton, u3.EatButtonTween, {
            BackgroundTransparency = u3.EatButtonTransparency
        });
    end;

    local function wrapperVisuals(p64, p65, p66) -- Line: 288
        -- upvalues: getWrapper (copy), RunService (copy), u3 (copy), TweenService (copy), Debris (copy)
        local HumanoidRootPart = p64:FindFirstChild("HumanoidRootPart");
        local v67 = getWrapper(p65);

        if not (HumanoidRootPart and (v67 and p66)) then
            return;
        end;

        local v68 = os.clock() + 3;

        while true do
            RunService.PostSimulation:Wait();

            if not (p65:IsDescendantOf(workspace) and (p66.IsPlaying and v68 >= os.clock())) then
                break;
            end;

            if p66.TimePosition >= u3.WrapperFrame / 60 then
                local v69 = v67:Clone();
                v69.Name = "HotdogWrapper";
                v69.Transparency = 0;
                v69.Massless = false;
                v69.CanCollide = true;
                v69.CollisionGroup = "untouchable";
                v69.Parent = workspace.Thrown;
                v69.AssemblyLinearVelocity = HumanoidRootPart.CFrame:VectorToWorldSpace(u3.TossVelocity);
                v69.AssemblyAngularVelocity = HumanoidRootPart.CFrame:VectorToWorldSpace(u3.TossSpin);
                v67.Transparency = 1;
                task.wait(u3.TossRest);
                TweenService:Create(v69, TweenInfo.new(u3.TossFade), {
                    Transparency = 1
                }):Play();
                Debris:AddItem(v69, u3.TossFade + 0.1);

                return;
            end;
        end;
    end;

    local u70 = false;

    return {
        CanRotate = true,

        Watch = function() -- Line: 317, Name: watch
            -- upvalues: u70 (ref), RunService (copy), u2 (copy)
            if u70 or not RunService:IsClient() then
                return;
            end;

            u70 = true;
            task.spawn(function() -- Line: 322
                -- upvalues: u2 (ref)
                pcall(function() -- Line: 323
                    -- upvalues: u2 (ref)
                    local v71 = { u2 };
                    game:GetService("ContentProvider"):PreloadAsync(v71);
                end);
            end);
        end,

        StartupFunction = function(p72) -- Line: 332, Name: StartupFunction
            -- upvalues: eatButton (copy), wrapperVisuals (copy), passHotdog (copy), getFrame (copy), u3 (copy), u2 (copy), hide (copy), HttpService (copy), RunService (copy), standVisuals (copy)
            local Char = p72.Char;
            local Bind = p72.Bind;
            local RealAnim = p72.RealAnim;

            if not (Char and (Bind and Bind:IsDescendantOf(game))) then
                return;
            end;

            local Attribute = Bind:GetAttribute("HotdogMode");

            if Attribute == "Button" then
                task.spawn(eatButton, Char, Bind);

                return;
            end;

            if Attribute == "Eat" then
                task.spawn(wrapperVisuals, Char, Bind, RealAnim);

                return;
            end;

            if Attribute ~= "Pass" then
                if Attribute == "Seller" then
                    local u73 = {};

                    for i in string.gmatch(Bind:GetAttribute("GiveAnimations") or "", "%d+") do
                        table.insert(u73, i);
                    end;

                    local function u76() -- Line: 89
                        -- upvalues: Bind (copy), u73 (copy), getFrame (ref), Char (copy), u3 (ref), u2 (ref), hide (ref)
                        if not Bind:IsDescendantOf(game) then
                            return true;
                        end;

                        local v74 = false;

                        for i, v in u73 do
                            local v75 = getFrame(Char, v);

                            if v75 and (u3.SwapFrame <= v75 and v75 < u3.SeenFrame[i]) then
                                v74 = true;
                            end;
                        end;

                        for _, child in Char:GetChildren() do
                            if child:IsA("Model") and u2.Hotdogs:FindFirstChild(child.Name) then
                                hide(Char, child, v74);
                            end;
                        end;
                    end;

                    local u77 = "HotdogStand_" .. HttpService:GenerateGUID(false);
                    RunService:BindToRenderStep(u77, Enum.RenderPriority.Last.Value, function() -- Line: 50
                        -- upvalues: u76 (copy), RunService (ref), u77 (copy)
                        if u76() then
                            RunService:UnbindFromRenderStep(u77);
                        end;
                    end);
                    task.spawn(standVisuals, Char, Bind);
                end;

                return;
            end;

            local v78 = RealAnim and RealAnim.Animation and RealAnim.Animation.AnimationId:match("%d+");
            passHotdog(Char, Bind, v78);
        end
    };
end;