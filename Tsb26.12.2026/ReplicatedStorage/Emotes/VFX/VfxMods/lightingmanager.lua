-- ModuleScript: lightingmanager
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/lightingmanager

-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local workspace_CurrentCamera = workspace.CurrentCamera;
local u2 = {};
local u3 = nil;
local u4 = {
    Brightness = 0,
    Contrast = 0,
    Saturation = 0,
    Intensity = 0,
    Size = 0,
    Threshold = 1,
    BlurSize = 0,
    TintColor = Color3.new(1, 1, 1)
};
local os_clock = os.clock;
local math_clamp = math.clamp;
local math_max = math.max;

local function getPosition(p5) -- Line: 24
    local v6 = typeof(p5);

    if v6 == "Instance" then
        if p5:IsA("BasePart") then
            return p5.Position;
        end;

        if p5:IsA("Attachment") then
            return p5.WorldPosition;
        end;
    else
        if v6 == "CFrame" then
            return p5.Position;
        end;

        if v6 == "Vector3" then
            return p5;
        end;
    end;

    return Vector3.new(0, 0, 0);
end;

local function calculateIntensity(p7, p8, p9, p10, p11) -- Line: 37
    -- upvalues: math_clamp (copy)
    if p7.TotalDur <= p8 then
        return 0;
    end;

    local v12;

    if p8 < p7.FadeIn then
        v12 = p8 / p7.FadeIn;
    else
        v12 = p8 < p7.SustainEnd and 1 or 1 - (p8 - p7.SustainEnd) / p7.FadeOut;
    end;

    local v13 = math_clamp(1 - p9 / p7.MaxDist, 0, 1);
    local v14 = (not p7.UseLook or p9 / p7.MaxDist <= p7.ProxRatio) and 1 or math_clamp((p10:Dot(p11.Unit) - (1 - p7.LookSens)) / p7.LookSens, 0, 1);

    return math_clamp(v12, 0, 1) * v13 * v14;
end;

local function update() -- Line: 62
    -- upvalues: os_clock (copy), workspace_CurrentCamera (copy), u2 (copy), calculateIntensity (copy), u4 (copy), u3 (ref)
    local v15 = os_clock();
    local CFrame = workspace_CurrentCamera.CFrame;
    local Position = CFrame.Position;
    local LookVector = CFrame.LookVector;

    for i = #u2, 1, -1 do
        local v16 = u2[i];
        local v17 = v15 - v16.StartTime;
        local Source = v16.Source;
        local v18 = typeof(Source);
        local v19;

        if v18 == "Instance" then
            if Source:IsA("BasePart") then
                v19 = Source.Position;
            else
                v19 = not Source:IsA("Attachment") and Vector3.new(0, 0, 0) or Source.WorldPosition;
            end;
        elseif v18 == "CFrame" then
            v19 = Source.Position;
        else
            v19 = v18 ~= "Vector3" and Vector3.new(0, 0, 0) or Source;
        end;

        local v20 = v19 - Position;
        local Magnitude = v20.Magnitude;
        local Lighting2 = v16.Lighting;
        local v21;

        if v17 < Lighting2.TotalDur then
            local v22 = calculateIntensity(Lighting2, v17, Magnitude, LookVector, v20);
            v21 = i;

            for _, v in ipairs(Lighting2.Instances) do
                local Instance2 = v.Instance;

                if Instance2 and Instance2.Parent then
                    for i2, v2 in pairs(v.Goals) do
                        local v23 = u4[i2] or 0;

                        if typeof(v2) == "number" then
                            Instance2[i2] = v23 + (v2 - v23) * v22;
                        else
                            Instance2[i2] = v23:Lerp(v2, v22);
                        end;
                    end;
                end;
            end;
        elseif #Lighting2.Instances > 0 then
            v21 = i;

            for _, v in ipairs(Lighting2.Instances) do
                if v.Instance then
                    v.Instance:Destroy();
                end;
            end;

            table.clear(Lighting2.Instances);
        else
            v21 = i;
        end;

        local Shake = v16.Shake;

        if Shake.Enabled and (v17 < Shake.TotalDur and shared.addshake) then
            local v24 = calculateIntensity(Shake, v17, Magnitude, LookVector, v20);

            if v24 > 0 then
                shared.addshake(Shake.BaseIntensity * v24, Shake.IgnoreReduced);
            end;
        end;

        if Lighting2.TotalDur <= v17 and (not Shake.Enabled or Shake.TotalDur <= v17) then
            table.remove(u2, v21);
        end;
    end;

    if #u2 == 0 then
        u3:Disconnect();
        u3 = nil;
    end;
