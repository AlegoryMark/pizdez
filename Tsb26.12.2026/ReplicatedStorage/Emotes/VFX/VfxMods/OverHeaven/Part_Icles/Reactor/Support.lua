-- ModuleScript: Support
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Support

-- Decompiled with Potassium's decompiler.

local u5 = {
    worldHalf = function(p1) -- Line: 29, Name: worldHalf
        local rest = p1.rest;
        local halfExt = p1.halfExt;
        local XVector = rest.XVector;
        local YVector = rest.YVector;
        local ZVector = rest.ZVector;
        local v2 = math.abs(XVector.X) * halfExt.X + math.abs(YVector.X) * halfExt.Y + math.abs(ZVector.X) * halfExt.Z;
        local v3 = math.abs(XVector.Y) * halfExt.X + math.abs(YVector.Y) * halfExt.Y + math.abs(ZVector.Y) * halfExt.Z;
        local v4 = math.abs(XVector.Z) * halfExt.X + math.abs(YVector.Z) * halfExt.Y + math.abs(ZVector.Z) * halfExt.Z;

        return Vector3.new(v2, v3, v4);
    end
};

local function contact(p6, p7, p8) -- Line: 42
    local v9 = p7 + p8 - math.abs(p6);

    return math.min(p7, p8) * 0.5 <= v9 and 2 or (v9 >= -0.15 and 1 or 0);
end;

function u5.touching(p10, p11, p12, p13) -- Line: 53
    local X = p11.X;
    local X2 = p13.X;
    local v14 = X + X2 - math.abs(p10.X - p12.X);
    local v15 = math.min(X, X2) * 0.5 <= v14 and 2 or (v14 >= -0.15 and 1 or 0);
    local Y = p11.Y;
    local Y2 = p13.Y;
    local v16 = Y + Y2 - math.abs(p10.Y - p12.Y);
    local v17 = math.min(Y, Y2) * 0.5 <= v16 and 2 or (v16 >= -0.15 and 1 or 0);
    local Z = p11.Z;
    local Z2 = p13.Z;
    local v18 = Z + Z2 - math.abs(p10.Z - p12.Z);
    local v19 = math.min(Z, Z2) * 0.5 <= v18 and 2 or (v18 >= -0.15 and 1 or 0);

    if v15 == 0 or (v17 == 0 or v19 == 0) then
        return false;
    end;

    return v15 + v17 + v19 >= 5;
end;

local function reached(p20, p21) -- Line: 64
    local v22 = {};
    local v23 = {};

    for i in pairs(p20.anchored) do
        if p21(i) then
            v22[i] = true;
            table.insert(v23, i);
        end;
    end;

    local v24 = 1;

    while v24 <= #v23 do
        local v25 = v23[v24];
        v24 = v24 + 1;

        for _, v in ipairs(p20.neighbours[v25]) do
            if not v22[v] and p21(v) then
                v22[v] = true;
                table.insert(v23, v);
            end;
        end;
    end;

    return v22;
end;

function u5.build(p26, p27) -- Line: 87
    -- upvalues: u5 (copy), reached (copy)
    local v28 = #p26;
    local table_create_ret = table.create(v28);
    local table_create_ret2 = table.create(v28);
    local v29 = 2;

    for i, v in ipairs(p26) do
        table_create_ret[i] = v.rest.Position;
        table_create_ret2[i] = u5.worldHalf(v);
        v29 = math.max(v29, table_create_ret2[i].X * 2, table_create_ret2[i].Y * 2, table_create_ret2[i].Z * 2);
    end;

    local table_create_ret3 = table.create(v28);
    local v30 = {};
    local v31 = {};

    for i = 1, v28 do
        table_create_ret3[i] = {};
        local v32 = table_create_ret[i];
        local v33 = table_create_ret2[i];
        local v34 = i;

        for i2 = math.floor((v32.X - v33.X - 0.15) / v29), math.floor((v32.X + v33.X + 0.15) / v29) do
            local v35 = i2;

            for i3 = math.floor((v32.Y - v33.Y - 0.15) / v29), math.floor((v32.Y + v33.Y + 0.15) / v29) do
                local v36 = i3;

                for i4 = math.floor((v32.Z - v33.Z - 0.15) / v29), math.floor((v32.Z + v33.Z + 0.15) / v29) do
                    local v37 = v35 .. "," .. v36 .. "," .. i4;
                    local v38 = v30[v37];

                    if not v38 then
                        v38 = {};
                        v30[v37] = v38;
                    end;

                    local _ = i4;

                    for _, v in ipairs(v38) do
                        local v39 = v * (v28 + 1) + v34;

                        if not v31[v39] then
                            v31[v39] = true;

                            if u5.touching(v32, v33, table_create_ret[v], table_create_ret2[v]) then
                                table.insert(table_create_ret3[v34], v);
                                table.insert(table_create_ret3[v], v34);
                            end;
                        end;
                    end;

                    table.insert(v38, v34);
                end;
            end;
        end;
    end;

    local v40 = {};

    for i = 1, v28 do
        local v41;

        if p27(i) then
            v40[i] = true;
            v41 = i;
        else
            v41 = i;
        end;
    end;

    local v42 = {
        neighbours = table_create_ret3,
        anchored = v40,
        supported = {}
    };
    v42.supported = reached(v42, function() -- Line: 138
        return true;
    end);

    return v42;
end;

function u5.unsupported(p43, p44) -- Line: 144
    -- upvalues: reached (copy)
    local v45 = reached(p43, p44);
    local v46 = {};

    for i in pairs(p43.supported) do
        if not v45[i] and p44(i) then
            table.insert(v46, i);
        end;
    end;

    table.sort(v46);

    return v46;
end;

return u5;