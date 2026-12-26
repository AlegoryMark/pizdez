-- ModuleScript: CameraShake_652e84f2
-- Path: ReplicatedStorage/VFXCore/Modules/CameraShake_652e84f2

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local v1 = {};
local u2 = 0;
shared.__VFXCoreCameraShakeActive = shared.__VFXCoreCameraShakeActive or {};
local shared___VFXCoreCameraShakeActive = shared.__VFXCoreCameraShakeActive;

function v1.StopAll() -- Line: 21
    -- upvalues: shared___VFXCoreCameraShakeActive (copy), RunService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for i, v in pairs(shared___VFXCoreCameraShakeActive) do
        pcall(function() -- Line: 24
            -- upvalues: RunService (ref), i (copy)
            RunService:UnbindFromRenderStep(i);
        end);

        if workspace_CurrentCamera and (v.getOffset and not v.playing) then
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - v.getOffset();
        end;

        shared___VFXCoreCameraShakeActive[i] = nil;
    end;
end;

function v1.Play(p3) -- Line: 32
    -- upvalues: u2 (ref), RunService (copy), shared___VFXCoreCameraShakeActive (copy)
    local v4 = p3 or {};
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local u5 = v4.Duration or 1;
    local u6 = v4.Intensity or 0.5;
    local u7 = v4.Decay ~= false;

    if type(v4.Targets) == "table" and #v4.Targets > 0 then
        local success, result = pcall(function() -- Line: 45
            return game:GetService("Players").LocalPlayer;
        end);

        if not (success and result) then
            return;
        end;

        local Character = result.Character;
        local v8 = false;

        for _, v in ipairs(v4.Targets) do
            if v == result or Character and v == Character then
                v8 = true;
                break;
            end;
        end;

        if not v8 then
            return;
        end;
    end;

    if v4.Origin and v4.MaxDistance then
        local success, success = pcall(function() -- Line: 63
            return game:GetService("Players").LocalPlayer;
        end);

        if success then
            if success then
                success = success.Character;
            end;
        end;

        if success then
            success = success.PrimaryPart or success:FindFirstChild("HumanoidRootPart");
        end;

        local Magnitude = ((success and success.Position or workspace_CurrentCamera.CFrame.Position) - v4.Origin).Magnitude;

        if v4.MaxDistance <= Magnitude then
            return;
        end;

        u6 = u6 * math.clamp(1 - Magnitude / v4.MaxDistance, 0, 1);

        if u6 <= 0.0001 then
            return;
        end;
    end;

    u2 = u2 + 1;
    local u9 = "VFXCoreShake_" .. tostring(u2) .. "_" .. tostring(math.random(1, 1000000000));
    local os_clock_ret = os.clock();
    local v10 = Enum.RenderPriority.Camera.Value + 1;
    local u11 = RunService:IsRunning();
    local u12 = Vector3.new(0, 0, 0);
    local u13 = Vector3.new(0, 0, 0);
    local u14 = 0;
    shared___VFXCoreCameraShakeActive[u9] = {
        playing = u11,

        getOffset = function() -- Line: 90, Name: getOffset
            -- upvalues: u12 (ref)
            return u12;
        end
    };
    RunService:BindToRenderStep(u9, v10, function() -- Line: 91
        -- upvalues: os_clock_ret (copy), u5 (copy), RunService (ref), u9 (copy), shared___VFXCoreCameraShakeActive (ref), u11 (copy), workspace_CurrentCamera (copy), u12 (ref), u6 (ref), u7 (copy), u14 (ref), u13 (ref)
        local v15 = os.clock() - os_clock_ret;

        if u5 <= v15 then
            RunService:UnbindFromRenderStep(u9);
            shared___VFXCoreCameraShakeActive[u9] = nil;

            if not u11 then
                workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - u12;
            end;

            return;
        end;

        local v16 = u6;

        if u7 then
            v16 = v16 * math.max(0, 1 - v15 / u5);
        end;

        if u14 <= v15 then
            local v17 = (math.random() - 0.5) * 2 * v16;
            local v18 = (math.random() - 0.5) * 2 * v16;
            local v19 = (math.random() - 0.5) * 2 * v16;
            u13 = Vector3.new(v17, v18, v19);
            u14 = v15 + 0.022222222222222223;
        end;

        local v20 = u12:Lerp(u13, 0.35);

        if u11 then
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame + v20 - u12;
        else
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - u12 + v20;
        end;

        u12 = v20;
    end);
