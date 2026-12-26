-- ModuleScript: Pool
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Pool

-- Decompiled with Potassium's decompiler.

local PoolHide = require(script.Parent.PoolHide);
local VisualHost = require(script.Parent.VisualHost);
local AtRest = require(script.Parent.AtRest);
local Log = require(script.Parent.Log);
local InstanceMap = require(script.Parent.InstanceMap);
local u1 = {};

local function _getPoolFolder() -- Line: 23
    -- upvalues: VisualHost (copy)
    return VisualHost.getPoolFolder();
end;

u1._pools = {};
u1._totalSize = 0;
u1._lastSweepAt = 0;
u1._lastReportAt = 0;
u1._releaseGen = setmetatable({}, {
    __mode = "k"
});
u1.MAX_POOL_TOTAL = 2048;
u1.TTL = 5;
u1.SWEEP_INTERVAL = 2;
u1.REPORT_INTERVAL = 0;
u1.MIN_CAP = 8;
u1.CAP_SAFETY = 1.25;

local function estimateCap(p2) -- Line: 40
    -- upvalues: u1 (copy)
    local v3 = math.max(p2 or 0, 0) * u1.TTL * u1.CAP_SAFETY;

    return math.ceil(v3) + u1.MIN_CAP;
end;

local function getOrInitPool(p4) -- Line: 45
    -- upvalues: u1 (copy)
    local v5 = u1._pools[p4];

    if v5 then
        return v5;
    end;

    local v6 = {
        peakSize = 0,
        hits = 0,
        misses = 0,
        evictions = 0,
        entries = {},
        gen = p4:GetAttribute("_PoolGen") or 0,
        cap = u1.MIN_CAP
    };
    u1._pools[p4] = v6;

    return v6;
end;

function u1.dropCloneMap(p7) -- Line: 59
    -- upvalues: u1 (copy)
    if p7 then
        u1._cloneMaps:set(p7, nil);
    end;
end;

function u1.cloneMapOf(p8) -- Line: 63
    -- upvalues: u1 (copy)
    return u1._cloneMaps:get(p8);
end;

local function destroyEntry(u9) -- Line: 67
    -- upvalues: u1 (copy)
    if u9 and u9.instance then
        u1.dropCloneMap(u9.instance);
        pcall(function() -- Line: 70
            -- upvalues: u9 (copy)
            u9.instance:Destroy();
        end);
    end;
end;

