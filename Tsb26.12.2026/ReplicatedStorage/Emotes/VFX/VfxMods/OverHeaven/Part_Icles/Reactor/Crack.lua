-- ModuleScript: Crack
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Crack

-- Decompiled with Potassium's decompiler.

local u1 = {};

local function between(p2, p3) -- Line: 78
    local v4 = p2:Dot(p3);
    local math_clamp_ret = math.clamp(v4, -1, 1);
    local math_acos_ret = math.acos(math_clamp_ret);

    return math.deg(math_acos_ret);
end;

local function fromHit(p5) -- Line: 84
    local strike = p5.strike;
    local normal = strike.normal;
    local v6 = p5.rest.Position - strike.origin;
    local v7 = v6 - normal * v6:Dot(normal);
    local Magnitude = v7.Magnitude;

    if Magnitude > 0.0001 then
        return Magnitude / strike.reach, v7 / Magnitude;
    end;

    local v8 = normal:Cross(Vector3.new(1, 0, 0));

    if v8.Magnitude < 0.0001 then
        v8 = normal:Cross(Vector3.new(0, 0, 1));
    end;

    return 0, v8.Unit;
end;

function u1.share(p9) -- Line: 101
    -- upvalues: fromHit (copy)
    return fromHit(p9);
end;

function u1.holds(p10) -- Line: 106
    -- upvalues: u1 (copy)
    local v11;

    if p10.strike == nil then
        v11 = false;
    else
        v11 = u1.share(p10) >= 0.42;
    end;

    return v11;
end;

function u1.pose(p12, p13, p14) -- Line: 110
    -- upvalues: fromHit (copy)
    local strike = p12.strike;
    local normal = strike.normal;
    local v15, v16 = fromHit(p12);
    local v17 = strike.crust * 0.7;
    local v18, v19, v20;

    if v15 < 0.42 then
        local v21 = 1 - v15 / 0.42;
        v18 = -v17 * (0.19 + 0.81 * v21 ^ 1.3) * (0.7 + 0.6 * p13());
        v19 = (8 + 16 * v21) * (0.5 + p13());
        v20 = (p13() - 0.5) * 26;
    elseif v15 < 0.71 then
        local v22 = 1 - (v15 - 0.42) / 0.29;
        v18 = v17 * 0.17 * v22 * (0.5 + p13());
        v19 = -9 * v22 * (0.4 + p13());
        v20 = (p13() - 0.5) * 9 * v22;
    else
        v18 = v17 * 0.027 * (p13() - 0.5);
        v19 = (p13() - 0.5) * 1.2;
        v20 = 0;
    end;

    local v23 = v16:Cross(normal);
    local v24 = CFrame.fromAxisAngle(v23, (math.rad(v19))) * CFrame.fromAxisAngle(v16, (math.rad(v20)));
    local v25 = p14 or p12.rest;
    local v26 = (v25.Position - p12.rest.Position):Dot(normal);
    local Rotation = v25.Rotation;

    if v15 < 0.42 then
        Rotation = p12.rest.Rotation;
        v18 = v18 + (math.min(v26, 0) - v26);
    end;

    local math_clamp_ret = math.clamp(v18, -strike.crust * 0.95 - v26, strike.crust * 0.6 - v26);
    local v27 = v24 * Rotation;
    local v28 = p12.rest:VectorToObjectSpace(normal);
    local v29 = Rotation:VectorToWorldSpace(v28):Dot(normal);
    local math_clamp_ret2 = math.clamp(v29, -1, 1);
    local math_acos_ret = math.acos(math_clamp_ret2);
    local math_deg_ret = math.deg(math_acos_ret);
    local v30 = v27:VectorToWorldSpace(v28):Dot(normal);
    local math_clamp_ret3 = math.clamp(v30, -1, 1);
    local math_acos_ret2 = math.acos(math_clamp_ret3);
    local math_deg_ret2 = math.deg(math_acos_ret2);

    if math_deg_ret2 > 40 and math_deg_ret < math_deg_ret2 then
        v27 = Rotation:Lerp(v27, (math.clamp((40 - math_deg_ret) / (math_deg_ret2 - math_deg_ret), 0, 1)));
    end;

    return CFrame.new(v25.Position + normal * math_clamp_ret) * v27;
end;

function u1.strike(p31, p32) -- Line: 155
    -- upvalues: u1 (copy)
    if p31.cracked[p32] or (p31.state[p32] ~= 0 or p31.pendingPush[p32]) then
        return;
    end;

    local v33 = p31.pieces[p32];

    if v33.atEdge and u1.share(v33) >= 0.71 then
        return;
    end;

    p31.cracked[p32] = true;
    table.insert(p31.pendingCrack, p32);
end;

function u1.settle(p34, p35) -- Line: 168
    -- upvalues: u1 (copy)
    local pendingCrack = p34.pendingCrack;

    if #pendingCrack == 0 then
        return p35;
    end;

    local v36 = 0;
    local v37 = 0;

    while v36 < #pendingCrack and v37 < p34.settings.wakeBudget do
        v36 = v36 + 1;
        local v38 = pendingCrack[v36];

        if p34.state[v38] == 0 and not p34.pendingPush[v38] then
            v37 = v37 + (p34.display.wake(v38) or 1);
            p34.hidden = p34.hidden + 1;
            local v39 = u1.pose(p34.pieces[v38], p34.settings.random, p34.crackFrame[v38]);
            p34.crackFrame[v38] = v39;
            p35 = p35 + 1;
            p34.moveIndices[p35] = v38;
            p34.moveFrames[p35] = v39;
        end;
    end;

    local v40 = {};

    for i = v36 + 1, #pendingCrack do
        table.insert(v40, pendingCrack[i]);
        local _ = i;
    end;

    p34.pendingCrack = v40;

    return p35;
end;

function u1.returning(p41, p42, p43) -- Line: 198
    for i, v in pairs(p41.crackFrame) do
        if p41.state[i] == 0 then
            p43 = p43 + 1;
            p41.moveIndices[p43] = i;
            p41.moveFrames[p43] = v:Lerp(p41.pieces[i].rest, p42);
        end;
    end;

    return p43;
end;

return u1;