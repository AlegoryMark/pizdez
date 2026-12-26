-- ModuleScript: MoonEmitter
-- Path: ReplicatedStorage/Modules/MoonEmitter

-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local RunService = game:GetService("RunService");
local Lighting = game:GetService("Lighting");
local Players = game:GetService("Players");
local u1 = {};
u1.__index = u1;

local function trim(p2: string) -- Line: 47
    return p2:gsub("^%s+", ""):gsub("%s+$", "");
end;

local function splitNums(p3: string) -- Line: 51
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

local function parseBoolean(p7: string) -- Line: 60
    return p7 == "true";
end;

local function parseParams(p8: string) -- Line: 64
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

local function parseExternalKeyPath(p14: string) -- Line: 91
    local v15 = {};
    local v16 = {};
    local v17 = tostring(p14 or "");

    if v17 ~= "" then
        local v18 = 1;
        local v19 = {};

        local function parseSeg(p20: string) -- Line: 95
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

local function resolveOrCreateUnder(p29: userdata, p30: table?, p31: table?) -- Line: 136
    if not p29 or typeof(p29) ~= "Instance" then
        return nil;
    end;

    if type(p30) ~= "table" or #p30 == 0 then
        return nil;
    end;

    local v32 = 1;

    for i, v in ipairs(p30) do
        if string.lower((tostring(v))) == "lighting" then
            v32 = i + 1;
            break;
        end;
    end;

    local v33 = v32 == 1 and 1 or v32;

    if #p30 < v33 then
        return p29;
    end;

    for i = v33, #p30 do
        local v34 = tostring(p30[i]);
        local v35 = type(p31) == "table" and (tostring(p31[i] or "") or "") or "";
        local u36 = v35 == "" and "" or v35;
        local v37 = p29:FindFirstChild(v34);

        if v37 and (u36 ~= "" and v37.ClassName ~= u36) then
            v37 = nil;
        end;

        if not v37 then
            if u36 == "" then
                return nil;
            end;

            local v38;
            v38, v37 = pcall(function() -- Line: 172
                -- upvalues: u36 (ref)
                return Instance.new(u36);
            end);

            if not (v38 and v37) then
                return nil;
            end;

            v37.Name = v34;
            v37.Parent = p29;
        end;

        p29 = v37;
        local _ = i;
    end;

    return p29;
end;

local function resolvePathUnder(p39: userdata, p40: string, p41: table?, p42: table?) -- Line: 193
    if not p39 or typeof(p39) ~= "Instance" then
        return nil;
    end;

    if type(p41) ~= "table" or #p41 == 0 then
        return nil;
    end;

    local v43 = 1;

    for i, v in ipairs(p41) do
        if v == p40 then
            v43 = i + 1;
            break;
        end;
    end;

    if #p41 < v43 then
        return p39;
    end;

    for i = v43, #p41 do
        local v44 = tostring(p41[i]);
        local v45 = type(p42) == "table" and (tostring(p42[i] or "") or "") or "";
        local _ = i;
        local v46 = nil;

        for _, child in ipairs(p39:GetChildren()) do
            if child.Name == v44 and (v45 == "" or child.ClassName == v45) then
                v46 = child;
                break;
            end;
        end;

        if v46 then
            p39 = v46;
        else
            p39 = p39:FindFirstChild(v44, true);

            if p39 and (v45 ~= "" and p39.ClassName ~= v45) then
                p39 = nil;
            end;
        end;

        if not p39 then
            return nil;
        end;
    end;

    return p39;
end;

local function toVector2(p47: table) -- Line: 243
    return Vector2.new(p47[1], p47[2]);
end;

local function toVector3(p48: table) -- Line: 244
    return Vector3.new(p48[1], p48[2], p48[3]);
end;

local function toColor3(p49: table) -- Line: 245
    return Color3.new(p49[1], p49[2], p49[3]);
end;

local function toUDim(p50: table) -- Line: 246
    return UDim.new(p50[1], p50[2]);
end;

local function toUDim2(p51: table) -- Line: 247
    return UDim2.new(p51[1], p51[2], p51[3], p51[4]);
end;

local function toCFrame(p52: table) -- Line: 248
    return CFrame.new(table.unpack(p52, 1, 12));
end;

local function toNumberRange(p53: table) -- Line: 249
    return NumberRange.new(p53[1], p53[2]);
end;

local function toNumberSequence(p54: table) -- Line: 251
    local v55 = {};

    for i = 1, #p54, 2 do
        local v56 = p54[i];
        local v57 = p54[i + 1];
        local v58;

        if v56 == nil or v57 == nil then
            v58 = i;
        else
            table.insert(v55, NumberSequenceKeypoint.new(v56, v57));
            v58 = i;
        end;
    end;

    local v59 = #v55 == 0 and { NumberSequenceKeypoint.new(0, 0) } or v55;

    return NumberSequence.new(v59);
end;

local function toColorSequence(p60: table) -- Line: 263
    local v61 = {};

    for i = 1, #p60, 4 do
        local v62 = p60[i];
        local v63 = p60[i + 1];
        local v64 = p60[i + 2];
        local v65 = p60[i + 3];
        local v66;

        if v62 == nil or (v63 == nil or (v64 == nil or v65 == nil)) then
            v66 = i;
        else
            table.insert(v61, ColorSequenceKeypoint.new(v62, Color3.new(v63, v64, v65)));
            v66 = i;
        end;
    end;

    if #v61 == 0 and #p60 == 3 then
        local Color3_new_ret = Color3.new(p60[1], p60[2], p60[3]);

        return ColorSequence.new(Color3_new_ret);
    end;

    if #v61 == 0 then
        return ColorSequence.new(Color3.new(1, 1, 1));
    end;

    if #v61 == 1 then
        local v67 = v61[1];

        if v67.Time <= 0 then
            table.insert(v61, ColorSequenceKeypoint.new(1, v67.Value));
        else
            table.insert(v61, 1, ColorSequenceKeypoint.new(0, v67.Value));
        end;
    end;

    return ColorSequence.new(v61);
end;

