-- ModuleScript: Lighting
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Lighting/Lighting

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Lighting = game:GetService("Lighting");
local v1 = {};
local u2 = nil;
local u3 = nil;
local u4 = nil;
local u5 = 0;

local function SanitizeNumber(p6: any, p7: number) -- Line: 62
    if type(p6) ~= "number" then
        return p7;
    end;

    if p6 ~= p6 then
        return p7;
    end;

    if p6 == (1 / 0) or p6 == (-1 / 0) then
        return p7;
    end;

    return p6;
end;

local function ClampNonNegative(p8: any, p9: number) -- Line: 78
    if type(p8) == "number" and p8 == p8 then
        if p8 ~= (1 / 0) and p8 ~= (-1 / 0) then
            p9 = p8;
        end;
    end;

    return math.max(p9, 0);
end;

local function CaptureState() -- Line: 82
    -- upvalues: Lighting (copy)
    return {
        Brightness = Lighting.Brightness,
        ExposureCompensation = Lighting.ExposureCompensation,
        ClockTime = Lighting.ClockTime,
        ShadowSoftness = Lighting.ShadowSoftness,
        EnvironmentDiffuseScale = Lighting.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
        Ambient = Lighting.Ambient,
        OutdoorAmbient = Lighting.OutdoorAmbient,
        ColorShiftTop = Lighting.ColorShift_Top,
        ColorShiftBottom = Lighting.ColorShift_Bottom,
        FogColor = Lighting.FogColor,
        FogStart = Lighting.FogStart,
        FogEnd = Lighting.FogEnd,
        GlobalShadows = Lighting.GlobalShadows
    };
end;

local function ApplyState(p10: table) -- Line: 104
    -- upvalues: Lighting (copy)
    Lighting.Brightness = p10.Brightness;
    Lighting.ExposureCompensation = p10.ExposureCompensation;
    Lighting.ClockTime = p10.ClockTime;
    Lighting.ShadowSoftness = p10.ShadowSoftness;
    Lighting.EnvironmentDiffuseScale = p10.EnvironmentDiffuseScale;
    Lighting.EnvironmentSpecularScale = p10.EnvironmentSpecularScale;
    Lighting.Ambient = p10.Ambient;
    Lighting.OutdoorAmbient = p10.OutdoorAmbient;
    Lighting.ColorShift_Top = p10.ColorShiftTop;
    Lighting.ColorShift_Bottom = p10.ColorShiftBottom;
    Lighting.FogColor = p10.FogColor;
    Lighting.FogStart = p10.FogStart;
    Lighting.FogEnd = p10.FogEnd;
    Lighting.GlobalShadows = p10.GlobalShadows;
end;

local function CancelActive() -- Line: 124
    -- upvalues: u3 (ref), u4 (ref)
    if u3 then
        u3:Cancel();
        u3 = nil;
    end;

    if u4 then
        u4:Cancel();
        u4 = nil;
    end;
end;

local function BeginEffect() -- Line: 136
    -- upvalues: u5 (ref), u3 (ref), u4 (ref), u2 (ref), CaptureState (copy), ApplyState (copy)
    u5 = u5 + 1;

    if u3 then
        u3:Cancel();
        u3 = nil;
    end;

    if u4 then
        u4:Cancel();
        u4 = nil;
    end;

    if u2 == nil then
        u2 = CaptureState();
    else
        ApplyState(u2);
    end;

    return u2, u5;
end;

