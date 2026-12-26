-- ModuleScript: Bezier
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/BeamLightning/Bezier

-- Decompiled with Potassium's decompiler.

local v1 = {};

local function combinations(p2, p3) -- Line: 3
    if p3 == 0 or p3 == p2 then
        return 1;
    end;

    if p2 < p3 then
        return 0;
    end;

    local v4 = 1;

    for i = p2, p2 - p3 + 1, -1 do
        v4 = v4 * i;
        local _ = i;
    end;

    local v5 = 1;

    for i = 1, p3 do
        v5 = v5 * i;
        local _ = i;
    end;

    return v4 / v5;
end;

local function BezierCurve(p6, p7) -- Line: 21
    local v8 = #p7 - 1;
    local v9 = Vector3.new(0, 0, 0);

    for i = 0, v8 do
        local v10 = math.pow(1 - p6, v8 - i) * math.pow(p6, i);
        local v11, v12;

        if i == 0 or i == v8 then
            v11 = i;
            v12 = 1;
        elseif v8 < i then
            v11 = i;
            v12 = 0;
        else
            v11 = i;
            local v13 = 1;

            for i2 = v8, v8 - i + 1, -1 do
                v13 = v13 * i2;
                local _ = i2;
            end;

            local v14 = 1;

            for i2 = 1, v11 do
                v14 = v14 * i2;
                local _ = i2;
            end;

            v12 = v13 / v14;
        end;

        v9 = v9 + p7[v11 + 1] * (v10 * v12);
    end;

    return v9;
end;

local function MoveObjectAlongBezierCurve(p15, p16, p17) -- Line: 33
    -- upvalues: BezierCurve (copy)
    local v18 = tick();
    local v19 = 0;

    while v19 < p17 and p15:GetAttribute("HitboxHit") == nil do
        local math_min_ret = math.min(1, (v19 + 0.01) / p17);
        local v20 = BezierCurve(math.min(1, v19 / p17), p16);
        local v21 = BezierCurve(math_min_ret, p16);
        p15.Position = v20;
        p15.CFrame = CFrame.lookAt(p15.Position, v21);
        task.wait(0.01);
        v19 = tick() - v18;
    end;
end;

function v1.GenerateBezierPoints(p22, p23) -- Line: 49
    -- upvalues: BezierCurve (copy)
    local v24 = {};

    for i = 0, p23 do
        local v25 = BezierCurve(i / p23, p22);
        table.insert(v24, v25);
        local _ = i;
    end;

    return v24;
end;

function v1.CreateBezier(u26: userdata, u27: number, u28: userdata, u29: any) -- Line: 58
    -- upvalues: MoveObjectAlongBezierCurve (copy)
    task.spawn(function() -- Line: 59
        -- upvalues: MoveObjectAlongBezierCurve (ref), u26 (copy), u28 (copy), u27 (copy), u29 (copy)
        MoveObjectAlongBezierCurve(u26, u28, u27);

        if u29 then
            u29();
        end;
    end);
end;

function v1.CreateRandomBezier(u30: userdata, u31: string, u32: vector, p33: vector, p34: number, u35: number, u36: any) -- Line: 65
    -- upvalues: MoveObjectAlongBezierCurve (copy)
    local u37 = nil;
    local CFrame_lookAt_ret = CFrame.lookAt(u32, p33);
    local v38 = CFrame_lookAt_ret.RightVector * math.random(-p34, p34);
    local math_random_ret = math.random(0, p34);
    local v39 = CFrame_lookAt_ret.UpVector * math_random_ret;
    local u40, u41;

    if u31 == "Quadratic" then
        u40 = p33;
        u41 = u32:Lerp(u40, math.random(10, 90) * 0.01) + v38 + v39;
    else
        u41 = nil;
        u40 = nil;
    end;

    if u31 == "Cubic" then
        u37 = p33;
        local v42 = math.random(10, 35) * 0.01;
        local v43 = math.random(40, 65) * 0.01;
        local v44 = CFrame_lookAt_ret.RightVector * math.random(-p34, p34);
        local v45 = CFrame_lookAt_ret.UpVector * math.random(-math_random_ret, p34);
        u41 = u32:Lerp(u37, v42) + v38 + v39;
        u40 = u32:Lerp(u37, v43) + v44 + v45;
    end;

    task.spawn(function() -- Line: 100
        -- upvalues: u31 (copy), u32 (copy), u41 (ref), u40 (ref), u37 (ref), MoveObjectAlongBezierCurve (ref), u30 (copy), u35 (copy), u36 (copy)
        local v46 = nil;
        local v47;

        if u31 == "Quadratic" then
            v47 = { u32, u41, u40 };
        else
            v47 = u31 == "Cubic" and {
                u32,
                u41,
                u40,
                u37
            } or v46;
        end;

        MoveObjectAlongBezierCurve(u30, v47, u35);

        if u36 then
            u36();
        end;
    end);
end;

return v1;