-- ModuleScript: Driven
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Driven

-- Decompiled with Potassium's decompiler.

local Fields = require(script.Parent.Parent.Force.Fields);
local Trajectory = require(script.Parent.Parent.Rocks.Trajectory);
local v1 = {
    STATE = 4
};

local function support(p2, p3, p4) -- Line: 59
    local v5 = p2.XVector:Dot(p4);
    local v6 = math.abs(v5) * p3.X;
    local v7 = p2.YVector:Dot(p4);
    local v8 = v6 + math.abs(v7) * p3.Y;
    local v9 = p2.ZVector:Dot(p4);

    return v8 + math.abs(v9) * p3.Z;
end;

local function flowAt(p10, p11, p12) -- Line: 68
    -- upvalues: Fields (copy)
    local v13 = p10.pieces[p11];
    local v14 = Vector3.new(0, 0, 0);
    local v15 = false;

    for i in pairs(p10.kicks) do
        if i.actsAs == "Continuous" and not i.ended then
            local strength = i.strength;
            local v16, v17, v18 = Fields.sample(i.field, p12, strength < 0);

            if v16 and v17 <= i.front then
                local v19 = Fields.kept(i.falloff, v18) * Fields.sizeShare(v13.size, i.sizeResponse);
                local v20 = i.turbulence <= 0 and 1 or 1 + i.turbulence * 2 * math.noise(p10.clock * 1.7, p11 * 0.37, i.seed * 10);
                v14 = v14 + v16 * (math.abs(strength) * v19 * v20);
                v15 = true;
            end;
        end;
    end;

    local Magnitude = v14.Magnitude;

    return v14, Magnitude <= 0.0001 and 0 or math.clamp(v14.Y / (Magnitude * 0.25), 0, 1), v15;
end;

