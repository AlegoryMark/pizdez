-- ModuleScript: Lighting
-- Path: ReplicatedStorage/Resources/CosmicUtils/Library/Modules/Lighting

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local Lighting = game:GetService("Lighting");

return {
    colorCorrectionFlash = function(p1: number, p2: number, p3: number, p4, p5: number) -- Line: 7, Name: colorCorrectionFlash
        -- upvalues: Lighting (copy), TweenService (copy), Debris (copy)
        local v6 = p5 or 0.2;
        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.Brightness = p1;
        ColorCorrectionEffect.Saturation = p2;
        ColorCorrectionEffect.Contrast = p3;
        ColorCorrectionEffect.TintColor = p4 or Color3.fromRGB(255, 255, 255);
        ColorCorrectionEffect.Parent = Lighting;
        TweenService:Create(ColorCorrectionEffect, TweenInfo.new(v6, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 0,
            Saturation = 0,
            Contrast = 0,
            TintColor = Color3.fromRGB(255, 255, 255)
        }):Play();
        Debris:AddItem(ColorCorrectionEffect, v6);
    end,

    PointLight = function(p7: userdata, p8, p9: number?, p10: number?, p11: number?, p12: number?) -- Line: 35, Name: PointLight
        -- upvalues: TweenService (copy), Debris (copy)
        local v13 = p9 or 1;
        local PointLight = Instance.new("PointLight");
        PointLight.Enabled = true;
        PointLight.Color = p8 or Color3.fromRGB(105, 195, 255);
        PointLight.Range = p10 or 10;
        PointLight.Brightness = p12 or 2;
        PointLight.Parent = p7;
        TweenService:Create(PointLight, TweenInfo.new(v13, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = 0,
            Range = p11 or (p10 or 10) * 1.5
        }):Play();
        Debris:AddItem(PointLight, v13);

        return PointLight;
    end
};