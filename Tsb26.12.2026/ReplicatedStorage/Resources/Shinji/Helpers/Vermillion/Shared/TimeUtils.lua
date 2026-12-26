-- ModuleScript: TimeUtils
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Shared/TimeUtils

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local MoveBatch = require(script.Parent:WaitForChild("MoveBatch"));
local u1 = {};
local u2 = {};
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = 0;
local u7 = nil;
local u8 = {};

local function Pump(p9: number) -- Line: 31
    -- upvalues: u6 (ref), u4 (copy), u3 (copy), u2 (copy), u5 (copy), u8 (copy), MoveBatch (copy), u7 (ref)
    local v10 = u6;

    if v10 == 0 then
        return;
    end;

    local v11 = 1;

    for i = 1, v10 do
        local v12 = u4[i];

        if not v12 then
            local v13 = u3[i] + p9;
            u3[i] = v13;
            local v14 = u2[i];
            local v15 = nil;

            if u5[i] then
                local success, result = pcall(v14, p9, v13);

                if success then
                    v15 = result;
                else
                    warn((`[Vermillion.TimeUtils] schedule error: {tostring(result)}`));
                    v12 = true;
                end;
            else
                v15 = v14(p9, v13);
            end;

            v12 = v15 == false and true or v12;
        end;

        local v16;

        if v12 then
            u4[i] = true;
            v16 = i;
        else
            if v11 ~= i then
                u2[v11] = u2[i];
                u3[v11] = u3[i];
                u4[v11] = u4[i];
                u5[v11] = u5[i];
                u8[v11] = u8[i];
                u8[v11].Slot = v11;
            end;

            v11 = v11 + 1;
            v16 = i;
        end;
    end;

    local v17 = #u2;

    if v10 < v17 then
        for i = 1, v17 - v10 do
            local v18 = v10 + i;

            if v18 ~= v11 then
                u2[v11] = u2[v18];
                u3[v11] = u3[v18];
                u4[v11] = u4[v18];
                u5[v11] = u5[v18];
                u8[v11] = u8[v18];
                u8[v11].Slot = v11;
            end;

            v11 = v11 + 1;
            local _ = i;
        end;
    end;

    local v19 = v11 - 1;

    for i = #u2, v19 + 1, -1 do
        u2[i] = nil;
        u3[i] = nil;
        u4[i] = nil;
        u5[i] = nil;
        u8[i] = nil;
        local _ = i;
    end;

    u6 = v19;
    MoveBatch.Flush();

    if u6 == 0 then
        local v20 = u7;
        u7 = nil;

        if v20 then
            v20:Disconnect();
        end;
    end;
end;

local function EnsureConnection() -- Line: 106
    -- upvalues: u7 (ref), RunService (copy), Pump (copy)
    if u7 then
        return;
    end;

    u7 = RunService.Heartbeat:Connect(Pump);
    Pump(0);
end;

local function ScheduleInternal(p21: function, p22: boolean) -- Line: 112
    -- upvalues: u6 (ref), u2 (copy), u3 (copy), u4 (copy), u5 (copy), u8 (copy), u7 (ref), RunService (copy), Pump (copy)
    local v23 = type(p21) == "function";
    assert(v23, "Schedule requires a function");
    u6 = u6 + 1;
    local v24 = u6;
    u2[v24] = p21;
    u3[v24] = 0;
    u4[v24] = false;
    u5[v24] = p22;
    local u25 = {
        Slot = v24
    };
    u8[v24] = u25;

    if not u7 then
        u7 = RunService.Heartbeat:Connect(Pump);
        Pump(0);
    end;

    return {
        Cancel = function(p26) -- Line: 126, Name: Cancel
            -- upvalues: u25 (copy), u8 (ref), u4 (ref)
            local Slot = u25.Slot;

            if u8[Slot] == u25 then
                u4[Slot] = true;
            end;
        end,

        IsAlive = function(p27) -- Line: 132, Name: IsAlive
            -- upvalues: u25 (copy), u8 (ref), u4 (ref)
            local Slot = u25.Slot;
            local v28;

            if u8[Slot] == u25 then
                v28 = not u4[Slot];
            else
                v28 = false;
            end;

            return v28;
        end
    };
end;

function u1.Schedule(p29: function) -- Line: 139
    -- upvalues: ScheduleInternal (copy)
    return ScheduleInternal(p29, true);
end;

function u1.ScheduleHot(p30: function) -- Line: 143
    -- upvalues: ScheduleInternal (copy)
    return ScheduleInternal(p30, false);
end;

function u1.ActiveCount() -- Line: 147
    -- upvalues: u6 (ref), u4 (copy)
    local v31 = 0;

    for i = 1, u6 do
        local v32;

        if u4[i] then
            v32 = i;
        else
            v31 = v31 + 1;
            v32 = i;
        end;
    end;

    return v31;
end;

function u1.ClearAll() -- Line: 155
    -- upvalues: u6 (ref), u4 (copy)
    for i = 1, u6 do
        u4[i] = true;
        local _ = i;
    end;
end;

