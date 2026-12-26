-- ModuleScript: CameraShake
-- Path: ReplicatedStorage/RaceGame/KartShared/CameraShake

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local HapticService = game:GetService("HapticService");
local u1 = {
    UserScale = 1
};
local u2 = {};
local u3 = 0;

function u1.add(p4) -- Line: 9
    -- upvalues: u2 (copy)
    local table_clone_ret = table.clone(p4);
    table_clone_ret.Frequency = table_clone_ret.Frequency or 0.08;
    table_clone_ret.FadeIn = table_clone_ret.FadeIn or 0.03;
    table_clone_ret.Sustain = table_clone_ret.Sustain or 0;
    table_clone_ret.FadeOut = math.max(table_clone_ret.FadeOut or 0.4, 0.001);
    table_clone_ret.Rotation = table_clone_ret.Rotation or 0.5;
    table_clone_ret.t0 = os.clock();
    table_clone_ret.seed = math.random() * 10000;
    table.insert(u2, table_clone_ret);

    return table_clone_ret;
end;

function u1.stop(p5, p6) -- Line: 22
    local v7 = os.clock() - p5.t0 - p5.FadeIn;
    p5.Sustain = math.max(v7, 0);
    p5.FadeOut = math.max(p6 or p5.FadeOut, 0.001);
end;

local function setRumble(p8) -- Line: 28
    -- upvalues: u3 (ref), HapticService (copy)
    if p8 == u3 or p8 ~= 0 and math.abs(p8 - u3) < 0.02 then
        return;
    end;

    u3 = p8;

    if HapticService:IsVibrationSupported(Enum.UserInputType.Gamepad1) then
        HapticService:SetMotor(Enum.UserInputType.Gamepad1, Enum.VibrationMotor.Large, p8);
    end;
end;

RunService:BindToRenderStep("KartCameraShake", Enum.RenderPriority.Camera.Value + 3, function() -- Line: 38
    -- upvalues: u2 (copy), u3 (ref), HapticService (copy), u1 (copy), setRumble (copy)
    if #u2 == 0 then
        if u3 ~= 0 then
            u3 = 0;

            if HapticService:IsVibrationSupported(Enum.UserInputType.Gamepad1) then
                HapticService:SetMotor(Enum.UserInputType.Gamepad1, Enum.VibrationMotor.Large, 0);
            end;
        end;

        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local os_clock_ret = os.clock();
    local v9 = Vector3.new(0, 0, 0);
    local v10 = 0;
    local v11 = Vector3.new(0, 0, 0);

    for i = #u2, 1, -1 do
        local v12 = u2[i];
        local v13 = os_clock_ret - v12.t0;
        local v14;

        if v12.FadeIn + v12.Sustain + v12.FadeOut <= v13 then
            table.remove(u2, i);
            v14 = i;
        else
            local v15 = v12.FadeIn <= 0 and 1 or math.min(v13 / v12.FadeIn, 1);
            local v16 = 1 - math.clamp((v13 - v12.FadeIn - v12.Sustain) / v12.FadeOut, 0, 1);
            local math_min_ret = math.min(v15, v16);
            local v17 = not v12.Position and 1 or math.exp(-(v12.Falloff or 0.01) * (workspace_CurrentCamera.CFrame.Position - v12.Position).Magnitude);
            local v18 = (os_clock_ret + v12.seed) / v12.Frequency;
            local math_noise_ret = math.noise(v18, 0);
            local math_noise_ret2 = math.noise(0, v18);
            local v19 = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(v18, v18)) * 0.5;
            local v20 = v12.Amplitude * math_min_ret * v17;
            v11 = v11 + v19 * v20;
            v9 = v9 + v19 * v20 * v12.Rotation;
            v10 = v10 + v20;
            v14 = i;
        end;
    end;

    local v21 = v9 * u1.UserScale;
    workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * (CFrame.new(v11 * u1.UserScale) * CFrame.Angles(math.rad(v21.X), math.rad(v21.Y), (math.rad(v21.Z))));
    setRumble((math.clamp(v10 * 0.25, 0, 1)));
end);

return u1;