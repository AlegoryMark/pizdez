-- ModuleScript: Rest
-- Path: ReplicatedStorage/Resources/Shinji/OrbEvent/VoidEmitter/Runtime/Rest

-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = false,
    Focused = true,
    AwakeUntil = 0,
    Period = 0.25,
    Beat = 0.0095
};

function u1.Active() -- Line: 4
    -- upvalues: u1 (copy)
    local v2 = u1.Enabled and not u1.Focused and os.time() >= u1.AwakeUntil;

    return v2;
end;

function u1.Step(p3, p4) -- Line: 8
    -- upvalues: u1 (copy)
    local restCarry = p3.restCarry;

    if u1.Active() then
        local v5 = (restCarry or 0) + p4;

        if v5 < u1.Period then
            p3.restCarry = v5;

            return nil;
        end;

        p3.restCarry = nil;

        return v5;
    end;

    local v6 = p4 + (restCarry or 0);

    if v6 < u1.Beat then
        p3.restCarry = v6;

        return nil;
    end;

    p3.restCarry = nil;

    return v6;
end;

return u1;