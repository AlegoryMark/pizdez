-- ModuleScript: DynamicThumbstick
-- Path: Players/Justice_Coder/PlayerScripts/PlayerModule/ControlModule/DynamicThumbstick

-- Decompiled with Potassium's decompiler.

local Value = Enum.ContextActionPriority.High.Value;
local u1 = { 0.10999999999999999, 0.30000000000000004, 0.4, 0.5, 0.6, 0.7, 0.75 };
local u2 = #u1;
local TweenInfo_new_ret = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;

if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait();
    LocalPlayer = Players.LocalPlayer;
end;

local BaseCharacterController = require(script.Parent:WaitForChild("BaseCharacterController"));
local u3 = setmetatable({}, BaseCharacterController);
u3.__index = u3;

function u3.new() -- Line: 45
    -- upvalues: BaseCharacterController (copy), u3 (copy)
    local v4 = BaseCharacterController.new();
    local v5 = setmetatable(v4, u3);
    v5.moveTouchObject = nil;
    v5.moveTouchLockedIn = false;
    v5.moveTouchFirstChanged = false;
    v5.moveTouchStartPosition = nil;
    v5.startImage = nil;
    v5.endImage = nil;
    v5.middleImages = {};
    v5.startImageFadeTween = nil;
    v5.endImageFadeTween = nil;
    v5.middleImageFadeTweens = {};
    v5.isFirstTouch = true;
    v5.thumbstickFrame = nil;
    v5.onRenderSteppedConn = nil;
    v5.fadeInAndOutBalance = 0.5;
    v5.fadeInAndOutHalfDuration = 0.3;
    v5.hasFadedBackgroundInPortrait = false;
    v5.hasFadedBackgroundInLandscape = false;
    v5.tweenInAlphaStart = nil;
    v5.tweenOutAlphaStart = nil;

    return v5;
end;

function u3.GetIsJumping(p6) -- Line: 80
    local isJumping = p6.isJumping;
    p6.isJumping = false;

    return isJumping;
end;

function u3.Enable(p7: table, p8: boolean?, p9: any) -- Line: 86
    -- upvalues: ContextActionService (copy)
    if p8 == nil then
        return false;
    end;

    local v10 = p8 and true or false;

    if p7.enabled == v10 then
        return true;
    end;

    if v10 then
        if not p7.thumbstickFrame then
            p7:Create(p9);
        end;

        p7:BindContextActions();
    else
        ContextActionService:UnbindAction("DynamicThumbstickAction");
        p7:OnInputEnded();
    end;

    p7.enabled = v10;
    p7.thumbstickFrame.Visible = v10;

    return nil;
end;

function u3.OnInputEnded(p11) -- Line: 110
    p11.moveTouchObject = nil;
    p11.moveVector = Vector3.new(0, 0, 0);
    p11:FadeThumbstick(false);
end;

function u3.FadeThumbstick(p12: table, p13: boolean?) -- Line: 116
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), u1 (copy)
    if not p13 and p12.moveTouchObject then
        return;
    end;

    if p12.isFirstTouch then
        return;
    end;

    if p12.startImageFadeTween then
        p12.startImageFadeTween:Cancel();
    end;

    if p12.endImageFadeTween then
        p12.endImageFadeTween:Cancel();
    end;

    for i = 1, #p12.middleImages do
        local v14;

        if p12.middleImageFadeTweens[i] then
            p12.middleImageFadeTweens[i]:Cancel();
            v14 = i;
        else
            v14 = i;
        end;
    end;

    if p13 then
        p12.startImageFadeTween = TweenService:Create(p12.startImage, TweenInfo_new_ret, {
            ImageTransparency = 0
        });
        p12.startImageFadeTween:Play();
        p12.endImageFadeTween = TweenService:Create(p12.endImage, TweenInfo_new_ret, {
            ImageTransparency = 0.2
        });
        p12.endImageFadeTween:Play();

        for i = 1, #p12.middleImages do
            p12.middleImageFadeTweens[i] = TweenService:Create(p12.middleImages[i], TweenInfo_new_ret, {
                ImageTransparency = u1[i]
            });
            p12.middleImageFadeTweens[i]:Play();
            local _ = i;
        end;

        return;
    end;

    p12.startImageFadeTween = TweenService:Create(p12.startImage, TweenInfo_new_ret, {
        ImageTransparency = 1
    });
    p12.startImageFadeTween:Play();
    p12.endImageFadeTween = TweenService:Create(p12.endImage, TweenInfo_new_ret, {
        ImageTransparency = 1
    });
    p12.endImageFadeTween:Play();

    for i = 1, #p12.middleImages do
        p12.middleImageFadeTweens[i] = TweenService:Create(p12.middleImages[i], TweenInfo_new_ret, {
            ImageTransparency = 1
        });
        p12.middleImageFadeTweens[i]:Play();
        local _ = i;
    end;
