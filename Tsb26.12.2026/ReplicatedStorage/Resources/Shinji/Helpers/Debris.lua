-- ModuleScript: Debris
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Debris

-- Decompiled with Potassium's decompiler.

local v1 = {};

local function Clean(p2: userdata) -- Line: 5
    if p2 and p2.Parent then
        p2:Destroy();
    end;
end;

local function CleanList(p3: table) -- Line: 11
    for _, v in p3 do
        if v and v.Parent then
            v:Destroy();
        end;
    end;
end;

function v1.AddItem(p4: userdata, p5: number?) -- Line: 17
    -- upvalues: Clean (copy)
    if not (p4 and p4.Parent) then
        return;
    end;

    local v6 = (typeof(p5) ~= "number" or p5 ~= p5) and 4.5 or p5;

    if v6 <= 0 then
        if p4 and p4.Parent then
            p4:Destroy();
        end;

        return;
    end;

    task.delay(v6, Clean, p4);
end;

function v1.AddList(p7: table, p8: number?) -- Line: 34
    -- upvalues: CleanList (copy)
    if typeof(p7) ~= "table" or #p7 <= 0 then
        return;
    end;

    local v9 = (typeof(p8) ~= "number" or p8 ~= p8) and 4.5 or p8;
    local table_create_ret = table.create(#p7);

    for i, v in p7 do
        table_create_ret[i] = v;
    end;

    if v9 <= 0 then
        for _, v in table_create_ret do
            if v and v.Parent then
                v:Destroy();
            end;
        end;

        return;
    end;

    task.delay(v9, CleanList, table_create_ret);
end;

return table.freeze(v1);