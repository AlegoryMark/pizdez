-- ModuleScript: SniperScope
-- Path: ReplicatedStorage/Resources/Zombie/SniperScope

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local ContentProvider = game:GetService("ContentProvider");
local LocalPlayer = Players.LocalPlayer;
local SniperViewmodel = script.Parent:WaitForChild("SniperViewmodel");
local Color3_fromRGB_ret = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 45, 45);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 140, 40);
local u1 = {};
local u2 = {
    ["115734000125323"] = true,
    ["89420485532573"] = true
};

for _, v in ipairs({ -1, 1 }) do
    local v3 = v;

    for _, v2 in ipairs({ -1, 1 }) do
        local v4 = v2;

        for _, v5 in ipairs({ -1, 1 }) do
            local Vector3_new_ret = Vector3.new(v3, v4, v5);
            table.insert(u1, Vector3_new_ret);
        end;
    end;
end;

local u5 = {};

for _, v in ipairs({ "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "UpperTorso", "LowerTorso", "LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
    u5[v] = true;
end;

local Animation = Instance.new("Animation");
Animation.AnimationId = "rbxassetid://102154953710722";
local Animation2 = Instance.new("Animation");
Animation2.AnimationId = "rbxassetid://124411439812834";
local u6 = {};
local u7 = nil;
local u8 = nil;

local function cameraController() -- Line: 114
    -- upvalues: u8 (ref), LocalPlayer (copy)
    if u8 == nil then
        local success, result = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success and result and result or false;
    end;

    return u8 and u8.activeCameraController;
end;

local function setShoulderOffset(p9) -- Line: 124
    -- upvalues: u8 (ref), LocalPlayer (copy)
    if u8 == nil then
        local success, result = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success and result and result or false;
    end;

    local v10 = u8 and u8.activeCameraController;

    if v10 then
        pcall(v10.SetMouseLockOffset, v10, p9);
    end;
end;

local function setZoom(p11) -- Line: 131
    -- upvalues: LocalPlayer (copy)
    if p11 < LocalPlayer.CameraMinZoomDistance then
        LocalPlayer.CameraMinZoomDistance = p11;
        LocalPlayer.CameraMaxZoomDistance = p11;

        return;
    end;

    LocalPlayer.CameraMaxZoomDistance = p11;
    LocalPlayer.CameraMinZoomDistance = p11;
end;

local function buildScopeGui() -- Line: 141
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "InterventionScope";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    pcall(function() -- Line: 146
        -- upvalues: ScreenGui (copy)
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
        ScreenGui.ClipToDeviceSafeArea = false;
    end);
    ScreenGui.DisplayOrder = -1;
    local Frame = Instance.new("Frame");
    Frame.Name = "Lens";
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.5);
    Frame.Size = UDim2.fromScale(0.98, 0.98);
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = 2;
    Frame.Parent = ScreenGui;
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint");
    UIAspectRatioConstraint.AspectRatio = 1;
    UIAspectRatioConstraint.AspectType = Enum.AspectType.FitWithinMaxSize;
    UIAspectRatioConstraint.Parent = Frame;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Boxes";
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundTransparency = 1;
    Frame2.ZIndex = 1;
    Frame2.Parent = ScreenGui;
    local UICorner = Instance.new("UICorner");
    UICorner.CornerRadius = UDim.new(0.5, 0);
    UICorner.Parent = Frame;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3.new(0, 0, 0);
    UIStroke.Parent = Frame;
    Frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 180, Name: fit
        -- upvalues: UIStroke (copy), Frame (copy)
        UIStroke.Thickness = Frame.AbsoluteSize.X * 0.25;
    end);
    UIStroke.Thickness = Frame.AbsoluteSize.X * 0.25;

    local function slab(p12, p13, p14) -- Line: 186
        -- upvalues: Frame (copy)
        local Frame3 = Instance.new("Frame");
        Frame3.AnchorPoint = p12;
        Frame3.Position = p13;
        Frame3.Size = p14;
        Frame3.BackgroundColor3 = Color3.new(0, 0, 0);
        Frame3.BorderSizePixel = 0;
        Frame3.Parent = Frame;
    end;

    local Vector2_new_ret = Vector2.new(1, 0.5);
    local UDim2_fromScale_ret = UDim2.fromScale(0, 0.5);
    local UDim2_fromOffset_ret = UDim2.fromOffset(5000, 5000);
    local Frame3 = Instance.new("Frame");
    Frame3.AnchorPoint = Vector2_new_ret;
    Frame3.Position = UDim2_fromScale_ret;
    Frame3.Size = UDim2_fromOffset_ret;
    Frame3.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame3.BorderSizePixel = 0;
    Frame3.Parent = Frame;
    local Vector2_new_ret2 = Vector2.new(0, 0.5);
    local UDim2_fromScale_ret2 = UDim2.fromScale(1, 0.5);
    local UDim2_fromOffset_ret2 = UDim2.fromOffset(5000, 5000);
    local Frame4 = Instance.new("Frame");
    Frame4.AnchorPoint = Vector2_new_ret2;
    Frame4.Position = UDim2_fromScale_ret2;
    Frame4.Size = UDim2_fromOffset_ret2;
    Frame4.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame4.BorderSizePixel = 0;
    Frame4.Parent = Frame;
    local Vector2_new_ret3 = Vector2.new(0.5, 1);
    local UDim2_fromScale_ret3 = UDim2.fromScale(0.5, 0);
    local UDim2_new_ret = UDim2.new(1, 0, 0, 5000);
    local Frame5 = Instance.new("Frame");
    Frame5.AnchorPoint = Vector2_new_ret3;
    Frame5.Position = UDim2_fromScale_ret3;
    Frame5.Size = UDim2_new_ret;
    Frame5.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame5.BorderSizePixel = 0;
    Frame5.Parent = Frame;
    local Vector2_new_ret4 = Vector2.new(0.5, 0);
    local UDim2_fromScale_ret4 = UDim2.fromScale(0.5, 1);
    local UDim2_new_ret2 = UDim2.new(1, 0, 0, 5000);
    local Frame6 = Instance.new("Frame");
    Frame6.AnchorPoint = Vector2_new_ret4;
    Frame6.Position = UDim2_fromScale_ret4;
    Frame6.Size = UDim2_new_ret2;
    Frame6.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame6.BorderSizePixel = 0;
    Frame6.Parent = Frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Reticle";
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(1.2531328320802004, 1.2531328320802004);
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = "rbxassetid://101730627758327";
    ImageLabel.ZIndex = 3;
    ImageLabel.Parent = Frame;
    local v15 = {
        dashes = {}
    };

    for i = 1, 33 do
        local math_rad_ret = math.rad(160 - (i - 1) * 140 / 32);
        local Frame7 = Instance.new("Frame");
        Frame7.Name = "RangeDash";
        Frame7.AnchorPoint = Vector2.new(0.5, 0.5);
        Frame7.Position = UDim2.fromScale(math.cos(math_rad_ret) * 0.4 + 0.5, math.sin(math_rad_ret) * 0.4 + 0.5);
        Frame7.Size = UDim2.fromScale(0.0045, 0.02);
        Frame7.Rotation = math.deg(math_rad_ret) - 90;
        Frame7.BorderSizePixel = 0;
        Frame7.BackgroundColor3 = Color3.new(1, 1, 1);
        Frame7.BackgroundTransparency = 0.8;
        Frame7.ZIndex = 4;
        Frame7.Visible = false;
        Frame7.Parent = Frame;
        v15.dashes[i] = Frame7;
        local _ = i;
    end;

    return ScreenGui, Frame2, v15;
end;

task.spawn(function() -- Line: 247
    -- upvalues: LocalPlayer (copy), ContentProvider (copy)
    local v16 = LocalPlayer and LocalPlayer:WaitForChild("PlayerGui", 30);

    if not v16 then
        return;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SniperScopeWarm";
    ScreenGui.ResetOnSpawn = false;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromOffset(4, 4);
    ImageLabel.ImageTransparency = 0.999;
    ImageLabel.Image = "rbxassetid://101730627758327";
    ImageLabel.Parent = ScreenGui;
    ScreenGui.Parent = v16;
    pcall(function() -- Line: 262
        -- upvalues: ContentProvider (ref), ImageLabel (copy)
        ContentProvider:PreloadAsync({ ImageLabel });
    end);
    local os_clock_ret = os.clock();

    repeat
        task.wait(0.25);
    until ImageLabel.IsLoaded or os.clock() - os_clock_ret > 20;

    ScreenGui:Destroy();
end);
local u17 = { "Head", "Torso", "UpperTorso" };
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local u18 = nil;
local u19 = nil;
local u20 = nil;
local u21 = nil;
local u22 = {};

local function targetRects(p23) -- Line: 278
    -- upvalues: u18 (ref), u19 (ref), u20 (ref), u21 (ref), RaycastParams_new_ret (copy), LocalPlayer (copy), u5 (copy), u22 (copy), u17 (copy), u1 (copy)
    local Live = workspace:FindFirstChild("Live");

    if not Live then
        return {};
    end;

    local Thrown = workspace:FindFirstChild("Thrown");

    if not (u18 and (Live == u19 and (p23 == u20 and Thrown == u21))) then
        u18 = true;
        u19 = Live;
        u20 = p23;
        u21 = Thrown;
        local v24 = { Live, p23 };

        if Thrown then
            table.insert(v24, Thrown);
        end;

        RaycastParams_new_ret.FilterDescendantsInstances = v24;
    end;

    local v25 = RaycastParams_new_ret;
    local CFrame2 = p23.CFrame;
    local Position = CFrame2.Position;
    local ViewportSize = p23.ViewportSize;
    local v26;

    if ViewportSize.X > 0 then
        v26 = ViewportSize.Y > 0;
    else
        v26 = false;
    end;

    local v27 = math.rad(p23.FieldOfView) / 2;
    local math_tan_ret = math.tan(v27);
    local v28 = v26 and (math_tan_ret * ViewportSize.X / ViewportSize.Y or 0) or 0;
    local v29 = 1 / math.sqrt(1 + v28 * v28);
    local v30 = 1 / math.sqrt(math_tan_ret * math_tan_ret + 1);
    local v31 = {};

    for _, child in ipairs(Live:GetChildren()) do
        local v32 = child:FindFirstChildOfClass("Humanoid");
        local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

        if child ~= LocalPlayer.Character and (v32 and (HumanoidRootPart and v32.Health > 0)) then
            local Position2 = HumanoidRootPart.Position;
            local Magnitude = (Position2 - Position).Magnitude;
            local v33 = CFrame2:PointToObjectSpace(Position2);

            if Magnitude <= 1500 and v33.Z < 0 then
                local v34 = child;
                local v35 = 0;
                local v36 = 0;

                for _, child2 in ipairs(child:GetChildren()) do
                    if u5[child2.Name] and child2:IsA("BasePart") then
                        v35 = v35 + 1;
                        u22[v35] = child2;
                        local v37 = (child2.Position - Position2).Magnitude + child2.Size.Magnitude / 2;

                        if v36 < v37 then
                            v36 = v37;
                        end;
                    end;
                end;

                local v38 = -v33.Z;

                if not (v26 and ((math.abs(v33.X) - v38 * v28) * v29 > v36 or (math.abs(v33.Y) - v38 * math_tan_ret) * v30 > v36)) then
                    local v39 = false;

                    for _, v in ipairs(u17) do
                        local v40 = v34:FindFirstChild(v);

                        if v40 and not workspace:Raycast(Position, v40.Position - Position, v25) then
                            v39 = true;
                            break;
                        end;
                    end;

                    if v39 then
                        local v41 = (1 / 0);
                        local v42 = (1 / 0);
                        local v43 = (-1 / 0);
                        local v44 = (-1 / 0);

                        for i = 1, v35 do
                            local v45 = u22[i];
                            local CFrame3 = v45.CFrame;
                            local v46 = v45.Size / 2;
                            local _ = i;

                            for _, v in ipairs(u1) do
                                local v47 = p23:WorldToViewportPoint(CFrame3 * (v46 * v));

                                if v47.Z > 0 then
                                    v41 = math.min(v41, v47.X);
                                    v42 = math.min(v42, v47.Y);
                                    v43 = math.max(v43, v47.X);
                                    v44 = math.max(v44, v47.Y);
                                end;
                            end;
                        end;

                        if v41 < v43 and (v42 < v44 and (v43 > 0 and (v44 > 0 and (v41 < ViewportSize.X and v42 < ViewportSize.Y)))) then
                            table.insert(v31, {
                                model = v34,
                                dist = Magnitude,
                                x0 = v41,
                                y0 = v42,
                                x1 = v43,
                                y1 = v44
                            });
                        end;
                    end;
                end;
            end;
        end;
    end;

    table.clear(u22);

    return v31;
end;

local function covers(p48, p49) -- Line: 358
    local v50 = (p48.y1 - p48.y0) / 2;
    local math_max_ret = math.max((p48.x1 - p48.x0) / 2, v50 * 0.8);
    local v51;

    if math.abs(p49.X - (p48.x0 + p48.x1) / 2) <= math_max_ret * 2.5 then
        v51 = math.abs(p49.Y - (p48.y0 + p48.y1) / 2) <= v50 * 2.5;
    else
        v51 = false;
    end;

    return v51;
end;