end;

function u3.FadeThumbstickFrame(p15: table, p16: number, p17: number) -- Line: 159
    p15.fadeInAndOutHalfDuration = p16 * 0.5;
    p15.fadeInAndOutBalance = p17;
    p15.tweenInAlphaStart = tick();
end;

function u3.InputInFrame(p18: table, p19: userdata) -- Line: 165
    local AbsolutePosition = p18.thumbstickFrame.AbsolutePosition;
    local v20 = AbsolutePosition + p18.thumbstickFrame.AbsoluteSize;
    local Position = p19.Position;

    return Position.X >= AbsolutePosition.X and (Position.Y >= AbsolutePosition.Y and (Position.X <= v20.X and Position.Y <= v20.Y));
end;

function u3.DoFadeInBackground(p21) -- Line: 177
    -- upvalues: LocalPlayer (ref)
    local v22 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    local v23 = false;

    if v22 then
        if v22.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft or v22.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight then
            v23 = p21.hasFadedBackgroundInLandscape;
            p21.hasFadedBackgroundInLandscape = true;
        elseif v22.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait then
            v23 = p21.hasFadedBackgroundInPortrait;
            p21.hasFadedBackgroundInPortrait = true;
        end;
    end;

    if not v23 then
        p21.fadeInAndOutHalfDuration = 0.3;
        p21.fadeInAndOutBalance = 0.5;
        p21.tweenInAlphaStart = tick();
    end;
end;

function u3.DoMove(p24: table, p25: vector) -- Line: 200
    local v26;

    if p25.Magnitude < p24.radiusOfDeadZone then
        v26 = Vector3.new(0, 0, 0);
    else
        local v27 = p25.Unit * (1 - math.max(0, (p24.radiusOfMaxSpeed - p25.Magnitude) / p24.radiusOfMaxSpeed));
        v26 = Vector3.new(v27.X, 0, v27.Y);
    end;

    p24.moveVector = v26;
end;

function u3.LayoutMiddleImages(p28: table, p29: vector, p30: vector) -- Line: 218
    -- upvalues: u2 (copy)
    local v31 = p28.thumbstickSize / 2 + p28.middleSize;
    local v32 = p30 - p29;
    local v33 = v32.Magnitude - p28.thumbstickRingSize / 2 - p28.middleSize;
    local Unit = v32.Unit;
    local middleSpacing = p28.middleSpacing;

    if p28.middleSpacing * u2 < v33 then
        middleSpacing = v33 / u2;
    end;

    for i = 1, u2 do
        local v34 = p28.middleImages[i];
        local v35 = v31 + middleSpacing * (i - 1);
        local v36;

        if v31 + middleSpacing * (i - 2) < v33 then
            local v37 = p30 - Unit * v35;
            local math_clamp_ret = math.clamp(1 - (v35 - v33) / middleSpacing, 0, 1);
            v34.Visible = true;
            v34.Position = UDim2.new(0, v37.X, 0, v37.Y);
            v34.Size = UDim2.new(0, p28.middleSize * math_clamp_ret, 0, p28.middleSize * math_clamp_ret);
            v36 = i;
        else
            v34.Visible = false;
            v36 = i;
        end;
    end;
end;

function u3.MoveStick(p38, p39) -- Line: 249
    local v40 = Vector2.new(p38.moveTouchStartPosition.X, p38.moveTouchStartPosition.Y) - p38.thumbstickFrame.AbsolutePosition;
    local v41 = Vector2.new(p39.X, p39.Y) - p38.thumbstickFrame.AbsolutePosition;
    p38.endImage.Position = UDim2.new(0, v41.X, 0, v41.Y);
    p38:LayoutMiddleImages(v40, v41);
end;

