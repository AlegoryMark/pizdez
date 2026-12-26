-- ModuleScript: VFXCoreEmitter
-- Path: ReplicatedStorage/Resources/VFXCoreEmitter

-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local u1 = {};
u1.__index = u1;

local function trim(p2: string) -- Line: 58
    return p2:gsub("^%s+", ""):gsub("%s+$", "");
end;

local function splitNums(p3: string) -- Line: 62
    local v4 = {};

    for i in string.gmatch(p3, "([^,]+)") do
        local v5 = i:gsub("^%s+", ""):gsub("%s+$", "");
        local v6 = tonumber(v5);

        if v6 ~= nil then
            table.insert(v4, v6);
        end;
    end;

    return v4;
end;

local function parseBoolean(p7: string) -- Line: 71
    return p7 == "true";
end;

local function parseParams(p8: string) -- Line: 75
    local v9 = {};

    for i in string.gmatch(p8, "([^,]+)") do
        local v10 = i:gsub("^%s+", ""):gsub("%s+$", "");

        if #v10 > 0 then
            local string_find_ret = string.find(v10, "=", 1, true);

            if string_find_ret then
                local v11 = string.sub(v10, 1, string_find_ret - 1):gsub("^%s+", ""):gsub("%s+$", "");
                local v12 = string.sub(v10, string_find_ret + 1):gsub("^%s+", ""):gsub("%s+$", "");

                if #v12 >= 2 and (v12:sub(1, 1) == "\"" and v12:sub(-1) == "\"" or v12:sub(1, 1) == "\'" and v12:sub(-1) == "\'") then
                    v12 = v12:sub(2, -2);
                end;

                local v13 = tonumber(v12);

                if v13 == nil then
                    if v12 == "true" or v12 == "false" then
                        v9[v11] = v12 == "true";
                    else
                        v9[v11] = v12;
                    end;
                else
                    v9[v11] = v13;
                end;
            end;
        end;
    end;

    return v9;
end;