local function expectTypeFor(p68: userdata, p69: string) -- Line: 296
    if p68:IsA("Model") then
        if p69 == "Scale" then
            return "number";
        end;

        if p69 == "CFrame" then
            return "CFrame";
        end;
    end;

    if p68.ClassName == "Lighting" then
        if p69 == "Ambient" then
            return "Color3";
        end;

        if p69 == "OutdoorAmbient" then
            return "Color3";
        end;

        if p69 == "FogColor" then
            return "Color3";
        end;

        if p69 == "ColorShift_Top" then
            return "Color3";
        end;

        if p69 == "ColorShift_Bottom" then
            return "Color3";
        end;

        if p69 == "Brightness" then
            return "number";
        end;

        if p69 == "ClockTime" then
            return "number";
        end;

        if p69 == "FogStart" then
            return "number";
        end;

        if p69 == "FogEnd" then
            return "number";
        end;

        if p69 == "GeographicLatitude" then
            return "number";
        end;

        if p69 == "ExposureCompensation" then
            return "number";
        end;

        if p69 == "EnvironmentDiffuseScale" then
            return "number";
        end;

        if p69 == "EnvironmentSpecularScale" then
            return "number";
        end;

        if p69 == "ShadowSoftness" then
            return "number";
        end;

        if p69 == "GlobalShadows" then
            return "boolean";
        end;
    end;

    if p68:IsA("Atmosphere") then
        if p69 == "Color" then
            return "Color3";
        end;

        if p69 == "Decay" then
            return "Color3";
        end;

        if p69 == "Density" or (p69 == "Offset" or (p69 == "Haze" or p69 == "Glare")) then
            return "number";
        end;
    end;

    if p68:IsA("Light") then
        if p69 == "Brightness" then
            return "number";
        end;

        if p69 == "Enabled" then
            return "boolean";
        end;

        if p69 == "Range" then
            return "number";
        end;

        if p69 == "Shadows" then
            return "boolean";
        end;

        if p69 == "Color" then
            return "Color3";
        end;
    end;

    if p68:IsA("ParticleEmitter") then
        if p69 == "Color" then
            return "ColorSequence";
        end;

        if p69 == "Transparency" then
            return "NumberSequence";
        end;

        if p69 == "Size" then
            return "NumberSequence";
        end;

        if p69 == "Texture" then
            return "string";
        end;

        if p69 == "Enabled" then
            return "boolean";
        end;
    end;

    if p68:IsA("GuiObject") then
        if p69 == "Position" or p69 == "Size" then
            return "UDim2";
        end;

        if p69 == "AnchorPoint" or p69 == "CanvasPosition" then
            return "Vector2";
        end;

        if p69 == "Rotation" then
            return "number";
        end;

        if p69 == "BackgroundTransparency" or (p69 == "ImageTransparency" or p69 == "TextTransparency") then
            return "number";
        end;

        if p69 == "BackgroundColor3" or (p69 == "ImageColor3" or p69 == "TextColor3") then
            return "Color3";
        end;

        if p69 == "Visible" then
            return "boolean";
        end;
    end;

    if p68:IsA("TextLabel") or (p68:IsA("TextBox") or p68:IsA("TextButton")) then
        if p69 == "Text" then
            return "string";
        end;

        if p69 == "RichText" then
            return "boolean";
        end;

        if p69 == "TextColor3" then
            return "Color3";
        end;

        if p69 == "TextTransparency" then
            return "number";
        end;

        if p69 == "TextStrokeColor3" then
            return "Color3";
        end;

        if p69 == "TextStrokeTransparency" then
            return "number";
        end;

        if p69 == "TextSize" then
            return "number";
        end;

        if p69 == "TextScaled" then
            return "boolean";
        end;

        if p69 == "TextWrapped" then
            return "boolean";
        end;

        if p69 == "LineHeight" then
            return "number";
        end;

        if p69 == "Font" then
            return "string";
        end;

        if p69 == "TextXAlignment" then
            return "string";
        end;

        if p69 == "TextYAlignment" then
            return "string";
        end;
    end;

    if p68:IsA("BlurEffect") then
        if p69 == "Size" then
            return "number";
        end;

        if p69 == "Enabled" then
            return "boolean";
        end;
    end;

    if p68:IsA("BloomEffect") then
        if p69 == "Intensity" or (p69 == "Size" or p69 == "Threshold") then
            return "number";
        end;

        if p69 == "Enabled" then
            return "boolean";
        end;
    end;

    if p68:IsA("ColorCorrectionEffect") then
        if p69 == "Brightness" or (p69 == "Contrast" or p69 == "Saturation") then
            return "number";
        end;

        if p69 == "TintColor" then
            return "Color3";
        end;

        if p69 == "Enabled" then
            return "boolean";
        end;
    end;

    if p68:IsA("SunRaysEffect") then
        if p69 == "Intensity" or p69 == "Spread" then
            return "number";
        end;

        if p69 == "Enabled" then
            return "boolean";
        end;
    end;

    if p68:IsA("DepthOfFieldEffect") then
        if p69 == "FarIntensity" or (p69 == "NearIntensity" or p69 == "InFocusRadius") then
            return "number";
        end;

        if p69 == "FocusDistance" then
            return "number";
        end;

        if p69 == "Enabled" then
            return "boolean";
        end;
    end;

    if p69 == "CFrame" then
        return "CFrame";
    end;

    if p68:IsA("BasePart") then
        if p69 == "Position" or (p69 == "Orientation" or p69 == "Size") then
            return "Vector3";
        end;

        if p69 == "Color" then
            return "Color3";
        end;

        if p69 == "Transparency" then
            return "number";
        end;
    end;

    if p68:IsA("Attachment") and (p69 == "Position" or p69 == "Orientation") then
        return "Vector3";
    end;

    if p68:IsA("Highlight") then
        if p69 == "FillColor" then
            return "Color3";
        end;

        if p69 == "OutlineColor" then
            return "Color3";
        end;

        if p69 == "FillTransparency" then
            return "number";
        end;

        if p69 == "OutlineTransparency" then
            return "number";
        end;

        if p69 == "Enabled" then
            return "boolean";
        end;

        if p69 == "Adornee" then
            return "string";
        end;

        if p69 == "DepthMode" then
            return "string";
        end;
    end;

    if p68:IsA("ValueBase") then
        local ClassName = p68.ClassName;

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

    return p69 == "Color" and "Color3" or (p69 == "Transparency" and "number" or (p69 == "Enabled" and "boolean" or (p69 == "Texture" and "string" or (p69 == "NumberSequence" and "NumberSequence" or (p69 == "ColorSequence" and "ColorSequence" or ((p69 == "Range" or p69 == "NumberRange") and "NumberRange" or nil))))));
end;

local function deserialize(p70: string, p71: string?) -- Line: 445
    -- upvalues: splitNums (copy), toVector2 (copy), toColor3 (copy), toUDim (copy), toUDim2 (copy), toCFrame (copy), toNumberRange (copy), toNumberSequence (copy), toColorSequence (copy)
    if p71 == "boolean" then
        return p70 == "true";
    end;

    if p71 == "number" then
        return tonumber(p70);
    end;

    if p71 == "string" then
        return p70;
    end;

    local v72 = splitNums(p70);

    if p71 == "Vector3" then
        return Vector3.new(v72[1], v72[2], v72[3]);
    end;

    if p71 == "Vector2" then
        return toVector2(v72);
    end;

    if p71 == "Color3" then
        return toColor3(v72);
    end;

    if p71 == "UDim" then
        return toUDim(v72);
    end;

    if p71 == "UDim2" then
        return toUDim2(v72);
    end;

    if p71 == "CFrame" then
        return toCFrame(v72);
    end;

    if p71 == "NumberRange" then
        return toNumberRange(v72);
    end;

    if p71 == "NumberSequence" then
        return toNumberSequence(v72);
    end;

    if p71 == "ColorSequence" then
        return toColorSequence(v72);
    end;

    if #v72 == 12 then
        return toCFrame(v72);
    end;

    if #v72 == 4 then
        return toUDim2(v72);
    end;

    if #v72 == 3 then
        return Vector3.new(v72[1], v72[2], v72[3]);
    end;

    if #v72 == 2 then
        return toVector2(v72);
    end;

    if #v72 == 1 then
        return v72[1];
    end;

    local v73 = tonumber(p70);

    if v73 then
        p70 = v73;
    elseif p70 == "true" or p70 == "false" then
        p70 = p70 == "true" or p70;
    end;

    return p70;
end;

local function typeofStr(p74) -- Line: 470
    local v75 = typeof(p74);

    if v75 == "Instance" then
        return p74.ClassName;
    end;

    return v75;
end;

local Enum_EasingStyle = Enum.EasingStyle;
local Enum_EasingDirection = Enum.EasingDirection;

local function easeInOut(u76: function) -- Line: 478
    return function(p77) -- Line: 479
        -- upvalues: u76 (copy)
        if p77 < 0.5 then
            return 0.5 * u76(p77 * 2);
        end;

        return 1 - 0.5 * u76((1 - p77) * 2);
    end;
end;

local function makeBack(u78: number) -- Line: 484
    return function(p79) -- Line: 484
        -- upvalues: u78 (copy)
        return p79 * p79 * ((u78 + 1) * p79 - u78);
    end;
end;

local function makeElastic(u80: number, u81: number) -- Line: 485
    return function(p82) -- Line: 486
        -- upvalues: u81 (copy), u80 (copy)
        if p82 == 0 or p82 == 1 then
            return p82;
        end;

        return -2 ^ (10 * (p82 - 1)) * math.sin((p82 - 1 - u81) * 6.283185307179586 / u80);
    end;
end;

local function bounceOut(p83: number) -- Line: 491
    if p83 < 0.36363636363636365 then
        return p83 * 7.5625 * p83;
    end;

    if p83 < 0.7272727272727273 then
        local v84 = p83 - 0.5454545454545454;

        return v84 * 7.5625 * v84 + 0.75;
    end;

    if p83 < 0.9090909090909091 then
        local v85 = p83 - 0.8181818181818182;

        return v85 * 7.5625 * v85 + 0.9375;
    end;

    local v86 = p83 - 0.9545454545454546;

    return v86 * 7.5625 * v86 + 0.984375;
end;

local u95 = {
    [Enum_EasingStyle.Linear] = function(p87) -- Line: 500
        return p87;
    end,

    [Enum_EasingStyle.Sine] = function(p88) -- Line: 501
        return 1 - math.cos(p88 * 3.141592653589793 / 2);
    end,

    [Enum_EasingStyle.Quad] = function(p89) -- Line: 502
        return p89 * p89;
    end,

    [Enum_EasingStyle.Cubic] = function(p90) -- Line: 503
        return p90 * p90 * p90;
    end,

    [Enum_EasingStyle.Quart] = function(p91) -- Line: 504
        return p91 * p91 * p91 * p91;
    end,

    [Enum_EasingStyle.Quint] = function(p92) -- Line: 505
        return p92 * p92 * p92 * p92 * p92;
    end,

    [Enum_EasingStyle.Exponential] = function(p93) -- Line: 506
        return p93 == 0 and 0 or 2 ^ (10 * p93 - 10);
    end,

    [Enum_EasingStyle.Circular] = function(p94) -- Line: 507
        return 1 - math.sqrt(1 - p94 * p94);
    end
};
local u96 = 1.70158;

