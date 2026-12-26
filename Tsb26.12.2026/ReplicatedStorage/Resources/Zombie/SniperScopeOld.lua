-- ModuleScript: SniperScopeOld
-- Path: ReplicatedStorage/Resources/Zombie/SniperScopeOld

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

    u97.auraCon = u97.char.DescendantAdded:Connect(track);
end;

local function holdAuras(p99) -- Line: 625
    if not p99.auraList then
        return;
    end;

    for _, v in ipairs(p99.auraList) do
        if v.Parent and v.Enabled then
            v.Enabled = false;
            p99.auras[v] = true;

            if v:IsA("ParticleEmitter") then
                v:Clear();
            end;
        end;
    end;
end;

local function showAuras(p100) -- Line: 640
    if p100.auraCon then
        p100.auraCon:Disconnect();
        p100.auraCon = nil;
    end;

    for i in pairs(p100.auras or {}) do
        if i.Parent and not i.Enabled then
            i.Enabled = true;
        end;
    end;

    p100.auras = nil;
    p100.auraList = nil;
end;

local function showScope(u101) -- Line: 653
    -- upvalues: hideAuras (copy), holdAuras (copy), UserInputService (copy), TweenService (copy), buildScopeGui (copy), LocalPlayer (copy), u6 (copy)
    if u101.scoped or u101.phase ~= "in" then
        return;
    end;

    u101.scoped = true;
    hideAuras(u101);
    holdAuras(u101);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u101.fovTween then
        u101.fovTween:Cancel();
        u101.fovTween = nil;
    end;

    u101.savedFov = u101.baseFov;
    u101.savedSensitivity = UserInputService.MouseDeltaSensitivity;
    local v102 = u101.savedSensitivity * 0.2679491924311227;
    local math_rad_ret = math.rad(u101.savedFov / 2);
    UserInputService.MouseDeltaSensitivity = v102 / math.tan(math_rad_ret);
    local math_rad_ret2 = math.rad(u101.savedFov / 2);
    u101.aimBase = 0.21435935394489816 / math.tan(math_rad_ret2);
    u101.assistAt = nil;
    workspace_CurrentCamera:SetAttribute("AimSensitivity", u101.aimBase);
    TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FieldOfView = 30
    }):Play();

    if u101.dof then
        u101.dof:Destroy();
        u101.dof = nil;
    end;

    local v103, v104, v105 = buildScopeGui();
    u101.gui = v103;
    u101.boxLayer = v104;
    u101.range = v105;
    u101.rangeShown = 0;
    u101.rangeT = nil;
    u101.rangeOpen = os.clock();
    local Sound = Instance.new("Sound");
    Sound.Name = "SniperRangeForm";
    Sound.SoundId = "rbxassetid://78494829688072";
    Sound.Volume = 0.3;
    Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");
    Sound.Parent = workspace;
    Sound.Ended:Once(function() -- Line: 685
        -- upvalues: Sound (copy)
        Sound:Destroy();
    end);
    Sound:Play();
    game:GetService("Debris"):AddItem(Sound, 10);
    u101.boxes = {};
    u101.gui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    if UserInputService.TouchEnabled and not u101.tapCon then
        local GuiService = game:GetService("GuiService");
        u101.savedTouchControls = GuiService.TouchControlsEnabled;
        GuiService.TouchControlsEnabled = false;
        u101.touches = {};
        u101.moveCon = UserInputService.InputChanged:Connect(function(p106, p107) -- Line: 697
            -- upvalues: u101 (copy)
            if p106.UserInputType == Enum.UserInputType.Touch and not p107 then
                u101.touchMovedAt = os.clock();
            end;
        end);
        u101.tapCon = UserInputService.InputBegan:Connect(function(p108, p109) -- Line: 702
            -- upvalues: u101 (copy)
            if p108.UserInputType == Enum.UserInputType.Touch and not p109 then
                u101.touches[p108] = {
                    t = os.clock(),
                    p = p108.Position
                };
            end;
        end);
        u101.tapEndCon = UserInputService.InputEnded:Connect(function(p110) -- Line: 707
            -- upvalues: u101 (copy), u6 (ref)
            local v111 = u101.touches and u101.touches[p110];

            if not v111 then
                return;
            end;

            u101.touches[p110] = nil;

            if not (u101.scoped and (os.clock() - v111.t <= 0.25 and (p110.Position - v111.p).Magnitude <= 12)) then
                return;
            end;

            local v112 = u6.shotInfo();
            local v113 = u101.char and u101.char:FindFirstChild("Communicate");

            if v112 and v113 then
                v113:FireServer({
                    Goal = "LeftClick",
                    Mobile = true,
                    Tick = 1,
                    Sniper = v112
                });
                v113:FireServer({
                    Goal = "LeftClickRelease",
                    Mobile = true,
                    Tick = 1
                });
            end;
        end);
    end;

    game:GetService("ContextActionService"):BindActionAtPriority("SniperFireR2", function(p114, p115) -- Line: 724
        -- upvalues: u101 (copy), u6 (ref)
        if p115 == Enum.UserInputState.Begin and u101.scoped then
            local v116 = u6.shotInfo();
            local v117 = u101.char and u101.char:FindFirstChild("Communicate");

            if v116 and v117 then
                v117:FireServer({
                    Goal = "LeftClick",
                    Mobile = true,
                    Tick = 1,
                    Sniper = v116
                });
                v117:FireServer({
                    Goal = "LeftClickRelease",
                    Mobile = true,
                    Tick = 1
                });
            end;
        end;

        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value + 10, Enum.KeyCode.ButtonR2);

    if u101.blur then
        u101.blur:Destroy();
    end;

    local BlurEffect = Instance.new("BlurEffect");
    BlurEffect.Name = "ScopeInBlur";
    BlurEffect.Size = 24;
    BlurEffect.Parent = workspace_CurrentCamera;
    TweenService:Create(BlurEffect, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = 0
    }):Play();
    game:GetService("Debris"):AddItem(BlurEffect, 0.35);
    u101.blur = BlurEffect;
end;