local function discardAllEntries(p10) -- Line: 74
    -- upvalues: u1 (copy)
    for i = 1, #p10.entries do
        local u11 = p10.entries[i];
        local v12;

        if u11 and u11.instance then
            u1.dropCloneMap(u11.instance);
            pcall(function() -- Line: 70
                -- upvalues: u11 (copy)
                u11.instance:Destroy();
            end);
            v12 = i;
        else
            v12 = i;
        end;
    end;

    u1._totalSize = math.max(0, u1._totalSize - #p10.entries);
    p10.entries = {};
end;

function u1.acquire(p13, p14) -- Line: 80
    -- upvalues: getOrInitPool (copy), discardAllEntries (copy), u1 (copy), PoolHide (copy)
    if not p13 then
        return nil;
    end;

    local v15 = getOrInitPool(p13);
    local v16 = p13:GetAttribute("_PoolGen") or 0;

    if v16 ~= v15.gen then
        discardAllEntries(v15);
        v15.gen = v16;
    end;

    while #v15.entries > 0 do
        local table_remove_ret = table.remove(v15.entries);
        u1._totalSize = math.max(0, u1._totalSize - 1);
        local instance = table_remove_ret.instance;

        if instance and instance.Parent then
            PoolHide.show(instance, p14);
            v15.hits = v15.hits + 1;

            return instance;
        end;
    end;

    v15.misses = v15.misses + 1;

    return nil;
end;

function u1.release(u17, p18, p19, p20) -- Line: 102
    -- upvalues: getOrInitPool (copy), u1 (copy), PoolHide (copy), VisualHost (copy)
    if not (u17 and p18) then
        return;
    end;

    if not u17.Parent then
        return;
    end;

    local v21 = getOrInitPool(p18);

    if p20 then
        local v22 = math.max(p20 or 0, 0) * u1.TTL * u1.CAP_SAFETY;
        v21.cap = math.ceil(v22) + u1.MIN_CAP;
    end;

    if u1._totalSize >= u1.MAX_POOL_TOTAL then
        u1.dropCloneMap(u17);
        pcall(function() -- Line: 109
            -- upvalues: u17 (copy)
            u17:Destroy();
        end);

        return;
    end;

    while #v21.entries >= v21.cap do
        local table_remove_ret = table.remove(v21.entries, 1);
        u1._totalSize = math.max(0, u1._totalSize - 1);

        if table_remove_ret and table_remove_ret.instance then
            u1.dropCloneMap(table_remove_ret.instance);
            pcall(function() -- Line: 70
                -- upvalues: table_remove_ret (copy)
                table_remove_ret.instance:Destroy();
            end);
        end;

        v21.evictions = v21.evictions + 1;
    end;

    PoolHide.hide(u17, p19);
    u1._releaseGen[u17] = (u1._releaseGen[u17] or 0) + 1;
    pcall(function() -- Line: 120
        -- upvalues: u17 (copy), VisualHost (ref)
        u17.Parent = VisualHost.getPoolFolder();
    end);
    v21.entries[#v21.entries + 1] = {
        instance = u17,
        pooledAt = os.clock()
    };
    local v23 = u1;
    v23._totalSize = v23._totalSize + 1;

    if #v21.entries > v21.peakSize then
        v21.peakSize = #v21.entries;
    end;
end;

function u1.linkGen(p24) -- Line: 126
    -- upvalues: u1 (copy)
    return u1._releaseGen[p24] or 0;
end;

function u1.tickSweep(p25) -- Line: 130
    -- upvalues: u1 (copy)
    if p25 - u1._lastSweepAt < u1.SWEEP_INTERVAL then
        return;
    end;

    u1._lastSweepAt = p25;
    local v26 = 64;
    local v27 = nil;

    for i, v in pairs(u1._pools) do
        local v28 = i;
        local v29 = v;
        local v30 = 1;

        while v30 <= #v29.entries and v26 > 0 do
            local u31 = v29.entries[v30];
            local instance = u31.instance;

            if p25 - u31.pooledAt > u1.TTL and true or not (instance and instance.Parent) then
                if u31 and u31.instance then
                    u1.dropCloneMap(u31.instance);
                    pcall(function() -- Line: 70
                        -- upvalues: u31 (copy)
                        u31.instance:Destroy();
                    end);
                end;

                local v32 = #v29.entries;

                if v30 < v32 then
                    v29.entries[v30] = v29.entries[v32];
                end;

                v29.entries[v32] = nil;
                u1._totalSize = math.max(0, u1._totalSize - 1);
                v29.evictions = v29.evictions + 1;
                v26 = v26 - 1;
            else
                v30 = v30 + 1;
            end;
        end;

        if #v29.entries == 0 and not (v28 and v28.Parent) then
            v27 = v27 or {};
            v27[#v27 + 1] = v28;
        end;
    end;

    if v27 then
        for _, v in ipairs(v27) do
            u1._pools[v] = nil;
        end;
    end;
end;

function u1.bumpGen(u33) -- Line: 165
    if not u33 then
        return;
    end;

    local u34 = u33:GetAttribute("_PoolGen") or 0;
    pcall(function() -- Line: 168
        -- upvalues: u33 (copy), u34 (copy)
        u33:SetAttribute("_PoolGen", u34 + 1);
    end);
end;

function u1.flushSource(p35) -- Line: 171
    -- upvalues: u1 (copy), discardAllEntries (copy)
    local v36 = u1._pools[p35];

    if not v36 then
        return;
    end;

    discardAllEntries(v36);
    u1._pools[p35] = nil;
end;

function u1.flushAll() -- Line: 178
    -- upvalues: u1 (copy), discardAllEntries (copy)
    for _, v in pairs(u1._pools) do
        discardAllEntries(v);
    end;

    u1._pools = {};
    u1._totalSize = 0;
    u1._cloneMaps:clear();
end;

function u1.tickReport(p37) -- Line: 187
    -- upvalues: u1 (copy), Log (copy)
    if u1.REPORT_INTERVAL <= 0 then
        return;
    end;

    if p37 - u1._lastReportAt < u1.REPORT_INTERVAL then
        return;
    end;

    u1._lastReportAt = p37;
    local v38 = 0;
    local v39 = 0;
    local v40 = 0;
    local v41 = 0;
    local v42 = 0;
    local v43 = 0;

    for _ in pairs(u1._pools) do
        v38 = v38 + 1;
    end;

    for _, v in pairs(u1._pools) do
        v39 = v39 + #v.entries;
        v40 = v40 + v.hits;
        v41 = v41 + v.misses;
        v42 = v42 + v.evictions;

        if v43 < v.peakSize then
            v43 = v.peakSize;
        end;
    end;

    Log.print(string.format("[Part-Icles Pool] sources=%d entries=%d/%d peak=%d hits=%d misses=%d (%.1f%% hit) evictions=%d", v38, v39, u1.MAX_POOL_TOTAL, v43, v40, v41, v40 + v41 > 0 and (v40 / (v40 + v41) * 100 or 0) or 0, v42));
end;

function u1.acquireOrClone(p44, p45, p46) -- Line: 207
    -- upvalues: u1 (copy)
    local v47;

    if p46 == false then
        v47 = p44:Clone();
    else
        v47 = u1.acquire(p44, p45) or p44:Clone();
    end;

    v47:SetAttribute("_PartIcleEmit", true);

    return v47;
end;

local u48 = { "Attachment0", "Attachment1" };
local u49 = setmetatable({}, {
    __mode = "k"
});

local function copyBare(p50, p51, p52) -- Line: 222
    -- upvalues: AtRest (copy), copyBare (copy), u48 (copy), u49 (copy)
    local v53 = p51 or {};
    local Instance_fromExisting_ret = Instance.fromExisting(p50);
    AtRest.wakeCopy(Instance_fromExisting_ret);
    v53[p50] = Instance_fromExisting_ret;

    for _, child in ipairs(p50:GetChildren()) do
        if not (child:GetAttribute("Transformed") or child:GetAttribute("_PartIcleEmit")) then
            copyBare(child, v53, false).Parent = Instance_fromExisting_ret;
        end;
    end;

    if p52 == nil or p52 then
        local v54 = nil;

        for i, v in pairs(v53) do
            if i:IsA("Trail") or i:IsA("Beam") then
                local v55 = v;
                local v56 = i;

                for _, v2 in ipairs(u48) do
                    local v57 = v56[v2];

                    if v57 and v53[v57] then
                        v55[v2] = v53[v57];
                    elseif v57 and v57:GetAttribute("Transformed") then
                        v54 = v54 or {};
                        table.insert(v54, {
                            clone = v55,
                            property = v2,
                            source = v57
                        });
                    end;
                end;
            elseif i:IsA("Model") and i.PrimaryPart then
                v.PrimaryPart = v53[i.PrimaryPart];
            end;
        end;

        u49[v53] = v54;
    end;

    return Instance_fromExisting_ret, v53;
end;

u1.copyBare = copyBare;

function u1.registerEmitted(p58, p59, p60) -- Line: 255
    -- upvalues: u49 (copy)
    rawset(p58, p59, p60);
    local v61 = u49[p58];

    if not v61 then
        return;
    end;

    for _, v in ipairs(v61) do
        if v.source == p59 then
            v.clone[v.property] = p60;
        end;
    end;
end;

local function resetLateEnds(p62) -- Line: 264
    -- upvalues: u49 (copy)
    local v63 = u49[p62];

    if not v63 then
        return;
    end;

    for _, v in ipairs(v63) do
        v.clone[v.property] = v.source;
        rawset(p62, v.source, nil);
    end;
end;

u1._cloneMaps = InstanceMap.new();

function u1.acquireOrCopyBare(p64, p65, p66) -- Line: 275
    -- upvalues: copyBare (copy), u1 (copy), resetLateEnds (copy)
    local v67, v68;

    if p66 == false then
        v67, v68 = copyBare(p64);
    else
        v67 = u1.acquire(p64, p65);

        if v67 then
            v68 = u1._cloneMaps:get(v67);

            if v68 then
                resetLateEnds(v68);
            end;
        else
            v67, v68 = copyBare(p64);
        end;
    end;

    if v68 then
        u1._cloneMaps:set(v67, v68);
    end;

    v67:SetAttribute("_PartIcleEmit", true);

    return v67;
end;

function u1.restoreTrails(u69, u70) -- Line: 293
    -- upvalues: PoolHide (copy)
    task.delay(0, function() -- Line: 294
        -- upvalues: u69 (copy), PoolHide (ref), u70 (copy)
        if not (u69 and u69.Parent) then
            return;
        end;

        PoolHide.restoreTrails(u69, u70);
    end);
end;

function u1.tick(p71) -- Line: 300
    -- upvalues: u1 (copy)
    u1.tickSweep(p71);
    u1.tickReport(p71);
end;

function u1.stats() -- Line: 305
    -- upvalues: u1 (copy)
    local v72 = {
        totalSize = u1._totalSize,
        sources = {}
    };

    for i, v in pairs(u1._pools) do
        v72.sources[i] = {
            size = #v.entries,
            peakSize = v.peakSize,
            cap = v.cap,
            gen = v.gen,
            hits = v.hits,
            misses = v.misses,
            evictions = v.evictions
        };
    end;

    return v72;
end;

return u1;