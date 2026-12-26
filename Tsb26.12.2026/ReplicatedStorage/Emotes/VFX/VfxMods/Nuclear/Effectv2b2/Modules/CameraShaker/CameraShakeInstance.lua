-- ModuleScript: CameraShakeInstance
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Nuclear/Effectv2b2/Modules/CameraShaker/CameraShakeInstance

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local Vector3_new = Vector3.new;
local math_noise = math.noise;
u1.CameraShakeState = {
    FadingIn = 0,
    FadingOut = 1,
    Sustained = 2,
    Inactive = 3
};

function u1.new(p2, p3, p4, p5) -- Line: 28
    -- upvalues: Vector3_new (copy), u1 (copy)
    local v6 = p2 / 6;
    local v7 = p4 == nil and 0 or p4;
    local v8 = p5 == nil and 0 or p5;
    local v9 = type(v6) == "number";
    assert(v9, "Magnitude must be a number");
    local v10 = type(p3) == "number";
    assert(v10, "Roughness must be a number");
    local v11 = type(v7) == "number";
    assert(v11, "FadeInTime must be a number");
    local v12 = type(v8) == "number";
    assert(v12, "FadeOutTime must be a number");
    local v13 = {
        DeleteOnInactive = true,
        roughMod = 1,
        magnMod = 1,
        _camShakeInstance = true,
        Magnitude = v6,
        Roughness = p3,
        PositionInfluence = Vector3_new(),
        RotationInfluence = Vector3_new(),
        fadeOutDuration = v8,
        fadeInDuration = v7,
        sustain = v7 > 0,
        currentFadeTime = v7 > 0 and 0 or 1,
        tick = Random.new():NextNumber(-100, 100)
    };

    return setmetatable(v13, u1);
end;

function u1.UpdateShake(p14, p15) -- Line: 59
    -- upvalues: math_noise (copy), Vector3_new (copy)
    local tick = p14.tick;
    local currentFadeTime = p14.currentFadeTime;
    local v16 = Vector3_new(math_noise(tick, 0) * 0.5, math_noise(0, tick) * 0.5, math_noise(tick, tick) * 0.5);

    if p14.fadeInDuration > 0 and p14.sustain then
        if currentFadeTime < 1 then
            currentFadeTime = currentFadeTime + p15 / p14.fadeInDuration;
        elseif p14.fadeOutDuration > 0 then
            p14.sustain = false;
        end;
    end;

    if not p14.sustain then
        currentFadeTime = currentFadeTime - p15 / p14.fadeOutDuration;
    end;

    if p14.sustain then
        p14.tick = tick + p15 * p14.Roughness * p14.roughMod;
    else
        p14.tick = tick + p15 * p14.Roughness * p14.roughMod * currentFadeTime;
    end;

    p14.currentFadeTime = currentFadeTime;

    return v16 * p14.Magnitude * p14.magnMod * currentFadeTime;
end;

function u1.StartFadeOut(p17, p18) -- Line: 95
    if p18 == 0 then
        p17.currentFadeTime = 0;
    end;

    p17.fadeOutDuration = p18;
    p17.fadeInDuration = 0;
    p17.sustain = false;
end;

function u1.StartFadeIn(p19, p20) -- Line: 105
    if p20 == 0 then
        p19.currentFadeTime = 1;
    end;

    p19.fadeInDuration = p20 or p19.fadeInDuration;
    p19.fadeOutDuration = 0;
    p19.sustain = true;
end;

function u1.GetScaleRoughness(p21) -- Line: 115
    return p21.roughMod;
end;

function u1.SetScaleRoughness(p22, p23) -- Line: 120
    p22.roughMod = p23;
end;

function u1.GetScaleMagnitude(p24) -- Line: 125
    return p24.magnMod;
end;

function u1.SetScaleMagnitude(p25, p26) -- Line: 130
    p25.magnMod = p26;
end;

function u1.GetNormalizedFadeTime(p27) -- Line: 135
    return p27.currentFadeTime;
end;

function u1.IsShaking(p28) -- Line: 140
    return p28.currentFadeTime > 0 and true or p28.sustain;
end;

function u1.IsFadingOut(p29) -- Line: 145
    return not p29.sustain and p29.currentFadeTime > 0;
end;

function u1.IsFadingIn(p30) -- Line: 150
    local v31;

    if p30.currentFadeTime < 1 then
        v31 = p30.sustain and p30.fadeInDuration > 0;
    else
        v31 = false;
    end;

    return v31;
end;

function u1.GetState(p32) -- Line: 155
    -- upvalues: u1 (copy)
    if p32:IsFadingIn() then
        return u1.CameraShakeState.FadingIn;
    end;

    if p32:IsFadingOut() then
        return u1.CameraShakeState.FadingOut;
    end;

    if p32:IsShaking() then
        return u1.CameraShakeState.Sustained;
    end;

    return u1.CameraShakeState.Inactive;
end;

return u1;