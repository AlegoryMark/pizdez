-- ModuleScript: Playback
-- Path: ReplicatedStorage/Resources/VoidEmitter/Playback

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Runtime = require(script.Parent.Runtime);
local NativePlayback = require(script.Parent.NativePlayback);
local EffectRegistry = require(script.Parent.EffectRegistry);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local u1 = {};
u1.__index = u1;

local function matches(p2, p3) -- Line: 13
    for i in p3 do
        if p2 == i or p2:IsDescendantOf(i) then
            return true;
        end;
    end;

    return false;
end;

local function nativeEffects(p4) -- Line: 18
    -- upvalues: EffectRegistry (copy)
    local v5 = {};

    for _, v in EffectRegistry.List({ p4 }) do
        v5[v.source] = true;
    end;

    if next(v5) == nil then
        v5[p4] = true;
    end;

    return v5;
end;

local function disableRemaining(p6, p7) -- Line: 25
    local v8 = {};

    for i in p6.remaining or {
        [p6.source] = true
    } do
        if i.Parent then
            table.insert(v8, i);
        end;
    end;

    if #v8 > 0 then
        p7.Disable(v8);
    end;

    if p6.remaining then
        table.clear(p6.remaining);
    end;
end;

local function completion() -- Line: 35
    -- upvalues: RunService (copy), completion (copy)
    return {
        _done = false,
        _callbacks = {},

        finally = function(p9, p10) -- Line: 37, Name: finally
            local v11 = type(p10) == "function";
            assert(v11, "Finished:finally expects a function");

            if p9._done then
                task.defer(p10, p9._status);

                return p9;
            end;

            table.insert(p9._callbacks, p10);

            return p9;
        end,

        await = function(p12) -- Line: 42, Name: await
            -- upvalues: RunService (ref)
            while not p12._done do
                RunService.Heartbeat:Wait();
            end;

            return p12._status == "Completed", p12._status;
        end,

        getStatus = function(p13) -- Line: 46, Name: getStatus
            return p13._done and p13._status or "Started";
        end,

        andThen = function(u14, u15, u16) -- Line: 48, Name: andThen
            -- upvalues: completion (ref)
            local v17 = u15 == nil and true or type(u15) == "function";
            assert(v17, "Finished:andThen expects functions");
            local v18 = u16 == nil and true or type(u16) == "function";
            assert(v18, "Finished:andThen expects functions");
            local u19 = completion();
            u14:finally(function(p20) -- Line: 52
                -- upvalues: u15 (copy), u16 (copy), u19 (copy), u14 (copy)
                local v21;

                if p20 == "Completed" then
                    v21 = u15;
                elseif p20 == "Failed" then
                    v21 = u16;
                else
                    v21 = nil;
                end;

                if not v21 then
                    u19:_finish(p20, u14._error);

                    return;
                end;

                local v22;

                if p20 == "Failed" then
                    v22 = u14._error;
                else
                    v22 = nil;
                end;

                local success, result = pcall(v21, v22);

                if not success then
                    u19:_finish("Failed", result);

                    return;
                end;

                if type(result) == "table" and type(result.andThen) == "function" then
                    result:andThen(function() -- Line: 58
                        -- upvalues: u19 (ref)
                        u19:_finish("Completed");
                    end, function(p23) -- Line: 58
                        -- upvalues: u19 (ref)
                        u19:_finish("Failed", p23);
                    end);

                    return;
                end;

                u19:_finish("Completed");
            end);

            return u19;
        end,

        catch = function(p24, p25) -- Line: 63, Name: catch
            local v26 = type(p25) == "function";
            assert(v26, "Finished:catch expects a function");

            return p24:andThen(nil, p25);
        end,

        cancel = function(p27) -- Line: 67, Name: cancel
            if p27._done then
                return;
            end;

            if p27._cancel then
                p27._cancel();
            end;

            p27:_finish("Cancelled");
        end,

        expect = function(p28) -- Line: 72, Name: expect
            local v29, v30 = p28:await();

            if not v29 then
                local l_error = error;
                local v31;

                if p28._error == nil then
                    v31 = "VoidEmitter: the emit ended " .. string.lower((tostring(v30)));
                else
                    v31 = p28._error;
                end;

                l_error(v31, 2);
            end;
        end,

        _finish = function(p32, p33, p34) -- Line: 76, Name: _finish
            if p32._done then
                return;
            end;

            p32._done = true;
            p32._status = p33;
            p32._error = p34;

            for _, v in p32._callbacks do
                task.defer(v, p33);
            end;

            table.clear(p32._callbacks);
        end
    };