function u3.BindContextActions(u42) -- Line: 257
    -- upvalues: TweenService (copy), ContextActionService (copy), Value (copy)
    local function inputBegan(p43) -- Line: 258
        -- upvalues: u42 (copy), TweenService (ref)
        if u42.moveTouchObject then
            return Enum.ContextActionResult.Pass;
        end;

        if not u42:InputInFrame(p43) then
            return Enum.ContextActionResult.Pass;
        end;

        if u42.isFirstTouch then
            u42.isFirstTouch = false;
            local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0);
            TweenService:Create(u42.startImage, TweenInfo_new_ret2, {
                Size = UDim2.new(0, 0, 0, 0)
            }):Play();
            TweenService:Create(u42.endImage, TweenInfo_new_ret2, {
                Size = UDim2.new(0, u42.thumbstickSize, 0, u42.thumbstickSize),
                ImageColor3 = Color3.new(0, 0, 0)
            }):Play();
        end;

        u42.moveTouchLockedIn = false;
        u42.moveTouchObject = p43;
        u42.moveTouchStartPosition = p43.Position;
        u42.moveTouchFirstChanged = true;
        u42:DoFadeInBackground();

        return Enum.ContextActionResult.Pass;
    end;

    local function inputChanged(p44: userdata) -- Line: 290
        -- upvalues: u42 (copy)
        if p44 ~= u42.moveTouchObject then
            return Enum.ContextActionResult.Pass;
        end;

        if u42.moveTouchFirstChanged then
            u42.moveTouchFirstChanged = false;
            local Vector2_new_ret = Vector2.new(p44.Position.X - u42.thumbstickFrame.AbsolutePosition.X, p44.Position.Y - u42.thumbstickFrame.AbsolutePosition.Y);
            u42.startImage.Visible = true;
            u42.startImage.Position = UDim2.new(0, Vector2_new_ret.X, 0, Vector2_new_ret.Y);
            u42.endImage.Visible = true;
            u42.endImage.Position = u42.startImage.Position;
            u42:FadeThumbstick(true);
            u42:MoveStick(p44.Position);
        end;

        u42.moveTouchLockedIn = true;
        local Vector2_new_ret = Vector2.new(p44.Position.X - u42.moveTouchStartPosition.X, p44.Position.Y - u42.moveTouchStartPosition.Y);

        if math.abs(Vector2_new_ret.X) > 0 or math.abs(Vector2_new_ret.Y) > 0 then
            u42:DoMove(Vector2_new_ret);
            u42:MoveStick(p44.Position);
        end;

        return Enum.ContextActionResult.Sink;
    end;

    local function inputEnded(p45) -- Line: 323
        -- upvalues: u42 (copy)
        if p45 == u42.moveTouchObject then
            u42:OnInputEnded();

            if u42.moveTouchLockedIn then
                return Enum.ContextActionResult.Sink;
            end;
        end;

        return Enum.ContextActionResult.Pass;
    end;

    ContextActionService:BindActionAtPriority("DynamicThumbstickAction", function(p46, p47, p48) -- Line: 333, Name: handleInput
        -- upvalues: inputBegan (copy), inputChanged (copy), u42 (copy)
        if p47 == Enum.UserInputState.Begin then
            return inputBegan(p48);
        end;

        if p47 == Enum.UserInputState.Change then
            return inputChanged(p48);
        end;

        if p47 == Enum.UserInputState.End then
            if p48 == u42.moveTouchObject then
                u42:OnInputEnded();

                if u42.moveTouchLockedIn then
                    return Enum.ContextActionResult.Sink;
                end;
            end;

            return Enum.ContextActionResult.Pass;
        end;

        if p47 == Enum.UserInputState.Cancel then
            u42:OnInputEnded();
        end;
    end, false, Value, Enum.UserInputType.Touch);
end;

