-- ModuleScript: L
-- Path: ReplicatedStorage/Resources/CosmicUtils/L

-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local Lighting = game:GetService("Lighting");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local u2 = {};
local u3 = nil;
local u4 = 0;

local function disposeLease(p5) -- Line: 14
    p5.released = true;

    if p5.destroying then
        p5.destroying:Disconnect();
        p5.destroying = nil;
    end;

    if p5.timeout then
        task.cancel(p5.timeout);
        p5.timeout = nil;
    end;
end;

local function destroyRenderer(p6) -- Line: 26
    -- upvalues: u3 (ref), RunService (copy), Lighting (copy)
    if p6.destroyed then
        return;
    end;

    p6.destroyed = true;

    if u3 == p6 then
        u3 = nil;
    end;

    for _, v in p6.owners do
        v.released = true;

        if v.destroying then
            v.destroying:Disconnect();
            v.destroying = nil;
        end;

        if v.timeout then
            task.cancel(v.timeout);
            v.timeout = nil;
        end;
    end;

    table.clear(p6.owners);

    for _, v in p6.connections do
        v:Disconnect();
    end;

    table.clear(p6.connections);

    if p6.positionBound then
        RunService:UnbindFromRenderStep(p6.positionBinding);
    end;

    if p6.exposureBound then
        RunService:UnbindFromRenderStep(p6.exposureBinding);
    end;

    if p6.lastExposure ~= nil and Lighting.ExposureCompensation == p6.lastExposure then
        local v7 = Lighting;
        v7.ExposureCompensation = v7.ExposureCompensation - p6.exposureOffset;
    end;

    for i, v in p6.parts do
        p6.parts[i] = nil;
        v:Destroy();
    end;

    if p6.sunFlare then
        p6.sunFlare:Destroy();
        p6.sunFlare = nil;
    end;

    if p6.sunPart then
        p6.sunPart:Destroy();
        p6.sunPart = nil;
    end;
end;

local function releaseLease(p8) -- Line: 67
    -- upvalues: destroyRenderer (copy)
    if p8.released then
        return;
    end;

    local state = p8.state;

    if state.owners[p8.owner] == p8 then
        state.owners[p8.owner] = nil;
    end;

    p8.released = true;

    if p8.destroying then
        p8.destroying:Disconnect();
        p8.destroying = nil;
    end;

    if p8.timeout then
        task.cancel(p8.timeout);
        p8.timeout = nil;
    end;

    if not next(state.owners) then
        destroyRenderer(state);
    end;
end;

