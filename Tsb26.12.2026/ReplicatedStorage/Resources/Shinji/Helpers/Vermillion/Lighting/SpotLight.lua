-- ModuleScript: SpotLight
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Lighting/SpotLight

-- Decompiled with Potassium's decompiler.

local Debris = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers").Debris);
local TweenService = game:GetService("TweenService");
local v1 = {};

local function SanitizeNumber(p2: any, p3: number) -- Line: 20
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

local function ClampNonNeg(p4: any, p5: number) -- Line: 27
    if type(p4) == "number" and p4 == p4 then
        if p4 ~= (1 / 0) and p4 ~= (-1 / 0) then
            p5 = p4;
        end;
    end;

    return p5 < 0 and 0 or p5;
end;

local function ClampAngle(p6: any, p7: number) -- Line: 33
    if type(p6) == "number" and p6 == p6 then
        if p6 ~= (1 / 0) and p6 ~= (-1 / 0) then
            p7 = p6;
        end;
    end;

    return math.clamp(p7, 0, 180);
end;

function v1.Spawn(p8: table) -- Line: 37
    -- upvalues: TweenService (copy), Debris (copy)
    local Parent = p8.Parent;

    if Parent and Parent.Parent then
        local Duration = p8.Duration;
        local v9 = type(Duration) ~= "number" and 1 or (Duration ~= Duration and 1 or ((Duration == (1 / 0) or Duration == (-1 / 0)) and 1 or Duration));
        local v10 = v9 < 0 and 0 or v9;
        local InitialRange = p8.InitialRange;
        local v11 = type(InitialRange) ~= "number" and 10 or (InitialRange ~= InitialRange and 10 or ((InitialRange == (1 / 0) or InitialRange == (-1 / 0)) and 10 or InitialRange));
        local v12 = v11 < 0 and 0 or v11;
        local InitialBrightness = p8.InitialBrightness;
        local v13 = type(InitialBrightness) ~= "number" and 2 or (InitialBrightness ~= InitialBrightness and 2 or ((InitialBrightness == (1 / 0) or InitialBrightness == (-1 / 0)) and 2 or InitialBrightness));
        local EndRange = p8.EndRange;
        local v14 = v12 * 1.5;

        if type(EndRange) == "number" and EndRange == EndRange then
            if EndRange ~= (1 / 0) and EndRange ~= (-1 / 0) then
                v14 = EndRange;
            end;
        end;

        local EndBrightness = p8.EndBrightness;
        local v15 = type(EndBrightness) ~= "number" and 0 or (EndBrightness ~= EndBrightness and 0 or ((EndBrightness == (1 / 0) or EndBrightness == (-1 / 0)) and 0 or EndBrightness));
        local InitialAngle = p8.InitialAngle;
        local v16 = type(InitialAngle) ~= "number" and 60 or (InitialAngle ~= InitialAngle and 60 or ((InitialAngle == (1 / 0) or InitialAngle == (-1 / 0)) and 60 or InitialAngle));
        local math_clamp_ret = math.clamp(v16, 0, 180);
        local EndAngle = p8.EndAngle;

        if type(EndAngle) == "number" and EndAngle == EndAngle then
            if EndAngle == (1 / 0) or EndAngle == (-1 / 0) then
                EndAngle = math_clamp_ret;
            end;
        else
            EndAngle = math_clamp_ret;
        end;

        local math_clamp_ret2 = math.clamp(EndAngle, 0, 180);
        local SpotLight = Instance.new("SpotLight");
        SpotLight.Enabled = true;
        local v17;

        if typeof(p8.Color) == "Color3" then
            v17 = p8.Color;
        else
            v17 = Color3.fromRGB(255, 200, 120);
        end;

        SpotLight.Color = v17;
        local v18;

        if typeof(p8.Face) == "EnumItem" and p8.Face.EnumType == Enum.NormalId then
            v18 = p8.Face;
        else
            v18 = Enum.NormalId.Front;
        end;

        SpotLight.Face = v18;
        SpotLight.Range = v12;
        SpotLight.Brightness = v13 < 0 and 0 or v13;
        SpotLight.Angle = math_clamp_ret;
        local v19;

        if type(p8.Shadows) == "boolean" then
            v19 = p8.Shadows;
        else
            v19 = false;
        end;

        SpotLight.Shadows = v19;
        SpotLight.Parent = Parent;
        TweenService:Create(SpotLight, TweenInfo.new(v10, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = v15 < 0 and 0 or v15,
            Range = v14 < 0 and 0 or v14,
            Angle = math_clamp_ret2
        }):Play();
        Debris.AddItem(SpotLight, v10);

        return SpotLight;
    end;
end;

return v1;