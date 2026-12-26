-- ModuleScript: Pulse
-- Path: Players/Justice_Coder/PlayerGui/Ranked/LocalScript/Pulse

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local v1 = {};
local u2 = {};

local function now() -- Line: 23
    return os.clock();
end;

local function clamp(p3, p4, p5) -- Line: 28
    if p3 < p4 then
        return p4;
    end;

    if p5 < p3 then
        return p5;
    end;

    return p3;
end;

local function smoothPulse01(p6) -- Line: 35
    return 0.5 - math.cos(p6) * 0.5;
end;

local function isAlive(p7) -- Line: 39
    local v8;

    if typeof(p7) == "Instance" then
        v8 = p7.Parent ~= nil;
    else
        v8 = false;
    end;

    return v8;
end;

local u9 = {};

function v1.start(p10, p11) -- Line: 55
    -- upvalues: u2 (copy), u9 (copy), RunService (copy)
    local v12 = type(p10) == "table";
    assert(v12, "PulseTransparency.start expects a table of instances");
    local v13 = p11 or {};
    local v14 = v13.property or "ImageTransparency";
    local v15 = tonumber(v13.min) or 0;
    local v16 = v15 < 0 and 0 or (v15 > 1 and 1 or v15);
    local v17 = tonumber(v13.max) or 1;
    local v18 = v17 < 0 and 0 or (v17 > 1 and 1 or v17);

    if v18 >= v16 then
        local v19 = v16;
        v16 = v18;
        v18 = v19;
    end;

    local v20 = tonumber(v13.speed) or 1;
    local v21 = v13.perItemPhase == true;
    local v22 = tonumber(v13.phaseSpread) or 3.141592653589793;
    local v23 = v13.randomizeStart == true;
    local v24 = v13.syncGroup or "global";

    if u2[v24] == nil then
        u2[v24] = os.clock();
    end;

    local v25 = u2[v24];
    local v26 = {};

    for _, v in ipairs(p10) do
        local v27;

        if typeof(v) == "Instance" then
            v27 = v.Parent ~= nil;
        else
            v27 = false;
        end;

        if v27 and v[v14] ~= nil then
            table.insert(v26, v);
        end;
    end;

    if #v26 == 0 then
        warn(("PulseTransparency.start: no valid GUI objects with property \'%s\' were provided."):format(v14));

        return function() -- Line: 85
        end;
    end;

    local v28 = v23 and math.random() * 2 * 3.141592653589793 or 0;
    local table_create_ret = table.create(#v26, v28);

    if v21 and #v26 > 1 then
        for i = 1, #v26 do
            table_create_ret[i] = v28 + ((i - 1) / (#v26 - 1) - 0.5) * v22;
            local _ = i;
        end;
    end;

    local u29 = {
        alive = true,
        conn = nil,
        targets = v26,
        prop = v14,
        minT = v18,
        maxT = v16,
        speed = v20,
        phases = table_create_ret,
        t0 = v25,
        active = v13.active
    };
    table.insert(u9, u29);
    u29.conn = RunService.RenderStepped:Connect(function() -- Line: 114
        -- upvalues: u29 (copy)
        if not u29.alive then
            return;
        end;

        if u29.active and not u29.active() then
            local v30 = u29.targets[1];
            local v31;

            if typeof(v30) == "Instance" then
                v31 = v30.Parent ~= nil;
            else
                v31 = false;
            end;

            if v31 then
                return;
            end;
        end;

        local v32 = os.clock() - u29.t0;
        local v33 = 6.283185307179586 * u29.speed * v32;
        local v34 = u29.maxT - u29.minT;
        local v35 = false;

        for i = #u29.targets, 1, -1 do
            local v36 = u29.targets[i];
            local v37;

            if typeof(v36) == "Instance" then
                v37 = v36.Parent ~= nil;
            else
                v37 = false;
            end;

            local v38;

            if v37 and v36[u29.prop] ~= nil then
                local v39 = 0.5 - math.cos(v33 + u29.phases[i]) * 0.5;
                v36[u29.prop] = u29.minT + v34 * v39;
                v38 = i;
                v35 = true;
            else
                table.remove(u29.targets, i);
                table.remove(u29.phases, i);
                v38 = i;
            end;
        end;

        if not v35 then
            u29.alive = false;

            if u29.conn then
                u29.conn:Disconnect();
                u29.conn = nil;
            end;
        end;
    end);

    return function() -- Line: 143, Name: stop
        -- upvalues: u29 (copy), u9 (ref)
        if not u29.alive then
            return;
        end;

        u29.alive = false;

        if u29.conn then
            u29.conn:Disconnect();
            u29.conn = nil;
        end;

        for i, v in ipairs(u9) do
            if v == u29 then
                table.remove(u9, i);

                return;
            end;
        end;
    end;
end;

function v1.stopAll() -- Line: 158
    -- upvalues: u9 (copy)
    for i = #u9, 1, -1 do
        local v40 = u9[i];

        if v40.conn then
            v40.conn:Disconnect();
        end;

        u9[i] = nil;
        local _ = i;
    end;
end;

return v1;