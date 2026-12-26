-- ModuleScript: EffectMath
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectMath

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local Attributes = require(script.Parent.Runtime.Attributes);
local Rest = require(script.Parent.Runtime.Rest);
local Get = Attributes.Get;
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

local function around(p21, p22) -- Line: 90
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

function u1.SequenceLerp(p30, p31, u32) -- Line: 114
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

    local function key(p37, p38, p39, p40, p41) -- Line: 131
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

local function linear(p53) -- Line: 170
    if p53 < 0.04045 then
        return p53 / 12.92;
    end;

    return ((p53 + 0.055) / 1.055) ^ 2.4;
end;

local function gamma(p54) -- Line: 176
    local math_clamp_ret = math.clamp(p54, 0, 1);

    if math_clamp_ret < 0.0031308 then
        return math_clamp_ret * 12.92;
    end;

    return 1.055 * math_clamp_ret ^ 0.4166666666666667 - 0.055;
end;

local function root(p55) -- Line: 183
    if p55 < 0 then
        return -(-p55) ^ 0.3333333333333333;
    end;

    return p55 ^ 0.3333333333333333;
end;

local function toLab(p56) -- Line: 189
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

local function fromLab(p66) -- Line: 200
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

function u1.Blend(p73, p74, p75) -- Line: 210
    -- upvalues: u1 (copy), fromLab (copy), toLab (copy)
    if typeof(p73) ~= "Color3" or typeof(p74) ~= "Color3" then
        return u1.Lerp(p73, p74, p75);
    end;

    if p73 == p74 then
        return p73;
    end;

    return fromLab(toLab(p73):Lerp(toLab(p74), p75));
end;

function u1.Tween(u76, u77, u78) -- Line: 219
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
            local function mix(p80) -- Line: 238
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

local function cubic(p81, p82, p83, p84, p85) -- Line: 260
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

local function forgeValue(p93, p94) -- Line: 271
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

local function forgePoints(p105) -- Line: 296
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

local function keepTable(p109, p110) -- Line: 308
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

local function forgeTable(p111) -- Line: 318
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

