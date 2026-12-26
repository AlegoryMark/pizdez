-- ModuleScript: Rest
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Rest

-- Decompiled with Potassium's decompiler.

local u1 = {
    Enabled = false,
    Focused = true,
    AwakeUntil = 0,
    Period = 0.25
};

function u1.Active() -- Line: 4
    -- upvalues: u1 (copy)
    local v2 = u1.Enabled and not u1.Focused and os.time() >= u1.AwakeUntil;

    return v2;
end;

function u1.Step(p3, p4) -- Line: 8
    -- upvalues: u1 (copy)
    local restCarry = p3.restCarry;

    if not u1.Active() then
        if not restCarry then
            return p4;
        end;

        p3.restCarry = nil;

        return p4 + restCarry;
    end;

    local v5 = (restCarry or 0) + p4;

    if v5 < u1.Period then
        p3.restCarry = v5;

        return nil;
    end;

    p3.restCarry = nil;

    return v5;
end;

return u1;