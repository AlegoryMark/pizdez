-- ModuleScript: SharedNamespace
-- Path: ReplicatedStorage/Resources/VoidEmitter/SharedNamespace

-- Decompiled with Potassium's decompiler.

local v1 = {};

local function previousValue(p2, p3) -- Line: 4
    local v4 = p2.Previous[p3];
    local v5 = p2.PreviousOwners[p3];

    while v5 and (not v5.Active and v5.Values[p3] == v4) do
        v4 = v5.Previous[p3];
        v5 = v5.PreviousOwners[p3];
    end;

    return v4;
end;

function v1.Bind(p6, u7) -- Line: 14
    -- upvalues: previousValue (copy)
    local v8 = rawget(p6, "__VFXGodBinding");

    if v8 and v8.Active then
        local v9 = true;

        for i, v in u7 do
            if shared[i] ~= v then
                v9 = false;
                break;
            end;
        end;

        if v9 then
            return v8;
        end;

        v8.Release();
    end;

    local u10 = {
        Active = true,
        Previous = {},
        PreviousOwners = {},
        Values = u7
    };

    for i, v in u7 do
        local v11 = shared[i];
        u10.Previous[i] = v11;
        local v12;

        if type(v11) == "table" then
            v12 = rawget(v11, "__VFXGodBinding");
        else
            v12 = false;
        end;

        if type(v12) == "table" and v12.PreviousOwners then
            u10.PreviousOwners[i] = v12;
        end;

        shared[i] = v;
    end;

    p6.__VFXGodBinding = u10;

    function u10.Release() -- Line: 33
        -- upvalues: u10 (copy), u7 (copy), previousValue (ref)
        if not u10.Active then
            return;
        end;

        u10.Active = false;

        for i, v in u7 do
            if shared[i] == v then
                shared[i] = previousValue(u10, i);
            end;
        end;
    end;

    return u10;
end;

return v1;