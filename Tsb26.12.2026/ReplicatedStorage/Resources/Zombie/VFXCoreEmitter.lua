-- ModuleScript: VFXCoreEmitter
-- Path: ReplicatedStorage/Resources/Zombie/VFXCoreEmitter

-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local u1 = {};
u1.__index = u1;

local function trim(p2: string) -- Line: 66
    return p2:gsub("^%s+", ""):gsub("%s+$", "");
end;

local function splitNums(p3: string) -- Line: 70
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

local function parseBoolean(p7: string) -- Line: 79
    return p7 == "true";
end;

local function parseParams(p8: string) -- Line: 83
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

local function parseExternalKeyPath(p14: string) -- Line: 110
    local v15 = {};
    local v16 = {};
    local v17 = tostring(p14 or "");

    if v17 ~= "" then
        local v18 = 1;
        local v19 = {};

        local function parseSeg(p20: string) -- Line: 114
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

local function resolveOrCreateUnder(p29: userdata, p30: table?, p31: table?, p32: boolean?) -- Line: 165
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
            v37, u36 = pcall(function() -- Line: 195
                -- upvalues: u35 (copy)
                return Instance.new(u35);
            end);

            if not (v37 and u36) then
                return nil;
            end;

            u36.Name = v34;
            u36.Parent = p29;
            pcall(function() -- Line: 207
                -- upvalues: u36 (copy)
                u36:SetAttribute("LightingTarget", "Lighting");
            end);
        end;

        p29 = u36;
        local _ = i;
    end;

    return p29;
end;

local function resolvePathUnder(p38: userdata, p39: string, p40: table?, p41: table?) -- Line: 221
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

local function toVector2(p46: table) -- Line: 271
    return Vector2.new(p46[1], p46[2]);
end;

local function toVector3(p47: table) -- Line: 272
    return Vector3.new(p47[1], p47[2], p47[3]);
end;

local function toColor3(p48: table) -- Line: 273
    return Color3.new(p48[1], p48[2], p48[3]);
end;

local function toUDim(p49: table) -- Line: 274
    return UDim.new(p49[1], p49[2]);
end;

local function toUDim2(p50: table) -- Line: 275
    return UDim2.new(p50[1], p50[2], p50[3], p50[4]);
end;

local function toCFrame(p51: table) -- Line: 276
    return CFrame.new(table.unpack(p51, 1, 12));
end;

local function toNumberRange(p52: table) -- Line: 277
    return NumberRange.new(p52[1], p52[2]);
end;

local function toNumberSequence(p53: table) -- Line: 279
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

local function toColorSequence(p59: table) -- Line: 291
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

local function expectTypeFor(p67: userdata, p68: string) -- Line: 324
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

local function deserialize(p69: string, p70: string?) -- Line: 473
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

local function typeofStr(p73) -- Line: 498
    local v74 = typeof(p73);

    if v74 == "Instance" then
        return p73.ClassName;
    end;

    return v74;
end;

local Enum_EasingStyle = Enum.EasingStyle;
local Enum_EasingDirection = Enum.EasingDirection;

local function easeInOut(u75: function) -- Line: 506
    return function(p76) -- Line: 507
        -- upvalues: u75 (copy)
        if p76 < 0.5 then
            return 0.5 * u75(p76 * 2);
        end;

        return 1 - 0.5 * u75((1 - p76) * 2);
    end;
end;

local function makeBack(u77: number) -- Line: 512
    return function(p78) -- Line: 512
        -- upvalues: u77 (copy)
        return p78 * p78 * ((u77 + 1) * p78 - u77);
    end;
end;

local function makeElastic(u79: number, u80: number) -- Line: 513
    return function(p81) -- Line: 514
        -- upvalues: u80 (copy), u79 (copy)
        if p81 == 0 or p81 == 1 then
            return p81;
        end;

        return -2 ^ (10 * (p81 - 1)) * math.sin((p81 - 1 - u80) * 6.283185307179586 / u79);
    end;
end;

local function bounceOut(p82: number) -- Line: 519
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
    [Enum_EasingStyle.Linear] = function(p86) -- Line: 528
        return p86;
    end,

    [Enum_EasingStyle.Sine] = function(p87) -- Line: 529
        return 1 - math.cos(p87 * 3.141592653589793 / 2);
    end,

    [Enum_EasingStyle.Quad] = function(p88) -- Line: 530
        return p88 * p88;
    end,

    [Enum_EasingStyle.Cubic] = function(p89) -- Line: 531
        return p89 * p89 * p89;
    end,

    [Enum_EasingStyle.Quart] = function(p90) -- Line: 532
        return p90 * p90 * p90 * p90;
    end,

    [Enum_EasingStyle.Quint] = function(p91) -- Line: 533
        return p91 * p91 * p91 * p91 * p91;
    end,

    [Enum_EasingStyle.Exponential] = function(p92) -- Line: 534
        return p92 == 0 and 0 or 2 ^ (10 * p92 - 10);
    end,

    [Enum_EasingStyle.Circular] = function(p93) -- Line: 535
        return 1 - math.sqrt(1 - p93 * p93);
    end
};
local u95 = 1.70158;

u94[Enum_EasingStyle.Back] = function(p96) -- Line: 512
    -- upvalues: u95 (copy)
    return p96 * p96 * ((u95 + 1) * p96 - u95);
end;

u94[Enum_EasingStyle.Bounce] = function(p97: number) -- Line: 525, Name: bounceIn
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

u94[Enum_EasingStyle.Elastic] = function(p105) -- Line: 514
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

local function applyDirection(u108: function, p109: any) -- Line: 548
    -- upvalues: Enum_EasingDirection (copy)
    return p109 ~= Enum_EasingDirection.In and (p109 == Enum_EasingDirection.Out and function(p110) -- Line: 551
        -- upvalues: u108 (copy)
        return 1 - u108(1 - p110);
    end or function(p111) -- Line: 507
        -- upvalues: u108 (copy)
        if p111 < 0.5 then
            return 0.5 * u108(p111 * 2);
        end;

        return 1 - 0.5 * u108((1 - p111) * 2);
    end) or u108;
end;

local function easingFromNames(p112: string?, p113: string?) -- Line: 556
    -- upvalues: u106 (copy), Enum_EasingStyle (copy), u107 (copy), Enum_EasingDirection (copy), u94 (copy)
    if p112 == "None" then
        return function(p114) -- Line: 558
            return p114 >= 1 and 1 or 0;
        end;
    end;

    local v115 = u107[p113 or "In"] or Enum_EasingDirection.In;
    local u116 = u94[u106[p112 or "Linear"] or Enum_EasingStyle.Linear] or u94[Enum_EasingStyle.Linear];

    return v115 ~= Enum_EasingDirection.In and (v115 == Enum_EasingDirection.Out and function(p117) -- Line: 551
        -- upvalues: u116 (copy)
        return 1 - u116(1 - p117);
    end or function(p118) -- Line: 507
        -- upvalues: u116 (copy)
        if p118 < 0.5 then
            return 0.5 * u116(p118 * 2);
        end;

        return 1 - 0.5 * u116((1 - p118) * 2);
    end) or u116;
end;

local u119 = {};

local function getCachedEasing(p120: string?, p121: string?) -- Line: 569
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
    number = function(p125: any, p126: any, p127: number) -- Line: 580, Name: number
        return p125 + (p126 - p125) * p127;
    end,

    Vector2 = function(p128: any, p129: any, p130: number) -- Line: 581, Name: Vector2
        return p128 + (p129 - p128) * p130;
    end,

    Vector3 = function(p131: any, p132: any, p133: number) -- Line: 582, Name: Vector3
        return p131:Lerp(p132, p133);
    end,

    Color3 = function(p134: any, p135: any, p136: number) -- Line: 583, Name: Color3
        return p134:Lerp(p135, p136);
    end,

    UDim = function(p137: any, p138: any, p139: number) -- Line: 584, Name: UDim
        return UDim.new(p137.Scale + (p138.Scale - p137.Scale) * p139, (math.floor(p137.Offset + (p138.Offset - p137.Offset) * p139)));
    end,

    UDim2 = function(p140: any, p141: any, p142: number) -- Line: 590, Name: UDim2
        return UDim2.new(p140.X.Scale + (p141.X.Scale - p140.X.Scale) * p142, math.floor(p140.X.Offset + (p141.X.Offset - p140.X.Offset) * p142), p140.Y.Scale + (p141.Y.Scale - p140.Y.Scale) * p142, (math.floor(p140.Y.Offset + (p141.Y.Offset - p140.Y.Offset) * p142)));
    end,

    CFrame = function(p143: any, p144: any, p145: number) -- Line: 598, Name: CFrame
        return p143:Lerp(p144, p145);
    end
};

