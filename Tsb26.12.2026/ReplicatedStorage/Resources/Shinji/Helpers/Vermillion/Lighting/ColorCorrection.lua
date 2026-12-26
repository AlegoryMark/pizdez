-- ModuleScript: ColorCorrection
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Lighting/ColorCorrection

-- Decompiled with Potassium's decompiler.

local v1 = {};
local TweenService = game:GetService("TweenService");
local Debris = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Debris"));
local workspace_CurrentCamera = workspace.CurrentCamera;

local function SanitizeNumber(p2: any, p3: number) -- Line: 7
    if type(p2) ~= "number" then
        return p3;
    end;

    if p2 ~= p2 then
        return p3;
    end;

    if p2 == (1 / 0) or p2 == (-1 / 0) then
        return p3;
    end;

    return p2;
end;

local function ClampNonNeg(p4) -- Line: 14
    local v5 = type(p4) ~= "number" and 0 or (p4 ~= p4 and 0 or ((p4 == (1 / 0) or p4 == (-1 / 0)) and 0 or p4));

    return v5 < 0 and 0 or v5;
end;

function v1.Flash(p6: userdata) -- Line: 20
    -- upvalues: workspace_CurrentCamera (copy), TweenService (copy), Debris (copy)
    local InDuration = p6.InDuration;
    local v7 = type(InDuration) ~= "number" and 0 or (InDuration ~= InDuration and 0 or ((InDuration == (1 / 0) or InDuration == (-1 / 0)) and 0 or InDuration));
    local v8 = v7 < 0 and 0 or v7;
    local v9;

    if p6.OutDuration == nil then
        v9 = p6.Duration;
    else
        v9 = p6.OutDuration;
    end;

    local v10 = v9 or 0.2;
    local v11 = type(v10) ~= "number" and 0 or (v10 ~= v10 and 0 or ((v10 == (1 / 0) or v10 == (-1 / 0)) and 0 or v10));
    local u12 = v11 < 0 and 0 or v11;
    local Brightness = p6.Brightness;
    local v13 = type(Brightness) ~= "number" and 0 or (Brightness ~= Brightness and 0 or ((Brightness == (1 / 0) or Brightness == (-1 / 0)) and 0 or Brightness));
    local Saturation = p6.Saturation;
    local v14 = type(Saturation) ~= "number" and 0 or (Saturation ~= Saturation and 0 or ((Saturation == (1 / 0) or Saturation == (-1 / 0)) and 0 or Saturation));
    local Contrast = p6.Contrast;
    local v15 = type(Contrast) ~= "number" and 0 or (Contrast ~= Contrast and 0 or ((Contrast == (1 / 0) or Contrast == (-1 / 0)) and 0 or Contrast));
    local v16;

    if typeof(p6.Color) == "Color3" then
        v16 = p6.Color;
    else
        v16 = Color3.new(1, 1, 1);
    end;

    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");

    if v8 > 0 then
        ColorCorrectionEffect.Brightness = 0;
        ColorCorrectionEffect.Saturation = 0;
        ColorCorrectionEffect.Contrast = 0;
        ColorCorrectionEffect.TintColor = Color3.new(1, 1, 1);
    else
        ColorCorrectionEffect.Brightness = v13;
        ColorCorrectionEffect.Saturation = v14;
        ColorCorrectionEffect.Contrast = v15;
        ColorCorrectionEffect.TintColor = v16;
    end;

    ColorCorrectionEffect.Parent = workspace_CurrentCamera;

    if v8 > 0 then
        TweenService:Create(ColorCorrectionEffect, TweenInfo.new(v8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = v13,
            Saturation = v14,
            Contrast = v15,
            TintColor = v16
        }):Play();
        task.delay(v8, function() -- Line: 52
            -- upvalues: ColorCorrectionEffect (copy), TweenService (ref), u12 (copy)
            if ColorCorrectionEffect.Parent == nil then
                return;
            end;

            TweenService:Create(ColorCorrectionEffect, TweenInfo.new(u12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Brightness = 0,
                Saturation = 0,
                Contrast = 0,
                TintColor = Color3.new(1, 1, 1)
            }):Play();
        end);
    else
        TweenService:Create(ColorCorrectionEffect, TweenInfo.new(u12, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 0,
            Saturation = 0,
            Contrast = 0,
            TintColor = Color3.new(1, 1, 1)
        }):Play();
    end;

    Debris.AddItem(ColorCorrectionEffect, v8 + u12 + 0.1);

    return ColorCorrectionEffect;
end;

return v1;