end;

u1.Completion = completion;

function u1.new(p35) -- Line: 87
    -- upvalues: NativePlayback (copy), u1 (copy), RunService (copy)
    local v36 = {
        destroyed = false,
        handles = {},
        bridge = NativePlayback.new(),
        maxHandles = p35 and p35.maxHandles or (1 / 0)
    };
    local u37 = setmetatable(v36, u1);
    u37.connection = RunService.Heartbeat:Connect(function() -- Line: 89
        -- upvalues: u37 (copy)
        u37:_poll();
    end);

    return u37;
end;

function u1._poll(p38) -- Line: 93
    for i in p38.handles do
        if not (i.Preparing or i.Finished._done) then
            local v39, v40 = i.renderer:Stats();

            if i.qrenderer then
                local v41, v42 = i.qrenderer:Stats();
                v39 = v39 + v41;
                v40 = v40 + v42;
            end;

            local v43;

            if v39 == 0 then
                v43 = v40 == 0;
            else
                v43 = false;
            end;

            local v44 = i;

            for _, v in i.native do
                if v.env and v.env.Error then
                    v44.Error = v.env.Error;
                    p38:_finish(v44, "Failed");
                    v43 = false;
                    break;
                end;

                local v45;

                if v.enabled and v.remaining then
                    v45 = v;

                    for i2 in v.remaining do
                        if not i2.Parent then
                            v45.remaining[i2] = nil;
                        end;
                    end;

                    if next(v45.remaining) == nil then
                        v45.done = true;
                    end;
                else
                    v45 = v;
                end;

                if not v45.done then
                    v43 = false;
                end;
            end;

            if v43 then
                p38:_finish(v44, "Completed");
            end;
        end;
    end;
end;

function u1._finish(p46, p47, p48) -- Line: 112
    -- upvalues: disableRemaining (copy)
    if p47.Finished._done then
        return;
    end;

    p46.handles[p47] = nil;
    p47.renderer:Destroy();

    if p47.qrenderer then
        p47.qrenderer:Destroy();
    end;

    for _, v in p47.native do
        if not v.done then
            v.done = true;

            if v.enabled then
                pcall(disableRemaining, v, p46.bridge);
            elseif v.env and v.env.Clear then
                pcall(v.env.Clear);
            end;
        end;
    end;

    p47.Finished:_finish(p48, p47.Error);
end;

