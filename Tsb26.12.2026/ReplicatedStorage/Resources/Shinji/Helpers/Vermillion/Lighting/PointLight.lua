-- ModuleScript: PointLight
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Lighting/PointLight

-- Decompiled with Potassium's decompiler.

local v1 = {};
local TweenService = game:GetService("TweenService");
local Debris = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Debris"));

local function SanitizeNumber(p2: any, p3: number) -- Line: 6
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

local function ClampNonNeg(p4: any, p5: number) -- Line: 13
    if type(p4) == "number" and p4 == p4 then
        if p4 ~= (1 / 0) and p4 ~= (-1 / 0) then
            p5 = p4;
        end;
    end;

    return p5 < 0 and 0 or p5;
end;

function v1.Spawn(p6: userdata) -- Line: 19
    -- upvalues: TweenService (copy), Debris (copy)
    local Parent = p6.Parent;

    if Parent ~= nil and Parent.Parent ~= nil then
        local Duration = p6.Duration;
        local v7 = type(Duration) ~= "number" and 1 or (Duration ~= Duration and 1 or ((Duration == (1 / 0) or Duration == (-1 / 0)) and 1 or Duration));
        local v8 = v7 < 0 and 0 or v7;
        local InitialRange = p6.InitialRange;
        local v9 = type(InitialRange) ~= "number" and 10 or (InitialRange ~= InitialRange and 10 or ((InitialRange == (1 / 0) or InitialRange == (-1 / 0)) and 10 or InitialRange));
        local v10 = v9 < 0 and 0 or v9;
        local InitialBrightness = p6.InitialBrightness;
        local v11 = type(InitialBrightness) ~= "number" and 2 or (InitialBrightness ~= InitialBrightness and 2 or ((InitialBrightness == (1 / 0) or InitialBrightness == (-1 / 0)) and 2 or InitialBrightness));
        local EndRange = p6.EndRange;
        local v12 = v10 * 1.5;

        if type(EndRange) == "number" and EndRange == EndRange then
            if EndRange ~= (1 / 0) and EndRange ~= (-1 / 0) then
                v12 = EndRange;
            end;
        end;

        local EndBrightness = p6.EndBrightness;
        local v13 = type(EndBrightness) ~= "number" and 0 or (EndBrightness ~= EndBrightness and 0 or ((EndBrightness == (1 / 0) or EndBrightness == (-1 / 0)) and 0 or EndBrightness));
        local PointLight = Instance.new("PointLight");
        PointLight.Enabled = true;
        local v14;

        if typeof(p6.Color) == "Color3" then
            v14 = p6.Color;
        else
            v14 = Color3.fromRGB(255, 200, 120);
        end;

        PointLight.Color = v14;
        PointLight.Range = v10;
        PointLight.Brightness = v11 < 0 and 0 or v11;
        local v15;

        if type(p6.Shadows) == "boolean" then
            v15 = p6.Shadows;
        else
            v15 = false;
        end;

        PointLight.Shadows = v15;
        PointLight.Parent = Parent;
        TweenService:Create(PointLight, TweenInfo.new(v8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Brightness = v13 < 0 and 0 or v13,
            Range = v12 < 0 and 0 or v12
        }):Play();
        Debris.AddItem(PointLight, v8);

        return PointLight;
    end;
end;

return v1;