local function parseLerpSettings(p147) -- Line: 602
    if p147 == nil or p147 == false then
        return nil;
    end;

    local v148 = nil;
    local v149 = nil;
    local v150 = false;
    local v151 = nil;
    local v152 = nil;
    local v153 = nil;
    local v154 = nil;

    if typeof(p147) == "number" then
        v148 = p147;
    elseif typeof(p147) == "table" then
        v148 = p147.Alpha or p147.Lerp;

        if typeof(p147.Properties) == "table" and #p147.Properties > 0 then
            v149 = {};

            for _, v in ipairs(p147.Properties) do
                v149[v] = true;
            end;
        end;

        v150 = p147.BlendIn == true;
        v151 = p147.EndBlend;
        v152 = p147.BlendTime;
        v153 = p147.AlphaTo;
        v154 = p147.AlphaTime;
    end;

    if typeof(v148) ~= "number" or v148 >= 1 then
        return nil;
    end;

    local math_clamp_ret = math.clamp(v148, 0.001, 0.999);

    if typeof(v151) ~= "number" then
        local v155 = 0.016666666666666666 / -math.log(1 - math_clamp_ret) * 3;
        v151 = math.clamp(v155, 0.1, 1);
    end;

    local v156 = {
        alpha = math_clamp_ret,
        props = v149,
        blendIn = v150,
        endBlend = math.max(v151, 0)
    };

    if typeof(v152) ~= "number" or (v152 <= 0 or not v152) then
        v152 = nil;
    end;

    v156.blendTime = v152;
    local v157;

    if typeof(v153) == "number" then
        v157 = math.clamp(v153, 0.001, 1) or nil;
    else
        v157 = nil;
    end;

    v156.alphaTo = v157;
    v156.alphaTime = (typeof(v154) ~= "number" or (v154 <= 0 or not v154)) and 1 or v154;

    return v156;
end;

local function newLerpState() -- Line: 644
    return {
        boost = 1,
        live = false,
        values = {},
        clocks = {},
        started = {}
    };
end;

local function readCurrentValue(u158: userdata, u159: string) -- Line: 648
    local success, result = pcall(function() -- Line: 649
        -- upvalues: u159 (copy), u158 (copy)
        if u159 == "CFrame" then
            if u158:IsA("BasePart") then
                return u158.CFrame;
            end;

            if u158:IsA("Attachment") then
                return u158.WorldCFrame;
            end;

            if u158:IsA("Model") then
                return u158:GetPivot();
            end;
        end;

        if u158:IsA("ValueBase") then
            return u158.Value;
        end;

        return u158[u159];
    end);

    if success then
        return result;
    end;

    return nil;
end;

local function smoothExternal(p160: table?, u161: userdata, u162: string, p163: any) -- Line: 665
    -- upvalues: u146 (copy)
    if not p160 then
        return p163;
    end;

    local _lerp = p160._lerp;
    local _lerpState = p160._lerpState;

    if not (_lerp and _lerpState) then
        return p163;
    end;

    if _lerp.props and not _lerp.props[u162] then
        return p163;
    end;

    local v164 = typeof(p163);

    if v164 == "Instance" then
        v164 = p163.ClassName;
    end;

    local v165 = u146[v164];

    if not v165 then
        return p163;
    end;

    local os_clock_ret = os.clock();
    local v166 = _lerpState.values[u162];
    local v167;

    if v166 == nil and _lerp.blendIn then
        if not _lerpState.live then
            return nil;
        end;

        local v168;
        v168, v167 = pcall(function() -- Line: 649
            -- upvalues: u162 (copy), u161 (copy)
            if u162 == "CFrame" then
                if u161:IsA("BasePart") then
                    return u161.CFrame;
                end;

                if u161:IsA("Attachment") then
                    return u161.WorldCFrame;
                end;

                if u161:IsA("Model") then
                    return u161:GetPivot();
                end;
            end;

            if u161:IsA("ValueBase") then
                return u161.Value;
            end;

            return u161[u162];
        end);

        if not v168 then
            v167 = nil;
        end;

        if v167 == nil then
            v167 = v166;
        else
            local v169 = typeof(v167);

            if v169 == "Instance" then
                v169 = v167.ClassName;
            end;

            if v169 == v164 then
                _lerpState.clocks[u162] = os_clock_ret - 0.016666666666666666;
                _lerpState.started[u162] = os_clock_ret;
            else
                v167 = v166;
            end;
        end;
    else
        v167 = v166;
    end;

    if v167 ~= nil then
        local v170 = typeof(v167);

        if v170 == "Instance" then
            v170 = v167.ClassName;
        end;

        if v170 == v164 and _lerpState.boost < 1 then
            local math_clamp_ret = math.clamp(os_clock_ret - (_lerpState.clocks[u162] or os_clock_ret), 0, 0.25);
            _lerpState.clocks[u162] = os_clock_ret;
            local alpha = _lerp.alpha;

            if _lerp.alphaTo then
                local math_clamp_ret2 = math.clamp((os_clock_ret - (_lerpState.started[u162] or os_clock_ret)) / _lerp.alphaTime, 0, 1);
                alpha = alpha + (_lerp.alphaTo - alpha) * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
            end;

            local v171 = 1 - (1 - alpha) ^ (math_clamp_ret * 60);
            local boost = _lerpState.boost;
            local blendTime = _lerp.blendTime;
            local v172;

            if blendTime then
                local math_clamp_ret2 = math.clamp((os_clock_ret - (_lerpState.started[u162] or os_clock_ret) - blendTime * 0.5) / (blendTime * 0.5), 0, 1);
                v172 = math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2);

                if boost >= v172 then
                    v172 = boost;
                end;
            else
                v172 = boost;
            end;

            local v173 = v165(v167, p163, v171 + (1 - v171) * v172);
            _lerpState.values[u162] = v173;

            return v173;
        end;
    end;

    _lerpState.values[u162] = p163;
    _lerpState.clocks[u162] = os_clock_ret;

    if _lerpState.started[u162] == nil then
        _lerpState.started[u162] = os_clock_ret;
    end;

    return p163;
end;

local function findMeshChild(p174: userdata) -- Line: 720
    for _, child in ipairs(p174:GetChildren()) do
        if child:IsA("DataModelMesh") then
            return child;
        end;
    end;

    return nil;
end;

local function effectiveRenderedSize(p175: userdata) -- Line: 732
    -- upvalues: findMeshChild (copy)
    local Size = p175.Size;
    local v176 = findMeshChild(p175);

    if not v176 then
        return Size;
    end;

    local Scale = v176.Scale;

    return Vector3.new(Size.X * Scale.X, Size.Y * Scale.Y, Size.Z * Scale.Z);
end;

local function isTinySize(p177: vector) -- Line: 743
    local v178 = 0;

    if p177.X < 0.02 then
        v178 = v178 + 1;
    end;

    if p177.Y < 0.02 then
        v178 = v178 + 1;
    end;

    if p177.Z < 0.02 then
        v178 = v178 + 1;
    end;

    return v178 >= 2;
end;

local u179 = {};
local u180 = 0;

local function sortKeys(p181: table) -- Line: 755
    table.sort(p181, function(p182, p183) -- Line: 756
        return (p182.Time or 0) < (p183.Time or 0);
    end);
end;

local function decodeCached(u184: any, p185: function) -- Line: 759
    -- upvalues: u179 (copy), u180 (ref), HttpService (copy)
    if type(u184) ~= "string" then
        return nil;
    end;

    local v186 = u179[u184];

    if v186 ~= nil then
        return v186 or nil;
    end;

    if u180 >= 256 then
        table.clear(u179);
        u180 = 0;
    end;

    local success, result = pcall(function() -- Line: 767
        -- upvalues: HttpService (ref), u184 (copy)
        return HttpService:JSONDecode(u184);
    end);

    if success and type(result) == "table" then
        p185(result);
    else
        result = false;
    end;

    u179[u184] = result;
    u180 = u180 + 1;

    return result or nil;
end;

local function prepTrackMap(p187) -- Line: 778
    for _, v in pairs(p187) do
        if type(v) == "table" and #v > 0 then
            table.sort(v, function(p188, p189) -- Line: 756
                return (p188.Time or 0) < (p189.Time or 0);
            end);
        end;
    end;
end;