function u1.Emit(u49, u50, u51) -- Line: 128
    -- upvalues: completion (copy), Runtime (copy), ParticleRuntime (copy), nativeEffects (copy)
    assert(not u49.destroyed, "VoidEmitter playback has been closed");
    local bridge = u49.bridge;
    assert(u50.Count > 0, "Select effects");

    if u51 then
        u49:Disable(u50);
    end;

    local v52 = 0;

    for _ in u49.handles do
        v52 = v52 + 1;
    end;

    assert(v52 < u49.maxHandles, "Too many emits · call shared.vfxgod.stop()");
    local u53 = {
        Preparing = true,
        Finished = completion(),
        Targets = u50,
        Count = u50.Count,
        native = {},
        disabled = {},
        continuous = u51 == true,
        renderer = Runtime.new()
    };

    if #(u50.Particles or {}) > 0 then
        u53.qrenderer = ParticleRuntime.new();
    end;

    function u53.Clear() -- Line: 137
        -- upvalues: u49 (copy), u53 (copy)
        u49:_finish(u53, "Cancelled");
    end;

    u53.Finished._cancel = u53.Clear;
    u49.handles[u53] = true;
    local success, result = pcall(function() -- Line: 140
        -- upvalues: u53 (copy), u50 (copy), u51 (copy), nativeEffects (ref), bridge (copy)
        if u53.qrenderer then
            u53.qrenderer:Emit(u50.Particles, {
                continuous = u51 == true
            });
        end;

        if #u50.Owned > 0 then
            u53.renderer:Emit(u50.Owned, {
                continuous = u51 == true
            });
        end;

        if u53.Finished._done then
            return;
        end;

        for _, v in u50.Native do
            if u53.Finished._done then
                break;
            end;

            local v54 = v;
            local v55 = false;

            for i in u53.disabled do
                if v54 == i or v54:IsDescendantOf(i) then
                    v55 = true;
                    break;
                end;
            end;

            if not v55 then
                local u56 = {
                    done = false,
                    source = v54,
                    enabled = u51 == true
                };
                local v57 = {};

                if u51 then
                    u56.remaining = nativeEffects(v54);

                    for i in u56.remaining do
                        local v58 = i;
                        local v59 = false;

                        for i2 in u53.disabled do
                            if v58 == i2 or v58:IsDescendantOf(i2) then
                                v59 = true;
                                break;
                            end;
                        end;

                        if v59 then
                            u56.remaining[v58] = nil;
                            table.insert(v57, v58);
                        end;
                    end;

                    if next(u56.remaining) ~= nil then
                        table.insert(u53.native, u56);

                        if u51 then
                            u56.env = bridge.Enable({ v54 });

                            if #v57 > 0 then
                                bridge.Disable(v57);
                            end;

                            if u53.Finished._done or u56.done then
                                bridge.Disable({ v54 });

                                return;
                            end;
                        else
                            u56.env = bridge.Emit({ v54 });

                            if u53.Finished._done or u56.done then
                                if u56.env and u56.env.Clear then
                                    u56.env.Clear();

                                    return;
                                end;
                            end;

                            if u56.env and u56.env.Finished then
                                u56.env.Finished:finally(function() -- Line: 168
                                    -- upvalues: u56 (copy)
                                    u56.done = true;
                                end);
                            else
                                u56.done = true;
                            end;
                        end;
                    end;
                else
                    table.insert(u53.native, u56);

                    if u51 then
                        u56.env = bridge.Enable({ v54 });

                        if #v57 > 0 then
                            bridge.Disable(v57);
                        end;

                        if u53.Finished._done or u56.done then
                            bridge.Disable({ v54 });

                            return;
                        end;
                    else
                        u56.env = bridge.Emit({ v54 });

                        if u53.Finished._done or u56.done then
                            if u56.env and u56.env.Clear then
                                u56.env.Clear();

                                return;
                            end;
                        end;

                        if u56.env and u56.env.Finished then
                            u56.env.Finished:finally(function() -- Line: 168
                                -- upvalues: u56 (copy)
                                u56.done = true;
                            end);
                        else
                            u56.done = true;
                        end;
                    end;
                end;
            end;
        end;
    end);
    u53.Preparing = false;

    if not success then
        u53.Error = result;
        u49:_finish(u53, "Failed");
        error(result, 0);
    end;

    return u53;
end;

function u1.Disable(p60, p61) -- Line: 178
    local bridge = p60.bridge;
    local v62 = {};
    local v63 = {};
    local v64 = {};

    for _, v in p61.Owned do
        v62[v] = true;
    end;

    for _, v in p61.Native do
        v63[v] = true;
    end;

    for _, v in p61.Particles or {} do
        v64[v] = true;
    end;

    for i in p60.handles do
        if i.continuous then
            local v65 = i;

            for i2 in v63 do
                v65.disabled[i2] = true;
            end;

            for i2 in v62 do
                v65.disabled[i2] = true;
            end;

            for i2 in v64 do
                v65.disabled[i2] = true;
            end;

            v65.renderer:DisableSources(v62);

            if v65.qrenderer then
                v65.qrenderer:DisableSources(v64);
            end;

            for _, v in v65.native do
                if v.enabled and not v.done then
                    local v66 = v;
                    local v67 = {};

                    for i2 in v.remaining do
                        local v68 = i2;
                        local v69 = false;

                        for i3 in v63 do
                            if v68 == i3 or v68:IsDescendantOf(i3) then
                                v69 = true;
                                break;
                            end;
                        end;

                        if v69 then
                            v66.remaining[v68] = nil;
                            table.insert(v67, v68);
                        end;
                    end;

                    if #v67 > 0 then
                        bridge.Disable(v67, true);
                    end;

                    if next(v66.remaining) == nil then
                        v66.done = true;
                    end;
                end;
            end;
        end;
    end;

    p60:_poll();