local function updateBoxes(p52) -- Line: 364
    -- upvalues: targetRects (copy), Color3_fromRGB_ret (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v53 = workspace_CurrentCamera.ViewportSize / 2;
    local v54 = game:GetService("GuiService"):GetGuiInset() + p52.boxLayer.AbsolutePosition;
    local v55 = targetRects(workspace_CurrentCamera);
    p52.rects = v55;
    local v56 = {};

    for _, v in ipairs(v55) do
        local v57 = p52.boxes[v.model];

        if not v57 then
            local Frame = Instance.new("Frame");
            Frame.BackgroundColor3 = Color3_fromRGB_ret;
            Frame.BackgroundTransparency = 0.93;
            Frame.BorderSizePixel = 0;
            local UIStroke = Instance.new("UIStroke");
            UIStroke.Color = Color3_fromRGB_ret;
            UIStroke.Thickness = 0.75;
            UIStroke.Transparency = 0.6;
            UIStroke.Parent = Frame;
            Frame.Parent = p52.boxLayer;
            v57 = { Frame, UIStroke };
            p52.boxes[v.model] = v57;
        end;

        v56[v.model] = true;
        v57[1].Position = UDim2.fromOffset(v.x0 - v54.X, v.y0 - v54.Y);
        v57[1].Size = UDim2.fromOffset(v.x1 - v.x0, v.y1 - v.y0);

        if v57.hidden then
            v57.hidden = nil;
            v57[1].Visible = true;
        end;

        local v58;

        if v53.X >= v.x0 and (v53.X <= v.x1 and v53.Y >= v.y0) then
            v58 = v53.Y <= v.y1;
        else
            v58 = false;
        end;

        if v57.on ~= v58 then
            v57.on = v58;
            v57[2].Thickness = v58 and 1.5 or 0.75;
            v57[2].Transparency = v58 and 0 or 0.6;
            v57[1].BackgroundTransparency = v58 and 0.85 or 0.93;
        end;
    end;

    for i, v in pairs(p52.boxes) do
        if not v56[i] then
            if i.Parent then
                if not v.hidden then
                    v.hidden = true;
                    v[1].Visible = false;
                end;
            else
                v[1]:Destroy();
                p52.boxes[i] = nil;
            end;
        end;
    end;
end;

local function aimAssist(p59) -- Line: 423
    -- upvalues: UserInputService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local os_clock_ret = os.clock();
    local math_clamp_ret = math.clamp(os_clock_ret - (p59.assistAt or os_clock_ret), 0, 0.1);
    p59.assistAt = os_clock_ret;
    local aimBase = p59.aimBase;

    if not aimBase then
        return;
    end;

    local LastInputType = UserInputService:GetLastInputType();
    local v60 = string.find(LastInputType.Name, "Gamepad") ~= nil;

    if not v60 and LastInputType ~= Enum.UserInputType.Touch then
        workspace_CurrentCamera:SetAttribute("AimSensitivity", aimBase);
        workspace_CurrentCamera:SetAttribute("AimAssist", nil);

        return;
    end;

    local v61 = workspace_CurrentCamera.ViewportSize / 2;
    local v62 = nil;
    local v63 = nil;

    for _, v in ipairs(p59.rects or {}) do
        local math_max_ret = math.max((v.y1 - v.y0) / 2, 12);
        local math_max_ret2 = math.max((v.x1 - v.x0) / 2, math_max_ret * 0.8, 12);
        local v64 = (v61.X - (v.x0 + v.x1) / 2) / math_max_ret2;
        local v65 = (v61.Y - (v.y0 + v.y1) / 2) / math_max_ret;
        local math_sqrt_ret = math.sqrt(v64 * v64 + v65 * v65);

        if not v62 or math_sqrt_ret < v62 then
            v63 = v;
            v62 = math_sqrt_ret;
        end;
    end;

    workspace_CurrentCamera:SetAttribute("AimSensitivity", aimBase * (0.5 + 0.5 * (v63 and (math.clamp((v62 - 1) / 1.5, 0, 1) or 1) or 1)));
    local v66 = false;

    if v60 then
        for _, v in ipairs(UserInputService:GetGamepadState(Enum.UserInputType.Gamepad1)) do
            if v.KeyCode == Enum.KeyCode.Thumbstick2 and v.Position.Magnitude > 0.2 then
                v66 = true;
            end;
        end;
    elseif p59.touchMovedAt == nil then
        v66 = false;
    else
        v66 = os_clock_ret - p59.touchMovedAt < 0.12;
    end;

    local v67 = v63 and (v66 and v62 <= 3.5) and (v63.model:FindFirstChild("Torso") or (v63.model:FindFirstChild("UpperTorso") or v63.model:FindFirstChild("HumanoidRootPart")));

    if v67 then
        local v68 = workspace_CurrentCamera.CFrame:PointToObjectSpace(v67.Position);

        if v68.Z < 0 then
            local math_clamp_ret2 = math.clamp((3.5 - v62) / 2.5, 0, 1);
            local v69 = Vector2.new(math.atan2(v68.X, -v68.Z), -math.atan2(v68.Y, -v68.Z)) * (1 - math.exp(math_clamp_ret * -4)) * math_clamp_ret2;
            local v70 = math_clamp_ret * 0.13962634015954636;

            if v70 < v69.Magnitude then
                v69 = v69.Unit * v70;
            end;

            workspace_CurrentCamera:SetAttribute("AimAssist", v69);

            return;
        end;
    end;

    workspace_CurrentCamera:SetAttribute("AimAssist", nil);
end;

local Color3_new_ret = Color3.new(1, 1, 1);

local function updateRange(p71) -- Line: 485
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy)
    local range = p71.range;

    if not range then
        return;
    end;

    local os_clock_ret = os.clock();
    local math_min_ret = math.min(os_clock_ret - (p71.rangeT or os_clock_ret), 0.1);
    p71.rangeT = os_clock_ret;
    local v72 = os_clock_ret - (p71.rangeOpen or os_clock_ret);
    local v73 = v72 >= 0.35;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local rangeParams = p71.rangeParams;

    if not rangeParams then
        rangeParams = RaycastParams.new();
        rangeParams.FilterType = Enum.RaycastFilterType.Exclude;
        p71.rangeParams = rangeParams;
    end;

    local Thrown = workspace:FindFirstChild("Thrown");

    if not (p71.rangeFiltered and (Thrown == p71.rangeThrown and workspace_CurrentCamera == p71.rangeCam)) then
        p71.rangeFiltered = true;
        p71.rangeThrown = Thrown;
        p71.rangeCam = workspace_CurrentCamera;
        rangeParams.FilterDescendantsInstances = { p71.char, Thrown, workspace_CurrentCamera };
    end;

    local v74 = workspace:Raycast(workspace_CurrentCamera.CFrame.Position, workspace_CurrentCamera.CFrame.LookVector * 1500, rangeParams);
    local v75 = (p71.rangeShown or 0) + ((v73 and (v74 and (v74.Distance or 1500) or 1500) or 0) - (p71.rangeShown or 0)) * math.min(1, math_min_ret * 12);
    p71.rangeShown = v75;
    local Live = workspace:FindFirstChild("Live");
    local v76;

    if v74 == nil or Live == nil then
        v76 = false;
    else
        v76 = v74.Instance:IsDescendantOf(Live);
    end;

    local v77 = v76 and Color3_fromRGB_ret2 or Color3_fromRGB_ret3;
    local v78 = Color3_new_ret;
    local v79 = #range.dashes;
    local math_clamp_ret = math.clamp(v75 / 1500, 0, 1);
    local v80 = math.sqrt(math_clamp_ret) * v79;
    local dc = range.dc;

    if not dc then
        dc = {};
        range.dc = dc;
    end;

    for i, v in ipairs(range.dashes) do
        local v81 = dc[i];

        if not v81 then
            v81 = {};
            dc[i] = v81;
        end;

        local v82 = (v72 - (i - 1) / math.max(v79 - 1, 1) * 0.35) / 0.12;

        if v82 < 0 then
            if v81.vis ~= false then
                v81.vis = false;
                v.Visible = false;
            end;
        else
            if v81.vis ~= true then
                v81.vis = true;
                v.Visible = true;
            end;

            local math_min_ret2 = math.min(v82, 1);
            local v83 = math_min_ret2 < 0.6 and math_min_ret2 / 0.6 * 1.3 or 1.3 - 0.3 * (math_min_ret2 - 0.6) / 0.4;

            if v81.len ~= v83 then
                v81.len = v83;
                v.Size = UDim2.fromScale(0.0045, 0.02 * v83);
            end;

            local math_clamp_ret2 = math.clamp(v80 - (i - 1), 0, 1);
            local v84, v85;

            if math_clamp_ret2 > 0 then
                v84 = (1 - math_clamp_ret2) * 0.6 + 0.1;
                v85 = v77;
            else
                v85 = v78;
                v84 = 0.8;
            end;

            local v86 = 1 - math_min_ret2;

            if v81.col ~= v85 or v81.flash ~= v86 then
                v81.col = v85;
                v81.flash = v86;
                v.BackgroundColor3 = v85:Lerp(v78, v86);
            end;

            local v87 = v84 * (1 - v86);

            if v81.tr ~= v87 then
                v81.tr = v87;
                v.BackgroundTransparency = v87;
            end;
        end;
    end;

    local math_clamp_ret2 = math.clamp(v72 / 0.35, 0, 1);
    local readout = range.readout;

    if readout then
        local v88 = 1 - math_clamp_ret2 * 0.85;

        if range.lastTT ~= v88 then
            range.lastTT = v88;
            readout.TextTransparency = v88;
        end;

        local v89 = (v74 or not v73) and (string.format("%d", (math.floor(v75 + 0.5))) or "---") or "---";

        if range.lastTxt ~= v89 then
            range.lastTxt = v89;
            readout.Text = v89;
        end;

        if v76 then
            v78 = Color3_fromRGB_ret2 or v78;
        end;

        if range.lastTC ~= v78 then
            range.lastTC = v78;
            readout.TextColor3 = v78;
        end;
    end;
end;

local function setArmsVisible(p90, p91) -- Line: 583
    if p90.armsVisible == p91 then
        return;
    end;

    p90.armsVisible = p91;

    for _, v in ipairs(p90.parts) do
        v.LocalTransparencyModifier = p91 and 0 or 1;
    end;
end;

local function sendAim(p92, p93) -- Line: 593
    local v94 = p92.char and p92.char:FindFirstChild("Communicate");

    if v94 and v94:IsA("RemoteEvent") then
        v94:FireServer({
            Goal = "SniperAim",
            Look = p93
        });
    end;
end;

local function clearChamberFocus(p95) -- Line: 600
    if p95.dof then
        p95.dof:Destroy();
        p95.dof = nil;
    end;
end;

local u96 = {
    ParticleEmitter = true,
    Beam = true,
    Trail = true,
    Fire = true,
    Smoke = true,
    Sparkles = true,
    Highlight = true
};

local function hideAuras(u97) -- Line: 609
    -- upvalues: u96 (copy)
    if u97.auras or not u97.char then
        return;
    end;

    u97.auras = {};
    u97.auraList = {};

    local function track(p98) -- Line: 614
        -- upvalues: u96 (ref), u97 (copy)
        if u96[p98.ClassName] and not p98:FindFirstAncestorOfClass("Tool") then
            table.insert(u97.auraList, p98);
        end;
    end;

    for _, descendant in ipairs(u97.char:GetDescendants()) do
        if u96[descendant.ClassName] and not descendant:FindFirstAncestorOfClass("Tool") then
            table.insert(u97.auraList, descendant);
        end;
    end;

    local Thrown = workspace:FindFirstChild("Thrown");

    if Thrown then
        for _, child in ipairs(Thrown:GetChildren()) do
            local v99 = child:IsA("BasePart") and child:FindFirstChildOfClass("Weld");

            if v99 and (v99.Part0 and v99.Part0:IsDescendantOf(u97.char)) then
                for _, descendant in ipairs(child:GetDescendants()) do
                    if u96[descendant.ClassName] and not descendant:FindFirstAncestorOfClass("Tool") then
                        table.insert(u97.auraList, descendant);
                    end;
                end;
            end;
        end;
    end;

    u97.auraCon = u97.char.DescendantAdded:Connect(track);
end;

local function holdAuras(p100) -- Line: 636
    if not p100.auraList then
        return;
    end;

    for _, v in ipairs(p100.auraList) do
        if v.Parent and v.Enabled then
            v.Enabled = false;
            p100.auras[v] = true;

            if v:IsA("ParticleEmitter") then
                v:Clear();
            end;
        end;
    end;
end;

local function showAuras(p101) -- Line: 651
    if p101.auraCon then
        p101.auraCon:Disconnect();
        p101.auraCon = nil;
    end;

    for i in pairs(p101.auras or {}) do
        if i.Parent and not i.Enabled then
            i.Enabled = true;
        end;
    end;

    p101.auras = nil;
    p101.auraList = nil;
end;

local function showScope(u102) -- Line: 664
    -- upvalues: hideAuras (copy), holdAuras (copy), UserInputService (copy), TweenService (copy), buildScopeGui (copy), LocalPlayer (copy), u6 (copy)
    if u102.scoped or u102.phase ~= "in" then
        return;
    end;

    u102.scoped = true;
    hideAuras(u102);
    holdAuras(u102);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u102.fovTween then
        u102.fovTween:Cancel();
        u102.fovTween = nil;
    end;

    u102.savedFov = u102.baseFov;
    u102.savedSensitivity = UserInputService.MouseDeltaSensitivity;
    local v103 = u102.savedSensitivity * 0.2679491924311227;
    local math_rad_ret = math.rad(u102.savedFov / 2);
    UserInputService.MouseDeltaSensitivity = v103 / math.tan(math_rad_ret);
    local math_rad_ret2 = math.rad(u102.savedFov / 2);
    u102.aimBase = 0.21435935394489816 / math.tan(math_rad_ret2);
    u102.assistAt = nil;
    workspace_CurrentCamera:SetAttribute("AimSensitivity", u102.aimBase);
    TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FieldOfView = 30
    }):Play();

    if u102.dof then
        u102.dof:Destroy();
        u102.dof = nil;
    end;

    local v104, v105, v106 = buildScopeGui();
    u102.gui = v104;
    u102.boxLayer = v105;
    u102.range = v106;
    u102.rangeShown = 0;
    u102.rangeT = nil;
    u102.rangeOpen = os.clock();
    local Sound = Instance.new("Sound");
    Sound.Name = "SniperRangeForm";
    Sound.SoundId = "rbxassetid://78494829688072";
    Sound.Volume = 0.3;
    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
    Sound.Parent = workspace;
    Sound.Ended:Once(function() -- Line: 696
        -- upvalues: Sound (copy)
        Sound:Destroy();
    end);
    Sound:Play();
    game:GetService("Debris"):AddItem(Sound, 10);
    u102.boxes = {};
    u102.gui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    if UserInputService.TouchEnabled and not u102.tapCon then
        local GuiService = game:GetService("GuiService");
        u102.savedTouchControls = GuiService.TouchControlsEnabled;
        GuiService.TouchControlsEnabled = false;
        u102.touches = {};
        u102.moveCon = UserInputService.InputChanged:Connect(function(p107, p108) -- Line: 708
            -- upvalues: u102 (copy)
            if p107.UserInputType == Enum.UserInputType.Touch and not p108 then
                u102.touchMovedAt = os.clock();
            end;
        end);
        u102.tapCon = UserInputService.InputBegan:Connect(function(p109, p110) -- Line: 713
            -- upvalues: u102 (copy)
            if p109.UserInputType == Enum.UserInputType.Touch and not p110 then
                u102.touches[p109] = {
                    t = os.clock(),
                    p = p109.Position
                };
            end;
        end);
        u102.tapEndCon = UserInputService.InputEnded:Connect(function(p111) -- Line: 718
            -- upvalues: u102 (copy), u6 (ref)
            local v112 = u102.touches and u102.touches[p111];

            if not v112 then
                return;
            end;

            u102.touches[p111] = nil;

            if not (u102.scoped and (os.clock() - v112.t <= 0.25 and (p111.Position - v112.p).Magnitude <= 12)) then
                return;
            end;

            local v113 = u6.shotInfo();
            local v114 = u102.char and u102.char:FindFirstChild("Communicate");

            if v113 and v114 then
                v114:FireServer({
                    Goal = "LeftClick",
                    Mobile = true,
                    Tick = 1,
                    Sniper = v113
                });
                v114:FireServer({
                    Goal = "LeftClickRelease",
                    Mobile = true,
                    Tick = 1
                });
            end;
        end);
    end;

    game:GetService("ContextActionService"):BindActionAtPriority("SniperFireR2", function(p115, p116) -- Line: 735
        -- upvalues: u102 (copy), u6 (ref)
        if p116 == Enum.UserInputState.Begin and u102.scoped then
            local v117 = u6.shotInfo();
            local v118 = u102.char and u102.char:FindFirstChild("Communicate");

            if v117 and v118 then
                v118:FireServer({
                    Goal = "LeftClick",
                    Mobile = true,
                    Tick = 1,
                    Sniper = v117
                });
                v118:FireServer({
                    Goal = "LeftClickRelease",
                    Mobile = true,
                    Tick = 1
                });
            end;
        end;

        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value + 10, Enum.KeyCode.ButtonR2);

    if u102.blur then
        u102.blur:Destroy();
    end;

    local BlurEffect = Instance.new("BlurEffect");
    BlurEffect.Name = "ScopeInBlur";
    BlurEffect.Size = 24;
    BlurEffect.Parent = workspace_CurrentCamera;
    TweenService:Create(BlurEffect, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = 0
    }):Play();
    game:GetService("Debris"):AddItem(BlurEffect, 0.35);
    u102.blur = BlurEffect;
end;

local function removeScope(p119) -- Line: 760
    -- upvalues: sendAim (copy), showAuras (copy), UserInputService (copy), TweenService (copy)
    if p119.aimSent then
        p119.aimSent = nil;
        sendAim(p119, nil);
    end;

    game:GetService("ContextActionService"):UnbindAction("SniperFireR2");

    if p119.tapCon then
        p119.tapCon:Disconnect();
        p119.tapCon = nil;

        if p119.tapEndCon then
            p119.tapEndCon:Disconnect();
            p119.tapEndCon = nil;
        end;

        p119.touches = nil;

        if p119.moveCon then
            p119.moveCon:Disconnect();
            p119.moveCon = nil;
        end;

        game:GetService("GuiService").TouchControlsEnabled = p119.savedTouchControls ~= false;
    end;

    if p119.gui then
        p119.gui:Destroy();
        p119.gui = nil;
    end;

    if p119.blur then
        p119.blur:Destroy();
        p119.blur = nil;
    end;

    p119.boxLayer = nil;
    p119.range = nil;
    p119.boxes = {};
    showAuras(p119);

    if p119.scoped then
        p119.scoped = false;
        UserInputService.MouseDeltaSensitivity = p119.savedSensitivity;
        workspace.CurrentCamera:SetAttribute("AimSensitivity", nil);
        workspace.CurrentCamera:SetAttribute("AimAssist", nil);
        p119.aimBase = nil;
        p119.rects = nil;
        TweenService:Create(workspace.CurrentCamera, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FieldOfView = p119.savedFov
        }):Play();
    end;

    if p119.fovTween then
        p119.fovTween:Cancel();
        p119.fovTween = nil;
        workspace.CurrentCamera.FieldOfView = p119.baseFov;
    end;
end;

local function hideHud(p120) -- Line: 810
    -- upvalues: UserInputService (copy)
    if p120.hud then
        return;
    end;

    local Accessory = Instance.new("Accessory");
    Accessory.Name = "HideUlt";
    Accessory:SetAttribute("Force", true);
    Accessory.Parent = p120.char;
    p120.hud = Accessory;

    if shared.BackpackVisibility then
        shared.BackpackVisibility(false);
    end;

    p120.savedMouseIcon = UserInputService.MouseIconEnabled;
    UserInputService.MouseIconEnabled = false;
end;

local function showHud(p121) -- Line: 826
    -- upvalues: UserInputService (copy)
    if not p121.hud then
        return;
    end;

    p121.hud:Destroy();
    p121.hud = nil;

    if shared.BackpackVisibility then
        shared.BackpackVisibility(true);
    end;

    UserInputService.MouseIconEnabled = p121.savedMouseIcon;
end;

local function isBodyBit(p122) -- Line: 838
    local v123 = (p122:IsA("BasePart") or p122:IsA("Decal")) and not p122:FindFirstAncestorOfClass("Tool");

    return v123;
end;

