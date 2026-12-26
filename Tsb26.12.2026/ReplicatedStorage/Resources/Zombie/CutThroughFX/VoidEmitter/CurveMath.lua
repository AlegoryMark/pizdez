-- ModuleScript: CurveMath
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/CurveMath

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local u1 = {};

local function finite(p2) -- Line: 4
    local v3;

    if typeof(p2) == "number" and p2 == p2 then
        v3 = math.abs(p2) < (1 / 0);
    else
        v3 = false;
    end;

    return v3;
end;

function u1.Handles(p4) -- Line: 7
    local v5 = p4 or { Vector2.new(0.25, 0.1), Vector2.new(0.75, 0.9) };
    assert(#v5 == 2, "Use two curve handles");
    local v6 = {};

    for _, v in v5 do
        local v7;

        if typeof(v) == "Vector2" then
            local X = v.X;

            if typeof(X) == "number" and X == X then
                v7 = math.abs(X) < (1 / 0);
            else
                v7 = false;
            end;

            if v7 then
                local Y = v.Y;

                if typeof(Y) == "number" and Y == Y then
                    v7 = math.abs(Y) < (1 / 0);
                else
                    v7 = false;
                end;
            end;
        else
            v7 = false;
        end;

        assert(v7, "Handles must be finite");
        local Vector2_new = Vector2.new;
        local math_clamp_ret = math.clamp(v.X, 0, 1);
        local math_clamp_ret2 = math.clamp(v.Y, -0.5, 1.5);
        table.insert(v6, Vector2_new(math_clamp_ret, math_clamp_ret2));
    end;

    return v6;
end;

local function cubic(p8, p9, p10) -- Line: 17
    local v11 = 1 - p8;

    return 3 * v11 * v11 * p8 * p9 + 3 * v11 * p8 * p8 * p10 + p8 * p8 * p8;
end;

function u1.Evaluate(p12, p13, p14, p15) -- Line: 21
    -- upvalues: TweenService (copy), u1 (copy)
    local v16;

    if typeof(p12) == "number" and p12 == p12 then
        v16 = math.abs(p12) < (1 / 0);
    else
        v16 = false;
    end;

    assert(v16, "Use a finite time");
    local math_clamp_ret = math.clamp(p12, 0, 1);

    if p13 ~= "Custom" then
        return TweenService:GetValue(math_clamp_ret, Enum.EasingStyle[p13], Enum.EasingDirection[p14]);
    end;

    local v17 = u1.Handles(p15);

    if math_clamp_ret == 0 or math_clamp_ret == 1 then
        return math_clamp_ret;
    end;

    local v18 = 0;
    local v19 = 1;

    for i = 1, 24 do
        local v20 = (v18 + v19) / 2;
        local v21 = 1 - v20;
        local v22;

        if 3 * v21 * v21 * v20 * v17[1].X + 3 * v21 * v20 * v20 * v17[2].X + v20 * v20 * v20 < math_clamp_ret then
            v18 = v20;
            v22 = i;
        else
            v19 = v20;
            v22 = i;
        end;
    end;

    local v23 = (v18 + v19) / 2;
    local v24 = 1 - v23;

    return 3 * v24 * v24 * v23 * v17[1].Y + 3 * v24 * v23 * v23 * v17[2].Y + v23 * v23 * v23;
end;

function u1.Sample(p25, p26) -- Line: 43
    for i = 2, #p25 do
        local v27 = p25[i - 1];
        local v28 = p25[i];

        if p26 <= v28.Time then
            local v29 = v28.Time > v27.Time and (math.clamp((p26 - v27.Time) / (v28.Time - v27.Time), 0, 1) or 1) or 1;

            return v27.Value + (v28.Value - v27.Value) * v29, v27.Envelope + (v28.Envelope - v27.Envelope) * v29;
        end;

        local _ = i;
    end;

    local v30 = p25[#p25];

    return v30.Value, v30.Envelope;
end;

local function chordError(p31, p32, p33) -- Line: 56
    local v34 = p31[p32];
    local v35 = p31[p33];
    local v36 = 0;

    for i = p32 + 1, p33 - 1 do
        local math_abs_ret = math.abs(p31[i] - (v34 + (v35 - v34) * (i - p32) / (p33 - p32)));
        local v37;

        if v36 < math_abs_ret then
            v37 = i;
            v36 = math_abs_ret;
        else
            v37 = i;
        end;
    end;

    return v36;
end;

local function pickFrom(p38, p39, p40) -- Line: 67
    -- upvalues: chordError (copy)
    local v41 = 0;
    local v42 = { 0 };

    while v41 < 200 do
        local v43 = v41 + 1;

        while v43 < 200 and chordError(p38, v41, v43 + 1) <= (p40 or 0.02) do
            v43 = v43 + 1;
        end;

        table.insert(v42, v43);
        v41 = v43;
    end;

    while p39 < #v42 - 2 do
        local v44 = (1 / 0);
        local v45 = 2;

        for i = 2, #v42 - 1 do
            local v46 = chordError(p38, v42[i - 1], v42[i + 1]);
            local v47;

            if v46 < v44 then
                v45 = i;
                v44 = v46;
                v47 = v45;
                local v48 = v45;
                v45 = v47;
                v48 = v47;
            else
                v47 = i;
            end;
        end;

        table.remove(v42, v45);
    end;

    for i = 1, 100 do
        local _ = i;
        local v49 = false;

        for i2 = 2, #v42 - 1 do
            local v50 = v42[i2];
            local v51 = chordError(p38, v42[i2 - 1], v50);
            local v52 = chordError(p38, v50, v42[i2 + 1]);
            local math_max_ret = math.max(v51, v52);
            local v53 = i2;
            local v54 = nil;

            for _, v in { v50 - 1, v50 + 1 } do
                if v42[v53 - 1] < v and v < v42[v53 + 1] then
                    local v55 = chordError(p38, v42[v53 - 1], v);
                    local v56 = chordError(p38, v, v42[v53 + 1]);
                    local math_max_ret2 = math.max(v55, v56);

                    if math_max_ret2 < math_max_ret - 1e-12 then
                        v54 = v;
                        math_max_ret = math_max_ret2;
                    end;
                end;
            end;

            if v54 then
                v42[v53] = v54;
                v49 = true;
            end;
        end;

        if not v49 then
            break;
        end;
    end;

    local v57 = {};

    for i = 2, #v42 - 1 do
        table.insert(v57, { v42[i] / 200, p38[v42[i]] });
        local _ = i;
    end;

    return v57;
end;

local function pickTimes(p58, p59, p60, p61) -- Line: 115
    -- upvalues: u1 (copy), pickFrom (copy)
    local v62 = {};

    for i = 0, 200 do
        v62[i] = u1.Evaluate(i / 200, p58, p59, p60);
        local _ = i;
    end;

    return pickFrom(v62, p61);
end;

function u1.Bake(p63, p64, p65, p66, p67, p68, p69, p70) -- Line: 122
    -- upvalues: u1 (copy), pickTimes (copy)
    local v71 = typeof(p63) == "ColorSequence";
    local v72 = v71 or typeof(p63) == "NumberSequence";
    assert(v72, "Choose a sequence");
    u1.Evaluate(0.5, p66, p67, p68);
    local v73 = nil;
    local v74 = nil;
    local v75 = {};
    local v76 = {};

    for _, v in p63.Keypoints do
        if math.abs(v.Time - p64) < 1e-6 then
            v73 = v;
        elseif math.abs(v.Time - p65) < 1e-6 then
            v74 = v;
        end;
    end;

    local v77;

    if v73 then
        if v74 then
            v77 = v73.Time < v74.Time;
        else
            v77 = v74;
        end;
    else
        v77 = v73;
    end;

    assert(v77, "Select a curve segment");

    for _, v in p63.Keypoints do
        if v.Time < v73.Time then
            table.insert(v75, v);
        elseif v.Time > v74.Time then
            table.insert(v76, v);
        end;
    end;

    local v78 = p66 == "Linear" and 0 or math.min(11, 18 - #v75 - #v76);
    assert(p66 == "Linear" and true or v78 >= 1, "Max 20 points");
    local Keypoints = p63.Keypoints;
    table.insert(v75, v73);

    if p66 == "Linear" and not v71 then
        local v79 = {};
        local v80 = false;

        for _, v in Keypoints do
            if v.Time > v73.Time and v.Time < v74.Time then
                local v81 = (v.Time - v73.Time) / (v74.Time - v73.Time);
                v80 = math.abs(v.Envelope - (v73.Envelope + (v74.Envelope - v73.Envelope) * v81)) > 1e-6 and true or v80;
                local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                local Time = v.Time;
                local math_clamp_ret = math.clamp(v73.Value + (v74.Value - v73.Value) * v81, p69 or (-1 / 0), p70 or (1 / 0));
                table.insert(v79, NumberSequenceKeypoint_new(Time, math_clamp_ret, v.Envelope));
            end;
        end;

        if v80 then
            for _, v in v79 do
                table.insert(v75, v);
            end;
        end;
    end;

    for _, v in v78 > 0 and pickTimes(p66, p67, p68, v78) or {} do
        local v82 = v[2];
        local v83 = v73.Time + (v74.Time - v73.Time) * v[1];

        if v71 then
            local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
            local Value = v73.Value;
            local Value2 = v74.Value;
            local math_clamp_ret = math.clamp(v82, 0, 1);
            table.insert(v75, ColorSequenceKeypoint_new(v83, Value:Lerp(Value2, math_clamp_ret)));
        else
            local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
            local math_clamp_ret = math.clamp(v73.Value + (v74.Value - v73.Value) * v82, p69 or (-1 / 0), p70 or (1 / 0));
            local math_max_ret = math.max(0, select(2, u1.Sample(Keypoints, v83)));
            table.insert(v75, NumberSequenceKeypoint_new(v83, math_clamp_ret, math_max_ret));
        end;
    end;

    table.insert(v75, v74);

    for _, v in v76 do
        table.insert(v75, v);
    end;

    return v71 and ColorSequence.new(v75) or NumberSequence.new(v75);
end;

function u1.Bezier(p84, p85, p86, p87, p88, p89, p90) -- Line: 195
    local math_clamp_ret = math.clamp(p84, 0, 1);
    local v91 = 0;
    local v92 = 1;

    for i = 1, 24 do
        local v93 = (v91 + v92) / 2;
        local v94 = 1 - v93;
        local v95;

        if 3 * v94 * v94 * v93 * p85 + 3 * v94 * v93 * v93 * p86 + v93 * v93 * v93 < math_clamp_ret then
            v91 = v93;
            v95 = i;
        else
            v92 = v93;
            v95 = i;
        end;
    end;

    local v96 = (v91 + v92) / 2;
    local v97 = 1 - v96;

    return v97 * v97 * v97 * p87 + v97 * 3 * v97 * v96 * p88 + v97 * 3 * v96 * v96 * p89 + v96 * v96 * v96 * p90;
end;

function u1.FitShape(p98, p99, p100) -- Line: 211
    local v101 = 0;
    local v102 = 0;
    local v103 = {};
    local v104 = 0;
    local v105 = 0;
    local v106 = 0;

    for i = 0, 64 do
        local v107 = i / 64;
        local v108 = 1 - v107;
        local v109 = v108 * 3 * v108 * v107;
        local v110 = v108 * 3 * v107 * v107;
        v103[i] = p100(v107);
        local v111 = v103[i] - v108 * v108 * v108 * p98 - v107 * v107 * v107 * p99;
        v104 = v104 + v109 * v109;
        v105 = v105 + v109 * v110;
        v106 = v106 + v110 * v110;
        v101 = v101 + v109 * v111;
        v102 = v102 + v110 * v111;
        local _ = i;
    end;

    local v112 = v104 * v106 - v105 * v105;
    local v113 = (v101 * v106 - v102 * v105) / v112;
    local v114 = (v102 * v104 - v101 * v105) / v112;
    local v115 = 0;

    for i = 0, 64 do
        local v116 = i / 64;
        local v117 = 1 - v116;
        local math_abs_ret = math.abs(v117 * v117 * v117 * p98 + v117 * 3 * v117 * v116 * v113 + v117 * 3 * v116 * v116 * v114 + v116 * v116 * v116 * p99 - v103[i]);
        v115 = math.max(v115, math_abs_ret);
        local _ = i;
    end;

    return v113, v114, v115;
end;

function u1.BakeShape(p118, p119, p120, p121, p122, p123, p124) -- Line: 237
    -- upvalues: pickFrom (copy), u1 (copy)
    local v125 = typeof(p118) == "NumberSequence";
    assert(v125, "Choose a number sequence");
    local v126 = nil;
    local v127 = nil;
    local v128 = {};
    local v129 = {};

    for _, v in p118.Keypoints do
        if math.abs(v.Time - p119) < 1e-6 then
            v126 = v;
        elseif math.abs(v.Time - p120) < 1e-6 then
            v127 = v;
        end;
    end;

    local v130;

    if v126 then
        if v127 then
            v130 = v126.Time < v127.Time;
        else
            v130 = v127;
        end;
    else
        v130 = v126;
    end;

    assert(v130, "Select a curve segment");

    for _, v in p118.Keypoints do
        if v.Time < v126.Time then
            table.insert(v128, v);
        elseif v.Time > v127.Time then
            table.insert(v129, v);
        end;
    end;

    local math_min_ret = math.min(p124 or 8, 18 - #v128 - #v129);
    local math_max_ret = math.max(0, math_min_ret);
    assert(math_max_ret >= 1 and true or p124 == 0, "Max 20 points");
    local v131 = {};
    local v132 = (1 / 0);
    local v133 = (-1 / 0);

    for i = 0, 200 do
        local v134 = p121(i / 200);
        v131[i] = v134;
        v132 = math.min(v132, v134);
        v133 = math.max(v133, v134);
        local _ = i;
    end;

    local math_max_ret2 = math.max(v133 - v132, 1e-6);
    local v135 = {};

    for i = 0, 200 do
        v135[i] = (v131[i] - v132) / math_max_ret2;
        local _ = i;
    end;

    table.insert(v128, v126);

    for _, v in pickFrom(v135, math_max_ret, 0.008) do
        local v136 = v126.Time + (v127.Time - v126.Time) * v[1];
        local math_clamp_ret = math.clamp(v132 + v[2] * math_max_ret2, p122 or (-1 / 0), p123 or (1 / 0));
        local math_max_ret3 = math.max(0, select(2, u1.Sample(p118.Keypoints, v136)));
        table.insert(v128, NumberSequenceKeypoint.new(v136, math_clamp_ret, math_max_ret3));
    end;

    table.insert(v128, v127);

    for _, v in v129 do
        table.insert(v128, v);
    end;

    return NumberSequence.new(v128);
end;

function u1.Simplify(p137) -- Line: 282
    -- upvalues: pickFrom (copy)
    local v138 = {};
    local v139 = (1 / 0);
    local v140 = (-1 / 0);

    for i = 0, 200 do
        local v141 = p137(i / 200);
        v138[i] = v141;
        v139 = math.min(v139, v141);
        v140 = math.max(v140, v141);
        local _ = i;
    end;

    local math_max_ret = math.max(v140 - v139, 1e-6);
    local v142 = {};

    for i = 0, 200 do
        v142[i] = (v138[i] - v139) / math_max_ret;
        local _ = i;
    end;

    local v143 = { NumberSequenceKeypoint.new(0, v138[0]) };

    for _, v in pickFrom(v142, 18, 0.008) do
        table.insert(v143, NumberSequenceKeypoint.new(v[1], v139 + v[2] * math_max_ret));
    end;

    table.insert(v143, NumberSequenceKeypoint.new(1, v138[200]));

    return NumberSequence.new(v143);
end;

return u1;