-- ModuleScript: Shared
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Shared

-- Decompiled with Potassium's decompiler.

local v1 = {
    CONTINUE = table.freeze({}),
    Config = {
        Bench = true,
        MemoryCategories = true,
        PreloadEffects = false,
        PreloadGap = 0.05,
        SlowWarn = 0.008
    }
};
local Config = v1.Config;
local u2 = {};
local os_clock = os.clock;
local debug_profilebegin = debug.profilebegin;
local debug_profileend = debug.profileend;
local debug_setmemorycategory = debug.setmemorycategory;
local table_pack = table.pack;
local u3 = {};
local u4 = {};
u2.stats = u3;
u2.loads = u4;

local function record(p5, p6, p7, p8) -- Line: 37
    -- upvalues: u3 (copy), Config (copy)
    local v9 = u3[p5];

    if not v9 then
        v9 = {
            calls = 0,
            total = 0,
            max = 0,
            yields = 0
        };
        u3[p5] = v9;
    end;

    v9.calls = v9.calls + 1;
    v9.total = v9.total + p6;

    if v9.max < p6 then
        v9.max = p6;
    end;

    if p7 then
        v9.yields = v9.yields + 1;
    end;

    if p8 and (Config.SlowWarn > 0 and Config.SlowWarn < p6) then
        warn(string.format("[newreplication] %s took %.2f ms", p5, p6 * 1000));
    end;
end;

local function runner(p10, p11, p12, p13, p14, p15, p16) -- Line: 57
    -- upvalues: debug_setmemorycategory (copy), table_pack (copy)
    if p11 then
        debug_setmemorycategory(p11);
    end;

    p10.r = table_pack(p12(p13, p14, p15, p16));
    p10.done = true;
    local waiter = p10.waiter;

    if waiter then
        task.spawn(waiter);
    end;
end;

function u2.call(p17, p18, p19, p20, p21, p22, p23) -- Line: 72
    -- upvalues: Config (copy), debug_profilebegin (copy), os_clock (copy), runner (copy), debug_profileend (copy), record (copy)
    if not Config.MemoryCategories then
        p18 = nil;
    end;

    local v24 = {};
    local Bench = Config.Bench;

    if Bench then
        debug_profilebegin(p17);
    end;

    local v25 = os_clock();
    local task_spawn_ret = task.spawn(runner, v24, p18, p19, p20, p21, p22, p23);

    if Bench then
        debug_profileend();
        record(p17, os_clock() - v25, not v24.done, p19 ~= require);
    end;

    if not v24.done then
        if coroutine.status(task_spawn_ret) == "dead" then
            return nil;
        end;

        v24.waiter = coroutine.running();
        coroutine.yield();
    end;

    return v24.r;
end;

function u2.load(p26, p27) -- Line: 98
    -- upvalues: os_clock (copy), u2 (copy), u4 (copy)
    local v28 = gcinfo();
    local v29 = os_clock();
    local v30 = u2.call("NR load " .. p26.Name, p27 or "NR " .. p26.Name, require, p26);
    u4[p26.Name] = {
        time = os_clock() - v29,
        kb = gcinfo() - v28
    };

    if v30 then
        v30 = v30[1];
    end;

    return v30;
end;

local function byTotal(p31, p32) -- Line: 106
    return p31[2].total > p32[2].total;
end;

local function byKb(p33, p34) -- Line: 110
    return p33[2].kb > p34[2].kb;
end;

function u2.report(p35) -- Line: 114
    -- upvalues: u3 (copy), byTotal (copy), u4 (copy), byKb (copy)
    local v36 = {};

    for i, v in pairs(u3) do
        table.insert(v36, { i, v });
    end;

    table.sort(v36, byTotal);
    print("[newreplication] handlers by total synchronous time");

    for i = 1, math.min(p35 or 30, #v36) do
        local v37 = v36[i][2];
        print(string.format("%3d  %-44s calls %6d  total %9.2f ms  avg %7.3f ms  max %7.2f ms  yielded %d", i, v36[i][1], v37.calls, v37.total * 1000, v37.total / v37.calls * 1000, v37.max * 1000, v37.yields));
        local _ = i;
    end;

    local v38 = {};

    for i, v in pairs(u4) do
        table.insert(v38, { i, v });
    end;

    table.sort(v38, byKb);
    print("[newreplication] module loads by Lua heap growth");

    for i, v in ipairs(v38) do
        print(string.format("%3d  %-36s %9.1f KB  %8.2f ms", i, v[1], v[2].kb, v[2].time * 1000));
    end;

    print(string.format("[newreplication] Lua heap now %.1f MB", gcinfo() / 1024));
end;

function u2.reset() -- Line: 139
    -- upvalues: u3 (copy)
    table.clear(u3);
end;

game.Players.LocalPlayer.Chatted:Connect(function(p39) -- Line: 143, Name: onChatted
    -- upvalues: u2 (copy)
    if p39 == "/nrbench" then
        u2.report();

        return;
    end;

    if p39 == "/nrbench reset" then
        u2.reset();
        print("[newreplication] bench stats reset");
    end;
end);
local BindableFunction = Instance.new("BindableFunction");
BindableFunction.Name = "BenchQuery";

function BindableFunction.OnInvoke() -- Line: 154
    -- upvalues: u3 (copy), u4 (copy)
    local v40 = {
        handlers = {},
        loads = {},
        heapkb = gcinfo()
    };

    for i, v in pairs(u3) do
        v40.handlers[i] = {
            v.calls,
            v.total,
            v.max,
            v.yields
        };
    end;

    for i, v in pairs(u4) do
        v40.loads[i] = { v.time, v.kb };
    end;

    return v40;
end;

BindableFunction.Parent = script;
shared.NRBench = u2;
v1.Bench = u2;
local u41 = setmetatable({}, {
    __mode = "k"
});

function v1.waterPlaneTop(p42) -- Line: 178
    -- upvalues: u41 (copy)
    for _, v in game:GetService("CollectionService"):GetTagged("WaterPlane") do
        local Children = v:GetChildren();
        local v43 = u41[v];

        if not v43 or v43.n ~= #Children then
            v43 = {
                n = #Children
            };

            for _, v2 in ipairs(Children) do
                if v2:IsA("BasePart") then
                    local Position = v2.Position;
                    local Size = v2.Size;
                    table.insert(v43, {
                        Position.X - Size.X / 2,
                        Position.X + Size.X / 2,
                        Position.Z - Size.Z / 2,
                        Position.Z + Size.Z / 2,
                        Position.Y + Size.Y / 2
                    });
                end;
            end;

            u41[v] = v43;
        end;

        local X = p42.X;
        local Z = p42.Z;
        local Y = p42.Y;

        for _, v2 in ipairs(v43) do
            if v2[1] <= X and (X <= v2[2] and (v2[3] <= Z and Z <= v2[4])) then
                if Y <= v2[5] + 0.6 and v2[5] - 40 <= Y then
                    return v2[5];
                end;

                return nil;
            end;
        end;
    end;

    return nil;
end;

return v1;