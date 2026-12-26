-- ModuleScript: Spring
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Spring

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2, p3, p4) -- Line: 4
    -- upvalues: u1 (copy)
    local v5 = setmetatable({}, u1);
    v5.Position = p2 or Vector3.new(0, 0, 0);
    v5.Velocity = Vector3.new(0, 0, 0);
    v5.Target = v5.Position;
    v5.Speed = p3 or 5;
    v5.Damping = p4 or 0.8;
    v5._lastTime = os.clock();

    return v5;
end;

function u1.Update(p6) -- Line: 15
    local os_clock_ret = os.clock();
    local v7 = os_clock_ret - p6._lastTime;
    p6._lastTime = os_clock_ret;
    p6.Velocity = p6.Velocity + ((p6.Target - p6.Position) * (p6.Speed * p6.Speed) - p6.Velocity * (2 * p6.Damping * p6.Speed)) * v7;
    p6.Position = p6.Position + p6.Velocity * v7;

    return p6.Position;
end;

return u1;