function u3.Create(u49: table, p50: userdata) -- Line: 353
    -- upvalues: u2 (copy), u1 (copy), RunService (copy), UserInputService (copy), GuiService (copy), LocalPlayer (ref)
    if u49.thumbstickFrame then
        u49.thumbstickFrame:Destroy();
        u49.thumbstickFrame = nil;

        if u49.onRenderSteppedConn then
            u49.onRenderSteppedConn:Disconnect();
            u49.onRenderSteppedConn = nil;
        end;
    end;

    u49.thumbstickSize = 45;
    u49.thumbstickRingSize = 20;
    u49.middleSize = 10;
    u49.middleSpacing = u49.middleSize + 4;
    u49.radiusOfDeadZone = 2;
    u49.radiusOfMaxSpeed = 20;
    local AbsoluteSize = p50.AbsoluteSize;

    if math.min(AbsoluteSize.X, AbsoluteSize.Y) > 500 then
        u49.thumbstickSize = u49.thumbstickSize * 2;
        u49.thumbstickRingSize = u49.thumbstickRingSize * 2;
        u49.middleSize = u49.middleSize * 2;
        u49.middleSpacing = u49.middleSpacing * 2;
        u49.radiusOfDeadZone = u49.radiusOfDeadZone * 2;
        u49.radiusOfMaxSpeed = u49.radiusOfMaxSpeed * 2;
    end;

    u49.thumbstickFrame = Instance.new("Frame");
    u49.thumbstickFrame.BorderSizePixel = 0;
    u49.thumbstickFrame.Name = "DynamicThumbstickFrame";
    u49.thumbstickFrame.Visible = false;
    u49.thumbstickFrame.BackgroundTransparency = 1;
    u49.thumbstickFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0);
    u49.thumbstickFrame.Active = false;
    u49.thumbstickFrame.Size = UDim2.new(0.4, 0, 0.6666666666666666, 0);
    u49.thumbstickFrame.Position = UDim2.new(0, 0, 0.3333333333333333, 0);
    u49.startImage = Instance.new("ImageLabel");
    u49.startImage.Name = "ThumbstickStart";
    u49.startImage.Visible = true;
    u49.startImage.BackgroundTransparency = 1;
    u49.startImage.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    u49.startImage.ImageRectOffset = Vector2.new(1, 1);
    u49.startImage.ImageRectSize = Vector2.new(144, 144);
    u49.startImage.ImageColor3 = Color3.new(0, 0, 0);
    u49.startImage.AnchorPoint = Vector2.new(0.5, 0.5);
    u49.startImage.Position = UDim2.new(0, u49.thumbstickRingSize * 3.3, 1, -u49.thumbstickRingSize * 2.8);
    u49.startImage.Size = UDim2.new(0, u49.thumbstickRingSize * 3.7, 0, u49.thumbstickRingSize * 3.7);
    u49.startImage.ZIndex = 10;
    u49.startImage.Parent = u49.thumbstickFrame;
    u49.endImage = Instance.new("ImageLabel");
    u49.endImage.Name = "ThumbstickEnd";
    u49.endImage.Visible = true;
    u49.endImage.BackgroundTransparency = 1;
    u49.endImage.Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
    u49.endImage.ImageRectOffset = Vector2.new(1, 1);
    u49.endImage.ImageRectSize = Vector2.new(144, 144);
    u49.endImage.AnchorPoint = Vector2.new(0.5, 0.5);
    u49.endImage.Position = u49.startImage.Position;
    u49.endImage.Size = UDim2.new(0, u49.thumbstickSize * 0.8, 0, u49.thumbstickSize * 0.8);
    u49.endImage.ZIndex = 10;
    u49.endImage.Parent = u49.thumbstickFrame;

    local function layoutThumbstickFrame(p51) -- Line: 381
        -- upvalues: u49 (copy)
        if p51 then
            u49.thumbstickFrame.Size = UDim2.new(1, 0, 0.4, 0);
            u49.thumbstickFrame.Position = UDim2.new(0, 0, 0.6, 0);

            return;
        end;

        u49.thumbstickFrame.Size = UDim2.new(0.4, 0, 0.6666666666666666, 0);
        u49.thumbstickFrame.Position = UDim2.new(0, 0, 0.3333333333333333, 0);
    end;

    for i = 1, u2 do
        u49.middleImages[i] = Instance.new("ImageLabel");
        u49.middleImages[i].Name = "ThumbstickMiddle";
        u49.middleImages[i].Visible = false;
        u49.middleImages[i].BackgroundTransparency = 1;
        u49.middleImages[i].Image = "rbxasset://textures/ui/Input/TouchControlsSheetV2.png";
        u49.middleImages[i].ImageRectOffset = Vector2.new(1, 1);
        u49.middleImages[i].ImageRectSize = Vector2.new(144, 144);
        u49.middleImages[i].ImageTransparency = u1[i];
        u49.middleImages[i].AnchorPoint = Vector2.new(0.5, 0.5);
        u49.middleImages[i].ZIndex = 9;
        u49.middleImages[i].Parent = u49.thumbstickFrame;
        local _ = i;
    end;

    local u52 = nil;

    local function onCurrentCameraChanged() -- Line: 442
        -- upvalues: u52 (ref), layoutThumbstickFrame (copy)
        if u52 then
            u52:Disconnect();
            u52 = nil;
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            local function onViewportSizeChanged() -- Line: 449
                -- upvalues: workspace_CurrentCamera (copy), layoutThumbstickFrame (ref)
                local ViewportSize = workspace_CurrentCamera.ViewportSize;
                layoutThumbstickFrame(ViewportSize.X < ViewportSize.Y);
            end;

            u52 = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(onViewportSizeChanged);
            local ViewportSize = workspace_CurrentCamera.ViewportSize;
            layoutThumbstickFrame(ViewportSize.X < ViewportSize.Y);
        end;
    end;

    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(onCurrentCameraChanged);

    if workspace.CurrentCamera then
        onCurrentCameraChanged();
    end;

    u49.moveTouchStartPosition = nil;
    u49.startImageFadeTween = nil;
    u49.endImageFadeTween = nil;
    u49.middleImageFadeTweens = {};
    u49.onRenderSteppedConn = RunService.RenderStepped:Connect(function() -- Line: 469
        -- upvalues: u49 (copy)
        if u49.tweenInAlphaStart == nil then
            if u49.tweenOutAlphaStart ~= nil then
                local v53 = tick() - u49.tweenOutAlphaStart;
                local v54 = u49.fadeInAndOutHalfDuration * 2 - u49.fadeInAndOutHalfDuration * 2 * u49.fadeInAndOutBalance;
                u49.thumbstickFrame.BackgroundTransparency = math.min(v53 / v54, 1) * 0.35 + 0.65;

                if v54 < v53 then
                    u49.tweenOutAlphaStart = nil;
                end;
            end;
        else
            local v55 = tick() - u49.tweenInAlphaStart;
            local v56 = u49.fadeInAndOutHalfDuration * 2 * u49.fadeInAndOutBalance;
            u49.thumbstickFrame.BackgroundTransparency = 1 - math.min(v55 / v56, 1) * 0.35;

            if v56 < v55 then
                u49.tweenOutAlphaStart = tick();
                u49.tweenInAlphaStart = nil;
            end;
        end;
    end);
    u49.onTouchEndedConn = UserInputService.TouchEnded:connect(function(p57: userdata) -- Line: 488
        -- upvalues: u49 (copy)
        if p57 == u49.moveTouchObject then
            u49:OnInputEnded();
        end;
    end);
    GuiService.MenuOpened:connect(function() -- Line: 494
        -- upvalues: u49 (copy)
        if u49.moveTouchObject then
            u49:OnInputEnded();
        end;
    end);
    local u58 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    while not u58 do
        LocalPlayer.ChildAdded:wait();
        u58 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
    end;

    local u59 = nil;
    local u60 = u58.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeLeft and true or u58.CurrentScreenOrientation == Enum.ScreenOrientation.LandscapeRight;

    local function longShowBackground() -- Line: 510
        -- upvalues: u49 (copy)
        u49.fadeInAndOutHalfDuration = 2.5;
        u49.fadeInAndOutBalance = 0.05;
        u49.tweenInAlphaStart = tick();
    end;

    u59 = u58:GetPropertyChangedSignal("CurrentScreenOrientation"):Connect(function() -- Line: 516
        -- upvalues: u60 (copy), u58 (ref), u59 (ref), u49 (copy)
        if not ((not u60 or u58.CurrentScreenOrientation ~= Enum.ScreenOrientation.Portrait) and (u60 or u58.CurrentScreenOrientation == Enum.ScreenOrientation.Portrait)) then
            u59:disconnect();
            u49.fadeInAndOutHalfDuration = 2.5;
            u49.fadeInAndOutBalance = 0.05;
            u49.tweenInAlphaStart = tick();

            if u60 then
                u49.hasFadedBackgroundInPortrait = true;

                return;
            end;

            u49.hasFadedBackgroundInLandscape = true;
        end;
    end);
    u49.thumbstickFrame.Parent = p50;

    if game:IsLoaded() then
        u49.fadeInAndOutHalfDuration = 2.5;
        u49.fadeInAndOutBalance = 0.05;
        u49.tweenInAlphaStart = tick();
    else
        coroutine.wrap(function() -- Line: 536
            -- upvalues: u49 (copy)
            game.Loaded:Wait();
            u49.fadeInAndOutHalfDuration = 2.5;
            u49.fadeInAndOutBalance = 0.05;
            u49.tweenInAlphaStart = tick();
        end)();
    end;
end;

return u3;