local function viewmodelStep(p124) -- Line: 842
    -- upvalues: hideAuras (copy), holdAuras (copy), showAuras (copy), showScope (copy), TweenService (copy), updateBoxes (copy), updateRange (copy), aimAssist (copy), sendAim (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local v125 = (CFrame2.Position - workspace_CurrentCamera.Focus.Position).Magnitude < 1;
    local v126 = v125 and not p124.scoped and p124.track.Length > 0;

    if p124.armsVisible ~= v126 then
        p124.armsVisible = v126;

        for _, v in ipairs(p124.parts) do
            v.LocalTransparencyModifier = v126 and 0 or 1;
        end;
    end;

    if p124.scoped or v125 then
        hideAuras(p124);
        holdAuras(p124);
    elseif p124.auras then
        showAuras(p124);
    end;

    if v125 then
        for _, v in ipairs(p124.body) do
            v.LocalTransparencyModifier = 1;
        end;
    end;

    p124.root.CFrame = CFrame2 * p124.camJoint.C0:Inverse();

    if v125 then
        p124.sway = p124.camJoint.Transform;
        workspace_CurrentCamera.CFrame = CFrame2 * p124.sway;
    end;

    if not p124.scoped and p124.phase == "in" then
        local IsPlaying = p124.track.IsPlaying;

        if IsPlaying then
            if p124.track.Speed > 0 then
                IsPlaying = p124.track.TimePosition >= 1.4369999999999998;
            else
                IsPlaying = false;
            end;
        end;

        local v127 = p124.chamber and p124.chamber.IsPlaying;

        if v127 then
            if p124.chamber.Speed > 0 then
                v127 = p124.chamber.TimePosition >= 1.753;
            else
                v127 = false;
            end;
        end;

        if IsPlaying or v127 then
            showScope(p124);
        end;
    end;

    if not (p124.scoped or (p124.phase ~= "in" or not (p124.chamber and p124.chamber.IsPlaying))) then
        local v128 = (p124.chamber.TimePosition - 1.553) / 0.2;

        if v128 > 0 then
            if not p124.dof then
                local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect");
                DepthOfFieldEffect.Name = "ChamberFocus";
                DepthOfFieldEffect.FocusDistance = 0.5;
                DepthOfFieldEffect.InFocusRadius = 2.5;
                DepthOfFieldEffect.NearIntensity = 0;
                DepthOfFieldEffect.FarIntensity = 0;
                DepthOfFieldEffect.Parent = workspace_CurrentCamera;
                p124.dof = DepthOfFieldEffect;
            end;

            p124.dof.FarIntensity = 0.7 * TweenService:GetValue(math.min(v128, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        end;
    end;

    if p124.scoped and p124.boxLayer then
        updateBoxes(p124);
        updateRange(p124);
        aimAssist(p124);
    end;

    if p124.scoped then
        local LookVector = workspace_CurrentCamera.CFrame.LookVector;
        local os_clock_ret = os.clock();

        if not (p124.aimSent and (os_clock_ret - p124.aimSentAt < 0.1 or LookVector:Dot(p124.aimSent) >= 0.99998)) then
            p124.aimSent = LookVector;
            p124.aimSentAt = os_clock_ret;
            sendAim(p124, LookVector);
        end;
    end;
end;

local u129 = {};
local u130 = {};
local SniperShell = script.Parent:FindFirstChild("SniperShell");

if SniperShell then
    local real = SniperShell:FindFirstChild("real");
    local Casing = SniperShell:FindFirstChild("Casing");
    local BoundingBox = SniperShell:GetBoundingBox();
    local v131 = real and (Casing and real.Position - Casing.Position) or BoundingBox.UpVector;
    local CFrame_lookAt_ret = CFrame.lookAt(BoundingBox.Position, BoundingBox.Position + (v131.Magnitude > 0.0001 and v131.Unit or Vector3.new(0, 0, 1)));

    for _, descendant in ipairs(SniperShell:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v132 = { descendant, CFrame_lookAt_ret:ToObjectSpace(descendant.CFrame) };
            table.insert(u130, v132);

            if descendant.Name ~= "real" then
                table.insert(u129, v132);
            end;
        end;
    end;
end;

local function ejectShell(p133, p134) -- Line: 925
    -- upvalues: u129 (copy), RunService (copy), TweenService (copy)
    if #u129 ~= 0 and (p133 and p133.Parent) then
        local u135 = p133.Size.Z / 6.534390926361084;
        local v136 = p133.CFrame * CFrame.new(Vector3.new(-0.1, 0.38, -1.75) * u135) * CFrame.lookAt(Vector3.new(0, 0, 0), Vector3.new(0, 0, 1));
        local u137 = (p133.CFrame:VectorToWorldSpace(Vector3.new(-1, 0, 0)) * (10 + math.random() * 3) + p133.CFrame.UpVector * (12 + math.random() * 3) + p133.CFrame.LookVector * (1 + math.random() * 2)) * u135;
        local v138 = math.random() - 0.5;
        local v139 = math.random() - 0.5;
        local v140 = math.random() - 0.5;
        local u141 = Vector3.new(v138, v139, v140) * 50;
        local Model = Instance.new("Model");
        Model.Name = "SniperShell";
        local u142 = {};

        for i, v in ipairs(u129) do
            local u143 = v[1]:Clone();
            u143.Size = v[1].Size * u135;
            u143.CFrame = v136 * (CFrame.new(v[2].Position * u135) * v[2].Rotation);
            u143.Anchored = p134;
            u143.CanCollide = not p134;
            u143.CanQuery = false;
            u143.CanTouch = false;
            u143.CastShadow = false;

            if not p134 then
                pcall(function() -- Line: 947
                    -- upvalues: u143 (copy)
                    u143.CollisionGroup = "nocol";
                end);
            end;

            u143.Parent = Model;
            u142[i] = u143;
        end;

        if p134 then
            Model.Parent = workspace.CurrentCamera;
            local Vector3_new_ret = Vector3.new(0, -workspace.Gravity * 0.6 * u135, 0);
            local Position = v136.Position;
            local Rotation = v136.Rotation;
            local os_clock_ret = os.clock();
            local u144 = nil;
            u144 = RunService.RenderStepped:Connect(function() -- Line: 959
                -- upvalues: os_clock_ret (copy), Model (copy), u144 (ref), Position (copy), u137 (copy), Vector3_new_ret (copy), u141 (copy), Rotation (copy), u129 (ref), u142 (copy), u135 (copy)
                local v145 = os.clock() - os_clock_ret;

                if v145 > 0.8 or not Model.Parent then
                    u144:Disconnect();
                    Model:Destroy();

                    return;
                end;

                local v146 = CFrame.new(Position + u137 * v145 + Vector3_new_ret * (0.5 * v145 * v145)) * CFrame.fromAxisAngle(u141.Unit, u141.Magnitude * v145) * Rotation;

                for i, v in ipairs(u129) do
                    u142[i].CFrame = v146 * (CFrame.new(v[2].Position * u135) * v[2].Rotation);
                end;
            end);

            return Model;
        end;

        for i = 2, #u142 do
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = u142[1];
            WeldConstraint.Part1 = u142[i];
            WeldConstraint.Parent = u142[1];
            local _ = i;
        end;

        Model.Parent = workspace:FindFirstChild("Thrown") or workspace;
        u142[1].AssemblyLinearVelocity = u137;
        u142[1].AssemblyAngularVelocity = u141;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = u142[1];
        local VectorForce = Instance.new("VectorForce");
        VectorForce.Attachment0 = Attachment;
        VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World;
        VectorForce.ApplyAtCenterOfMass = true;
        VectorForce.Force = Vector3.new(0, u142[1].AssemblyMass * workspace.Gravity * 0.4, 0);
        VectorForce.Parent = u142[1];
        game:GetService("Debris"):AddItem(VectorForce, 0.4);
        task.delay(2.5, function() -- Line: 991
            -- upvalues: u142 (copy), TweenService (ref)
            for _, v in ipairs(u142) do
                if v.Parent then
                    TweenService:Create(v, TweenInfo.new(0.4), {
                        Transparency = 1
                    }):Play();
                end;
            end;
        end);
        game:GetService("Debris"):AddItem(Model, 3);

        return Model;
    end;
end;

local function buildViewmodel(u147) -- Line: 1002
    -- upvalues: SniperViewmodel (copy), Animation (copy), showScope (copy), ejectShell (copy), Animation2 (copy), RunService (copy), viewmodelStep (copy)
    local HumanoidRootPart = SniperViewmodel:FindFirstChild("HumanoidRootPart");
    local v148 = SniperViewmodel:FindFirstChildOfClass("Humanoid");

    if not (HumanoidRootPart and (HumanoidRootPart:FindFirstChild("Camera") and (v148 and v148:FindFirstChildOfClass("Animator")))) then
        warn("SniperScope: " .. SniperViewmodel:GetFullName() .. " is missing its HumanoidRootPart, Camera joint or Animator. Re-copy it from workspace.SniperRig");

        return;
    end;

    local u149 = SniperViewmodel:Clone();

    for _, child in ipairs(u147.char:GetChildren()) do
        if child:IsA("Shirt") or (child:IsA("BodyColors") or child:IsA("CharacterMesh")) then
            child:Clone().Parent = u149;
        end;
    end;

    u149.Humanoid.EvaluateStateMachine = false;
    local v150 = {};

    for _, descendant in ipairs(u149:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            pcall(function() -- Line: 1023
                -- upvalues: descendant (copy)
                descendant.CollisionGroup = "untouchable";
            end);

            if descendant.Transparency < 1 then
                descendant.LocalTransparencyModifier = 1;
                table.insert(v150, descendant);
            end;
        end;
    end;

    u149:ScaleTo(0.2);
    u149.Parent = workspace.CurrentCamera;
    u147.vm = u149;
    u147.parts = v150;
    u147.armsVisible = false;
    u147.root = u149.HumanoidRootPart;
    u147.camJoint = u147.root.Camera;
    u147.track = u149.Humanoid.Animator:LoadAnimation(Animation);
    u147.track.Looped = false;
    u147.track:GetMarkerReachedSignal("scoped"):Connect(function() -- Line: 1040
        -- upvalues: u147 (copy), u149 (copy), showScope (ref)
        if u147.vm ~= u149 then
            return;
        end;

        u147.track:AdjustSpeed(0);
        showScope(u147);
    end);
    u147.track:GetMarkerReachedSignal("eject"):Connect(function() -- Line: 1047
        -- upvalues: u147 (copy), u149 (copy), ejectShell (ref)
        if u147.vm == u149 then
            local Sniper = u149:FindFirstChild("Sniper");

            if Sniper then
                Sniper = Sniper:FindFirstChild("Body");
            end;

            ejectShell(Sniper, true);
        end;
    end);
    u147.track:Play(0, 1, 1);
    u147.chamber = u149.Humanoid.Animator:LoadAnimation(Animation2);
    u147.chamber.Looped = false;
    u147.chamber:GetMarkerReachedSignal("scoped"):Connect(function() -- Line: 1057
        -- upvalues: u147 (copy), u149 (copy), showScope (ref)
        if u147.vm ~= u149 then
            return;
        end;

        u147.chamber:AdjustSpeed(0);
        showScope(u147);
    end);
    u147.chamber:GetMarkerReachedSignal("eject"):Connect(function() -- Line: 1064
        -- upvalues: u147 (copy), u149 (copy), ejectShell (ref)
        if u147.vm == u149 then
            local Sniper = u149:FindFirstChild("Sniper");

            if Sniper then
                Sniper = Sniper:FindFirstChild("Body");
            end;

            ejectShell(Sniper, true);
        end;
    end);
    u147.char:SetAttribute("NoHeadFollow", true);
    u147.body = {};

    for _, descendant in ipairs(u147.char:GetDescendants()) do
        local v151 = (descendant:IsA("BasePart") or descendant:IsA("Decal")) and not descendant:FindFirstAncestorOfClass("Tool");

        if v151 then
            table.insert(u147.body, descendant);
        end;
    end;

    u147.bodyCon = u147.char.DescendantAdded:Connect(function(p152) -- Line: 1078
        -- upvalues: u147 (copy)
        local v153 = (p152:IsA("BasePart") or p152:IsA("Decal")) and not p152:FindFirstAncestorOfClass("Tool");

        if v153 then
            table.insert(u147.body, p152);
        end;
    end);
    RunService:BindToRenderStep("InterventionViewmodel", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 1083
        -- upvalues: viewmodelStep (ref), u147 (copy)
        viewmodelStep(u147);
    end);
end;

local function dropViewmodel(p154) -- Line: 1088
    -- upvalues: removeScope (copy), UserInputService (copy), RunService (copy)
    removeScope(p154);

    if p154.dof then
        p154.dof:Destroy();
        p154.dof = nil;
    end;

    if p154.hud then
        p154.hud:Destroy();
        p154.hud = nil;

        if shared.BackpackVisibility then
            shared.BackpackVisibility(true);
        end;

        UserInputService.MouseIconEnabled = p154.savedMouseIcon;
    end;

    RunService:UnbindFromRenderStep("InterventionViewmodel");

    if p154.bodyCon then
        p154.bodyCon:Disconnect();
        p154.bodyCon = nil;
    end;

    if p154.sway then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * p154.sway:Inverse();
        p154.sway = nil;
    end;

    if p154.vm then
        p154.vm:Destroy();
        p154.vm = nil;

        if p154.char.Parent then
            p154.char:SetAttribute("NoHeadFollow", p154.savedHeadFollow);
        end;
    end;
end;

local function finish(p155) -- Line: 1111
    -- upvalues: dropViewmodel (copy), RunService (copy), LocalPlayer (copy), u8 (ref), u7 (ref)
    workspace.CurrentCamera:SetAttribute("AimSensitivity", nil);
    workspace.CurrentCamera:SetAttribute("AimAssist", nil);
    dropViewmodel(p155);
    RunService:UnbindFromRenderStep("InterventionZoom");
    LocalPlayer.CameraMaxZoomDistance = p155.savedMax;

    if p155.d < p155.savedZoom then
        LocalPlayer.CameraMinZoomDistance = p155.savedZoom;
    end;

    LocalPlayer.CameraMinZoomDistance = p155.savedMin;
    local savedOffset = p155.savedOffset;

    if u8 == nil then
        local success, result = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success and result and result or false;
    end;

    local v156 = u8 and u8.activeCameraController;

    if v156 then
        pcall(v156.SetMouseLockOffset, v156, savedOffset);
    end;

    if u7 == p155 then
        u7 = nil;
    end;
end;

local function zoomStep(p157) -- Line: 1127
    -- upvalues: TweenService (copy), LocalPlayer (copy), u8 (ref), finish (copy)
    if p157.sway then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * p157.sway:Inverse();
        p157.sway = nil;
    end;

    local v158;

    if p157.zoomTime > 0 then
        local v159 = (os.clock() - p157.t0) / p157.zoomTime;
        v158 = math.clamp(v159, 0, 1) or 1;
    else
        v158 = 1;
    end;

    local Value = TweenService:GetValue(v158, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    p157.d = p157.from + (p157.to - p157.from) * Value;
    local d = p157.d;

    if d < LocalPlayer.CameraMinZoomDistance then
        LocalPlayer.CameraMinZoomDistance = d;
        LocalPlayer.CameraMaxZoomDistance = d;
    else
        LocalPlayer.CameraMaxZoomDistance = d;
        LocalPlayer.CameraMinZoomDistance = d;
    end;

    local v160 = p157.savedZoom - 0.5;
    local v161 = p157.savedOffset * (v160 > 0 and (math.clamp((p157.d - 0.5) / v160, 0, 1) or 1) or 1);

    if u8 == nil then
        local success, result = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success and result and result or false;
    end;

    local v162 = u8 and u8.activeCameraController;

    if v162 then
        pcall(v162.SetMouseLockOffset, v162, v161);
    end;

    if v158 >= 1 and p157.phase == "out" then
        (p157.onDone or finish)(p157);
    end;
end;

local function showBodyOnExit(p163) -- Line: 1146
    -- upvalues: RunService (copy)
    local body = p163.body;

    if not body then
        return;
    end;

    local os_clock_ret = os.clock();
    local char = p163.char;
    RunService:UnbindFromRenderStep("InterventionBodyOut");
    char:SetAttribute("NoAutoTransparency", true);
    RunService:BindToRenderStep("InterventionBodyOut", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 1155
        -- upvalues: body (copy), os_clock_ret (copy), RunService (ref), char (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v164 = (workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude < 2;

        for _, v in ipairs(body) do
            v.LocalTransparencyModifier = v164 and 1 or 0;
        end;

        if os.clock() - os_clock_ret > 0.75 then
            RunService:UnbindFromRenderStep("InterventionBodyOut");
            char:SetAttribute("NoAutoTransparency", nil);
        end;
    end);
end;

function u6.start(p165) -- Line: 1168
    -- upvalues: RunService (copy), u7 (ref), finish (copy), u8 (ref), LocalPlayer (copy), zoomStep (copy), buildViewmodel (copy), hideHud (copy), TweenService (copy)
    RunService:UnbindFromRenderStep("InterventionBodyOut");
    p165:SetAttribute("NoAutoTransparency", nil);
    local u166 = u7;

    if u166 and u166.char ~= p165 then
        finish(u166);
        u166 = nil;
    end;

    if u166 and u166.phase == "in" then
        return;
    end;

    if not u166 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if u8 == nil then
            local success, result = pcall(function() -- Line: 116
                -- upvalues: LocalPlayer (ref)
                return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
            end);
            u8 = success and result and result or false;
        end;

        local u167 = u8 and u8.activeCameraController;
        local success, result = pcall(function() -- Line: 1183
            -- upvalues: u167 (copy)
            return u167:GetMouseLockOffset();
        end);
        u166 = {
            char = p165,
            savedMin = LocalPlayer.CameraMinZoomDistance,
            savedMax = LocalPlayer.CameraMaxZoomDistance,
            savedHeadFollow = p165:GetAttribute("NoHeadFollow"),
            savedOffset = not (success and (typeof(result) == "Vector3" and result)) and Vector3.new(0, 0, 0) or result,
            baseFov = workspace_CurrentCamera.FieldOfView
        };
        u166.savedZoom = math.clamp((workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude, 0.5, u166.savedMax);
        u166.d = u166.savedZoom;
        u7 = u166;
        RunService:BindToRenderStep("InterventionZoom", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 1197
            -- upvalues: zoomStep (ref), u166 (ref)
            zoomStep(u166);
        end);
    end;

    local d = u166.d;
    local os_clock_ret = os.clock();
    u166.phase = "in";
    u166.from = d;
    u166.to = 0.5;
    u166.zoomTime = 0;
    u166.t0 = os_clock_ret;

    if not u166.vm then
        buildViewmodel(u166);
    end;

    hideHud(u166);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u166.fovTween then
        u166.fovTween:Cancel();
    end;

    workspace_CurrentCamera.FieldOfView = 90;
    u166.fovTween = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FieldOfView = u166.baseFov
    });
    u166.fovTween:Play();
end;

function u6.stop(p168, p169) -- Line: 1221
    -- upvalues: u7 (ref), dropViewmodel (copy), finish (copy), showBodyOnExit (copy)
    local v170 = u7;

    if not v170 or v170.char ~= p168 then
        return;
    end;

    dropViewmodel(v170);

    if p169 then
        finish(v170);

        return;
    end;

    if v170.phase ~= "out" then
        local d = v170.d;
        local savedZoom = v170.savedZoom;
        local os_clock_ret = os.clock();
        v170.phase = "out";
        v170.from = d;
        v170.to = savedZoom;
        v170.zoomTime = 0.35;
        v170.t0 = os_clock_ret;
        showBodyOnExit(v170);
    end;
end;

function u6.chamber(p171) -- Line: 1235
    -- upvalues: u7 (ref), removeScope (copy)
    local v172 = u7;

    if not (v172 and (v172.char == p171 and (v172.phase == "in" and v172.chamber))) then
        return;
    end;

    removeScope(v172);
    v172.track:Stop(0);
    v172.chamber:Stop(0);
    v172.chamber:Play(0);

    if v172.dof then
        v172.dof:Destroy();
        v172.dof = nil;
    end;
end;

function u6.shotInfo() -- Line: 1247
    -- upvalues: u7 (ref), targetRects (copy), covers (copy), u5 (copy)
    local v173 = u7;

    if not (v173 and v173.scoped) then
        return nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v174 = workspace_CurrentCamera.ViewportSize / 2;
    local v175 = {};

    for _, v in ipairs((targetRects(workspace_CurrentCamera))) do
        if covers(v, v174) then
            table.insert(v175, v);
        end;
    end;

    table.sort(v175, function(p176, p177) -- Line: 1260
        return p176.dist < p177.dist;
    end);
    local v178 = {};
    local v179 = {};

    for i, v in ipairs(v175) do
        table.insert(v178, v.model);
        local v180 = {};

        for _, child in ipairs(v.model:GetChildren()) do
            if child:IsA("BasePart") and u5[child.Name] then
                table.insert(v180, child);
            end;
        end;

        local RaycastParams_new_ret2 = RaycastParams.new();
        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret2.FilterDescendantsInstances = v180;
        local v181 = workspace:Raycast(workspace_CurrentCamera.CFrame.Position, workspace_CurrentCamera.CFrame.LookVector * 1500, RaycastParams_new_ret2);
        v179[i] = v181 and v181.Instance or false;
    end;

    return {
        Aim = workspace_CurrentCamera.CFrame,
        Targets = v178,
        Limbs = v179
    };
end;

function shared.SniperShot() -- Line: 1285
    -- upvalues: u6 (copy)
    local v182 = u6.shotInfo();

    if v182 == nil and shared.SniperShotOld then
        v182 = shared.SniperShotOld();
    end;

    return v182;
end;

local u183 = {};

for i, v in pairs({
    Start = 83448053863142,
    Idle = 71076230232333,
    End = 89684534051817
}) do
    local Animation3 = Instance.new("Animation");
    Animation3.AnimationId = "rbxassetid://" .. v;
    u183[i] = Animation3;
end;

local u184 = nil;
local Color3_fromRGB_ret4 = Color3.fromRGB(58, 86, 176);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local u185 = {};
local u186 = setmetatable({}, {
    __mode = "k"
});
local u187 = {
    Open = { 98511798229587, 1, 0 },
    Close = { 73676330489029, 1, 0.14 },
    Loop = { 74169287859089, 1, 0 },
    Hover = { 101187667472981, 1, 0 },
    Select = { 106034493223424, 1, 0 }
};

local function laptopSfx(p188, p189) -- Line: 1323
    -- upvalues: u187 (copy)
    local v190 = u187[p188];
    local Sound = Instance.new("Sound");
    Sound.Name = "Laptop" .. p188;
    Sound.SoundId = "rbxassetid://" .. v190[1];
    Sound.Volume = v190[2];
    Sound.Looped = p189 == true;
    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
    Sound.Parent = workspace;
    Sound.TimePosition = v190[3];
    Sound:Play();

    if not p189 then
        Sound.Ended:Once(function() -- Line: 1335
            -- upvalues: Sound (copy)
            Sound:Destroy();
        end);
        game:GetService("Debris"):AddItem(Sound, 10);
    end;

    return Sound;
end;

local function startLaptopLoop(p191) -- Line: 1343
    -- upvalues: u184 (ref), u187 (copy)
    if p191.loopSfx ~= nil or (p191.ending or (p191.phase ~= "in" or u184 ~= p191)) then
        return;
    end;

    local Loop = u187.Loop;
    local Sound = Instance.new("Sound");
    Sound.Name = "LaptopLoop";
    Sound.SoundId = "rbxassetid://" .. Loop[1];
    Sound.Volume = Loop[2];
    Sound.Looped = true;
    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
    Sound.Parent = workspace;
    Sound.TimePosition = Loop[3];
    Sound:Play();
    p191.loopSfx = Sound;
end;

local function stopLaptopLoop(p192) -- Line: 1350
    -- upvalues: TweenService (copy)
    local loopSfx = p192.loopSfx;

    if not loopSfx then
        return;
    end;

    p192.loopSfx = false;
    TweenService:Create(loopSfx, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Volume = 0
    }):Play();
    task.delay(0.3, function() -- Line: 1357
        -- upvalues: loopSfx (copy)
        loopSfx:Destroy();
    end);
end;

local function screenLit(p193, p194) -- Line: 1362
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_new_ret2 (copy)
    p193.Color = p194 and Color3_fromRGB_ret4 or Color3_new_ret2;
    local Static = p193:FindFirstChild("Static");

    if Static then
        Static.Enabled = p194;
    end;
end;

local function screenFlicker(u195, p196) -- Line: 1370
    -- upvalues: u186 (copy), Color3_new_ret2 (copy), u185 (copy), Color3_fromRGB_ret4 (copy)
    local u197 = (u186[u195] or 0) + 1;
    u186[u195] = u197;

    if p196 then
        task.spawn(function() -- Line: 1377
            -- upvalues: u185 (ref), u186 (ref), u195 (copy), u197 (copy), Color3_fromRGB_ret4 (ref), Color3_new_ret2 (ref)
            local v198 = true;

            for _, v in ipairs(u185) do
                if u186[u195] ~= u197 or not u195.Parent then
                    return;
                end;

                local v199 = u195;
                v199.Color = v198 and Color3_fromRGB_ret4 or Color3_new_ret2;
                local Static = v199:FindFirstChild("Static");

                if Static then
                    Static.Enabled = v198;
                end;

                task.wait(v);
                v198 = not v198;
            end;

            if u186[u195] == u197 and u195.Parent then
                local v200 = u195;
                v200.Color = Color3_fromRGB_ret4 or Color3_new_ret2;
                local Static = v200:FindFirstChild("Static");

                if Static then
                    Static.Enabled = true;
                end;
            end;
        end);

        return;
    end;

    u195.Color = Color3_new_ret2;
    local Static = u195:FindFirstChild("Static");

    if Static then
        Static.Enabled = false;
    end;
end;

local Vector2_new_ret = Vector2.new(1920, 1143);

local function whiteFlash(p201, u202) -- Line: 1403
    -- upvalues: LocalPlayer (copy), TweenService (copy)
    local v203 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v203 then
        return;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "LaptopFlash";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 30;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(1, 1, 1);
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = v203;
    task.delay(p201, function() -- Line: 1419
        -- upvalues: TweenService (ref), Frame (copy), u202 (copy), ScreenGui (copy)
        TweenService:Create(Frame, TweenInfo.new(u202, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
        task.delay(u202, function() -- Line: 1421
            -- upvalues: ScreenGui (ref)
            ScreenGui:Destroy();
        end);
    end);
end;

local function mapTargets(p204) -- Line: 1437
    local Live = workspace:FindFirstChild("Live");
    local v205 = {};

    for _, v in ipairs(Live and Live:GetChildren() or {}) do
        local v206 = v:IsA("Model");

        if v206 then
            if v == p204.char then
                v206 = false;
            else
                v206 = v:FindFirstChildOfClass("Humanoid");
            end;
        end;

        local v207;

        if v206 then
            v207 = v:FindFirstChild("HumanoidRootPart");
        else
            v207 = v206;
        end;

        if v207 and v206.Health > 0 then
            local v208 = {
                model = v,
                root = v207,
                hum = v206,
                torso = v:FindFirstChild("Torso") or (v:FindFirstChild("UpperTorso") or v207)
            };
            table.insert(v205, v208);
        end;
    end;

    return v205;
end;

local function targetPoint(p209) -- Line: 1450
    local v210, v211 = workspace.CurrentCamera:WorldToViewportPoint(p209.torso.Position);
    local Vector2_new_ret2 = Vector2.new(v210.X, v210.Y);

    if v211 then
        if p209.model.Parent == nil then
            v211 = false;
        else
            v211 = p209.hum.Health > 0;
        end;
    end;

    return Vector2_new_ret2, v211;
end;

local u212 = 100;
local u213 = nil;
local u214 = nil;

local function hudRefs(p215, p216) -- Line: 1460
    p216.drag = p216.drag or p215:FindFirstChild("Drag", true);
    p216.amount = p216.amount or p215:FindFirstChild("Amount", true);
    p216.elapsed = p216.elapsed or p215:FindFirstChild("Elapsed", true);
    p216.rec = p216.rec or p215:FindFirstChild("RecIcon", true);
    p216.fps = p216.fps or p215:FindFirstChild("FPS", true);
    p216.battery = p216.battery or p215:FindFirstChild("BatteryPercent", true);
    local RightSide = p215:FindFirstChild("RightSide", true);

    if RightSide then
        RightSide = RightSide:FindFirstChild("Top");
    end;

    local insight = p216.insight;

    if insight then
        RightSide = insight;
    elseif RightSide then
        RightSide = RightSide:FindFirstChild("LowerText");
    end;

    p216.insight = RightSide;
    local v217 = not p216.info and p215:FindFirstChild("LeftInfo", true);

    if v217 then
        p216.info = {};

        for _, child in ipairs(v217:GetChildren()) do
            if child:IsA("TextLabel") and child.Name ~= "Title" then
                table.insert(p216.info, child);
                child.LayoutOrder = #p216.info;
            end;
        end;
    end;

    return p216;
end;

local function fillScreen(p218) -- Line: 1483
    -- upvalues: hudRefs (copy)
    local StrafingRunUI = script.Parent:FindFirstChild("StrafingRunUI");

    if not (p218 and StrafingRunUI) then
        return nil;
    end;

    p218:ClearAllChildren();
    local v219 = {};

    for _, child in ipairs(StrafingRunUI:GetChildren()) do
        if child:IsA("ScreenGui") then
            table.insert(v219, child);
        end;
    end;

    table.sort(v219, function(p220, p221) -- Line: 1495
        return p220.DisplayOrder < p221.DisplayOrder;
    end);
    local v222 = {};

    for i, v in ipairs(v219) do
        local Frame = Instance.new("Frame");
        Frame.Name = v.Name;
        Frame.BackgroundTransparency = 1;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.ZIndex = i;

        for _, child in ipairs(v:GetChildren()) do
            child:Clone().Parent = Frame;
        end;

        Frame.Parent = p218;
        hudRefs(Frame, v222);
    end;

    return v222;
end;

local function targetName(p223) -- Line: 1514
    -- upvalues: Players (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p223.model);

    return string.upper((string.sub(PlayerFromCharacter and PlayerFromCharacter.DisplayName or (p223.hum.DisplayName ~= "" and p223.hum.DisplayName or p223.model.Name), 1, 20)));
end;

local function setText(p224, p225) -- Line: 1520
    if p224 and p224.Text ~= p225 then
        p224.Text = p225;
    end;
end;

local function hudStep(p226, p227, p228, p229) -- Line: 1526
    -- upvalues: u213 (ref), u212 (ref), u214 (ref), mapTargets (copy), Players (copy)
    local os_clock_ret = os.clock();

    if u213 then
        local v230 = os_clock_ret - u213;
        u212 = v230 > 1 and math.min(100, u212 + v230 * 0.2) or math.max(1, u212 - v230 * 1);
    end;

    u213 = os_clock_ret;
    local battery = p227.battery;
    local v231 = math.ceil(u212) .. "%";

    if battery and battery.Text ~= v231 then
        battery.Text = v231;
    end;

    local v232 = os_clock_ret - (p227.frameAt or os_clock_ret);
    p227.frameAt = os_clock_ret;

    if v232 > 0 and v232 < 1 then
        u214 = u214 and u214 + (1 / v232 - u214) * 0.1 or 1 / v232;
    end;

    if u214 and (not p227.fpsAt or os_clock_ret - p227.fpsAt >= 0.5) then
        p227.fpsAt = os_clock_ret;
        local fps = p227.fps;
        local v233 = math.floor(u214 + 0.5) .. "FPS";

        if fps and fps.Text ~= v233 then
            fps.Text = v233;
        end;
    end;

    local v234 = os_clock_ret - (p228 or os_clock_ret);
    local math_floor_ret = math.floor(v234);
    local elapsed = p227.elapsed;
    local string_format_ret = string.format("%02d:%02d:%02d", math_floor_ret // 3600, math_floor_ret // 60 % 60, math_floor_ret % 60);

    if elapsed and elapsed.Text ~= string_format_ret then
        elapsed.Text = string_format_ret;
    end;

    if p227.rec then
        local v235 = v234 % 4 < 3;

        if p227.rec.Visible ~= v235 then
            p227.rec.Visible = v235;
        end;
    end;

    local Attribute = p226.char:GetAttribute("LaptopMapTime");

    if Attribute then
        local insight = p227.insight;
        local math_max_ret = math.max(0, Attribute - (p229 and (os_clock_ret - p229.t0 or 0) or 0));
        local v236 = math.ceil(math_max_ret) .. "s";

        if insight and insight.Text ~= v236 then
            insight.Text = v236;
        end;
    end;

    if p229 then
        local amount = p227.amount;
        local v237 = p229.picked .. "/" .. p229.need;

        if amount and amount.Text ~= v237 then
            amount.Text = v237;
        end;
    end;

    if p227.senseAt and os_clock_ret - p227.senseAt < 0.1 then
        return;
    end;

    p227.senseAt = os_clock_ret;
    local HumanoidRootPart = p226.char:FindFirstChild("HumanoidRootPart");
    local v238 = 0;
    local v239 = nil;
    local v240 = nil;

    for _, v in ipairs(p229 and p229.targets or mapTargets(p226)) do
        if v.model.Parent and v.hum.Health > 0 then
            v238 = v238 + 1;
            local v241;

            if HumanoidRootPart then
                v241 = (v.root.Position - HumanoidRootPart.Position).Magnitude;
            else
                v241 = HumanoidRootPart;
            end;

            if v241 and (not v239 or v241 < v239) then
                v240 = v;
                v239 = v241;
            end;
        end;
    end;

    if not p229 then
        local amount = p227.amount;
        local v242 = "0/" .. math.min(3, v238);

        if amount and amount.Text ~= v242 then
            amount.Text = v242;
        end;
    end;

    local v243;

    if p229 then
        v243 = p229.hover and not p229.hover.picked and p229.hover;

        if not v243 then
            if p229.focus and not p229.focus.picked then
                v243 = p229.focus or nil;
            else
                v243 = nil;
            end;
        end;
    else
        v243 = nil;
    end;

    local v244 = v243 or v240;

    if v244 then
        if HumanoidRootPart then
            HumanoidRootPart = (v244.root.Position - HumanoidRootPart.Position).Magnitude;
        end;
    else
        HumanoidRootPart = v244;
    end;

    local v245 = p227.info or {};
    local v246 = v245[1];
    local string_format_ret2 = string.format("SIGNALS: %02d", v238);

    if v246 and v246.Text ~= string_format_ret2 then
        v246.Text = string_format_ret2;
    end;

    local v247 = v245[2];
    local v248;

    if v243 then
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(v243.model);
        v248 = string.upper((string.sub(PlayerFromCharacter and PlayerFromCharacter.DisplayName or (v243.hum.DisplayName ~= "" and v243.hum.DisplayName or v243.model.Name), 1, 20))) or "NONE";
    else
        v248 = "NONE";
    end;

    local v249 = "LOCK: " .. v248;

    if v247 and v247.Text ~= v249 then
        v247.Text = v249;
    end;

    local v250 = v245[3];
    local v251 = HumanoidRootPart and string.format("RANGE: %dM", (math.floor(HumanoidRootPart))) or "RANGE: --";

    if v250 and v250.Text ~= v251 then
        v250.Text = v251;
    end;
end;

local function nearestTarget(p252) -- Line: 1586
    local v253 = workspace.CurrentCamera.ViewportSize / 2;
    local v254 = nil;
    local v255 = nil;

    for _, v in ipairs(p252.targets) do
        if not v.picked then
            local v256, v257 = workspace.CurrentCamera:WorldToViewportPoint(v.torso.Position);
            local Vector2_new_ret2 = Vector2.new(v256.X, v256.Y);

            if v257 then
                if v.model.Parent == nil then
                    v257 = false;
                else
                    v257 = v.hum.Health > 0;
                end;
            end;

            if v257 and (not v254 or (Vector2_new_ret2 - v253).Magnitude < v254) then
                v254 = (Vector2_new_ret2 - v253).Magnitude;
                v255 = v;
            end;
        end;
    end;

    return v255;
end;

local function focusStep(p258, p259) -- Line: 1600
    local v260;

    if p258.focus then
        local focus = p258.focus;
        local v261, v262 = workspace.CurrentCamera:WorldToViewportPoint(focus.torso.Position);
        v260 = Vector2.new(v261.X, v261.Y);

        if v262 and focus.model.Parent ~= nil then
            local _ = focus.hum.Health > 0;
        end;

        if not v260 then
            v260 = workspace.CurrentCamera.ViewportSize / 2;
        end;
    else
        v260 = workspace.CurrentCamera.ViewportSize / 2;
    end;

    local v263 = nil;
    local v264 = nil;

    for _, v in ipairs(p258.targets) do
        if v ~= p258.focus and not v.picked then
            local v265, v266 = workspace.CurrentCamera:WorldToViewportPoint(v.torso.Position);
            local Vector2_new_ret2 = Vector2.new(v265.X, v265.Y);

            if v266 then
                if v.model.Parent == nil then
                    v266 = false;
                else
                    v266 = v.hum.Health > 0;
                end;
            end;

            local v267 = Vector2_new_ret2 - v260;

            if v266 and v267.Magnitude > 1 then
                local v268 = v267.Unit:Dot(p259);

                if v268 > 0.3 and (not v263 or v267.Magnitude / v268 < v263) then
                    v263 = v267.Magnitude / v268;
                    v264 = v;
                end;
            end;
        end;
    end;

    if v264 then
        p258.focus = v264;
    end;
end;

local function pickTarget(p269, p270) -- Line: 1620
    -- upvalues: laptopSfx (copy)
    local map = p269.map;

    if not (map and (not p270.picked and map.picked < map.need)) then
        return;
    end;

    p270.picked = true;
    map.picked = map.picked + 1;
    laptopSfx("Select");
    local Communicate = p269.char:FindFirstChild("Communicate");

    if Communicate then
        Communicate:FireServer({
            Goal = "LaptopTarget",
            Target = p270.model
        });
    end;
end;

local function mapArea(p271) -- Line: 1634
    local Map = workspace:FindFirstChild("Map");
    local v272;

    if Map then
        v272 = Map:FindFirstChild("MainPart");
    else
        v272 = Map;
    end;

    if v272 and v272:IsA("BasePart") then
        return Vector3.new(v272.Position.X, p271.Position.Y, v272.Position.Z), math.max(v272.Size.X, v272.Size.Z);
    end;

    local v273 = nil;
    local v274 = nil;

    for _, v in ipairs(Map and Map:GetDescendants() or {}) do
        if v:IsA("BasePart") and math.abs(v.Position.Y - p271.Position.Y) < 300 then
            local v275 = v.Position - v.Size / 2;
            local v276 = v.Position + v.Size / 2;

            if v273 then
                v273 = v273:Min(v275) or v275;
            else
                v273 = v275;
            end;

            if v274 then
                v274 = v274:Max(v276) or v276;
            else
                v274 = v276;
            end;
        end;
    end;

    if not v273 then
        return p271.Position, 600;
    end;

    local v277 = (v273 + v274) / 2;

    return Vector3.new(v277.X, p271.Position.Y, v277.Z), math.max(v274.X - v273.X, v274.Z - v273.Z);
end;

local function hoverAt(p278, p279) -- Line: 1655
    local v280 = nil;
    local v281 = nil;

    for _, v in ipairs(p278.targets) do
        if not v.picked and v.shown then
            local v282, v283 = workspace.CurrentCamera:WorldToViewportPoint(v.torso.Position);
            local Vector2_new_ret2 = Vector2.new(v282.X, v282.Y);

            if v283 then
                if v.model.Parent == nil then
                    v283 = false;
                else
                    v283 = v.hum.Health > 0;
                end;
            end;

            local Magnitude = (Vector2_new_ret2 - p279).Magnitude;

            if v283 and (Magnitude <= (p278.iconPx or 56 * p278.k) * (p278.hover == v and 1.3 or 1) / 2 + 4 * p278.k and (not v280 or Magnitude < v280)) then
                v281 = v;
                v280 = Magnitude;
            end;
        end;
    end;

    return v281;
end;

local function buildMapGui() -- Line: 1669
    -- upvalues: hudRefs (copy)
    local Folder = Instance.new("Folder");
    Folder.Name = "LaptopMapView";
    local StrafingRunUI = script.Parent:FindFirstChild("StrafingRunUI");
    local v284 = {};

    for _, v in ipairs(StrafingRunUI and StrafingRunUI:GetChildren() or {}) do
        if v:IsA("ScreenGui") then
            local v285 = v:Clone();
            v285.ResetOnSpawn = false;
            v285.DisplayOrder = v285.DisplayOrder + 20;
            v285.Enabled = true;
            v285.Parent = Folder;
            hudRefs(v285, v284);
        elseif v:IsA("BillboardGui") then
            local Glow = v:FindFirstChild("Glow");

            if Glow and Glow.ImageColor3 ~= Color3.new(1, 1, 1) then
                v284.pickedColor = Glow.ImageColor3;
            else
                v284.marker = v;
            end;
        end;
    end;

    v284.dragSize = v284.drag and v284.drag.Size;
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "LaptopMapInput";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 25;
    ScreenGui.Parent = Folder;
    v284.input = ScreenGui;

    return Folder, v284;
end;

local function mapStep(p286) -- Line: 1702
    -- upvalues: TweenService (copy), UserInputService (copy), nearestTarget (copy), hoverAt (copy), laptopSfx (copy), hudStep (copy)
    local map = p286.map;

    if not map then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v287 = os.clock() - map.t0;
    local Value = TweenService:GetValue(math.clamp(v287 / 1.2, 0, 1), Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
    local center = map.center;
    local v288 = math.sin(v287 * 0.35) * 8;
    local v289 = map.height * (1.3 - 0.3 * Value);
    local v290 = math.cos(v287 * 0.27) * 8;
    local v291 = center + Vector3.new(v288, v289, v290);
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    workspace_CurrentCamera.CFrame = CFrame.lookAt(v291, v291 - Vector3.new(0, 1, 0), Vector3.new(-0, -0, -1)) * CFrame.Angles(0, 0, math.sin(v287 * 0.2) * 0.015);
    UserInputService.MouseBehavior = Enum.MouseBehavior.Default;

    if UserInputService.GamepadEnabled and (map.picked < map.need and (not map.focus or map.focus.picked)) then
        map.focus = nearestTarget(map);
    end;

    local v292 = UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil;
    local v293;

    if v292 then
        v293 = nil;
    else
        v293 = hoverAt(map, UserInputService:GetMouseLocation()) or nil;
    end;

    map.hover = v293;
    local hover = map.hover;

    if not hover then
        if v292 then
            hover = map.focus or nil;
        else
            hover = nil;
        end;
    end;

    if hover ~= map.sfxHot then
        map.sfxHot = hover;

        if hover and not hover.picked then
            laptopSfx("Hover");
        end;
    end;

    local v294 = 1 - TweenService:GetValue(math.clamp(v287 / 0.5, 0, 1), Enum.EasingStyle.Exponential, Enum.EasingDirection.Out);
    local ui = map.ui;
    local v295 = v287 * 45 % 360;

    for _, v in ipairs(map.targets) do
        local v296, v297 = workspace.CurrentCamera:WorldToViewportPoint(v.torso.Position);
        Vector2.new(v296.X, v296.Y);

        if v297 then
            if v.model.Parent == nil then
                v297 = false;
            else
                v297 = v.hum.Health > 0;
            end;
        end;

        if v.icon and (not v.picked and v.icon.Rotation ~= v295) then
            v.icon.Rotation = v295;
        end;

        local v298 = not v.picked and (map.hover == v and true or map.focus == v);

        if not v297 then
            v297 = v.picked and v.model.Parent ~= nil;
        end;

        v.shown = v297;
        local marker = v.marker;

        if marker then
            if marker.Enabled ~= v.shown then
                marker.Enabled = v.shown;
            end;

            local v299 = (v298 or v.picked) and 1.3 or 1;

            if v.scale ~= v299 then
                v.scale = v299;
                local markerSize = map.markerSize;
                marker.Size = UDim2.new(markerSize.X.Scale * v299, markerSize.X.Offset * v299, markerSize.Y.Scale * v299, markerSize.Y.Offset * v299);
            end;

            if v.picked and (not v.lit and ui.pickedColor) then
                v.lit = true;

                if v.glow then
                    v.glow.ImageColor3 = ui.pickedColor;
                end;

                if v.icon then
                    v.icon.ImageColor3 = ui.pickedColor;
                end;
            end;

            if v.fade ~= v294 then
                v.fade = v294;

                if v.glow then
                    v.glow.ImageTransparency = v.glowT + (1 - v.glowT) * v294;
                end;

                if v.icon then
                    v.icon.ImageTransparency = v.iconT + (1 - v.iconT) * v294;
                end;
            end;
        end;
    end;

    if ui.drag then
        local v300;

        if v292 and map.focus then
            local focus = map.focus;
            local v301, v302 = workspace.CurrentCamera:WorldToViewportPoint(focus.torso.Position);
            v300 = Vector2.new(v301.X, v301.Y);

            if v302 and focus.model.Parent ~= nil then
                local _ = focus.hum.Health > 0;
            end;

            if not v300 then
                v300 = UserInputService:GetMouseLocation();
            end;
        else
            v300 = UserInputService:GetMouseLocation();
        end;

        if map.aim and v292 then
            v300 = map.aim:Lerp(v300, 0.3) or v300;
        end;

        map.aim = v300;
        local v303 = map.hover and not map.hover.picked or v292 and map.focus and not map.focus.picked;
        local os_clock_ret = os.clock();
        local math_min_ret = math.min(os_clock_ret - (map.lastAim or os_clock_ret), 0.1);
        map.lastAim = os_clock_ret;
        map.box = map.box + ((v303 and 0.78 or 1) - map.box) * (1 - 0.75 ^ (math_min_ret * 60));
        local dragSize = ui.dragSize;
        ui.drag.Position = UDim2.fromOffset(map.aim.X, map.aim.Y);
        ui.drag.Size = UDim2.new(dragSize.X.Scale * map.box, dragSize.X.Offset * map.box, dragSize.Y.Scale * map.box, dragSize.Y.Offset * map.box);
    end;

    hudStep(p286, ui, p286.screenAt or map.t0, map);
end;

local u304 = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Zero" };
local u305 = { "ButtonL1", "ButtonL2", "ButtonR2", "ButtonR1" };

local function laptopCloseKeys() -- Line: 1785
    -- upvalues: LocalPlayer (copy), u304 (copy), u305 (copy)
    local v306 = {};
    local v307 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if v307 then
        v307 = v307:FindFirstChild("Hotbar");
    end;

    if v307 then
        v307 = v307:FindFirstChild("Backpack");
    end;

    if v307 then
        v307 = v307:FindFirstChild("Hotbar");
    end;

    if not v307 then
        return v306;
    end;

    for i, v in ipairs(u304) do
        local v308 = v307:FindFirstChild((tostring(i)));

        if v308 then
            v308 = v308:FindFirstChild("Base");
        end;

        if v308 then
            v308 = v308:FindFirstChild("ToolName");
        end;

        if v308 and v308.Text == "Strafing Run" then
            table.insert(v306, Enum.KeyCode[v]);

            if u305[i] then
                local success, result = pcall(function() -- Line: 1801
                    -- upvalues: LocalPlayer (ref), i (copy), u305 (ref)
                    return Enum.KeyCode[LocalPlayer:GetAttribute("S_ControllerSkill" .. i) or u305[i]];
                end);

                if success and result then
                    table.insert(v306, result);

                    return v306;
                end;
            end;

            break;
        end;
    end;

    return v306;
end;

local u309 = {};

local function showClouds() -- Line: 1816
    -- upvalues: u309 (copy)
    for i in pairs(u309) do
        if i.Parent then
            i.Enabled = true;
        end;
    end;

    table.clear(u309);
end;

local function hideClouds() -- Line: 1825
    -- upvalues: u309 (copy)
    for i in pairs(u309) do
        if i.Parent then
            i.Enabled = true;
        end;
    end;

    table.clear(u309);
    local WeatherFX = workspace:FindFirstChild("WeatherFX");

    if WeatherFX then
        WeatherFX = WeatherFX:FindFirstChild("Active");
    end;

    if not WeatherFX then
        return;
    end;

    for _, descendant in ipairs(WeatherFX:GetDescendants()) do
        if descendant:IsA("SurfaceGui") and descendant.Enabled then
            descendant.Enabled = false;
            u309[descendant] = true;
        end;
    end;
end;

local function leaveMap(p310, p311) -- Line: 1840
    -- upvalues: u309 (copy), RunService (copy), UserInputService (copy), whiteFlash (copy), TweenService (copy)
    local map = p310.map;

    if not map then
        return;
    end;

    p310.map = nil;

    for i in pairs(u309) do
        if i.Parent then
            i.Enabled = true;
        end;
    end;

    table.clear(u309);
    RunService:UnbindFromRenderStep("LaptopMap");
    game:GetService("ContextActionService"):UnbindAction("LaptopTargetMove");
    game:GetService("ContextActionService"):UnbindAction("LaptopTargetPick");
    game:GetService("ContextActionService"):UnbindAction("LaptopClose");
    UserInputService.MouseIconEnabled = false;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    workspace_CurrentCamera.CFrame = map.from;
    workspace_CurrentCamera.CameraType = map.camType == Enum.CameraType.Scriptable and Enum.CameraType.Custom or map.camType;
    map.cc:Destroy();
    map.gui:Destroy();

    if p311 then
        p310.fromMap = true;
        whiteFlash(0.1, 0.25);
        workspace_CurrentCamera.FieldOfView = 35;
        p310.fovTween = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FieldOfView = p310.baseFov or 70
        });
        p310.fovTween:Play();
    end;
end;

local function enterMap(u312) -- Line: 1866
    -- upvalues: u184 (ref), u187 (copy), LocalPlayer (copy), whiteFlash (copy), mapArea (copy), buildMapGui (copy), hideClouds (copy), Vector2_new_ret (copy), UserInputService (copy), mapTargets (copy), hoverAt (copy), pickTarget (copy), focusStep (copy), nearestTarget (copy), laptopCloseKeys (copy), showAuras (copy), RunService (copy), mapStep (copy)
    if u312.map or (u312.phase ~= "in" or u312.ending) then
        return;
    end;

    if u312.loopSfx == nil and not (u312.ending or (u312.phase ~= "in" or u184 ~= u312)) then
        local Loop = u187.Loop;
        local Sound = Instance.new("Sound");
        Sound.Name = "LaptopLoop";
        Sound.SoundId = "rbxassetid://" .. Loop[1];
        Sound.Volume = Loop[2];
        Sound.Looped = true;
        Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
        Sound.Parent = workspace;
        Sound.TimePosition = Loop[3];
        Sound:Play();
        u312.loopSfx = Sound;
    end;

    local HumanoidRootPart = u312.char:FindFirstChild("HumanoidRootPart");
    local v313 = LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not (HumanoidRootPart and v313) then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u312.sway then
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * u312.sway:Inverse();
        u312.sway = nil;
    end;

    u312.zoomAt = nil;

    if u312.fovTween then
        u312.fovTween:Cancel();
        u312.fovTween = nil;
    end;

    workspace_CurrentCamera.FieldOfView = u312.baseFov or workspace_CurrentCamera.FieldOfView;
    whiteFlash(0.05, 0.3);
    local v314, v315 = mapArea(HumanoidRootPart);
    local v316 = {
        from = workspace_CurrentCamera.CFrame,
        camType = workspace_CurrentCamera.CameraType,
        t0 = os.clock(),
        center = v314
    };
    local v317 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
    v316.height = v315 / 2 / math.tan(v317) * 1.05;
    local v318, v319 = buildMapGui();
    v316.gui = v318;
    v316.ui = v319;
    v316.gui.Parent = v313;
    hideClouds();
    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    v316.k = math.min(ViewportSize.Y / Vector2_new_ret.Y, ViewportSize.X / Vector2_new_ret.X);
    v316.iconPx = 56 * v316.k;

    if UserInputService.PreferredInput == Enum.PreferredInput.Touch then
        v316.iconPx = math.max(v316.iconPx, 48);
    end;

    v316.box = 1;
    v316.targets = mapTargets(u312);
    v316.need = math.min(3, #v316.targets);
    v316.picked = 0;
    v316.stickArmed = true;
    local marker = v316.ui.marker;

    if marker then
        local Glow = marker:FindFirstChild("Glow");
        local v320;

        if Glow then
            v320 = Glow:FindFirstChild("Icon");
        else
            v320 = Glow;
        end;

        local v321 = v316.iconPx / math.max((Glow and Glow.Size.X.Scale or 1) * (v320 and v320.Size.X.Scale or 1), 0.01);
        v316.markerSize = UDim2.fromOffset(v321, v321);
    end;

    for _, v in ipairs(v316.targets) do
        if marker then
            local v322 = marker:Clone();
            v322.Adornee = v.torso;
            v322.MaxDistance = (1 / 0);
            v322.Enabled = false;
            v322.Parent = v316.gui;
            v.marker = v322;
            v.glow = v322:FindFirstChild("Glow");
            local v323 = v.glow and v.glow:FindFirstChild("Icon");
            v.icon = v323;
            v.glowT = v.glow and v.glow.ImageTransparency;
            v.iconT = v.icon and v.icon.ImageTransparency;
        end;
    end;

    local TextButton = Instance.new("TextButton");
    TextButton.Name = "Picker";
    TextButton.BackgroundTransparency = 1;
    TextButton.Text = "";
    TextButton.AutoButtonColor = false;
    TextButton.Size = UDim2.fromScale(1, 1);
    TextButton.ZIndex = 50;
    TextButton.Parent = v316.ui.input;
    TextButton.InputBegan:Connect(function(p324) -- Line: 1939
        -- upvalues: u312 (copy), UserInputService (ref), hoverAt (ref), pickTarget (ref)
        local map = u312.map;

        if not map then
            return;
        end;

        local v325 = nil;

        if p324.UserInputType == Enum.UserInputType.MouseButton1 then
            v325 = UserInputService:GetMouseLocation();
        elseif p324.UserInputType == Enum.UserInputType.Touch then
            v325 = Vector2.new(p324.Position.X, p324.Position.Y) + game:GetService("GuiService"):GetGuiInset();
        end;

        if v325 then
            v325 = hoverAt(map, v325);
        end;

        if v325 then
            pickTarget(u312, v325);
        end;
    end);
    local ContextActionService = game:GetService("ContextActionService");
    local u326 = {
        [Enum.KeyCode.DPadLeft] = Vector2.new(-1, 0),
        [Enum.KeyCode.DPadRight] = Vector2.new(1, 0),
        [Enum.KeyCode.DPadUp] = Vector2.new(0, -1),
        [Enum.KeyCode.DPadDown] = Vector2.new(0, 1)
    };
    ContextActionService:BindActionAtPriority("LaptopTargetMove", function(p327, p328, p329) -- Line: 1957
        -- upvalues: u312 (copy), u326 (copy), focusStep (ref)
        local map = u312.map;

        if not map or p328 == Enum.UserInputState.Cancel then
            return Enum.ContextActionResult.Pass;
        end;

        local v330 = nil;

        if p329.KeyCode == Enum.KeyCode.Thumbstick1 then
            local Vector2_new_ret2 = Vector2.new(p329.Position.X, -p329.Position.Y);

            if Vector2_new_ret2.Magnitude < 0.6 then
                map.stickArmed = true;
            elseif map.stickArmed then
                map.stickArmed = false;
                v330 = Vector2_new_ret2.Unit;
            end;
        elseif p328 == Enum.UserInputState.Begin then
            v330 = u326[p329.KeyCode];
        end;

        if v330 then
            focusStep(map, v330);
        end;

        return Enum.ContextActionResult.Sink;
    end, false, 3000, Enum.KeyCode.Thumbstick1, Enum.KeyCode.DPadLeft, Enum.KeyCode.DPadRight, Enum.KeyCode.DPadUp, Enum.KeyCode.DPadDown);
    ContextActionService:BindActionAtPriority("LaptopTargetPick", function(p331, p332) -- Line: 1979
        -- upvalues: u312 (copy), nearestTarget (ref), pickTarget (ref)
        local map = u312.map;

        if not map or p332 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        end;

        if not map.focus or map.focus.picked then
            map.focus = nearestTarget(map);
        end;

        if map.focus then
            pickTarget(u312, map.focus);
        end;

        return Enum.ContextActionResult.Sink;
    end, false, 3000, Enum.KeyCode.ButtonA, Enum.KeyCode.ButtonR2);
    local v333 = laptopCloseKeys();

    if #v333 > 0 then
        ContextActionService:BindActionAtPriority("LaptopClose", function(p334, p335) -- Line: 1994
            -- upvalues: u312 (copy)
            if not u312.map or p335 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Pass;
            end;

            local Communicate = u312.char:FindFirstChild("Communicate");

            if Communicate then
                Communicate:FireServer({
                    Goal = "LaptopClose"
                });
            end;

            return Enum.ContextActionResult.Sink;
        end, false, 3100, table.unpack(v333));
    end;

    UserInputService.MouseIconEnabled = false;
    local Communicate = u312.char:FindFirstChild("Communicate");

    if Communicate then
        Communicate:FireServer({
            Goal = "LaptopMap"
        });
    end;

    v316.cc = Instance.new("ColorCorrectionEffect");
    v316.cc.Name = "LaptopMapView";
    v316.cc.Saturation = -1;
    v316.cc.Contrast = 0.1;
    v316.cc.Parent = workspace_CurrentCamera;
    u312.map = v316;

    if u312.armsVisible ~= false then
        u312.armsVisible = false;

        for _, v in ipairs(u312.parts) do
            v.LocalTransparencyModifier = 1;
        end;
    end;

    for _, v in ipairs(u312.body) do
        v.LocalTransparencyModifier = 0;
    end;

    showAuras(u312);
    workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
    RunService:BindToRenderStep("LaptopMap", Enum.RenderPriority.Camera.Value + 3, function() -- Line: 2022
        -- upvalues: mapStep (ref), u312 (copy)
        mapStep(u312);
    end);
end;

local function tagOff(p336, p337) -- Line: 2027
    local v338;

    if p337 == p336.char then
        v338 = false;
    else
        v338 = p337:FindFirstChildOfClass("Humanoid");
    end;

    if not v338 then
        return;
    end;

    if v338.DisplayDistanceType ~= Enum.HumanoidDisplayDistanceType.None then
        table.insert(p336.tags, {
            v338,
            "DisplayDistanceType",
            v338.DisplayDistanceType,
            Enum.HumanoidDisplayDistanceType.None
        });
        v338.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
    end;

    local Head = p337:FindFirstChild("Head");

    for _, v in ipairs(Head and Head:GetChildren() or {}) do
        if v:IsA("BillboardGui") and v.Enabled then
            table.insert(p336.tags, {
                v,
                "Enabled",
                true,
                false
            });
            v.Enabled = false;
        end;
    end;
end;

local function hideTags(u339) -- Line: 2045
    -- upvalues: tagOff (copy)
    if u339.tags then
        return;
    end;

    u339.tags = {};
    local Live = workspace:FindFirstChild("Live");

    if not Live then
        return;
    end;

    for _, child in ipairs(Live:GetChildren()) do
        tagOff(u339, child);
    end;

    u339.tagCon = Live.ChildAdded:Connect(function(u340) -- Line: 2057
        -- upvalues: u339 (copy), tagOff (ref)
        task.delay(0.5, function() -- Line: 2058
            -- upvalues: u339 (ref), u340 (copy), tagOff (ref)
            if u339.tags and u340.Parent then
                tagOff(u339, u340);
            end;
        end);
    end);
end;

local function showTags(p341) -- Line: 2066
    if p341.tagCon then
        p341.tagCon:Disconnect();
        p341.tagCon = nil;
    end;

    for _, v in ipairs(p341.tags or {}) do
        if v[1].Parent and v[1][v[2]] == v[4] then
            v[1][v[2]] = v[3];
        end;
    end;

    p341.tags = nil;
end;

local function dropLaptop(p342) -- Line: 2079
    -- upvalues: stopLaptopLoop (copy), leaveMap (copy), UserInputService (copy), showAuras (copy), showTags (copy), RunService (copy)
    stopLaptopLoop(p342);
    leaveMap(p342);

    if p342.fovTween then
        p342.fovTween:Cancel();
        p342.fovTween = nil;
    end;

    if p342.baseFov then
        workspace.CurrentCamera.FieldOfView = p342.baseFov;
    end;

    if p342.hud then
        p342.hud:Destroy();
        p342.hud = nil;

        if shared.BackpackVisibility then
            shared.BackpackVisibility(true);
        end;

        UserInputService.MouseIconEnabled = p342.savedMouseIcon;
    end;

    showAuras(p342);
    showTags(p342);
    RunService:UnbindFromRenderStep("LaptopViewmodel");

    if p342.bodyCon then
        p342.bodyCon:Disconnect();
        p342.bodyCon = nil;
    end;

    if p342.sway then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * p342.sway:Inverse();
        p342.sway = nil;
    end;

    if p342.vm then
        p342.vm:Destroy();
        p342.vm = nil;

        if p342.char.Parent then
            p342.char:SetAttribute("NoHeadFollow", p342.savedHeadFollow);
        end;
    end;
end;

local function finishLaptop(p343) -- Line: 2111
    -- upvalues: dropLaptop (copy), RunService (copy), LocalPlayer (copy), u8 (ref), u184 (ref)
    dropLaptop(p343);
    RunService:UnbindFromRenderStep("LaptopZoom");
    LocalPlayer.CameraMaxZoomDistance = p343.savedMax;

    if p343.d < p343.savedZoom then
        LocalPlayer.CameraMinZoomDistance = p343.savedZoom;
    end;

    LocalPlayer.CameraMinZoomDistance = p343.savedMin;
    local savedOffset = p343.savedOffset;

    if u8 == nil then
        local success, result = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success and result and result or false;
    end;

    local v344 = u8 and u8.activeCameraController;

    if v344 then
        pcall(v344.SetMouseLockOffset, v344, savedOffset);
    end;

    if u184 == p343 then
        u184 = nil;
    end;
end;

local function laptopOut(p345, p346) -- Line: 2125
    -- upvalues: dropLaptop (copy), showBodyOnExit (copy)
    if p345.phase == "out" then
        if not p346 then
            dropLaptop(p345);
        end;

        return;
    end;

    if not p346 then
        dropLaptop(p345);
    end;

    local d = p345.d;
    local savedZoom = p345.savedZoom;
    local os_clock_ret = os.clock();
    p345.phase = "out";
    p345.from = d;
    p345.to = savedZoom;
    p345.zoomTime = 0.35;
    p345.t0 = os_clock_ret;
    showBodyOnExit(p345);
end;

local function laptopStep(p347) -- Line: 2139
    -- upvalues: showBodyOnExit (copy), u186 (copy), Color3_new_ret2 (copy), u185 (copy), Color3_fromRGB_ret4 (copy), u184 (ref), u187 (copy), TweenService (copy), hudStep (copy), hideAuras (copy), holdAuras (copy), showAuras (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local v348 = (CFrame2.Position - workspace_CurrentCamera.Focus.Position).Magnitude < 1;

    if not (p347.idleOn or (p347.start.Length <= 0 or p347.start.TimePosition < p347.start.Length - 0.1 and p347.start.IsPlaying)) then
        p347.idleOn = true;

        if not p347.ending then
            p347.idle:Play(0.1);
        end;
    end;

    if p347.map then
        return;
    end;

    if p347.ending and (p347.phase == "in" and (p347.stow.IsPlaying and (p347.stow.TimePosition >= 0.25 and p347.phase ~= "out"))) then
        local d = p347.d;
        local savedZoom = p347.savedZoom;
        local os_clock_ret = os.clock();
        p347.phase = "out";
        p347.from = d;
        p347.to = savedZoom;
        p347.zoomTime = 0.35;
        p347.t0 = os_clock_ret;
        showBodyOnExit(p347);
    end;

    local v349;

    if v348 then
        if p347.start.Length > 0 then
            v349 = not (p347.fromMap and p347.stow.TimePosition < 0.1);
        else
            v349 = false;
        end;
    else
        v349 = v348;
    end;

    if p347.armsVisible ~= v349 then
        p347.armsVisible = v349;

        for _, v in ipairs(p347.parts) do
            v.LocalTransparencyModifier = v349 and 0 or 1;
        end;
    end;

    if p347.lid and p347.display then
        local v350 = p347.lid.Transform:ToEulerAnglesXYZ();

        if v350 < -0.5061454830783556 then
            p347.lidShut = true;

            if p347.screenOn then
                p347.screenOn = false;
                local display = p347.display;
                u186[display] = (u186[display] or 0) + 1;
                display.Color = Color3_new_ret2;
                local Static = display:FindFirstChild("Static");

                if Static then
                    Static.Enabled = false;
                end;
            end;
        elseif p347.lidShut and (not p347.screenOn and v350 > -0.19198621771937624) then
            p347.screenOn = true;
            p347.screenAt = os.clock();
            local display = p347.display;
            local u351 = (u186[display] or 0) + 1;
            u186[display] = u351;
            task.spawn(function() -- Line: 1377
                -- upvalues: u185 (ref), u186 (ref), display (copy), u351 (copy), Color3_fromRGB_ret4 (ref), Color3_new_ret2 (ref)
                local v352 = true;

                for _, v in ipairs(u185) do
                    if u186[display] ~= u351 or not display.Parent then
                        return;
                    end;

                    local v353 = display;
                    v353.Color = v352 and Color3_fromRGB_ret4 or Color3_new_ret2;
                    local Static = v353:FindFirstChild("Static");

                    if Static then
                        Static.Enabled = v352;
                    end;

                    task.wait(v);
                    v352 = not v352;
                end;

                if u186[display] == u351 and display.Parent then
                    local v354 = display;
                    v354.Color = Color3_fromRGB_ret4 or Color3_new_ret2;
                    local Static = v354:FindFirstChild("Static");

                    if Static then
                        Static.Enabled = true;
                    end;
                end;
            end);

            if p347.loopSfx == nil and not (p347.ending or (p347.phase ~= "in" or u184 ~= p347)) then
                local Loop = u187.Loop;
                local Sound = Instance.new("Sound");
                Sound.Name = "LaptopLoop";
                Sound.SoundId = "rbxassetid://" .. Loop[1];
                Sound.Volume = Loop[2];
                Sound.Looped = true;
                Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
                Sound.Parent = workspace;
                Sound.TimePosition = Loop[3];
                Sound:Play();
                p347.loopSfx = Sound;
            end;

            if not (p347.ending or p347.map) then
                p347.zoomAt = os.clock();
                p347.fovTween = TweenService:Create(workspace.CurrentCamera, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    FieldOfView = 35
                });
                p347.fovTween:Play();
            end;
        end;
    end;

    if p347.screenOn and (p347.statics and #p347.statics > 0) then
        local v355 = os.clock() / 0.05;
        local v356 = math.floor(v355) % #p347.statics + 1;

        if v356 ~= p347.staticAt then
            if p347.staticAt then
                p347.statics[p347.staticAt].Visible = false;
            end;

            local v357 = p347.statics[v356];
            v357.Position = UDim2.fromScale(-math.random() * 0.5, -math.random() * 0.5);
            v357.Visible = true;
            p347.staticAt = v356;
        end;
    end;

    if p347.screenOn and p347.screenHud then
        hudStep(p347, p347.screenHud, p347.screenAt);
    end;

    local Laptop = p347.char:FindFirstChild("Laptop");
    local v358 = Laptop and (Laptop:FindFirstChild("Screen") and Laptop.Screen:FindFirstChild("Screen")) and Laptop.Screen.Screen:FindFirstChild("Static");

    if v358 and v358.Enabled then
        v358.Enabled = false;
    end;

    if v348 then
        hideAuras(p347);
        holdAuras(p347);

        for _, v in ipairs(p347.body) do
            v.LocalTransparencyModifier = 1;
        end;
    elseif p347.auras then
        showAuras(p347);
    end;

    p347.root.CFrame = CFrame2 * p347.camJoint.C0:Inverse();

    if v348 then
        p347.sway = p347.camJoint.Transform;
        local v359 = CFrame2 * p347.sway;

        if p347.zoomAt and p347.display then
            local v360 = (os.clock() - p347.zoomAt) / 0.2;
            local Value = TweenService:GetValue(math.clamp(v360, 0, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
            local CFrame_lookAt_ret = CFrame.lookAt(v359.Position, p347.display.Position, v359.UpVector);
            v359 = CFrame.new(v359.Position) * v359.Rotation:Lerp(CFrame_lookAt_ret.Rotation, Value);
            p347.sway = CFrame2:Inverse() * v359;
        end;

        workspace_CurrentCamera.CFrame = v359;
    end;

    if p347.armsVisible and p347.arms then
        local Position = workspace_CurrentCamera.CFrame.Position;

        for _, v in ipairs(p347.arms) do
            local v361 = v.CFrame:PointToObjectSpace(Position);
            local v362 = v.Size / 2;
            local math_clamp_ret = math.clamp(v361.X, -v362.X, v362.X);
            local math_clamp_ret2 = math.clamp(v361.Y, -v362.Y, v362.Y);
            local math_clamp_ret3 = math.clamp(v361.Z, -v362.Z, v362.Z);
            local v363 = (0.17 - (v361 - Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3)).Magnitude) / 0.05;
            v.LocalTransparencyModifier = math.clamp(v363, 0, 1);
        end;
    end;
end;

local function buildLaptop(u364) -- Line: 2228
    -- upvalues: fillScreen (copy), u183 (copy), dropLaptop (copy), showBodyOnExit (copy), enterMap (copy), RunService (copy), laptopStep (copy)
    local LaptopViewmodel = script.Parent:FindFirstChild("LaptopViewmodel");
    local v365;

    if LaptopViewmodel then
        v365 = LaptopViewmodel:FindFirstChild("HumanoidRootPart");
    else
        v365 = LaptopViewmodel;
    end;

    local v366;

    if LaptopViewmodel then
        v366 = LaptopViewmodel:FindFirstChildOfClass("Humanoid");
    else
        v366 = LaptopViewmodel;
    end;

    if not (v365 and (v365:FindFirstChild("Camera") and (v366 and v366:FindFirstChildOfClass("Animator")))) then
        warn("SniperScope: LaptopViewmodel is missing its HumanoidRootPart, Camera joint or Animator. Re-copy it from workspace.Laptop assets.LaptopFP");

        return false;
    end;

    local u367 = LaptopViewmodel:Clone();

    for _, child in ipairs(u364.char:GetChildren()) do
        if child:IsA("Shirt") or (child:IsA("BodyColors") or child:IsA("CharacterMesh")) then
            child:Clone().Parent = u367;
        end;
    end;

    u367.Humanoid.EvaluateStateMachine = false;
    local v368 = {};

    for _, descendant in ipairs(u367:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            pcall(function() -- Line: 2250
                -- upvalues: descendant (copy)
                descendant.CollisionGroup = "untouchable";
            end);

            if descendant.Transparency < 1 then
                descendant.LocalTransparencyModifier = 1;
                table.insert(v368, descendant);
            end;
        end;
    end;

    u367:ScaleTo(0.2);
    u367.Parent = workspace.CurrentCamera;
    u364.vm = u367;
    u364.parts = v368;
    u364.armsVisible = false;
    u364.root = u367.HumanoidRootPart;
    u364.camJoint = u364.root.Camera;
    u364.arms = { u367:FindFirstChild("Left Arm"), u367:FindFirstChild("Right Arm") };
    local Laptop = u367:FindFirstChild("Laptop");
    local v369;

    if Laptop then
        v369 = Laptop:FindFirstChild("Screen");
    else
        v369 = Laptop;
    end;

    local v370 = Laptop and Laptop:FindFirstChild("Main") and Laptop.Main:FindFirstChild("Screen");
    u364.lid = v370;

    if v369 then
        v369 = v369:FindFirstChild("Screen");
    end;

    u364.display = v369;
    local v371 = u364.display and u364.display:FindFirstChild("Static");

    if v371 then
        u364.screenHud = fillScreen(v371:FindFirstChild("Overlay"));
        u364.statics = {};

        for i = 1, #v371:GetChildren() do
            local v372 = v371:FindFirstChild((tostring(i)));
            local v373;

            if v372 then
                v372.Visible = false;
                table.insert(u364.statics, v372);
                v373 = i;
            else
                v373 = i;
            end;
        end;
    end;

    local Animator = u367.Humanoid.Animator;
    u364.start = Animator:LoadAnimation(u183.Start);
    u364.start.Looped = false;
    u364.idle = Animator:LoadAnimation(u183.Idle);
    u364.idle.Looped = true;
    u364.stow = Animator:LoadAnimation(u183.End);
    u364.stow.Looped = false;
    u364.stow:GetMarkerReachedSignal("end"):Connect(function() -- Line: 2289
        -- upvalues: u364 (copy), u367 (copy), dropLaptop (ref), showBodyOnExit (ref)
        if u364.vm == u367 then
            local v374 = u364;

            if v374.phase == "out" then
                dropLaptop(v374);

                return;
            end;

            dropLaptop(v374);
            local d = v374.d;
            local savedZoom = v374.savedZoom;
            local os_clock_ret = os.clock();
            v374.phase = "out";
            v374.from = d;
            v374.to = savedZoom;
            v374.zoomTime = 0.35;
            v374.t0 = os_clock_ret;
            showBodyOnExit(v374);
        end;
    end);
    u364.start:GetMarkerReachedSignal("zoom"):Connect(function() -- Line: 2294
        -- upvalues: u364 (copy), u367 (copy), enterMap (ref)
        if u364.vm == u367 then
            enterMap(u364);
        end;
    end);
    u364.start:Play(0);
    u364.char:SetAttribute("NoHeadFollow", true);
    u364.body = {};

    for _, descendant in ipairs(u364.char:GetDescendants()) do
        local v375 = (descendant:IsA("BasePart") or descendant:IsA("Decal")) and not descendant:FindFirstAncestorOfClass("Tool");

        if v375 then
            table.insert(u364.body, descendant);
        end;
    end;

    u364.bodyCon = u364.char.DescendantAdded:Connect(function(p376) -- Line: 2308
        -- upvalues: u364 (copy)
        local v377 = (p376:IsA("BasePart") or p376:IsA("Decal")) and not p376:FindFirstAncestorOfClass("Tool");

        if v377 then
            table.insert(u364.body, p376);
        end;
    end);
    RunService:BindToRenderStep("LaptopViewmodel", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 2313
        -- upvalues: laptopStep (ref), u364 (copy)
        laptopStep(u364);
    end);

    return true;
end;

local function laptopStart(p378) -- Line: 2319
    -- upvalues: u184 (ref), dropLaptop (copy), RunService (copy), LocalPlayer (copy), u8 (ref), u7 (ref), finish (copy), finishLaptop (copy), zoomStep (copy), buildLaptop (copy), hideHud (copy), hideTags (copy), laptopSfx (copy)
    local v379 = u184;

    if v379 then
        if v379.char == p378 and v379.phase == "in" then
            return;
        end;

        local v380 = v379;
        dropLaptop(v380);
        RunService:UnbindFromRenderStep("LaptopZoom");
        LocalPlayer.CameraMaxZoomDistance = v380.savedMax;

        if v380.d < v380.savedZoom then
            LocalPlayer.CameraMinZoomDistance = v380.savedZoom;
        end;

        LocalPlayer.CameraMinZoomDistance = v380.savedMin;
        local savedOffset = v380.savedOffset;

        if u8 == nil then
            local success, result = pcall(function() -- Line: 116
                -- upvalues: LocalPlayer (ref)
                return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
            end);
            u8 = success and result and result or false;
        end;

        local v381 = u8 and u8.activeCameraController;

        if v381 then
            pcall(v381.SetMouseLockOffset, v381, savedOffset);
        end;

        if u184 == v380 then
            u184 = nil;
        end;
    end;

    if u7 then
        finish(u7);
    end;

    RunService:UnbindFromRenderStep("InterventionBodyOut");
    p378:SetAttribute("NoAutoTransparency", nil);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u8 == nil then
        local success, result = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success and result and result or false;
    end;

    local u382 = u8 and u8.activeCameraController;
    local success, result = pcall(function() -- Line: 2335
        -- upvalues: u382 (copy)
        return u382:GetMouseLockOffset();
    end);
    local u383 = {
        char = p378,
        savedMin = LocalPlayer.CameraMinZoomDistance,
        savedMax = LocalPlayer.CameraMaxZoomDistance,
        savedHeadFollow = p378:GetAttribute("NoHeadFollow"),
        savedOffset = not (success and (typeof(result) == "Vector3" and result)) and Vector3.new(0, 0, 0) or result,
        onDone = finishLaptop,
        baseFov = workspace_CurrentCamera.FieldOfView
    };
    u383.savedZoom = math.clamp((workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude, 0.5, u383.savedMax);
    u383.d = u383.savedZoom;
    local d = u383.d;
    local os_clock_ret = os.clock();
    u383.phase = "in";
    u383.from = d;
    u383.to = 0.5;
    u383.zoomTime = 0;
    u383.t0 = os_clock_ret;
    u184 = u383;
    RunService:BindToRenderStep("LaptopZoom", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 2351
        -- upvalues: zoomStep (ref), u383 (ref)
        zoomStep(u383);
    end);

    if buildLaptop(u383) then
        hideHud(u383);
        hideTags(u383);
        laptopSfx("Open");

        return;
    end;

    local v384 = u383;
    dropLaptop(v384);
    RunService:UnbindFromRenderStep("LaptopZoom");
    LocalPlayer.CameraMaxZoomDistance = v384.savedMax;

    if v384.d < v384.savedZoom then
        LocalPlayer.CameraMinZoomDistance = v384.savedZoom;
    end;

    LocalPlayer.CameraMinZoomDistance = v384.savedMin;
    local savedOffset = v384.savedOffset;

    if u8 == nil then
        local success2, result2 = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success2 and result2 and result2 or false;
    end;

    local v385 = u8 and u8.activeCameraController;

    if v385 then
        pcall(v385.SetMouseLockOffset, v385, savedOffset);
    end;

    if u184 == v384 then
        u184 = nil;
    end;
end;

local function laptopEnd(p386) -- Line: 2363
    -- upvalues: u184 (ref), laptopSfx (copy), leaveMap (copy), whiteFlash (copy), dropLaptop (copy), showBodyOnExit (copy)
    local v387 = u184;

    if not (v387 and (v387.char == p386 and (v387.phase == "in" and not v387.ending))) then
        return;
    end;

    v387.ending = os.clock();
    v387.zoomAt = nil;
    laptopSfx("Close");

    if v387.map then
        leaveMap(v387);
        whiteFlash(0.05, 0.3);
    end;

    if v387.phase == "out" then
        dropLaptop(v387);

        return;
    end;

    dropLaptop(v387);
    local d = v387.d;
    local savedZoom = v387.savedZoom;
    local os_clock_ret = os.clock();
    v387.phase = "out";
    v387.from = d;
    v387.to = savedZoom;
    v387.zoomTime = 0.35;
    v387.t0 = os_clock_ret;
    showBodyOnExit(v387);
end;

local function laptopStop(p388, p389) -- Line: 2397
    -- upvalues: u184 (ref), dropLaptop (copy), RunService (copy), LocalPlayer (copy), u8 (ref), showBodyOnExit (copy)
    local v390 = u184;

    if not v390 or v390.char ~= p388 then
        return;
    end;

    if p389 then
        dropLaptop(v390);
        RunService:UnbindFromRenderStep("LaptopZoom");
        LocalPlayer.CameraMaxZoomDistance = v390.savedMax;

        if v390.d < v390.savedZoom then
            LocalPlayer.CameraMinZoomDistance = v390.savedZoom;
        end;

        LocalPlayer.CameraMinZoomDistance = v390.savedMin;
        local savedOffset = v390.savedOffset;

        if u8 == nil then
            local success, result = pcall(function() -- Line: 116
                -- upvalues: LocalPlayer (ref)
                return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
            end);
            u8 = success and result and result or false;
        end;

        local v391 = u8 and u8.activeCameraController;

        if v391 then
            pcall(v391.SetMouseLockOffset, v391, savedOffset);
        end;

        if u184 == v390 then
            u184 = nil;
        end;
    else
        if v390.phase == "out" then
            dropLaptop(v390);

            return;
        end;

        dropLaptop(v390);
        local d = v390.d;
        local savedZoom = v390.savedZoom;
        local os_clock_ret = os.clock();
        v390.phase = "out";
        v390.from = d;
        v390.to = savedZoom;
        v390.zoomTime = 0.35;
        v390.t0 = os_clock_ret;
        showBodyOnExit(v390);
    end;
end;

local function watchLaptop(u392) -- Line: 2409
    -- upvalues: u309 (copy), ContentProvider (copy), u183 (copy), laptopStart (copy), laptopEnd (copy), u184 (ref), dropLaptop (copy), showBodyOnExit (copy), RunService (copy), LocalPlayer (copy), u8 (ref)
    for i in pairs(u309) do
        if i.Parent then
            i.Enabled = true;
        end;
    end;

    table.clear(u309);
    task.spawn(function() -- Line: 2411
        -- upvalues: ContentProvider (ref), u183 (ref)
        pcall(ContentProvider.PreloadAsync, ContentProvider, { u183.Start, u183.Idle, u183.End });
    end);

    local function sync() -- Line: 2415
        -- upvalues: u392 (copy), laptopStart (ref), laptopEnd (ref), u184 (ref), dropLaptop (ref), showBodyOnExit (ref)
        local Attribute = u392:GetAttribute("LaptopView");

        if Attribute == true then
            laptopStart(u392);

            return;
        end;

        if Attribute == false then
            laptopEnd(u392);

            return;
        end;

        if u184 and (u184.char == u392 and not u184.ending) then
            local v393 = u392;
            local v394 = u184;

            if v394 then
                if v394.char ~= v393 then
                    return;
                end;

                if v394.phase == "out" then
                    dropLaptop(v394);

                    return;
                end;

                dropLaptop(v394);
                local d = v394.d;
                local savedZoom = v394.savedZoom;
                local os_clock_ret = os.clock();
                v394.phase = "out";
                v394.from = d;
                v394.to = savedZoom;
                v394.zoomTime = 0.35;
                v394.t0 = os_clock_ret;
                showBodyOnExit(v394);
            end;
        end;
    end;

    u392:GetAttributeChangedSignal("LaptopView"):Connect(sync);
    u392.AncestryChanged:Connect(function() -- Line: 2426
        -- upvalues: u392 (copy), u184 (ref), dropLaptop (ref), RunService (ref), LocalPlayer (ref), u8 (ref)
        if not u392:IsDescendantOf(workspace) then
            local v395 = u392;
            local v396 = u184;

            if v396 then
                if v396.char ~= v395 then
                    return;
                end;

                dropLaptop(v396);
                RunService:UnbindFromRenderStep("LaptopZoom");
                LocalPlayer.CameraMaxZoomDistance = v396.savedMax;

                if v396.d < v396.savedZoom then
                    LocalPlayer.CameraMinZoomDistance = v396.savedZoom;
                end;

                LocalPlayer.CameraMinZoomDistance = v396.savedMin;
                local savedOffset = v396.savedOffset;

                if u8 == nil then
                    local success, result = pcall(function() -- Line: 116
                        -- upvalues: LocalPlayer (ref)
                        return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
                    end);
                    u8 = success and result and result or false;
                end;

                local v397 = u8 and u8.activeCameraController;

                if v397 then
                    pcall(v397.SetMouseLockOffset, v397, savedOffset);
                end;

                if u184 == v396 then
                    u184 = nil;
                end;
            end;
        end;
    end);
    local u398 = u392:FindFirstChildOfClass("Humanoid");

    if u398 then
        u398.Died:Connect(function() -- Line: 2433
            -- upvalues: u398 (copy), u392 (copy), u184 (ref), dropLaptop (ref), RunService (ref), LocalPlayer (ref), u8 (ref)
            if u398.Health <= 0 then
                local v399 = u392;
                local v400 = u184;

                if v400 then
                    if v400.char ~= v399 then
                        return;
                    end;

                    dropLaptop(v400);
                    RunService:UnbindFromRenderStep("LaptopZoom");
                    LocalPlayer.CameraMaxZoomDistance = v400.savedMax;

                    if v400.d < v400.savedZoom then
                        LocalPlayer.CameraMinZoomDistance = v400.savedZoom;
                    end;

                    LocalPlayer.CameraMinZoomDistance = v400.savedMin;
                    local savedOffset = v400.savedOffset;

                    if u8 == nil then
                        local success, result = pcall(function() -- Line: 116
                            -- upvalues: LocalPlayer (ref)
                            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
                        end);
                        u8 = success and result and result or false;
                    end;

                    local v401 = u8 and u8.activeCameraController;

                    if v401 then
                        pcall(v401.SetMouseLockOffset, v401, savedOffset);
                    end;

                    if u184 == v400 then
                        u184 = nil;
                    end;
                end;
            end;
        end);
    end;

    sync();
end;

function u6.watch(u402) -- Line: 2442
    -- upvalues: watchLaptop (copy), ContentProvider (copy), Animation (copy), Animation2 (copy), u6 (copy)
    watchLaptop(u402);
    task.spawn(function() -- Line: 2444
        -- upvalues: ContentProvider (ref), Animation (ref), Animation2 (ref)
        pcall(ContentProvider.PreloadAsync, ContentProvider, { Animation, Animation2 });
    end);
    u402:GetAttributeChangedSignal("InterventionChamber"):Connect(function() -- Line: 2448
        -- upvalues: u402 (copy), u6 (ref)
        if u402:GetAttribute("InterventionChamber") then
            u6.chamber(u402);
        end;
    end);

    local function v403() -- Line: 2454
        -- upvalues: u402 (copy), u6 (ref)
        if u402:GetAttribute("InterventionAiming") then
            u6.start(u402);

            return;
        end;

        u6.stop(u402);
    end;

    u402:GetAttributeChangedSignal("InterventionAiming"):Connect(v403);
    u402.AncestryChanged:Connect(function() -- Line: 2462
        -- upvalues: u402 (copy), u6 (ref)
        if not u402:IsDescendantOf(workspace) then
            u6.stop(u402, true);
        end;
    end);
    local v404 = u402:FindFirstChildOfClass("Humanoid");

    if v404 then
        v404.Died:Connect(function() -- Line: 2469
            -- upvalues: u6 (ref), u402 (copy)
            u6.stop(u402, true);
        end);
    end;

    if u402:GetAttribute("InterventionAiming") then
        u6.start(u402);

        return;
    end;

    u6.stop(u402);
end;

for _, v in pairs({ "rbxassetid://91111167095430", nil, "rbxassetid://84050899552608", "rbxassetid://139570221426026", "rbxassetid://94884863802038", "rbxassetid://78494829688072" }) do
    local Sound = Instance.new("Sound");
    Sound.Name = "SniperSfxPark";
    Sound.SoundId = v;
    Sound.Volume = 0;
    Sound.Parent = workspace.Terrain;
end;

for _, v in pairs(u187) do
    local Sound = Instance.new("Sound");
    Sound.Name = "LaptopSfxPark";
    Sound.SoundId = "rbxassetid://" .. v[1];
    Sound.Volume = 0;
    Sound.Parent = workspace.Terrain;
end;

local function followMuzzle(u405, u406, u407) -- Line: 2491
    -- upvalues: RunService (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "SniperSfxAt";
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = u406.Position;
    u407.Parent = Attachment;
    local u408 = nil;
    u408 = RunService.Heartbeat:Connect(function() -- Line: 2498
        -- upvalues: u407 (copy), u408 (ref), Attachment (copy), u406 (ref), u405 (copy)
        if u407.Parent then
            if not u406.Parent then
                local RecentDropSniper = u405:FindFirstChild("RecentDropSniper");

                if RecentDropSniper then
                    RecentDropSniper = RecentDropSniper.Value;
                end;

                if RecentDropSniper then
                    RecentDropSniper = RecentDropSniper:FindFirstChild("Body");
                end;

                if RecentDropSniper then
                    RecentDropSniper = RecentDropSniper:FindFirstChild("Muzzle");
                end;

                if RecentDropSniper and RecentDropSniper:IsA("BasePart") then
                    u406 = RecentDropSniper;
                end;
            end;

            if u406.Parent then
                Attachment.WorldPosition = u406.Position;
            end;

            return;
        end;

        u408:Disconnect();
        Attachment:Destroy();
    end);
end;

local function playSniperSfx(p409, p410, p411, u412, p413, p414, p415, p416) -- Line: 2519
    -- upvalues: LocalPlayer (copy), followMuzzle (copy)
    local v417;

    if p409 then
        v417 = p409:FindFirstChild("HumanoidRootPart");
    else
        v417 = p409;
    end;

    if p410 and v417 then
        local Sound = Instance.new("Sound");
        Sound.Name = "SniperSfx";
        Sound.SoundId = p410;
        Sound.Volume = p415 or 1.5;
        Sound.PlaybackSpeed = p414 or 1;
        Sound.RollOffMaxDistance = p411 or 300;
        Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");

        if p413 and (p413:IsA("BasePart") and (p416 or p409 ~= LocalPlayer.Character)) then
            followMuzzle(p409, p413, Sound);
        elseif p409 == LocalPlayer.Character then
            Sound.Parent = workspace;
        else
            Sound.Parent = v417;
        end;

        Sound.Ended:Once(function() -- Line: 2538
            -- upvalues: Sound (copy), u412 (copy)
            Sound:Destroy();

            if u412 then
                u412();
            end;
        end);
        Sound:Play();
        game:GetService("Debris"):AddItem(Sound, 15);

        return Sound;
    end;
end;

local function scaleSeq(p418, p419) -- Line: 2549
    local v420 = {};

    for i, v in ipairs(p418.Keypoints) do
        v420[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p419, v.Envelope * p419);
    end;

    return NumberSequence.new(v420);
end;

local function fadeSeq(p421, p422) -- Line: 2557
    local v423 = {};

    for i, v in ipairs(p421.Keypoints) do
        v423[i] = NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p422, v.Envelope * p422);
    end;

    return NumberSequence.new(v423);
end;

local u424 = nil;

local function startSkillData(p425) -- Line: 2566
    -- upvalues: u424 (ref)
    if not u424 or u424.skill ~= p425 then
        local success, result = pcall(require, p425);
        local u426;

        if success then
            if type(result) == "string" and result then
                u426 = result;
            elseif type(result) == "table" then
                u426 = result.data or nil;
            else
                u426 = nil;
            end;
        else
            u426 = nil;
        end;

        local success2, result2 = pcall(function() -- Line: 2570
            -- upvalues: u426 (copy)
            return game:GetService("HttpService"):JSONDecode(u426);
        end);
        local v427 = {
            skill = p425
        };

        if not (success2 and (type(result2) == "table" and result2)) then
            result2 = nil;
        end;

        v427.decoded = result2;
        local v428;

        if success and type(result) == "table" then
            v428 = result.modules or nil;
        else
            v428 = nil;
        end;

        v427.modules = v428;
        u424 = v427;
    end;

    local decoded = u424.decoded;

    if not (decoded and decoded.branches) then
        return p425;
    end;

    local table_clone_ret = table.clone(decoded);
    table_clone_ret.modules = u424.modules;
    table_clone_ret.branches = {};

    for i, v in pairs(decoded.branches) do
        local table_clone_ret2 = table.clone(v);
        table_clone_ret2.layers = {};

        for i2, v2 in ipairs(v.layers or {}) do
            local table_clone_ret3 = table.clone(v2);
            table_clone_ret3.blocks = {};

            for i3, v3 in ipairs(v2.blocks or {}) do
                local v429;

                if (v3.customName or v3.name) == "SniperGlint" then
                    v429 = table.clone(v3);
                    v429.duration = 600;
                else
                    v429 = v3;
                end;

                table_clone_ret3.blocks[i3] = v429;
            end;

            table_clone_ret2.layers[i2] = table_clone_ret3;
        end;

        table_clone_ret.branches[i] = table_clone_ret2;
    end;

    return table_clone_ret;
end;

local u430 = {};

local function endStartFx(p431) -- Line: 2603
    -- upvalues: u430 (copy)
    local u432 = u430[p431];

    if not u432 then
        return;
    end;

    u430[p431] = nil;
    u432.con:Disconnect();

    for _, v in ipairs(u432.glints) do
        if v.em.Parent then
            v.em.Transparency = NumberSequence.new(1);
        end;
    end;

    if u432.handle then
        pcall(function() -- Line: 2616
            -- upvalues: u432 (copy)
            u432.handle:Release();
        end);
    end;

    game:GetService("Debris"):AddItem(u432.folder, 12);
end;

local function playStartFx(u433) -- Line: 2623
    -- upvalues: endStartFx (copy), LocalPlayer (copy), u430 (copy), startSkillData (copy)
    endStartFx(u433);
    local Start = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("Start");
    local Thrown = workspace:FindFirstChild("Thrown");

    if u433 == LocalPlayer.Character or not (Start and Thrown) then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "SniperStart";
    Folder.Parent = Thrown;
    local u434 = {
        alpha = 0,
        folder = Folder,
        glints = {}
    };
    u434.con = Folder.DescendantAdded:Connect(function(p435) -- Line: 2634
        -- upvalues: u434 (copy)
        if p435:IsA("ParticleEmitter") and p435:FindFirstAncestor("SniperGlint") then
            local v436 = 0;

            for _, v in ipairs(p435.Size.Keypoints) do
                v436 = math.max(v436, v.Value + v.Envelope);
            end;

            table.insert(u434.glints, {
                em = p435,
                size = p435.Size,
                top = v436,
                transparency = p435.Transparency
            });
            p435.Transparency = NumberSequence.new(1);
        end;
    end);
    u430[u433] = u434;
    local success, result = pcall(function() -- Line: 2645
        -- upvalues: startSkillData (ref), Start (copy), u433 (copy), Folder (copy)
        return require(game.ReplicatedStorage.VFXCore.VFXCorePlayer).play(startSkillData(Start), {
            branch = "Branch 1",
            speed = 1,
            whitelistOverride = true,
            character = u433,
            parent = Folder,
            whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
        });
    end);

    if success and result then
        u434.handle = result;

        return;
    end;

    endStartFx(u433);
end;

RunService.RenderStepped:Connect(function(p437) -- Line: 2663
    -- upvalues: u430 (copy), LocalPlayer (copy), endStartFx (copy), scaleSeq (copy), fadeSeq (copy)
    if not next(u430) then
        return;
    end;

    local Position = workspace.CurrentCamera.CFrame.Position;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("Head");
    end;

    for i, v in pairs(u430) do
        local Head = i:FindFirstChild("Head");

        if i.Parent and (v.folder.Parent and Head) then
            local Attribute = i:GetAttribute("SniperAim");
            local v438 = 0;

            if typeof(Attribute) == "Vector3" and Character then
                local v439 = Character.Position - Head.Position;
                v438 = v439.Magnitude > 1 and Attribute:Dot(v439.Unit) >= 0.984807753012208 and 1 or v438;
            end;

            v.alpha = v.alpha + (v438 - v.alpha) * math.min(1, p437 * 12);
            local v440 = v.alpha > 0.01 and (v.alpha or 0) or 0;

            for _, v2 in ipairs(v.glints) do
                local em = v2.em;
                local Parent = em.Parent;

                if Parent then
                    if v440 > 0 then
                        local v441 = Parent:IsA("Attachment") and Parent.WorldPosition or (Parent:IsA("BasePart") and Parent.Position or Head.Position);
                        local v442 = math.clamp((Position - v441).Magnitude / 15, 1, 30) * 0.5;
                        em.Size = scaleSeq(v2.size, v442);
                        em.ZOffset = 3 + v442 * 0.5 * v2.top;
                        em.Transparency = fadeSeq(v2.transparency, v440);
                        v2.hidden = false;
                    elseif not v2.hidden then
                        em.Transparency = NumberSequence.new(1);
                        v2.hidden = true;
                    end;
                end;
            end;
        else
            endStartFx(i);
        end;
    end;
end);
local u443 = {};
local u444 = {};

local function hookShellChar(u445) -- Line: 2708
    -- upvalues: u443 (copy), u444 (copy), endStartFx (copy), playStartFx (copy), playSniperSfx (copy), u2 (copy), LocalPlayer (copy), u7 (ref), ejectShell (copy)
    if u443[u445] then
        return;
    end;

    local u446 = {};
    u443[u445] = u446;
    u445.Destroying:Once(function() -- Line: 2714
        -- upvalues: u443 (ref), u445 (copy), u444 (ref)
        u443[u445] = nil;
        u444[u445] = nil;
    end);
    table.insert(u446, u445.AncestryChanged:Connect(function() -- Line: 2718
        -- upvalues: u445 (copy), u443 (ref), u446 (copy), u444 (ref)
        if not u445:IsDescendantOf(workspace) and u443[u445] == u446 then
            for _, v in ipairs(u446) do
                v:Disconnect();
            end;

            u443[u445] = nil;
            u444[u445] = nil;
        end;
    end));

    local function trackGun(p447) -- Line: 2727
        -- upvalues: u444 (ref), u445 (copy)
        if p447.Name == "Sniper" then
            u444[u445] = p447;
        end;
    end;

    for _, child in ipairs(u445:GetChildren()) do
        if child.Name == "Sniper" then
            u444[u445] = child;
        end;
    end;

    table.insert(u446, u445.ChildAdded:Connect(trackGun));
    table.insert(u446, u445.ChildRemoved:Connect(function(p448) -- Line: 2736
        -- upvalues: u444 (ref), u445 (copy)
        if u444[u445] == p448 then
            u444[u445] = u445:FindFirstChild("Sniper");
        end;
    end));
    local u449 = {};
    local u450 = nil;
    local AttributeChangedSignal = u445:GetAttributeChangedSignal("InterventionAiming");
    table.insert(u446, AttributeChangedSignal:Connect(function() -- Line: 2743
        -- upvalues: u445 (copy), endStartFx (ref), u450 (ref), playStartFx (ref), playSniperSfx (ref)
        local Attribute = u445:GetAttribute("InterventionAiming");

        if not Attribute then
            endStartFx(u445);

            return;
        end;

        if Attribute == u450 then
            return;
        end;

        u450 = Attribute;
        playStartFx(u445);
        playSniperSfx(u445, "rbxassetid://91111167095430", 300, function() -- Line: 2754
            -- upvalues: u445 (ref), Attribute (copy)
            local v451 = u445:GetAttribute("InterventionAiming") == Attribute and (not u445:GetAttribute("InterventionChamber") and u445);

            if v451 then
                v451:FindFirstChild("HumanoidRootPart");
            end;
        end);
    end));
    local AttributeChangedSignal2 = u445:GetAttributeChangedSignal("InterventionChamber");
    table.insert(u446, AttributeChangedSignal2:Connect(function() -- Line: 2760
        -- upvalues: u445 (copy)
        local Attribute = u445:GetAttribute("InterventionChamber");

        if not Attribute then
            return;
        end;

        task.delay(1.55, function() -- Line: 2765
            -- upvalues: u445 (ref), Attribute (copy)
            local v452 = u445:GetAttribute("InterventionChamber") == Attribute and (u445:GetAttribute("InterventionAiming") and u445);

            if v452 then
                v452:FindFirstChild("HumanoidRootPart");
            end;
        end);
    end));
    local Humanoid = u445:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid = Humanoid:WaitForChild("Animator", 10);
    end;

    if not Humanoid or u443[u445] ~= u446 then
        return;
    end;

    table.insert(u446, Humanoid.AnimationPlayed:Connect(function(p453) -- Line: 2776
        -- upvalues: u449 (copy), u2 (ref), u445 (copy), LocalPlayer (ref), u7 (ref), ejectShell (ref)
        if u449[p453] then
            return;
        end;

        local v454 = p453.Animation and tostring(p453.Animation.AnimationId):match("%d+");

        if not (v454 and u2[v454]) then
            return;
        end;

        u449[p453] = true;
        p453:GetMarkerReachedSignal("eject"):Connect(function() -- Line: 2785
            -- upvalues: u445 (ref), LocalPlayer (ref), u7 (ref), ejectShell (ref)
            if u445 == LocalPlayer.Character and (u7 and u7.vm) then
                return;
            end;

            local Sniper = u445:FindFirstChild("Sniper");

            if Sniper then
                Sniper = Sniper:FindFirstChild("Body");
            end;

            ejectShell(Sniper, false);
        end);
    end));
end;

task.spawn(function() -- Line: 2794
    -- upvalues: hookShellChar (copy)
    local Live = workspace:WaitForChild("Live", 30);

    if not Live then
        return;
    end;

    for _, child in ipairs(Live:GetChildren()) do
        task.spawn(hookShellChar, child);
    end;

    Live.ChildAdded:Connect(function(p455) -- Line: 2802
        -- upvalues: hookShellChar (ref)
        task.spawn(hookShellChar, p455);
    end);
end);
local u456 = {};
RunService.RenderStepped:Connect(function() -- Line: 2808
    -- upvalues: u130 (copy), u444 (copy), u456 (copy), LocalPlayer (copy), u7 (ref)
    local Live = workspace:FindFirstChild("Live");

    if not Live or #u130 == 0 then
        return;
    end;

    if not (next(u444) or next(u456)) then
        return;
    end;

    for i, v in pairs(u456) do
        if i.Parent ~= v.char or v.char.Parent ~= Live then
            local v457;

            if v.parts then
                v457 = i;

                for _, v2 in ipairs(v.parts) do
                    v2:Destroy();
                end;
            else
                v457 = i;
            end;

            u456[v457] = nil;
        end;
    end;

    for i, v in pairs(u444) do
        local v458;

        if i.Parent == Live and v.Parent == i then
            v458 = v:FindFirstChild("Body");
        else
            v458 = false;
        end;

        if v458 and v458:IsA("BasePart") then
            local v459 = u456[v];
            local v460, v461;

            if v459 then
                v460 = v;
                v461 = i;
            else
                v461 = i;
                v460 = v;
                v459 = {
                    char = i
                };

                for _, descendant in ipairs(v:GetDescendants()) do
                    if descendant:IsA("Motor6D") and (descendant.Part1 and descendant.Part1.Name == "Bolt") then
                        v459.motor = descendant;
                        break;
                    end;
                end;

                u456[v460] = v459;
            end;

            local motor = v459.motor;

            if motor and motor.Parent then
                local Z = motor.Transform.Position.Z;

                if Z < -0.544 then
                    v459.armed = true;
                elseif Z > -0.05 then
                    v459.armed = false;
                end;

                local armed = v459.armed;

                if armed then
                    local v462;

                    if v461 == LocalPlayer.Character then
                        v462 = u7 and u7.vm;
                    else
                        v462 = false;
                    end;

                    armed = not v462;
                end;

                local v463 = v458.Size.Z / 6.534390926361084;

                if armed and not v459.parts then
                    for _, child in ipairs(v460:GetChildren()) do
                        if child.Name == "ChamberRound" then
                            child:Destroy();
                        end;
                    end;

                    v459.parts = {};

                    for i2, v2 in ipairs(u130) do
                        local v464 = v2[1]:Clone();
                        v464.Name = "ChamberRound";
                        v464.Anchored = true;
                        v464.CanCollide = false;
                        v464.CanQuery = false;
                        v464.CanTouch = false;
                        v464.CastShadow = false;
                        v464.Size = v2[1].Size * v463;
                        v464.Parent = v460;
                        v459.parts[i2] = v464;
                    end;
                end;

                if v459.parts then
                    if armed then
                        local v465 = v458.CFrame * CFrame.new((Vector3.new(0, 0.38, -1.75) + Vector3.new(0, 0, Z + 0.64)) * v463) * CFrame.lookAt(Vector3.new(0, 0, 0), Vector3.new(0, 0, 1));

                        for i2, v2 in ipairs(u130) do
                            v459.parts[i2].CFrame = v465 * (CFrame.new(v2[2].Position * v463) * v2[2].Rotation);

                            if v459.parts[i2].Transparency ~= 0 then
                                v459.parts[i2].Transparency = 0;
                            end;
                        end;
                    elseif v459.shown then
                        for _, v2 in ipairs(v459.parts) do
                            v2.Transparency = 1;
                        end;
                    end;

                    v459.shown = armed;
                end;
            end;
        end;
    end;
end);

function u6.playShotSfx(u466, u467) -- Line: 2891
    -- upvalues: playSniperSfx (copy), LocalPlayer (copy)
    local v468 = playSniperSfx(u466, u467 and "rbxassetid://84050899552608" or "rbxassetid://139570221426026", 600, nil, nil, nil, 1.25);

    if v468 and u466 ~= LocalPlayer.Character then
        v468.RollOffMode = Enum.RollOffMode.InverseTapered;
        v468.RollOffMinDistance = 40;
        v468.RollOffMaxDistance = 900;
    end;

    task.delay(0.1, function() -- Line: 2898
        -- upvalues: u466 (copy), LocalPlayer (ref), playSniperSfx (ref), u467 (copy)
        local Sniper = u466:FindFirstChild("Sniper");

        if Sniper then
            Sniper = Sniper:FindFirstChild("Body");
        end;

        local v469 = u466 == LocalPlayer.Character;

        if Sniper then
            Sniper = Sniper:FindFirstChild("Muzzle");
        end;

        local v470 = 0.75 + math.random() * 0.19999999999999996;
        local v471 = v469 and 0.75 or nil;

        if v469 then
            v469 = not u467;
        end;

        playSniperSfx(u466, "rbxassetid://94884863802038", 300, nil, Sniper, v470, v471, v469);
    end);
end;

u6.ejectShell = ejectShell;
u6.view = {
    controller = cameraController,
    setZoom = setZoom,
    setShoulder = setShoulderOffset,
    hideHud = hideHud,
    showHud = showHud,
    isBody = isBodyBit,
    hideAuras = hideAuras,
    holdAuras = holdAuras,
    showAuras = showAuras,
    showBody = showBodyOnExit
};

return u6;