end;

function v1.Trigger(p25) -- Line: 117
    -- upvalues: u4 (copy), Lighting (copy), math_max (copy), u2 (copy), os_clock (copy), u3 (ref), RunService (copy), update (copy)
    local v26 = {};

    if p25.Instances then
        for _, v in ipairs(p25.Instances) do
            local Instance_new_ret = Instance.new(v.Class);
            Instance_new_ret.Name = "VFX_Managed";

            for i in pairs(v.Properties) do
                if u4[i] ~= nil then
                    Instance_new_ret[i] = u4[i];
                end;
            end;

            Instance_new_ret.Parent = Lighting;
            table.insert(v26, {
                Instance = Instance_new_ret,
                Goals = v.Properties
            });
        end;
    end;

    local ShakeSettings = p25.ShakeSettings;
    local v27 = {};

    if ShakeSettings then
        v27.Enabled = true;
        v27.BaseIntensity = ShakeSettings.Intensity or (p25.CamShakeIntensity or 0);
        v27.IgnoreReduced = ShakeSettings.IgnoreReduced or (p25.IgnoreReduced or false);
        v27.FadeIn = ShakeSettings.FadeInTime or 0;
        v27.Sustain = ShakeSettings.SustainTime or 0;
        v27.FadeOut = ShakeSettings.FadeOutTime or 0.5;
        v27.MaxDist = math_max(ShakeSettings.MaxDistance or (p25.MaxDistance or 100), 1);
        local v28;

        if ShakeSettings.RequiresLineOfSight == nil then
            v28 = p25.RequiresLineOfSight or false;
        else
            v28 = ShakeSettings.RequiresLineOfSight;
        end;

        v27.UseLook = v28;
        v27.LookSens = ShakeSettings.LookSensitivity or (p25.LookSensitivity or 0.5);
        v27.ProxRatio = ShakeSettings.ProximityOverrideRatio or 0.15;
    else
        v27.Enabled = (p25.CamShakeIntensity or 0) > 0;
        v27.BaseIntensity = p25.CamShakeIntensity or 0;
        v27.IgnoreReduced = p25.IgnoreReduced or false;
        v27.FadeIn = p25.FadeInTime or 0.5;
        v27.Sustain = p25.SustainTime or 0;
        v27.FadeOut = p25.FadeOutTime or 0.5;
        v27.MaxDist = math_max(p25.MaxDistance or 100, 1);
        v27.UseLook = p25.RequiresLineOfSight or false;
        v27.LookSens = p25.LookSensitivity or 0.5;
        v27.ProxRatio = 0.15;
    end;

    v27.SustainEnd = v27.FadeIn + v27.Sustain;
    v27.TotalDur = v27.SustainEnd + v27.FadeOut;
    local v29 = {
        ProxRatio = 0.15,
        Instances = v26,
        FadeIn = p25.FadeInTime or 0.5,
        Sustain = p25.SustainTime or 0,
        FadeOut = p25.FadeOutTime or 0.5,
        MaxDist = math_max(p25.MaxDistance or 100, 1),
        UseLook = p25.RequiresLineOfSight or false,
        LookSens = p25.LookSensitivity or 0.5
    };
    v29.SustainEnd = v29.FadeIn + v29.Sustain;
    v29.TotalDur = v29.SustainEnd + v29.FadeOut;
    local v30 = {
        StartTime = os_clock(),
        Source = p25.Source,
        Lighting = v29,
        Shake = v27
    };
    table.insert(u2, v30);

    if not u3 then
        u3 = RunService.Heartbeat:Connect(update);
    end;
end;

return v1;