local function removeScope(p118) -- Line: 749
    -- upvalues: sendAim (copy), showAuras (copy), UserInputService (copy), TweenService (copy)
    if p118.aimSent then
        p118.aimSent = nil;
        sendAim(p118, nil);
    end;

    game:GetService("ContextActionService"):UnbindAction("SniperFireR2");

    if p118.tapCon then
        p118.tapCon:Disconnect();
        p118.tapCon = nil;

        if p118.tapEndCon then
            p118.tapEndCon:Disconnect();
            p118.tapEndCon = nil;
        end;

        p118.touches = nil;

        if p118.moveCon then
            p118.moveCon:Disconnect();
            p118.moveCon = nil;
        end;

        game:GetService("GuiService").TouchControlsEnabled = p118.savedTouchControls ~= false;
    end;

    if p118.gui then
        p118.gui:Destroy();
        p118.gui = nil;
    end;

    if p118.blur then
        p118.blur:Destroy();
        p118.blur = nil;
    end;

    p118.boxLayer = nil;
    p118.range = nil;
    p118.boxes = {};
    showAuras(p118);

    if p118.scoped then
        p118.scoped = false;
        UserInputService.MouseDeltaSensitivity = p118.savedSensitivity;
        workspace.CurrentCamera:SetAttribute("AimSensitivity", nil);
        workspace.CurrentCamera:SetAttribute("AimAssist", nil);
        p118.aimBase = nil;
        p118.rects = nil;
        TweenService:Create(workspace.CurrentCamera, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FieldOfView = p118.savedFov
        }):Play();
    end;

    if p118.fovTween then
        p118.fovTween:Cancel();
        p118.fovTween = nil;
        workspace.CurrentCamera.FieldOfView = p118.baseFov;
    end;
end;

local function hideHud(p119) -- Line: 799
    -- upvalues: UserInputService (copy)
    if p119.hud then
        return;
    end;

    local Accessory = Instance.new("Accessory");
    Accessory.Name = "HideUlt";
    Accessory:SetAttribute("Force", true);
    Accessory.Parent = p119.char;
    p119.hud = Accessory;

    if shared.BackpackVisibility then
        shared.BackpackVisibility(false);
    end;

    p119.savedMouseIcon = UserInputService.MouseIconEnabled;
    UserInputService.MouseIconEnabled = false;
end;

local function showHud(p120) -- Line: 815
    -- upvalues: UserInputService (copy)
    if not p120.hud then
        return;
    end;

    p120.hud:Destroy();
    p120.hud = nil;

    if shared.BackpackVisibility then
        shared.BackpackVisibility(true);
    end;

    UserInputService.MouseIconEnabled = p120.savedMouseIcon;
end;

local function isBodyBit(p121) -- Line: 827
    local v122 = (p121:IsA("BasePart") or p121:IsA("Decal")) and not p121:FindFirstAncestorOfClass("Tool");

    return v122;
end;

