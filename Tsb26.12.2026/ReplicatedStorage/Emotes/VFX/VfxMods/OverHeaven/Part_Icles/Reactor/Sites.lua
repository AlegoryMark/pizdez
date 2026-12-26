-- ModuleScript: Sites
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Sites

-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX = 240
};
local u2 = { "X", "Y", "Z" };
local u3 = { 1, -1 };
u1.RUN_ON = 1.9;

function u1.sequence(p4) -- Line: 95
    local u5 = p4 % 2147483647;

    return function() -- Line: 97
        -- upvalues: u5 (ref)
        u5 = (u5 * 48271 + 11) % 2147483647;

        return u5 / 2147483647;
    end;
end;

function u1.seedAt(p6) -- Line: 103
    local v7 = math.abs(p6.X * 31.7 + p6.Y * 57.3 + p6.Z * 17.1) * 1000;

    return math.floor(v7) % 2147483646 + 1;
end;

function u1.count(p8, p9) -- Line: 107
    -- upvalues: u1 (copy)
    local math_min_ret = math.min(p9, u1.MAX);
    local math_floor_ret = math.floor(math_min_ret);
    local math_floor_ret2 = math.floor(p8.X * p8.Y * p8.Z / 0.125);
    local math_min_ret2 = math.min(math_floor_ret, math_floor_ret2);

    return math.max(math_min_ret2, 0);
end;

local function anywhere(p10, p11) -- Line: 113
    local v12 = (p11() - 0.5) * p10.X;
    local v13 = (p11() - 0.5) * p10.Y;
    local v14 = (p11() - 0.5) * p10.Z;

    return Vector3.new(v12, v13, v14) * 0.95;
end;

function u1.even(p15, p16, p17) -- Line: 117
    local table_create_ret = table.create(p16);

    for i = 1, p16 do
        local v18 = (p17() - 0.5) * p15.X;
        local v19 = (p17() - 0.5) * p15.Y;
        local v20 = (p17() - 0.5) * p15.Z;
        table_create_ret[i] = Vector3.new(v18, v19, v20) * 0.95;
        local _ = i;
    end;

    return table_create_ret;
end;

function u1.hitIn(p21, p22) -- Line: 125
    local v23 = p21 / 2;
    local math_clamp_ret = math.clamp(p22.X, -v23.X, v23.X);
    local math_clamp_ret2 = math.clamp(p22.Y, -v23.Y, v23.Y);
    local math_clamp_ret3 = math.clamp(p22.Z, -v23.Z, v23.Z);

    return Vector3.new(math_clamp_ret, math_clamp_ret2, math_clamp_ret3);
end;

function u1.aroundHit(p24, p25, p26, p27) -- Line: 130
    -- upvalues: u1 (copy)
    local table_create_ret = table.create(p25);
    local v28 = math.max(p24.X, p24.Y, p24.Z) * 0.4;
    local math_floor_ret = math.floor(p25 * 0.7);

    for i = 1, p25 do
        local v29;

        if math_floor_ret < i then
            local v30 = (p27() - 0.5) * p24.X;
            local v31 = (p27() - 0.5) * p24.Y;
            local v32 = (p27() - 0.5) * p24.Z;
            table_create_ret[i] = Vector3.new(v30, v31, v32) * 0.95;
            v29 = i;
        else
            local v33 = p27() - 0.5;
            local v34 = p27() - 0.5;
            local v35 = p27() - 0.5;
            local Vector3_new_ret = Vector3.new(v33, v34, v35);
            local v36 = p26 + (Vector3_new_ret.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret).Unit * (v28 * p27() ^ 0.6);
            table_create_ret[i] = u1.hitIn(p24, v36) * 0.95;
            v29 = i;
        end;
    end;

    return table_create_ret;
end;

local function faceDistance(p37, p38, p39, p40) -- Line: 150
    -- upvalues: u2 (copy)
    local v41 = (p38[p39] - p40 * p37[p39] / 2) ^ 2;

    for _, v in ipairs(u2) do
        if v ~= p39 then
            local v42 = math.abs(p38[v]) - p37[v] / 2;
            local math_max_ret = math.max(v42, 0);
            v41 = v41 + math_max_ret * math_max_ret;
        end;
    end;

    return math.sqrt(v41);
end;