u95[Enum_EasingStyle.Back] = function(p97) -- Line: 484
    -- upvalues: u96 (copy)
    return p97 * p97 * ((u96 + 1) * p97 - u96);
end;

u95[Enum_EasingStyle.Bounce] = function(p98: number) -- Line: 497, Name: bounceIn
    local v99 = 1 - p98;
    local v100;

    if v99 < 0.36363636363636365 then
        v100 = v99 * 7.5625 * v99;
    elseif v99 < 0.7272727272727273 then
        local v101 = v99 - 0.5454545454545454;
        v100 = v101 * 7.5625 * v101 + 0.75;
    elseif v99 < 0.9090909090909091 then
        local v102 = v99 - 0.8181818181818182;
        v100 = v102 * 7.5625 * v102 + 0.9375;
    else
        local v103 = v99 - 0.9545454545454546;
        v100 = v103 * 7.5625 * v103 + 0.984375;
    end;

    return 1 - v100;
end;

local u104 = 0.075;
local u105 = 0.3;

u95[Enum_EasingStyle.Elastic] = function(p106) -- Line: 486
    -- upvalues: u104 (copy), u105 (copy)
    if p106 == 0 or p106 == 1 then
        return p106;
    end;

    return -2 ^ (10 * (p106 - 1)) * math.sin((p106 - 1 - u104) * 6.283185307179586 / u105);
end;