end;

function v1.CreateSim(p21) -- Line: 132
    -- upvalues: u2 (ref), shared___VFXCoreCameraShakeActive (copy)
    local v22 = p21 or {};
    local u23 = v22.Duration or 1;
    local v24 = v22.Intensity or 0.5;
    local u25 = v22.Decay ~= false;
    local u26 = (v22.Seed or 1) % 997;
    local v27;

    if type(v22.Targets) == "table" and #v22.Targets > 0 then
        v27 = false;
        local success, result = pcall(function() -- Line: 144
            return game:GetService("Players").LocalPlayer;
        end);
        local v28 = success and result and result.Character;

        for _, v in ipairs(v22.Targets) do
            if result and v == result or v28 and v == v28 then
                v27 = true;
                break;
            end;
        end;
    else
        v27 = true;
    end;

    local u29 = not v27 and 0 or v24;

    if v22.Origin and v22.MaxDistance then
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v30 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 0, 0);
        local success, result = pcall(function() -- Line: 158
            return game:GetService("Players").LocalPlayer;
        end);
        local v31 = success and result and result.Character;

        if v31 then
            v31 = v31.PrimaryPart or v31:FindFirstChild("HumanoidRootPart");
        end;

        if v31 then
            v30 = v31.Position;
        end;

        u29 = u29 * math.clamp(1 - (v30 - v22.Origin).Magnitude / v22.MaxDistance, 0, 1);
    end;

    local function offsetAt(p32) -- Line: 166
        -- upvalues: u23 (copy), u25 (copy), u29 (ref), u26 (copy)
        if p32 < 0 or u23 < p32 then
            return Vector3.new(0, 0, 0);
        end;

        local v33 = u29 * (u25 and (math.max(0, 1 - p32 / u23) or 1) or 1);
        local v34 = (math.sin(p32 * 73.1 + u26) + math.sin(p32 * 127.3 + u26 * 2.1) * 0.5) * 0.66 * v33;
        local v35 = (math.sin(p32 * 89.7 + u26 * 3.7) + math.sin(p32 * 151.1 + u26 * 1.3) * 0.5) * 0.66 * v33;
        local v36 = math.sin(p32 * 61.3 + u26 * 4.9) * 0.4 * v33;

        return Vector3.new(v34, v35, v36);
    end;

    local v37 = {
        Frontier = u23,
        Length = u23
    };
    local u38 = Vector3.new(0, 0, 0);
    u2 = u2 + 1;
    local u39 = "VFXCoreShakeSim_" .. tostring(u2) .. "_" .. tostring(math.random(1, 1000000000));
    shared___VFXCoreCameraShakeActive[u39] = {
        playing = true,
        sim = true,

        getOffset = function() -- Line: 187, Name: getOffset
            -- upvalues: u38 (ref)
            return u38;
        end
    };

    function v37.Advance() -- Line: 189
    end;

    function v37.Seek(p40, p41) -- Line: 191
        -- upvalues: offsetAt (copy), u38 (ref)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if not workspace_CurrentCamera then
            return;
        end;

        local v42 = offsetAt(p41);
        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - u38 + v42;
        u38 = v42;
    end;

    function v37.Destroy(p43) -- Line: 199
        -- upvalues: u38 (ref), shared___VFXCoreCameraShakeActive (ref), u39 (copy)
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if workspace_CurrentCamera and u38.Magnitude > 0 then
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame - u38;
        end;

        u38 = Vector3.new(0, 0, 0);
        shared___VFXCoreCameraShakeActive[u39] = nil;
    end;

    return v37;
end;

return v1;