end;

function u1.Release(p70, p71) -- Line: 208
    if p71.Finished._done or not p71.continuous then
        return;
    end;

    p71.continuous = false;
    local v72 = {};
    local v73 = {};

    for _, v in p71.Targets.Owned do
        v72[v] = true;
    end;

    for _, v in p71.Targets.Particles or {} do
        v73[v] = true;
    end;

    p71.renderer:DisableSources(v72);

    if p71.qrenderer then
        p71.qrenderer:DisableSources(v73);
    end;

    for _, v in p71.native do
        if v.enabled and not v.done then
            v.enabled = false;

            if v.env then
                v.env.Release();
                v.env.Finished:finally(function() -- Line: 229
                    -- upvalues: v (copy)
                    v.done = true;
                end);
            else
                v.done = true;
            end;
        end;
    end;

    p70:_poll();
end;

function u1.HasEnabled(p74) -- Line: 242
    for i in p74.handles do
        if i.continuous and not i.Finished._done then
            return true;
        end;
    end;

    return false;
end;

function u1.IsEnabled(p75, p76) -- Line: 249
    local v77 = {};

    for _, v in { p76.Owned, p76.Particles or {}, p76.Native } do
        for _, v2 in v do
            v77[v2] = true;
        end;
    end;

    for i in p75.handles do
        if i.continuous and not i.Finished._done then
            local v78 = i;

            for _, v in { i.Targets.Owned, i.Targets.Particles or {} } do
                for _, v2 in v do
                    local v79 = v2;

                    for i2 in v77 do
                        if v79 == i2 and true or v79:IsDescendantOf(i2) then
                            local v80 = i2;
                            local v81 = false;

                            for i3 in v78.disabled do
                                if v80 == i3 or v80:IsDescendantOf(i3) then
                                    v81 = true;
                                    break;
                                end;
                            end;

                            if not v81 then
                                local v82 = false;

                                for i3 in v78.disabled do
                                    if v79 == i3 or v79:IsDescendantOf(i3) then
                                        v82 = true;
                                        break;
                                    end;
                                end;

                                if not v82 then
                                    return true;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            for _, v in v78.native do
                if v.enabled and not v.done then
                    for i2 in v.remaining do
                        if i2.Parent then
                            local v83 = i2;

                            for i3 in v77 do
                                if v83 == i3 or v83:IsDescendantOf(i3) then
                                    return true;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    return false;
end;

function u1.Stop(p84) -- Line: 278
    local v85 = {};

    for i in p84.handles do
        table.insert(v85, i);
    end;

    for _, v in v85 do
        p84:_finish(v, "Cancelled");
    end;
end;

function u1.Stats(p86) -- Line: 282
    local v87 = 0;
    local v88 = 0;

    for i in p86.handles do
        local v89, v90 = i.renderer:Stats();
        v87 = v87 + v89;
        v88 = v88 + v90;

        if i.qrenderer then
            local v91, v92 = i.qrenderer:Stats();
            v87 = v87 + v91;
            v88 = v88 + v92;
        end;

        for _, v in i.native do
            if not v.done then
                v88 = v88 + 1;
            end;
        end;
    end;

    return v87, v88;
end;

function u1.Destroy(p93) -- Line: 291
    if p93.destroyed then
        return;
    end;

    p93.destroyed = true;
    p93:Stop();
    p93.connection:Disconnect();
    p93.bridge.Destroy();
end;

return u1;