local function viewmodelStep(p123) -- Line: 831
    -- upvalues: hideAuras (copy), holdAuras (copy), showAuras (copy), showScope (copy), TweenService (copy), updateBoxes (copy), updateRange (copy), aimAssist (copy), sendAim (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local v124 = (CFrame2.Position - workspace_CurrentCamera.Focus.Position).Magnitude < 1;
    local v125 = v124 and not p123.scoped and p123.track.Length > 0;

    if p123.armsVisible ~= v125 then
        p123.armsVisible = v125;

        for _, v in ipairs(p123.parts) do
            v.LocalTransparencyModifier = v125 and 0 or 1;
        end;
    end;

    if p123.scoped or v124 then
        hideAuras(p123);
        holdAuras(p123);
    elseif p123.auras then
        showAuras(p123);
    end;

    if v124 then
        for _, v in ipairs(p123.body) do
            v.LocalTransparencyModifier = 1;
        end;
    end;

    p123.root.CFrame = CFrame2 * p123.camJoint.C0:Inverse();

    if v124 then
        p123.sway = p123.camJoint.Transform;
        workspace_CurrentCamera.CFrame = CFrame2 * p123.sway;
    end;

    if not p123.scoped and p123.phase == "in" then
        local IsPlaying = p123.track.IsPlaying;

        if IsPlaying then
            if p123.track.Speed > 0 then
                IsPlaying = p123.track.TimePosition >= 1.4369999999999998;
            else
                IsPlaying = false;
            end;
        end;

        local v126 = p123.chamber and p123.chamber.IsPlaying;

        if v126 then
            if p123.chamber.Speed > 0 then
                v126 = p123.chamber.TimePosition >= 1.753;
            else
                v126 = false;
            end;
        end;

        if IsPlaying or v126 then
            showScope(p123);
        end;
    end;

    if not (p123.scoped or (p123.phase ~= "in" or not (p123.chamber and p123.chamber.IsPlaying))) then
        local v127 = (p123.chamber.TimePosition - 1.553) / 0.2;

        if v127 > 0 then
            if not p123.dof then
                local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect");
                DepthOfFieldEffect.Name = "ChamberFocus";
                DepthOfFieldEffect.FocusDistance = 0.5;
                DepthOfFieldEffect.InFocusRadius = 2.5;
                DepthOfFieldEffect.NearIntensity = 0;
                DepthOfFieldEffect.FarIntensity = 0;
                DepthOfFieldEffect.Parent = workspace_CurrentCamera;
                p123.dof = DepthOfFieldEffect;
            end;

            p123.dof.FarIntensity = 0.7 * TweenService:GetValue(math.min(v127, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        end;
    end;

    if p123.scoped and p123.boxLayer then
        updateBoxes(p123);
        updateRange(p123);
        aimAssist(p123);
    end;

    if p123.scoped then
        local LookVector = workspace_CurrentCamera.CFrame.LookVector;
        local os_clock_ret = os.clock();

        if not (p123.aimSent and (os_clock_ret - p123.aimSentAt < 0.1 or LookVector:Dot(p123.aimSent) >= 0.99998)) then
            p123.aimSent = LookVector;
            p123.aimSentAt = os_clock_ret;
            sendAim(p123, LookVector);
        end;
    end;
end;

local u128 = {};
local u129 = {};
local SniperShell = script.Parent:FindFirstChild("SniperShell");

if SniperShell then
    local real = SniperShell:FindFirstChild("real");
    local Casing = SniperShell:FindFirstChild("Casing");
    local BoundingBox = SniperShell:GetBoundingBox();
    local v130 = real and (Casing and real.Position - Casing.Position) or BoundingBox.UpVector;
    local CFrame_lookAt_ret = CFrame.lookAt(BoundingBox.Position, BoundingBox.Position + (v130.Magnitude > 0.0001 and v130.Unit or Vector3.new(0, 0, 1)));

    for _, descendant in ipairs(SniperShell:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v131 = { descendant, CFrame_lookAt_ret:ToObjectSpace(descendant.CFrame) };
            table.insert(u129, v131);

            if descendant.Name ~= "real" then
                table.insert(u128, v131);
            end;
        end;
    end;
end;

local function ejectShell(p132, p133) -- Line: 914
    -- upvalues: u128 (copy), RunService (copy), TweenService (copy)
    if #u128 ~= 0 and (p132 and p132.Parent) then
        local u134 = p132.Size.Z / 6.534390926361084;
        local v135 = p132.CFrame * CFrame.new(Vector3.new(-0.1, 0.38, -1.75) * u134) * CFrame.lookAt(Vector3.new(0, 0, 0), Vector3.new(0, 0, 1));
        local u136 = (p132.CFrame:VectorToWorldSpace(Vector3.new(-1, 0, 0)) * (10 + math.random() * 3) + p132.CFrame.UpVector * (12 + math.random() * 3) + p132.CFrame.LookVector * (1 + math.random() * 2)) * u134;
        local v137 = math.random() - 0.5;
        local v138 = math.random() - 0.5;
        local v139 = math.random() - 0.5;
        local u140 = Vector3.new(v137, v138, v139) * 50;
        local Model = Instance.new("Model");
        Model.Name = "SniperShell";
        local u141 = {};

        for i, v in ipairs(u128) do
            local u142 = v[1]:Clone();
            u142.Size = v[1].Size * u134;
            u142.CFrame = v135 * (CFrame.new(v[2].Position * u134) * v[2].Rotation);
            u142.Anchored = p133;
            u142.CanCollide = not p133;
            u142.CanQuery = false;
            u142.CanTouch = false;
            u142.CastShadow = false;

            if not p133 then
                pcall(function() -- Line: 936
                    -- upvalues: u142 (copy)
                    u142.CollisionGroup = "nocol";
                end);
            end;

            u142.Parent = Model;
            u141[i] = u142;
        end;

        if p133 then
            Model.Parent = workspace.CurrentCamera;
            local Vector3_new_ret = Vector3.new(0, -workspace.Gravity * 0.6 * u134, 0);
            local Position = v135.Position;
            local Rotation = v135.Rotation;
            local os_clock_ret = os.clock();
            local u143 = nil;
            u143 = RunService.RenderStepped:Connect(function() -- Line: 948
                -- upvalues: os_clock_ret (copy), Model (copy), u143 (ref), Position (copy), u136 (copy), Vector3_new_ret (copy), u140 (copy), Rotation (copy), u128 (ref), u141 (copy), u134 (copy)
                local v144 = os.clock() - os_clock_ret;

                if v144 > 0.8 or not Model.Parent then
                    u143:Disconnect();
                    Model:Destroy();

                    return;
                end;

                local v145 = CFrame.new(Position + u136 * v144 + Vector3_new_ret * (0.5 * v144 * v144)) * CFrame.fromAxisAngle(u140.Unit, u140.Magnitude * v144) * Rotation;

                for i, v in ipairs(u128) do
                    u141[i].CFrame = v145 * (CFrame.new(v[2].Position * u134) * v[2].Rotation);
                end;
            end);

            return Model;
        end;

        for i = 2, #u141 do
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = u141[1];
            WeldConstraint.Part1 = u141[i];
            WeldConstraint.Parent = u141[1];
            local _ = i;
        end;

        Model.Parent = workspace:FindFirstChild("Thrown") or workspace;
        u141[1].AssemblyLinearVelocity = u136;
        u141[1].AssemblyAngularVelocity = u140;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = u141[1];
        local VectorForce = Instance.new("VectorForce");
        VectorForce.Attachment0 = Attachment;
        VectorForce.RelativeTo = Enum.ActuatorRelativeTo.World;
        VectorForce.ApplyAtCenterOfMass = true;
        VectorForce.Force = Vector3.new(0, u141[1].AssemblyMass * workspace.Gravity * 0.4, 0);
        VectorForce.Parent = u141[1];
        game:GetService("Debris"):AddItem(VectorForce, 0.4);
        task.delay(2.5, function() -- Line: 980
            -- upvalues: u141 (copy), TweenService (ref)
            for _, v in ipairs(u141) do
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

local function buildViewmodel(u146) -- Line: 991
    -- upvalues: SniperViewmodel (copy), Animation (copy), showScope (copy), ejectShell (copy), Animation2 (copy), RunService (copy), viewmodelStep (copy)
    local HumanoidRootPart = SniperViewmodel:FindFirstChild("HumanoidRootPart");
    local v147 = SniperViewmodel:FindFirstChildOfClass("Humanoid");

    if not (HumanoidRootPart and (HumanoidRootPart:FindFirstChild("Camera") and (v147 and v147:FindFirstChildOfClass("Animator")))) then
        warn("SniperScope: " .. SniperViewmodel:GetFullName() .. " is missing its HumanoidRootPart, Camera joint or Animator. Re-copy it from workspace.SniperRig");

        return;
    end;

    local u148 = SniperViewmodel:Clone();

    for _, child in ipairs(u146.char:GetChildren()) do
        if child:IsA("Shirt") or (child:IsA("BodyColors") or child:IsA("CharacterMesh")) then
            child:Clone().Parent = u148;
        end;
    end;

    u148.Humanoid.EvaluateStateMachine = false;
    local v149 = {};

    for _, descendant in ipairs(u148:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            pcall(function() -- Line: 1012
                -- upvalues: descendant (copy)
                descendant.CollisionGroup = "untouchable";
            end);

            if descendant.Transparency < 1 then
                descendant.LocalTransparencyModifier = 1;
                table.insert(v149, descendant);
            end;
        end;
    end;

    u148:ScaleTo(0.2);
    u148.Parent = workspace.CurrentCamera;
    u146.vm = u148;
    u146.parts = v149;
    u146.armsVisible = false;
    u146.root = u148.HumanoidRootPart;
    u146.camJoint = u146.root.Camera;
    u146.track = u148.Humanoid.Animator:LoadAnimation(Animation);
    u146.track.Looped = false;
    u146.track:GetMarkerReachedSignal("scoped"):Connect(function() -- Line: 1029
        -- upvalues: u146 (copy), u148 (copy), showScope (ref)
        if u146.vm ~= u148 then
            return;
        end;

        u146.track:AdjustSpeed(0);
        showScope(u146);
    end);
    u146.track:GetMarkerReachedSignal("eject"):Connect(function() -- Line: 1036
        -- upvalues: u146 (copy), u148 (copy), ejectShell (ref)
        if u146.vm == u148 then
            local Sniper = u148:FindFirstChild("Sniper");

            if Sniper then
                Sniper = Sniper:FindFirstChild("Body");
            end;

            ejectShell(Sniper, true);
        end;
    end);
    u146.track:Play(0, 1, 1);
    u146.chamber = u148.Humanoid.Animator:LoadAnimation(Animation2);
    u146.chamber.Looped = false;
    u146.chamber:GetMarkerReachedSignal("scoped"):Connect(function() -- Line: 1046
        -- upvalues: u146 (copy), u148 (copy), showScope (ref)
        if u146.vm ~= u148 then
            return;
        end;

        u146.chamber:AdjustSpeed(0);
        showScope(u146);
    end);
    u146.chamber:GetMarkerReachedSignal("eject"):Connect(function() -- Line: 1053
        -- upvalues: u146 (copy), u148 (copy), ejectShell (ref)
        if u146.vm == u148 then
            local Sniper = u148:FindFirstChild("Sniper");

            if Sniper then
                Sniper = Sniper:FindFirstChild("Body");
            end;

            ejectShell(Sniper, true);
        end;
    end);
    u146.char:SetAttribute("NoHeadFollow", true);
    u146.body = {};

    for _, descendant in ipairs(u146.char:GetDescendants()) do
        local v150 = (descendant:IsA("BasePart") or descendant:IsA("Decal")) and not descendant:FindFirstAncestorOfClass("Tool");

        if v150 then
            table.insert(u146.body, descendant);
        end;
    end;

    u146.bodyCon = u146.char.DescendantAdded:Connect(function(p151) -- Line: 1067
        -- upvalues: u146 (copy)
        local v152 = (p151:IsA("BasePart") or p151:IsA("Decal")) and not p151:FindFirstAncestorOfClass("Tool");

        if v152 then
            table.insert(u146.body, p151);
        end;
    end);
    RunService:BindToRenderStep("InterventionViewmodel", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 1072
        -- upvalues: viewmodelStep (ref), u146 (copy)
        viewmodelStep(u146);
    end);
end;

local function dropViewmodel(p153) -- Line: 1077
    -- upvalues: removeScope (copy), UserInputService (copy), RunService (copy)
    removeScope(p153);

    if p153.dof then
        p153.dof:Destroy();
        p153.dof = nil;
    end;

    if p153.hud then
        p153.hud:Destroy();
        p153.hud = nil;

        if shared.BackpackVisibility then
            shared.BackpackVisibility(true);
        end;

        UserInputService.MouseIconEnabled = p153.savedMouseIcon;
    end;

    RunService:UnbindFromRenderStep("InterventionViewmodel");

    if p153.bodyCon then
        p153.bodyCon:Disconnect();
        p153.bodyCon = nil;
    end;

    if p153.sway then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * p153.sway:Inverse();
        p153.sway = nil;
    end;

    if p153.vm then
        p153.vm:Destroy();
        p153.vm = nil;

        if p153.char.Parent then
            p153.char:SetAttribute("NoHeadFollow", p153.savedHeadFollow);
        end;
    end;
end;

local function finish(p154) -- Line: 1100
    -- upvalues: dropViewmodel (copy), RunService (copy), LocalPlayer (copy), u8 (ref), u7 (ref)
    workspace.CurrentCamera:SetAttribute("AimSensitivity", nil);
    workspace.CurrentCamera:SetAttribute("AimAssist", nil);
    dropViewmodel(p154);
    RunService:UnbindFromRenderStep("InterventionZoom");
    LocalPlayer.CameraMaxZoomDistance = p154.savedMax;

    if p154.d < p154.savedZoom then
        LocalPlayer.CameraMinZoomDistance = p154.savedZoom;
    end;

    LocalPlayer.CameraMinZoomDistance = p154.savedMin;
    local savedOffset = p154.savedOffset;

    if u8 == nil then
        local success, result = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success and result and result or false;
    end;

    local v155 = u8 and u8.activeCameraController;

    if v155 then
        pcall(v155.SetMouseLockOffset, v155, savedOffset);
    end;

    if u7 == p154 then
        u7 = nil;
    end;
end;

local function zoomStep(p156) -- Line: 1116
    -- upvalues: TweenService (copy), LocalPlayer (copy), u8 (ref), finish (copy)
    if p156.sway then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * p156.sway:Inverse();
        p156.sway = nil;
    end;

    local v157;

    if p156.zoomTime > 0 then
        local v158 = (os.clock() - p156.t0) / p156.zoomTime;
        v157 = math.clamp(v158, 0, 1) or 1;
    else
        v157 = 1;
    end;

    local Value = TweenService:GetValue(v157, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    p156.d = p156.from + (p156.to - p156.from) * Value;
    local d = p156.d;

    if d < LocalPlayer.CameraMinZoomDistance then
        LocalPlayer.CameraMinZoomDistance = d;
        LocalPlayer.CameraMaxZoomDistance = d;
    else
        LocalPlayer.CameraMaxZoomDistance = d;
        LocalPlayer.CameraMinZoomDistance = d;
    end;

    local v159 = p156.savedZoom - 0.5;
    local v160 = p156.savedOffset * (v159 > 0 and (math.clamp((p156.d - 0.5) / v159, 0, 1) or 1) or 1);

    if u8 == nil then
        local success, result = pcall(function() -- Line: 116
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
        end);
        u8 = success and result and result or false;
    end;

    local v161 = u8 and u8.activeCameraController;

    if v161 then
        pcall(v161.SetMouseLockOffset, v161, v160);
    end;

    if v157 >= 1 and p156.phase == "out" then
        finish(p156);
    end;
end;

local function showBodyOnExit(p162) -- Line: 1135
    -- upvalues: RunService (copy)
    local body = p162.body;

    if not body then
        return;
    end;

    local os_clock_ret = os.clock();
    local char = p162.char;
    RunService:UnbindFromRenderStep("InterventionBodyOut");
    char:SetAttribute("NoAutoTransparency", true);
    RunService:BindToRenderStep("InterventionBodyOut", Enum.RenderPriority.Camera.Value + 2, function() -- Line: 1144
        -- upvalues: body (copy), os_clock_ret (copy), RunService (ref), char (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v163 = (workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude < 2;

        for _, v in ipairs(body) do
            v.LocalTransparencyModifier = v163 and 1 or 0;
        end;

        if os.clock() - os_clock_ret > 0.75 then
            RunService:UnbindFromRenderStep("InterventionBodyOut");
            char:SetAttribute("NoAutoTransparency", nil);
        end;
    end);
end;

function u6.start(p164) -- Line: 1157
    -- upvalues: RunService (copy), u7 (ref), finish (copy), u8 (ref), LocalPlayer (copy), zoomStep (copy), buildViewmodel (copy), hideHud (copy), TweenService (copy)
    RunService:UnbindFromRenderStep("InterventionBodyOut");
    p164:SetAttribute("NoAutoTransparency", nil);
    local u165 = u7;

    if u165 and u165.char ~= p164 then
        finish(u165);
        u165 = nil;
    end;

    if u165 and u165.phase == "in" then
        return;
    end;

    if not u165 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if u8 == nil then
            local success, result = pcall(function() -- Line: 116
                -- upvalues: LocalPlayer (ref)
                return require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule")):GetCameras();
            end);
            u8 = success and result and result or false;
        end;

        local u166 = u8 and u8.activeCameraController;
        local success, result = pcall(function() -- Line: 1172
            -- upvalues: u166 (copy)
            return u166:GetMouseLockOffset();
        end);
        u165 = {
            char = p164,
            savedMin = LocalPlayer.CameraMinZoomDistance,
            savedMax = LocalPlayer.CameraMaxZoomDistance,
            savedHeadFollow = p164:GetAttribute("NoHeadFollow"),
            savedOffset = not (success and (typeof(result) == "Vector3" and result)) and Vector3.new(0, 0, 0) or result,
            baseFov = workspace_CurrentCamera.FieldOfView
        };
        u165.savedZoom = math.clamp((workspace_CurrentCamera.CFrame.Position - workspace_CurrentCamera.Focus.Position).Magnitude, 0.5, u165.savedMax);
        u165.d = u165.savedZoom;
        u7 = u165;
        RunService:BindToRenderStep("InterventionZoom", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 1186
            -- upvalues: zoomStep (ref), u165 (ref)
            zoomStep(u165);
        end);
    end;

    local d = u165.d;
    local os_clock_ret = os.clock();
    u165.phase = "in";
    u165.from = d;
    u165.to = 0.5;
    u165.zoomTime = 0;
    u165.t0 = os_clock_ret;

    if not u165.vm then
        buildViewmodel(u165);
    end;

    hideHud(u165);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if u165.fovTween then
        u165.fovTween:Cancel();
    end;

    workspace_CurrentCamera.FieldOfView = 90;
    u165.fovTween = TweenService:Create(workspace_CurrentCamera, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        FieldOfView = u165.baseFov
    });
    u165.fovTween:Play();
end;

function u6.stop(p167, p168) -- Line: 1210
    -- upvalues: u7 (ref), dropViewmodel (copy), finish (copy), showBodyOnExit (copy)
    local v169 = u7;

    if not v169 or v169.char ~= p167 then
        return;
    end;

    dropViewmodel(v169);

    if p168 then
        finish(v169);

        return;
    end;

    if v169.phase ~= "out" then
        local d = v169.d;
        local savedZoom = v169.savedZoom;
        local os_clock_ret = os.clock();
        v169.phase = "out";
        v169.from = d;
        v169.to = savedZoom;
        v169.zoomTime = 0.35;
        v169.t0 = os_clock_ret;
        showBodyOnExit(v169);
    end;
end;

function u6.chamber(p170) -- Line: 1224
    -- upvalues: u7 (ref), removeScope (copy)
    local v171 = u7;

    if not (v171 and (v171.char == p170 and (v171.phase == "in" and v171.chamber))) then
        return;
    end;

    removeScope(v171);
    v171.track:Stop(0);
    v171.chamber:Stop(0);
    v171.chamber:Play(0);

    if v171.dof then
        v171.dof:Destroy();
        v171.dof = nil;
    end;
end;

function u6.shotInfo() -- Line: 1236
    -- upvalues: u7 (ref), targetRects (copy), covers (copy), u5 (copy)
    local v172 = u7;

    if not (v172 and v172.scoped) then
        return nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v173 = workspace_CurrentCamera.ViewportSize / 2;
    local v174 = {};

    for _, v in ipairs((targetRects(workspace_CurrentCamera))) do
        if covers(v, v173) then
            table.insert(v174, v);
        end;
    end;

    table.sort(v174, function(p175, p176) -- Line: 1249
        return p175.dist < p176.dist;
    end);
    local v177 = {};
    local v178 = {};

    for i, v in ipairs(v174) do
        table.insert(v177, v.model);
        local v179 = {};

        for _, child in ipairs(v.model:GetChildren()) do
            if child:IsA("BasePart") and u5[child.Name] then
                table.insert(v179, child);
            end;
        end;

        local RaycastParams_new_ret2 = RaycastParams.new();
        RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret2.FilterDescendantsInstances = v179;
        local v180 = workspace:Raycast(workspace_CurrentCamera.CFrame.Position, workspace_CurrentCamera.CFrame.LookVector * 1500, RaycastParams_new_ret2);
        v178[i] = v180 and v180.Instance or false;
    end;

    return {
        Aim = workspace_CurrentCamera.CFrame,
        Targets = v177,
        Limbs = v178
    };
end;

shared.SniperShotOld = u6.shotInfo;

function u6.watch(u181) -- Line: 1276
    -- upvalues: ContentProvider (copy), Animation (copy), Animation2 (copy), u6 (copy)
    task.spawn(function() -- Line: 1277
        -- upvalues: ContentProvider (ref), Animation (ref), Animation2 (ref)
        pcall(ContentProvider.PreloadAsync, ContentProvider, { Animation, Animation2 });
    end);
    u181:GetAttributeChangedSignal("OldInterventionChamber"):Connect(function() -- Line: 1281
        -- upvalues: u181 (copy), u6 (ref)
        if u181:GetAttribute("OldInterventionChamber") then
            u6.chamber(u181);
        end;
    end);

    local function sync() -- Line: 1287
        -- upvalues: u181 (copy), u6 (ref)
        if u181:GetAttribute("OldInterventionAiming") then
            u6.start(u181);

            return;
        end;

        u6.stop(u181);
    end;

    u181:GetAttributeChangedSignal("OldInterventionAiming"):Connect(sync);
    u181.AncestryChanged:Connect(function() -- Line: 1295
        -- upvalues: u181 (copy), u6 (ref)
        if not u181:IsDescendantOf(workspace) then
            u6.stop(u181, true);
        end;
    end);
    local v182 = u181:FindFirstChildOfClass("Humanoid");

    if v182 then
        v182.Died:Connect(function() -- Line: 1302
            -- upvalues: u6 (ref), u181 (copy)
            u6.stop(u181, true);
        end);
    end;

    if u181:GetAttribute("OldInterventionAiming") then
        u6.start(u181);

        return;
    end;

    u6.stop(u181);
end;

for _, v in pairs({ "rbxassetid://91111167095430", nil, "rbxassetid://84050899552608", "rbxassetid://139570221426026", "rbxassetid://94884863802038", "rbxassetid://78494829688072" }) do
    local Sound = Instance.new("Sound");
    Sound.Name = "SniperSfxPark";
    Sound.SoundId = v;
    Sound.Volume = 0;
    Sound.Parent = workspace.Terrain;
end;

local function followMuzzle(u183, u184, u185) -- Line: 1317
    -- upvalues: RunService (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "SniperSfxAt";
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = u184.Position;
    u185.Parent = Attachment;
    local u186 = nil;
    u186 = RunService.Heartbeat:Connect(function() -- Line: 1324
        -- upvalues: u185 (copy), u186 (ref), Attachment (copy), u184 (ref), u183 (copy)
        if u185.Parent then
            if not u184.Parent then
                local RecentDropSniper = u183:FindFirstChild("RecentDropSniper");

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
                    u184 = RecentDropSniper;
                end;
            end;

            if u184.Parent then
                Attachment.WorldPosition = u184.Position;
            end;

            return;
        end;

        u186:Disconnect();
        Attachment:Destroy();
    end);
end;

local function playSniperSfx(p187, p188, p189, u190, p191, p192, p193, p194) -- Line: 1345
    -- upvalues: LocalPlayer (copy), followMuzzle (copy)
    local v195;

    if p187 then
        v195 = p187:FindFirstChild("HumanoidRootPart");
    else
        v195 = p187;
    end;

    if p188 and v195 then
        local Sound = Instance.new("Sound");
        Sound.Name = "SniperSfx";
        Sound.SoundId = p188;
        Sound.Volume = p193 or 1.5;
        Sound.PlaybackSpeed = p192 or 1;
        Sound.RollOffMaxDistance = p189 or 300;
        Sound.SoundGroup = game:GetService("SoundService"):FindFirstChild("Sounds");

        if p191 and (p191:IsA("BasePart") and (p194 or p187 ~= LocalPlayer.Character)) then
            followMuzzle(p187, p191, Sound);
        elseif p187 == LocalPlayer.Character then
            Sound.Parent = workspace;
        else
            Sound.Parent = v195;
        end;

        Sound.Ended:Once(function() -- Line: 1364
            -- upvalues: Sound (copy), u190 (copy)
            Sound:Destroy();

            if u190 then
                u190();
            end;
        end);
        Sound:Play();
        game:GetService("Debris"):AddItem(Sound, 15);

        return Sound;
    end;
end;

local function scaleSeq(p196, p197) -- Line: 1375
    local v198 = {};

    for i, v in ipairs(p196.Keypoints) do
        v198[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p197, v.Envelope * p197);
    end;

    return NumberSequence.new(v198);
end;

local function fadeSeq(p199, p200) -- Line: 1383
    local v201 = {};

    for i, v in ipairs(p199.Keypoints) do
        v201[i] = NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p200, v.Envelope * p200);
    end;

    return NumberSequence.new(v201);
end;

local u202 = nil;

local function startSkillData(p203) -- Line: 1392
    -- upvalues: u202 (ref)
    if not u202 or u202.skill ~= p203 then
        local success, result = pcall(require, p203);
        local u204;

        if success then
            if type(result) == "string" and result then
                u204 = result;
            elseif type(result) == "table" then
                u204 = result.data or nil;
            else
                u204 = nil;
            end;
        else
            u204 = nil;
        end;

        local success2, result2 = pcall(function() -- Line: 1396
            -- upvalues: u204 (copy)
            return game:GetService("HttpService"):JSONDecode(u204);
        end);
        local v205 = {
            skill = p203
        };

        if not (success2 and (type(result2) == "table" and result2)) then
            result2 = nil;
        end;

        v205.decoded = result2;
        local v206;

        if success and type(result) == "table" then
            v206 = result.modules or nil;
        else
            v206 = nil;
        end;

        v205.modules = v206;
        u202 = v205;
    end;

    local decoded = u202.decoded;

    if not (decoded and decoded.branches) then
        return p203;
    end;

    local table_clone_ret = table.clone(decoded);
    table_clone_ret.modules = u202.modules;
    table_clone_ret.branches = {};

    for i, v in pairs(decoded.branches) do
        local table_clone_ret2 = table.clone(v);
        table_clone_ret2.layers = {};

        for i2, v2 in ipairs(v.layers or {}) do
            local table_clone_ret3 = table.clone(v2);
            table_clone_ret3.blocks = {};

            for i3, v3 in ipairs(v2.blocks or {}) do
                local v207;

                if (v3.customName or v3.name) == "SniperGlint" then
                    v207 = table.clone(v3);
                    v207.duration = 600;
                else
                    v207 = v3;
                end;

                table_clone_ret3.blocks[i3] = v207;
            end;

            table_clone_ret2.layers[i2] = table_clone_ret3;
        end;

        table_clone_ret.branches[i] = table_clone_ret2;
    end;

    return table_clone_ret;
end;

local u208 = {};

local function endStartFx(p209) -- Line: 1429
    -- upvalues: u208 (copy)
    local u210 = u208[p209];

    if not u210 then
        return;
    end;

    u208[p209] = nil;
    u210.con:Disconnect();

    for _, v in ipairs(u210.glints) do
        if v.em.Parent then
            v.em.Transparency = NumberSequence.new(1);
        end;
    end;

    if u210.handle then
        pcall(function() -- Line: 1442
            -- upvalues: u210 (copy)
            u210.handle:Release();
        end);
    end;

    game:GetService("Debris"):AddItem(u210.folder, 12);
end;

local function playStartFx(u211) -- Line: 1449
    -- upvalues: endStartFx (copy), LocalPlayer (copy), u208 (copy), startSkillData (copy)
    endStartFx(u211);
    local Start = game.ReplicatedStorage.VFXCore.Skills:FindFirstChild("Start");
    local Thrown = workspace:FindFirstChild("Thrown");

    if u211 == LocalPlayer.Character or not (Start and Thrown) then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "SniperStart";
    Folder.Parent = Thrown;
    local u212 = {
        alpha = 0,
        folder = Folder,
        glints = {}
    };
    u212.con = Folder.DescendantAdded:Connect(function(p213) -- Line: 1460
        -- upvalues: u212 (copy)
        if p213:IsA("ParticleEmitter") and p213:FindFirstAncestor("SniperGlint") then
            local v214 = 0;

            for _, v in ipairs(p213.Size.Keypoints) do
                v214 = math.max(v214, v.Value + v.Envelope);
            end;

            table.insert(u212.glints, {
                em = p213,
                size = p213.Size,
                top = v214,
                transparency = p213.Transparency
            });
            p213.Transparency = NumberSequence.new(1);
        end;
    end);
    u208[u211] = u212;
    local success, result = pcall(function() -- Line: 1471
        -- upvalues: startSkillData (ref), Start (copy), u211 (copy), Folder (copy)
        return require(game.ReplicatedStorage.VFXCore.VFXCorePlayer).play(startSkillData(Start), {
            branch = "Branch 1",
            speed = 1,
            whitelistOverride = true,
            character = u211,
            parent = Folder,
            whitelist = { workspace:FindFirstChild("Map") or workspace.Terrain, workspace:FindFirstChild("Built") or workspace.Terrain }
        });
    end);

    if success and result then
        u212.handle = result;

        return;
    end;

    endStartFx(u211);
end;

RunService.RenderStepped:Connect(function(p215) -- Line: 1489
    -- upvalues: u208 (copy), LocalPlayer (copy), endStartFx (copy), scaleSeq (copy), fadeSeq (copy)
    if not next(u208) then
        return;
    end;

    local Position = workspace.CurrentCamera.CFrame.Position;
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("Head");
    end;

    for i, v in pairs(u208) do
        local Head = i:FindFirstChild("Head");

        if i.Parent and (v.folder.Parent and Head) then
            local Attribute = i:GetAttribute("SniperAim");
            local v216 = 0;

            if typeof(Attribute) == "Vector3" and Character then
                local v217 = Character.Position - Head.Position;
                v216 = v217.Magnitude > 1 and Attribute:Dot(v217.Unit) >= 0.984807753012208 and 1 or v216;
            end;

            v.alpha = v.alpha + (v216 - v.alpha) * math.min(1, p215 * 12);
            local v218 = v.alpha > 0.01 and (v.alpha or 0) or 0;

            for _, v2 in ipairs(v.glints) do
                local em = v2.em;
                local Parent = em.Parent;

                if Parent then
                    if v218 > 0 then
                        local v219 = Parent:IsA("Attachment") and Parent.WorldPosition or (Parent:IsA("BasePart") and Parent.Position or Head.Position);
                        local v220 = math.clamp((Position - v219).Magnitude / 15, 1, 30) * 0.5;
                        em.Size = scaleSeq(v2.size, v220);
                        em.ZOffset = 3 + v220 * 0.5 * v2.top;
                        em.Transparency = fadeSeq(v2.transparency, v218);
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
local u221 = {};
local u222 = {};

local function hookShellChar(u223) -- Line: 1534
    -- upvalues: u221 (copy), u222 (copy), endStartFx (copy), playStartFx (copy), playSniperSfx (copy), u2 (copy), LocalPlayer (copy), u7 (ref), ejectShell (copy)
    if u221[u223] then
        return;
    end;

    local u224 = {};
    u221[u223] = u224;
    u223.Destroying:Once(function() -- Line: 1540
        -- upvalues: u221 (ref), u223 (copy), u222 (ref)
        u221[u223] = nil;
        u222[u223] = nil;
    end);
    table.insert(u224, u223.AncestryChanged:Connect(function() -- Line: 1544
        -- upvalues: u223 (copy), u221 (ref), u224 (copy), u222 (ref)
        if not u223:IsDescendantOf(workspace) and u221[u223] == u224 then
            for _, v in ipairs(u224) do
                v:Disconnect();
            end;

            u221[u223] = nil;
            u222[u223] = nil;
        end;
    end));

    local function trackGun(p225) -- Line: 1553
        -- upvalues: u222 (ref), u223 (copy)
        if p225.Name == "Sniper" then
            u222[u223] = p225;
        end;
    end;

    for _, child in ipairs(u223:GetChildren()) do
        if child.Name == "Sniper" then
            u222[u223] = child;
        end;
    end;

    table.insert(u224, u223.ChildAdded:Connect(trackGun));
    table.insert(u224, u223.ChildRemoved:Connect(function(p226) -- Line: 1562
        -- upvalues: u222 (ref), u223 (copy)
        if u222[u223] == p226 then
            u222[u223] = u223:FindFirstChild("Sniper");
        end;
    end));
    local u227 = {};
    local u228 = nil;
    local AttributeChangedSignal = u223:GetAttributeChangedSignal("OldInterventionAiming");
    table.insert(u224, AttributeChangedSignal:Connect(function() -- Line: 1569
        -- upvalues: u223 (copy), endStartFx (ref), u228 (ref), playStartFx (ref), playSniperSfx (ref)
        local Attribute = u223:GetAttribute("OldInterventionAiming");

        if not Attribute then
            endStartFx(u223);

            return;
        end;

        if Attribute == u228 then
            return;
        end;

        u228 = Attribute;
        playStartFx(u223);
        playSniperSfx(u223, "rbxassetid://91111167095430", 300, function() -- Line: 1580
            -- upvalues: u223 (ref), Attribute (copy)
            local v229 = u223:GetAttribute("OldInterventionAiming") == Attribute and (not u223:GetAttribute("OldInterventionChamber") and u223);

            if v229 then
                v229:FindFirstChild("HumanoidRootPart");
            end;
        end);
    end));
    local AttributeChangedSignal2 = u223:GetAttributeChangedSignal("OldInterventionChamber");
    table.insert(u224, AttributeChangedSignal2:Connect(function() -- Line: 1586
        -- upvalues: u223 (copy)
        local Attribute = u223:GetAttribute("OldInterventionChamber");

        if not Attribute then
            return;
        end;

        task.delay(1.55, function() -- Line: 1591
            -- upvalues: u223 (ref), Attribute (copy)
            local v230 = u223:GetAttribute("OldInterventionChamber") == Attribute and (u223:GetAttribute("OldInterventionAiming") and u223);

            if v230 then
                v230:FindFirstChild("HumanoidRootPart");
            end;
        end);
    end));
    local Humanoid = u223:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid = Humanoid:WaitForChild("Animator", 10);
    end;

    if not Humanoid or u221[u223] ~= u224 then
        return;
    end;

    table.insert(u224, Humanoid.AnimationPlayed:Connect(function(p231) -- Line: 1602
        -- upvalues: u227 (copy), u2 (ref), u223 (copy), LocalPlayer (ref), u7 (ref), ejectShell (ref)
        if u227[p231] then
            return;
        end;

        local v232 = p231.Animation and tostring(p231.Animation.AnimationId):match("%d+");

        if not (v232 and u2[v232]) then
            return;
        end;

        u227[p231] = true;
        p231:GetMarkerReachedSignal("eject"):Connect(function() -- Line: 1611
            -- upvalues: u223 (ref), LocalPlayer (ref), u7 (ref), ejectShell (ref)
            if u223 == LocalPlayer.Character and (u7 and u7.vm) then
                return;
            end;

            local Sniper = u223:FindFirstChild("Sniper");

            if Sniper then
                Sniper = Sniper:FindFirstChild("Body");
            end;

            ejectShell(Sniper, false);
        end);
    end));
end;

task.spawn(function() -- Line: 1620
    -- upvalues: hookShellChar (copy)
    local Live = workspace:WaitForChild("Live", 30);

    if not Live then
        return;
    end;

    for _, child in ipairs(Live:GetChildren()) do
        task.spawn(hookShellChar, child);
    end;

    Live.ChildAdded:Connect(function(p233) -- Line: 1628
        -- upvalues: hookShellChar (ref)
        task.spawn(hookShellChar, p233);
    end);
end);
local u234 = {};
RunService.RenderStepped:Connect(function() -- Line: 1634
    -- upvalues: u129 (copy), u222 (copy), u234 (copy), LocalPlayer (copy), u7 (ref)
    local Live = workspace:FindFirstChild("Live");

    if not Live or #u129 == 0 then
        return;
    end;

    if not (next(u222) or next(u234)) then
        return;
    end;

    for i, v in pairs(u234) do
        if i.Parent ~= v.char or v.char.Parent ~= Live then
            local v235;

            if v.parts then
                v235 = i;

                for _, v2 in ipairs(v.parts) do
                    v2:Destroy();
                end;
            else
                v235 = i;
            end;

            u234[v235] = nil;
        end;
    end;

    for i, v in pairs(u222) do
        local v236;

        if i.Parent == Live and v.Parent == i then
            v236 = v:FindFirstChild("Body");
        else
            v236 = false;
        end;

        if v236 and v236:IsA("BasePart") then
            local v237 = u234[v];
            local v238, v239;

            if v237 then
                v238 = v;
                v239 = i;
            else
                v239 = i;
                v238 = v;
                v237 = {
                    char = i
                };

                for _, descendant in ipairs(v:GetDescendants()) do
                    if descendant:IsA("Motor6D") and (descendant.Part1 and descendant.Part1.Name == "Bolt") then
                        v237.motor = descendant;
                        break;
                    end;
                end;

                u234[v238] = v237;
            end;

            local motor = v237.motor;

            if motor and motor.Parent then
                local Z = motor.Transform.Position.Z;

                if Z < -0.544 then
                    v237.armed = true;
                elseif Z > -0.05 then
                    v237.armed = false;
                end;

                local armed = v237.armed;

                if armed then
                    local v240;

                    if v239 == LocalPlayer.Character then
                        v240 = u7 and u7.vm;
                    else
                        v240 = false;
                    end;

                    armed = not v240;
                end;

                local v241 = v236.Size.Z / 6.534390926361084;

                if armed and not v237.parts then
                    for _, child in ipairs(v238:GetChildren()) do
                        if child.Name == "ChamberRound" then
                            child:Destroy();
                        end;
                    end;

                    v237.parts = {};

                    for i2, v2 in ipairs(u129) do
                        local v242 = v2[1]:Clone();
                        v242.Name = "ChamberRound";
                        v242.Anchored = true;
                        v242.CanCollide = false;
                        v242.CanQuery = false;
                        v242.CanTouch = false;
                        v242.CastShadow = false;
                        v242.Size = v2[1].Size * v241;
                        v242.Parent = v238;
                        v237.parts[i2] = v242;
                    end;
                end;

                if v237.parts then
                    if armed then
                        local v243 = v236.CFrame * CFrame.new((Vector3.new(0, 0.38, -1.75) + Vector3.new(0, 0, Z + 0.64)) * v241) * CFrame.lookAt(Vector3.new(0, 0, 0), Vector3.new(0, 0, 1));

                        for i2, v2 in ipairs(u129) do
                            v237.parts[i2].CFrame = v243 * (CFrame.new(v2[2].Position * v241) * v2[2].Rotation);

                            if v237.parts[i2].Transparency ~= 0 then
                                v237.parts[i2].Transparency = 0;
                            end;
                        end;
                    elseif v237.shown then
                        for _, v2 in ipairs(v237.parts) do
                            v2.Transparency = 1;
                        end;
                    end;

                    v237.shown = armed;
                end;
            end;
        end;
    end;
end);

function u6.playShotSfx(u244, u245) -- Line: 1717
    -- upvalues: playSniperSfx (copy), LocalPlayer (copy)
    local v246 = playSniperSfx(u244, u245 and "rbxassetid://84050899552608" or "rbxassetid://139570221426026", 600, nil, nil, nil, 1.25);

    if v246 and u244 ~= LocalPlayer.Character then
        v246.RollOffMode = Enum.RollOffMode.InverseTapered;
        v246.RollOffMinDistance = 200;
        v246.RollOffMaxDistance = 3000;
    end;

    task.delay(0.1, function() -- Line: 1724
        -- upvalues: u244 (copy), LocalPlayer (ref), playSniperSfx (ref), u245 (copy)
        local Sniper = u244:FindFirstChild("Sniper");

        if Sniper then
            Sniper = Sniper:FindFirstChild("Body");
        end;

        local v247 = u244 == LocalPlayer.Character;

        if Sniper then
            Sniper = Sniper:FindFirstChild("Muzzle");
        end;

        local v248 = 0.75 + math.random() * 0.19999999999999996;
        local v249 = v247 and 0.75 or nil;

        if v247 then
            v247 = not u245;
        end;

        playSniperSfx(u244, "rbxassetid://94884863802038", 300, nil, Sniper, v248, v249, v247);
    end);
end;

u6.ejectShell = ejectShell;

return u6;