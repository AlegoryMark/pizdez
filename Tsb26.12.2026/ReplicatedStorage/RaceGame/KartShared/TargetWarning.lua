-- ModuleScript: TargetWarning
-- Path: ReplicatedStorage/RaceGame/KartShared/TargetWarning

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local Targeting = require(script.Parent:WaitForChild("Targeting"));
local WarningMark = RaceGame:WaitForChild("TargetingAssets"):WaitForChild("WarningMark");
local v1 = {};
local u2 = nil;

local function effectsFolder() -- Line: 14
    -- upvalues: u2 (ref)
    if not (u2 and u2.Parent) then
        u2 = Instance.new("Folder");
        u2.Name = "TargetWarnings";
        u2.Parent = workspace;
    end;

    return u2;
end;

local function backOut(p3) -- Line: 23
    local v4 = p3 - 1;

    return 1 + 3.382212 * v4 * v4 * v4 + 2.382212 * v4 * v4;
end;

local function makeHighlight(p5, p6) -- Line: 29
    -- upvalues: u2 (ref)
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "TargetWarnGlow";
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.FillColor = p6;
    Highlight.OutlineColor = p6;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Adornee = p5;

    if not (u2 and u2.Parent) then
        u2 = Instance.new("Folder");
        u2.Name = "TargetWarnings";
        u2.Parent = workspace;
    end;

    Highlight.Parent = u2;

    return Highlight;
end;

