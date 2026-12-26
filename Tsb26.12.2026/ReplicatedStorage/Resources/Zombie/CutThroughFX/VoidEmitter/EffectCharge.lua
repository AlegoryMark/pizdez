-- ModuleScript: EffectCharge
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectCharge

-- Decompiled with Potassium's decompiler.

local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local EffectFlipbook = require(script.Parent.EffectFlipbook);
local u1 = {
    Kit = nil,
    Defaults = {
        Direction = "In",
        SpreadAngle = 180,
        FacePath = true,
        SyncPosition = true,
        EmitCount = 12,
        EmitDuration = 0,
        DestroyDelay = 0.6,
        Rate = 8,
        Range = NumberRange.new(35, 55),
        Bend = NumberRange.new(5, 45),
        Easing_Curve = NumberSequence.new(0, 1),
        EffectDuration = NumberRange.new(0.5)
    },
    Directions = { "In", "Out" }
};
local Defaults = u1.Defaults;

function u1.Duration(p2, p3) -- Line: 18
    -- upvalues: EffectMath (copy), Get (copy)
    local v4 = EffectMath.Sample(Get(p2, "EffectDuration"), 0, 0.5, p3);

    return math.clamp(v4, 0.01, 600);
end;

function u1.Template(p5) -- Line: 22
    local v6 = p5:FindFirstChildOfClass("Part");

    if v6 then
        return v6;
    end;

    for _, child in p5:GetChildren() do
        if child:IsA("BasePart") then
            return child;
        end;
    end;

    return nil;
end;

local function scatter(p7, p8) -- Line: 32
    local math_clamp_ret = math.clamp(p8, 0, 180);
    local math_rad_ret = math.rad(math_clamp_ret);
    local v9 = p7:NextNumber(math.cos(math_rad_ret), 1);
    local math_max_ret = math.max(0, 1 - v9 * v9);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v10 = p7:NextNumber(0, 6.283185307179586);
    local v11 = math_sqrt_ret * math.cos(v10);
    local v12 = math_sqrt_ret * math.sin(v10);

    return Vector3.new(v11, v12, -v9);
end;

local function sideways(p13, p14, p15) -- Line: 40
    local v16 = p13:Dot(Vector3.new(0, 1, 0));
    local Unit = p13:Cross(math.abs(v16) > 0.99 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)).Unit;
    local Unit2 = Unit:Cross(p13).Unit;

    return (Unit * math.cos(p14) + Unit2 * math.sin(p14)) * p15;
end;

local function at(p17, p18) -- Line: 47
    local v19 = 1 - p18;

    return p17[1] * (v19 * v19 * v19) + p17[2] * (3 * v19 * v19 * p18) + p17[3] * (3 * v19 * p18 * p18) + p17[4] * (p18 * p18 * p18);
end;

local function plan(p20) -- Line: 52
    -- upvalues: scatter (copy), EffectMath (copy), Defaults (copy), Get (copy), sideways (copy)
    local source = p20.source;
    local Random_new_ret = Random.new(math.floor(p20.seed * 1000000) + 13);
    local v21 = scatter(Random_new_ret, EffectMath.Number(source, "SpreadAngle", Defaults.SpreadAngle)) * EffectMath.Range(source, "Range", Defaults.Range, Random_new_ret);
    local v22 = Get(source, "Direction") ~= "Out";
    local v23 = not v22 and Vector3.new(0, 0, 0) or v21;
    local v24 = v22 and Vector3.new(0, 0, 0) or v21;
    local v25 = {
        v23,
        v23,
        v24,
        v24
    };
    local v26 = v24 - v23;

    if v26.Magnitude > 0.001 then
        local Unit = v26.Unit;
        local v27 = Random_new_ret:NextNumber(0, 6.283185307179586);
        local v28 = v27 + Random_new_ret:NextNumber(1.5707963267948966, 4.71238898038469);
        v25[2] = v23 + v26 / 3 + sideways(Unit, v27, EffectMath.Range(source, "Bend", Defaults.Bend, Random_new_ret));
        v25[3] = v23 + v26 * 2 / 3 + sideways(Unit, v28, EffectMath.Range(source, "Bend", Defaults.Bend, Random_new_ret));
    end;

    p20.chargePoints = v25;
end;

local function base(p29) -- Line: 70
    -- upvalues: Get (copy), EffectMath (copy)
    if Get(p29.source, "SyncPosition") == false or not p29.source.Parent then
        return p29.chargeOrigin;
    end;

    return EffectMath.Frame(p29.source);
end;

