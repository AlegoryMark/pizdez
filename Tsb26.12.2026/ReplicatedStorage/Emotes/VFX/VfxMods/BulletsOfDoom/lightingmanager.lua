-- ModuleScript: lightingmanager
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/BulletsOfDoom/lightingmanager

-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local workspace_CurrentCamera = workspace.CurrentCamera;
local u2 = {};
local u3 = {
    Brightness = 0,
    Contrast = 0,
    Saturation = 0,
    Intensity = 0,
    Size = 0,
    Threshold = 1,
    BlurSize = 0,
    TintColor = Color3.new(1, 1, 1)
};

local function getPosition(p4) -- Line: 22
    if typeof(p4) == "Instance" then
        if p4:IsA("BasePart") then
            return p4.Position;
        end;

        if p4:IsA("Attachment") then
            return p4.WorldPosition;
        end;
    else
        if typeof(p4) == "CFrame" then
            return p4.Position;
        end;

        if typeof(p4) == "Vector3" then
            return p4;
        end;
    end;

    return Vector3.new(0, 0, 0);
end;

local function lerp(p5, p6, p7) -- Line: 37
    return p5 + (p6 - p5) * p7;
end;

local function resolveSpace(p8, p9, p10) -- Line: 48
    if p8 ~= nil then
        return p8;
    end;

    if p9 == nil then
        return p10;
    end;

    return p9;
end;

local function resolveTime(p11, p12) -- Line: 54
    if p11 == nil then
        return p12;
    end;

    return p11;
end;

local function calculateIntensity(p13, p14, p15, p16, p17) -- Line: 62
    if p13.FadeIn + p13.Sustain + p13.FadeOut <= p14 then
        return 0;
    end;

    local v18;

    if p14 < p13.FadeIn then
        v18 = p14 / p13.FadeIn;
    else
        v18 = p14 < p13.FadeIn + p13.Sustain and 1 or 1 - (p14 - (p13.FadeIn + p13.Sustain)) / p13.FadeOut;
    end;

    local math_clamp_ret = math.clamp(v18, 0, 1);
    local v19 = p15 / math.max(p13.MaxDist, 1);
    local math_clamp_ret2 = math.clamp(1 - v19, 0, 1);
    local v20;

    if p13.UseLook and v19 > p13.ProxRatio then
        local v21 = p16:Dot(p17.Unit);
        local LookSens = p13.LookSens;
        v20 = v21 < 0 and 0 or math.clamp((v21 - (1 - LookSens)) / LookSens, 0, 1);
    else
        v20 = 1;
    end;

    return math_clamp_ret * math_clamp_ret2 * v20;
end;

function v1.Trigger(p22) -- Line: 111
    -- upvalues: u3 (copy), Lighting (copy), u2 (copy)
    local v23 = {};

    if p22.Instances then
        for _, v in ipairs(p22.Instances) do
            local Instance_new_ret = Instance.new(v.Class);
            Instance_new_ret.Name = "VFX_Managed";
            local Properties = v.Properties;

            for i, _ in pairs(Properties) do
                if u3[i] ~= nil then
                    Instance_new_ret[i] = u3[i];
                end;
            end;

            Instance_new_ret.Parent = Lighting;
            table.insert(v23, {
                Instance = Instance_new_ret,
                Goals = Properties
            });
        end;
    end;

    local ShakeSettings = p22.ShakeSettings;
    local v24 = {};

    if ShakeSettings then
        v24.Enabled = true;
        v24.BaseIntensity = ShakeSettings.Intensity or (p22.CamShakeIntensity or 0);
        v24.IgnoreReduced = ShakeSettings.IgnoreReduced or (p22.IgnoreReduced or false);
        local FadeInTime = ShakeSettings.FadeInTime;
        v24.FadeIn = FadeInTime == nil and 0 or FadeInTime;
        local SustainTime = ShakeSettings.SustainTime;
        v24.Sustain = SustainTime == nil and 0 or SustainTime;
        local FadeOutTime = ShakeSettings.FadeOutTime;
        v24.FadeOut = FadeOutTime == nil and 0.5 or FadeOutTime;
        local MaxDistance = ShakeSettings.MaxDistance;
        local MaxDistance2 = p22.MaxDistance;

        if MaxDistance == nil then
            MaxDistance = MaxDistance2 == nil and 100 or MaxDistance2;
        end;

        v24.MaxDist = MaxDistance;
        local RequiresLineOfSight = ShakeSettings.RequiresLineOfSight;
        local RequiresLineOfSight2 = p22.RequiresLineOfSight;

        if RequiresLineOfSight == nil then
            if RequiresLineOfSight2 == nil then
                RequiresLineOfSight2 = false;
            end;
        else
            RequiresLineOfSight2 = RequiresLineOfSight;
        end;

        v24.UseLook = RequiresLineOfSight2;
        local LookSensitivity = ShakeSettings.LookSensitivity;
        local LookSensitivity2 = p22.LookSensitivity;

        if LookSensitivity == nil then
            LookSensitivity = LookSensitivity2 == nil and 0.5 or LookSensitivity2;
        end;

        v24.LookSens = LookSensitivity;
        local ProximityOverrideRatio = ShakeSettings.ProximityOverrideRatio;
        v24.ProxRatio = ProximityOverrideRatio == nil and 0.15 or ProximityOverrideRatio;
    else
        v24.Enabled = (p22.CamShakeIntensity or 0) > 0;
        v24.BaseIntensity = p22.CamShakeIntensity or 0;
        v24.IgnoreReduced = p22.IgnoreReduced or false;
        v24.FadeIn = p22.FadeInTime or 0.5;
        v24.Sustain = p22.SustainTime or 0;
        v24.FadeOut = p22.FadeOutTime or 0.5;
        v24.MaxDist = p22.MaxDistance or 100;
        v24.UseLook = p22.RequiresLineOfSight or false;
        v24.LookSens = p22.LookSensitivity or 0.5;
        v24.ProxRatio = 0.15;
    end;

    local v25 = {
        StartTime = os.clock(),
        Source = p22.Source,
        Lighting = {
            ProxRatio = 0.15,
            Instances = v23,
            FadeIn = p22.FadeInTime or 0.5,
            Sustain = p22.SustainTime or 0,
            FadeOut = p22.FadeOutTime or 0.5,
            MaxDist = p22.MaxDistance or 100,
            UseLook = p22.RequiresLineOfSight or false,
            LookSens = p22.LookSensitivity or 0.5
        },
        Shake = v24
    };
    table.insert(u2, v25);

    return v25;
