-- ModuleScript: Graph
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Stone/Misc/Part_Icles/Graph

-- Decompiled with Potassium's decompiler.

local function clamp(p1, p2, p3) -- Line: 3
    if p1 < p2 then
        return p2;
    end;

    if p3 < p1 then
        return p3;
    end;

    return p1;
end;

local function lerp(p4, p5, p6) -- Line: 4
    return p4 + (p5 - p4) * p6;
end;

local u11 = {
    GenerateSeed = function(p7: userdata) -- Line: 12
        local Keypoints = p7.Keypoints;
        local math_random_ret = math.random();
        local v8 = math.random() >= 0.5;
        local v9 = {};

        for i = 1, #Keypoints do
            local v10;

            if Keypoints[i].Envelope > 0 then
                if v8 == true then
                    v9[i] = math_random_ret * Keypoints[i].Envelope;
                    v10 = i;
                else
                    v9[i] = -math_random_ret * Keypoints[i].Envelope;
                    v10 = i;
                end;
            else
                v10 = i;
            end;
        end;

        return v9;
    end
};

function u11.GenerateSeeds(p12: userdata, p13: number) -- Line: 29
    -- upvalues: u11 (copy)
    local v14 = {};

    for i = 1, p13 do
        v14[i] = u11.GenerateSeed(p12);
        local _ = i;
    end;

    return v14;
end;

function u11.QueryPointsWithTime(p15: number, p16: userdata, p17: table) -- Line: 38
    local math_clamp_ret = math.clamp(p15, 0, 1);
    local Keypoints = p16.Keypoints;

    if #Keypoints == 1 then
        return Keypoints[1].Value + (p17[1] or 0);
    end;

    for i = 1, #Keypoints - 1 do
        local v18 = Keypoints[i];
        local v19 = Keypoints[i + 1];

        if v18.Time <= math_clamp_ret and math_clamp_ret <= v19.Time then
            local v20 = v18.Value + (p17[i] or 0);

            return v20 + (v19.Value + (p17[i + 1] or 0) - v20) * ((math_clamp_ret - v18.Time) / (v19.Time - v18.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value + (p17[#Keypoints] or 0);
end;

function u11.QueryColorPointWithTime(p21: number, p22: userdata) -- Line: 64
    local Keypoints = p22.Keypoints;

    if #Keypoints == 0 then
        return Color3.new(1, 1, 1);
    end;

    if #Keypoints == 1 then
        return Keypoints[1].Value;
    end;

    if p21 <= Keypoints[1].Time then
        return Keypoints[1].Value;
    end;

    for i = 1, #Keypoints - 1 do
        local v23 = Keypoints[i];
        local v24 = Keypoints[i + 1];

        if v23.Time <= p21 and p21 <= v24.Time then
            return v23.Value:Lerp(v24.Value, (p21 - v23.Time) / (v24.Time - v23.Time));
        end;

        local _ = i;
    end;

    return Keypoints[#Keypoints].Value;
end;

local function sample(p25, p26) -- Line: 108
    local v27 = #p25;

    if v27 == 1 then
        return p25[1].Value;
    end;

    for i = 1, v27 - 1 do
        local v28 = p25[i];
        local v29 = p25[i + 1];

        if v28.Time <= p26 and p26 <= v29.Time then
            local Value = v28.Value;

            return Value + (v29.Value - Value) * ((p26 - v28.Time) / (v29.Time - v28.Time));
        end;

        local _ = i;
    end;

    return p25[v27].Value;
end;

local function samplecolor(p30, p31) -- Line: 120
    local v32 = #p30;

    if v32 == 1 or p31 <= p30[1].Time then
        return p30[1].Value;
    end;

    for i = 1, v32 - 1 do
        local v33 = p30[i];
        local v34 = p30[i + 1];

        if v33.Time <= p31 and p31 <= v34.Time then
            return v33.Value:Lerp(v34.Value, (p31 - v33.Time) / (v34.Time - v33.Time));
        end;

        local _ = i;
    end;

    return p30[v32].Value;
end;

local function mergetimes(p35, p36) -- Line: 132
    local v37 = {};
    local v38 = {};

    for _, v in { p35, p36 } do
        for _, v2 in v do
            if not v37[v2.Time] then
                v37[v2.Time] = true;
                table.insert(v38, v2.Time);
            end;
        end;
    end;

    table.sort(v38);

    return v38;
end;

function u11.BlendGraphWithTime(p39: userdata, p40: userdata, p41: userdata, p42: number) -- Line: 146
    -- upvalues: sample (copy), mergetimes (copy)
    local v43 = p42 or 1;
    local Keypoints = p39.Keypoints;
    local Keypoints2 = p40.Keypoints;
    local v44 = sample(p41.Keypoints, v43 < 0 and 0 or (v43 > 1 and 1 or v43));
    local v45 = {};

    for i, v in mergetimes(Keypoints, Keypoints2) do
        local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
        local v46 = sample(Keypoints, v);
        v45[i] = NumberSequenceKeypoint_new(v, v46 + (sample(Keypoints2, v) - v46) * v44);
    end;

    return NumberSequence.new(v45);
end;

function u11.BlendColorGraphWithTime(p47: userdata, p48: userdata, p49: userdata, p50: number) -- Line: 158
    -- upvalues: sample (copy), mergetimes (copy), samplecolor (copy)
    local v51 = p50 or 1;
    local Keypoints = p47.Keypoints;
    local Keypoints2 = p48.Keypoints;
    local v52 = sample(p49.Keypoints, v51 < 0 and 0 or (v51 > 1 and 1 or v51));
    local v53 = {};

    for i, v in mergetimes(Keypoints, Keypoints2) do
        v53[i] = ColorSequenceKeypoint.new(v, samplecolor(Keypoints, v):Lerp(samplecolor(Keypoints2, v), v52));
    end;

    return ColorSequence.new(v53);
end;

return u11;