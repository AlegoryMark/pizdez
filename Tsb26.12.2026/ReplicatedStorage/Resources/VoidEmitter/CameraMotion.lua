-- ModuleScript: CameraMotion
-- Path: ReplicatedStorage/Resources/VoidEmitter/CameraMotion

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    sources = {}
};
local u2 = "VoidEmitterCameraMotion" .. string.format("%x", math.random(0, 2147483647));
local u3 = false;
local u4 = nil;

function u1.Base(p5, p6) -- Line: 8
    local CFrame2 = p6.CFrame;

    if p5.camera ~= p6 or not p5.applied then
        return CFrame2;
    end;

    if CFrame2 == p5.applied then
        return p5.base;
    end;

    return (p5.base * p5.applied:ToObjectSpace(CFrame2)):Orthonormalize();
end;

function u1.Offset(p7, p8) -- Line: 19
    local CFrame_identity = CFrame.identity;
    local v9 = Vector3.new(0, 0, 0);
    local v10 = Vector3.new(0, 0, 0);
    local v11 = Vector3.new(0, 0, 0);
    local v12 = false;

    for _, v in p7.sources do
        local v13, v14 = v.sample(p8);
        local v15 = v13 or Vector3.new(0, 0, 0);
        local v16 = v14 or Vector3.new(0, 0, 0);

        if v15.Magnitude + v16.Magnitude > 0 then
            v12 = true;

            if v.raw then
                v9 = v9 + v15;
                CFrame_identity = CFrame_identity * CFrame.Angles(v16.X, v16.Y, v16.Z);
            else
                v10 = v10 + v15;
                v11 = v11 + v16;
            end;
        end;
    end;

    if not v12 then
        return nil;
    end;

    if v10.Magnitude > 15 then
        v10 = v10.Unit * 15;
    end;

    return CFrame.new(v10 + v9) * CFrame.Angles(math.clamp(v11.X, -0.5, 0.5), math.clamp(v11.Y, -0.5, 0.5), (math.clamp(v11.Z, -0.5, 0.5))) * CFrame_identity;
end;

function u1.Update(p17) -- Line: 43
    -- upvalues: u3 (ref)
    if u3 then
        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if p17.camera and p17.camera ~= workspace_CurrentCamera then
        if p17.camera.Parent then
            p17.camera.CFrame = p17:Base(p17.camera);
        end;

        p17.camera = nil;
        p17.base = nil;
        p17.applied = nil;
    end;

    if not workspace_CurrentCamera then
        return;
    end;

    local v18 = p17:Base(workspace_CurrentCamera);
    local v19 = p17:Offset(v18);

    if not v19 then
        if p17.camera == workspace_CurrentCamera and p17.applied then
            workspace_CurrentCamera.CFrame = v18;
        end;

        p17.camera = nil;
        p17.base = nil;
        p17.applied = nil;

        return;
    end;

    workspace_CurrentCamera.CFrame = v18 * v19;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    p17.camera = workspace_CurrentCamera;
    p17.base = v18;
    p17.applied = CFrame2;
end;

function u1.TakeOff(p20) -- Line: 72
    local camera = p20.camera;

    if camera and (camera.Parent and p20.applied) then
        camera.CFrame = p20:Base(camera);
    end;

    p20.camera = nil;
    p20.base = nil;
    p20.applied = nil;
end;

function u1.PutOn(p21) -- Line: 79
    p21:TakeOff();
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local CFrame2 = workspace_CurrentCamera.CFrame;
    local v22 = p21:Offset(CFrame2);

    if v22 then
        workspace_CurrentCamera.CFrame = CFrame2 * v22;
        local CFrame3 = workspace_CurrentCamera.CFrame;
        p21.camera = workspace_CurrentCamera;
        p21.base = CFrame2;
        p21.applied = CFrame3;
    end;
end;

function u1.Add(p23, p24, p25) -- Line: 92
    -- upvalues: u1 (copy), u4 (ref), RunService (copy), u2 (copy), u3 (ref)
    u1.sources[p23] = {
        sample = p24,
        raw = p25 == true
    };

    if u4 then
        return;
    end;

    if not (RunService:IsRunning() and (RunService:IsClient() and pcall(function() -- Line: 100
        -- upvalues: RunService (ref), u2 (ref), u1 (ref)
        RunService:BindToRenderStep(u2, Enum.RenderPriority.Last.Value + 1, function() -- Line: 101
            -- upvalues: u1 (ref)
            u1:PutOn();
        end);
    end))) then
        local u26 = RunService.Heartbeat:Connect(function() -- Line: 117
            -- upvalues: u1 (ref)
            u1:Update();
        end);

        u4 = function() -- Line: 120
            -- upvalues: u26 (copy)
            u26:Disconnect();
        end;

        return;
    end;

    local u27 = RunService.Heartbeat:Connect(function() -- Line: 106
        -- upvalues: u1 (ref)
        u1:TakeOff();
    end);
    u3 = true;

    u4 = function() -- Line: 110
        -- upvalues: RunService (ref), u2 (ref), u27 (copy), u3 (ref), u1 (ref)
        RunService:UnbindFromRenderStep(u2);
        u27:Disconnect();
        u3 = false;
        u1:TakeOff();
    end;
end;

function u1.Remove(p28) -- Line: 125
    -- upvalues: u1 (copy), u4 (ref)
    u1.sources[p28] = nil;
    u1:Update();

    if not next(u1.sources) and u4 then
        local v29 = u4;
        u4 = nil;
        v29();
    end;
end;

return u1;