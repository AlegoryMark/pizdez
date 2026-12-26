-- ModuleScript: SharedNamespace
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/SharedNamespace

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    DefaultName = "vfx",
    Attribute = "VoidEmitterApi"
};

for i in ("and break continue do else elseif end false for function if in local nil not or repeat return then true until while"):gmatch("%S+") do
    u1[i] = true;
end;

local u3 = {
    emit = true,
    emitSelected = true,
    enable = true,
    disable = true,
    stop = true
};

function u2.Problem(p4) -- Line: 12
    -- upvalues: u1 (copy), u3 (copy)
    if type(p4) ~= "string" or p4 == "" then
        return "Type a name";
    end;

    if string.match(p4, "^%d") then
        return "Can\'t start with a number";
    end;

    if not string.match(p4, "^[%a_][%w_]*$") then
        return "Letters, numbers and _ only";
    end;

    if #p4 > 30 then
        return "Max 30 characters";
    end;

    if u1[p4] then
        return p4 .. " is a Lua keyword";
    end;

    if u3[p4] then
        return "shared." .. p4 .. " is taken";
    end;

    return nil;
end;

function u2.Name(p5) -- Line: 34
    -- upvalues: u2 (copy)
    if u2.Problem(p5) == nil then
        return p5;
    end;

    return u2.DefaultName;
end;

local function previousValue(p6, p7) -- Line: 41
    local v8 = p6.Previous[p7];
    local v9 = p6.PreviousOwners[p7];

    while v9 and (not v9.Active and v9.Values[p7] == v8) do
        v8 = v9.Previous[p7];
        v9 = v9.PreviousOwners[p7];
    end;

    return v8;
end;

function u2.Bind(p10, u11) -- Line: 51
    -- upvalues: previousValue (copy)
    local v12 = rawget(p10, "__VFXGodBinding");

    if v12 and v12.Active then
        local v13 = true;

        for i, v in u11 do
            if shared[i] ~= v then
                v13 = false;
                break;
            end;
        end;

        if v13 then
            return v12;
        end;

        v12.Release();
    end;

    local u14 = {
        Active = true,
        Previous = {},
        PreviousOwners = {},
        Values = u11
    };

    for i, v in u11 do
        local v15 = shared[i];
        u14.Previous[i] = v15;
        local v16;

        if type(v15) == "table" then
            v16 = rawget(v15, "__VFXGodBinding");
        else
            v16 = false;
        end;

        if type(v16) == "table" and v16.PreviousOwners then
            u14.PreviousOwners[i] = v16;
        end;

        shared[i] = v;
    end;

    p10.__VFXGodBinding = u14;

    function u14.Release() -- Line: 70
        -- upvalues: u14 (copy), u11 (copy), previousValue (ref)
        if not u14.Active then
            return;
        end;

        u14.Active = false;

        for i, v in u11 do
            if shared[i] == v then
                shared[i] = previousValue(u14, i);
            end;
        end;
    end;

    return u14;
end;

return u2;