function u1.Delay(u33: number, u34: function) -- Line: 159
    -- upvalues: u1 (copy)
    local v35;

    if type(u33) == "number" then
        v35 = u33 >= 0;
    else
        v35 = false;
    end;

    assert(v35, "Delay requires non-negative seconds");
    local v36 = type(u34) == "function";
    assert(v36, "Delay requires a function");

    return u1.Schedule(function(p37, p38) -- Line: 162
        -- upvalues: u33 (copy), u34 (copy)
        if u33 > p38 then
            return nil;
        end;

        task.spawn(u34);

        return false;
    end);
end;

function u1.Loop(u39: number, u40: function) -- Line: 171
    -- upvalues: u1 (copy)
    local v41;

    if type(u39) == "number" then
        v41 = u39 > 0;
    else
        v41 = false;
    end;

    assert(v41, "Loop requires positive interval");
    local u42 = u39;
    local u43 = 0;

    return u1.ScheduleHot(function(p44, p45) -- Line: 175
        -- upvalues: u42 (ref), u43 (ref), u39 (copy), u40 (copy)
        while u42 <= p45 do
            u43 = u43 + 1;
            u42 = u42 + u39;
            local success, result = pcall(u40, u43);

            if not success then
                warn((`[Vermillion.TimeUtils] Loop error: {tostring(result)}`));

                return false;
            end;

            if result == false then
                return false;
            end;
        end;

        return nil;
    end);
end;

function u1.Tween(u46: number, u47: function) -- Line: 190
    -- upvalues: u1 (copy)
    local v48;

    if type(u46) == "number" then
        v48 = u46 > 0;
    else
        v48 = false;
    end;

    assert(v48, "Tween requires positive duration");

    return u1.ScheduleHot(function(p49, p50) -- Line: 192
        -- upvalues: u46 (copy), u47 (copy)
        local math_clamp_ret = math.clamp(p50 / u46, 0, 1);
        local success, result = pcall(u47, math_clamp_ret);

        if success then
            if math_clamp_ret >= 1 then
                return false;
            end;

            return nil;
        end;

        warn((`[Vermillion.TimeUtils] Tween error: {tostring(result)}`));

        return false;
    end);
end;

function u1.Throttle(u51: number, u52: function) -- Line: 204
    local v53;

    if type(u51) == "number" then
        v53 = u51 >= 0;
    else
        v53 = false;
    end;

    assert(v53, "Throttle requires non-negative seconds");
    local u54 = (-1 / 0);

    return function(...) -- Line: 207
        -- upvalues: u54 (ref), u51 (copy), u52 (copy)
        local os_clock_ret = os.clock();

        if os_clock_ret - u54 < u51 then
            return;
        end;

        u54 = os_clock_ret;
        u52(...);
    end;
end;

function u1.Debounce(u55: number, u56: function) -- Line: 215
    local v57;

    if type(u55) == "number" then
        v57 = u55 >= 0;
    else
        v57 = false;
    end;

    assert(v57, "Debounce requires non-negative seconds");
    local u58 = nil;

    return function(...) -- Line: 218
        -- upvalues: u58 (ref), u55 (copy), u56 (copy)
        if u58 then
            pcall(task.cancel, u58);
        end;

        local table_pack_ret = table.pack(...);
        u58 = task.delay(u55, function() -- Line: 223
            -- upvalues: u58 (ref), u56 (ref), table_pack_ret (copy)
            u58 = nil;
            u56(table.unpack(table_pack_ret, 1, table_pack_ret.n));
        end);
    end;
end;

function u1.WaitForCondition(p59: function, p60: number?) -- Line: 230
    local v61 = type(p59) == "function";
    assert(v61, "WaitForCondition requires a function");
    local v62;

    if p60 then
        v62 = os.clock() + p60;
    else
        v62 = (1 / 0);
    end;

    while not p59() do
        if v62 <= os.clock() then
            return false;
        end;

        task.wait();
    end;

    return true;
end;

local u63 = {};
u63.__index = u63;

function u63.Start(p64) -- Line: 243
    if p64._Running then
        return p64;
    end;

    p64._Running = true;
    p64._StartedAt = os.clock();
    p64._LapAt = p64._StartedAt;

    return p64;
end;

function u63.Stop(p65) -- Line: 251
    if not p65._Running then
        return p65._Accumulated;
    end;

    p65._Accumulated = p65._Accumulated + (os.clock() - p65._StartedAt);
    p65._Running = false;

    return p65._Accumulated;
end;

function u63.Reset(p66) -- Line: 258
    p66._Accumulated = 0;
    p66._StartedAt = os.clock();
    p66._LapAt = p66._StartedAt;

    return p66;
end;

function u63.Lap(p67) -- Line: 265
    local os_clock_ret = os.clock();
    local v68 = os_clock_ret - p67._LapAt;
    p67._LapAt = os_clock_ret;

    return v68;
end;

function u63.Elapsed(p69) -- Line: 272
    if p69._Running then
        return p69._Accumulated + (os.clock() - p69._StartedAt);
    end;

    return p69._Accumulated;
end;

function u63.IsRunning(p70) -- Line: 279
    return p70._Running;
end;

function u1.Stopwatch() -- Line: 283
    -- upvalues: u63 (copy)
    return setmetatable({
        _Running = false,
        _StartedAt = 0,
        _Accumulated = 0,
        _LapAt = 0
    }, u63);
end;

return u1;