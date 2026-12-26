-- ModuleScript: Ledges
-- Path: ReplicatedStorage/RaceGame/KartShared/Ledges

-- Decompiled with Potassium's decompiler.

local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local Course = require(script.Parent:WaitForChild("Course"));
local u2 = {
    is = function(p1) -- Line: 15, Name: is
        return p1:GetAttribute("Ledge") == true;
    end
};

function u2.stuck(p3, p4, p5) -- Line: 19
    -- upvalues: u2 (copy), KartConfig (copy)
    if not p4 then
        return false;
    end;

    if u2.is(p4.Instance) then
        p3.ledgeTime = (p3.ledgeTime or 0) + p5;

        return p3.ledgeTime >= KartConfig.LedgeGrace;
    end;

    p3.ledgeTime = 0;

    return false;
end;

local function awayFromTrack(p6, p7) -- Line: 31
    -- upvalues: Course (copy)
    local v8 = Course.locate(p6);

    if v8 then
        v8 = Course.sample(v8);
    end;

    local v9;

    if v8 then
        v9 = (p6 - v8) * Vector3.new(1, 0, 1);
    else
        v9 = p7 * Vector3.new(1, 0, 1);
    end;

    return v9.Magnitude <= 0.1 and Vector3.new(1, 0, 0) or v9.Unit;
end;

local function edgeThatWay(p10, p11, p12) -- Line: 38
    -- upvalues: KartConfig (copy)
    local v13 = workspace:Raycast(p10, p11 * KartConfig.LedgeThrow.Reach, p12);
    local v14;

    if v13 then
        v14 = v13.Distance;
    else
        v14 = KartConfig.LedgeThrow.Reach;
    end;

    for i = 4, v14, 4 do
        local v15 = workspace:Raycast(p10 + p11 * i, Vector3.new(0, -5 - KartConfig.GapFallDrop, 0), p12);

        if not v15 then
            return i;
        end;

        if v15.Position.Y > p10.Y - 5 + 0.6 then
            return nil;
        end;

        local _ = i;
    end;

    return nil;
end;

function u2.throw(p16, p17, p18) -- Line: 51
    -- upvalues: Course (copy), edgeThatWay (copy), KartConfig (copy)
    local v19 = workspace:Raycast(p16, Vector3.new(0, -5, 0), p18);
    local v20;

    if v19 then
        v20 = v19.Position.Y;
    else
        v20 = p16.Y;
    end;

    local Vector3_new_ret = Vector3.new(p16.X, v20 + 5, p16.Z);
    local v21 = Course.locate(p16);

    if v21 then
        v21 = Course.sample(v21);
    end;

    local v22;

    if v21 then
        v22 = (p16 - v21) * Vector3.new(1, 0, 1);
    else
        v22 = p17 * Vector3.new(1, 0, 1);
    end;

    local v23 = v22.Magnitude <= 0.1 and Vector3.new(1, 0, 0) or v22.Unit;
    local v24 = v23;
    local v25 = (1 / 0);
    local v26 = 0;

    for i = 0, 12 do
        local v27 = i;

        for i2 = -1, (i == 0 or i == 12) and -1 or 1, 2 do
            local v28 = CFrame.Angles(0, i2 * v27 * 0.2617993877991494, 0):VectorToWorldSpace(v23);
            local v29 = edgeThatWay(Vector3_new_ret, v28, p18);
            local v30 = not v29 and (1 / 0) or v29 * (v27 * 0.2 + 1);
            local v31;

            if v30 < v25 then
                v24 = v28;
                v26 = v29;
                v25 = v30;
                v31 = i2;
            else
                v31 = i2;
            end;
        end;
    end;

    local LedgeThrow = KartConfig.LedgeThrow;
    local math_clamp_ret = math.clamp(workspace.Gravity * (v26 + 6) / LedgeThrow.Fastest / 2, LedgeThrow.Up, LedgeThrow.Highest);
    local v32 = math_clamp_ret * 2 / workspace.Gravity;
    local v33 = p17 * Vector3.new(1, 0, 1);
    local v34 = v33:Dot(v24);
    local math_max_ret = math.max((v26 + 6) / v32, v34);

    return v24 * math.clamp(math_max_ret, LedgeThrow.Slowest, LedgeThrow.Fastest) + (v33 - v24 * v34) * KartConfig.GapFallCarry + Vector3.new(0, math_clamp_ret, 0);
end;

return u2;