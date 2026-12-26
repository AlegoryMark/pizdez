-- ModuleScript: Fields
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Force/Fields

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {
    Front = CFrame.new(),
    Back = CFrame.Angles(0, 3.141592653589793, 0),
    Right = CFrame.Angles(0, -1.5707963267948966, 0),
    Left = CFrame.Angles(0, 1.5707963267948966, 0),
    Top = CFrame.Angles(1.5707963267948966, 0, 0),
    Bottom = CFrame.Angles(-1.5707963267948966, 0, 0)
};

function u1.orient(p3, p4) -- Line: 37
    -- upvalues: u2 (copy)
    return p3 * (u2[p4] or u2.Front);
end;

function u1.new(p5, p6, p7) -- Line: 42
    local v8 = {
        shape = p5,
        origin = p6,
        range = p7.Range,
        inner = p7.Inner,
        halfWidth = p7.Width / 2,
        halfHeight = p7.Height / 2,
        height = p7.Height
    };
    local math_clamp_ret = math.clamp(p7.Angle, 0, 360);
    local v9 = math.rad(math_clamp_ret) / 2;
    v8.cosHalfAngle = math.cos(v9);
    v8.lift = p7.Lift;
    v8.spin = p7.Spin;
    v8.pull = p7.Pull;

    return v8;
end;

local function lifted(p10, p11) -- Line: 59
    if p11 == 0 then
        return p10;
    end;

    local v12 = p10 + Vector3.new(0, 1, 0) * p11;
    local Magnitude = v12.Magnitude;

    if Magnitude < 0.0001 then
        return p10;
    end;

    return v12 / Magnitude;
end;

local function sampleRadial(p13, p14, p15, p16) -- Line: 71
    local v17 = p14 - p13.origin.Position;
    local Magnitude = v17.Magnitude;

    if p13.range < Magnitude or Magnitude < p13.inner then
        return nil;
    end;

    local v18;

    if Magnitude > 0.0001 then
        v18 = v17 / Magnitude;

        if p15 and v18:Dot(p13.origin.LookVector) < p13.cosHalfAngle then
            return nil;
        end;
    else
        v18 = Vector3.new(0, 1, 0);
    end;

    if p16 then
        v18 = -v18;
    end;

    local lift = p13.lift;

    if lift ~= 0 then
        local v19 = v18 + Vector3.new(0, 1, 0) * lift;
        local Magnitude2 = v19.Magnitude;

        if Magnitude2 >= 0.0001 then
            v18 = v19 / Magnitude2;
        end;
    end;

    return v18, Magnitude, Magnitude / p13.range;
end;

local function sampleLinear(p20, p21, p22) -- Line: 90
    local v23 = p20.origin:PointToObjectSpace(p21);
    local v24 = -v23.Z;

    if p20.range < v24 or v24 < p20.inner then
        return nil;
    end;

    if math.abs(v23.X) > p20.halfWidth or math.abs(v23.Y) > p20.halfHeight then
        return nil;
    end;

    local LookVector = p20.origin.LookVector;

    if p22 then
        LookVector = -LookVector;
    end;

    local lift = p20.lift;

    if lift ~= 0 then
        local v25 = LookVector + Vector3.new(0, 1, 0) * lift;
        local Magnitude = v25.Magnitude;

        if Magnitude >= 0.0001 then
            LookVector = v25 / Magnitude;
        end;
    end;

    return LookVector, v24, v24 / p20.range;
end;

u1.VORTEX_UNDER = 0.1;

local function sampleVortex(p26, p27, p28) -- Line: 113
    local LookVector = p26.origin.LookVector;
    local v29 = p27 - p26.origin.Position;
    local v30 = v29:Dot(LookVector);

    if v30 < -p26.height * 0.1 or p26.height < v30 then
        return nil;
    end;

    local v31 = v29 - LookVector * v30;
    local Magnitude = v31.Magnitude;

    if p26.range < Magnitude or Magnitude < p26.inner then
        return nil;
    end;

    local RightVector = p26.origin.RightVector;

    if Magnitude > 0.0001 then
        RightVector = v31 / Magnitude;
    end;

    local v32 = LookVector:Cross(RightVector) * p26.spin - RightVector * p26.pull + LookVector * p26.lift;

    if p28 then
        v32 = -v32;
    end;

    return v32, Magnitude, Magnitude / p26.range;
end;

function u1.sample(p33, p34, p35) -- Line: 137
    -- upvalues: sampleLinear (copy), sampleVortex (copy), sampleRadial (copy)
    if p33.range <= 0 then
        return nil;
    end;

    local shape = p33.shape;

    if shape == "Linear" then
        return sampleLinear(p33, p34, p35);
    end;

    if shape == "Vortex" then
        return sampleVortex(p33, p34, p35);
    end;

    return sampleRadial(p33, p34, shape == "Cone", p35);
end;

function u1.frontSpeed(p36, p37) -- Line: 152
    return (p37 <= 0 or p36 <= 0) and 0 or p36 / p37;
end;

function u1.kept(p38, p39) -- Line: 161
    local v40 = 1 - math.clamp(p38, 0, 1) * p39;

    return math.max(v40, 0);
end;

function u1.reachesAny(p41, p42, p43, p44) -- Line: 169
    -- upvalues: u1 (copy)
    for _, v in ipairs(p43) do
        if u1.sample(p41, p42:PointToWorldSpace(v), p44) then
            return true;
        end;
    end;

    return false;
end;

function u1.sizeShare(p45, p46) -- Line: 178
    return (p46 <= 0 or p45 <= 0) and 1 or math.clamp((4 / p45) ^ p46, 0.1, 1);
end;

function u1.throwSpeed(p47, p48) -- Line: 188
    local v49 = math.abs(p47) * math.max(p48, 10);

    return math.sqrt(v49);
end;

return u1;