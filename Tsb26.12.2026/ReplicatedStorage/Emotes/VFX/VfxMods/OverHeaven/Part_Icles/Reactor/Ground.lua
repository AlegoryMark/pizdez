-- ModuleScript: Ground
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Ground

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2, p3, p4) -- Line: 31
    -- upvalues: u1 (copy)
    local v5 = setmetatable({}, u1);
    v5.halfU = p2;
    v5.halfV = p3;
    v5.snap = p4;
    v5.rectangles = {};
    v5.owners = {};

    return v5;
end;

local function edgesOf(p6, p7, p8, p9) -- Line: 43
    local v10 = { -p9, p9 };

    for _, v in ipairs(p6.owners) do
        for _, v2 in ipairs(p6.rectangles[v]) do
            table.insert(v10, v2[p7]);
            table.insert(v10, v2[p8]);
        end;
    end;

    return v10;
end;

local function snapped(p11, p12, p13) -- Line: 55
    local v14 = p11;

    for _, v in ipairs(p12) do
        local math_abs_ret = math.abs(v - p11);

        if math_abs_ret < p13 then
            v14 = v;
            p13 = math_abs_ret;
        end;
    end;

    return v14;
end;

local function cuts(p15, p16, p17) -- Line: 70
    local v18 = { p16, p17 };

    for _, v in ipairs(p15) do
        if p16 < v and v < p17 then
            table.insert(v18, v);
        end;
    end;

    table.sort(v18);
    local v19 = {};
    local v20 = {};

    for _, v in ipairs(v18) do
        if v19[#v19] ~= v then
            table.insert(v19, v);
            v20[v] = #v19;
        end;
    end;

    return v19, v20;
end;

local function freeIn(p21, p22, p23, p24, p25, p26) -- Line: 92
    -- upvalues: cuts (copy), edgesOf (copy)
    local v27, v28 = cuts(edgesOf(p21, "minU", "maxU", p21.halfU), p22, p24);
    local v29, v30 = cuts(edgesOf(p21, "minV", "maxV", p21.halfV), p23, p25);
    local v31 = #v27 - 1;
    local v32 = #v29 - 1;
    local v33 = {};

    for _, v in ipairs(p21.owners) do
        for _, v2 in ipairs(p26 and p26[v] and {} or p21.rectangles[v]) do
            local v34;

            if v2.minU < p24 and (p22 < v2.maxU and v2.minV < p25) then
                v34 = p23 < v2.maxV;
            else
                v34 = false;
            end;

            if v34 then
                local v35 = v28[math.max(v2.minU, p22)];
                local v36 = v28[math.min(v2.maxU, p24)] - 1;

                for i = v30[math.max(v2.minV, p23)], v30[math.min(v2.maxV, p25)] - 1 do
                    local v37 = i;

                    for i2 = v35, v36 do
                        v33[(v37 - 1) * v31 + i2] = true;
                        local _ = i2;
                    end;
                end;
            end;
        end;
    end;

    local v38 = {};

    for i = 1, v32 do
        local v39 = i;

        for i2 = 1, v31 do
            local v40;

            if v33[(v39 - 1) * v31 + i2] then
                v40 = i2;
            else
                v40 = i2;
                local v41 = v40;
                local v42 = v40;
                v40 = v41;
                v42 = v41;

                while v41 < v31 and not v33[(v39 - 1) * v31 + v41 + 1] do
                    v41 = v41 + 1;
                end;

                local v43 = v39;
                local v44 = true;

                while v44 and v39 < v32 do
                    for i3 = v40, v41 do
                        if v33[v39 * v31 + i3] then
                            v44 = false;
                            break;
                        end;

                        local _ = i3;
                    end;

                    if v44 then
                        v39 = v39 + 1;
                    end;
                end;

                for i3 = v43, v39 do
                    local v45 = i3;

                    for i4 = v40, v41 do
                        v33[(v45 - 1) * v31 + i4] = true;
                        local _ = i4;
                    end;
                end;

                table.insert(v38, {
                    minU = v27[v40],
                    minV = v29[v43],
                    maxU = v27[v41 + 1],
                    maxV = v29[v39 + 1]
                });
                v39 = v43;
            end;
        end;
    end;

    return v38;
end;

function u1.claim(p46, p47, p48, p49, p50) -- Line: 153
    -- upvalues: edgesOf (copy), snapped (copy), freeIn (copy)
    local snap = p46.snap;
    local v51 = edgesOf(p46, "minU", "maxU", p46.halfU);
    local v52 = edgesOf(p46, "minV", "maxV", p46.halfV);
    local v53 = snapped(math.max(p48 - p50, -p46.halfU), v51, snap);
    local v54 = snapped(math.min(p48 + p50, p46.halfU), v51, snap);
    local v55 = snapped(math.max(p49 - p50, -p46.halfV), v52, snap);
    local v56 = snapped(math.min(p49 + p50, p46.halfV), v52, snap);

    if v54 - v53 < snap or v56 - v55 < snap then
        return {};
    end;

    local v57 = freeIn(p46, v53, v55, v54, v56);

    if #v57 == 0 then
        return v57;
    end;

    local v58 = p46.rectangles[p47];

    if v58 then
        for _, v in ipairs(v57) do
            table.insert(v58, v);
        end;

        return v57;
    end;

    p46.rectangles[p47] = v57;
    table.insert(p46.owners, p47);

    return v57;
end;

function u1.release(p59, p60) -- Line: 180
    if not p59.rectangles[p60] then
        return;
    end;

    p59.rectangles[p60] = nil;
    table.remove(p59.owners, table.find(p59.owners, p60));
end;

function u1.held(p61, p62) -- Line: 188
    return p61.rectangles[p62];
end;

function u1.touching(p63, p64, p65, p66, p67) -- Line: 192
    local v68 = {};

    for _, v in ipairs(p63.owners) do
        local v69 = v;

        for _, v2 in ipairs(p63.rectangles[v]) do
            if v2.minU < p66 and (p64 < v2.maxU and (v2.minV < p67 and p65 < v2.maxV)) then
                table.insert(v68, v69);
                break;
            end;
        end;
    end;

    return v68;
end;

function u1.remainder(p70, p71) -- Line: 205
    -- upvalues: freeIn (copy)
    return freeIn(p70, -p70.halfU, -p70.halfV, p70.halfU, p70.halfV, p71);
end;

function u1.isWhole(p72) -- Line: 209
    return #p72.owners == 0;
end;

return u1;