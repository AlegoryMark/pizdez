-- ModuleScript: EmitterBursts
-- Path: ReplicatedStorage/RaceGame/Part_Icles/EmitterBursts

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
local u2 = {};
local u3 = nil;

function u1.running() -- Line: 36
    -- upvalues: u2 (copy)
    return #u2;
end;

function u1.step(p4) -- Line: 40
    -- upvalues: u2 (copy), u3 (ref)
    local v5 = #u2;

    while v5 >= 1 do
        local v6 = u2[v5];
        local v7 = not v6.stillCurrent();

        if not v7 then
            v6.elapsed = v6.elapsed + p4;
            v7 = v6.elapsed >= v6.duration - 1e-6;
        end;

        if v7 then
            u2[v5] = u2[#u2];
            u2[#u2] = nil;
        else
            local emitter = v6.emitter;
            v6.owed = v6.owed + p4 * emitter.Rate * math.clamp(emitter.TimeScale, 0, 1);
            local math_floor_ret = math.floor(v6.owed);

            if math_floor_ret > 0 then
                v6.owed = v6.owed - math_floor_ret;
                v6.emit(emitter, v6.count * math_floor_ret);
            end;
        end;

        v5 = v5 - 1;
    end;

    if #u2 == 0 and u3 then
        u3:Disconnect();
        u3 = nil;
    end;
end;

local function emitNative(p8, p9) -- Line: 69
    p8:Emit(p9);
end;

function u1.start(p10, p11, p12, p13, p14, p15) -- Line: 73
    -- upvalues: emitNative (copy), u2 (copy), u3 (ref), RunService (copy), u1 (copy)
    if p11 <= 0 then
        return;
    end;

    local v16 = p14 or emitNative;

    if not p15 then
        v16(p10, p11);
    end;

    if p12 <= 0 then
        return;
    end;

    table.insert(u2, {
        elapsed = 0,
        owed = 0,
        emitter = p10,
        count = p11,
        duration = p12,
        stillCurrent = p13,
        emit = v16
    });

    if not u3 then
        u3 = RunService.Heartbeat:Connect(u1.step);
    end;
end;

return u1;