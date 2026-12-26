-- ModuleScript: ObjectCache
-- Path: ReplicatedStorage/Resources/EmitModule/obj/ObjectCache

-- Decompiled with Potassium's decompiler.

local u1 = require("../mod/utility");
local u2 = {};
u2.__index = u2;

local function reconcile(p3, p4) -- Line: 39
    for i, v in p4 do
        if p3[i] == nil then
            p3[i] = v;
        end;
    end;

    return p3;
end;

local u5 = {};
local u6 = {};
local u7 = false;
local coroutine_create_ret = coroutine.create(function() -- Line: 56
    -- upvalues: u5 (copy), u6 (copy), u7 (ref)
    while true do
        workspace:BulkMoveTo(u5, u6, Enum.BulkMoveMode.FireCFrameChanged);
        table.clear(u5);
        table.clear(u6);
        u7 = false;
        coroutine.yield();
    end;
end);

function u2.new(p8: userdata, p9: userdata?, p10: table?) -- Line: 69
    -- upvalues: u2 (copy)
    local u11 = setmetatable({}, u2);
    u11.ref = p8;
    u11.parent = p9;
    u11.amount = 0;
    u11.restore_amount = 0;
    local v12 = p10 or {};

    for i, v in {
        size = 100,
        excess_lifetime = 30
    } do
        if v12[i] == nil then
            v12[i] = v;
        end;
    end;

    u11.params = v12;
    u11.scope = { p8, p9 };
    u11.unused = table.create(u11.params.size);
    u11.item_map = {};
    u11.part_mode = p8:IsA("BasePart");

    for i = 1, u11.params.size do
        u11:_add();
        local _ = i;
    end;

    table.insert(u11.scope, task.spawn(function() -- Line: 95
        -- upvalues: u11 (copy)
        while true do
            repeat
                if not task.wait(15) then
                    return;
                end;

                if u11.restore_amount > 0 then
                    for i = 1, u11.restore_amount do
                        u11:_add();
                        local v13 = u11;
                        v13.restore_amount = v13.restore_amount - 1;
                        local _ = i;
                    end;
                end;
            until u11.amount > u11.params.size;

            local v14 = 0;

            for i = 1, #u11.unused do
                if u11.amount <= u11.params.size then
                    break;
                end;

                local v15 = i - v14;
                local v16 = u11.unused[v15];
                local v17;

                if v16.dependents == 0 and os.clock() - v16.added <= u11.params.excess_lifetime then
                    v16:destroy();
                    table.remove(u11.unused, v15);
                    u11.item_map[v16.key] = nil;
                    local v18 = u11;
                    v18.amount = v18.amount - 1;
                    v14 = v14 + 1;
                    v17 = i;
                else
                    v17 = i;
                end;
            end;
        end;
    end));

    return u11;
end;

function u2._add(u19: any, p20: any, p21: boolean?) -- Line: 139
    local u22 = u19.ref:Clone();
    u22.Archivable = false;
    u22.Parent = u19.parent;
    local u23 = {
        dependents = 1,
        key = p20,
        value = u22,
        added = os.clock()
    };
    local u24 = false;

    function u23.destroy(p25) -- Line: 154
        -- upvalues: u24 (ref), u22 (copy)
        u24 = true;
        u22:Destroy();
    end;

    u19.amount = u19.amount + 1;
    u22.Destroying:Connect(function() -- Line: 161
        -- upvalues: u24 (ref), u19 (copy), u23 (copy)
        if u24 then
            return;
        end;

        local table_find_ret = table.find(u19.unused, u23);

        if table_find_ret then
            table.remove(u19.unused, table_find_ret);
        end;

        if u23.key then
            u19.item_map[u23.key] = nil;
        end;

        local v26 = u19;
        v26.amount = v26.amount - 1;
        local v27 = u19;
        v27.restore_amount = v27.restore_amount + 1;
    end);

    if p20 then
        u19.item_map[p20] = u23;
    end;

    if not p21 then
        table.insert(u19.unused, u23);
    end;

    return u23;
end;

function u2.has(p28, p29) -- Line: 191
    return p28.item_map[p29] and true or false;
end;

function u2.peek(p30, p31) -- Line: 195
    return p30.item_map[p31];
end;

function u2.get(p32, p33) -- Line: 199
    -- upvalues: u5 (copy), u6 (copy), u7 (ref), coroutine_create_ret (copy)
    if p32:has(p33) then
        local v34 = p32:peek(p33);

        if v34 then
            v34.dependents = v34.dependents + 1;
        end;

        return v34.value;
    end;

    local table_remove_ret = table.remove(p32.unused);

    if table_remove_ret then
        table_remove_ret.key = p33;
        table_remove_ret.added = os.clock();
        p32.item_map[p33] = table_remove_ret;
    else
        table_remove_ret = p32:_add(p33, true);
    end;

    if p32.part_mode then
        return setmetatable({
            _getReal = function() -- Line: 251, Name: _getReal
                -- upvalues: table_remove_ret (ref)
                return table_remove_ret.value;
            end
        }, {
            __newindex = function(p35, p36, p37) -- Line: 224, Name: __newindex
                -- upvalues: u5 (ref), table_remove_ret (ref), u6 (ref), u7 (ref), coroutine_create_ret (ref)
                if p36 == "CFrame" then
                    table.insert(u5, table_remove_ret.value);
                    table.insert(u6, p37);

                    if not u7 then
                        u7 = true;
                        task.defer(coroutine_create_ret);
                    end;
                else
                    table_remove_ret.value[p36] = p37;
                end;
            end,

            __index = function(p38, p39) -- Line: 238, Name: __index
                -- upvalues: table_remove_ret (ref)
                local u40 = table_remove_ret.value[p39];

                return typeof(u40) == "function" and function(p41, ...) -- Line: 242
                    -- upvalues: u40 (copy), table_remove_ret (ref)
                    return u40(table_remove_ret.value, ...);
                end or u40;
            end
        });
    end;

    return table_remove_ret.value;
end;

function u2.free(p42, p43) -- Line: 260
    local v44 = p42.item_map[p43];

    if not v44 then
        return;
    end;

    v44.dependents = math.max(v44.dependents - 1, 0);

    if v44.dependents == 0 then
        v44.added = os.clock();

        if p42.params.on_free then
            task.spawn(p42.params.on_free, v44);
        end;

        table.insert(p42.unused, v44);
    end;
end;

function u2.destroy(p45) -- Line: 280
    -- upvalues: u1 (copy)
    u1.cleanupScope(p45.scope);

    for _, v in p45.item_map do
        v.value:Destroy();
    end;

    table.clear(p45.unused);
    table.clear(p45.item_map);
end;

return u2;