local function note(p21, p22, p23) -- Line: 97
    table.insert(p21.frames, p23);
    table.insert(p21.times, p22);
    p21.due = p22 + p21.every;

    if #p21.frames <= 160 then
        return;
    end;

    local v24 = {};
    local v25 = {};

    for i = 1, #p21.frames, 2 do
        table.insert(v24, p21.frames[i]);
        table.insert(v25, p21.times[i]);
        local _ = i;
    end;

    if v25[#v25] ~= p22 then
        table.insert(v24, p23);
        table.insert(v25, p22);
    end;

    p21.frames = v24;
    p21.times = v25;
    p21.every = p21.every * 2;
end;

function v1.poseAt(p26, p27) -- Line: 118
    local frames = p26.frames;
    local times = p26.times;
    local v28 = #times;

    if p27 <= times[1] then
        return frames[1];
    end;

    if times[v28] <= p27 then
        return frames[v28];
    end;

    local v29 = 1;

    while v28 - v29 > 1 do
        local v30 = (v29 + v28) // 2;

        if times[v30] <= p27 then
            v29 = v30;
            v30 = v28;
        end;

        v28 = v30;
    end;

    return frames[v29]:Lerp(frames[v28], (p27 - times[v29]) / (times[v28] - times[v29]));
end;

local function wayFrom(p31, p32, p33, p34) -- Line: 140
    -- upvalues: note (copy), Trajectory (copy)
    local v35 = p31.track[p32];

    if not v35 or v35.releasedAt ~= p31.pathStart[p32] then
        p31.track[p32] = {
            every = 0.05,
            due = 0.05,
            frames = { p33 },
            times = { 0 },
            started = p31.clock
        };

        return;
    end;

    local v36 = v35.releasedAt - v35.started;
    local every = v35.every;

    while every < p34 do
        note(v35, v36 + every, Trajectory.evaluate(p31.path[p32], every, p31.gravity[p32]));
        every = every + v35.every;
    end;

    note(v35, v36 + p34, p33);
    v35.releasedAt = nil;
end;

local function enter(p37, p38) -- Line: 156
    -- upvalues: Trajectory (copy), wayFrom (copy)
    local v39 = p37.clock - p37.pathStart[p38];
    local v40 = p37.gravity[p38];
    local v41 = Trajectory.evaluate(p37.path[p38], v39, v40);
    wayFrom(p37, p38, v41, v39);
    local v42, v43 = Trajectory.velocity(p37.path[p38], v39, v40);

    if v43.Magnitude < 0.0001 then
        v43 = p37.path[p38].segs[1].w;
    end;

    p37.drivePosition[p38] = v41.Position;
    p37.driveRotation[p38] = v41.Rotation;
    p37.driveVelocity[p38] = v42;
    p37.driveSpin[p38] = v43;
    p37.state[p38] = 4;
    table.insert(p37.driven, p38);
end;

function v1.capture(p44, p45) -- Line: 176
    -- upvalues: Fields (copy), enter (copy)
    local strength = p45.strength;
    local v46 = strength < 0;

    for i, v in ipairs(p44.pieces) do
        local v47 = p44.state[i];

        if v47 ~= 4 and v47 ~= 3 then
            local v48, v49, v50 = Fields.sample(p45.field, p44:_position(i), v46);

            if v48 and (v49 <= p45.front and math.abs(strength) * Fields.kept(p45.falloff, v50) * Fields.sizeShare(v.size, p45.sizeResponse) > p44:_holdOf(i)) then
                if v47 == 0 then
                    p44:_push(i, Vector3.new(0, 0, 0));
                elseif v47 == 1 or v47 == 2 then
                    enter(p44, i);
                end;

                p44:_takeTime(p45);
            end;
        end;
    end;
end;

local function advance(p51, p52, p53, p54, p55, p56, p57, p58) -- Line: 199
    -- upvalues: support (copy)
    local v59 = p51.pieces[p52];
    local v60 = p51.gravity[p52];
    local v61 = p54 + (p56 - p54) * math.min(6 * p58, 1) + Vector3.new(0, -v60 * (1 - p57) * p58, 0);
    local v62 = v61 * p58;
    local Vector3_new_ret = Vector3.new(v62.X, 0, v62.Z);
    local Magnitude = Vector3_new_ret.Magnitude;

    if Magnitude > 0.0001 then
        local v63 = Vector3_new_ret / Magnitude;
        local v64 = p51.castRay(p53, v63 * (Magnitude + support(p55, v59.halfExt, v63)));

        if v64 then
            local v65 = v62:Dot(v64.Normal);

            if v65 < 0 then
                v62 = v62 - v64.Normal * v65;
            end;

            local v66 = v61:Dot(v64.Normal);

            if v66 < 0 then
                v61 = v61 - v64.Normal * v66;
            end;
        end;
    end;

    local v67 = support(p55, v59.halfExt, Vector3.new(0, 1, 0));
    local castRay = p51.castRay;
    local v68 = -(v67 + math.max(-v62.Y, 0) + 0.1);
    local v69 = castRay(p53, (Vector3.new(0, v68, 0)));

    if v69 then
        local v70 = v69.Position.Y + v67;

        if p53.Y + v62.Y < v70 then
            v62 = Vector3.new(v62.X, v70 - p53.Y, v62.Z);

            if v61.Y < 0 then
                v61 = Vector3.new(v61.X, 0, v61.Z);
            end;
        end;
    end;

    local v71 = p51.driveSpin[p52];
    local Magnitude2 = v71.Magnitude;

    if Magnitude2 * p58 > 0.0001 then
        p55 = CFrame.fromAxisAngle(v71 / Magnitude2, Magnitude2 * p58) * p55;
    end;

    return p53 + v62, v61, p55;
end;

function v1.step(p72, p73, p74) -- Line: 245
    -- upvalues: flowAt (copy), advance (copy), note (copy)
    local driven = p72.driven;

    if #driven == 0 or p73 <= 0 then
        return p74;
    end;

    local math_ceil_ret = math.ceil(p73 / 0.016666666666666666);
    local math_clamp_ret = math.clamp(math_ceil_ret, 1, 3);
    local v75 = p73 / math_clamp_ret;
    local v76 = 1;

    while true do
        if v76 > #driven then
            return p74;
        end;

        local v77 = driven[v76];
        local v78 = p72.drivePosition[v77];
        local v79 = p72.driveVelocity[v77];
        local v80 = p72.driveRotation[v77];
        local v81 = true;

        for i = 1, math_clamp_ret do
            local v82, v83, v84 = flowAt(p72, v77, v78);

            if not v84 then
                v81 = false;
                break;
            end;

            v78, v79, v80 = advance(p72, v77, v78, v79, v80, v82, v83, v75);
            local _ = i;
        end;

        local v85 = v80 + v78;
        p72.lastFrame[v77] = v85;
        local v86 = p72.track[v77];
        local v87 = p72.clock - v86.started;

        if v81 then
            if v86.due <= v87 then
                note(v86, v87, v85);
            end;

            p72.drivePosition[v77] = v78;
            p72.driveVelocity[v77] = v79;
            p72.driveRotation[v77] = v80;
            p74 = p74 + 1;
            p72.moveIndices[p74] = v77;
            p72.moveFrames[p74] = v85;
            v76 = v76 + 1;
        else
            local v88 = #driven;
            driven[v76] = driven[v88];
            driven[v88] = nil;
            p72.state[v77] = 2;
            note(v86, v87, v85);
            v86.kept = true;
            v86.releasedAt = p72.clock;
            p72:_launch(v77, v85, v79, p72.driveSpin[v77]);
        end;
    end;
end;

return v1;