local u107 = {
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
local u108 = {
    In = Enum_EasingDirection.In,
    Out = Enum_EasingDirection.Out,
    InOut = Enum_EasingDirection.InOut
};

local function applyDirection(u109: function, p110: any) -- Line: 520
    -- upvalues: Enum_EasingDirection (copy)
    return p110 ~= Enum_EasingDirection.In and (p110 == Enum_EasingDirection.Out and function(p111) -- Line: 523
        -- upvalues: u109 (copy)
        return 1 - u109(1 - p111);
    end or function(p112) -- Line: 479
        -- upvalues: u109 (copy)
        if p112 < 0.5 then
            return 0.5 * u109(p112 * 2);
        end;

        return 1 - 0.5 * u109((1 - p112) * 2);
    end) or u109;
end;

local function easingFromNames(p113: string?, p114: string?) -- Line: 528
    -- upvalues: u107 (copy), Enum_EasingStyle (copy), u108 (copy), Enum_EasingDirection (copy), u95 (copy)
    if p113 == "None" then
        return function(p115) -- Line: 530
            return p115 >= 1 and 1 or 0;
        end;
    end;

    local v116 = u108[p114 or "In"] or Enum_EasingDirection.In;
    local u117 = u95[u107[p113 or "Linear"] or Enum_EasingStyle.Linear] or u95[Enum_EasingStyle.Linear];

    return v116 ~= Enum_EasingDirection.In and (v116 == Enum_EasingDirection.Out and function(p118) -- Line: 523
        -- upvalues: u117 (copy)
        return 1 - u117(1 - p118);
    end or function(p119) -- Line: 479
        -- upvalues: u117 (copy)
        if p119 < 0.5 then
            return 0.5 * u117(p119 * 2);
        end;

        return 1 - 0.5 * u117((1 - p119) * 2);
    end) or u117;
end;

local u120 = {};

local function getCachedEasing(p121: string?, p122: string?) -- Line: 541
    -- upvalues: u120 (copy), easingFromNames (copy)
    local v123 = (p121 or "Linear") .. "|" .. (p122 or "In");
    local v124 = u120[v123];

    if v124 then
        return v124;
    end;

    local v125 = easingFromNames(p121, p122);
    u120[v123] = v125;

    return v125;
end;

local u147 = {
    number = function(p126: any, p127: any, p128: number) -- Line: 552, Name: number
        return p126 + (p127 - p126) * p128;
    end,

    Vector2 = function(p129: any, p130: any, p131: number) -- Line: 553, Name: Vector2
        return p129 + (p130 - p129) * p131;
    end,

    Vector3 = function(p132: any, p133: any, p134: number) -- Line: 554, Name: Vector3
        return p132:Lerp(p133, p134);
    end,

    Color3 = function(p135: any, p136: any, p137: number) -- Line: 555, Name: Color3
        return p135:Lerp(p136, p137);
    end,

    UDim = function(p138: any, p139: any, p140: number) -- Line: 556, Name: UDim
        return UDim.new(p138.Scale + (p139.Scale - p138.Scale) * p140, (math.floor(p138.Offset + (p139.Offset - p138.Offset) * p140)));
    end,

    UDim2 = function(p141: any, p142: any, p143: number) -- Line: 562, Name: UDim2
        return UDim2.new(p141.X.Scale + (p142.X.Scale - p141.X.Scale) * p143, math.floor(p141.X.Offset + (p142.X.Offset - p141.X.Offset) * p143), p141.Y.Scale + (p142.Y.Scale - p141.Y.Scale) * p143, (math.floor(p141.Y.Offset + (p142.Y.Offset - p141.Y.Offset) * p143)));
    end,

    CFrame = function(p144: any, p145: any, p146: number) -- Line: 570, Name: CFrame
        return p144:Lerp(p145, p146);
    end
};

local function buildInstanceTrack(p148: userdata) -- Line: 574
    -- upvalues: HttpService (copy)
    local Attribute = p148:GetAttribute("MeshEmitter");

    if not Attribute then
        return nil;
    end;

    local success, result = pcall(function() -- Line: 577
        -- upvalues: HttpService (ref), Attribute (copy)
        return HttpService:JSONDecode(Attribute);
    end);

    if not success or type(result) ~= "table" then
        return nil;
    end;

    local v149 = {};

    for i, v in pairs(result) do
        if type(v) == "table" and #v > 0 then
            table.sort(v, function(p150, p151) -- Line: 583
                return (p150.Time or 0) < (p151.Time or 0);
            end);
            v149[i] = {
                property = i,
                keys = v
            };
        end;
    end;

    return {
        _swapOrig = nil,
        _isExternal = false,
        instance = p148,
        groupType = p148:GetAttribute("GroupType"),
        tracks = v149,
        _cache = {},
        _firedEmitIdx = {}
    };
end;

local function collectTracks(p152: userdata) -- Line: 599
    -- upvalues: buildInstanceTrack (copy), HttpService (copy), parseExternalKeyPath (copy)
    local v153 = {};

    for _, descendant in ipairs(p152:GetDescendants()) do
        if descendant:GetAttribute("MeshEmitter") then
            local v154 = buildInstanceTrack(descendant);

            if v154 then
                table.insert(v153, v154);
            end;
        end;
    end;

    local u155 = p152:GetAttribute("MeshEmitterExternalTracks") or p152:GetAttribute("MeshEmitterExternal");

    if u155 then
        local success, result = pcall(function() -- Line: 615
            -- upvalues: HttpService (ref), u155 (ref)
            return HttpService:JSONDecode(u155);
        end);

        if success and type(result) == "table" then
            for i, v in pairs(result) do
                local v156 = false;

                if type(i) == "string" and (type(v) == "table" and #v > 0) then
                    local v157 = v[1];
                    v156 = type(v157) == "table" and (v157.Tracks ~= nil or v157.InstanceNames ~= nil) and true or v156;
                end;

                if v156 then
                    local v158 = i;

                    for _, v2 in ipairs(v) do
                        if type(v2) == "table" then
                            local Tracks = v2.Tracks;
                            local InstanceNames = v2.InstanceNames;
                            local InstanceTypes = v2.InstanceTypes;

                            if type(Tracks) == "table" and type(InstanceNames) == "table" then
                                local v159 = {};

                                for i2, v3 in pairs(Tracks) do
                                    if type(v3) == "table" and #v3 > 0 then
                                        table.sort(v3, function(p160, p161) -- Line: 638
                                            return (p160.Time or 0) < (p161.Time or 0);
                                        end);
                                        v159[i2] = {
                                            property = i2,
                                            keys = v3
                                        };
                                    end;
                                end;

                                if next(v159) ~= nil then
                                    local v162 = {};
                                    local v163 = {};
                                    local v164 = nil;
                                    local v165 = nil;

                                    for i2 = 1, #InstanceNames do
                                        local v166 = tostring(InstanceNames[i2]);
                                        table.insert(v162, v166);
                                        local v167 = type(InstanceTypes) ~= "table" and "" or tostring(InstanceTypes[i2] or "");
                                        table.insert(v163, v167);
                                        local _ = i2;
                                    end;

                                    if #v162 > 0 then
                                        v164 = v162[#v162];
                                    end;

                                    if #v163 > 0 and v163[#v163] ~= "" then
                                        v165 = v163[#v163];
                                    end;

                                    local v168 = ("GROUP:%s:%s"):format(v158, table.concat(v162, " > "));
                                    table.insert(v153, {
                                        instance = nil,
                                        _swapOrig = nil,
                                        _isExternal = true,
                                        groupType = v158,
                                        tracks = v159,
                                        _cache = {},
                                        _firedEmitIdx = {},
                                        _externalId = v168,
                                        _externalName = v164 or v168,
                                        _externalClass = v165,
                                        _externalPathNames = v162,
                                        _externalPathTypes = v163
                                    });
                                end;
                            end;
                        end;
                    end;
                elseif type(i) == "string" and type(v) == "table" then
                    local v169 = i;
                    local v170 = {};

                    for i2, v2 in pairs(v) do
                        if type(v2) == "table" and #v2 > 0 then
                            table.sort(v2, function(p171, p172) -- Line: 692
                                return (p171.Time or 0) < (p172.Time or 0);
                            end);
                            v170[i2] = {
                                property = i2,
                                keys = v2
                            };
                        end;
                    end;

                    if next(v170) ~= nil then
                        local v173, v174, v175, v176 = parseExternalKeyPath(v169);
                        table.insert(v153, {
                            instance = nil,
                            groupType = "External",
                            _swapOrig = nil,
                            _isExternal = true,
                            tracks = v170,
                            _cache = {},
                            _firedEmitIdx = {},
                            _externalId = v169,
                            _externalName = v175 or v169,
                            _externalClass = v176,
                            _externalPathNames = v173,
                            _externalPathTypes = v174
                        });
                    end;
                end;
            end;
        end;
    end;

    return v153;
end;

local function findSegment(p177: table, p178: number) -- Line: 725
    local v179 = #p177;

    if v179 ~= 0 then
        if p178 <= p177[1].Time then
            return 1, 1, p177[1], p177[1], 0;
        end;

        if p177[v179].Time <= p178 then
            return v179, v179, p177[v179], p177[v179], 1;
        end;

        local v180 = v179 - 1;
        local v181 = 1;

        while v181 < v180 do
            local v182 = v181 + math.floor((v180 - v181 + 1) / 2);

            if p177[v182].Time <= p178 then
                v181 = v182;
            else
                v180 = v182 - 1;
            end;
        end;

        local v183 = p177[v181];
        local v184 = p177[v181 + 1];
        local math_max_ret = math.max(1e-6, v184.Time - v183.Time);

        return v181, v181 + 1, v183, v184, (p178 - v183.Time) / math_max_ret;
    end;
end;

local function getCachedValue(p185: table, p186: number, p187: table, p188: string?, p189: userdata, p190: string) -- Line: 748
    -- upvalues: expectTypeFor (copy), deserialize (copy)
    if p185[p186] ~= nil then
        return p185[p186];
    end;

    local v191 = p188 or expectTypeFor(p189, p190);
    local v192 = deserialize(p187.Value, v191);
    p185[p186] = v192;

    return v192;
end;

local function processEmitBursts(p193: table, p194: number, p195: number) -- Line: 757
    -- upvalues: deserialize (copy)
    local instance = p193.instance;

    if not instance then
        return;
    end;

    local Emit = p193.tracks.Emit;

    if not (Emit and instance:IsA("ParticleEmitter")) then
        return;
    end;

    local keys = Emit.keys;

    for i = math.max(1, (p193._firedEmitIdx.Emit or 0) + 1), #keys do
        local v196 = keys[i];
        local v197;

        if v196.Time and (v196.Time <= p194 and p195 < v196.Time) then
            local v198 = tonumber(deserialize(v196.Value, "number")) or 0;

            if v198 > 0 then
                instance:Emit(v198);
            end;

            p193._firedEmitIdx.Emit = i;
            v197 = i;
        else
            if v196.Time and p194 < v196.Time then
                break;
            end;

            v197 = i;
        end;
    end;
end;

local function scaleCFrameOffset(p199, p200: number) -- Line: 777
    if p200 == 1 then
        return p199;
    end;

    return CFrame.fromMatrix(p199.Position * p200, p199.XVector, p199.YVector, p199.ZVector);
end;

local function scaleNumberSequence(p201: userdata, p202: number) -- Line: 783
    if p202 == 1 then
        return p201;
    end;

    local Keypoints = p201.Keypoints;
    local table_create_ret = table.create(#Keypoints);

    for i, v in ipairs(Keypoints) do
        table_create_ret[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p202);
    end;

    return NumberSequence.new(table_create_ret);
end;

local function scaleNumberSequenceStatic(p203: userdata, p204: number) -- Line: 793
    -- upvalues: scaleNumberSequence (copy)
    return scaleNumberSequence(p203, p204);
end;

local function isEffect(p205: userdata) -- Line: 798
    return p205:IsA("ColorCorrectionEffect") or (p205:IsA("BloomEffect") or p205:IsA("BlurEffect") or (p205:IsA("DepthOfFieldEffect") or p205:IsA("SunRaysEffect")));
end;

local function getScreenGuiRoot(p206: userdata) -- Line: 803
    while p206 and (p206 ~= game and p206.Parent) do
        if p206:IsA("ScreenGui") then
            return p206;
        end;

        p206 = p206.Parent;
    end;

    return nil;
end;

local function buildPath(p207: userdata, p208: userdata) -- Line: 812
    local v209 = {};

    while p208 and p208 ~= p207 do
        table.insert(v209, 1, p208.Name);
        p208 = p208.Parent;
    end;

    return v209;
end;

local function followPath(p210: userdata, p211: table) -- Line: 822
    for _, v in ipairs(p211) do
        p210 = p210:FindFirstChild(v);

        if not p210 then
            return nil;
        end;
    end;

    return p210;
end;

function u1.new(p212: userdata) -- Line: 833
    -- upvalues: u1 (copy), collectTracks (copy), HttpService (copy)
    local v213;

    if p212 then
        v213 = p212:IsA("Model");
    else
        v213 = p212;
    end;

    assert(v213, "MeshEmitterPlayer.new expects a Model");
    local v214 = setmetatable({}, u1);
    v214.Model = p212;
    v214.Primary = p212.PrimaryPart;
    v214.AnchorCFrame = v214.Primary and v214.Primary.CFrame or CFrame.new();
    v214.FPS = 60;
    v214.Speed = 1;
    v214.Scale = 1;
    v214.Looping = false;
    v214._tracks = collectTracks(p212);
    v214._running = false;
    v214._paused = false;
    v214._t = 0;
    v214._lastT = 0;
    v214._len = 0;
    v214._conn = nil;
    v214._onCompleted = {};
    v214._onEvent = {};
    v214._named = {};
    v214._events = {};
    v214._eventIdx = 0;
    v214._Offsets = {};
    v214._offsetsByName = {};
    v214._userEvents = {};
    v214._userEvtIdx = 0;
    v214._tracksByInstance = {};
    v214._externalById = {};
    v214._externalByName = {};

    for _, v in ipairs(v214._tracks) do
        if v._isExternal then
            local v215 = v._externalId or "";

            if v215 ~= "" then
                v214._externalById[v215] = v;
            end;

            local _externalName = v._externalName;

            if _externalName and _externalName ~= "" then
                v214._externalByName[_externalName] = v214._externalByName[_externalName] or {};
                table.insert(v214._externalByName[_externalName], v);
            end;
        elseif v.instance then
            v214._tracksByInstance[v.instance] = v;
        end;
    end;

    v214._origPartSize = {};
    v214._origMeshScale = {};
    v214._origParticleSize = {};

    for _, descendant in ipairs(p212:GetDescendants()) do
        if descendant:IsA("BasePart") then
            v214._origPartSize[descendant] = descendant.Size;

            for _, child in ipairs(descendant:GetChildren()) do
                if child:IsA("SpecialMesh") then
                    v214._origMeshScale[child] = child.Scale;
                end;
            end;
        elseif descendant:IsA("ParticleEmitter") then
            v214._origParticleSize[descendant] = descendant.Size;
        end;
    end;

    v214._lastAppliedStaticScale = 1;

    for _, v in ipairs(v214._tracks) do
        for _, v2 in pairs(v.tracks) do
            local v216 = v2.keys[#v2.keys];

            if v216 and (v216.Time and v216.Time > v214._len) then
                v214._len = v216.Time;
            end;
        end;
    end;

    local Attribute = p212:GetAttribute("MeshEmitterEvents");

    if Attribute then
        local success, result = pcall(function() -- Line: 912
            -- upvalues: HttpService (ref), Attribute (copy)
            return HttpService:JSONDecode(Attribute);
        end);

        if success and type(result) == "table" then
            table.sort(result, function(p217, p218) -- Line: 914
                return (p217.Time or 0) < (p218.Time or 0);
            end);
            v214._events = result;
        end;
    end;

    v214._spawnedVisuals = false;
    v214._liveEffects = {};
    v214._liveGuis = {};
    v214._uiRoots = {};
    v214._modelTransparencyCache = {};

    return v214;
end;

function u1.AssignExternal(u219: table, p220: string, p221: userdata?, p222: table?) -- Line: 936
    -- upvalues: resolveOrCreateUnder (copy), resolvePathUnder (copy)
    local v223 = tostring(p220 or "");

    if v223 == "" then
        return u219;
    end;

    local u224;

    if p222 and #p222 > 0 then
        u224 = {};

        for _, v in ipairs(p222) do
            u224[v] = true;
        end;
    else
        u224 = nil;
    end;

    local function splitTrackByFilter(p225: table, p226: table) -- Line: 952
        local v227 = {};
        local v228 = {};

        for i, v in pairs(p225.tracks) do
            if p226[i] then
                v227[i] = v;
                v228[i] = p225._cache[i];
                p225.tracks[i] = nil;
                p225._cache[i] = nil;
            end;
        end;

        local v229 = {
            instance = nil,
            _swapOrig = nil,
            _isExternal = true,
            groupType = p225.groupType,
            tracks = v227,
            _cache = v228,
            _firedEmitIdx = {}
        };
        local v230;

        if p225._externalId then
            v230 = p225._externalId .. ":filtered" or nil;
        else
            v230 = nil;
        end;

        v229._externalId = v230;
        v229._externalName = p225._externalName;
        v229._externalClass = p225._externalClass;
        v229._externalPathNames = p225._externalPathNames;
        v229._externalPathTypes = p225._externalPathTypes;

        return v229;
    end;

    local function bindTrack(p231: table, p232: userdata) -- Line: 985
        -- upvalues: u224 (ref), splitTrackByFilter (copy), u219 (copy)
        if not u224 then
            p231.instance = p232;
            u219._tracksByInstance[p232] = p231;

            return;
        end;

        local v233 = false;

        for i, _ in pairs(p231.tracks) do
            if u224[i] then
                v233 = true;
                break;
            end;
        end;

        if not v233 then
            return;
        end;

        local v234 = splitTrackByFilter(p231, u224);
        v234.instance = p232;
        table.insert(u219._tracks, v234);
        u219._tracksByInstance[p232] = v234;
    end;

    local function unbindTrack(p235: table) -- Line: 1006
        -- upvalues: u219 (copy)
        if p235.instance then
            u219._tracksByInstance[p235.instance] = nil;
        end;

        p235.instance = nil;
    end;

    if string.lower(v223) ~= "lighting" then
        local v236 = {};

        for _, v in ipairs(u219._tracks) do
            if v._isExternal and v.groupType == v223 then
                table.insert(v236, v);
            end;
        end;

        if #v236 > 0 then
            if p221 == nil then
                for _, v in ipairs(v236) do
                    if v.instance then
                        u219._tracksByInstance[v.instance] = nil;
                    end;

                    v.instance = nil;
                end;

                return u219;
            end;

            for _, v in ipairs(v236) do
                if u224 then
                    bindTrack(v, p221);
                else
                    local v237 = resolvePathUnder(p221, v223, v._externalPathNames, v._externalPathTypes);

                    if v237 then
                        bindTrack(v, v237);
                    end;
                end;
            end;

            u219:_evalAndApplyAt(u219._t, u219._t);

            return u219;
        end;

        local v238 = u219._externalById[v223];

        if not v238 then
            local v239 = u219._externalByName[v223];

            if v239 and #v239 > 0 then
                v238 = v239[1];
            end;
        end;

        if v238 then
            if p221 ~= nil then
                bindTrack(v238, p221);

                return u219;
            end;

            if v238.instance then
                u219._tracksByInstance[v238.instance] = nil;
            end;

            v238.instance = nil;

            return u219;
        end;

        local v240 = {};
        local v241 = {};
        local v242 = {};

        for _, v in ipairs(u219._tracks) do
            if v._isExternal then
                local groupType = v.groupType;

                if groupType and (groupType ~= "External" and not v240[groupType]) then
                    v240[groupType] = true;
                    table.insert(v241, groupType);
                end;
            end;
        end;

        for i, _ in pairs(u219._externalById) do
            table.insert(v242, i);
        end;

        warn(("[MeshEmitterPlayer] AssignExternal: no external track found for key \'%s\'. Available groups: [%s]. Available IDs: [%s]"):format(v223, table.concat(v241, ", "), #v242 > 5 and tostring(#v242) .. " entries" or table.concat(v242, ", ")));

        return u219;
    end;

    local function isLightingExternal(p243: table) -- Line: 1016
        if p243.groupType and string.lower((tostring(p243.groupType))) == "lighting" then
            return true;
        end;

        if p243._externalId and string.find(string.lower((tostring(p243._externalId))), "lighting", 1, true) then
            return true;
        end;

        if p243._externalPathNames then
            for _, v in ipairs(p243._externalPathNames) do
                if string.lower((tostring(v))) == "lighting" then
                    return true;
                end;
            end;
        end;

        return false;
    end;

    if p221 == nil then
        for _, v in ipairs(u219._tracks) do
            if v._isExternal and isLightingExternal(v) then
                if v.instance then
                    u219._tracksByInstance[v.instance] = nil;
                end;

                v.instance = nil;
            end;
        end;

        return u219;
    end;

    local u244 = {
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

    local function wantsLightingService(p245: table) -- Line: 1063
        -- upvalues: u244 (copy)
        for i, _ in pairs(p245.tracks) do
            if u244[i] then
                return true;
            end;
        end;

        return false;
    end;

    for _, v in ipairs(u219._tracks) do
        if v._isExternal and isLightingExternal(v) then
            local v246 = v;
            local v247 = false;

            for i, _ in pairs(v.tracks) do
                if u244[i] then
                    v247 = true;
                    break;
                end;
            end;

            local v248;

            if v247 then
                v248 = p221;
            else
                v248 = resolveOrCreateUnder(p221, v246._externalPathNames, v246._externalPathTypes);
            end;

            if v248 then
                bindTrack(v246, v248);
            end;
        end;
    end;

    u219:_evalAndApplyAt(u219._t, u219._t);

    return u219;
end;

function u1.AssignExternalByName(p249: table, p250: string, p251: userdata?, p252: table?) -- Line: 1172
    return p249:AssignExternal(p250, p251, p252);
end;

function u1.AssignAllExternalByClass(p253: table, p254: string, u255: function) -- Line: 1176
    for _, v in ipairs(p253._tracks) do
        if v._isExternal and v._externalClass == p254 then
            local u256 = {
                Id = v._externalId or "",
                Name = v._externalName,
                ClassName = v._externalClass,
                GroupType = v.groupType,
                Tracks = {}
            };
            local success, result = pcall(function() -- Line: 1186
                -- upvalues: u255 (copy), u256 (copy)
                return u255(u256);
            end);

            if success and (result and typeof(result) == "Instance") then
                v.instance = result;
                p253._tracksByInstance[result] = v;
            end;
        end;
    end;

    return p253;
end;

function u1.IgnoreProperty(p257: table, p258: any, p259: string) -- Line: 1201
    local v260 = tostring(p259 or "");

    if v260 == "" then
        return p257;
    end;

    for _, v in ipairs(p257._tracks) do
        local v261;

        if typeof(p258) == "Instance" then
            v261 = v.instance == p258;
        else
            local v262 = tostring(p258);
            v261 = v.instance ~= nil and v.instance.Name == v262 and true or v._externalName == v262;
        end;

        if v261 then
            v.tracks[v260] = nil;
            v._cache[v260] = nil;
            v._firedEmitIdx[v260] = nil;
        end;
    end;

    return p257;
end;

function u1.RedirectProperty(p263: table, p264: any, p265: string, p266: userdata) -- Line: 1226
    local v267 = tostring(p265 or "");

    if v267 == "" or typeof(p266) ~= "Instance" then
        return p263;
    end;

    local v268 = {};

    for _, v in ipairs(p263._tracks) do
        local v269;

        if typeof(p264) == "Instance" then
            v269 = v.instance == p264;
        else
            local v270 = tostring(p264);
            v269 = v.instance ~= nil and v.instance.Name == v270 and true or v._externalName == v270;
        end;

        if v269 and v.tracks[v267] then
            local v271 = {
                _swapOrig = nil,
                _externalId = nil,
                _externalName = nil,
                _externalClass = nil,
                _externalPathNames = nil,
                _externalPathTypes = nil,
                instance = p266,
                groupType = v.groupType,
                tracks = {
                    [v267] = v.tracks[v267]
                },
                _cache = {
                    [v267] = v._cache[v267]
                },
                _firedEmitIdx = {},
                _isExternal = v._isExternal
            };
            v.tracks[v267] = nil;
            v._cache[v267] = nil;
            v._firedEmitIdx[v267] = nil;
            table.insert(v268, v271);
        end;
    end;

    for _, v in ipairs(v268) do
        table.insert(p263._tracks, v);
        p263._tracksByInstance[p266] = v;
    end;

    return p263;
end;

function u1.SetAnchor(p272: table, p273) -- Line: 1267
    p272.AnchorCFrame = p273;

    return p272;
end;

function u1.GetAnchor(p274) -- Line: 1268
    return p274.AnchorCFrame;
end;

function u1.SetSpeed(p275: table, p276: number) -- Line: 1269
    p275.Speed = math.max(0, p276 or 1);

    return p275;
end;

function u1.SetScale(p277: table, p278: number) -- Line: 1270
    p277.Scale = math.max(0, p278 or 1);
    p277:_applyStaticScaleIfNeeded(true);

    return p277;
end;

function u1.GetScale(p279) -- Line: 1271
    return p279.Scale;
end;

function u1.OnCompleted(p280: table, p281: function) -- Line: 1272
    table.insert(p280._onCompleted, p281);

    return p280;
end;

function u1.OnEvent(p282: table, p283: function) -- Line: 1273
    table.insert(p282._onEvent, p283);

    return p282;
end;

function u1.Bind(p284: table, p285: string, p286: function) -- Line: 1274
    p284._named[p285] = p284._named[p285] or {};
    table.insert(p284._named[p285], p286);

    return p284;
end;

function u1.GetTime(p287) -- Line: 1277
    return p287._t;
end;

function u1.GetLength(p288) -- Line: 1278
    return p288._len;
end;

function u1.IsPlaying(p289) -- Line: 1279
    return p289._running and not p289._paused;
end;

function u1.IsPaused(p290) -- Line: 1280
    return p290._paused;
end;

function u1.SetLooping(p291: table, p292: boolean) -- Line: 1281
    p291.Looping = p292;

    return p291;
end;

function u1.AddTimeEvent(p293: table, p294: function, p295: number) -- Line: 1284
    local v296 = {
        Time = math.max(0, p295),
        Callback = p294
    };
    local v297 = false;

    for i = 1, #p293._userEvents do
        if v296.Time < p293._userEvents[i].Time then
            table.insert(p293._userEvents, i, v296);
            v297 = true;
            break;
        end;

        local _ = i;
    end;

    if not v297 then
        table.insert(p293._userEvents, v296);
    end;

    if v296.Time <= p293._t then
        p293._userEvtIdx = p293._userEvtIdx + 1;
    end;

    return p293;
end;

function u1.AddFrameEvent(p298: table, p299: function, p300: number) -- Line: 1295
    return p298:AddTimeEvent(p299, (p300 or 0) / (p298.FPS > 0 and (p298.FPS or 60) or 60));
end;

function u1.AddOffset(p301, p302) -- Line: 1301
    table.insert(p301._Offsets, p302);
    p301:_rebuildOffsetIndex();
end;

function u1._rebuildOffsetIndex(p303) -- Line: 1308
    local v304 = {};

    for _, v in pairs(p303._Offsets) do
        if v.Parts and v.Anchor then
            local v305 = v;

            for _, v2 in pairs(v.Parts) do
                v304[v2] = v305.Anchor;
            end;
        end;
    end;

    p303._offsetsByName = v304;
end;

function u1.AddFrameNamedEvent(p306: table, p307: string, p308: number, p309: string?) -- Line: 1320
    local v310 = {
        Kind = "User",
        Time = (p308 or 0) / (p306.FPS > 0 and (p306.FPS or 60) or 60),
        String = p307 .. (p309 and ": " .. p309 or "")
    };
    local v311 = false;

    for i = 1, #p306._events do
        if v310.Time < p306._events[i].Time then
            table.insert(p306._events, i, v310);
            v311 = true;
            break;
        end;

        local _ = i;
    end;

    if not v311 then
        table.insert(p306._events, v310);
    end;

    if v310.Time <= p306._t then
        p306._eventIdx = p306._eventIdx + 1;
    end;

    return p306;
end;

function u1._fireEvent(p312, p313) -- Line: 1333
    -- upvalues: parseParams (copy)
    for _, v in ipairs(p312._onEvent) do
        task.spawn(v, p313, p312);
    end;

    local v314 = tostring(p313.String or "");
    local string_find_ret = string.find(v314, ":", 1, true);
    local v315;

    if string_find_ret and string_find_ret > 1 then
        v315 = string.sub(v314, 1, string_find_ret - 1):gsub("^%s+", ""):gsub("%s+$", "");
        v314 = string.sub(v314, string_find_ret + 1):gsub("^%s+", ""):gsub("%s+$", "");
    else
        v315 = nil;
    end;

    if v315 and p312._named[v315] then
        local v316 = {
            Time = p313.Time,
            Name = v315,
            Payload = v314,
            Params = parseParams(v314 or ""),
            Kind = p313.Kind,
            String = p313.String
        };

        for _, v in ipairs(p312._named[v315]) do
            task.spawn(v, v316, p312);
        end;
    end;
end;

function u1._applyStaticScaleIfNeeded(u317: table, p318: boolean?) -- Line: 1346
    -- upvalues: scaleNumberSequence (copy)
    if not p318 and u317._lastAppliedStaticScale == u317.Scale then
        return;
    end;

    local Scale = u317.Scale;

    local function hasTrack(p319: userdata, p320: string) -- Line: 1349
        -- upvalues: u317 (copy)
        local v321 = u317._tracksByInstance[p319];
        local v322;

        if v321 == nil or v321.tracks[p320] == nil then
            v322 = false;
        else
            v322 = #v321.tracks[p320].keys > 0;
        end;

        return v322;
    end;

    for i, v in pairs(u317._origPartSize) do
        if i.Parent then
            local v323 = u317._tracksByInstance[i];
            local v324;

            if v323 == nil or v323.tracks.Size == nil then
                v324 = false;
            else
                v324 = #v323.tracks.Size.keys > 0;
            end;

            if not v324 then
                i.Size = v * Scale;
            end;
        end;

        for _, child in ipairs(i:GetChildren()) do
            if child:IsA("SpecialMesh") then
                local v325 = u317._origMeshScale[child];

                if v325 and child.Parent then
                    local v326 = u317._tracksByInstance[child];
                    local v327;

                    if v326 == nil or v326.tracks.Scale == nil then
                        v327 = false;
                    else
                        v327 = #v326.tracks.Scale.keys > 0;
                    end;

                    if not v327 then
                        child.Scale = v325 * Scale;
                    end;
                end;
            end;
        end;
    end;

    for i, v in pairs(u317._origParticleSize) do
        if i.Parent then
            local v328 = u317._tracksByInstance[i];
            local v329;

            if v328 == nil or v328.tracks.Size == nil then
                v329 = false;
            else
                v329 = #v328.tracks.Size.keys > 0;
            end;

            if not v329 then
                i.Size = scaleNumberSequence(v, Scale);
            end;
        end;
    end;

    u317._lastAppliedStaticScale = Scale;
end;

local function applyProperty(u330: userdata, u331: string, u332: any, p333, p334: number, p335: table?) -- Line: 1369
    -- upvalues: scaleNumberSequence (copy)
    if u331 == "CFrame" and typeof(u332) == "CFrame" then
        if p334 ~= 1 then
            u332 = CFrame.fromMatrix(u332.Position * p334, u332.XVector, u332.YVector, u332.ZVector);
        end;

        local u336 = p333 * u332;

        if u330:IsA("BasePart") then
            u330.CFrame = u336;

            return;
        end;

        if u330:IsA("Attachment") then
            u330.WorldCFrame = u336;

            return;
        end;

        if u330:IsA("Model") then
            u330:PivotTo(u336);

            return;
        end;

        if u330:IsA("ValueBase") then
            pcall(function() -- Line: 1380
                -- upvalues: u330 (copy), u336 (copy)
                u330.Value = u336;
            end);
        end;

        return;
    end;

    if typeof(u332) == "Vector3" and (u331 == "Size" and u330:IsA("BasePart")) then
        u330[u331] = u332 * p334;

        return;
    end;

    if typeof(u332) == "Vector3" and (u331 == "Position" and u330:IsA("Attachment")) then
        u330[u331] = u332 * p334;

        return;
    end;

    if u330:IsA("ParticleEmitter") and (u331 == "Size" and typeof(u332) == "NumberSequence") then
        u330[u331] = scaleNumberSequence(u332, p334);

        return;
    end;

    if u330:IsA("Model") then
        if u331 == "Scale" then
            local v337 = nil;

            if typeof(u332) ~= "number" then
                if typeof(u332) == "NumberRange" then
                    u332 = u332.Max;
                elseif typeof(u332) == "Vector2" then
                    u332 = u332.Y;
                elseif typeof(u332) == "Vector3" then
                    u332 = u332.X;
                else
                    local v338 = tostring(u332);
                    u332 = tonumber(v338) or v337;
                end;
            end;

            if u332 ~= nil then
                u330:ScaleTo(u332);
            end;

            return;
        end;

        if u331 == "Transparency" then
            local v339 = typeof(u332) == "number" and u332 and u332 or 0;

            if not p335 then
                for _, descendant in u330:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant.Transparency = v339;
                    end;
                end;

                return;
            end;

            local v340 = p335[u330];

            if not v340 then
                v340 = {};

                for _, descendant in u330:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        v340[descendant] = descendant.Transparency;
                    end;
                end;

                p335[u330] = v340;
            end;

            for i, v in pairs(v340) do
                if i.Parent then
                    i.Transparency = v + (1 - v) * v339;
                end;
            end;

            return;
        end;
    end;

    if u330:IsA("Beam") or u330:IsA("Trail") then
        if u331 == "Color" then
            local v341 = nil;

            if typeof(u332) == "ColorSequence" then
                v341 = u332;
            elseif typeof(u332) == "Color3" then
                v341 = ColorSequence.new(u332);
            end;

            if v341 then
                u330.Color = v341;
            end;

            return;
        end;

        if u331 == "Transparency" then
            local v342 = nil;

            if typeof(u332) == "NumberSequence" then
                v342 = u332;
            elseif typeof(u332) == "number" then
                v342 = NumberSequence.new(u332);
            end;

            if v342 then
                u330.Transparency = v342;
            end;

            return;
        end;
    end;

    if u330:IsA("Beam") or u330:IsA("Trail") then
        if u331 == "Color" then
            local v343 = nil;

            if typeof(u332) == "ColorSequence" then
                v343 = u332;
            elseif typeof(u332) == "Color3" then
                v343 = ColorSequence.new(u332);
            end;

            if v343 then
                u330.Color = v343;
            end;

            return;
        end;

        if u331 == "Transparency" then
            local v344 = nil;

            if typeof(u332) == "NumberSequence" then
                v344 = u332;
            elseif typeof(u332) == "number" then
                v344 = NumberSequence.new(u332);
            end;

            if v344 then
                u330.Transparency = v344;
            end;

            return;
        end;
    end;

    if u330:IsA("ValueBase") then
        pcall(function() -- Line: 1511
            -- upvalues: u330 (copy), u332 (copy)
            u330.Value = u332;
        end);

        return;
    end;

    pcall(function() -- Line: 1517
        -- upvalues: u330 (copy), u331 (copy), u332 (copy)
        u330[u331] = u332;
    end);
end;

function u1._spawnRuntimeVisualsIfNeeded(p345) -- Line: 1523
    -- upvalues: Lighting (copy), isEffect (copy), RunService (copy), getScreenGuiRoot (copy), Players (copy), buildPath (copy), followPath (copy)
    if p345._spawnedVisuals then
        return;
    end;

    p345._spawnedVisuals = true;

    for _, v in ipairs(p345._tracks) do
        local instance = v.instance;

        if instance and (instance:GetAttribute("GroupType") == "Lighting" and instance:IsDescendantOf(p345.Model)) then
            local v346;

            if (instance:GetAttribute("LightingTarget") or "Lighting") == "Terrain" then
                v346 = workspace:FindFirstChildOfClass("Terrain");
            else
                v346 = Lighting;
            end;

            if v346 then
                local success, result = pcall(function() -- Line: 1541
                    -- upvalues: instance (copy)
                    return instance:Clone();
                end);

                if success and result then
                    result.Parent = v346;
                    p345._tracksByInstance[v.instance] = nil;
                    v._swapOrig = v.instance;
                    v.instance = result;
                    p345._tracksByInstance[v.instance] = v;
                    table.insert(p345._liveEffects, result);
                end;
            end;
        end;
    end;

    for _, v in ipairs(p345._tracks) do
        local instance = v.instance;

        if instance and (isEffect(instance) and not (instance:GetAttribute("LightingTarget") or v._swapOrig)) then
            local success, result = pcall(function() -- Line: 1562
                -- upvalues: instance (copy)
                return instance:Clone();
            end);

            if success and result then
                local v347;

                if instance.Parent and (instance.Parent:IsA("Camera") and RunService:IsClient()) then
                    v347 = workspace.CurrentCamera;
                else
                    v347 = nil;
                end;

                if v347 then
                    result.Parent = v347;
                else
                    result.Parent = Lighting;
                end;

                p345._tracksByInstance[v.instance] = nil;
                v._swapOrig = v.instance;
                v.instance = result;
                p345._tracksByInstance[v.instance] = v;
                table.insert(p345._liveEffects, result);
            end;
        end;
    end;

    local v348 = {};

    for _, v in ipairs(p345._tracks) do
        local instance = v.instance;

        if instance and (instance.Parent and instance:IsA("GuiObject")) then
            local u349 = getScreenGuiRoot(instance);

            if u349 and (u349:IsDescendantOf(p345.Model) and not v348[u349]) then
                v348[u349] = true;
                local v350 = nil;

                if RunService:IsClient() then
                    local LocalPlayer = Players.LocalPlayer;

                    if LocalPlayer then
                        v350 = LocalPlayer:FindFirstChildOfClass("PlayerGui");
                    end;
                end;

                local v351;

                if v350 then
                    v351 = v350;
                else
                    local v352;
                    v352, v351 = pcall(function() -- Line: 1598
                        return game:GetService("StarterGui");
                    end);

                    if not v352 then
                        v351 = v350;
                    end;
                end;

                if v351 then
                    local success, result = pcall(function() -- Line: 1603
                        -- upvalues: u349 (copy)
                        return u349:Clone();
                    end);

                    if success and result then
                        result.ResetOnSpawn = false;
                        result.Parent = v351;
                        table.insert(p345._liveGuis, result);
                        table.insert(p345._uiRoots, u349);

                        for _, v2 in ipairs(p345._tracks) do
                            local instance2 = v2.instance;

                            if instance2 and instance2:IsDescendantOf(u349) then
                                local v353 = followPath(result, (buildPath(u349, instance2)));

                                if v353 then
                                    p345._tracksByInstance[v2.instance] = nil;
                                    v2._swapOrig = v2.instance;
                                    v2.instance = v353;
                                    p345._tracksByInstance[v353] = v2;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

function u1._cleanupRuntimeVisuals(p354) -- Line: 1631
    for _, v in ipairs(p354._tracks) do
        if v._swapOrig then
            if v.instance then
                p354._tracksByInstance[v.instance] = nil;
            end;

            v.instance = v._swapOrig;
            p354._tracksByInstance[v.instance] = v;
            v._swapOrig = nil;
        end;
    end;

    for _, v in ipairs(p354._liveEffects) do
        if v and v.Parent then
            v:Destroy();
        end;
    end;

    p354._liveEffects = {};

    for _, v in ipairs(p354._liveGuis) do
        if v and v.Parent then
            v:Destroy();
        end;
    end;

    p354._liveGuis = {};
    p354._uiRoots = {};
    p354._spawnedVisuals = false;
end;

function u1._processEmbeddedEvents(p355: table, p356: number, p357: number) -- Line: 1649
    local _events = p355._events;

    if #_events == 0 then
        return;
    end;

    local v358 = p355._eventIdx + 1;

    while v358 <= #_events do
        local v359 = _events[v358];
        local v360 = tonumber(v359.Time) or 0;

        if v360 <= p356 and p357 < v360 then
            p355:_fireEvent(v359);
            p355._eventIdx = v358;
            v358 = v358 + 1;
        else
            if p356 < v360 then
                return;
            end;

            if p355._eventIdx < v358 then
                p355._eventIdx = v358;
            end;

            v358 = v358 + 1;
        end;
    end;
end;

function u1._processUserEvents(p361: table, p362: number, p363: number) -- Line: 1665
    if #p361._userEvents == 0 then
        return;
    end;

    local v364 = p361._userEvtIdx + 1;

    while v364 <= #p361._userEvents do
        local v365 = p361._userEvents[v364];

        if v365.Time <= p362 and p363 < v365.Time then
            if typeof(v365.Callback) == "function" then
                task.spawn(v365.Callback, p361);
            end;

            p361._userEvtIdx = v364;
            v364 = v364 + 1;
        else
            if p362 < v365.Time then
                return;
            end;

            if p361._userEvtIdx < v364 then
                p361._userEvtIdx = v364;
            end;

            v364 = v364 + 1;
        end;
    end;
end;

function u1._evalAndApplyAt(p366: table, p367: number, p368: number) -- Line: 1683
    -- upvalues: processEmitBursts (copy), findSegment (copy), u120 (copy), easingFromNames (copy), expectTypeFor (copy), deserialize (copy), u147 (copy), applyProperty (copy)
    p366:_applyStaticScaleIfNeeded(false);
    p366:_processEmbeddedEvents(p367, p368);
    p366:_processUserEvents(p367, p368);
    local _offsetsByName = p366._offsetsByName;

    for i, v in ipairs(p366._tracks) do
        local instance = v.instance;

        if instance and (instance.Parent or instance:IsA("ValueBase")) then
            local v369;

            if instance:IsA("ValueBase") and not v._diagDone then
                v._diagDone = true;
                v369 = v;
                local v370 = {};

                for i2, v2 in pairs(v.tracks) do
                    local v371 = i2 .. "(" .. tostring(#v2.keys) .. " keys)";
                    table.insert(v370, v371);
                end;

                warn(("[MeshEmitter DIAG] ValueBase track found at index %d: inst=%s, class=%s, parent=%s, tracks=[%s]"):format(i, tostring(instance), instance.ClassName, tostring(instance.Parent), table.concat(v370, ", ")));
            else
                v369 = v;
            end;

            processEmitBursts(v369, p367, p368);

            for i2, v2 in pairs(v369.tracks) do
                if i2 ~= "Emit" then
                    local v372, v373, v374, v375, v376 = findSegment(v2.keys, p367);

                    if v372 then
                        local Style = v374.Style;
                        local Direction = v374.Direction;
                        local v377 = (Style or "Linear") .. "|" .. (Direction or "In");
                        local v378 = u120[v377];

                        if not v378 then
                            v378 = easingFromNames(Style, Direction);
                            u120[v377] = v378;
                        end;

                        local v379 = v378(v376);
                        v369._cache[i2] = v369._cache[i2] or {};
                        local v380 = v369._cache[i2];
                        local v381 = expectTypeFor(instance, i2);
                        local v382;

                        if v380[v372] == nil then
                            local v383 = v381 or expectTypeFor(instance, i2);
                            v382 = deserialize(v374.Value, v383);
                            v380[v372] = v382;
                        else
                            v382 = v380[v372];
                        end;

                        local v384;

                        if v380[v373] == nil then
                            local v385 = v381 or expectTypeFor(instance, i2);
                            v384 = deserialize(v375.Value, v385);
                            v380[v373] = v384;
                        else
                            v384 = v380[v373];
                        end;

                        local v386 = typeof(v382);

                        if v386 == "Instance" then
                            v386 = v382.ClassName;
                        end;

                        local v387 = typeof(v384);

                        if v387 == "Instance" then
                            v387 = v384.ClassName;
                        end;

                        if v386 == v387 then
                            local v388 = u147[v386];

                            if v388 then
                                v382 = v388(v382, v384, v379);
                            elseif v376 >= 1 then
                                v382 = v384 or v382;
                            end;
                        elseif v376 >= 1 then
                            v382 = v384 or v382;
                        end;

                        local v389 = _offsetsByName[instance.Name];
                        applyProperty(instance, i2, v382, v389 and p366.AnchorCFrame * v389 or p366.AnchorCFrame, p366.Scale, p366._modelTransparencyCache);
                    end;
                end;
            end;
        end;
    end;
end;

function u1.Play(u390: table, p391: number?) -- Line: 1752
    -- upvalues: RunService (copy)
    if u390._running then
        u390._paused = false;

        return u390;
    end;

    if p391 ~= nil then
        u390:SetTime(p391);
    end;

    if not pcall(function() -- Line: 1756
        -- upvalues: u390 (copy)
        u390:_spawnRuntimeVisualsIfNeeded();
    end) then
        warn("[MeshEmitterPlayer] Visuals spawn skipped (non-fatal).");
    end;

    u390._running = true;
    u390._paused = false;
    u390._conn = RunService.Heartbeat:Connect(function(p392) -- Line: 1762
        -- upvalues: u390 (copy)
        if not u390._running or u390._paused then
            return;
        end;

        local _t = u390._t;
        u390._t = u390._t + p392 * u390.Speed;

        if u390._t >= u390._len then
            u390._t = u390._len;
        end;

        u390:_evalAndApplyAt(u390._t, _t);

        if u390._t >= u390._len then
            if u390.Looping then
                u390._t = 0;
                u390._lastT = 0;
                u390._eventIdx = 0;
                u390._userEvtIdx = 0;

                for _, v in ipairs(u390._tracks) do
                    local v393 = v;

                    for i, _ in pairs(v._firedEmitIdx) do
                        v393._firedEmitIdx[i] = 0;
                    end;
                end;

                for _, v in ipairs(u390._onCompleted) do
                    task.spawn(v);
                end;
            else
                u390:_cleanupRuntimeVisuals();
                u390:_restoreModelTransparencies();
                u390._running = false;

                if u390._conn then
                    u390._conn:Disconnect();
                    u390._conn = nil;
                end;

                for _, v in ipairs(u390._onCompleted) do
                    task.spawn(v);
                end;
            end;
        end;

        u390._lastT = u390._t;
    end);

    return u390;
end;

function u1.Pause(p394) -- Line: 1797
    p394._paused = true;

    return p394;
end;

function u1._restoreModelTransparencies(p395) -- Line: 1800
    if not p395._modelTransparencyCache then
        return;
    end;

    for _, v in pairs(p395._modelTransparencyCache) do
        for i, v2 in pairs(v) do
            if i.Parent then
                pcall(function() -- Line: 1805
                    -- upvalues: i (copy), v2 (copy)
                    i.Transparency = v2;
                end);
            end;
        end;
    end;

    p395._modelTransparencyCache = {};
end;

function u1.Stop(p396: table, p397: boolean?) -- Line: 1812
    p396._running = false;
    p396._paused = false;

    if p396._conn then
        p396._conn:Disconnect();
        p396._conn = nil;
    end;

    p396:_cleanupRuntimeVisuals();
    p396:_restoreModelTransparencies();

    if p397 then
        p396._t = 0;
        p396._lastT = 0;
        p396._eventIdx = 0;
        p396._userEvtIdx = 0;
        p396:_applyStaticScaleIfNeeded(true);
        p396:_evalAndApplyAt(p396._t, 0);
    end;

    return p396;
end;

function u1.SetTime(p398: table, p399: number) -- Line: 1826
    local math_clamp_ret = math.clamp(p399, 0, p398._len);
    p398._lastT = math_clamp_ret;
    p398._t = math_clamp_ret;

    if #p398._events > 0 then
        local v400 = 0;

        for i, v in ipairs(p398._events) do
            if (v.Time or 0) > math_clamp_ret then
                break;
            end;

            v400 = i;
        end;

        p398._eventIdx = v400;
    end;

    if #p398._userEvents > 0 then
        local v401 = 0;

        for i, v in ipairs(p398._userEvents) do
            if (v.Time or 0) > math_clamp_ret then
                break;
            end;

            v401 = i;
        end;

        p398._userEvtIdx = v401;
    end;

    p398:_applyStaticScaleIfNeeded(false);
    p398:_evalAndApplyAt(p398._t, p398._t);

    return p398;
end;

u1.Seek = u1.SetTime;

function u1.Destroy(p402) -- Line: 1852
    p402:Stop();
    p402._tracks = {};
    p402._onCompleted = {};
    p402._onEvent = {};
    p402._named = {};
    p402._events = {};
    p402._userEvents = {};
    p402._tracksByInstance = {};
    p402._externalById = {};
    p402._externalByName = {};
    p402._origPartSize = {};
    p402._origMeshScale = {};
    p402._origParticleSize = {};
    p402._Offsets = {};
    p402._offsetsByName = {};
    p402._modelTransparencyCache = {};
end;

return {
    new = function(p403: userdata) -- Line: 1871, Name: new
        -- upvalues: u1 (copy)
        return u1.new(p403);
    end
};