local function BuildGoals(p11: table, p12: table) -- Line: 150
    local v13 = {};

    if p11.Brightness ~= nil then
        local Brightness = p11.Brightness;
        local Brightness2 = p12.Brightness;

        if type(Brightness) == "number" and Brightness == Brightness then
            if Brightness ~= (1 / 0) and Brightness ~= (-1 / 0) then
                Brightness2 = Brightness;
            end;
        end;

        v13.Brightness = math.max(Brightness2, 0);
    end;

    if p11.ExposureCompensation ~= nil then
        local ExposureCompensation = p11.ExposureCompensation;
        local ExposureCompensation2 = p12.ExposureCompensation;

        if type(ExposureCompensation) == "number" and ExposureCompensation == ExposureCompensation then
            if ExposureCompensation ~= (1 / 0) and ExposureCompensation ~= (-1 / 0) then
                ExposureCompensation2 = ExposureCompensation;
            end;
        end;

        v13.ExposureCompensation = ExposureCompensation2;
    end;

    if p11.ClockTime ~= nil then
        local ClockTime = p11.ClockTime;
        local ClockTime2 = p12.ClockTime;

        if type(ClockTime) == "number" and ClockTime == ClockTime then
            if ClockTime ~= (1 / 0) and ClockTime ~= (-1 / 0) then
                ClockTime2 = ClockTime;
            end;
        end;

        v13.ClockTime = math.clamp(ClockTime2, 0, 24);
    end;

    if p11.ShadowSoftness ~= nil then
        local ShadowSoftness = p11.ShadowSoftness;
        local ShadowSoftness2 = p12.ShadowSoftness;

        if type(ShadowSoftness) == "number" and ShadowSoftness == ShadowSoftness then
            if ShadowSoftness ~= (1 / 0) and ShadowSoftness ~= (-1 / 0) then
                ShadowSoftness2 = ShadowSoftness;
            end;
        end;

        v13.ShadowSoftness = math.clamp(ShadowSoftness2, 0, 1);
    end;

    if p11.EnvironmentDiffuseScale ~= nil then
        local EnvironmentDiffuseScale = p11.EnvironmentDiffuseScale;
        local EnvironmentDiffuseScale2 = p12.EnvironmentDiffuseScale;

        if type(EnvironmentDiffuseScale) == "number" and EnvironmentDiffuseScale == EnvironmentDiffuseScale then
            if EnvironmentDiffuseScale ~= (1 / 0) and EnvironmentDiffuseScale ~= (-1 / 0) then
                EnvironmentDiffuseScale2 = EnvironmentDiffuseScale;
            end;
        end;

        v13.EnvironmentDiffuseScale = math.clamp(EnvironmentDiffuseScale2, 0, 1);
    end;

    if p11.EnvironmentSpecularScale ~= nil then
        local EnvironmentSpecularScale = p11.EnvironmentSpecularScale;
        local EnvironmentSpecularScale2 = p12.EnvironmentSpecularScale;

        if type(EnvironmentSpecularScale) == "number" and EnvironmentSpecularScale == EnvironmentSpecularScale then
            if EnvironmentSpecularScale ~= (1 / 0) and EnvironmentSpecularScale ~= (-1 / 0) then
                EnvironmentSpecularScale2 = EnvironmentSpecularScale;
            end;
        end;

        v13.EnvironmentSpecularScale = math.clamp(EnvironmentSpecularScale2, 0, 1);
    end;

    if typeof(p11.Ambient) == "Color3" then
        v13.Ambient = p11.Ambient;
    end;

    if typeof(p11.OutdoorAmbient) == "Color3" then
        v13.OutdoorAmbient = p11.OutdoorAmbient;
    end;

    if typeof(p11.ColorShiftTop) == "Color3" then
        v13.ColorShift_Top = p11.ColorShiftTop;
    end;

    if typeof(p11.ColorShiftBottom) == "Color3" then
        v13.ColorShift_Bottom = p11.ColorShiftBottom;
    end;

    if typeof(p11.FogColor) == "Color3" then
        v13.FogColor = p11.FogColor;
    end;

    if p11.FogStart ~= nil then
        local FogStart = p11.FogStart;
        local FogStart2 = p12.FogStart;

        if type(FogStart) == "number" and FogStart == FogStart then
            if FogStart ~= (1 / 0) and FogStart ~= (-1 / 0) then
                FogStart2 = FogStart;
            end;
        end;

        v13.FogStart = math.max(FogStart2, 0);
    end;

    if p11.FogEnd ~= nil then
        local FogEnd = p11.FogEnd;
        local FogEnd2 = p12.FogEnd;

        if type(FogEnd) == "number" and FogEnd == FogEnd then
            if FogEnd ~= (1 / 0) and FogEnd ~= (-1 / 0) then
                FogEnd2 = FogEnd;
            end;
        end;

        v13.FogEnd = math.max(FogEnd2, 0);
    end;

    return v13;
end;

local function BuildResetGoals(p14: table) -- Line: 242
    return {
        Brightness = p14.Brightness,
        ExposureCompensation = p14.ExposureCompensation,
        ClockTime = p14.ClockTime,
        ShadowSoftness = p14.ShadowSoftness,
        EnvironmentDiffuseScale = p14.EnvironmentDiffuseScale,
        EnvironmentSpecularScale = p14.EnvironmentSpecularScale,
        Ambient = p14.Ambient,
        OutdoorAmbient = p14.OutdoorAmbient,
        ColorShift_Top = p14.ColorShiftTop,
        ColorShift_Bottom = p14.ColorShiftBottom,
        FogColor = p14.FogColor,
        FogStart = p14.FogStart,
        FogEnd = p14.FogEnd
    };
end;

function v1.Reset() -- Line: 264
    -- upvalues: u5 (ref), u3 (ref), u4 (ref), u2 (ref), ApplyState (copy)
    u5 = u5 + 1;

    if u3 then
        u3:Cancel();
        u3 = nil;
    end;

    if u4 then
        u4:Cancel();
        u4 = nil;
    end;

    if u2 then
        ApplyState(u2);
        u2 = nil;
    end;
end;

