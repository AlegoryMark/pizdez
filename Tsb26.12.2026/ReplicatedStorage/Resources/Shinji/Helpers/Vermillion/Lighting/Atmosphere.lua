-- ModuleScript: Atmosphere
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Lighting/Atmosphere

-- Decompiled with Potassium's decompiler.

local v1 = {};
local TweenService = game:GetService("TweenService");
local Debris = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Debris"));
local Lighting = game:GetService("Lighting");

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

local u4 = {
    Density = 0,
    Offset = 0,
    Glare = 0,
    Haze = 0,
    Color = Color3.fromRGB(199, 199, 199),
    Decay = Color3.fromRGB(106, 112, 125)
};

function v1.Apply(p5: userdata) -- Line: 23
    -- upvalues: u4 (copy), Lighting (copy), TweenService (copy), Debris (copy)
    local Duration = p5.Duration;
    local v6 = type(Duration) ~= "number" and 0 or (Duration ~= Duration and 0 or ((Duration == (1 / 0) or Duration == (-1 / 0)) and 0 or Duration));
    local v7 = v6 < 0 and 0 or v6;
    local FadeOut = p5.FadeOut;
    local v8 = type(FadeOut) ~= "number" and 0 or (FadeOut ~= FadeOut and 0 or ((FadeOut == (1 / 0) or FadeOut == (-1 / 0)) and 0 or FadeOut));
    local u9 = v8 < 0 and 0 or v8;
    local u10;

    if typeof(p5.EasingStyle) == "EnumItem" then
        u10 = p5.EasingStyle;
    else
        u10 = Enum.EasingStyle.Sine;
    end;

    local v11;

    if typeof(p5.EasingDirection) == "EnumItem" then
        v11 = p5.EasingDirection;
    else
        v11 = Enum.EasingDirection.Out;
    end;

    local v12 = {};

    if p5.Density ~= nil then
        local Density = p5.Density;
        v12.Density = type(Density) ~= "number" and 0 or (Density ~= Density and 0 or ((Density == (1 / 0) or Density == (-1 / 0)) and 0 or Density));
    end;

    if p5.Offset ~= nil then
        local Offset = p5.Offset;
        v12.Offset = type(Offset) ~= "number" and 0 or (Offset ~= Offset and 0 or ((Offset == (1 / 0) or Offset == (-1 / 0)) and 0 or Offset));
    end;

    if typeof(p5.Color) == "Color3" then
        v12.Color = p5.Color;
    end;

    if typeof(p5.Decay) == "Color3" then
        v12.Decay = p5.Decay;
    end;

    if p5.Glare ~= nil then
        local Glare = p5.Glare;
        v12.Glare = type(Glare) ~= "number" and 0 or (Glare ~= Glare and 0 or ((Glare == (1 / 0) or Glare == (-1 / 0)) and 0 or Glare));
    end;

    if p5.Haze ~= nil then
        local Haze = p5.Haze;
        v12.Haze = type(Haze) ~= "number" and 0 or (Haze ~= Haze and 0 or ((Haze == (1 / 0) or Haze == (-1 / 0)) and 0 or Haze));
    end;

    local Atmosphere = Instance.new("Atmosphere");

    if v7 > 0 then
        for i, v in u4 do
            Atmosphere[i] = v;
        end;

        Atmosphere.Parent = Lighting;

        if next(v12) then
            TweenService:Create(Atmosphere, TweenInfo.new(v7, u10, v11), v12):Play();
        end;
    else
        for i, v in v12 do
            Atmosphere[i] = v;
        end;

        Atmosphere.Parent = Lighting;
    end;

    local RestoreAfter = p5.RestoreAfter;
    local v13 = type(RestoreAfter) ~= "number" and 0 or (RestoreAfter ~= RestoreAfter and 0 or ((RestoreAfter == (1 / 0) or RestoreAfter == (-1 / 0)) and 0 or RestoreAfter));
    local u14 = false;
    local u15 = nil;

    local function CleanUp() -- Line: 59
        -- upvalues: u14 (ref), u15 (ref), Atmosphere (copy), u9 (ref), TweenService (ref), u10 (copy), u4 (ref), Debris (ref)
        if u14 then
            return;
        end;

        u14 = true;

        if u15 then
            pcall(task.cancel, u15);
            u15 = nil;
        end;

        if Atmosphere.Parent == nil then
            return;
        end;

        if u9 <= 0 then
            Atmosphere:Destroy();

            return;
        end;

        TweenService:Create(Atmosphere, TweenInfo.new(u9, u10, Enum.EasingDirection.In), u4):Play();
        Debris.AddItem(Atmosphere, u9 + 0.1);
    end;

    if v13 > 0 then
        u15 = task.delay(v13, CleanUp);
    end;

    return {
        Destroy = function(p16) -- Line: 81, Name: Destroy
            -- upvalues: CleanUp (copy)
            CleanUp();
        end,

        IsAlive = function(p17) -- Line: 82, Name: IsAlive
            -- upvalues: u14 (ref)
            return not u14;
        end
    };
end;

return v1;