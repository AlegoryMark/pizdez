-- ModuleScript: EmoteOrder
-- Path: ReplicatedStorage/EmoteOrder

-- Decompiled with Potassium's decompiler.

local v1 = {};

local function rank(p2, p3) -- Line: 3
    local v4 = tostring(p2) .. ":" .. p3;
    local v5 = 2166136261;

    for i = 1, #v4 do
        local bit32_bxor_ret = bit32.bxor(v5, string.byte(v4, i));
        v5 = (bit32.lshift(bit32_bxor_ret, 24) + bit32_bxor_ret * 403) % 4294967296;
        local _ = i;
    end;

    return v5;
end;

function v1.next(p6, p7, p8, p9) -- Line: 13
    -- upvalues: rank (copy)
    local v10 = {};

    for _, v in ipairs(p8 or {}) do
        v10[v] = true;
    end;

    local v11 = {};

    for i in pairs(p7) do
        if type(i) == "string" and not v10[i] then
            local v12 = { i, (rank(p6, i)) };
            table.insert(v11, v12);
        end;
    end;

    table.sort(v11, function(p13, p14) -- Line: 24
        if p13[2] == p14[2] then
            return p13[1] < p14[1];
        end;

        return p13[2] < p14[2];
    end);
    local v15 = {};

    for i = 1, math.min(p9, #v11) do
        v15[i] = v11[i][1];
        local _ = i;
    end;

    return v15;
end;

return v1;