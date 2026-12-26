-- ModuleScript: tween
-- Path: ReplicatedStorage/Resources/EmitModule/mod/tween

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = require("./logger");
local u2 = require("./utility");
local u3 = require("../obj/Bezier");
local v4 = {};
local u5 = {};
local u6 = nil;

local function ensureMaster() -- Line: 17
    -- upvalues: u6 (ref), u5 (copy), RunService (copy)
    if u6 then
        return;
    end;

    if #u5 == 0 then
        return;
    end;

    u6 = RunService.RenderStepped:Connect(function(p7) -- Line: 21
        -- upvalues: u5 (ref), u6 (ref)
        local v8 = 1;

        while v8 <= #u5 do
            local v9 = u5[v8];

            if v9.dead then
                u5[v8] = u5[#u5];
                u5[#u5] = nil;
            else
                local success, result = pcall(v9.step, p7);

                if not success then
                    warn("[EmitModule.tween] step error: " .. tostring(result));
                    v9.dead = true;
                    v9.Connected = false;
                end;

                if v9.dead then
                    u5[v8] = u5[#u5];
                    u5[#u5] = nil;
                else
                    v8 = v8 + 1;
                end;
            end;
        end;

        if #u5 == 0 and u6 then
            u6:Disconnect();
            u6 = nil;
        end;
    end);
end;

local function makeEntry(p10) -- Line: 53
    local u11 = {
        __tweenEntry = true,
        dead = false,
        Connected = true,
        step = p10
    };

    function u11.Disconnect(p12) -- Line: 61
        -- upvalues: u11 (copy)
        if u11.dead then
            return;
        end;

        u11.dead = true;
        u11.Connected = false;
    end;

    return u11;
end;

function v4.fromParams(u13: string, u14: number, u15: function, u16: any, u17: function?, u18: boolean?, p19: number?) -- Line: 73
    -- upvalues: u2 (copy), u1 (copy), u3 (copy), u5 (copy), u6 (ref), RunService (copy)
    local success, result = pcall(function() -- Line: 82
        -- upvalues: u2 (ref), u13 (copy)
        return u2.deserializePath(u13);
    end);

    if not success then
        u1.error((`failed to decode bezier path data with error: {result}`));
    end;

    local u20 = u3.new(result, 0);
    local u21 = 0;
    local u22 = nil;

    local function step(p23) -- Line: 96
        -- upvalues: u18 (copy), u21 (ref), u14 (copy), u20 (copy), u15 (copy), u16 (copy), u22 (ref), u17 (copy)
        if not u18 and u21 == 0 then
            local math_max_ret = math.max(u14, 0);
            u21 = math.clamp(u21 + p23, 0, math_max_ret);
        end;

        local v24 = u15(1 - u20:getEase((math.clamp(u21 / u14, 0, 1))).y, p23, u21);

        if v24 == nil then
            if not (u16 and u16.Connected) then
                u22();

                if u17 then
                    u17(true);
                end;

                return;
            end;
        else
            local v25;

            if u14 == 0 then
                v25 = u14 < u21;
            else
                v25 = u14 <= u21;
            end;

            if v25 then
                if not (u16 and u16.Connected) then
                    u22();

                    if u17 then
                        u17(true);
                    end;

                    return;
                end;
            end;
        end;

        if v24 then
            local math_max_ret = math.max(u14, 0.001);
            u21 = math.clamp(u21 + v24, 0, math_max_ret);
        end;
    end;

    if p19 then
        local RanomId = u2.getRanomId();
        RunService:BindToRenderStep(RanomId, p19, step);
        local u26 = true;

        u22 = function() -- Line: 143
            -- upvalues: u26 (ref), RunService (ref), RanomId (copy)
            if not u26 then
                return;
            end;

            u26 = false;
            RunService:UnbindFromRenderStep(RanomId);
        end;

        return u22;
    end;

    local u27 = {
        __tweenEntry = true,
        dead = false,
        Connected = true,
        step = step
    };

    function u27.Disconnect(p28) -- Line: 61
        -- upvalues: u27 (copy)
        if u27.dead then
            return;
        end;

        u27.dead = true;
        u27.Connected = false;
    end;

    u22 = function() -- Line: 128
        -- upvalues: u27 (copy)
        u27:Disconnect();
    end;

    table.insert(u5, u27);

    if not u6 and #u5 ~= 0 then
        u6 = RunService.RenderStepped:Connect(function(p29) -- Line: 21
            -- upvalues: u5 (ref), u6 (ref)
            local v30 = 1;

            while v30 <= #u5 do
                local v31 = u5[v30];

                if v31.dead then
                    u5[v30] = u5[#u5];
                    u5[#u5] = nil;
                else
                    local success2, result2 = pcall(v31.step, p29);

                    if not success2 then
                        warn("[EmitModule.tween] step error: " .. tostring(result2));
                        v31.dead = true;
                        v31.Connected = false;
                    end;

                    if v31.dead then
                        u5[v30] = u5[#u5];
                        u5[#u5] = nil;
                    else
                        v30 = v30 + 1;
                    end;
                end;
            end;

            if #u5 == 0 and u6 then
                u6:Disconnect();
                u6 = nil;
            end;
        end);
    end;

    return u27;
end;

function v4.timer(u32: number, u33: function, u34: any, p35: table?, p36: number?) -- Line: 157
    -- upvalues: u5 (copy), u6 (ref), RunService (copy), u2 (copy)
    local coroutine_running_ret = coroutine.running();
    local u37 = 0;
    local u38 = nil;

    local function v42(p39) -- Line: 170
        -- upvalues: u33 (copy), u37 (ref), u32 (copy), u34 (copy), u38 (ref), coroutine_running_ret (copy)
        local v40 = u33(p39, u37);

        if v40 == nil then
            if not (u34 and u34.Connected) then
                u38();
                task.spawn(coroutine_running_ret);

                return;
            end;
        else
            local v41;

            if u32 == 0 then
                v41 = u32 < u37;
            else
                v41 = u32 <= u37;
            end;

            if v41 then
                if not (u34 and u34.Connected) then
                    u38();
                    task.spawn(coroutine_running_ret);

                    return;
                end;
            end;
        end;

        if v40 then
            local math_max_ret = math.max(u32, 0.001);
            u37 = math.clamp(u37 + v40, 0, math_max_ret);
        end;
    end;

    if p36 then
        local RanomId = u2.getRanomId();
        RunService:BindToRenderStep(RanomId, p36, v42);
        local u43 = true;

        u38 = function() -- Line: 207
            -- upvalues: u43 (ref), RunService (ref), RanomId (copy)
            if not u43 then
                return;
            end;

            u43 = false;
            RunService:UnbindFromRenderStep(RanomId);
        end;

        if p35 then
            table.insert(p35, u38);
        end;
    else
        local u44 = {
            __tweenEntry = true,
            dead = false,
            Connected = true,
            step = v42
        };

        function u44.Disconnect(p45) -- Line: 61
            -- upvalues: u44 (copy)
            if u44.dead then
                return;
            end;

            u44.dead = true;
            u44.Connected = false;
        end;

        u38 = function() -- Line: 190
            -- upvalues: u44 (copy)
            u44:Disconnect();
        end;

        table.insert(u5, u44);

        if not u6 and #u5 ~= 0 then
            u6 = RunService.RenderStepped:Connect(function(p46) -- Line: 21
                -- upvalues: u5 (ref), u6 (ref)
                local v47 = 1;

                while v47 <= #u5 do
                    local v48 = u5[v47];

                    if v48.dead then
                        u5[v47] = u5[#u5];
                        u5[#u5] = nil;
                    else
                        local success, result = pcall(v48.step, p46);

                        if not success then
                            warn("[EmitModule.tween] step error: " .. tostring(result));
                            v48.dead = true;
                            v48.Connected = false;
                        end;

                        if v48.dead then
                            u5[v47] = u5[#u5];
                            u5[#u5] = nil;
                        else
                            v47 = v47 + 1;
                        end;
                    end;
                end;

                if #u5 == 0 and u6 then
                    u6:Disconnect();
                    u6 = nil;
                end;
            end);
        end;

        if p35 then
            table.insert(p35, u44);
        end;
    end;

    coroutine.yield();
end;

return v4;