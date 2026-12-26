-- ModuleScript: Log
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Log

-- Decompiled with Potassium's decompiler.

local u1 = {
    enabled = true
};

function u1.print(...) -- Line: 20
    -- upvalues: u1 (copy)
    if u1.enabled then
        print(...);
    end;
end;

function u1.warn(...) -- Line: 24
    -- upvalues: u1 (copy)
    if u1.enabled then
        warn(...);
    end;
end;

return u1;