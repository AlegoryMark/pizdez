-- ModuleScript: TweenNumberSequence
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/TweenNumberSequence

-- Decompiled with Potassium's decompiler.

local function _(p1: number, p2: number, p3: number) -- Line: 1
    return p1 + (p2 - p1) * p3;
end;

return function(p4, p5, p6, p7, p8, p9, p10, p11) -- Line: 5
    local v12;

    if p4 then
        v12 = typeof(p4) == "NumberSequence";
    else
        v12 = p4;
    end;

    assert(v12, "Invalid numberSequence");
    local v13;

    if p5 then
        v13 = typeof(p5) == "NumberSequence";
    else
        v13 = p5;
    end;

    assert(v13, "Invalid targetSequence");
    local v14;

    if p6 then
        if type(p6) == "number" then
            v14 = p6 > 0;
        else
            v14 = false;
        end;
    else
        v14 = p6;
    end;

    assert(v14, "Invalid smoothness");
    local v15;

    if p7 then
        if type(p7) == "number" then
            v15 = p7 > 0;
        else
            v15 = false;
        end;
    else
        v15 = p7;
    end;

    assert(v15, "Invalid timeTaken");
    local v16 = type(p8[p9]) == "userdata";
    assert(v16, "Invalid objectToUpdate");
    local v17;

    if p9 then
        v17 = type(p9) == "string";
    else
        v17 = p9;
    end;

    assert(v17, "Invalid propertyName");
    local Keypoints = p5.Keypoints;
    local u18 = {};
    local u19 = {};
    local u20 = {};

    for _, v in ipairs(p4.Keypoints) do
        table.insert(u18, v.Time);
        table.insert(u19, v.Value);
        table.insert(u20, v.Envelope);
    end;

    local function updateNumberSequence(p21) -- Line: 25
        -- upvalues: u18 (copy), Keypoints (copy), u19 (copy), u20 (copy)
        local v22 = {};

        for i, v in ipairs(u18) do
            local math_abs_ret = math.abs(v - Keypoints[1].Time);
            local v23 = i;
            local v24 = v;
            local v25 = 1;

            for i2, v2 in ipairs(Keypoints) do
                local math_abs_ret2 = math.abs(v24 - v2.Time);

                if math_abs_ret2 < math_abs_ret then
                    v25 = i2;
                    math_abs_ret = math_abs_ret2;
                end;
            end;

            local v26 = u19[v23];
            local v27 = u20[v23];
            table.insert(v22, NumberSequenceKeypoint.new(v24, v26 + (Keypoints[v25].Value - v26) * p21, v27 + (Keypoints[v25].Envelope - v27) * p21));
        end;

        return NumberSequence.new(v22);
    end;

    for i = 0, 1, 1 / (p6 * p7) do
        p8[p9] = updateNumberSequence((game.TweenService:GetValue(i, p10, p11)));
        task.wait(1 / p6);
        local _ = i;
    end;

    local v28 = {};

    for _, v in ipairs(u18) do
        local math_abs_ret = math.abs(v - Keypoints[1].Time);
        local v29 = v;
        local v30 = 1;

        for i, v2 in ipairs(Keypoints) do
            local math_abs_ret2 = math.abs(v29 - v2.Time);

            if math_abs_ret2 < math_abs_ret then
                v30 = i;
                math_abs_ret = math_abs_ret2;
            end;
        end;

        local Value = Keypoints[v30].Value;
        local _ = Keypoints[v30].Envelope;
        table.insert(v28, NumberSequenceKeypoint.new(v29, Value, Value));
    end;

    p8[p9] = NumberSequence.new(v28);
end;