local function frameAt(p30, p31, p32) -- Line: 75
    -- upvalues: Get (copy)
    local chargePoints = p30.chargePoints;
    local v33 = 1 - p31;
    local v34 = p32:PointToWorldSpace(chargePoints[1] * (v33 * v33 * v33) + chargePoints[2] * (3 * v33 * v33 * p31) + chargePoints[3] * (3 * v33 * p31 * p31) + chargePoints[4] * (p31 * p31 * p31));

    if Get(p30.source, "FacePath") ~= false then
        local chargePoints2 = p30.chargePoints;
        local math_max_ret = math.max(0, p31 - 0.02);
        local v35 = 1 - math_max_ret;
        local v36 = p32:PointToWorldSpace(chargePoints2[1] * (v35 * v35 * v35) + chargePoints2[2] * (3 * v35 * v35 * math_max_ret) + chargePoints2[3] * (3 * v35 * math_max_ret * math_max_ret) + chargePoints2[4] * (math_max_ret * math_max_ret * math_max_ret));
        local chargePoints3 = p30.chargePoints;
        local math_min_ret = math.min(1, p31 + 0.02);
        local v37 = 1 - math_min_ret;
        local v38 = p32:PointToWorldSpace(chargePoints3[1] * (v37 * v37 * v37) + chargePoints3[2] * (3 * v37 * v37 * math_min_ret) + chargePoints3[3] * (3 * v37 * math_min_ret * math_min_ret) + chargePoints3[4] * (math_min_ret * math_min_ret * math_min_ret)) - v36;

        if v38.Magnitude > 0.0001 then
            return CFrame.lookAt(v34, v34 + v38);
        end;
    end;

    return CFrame.new(v34) * p32.Rotation;
end;

local u39 = { "Fire", "Smoke", "Sparkles", "Highlight" };

local function legacyOff(p40) -- Line: 87
    -- upvalues: u39 (copy)
    for _, descendant in p40.visual:GetDescendants() do
        local v41 = descendant;

        for _, v in u39 do
            if v41:IsA(v) then
                v41.Enabled = false;
                break;
            end;
        end;
    end;
end;

function u1.Create(p42) -- Line: 99
    -- upvalues: u1 (copy), EffectMath (copy), plan (copy), frameAt (copy)
    local source = p42.source;
    local Kit = u1.Kit;
    local v43 = u1.Template(source);
    assert(v43, "Charge needs a Part to fly");
    p42.template = v43;
    p42.copyRoot = v43;
    p42.chargeFlight = u1.Duration(source, p42.seed);
    p42.chargeOrigin = EffectMath.Frame(source);
    plan(p42);
    local v44, v45 = Kit.Clone(v43, p42.folder);
    p42.visual = v44;
    p42.map = v45;
    p42.holder = p42.visual;
    local EmitOnFinish = p42.visual:FindFirstChild("EmitOnFinish");

    if EmitOnFinish then
        EmitOnFinish:Destroy();
    end;

    p42.chargeArrived = false;
    p42.chargeSetOff = nil;
    p42.childrenClosed = nil;
    Kit.Place(p42.visual, frameAt(p42, 0, p42.chargeOrigin));
end;

function u1.Update(p46, p47, p48) -- Line: 115
    -- upvalues: u1 (copy), plan (copy), legacyOff (copy), EffectMath (copy), Get (copy), frameAt (copy), base (copy), EffectFlipbook (copy)
    local source = p46.source;
    local Kit = u1.Kit;

    if p48 then
        p46.chargeFlight = u1.Duration(source, p46.seed);
        plan(p46);

        if p46.childrenClosed then
            legacyOff(p46);
        end;
    end;

    p46.chargeSetOff = p46.chargeSetOff or p46.realAge;
    p46.childClock = p46.realAge - p46.chargeSetOff;
    local v49 = p46.age / math.max(0.001, p46.chargeFlight);
    local math_clamp_ret = math.clamp(v49, 0, 1);
    local v50 = EffectMath.Ease(Get(source, "Easing_Curve"), math_clamp_ret, source, "Easing");
    Kit.Place(p46.visual, frameAt(p46, v50, base(p46)));

    if math_clamp_ret >= 1 and not p46.chargeArrived then
        p46.chargeArrived = true;
        p46.finishCFrame = p46.visual.CFrame;
        Kit.Close(p46);

        if p46.EmitFinish then
            p46.EmitFinish(p46.visual.CFrame, p46.visual.Size, p46.visual);
        end;
    end;

    local age = p46.age;

    if Get(source, "Transparency_Start") ~= nil or Get(source, "Transparency_End") ~= nil then
        p46.visual.Transparency = EffectMath.Animated(source, "Transparency", age, p46.chargeFlight, p46.template.Transparency, p46.seed);
    end;

    if Get(source, "Scale_Start") ~= nil or Get(source, "Scale_End") ~= nil then
        p46.visual.Size = EffectMath.Size(p46.template.Size * EffectMath.Animated(source, "Scale", age, p46.chargeFlight, 1, p46.seed));
    end;

    EffectFlipbook.Apply(source, p46.visual, age, p46.chargeFlight);
end;

return u1;