function v1.Set(p15: table) -- Line: 275
    -- upvalues: u5 (ref), u3 (ref), u4 (ref), u2 (ref), CaptureState (copy), ApplyState (copy), BuildGoals (copy), Lighting (copy)
    u5 = u5 + 1;

    if u3 then
        u3:Cancel();
        u3 = nil;
    end;

    if u4 then
        u4:Cancel();
        u4 = nil;
    end;

    if u2 == nil then
        u2 = CaptureState();
    else
        ApplyState(u2);
    end;

    local u16 = u2;
    local u17 = u5;

    for i, v in BuildGoals(p15, u16) do
        Lighting[i] = v;
    end;

    if type(p15.GlobalShadows) == "boolean" then
        Lighting.GlobalShadows = p15.GlobalShadows;
    end;

    local v18 = p15.HoldDuration or p15.Duration;
    local v19 = type(v18) ~= "number" and 0.2 or (v18 ~= v18 and 0.2 or ((v18 == (1 / 0) or v18 == (-1 / 0)) and 0.2 or v18));
    local math_max_ret = math.max(v19, 0);
    task.delay(math_max_ret, function() -- Line: 293
        -- upvalues: u17 (copy), u5 (ref), u2 (ref), u16 (copy), ApplyState (ref)
        if u17 ~= u5 then
            return;
        end;

        if u2 ~= u16 then
            return;
        end;

        ApplyState(u16);
        u2 = nil;
    end);
end;

function v1.Tween(p20: table) -- Line: 307
    -- upvalues: u5 (ref), u3 (ref), u4 (ref), u2 (ref), CaptureState (copy), ApplyState (copy), Lighting (copy), TweenService (copy), BuildGoals (copy), BuildResetGoals (copy)
    u5 = u5 + 1;

    if u3 then
        u3:Cancel();
        u3 = nil;
    end;

    if u4 then
        u4:Cancel();
        u4 = nil;
    end;

    if u2 == nil then
        u2 = CaptureState();
    else
        ApplyState(u2);
    end;

    local u21 = u2;
    local u22 = u5;
    local Duration = p20.Duration;
    local v23 = type(Duration) ~= "number" and 0.2 or (Duration ~= Duration and 0.2 or ((Duration == (1 / 0) or Duration == (-1 / 0)) and 0.2 or Duration));
    local math_max_ret = math.max(v23, 0);
    local HoldDuration = p20.HoldDuration;
    local v24 = type(HoldDuration) ~= "number" and 0 or (HoldDuration ~= HoldDuration and 0 or ((HoldDuration == (1 / 0) or HoldDuration == (-1 / 0)) and 0 or HoldDuration));
    local math_max_ret2 = math.max(v24, 0);
    local OutDuration = p20.OutDuration;
    local v25 = type(OutDuration) ~= "number" and 0.3 or (OutDuration ~= OutDuration and 0.3 or ((OutDuration == (1 / 0) or OutDuration == (-1 / 0)) and 0.3 or OutDuration));
    local math_max_ret3 = math.max(v25, 0);
    local u26 = p20.EasingStyle or Enum.EasingStyle.Sine;
    local v27 = p20.EasingDirection or Enum.EasingDirection.Out;

    if type(p20.GlobalShadows) == "boolean" then
        Lighting.GlobalShadows = p20.GlobalShadows;
    end;

    local v28 = TweenService:Create(Lighting, TweenInfo.new(math_max_ret, u26, v27), (BuildGoals(p20, u21)));
    u3 = v28;
    v28:Play();
    task.delay(math_max_ret + math_max_ret2, function() -- Line: 334
        -- upvalues: u22 (copy), u5 (ref), u2 (ref), u21 (copy), u3 (ref), Lighting (ref), math_max_ret3 (copy), ApplyState (ref), TweenService (ref), u26 (copy), BuildResetGoals (ref), u4 (ref)
        if u22 ~= u5 then
            return;
        end;

        if u2 ~= u21 then
            return;
        end;

        u3 = nil;
        Lighting.GlobalShadows = u21.GlobalShadows;

        if math_max_ret3 <= 0 then
            ApplyState(u21);
            u2 = nil;

            return;
        end;

        local v29 = TweenService:Create(Lighting, TweenInfo.new(math_max_ret3, u26, Enum.EasingDirection.Out), (BuildResetGoals(u21)));
        u4 = v29;
        v29:Play();
        task.delay(math_max_ret3, function() -- Line: 366
            -- upvalues: u22 (ref), u5 (ref), u2 (ref), u21 (ref), u4 (ref), ApplyState (ref)
            if u22 ~= u5 then
                return;
            end;

            if u2 ~= u21 then
                return;
            end;

            u4 = nil;
            ApplyState(u21);
            u2 = nil;
        end);
    end);

    return v28;
end;

return table.freeze(v1);