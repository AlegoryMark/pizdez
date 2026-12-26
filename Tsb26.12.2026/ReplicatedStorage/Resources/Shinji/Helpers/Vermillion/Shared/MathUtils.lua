-- ModuleScript: MathUtils
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Shared/MathUtils

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local u1 = {};
local Random_new_ret = Random.new();
u1.Random = Random_new_ret;

function u1.Lerp(p2: number, p3: number, p4: number) -- Line: 9
    return p2 + (p3 - p2) * p4;
end;

function u1.InverseLerp(p5: number, p6: number, p7: number) -- Line: 13
    return p5 == p6 and 0 or (p7 - p5) / (p6 - p5);
end;

function u1.MapRange(p8: number, p9: number, p10: number, p11: number, p12: number) -- Line: 18
    if p9 == p10 then
        return p11;
    end;

    return p11 + (p12 - p11) * ((p8 - p9) / (p10 - p9));
end;

function u1.Clamp01(p13: number) -- Line: 24
    return p13 < 0 and 0 or (p13 > 1 and 1 or p13);
end;

function u1.SmoothStep(p14: number) -- Line: 30
    -- upvalues: u1 (copy)
    local v15 = u1.Clamp01(p14);

    return v15 * v15 * (3 - v15 * 2);
end;

function u1.SmootherStep(p16: number) -- Line: 35
    -- upvalues: u1 (copy)
    local v17 = u1.Clamp01(p16);

    return v17 * v17 * v17 * (v17 * (v17 * 6 - 15) + 10);
end;

function u1.Approach(p18: number, p19: number, p20: number) -- Line: 40
    if p18 < p19 then
        return math.min(p18 + p20, p19);
    end;

    return math.max(p18 - p20, p19);
end;

function u1.RoundTo(p21: number, p22: number) -- Line: 47
    if p22 <= 0 then
        return p21;
    end;

    return math.round(p21 / p22) * p22;
end;

function u1.Sign(p23: number) -- Line: 52
    return p23 > 0 and 1 or (p23 < 0 and -1 or 0);
end;

function u1.Wrap(p24: number, p25: number, p26: number) -- Line: 58
    local v27 = p26 - p25;

    if v27 <= 0 then
        return p25;
    end;

    return p25 + ((p24 - p25) % v27 + v27) % v27;
end;

function u1.PingPong(p28: number, p29: number) -- Line: 64
    if p29 <= 0 then
        return 0;
    end;

    local v30 = p28 % (p29 * 2);

    if v30 < 0 then
        v30 = v30 + p29 * 2;
    end;

    if p29 < v30 then
        return p29 * 2 - v30;
    end;

    return v30;
end;

function u1.EaseValue(p31: number, p32: any, p33: any) -- Line: 72
    -- upvalues: TweenService (copy), u1 (copy)
    return TweenService:GetValue(u1.Clamp01(p31), p32 or Enum.EasingStyle.Quad, p33 or Enum.EasingDirection.Out);
end;

function u1.RandomUnit() -- Line: 80
    -- upvalues: Random_new_ret (copy)
    local v34 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local v35 = Random_new_ret:NextNumber(-1, 1);
    local math_max_ret = math.max(0, 1 - v35 * v35);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v36 = math_sqrt_ret * math.cos(v34);
    local v37 = math_sqrt_ret * math.sin(v34);

    return Vector3.new(v36, v35, v37);
end;

function u1.GetPerpendiculars(p38: vector) -- Line: 87
    local Unit = p38:Cross(math.abs(p38.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0)).Unit;

    return Unit, Unit:Cross(p38).Unit;
end;

function u1.RandomVectorInCone(p39: vector, p40: number) -- Line: 94
    -- upvalues: u1 (copy), Random_new_ret (copy)
    if p39.Magnitude < 1e-9 then
        return u1.RandomUnit();
    end;

    local Unit = p39.Unit;
    local v41 = Random_new_ret:NextNumber(math.cos(p40), 1);
    local v42 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local math_max_ret = math.max(0, 1 - v41 * v41);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local Perpendiculars, v43 = u1.GetPerpendiculars(Unit);

    return Perpendiculars * (math_sqrt_ret * math.cos(v42)) + v43 * (math_sqrt_ret * math.sin(v42)) + Unit * v41;
end;

