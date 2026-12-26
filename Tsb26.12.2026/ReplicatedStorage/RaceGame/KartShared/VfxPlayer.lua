-- ModuleScript: VfxPlayer
-- Path: ReplicatedStorage/RaceGame/KartShared/VfxPlayer

-- Decompiled with Potassium's decompiler.

local KartVFX = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartVFX");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local EffectBudget = require(script.Parent:WaitForChild("EffectBudget"));
local u1 = {};
local u2 = nil;

local function getHolder() -- Line: 11
    -- upvalues: u2 (ref)
    if u2 and u2.Parent then
        return u2;
    end;

    u2 = Instance.new("Part");
    u2.Name = "KartVfxHolder";
    u2.Anchored = true;
    u2.CanCollide = false;
    u2.CanQuery = false;
    u2.CanTouch = false;
    u2.Transparency = 1;
    u2.Size = Vector3.new(0.1, 0.1, 0.1);
    u2.CFrame = CFrame.identity;
    u2.Parent = workspace;

    return u2;
end;

local function lastsFor(p3) -- Line: 28
    local v4 = p3.TimeScale <= 0 and 1 or p3.TimeScale;

    return (p3:GetAttribute("EmitDelay") or 0) + (p3:GetAttribute("EmitDuration") or 0) + p3.Lifetime.Max / v4;
end;

local function scaled(p5, p6) -- Line: 34
    local v7 = {};

    for _, v in p5.Keypoints do
        table.insert(v7, NumberSequenceKeypoint.new(v.Time, v.Value * p6, v.Envelope * p6));
    end;

    return NumberSequence.new(v7);
end;

local function scaleEmitter(p8, p9) -- Line: 42
    -- upvalues: scaled (copy)
    p8.Size = scaled(p8.Size, p9);
    p8.Speed = NumberRange.new(p8.Speed.Min * p9, p8.Speed.Max * p9);
    p8.Acceleration = p8.Acceleration * p9;
end;

local function fire(u10) -- Line: 48
    -- upvalues: EffectBudget (copy)
    if not u10.Parent then
        return;
    end;

    local v11 = (u10:GetAttribute("EmitCount") or 1) * EffectBudget.share();
    local math_round_ret = math.round(v11);
    u10:Emit((math.max(1, math_round_ret)));
    local v12 = u10:GetAttribute("EmitDuration") or 0;

    if v12 > 0 then
        u10.Enabled = true;
        task.delay(v12, function() -- Line: 56
            -- upvalues: u10 (copy)
            u10.Enabled = false;
        end);
    end;
end;

function u1.play(p13, p14, p15, p16) -- Line: 62
    -- upvalues: KartVFX (copy), EffectBudget (copy), KartConfig (copy), scaled (copy), fire (copy)
    local v17 = KartVFX:FindFirstChild(p13);

    if not (v17 and p14) then
        warn("VfxPlayer: no effect called", p13);

        return nil;
    end;

    if p14:IsA("BasePart") and not EffectBudget.near((p14.CFrame * (p15 or CFrame.identity)).Position, KartConfig.EffectRange) then
        return nil;
    end;

    local u18 = v17:Clone();
    u18.CFrame = (p15 or CFrame.identity) * v17.CFrame;
    u18.Parent = p14;
    local v19 = 0;

    for _, descendant in u18:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;

            if p16 and p16 ~= 1 then
                descendant.Size = scaled(descendant.Size, p16);
                descendant.Speed = NumberRange.new(descendant.Speed.Min * p16, descendant.Speed.Max * p16);
                descendant.Acceleration = descendant.Acceleration * p16;
            end;

            local v20 = descendant.TimeScale <= 0 and 1 or descendant.TimeScale;
            local v21 = (descendant:GetAttribute("EmitDelay") or 0) + (descendant:GetAttribute("EmitDuration") or 0) + descendant.Lifetime.Max / v20;
            v19 = math.max(v19, v21);
            local v22 = descendant:GetAttribute("EmitDelay") or 0;

            if v22 > 0 then
                task.delay(v22, fire, descendant);
            else
                fire(descendant);
            end;
        end;
    end;

    task.delay(v19 + 0.2, function() -- Line: 91
        -- upvalues: u18 (copy)
        u18:Destroy();
    end);

    return u18;
end;

function u1.playAt(p23, p24, p25) -- Line: 97
    -- upvalues: u1 (copy), u2 (ref)
    local play = u1.play;
    local v26;

    if u2 and u2.Parent then
        v26 = u2;
    else
        u2 = Instance.new("Part");
        u2.Name = "KartVfxHolder";
        u2.Anchored = true;
        u2.CanCollide = false;
        u2.CanQuery = false;
        u2.CanTouch = false;
        u2.Transparency = 1;
        u2.Size = Vector3.new(0.1, 0.1, 0.1);
        u2.CFrame = CFrame.identity;
        u2.Parent = workspace;
        v26 = u2;
    end;

    return play(p23, v26, p24, p25);
end;

function u1.attach(p27, p28, p29) -- Line: 101
    -- upvalues: KartVFX (copy)
    local v30 = KartVFX:FindFirstChild(p27);

    if not (v30 and p28) then
        warn("VfxPlayer: no effect called", p27);

        return nil;
    end;

    local v31 = v30:Clone();
    v31.CFrame = (p29 or CFrame.identity) * v30.CFrame;
    v31.Parent = p28;

    for _, descendant in v31:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = true;
        end;
    end;

    return v31;
end;

function u1.stop(u32) -- Line: 118
    if not (u32 and u32.Parent) then
        return;
    end;

    local v33 = 0;

    for _, descendant in u32:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
            v33 = math.max(v33, descendant.Lifetime.Max / (descendant.TimeScale <= 0 and 1 or descendant.TimeScale));
        end;
    end;

    task.delay(v33 + 0.2, function() -- Line: 130
        -- upvalues: u32 (copy)
        u32:Destroy();
    end);
end;

return u1;