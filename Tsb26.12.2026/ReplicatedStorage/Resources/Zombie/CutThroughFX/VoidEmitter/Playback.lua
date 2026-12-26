-- ModuleScript: Playback
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Playback

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Runtime = require(script.Parent.Runtime);
local NativePlayback = require(script.Parent.NativePlayback);
local EffectRegistry = require(script.Parent.EffectRegistry);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local Rest = require(script.Parent.Runtime.Rest);
local u1 = {};
u1.__index = u1;

local function matches(p2, p3) -- Line: 14
    for i in p3 do
        if p2 == i or p2:IsDescendantOf(i) then
            return true;
        end;
    end;

    return false;
end;

local function nativeEffects(p4) -- Line: 19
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

local function disableRemaining(p6, p7) -- Line: 26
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

local function completion() -- Line: 36
    -- upvalues: RunService (copy), completion (copy)
    return {
        _done = false,
        _callbacks = {},

        finally = function(p9, p10) -- Line: 38, Name: finally
            local v11 = type(p10) == "function";
            assert(v11, "Finished:finally expects a function");

            if p9._done then
                task.defer(p10, p9._status);

                return p9;
            end;

            table.insert(p9._callbacks, p10);

            return p9;
        end,

        await = function(p12) -- Line: 43, Name: await
            -- upvalues: RunService (ref)
            while not p12._done do
                RunService.Heartbeat:Wait();
            end;

            return p12._status == "Completed", p12._status;
        end,

        getStatus = function(p13) -- Line: 47, Name: getStatus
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
    -- upvalues: NativePlayback (copy), u1 (copy), RunService (copy), Rest (copy)
    local v36 = {
        destroyed = false,
        handles = {},
        bridge = NativePlayback.new(),
        maxHandles = p35 and p35.maxHandles or (1 / 0)
    };
    local u37 = setmetatable(v36, u1);
    u37.connection = RunService.Heartbeat:Connect(function(p38) -- Line: 89
        -- upvalues: Rest (ref), u37 (copy)
        if Rest.Step(u37, p38) then
            u37:_poll();
        end;
    end);

    return u37;
end;

function u1._poll(p39) -- Line: 97
    for i in p39.handles do
        local v40 = i.native[1];

        if not (v40 and not (v40.done or (v40.enabled or (i.native[2] ~= nil or v40.env and v40.env.Error))) or (i.Preparing or i.Finished._done)) then
            local v41, v42 = i.renderer:Stats();

            if i.qrenderer then
                local v43, v44 = i.qrenderer:Stats();
                v41 = v41 + v43;
                v42 = v42 + v44;
            end;

            local v45;

            if v41 == 0 then
                v45 = v42 == 0;
            else
                v45 = false;
            end;

            local v46 = i;

            for _, v in i.native do
                if v.env and v.env.Error then
                    v46.Error = v.env.Error;
                    p39:_finish(v46, "Failed");
                    v45 = false;
                    break;
                end;

                local v47;

                if v.enabled and v.remaining then
                    v47 = v;

                    for i2 in v.remaining do
                        if not (i2.Parent and (not v47.rooted or i2:IsDescendantOf(game))) then
                            v47.remaining[i2] = nil;
                        end;
                    end;

                    if next(v47.remaining) == nil then
                        v47.done = true;
                    end;
                else
                    v47 = v;
                end;

                if not v47.done then
                    v45 = false;
                end;
            end;

            if v45 then
                p39:_finish(v46, "Completed");
            end;
        end;
    end;
end;

function u1._finish(p48, p49, p50) -- Line: 120
    -- upvalues: disableRemaining (copy)
    if p49.Finished._done then
        return;
    end;

    p48.handles[p49] = nil;
    p49.renderer:Destroy();

    if p49.qrenderer then
        p49.qrenderer:Destroy();
    end;

    for _, v in p49.native do
        if not v.done then
            v.done = true;

            if v.enabled then
                pcall(disableRemaining, v, p48.bridge);
            elseif v.env and v.env.Clear then
                pcall(v.env.Clear);
            end;
        end;
    end;

    p49.Finished:_finish(p50, p49.Error);
end;

function u1.Emit(u51, u52, u53) -- Line: 136
    -- upvalues: completion (copy), Runtime (copy), ParticleRuntime (copy), nativeEffects (copy)
    assert(not u51.destroyed, "VoidEmitter playback has been closed");
    local bridge = u51.bridge;
    assert(u52.Count > 0, "Select effects");

    if u53 then
        u51:Disable(u52);
    end;

    local v54 = 0;

    for _ in u51.handles do
        v54 = v54 + 1;
    end;

    assert(v54 < u51.maxHandles, "Too many emits, call shared.vfxgod.stop()");
    local u55 = {
        Preparing = true,
        Finished = completion(),
        Targets = u52,
        Count = u52.Count,
        native = {},
        disabled = {},
        continuous = u53 == true,
        renderer = Runtime.new()
    };

    if #(u52.Particles or {}) > 0 then
        u55.qrenderer = ParticleRuntime.new();
    end;

    function u55.Clear() -- Line: 145
        -- upvalues: u51 (copy), u55 (copy)
        u51:_finish(u55, "Cancelled");
    end;

    u55.Finished._cancel = u55.Clear;
    u51.handles[u55] = true;
    local success, result = pcall(function() -- Line: 148
        -- upvalues: u55 (copy), u52 (copy), u53 (copy), nativeEffects (ref), bridge (copy)
        if u55.qrenderer then
            u55.qrenderer:Emit(u52.Particles, {
                continuous = u53 == true
            });
        end;

        if #u52.Owned > 0 then
            u55.renderer:Emit(u52.Owned, {
                continuous = u53 == true
            });
        end;

        if u55.Finished._done then
            return;
        end;

        for _, v in u52.Native do
            if u55.Finished._done then
                break;
            end;

            local v56 = v;
            local v57 = false;

            for i in u55.disabled do
                if v56 == i or v56:IsDescendantOf(i) then
                    v57 = true;
                    break;
                end;
            end;

            if not v57 then
                local u58 = {
                    done = false,
                    source = v56,
                    enabled = u53 == true,
                    rooted = v56:IsDescendantOf(game)
                };
                local v59 = {};

                if u53 then
                    u58.remaining = nativeEffects(v56);

                    for i in u58.remaining do
                        local v60 = i;
                        local v61 = false;

                        for i2 in u55.disabled do
                            if v60 == i2 or v60:IsDescendantOf(i2) then
                                v61 = true;
                                break;
                            end;
                        end;

                        if v61 then
                            u58.remaining[v60] = nil;
                            table.insert(v59, v60);
                        end;
                    end;

                    if next(u58.remaining) ~= nil then
                        table.insert(u55.native, u58);

                        if u53 then
                            u58.env = bridge.Enable({ v56 });

                            if #v59 > 0 then
                                bridge.Disable(v59);
                            end;

                            if u55.Finished._done or u58.done then
                                bridge.Disable({ v56 });

                                return;
                            end;
                        else
                            u58.env = bridge.Emit({ v56 });

                            if u55.Finished._done or u58.done then
                                if u58.env and u58.env.Clear then
                                    u58.env.Clear();

                                    return;
                                end;
                            end;

                            if u58.env and u58.env.Finished then
                                u58.env.Finished:finally(function() -- Line: 176
                                    -- upvalues: u58 (copy)
                                    u58.done = true;
                                end);
                            else
                                u58.done = true;
                            end;
                        end;
                    end;
                else
                    table.insert(u55.native, u58);

                    if u53 then
                        u58.env = bridge.Enable({ v56 });

                        if #v59 > 0 then
                            bridge.Disable(v59);
                        end;

                        if u55.Finished._done or u58.done then
                            bridge.Disable({ v56 });

                            return;
                        end;
                    else
                        u58.env = bridge.Emit({ v56 });

                        if u55.Finished._done or u58.done then
                            if u58.env and u58.env.Clear then
                                u58.env.Clear();

                                return;
                            end;
                        end;

                        if u58.env and u58.env.Finished then
                            u58.env.Finished:finally(function() -- Line: 176
                                -- upvalues: u58 (copy)
                                u58.done = true;
                            end);
                        else
                            u58.done = true;
                        end;
                    end;
                end;
            end;
        end;
    end);
    u55.Preparing = false;

    if not success then
        u55.Error = result;
        u51:_finish(u55, "Failed");
        error(result, 0);
    end;

    return u55;
end;

function u1.Disable(p62, p63) -- Line: 186
    local bridge = p62.bridge;
    local v64 = {};
    local v65 = {};
    local v66 = {};

    for _, v in p63.Owned do
        v64[v] = true;
    end;

    for _, v in p63.Native do
        v65[v] = true;
    end;

    for _, v in p63.Particles or {} do
        v66[v] = true;
    end;

    for i in p62.handles do
        if i.continuous then
            local v67 = i;

            for i2 in v65 do
                v67.disabled[i2] = true;
            end;

            for i2 in v64 do
                v67.disabled[i2] = true;
            end;

            for i2 in v66 do
                v67.disabled[i2] = true;
            end;

            v67.renderer:DisableSources(v64);

            if v67.qrenderer then
                v67.qrenderer:DisableSources(v66);
            end;

            for _, v in v67.native do
                if v.enabled and not v.done then
                    local v68 = v;
                    local v69 = {};

                    for i2 in v.remaining do
                        local v70 = i2;
                        local v71 = false;

                        for i3 in v65 do
                            if v70 == i3 or v70:IsDescendantOf(i3) then
                                v71 = true;
                                break;
                            end;
                        end;

                        if v71 then
                            v68.remaining[v70] = nil;
                            table.insert(v69, v70);
                        end;
                    end;

                    if #v69 > 0 then
                        bridge.Disable(v69, true);
                    end;

                    if next(v68.remaining) == nil then
                        v68.done = true;
                    end;
                end;
            end;
        end;
    end;

    p62:_poll();
end;

function u1.Release(p72, p73) -- Line: 214
    if p73.Finished._done or not p73.continuous then
        return;
    end;

    p73.continuous = false;
    local v74 = {};
    local v75 = {};

    for _, v in p73.Targets.Owned do
        v74[v] = true;
    end;

    for _, v in p73.Targets.Particles or {} do
        v75[v] = true;
    end;

    p73.renderer:DisableSources(v74);

    if p73.qrenderer then
        p73.qrenderer:DisableSources(v75);
    end;

    for _, v in p73.native do
        if v.enabled and not v.done then
            v.enabled = false;

            if v.env then
                v.env.Release();
                v.env.Finished:finally(function() -- Line: 235
                    -- upvalues: v (copy)
                    v.done = true;
                end);
            else
                v.done = true;
            end;
        end;
    end;

    p72:_poll();
end;

function u1.HasEnabled(p76) -- Line: 247
    for i in p76.handles do
        if i.continuous and not i.Finished._done then
            return true;
        end;
    end;

    return false;
end;

function u1.IsEnabled(p77, p78) -- Line: 254
    local v79 = {};

    for _, v in { p78.Owned, p78.Particles or {}, p78.Native } do
        for _, v2 in v do
            v79[v2] = true;
        end;
    end;

    for i in p77.handles do
        if i.continuous and not i.Finished._done then
            local v80 = i;

            for _, v in { i.Targets.Owned, i.Targets.Particles or {} } do
                for _, v2 in v do
                    local v81 = v2;

                    for i2 in v79 do
                        if v81 == i2 and true or v81:IsDescendantOf(i2) then
                            local v82 = i2;
                            local v83 = false;

                            for i3 in v80.disabled do
                                if v82 == i3 or v82:IsDescendantOf(i3) then
                                    v83 = true;
                                    break;
                                end;
                            end;

                            if not v83 then
                                local v84 = false;

                                for i3 in v80.disabled do
                                    if v81 == i3 or v81:IsDescendantOf(i3) then
                                        v84 = true;
                                        break;
                                    end;
                                end;

                                if not v84 then
                                    return true;
                                end;
                            end;
                        end;
                    end;
                end;
            end;

            for _, v in v80.native do
                if v.enabled and not v.done then
                    for i2 in v.remaining do
                        if i2.Parent then
                            local v85 = i2;

                            for i3 in v79 do
                                if v85 == i3 or v85:IsDescendantOf(i3) then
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

function u1.Stop(p86) -- Line: 283
    local v87 = {};

    for i in p86.handles do
        table.insert(v87, i);
    end;

    for _, v in v87 do
        p86:_finish(v, "Cancelled");
    end;
end;

function u1.Stats(p88) -- Line: 287
    local v89 = 0;
    local v90 = 0;

    for i in p88.handles do
        local v91, v92 = i.renderer:Stats();
        v89 = v89 + v91;
        v90 = v90 + v92;

        if i.qrenderer then
            local v93, v94 = i.qrenderer:Stats();
            v89 = v89 + v93;
            v90 = v90 + v94;
        end;

        for _, v in i.native do
            if not v.done then
                v90 = v90 + 1;
            end;
        end;
    end;

    return v89, v90;
end;

function u1.Destroy(p95) -- Line: 296
    if p95.destroyed then
        return;
    end;

    p95.destroyed = true;
    p95:Stop();
    p95.connection:Disconnect();
    p95.bridge.Destroy();
end;

return u1;