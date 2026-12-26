-- ModuleScript: RocketStart
-- Path: ReplicatedStorage/RaceGame/KartShared/RocketStart

-- Decompiled with Potassium's decompiler.

local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local u1 = {
    Perfect = 2,
    Good = 1
};

function u1.grade(p2) -- Line: 8
    -- upvalues: KartConfig (copy), u1 (copy)
    if typeof(p2) ~= "number" then
        return nil;
    end;

    local math_abs_ret = math.abs(p2 - KartConfig.RocketStartLead);

    if math_abs_ret <= KartConfig.RocketStartPerfect then
        return u1.Perfect;
    end;

    if math_abs_ret <= KartConfig.RocketStartWindow then
        return u1.Good;
    end;

    return nil;
end;

function u1.grant(p3, p4) -- Line: 21
    -- upvalues: u1 (copy), KartConfig (copy)
    local v5;

    if p4 == u1.Perfect then
        v5 = KartConfig.RocketStartBoost;
    else
        v5 = KartConfig.RocketStartGoodBoost;
    end;

    p3.boostSpeed = KartConfig.MaxSpeed + v5.Speed;
    p3.boostTime = v5.Time;
    p3.boostTier = KartConfig.RocketStartBoostTier;
end;

return u1;