local function createRenderer(u9, u10) -- Line: 79
    -- upvalues: u4 (ref), u3 (ref), destroyRenderer (copy), Lighting (copy), RunService (copy), TweenService (copy), CollectionService (copy)
    u4 = u4 + 1;
    local u11 = {
        destroyed = false,
        exposureOffset = 0,
        owners = {},
        connections = {},
        parts = {},
        positionBinding = "CosmicLensFlarePart_" .. u4,
        exposureBinding = "CosmicLensFlareExposure_" .. u4
    };
    u3 = u11;
    local v25, v26 = xpcall(function() -- Line: 92
        -- upvalues: u11 (copy), u9 (copy), destroyRenderer (ref), Lighting (ref), u10 (copy), RunService (ref), TweenService (ref), CollectionService (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local Part = Instance.new("Part");
        u11.sunPart = Part;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 0.5;
        Part.Size = Vector3.new(1, 1, 1);
        Part.Name = "SunFlareTestPart";
        Part.Parent = workspace.Thrown;
        Part:SetAttribute("LensFlareStrength", 1);
        u11.sunFlare = u9.new(workspace_CurrentCamera, "Default", Part);
        table.insert(u11.connections, Part.Destroying:Connect(function() -- Line: 107
            -- upvalues: destroyRenderer (ref), u11 (ref)
            destroyRenderer(u11);
        end));

        local function updateColor() -- Line: 111
            -- upvalues: u11 (ref), Part (copy), Lighting (ref)
            if u11.destroyed then
                return;
            end;

            Part.Color = Lighting.ColorShift_Top;
        end;

        local function updateStrength() -- Line: 115
            -- upvalues: u11 (ref), Lighting (ref), u10 (ref), Part (copy)
            if u11.destroyed then
                return;
            end;

            local v12 = Lighting:GetSunDirection().Y * 90 / u10.SUN_ANGLE_THRESHOLD;
            local v13 = math.clamp(v12, 0, 1) * math.clamp(Lighting.Brightness / u10.SUN_BRIGHTNESS_THRESHOLD, 0, 1);
            u11.sunFlare.Enabled = v13 > 0;
            Part:SetAttribute("LensFlareStrength", v13);
        end;

        if not u11.destroyed then
            Part.Color = Lighting.ColorShift_Top;
        end;

        if not u11.destroyed then
            local v14 = Lighting:GetSunDirection().Y * 90 / u10.SUN_ANGLE_THRESHOLD;
            local v15 = math.clamp(v14, 0, 1) * math.clamp(Lighting.Brightness / u10.SUN_BRIGHTNESS_THRESHOLD, 0, 1);
            u11.sunFlare.Enabled = v15 > 0;
            Part:SetAttribute("LensFlareStrength", v15);
        end;

        local connections = u11.connections;
        local PropertyChangedSignal = Lighting:GetPropertyChangedSignal("ColorShift_Top");
        table.insert(connections, PropertyChangedSignal:Connect(updateColor));
        local connections2 = u11.connections;
        local PropertyChangedSignal2 = Lighting:GetPropertyChangedSignal("Brightness");
        table.insert(connections2, PropertyChangedSignal2:Connect(updateStrength));
        local connections3 = u11.connections;
        local PropertyChangedSignal3 = Lighting:GetPropertyChangedSignal("ClockTime");
        table.insert(connections3, PropertyChangedSignal3:Connect(updateStrength));
        RunService:BindToRenderStep(u11.positionBinding, Enum.RenderPriority.Camera.Value + 9, function() -- Line: 130
            -- upvalues: u11 (ref), Part (copy), workspace_CurrentCamera (copy), Lighting (ref)
            if u11.destroyed then
                return;
            end;

            Part.Position = workspace_CurrentCamera.CFrame.Position + Lighting:GetSunDirection() * 5000;
        end);
        u11.positionBound = true;
        local u16 = 0;
        local u17 = 0;
        RunService:BindToRenderStep(u11.exposureBinding, Enum.RenderPriority.Camera.Value + 11, function(p18: number) -- Line: 137
            -- upvalues: u11 (ref), Lighting (ref), u16 (ref), u17 (ref), TweenService (ref), u10 (ref)
            if u11.destroyed then
                return;
            end;

            local v19 = Lighting.ExposureCompensation - u11.exposureOffset;
            local v20, v21 = TweenService:SmoothDamp(u16, u11.sunFlare.Alpha ^ 2, u17, u10.SUN_EXPOSURE_TIME, nil, p18);
            u16 = v20;
            u17 = v21;
            u11.exposureOffset = u16 * u10.SUN_EXPOSURE_ADJUSTMENT;
            u11.lastExposure = v19 + u11.exposureOffset;
            Lighting.ExposureCompensation = u11.lastExposure;
        end);
        u11.exposureBound = true;

        local function addFlare(p22) -- Line: 149
            -- upvalues: u11 (ref), u9 (ref), workspace_CurrentCamera (copy)
            if u11.destroyed or u11.parts[p22] then
                return;
            end;

            if p22:IsA("BasePart") or p22:IsA("Attachment") then
                u11.parts[p22] = u9.new(workspace_CurrentCamera, p22:GetAttribute("LensFlareStyle"), p22);
            end;
        end;

        local function removeFlare(p23) -- Line: 155
            -- upvalues: u11 (ref)
            local v24 = u11.parts[p23];

            if v24 then
                u11.parts[p23] = nil;
                v24:Destroy();
            end;
        end;

        local connections4 = u11.connections;
        local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal("LensFlare");
        table.insert(connections4, InstanceAddedSignal:Connect(addFlare));
        local connections5 = u11.connections;
        local InstanceRemovedSignal = CollectionService:GetInstanceRemovedSignal("LensFlare");
        table.insert(connections5, InstanceRemovedSignal:Connect(removeFlare));

        for _, v in CollectionService:GetTagged("LensFlare") do
            addFlare(v);
        end;
    end, debug.traceback);

    if not v25 then
        destroyRenderer(u11);
        error(v26, 0);
    end;

    return u11;
end;

function v1.A(p27, p28) -- Line: 179
    -- upvalues: u2 (copy), u3 (ref), destroyRenderer (copy), ReplicatedStorage (copy), createRenderer (copy)
    local v29 = p28 or u2;

    if not p27 then
        local v30 = u3 and u3.owners[v29];

        if v30 then
            if v30.released then
                return;
            end;

            local state = v30.state;

            if state.owners[v30.owner] == v30 then
                state.owners[v30.owner] = nil;
            end;

            v30.released = true;

            if v30.destroying then
                v30.destroying:Disconnect();
                v30.destroying = nil;
            end;

            if v30.timeout then
                task.cancel(v30.timeout);
                v30.timeout = nil;
            end;

            if not next(state.owners) then
                destroyRenderer(state);
            end;
        end;

        return;
    end;

    if typeof(v29) == "Instance" and not v29.Parent then
        return;
    end;

    local LensFlare = require(ReplicatedStorage.Resources.CosmicUtils.LensFlare);
    local Configuration = require(ReplicatedStorage.Resources.CosmicUtils.Configuration);

    if typeof(v29) == "Instance" and not v29.Parent then
        return;
    end;

    local v31 = u3 or createRenderer(LensFlare, Configuration);

    if v31.owners[v29] then
        return;
    end;

    local u32 = {
        released = false,
        owner = v29,
        state = v31
    };
    v31.owners[v29] = u32;

    if typeof(v29) == "Instance" then
        u32.destroying = v29.Destroying:Connect(function() -- Line: 198
            -- upvalues: u32 (copy), destroyRenderer (ref)
            local v33 = u32;

            if v33.released then
                return;
            end;

            local state = v33.state;

            if state.owners[v33.owner] == v33 then
                state.owners[v33.owner] = nil;
            end;

            v33.released = true;

            if v33.destroying then
                v33.destroying:Disconnect();
                v33.destroying = nil;
            end;

            if v33.timeout then
                task.cancel(v33.timeout);
                v33.timeout = nil;
            end;

            if not next(state.owners) then
                destroyRenderer(state);
            end;
        end);
    end;

    u32.timeout = task.delay(13, function() -- Line: 204
        -- upvalues: u32 (copy), destroyRenderer (ref)
        u32.timeout = nil;
        local v34 = u32;

        if v34.released then
            return;
        end;

        local state = v34.state;

        if state.owners[v34.owner] == v34 then
            state.owners[v34.owner] = nil;
        end;

        v34.released = true;

        if v34.destroying then
            v34.destroying:Disconnect();
            v34.destroying = nil;
        end;

        if v34.timeout then
            task.cancel(v34.timeout);
            v34.timeout = nil;
        end;

        if not next(state.owners) then
            destroyRenderer(state);
        end;
    end);
end;

return v1;