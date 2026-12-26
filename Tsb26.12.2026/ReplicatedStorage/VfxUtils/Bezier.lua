-- ModuleScript: Bezier
-- Path: ReplicatedStorage/VfxUtils/Bezier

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

function v1.CreateBezier(p21: userdata, p22: number, p23: userdata, p24: any) -- Line: 53
    -- upvalues: MoveObjectAlongBezierCurve (copy)
    MoveObjectAlongBezierCurve(p21, p23, p22);
    p24();
end;

function v1.CreateRandomBezier(u25: userdata, u26: string, u27: vector, p28: vector, p29: number, u30: number, u31: any) -- Line: 58
    -- upvalues: MoveObjectAlongBezierCurve (copy)
    local u32 = nil;
    local CFrame_lookAt_ret = CFrame.lookAt(u27, p28);
    local v33 = CFrame_lookAt_ret.RightVector * math.random(-p29, p29);
    local math_random_ret = math.random(0, p29);
    local v34 = CFrame_lookAt_ret.UpVector * math_random_ret;
    local u35, u36;

    if u26 == "Quadratic" then
        u35 = p28;
        u36 = u27:Lerp(u35, math.random(10, 90) * 0.01) + v33 + v34;
    else
        u36 = nil;
        u35 = nil;
    end;

    if u26 == "Cubic" then
        u32 = p28;
        local v37 = math.random(10, 35) * 0.01;
        local v38 = math.random(40, 65) * 0.01;
        local v39 = CFrame_lookAt_ret.RightVector * math.random(-p29, p29);
        local v40 = CFrame_lookAt_ret.UpVector * math.random(-math_random_ret, p29);
        u36 = u27:Lerp(u32, v37) + v33 + v34;
        u35 = u27:Lerp(u32, v38) + v39 + v40;
    end;

    task.spawn(function() -- Line: 97
        -- upvalues: u26 (copy), u27 (copy), u36 (ref), u35 (ref), u32 (ref), MoveObjectAlongBezierCurve (ref), u25 (copy), u30 (copy), u31 (copy)
        os.clock();
        local v41 = nil;
        local v42;

        if u26 == "Quadratic" then
            v42 = { u27, u36, u35 };
        else
            v42 = u26 == "Cubic" and {
                u27,
                u36,
                u35,
                u32
            } or v41;
        end;

        MoveObjectAlongBezierCurve(u25, v42, u30);
        u31();
    end);
end;

return v1;