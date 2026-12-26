-- ModuleScript: TimeScale
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/TimeScale

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {
    Attribute = "VoidEmitterTimeScaleBlackList"
};
local u2 = {
    from = 1,
    to = 1,
    start = 0,
    fade = 0
};
local u3 = {};
local u4 = {};
local u5 = {};
local u6 = setmetatable({}, {
    __mode = "k"
});
local u7 = {};
local u8 = {};
local u9 = nil;
local u10 = 0;

local function valueOf(p11, p12) -- Line: 16
    local v13 = p11.fade <= 0 and 1 or (p12 - p11.start) / p11.fade;

    if v13 >= 1 then
        return p11.to;
    end;

    return p11.from + (p11.to - p11.from) * (1 - (1 - v13) * (1 - v13));
end;

local function release() -- Line: 24
    -- upvalues: u5 (copy)
    for i, v in u5 do
        if i.Parent then
            i.TimeScale = v;
        end;
    end;

    table.clear(u5);
end;

local function forget(p14) -- Line: 32
    -- upvalues: u3 (copy), u6 (copy), u4 (copy)
    u3[p14] = nil;
    table.clear(u6);
    local v15 = u4[p14];
    u4[p14] = nil;

    if v15 then
        v15:Disconnect();
    end;
end;

local function current(p16) -- Line: 41
    -- upvalues: u9 (ref)
    if u9 and (u9.to == 1 and p16 - u9.start >= u9.fade) then
        u9 = nil;
    end;

    return u9;
end;

function u1.Active() -- Line: 49
    -- upvalues: u2 (copy), u3 (copy), u9 (ref), u5 (copy)
    local os_clock_ret = os.clock();
    local v17;

    if u2.fade > 0 then
        v17 = os_clock_ret - u2.start < u2.fade;
    else
        v17 = false;
    end;

    if u2.to == 1 and (not v17 and next(u3) == nil) then
        if u9 and (u9.to == 1 and os_clock_ret - u9.start >= u9.fade) then
            u9 = nil;
        end;

        if u9 == nil then
            if next(u5) ~= nil then
                for i, v in u5 do
                    if i.Parent then
                        i.TimeScale = v;
                    end;
                end;

                table.clear(u5);
            end;

            return false;
        end;
    end;

    return true;
end;

function u1.Of(p18, p19) -- Line: 60
    -- upvalues: u6 (copy), u7 (copy), u3 (copy), u1 (copy), u8 (copy), u2 (copy), u9 (ref)
    local os_clock_ret = os.clock();
    local v20 = u6[p18];

    if v20 == nil then
        local v21 = u7;
        local v22 = p18;
        local v23 = false;

        while true do
            if not p18 then
                v20 = v21;
                break;
            end;

            v20 = u3[p18];

            if v20 then
                break;
            end;

            v23 = v23 or p18:GetAttribute(u1.Attribute) == true;
            p18 = p18.Parent;
        end;

        if v20 == u7 and v23 then
            v20 = u8;
        end;

        u6[v22] = v20;
    end;

    if v20 == u8 then
        return 1;
    end;

    if v20 ~= u7 then
        local v24 = v20.fade <= 0 and 1 or (os_clock_ret - v20.start) / v20.fade;

        if v24 >= 1 then
            return v20.to;
        end;

        return v20.from + (v20.to - v20.from) * (1 - (1 - v24) * (1 - v24));
    end;

    local v25 = u2;
    local v26 = v25.fade <= 0 and 1 or (os_clock_ret - v25.start) / v25.fade;
    local v27;

    if v26 >= 1 then
        v27 = v25.to;
    else
        v27 = v25.from + (v25.to - v25.from) * (1 - (1 - v26) * (1 - v26));
    end;

    if p19 and u9 then
        local v28 = u9;
        local v29 = v28.fade <= 0 and 1 or (os_clock_ret - v28.start) / v28.fade;
        local v30;

        if v29 >= 1 then
            v30 = v28.to;
        else
            v30 = v28.from + (v28.to - v28.from) * (1 - (1 - v29) * (1 - v29));
        end;

        v27 = v27 * v30;
    end;

    return v27;
end;

function u1.Get(p31) -- Line: 93
    -- upvalues: u1 (copy), u2 (copy)
    local v32 = p31 == nil and true or typeof(p31) == "Instance";
    assert(v32, "Pass an Instance or nothing");

    if p31 then
        return u1.Of(p31);
    end;

    local v33 = u2;
    local os_clock_ret = os.clock();
    local v34 = v33.fade <= 0 and 1 or (os_clock_ret - v33.start) / v33.fade;

    if v34 >= 1 then
        return v33.to;
    end;

    return v33.from + (v33.to - v33.from) * (1 - (1 - v34) * (1 - v34));
end;

function u1.GetPlaying() -- Line: 100
    -- upvalues: u9 (ref)
    local os_clock_ret = os.clock();

    if u9 and (u9.to == 1 and os_clock_ret - u9.start >= u9.fade) then
        u9 = nil;
    end;

    local v35 = u9;

    if not v35 then
        return 1;
    end;

    local v36 = v35.fade <= 0 and 1 or (os_clock_ret - v35.start) / v35.fade;

    if v36 >= 1 then
        return v35.to;
    end;

    return v35.from + (v35.to - v35.from) * (1 - (1 - v36) * (1 - v36));
end;

