-- ModuleScript: Threads
-- Path: ReplicatedStorage/Resources/Threads

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};

function v1.Run(p3, u4, u5, ...) -- Line: 14
    -- upvalues: u2 (copy)
    assert(u4 ~= nil, "ThreadManager: Key cannot be nil");
    local v6 = type(u5) == "function";
    assert(v6, "ThreadManager: Callback must be a function");

    if not u2[u4] then
        u2[u4] = {};
    end;

    local u7 = nil;
    u7 = coroutine.create(function(...) -- Line: 25
        -- upvalues: u5 (copy), u2 (ref), u4 (copy), u7 (ref)
        u5(...);

        if u2[u4] and u2[u4][u7] then
            u2[u4][u7] = nil;

            if next(u2[u4]) == nil then
                u2[u4] = nil;
            end;
        end;
    end);
    u2[u4][u7] = true;
    task.spawn(u7, table.unpack({ ... }));

    return u7;
end;

function v1.CancelKey(p8, p9) -- Line: 39
    -- upvalues: u2 (copy)
    local v10 = u2[p9];

    if v10 then
        for i in pairs(v10) do
            if coroutine.status(i) ~= "dead" then
                pcall(task.cancel, i);
            end;
        end;

        u2[p9] = nil;
    end;
end;

function v1.CancelThread(p11, p12) -- Line: 50
    -- upvalues: u2 (copy)
    if typeof(p12) ~= "thread" then
        return;
    end;

    if coroutine.status(p12) ~= "dead" then
        pcall(task.cancel, p12);
    end;

    for i, v in pairs(u2) do
        if v[p12] then
            v[p12] = nil;

            if next(v) == nil then
                u2[i] = nil;

                return;
            end;

            break;
        end;
    end;
end;

function v1.CancelAll(p13) -- Line: 68
    -- upvalues: u2 (copy)
    for i, v in pairs(u2) do
        for i2 in pairs(v) do
            if coroutine.status(i2) ~= "dead" then
                pcall(task.cancel, i2);
            end;
        end;

        u2[i] = nil;
    end;
end;

function v1.Count(p14, p15) -- Line: 78
    -- upvalues: u2 (copy)
    local v16 = 0;

    if u2[p15] then
        for _ in pairs(u2[p15]) do
            v16 = v16 + 1;
        end;
    end;

    return v16;
end;

return v1;