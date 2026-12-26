-- ModuleScript: EffectMath
-- Path: ReplicatedStorage/Resources/VoidEmitter/EffectMath

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Get = require(script.Parent.Runtime.Attributes).Get;
local u1 = {
    Get = Get
};
local u2 = {};

function u1.Names(p3) -- Line: 12
    -- upvalues: u2 (copy)
    local v4 = u2[p3];

    if not v4 then
        v4 = {
            Start = p3 .. "_Start",
            End = p3 .. "_End",
            Curve = p3 .. "_Curve",
            Duration = p3 .. "_Duration",
            Style = p3 .. "_EasingStyle",
            Direction = p3 .. "_EasingDirection"
        };
        u2[p3] = v4;
    end;

    return v4;
end;

function u1.Finite(p5, p6) -- Line: 30
    if typeof(p5) == "number" and (p5 == p5 and (math.abs(p5) < (1 / 0) and p5)) then
        p6 = p5;
    end;

    return p6;
end;

function u1.Number(p7, p8, p9) -- Line: 33
    -- upvalues: u1 (copy), Get (copy)
    return u1.Finite(Get(p7, p8), p9);
end;

function u1.Sample(p10, p11, p12, p13) -- Line: 36
    -- upvalues: u1 (copy)
    local v14 = typeof(p10);

    if v14 == "number" then
        return u1.Finite(p10, p12);
    end;

    if v14 == "NumberRange" then
        return p10.Min + (p10.Max - p10.Min) * (p13 or 0.5);
    end;

    if v14 ~= "NumberSequence" and v14 ~= "ColorSequence" then
        if p10 == nil then
            return p12;
        end;

        return p10;
    end;

    local math_clamp_ret = math.clamp(p11, 0, 1);
    local Keypoints = p10.Keypoints;

    if Keypoints[#Keypoints].Time <= math_clamp_ret then
        return Keypoints[#Keypoints].Value;
    end;

    for i = 2, #Keypoints do
        local v15 = Keypoints[i - 1];
        local v16 = Keypoints[i];

        if math_clamp_ret <= v16.Time then
            return u1.Lerp(v15.Value, v16.Value, (math_clamp_ret - v15.Time) / math.max(1e-6, v16.Time - v15.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

function u1.Lerp(p17, p18, p19) -- Line: 63
    -- upvalues: u1 (copy)
    if typeof(p17) ~= typeof(p18) then
        if p19 < 1 then
            return p17;
        end;

        return p18;
    end;

    local v20 = typeof(p17);

    if v20 == "number" or (v20 == "Vector3" or v20 == "Vector2") then
        return p17 + (p18 - p17) * p19;
    end;

    if v20 == "CFrame" or (v20 == "Color3" or v20 == "UDim2") then
        return p17:Lerp(p18, p19);
    end;

    if v20 == "NumberRange" then
        return NumberRange.new(p17.Min + (p18.Min - p17.Min) * p19, p17.Max + (p18.Max - p17.Max) * p19);
    end;

    if v20 == "NumberSequence" or v20 == "ColorSequence" then
        return u1.SequenceLerp(p17, p18, p19);
    end;

    if p19 < 1 then
        return p17;
    end;

    return p18;
end;

local function around(p21, p22) -- Line: 91
    local v23 = p21[#p21];

    if v23.Time <= p22 and typeof(v23.Value) == "Color3" then
        return v23.Value;
    end;

    local v24 = nil;
    local v25 = nil;

    for _, v in p21 do
        if v.Time == p22 then
            v25 = v;
            v24 = v25;
            local v26 = v25;
            v25 = v24;
            v26 = v24;
            break;
        end;

        if p22 < v.Time then
            v25 = v;
            break;
        end;

        v24 = v;
    end;

    local v27 = v24 or v25;
    local v28 = v25 or v24;
    local v29 = v28.Time > v27.Time and ((p22 - v27.Time) / (v28.Time - v27.Time) or 0) or 0;

    if typeof(v27.Value) == "Color3" then
        return v27.Value:Lerp(v28.Value, v29);
    end;

    return v27.Value + (v28.Value - v27.Value) * v29, v27.Envelope + (v28.Envelope - v27.Envelope) * v29;
end;

function u1.SequenceLerp(p30, p31, u32) -- Line: 115
    -- upvalues: around (copy)
    local v33 = typeof(p30);

    if v33 ~= typeof(p31) or v33 ~= "NumberSequence" and v33 ~= "ColorSequence" then
        if u32 < 1 then
            return p30;
        end;

        return p31;
    end;

    if v33 == "ColorSequence" then
        local v34 = {};

        for i, v in p31.Keypoints do
            local v35 = around(p30.Keypoints, v.Time):Lerp(v.Value, u32);
            v34[i] = ColorSequenceKeypoint.new(v.Time, Color3.new(math.clamp(v35.R, 0, 1), math.clamp(v35.G, 0, 1), (math.clamp(v35.B, 0, 1))));
        end;

        return ColorSequence.new(v34);
    end;

    local v36 = {};

    local function key(p37, p38, p39, p40, p41) -- Line: 132
        -- upvalues: u32 (copy)
        return NumberSequenceKeypoint.new(p37, p38 + (p40 - p38) * u32, (math.max(0, p39 + (p41 - p39) * u32)));
    end;

    local v42 = {};
    local v43 = {};

    for _, v in p30.Keypoints do
        local v44, v45 = around(p31.Keypoints, v.Time);
        table.insert(v36, key(v.Time, v.Value, v.Envelope, v44, v45));
        v42[v.Time] = true;
    end;

    for _, v in p31.Keypoints do
        if not v42[v.Time] then
            local v46, v47 = around(p30.Keypoints, v.Time);
            table.insert(v43, key(v.Time, v46, v47, v.Value, v.Envelope));
        end;
    end;

    local v48 = 1;
    local v49 = 1;
    local v50 = {};

    while v48 <= #v36 or v49 <= #v43 do
        if #v43 < v49 or v48 <= #v36 and v36[v48].Time <= v43[v49].Time then
            table.insert(v50, v36[v48]);
            v48 = v48 + 1;
        else
            table.insert(v50, v43[v49]);
            v49 = v49 + 1;
        end;
    end;

    local v51;

    if #v50 > 20 then
        local v52 = (#v50 - 1) / 19;
        v51 = {};

        for i = 0, 19 do
            v51[i + 1] = v50[math.floor(i * v52 + 1)];
            local _ = i;
        end;

        if v51[20].Time < v50[#v50].Time then
            v51[20] = v50[#v50];
        end;
    else
        v51 = v50;
    end;

    return NumberSequence.new(v51);
end;

local function linear(p53) -- Line: 173
    if p53 < 0.04045 then
        return p53 / 12.92;
    end;

    return ((p53 + 0.055) / 1.055) ^ 2.4;
end;

local function gamma(p54) -- Line: 179
    local math_clamp_ret = math.clamp(p54, 0, 1);

    if math_clamp_ret < 0.0031308 then
        return math_clamp_ret * 12.92;
    end;

    return 1.055 * math_clamp_ret ^ 0.4166666666666667 - 0.055;
end;

local function root(p55) -- Line: 186
    if p55 < 0 then
        return -(-p55) ^ 0.3333333333333333;
    end;

    return p55 ^ 0.3333333333333333;
end;

local function toLab(p56) -- Line: 192
    local R = p56.R;
    local v57;

    if R < 0.04045 then
        v57 = R / 12.92;
    else
        v57 = ((R + 0.055) / 1.055) ^ 2.4;
    end;

    local G = p56.G;
    local v58;

    if G < 0.04045 then
        v58 = G / 12.92;
    else
        v58 = ((G + 0.055) / 1.055) ^ 2.4;
    end;

    local B = p56.B;
    local v59;

    if B < 0.04045 then
        v59 = B / 12.92;
    else
        v59 = ((B + 0.055) / 1.055) ^ 2.4;
    end;

    local v60 = v57 * 0.4122214708 + v58 * 0.5363325363 + v59 * 0.0514459929;
    local v61;

    if v60 < 0 then
        v61 = -(-v60) ^ 0.3333333333333333;
    else
        v61 = v60 ^ 0.3333333333333333;
    end;

    local v62 = v57 * 0.2119034982 + v58 * 0.6806995451 + v59 * 0.1073969566;
    local v63;

    if v62 < 0 then
        v63 = -(-v62) ^ 0.3333333333333333;
    else
        v63 = v62 ^ 0.3333333333333333;
    end;

    local v64 = v57 * 0.0883024619 + v58 * 0.2817188376 + v59 * 0.6299787005;
    local v65;

    if v64 < 0 then
        v65 = -(-v64) ^ 0.3333333333333333;
    else
        v65 = v64 ^ 0.3333333333333333;
    end;

    return Vector3.new(v61 * 0.2104542553 + v63 * 0.793617785 - v65 * 0.0040720468, v61 * 1.9779984951 - v63 * 2.428592205 + v65 * 0.4505937099, v61 * 0.0259040371 + v63 * 0.7827717662 - v65 * 0.808675766);
end;

local function fromLab(p66) -- Line: 203
    local v67 = (p66.X + p66.Y * 0.3963377774 + p66.Z * 0.2158037573) ^ 3;
    local v68 = (p66.X - p66.Y * 0.1055613458 - p66.Z * 0.0638541728) ^ 3;
    local v69 = (p66.X - p66.Y * 0.0894841775 - p66.Z * 1.291485548) ^ 3;
    local Color3_new = Color3.new;
    local math_clamp_ret = math.clamp(v67 * 4.0767416621 - v68 * 3.3077115913 + v69 * 0.2309699292, 0, 1);
    local v70;

    if math_clamp_ret < 0.0031308 then
        v70 = math_clamp_ret * 12.92;
    else
        v70 = 1.055 * math_clamp_ret ^ 0.4166666666666667 - 0.055;
    end;

    local math_clamp_ret2 = math.clamp(-v67 * 1.2684380046 + v68 * 2.6097574011 - v69 * 0.3413193965, 0, 1);
    local v71;

    if math_clamp_ret2 < 0.0031308 then
        v71 = math_clamp_ret2 * 12.92;
    else
        v71 = 1.055 * math_clamp_ret2 ^ 0.4166666666666667 - 0.055;
    end;

    local math_clamp_ret3 = math.clamp(-v67 * 0.0041960863 - v68 * 0.7034186147 + v69 * 1.707614701, 0, 1);
    local v72;

    if math_clamp_ret3 < 0.0031308 then
        v72 = math_clamp_ret3 * 12.92;
    else
        v72 = 1.055 * math_clamp_ret3 ^ 0.4166666666666667 - 0.055;
    end;

    return Color3_new(v70, v71, v72);
end;

function u1.Blend(p73, p74, p75) -- Line: 213
    -- upvalues: u1 (copy), fromLab (copy), toLab (copy)
    if typeof(p73) ~= "Color3" or typeof(p74) ~= "Color3" then
        return u1.Lerp(p73, p74, p75);
    end;

    if p73 == p74 then
        return p73;
    end;

    return fromLab(toLab(p73):Lerp(toLab(p74), p75));
end;

function u1.Tween(u76, u77, u78) -- Line: 223
    -- upvalues: u1 (copy)
    local v79 = typeof(u76);

    if v79 == typeof(u77) then
        if v79 == "Color3" then
            return u1.Blend(u76, u77, u78);
        end;

        if v79 == "number" or (v79 == "Vector3" or v79 == "Vector2") then
            return u76 + (u77 - u76) * u78;
        end;

        if v79 == "CFrame" or (v79 == "UDim2" or (v79 == "NumberRange" or (v79 == "NumberSequence" or v79 == "ColorSequence"))) then
            return u1.Lerp(u76, u77, u78);
        end;

        if v79 == "UDim" then
            return UDim.new(u76.Scale + (u77.Scale - u76.Scale) * u78, u76.Offset + (u77.Offset - u76.Offset) * u78);
        end;

        if v79 == "Rect" then
            return Rect.new(u76.Min:Lerp(u77.Min, u78), u76.Max:Lerp(u77.Max, u78));
        end;

        if v79 == "PhysicalProperties" then
            local function mix(p80) -- Line: 242
                -- upvalues: u76 (copy), u77 (copy), u78 (copy)
                return u76[p80] + (u77[p80] - u76[p80]) * u78;
            end;

            return PhysicalProperties.new(u76.Density + (u77.Density - u76.Density) * u78, u76.Friction + (u77.Friction - u76.Friction) * u78, u76.Elasticity + (u77.Elasticity - u76.Elasticity) * u78, u76.FrictionWeight + (u77.FrictionWeight - u76.FrictionWeight) * u78, u76.ElasticityWeight + (u77.ElasticityWeight - u76.ElasticityWeight) * u78);
        end;
    end;

    if u78 < 0.5 then
        u77 = u76 or u77;
    end;

    return u77;
end;

local function cubic(p81, p82, p83, p84, p85) -- Line: 270
    local v86 = 1 - p85;

    return p81 * v86 ^ 3 + 3 * p82 * v86 ^ 2 * p85 + 3 * p83 * v86 * p85 ^ 2 + p84 * p85 ^ 3;
end;

local buffer_create_ret = buffer.create(48);
local u87 = 0;
local u88 = {};
local u89 = {};
local u90 = 0;
local u91 = 0;
local u92 = {};

for i, v in { 0, 1, 0.215, 0.39, 0.355, 0, 1, 0 } do
    buffer.writef32(buffer_create_ret, (i - 1) * 4, v);
end;

u1.OUT_CUBIC = buffer.tostring(buffer_create_ret);

local function forgeValue(p93, p94) -- Line: 282
    local v95 = p93[#p93];

    if v95[1] <= p94 then
        return 1 - v95[2];
    end;

    if p94 <= p93[1][1] then
        return 1 - p93[1][2];
    end;

    for i = 2, #p93 do
        local v96 = p93[i - 1];
        local v97 = p93[i];

        if p94 <= v97[1] then
            local v98 = 0;
            local v99 = 1;

            for i2 = 1, 18 do
                local v100 = (v98 + v99) / 2;
                local v101 = 1 - v100;
                local v102;

                if v96[1] * v101 ^ 3 + 3 * v96[3] * v101 ^ 2 * v100 + 3 * v96[5] * v101 * v100 ^ 2 + v97[1] * v100 ^ 3 < p94 then
                    v98 = v100;
                    v102 = i2;
                else
                    v99 = v100;
                    v102 = i2;
                end;
            end;

            local v103 = (v98 + v99) / 2;
            local v104 = 1 - v103;

            return 1 - (v96[2] * v104 ^ 3 + 3 * v96[4] * v104 ^ 2 * v103 + 3 * v96[6] * v104 * v103 ^ 2 + v97[2] * v103 ^ 3);
        end;

        local _ = i;
    end;

    return 1 - v95[2];
end;

local function forgePoints(p105) -- Line: 308
    -- upvalues: u1 (copy)
    local buffer_fromstring_ret = buffer.fromstring(p105);
    local v106 = {};

    for i = 0, #p105 - 24, 24 do
        local v107 = i;
        local v108 = {};

        for i2 = 0, 5 do
            v108[i2 + 1] = u1.Finite(buffer.readf32(buffer_fromstring_ret, v107 + i2 * 4), 0);
            local _ = i2;
        end;

        table.insert(v106, v108);
    end;

    return v106;
end;

local function keepTable(p109, p110) -- Line: 320
    -- upvalues: u87 (ref), u88 (ref), u89 (ref)
    if u87 >= 1024 then
        u88 = u89;
        u89 = {};
        u87 = 0;
    end;

    u89[p109] = p110;
    u87 = u87 + 1;

    return p110;
end;

local function forgeTable(p111) -- Line: 331
    -- upvalues: u89 (ref), u88 (ref), u87 (ref), u90 (ref), u91 (ref), forgePoints (copy), forgeValue (copy)
    local v112 = u89[p111];

    if v112 then
        return v112;
    end;

    local v113 = u88[p111];

    if v113 then
        if u87 >= 1024 then
            u88 = u89;
            u89 = {};
            u87 = 0;
        end;

        u89[p111] = v113;
        u87 = u87 + 1;

        return v113;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - u90 >= 0.016666666666666666 then
        u90 = os_clock_ret;
        u91 = 0;
    end;

    if u91 >= 8 then
        return nil;
    end;

    u91 = u91 + 1;
    local v114 = forgePoints(p111);
    local v115 = {};

    for i = 0, 256 do
        v115[i + 1] = forgeValue(v114, i / 256);
        local _ = i;
    end;

    if u87 >= 1024 then
        u88 = u89;
        u89 = {};
        u87 = 0;
    end;

    u89[p111] = v115;
    u87 = u87 + 1;

    return v115;
end;

local function styleTable(u116, u117) -- Line: 356
    -- upvalues: u92 (copy), TweenService (copy)
    local v118 = u92[u116];

    if not v118 then
        v118 = {};
        u92[u116] = v118;
    end;

    local v119 = v118[u117];

    if v119 == nil then
        local success, result = pcall(function() -- Line: 365
            -- upvalues: u116 (copy)
            return Enum.EasingStyle[u116];
        end);
        local success2, result2 = pcall(function() -- Line: 368
            -- upvalues: u117 (copy)
            return Enum.EasingDirection[u117];
        end);

        if success and success2 then
            v119 = {};

            for i = 0, 256 do
                v119[i + 1] = TweenService:GetValue(i / 256, result, result2);
                local _ = i;
            end;
        else
            v119 = false;
        end;

        v118[u117] = v119;
    end;

    return v119;
end;

local function sampleTable(p120, p121) -- Line: 381
    local v122 = p121 * 256;
    local math_floor_ret = math.floor(v122);

    if math_floor_ret >= 256 then
        return p120[257];
    end;

    local v123 = p120[math_floor_ret + 1];

    return v123 + (p120[math_floor_ret + 2] - v123) * (v122 - math_floor_ret);
end;

function u1.Ease(p124, p125, p126, p127, p128) -- Line: 390
    -- upvalues: u1 (copy), forgeTable (copy), forgeValue (copy), forgePoints (copy), u2 (copy), Get (copy), styleTable (copy)
    local math_clamp_ret = math.clamp(p125, 0, 1);
    local v129 = typeof(p124);

    if v129 == "NumberSequence" then
        return u1.Sample(p124, math_clamp_ret, math_clamp_ret);
    end;

    if v129 ~= "string" or (#p124 < 48 or (#p124 % 24 ~= 0 or #p124 > 480)) then
        if p126 then
            local v130 = p127 or "Easing";
            local v131 = u2[v130];

            if not v131 then
                v131 = {
                    Start = v130 .. "_Start",
                    End = v130 .. "_End",
                    Curve = v130 .. "_Curve",
                    Duration = v130 .. "_Duration",
                    Style = v130 .. "_EasingStyle",
                    Direction = v130 .. "_EasingDirection"
                };
                u2[v130] = v131;
            end;

            local v132 = Get(p126, v131.Style) or Get(p126, "EasingStyle");
            local v133 = Get(p126, v131.Direction) or (Get(p126, "EasingDirection") or "InOut");
            local v134 = typeof(v132) == "string" and typeof(v133) == "string" and styleTable(v132, v133);

            if v134 then
                local v135 = math_clamp_ret * 256;
                local math_floor_ret = math.floor(v135);

                if math_floor_ret >= 256 then
                    return v134[257];
                end;

                local v136 = v134[math_floor_ret + 1];

                return v136 + (v134[math_floor_ret + 2] - v136) * (v135 - math_floor_ret);
            end;
        end;

        if p128 then
            return u1.Ease(p128, math_clamp_ret);
        end;

        return math_clamp_ret;
    end;

    local v137 = forgeTable(p124);

    if not v137 then
        return forgeValue(forgePoints(p124), math_clamp_ret);
    end;

    local v138 = math_clamp_ret * 256;
    local math_floor_ret = math.floor(v138);

    if math_floor_ret >= 256 then
        return v137[257];
    end;

    local v139 = v137[math_floor_ret + 1];

    return v139 + (v137[math_floor_ret + 2] - v139) * (v138 - math_floor_ret);
end;

function u1.Easer(u140, p141, p142, p143) -- Line: 420
    -- upvalues: u1 (copy), forgeTable (copy), forgePoints (copy), forgeValue (copy), u2 (copy), Get (copy), styleTable (copy)
    local v144 = typeof(u140);

    if v144 == "NumberSequence" then
        return function(p145) -- Line: 423
            -- upvalues: u1 (ref), u140 (copy)
            local math_clamp_ret = math.clamp(p145, 0, 1);

            return u1.Sample(u140, math_clamp_ret, math_clamp_ret);
        end;
    end;

    if v144 ~= "string" or (#u140 < 48 or (#u140 % 24 ~= 0 or #u140 > 480)) then
        if p141 then
            local v146 = p142 or "Easing";
            local v147 = u2[v146];

            if not v147 then
                v147 = {
                    Start = v146 .. "_Start",
                    End = v146 .. "_End",
                    Curve = v146 .. "_Curve",
                    Duration = v146 .. "_Duration",
                    Style = v146 .. "_EasingStyle",
                    Direction = v146 .. "_EasingDirection"
                };
                u2[v146] = v147;
            end;

            local v148 = Get(p141, v147.Style) or Get(p141, "EasingStyle");
            local v149 = Get(p141, v147.Direction) or (Get(p141, "EasingDirection") or "InOut");
            local u150 = typeof(v148) == "string" and typeof(v149) == "string" and styleTable(v148, v149);

            if u150 then
                return function(p151) -- Line: 452
                    -- upvalues: u150 (copy)
                    local v152 = u150;
                    local v153 = math.clamp(p151, 0, 1) * 256;
                    local math_floor_ret = math.floor(v153);

                    if math_floor_ret >= 256 then
                        return v152[257];
                    end;

                    local v154 = v152[math_floor_ret + 1];

                    return v154 + (v152[math_floor_ret + 2] - v154) * (v153 - math_floor_ret);
                end;
            end;
        end;

        return not p143 and function(p155) -- Line: 461
            return math.clamp(p155, 0, 1);
        end or u1.Easer(p143);
    end;

    local u156 = forgeTable(u140);

    if u156 then
        return function(p157) -- Line: 431
            -- upvalues: u156 (copy)
            local v158 = u156;
            local v159 = math.clamp(p157, 0, 1) * 256;
            local math_floor_ret = math.floor(v159);

            if math_floor_ret >= 256 then
                return v158[257];
            end;

            local v160 = v158[math_floor_ret + 1];

            return v160 + (v158[math_floor_ret + 2] - v160) * (v159 - math_floor_ret);
        end;
    end;

    local u161 = forgePoints(u140);

    return function(p162) -- Line: 437
        -- upvalues: forgeTable (ref), u140 (copy), forgeValue (ref), u161 (copy)
        local v163 = forgeTable(u140);

        if not v163 then
            return forgeValue(u161, (math.clamp(p162, 0, 1)));
        end;

        local v164 = math.clamp(p162, 0, 1) * 256;
        local math_floor_ret = math.floor(v164);

        if math_floor_ret >= 256 then
            return v163[257];
        end;

        local v165 = v163[math_floor_ret + 1];

        return v165 + (v163[math_floor_ret + 2] - v165) * (v164 - math_floor_ret);
    end;
end;

function u1.Animated(p166, p167, p168, p169, p170, p171, p172, p173) -- Line: 465
    -- upvalues: u2 (copy), Get (copy), u1 (copy)
    local v174 = u2[p167];

    if not v174 then
        v174 = {
            Start = p167 .. "_Start",
            End = p167 .. "_End",
            Curve = p167 .. "_Curve",
            Duration = p167 .. "_Duration",
            Style = p167 .. "_EasingStyle",
            Direction = p167 .. "_EasingDirection"
        };
        u2[p167] = v174;
    end;

    local v175 = Get(p166, p167);
    local v176 = Get(p166, v174.Start);
    local v177 = Get(p166, v174.End);

    if v175 ~= nil and (v176 == nil and v177 == nil) then
        local Sample = u1.Sample;
        local Finite = u1.Finite;
        local v178 = Get(p166, v174.Duration);

        return Sample(v175, p168 / math.max(0.001, Finite(v178, p169)), p170, p171);
    end;

    local v179 = u1.Sample(v176, 0, p170, p171);

    if p173 == nil then
        p173 = v179;
    end;

    local v180 = u1.Sample(v177, 1, p173, p171);

    if v179 == v180 then
        return v179;
    end;

    local Finite = u1.Finite;
    local v181 = Get(p166, v174.Duration);
    local v182 = p168 / math.max(0.001, Finite(v181, p169));

    return u1.Lerp(v179, v180, u1.Ease(Get(p166, v174.Curve), v182, p166, p167, p172));
end;

function u1.Frame(p183) -- Line: 481
    while p183 do
        if p183:IsA("Attachment") then
            return p183.WorldCFrame;
        end;

        if p183:IsA("BasePart") then
            return p183.CFrame;
        end;

        if p183:IsA("Model") then
            return p183:GetPivot();
        end;

        p183 = p183.Parent;
    end;

    return CFrame.new();
end;

function u1.Origin(p184) -- Line: 498
    -- upvalues: Get (copy), u1 (copy)
    if p184:IsA("BasePart") then
        return p184.CFrame, p184.Size;
    end;

    if not p184:IsA("Attachment") then
        return u1.Frame(p184), Vector3.new(0, 0, 0);
    end;

    local WorldCFrame = p184.WorldCFrame;
    local v185 = Get(p184, "PositionScale");
    local Parent = p184.Parent;

    if typeof(v185) == "Vector3" and (v185 ~= Vector3.new(0, 0, 0) and (Parent and Parent:IsA("BasePart"))) then
        WorldCFrame = WorldCFrame + Parent.Size / 2 * v185;
    end;

    if Get(p184, "OverrideWorldRotation") == true then
        local v186 = Get(p184, "WorldRotation");
        WorldCFrame = CFrame.new(WorldCFrame.Position) * u1.Rotation(typeof(v186) == "Vector3" and v186 and v186 or Vector3.new(0, 0, 0));
    end;

    return WorldCFrame, Vector3.new(0, 0, 0);
end;

function u1.Range(p187, p188, p189, p190) -- Line: 516
    -- upvalues: Get (copy), u1 (copy)
    local v191 = Get(p187, p188);

    if typeof(v191) == "number" then
        return u1.Finite(v191, p189.Min);
    end;

    if typeof(v191) == "NumberRange" then
        p189 = v191;
    end;

    return p190:NextNumber(p189.Min, p189.Max);
end;

function u1.Curve(p192, p193, p194, p195) -- Line: 526
    -- upvalues: u1 (copy), Get (copy), u2 (copy)
    local Ease = u1.Ease;
    local v196 = u2[p193];

    if not v196 then
        v196 = {
            Start = p193 .. "_Start",
            End = p193 .. "_End",
            Curve = p193 .. "_Curve",
            Duration = p193 .. "_Duration",
            Style = p193 .. "_EasingStyle",
            Direction = p193 .. "_EasingDirection"
        };
        u2[p193] = v196;
    end;

    return Ease(Get(p192, v196.Curve), p194, p192, p193, p195);
end;

function u1.Vector(p197, p198, p199) -- Line: 529
    -- upvalues: Get (copy)
    local v200 = Get(p197, p198);

    if typeof(v200) == "Vector3" then
        return v200;
    end;

    return typeof(v200) ~= "Vector2" and (p199 or Vector3.new(0, 0, 0)) or Vector3.new(v200.X, v200.Y, 0);
end;

function u1.Gradient(p201, p202, p203, p204, p205) -- Line: 540
    -- upvalues: Get (copy)
    local v206 = Get(p201, p202);
    local v207 = typeof(v206);

    if v207 == "ColorSequence" then
        return v206;
    end;

    if v207 == "Color3" then
        return ColorSequence.new(v206);
    end;

    if p204 then
        p204 = Get(p201, p204);
    end;

    if p205 then
        p205 = Get(p201, p205);
    end;

    if typeof(p204) ~= "Color3" then
        p204 = p205;
    end;

    if typeof(p205) ~= "Color3" then
        p205 = p204;
    end;

    if typeof(p204) == "Color3" then
        return ColorSequence.new(p204, p205);
    end;

    return p203;
end;

function u1.Glow(p208, u209) -- Line: 564
    local math_clamp_ret = math.clamp(u209 - 1, 0, 1);

    local function channel(p210) -- Line: 566
        -- upvalues: u209 (copy), math_clamp_ret (copy)
        return p210 * u209 + (1 - p210) * math_clamp_ret;
    end;

    local R = p208.R;
    local G = p208.G;
    local B = p208.B;

    return Color3.new(R * u209 + (1 - R) * math_clamp_ret, G * u209 + (1 - G) * math_clamp_ret, B * u209 + (1 - B) * math_clamp_ret);
end;

function u1.ColorAt(p211, p212) -- Line: 571
    -- upvalues: u1 (copy)
    if typeof(p211) == "Color3" then
        return p211;
    end;

    if typeof(p211) ~= "ColorSequence" then
        return Color3.new(1, 1, 1);
    end;

    local Keypoints = p211.Keypoints;

    if p212 <= Keypoints[1].Time then
        return Keypoints[1].Value;
    end;

    for i = 2, #Keypoints do
        local v213 = Keypoints[i - 1];
        local v214 = Keypoints[i];

        if p212 <= v214.Time then
            return u1.Blend(v213.Value, v214.Value, (p212 - v213.Time) / math.max(1e-6, v214.Time - v213.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

function u1.Size(p215) -- Line: 590
    local math_abs_ret = math.abs(p215.X);
    local math_clamp_ret = math.clamp(math_abs_ret, 0.001, 2048);
    local math_abs_ret2 = math.abs(p215.Y);
    local math_clamp_ret2 = math.clamp(math_abs_ret2, 0.001, 2048);
    local math_abs_ret3 = math.abs(p215.Z);
    local math_clamp_ret3 = math.clamp(math_abs_ret3, 0.001, 2048);

    return Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
end;

function u1.Rotation(p216) -- Line: 597
    return CFrame.fromOrientation(math.rad(p216.X), math.rad(p216.Y), (math.rad(p216.Z)));
end;

function u1.ParentFrame(p217) -- Line: 601
    local Parent = p217.Parent;

    while Parent do
        if Parent:IsA("Attachment") then
            return Parent.WorldCFrame;
        end;

        if Parent:IsA("BasePart") then
            return Parent.CFrame;
        end;

        Parent = Parent.Parent;
    end;

    return nil;
end;

local u218 = {};
local u219 = {};
local u220 = nil;
local u221 = "VoidEmitterRender" .. string.format("%x", math.random(0, 2147483647));

local function runJobs(p222) -- Line: 620
    for i, v in p222 do
        local success, result = pcall(v);

        if success then
            if result == false then
                p222[i] = nil;
            end;
        else
            p222[i] = nil;
            warn("VoidEmitter: " .. tostring(result));
        end;
    end;
end;

local function renderStep() -- Line: 631
    -- upvalues: runJobs (copy), u218 (copy), u219 (copy), u220 (ref)
    runJobs(u218);
    runJobs(u219);

    if next(u218) == nil and (next(u219) == nil and u220) then
        local v223 = u220;
        u220 = nil;
        v223();
    end;
end;

function u1.OnRender(p224, p225, p226) -- Line: 640
    -- upvalues: u218 (copy), u219 (copy), u220 (ref), RunService (copy), renderStep (copy), u221 (copy)
    if p225 then
        (p226 and u218 or u219)[p224] = p225;
    else
        u218[p224] = nil;
        u219[p224] = nil;
    end;

    if not p225 or u220 then
        return;
    end;

    if not RunService:IsRunning() then
        local u227 = RunService.RenderStepped:Connect(renderStep);

        u220 = function() -- Line: 651
            -- upvalues: u227 (copy)
            u227:Disconnect();
        end;

        return;
    end;

    if RunService:IsClient() then
        RunService:BindToRenderStep(u221, Enum.RenderPriority.Last.Value + 2, renderStep);

        u220 = function() -- Line: 657
            -- upvalues: RunService (ref), u221 (ref)
            RunService:UnbindFromRenderStep(u221);
        end;

        return;
    end;

    local u228 = RunService.Heartbeat:Connect(renderStep);

    u220 = function() -- Line: 662
        -- upvalues: u228 (copy)
        u228:Disconnect();
    end;
end;

return u1;