-- ModuleScript: Bezier
-- Path: ReplicatedStorage/Resources/CosmicMods/BeamLightning/Bezier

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
    local Vector3_new_ret = Vector3.new();

    for i = 0, v8 do
        local v9 = math.pow(1 - p6, v8 - i) * math.pow(p6, i);
        local v10, v11;

        if i == 0 or i == v8 then
            v10 = i;
            v11 = 1;
        elseif v8 < i then
            v10 = i;
            v11 = 0;
        else
            v10 = i;
            local v12 = 1;

            for i2 = v8, v8 - i + 1, -1 do
                v12 = v12 * i2;
                local _ = i2;
            end;

            local v13 = 1;

            for i2 = 1, v10 do
                v13 = v13 * i2;
                local _ = i2;
            end;

            v11 = v12 / v13;
        end;

        Vector3_new_ret = Vector3_new_ret + p7[v10 + 1] * (v9 * v11);
    end;

    return Vector3_new_ret;
end;

local function MoveObjectAlongBezierCurve(p14, p15, p16) -- Line: 33
    -- upvalues: BezierCurve (copy)
    local v17 = tick();
    local v18 = 0;

    while v18 < p16 and p14:GetAttribute("HitboxHit") == nil do
        local math_min_ret = math.min(1, (v18 + 0.01) / p16);
        local v19 = BezierCurve(math.min(1, v18 / p16), p15);
        local v20 = BezierCurve(math_min_ret, p15);
        p14.Position = v19;
        p14.CFrame = CFrame.lookAt(p14.Position, v20);
        task.wait(0.01);
        v18 = tick() - v17;
    end;
end;

function v1.GenerateBezierPoints(p21, p22) -- Line: 50
    -- upvalues: BezierCurve (copy)
    local v23 = {};

    for i = 0, p22 do
        local v24 = BezierCurve(i / p22, p21);
        table.insert(v23, v24);
        local _ = i;
    end;

    return v23;
end;

function v1.CreateBezier(u25: userdata, u26: number, u27: userdata, u28: any) -- Line: 61
    -- upvalues: MoveObjectAlongBezierCurve (copy)
    task.spawn(function() -- Line: 62
        -- upvalues: MoveObjectAlongBezierCurve (ref), u25 (copy), u27 (copy), u26 (copy), u28 (copy)
        MoveObjectAlongBezierCurve(u25, u27, u26);

        if u28 then
            u28();
        end;
    end);
end;

function v1.CreateRandomBezier(u29: userdata, u30: string, u31: vector, p32: vector, p33: number, u34: number, u35: any) -- Line: 68
    -- upvalues: MoveObjectAlongBezierCurve (copy)
    local u36 = nil;
    local CFrame_lookAt_ret = CFrame.lookAt(u31, p32);
    local v37 = CFrame_lookAt_ret.RightVector * math.random(-p33, p33);
    local math_random_ret = math.random(0, p33);
    local v38 = CFrame_lookAt_ret.UpVector * math_random_ret;
    local u39, u40;

    if u30 == "Quadratic" then
        u39 = p32;
        u40 = u31:Lerp(u39, math.random(10, 90) * 0.01) + v37 + v38;
    else
        u40 = nil;
        u39 = nil;
    end;

    if u30 == "Cubic" then
        u36 = p32;
        local v41 = math.random(10, 35) * 0.01;
        local v42 = math.random(40, 65) * 0.01;
        local v43 = CFrame_lookAt_ret.RightVector * math.random(-p33, p33);
        local v44 = CFrame_lookAt_ret.UpVector * math.random(-math_random_ret, p33);
        u40 = u31:Lerp(u36, v41) + v37 + v38;
        u39 = u31:Lerp(u36, v42) + v43 + v44;
    end;

    task.spawn(function() -- Line: 103
        -- upvalues: u30 (copy), u31 (copy), u40 (ref), u39 (ref), u36 (ref), MoveObjectAlongBezierCurve (ref), u29 (copy), u34 (copy), u35 (copy)
        local v45 = nil;
        local v46;

        if u30 == "Quadratic" then
            v46 = { u31, u40, u39 };
        else
            v46 = u30 == "Cubic" and {
                u31,
                u40,
                u39,
                u36
            } or v45;
        end;

        MoveObjectAlongBezierCurve(u29, v46, u34);

        if u35 then
            u35();
        end;
    end);
end;

return v1;