function u1.face(p43, p44) -- Line: 161
    -- upvalues: u2 (copy), u3 (copy), faceDistance (copy)
    local v45 = (1 / 0);
    local v46 = 0;
    local v47 = "Y";
    local v48 = 1;

    for _, v in ipairs(u2) do
        local v49 = p43.X * p43.Y * p43.Z / p43[v];
        local v50 = v;

        for _, v2 in ipairs(u3) do
            local v51 = faceDistance(p43, p44, v50, v2);
            local v52;

            if v51 <= v45 * 1.25 then
                v52 = v46 < v49;
            else
                v52 = false;
            end;

            if v51 < v45 * 0.75 or v52 then
                v48 = v2;
                v47 = v50;
                v46 = v49;
                v45 = v51;
            end;
        end;
    end;

    return v47, v48;
end;

local function nextIn(p53, p54) -- Line: 201
    local v55 = p53[p54 % #p53 + 1];

    if v55 <= p53[p54] then
        v55 = v55 + 6.283185307179586;
    end;

    return v55;
end;

local function rings(p56, p57, p58, u59, p60, u61) -- Line: 210
    local u62 = {};

    local function add(p63, p64) -- Line: 212
        -- upvalues: u61 (copy), u62 (copy)
        if u61(p63, p64) then
            table.insert(u62, { p63, p64 });
        end;
    end;

    local math_floor_ret = math.floor(p56 * 0.1);

    for i = 1, math_floor_ret do
        local v65 = p60() * 2 * 3.141592653589793;
        local v66 = p60();
        local v67 = u59 * 0.12 * math.sqrt(v66);
        local v68 = p57 + math.cos(v65) * v67;
        local v69 = p58 + math.sin(v65) * v67;
        local v70;

        if u61(v68, v69) then
            table.insert(u62, { v68, v69 });
            v70 = i;
        else
            v70 = i;
        end;
    end;

    local v71 = math.sqrt(p56) * 0.9;
    local math_round_ret = math.round(v71);
    local math_clamp_ret = math.clamp(math_round_ret, 6, 16);
    local v72 = p60() * 3;
    local u73 = math_clamp_ret + math.floor(v72);
    local v74 = p60() * 2 * 3.141592653589793;
    local v75 = {};

    for i = 1, u73 do
        v75[i] = v74 + (i - 1 + (p60() - 0.5) * 2 * 0.3) / u73 * 2 * 3.141592653589793;
        local _ = i;
    end;

    local function edges(p76, p77) -- Line: 234
        -- upvalues: u59 (copy)
        return u59 * (0.12 + 0.88 * ((p76 - 1) / p77) ^ 1.3), u59 * (0.12 + 0.88 * (p76 / p77) ^ 1.3);
    end;

    local v78 = 1;

    local function cost(p79) -- Line: 240
        -- upvalues: u73 (copy), u59 (copy)
        local v80 = u73;
        local v81 = 0;

        for i = 1, p79 do
            local v82 = u59 * (0.12 + 0.88 * ((i - 1) / p79) ^ 1.3);
            local v83 = u59 * (0.12 + 0.88 * (i / p79) ^ 1.3);

            if 3.141592653589793 * (v82 + v83) / v80 > 2.4 * (v83 - v82) then
                v80 = v80 * 2;
            end;

            v81 = v81 + v80;
            local _ = i;
        end;

        return v81 + v80;
    end;

    while v78 < 14 and cost(v78 + 1) <= p56 - math_floor_ret do
        v78 = v78 + 1;
    end;

    for i = 1, v78 + 1 do
        local math_min_ret = math.min(i, v78);
        local v84 = u59 * (0.12 + 0.88 * ((math_min_ret - 1) / v78) ^ 1.3);
        local v85 = u59 * (0.12 + 0.88 * (math_min_ret / v78) ^ 1.3);

        if v78 < i then
            v85 = u59 * 1.9;
            v84 = u59;
        end;

        local v86 = v85 - v84;
        local v87, v88;

        if i <= v78 and 3.141592653589793 * (v84 + v85) / #v75 > 2.4 * v86 then
            v87 = i;
            v88 = {};

            for i2, v in ipairs(v75) do
                table.insert(v88, v);
                local v89 = v75[i2 % #v75 + 1];

                if v89 <= v75[i2] then
                    v89 = v89 + 6.283185307179586;
                end;

                local v90 = v + (v89 - v) * (0.5 + (p60() - 0.5) * 0.3);
                table.insert(v88, v90);
            end;
        else
            v87 = i;
            v88 = v75;
        end;

        for i2, v in ipairs(v88) do
            local v91 = v88[i2 % #v88 + 1];

            if v91 <= v88[i2] then
                v91 = v91 + 6.283185307179586;
            end;

            local v92 = (v + v91) / 2;
            local v93 = (v84 + v85) / 2 + (p60() - 0.5) * 2 * 0.3 * v86;
            local v94 = p57 + math.cos(v92) * v93;
            local v95 = p58 + math.sin(v92) * v93;

            if u61(v94, v95) then
                table.insert(u62, { v94, v95 });
            end;
        end;

        v75 = v88;
    end;

    return u62;
end;

local function spread(p96, p97, p98, p99) -- Line: 286
    local math_sqrt_ret = math.sqrt(p96 * p97 / p98);
    local math_round_ret = math.round(math_sqrt_ret);
    local math_clamp_ret = math.clamp(math_round_ret, 1, p96);
    local math_round_ret2 = math.round(p96 / math_clamp_ret);
    local math_max_ret = math.max(math_round_ret2, 1);
    local v100 = {};

    for i = 1, math_max_ret do
        local v101 = i;

        for i2 = 1, math_clamp_ret do
            local v102 = { (2 * (i2 - 0.5 + (p99() - 0.5) * 2 * 0.25) / math_clamp_ret - 1) * p97 * 0.95, (2 * (v101 - 0.5 + (p99() - 0.5) * 2 * 0.25) / math_max_ret - 1) * p98 * 0.95 };
            table.insert(v100, v102);
            local _ = i2;
        end;
    end;

    return v100;
end;

function u1.faceAxes(p103) -- Line: 180
    if p103 == "X" then
        return "Y", "Z";
    end;

    if p103 == "Y" then
        return "X", "Z";
    end;

    return "X", "Y";
end;

function u1.underFace(p104, p105, p106, p107, p108, p109) -- Line: 190
    local v110 = p106 * (p104[p105] / 2 - p109);

    if p105 == "X" then
        return Vector3.new(v110, p107, p108);
    end;

    if p105 == "Y" then
        return Vector3.new(p107, v110, p108);
    end;

    return Vector3.new(p107, p108, v110);
end;

function u1.alongFace(p111, p112, p113, p114) -- Line: 303
    if p111 == "X" then
        return Vector3.new(p114, p112, p113);
    end;

    if p111 == "Y" then
        return Vector3.new(p112, p114, p113);
    end;

    return Vector3.new(p112, p113, p114);
end;

function u1.probes(p115, p116, p117, p118, p119, p120) -- Line: 315
    local v121 = {};
    local v122 = p117 * (p115[p116] / 2 - 0.5);
    local v123;

    if p116 == "X" then
        v123 = Vector3.new(v122, p118, p119);
    elseif p116 == "Y" then
        v123 = Vector3.new(p118, v122, p119);
    else
        v123 = Vector3.new(p118, p119, v122);
    end;

    v121[1] = v123;

    for i = 1, 3 do
        local v124 = p120 * i * 0.3;
        local _ = i;

        for i2 = 1, 8 do
            local v125 = i2 / 8 * 2 * 3.141592653589793;
            local v126 = p118 + math.cos(v125) * v124;
            local v127 = p119 + math.sin(v125) * v124;
            local v128 = p117 * (p115[p116] / 2 - 0.5);
            local v129;

            if p116 == "X" then
                v129 = Vector3.new(v128, v126, v127);
            elseif p116 == "Y" then
                v129 = Vector3.new(v126, v128, v127);
            else
                v129 = Vector3.new(v126, v127, v128);
            end;

            table.insert(v121, v129);
            local _ = i2;
        end;
    end;

    return v121;
end;

function u1.cracks(p130, p131, p132, p133, p134, p135, p136) -- Line: 327
    -- upvalues: u1 (copy), rings (copy), spread (copy)
    local v137, v138 = u1.face(p130, p132);

    if p135 then
        v137 = p135.axis;
        v138 = p135.side;
    end;

    local v139, v140;

    if v137 == "X" then
        v139 = "Y";
        v140 = "Z";
    elseif v137 == "Y" then
        v139 = "X";
        v140 = "Z";
    else
        v139 = "X";
        v140 = "Y";
    end;

    local u141 = p130[v139] / 2;
    local u142 = p130[v140] / 2;
    local v143 = p132[v139];
    local v144 = p132[v140];

    local function inside(p145, p146) -- Line: 335
        -- upvalues: u141 (copy), u142 (copy)
        local v147;

        if math.abs(p145) < u141 * 0.95 then
            v147 = math.abs(p146) < u142 * 0.95;
        else
            v147 = false;
        end;

        return v147;
    end;

    local v148 = (math.abs(v143) + u141) ^ 2 + (math.abs(v144) + u142) ^ 2;
    local v149 = math.sqrt(v148) / 1.2;
    local math_min_ret = math.min(p133, v149);
    local v150 = p130[v137];
    local math_max_ret = math.max(math_min_ret * 0.075, 0.5);
    local math_min_ret2 = math.min(math_max_ret, v150 * 0.45);
    local v151;

    if math_min_ret2 >= 0.5 then
        local v152 = math.min(math_min_ret2, v150 - math_min_ret2) / 2;
        local math_clamp_ret = math.clamp(v143, -u141 * 0.95, u141 * 0.95);
        local math_clamp_ret2 = math.clamp(v144, -u142 * 0.95, u142 * 0.95);
        v151 = {};
        local v153 = v138 * (p130[v137] / 2 - (math_min_ret2 - v152));
        local v154;

        if v137 == "X" then
            v154 = Vector3.new(v153, math_clamp_ret, math_clamp_ret2);
        elseif v137 == "Y" then
            v154 = Vector3.new(math_clamp_ret, v153, math_clamp_ret2);
        else
            v154 = Vector3.new(math_clamp_ret, math_clamp_ret2, v153);
        end;

        v151.inCrust = v154;
        local v155 = v138 * (p130[v137] / 2 - (math_min_ret2 + v152));
        local v156;

        if v137 == "X" then
            v156 = Vector3.new(v155, math_clamp_ret, math_clamp_ret2);
        elseif v137 == "Y" then
            v156 = Vector3.new(math_clamp_ret, v155, math_clamp_ret2);
        else
            v156 = Vector3.new(math_clamp_ret, math_clamp_ret2, v155);
        end;

        v151.inBase = v156;
    else
        math_min_ret2 = v150;
        v151 = nil;
    end;

    local v157 = p134() * 2147483645;
    local v158 = math.floor(v157) + 1;
    local v159 = rings(p131, v143, v144, math_min_ret, u1.sequence(v158), inside);
    local v160 = p131;

    for i = 1, 16 do
        if #v159 >= p131 * 0.95 then
            break;
        end;

        v160 = math.ceil(v160 * 1.12);
        local v161 = rings(v160, v143, v144, math_min_ret, u1.sequence(v158), inside);

        if p131 < #v161 then
            break;
        end;

        local _ = i;
        v159 = v161;
    end;

    if p136 and #v159 < 2 then
        v159 = spread(math.max(p131, 2), u141, u142, u1.sequence(v158));
    end;

    local v162 = {};

    for _, v in ipairs(v159) do
        local v163 = v[1];
        local v164 = v[2];
        local v165 = v138 * (p130[v137] / 2 - math_min_ret2 / 2);
        local v166;

        if v137 == "X" then
            v166 = Vector3.new(v165, v163, v164);
        elseif v137 == "Y" then
            v166 = Vector3.new(v163, v165, v164);
        else
            v166 = Vector3.new(v163, v164, v165);
        end;

        table.insert(v162, v166);
    end;

    local v167 = {};
    local v168 = v138 * (p130[v137] / 2 - 0);
    local v169;

    if v137 == "X" then
        v169 = Vector3.new(v168, v143, v144);
    elseif v137 == "Y" then
        v169 = Vector3.new(v143, v168, v144);
    else
        v169 = Vector3.new(v143, v144, v168);
    end;

    v167.origin = v169;
    local v170 = v138 * ((Vector3.new(2, 2, 2))[v137] / 2 - 0);
    local v171;

    if v137 == "X" then
        v171 = Vector3.new(v170, 0, 0);
    elseif v137 == "Y" then
        v171 = Vector3.new(0, v170, 0);
    else
        v171 = Vector3.new(0, 0, v170);
    end;

    v167.normal = v171;
    v167.reach = math_min_ret;
    v167.crust = math_min_ret2;

    return v162, v167, v151;
end;

return u1;