function u1.RandomInSphere(p44: number, p45: boolean?) -- Line: 105
    -- upvalues: u1 (copy), Random_new_ret (copy)
    if p45 then
        return u1.RandomUnit() * p44;
    end;

    return u1.RandomUnit() * (p44 * Random_new_ret:NextNumber(0, 1) ^ 0.3333333333333333);
end;

function u1.RandomInDisc(p46: number) -- Line: 110
    -- upvalues: Random_new_ret (copy)
    local v47 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local v48 = Random_new_ret:NextNumber(0, 1);
    local v49 = p46 * math.sqrt(v48);
    local v50 = v49 * math.cos(v47);
    local v51 = v49 * math.sin(v47);

    return Vector3.new(v50, 0, v51);
end;

function u1.RandomInRing(p52: number, p53: number) -- Line: 116
    -- upvalues: Random_new_ret (copy)
    local v54 = Random_new_ret:NextNumber(0, 6.283185307179586);
    local v55 = Random_new_ret:NextNumber(p52 * p52, p53 * p53);
    local math_sqrt_ret = math.sqrt(v55);
    local v56 = math_sqrt_ret * math.cos(v54);
    local v57 = math_sqrt_ret * math.sin(v54);

    return Vector3.new(v56, 0, v57);
end;

function u1.BiasedRandom(p58: number, p59: number, p60: number) -- Line: 122
    -- upvalues: Random_new_ret (copy)
    local v61 = Random_new_ret:NextNumber(0, 1);

    if p60 > 0 then
        v61 = v61 ^ (p60 + 1);
    elseif p60 < 0 then
        v61 = 1 - (1 - v61) ^ (1 - p60);
    end;

    return p58 + (p59 - p58) * v61;
end;

function u1.PolarToVector3(p62: number, p63: number, p64: number) -- Line: 132
    local math_sin_ret = math.sin(p63);
    local v65 = p64 * math_sin_ret * math.cos(p62);
    local v66 = p64 * math.cos(p63);
    local v67 = p64 * math_sin_ret * math.sin(p62);

    return Vector3.new(v65, v66, v67);
end;

function u1.SafeUnit(p68: vector, p69: vector?) -- Line: 141
    return p68.Magnitude < 1e-9 and (p69 or Vector3.new(0, 0, 1)) or p68.Unit;
end;

local u70 = {};
u70.__index = u70;

function u70.Step(p71: table, p72: number) -- Line: 164
    local v73 = p71.Frequency * 2 * 3.141592653589793;
    local Damping = p71.Damping;
    local v74 = p71.Position - p71.Target;
    local Velocity = p71.Velocity;

    if Damping < 1 then
        local v75 = v73 * math.sqrt(1 - Damping * Damping);
        local math_cos_ret = math.cos(v75 * p72);
        local math_sin_ret = math.sin(v75 * p72);
        local math_exp_ret = math.exp(-Damping * v73 * p72);
        p71.Position = math_exp_ret * (v74 * math_cos_ret + (Velocity + Damping * v73 * v74) / v75 * math_sin_ret) + p71.Target;
        p71.Velocity = math_exp_ret * (Velocity * math_cos_ret - (Velocity * Damping * v73 + v74 * v73 * v73) / v75 * math_sin_ret);
    else
        local math_exp_ret = math.exp(-v73 * p72);
        p71.Position = (v74 + (Velocity + v73 * v74) * p72) * math_exp_ret + p71.Target;
        p71.Velocity = (Velocity - (Velocity + v73 * v74) * v73 * p72) * math_exp_ret;
    end;

    return p71.Position;
end;

function u70.SetTarget(p76: table, p77: number) -- Line: 188
    p76.Target = p77;
end;

function u70.Snap(p78: table, p79: number) -- Line: 192
    p78.Position = p79;
    p78.Velocity = 0;
end;

function u70.Impulse(p80: table, p81: number) -- Line: 197
    p80.Velocity = p80.Velocity + p81;
end;

function u70.IsSettled(p82: table, p83: number?) -- Line: 201
    local v84 = p83 or 0.001;
    local v85;

    if math.abs(p82.Position - p82.Target) < v84 then
        v85 = math.abs(p82.Velocity) < v84;
    else
        v85 = false;
    end;

    return v85;
end;

function u1.Spring(p86: number, p87: number?, p88: number?) -- Line: 206
    -- upvalues: u70 (copy)
    return setmetatable({
        Velocity = 0,
        Position = p86,
        Target = p86,
        Frequency = p87 or 4,
        Damping = p88 or 1
    }, u70);
end;

return u1;