function v1.show(u7, p8, p9) -- Line: 42
    -- upvalues: KartConfig (copy), WarningMark (copy), u2 (ref), Targeting (copy), RunService (copy)
    local v10 = tonumber(p8) or 0;
    local math_max_ret = math.max(v10, 0.05);
    local u11 = p9 or {};
    local v12 = u11.color or KartConfig.TargetWarnColor;
    local u13 = u11.fill or KartConfig.TargetWarnFillTransparency;
    local u14 = u11.outline or 1;
    local v15 = {};
    local u16 = nil;

    function v15.Stop(p17) -- Line: 50
        -- upvalues: u16 (ref)
        u16 = u16 or os.clock();
    end;

    if typeof(u7) ~= "Instance" or not u7.Parent then
        return v15;
    end;

    local u18 = WarningMark:Clone();
    local u19 = {};

    for _, descendant in u18:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;
            descendant.Material = Enum.Material.Neon;
            descendant.Color = v12;
            descendant.Transparency = 1;
            table.insert(u19, descendant);
        end;
    end;

    if #u19 == 0 then
        u18:Destroy();

        return v15;
    end;

    local PointLight = Instance.new("PointLight");
    PointLight.Color = v12;
    PointLight.Range = KartConfig.TargetWarnLightRange;
    PointLight.Brightness = 0;
    PointLight.Shadows = false;
    PointLight.Parent = u19[1];
    local Scale = WarningMark:GetScale();
    local _, v20 = WarningMark:GetBoundingBox();
    local Y = v20.Y;
    local Rotation = WarningMark:GetPivot().Rotation;
    local u21 = {};
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "TargetWarnGlow";
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.FillColor = v12;
    Highlight.OutlineColor = v12;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Adornee = u7;

    if not (u2 and u2.Parent) then
        u2 = Instance.new("Folder");
        u2.Name = "TargetWarnings";
        u2.Parent = workspace;
    end;

    Highlight.Parent = u2;
    u21[1] = Highlight;
    local v22 = Targeting.riderOf(u7);

    if v22 and not v22:IsDescendantOf(u7) then
        local Highlight2 = Instance.new("Highlight");
        Highlight2.Name = "TargetWarnGlow";
        Highlight2.DepthMode = Enum.HighlightDepthMode.Occluded;
        Highlight2.FillColor = v12;
        Highlight2.OutlineColor = v12;
        Highlight2.FillTransparency = 1;
        Highlight2.OutlineTransparency = 1;
        Highlight2.Adornee = v22;

        if not (u2 and u2.Parent) then
            u2 = Instance.new("Folder");
            u2.Name = "TargetWarnings";
            u2.Parent = workspace;
        end;

        Highlight2.Parent = u2;
        table.insert(u21, Highlight2);
    end;

    local u23 = Targeting.headOf(u7);
    local u24 = Targeting.rootOf(u7);

    local function over() -- Line: 91
        -- upvalues: u23 (copy), u24 (copy)
        if u23 and u23.Parent then
            return u23.Position;
        end;

        if u24 and u24.Parent then
            return u24.Position + Vector3.new(0, 3, 0);
        end;

        return nil;
    end;

    local TargetWarnInTime = KartConfig.TargetWarnInTime;
    local TargetWarnOutTime = KartConfig.TargetWarnOutTime;
    local os_clock_ret = os.clock();
    local u25 = nil;

    local function draw() -- Line: 105
        -- upvalues: os_clock_ret (copy), u16 (ref), math_max_ret (ref), u7 (copy), TargetWarnOutTime (copy), u23 (copy), u24 (copy), TargetWarnInTime (copy), KartConfig (ref), u18 (copy), Scale (copy), u19 (copy), PointLight (copy), Y (copy), Rotation (copy), u11 (ref), u21 (copy), u13 (copy), u14 (copy)
        local os_clock_ret2 = os.clock();
        local v26 = os_clock_ret2 - os_clock_ret;

        if not (u16 or math_max_ret + 0.5 > v26 and u7.Parent) then
            u16 = os_clock_ret2;
        end;

        local v27 = not u16 and 0 or math.clamp((os_clock_ret2 - u16) / TargetWarnOutTime, 0, 1);
        local v28;

        if u23 and u23.Parent then
            v28 = u23.Position;
        elseif u24 and u24.Parent then
            v28 = u24.Position + Vector3.new(0, 3, 0);
        else
            v28 = nil;
        end;

        if v27 >= 1 or not v28 then
            return false;
        end;

        local math_min_ret = math.min(v26 / TargetWarnInTime, 1);
        local v29 = v27 * v27 * (3 - v27 * 2);
        local v30 = math_min_ret - 1;
        local math_max_ret2 = math.max(0.01, KartConfig.TargetWarnMarkSize * (1 + 3.382212 * v30 * v30 * v30 + 2.382212 * v30 * v30) * (1 - v29));
        local v31 = (1 - (1 - math_min_ret) ^ 3) * (1 - v29);
        u18:ScaleTo(Scale * math_max_ret2);

        for _, v in u19 do
            v.Transparency = 1 - v31;
        end;

        PointLight.Brightness = KartConfig.TargetWarnGlow * v31;
        local v32 = -KartConfig.TargetWarnMarkRise * (1 - math_min_ret) ^ 3 + math.sin(v26 * 5) * 0.08 + v29 * 0.4;
        local Vector3_new_ret = Vector3.new(v28.X, v28.Y + KartConfig.TargetWarnMarkHeight + v32 + Y * math_max_ret2 / 2, v28.Z);
        local v33 = (1 - math_min_ret) ^ 2 * KartConfig.TargetWarnSpinTurns * 6.283185307179586;
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera then
            workspace_CurrentCamera = (workspace_CurrentCamera.CFrame.Position - Vector3_new_ret) * Vector3.new(1, 0, 1);
        end;

        local v34;

        if workspace_CurrentCamera and workspace_CurrentCamera.Magnitude > 0.001 then
            v34 = CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + workspace_CurrentCamera);
        else
            v34 = CFrame.new(Vector3_new_ret);
        end;

        u18:PivotTo(v34 * CFrame.Angles(0, v33, 0) * Rotation);
        local v35;

        if u11.buildUp then
            local math_min_ret2 = math.min(v26 / math_max_ret, 1);
            v35 = math_min_ret2 * math_min_ret2 * (3 - math_min_ret2 * 2);
        else
            local math_max_ret3 = math.max(KartConfig.TargetWarnFlashes, 1);
            v35 = v26 >= math_max_ret and 0 or math.sin(3.141592653589793 * math_max_ret3 * v26 / math_max_ret) ^ 2;
        end;

        local v36 = v35 * (1 - v29);

        for _, v in u21 do
            v.FillTransparency = 1 - (1 - u13) * v36;
            v.OutlineTransparency = 1 - (1 - u14) * v36;
        end;

        return true;
    end;

    draw();

    if not (u2 and u2.Parent) then
        u2 = Instance.new("Folder");
        u2.Name = "TargetWarnings";
        u2.Parent = workspace;
    end;

    u18.Parent = u2;
    u25 = RunService.RenderStepped:Connect(function() -- Line: 156
        -- upvalues: draw (copy), u25 (ref), u18 (copy), u21 (copy)
        if not draw() then
            u25:Disconnect();
            u18:Destroy();

            for _, v in u21 do
                v:Destroy();
            end;
        end;
    end);

    return v15;
end;

return v1;