local function prepExternal(p190) -- Line: 784
    -- upvalues: prepTrackMap (copy)
    for i, v in pairs(p190) do
        local v191 = false;

        if type(i) == "string" and (type(v) == "table" and #v > 0) then
            local v192 = v[1];
            v191 = type(v192) == "table" and (v192.Tracks ~= nil or v192.InstanceNames ~= nil) and true or v191;
        end;

        if v191 then
            for _, v2 in ipairs(v) do
                if type(v2) == "table" and (type(v2.Tracks) == "table" and type(v2.InstanceNames) == "table") then
                    prepTrackMap(v2.Tracks);
                end;
            end;
        elseif type(i) == "string" and type(v) == "table" then
            prepTrackMap(v);
        end;
    end;
end;

local function prepEvents(p193) -- Line: 805
    table.sort(p193, function(p194, p195) -- Line: 806
        return (p194.Time or 0) < (p195.Time or 0);
    end);
end;

local function buildInstanceTrack(p196: userdata) -- Line: 809
    -- upvalues: decodeCached (copy), prepTrackMap (copy)
    local Attribute = p196:GetAttribute("MeshEmitter");

    if not Attribute then
        return nil;
    end;

    local v197 = decodeCached(Attribute, prepTrackMap);

    if type(v197) ~= "table" then
        return nil;
    end;

    local v198 = {};

    for i, v in pairs(v197) do
        if type(v) == "table" and #v > 0 then
            v198[i] = {
                property = i,
                keys = v
            };
        end;
    end;

    return {
        _swapOrig = nil,
        _isExternal = false,
        instance = p196,
        groupType = p196:GetAttribute("GroupType"),
        tracks = v198,
        _cache = {},
        _firedEmitIdx = {}
    };
end;

local function collectTracks(p199: userdata) -- Line: 833
    -- upvalues: buildInstanceTrack (copy), decodeCached (copy), prepExternal (copy), parseExternalKeyPath (copy)
    local v200 = {};

    for _, descendant in ipairs(p199:GetDescendants()) do
        if descendant:GetAttribute("MeshEmitter") then
            local v201 = buildInstanceTrack(descendant);

            if v201 then
                table.insert(v200, v201);
            end;
        end;
    end;

    local v202 = p199:GetAttribute("MeshEmitterExternalTracks") or p199:GetAttribute("MeshEmitterExternal");

    if v202 then
        local v203 = decodeCached(v202, prepExternal);

        if type(v203) == "table" then
            for i, v in pairs(v203) do
                local v204 = false;

                if type(i) == "string" and (type(v) == "table" and #v > 0) then
                    local v205 = v[1];
                    v204 = type(v205) == "table" and (v205.Tracks ~= nil or v205.InstanceNames ~= nil) and true or v204;
                end;

                if v204 then
                    local v206 = i;

                    for _, v2 in ipairs(v) do
                        if type(v2) == "table" then
                            local Tracks = v2.Tracks;
                            local InstanceNames = v2.InstanceNames;
                            local InstanceTypes = v2.InstanceTypes;

                            if type(Tracks) == "table" and type(InstanceNames) == "table" then
                                local v207 = {};

                                for i2, v3 in pairs(Tracks) do
                                    if type(v3) == "table" and #v3 > 0 then
                                        v207[i2] = {
                                            property = i2,
                                            keys = v3
                                        };
                                    end;
                                end;

                                if next(v207) ~= nil then
                                    local v208 = {};
                                    local v209 = {};
                                    local v210 = nil;
                                    local v211 = nil;

                                    for i2 = 1, #InstanceNames do
                                        local v212 = tostring(InstanceNames[i2]);
                                        table.insert(v208, v212);
                                        local v213 = type(InstanceTypes) ~= "table" and "" or tostring(InstanceTypes[i2] or "");
                                        table.insert(v209, v213);
                                        local _ = i2;
                                    end;

                                    if #v208 > 0 then
                                        v210 = v208[#v208];
                                    end;

                                    if #v209 > 0 and v209[#v209] ~= "" then
                                        v211 = v209[#v209];
                                    end;

                                    local v214 = ("GROUP:%s:%s"):format(v206, table.concat(v208, " > "));
                                    table.insert(v200, {
                                        instance = nil,
                                        _swapOrig = nil,
                                        _isExternal = true,
                                        groupType = v206,
                                        tracks = v207,
                                        _cache = {},
                                        _firedEmitIdx = {},
                                        _externalId = v214,
                                        _externalName = v210 or v214,
                                        _externalClass = v211,
                                        _externalPathNames = v208,
                                        _externalPathTypes = v209
                                    });
                                end;
                            end;
                        end;
                    end;
                elseif type(i) == "string" and type(v) == "table" then
                    local v215 = i;
                    local v216 = {};

                    for i2, v2 in pairs(v) do
                        if type(v2) == "table" and #v2 > 0 then
                            v216[i2] = {
                                property = i2,
                                keys = v2
                            };
                        end;
                    end;

                    if next(v216) ~= nil then
                        local v217, v218, v219, v220 = parseExternalKeyPath(v215);
                        table.insert(v200, {
                            instance = nil,
                            groupType = "External",
                            _swapOrig = nil,
                            _isExternal = true,
                            tracks = v216,
                            _cache = {},
                            _firedEmitIdx = {},
                            _externalId = v215,
                            _externalName = v219 or v215,
                            _externalClass = v220,
                            _externalPathNames = v217,
                            _externalPathTypes = v218
                        });
                    end;
                end;
            end;
        end;
    end;

    return v200;
end;

local function findSegment(p221: table, p222: number) -- Line: 957
    local v223 = #p221;

    if v223 ~= 0 then
        if p222 <= p221[1].Time then
            return 1, 1, p221[1], p221[1], 0;
        end;

        if p221[v223].Time <= p222 then
            return v223, v223, p221[v223], p221[v223], 1;
        end;

        local v224 = v223 - 1;
        local v225 = 1;

        while v225 < v224 do
            local v226 = v225 + math.floor((v224 - v225 + 1) / 2);

            if p221[v226].Time <= p222 then
                v225 = v226;
            else
                v224 = v226 - 1;
            end;
        end;

        local v227 = p221[v225];
        local v228 = p221[v225 + 1];
        local math_max_ret = math.max(1e-6, v228.Time - v227.Time);

        return v225, v225 + 1, v227, v228, (p222 - v227.Time) / math_max_ret;
    end;
end;

local function getCachedValue(p229: table, p230: number, p231: table, p232: string?, p233: userdata, p234: string) -- Line: 980
    -- upvalues: expectTypeFor (copy), deserialize (copy)
    if p229[p230] ~= nil then
        return p229[p230];
    end;

    local v235 = p232 or expectTypeFor(p233, p234);
    local v236 = deserialize(p231.Value, v235);
    p229[p230] = v236;

    return v236;
end;

local function processEmitBursts(p237: table, p238: number, p239: number) -- Line: 989
    -- upvalues: deserialize (copy)
    local instance = p237.instance;

    if not instance then
        return;
    end;

    local Emit = p237.tracks.Emit;

    if not (Emit and instance:IsA("ParticleEmitter")) then
        return;
    end;

    local keys = Emit.keys;

    for i = math.max(1, (p237._firedEmitIdx.Emit or 0) + 1), #keys do
        local v240 = keys[i];
        local v241;

        if v240.Time and (v240.Time <= p238 and p239 < v240.Time) then
            local v242 = tonumber(deserialize(v240.Value, "number")) or 0;

            if v242 > 0 then
                instance:Emit(v242);
            end;

            p237._firedEmitIdx.Emit = i;
            v241 = i;
        else
            if v240.Time and p238 < v240.Time then
                break;
            end;

            v241 = i;
        end;
    end;
end;

local function scaleCFrameOffset(p243, p244: number) -- Line: 1009
    if p244 == 1 then
        return p243;
    end;

    return CFrame.fromMatrix(p243.Position * p244, p243.XVector, p243.YVector, p243.ZVector);
end;

local function scaleNumberSequence(p245: userdata, p246: number) -- Line: 1015
    if p246 == 1 then
        return p245;
    end;

    local Keypoints = p245.Keypoints;
    local table_create_ret = table.create(#Keypoints);

    for i, v in ipairs(Keypoints) do
        table_create_ret[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p246);
    end;

    return NumberSequence.new(table_create_ret);
end;

local function scaleNumberSequenceStatic(p247: userdata, p248: number) -- Line: 1025
    -- upvalues: scaleNumberSequence (copy)
    return scaleNumberSequence(p247, p248);
end;

local function isEffect(p249: userdata) -- Line: 1030
    return p249:IsA("ColorCorrectionEffect") or (p249:IsA("BloomEffect") or p249:IsA("BlurEffect") or (p249:IsA("DepthOfFieldEffect") or p249:IsA("SunRaysEffect")));
end;

local function getScreenGuiRoot(p250: userdata) -- Line: 1035
    while p250 and (p250 ~= game and p250.Parent) do
        if p250:IsA("ScreenGui") then
            return p250;
        end;

        p250 = p250.Parent;
    end;

    return nil;
end;

local function buildPath(p251: userdata, p252: userdata) -- Line: 1044
    local v253 = {};

    while p252 and p252 ~= p251 do
        table.insert(v253, 1, p252.Name);
        p252 = p252.Parent;
    end;

    return v253;
end;

local function followPath(p254: userdata, p255: table) -- Line: 1054
    for _, v in ipairs(p255) do
        p254 = p254:FindFirstChild(v);

        if not p254 then
            return nil;
        end;
    end;

    return p254;
end;

local function meshChildCached(u256: userdata, u257: table, p258: table) -- Line: 1070
    -- upvalues: findMeshChild (copy)
    local v259 = u257[u256];

    if v259 ~= nil then
        if v259 == false then
            return nil;
        end;

        if v259.Parent == u256 then
            return v259;
        end;
    end;

    local v260 = findMeshChild(u256);
    u257[u256] = v260 or false;

    if not p258[u256] then
        p258[u256] = u256.ChildAdded:Connect(function() -- Line: 1079
            -- upvalues: u257 (copy), u256 (copy)
            u257[u256] = nil;
        end);
    end;

    return v260;
end;

local function updateTinyHide(u261: userdata, p262: table, p263: table, p264: table?, p265: table?) -- Line: 1086
    -- upvalues: meshChildCached (copy), findMeshChild (copy)
    local v266;

    if p264 and p265 then
        v266 = u261.Size;
        local v267 = meshChildCached(u261, p264, p265);

        if v267 then
            local Scale = v267.Scale;
            v266 = Vector3.new(v266.X * Scale.X, v266.Y * Scale.Y, v266.Z * Scale.Z);
        end;
    else
        v266 = u261.Size;
        local v268 = findMeshChild(u261);

        if v268 then
            local Scale = v268.Scale;
            v266 = Vector3.new(v266.X * Scale.X, v266.Y * Scale.Y, v266.Z * Scale.Z);
        end;
    end;

    local v269 = 0;

    if v266.X < 0.02 then
        v269 = v269 + 1;
    end;

    if v266.Y < 0.02 then
        v269 = v269 + 1;
    end;

    if v266.Z < 0.02 then
        v269 = v269 + 1;
    end;

    if v269 >= 2 then
        if p262[u261] == nil then
            p262[u261] = u261.Transparency;
        end;

        if u261.Transparency ~= 1 then
            u261.Transparency = 1;
        end;

        for _, child in ipairs(u261:GetChildren()) do
            if child:IsA("Highlight") then
                if p263[child] == nil then
                    p263[child] = child.Enabled;
                end;

                if child.Enabled then
                    child.Enabled = false;
                end;
            end;
        end;

        return;
    end;

    local u270 = p262[u261];

    if u270 ~= nil then
        pcall(function() -- Line: 1130
            -- upvalues: u261 (copy), u270 (copy)
            u261.Transparency = u270;
        end);
        p262[u261] = nil;
    end;

    if next(p263) ~= nil then
        for _, child in ipairs(u261:GetChildren()) do
            if child:IsA("Highlight") then
                local u271 = p263[child];

                if u271 ~= nil then
                    pcall(function() -- Line: 1141
                        -- upvalues: child (copy), u271 (copy)
                        child.Enabled = u271;
                    end);
                    p263[child] = nil;
                end;
            end;
        end;
    end;
end;

function u1.new(p272: userdata) -- Line: 1151
    -- upvalues: u1 (copy), collectTracks (copy), decodeCached (copy), prepEvents (copy)
    local v273;

    if p272 then
        v273 = p272:IsA("Model");
    else
        v273 = p272;
    end;

    assert(v273, "MeshEmitterPlayer.new expects a Model");
    local v274 = setmetatable({}, u1);
    v274.Model = p272;
    v274.Primary = p272.PrimaryPart;
    v274.AnchorCFrame = v274.Primary and v274.Primary.CFrame or CFrame.new();
    v274.FPS = 60;
    v274.Speed = 1;
    v274.Scale = 1;
    v274.Looping = false;
    v274._tracks = collectTracks(p272);
    v274._running = false;
    v274._paused = false;
    v274._t = 0;
    v274._lastT = 0;
    v274._len = 0;
    v274._conn = nil;
    v274._onCompleted = {};
    v274._onEvent = {};
    v274._named = {};
    v274._events = {};
    v274._eventIdx = 0;
    v274._Offsets = {};
    v274._offsetsByName = {};
    v274._userEvents = {};
    v274._userEvtIdx = 0;
    v274._tracksByInstance = {};
    v274._externalById = {};
    v274._externalByName = {};

    for _, v in ipairs(v274._tracks) do
        if v._isExternal then
            local v275 = v._externalId or "";

            if v275 ~= "" then
                v274._externalById[v275] = v;
            end;

            local _externalName = v._externalName;

            if _externalName and _externalName ~= "" then
                v274._externalByName[_externalName] = v274._externalByName[_externalName] or {};
                table.insert(v274._externalByName[_externalName], v);
            end;
        elseif v.instance then
            v274._tracksByInstance[v.instance] = v;
        end;
    end;

    v274._origPartSize = {};
    v274._origMeshScale = {};
    v274._origParticleSize = {};

    for _, descendant in ipairs(p272:GetDescendants()) do
        if descendant:IsA("BasePart") then
            v274._origPartSize[descendant] = descendant.Size;

            for _, child in ipairs(descendant:GetChildren()) do
                if child:IsA("SpecialMesh") then
                    v274._origMeshScale[child] = child.Scale;
                end;
            end;
        elseif descendant:IsA("ParticleEmitter") then
            v274._origParticleSize[descendant] = descendant.Size;
        end;
    end;

    v274._lastAppliedStaticScale = 1;

    for _, v in ipairs(v274._tracks) do
        for _, v2 in pairs(v.tracks) do
            local v276 = v2.keys[#v2.keys];

            if v276 and (v276.Time and v276.Time > v274._len) then
                v274._len = v276.Time;
            end;
        end;
    end;

    local Attribute = p272:GetAttribute("MeshEmitterEvents");

    if Attribute then
        local v277 = decodeCached(Attribute, prepEvents);

        if type(v277) == "table" then
            v274._events = table.clone(v277);
        end;
    end;

    v274._spawnedVisuals = false;
    v274._addedLighting = false;
    v274._lightingTarget = nil;
    v274._timeStopped = false;
    v274._liveEffects = {};
    v274._liveGuis = {};
    v274._uiRoots = {};
    v274._modelTransparencyCache = {};
    v274._tinyPartCache = {};
    v274._tinyHighlightCache = {};
    v274._tinyCandidates = {};

    return v274;
end;

function u1.AssignExternal(u278: table, p279: string, p280: userdata?, p281: table?, p282: any) -- Line: 1295
    -- upvalues: parseLerpSettings (copy), newLerpState (copy), resolveOrCreateUnder (copy), resolvePathUnder (copy)
    local v283 = tostring(p279 or "");

    if v283 == "" then
        return u278;
    end;

    local u284 = parseLerpSettings(p282);
    local u285;

    if p281 and #p281 > 0 then
        u285 = {};

        for _, v in ipairs(p281) do
            u285[v] = true;
        end;
    else
        u285 = nil;
    end;

    local function splitTrackByFilter(p286: table, p287: table) -- Line: 1312
        local v288 = {};
        local v289 = {};

        for i, v in pairs(p286.tracks) do
            if p287[i] then
                v288[i] = v;
                v289[i] = p286._cache[i];
                p286.tracks[i] = nil;
                p286._cache[i] = nil;
            end;
        end;

        local v290 = {
            instance = nil,
            _swapOrig = nil,
            _isExternal = true,
            _isSplit = true,
            groupType = p286.groupType,
            tracks = v288,
            _cache = v289,
            _firedEmitIdx = {}
        };
        local v291;

        if p286._externalId then
            v291 = p286._externalId .. ":filtered" or nil;
        else
            v291 = nil;
        end;

        v290._externalId = v291;
        v290._externalName = p286._externalName;
        v290._externalClass = p286._externalClass;
        v290._externalPathNames = p286._externalPathNames;
        v290._externalPathTypes = p286._externalPathTypes;

        return v290;
    end;

    local function bindTrack(p292: table, p293: userdata) -- Line: 1346
        -- upvalues: u285 (ref), u278 (copy), u284 (copy), newLerpState (ref), splitTrackByFilter (copy)
        if not u285 then
            p292.instance = p293;
            p292._lerp = u284;
            p292._lerpState = u284 and newLerpState() or nil;
            u278._tracksByInstance[p293] = p292;

            return;
        end;

        local v294 = false;
        local v295 = true;

        for i, _ in pairs(p292.tracks) do
            if u285[i] then
                v294 = true;
            else
                v295 = false;
            end;
        end;

        if not v294 then
            return;
        end;

        if p292._isSplit and v295 then
            if p292.instance and u278._tracksByInstance[p292.instance] == p292 then
                u278._tracksByInstance[p292.instance] = nil;
            end;

            p292.instance = p293;
            p292._lerp = u284;
            p292._lerpState = u284 and newLerpState() or nil;
            u278._tracksByInstance[p293] = p292;

            return;
        end;

        local v296 = splitTrackByFilter(p292, u285);
        v296.instance = p293;
        v296._lerp = u284;
        v296._lerpState = u284 and newLerpState() or nil;
        table.insert(u278._tracks, v296);
        u278._tracksByInstance[p293] = v296;
    end;

    local function unbindTrack(p297: table) -- Line: 1383
        -- upvalues: u278 (copy)
        if p297.instance then
            u278._tracksByInstance[p297.instance] = nil;
        end;

        p297.instance = nil;
        p297._lerp = nil;
        p297._lerpState = nil;
    end;

    if string.lower(v283) ~= "lighting" then
        local v298 = {};

        for _, v in ipairs(u278._tracks) do
            if v._isExternal and v.groupType == v283 then
                table.insert(v298, v);
            end;
        end;

        if #v298 > 0 then
            if p280 == nil then
                for _, v in ipairs(v298) do
                    if v.instance then
                        u278._tracksByInstance[v.instance] = nil;
                    end;

                    v.instance = nil;
                    v._lerp = nil;
                    v._lerpState = nil;
                end;

                return u278;
            end;

            for _, v in ipairs(v298) do
                if u285 then
                    bindTrack(v, p280);
                else
                    local v299 = resolvePathUnder(p280, v283, v._externalPathNames, v._externalPathTypes);

                    if v299 then
                        bindTrack(v, v299);
                    end;
                end;
            end;

            u278:_evalAndApplyAt(u278._t, u278._t);

            return u278;
        end;

        local v300 = u278._externalById[v283];

        if not v300 then
            local v301 = u278._externalByName[v283];

            if v301 and #v301 > 0 then
                v300 = v301[1];
            end;
        end;

        if v300 then
            if p280 ~= nil then
                bindTrack(v300, p280);

                return u278;
            end;

            if v300.instance then
                u278._tracksByInstance[v300.instance] = nil;
            end;

            v300.instance = nil;
            v300._lerp = nil;
            v300._lerpState = nil;

            return u278;
        end;

        local v302 = {};
        local v303 = {};
        local v304 = {};

        for _, v in ipairs(u278._tracks) do
            if v._isExternal then
                local groupType = v.groupType;

                if groupType and (groupType ~= "External" and not v302[groupType]) then
                    v302[groupType] = true;
                    table.insert(v303, groupType);
                end;
            end;
        end;

        for i, _ in pairs(u278._externalById) do
            table.insert(v304, i);
        end;

        warn(("[MeshEmitterPlayer] AssignExternal: no external track found for key \'%s\'. Available groups: [%s]. Available IDs: [%s]"):format(v283, table.concat(v303, ", "), #v304 > 5 and tostring(#v304) .. " entries" or table.concat(v304, ", ")));

        return u278;
    end;

    local function isLightingExternal(p305: table) -- Line: 1395
        if p305.groupType and string.lower((tostring(p305.groupType))) == "lighting" then
            return true;
        end;

        if p305._externalId and string.find(string.lower((tostring(p305._externalId))), "lighting", 1, true) then
            return true;
        end;

        if p305._externalPathNames then
            for _, v in ipairs(p305._externalPathNames) do
                if string.lower((tostring(v))) == "lighting" then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    if p280 == nil then
        for _, v in ipairs(u278._tracks) do
            if v._isExternal and isLightingExternal(v) then
                if v.instance then
                    u278._tracksByInstance[v.instance] = nil;
                end;

                v.instance = nil;
                v._lerp = nil;
                v._lerpState = nil;
            end;
        end;

        return u278;
    end;

    local u306 = {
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

    local function wantsLightingService(p307: table) -- Line: 1442
        -- upvalues: u306 (copy)
        for i, _ in pairs(p307.tracks) do
            if u306[i] then
                return true;
            end;
        end;

        return false;
    end;

    u278._lightingTarget = p280;

    for _, v in ipairs(u278._tracks) do
        if v._isExternal and isLightingExternal(v) then
            local v308 = v;
            local v309 = false;

            for i, _ in pairs(v.tracks) do
                if u306[i] then
                    v309 = true;
                    break;
                end;
            end;

            local v310;

            if v309 then
                v310 = p280;
            else
                v310 = resolveOrCreateUnder(p280, v308._externalPathNames, v308._externalPathTypes, false);
            end;

            if v310 then
                bindTrack(v308, v310);
            end;
        end;
    end;

    u278:_evalAndApplyAt(u278._t, u278._t);

    return u278;
end;

function u1.SampleExternal(p311: table, p312: string, p313: string, p314: number?) -- Line: 1566
    -- upvalues: findSegment (copy), deserialize (copy), u146 (copy), u119 (copy), easingFromNames (copy)
    local v315 = tostring(p312 or "");
    local math_clamp_ret = math.clamp(p314 or p311._t, 0, p311._len);
    local v316 = nil;

    for _, v in ipairs(p311._tracks) do
        if v._isExternal and (v.tracks[p313] and v.groupType == v315) then
            v316 = v;
            break;
        end;
    end;

    if not v316 then
        for _, v in ipairs(p311._tracks) do
            if v._isExternal and (v.tracks[p313] and (v._externalId == v315 or v._externalName == v315)) then
                v316 = v;
                break;
            end;
        end;
    end;

    if not v316 then
        return nil;
    end;

    local v317, v318, v319, v320, v321 = findSegment(v316.tracks[p313].keys, math_clamp_ret);

    if not v317 then
        return nil;
    end;

    local v322 = v316._sampleCache or {};
    v316._sampleCache = v322;
    local v323 = v322[p313] or {};
    v322[p313] = v323;
    local v324 = p313 == "CFrame" and "CFrame" or nil;
    local v325 = v323[v317];

    if v325 == nil then
        v325 = deserialize(v319.Value, v324);
        v323[v317] = v325;
    end;

    local v326 = v323[v318];

    if v326 == nil then
        v326 = deserialize(v320.Value, v324);
        v323[v318] = v326;
    end;

    local v327 = typeof(v325);

    if v327 == "Instance" then
        v327 = v325.ClassName;
    end;

    local v328 = typeof(v326);

    if v328 == "Instance" then
        v328 = v326.ClassName;
    end;

    if v327 == v328 then
        local v329 = u146[v327];
        local Style = v319.Style;
        local Direction = v319.Direction;
        local v330 = (Style or "Linear") .. "|" .. (Direction or "In");
        local v331 = u119[v330];

        if not v331 then
            v331 = easingFromNames(Style, Direction);
            u119[v330] = v331;
        end;

        local v332 = v331(v321);

        if v329 then
            v325 = v329(v325, v326, v332);
        elseif v321 >= 1 then
            v325 = v326 or v325;
        end;
    elseif v321 >= 1 then
        v325 = v326 or v325;
    end;

    if p313 ~= "CFrame" or typeof(v325) ~= "CFrame" then
        return v325;
    end;

    local AnchorCFrame = p311.AnchorCFrame;
    local Scale = p311.Scale;

    if Scale ~= 1 then
        v325 = CFrame.fromMatrix(v325.Position * Scale, v325.XVector, v325.YVector, v325.ZVector);
    end;

    return AnchorCFrame * v325;
end;

function u1.AssignExternalByName(p333: table, p334: string, p335: userdata?, p336: table?, p337: any) -- Line: 1618
    return p333:AssignExternal(p334, p335, p336, p337);
end;

function u1.AssignAllExternalByClass(p338: table, p339: string, u340: function) -- Line: 1622
    for _, v in ipairs(p338._tracks) do
        if v._isExternal and v._externalClass == p339 then
            local u341 = {
                Id = v._externalId or "",
                Name = v._externalName,
                ClassName = v._externalClass,
                GroupType = v.groupType,
                Tracks = {}
            };
            local success, result = pcall(function() -- Line: 1632
                -- upvalues: u340 (copy), u341 (copy)
                return u340(u341);
            end);

            if success and (result and typeof(result) == "Instance") then
                v.instance = result;
                p338._tracksByInstance[result] = v;
            end;
        end;
    end;

    return p338;
end;

function u1.IgnoreProperty(p342: table, p343: any, p344: string) -- Line: 1647
    local v345 = tostring(p344 or "");

    if v345 == "" then
        return p342;
    end;

    for _, v in ipairs(p342._tracks) do
        local v346;

        if typeof(p343) == "Instance" then
            v346 = v.instance == p343;
        else
            local v347 = tostring(p343);
            v346 = v.instance ~= nil and v.instance.Name == v347 and true or v._externalName == v347;
        end;

        if v346 then
            v.tracks[v345] = nil;
            v._cache[v345] = nil;
            v._firedEmitIdx[v345] = nil;
        end;
    end;

    return p342;
end;

function u1.RedirectProperty(p348: table, p349: any, p350: string, p351: userdata) -- Line: 1672
    local v352 = tostring(p350 or "");

    if v352 == "" or typeof(p351) ~= "Instance" then
        return p348;
    end;

    local v353 = {};

    for _, v in ipairs(p348._tracks) do
        local v354;

        if typeof(p349) == "Instance" then
            v354 = v.instance == p349;
        else
            local v355 = tostring(p349);
            v354 = v.instance ~= nil and v.instance.Name == v355 and true or v._externalName == v355;
        end;

        if v354 and v.tracks[v352] then
            local v356 = {
                _swapOrig = nil,
                _externalId = nil,
                _externalName = nil,
                _externalClass = nil,
                _externalPathNames = nil,
                _externalPathTypes = nil,
                instance = p351,
                groupType = v.groupType,
                tracks = {
                    [v352] = v.tracks[v352]
                },
                _cache = {
                    [v352] = v._cache[v352]
                },
                _firedEmitIdx = {},
                _isExternal = v._isExternal
            };
            v.tracks[v352] = nil;
            v._cache[v352] = nil;
            v._firedEmitIdx[v352] = nil;
            table.insert(v353, v356);
        end;
    end;

    for _, v in ipairs(v353) do
        table.insert(p348._tracks, v);
        p348._tracksByInstance[p351] = v;
    end;

    return p348;
end;

function u1.SetAnchor(p357: table, p358) -- Line: 1713
    p357.AnchorCFrame = p358;

    return p357;
end;

function u1.GetAnchor(p359) -- Line: 1714
    return p359.AnchorCFrame;
end;

function u1.SetSpeed(p360: table, p361: number) -- Line: 1715
    p360.Speed = math.max(0, p361 or 1);

    return p360;
end;

function u1.SetScale(p362: table, p363: number) -- Line: 1716
    p362.Scale = math.max(0, p363 or 1);
    p362:_applyStaticScaleIfNeeded(true);

    return p362;
end;

function u1.GetScale(p364) -- Line: 1717
    return p364.Scale;
end;

function u1.OnCompleted(p365: table, p366: function) -- Line: 1718
    table.insert(p365._onCompleted, p366);

    return p365;
end;

function u1.OnEvent(p367: table, p368: function) -- Line: 1719
    table.insert(p367._onEvent, p368);

    return p367;
end;

function u1.Bind(p369: table, p370: string, p371: function) -- Line: 1720
    p369._named[p370] = p369._named[p370] or {};
    table.insert(p369._named[p370], p371);

    return p369;
end;

function u1.GetTime(p372) -- Line: 1723
    return p372._t;
end;

function u1.GetLength(p373) -- Line: 1724
    return p373._len;
end;

function u1.IsPlaying(p374) -- Line: 1725
    return p374._running and not p374._paused;
end;

function u1.IsPaused(p375) -- Line: 1726
    return p375._paused;
end;

function u1.SetLooping(p376: table, p377: boolean) -- Line: 1727
    p376.Looping = p377;

    return p376;
end;

function u1.AddTimeEvent(p378: table, p379: function, p380: number) -- Line: 1730
    local v381 = {
        Time = math.max(0, p380),
        Callback = p379
    };
    local v382 = false;

    for i = 1, #p378._userEvents do
        if v381.Time < p378._userEvents[i].Time then
            table.insert(p378._userEvents, i, v381);
            v382 = true;
            break;
        end;

        local _ = i;
    end;

    if not v382 then
        table.insert(p378._userEvents, v381);
    end;

    if v381.Time <= p378._t then
        p378._userEvtIdx = p378._userEvtIdx + 1;
    end;

    return p378;
end;

function u1.AddFrameEvent(p383: table, p384: function, p385: number) -- Line: 1741
    return p383:AddTimeEvent(p384, (p385 or 0) / (p383.FPS > 0 and (p383.FPS or 60) or 60));
end;

function u1.AddOffset(p386, p387) -- Line: 1747
    table.insert(p386._Offsets, p387);
    p386:_rebuildOffsetIndex();
end;

function u1._rebuildOffsetIndex(p388) -- Line: 1754
    local v389 = {};

    for _, v in pairs(p388._Offsets) do
        if v.Parts and v.Anchor then
            local v390 = v;

            for _, v2 in pairs(v.Parts) do
                v389[v2] = v390.Anchor;
            end;
        end;
    end;

    p388._offsetsByName = v389;
end;

function u1.AddFrameNamedEvent(p391: table, p392: string, p393: number, p394: string?) -- Line: 1766
    local v395 = {
        Kind = "User",
        Time = (p393 or 0) / (p391.FPS > 0 and (p391.FPS or 60) or 60),
        String = p392 .. (p394 and ": " .. p394 or "")
    };
    local v396 = false;

    for i = 1, #p391._events do
        if v395.Time < p391._events[i].Time then
            table.insert(p391._events, i, v395);
            v396 = true;
            break;
        end;

        local _ = i;
    end;

    if not v396 then
        table.insert(p391._events, v395);
    end;

    if v395.Time <= p391._t then
        p391._eventIdx = p391._eventIdx + 1;
    end;

    return p391;
end;

function u1._fireEvent(p397, p398) -- Line: 1779
    -- upvalues: parseParams (copy)
    for _, v in ipairs(p397._onEvent) do
        task.spawn(v, p398, p397);
    end;

    local v399 = tostring(p398.String or "");
    local string_find_ret = string.find(v399, ":", 1, true);
    local v400;

    if string_find_ret and string_find_ret > 1 then
        v400 = string.sub(v399, 1, string_find_ret - 1):gsub("^%s+", ""):gsub("%s+$", "");
        v399 = string.sub(v399, string_find_ret + 1):gsub("^%s+", ""):gsub("%s+$", "");
    else
        v400 = nil;
    end;

    if v400 and p397._named[v400] then
        local v401 = {
            Time = p398.Time,
            Name = v400,
            Payload = v399,
            Params = parseParams(v399 or ""),
            Kind = p398.Kind,
            String = p398.String
        };

        for _, v in ipairs(p397._named[v400]) do
            task.spawn(v, v401, p397);
        end;
    end;
end;

function u1._applyStaticScaleIfNeeded(u402: table, p403: boolean?) -- Line: 1792
    -- upvalues: scaleNumberSequence (copy)
    if not p403 and u402._lastAppliedStaticScale == u402.Scale then
        return;
    end;

    local Scale = u402.Scale;

    local function hasTrack(p404: userdata, p405: string) -- Line: 1795
        -- upvalues: u402 (copy)
        local v406 = u402._tracksByInstance[p404];
        local v407;

        if v406 == nil or v406.tracks[p405] == nil then
            v407 = false;
        else
            v407 = #v406.tracks[p405].keys > 0;
        end;

        return v407;
    end;

    for i, v in pairs(u402._origPartSize) do
        if i.Parent then
            local v408 = u402._tracksByInstance[i];
            local v409;

            if v408 == nil or v408.tracks.Size == nil then
                v409 = false;
            else
                v409 = #v408.tracks.Size.keys > 0;
            end;

            if not v409 then
                i.Size = v * Scale;
                u402._tinyCandidates[i] = true;
            end;
        end;

        local v410 = i;

        for _, child in ipairs(i:GetChildren()) do
            if child:IsA("SpecialMesh") then
                local v411 = u402._origMeshScale[child];

                if v411 and child.Parent then
                    local v412 = u402._tracksByInstance[child];
                    local v413;

                    if v412 == nil or v412.tracks.Scale == nil then
                        v413 = false;
                    else
                        v413 = #v412.tracks.Scale.keys > 0;
                    end;

                    if not v413 then
                        child.Scale = v411 * Scale;
                        u402._tinyCandidates[v410] = true;
                    end;
                end;
            end;
        end;
    end;

    for i, v in pairs(u402._origParticleSize) do
        if i.Parent then
            local v414 = u402._tracksByInstance[i];
            local v415;

            if v414 == nil or v414.tracks.Size == nil then
                v415 = false;
            else
                v415 = #v414.tracks.Size.keys > 0;
            end;

            if not v415 then
                i.Size = scaleNumberSequence(v, Scale);
            end;
        end;
    end;

    u402._lastAppliedStaticScale = Scale;
end;

local function kindsOf(p416: table, p417: userdata) -- Line: 1821
    local _kinds = p416._kinds;

    if _kinds and p416._kInst == p417 then
        return _kinds;
    end;

    local v418 = {
        BasePart = p417:IsA("BasePart"),
        Attachment = p417:IsA("Attachment"),
        Model = p417:IsA("Model"),
        ValueBase = p417:IsA("ValueBase"),
        DataModelMesh = p417:IsA("DataModelMesh"),
        ParticleEmitter = p417:IsA("ParticleEmitter"),
        BeamTrail = p417:IsA("Beam") or p417:IsA("Trail"),
        expect = {}
    };
    p416._kinds = v418;
    p416._kInst = p417;

    return v418;
end;

local function applyProperty(u419: userdata, u420: string, p421: any, p422, p423: number, p424: table?, p425: table?, p426: table?, p427: any) -- Line: 1841
    -- upvalues: smoothExternal (copy), scaleNumberSequence (copy)
    local v428 = p427 or {
        BasePart = u419:IsA("BasePart"),
        Attachment = u419:IsA("Attachment"),
        Model = u419:IsA("Model"),
        ValueBase = u419:IsA("ValueBase"),
        DataModelMesh = u419:IsA("DataModelMesh"),
        ParticleEmitter = u419:IsA("ParticleEmitter"),
        BeamTrail = u419:IsA("Beam") or u419:IsA("Trail")
    };

    if u420 == "CFrame" and typeof(p421) == "CFrame" then
        if p423 ~= 1 then
            p421 = CFrame.fromMatrix(p421.Position * p423, p421.XVector, p421.YVector, p421.ZVector);
        end;

        local u429 = smoothExternal(p426, u419, u420, p422 * p421);

        if u429 == nil then
            return;
        end;

        if v428.BasePart then
            u419.CFrame = u429;

            return;
        end;

        if v428.Attachment then
            u419.WorldCFrame = u429;

            return;
        end;

        if v428.Model then
            u419:PivotTo(u429);

            return;
        end;

        if v428.ValueBase then
            pcall(function() -- Line: 1872
                -- upvalues: u419 (copy), u429 (copy)
                u419.Value = u429;
            end);
        end;

        return;
    end;

    if typeof(p421) == "Vector3" and (u420 == "Size" and v428.BasePart) then
        local v430 = smoothExternal(p426, u419, u420, p421 * p423);

        if v430 == nil then
            return;
        end;

        u419[u420] = v430;

        if p425 then
            p425[u419] = true;
        end;

        return;
    end;

    if typeof(p421) == "Vector3" and (u420 == "Scale" and v428.DataModelMesh) then
        local v431 = smoothExternal(p426, u419, u420, p421 * p423);

        if v431 == nil then
            return;
        end;

        u419.Scale = v431;

        if p425 and (u419.Parent and u419.Parent:IsA("BasePart")) then
            p425[u419.Parent] = true;
        end;

        return;
    end;

    if typeof(p421) == "Vector3" and (u420 == "Position" and v428.Attachment) then
        local v432 = smoothExternal(p426, u419, u420, p421 * p423);

        if v432 == nil then
            return;
        end;

        u419[u420] = v432;

        return;
    end;

    if v428.ParticleEmitter and (u420 == "Size" and typeof(p421) == "NumberSequence") then
        u419[u420] = scaleNumberSequence(p421, p423);

        return;
    end;

    if v428.Model then
        if u420 == "Scale" then
            local v433 = nil;

            if typeof(p421) ~= "number" then
                if typeof(p421) == "NumberRange" then
                    p421 = p421.Max;
                elseif typeof(p421) == "Vector2" then
                    p421 = p421.Y;
                elseif typeof(p421) == "Vector3" then
                    p421 = p421.X;
                else
                    local v434 = tostring(p421);
                    p421 = tonumber(v434) or v433;
                end;
            end;

            if p421 ~= nil then
                u419:ScaleTo((math.clamp(p421, 0.0001, (1 / 0))));
            end;

            return;
        end;

        if u420 == "Transparency" then
            local v435 = typeof(p421) == "number" and p421 and p421 or 0;

            if not p424 then
                for _, descendant in u419:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant.Transparency = v435;
                    end;
                end;

                return;
            end;

            local v436 = p424[u419];

            if not v436 then
                v436 = {};

                for _, descendant in u419:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        v436[descendant] = descendant.Transparency;
                    end;
                end;

                p424[u419] = v436;
            end;

            for i, v in pairs(v436) do
                if i.Parent then
                    i.Transparency = v + (1 - v) * v435;
                end;
            end;

            return;
        end;
    end;

    if v428.BeamTrail then
        if u420 == "Color" then
            local v437 = nil;

            if typeof(p421) == "ColorSequence" then
                v437 = p421;
            elseif typeof(p421) == "Color3" then
                v437 = ColorSequence.new(p421);
            end;

            if v437 then
                u419.Color = v437;
            end;

            return;
        end;

        if u420 == "Transparency" then
            local v438 = nil;

            if typeof(p421) == "NumberSequence" then
                v438 = p421;
            elseif typeof(p421) == "number" then
                v438 = NumberSequence.new(p421);
            end;

            if v438 then
                u419.Transparency = v438;
            end;

            return;
        end;
    end;

    if v428.ValueBase then
        local u439 = smoothExternal(p426, u419, u420, p421);

        if u439 == nil then
            return;
        end;

        pcall(function() -- Line: 2001
            -- upvalues: u419 (copy), u439 (copy)
            u419.Value = u439;
        end);

        return;
    end;

    local u440 = smoothExternal(p426, u419, u420, p421);

    if u440 == nil then
        return;
    end;

    pcall(function() -- Line: 2009
        -- upvalues: u419 (copy), u420 (copy), u440 (copy)
        u419[u420] = u440;
    end);
end;

function u1.StopTime(p441) -- Line: 2028
    p441._timeStopped = true;

    return p441;
end;

function u1.StartTime(p442) -- Line: 2035
    p442._timeStopped = false;

    return p442;
end;

function u1.AddLighting(u443) -- Line: 2040
    -- upvalues: resolveOrCreateUnder (copy), Lighting (copy), isEffect (copy), RunService (copy)
    if u443._addedLighting then
        return u443;
    end;

    u443._addedLighting = true;

    if u443._lightingTarget then
        for _, v in ipairs(u443._tracks) do
            if v._isExternal and (v.instance == nil and v._externalPathNames) then
                local v444 = v;
                local v445 = false;

                for _, v2 in ipairs(v._externalPathNames) do
                    if string.lower((tostring(v2))) == "lighting" then
                        v445 = true;
                        break;
                    end;
                end;

                if v445 then
                    local v446 = resolveOrCreateUnder(u443._lightingTarget, v444._externalPathNames, v444._externalPathTypes, true);

                    if v446 then
                        v444.instance = v446;
                        u443._tracksByInstance[v446] = v444;
                        table.insert(u443._liveEffects, v446);
                    end;
                end;
            end;
        end;
    end;

    for _, v in ipairs(u443._tracks) do
        local instance = v.instance;

        if instance and (instance:GetAttribute("GroupType") == "Lighting" and instance:IsDescendantOf(u443.Model)) then
            local v447;

            if (instance:GetAttribute("LightingTarget") or "Lighting") == "Terrain" then
                v447 = workspace:FindFirstChildOfClass("Terrain");
            else
                v447 = Lighting;
            end;

            if v447 then
                local success, result = pcall(function() -- Line: 2085
                    -- upvalues: instance (copy)
                    return instance:Clone();
                end);

                if success and result then
                    result.Parent = v447;
                    u443._tracksByInstance[v.instance] = nil;
                    v._swapOrig = v.instance;
                    v.instance = result;
                    u443._tracksByInstance[v.instance] = v;
                    table.insert(u443._liveEffects, result);
                end;
            end;
        end;
    end;

    for _, v in ipairs(u443._tracks) do
        local instance = v.instance;

        if instance and (isEffect(instance) and not (instance:GetAttribute("LightingTarget") or v._swapOrig)) then
            local success, result = pcall(function() -- Line: 2106
                -- upvalues: instance (copy)
                return instance:Clone();
            end);

            if success and result then
                local v448;

                if instance.Parent and (instance.Parent:IsA("Camera") and RunService:IsClient()) then
                    v448 = workspace.CurrentCamera;
                else
                    v448 = nil;
                end;

                if v448 then
                    result.Parent = v448;
                else
                    result.Parent = Lighting;
                end;

                u443._tracksByInstance[v.instance] = nil;
                v._swapOrig = v.instance;
                v.instance = result;
                u443._tracksByInstance[v.instance] = v;
                table.insert(u443._liveEffects, result);
            end;
        end;
    end;

    pcall(function() -- Line: 2125
        -- upvalues: u443 (copy)
        u443:_evalAndApplyAt(u443._t, u443._t);
    end);

    return u443;
end;

function u1._spawnRuntimeVisualsIfNeeded(p449) -- Line: 2129
    -- upvalues: getScreenGuiRoot (copy), RunService (copy), Players (copy), buildPath (copy), followPath (copy)
    if p449._spawnedVisuals then
        return;
    end;

    p449._spawnedVisuals = true;
    local v450 = {};

    for _, v in ipairs(p449._tracks) do
        local instance = v.instance;

        if instance and (instance.Parent and instance:IsA("GuiObject")) then
            local u451 = getScreenGuiRoot(instance);

            if u451 and (u451:IsDescendantOf(p449.Model) and not v450[u451]) then
                v450[u451] = true;
                local v452 = nil;

                if RunService:IsClient() then
                    local LocalPlayer = Players.LocalPlayer;

                    if LocalPlayer then
                        v452 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
                    end;
                end;

                local v453;

                if v452 then
                    v453 = v452;
                else
                    local v454;
                    v454, v453 = pcall(function() -- Line: 2152
                        return game:GetService("StarterGui");
                    end);

                    if not v454 then
                        v453 = v452;
                    end;
                end;

                if v453 then
                    local success, result = pcall(function() -- Line: 2157
                        -- upvalues: u451 (copy)
                        return u451:Clone();
                    end);

                    if success and result then
                        result.ResetOnSpawn = false;
                        result.Parent = v453;
                        table.insert(p449._liveGuis, result);
                        table.insert(p449._uiRoots, u451);

                        for _, v2 in ipairs(p449._tracks) do
                            local instance2 = v2.instance;

                            if instance2 and instance2:IsDescendantOf(u451) then
                                local v455 = followPath(result, (buildPath(u451, instance2)));

                                if v455 then
                                    p449._tracksByInstance[v2.instance] = nil;
                                    v2._swapOrig = v2.instance;
                                    v2.instance = v455;
                                    p449._tracksByInstance[v455] = v2;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

function u1._cleanupRuntimeVisuals(p456) -- Line: 2185
    for _, v in ipairs(p456._tracks) do
        if v._swapOrig then
            if v.instance then
                p456._tracksByInstance[v.instance] = nil;
            end;

            v.instance = v._swapOrig;
            p456._tracksByInstance[v.instance] = v;
            v._swapOrig = nil;
        end;
    end;

    for _, v in ipairs(p456._liveEffects) do
        if v and v.Parent then
            v:Destroy();
        end;
    end;

    p456._liveEffects = {};

    for _, v in ipairs(p456._liveGuis) do
        if v and v.Parent then
            v:Destroy();
        end;
    end;

    p456._liveGuis = {};
    p456._uiRoots = {};
    p456._spawnedVisuals = false;
    p456._addedLighting = false;
    p456._lightingTarget = nil;
    p456._timeStopped = false;
end;

function u1._processEmbeddedEvents(p457: table, p458: number, p459: number) -- Line: 2206
    local _events = p457._events;

    if #_events == 0 then
        return;
    end;

    local v460 = p457._eventIdx + 1;

    while v460 <= #_events do
        local v461 = _events[v460];
        local v462 = tonumber(v461.Time) or 0;

        if v462 <= p458 and p459 < v462 then
            p457:_fireEvent(v461);
            p457._eventIdx = v460;
            v460 = v460 + 1;
        else
            if p458 < v462 then
                return;
            end;

            if p457._eventIdx < v460 then
                p457._eventIdx = v460;
            end;

            v460 = v460 + 1;
        end;
    end;
end;

function u1._processUserEvents(p463: table, p464: number, p465: number) -- Line: 2222
    if #p463._userEvents == 0 then
        return;
    end;

    local v466 = p463._userEvtIdx + 1;

    while v466 <= #p463._userEvents do
        local v467 = p463._userEvents[v466];

        if v467.Time <= p464 and p465 < v467.Time then
            if typeof(v467.Callback) == "function" then
                task.spawn(v467.Callback, p463);
            end;

            p463._userEvtIdx = v466;
            v466 = v466 + 1;
        else
            if p464 < v467.Time then
                return;
            end;

            if p463._userEvtIdx < v466 then
                p463._userEvtIdx = v466;
            end;

            v466 = v466 + 1;
        end;
    end;
end;

function u1._evalAndApplyAt(p468: table, p469: number, p470: number) -- Line: 2240
    -- upvalues: kindsOf (copy), processEmitBursts (copy), findSegment (copy), u119 (copy), easingFromNames (copy), expectTypeFor (copy), deserialize (copy), u146 (copy), applyProperty (copy), updateTinyHide (copy)
    p468:_applyStaticScaleIfNeeded(false);
    p468:_processEmbeddedEvents(p469, p470);
    p468:_processUserEvents(p469, p470);
    local _offsetsByName = p468._offsetsByName;
    local v471 = p468._running and not p468._paused;

    for i, v in ipairs(p468._tracks) do
        local instance = v.instance;

        if instance and (instance.Parent or instance:IsA("ValueBase")) then
            local v472 = kindsOf(v, instance);
            local v473;

            if v472.ValueBase and not v._diagDone then
                v._diagDone = true;
                v473 = v;
                local v474 = {};

                for i2, v2 in pairs(v.tracks) do
                    local v475 = i2 .. "(" .. tostring(#v2.keys) .. " keys)";
                    table.insert(v474, v475);
                end;

                warn(("[MeshEmitter DIAG] ValueBase track found at index %d: inst=%s, class=%s, parent=%s, tracks=[%s]"):format(i, tostring(instance), instance.ClassName, tostring(instance.Parent), table.concat(v474, ", ")));
            else
                v473 = v;
            end;

            processEmitBursts(v473, p469, p470);
            local _lerpState = v473._lerpState;

            if _lerpState then
                local _lerp = v473._lerp;
                _lerpState.live = v471;

                if v471 and (p468._len > 0 and p468._len > p469) then
                    if _lerp.endBlend > 0 then
                        local math_clamp_ret = math.clamp((p469 - (p468._len - _lerp.endBlend)) / _lerp.endBlend, 0, 1);
                        _lerpState.boost = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                    else
                        _lerpState.boost = 0;
                    end;
                else
                    _lerpState.boost = 1;
                end;
            end;

            for i2, v2 in pairs(v473.tracks) do
                if i2 ~= "Emit" and (i2 ~= "ClockTime" or not p468._timeStopped) then
                    local v476, v477, v478, v479, v480 = findSegment(v2.keys, p469);

                    if v476 then
                        local Style = v478.Style;
                        local Direction = v478.Direction;
                        local v481 = (Style or "Linear") .. "|" .. (Direction or "In");
                        local v482 = u119[v481];

                        if not v482 then
                            v482 = easingFromNames(Style, Direction);
                            u119[v481] = v482;
                        end;

                        local v483 = v482(v480);
                        v473._cache[i2] = v473._cache[i2] or {};
                        local v484 = v473._cache[i2];
                        local v485 = v472.expect[i2];

                        if v485 == nil then
                            v485 = expectTypeFor(instance, i2) or false;
                            v472.expect[i2] = v485;
                        end;

                        local v486 = v485 or nil;
                        local v487;

                        if v484[v476] == nil then
                            local v488 = v486 or expectTypeFor(instance, i2);
                            v487 = deserialize(v478.Value, v488);
                            v484[v476] = v487;
                        else
                            v487 = v484[v476];
                        end;

                        local v489;

                        if v484[v477] == nil then
                            local v490 = v486 or expectTypeFor(instance, i2);
                            v489 = deserialize(v479.Value, v490);
                            v484[v477] = v489;
                        else
                            v489 = v484[v477];
                        end;

                        local v491 = typeof(v487);

                        if v491 == "Instance" then
                            v491 = v487.ClassName;
                        end;

                        local v492 = typeof(v489);

                        if v492 == "Instance" then
                            v492 = v489.ClassName;
                        end;

                        if v491 == v492 then
                            local v493 = u146[v491];

                            if v493 then
                                v487 = v493(v487, v489, v483);
                            elseif v480 >= 1 then
                                v487 = v489 or v487;
                            end;
                        elseif v480 >= 1 then
                            v487 = v489 or v487;
                        end;

                        local v494 = _offsetsByName[instance.Name];
                        applyProperty(instance, i2, v487, v494 and p468.AnchorCFrame * v494 or p468.AnchorCFrame, p468.Scale, p468._modelTransparencyCache, p468._tinyCandidates, v473, v472);
                    end;
                end;
            end;
        end;
    end;

    if next(p468._tinyCandidates) ~= nil then
        p468._tinyMeshCache = p468._tinyMeshCache or {};
        p468._tinyMeshConns = p468._tinyMeshConns or {};

        for i, _ in pairs(p468._tinyCandidates) do
            if i.Parent and i:IsA("BasePart") then
                updateTinyHide(i, p468._tinyPartCache, p468._tinyHighlightCache, p468._tinyMeshCache, p468._tinyMeshConns);
            end;
        end;
    end;
end;

function u1.Play(u495: table, p496: number?) -- Line: 2357
    -- upvalues: RunService (copy)
    if u495._running then
        u495._paused = false;

        return u495;
    end;

    for _, v in ipairs(u495._tracks) do
        local _lerpState = v._lerpState;

        if _lerpState then
            table.clear(_lerpState.values);
            table.clear(_lerpState.clocks);
            table.clear(_lerpState.started);
        end;
    end;

    if p496 ~= nil then
        u495:SetTime(p496);
    end;

    if not pcall(function() -- Line: 2371
        -- upvalues: u495 (copy)
        u495:_spawnRuntimeVisualsIfNeeded();
    end) then
        warn("[MeshEmitterPlayer] Visuals spawn skipped (non-fatal).");
    end;

    u495._running = true;
    u495._paused = false;
    u495._conn = RunService.Heartbeat:Connect(function(p497) -- Line: 2377
        -- upvalues: u495 (copy)
        if not u495._running or u495._paused then
            return;
        end;

        local _t = u495._t;
        u495._t = u495._t + p497 * u495.Speed;

        if u495._t >= u495._len then
            u495._t = u495._len;
        end;

        u495:_evalAndApplyAt(u495._t, _t);

        if u495._t >= u495._len then
            if u495.Looping then
                u495._t = 0;
                u495._lastT = 0;
                u495._eventIdx = 0;
                u495._userEvtIdx = 0;

                for _, v in ipairs(u495._tracks) do
                    local v498 = v;

                    for i, _ in pairs(v._firedEmitIdx) do
                        v498._firedEmitIdx[i] = 0;
                    end;
                end;

                for _, v in ipairs(u495._onCompleted) do
                    task.spawn(v);
                end;
            else
                u495:_cleanupRuntimeVisuals();
                u495:_restoreModelTransparencies();
                u495:_restoreTinyParts();
                u495._running = false;

                if u495._conn then
                    u495._conn:Disconnect();
                    u495._conn = nil;
                end;

                for _, v in ipairs(u495._onCompleted) do
                    task.spawn(v);
                end;
            end;
        end;

        u495._lastT = u495._t;
    end);

    return u495;
end;

function u1.Pause(p499) -- Line: 2413
    p499._paused = true;

    return p499;
end;

function u1._restoreModelTransparencies(p500) -- Line: 2416
    if not p500._modelTransparencyCache then
        return;
    end;

    for _, v in pairs(p500._modelTransparencyCache) do
        for i, v2 in pairs(v) do
            if i.Parent then
                pcall(function() -- Line: 2421
                    -- upvalues: i (copy), v2 (copy)
                    i.Transparency = v2;
                end);
            end;
        end;
    end;

    p500._modelTransparencyCache = {};
end;

function u1._restoreTinyParts(p501) -- Line: 2430
    if p501._tinyPartCache then
        for i, v in pairs(p501._tinyPartCache) do
            if i.Parent then
                pcall(function() -- Line: 2434
                    -- upvalues: i (copy), v (copy)
                    i.Transparency = v;
                end);
            end;
        end;

        p501._tinyPartCache = {};
    end;

    if p501._tinyHighlightCache then
        for i, v in pairs(p501._tinyHighlightCache) do
            if i.Parent then
                pcall(function() -- Line: 2442
                    -- upvalues: i (copy), v (copy)
                    i.Enabled = v;
                end);
            end;
        end;

        p501._tinyHighlightCache = {};
    end;

    p501._tinyCandidates = {};

    if p501._tinyMeshConns then
        for _, v in pairs(p501._tinyMeshConns) do
            v:Disconnect();
        end;
    end;

    p501._tinyMeshConns = nil;
    p501._tinyMeshCache = nil;
end;

function u1.Stop(p502: table, p503: boolean?) -- Line: 2455
    p502._running = false;
    p502._paused = false;

    if p502._conn then
        p502._conn:Disconnect();
        p502._conn = nil;
    end;

    p502:_cleanupRuntimeVisuals();
    p502:_restoreModelTransparencies();
    p502:_restoreTinyParts();

    if p503 then
        p502._t = 0;
        p502._lastT = 0;
        p502._eventIdx = 0;
        p502._userEvtIdx = 0;
        p502:_applyStaticScaleIfNeeded(true);
        p502:_evalAndApplyAt(p502._t, 0);
    end;

    return p502;
end;

function u1.SetTime(p504: table, p505: number) -- Line: 2470
    local math_clamp_ret = math.clamp(p505, 0, p504._len);
    p504._lastT = math_clamp_ret;
    p504._t = math_clamp_ret;

    if #p504._events > 0 then
        local v506 = 0;

        for i, v in ipairs(p504._events) do
            if (v.Time or 0) > math_clamp_ret then
                break;
            end;

            v506 = i;
        end;

        p504._eventIdx = v506;
    end;

    if #p504._userEvents > 0 then
        local v507 = 0;

        for i, v in ipairs(p504._userEvents) do
            if (v.Time or 0) > math_clamp_ret then
                break;
            end;

            v507 = i;
        end;

        p504._userEvtIdx = v507;
    end;

    p504:_applyStaticScaleIfNeeded(false);
    p504:_evalAndApplyAt(p504._t, p504._t);

    return p504;
end;

u1.Seek = u1.SetTime;

function u1.Destroy(p508) -- Line: 2496
    p508:Stop();
    p508._tracks = {};
    p508._onCompleted = {};
    p508._onEvent = {};
    p508._named = {};
    p508._events = {};
    p508._userEvents = {};
    p508._tracksByInstance = {};
    p508._externalById = {};
    p508._externalByName = {};
    p508._origPartSize = {};
    p508._origMeshScale = {};
    p508._origParticleSize = {};
    p508._Offsets = {};
    p508._offsetsByName = {};
    p508._modelTransparencyCache = {};
    p508._tinyPartCache = {};
    p508._tinyHighlightCache = {};
    p508._tinyCandidates = {};
end;

return {
    new = function(p509: userdata) -- Line: 2518, Name: new
        -- upvalues: u1 (copy)
        return u1.new(p509);
    end
};