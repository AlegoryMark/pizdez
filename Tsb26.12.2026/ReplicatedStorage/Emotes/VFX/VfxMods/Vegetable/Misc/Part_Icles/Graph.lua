-- ModuleScript: Graph
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Vegetable/Misc/Part_Icles/Graph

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

function u11.BlendGraphWithTime(p25: userdata, p26: userdata, p27: userdata, p28: number) -- Line: 108
    -- upvalues: u11 (copy)
    local v29 = p28 or 1;
    local v30 = {};
    local v31 = {};

    for _, v in ipairs({ p25, p26 }) do
        for _, v2 in ipairs(v.Keypoints) do
            if not v30[v2.Time] then
                v30[v2.Time] = true;
                table.insert(v31, v2.Time);
            end;
        end;
    end;

    table.sort(v31);
    local v32 = {};
    local v33 = {};

    for _, v in ipairs(v31) do
        local v34 = u11.QueryPointsWithTime(v, p25, {}) or p25.Keypoints[#p25.Keypoints].Value;
        local v35 = u11.QueryPointsWithTime(v, p26, {}) or p26.Keypoints[#p26.Keypoints].Value;
        table.insert(v32, NumberSequenceKeypoint.new(v, v34));
        table.insert(v33, NumberSequenceKeypoint.new(v, v35));
    end;

    local v36 = u11.QueryPointsWithTime(v29 < 0 and 0 or (v29 > 1 and 1 or v29), p27, {}) or 1;
    local v37 = {};

    for i, v in ipairs(v32) do
        local Value = v.Value;
        table.insert(v37, NumberSequenceKeypoint.new(v.Time, Value + (v33[i].Value - Value) * v36));
    end;

    return NumberSequence.new(v37);
end;

function u11.BlendColorGraphWithTime(p38: userdata, p39: userdata, p40: userdata, p41: number) -- Line: 147
    -- upvalues: u11 (copy)
    local v42 = p41 or 1;
    local v43 = {};
    local v44 = {};

    for _, v in ipairs({ p38, p39 }) do
        for _, v2 in ipairs(v.Keypoints) do
            if not v43[v2.Time] then
                v43[v2.Time] = true;
                table.insert(v44, v2.Time);
            end;
        end;
    end;

    table.sort(v44);
    local v45 = u11.QueryPointsWithTime(v42 < 0 and 0 or (v42 > 1 and 1 or v42), p40, {}) or 1;
    local v46 = {};

    for _, v in ipairs(v44) do
        local v47 = u11.QueryColorPointWithTime(v, p38):Lerp(u11.QueryColorPointWithTime(v, p39), v45);
        table.insert(v46, ColorSequenceKeypoint.new(v, v47));
    end;

    return ColorSequence.new(v46);
end;

return u11;