function u1.Set(p37, p38) -- Line: 110
    -- upvalues: u3 (copy), u6 (copy), u4 (copy), u2 (copy), u1 (copy)
    local v39 = type(p38) == "number" and {
        fade = p38
    } or p38 or {};
    local v40 = type(v39) == "table";
    assert(v40, "Pass options like {fade = 0.3, target = model}");
    local target = v39.target;
    local v41 = v39.fade or 0;
    local v42 = target == nil and true or typeof(target) == "Instance";
    assert(v42, "target must be an Instance");
    local v43;

    if type(v41) == "number" then
        v43 = v41 >= 0;
    else
        v43 = false;
    end;

    assert(v43, "fade must be seconds");

    if p37 == nil then
        assert(target, "Pass a time scale");
        u3[target] = nil;
        table.clear(u6);
        local v44 = u4[target];
        u4[target] = nil;

        if v44 then
            v44:Disconnect();
        end;

        return;
    end;

    local v45;

    if type(p37) == "number" then
        v45 = p37 == p37;
    else
        v45 = false;
    end;

    assert(v45, "Time scale must be a number");
    local os_clock_ret = os.clock();
    local v46;

    if target then
        v46 = u3[target];
    else
        v46 = u2;
    end;

    local v47;

    if v46 then
        local v48 = v46.fade <= 0 and 1 or (os_clock_ret - v46.start) / v46.fade;

        if v48 >= 1 then
            v47 = v46.to;
        else
            v47 = v46.from + (v46.to - v46.from) * (1 - (1 - v48) * (1 - v48));
        end;
    else
        v47 = u1.Of(target);
    end;

    if not v46 then
        v46 = {};
        u3[target] = v46;
        table.clear(u6);
        u4[target] = target.Destroying:Connect(function() -- Line: 132
            -- upvalues: target (copy), u3 (ref), u6 (ref), u4 (ref)
            local v49 = target;
            u3[v49] = nil;
            table.clear(u6);
            local v50 = u4[v49];
            u4[v49] = nil;

            if v50 then
                v50:Disconnect();
            end;
        end);
    end;

    local math_clamp_ret = math.clamp(p37, 0, 100);
    v46.from = v47;
    v46.to = math_clamp_ret;
    v46.start = os_clock_ret;
    v46.fade = v41;
end;

function u1.SetPlaying(p51, p52) -- Line: 138
    -- upvalues: u9 (ref), u10 (ref)
    local v53 = type(p52) == "number" and {
        fade = p52
    } or p52 or {};
    local v54 = type(v53) == "table";
    assert(v54, "Pass options like {fade = 0.3}");

    for i in v53 do
        assert(i == "fade", "setPlayingTimeScale only takes fade");
    end;

    local v55 = v53.fade or 0;
    local v56;

    if type(v55) == "number" then
        v56 = v55 >= 0;
    else
        v56 = false;
    end;

    assert(v56, "fade must be seconds");
    local v57;

    if type(p51) == "number" then
        v57 = p51 == p51;
    else
        v57 = false;
    end;

    assert(v57, "Time scale must be a number");
    local os_clock_ret = os.clock();

    if u9 and (u9.to == 1 and os_clock_ret - u9.start >= u9.fade) then
        u9 = nil;
    end;

    local v58 = u9;

    if v58 == nil then
        if p51 == 1 then
            return;
        end;

        v58 = {
            from = 1,
            limit = u10
        };
        u9 = v58;
    else
        local v59 = v58.fade <= 0 and 1 or (os_clock_ret - v58.start) / v58.fade;
        local v60;

        if v59 >= 1 then
            v60 = v58.to;
        else
            v60 = v58.from + (v58.to - v58.from) * (1 - (1 - v59) * (1 - v59));
        end;

        v58.from = v60;
    end;

    v58.to = math.clamp(p51, 0, 100);
    v58.start = os_clock_ret;
    v58.fade = v55;
end;

function u1.Reset() -- Line: 163
    -- upvalues: u2 (copy), u9 (ref), u3 (copy), u6 (copy), u4 (copy), u5 (copy)
    u2.from = 1;
    u2.to = 1;
    u2.fade = 0;
    u9 = nil;
    local v61 = {};

    for i in u3 do
        table.insert(v61, i);
    end;

    for _, v in v61 do
        u3[v] = nil;
        table.clear(u6);
        local v62 = u4[v];
        u4[v] = nil;

        if v62 then
            v62:Disconnect();
        end;
    end;

    for i, v in u5 do
        if i.Parent then
            i.TimeScale = v;
        end;
    end;

    table.clear(u5);
end;

function u1.Stamp() -- Line: 177
    -- upvalues: u10 (ref)
    u10 = u10 + 1;

    return u10;
end;

function u1.Member(p63) -- Line: 181
    -- upvalues: u9 (ref)
    local v64;

    if u9 == nil or p63 == nil then
        v64 = false;
    else
        v64 = p63 <= u9.limit;
    end;

    return v64;
end;

function u1.Base(p65) -- Line: 186
    -- upvalues: u5 (copy)
    local v66 = u5[p65];

    if v66 == nil then
        return p65.TimeScale;
    end;

    return v66;
end;

function u1.Held(p67) -- Line: 193
    -- upvalues: u5 (copy)
    return u5[p67] ~= nil;
end;

function u1.Release(p68) -- Line: 196
    -- upvalues: u5 (copy)
    local v69 = u5[p68];

    if v69 ~= nil then
        u5[p68] = nil;
        p68.TimeScale = v69;
    end;
end;

function u1.Hold(p70, p71) -- Line: 203
    -- upvalues: RunService (copy), u1 (copy), u5 (copy)
    if p71 == 1 or not RunService:IsRunning() then
        u1.Release(p70);

        return;
    end;

    local v72 = u5[p70];

    if v72 == nil then
        v72 = p70.TimeScale;
        u5[p70] = v72;
    end;

    p70.TimeScale = math.clamp(v72 * p71, 0, 1);
end;

return u1;