local function styleTable(u116, u117) -- Line: 342
    -- upvalues: u92 (copy), TweenService (copy)
    local v118 = u92[u116];

    if not v118 then
        v118 = {};
        u92[u116] = v118;
    end;

    local v119 = v118[u117];

    if v119 == nil then
        local success, result = pcall(function() -- Line: 351
            -- upvalues: u116 (copy)
            return Enum.EasingStyle[u116];
        end);
        local success2, result2 = pcall(function() -- Line: 354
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

local function sampleTable(p120, p121) -- Line: 367
    local v122 = p121 * 256;
    local math_floor_ret = math.floor(v122);

    if math_floor_ret >= 256 then
        return p120[257];
    end;

    local v123 = p120[math_floor_ret + 1];

    return v123 + (p120[math_floor_ret + 2] - v123) * (v122 - math_floor_ret);
end;

function u1.Ease(p124, p125, p126, p127, p128) -- Line: 376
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

function u1.Easer(u140, p141, p142, p143) -- Line: 405
    -- upvalues: u1 (copy), forgeTable (copy), forgePoints (copy), forgeValue (copy), u2 (copy), Get (copy), styleTable (copy)
    local v144 = typeof(u140);

    if v144 == "NumberSequence" then
        return function(p145) -- Line: 408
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
                return function(p151) -- Line: 436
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

        return not p143 and function(p155) -- Line: 445
            return math.clamp(p155, 0, 1);
        end or u1.Easer(p143);
    end;

    local u156 = forgeTable(u140);

    if u156 then
        return function(p157) -- Line: 416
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

    return function(p162) -- Line: 421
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

local function allOne(p166) -- Line: 449
    if p166 == nil then
        return true;
    end;

    local v167 = typeof(p166);

    if v167 == "number" then
        return p166 == 1;
    end;

    if v167 == "NumberRange" then
        local v168;

        if p166.Min == 1 then
            v168 = p166.Max == 1;
        else
            v168 = false;
        end;

        return v168;
    end;

    if v167 ~= "NumberSequence" then
        return false;
    end;

    for _, v in p166.Keypoints do
        if v.Value ~= 1 then
            return false;
        end;
    end;

    return true;
end;

function u1.HasTimeScale(p169) -- Line: 470
    -- upvalues: Get (copy), allOne (copy)
    local v170 = Get(p169, "TimeScale_Start");
    local v171 = Get(p169, "TimeScale_End");

    if v170 == nil and v171 == nil then
        return not allOne(Get(p169, "TimeScale"));
    end;

    local v172 = allOne(v170) and allOne(v171);

    return not v172;
end;

function u1.TimeScaleLength(p173) -- Line: 477
    -- upvalues: Get (copy), u1 (copy)
    local v174 = Get(p173, "TimeScale_Start");
    local v175 = Get(p173, "TimeScale_End");

    if v174 ~= nil or v175 ~= nil then
        return 0.1;
    end;

    local v176 = u1.Number(p173, "EmitDuration", 0) + p173.Lifetime.Max;

    return math.max(0.01, v176);
end;

function u1.EmitterTimeScale(p177, p178, p179) -- Line: 484
    -- upvalues: u1 (copy)
    local v180 = u1.Finite(u1.Animated(p177, "TimeScale", p178, u1.TimeScaleLength(p177), 1, p179, u1.OUT_CUBIC, 1), 1);

    return math.clamp(p177.TimeScale * v180, 0, 1);
end;

function u1.EmitterTail(p181, p182, p183) -- Line: 488
    -- upvalues: u1 (copy), Get (copy)
    local Max = p181.Lifetime.Max;

    if not u1.HasTimeScale(p181) then
        return Max / math.max(0.01, p181.TimeScale);
    end;

    local v184 = u1.Finite(Get(p181, "TimeScale_Duration"), u1.TimeScaleLength(p181));
    local v185 = Max / 0.01;
    local math_max_ret = math.max(v184 / 64, 0.004166666666666667);
    local math_max_ret2 = math.max(0, p182);
    local v186 = 0;

    while math_max_ret2 < v184 and v186 < v185 do
        local v187 = u1.EmitterTimeScale(p181, math_max_ret2 + math_max_ret / 2, p183);
        local v188 = v187 * math_max_ret;

        if Max <= v188 then
            return v186 + Max / v187;
        end;

        Max = Max - v188;
        v186 = v186 + math_max_ret;
        math_max_ret2 = math_max_ret2 + math_max_ret;
    end;

    local v189 = u1.EmitterTimeScale(p181, math.max(math_max_ret2, v184), p183);
    local v190 = v186 + Max / math.max(0.01, v189);

    return math.min(v185, v190);
end;

function u1.Animated(p191, p192, p193, p194, p195, p196, p197, p198) -- Line: 512
    -- upvalues: u2 (copy), Get (copy), u1 (copy)
    local v199 = u2[p192];

    if not v199 then
        v199 = {
            Start = p192 .. "_Start",
            End = p192 .. "_End",
            Curve = p192 .. "_Curve",
            Duration = p192 .. "_Duration",
            Style = p192 .. "_EasingStyle",
            Direction = p192 .. "_EasingDirection"
        };
        u2[p192] = v199;
    end;

    local v200 = Get(p191, p192);
    local v201 = Get(p191, v199.Start);
    local v202 = Get(p191, v199.End);

    if v200 ~= nil and (v201 == nil and v202 == nil) then
        local Sample = u1.Sample;
        local Finite = u1.Finite;
        local v203 = Get(p191, v199.Duration);

        return Sample(v200, p193 / math.max(0.001, Finite(v203, p194)), p195, p196);
    end;

    local v204 = u1.Sample(v201, 0, p195, p196);

    if p198 == nil then
        p198 = v204;
    end;

    local v205 = u1.Sample(v202, 1, p198, p196);

    if v204 == v205 then
        return v204;
    end;

    local Finite = u1.Finite;
    local v206 = Get(p191, v199.Duration);
    local v207 = p193 / math.max(0.001, Finite(v206, p194));

    return u1.Lerp(v204, v205, u1.Ease(Get(p191, v199.Curve), v207, p191, p192, p197));
end;

function u1.Steady(p208, p209, p210, p211, p212) -- Line: 527
    -- upvalues: u2 (copy), Get (copy), u1 (copy)
    local v213 = u2[p209];

    if not v213 then
        v213 = {
            Start = p209 .. "_Start",
            End = p209 .. "_End",
            Curve = p209 .. "_Curve",
            Duration = p209 .. "_Duration",
            Style = p209 .. "_EasingStyle",
            Direction = p209 .. "_EasingDirection"
        };
        u2[p209] = v213;
    end;

    local v214 = Get(p208, p209);
    local v215 = Get(p208, v213.Start);
    local v216 = Get(p208, v213.End);

    if v214 ~= nil and (v215 == nil and v216 == nil) then
        local v217 = typeof(v214);

        if v217 == "NumberSequence" or v217 == "ColorSequence" then
            return nil;
        end;

        return u1.Sample(v214, 0, p210, p211);
    end;

    local v218 = u1.Sample(v215, 0, p210, p211);

    if p212 == nil then
        p212 = v218;
    end;

    if v218 == u1.Sample(v216, 1, p212, p211) then
        return v218;
    end;

    return nil;
end;

function u1.Frame(p219) -- Line: 545
    while p219 do
        if p219:IsA("Attachment") then
            return p219.WorldCFrame;
        end;

        if p219:IsA("BasePart") then
            return p219.CFrame;
        end;

        if p219:IsA("Model") then
            return p219:GetPivot();
        end;

        p219 = p219.Parent;
    end;

    return CFrame.new();
end;

function u1.Origin(p220) -- Line: 562
    -- upvalues: Get (copy), u1 (copy)
    if p220:IsA("BasePart") then
        return p220.CFrame, p220.Size;
    end;

    if not p220:IsA("Attachment") then
        return u1.Frame(p220), Vector3.new(0, 0, 0);
    end;

    local WorldCFrame = p220.WorldCFrame;
    local v221 = Get(p220, "PositionScale");
    local Parent = p220.Parent;

    if typeof(v221) == "Vector3" and (v221 ~= Vector3.new(0, 0, 0) and (Parent and Parent:IsA("BasePart"))) then
        WorldCFrame = WorldCFrame + Parent.Size / 2 * v221;
    end;

    if Get(p220, "OverrideWorldRotation") == true then
        local v222 = Get(p220, "WorldRotation");
        WorldCFrame = CFrame.new(WorldCFrame.Position) * u1.Rotation(typeof(v222) == "Vector3" and v222 and v222 or Vector3.new(0, 0, 0));
    end;

    return WorldCFrame, Vector3.new(0, 0, 0);
end;

function u1.Range(p223, p224, p225, p226) -- Line: 580
    -- upvalues: Get (copy), u1 (copy)
    local v227 = Get(p223, p224);

    if typeof(v227) == "number" then
        return u1.Finite(v227, p225.Min);
    end;

    if typeof(v227) == "NumberRange" then
        p225 = v227;
    end;

    return p226:NextNumber(p225.Min, p225.Max);
end;

function u1.Curve(p228, p229, p230, p231) -- Line: 590
    -- upvalues: u1 (copy), Get (copy), u2 (copy)
    local Ease = u1.Ease;
    local v232 = u2[p229];

    if not v232 then
        v232 = {
            Start = p229 .. "_Start",
            End = p229 .. "_End",
            Curve = p229 .. "_Curve",
            Duration = p229 .. "_Duration",
            Style = p229 .. "_EasingStyle",
            Direction = p229 .. "_EasingDirection"
        };
        u2[p229] = v232;
    end;

    return Ease(Get(p228, v232.Curve), p230, p228, p229, p231);
end;

function u1.Vector(p233, p234, p235) -- Line: 593
    -- upvalues: Get (copy)
    local v236 = Get(p233, p234);

    if typeof(v236) == "Vector3" then
        return v236;
    end;

    return typeof(v236) ~= "Vector2" and (p235 or Vector3.new(0, 0, 0)) or Vector3.new(v236.X, v236.Y, 0);
end;

function u1.Gradient(p237, p238, p239, p240, p241) -- Line: 603
    -- upvalues: Get (copy)
    local v242 = Get(p237, p238);
    local v243 = typeof(v242);

    if v243 == "ColorSequence" then
        return v242;
    end;

    if v243 == "Color3" then
        return ColorSequence.new(v242);
    end;

    if p240 then
        p240 = Get(p237, p240);
    end;

    if p241 then
        p241 = Get(p237, p241);
    end;

    if typeof(p240) ~= "Color3" then
        p240 = p241;
    end;

    if typeof(p241) ~= "Color3" then
        p241 = p240;
    end;

    if typeof(p240) == "Color3" then
        return ColorSequence.new(p240, p241);
    end;

    return p239;
end;

function u1.Glow(p244, u245) -- Line: 625
    local math_clamp_ret = math.clamp(u245 - 1, 0, 1);

    local function channel(p246) -- Line: 627
        -- upvalues: u245 (copy), math_clamp_ret (copy)
        return p246 * u245 + (1 - p246) * math_clamp_ret;
    end;

    local R = p244.R;
    local G = p244.G;
    local B = p244.B;

    return Color3.new(R * u245 + (1 - R) * math_clamp_ret, G * u245 + (1 - G) * math_clamp_ret, B * u245 + (1 - B) * math_clamp_ret);
end;

function u1.ColorAt(p247, p248) -- Line: 632
    -- upvalues: u1 (copy)
    if typeof(p247) == "Color3" then
        return p247;
    end;

    if typeof(p247) ~= "ColorSequence" then
        return Color3.new(1, 1, 1);
    end;

    local Keypoints = p247.Keypoints;

    if p248 <= Keypoints[1].Time then
        return Keypoints[1].Value;
    end;

    for i = 2, #Keypoints do
        local v249 = Keypoints[i - 1];
        local v250 = Keypoints[i];

        if p248 <= v250.Time then
            return u1.Blend(v249.Value, v250.Value, (p248 - v249.Time) / math.max(1e-6, v250.Time - v249.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

function u1.Size(p251) -- Line: 651
    local math_abs_ret = math.abs(p251.X);
    local math_clamp_ret = math.clamp(math_abs_ret, 0.001, 2048);
    local math_abs_ret2 = math.abs(p251.Y);
    local math_clamp_ret2 = math.clamp(math_abs_ret2, 0.001, 2048);
    local math_abs_ret3 = math.abs(p251.Z);
    local math_clamp_ret3 = math.clamp(math_abs_ret3, 0.001, 2048);

    return Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
end;

function u1.Rotation(p252) -- Line: 658
    return CFrame.fromOrientation(math.rad(p252.X), math.rad(p252.Y), (math.rad(p252.Z)));
end;

function u1.ParentFrame(p253) -- Line: 661
    local Parent = p253.Parent;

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

local u254 = {};
local u255 = {};
local u256 = nil;
local u257 = "VoidEmitterRender" .. string.format("%x", math.random(0, 2147483647));

local function runJobs(p258) -- Line: 679
    for i, v in p258 do
        local success, result = pcall(v);

        if success then
            if result == false then
                p258[i] = nil;
            end;
        else
            p258[i] = nil;
            warn("VoidEmitter: " .. tostring(result));
        end;
    end;
end;

local u259 = {};

local function renderStep(p260) -- Line: 691
    -- upvalues: Rest (copy), u259 (copy), runJobs (copy), u254 (copy), u255 (copy), u256 (ref)
    if not Rest.Step(u259, p260 or 0) then
        return;
    end;

    runJobs(u254);
    runJobs(u255);

    if next(u254) == nil and (next(u255) == nil and u256) then
        local v261 = u256;
        u256 = nil;
        v261();
    end;
end;

function u1.OnRender(p262, p263, p264) -- Line: 703
    -- upvalues: u254 (copy), u255 (copy), u256 (ref), RunService (copy), renderStep (copy), u257 (copy)
    if p263 then
        (p264 and u254 or u255)[p262] = p263;
    else
        u254[p262] = nil;
        u255[p262] = nil;
    end;

    if not p263 or u256 then
        return;
    end;

    if not RunService:IsRunning() then
        local u265 = RunService.RenderStepped:Connect(renderStep);

        u256 = function() -- Line: 714
            -- upvalues: u265 (copy)
            u265:Disconnect();
        end;

        return;
    end;

    if RunService:IsClient() then
        RunService:BindToRenderStep(u257, Enum.RenderPriority.Last.Value + 2, renderStep);

        u256 = function() -- Line: 719
            -- upvalues: RunService (ref), u257 (ref)
            RunService:UnbindFromRenderStep(u257);
        end;

        return;
    end;

    local u266 = RunService.Heartbeat:Connect(renderStep);

    u256 = function() -- Line: 724
        -- upvalues: u266 (copy)
        u266:Disconnect();
    end;
end;

return u1;