local function parseExternalKeyPath(p14: string) -- Line: 102
    local v15 = {};
    local v16 = {};
    local v17 = tostring(p14 or "");

    if v17 ~= "" then
        local v18 = 1;
        local v19 = {};

        local function parseSeg(p20: string) -- Line: 106
            local v21 = p20:gsub("^%s+", ""):gsub("%s+$", "");
            local string_find_ret = string.find(v21, "<", 1, true);
            local v22;

            if string_find_ret then
                v22 = string.find(v21, ">", string_find_ret + 1, true) or nil;
            else
                v22 = nil;
            end;

            if not (string_find_ret and (v22 and string_find_ret < v22)) then
                return v21, nil;
            end;

            local v23 = string.sub(v21, 1, string_find_ret - 1):gsub("^%s+", ""):gsub("%s+$", "");
            local v24 = string.sub(v21, string_find_ret + 1, v22 - 1):gsub("^%s+", ""):gsub("%s+$", "");

            if v24 == "" or not v24 then
                v24 = nil;
            end;

            return v23, v24;
        end;

        while true do
            local string_find_ret = string.find(v17, " > ", v18, true);

            if not string_find_ret then
                break;
            end;

            local string_sub_ret = string.sub(v17, v18, string_find_ret - 1);
            table.insert(v19, string_sub_ret);
            v18 = string_find_ret + 3;
        end;

        local string_sub_ret = string.sub(v17, v18);
        table.insert(v19, string_sub_ret);

        for _, v in ipairs(v19) do
            local v25, v26 = parseSeg(v);
            table.insert(v15, v25);
            table.insert(v16, v26 or "");
        end;
    end;

    local v27;

    if #v15 > 0 then
        v27 = v15[#v15] or nil;
    else
        v27 = nil;
    end;

    local v28;

    if #v16 > 0 and v16[#v16] ~= "" then
        v28 = v16[#v16];
    else
        v28 = nil;
    end;

    return v15, v16, v27, v28;
end;

local function resolveOrCreateUnder(p29: userdata, p30: table?, p31: table?, p32: boolean?) -- Line: 157
    if not p29 or typeof(p29) ~= "Instance" then
        return nil;
    end;

    if type(p30) ~= "table" or #p30 == 0 then
        return nil;
    end;

    local v33 = 1;

    for i, v in ipairs(p30) do
        if string.lower((tostring(v))) == "lighting" then
            v33 = i + 1;
            break;
        end;
    end;

    if #p30 < v33 then
        return p29;
    end;

    for i = v33, #p30 do
        local v34 = tostring(p30[i]);
        local u35 = type(p31) == "table" and (tostring(p31[i] or "") or "") or "";
        local u36 = p29:FindFirstChild(v34);

        if u36 and (u35 ~= "" and u36.ClassName ~= u35) then
            u36 = nil;
        end;

        if not u36 then
            if not p32 then
                return nil;
            end;

            if u35 == "" then
                return nil;
            end;

            local v37;
            v37, u36 = pcall(function() -- Line: 187
                -- upvalues: u35 (copy)
                return Instance.new(u35);
            end);

            if not (v37 and u36) then
                return nil;
            end;

            u36.Name = v34;
            u36.Parent = p29;
            pcall(function() -- Line: 199
                -- upvalues: u36 (copy)
                u36:SetAttribute("LightingTarget", "Lighting");
            end);
        end;

        p29 = u36;
        local _ = i;
    end;

    return p29;
end;

local function resolvePathUnder(p38: userdata, p39: string, p40: table?, p41: table?) -- Line: 213
    if not p38 or typeof(p38) ~= "Instance" then
        return nil;
    end;

    if type(p40) ~= "table" or #p40 == 0 then
        return nil;
    end;

    local v42 = 1;

    for i, v in ipairs(p40) do
        if v == p39 then
            v42 = i + 1;
            break;
        end;
    end;

    if #p40 < v42 then
        return p38;
    end;

    for i = v42, #p40 do
        local v43 = tostring(p40[i]);
        local v44 = type(p41) == "table" and (tostring(p41[i] or "") or "") or "";
        local _ = i;
        local v45 = nil;

        for _, child in ipairs(p38:GetChildren()) do
            if child.Name == v43 and (v44 == "" or child.ClassName == v44) then
                v45 = child;
                break;
            end;
        end;

        if v45 then
            p38 = v45;
        else
            p38 = p38:FindFirstChild(v43, true);

            if p38 and (v44 ~= "" and p38.ClassName ~= v44) then
                p38 = nil;
            end;
        end;

        if not p38 then
            return nil;
        end;
    end;

    return p38;
end;

local function toVector2(p46: table) -- Line: 263
    return Vector2.new(p46[1], p46[2]);
end;

local function toVector3(p47: table) -- Line: 264
    return Vector3.new(p47[1], p47[2], p47[3]);
end;

local function toColor3(p48: table) -- Line: 265
    return Color3.new(p48[1], p48[2], p48[3]);
end;

local function toUDim(p49: table) -- Line: 266
    return UDim.new(p49[1], p49[2]);
end;

local function toUDim2(p50: table) -- Line: 267
    return UDim2.new(p50[1], p50[2], p50[3], p50[4]);
end;

local function toCFrame(p51: table) -- Line: 268
    return CFrame.new(table.unpack(p51, 1, 12));
end;

local function toNumberRange(p52: table) -- Line: 269
    return NumberRange.new(p52[1], p52[2]);
end;

local function toNumberSequence(p53: table) -- Line: 271
    local v54 = {};

    for i = 1, #p53, 2 do
        local v55 = p53[i];
        local v56 = p53[i + 1];
        local v57;

        if v55 == nil or v56 == nil then
            v57 = i;
        else
            table.insert(v54, NumberSequenceKeypoint.new(v55, v56));
            v57 = i;
        end;
    end;

    local v58 = #v54 == 0 and { NumberSequenceKeypoint.new(0, 0) } or v54;

    return NumberSequence.new(v58);
end;

local function toColorSequence(p59: table) -- Line: 283
    local v60 = {};

    for i = 1, #p59, 4 do
        local v61 = p59[i];
        local v62 = p59[i + 1];
        local v63 = p59[i + 2];
        local v64 = p59[i + 3];
        local v65;

        if v61 == nil or (v62 == nil or (v63 == nil or v64 == nil)) then
            v65 = i;
        else
            table.insert(v60, ColorSequenceKeypoint.new(v61, Color3.new(v62, v63, v64)));
            v65 = i;
        end;
    end;

    if #v60 == 0 and #p59 == 3 then
        local Color3_new_ret = Color3.new(p59[1], p59[2], p59[3]);

        return ColorSequence.new(Color3_new_ret);
    end;

    if #v60 == 0 then
        return ColorSequence.new(Color3.new(1, 1, 1));
    end;

    if #v60 == 1 then
        local v66 = v60[1];

        if v66.Time <= 0 then
            table.insert(v60, ColorSequenceKeypoint.new(1, v66.Value));
        else
            table.insert(v60, 1, ColorSequenceKeypoint.new(0, v66.Value));
        end;
    end;

    return ColorSequence.new(v60);
end;

local function expectTypeFor(p67: userdata, p68: string) -- Line: 316
    if p67:IsA("Model") then
        if p68 == "Scale" then
            return "number";
        end;

        if p68 == "CFrame" then
            return "CFrame";
        end;
    end;

    if p67.ClassName == "Lighting" then
        if p68 == "Ambient" then
            return "Color3";
        end;

        if p68 == "OutdoorAmbient" then
            return "Color3";
        end;

        if p68 == "FogColor" then
            return "Color3";
        end;

        if p68 == "ColorShift_Top" then
            return "Color3";
        end;

        if p68 == "ColorShift_Bottom" then
            return "Color3";
        end;

        if p68 == "Brightness" then
            return "number";
        end;

        if p68 == "ClockTime" then
            return "number";
        end;

        if p68 == "FogStart" then
            return "number";
        end;

        if p68 == "FogEnd" then
            return "number";
        end;

        if p68 == "GeographicLatitude" then
            return "number";
        end;

        if p68 == "ExposureCompensation" then
            return "number";
        end;

        if p68 == "EnvironmentDiffuseScale" then
            return "number";
        end;

        if p68 == "EnvironmentSpecularScale" then
            return "number";
        end;

        if p68 == "ShadowSoftness" then
            return "number";
        end;

        if p68 == "GlobalShadows" then
            return "boolean";
        end;
    end;

    if p67:IsA("Atmosphere") then
        if p68 == "Color" then
            return "Color3";
        end;

        if p68 == "Decay" then
            return "Color3";
        end;

        if p68 == "Density" or (p68 == "Offset" or (p68 == "Haze" or p68 == "Glare")) then
            return "number";
        end;
    end;

    if p67:IsA("Light") then
        if p68 == "Brightness" then
            return "number";
        end;

        if p68 == "Enabled" then
            return "boolean";
        end;

        if p68 == "Range" then
            return "number";
        end;

        if p68 == "Shadows" then
            return "boolean";
        end;

        if p68 == "Color" then
            return "Color3";
        end;
    end;

    if p67:IsA("ParticleEmitter") then
        if p68 == "Color" then
            return "ColorSequence";
        end;

        if p68 == "Transparency" then
            return "NumberSequence";
        end;

        if p68 == "Size" then
            return "NumberSequence";
        end;

        if p68 == "Texture" then
            return "string";
        end;

        if p68 == "Enabled" then
            return "boolean";
        end;
    end;

    if p67:IsA("GuiObject") then
        if p68 == "Position" or p68 == "Size" then
            return "UDim2";
        end;

        if p68 == "AnchorPoint" or p68 == "CanvasPosition" then
            return "Vector2";
        end;

        if p68 == "Rotation" then
            return "number";
        end;

        if p68 == "BackgroundTransparency" or (p68 == "ImageTransparency" or p68 == "TextTransparency") then
            return "number";
        end;

        if p68 == "BackgroundColor3" or (p68 == "ImageColor3" or p68 == "TextColor3") then
            return "Color3";
        end;

        if p68 == "Visible" then
            return "boolean";
        end;
    end;

    if p67:IsA("TextLabel") or (p67:IsA("TextBox") or p67:IsA("TextButton")) then
        if p68 == "Text" then
            return "string";
        end;

        if p68 == "RichText" then
            return "boolean";
        end;

        if p68 == "TextColor3" then
            return "Color3";
        end;

        if p68 == "TextTransparency" then
            return "number";
        end;

        if p68 == "TextStrokeColor3" then
            return "Color3";
        end;

        if p68 == "TextStrokeTransparency" then
            return "number";
        end;

        if p68 == "TextSize" then
            return "number";
        end;

        if p68 == "TextScaled" then
            return "boolean";
        end;

        if p68 == "TextWrapped" then
            return "boolean";
        end;

        if p68 == "LineHeight" then
            return "number";
        end;

        if p68 == "Font" then
            return "string";
        end;

        if p68 == "TextXAlignment" then
            return "string";
        end;

        if p68 == "TextYAlignment" then
            return "string";
        end;
    end;

    if p67:IsA("BlurEffect") then
        if p68 == "Size" then
            return "number";
        end;

        if p68 == "Enabled" then
            return "boolean";
        end;
    end;

    if p67:IsA("BloomEffect") then
        if p68 == "Intensity" or (p68 == "Size" or p68 == "Threshold") then
            return "number";
        end;

        if p68 == "Enabled" then
            return "boolean";
        end;
    end;

    if p67:IsA("ColorCorrectionEffect") then
        if p68 == "Brightness" or (p68 == "Contrast" or p68 == "Saturation") then
            return "number";
        end;

        if p68 == "TintColor" then
            return "Color3";
        end;

        if p68 == "Enabled" then
            return "boolean";
        end;
    end;

    if p67:IsA("SunRaysEffect") then
        if p68 == "Intensity" or p68 == "Spread" then
            return "number";
        end;

        if p68 == "Enabled" then
            return "boolean";
        end;
    end;

    if p67:IsA("DepthOfFieldEffect") then
        if p68 == "FarIntensity" or (p68 == "NearIntensity" or p68 == "InFocusRadius") then
            return "number";
        end;

        if p68 == "FocusDistance" then
            return "number";
        end;

        if p68 == "Enabled" then
            return "boolean";
        end;
    end;

    if p68 == "CFrame" then
        return "CFrame";
    end;

    if p67:IsA("BasePart") then
        if p68 == "Position" or (p68 == "Orientation" or p68 == "Size") then
            return "Vector3";
        end;

        if p68 == "Color" then
            return "Color3";
        end;

        if p68 == "Transparency" then
            return "number";
        end;
    end;

    if p67:IsA("Attachment") and (p68 == "Position" or p68 == "Orientation") then
        return "Vector3";
    end;

    if p67:IsA("Highlight") then
        if p68 == "FillColor" then
            return "Color3";
        end;

        if p68 == "OutlineColor" then
            return "Color3";
        end;

        if p68 == "FillTransparency" then
            return "number";
        end;

        if p68 == "OutlineTransparency" then
            return "number";
        end;

        if p68 == "Enabled" then
            return "boolean";
        end;

        if p68 == "Adornee" then
            return "string";
        end;

        if p68 == "DepthMode" then
            return "string";
        end;
    end;

    if p67:IsA("ValueBase") then
        local ClassName = p67.ClassName;

        if ClassName == "CFrameValue" then
            return "CFrame";
        end;

        if ClassName == "Vector3Value" then
            return "Vector3";
        end;

        if ClassName == "Color3Value" then
            return "Color3";
        end;

        if ClassName == "NumberValue" or (ClassName == "IntValue" or ClassName == "DoubleConstraintValue") then
            return "number";
        end;

        if ClassName == "BoolValue" then
            return "boolean";
        end;

        if ClassName == "StringValue" then
            return "string";
        end;
    end;

    return p68 == "Color" and "Color3" or (p68 == "Transparency" and "number" or (p68 == "Enabled" and "boolean" or (p68 == "Texture" and "string" or (p68 == "NumberSequence" and "NumberSequence" or (p68 == "ColorSequence" and "ColorSequence" or ((p68 == "Range" or p68 == "NumberRange") and "NumberRange" or nil))))));
end;

local function deserialize(p69: string, p70: string?) -- Line: 465
    -- upvalues: splitNums (copy), toVector2 (copy), toColor3 (copy), toUDim (copy), toUDim2 (copy), toCFrame (copy), toNumberRange (copy), toNumberSequence (copy), toColorSequence (copy)
    if p70 == "boolean" then
        return p69 == "true";
    end;

    if p70 == "number" then
        return tonumber(p69);
    end;

    if p70 == "string" then
        return p69;
    end;

    local v71 = splitNums(p69);

    if p70 == "Vector3" then
        return Vector3.new(v71[1], v71[2], v71[3]);
    end;

    if p70 == "Vector2" then
        return toVector2(v71);
    end;

    if p70 == "Color3" then
        return toColor3(v71);
    end;

    if p70 == "UDim" then
        return toUDim(v71);
    end;

    if p70 == "UDim2" then
        return toUDim2(v71);
    end;

    if p70 == "CFrame" then
        return toCFrame(v71);
    end;

    if p70 == "NumberRange" then
        return toNumberRange(v71);
    end;

    if p70 == "NumberSequence" then
        return toNumberSequence(v71);
    end;

    if p70 == "ColorSequence" then
        return toColorSequence(v71);
    end;

    if #v71 == 12 then
        return toCFrame(v71);
    end;

    if #v71 == 4 then
        return toUDim2(v71);
    end;

    if #v71 == 3 then
        return Vector3.new(v71[1], v71[2], v71[3]);
    end;

    if #v71 == 2 then
        return toVector2(v71);
    end;

    if #v71 == 1 then
        return v71[1];
    end;

    local v72 = tonumber(p69);

    if v72 then
        p69 = v72;
    elseif p69 == "true" or p69 == "false" then
        p69 = p69 == "true" or p69;
    end;

    return p69;
end;

local function typeofStr(p73) -- Line: 490
    local v74 = typeof(p73);

    if v74 == "Instance" then
        return p73.ClassName;
    end;

    return v74;
end;

local Enum_EasingStyle = Enum.EasingStyle;
local Enum_EasingDirection = Enum.EasingDirection;

local function easeInOut(u75: function) -- Line: 498
    return function(p76) -- Line: 499
        -- upvalues: u75 (copy)
        if p76 < 0.5 then
            return 0.5 * u75(p76 * 2);
        end;

        return 1 - 0.5 * u75((1 - p76) * 2);
    end;
end;

local function makeBack(u77: number) -- Line: 504
    return function(p78) -- Line: 504
        -- upvalues: u77 (copy)
        return p78 * p78 * ((u77 + 1) * p78 - u77);
    end;
end;

local function makeElastic(u79: number, u80: number) -- Line: 505
    return function(p81) -- Line: 506
        -- upvalues: u80 (copy), u79 (copy)
        if p81 == 0 or p81 == 1 then
            return p81;
        end;

        return -2 ^ (10 * (p81 - 1)) * math.sin((p81 - 1 - u80) * 6.283185307179586 / u79);
    end;
end;

local function bounceOut(p82: number) -- Line: 511
    if p82 < 0.36363636363636365 then
        return p82 * 7.5625 * p82;
    end;

    if p82 < 0.7272727272727273 then
        local v83 = p82 - 0.5454545454545454;

        return v83 * 7.5625 * v83 + 0.75;
    end;

    if p82 < 0.9090909090909091 then
        local v84 = p82 - 0.8181818181818182;

        return v84 * 7.5625 * v84 + 0.9375;
    end;

    local v85 = p82 - 0.9545454545454546;

    return v85 * 7.5625 * v85 + 0.984375;
end;

local u94 = {
    [Enum_EasingStyle.Linear] = function(p86) -- Line: 520
        return p86;
    end,

    [Enum_EasingStyle.Sine] = function(p87) -- Line: 521
        return 1 - math.cos(p87 * 3.141592653589793 / 2);
    end,

    [Enum_EasingStyle.Quad] = function(p88) -- Line: 522
        return p88 * p88;
    end,

    [Enum_EasingStyle.Cubic] = function(p89) -- Line: 523
        return p89 * p89 * p89;
    end,

    [Enum_EasingStyle.Quart] = function(p90) -- Line: 524
        return p90 * p90 * p90 * p90;
    end,

    [Enum_EasingStyle.Quint] = function(p91) -- Line: 525
        return p91 * p91 * p91 * p91 * p91;
    end,

    [Enum_EasingStyle.Exponential] = function(p92) -- Line: 526
        return p92 == 0 and 0 or 2 ^ (10 * p92 - 10);
    end,

    [Enum_EasingStyle.Circular] = function(p93) -- Line: 527
        return 1 - math.sqrt(1 - p93 * p93);
    end
};
local u95 = 1.70158;

u94[Enum_EasingStyle.Back] = function(p96) -- Line: 504
    -- upvalues: u95 (copy)
    return p96 * p96 * ((u95 + 1) * p96 - u95);
end;

u94[Enum_EasingStyle.Bounce] = function(p97: number) -- Line: 517, Name: bounceIn
    local v98 = 1 - p97;
    local v99;

    if v98 < 0.36363636363636365 then
        v99 = v98 * 7.5625 * v98;
    elseif v98 < 0.7272727272727273 then
        local v100 = v98 - 0.5454545454545454;
        v99 = v100 * 7.5625 * v100 + 0.75;
    elseif v98 < 0.9090909090909091 then
        local v101 = v98 - 0.8181818181818182;
        v99 = v101 * 7.5625 * v101 + 0.9375;
    else
        local v102 = v98 - 0.9545454545454546;
        v99 = v102 * 7.5625 * v102 + 0.984375;
    end;

    return 1 - v99;
end;

local u103 = 0.075;
local u104 = 0.3;

u94[Enum_EasingStyle.Elastic] = function(p105) -- Line: 506
    -- upvalues: u103 (copy), u104 (copy)
    if p105 == 0 or p105 == 1 then
        return p105;
    end;

    return -2 ^ (10 * (p105 - 1)) * math.sin((p105 - 1 - u103) * 6.283185307179586 / u104);
end;

local u106 = {
    Linear = Enum_EasingStyle.Linear,
    Sine = Enum_EasingStyle.Sine,
    Quad = Enum_EasingStyle.Quad,
    Cubic = Enum_EasingStyle.Cubic,
    Quart = Enum_EasingStyle.Quart,
    Quint = Enum_EasingStyle.Quint,
    Expo = Enum_EasingStyle.Exponential,
    Exponential = Enum_EasingStyle.Exponential,
    Circle = Enum_EasingStyle.Circular,
    Circular = Enum_EasingStyle.Circular,
    Back = Enum_EasingStyle.Back,
    Bounce = Enum_EasingStyle.Bounce,
    Elastic = Enum_EasingStyle.Elastic
};
local u107 = {
    In = Enum_EasingDirection.In,
    Out = Enum_EasingDirection.Out,
    InOut = Enum_EasingDirection.InOut
};

local function applyDirection(u108: function, p109: any) -- Line: 540
    -- upvalues: Enum_EasingDirection (copy)
    return p109 ~= Enum_EasingDirection.In and (p109 == Enum_EasingDirection.Out and function(p110) -- Line: 543
        -- upvalues: u108 (copy)
        return 1 - u108(1 - p110);
    end or function(p111) -- Line: 499
        -- upvalues: u108 (copy)
        if p111 < 0.5 then
            return 0.5 * u108(p111 * 2);
        end;

        return 1 - 0.5 * u108((1 - p111) * 2);
    end) or u108;
end;

local function easingFromNames(p112: string?, p113: string?) -- Line: 548
    -- upvalues: u106 (copy), Enum_EasingStyle (copy), u107 (copy), Enum_EasingDirection (copy), u94 (copy)
    if p112 == "None" then
        return function(p114) -- Line: 550
            return p114 >= 1 and 1 or 0;
        end;
    end;

    local v115 = u107[p113 or "In"] or Enum_EasingDirection.In;
    local u116 = u94[u106[p112 or "Linear"] or Enum_EasingStyle.Linear] or u94[Enum_EasingStyle.Linear];

    return v115 ~= Enum_EasingDirection.In and (v115 == Enum_EasingDirection.Out and function(p117) -- Line: 543
        -- upvalues: u116 (copy)
        return 1 - u116(1 - p117);
    end or function(p118) -- Line: 499
        -- upvalues: u116 (copy)
        if p118 < 0.5 then
            return 0.5 * u116(p118 * 2);
        end;

        return 1 - 0.5 * u116((1 - p118) * 2);
    end) or u116;
end;

local u119 = {};

local function getCachedEasing(p120: string?, p121: string?) -- Line: 561
    -- upvalues: u119 (copy), easingFromNames (copy)
    local v122 = (p120 or "Linear") .. "|" .. (p121 or "In");
    local v123 = u119[v122];

    if v123 then
        return v123;
    end;

    local v124 = easingFromNames(p120, p121);
    u119[v122] = v124;

    return v124;
end;

local u146 = {
    number = function(p125: any, p126: any, p127: number) -- Line: 572, Name: number
        return p125 + (p126 - p125) * p127;
    end,

    Vector2 = function(p128: any, p129: any, p130: number) -- Line: 573, Name: Vector2
        return p128 + (p129 - p128) * p130;
    end,

    Vector3 = function(p131: any, p132: any, p133: number) -- Line: 574, Name: Vector3
        return p131:Lerp(p132, p133);
    end,

    Color3 = function(p134: any, p135: any, p136: number) -- Line: 575, Name: Color3
        return p134:Lerp(p135, p136);
    end,

    UDim = function(p137: any, p138: any, p139: number) -- Line: 576, Name: UDim
        return UDim.new(p137.Scale + (p138.Scale - p137.Scale) * p139, (math.floor(p137.Offset + (p138.Offset - p137.Offset) * p139)));
    end,

    UDim2 = function(p140: any, p141: any, p142: number) -- Line: 582, Name: UDim2
        return UDim2.new(p140.X.Scale + (p141.X.Scale - p140.X.Scale) * p142, math.floor(p140.X.Offset + (p141.X.Offset - p140.X.Offset) * p142), p140.Y.Scale + (p141.Y.Scale - p140.Y.Scale) * p142, (math.floor(p140.Y.Offset + (p141.Y.Offset - p140.Y.Offset) * p142)));
    end,

    CFrame = function(p143: any, p144: any, p145: number) -- Line: 590, Name: CFrame
        return p143:Lerp(p144, p145);
    end
};

local function findMeshChild(p147: userdata) -- Line: 596
    for _, child in ipairs(p147:GetChildren()) do
        if child:IsA("DataModelMesh") then
            return child;
        end;
    end;

    return nil;
end;

local function effectiveRenderedSize(p148: userdata) -- Line: 608
    -- upvalues: findMeshChild (copy)
    local Size = p148.Size;
    local v149 = findMeshChild(p148);

    if not v149 then
        return Size;
    end;

    local Scale = v149.Scale;

    return Vector3.new(Size.X * Scale.X, Size.Y * Scale.Y, Size.Z * Scale.Z);
end;

local function isTinySize(p150: vector) -- Line: 619
    local v151 = 0;

    if p150.X < 0.02 then
        v151 = v151 + 1;
    end;

    if p150.Y < 0.02 then
        v151 = v151 + 1;
    end;

    if p150.Z < 0.02 then
        v151 = v151 + 1;
    end;

    return v151 >= 2;
end;

local u152 = {};
local u153 = {};

local function buildInstanceTrack(p154: userdata) -- Line: 630
    -- upvalues: u152 (copy), HttpService (copy)
    local Attribute = p154:GetAttribute("MeshEmitter");

    if not Attribute then
        return nil;
    end;

    local v155 = u152[Attribute];

    if v155 == nil then
        local success, result = pcall(function() -- Line: 635
            -- upvalues: HttpService (ref), Attribute (copy)
            return HttpService:JSONDecode(Attribute);
        end);

        if not success or type(result) ~= "table" then
            u152[Attribute] = false;

            return nil;
        end;

        v155 = {};

        for i, v in pairs(result) do
            if type(v) == "table" and #v > 0 then
                table.sort(v, function(p156, p157) -- Line: 643
                    return (p156.Time or 0) < (p157.Time or 0);
                end);
                v155[i] = v;
            end;
        end;

        u152[Attribute] = v155;
    end;

    if not v155 then
        return nil;
    end;

    local v158 = {};

    for i, v in pairs(v155) do
        v158[i] = {
            property = i,
            keys = v
        };
    end;

    return {
        _swapOrig = nil,
        _isExternal = false,
        instance = p154,
        groupType = p154:GetAttribute("GroupType"),
        tracks = v158,
        _cache = {},
        _firedEmitIdx = {}
    };
end;

local function collectTracks(p159: userdata) -- Line: 667
    -- upvalues: buildInstanceTrack (copy), u153 (copy), HttpService (copy), parseExternalKeyPath (copy)
    local v160 = {};

    for _, descendant in ipairs(p159:GetDescendants()) do
        if descendant:GetAttribute("MeshEmitter") then
            local v161 = buildInstanceTrack(descendant);

            if v161 then
                table.insert(v160, v161);
            end;
        end;
    end;

    local u162 = p159:GetAttribute("MeshEmitterExternalTracks") or p159:GetAttribute("MeshEmitterExternal");

    if u162 then
        local v163 = u153[u162];
        local v164;

        if v163 == nil then
            local v165;
            v165, v163 = pcall(function() -- Line: 686
                -- upvalues: HttpService (ref), u162 (ref)
                return HttpService:JSONDecode(u162);
            end);

            if not (v165 and (type(v163) == "table" and v163)) then
                v163 = false;
            end;

            u153[u162] = v163;
            v164 = true;
        else
            v164 = false;
        end;

        if v163 then
            for i, v in pairs(v163) do
                local v166 = false;

                if type(i) == "string" and (type(v) == "table" and #v > 0) then
                    local v167 = v[1];
                    v166 = type(v167) == "table" and (v167.Tracks ~= nil or v167.InstanceNames ~= nil) and true or v166;
                end;

                if v166 then
                    local v168 = i;

                    for _, v2 in ipairs(v) do
                        if type(v2) == "table" then
                            local Tracks = v2.Tracks;
                            local InstanceNames = v2.InstanceNames;
                            local InstanceTypes = v2.InstanceTypes;

                            if type(Tracks) == "table" and type(InstanceNames) == "table" then
                                local v169 = {};

                                for i2, v3 in pairs(Tracks) do
                                    if type(v3) == "table" and #v3 > 0 then
                                        if v164 then
                                            table.sort(v3, function(p170, p171) -- Line: 714
                                                return (p170.Time or 0) < (p171.Time or 0);
                                            end);
                                        end;

                                        v169[i2] = {
                                            property = i2,
                                            keys = v3
                                        };
                                    end;
                                end;

                                if next(v169) ~= nil then
                                    local v172 = {};
                                    local v173 = {};
                                    local v174 = nil;
                                    local v175 = nil;

                                    for i2 = 1, #InstanceNames do
                                        local v176 = tostring(InstanceNames[i2]);
                                        table.insert(v172, v176);
                                        local v177 = type(InstanceTypes) ~= "table" and "" or tostring(InstanceTypes[i2] or "");
                                        table.insert(v173, v177);
                                        local _ = i2;
                                    end;

                                    if #v172 > 0 then
                                        v174 = v172[#v172];
                                    end;

                                    if #v173 > 0 and v173[#v173] ~= "" then
                                        v175 = v173[#v173];
                                    end;

                                    local v178 = ("GROUP:%s:%s"):format(v168, table.concat(v172, " > "));
                                    table.insert(v160, {
                                        instance = nil,
                                        _swapOrig = nil,
                                        _isExternal = true,
                                        groupType = v168,
                                        tracks = v169,
                                        _cache = {},
                                        _firedEmitIdx = {},
                                        _externalId = v178,
                                        _externalName = v174 or v178,
                                        _externalClass = v175,
                                        _externalPathNames = v172,
                                        _externalPathTypes = v173
                                    });
                                end;
                            end;
                        end;
                    end;
                elseif type(i) == "string" and type(v) == "table" then
                    local v179 = i;
                    local v180 = {};

                    for i2, v2 in pairs(v) do
                        if type(v2) == "table" and #v2 > 0 then
                            if v164 then
                                table.sort(v2, function(p181, p182) -- Line: 770
                                    return (p181.Time or 0) < (p182.Time or 0);
                                end);
                            end;

                            v180[i2] = {
                                property = i2,
                                keys = v2
                            };
                        end;
                    end;

                    if next(v180) ~= nil then
                        local v183, v184, v185, v186 = parseExternalKeyPath(v179);
                        table.insert(v160, {
                            instance = nil,
                            groupType = "External",
                            _swapOrig = nil,
                            _isExternal = true,
                            tracks = v180,
                            _cache = {},
                            _firedEmitIdx = {},
                            _externalId = v179,
                            _externalName = v185 or v179,
                            _externalClass = v186,
                            _externalPathNames = v183,
                            _externalPathTypes = v184
                        });
                    end;
                end;
            end;
        end;
    end;

    return v160;
end;

local function findSegment(p187: table, p188: number) -- Line: 804
    local v189 = #p187;

    if v189 ~= 0 then
        if p188 <= p187[1].Time then
            return 1, 1, p187[1], p187[1], 0;
        end;

        if p187[v189].Time <= p188 then
            return v189, v189, p187[v189], p187[v189], 1;
        end;

        local v190 = v189 - 1;
        local v191 = 1;

        while v191 < v190 do
            local v192 = v191 + math.floor((v190 - v191 + 1) / 2);

            if p187[v192].Time <= p188 then
                v191 = v192;
            else
                v190 = v192 - 1;
            end;
        end;

        local v193 = p187[v191];
        local v194 = p187[v191 + 1];
        local math_max_ret = math.max(1e-6, v194.Time - v193.Time);

        return v191, v191 + 1, v193, v194, (p188 - v193.Time) / math_max_ret;
    end;
end;

local function getCachedValue(p195: table, p196: number, p197: table, p198: string?, p199: userdata, p200: string) -- Line: 827
    -- upvalues: expectTypeFor (copy), deserialize (copy)
    if p195[p196] ~= nil then
        return p195[p196];
    end;

    local v201 = p198 or expectTypeFor(p199, p200);
    local v202 = deserialize(p197.Value, v201);
    p195[p196] = v202;

    return v202;
end;

local function processEmitBursts(p203: table, p204: number, p205: number) -- Line: 836
    -- upvalues: deserialize (copy)
    local instance = p203.instance;

    if not instance then
        return;
    end;

    local Emit = p203.tracks.Emit;

    if not (Emit and instance:IsA("ParticleEmitter")) then
        return;
    end;

    local keys = Emit.keys;

    for i = math.max(1, (p203._firedEmitIdx.Emit or 0) + 1), #keys do
        local v206 = keys[i];
        local v207;

        if v206.Time and (v206.Time <= p204 and p205 < v206.Time) then
            local v208 = tonumber(deserialize(v206.Value, "number")) or 0;

            if v208 > 0 then
                instance:Emit(v208);
            end;

            p203._firedEmitIdx.Emit = i;
            v207 = i;
        else
            if v206.Time and p204 < v206.Time then
                break;
            end;

            v207 = i;
        end;
    end;
end;

local function scaleCFrameOffset(p209, p210: number) -- Line: 856
    if p210 == 1 then
        return p209;
    end;

    return CFrame.fromMatrix(p209.Position * p210, p209.XVector, p209.YVector, p209.ZVector);
end;

local function scaleNumberSequence(p211: userdata, p212: number) -- Line: 862
    if p212 == 1 then
        return p211;
    end;

    local Keypoints = p211.Keypoints;
    local table_create_ret = table.create(#Keypoints);

    for i, v in ipairs(Keypoints) do
        table_create_ret[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p212);
    end;

    return NumberSequence.new(table_create_ret);
end;

local function scaleNumberSequenceStatic(p213: userdata, p214: number) -- Line: 872
    -- upvalues: scaleNumberSequence (copy)
    return scaleNumberSequence(p213, p214);
end;

local function isEffect(p215: userdata) -- Line: 877
    return p215:IsA("ColorCorrectionEffect") or (p215:IsA("BloomEffect") or p215:IsA("BlurEffect") or (p215:IsA("DepthOfFieldEffect") or p215:IsA("SunRaysEffect")));
end;

local function getScreenGuiRoot(p216: userdata) -- Line: 882
    while p216 and (p216 ~= game and p216.Parent) do
        if p216:IsA("ScreenGui") then
            return p216;
        end;

        p216 = p216.Parent;
    end;

    return nil;
end;

local function buildPath(p217: userdata, p218: userdata) -- Line: 891
    local v219 = {};

    while p218 and p218 ~= p217 do
        table.insert(v219, 1, p218.Name);
        p218 = p218.Parent;
    end;

    return v219;
end;

local function followPath(p220: userdata, p221: table) -- Line: 901
    for _, v in ipairs(p221) do
        p220 = p220:FindFirstChild(v);

        if not p220 then
            return nil;
        end;
    end;

    return p220;
end;

local function updateTinyHide(u222: userdata, p223: table, p224: table) -- Line: 917
    -- upvalues: findMeshChild (copy)
    local Size = u222.Size;
    local v225 = findMeshChild(u222);

    if v225 then
        local Scale = v225.Scale;
        Size = Vector3.new(Size.X * Scale.X, Size.Y * Scale.Y, Size.Z * Scale.Z);
    end;

    local v226 = 0;

    if Size.X < 0.02 then
        v226 = v226 + 1;
    end;

    if Size.Y < 0.02 then
        v226 = v226 + 1;
    end;

    if Size.Z < 0.02 then
        v226 = v226 + 1;
    end;

    if v226 >= 2 then
        if p223[u222] == nil then
            p223[u222] = u222.Transparency;
        end;

        if u222.Transparency ~= 1 then
            u222.Transparency = 1;
        end;

        for _, child in ipairs(u222:GetChildren()) do
            if child:IsA("Highlight") then
                if p224[child] == nil then
                    p224[child] = child.Enabled;
                end;

                if child.Enabled then
                    child.Enabled = false;
                end;
            end;
        end;

        return;
    end;

    local u227 = p223[u222];

    if u227 ~= nil then
        pcall(function() -- Line: 947
            -- upvalues: u222 (copy), u227 (copy)
            u222.Transparency = u227;
        end);
        p223[u222] = nil;
    end;

    for _, child in ipairs(u222:GetChildren()) do
        if child:IsA("Highlight") then
            local u228 = p224[child];

            if u228 ~= nil then
                pcall(function() -- Line: 957
                    -- upvalues: child (copy), u228 (copy)
                    child.Enabled = u228;
                end);
                p224[child] = nil;
            end;
        end;
    end;
end;

function u1.new(p229: userdata) -- Line: 966
    -- upvalues: u1 (copy), collectTracks (copy), HttpService (copy)
    local v230;

    if p229 then
        v230 = p229:IsA("Model");
    else
        v230 = p229;
    end;

    assert(v230, "MeshEmitterPlayer.new expects a Model");
    local v231 = setmetatable({}, u1);
    v231.Model = p229;
    v231.Primary = p229.PrimaryPart;
    v231.AnchorCFrame = v231.Primary and v231.Primary.CFrame or CFrame.new();
    v231.FPS = 60;
    v231.Speed = 1;
    v231.Scale = 1;
    v231.Looping = false;
    v231._tracks = collectTracks(p229);
    v231._running = false;
    v231._paused = false;
    v231._t = 0;
    v231._lastT = 0;
    v231._len = 0;
    v231._conn = nil;
    v231._onCompleted = {};
    v231._onEvent = {};
    v231._named = {};
    v231._events = {};
    v231._eventIdx = 0;
    v231._Offsets = {};
    v231._offsetsByName = {};
    v231._userEvents = {};
    v231._userEvtIdx = 0;
    v231._tracksByInstance = {};
    v231._externalById = {};
    v231._externalByName = {};

    for _, v in ipairs(v231._tracks) do
        if v._isExternal then
            local v232 = v._externalId or "";

            if v232 ~= "" then
                v231._externalById[v232] = v;
            end;

            local _externalName = v._externalName;

            if _externalName and _externalName ~= "" then
                v231._externalByName[_externalName] = v231._externalByName[_externalName] or {};
                table.insert(v231._externalByName[_externalName], v);
            end;
        elseif v.instance then
            v231._tracksByInstance[v.instance] = v;
        end;
    end;

    v231._origPartSize = {};
    v231._origMeshScale = {};
    v231._origParticleSize = {};

    for _, descendant in ipairs(p229:GetDescendants()) do
        if descendant:IsA("BasePart") then
            v231._origPartSize[descendant] = descendant.Size;

            for _, child in ipairs(descendant:GetChildren()) do
                if child:IsA("SpecialMesh") then
                    v231._origMeshScale[child] = child.Scale;
                end;
            end;
        elseif descendant:IsA("ParticleEmitter") then
            v231._origParticleSize[descendant] = descendant.Size;
        end;
    end;

    v231._lastAppliedStaticScale = 1;

    for _, v in ipairs(v231._tracks) do
        for _, v2 in pairs(v.tracks) do
            local v233 = v2.keys[#v2.keys];

            if v233 and (v233.Time and v233.Time > v231._len) then
                v231._len = v233.Time;
            end;
        end;
    end;

    local Attribute = p229:GetAttribute("MeshEmitterEvents");

    if Attribute then
        local success, result = pcall(function() -- Line: 1045
            -- upvalues: HttpService (ref), Attribute (copy)
            return HttpService:JSONDecode(Attribute);
        end);

        if success and type(result) == "table" then
            table.sort(result, function(p234, p235) -- Line: 1047
                return (p234.Time or 0) < (p235.Time or 0);
            end);
            v231._events = result;
        end;
    end;

    v231._spawnedVisuals = false;
    v231._addedLighting = false;
    v231._lightingTarget = nil;
    v231._timeStopped = false;
    v231._liveEffects = {};
    v231._liveGuis = {};
    v231._uiRoots = {};
    v231._modelTransparencyCache = {};
    v231._tinyPartCache = {};
    v231._tinyHighlightCache = {};
    v231._tinyCandidates = {};

    return v231;
end;

function u1.AssignExternal(u236: table, p237: string, p238: userdata?, p239: table?) -- Line: 1099
    -- upvalues: resolveOrCreateUnder (copy), resolvePathUnder (copy)
    local v240 = tostring(p237 or "");

    if v240 == "" then
        return u236;
    end;

    local u241;

    if p239 and #p239 > 0 then
        u241 = {};

        for _, v in ipairs(p239) do
            u241[v] = true;
        end;
    else
        u241 = nil;
    end;

    local function splitTrackByFilter(p242: table, p243: table) -- Line: 1115
        local v244 = {};
        local v245 = {};

        for i, v in pairs(p242.tracks) do
            if p243[i] then
                v244[i] = v;
                v245[i] = p242._cache[i];
                p242.tracks[i] = nil;
                p242._cache[i] = nil;
            end;
        end;

        local v246 = {
            instance = nil,
            _swapOrig = nil,
            _isExternal = true,
            groupType = p242.groupType,
            tracks = v244,
            _cache = v245,
            _firedEmitIdx = {}
        };
        local v247;

        if p242._externalId then
            v247 = p242._externalId .. ":filtered" or nil;
        else
            v247 = nil;
        end;

        v246._externalId = v247;
        v246._externalName = p242._externalName;
        v246._externalClass = p242._externalClass;
        v246._externalPathNames = p242._externalPathNames;
        v246._externalPathTypes = p242._externalPathTypes;

        return v246;
    end;

    local function bindTrack(p248: table, p249: userdata) -- Line: 1148
        -- upvalues: u241 (ref), splitTrackByFilter (copy), u236 (copy)
        if not u241 then
            p248.instance = p249;
            u236._tracksByInstance[p249] = p248;

            return;
        end;

        local v250 = false;

        for i, _ in pairs(p248.tracks) do
            if u241[i] then
                v250 = true;
                break;
            end;
        end;

        if not v250 then
            return;
        end;

        local v251 = splitTrackByFilter(p248, u241);
        v251.instance = p249;
        table.insert(u236._tracks, v251);
        u236._tracksByInstance[p249] = v251;
    end;

    local function unbindTrack(p252: table) -- Line: 1169
        -- upvalues: u236 (copy)
        if p252.instance then
            u236._tracksByInstance[p252.instance] = nil;
        end;

        p252.instance = nil;
    end;

    if string.lower(v240) ~= "lighting" then
        local v253 = {};

        for _, v in ipairs(u236._tracks) do
            if v._isExternal and v.groupType == v240 then
                table.insert(v253, v);
            end;
        end;

        if #v253 > 0 then
            if p238 == nil then
                for _, v in ipairs(v253) do
                    if v.instance then
                        u236._tracksByInstance[v.instance] = nil;
                    end;

                    v.instance = nil;
                end;

                return u236;
            end;

            for _, v in ipairs(v253) do
                if u241 then
                    bindTrack(v, p238);
                else
                    local v254 = resolvePathUnder(p238, v240, v._externalPathNames, v._externalPathTypes);

                    if v254 then
                        bindTrack(v, v254);
                    end;
                end;
            end;

            u236:_evalAndApplyAt(u236._t, u236._t);

            return u236;
        end;

        local v255 = u236._externalById[v240];

        if not v255 then
            local v256 = u236._externalByName[v240];

            if v256 and #v256 > 0 then
                v255 = v256[1];
            end;
        end;

        if v255 then
            if p238 ~= nil then
                bindTrack(v255, p238);

                return u236;
            end;

            if v255.instance then
                u236._tracksByInstance[v255.instance] = nil;
            end;

            v255.instance = nil;

            return u236;
        end;

        local v257 = {};
        local v258 = {};
        local v259 = {};

        for _, v in ipairs(u236._tracks) do
            if v._isExternal then
                local groupType = v.groupType;

                if groupType and (groupType ~= "External" and not v257[groupType]) then
                    v257[groupType] = true;
                    table.insert(v258, groupType);
                end;
            end;
        end;

        for i, _ in pairs(u236._externalById) do
            table.insert(v259, i);
        end;

        warn(("[MeshEmitterPlayer] AssignExternal: no external track found for key \'%s\'. Available groups: [%s]. Available IDs: [%s]"):format(v240, table.concat(v258, ", "), #v259 > 5 and tostring(#v259) .. " entries" or table.concat(v259, ", ")));

        return u236;
    end;

    local function isLightingExternal(p260: table) -- Line: 1179
        if p260.groupType and string.lower((tostring(p260.groupType))) == "lighting" then
            return true;
        end;

        if p260._externalId and string.find(string.lower((tostring(p260._externalId))), "lighting", 1, true) then
            return true;
        end;

        if p260._externalPathNames then
            for _, v in ipairs(p260._externalPathNames) do
                if string.lower((tostring(v))) == "lighting" then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    if p238 == nil then
        for _, v in ipairs(u236._tracks) do
            if v._isExternal and isLightingExternal(v) then
                if v.instance then
                    u236._tracksByInstance[v.instance] = nil;
                end;

                v.instance = nil;
            end;
        end;

        return u236;
    end;

    local u261 = {
        Ambient = true,
        OutdoorAmbient = true,
        FogColor = true,
        ColorShift_Top = true,
        ColorShift_Bottom = true,
        Brightness = true,
        ClockTime = true,
        FogStart = true,
        FogEnd = true,
        GeographicLatitude = true,
        ExposureCompensation = true,
        EnvironmentDiffuseScale = true,
        EnvironmentSpecularScale = true,
        ShadowSoftness = true,
        GlobalShadows = true
    };

    local function wantsLightingService(p262: table) -- Line: 1226
        -- upvalues: u261 (copy)
        for i, _ in pairs(p262.tracks) do
            if u261[i] then
                return true;
            end;
        end;

        return false;
    end;

    u236._lightingTarget = p238;

    for _, v in ipairs(u236._tracks) do
        if v._isExternal and isLightingExternal(v) then
            local v263 = v;
            local v264 = false;

            for i, _ in pairs(v.tracks) do
                if u261[i] then
                    v264 = true;
                    break;
                end;
            end;

            local v265;

            if v264 then
                v265 = p238;
            else
                v265 = resolveOrCreateUnder(p238, v263._externalPathNames, v263._externalPathTypes, false);
            end;

            if v265 then
                bindTrack(v263, v265);
            end;
        end;
    end;

    u236:_evalAndApplyAt(u236._t, u236._t);

    return u236;
end;

function u1.AssignExternalByName(p266: table, p267: string, p268: userdata?, p269: table?) -- Line: 1345
    return p266:AssignExternal(p267, p268, p269);
end;

function u1.AssignAllExternalByClass(p270: table, p271: string, u272: function) -- Line: 1349
    for _, v in ipairs(p270._tracks) do
        if v._isExternal and v._externalClass == p271 then
            local u273 = {
                Id = v._externalId or "",
                Name = v._externalName,
                ClassName = v._externalClass,
                GroupType = v.groupType,
                Tracks = {}
            };
            local success, result = pcall(function() -- Line: 1359
                -- upvalues: u272 (copy), u273 (copy)
                return u272(u273);
            end);

            if success and (result and typeof(result) == "Instance") then
                v.instance = result;
                p270._tracksByInstance[result] = v;
            end;
        end;
    end;

    return p270;
end;

function u1.IgnoreProperty(p274: table, p275: any, p276: string) -- Line: 1374
    local v277 = tostring(p276 or "");

    if v277 == "" then
        return p274;
    end;

    for _, v in ipairs(p274._tracks) do
        local v278;

        if typeof(p275) == "Instance" then
            v278 = v.instance == p275;
        else
            local v279 = tostring(p275);
            v278 = v.instance ~= nil and v.instance.Name == v279 and true or v._externalName == v279;
        end;

        if v278 then
            v.tracks[v277] = nil;
            v._cache[v277] = nil;
            v._firedEmitIdx[v277] = nil;
        end;
    end;

    return p274;
end;

function u1.RedirectProperty(p280: table, p281: any, p282: string, p283: userdata) -- Line: 1399
    local v284 = tostring(p282 or "");

    if v284 == "" or typeof(p283) ~= "Instance" then
        return p280;
    end;

    local v285 = {};

    for _, v in ipairs(p280._tracks) do
        local v286;

        if typeof(p281) == "Instance" then
            v286 = v.instance == p281;
        else
            local v287 = tostring(p281);
            v286 = v.instance ~= nil and v.instance.Name == v287 and true or v._externalName == v287;
        end;

        if v286 and v.tracks[v284] then
            local v288 = {
                _swapOrig = nil,
                _externalId = nil,
                _externalName = nil,
                _externalClass = nil,
                _externalPathNames = nil,
                _externalPathTypes = nil,
                instance = p283,
                groupType = v.groupType,
                tracks = {
                    [v284] = v.tracks[v284]
                },
                _cache = {
                    [v284] = v._cache[v284]
                },
                _firedEmitIdx = {},
                _isExternal = v._isExternal
            };
            v.tracks[v284] = nil;
            v._cache[v284] = nil;
            v._firedEmitIdx[v284] = nil;
            table.insert(v285, v288);
        end;
    end;

    for _, v in ipairs(v285) do
        table.insert(p280._tracks, v);
        p280._tracksByInstance[p283] = v;
    end;

    return p280;
end;

function u1.SetAnchor(p289: table, p290) -- Line: 1440
    p289.AnchorCFrame = p290;

    return p289;
end;

function u1.GetAnchor(p291) -- Line: 1441
    return p291.AnchorCFrame;
end;

function u1.SetSpeed(p292: table, p293: number) -- Line: 1442
    p292.Speed = math.max(0, p293 or 1);

    return p292;
end;

function u1.SetScale(p294: table, p295: number) -- Line: 1443
    p294.Scale = math.max(0, p295 or 1);
    p294:_applyStaticScaleIfNeeded(true);

    return p294;
end;

function u1.GetScale(p296) -- Line: 1444
    return p296.Scale;
end;

function u1.OnCompleted(p297: table, p298: function) -- Line: 1445
    table.insert(p297._onCompleted, p298);

    return p297;
end;

function u1.OnEvent(p299: table, p300: function) -- Line: 1446
    table.insert(p299._onEvent, p300);

    return p299;
end;

function u1.Bind(p301: table, p302: string, p303: function) -- Line: 1447
    p301._named[p302] = p301._named[p302] or {};
    table.insert(p301._named[p302], p303);

    return p301;
end;

function u1.GetTime(p304) -- Line: 1450
    return p304._t;
end;

function u1.GetLength(p305) -- Line: 1451
    return p305._len;
end;

function u1.IsPlaying(p306) -- Line: 1452
    return p306._running and not p306._paused;
end;

function u1.IsPaused(p307) -- Line: 1453
    return p307._paused;
end;

function u1.SetLooping(p308: table, p309: boolean) -- Line: 1454
    p308.Looping = p309;

    return p308;
end;

function u1.AddTimeEvent(p310: table, p311: function, p312: number) -- Line: 1457
    local v313 = {
        Time = math.max(0, p312),
        Callback = p311
    };
    local v314 = false;

    for i = 1, #p310._userEvents do
        if v313.Time < p310._userEvents[i].Time then
            table.insert(p310._userEvents, i, v313);
            v314 = true;
            break;
        end;

        local _ = i;
    end;

    if not v314 then
        table.insert(p310._userEvents, v313);
    end;

    if v313.Time <= p310._t then
        p310._userEvtIdx = p310._userEvtIdx + 1;
    end;

    return p310;
end;

function u1.AddFrameEvent(p315: table, p316: function, p317: number) -- Line: 1468
    return p315:AddTimeEvent(p316, (p317 or 0) / (p315.FPS > 0 and (p315.FPS or 60) or 60));
end;

function u1.AddOffset(p318, p319) -- Line: 1474
    table.insert(p318._Offsets, p319);
    p318:_rebuildOffsetIndex();
end;

function u1._rebuildOffsetIndex(p320) -- Line: 1481
    local v321 = {};

    for _, v in pairs(p320._Offsets) do
        if v.Parts and v.Anchor then
            local v322 = v;

            for _, v2 in pairs(v.Parts) do
                v321[v2] = v322.Anchor;
            end;
        end;
    end;

    p320._offsetsByName = v321;
end;

function u1.AddFrameNamedEvent(p323: table, p324: string, p325: number, p326: string?) -- Line: 1493
    local v327 = {
        Kind = "User",
        Time = (p325 or 0) / (p323.FPS > 0 and (p323.FPS or 60) or 60),
        String = p324 .. (p326 and ": " .. p326 or "")
    };
    local v328 = false;

    for i = 1, #p323._events do
        if v327.Time < p323._events[i].Time then
            table.insert(p323._events, i, v327);
            v328 = true;
            break;
        end;

        local _ = i;
    end;

    if not v328 then
        table.insert(p323._events, v327);
    end;

    if v327.Time <= p323._t then
        p323._eventIdx = p323._eventIdx + 1;
    end;

    return p323;
end;

function u1._fireEvent(p329, p330) -- Line: 1506
    -- upvalues: parseParams (copy)
    for _, v in ipairs(p329._onEvent) do
        task.spawn(v, p330, p329);
    end;

    local v331 = tostring(p330.String or "");
    local string_find_ret = string.find(v331, ":", 1, true);
    local v332;

    if string_find_ret and string_find_ret > 1 then
        v332 = string.sub(v331, 1, string_find_ret - 1):gsub("^%s+", ""):gsub("%s+$", "");
        v331 = string.sub(v331, string_find_ret + 1):gsub("^%s+", ""):gsub("%s+$", "");
    else
        v332 = nil;
    end;

    if v332 and p329._named[v332] then
        local v333 = {
            Time = p330.Time,
            Name = v332,
            Payload = v331,
            Params = parseParams(v331 or ""),
            Kind = p330.Kind,
            String = p330.String
        };

        for _, v in ipairs(p329._named[v332]) do
            task.spawn(v, v333, p329);
        end;
    end;
end;

function u1._applyStaticScaleIfNeeded(u334: table, p335: boolean?) -- Line: 1519
    -- upvalues: scaleNumberSequence (copy)
    if not p335 and u334._lastAppliedStaticScale == u334.Scale then
        return;
    end;

    local Scale = u334.Scale;

    local function hasTrack(p336: userdata, p337: string) -- Line: 1522
        -- upvalues: u334 (copy)
        local v338 = u334._tracksByInstance[p336];
        local v339;

        if v338 == nil or v338.tracks[p337] == nil then
            v339 = false;
        else
            v339 = #v338.tracks[p337].keys > 0;
        end;

        return v339;
    end;

    for i, v in pairs(u334._origPartSize) do
        if i.Parent then
            local v340 = u334._tracksByInstance[i];
            local v341;

            if v340 == nil or v340.tracks.Size == nil then
                v341 = false;
            else
                v341 = #v340.tracks.Size.keys > 0;
            end;

            if not v341 then
                i.Size = v * Scale;
                u334._tinyCandidates[i] = true;
            end;
        end;

        local v342 = i;

        for _, child in ipairs(i:GetChildren()) do
            if child:IsA("SpecialMesh") then
                local v343 = u334._origMeshScale[child];

                if v343 and child.Parent then
                    local v344 = u334._tracksByInstance[child];
                    local v345;

                    if v344 == nil or v344.tracks.Scale == nil then
                        v345 = false;
                    else
                        v345 = #v344.tracks.Scale.keys > 0;
                    end;

                    if not v345 then
                        child.Scale = v343 * Scale;
                        u334._tinyCandidates[v342] = true;
                    end;
                end;
            end;
        end;
    end;

    for i, v in pairs(u334._origParticleSize) do
        if i.Parent then
            local v346 = u334._tracksByInstance[i];
            local v347;

            if v346 == nil or v346.tracks.Size == nil then
                v347 = false;
            else
                v347 = #v346.tracks.Size.keys > 0;
            end;

            if not v347 then
                i.Size = scaleNumberSequence(v, Scale);
            end;
        end;
    end;

    u334._lastAppliedStaticScale = Scale;
end;

local function applyProperty(u348: userdata, u349: string, u350: any, p351, p352: number, p353: table?, p354: table?) -- Line: 1549
    -- upvalues: scaleNumberSequence (copy)
    if u349 == "CFrame" and typeof(u350) == "CFrame" then
        if p352 ~= 1 then
            u350 = CFrame.fromMatrix(u350.Position * p352, u350.XVector, u350.YVector, u350.ZVector);
        end;

        local u355 = p351 * u350;

        if u348:IsA("BasePart") then
            u348.CFrame = u355;

            return;
        end;

        if u348:IsA("Attachment") then
            u348.WorldCFrame = u355;

            return;
        end;

        if u348:IsA("Model") then
            u348:PivotTo(u355);

            return;
        end;

        if u348:IsA("ValueBase") then
            pcall(function() -- Line: 1568
                -- upvalues: u348 (copy), u355 (copy)
                u348.Value = u355;
            end);
        end;

        return;
    end;

    if typeof(u350) == "Vector3" and (u349 == "Size" and u348:IsA("BasePart")) then
        u348[u349] = u350 * p352;

        if p354 then
            p354[u348] = true;
        end;

        return;
    end;

    if typeof(u350) == "Vector3" and (u349 == "Scale" and u348:IsA("DataModelMesh")) then
        u348.Scale = u350 * p352;

        if p354 and (u348.Parent and u348.Parent:IsA("BasePart")) then
            p354[u348.Parent] = true;
        end;

        return;
    end;

    if typeof(u350) == "Vector3" and (u349 == "Position" and u348:IsA("Attachment")) then
        u348[u349] = u350 * p352;

        return;
    end;

    if u348:IsA("ParticleEmitter") and (u349 == "Size" and typeof(u350) == "NumberSequence") then
        u348[u349] = scaleNumberSequence(u350, p352);

        return;
    end;

    if u348:IsA("Model") then
        if u349 == "Scale" then
            local v356 = nil;

            if typeof(u350) ~= "number" then
                if typeof(u350) == "NumberRange" then
                    u350 = u350.Max;
                elseif typeof(u350) == "Vector2" then
                    u350 = u350.Y;
                elseif typeof(u350) == "Vector3" then
                    u350 = u350.X;
                else
                    local v357 = tostring(u350);
                    u350 = tonumber(v357) or v356;
                end;
            end;

            if u350 ~= nil then
                u348:ScaleTo((math.clamp(u350, 0.0001, (1 / 0))));
            end;

            return;
        end;

        if u349 == "Transparency" then
            local v358 = typeof(u350) == "number" and u350 and u350 or 0;

            if not p353 then
                for _, descendant in u348:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant.Transparency = v358;
                    end;
                end;

                return;
            end;

            local v359 = p353[u348];

            if not v359 then
                v359 = {};

                for _, descendant in u348:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        v359[descendant] = descendant.Transparency;
                    end;
                end;

                p353[u348] = v359;
            end;

            for i, v in pairs(v359) do
                if i.Parent then
                    i.Transparency = v + (1 - v) * v358;
                end;
            end;

            return;
        end;
    end;

    if u348:IsA("Beam") or u348:IsA("Trail") then
        if u349 == "Color" then
            local v360 = nil;

            if typeof(u350) == "ColorSequence" then
                v360 = u350;
            elseif typeof(u350) == "Color3" then
                v360 = ColorSequence.new(u350);
            end;

            if v360 then
                u348.Color = v360;
            end;

            return;
        end;

        if u349 == "Transparency" then
            local v361 = nil;

            if typeof(u350) == "NumberSequence" then
                v361 = u350;
            elseif typeof(u350) == "number" then
                v361 = NumberSequence.new(u350);
            end;

            if v361 then
                u348.Transparency = v361;
            end;

            return;
        end;
    end;

    if u348:IsA("ValueBase") then
        pcall(function() -- Line: 1689
            -- upvalues: u348 (copy), u350 (copy)
            u348.Value = u350;
        end);

        return;
    end;

    pcall(function() -- Line: 1695
        -- upvalues: u348 (copy), u349 (copy), u350 (copy)
        u348[u349] = u350;
    end);
end;

function u1.StopTime(p362) -- Line: 1714
    p362._timeStopped = true;

    return p362;
end;

function u1.StartTime(p363) -- Line: 1721
    p363._timeStopped = false;

    return p363;
end;

function u1.AddLighting(u364) -- Line: 1726
    -- upvalues: resolveOrCreateUnder (copy), Lighting (copy), isEffect (copy), RunService (copy)
    if u364._addedLighting then
        return u364;
    end;

    u364._addedLighting = true;

    if u364._lightingTarget then
        for _, v in ipairs(u364._tracks) do
            if v._isExternal and (v.instance == nil and v._externalPathNames) then
                local v365 = v;
                local v366 = false;

                for _, v2 in ipairs(v._externalPathNames) do
                    if string.lower((tostring(v2))) == "lighting" then
                        v366 = true;
                        break;
                    end;
                end;

                if v366 then
                    local v367 = resolveOrCreateUnder(u364._lightingTarget, v365._externalPathNames, v365._externalPathTypes, true);

                    if v367 then
                        v365.instance = v367;
                        u364._tracksByInstance[v367] = v365;
                        table.insert(u364._liveEffects, v367);
                    end;
                end;
            end;
        end;
    end;

    for _, v in ipairs(u364._tracks) do
        local instance = v.instance;

        if instance and (instance:GetAttribute("GroupType") == "Lighting" and instance:IsDescendantOf(u364.Model)) then
            local v368;

            if (instance:GetAttribute("LightingTarget") or "Lighting") == "Terrain" then
                v368 = workspace:FindFirstChildOfClass("Terrain");
            else
                v368 = Lighting;
            end;

            if v368 then
                local success, result = pcall(function() -- Line: 1771
                    -- upvalues: instance (copy)
                    return instance:Clone();
                end);

                if success and result then
                    result.Parent = v368;
                    u364._tracksByInstance[v.instance] = nil;
                    v._swapOrig = v.instance;
                    v.instance = result;
                    u364._tracksByInstance[v.instance] = v;
                    table.insert(u364._liveEffects, result);
                end;
            end;
        end;
    end;

    for _, v in ipairs(u364._tracks) do
        local instance = v.instance;

        if instance and (isEffect(instance) and not (instance:GetAttribute("LightingTarget") or v._swapOrig)) then
            local success, result = pcall(function() -- Line: 1792
                -- upvalues: instance (copy)
                return instance:Clone();
            end);

            if success and result then
                local v369;

                if instance.Parent and (instance.Parent:IsA("Camera") and RunService:IsClient()) then
                    v369 = workspace.CurrentCamera;
                else
                    v369 = nil;
                end;

                if v369 then
                    result.Parent = v369;
                else
                    result.Parent = Lighting;
                end;

                u364._tracksByInstance[v.instance] = nil;
                v._swapOrig = v.instance;
                v.instance = result;
                u364._tracksByInstance[v.instance] = v;
                table.insert(u364._liveEffects, result);
            end;
        end;
    end;

    pcall(function() -- Line: 1811
        -- upvalues: u364 (copy)
        u364:_evalAndApplyAt(u364._t, u364._t);
    end);

    return u364;
end;

function u1._spawnRuntimeVisualsIfNeeded(p370) -- Line: 1815
    -- upvalues: getScreenGuiRoot (copy), RunService (copy), Players (copy), buildPath (copy), followPath (copy)
    if p370._spawnedVisuals then
        return;
    end;

    p370._spawnedVisuals = true;
    local v371 = {};

    for _, v in ipairs(p370._tracks) do
        local instance = v.instance;

        if instance and (instance.Parent and instance:IsA("GuiObject")) then
            local u372 = getScreenGuiRoot(instance);

            if u372 and (u372:IsDescendantOf(p370.Model) and not v371[u372]) then
                v371[u372] = true;
                local v373 = nil;

                if RunService:IsClient() then
                    local LocalPlayer = Players.LocalPlayer;

                    if LocalPlayer then
                        v373 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
                    end;
                end;

                local v374;

                if v373 then
                    v374 = v373;
                else
                    local v375;
                    v375, v374 = pcall(function() -- Line: 1838
                        return game:GetService("StarterGui");
                    end);

                    if not v375 then
                        v374 = v373;
                    end;
                end;

                if v374 then
                    local success, result = pcall(function() -- Line: 1843
                        -- upvalues: u372 (copy)
                        return u372:Clone();
                    end);

                    if success and result then
                        result.ResetOnSpawn = false;
                        result.Parent = v374;
                        table.insert(p370._liveGuis, result);
                        table.insert(p370._uiRoots, u372);

                        for _, v2 in ipairs(p370._tracks) do
                            local instance2 = v2.instance;

                            if instance2 and instance2:IsDescendantOf(u372) then
                                local v376 = followPath(result, (buildPath(u372, instance2)));

                                if v376 then
                                    p370._tracksByInstance[v2.instance] = nil;
                                    v2._swapOrig = v2.instance;
                                    v2.instance = v376;
                                    p370._tracksByInstance[v376] = v2;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

function u1._cleanupRuntimeVisuals(p377) -- Line: 1871
    for _, v in ipairs(p377._tracks) do
        if v._swapOrig then
            if v.instance then
                p377._tracksByInstance[v.instance] = nil;
            end;

            v.instance = v._swapOrig;
            p377._tracksByInstance[v.instance] = v;
            v._swapOrig = nil;
        end;
    end;

    for _, v in ipairs(p377._liveEffects) do
        if v and v.Parent then
            v:Destroy();
        end;
    end;

    p377._liveEffects = {};

    for _, v in ipairs(p377._liveGuis) do
        if v and v.Parent then
            v:Destroy();
        end;
    end;

    p377._liveGuis = {};
    p377._uiRoots = {};
    p377._spawnedVisuals = false;
    p377._addedLighting = false;
    p377._lightingTarget = nil;
    p377._timeStopped = false;
end;

function u1._processEmbeddedEvents(p378: table, p379: number, p380: number) -- Line: 1892
    local _events = p378._events;

    if #_events == 0 then
        return;
    end;

    local v381 = p378._eventIdx + 1;

    while v381 <= #_events do
        local v382 = _events[v381];
        local v383 = tonumber(v382.Time) or 0;

        if v383 <= p379 and p380 < v383 then
            p378:_fireEvent(v382);
            p378._eventIdx = v381;
            v381 = v381 + 1;
        else
            if p379 < v383 then
                return;
            end;

            if p378._eventIdx < v381 then
                p378._eventIdx = v381;
            end;

            v381 = v381 + 1;
        end;
    end;
end;

function u1._processUserEvents(p384: table, p385: number, p386: number) -- Line: 1908
    if #p384._userEvents == 0 then
        return;
    end;

    local v387 = p384._userEvtIdx + 1;

    while v387 <= #p384._userEvents do
        local v388 = p384._userEvents[v387];

        if v388.Time <= p385 and p386 < v388.Time then
            if typeof(v388.Callback) == "function" then
                task.spawn(v388.Callback, p384);
            end;

            p384._userEvtIdx = v387;
            v387 = v387 + 1;
        else
            if p385 < v388.Time then
                return;
            end;

            if p384._userEvtIdx < v387 then
                p384._userEvtIdx = v387;
            end;

            v387 = v387 + 1;
        end;
    end;
end;

function u1._evalAndApplyAt(p389: table, p390: number, p391: number) -- Line: 1926
    -- upvalues: processEmitBursts (copy), findSegment (copy), u119 (copy), easingFromNames (copy), expectTypeFor (copy), deserialize (copy), u146 (copy), applyProperty (copy), updateTinyHide (copy)
    p389:_applyStaticScaleIfNeeded(false);
    p389:_processEmbeddedEvents(p390, p391);
    p389:_processUserEvents(p390, p391);
    local _offsetsByName = p389._offsetsByName;

    for _, v in ipairs(p389._tracks) do
        local instance = v.instance;

        if instance and (instance.Parent or instance:IsA("ValueBase")) then
            processEmitBursts(v, p390, p391);
            local v392 = v;

            for i, v2 in pairs(v.tracks) do
                if i ~= "Emit" and (i ~= "ClockTime" or not p389._timeStopped) then
                    local v393, v394, v395, v396, v397 = findSegment(v2.keys, p390);

                    if v393 then
                        local Style = v395.Style;
                        local Direction = v395.Direction;
                        local v398 = (Style or "Linear") .. "|" .. (Direction or "In");
                        local v399 = u119[v398];

                        if not v399 then
                            v399 = easingFromNames(Style, Direction);
                            u119[v398] = v399;
                        end;

                        local v400 = v399(v397);
                        v392._cache[i] = v392._cache[i] or {};
                        local v401 = v392._cache[i];
                        local v402;

                        if v401[v393] == nil then
                            local v403 = expectTypeFor(instance, i);
                            v402 = deserialize(v395.Value, v403);
                            v401[v393] = v402;
                        else
                            v402 = v401[v393];
                        end;

                        local v404;

                        if v401[v394] == nil then
                            local v405 = expectTypeFor(instance, i);
                            v404 = deserialize(v396.Value, v405);
                            v401[v394] = v404;
                        else
                            v404 = v401[v394];
                        end;

                        local v406 = typeof(v402);

                        if v406 == "Instance" then
                            v406 = v402.ClassName;
                        end;

                        local v407 = typeof(v404);

                        if v407 == "Instance" then
                            v407 = v404.ClassName;
                        end;

                        if v406 == v407 then
                            local v408 = u146[v406];

                            if v408 then
                                v402 = v408(v402, v404, v400);
                            elseif v397 >= 1 then
                                v402 = v404 or v402;
                            end;
                        elseif v397 >= 1 then
                            v402 = v404 or v402;
                        end;

                        local v409 = _offsetsByName[instance.Name];
                        applyProperty(instance, i, v402, v409 and p389.AnchorCFrame * v409 or p389.AnchorCFrame, p389.Scale, p389._modelTransparencyCache, p389._tinyCandidates);
                    end;
                end;
            end;
        end;
    end;

    if next(p389._tinyCandidates) ~= nil then
        for i, _ in pairs(p389._tinyCandidates) do
            if i.Parent and i:IsA("BasePart") then
                updateTinyHide(i, p389._tinyPartCache, p389._tinyHighlightCache);
            end;
        end;
    end;
end;

function u1.Play(u410: table, p411: number?) -- Line: 2003
    -- upvalues: RunService (copy)
    if u410._running then
        u410._paused = false;

        return u410;
    end;

    if p411 ~= nil then
        u410:SetTime(p411);
    end;

    if not pcall(function() -- Line: 2007
        -- upvalues: u410 (copy)
        u410:_spawnRuntimeVisualsIfNeeded();
    end) then
        warn("[MeshEmitterPlayer] Visuals spawn skipped (non-fatal).");
    end;

    u410._running = true;
    u410._paused = false;
    u410._conn = RunService.Heartbeat:Connect(function(p412) -- Line: 2013
        -- upvalues: u410 (copy)
        if not u410._running or u410._paused then
            return;
        end;

        local _t = u410._t;
        u410._t = u410._t + p412 * u410.Speed;

        if u410._t >= u410._len then
            u410._t = u410._len;
        end;

        u410:_evalAndApplyAt(u410._t, _t);

        if u410._t >= u410._len then
            if u410.Looping then
                u410._t = 0;
                u410._lastT = 0;
                u410._eventIdx = 0;
                u410._userEvtIdx = 0;

                for _, v in ipairs(u410._tracks) do
                    local v413 = v;

                    for i, _ in pairs(v._firedEmitIdx) do
                        v413._firedEmitIdx[i] = 0;
                    end;
                end;

                for _, v in ipairs(u410._onCompleted) do
                    task.spawn(v);
                end;
            else
                u410:_cleanupRuntimeVisuals();
                u410:_restoreModelTransparencies();
                u410:_restoreTinyParts();
                u410._running = false;

                if u410._conn then
                    u410._conn:Disconnect();
                    u410._conn = nil;
                end;

                for _, v in ipairs(u410._onCompleted) do
                    task.spawn(v);
                end;
            end;
        end;

        u410._lastT = u410._t;
    end);

    return u410;
end;

function u1.Pause(p414) -- Line: 2049
    p414._paused = true;

    return p414;
end;

function u1._restoreModelTransparencies(p415) -- Line: 2052
    if not p415._modelTransparencyCache then
        return;
    end;

    for _, v in pairs(p415._modelTransparencyCache) do
        for i, v2 in pairs(v) do
            if i.Parent then
                pcall(function() -- Line: 2057
                    -- upvalues: i (copy), v2 (copy)
                    i.Transparency = v2;
                end);
            end;
        end;
    end;

    p415._modelTransparencyCache = {};
end;

function u1._restoreTinyParts(p416) -- Line: 2066
    if p416._tinyPartCache then
        for i, v in pairs(p416._tinyPartCache) do
            if i.Parent then
                pcall(function() -- Line: 2070
                    -- upvalues: i (copy), v (copy)
                    i.Transparency = v;
                end);
            end;
        end;

        p416._tinyPartCache = {};
    end;

    if p416._tinyHighlightCache then
        for i, v in pairs(p416._tinyHighlightCache) do
            if i.Parent then
                pcall(function() -- Line: 2078
                    -- upvalues: i (copy), v (copy)
                    i.Enabled = v;
                end);
            end;
        end;

        p416._tinyHighlightCache = {};
    end;

    p416._tinyCandidates = {};
end;

function u1.Stop(p417: table, p418: boolean?) -- Line: 2086
    p417._running = false;
    p417._paused = false;

    if p417._conn then
        p417._conn:Disconnect();
        p417._conn = nil;
    end;

    p417:_cleanupRuntimeVisuals();
    p417:_restoreModelTransparencies();
    p417:_restoreTinyParts();

    if p418 then
        p417._t = 0;
        p417._lastT = 0;
        p417._eventIdx = 0;
        p417._userEvtIdx = 0;
        p417:_applyStaticScaleIfNeeded(true);
        p417:_evalAndApplyAt(p417._t, 0);
    end;

    return p417;
end;

function u1.SetTime(p419: table, p420: number) -- Line: 2101
    local math_clamp_ret = math.clamp(p420, 0, p419._len);
    p419._lastT = math_clamp_ret;
    p419._t = math_clamp_ret;

    if #p419._events > 0 then
        local v421 = 0;

        for i, v in ipairs(p419._events) do
            if (v.Time or 0) > math_clamp_ret then
                break;
            end;

            v421 = i;
        end;

        p419._eventIdx = v421;
    end;

    if #p419._userEvents > 0 then
        local v422 = 0;

        for i, v in ipairs(p419._userEvents) do
            if (v.Time or 0) > math_clamp_ret then
                break;
            end;

            v422 = i;
        end;

        p419._userEvtIdx = v422;
    end;

    p419:_applyStaticScaleIfNeeded(false);
    p419:_evalAndApplyAt(p419._t, p419._t);

    return p419;
end;

u1.Seek = u1.SetTime;

function u1.Destroy(p423) -- Line: 2127
    p423:Stop();
    p423._tracks = {};
    p423._onCompleted = {};
    p423._onEvent = {};
    p423._named = {};
    p423._events = {};
    p423._userEvents = {};
    p423._tracksByInstance = {};
    p423._externalById = {};
    p423._externalByName = {};
    p423._origPartSize = {};
    p423._origMeshScale = {};
    p423._origParticleSize = {};
    p423._Offsets = {};
    p423._offsetsByName = {};
    p423._modelTransparencyCache = {};
    p423._tinyPartCache = {};
    p423._tinyHighlightCache = {};
    p423._tinyCandidates = {};
end;

return {
    new = function(p424: userdata) -- Line: 2149, Name: new
        -- upvalues: u1 (copy)
        return u1.new(p424);
    end
};