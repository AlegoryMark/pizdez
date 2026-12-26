-- ModuleScript: ParticleScheduler
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/ParticleScheduler

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
v1.Scheduled = u2;
local u3 = setmetatable({}, {
    __mode = "k"
});
local LocalPlayer = game:GetService("Players").LocalPlayer;
local u4;

if LocalPlayer then
    u4 = LocalPlayer:GetAttribute("S_FastMode") == true;
    LocalPlayer:GetAttributeChangedSignal("S_FastMode"):Connect(function() -- Line: 12
        -- upvalues: u4 (ref), LocalPlayer (copy)
        u4 = LocalPlayer:GetAttribute("S_FastMode") == true;
    end);
else
    u4 = false;
end;

local math_ceil = math.ceil;
local math_max = math.max;
local task_delay = task.delay;
local task_cancel = task.cancel;
local coroutine_running = coroutine.running;

local function Track(p5, p6) -- Line: 23
    -- upvalues: u2 (copy)
    local v7 = u2[p5];

    if not v7 then
        v7 = {};
        u2[p5] = v7;
    end;

    v7[p6] = true;
end;

local function Untrack(p8) -- Line: 32
    -- upvalues: u2 (copy), coroutine_running (copy)
    local v9 = u2[p8];

    if v9 then
        v9[coroutine_running()] = nil;

        if next(v9) == nil then
            u2[p8] = nil;
        end;
    end;
end;

local function RestoreRate(p10) -- Line: 42
    -- upvalues: u3 (copy)
    local v11 = u3[p10];

    if v11 then
        u3[p10] = nil;
        p10.Rate = v11;
    end;
end;

local function EmitNow(p12, p13) -- Line: 50
    -- upvalues: u4 (ref), math_ceil (copy)
    if type(p13) == "number" then
        if u4 then
            p13 = math_ceil(p13 * 0.5);
        end;

        p12:Emit(p13);
    end;
end;

local function EndEmit(p14) -- Line: 56
    -- upvalues: u2 (copy), coroutine_running (copy), u3 (copy)
    local v15 = u2[p14];

    if v15 then
        v15[coroutine_running()] = nil;

        if next(v15) == nil then
            u2[p14] = nil;
        end;
    end;

    if p14.Parent == nil then
        return;
    end;

    p14.Enabled = false;
    local v16 = u3[p14];

    if v16 then
        u3[p14] = nil;
        p14.Rate = v16;
    end;
end;

local function StartEmit(p17, p18, p19) -- Line: 63
    -- upvalues: u2 (copy), coroutine_running (copy), u4 (ref), math_ceil (copy), u3 (copy), task_delay (copy), EndEmit (copy)
    local v20 = u2[p17];

    if v20 then
        v20[coroutine_running()] = nil;

        if next(v20) == nil then
            u2[p17] = nil;
        end;
    end;

    if p17.Parent == nil then
        return;
    end;

    if type(p18) == "number" then
        if u4 then
            p18 = math_ceil(p18 * 0.5);
        end;

        p17:Emit(p18);
    end;

    if p19 > 0 then
        if u4 and (u3[p17] == nil and p17.ClassName == "ParticleEmitter") then
            local Rate = p17.Rate;
            u3[p17] = Rate;
            p17.Rate = Rate * 0.5;
        end;

        p17.Enabled = true;
        local v21 = task_delay(p19, EndEmit, p17);
        local v22 = u2[p17];

        if not v22 then
            v22 = {};
            u2[p17] = v22;
        end;

        v22[v21] = true;
    end;
end;

function v1.Add(p23: any, p24: number?, p25: number?) -- Line: 78
    -- upvalues: task_delay (copy), math_max (copy), StartEmit (copy), u2 (copy), u4 (ref), math_ceil (copy)
    if p23.Parent == nil then
        return;
    end;

    local Attributes = p23:GetAttributes();
    local EmitCount = Attributes.EmitCount;
    local v26 = p24 or (Attributes.EmitDuration or -1);
    local v27 = p25 or (Attributes.EmitDelay or -1);

    if v27 <= 0 and v26 <= 0 then
        if type(EmitCount) == "number" then
            if u4 then
                EmitCount = math_ceil(EmitCount * 0.5);
            end;

            p23:Emit(EmitCount);
        end;

        return;
    end;

    local v28 = task_delay(math_max(v27, 0), StartEmit, p23, EmitCount, v26);
    local v29 = u2[p23];

    if not v29 then
        v29 = {};
        u2[p23] = v29;
    end;

    v29[v28] = true;
end;

function v1.Remove(p30) -- Line: 92
    -- upvalues: u2 (copy), task_cancel (copy), u3 (copy)
    local v31 = u2[p30];

    if v31 then
        u2[p30] = nil;

        for i in v31 do
            task_cancel(i);
        end;
    end;

    if p30.Parent == nil then
        return;
    end;

    p30.Enabled = false;
    local v32 = u3[p30];

    if v32 then
        u3[p30] = nil;
        p30.Rate = v32;
    end;
end;

return v1;