end;

RunService.Heartbeat:Connect(function() -- Line: 195
    -- upvalues: u2 (copy), workspace_CurrentCamera (copy), calculateIntensity (copy), u3 (copy)
    if #u2 == 0 then
        return;
    end;

    local os_clock_ret = os.clock();
    local CFrame = workspace_CurrentCamera.CFrame;
    local Position = CFrame.Position;
    local LookVector = CFrame.LookVector;

    for i = #u2, 1, -1 do
        local v26 = u2[i];
        local v27 = os_clock_ret - v26.StartTime;
        local Source = v26.Source;
        local v28;

        if typeof(Source) == "Instance" then
            if Source:IsA("BasePart") then
                v28 = Source.Position;
            else
                v28 = not Source:IsA("Attachment") and Vector3.new(0, 0, 0) or Source.WorldPosition;
            end;
        elseif typeof(Source) == "CFrame" then
            v28 = Source.Position;
        else
            v28 = typeof(Source) ~= "Vector3" and Vector3.new(0, 0, 0) or Source;
        end;

        local v29 = v28 - Position;
        local Magnitude = v29.Magnitude;
        local Lighting2 = v26.Lighting;
        local v30 = Lighting2.FadeIn + Lighting2.Sustain + Lighting2.FadeOut;
        local v31;

        if v27 < v30 then
            local v32 = calculateIntensity(Lighting2, v27, Magnitude, LookVector, v29);
            v31 = i;

            for _, v in ipairs(Lighting2.Instances) do
                if v.Instance and v.Instance.Parent then
                    local v33 = v;

                    for i2, v2 in pairs(v.Goals) do
                        local v34 = u3[i2] or 0;

                        if typeof(v2) == "number" then
                            v33.Instance[i2] = v34 + (v2 - v34) * v32;
                        elseif typeof(v2) == "Color3" then
                            v33.Instance[i2] = v34:Lerp(v2, v32);
                        end;
                    end;
                end;
            end;
        elseif #Lighting2.Instances > 0 then
            v31 = i;

            for _, v in ipairs(Lighting2.Instances) do
                if v.Instance then
                    v.Instance:Destroy();
                end;
            end;

            Lighting2.Instances = {};
        else
            v31 = i;
        end;

        local Shake = v26.Shake;
        local v35 = Shake.FadeIn + Shake.Sustain + Shake.FadeOut;

        if Shake.Enabled and (v27 < v35 and shared.addshake) then
            local v36 = calculateIntensity(Shake, v27, Magnitude, LookVector, v29);

            if v36 > 0 then
                shared.addshake(Shake.BaseIntensity * v36, Shake.IgnoreReduced);
            end;
        end;

        if v30 <= v27 and v35 <= v27 then
            table.remove(u2, v31);
        end;
    end;
end);

return v1;