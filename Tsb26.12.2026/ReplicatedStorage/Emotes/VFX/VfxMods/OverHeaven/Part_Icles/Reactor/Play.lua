-- ModuleScript: Play
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Play

-- Decompiled with Potassium's decompiler.

local Trajectory = require(script.Parent.Parent.Rocks.Trajectory);
local Fields = require(script.Parent.Parent.Force.Fields);
local Driven = require(script.Parent.Driven);
local Support = require(script.Parent.Support);
local After = require(script.Parent.After);
local Crack = require(script.Parent.Crack);
local STATE = Driven.STATE;
local u1 = {};
u1.__index = u1;

function u1.new(p2, p3, p4, p5) -- Line: 78
    -- upvalues: u1 (copy)
    local v6 = setmetatable({}, u1);
    v6.pieces = p2;
    v6.settings = p3;
    v6.display = p4;
    v6.castRay = p5;
    v6.airTime = math.max(p3.MaxAirTime, 1);
    v6.pathRules = {
        offWalls = true,
        fromRest = true,
        airTime = v6.airTime
    };
    v6.clock = 0;
    v6.state = table.create(#p2, 0);
    v6.path = {};
    v6.pathStart = {};
    v6.pathBuilt = {};
    v6.gravity = {};
    v6.bounciness = {};
    v6.friction = {};
    v6.lastFrame = {};
    v6.landedAfter = {};
    v6.holdOf = {};
    v6.support = nil;
    v6.supportStale = false;
    v6.kicks = {};
    v6.flying = {};
    v6.driven = {};
    v6.track = {};
    v6.drivePosition = {};
    v6.driveRotation = {};
    v6.driveVelocity = {};
    v6.driveSpin = {};
    v6.pendingWake = {};
    v6.pendingPush = {};
    v6.cracked = {};
    v6.crackFrame = {};
    v6.pendingCrack = {};
    v6.recracking = {};
    v6.buildQueue = {};
    v6.moveIndices = {};
    v6.moveFrames = {};
    v6.moveCount = 0;
    v6.awake = 0;
    v6.hidden = 0;
    v6.placed = false;
    v6.phase = "live";
    v6.phaseTime = 0;
    v6.idleFor = 0;
    v6.times = {};

    return v6;
end;

function u1.watch(p7, p8) -- Line: 145
    if p7.phase ~= "live" then
        return false;
    end;

    if not p7.kicks[p8] then
        p7.kicks[p8] = {};
    end;

    p7.idleFor = 0;

    return true;
end;

function u1.strike(p9, p10) -- Line: 161
    if p9.phase ~= "live" then
        return false;
    end;

    local v11 = (p10.ended or not p9:watch(p10)) and {} or p9.kicks[p10];
    p9:_applyImpulse(p10, v11);
    p9.idleFor = 0;

    return true, v11;
end;

function u1.kickAgain(p12, p13, p14, p15) -- Line: 177
    if p12.phase ~= "live" then
        return;
    end;

    for _, v in ipairs(p15) do
        p14[v] = nil;
    end;

    p12:_applyImpulse(p13, p14);
    p12.idleFor = 0;
end;

function u1._takeTime(p16, p17) -- Line: 190
    local times = p16.times;
    local time = p17.time;

    if time and not table.find(times, time) then
        table.insert(times, time);
    end;

    local ownTime = p17.ownTime;

    if ownTime and not table.find(times, ownTime) then
        table.insert(times, ownTime);
    end;
end;

function u1._position(p18, p19) -- Line: 202
    if p18.state[p19] == 0 then
        return p18.pieces[p19].rest.Position;
    end;

    return p18.lastFrame[p19].Position;
end;

local function randomAxis(p20) -- Line: 209
    local v21 = p20() * 2 - 1;
    local v22 = p20() * 2 - 1;
    local v23 = p20() * 2 - 1;
    local Vector3_new_ret = Vector3.new(v21, v22, v23);

    return Vector3_new_ret.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret.Unit;
end;

function u1._holdOf(p24, p25) -- Line: 218
    local v26 = p24.holdOf[p25];

    if v26 == nil then
        local settings = p24.settings;
        v26 = settings.Hold * (1 + settings.HoldSpread * (settings.random() * 2 - 1));
        p24.holdOf[p25] = v26;
    end;

    return v26;
end;

function u1._rolled(p27, p28) -- Line: 229
    local settings = p27.settings;

    if p27.gravity[p28] == nil then
        p27.gravity[p28] = settings.rollGravity();
        p27.bounciness[p28] = settings.rollBounciness();
        p27.friction[p28] = settings.rollFriction();
    end;

    return p27.gravity[p28];
end;

function u1._launch(p29, p30, p31, p32, p33) -- Line: 240
    -- upvalues: Trajectory (copy)
    local settings = p29.settings;
    local v34 = p29.track[p30];

    if v34 and not v34.kept then
        p29.track[p30] = nil;
    elseif v34 then
        v34.kept = nil;
    end;

    p29:_rolled(p30);

    if p33.Magnitude < 0.0001 then
        local random = settings.random;
        local v35 = random() * 2 - 1;
        local v36 = random() * 2 - 1;
        local v37 = random() * 2 - 1;
        local Vector3_new_ret = Vector3.new(v35, v36, v37);
        p33 = (Vector3_new_ret.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret.Unit) * settings.rollTumble();
    end;

    p29.path[p30] = Trajectory.ballistic(p31.Position, p32, p31.Rotation, p33);
    p29.pathStart[p30] = p29.clock;
    p29.pathBuilt[p30] = false;
    p29.lastFrame[p30] = p31;
    table.insert(p29.buildQueue, p30);

    if p29.state[p30] ~= 1 then
        p29.state[p30] = 1;
        table.insert(p29.flying, p30);
    end;
end;

function u1._surfaced(p38, p39) -- Line: 266
    -- upvalues: Support (copy)
    local v40 = p38.pieces[p39];
    local rest = v40.rest;
    local v41 = Support.worldHalf(v40).Y + 0.02;
    local v42 = p38.castRay(rest.Position + Vector3.new(0, 1, 0) * v41, Vector3.new(0, 1, 0) * -v41);

    if v42 then
        return rest + Vector3.new(0, 1, 0) * (v42.Position.Y - rest.Position.Y + 0.02);
    end;

    return rest;
end;

function u1._push(p43, p44, p45) -- Line: 278
    -- upvalues: STATE (copy), Trajectory (copy)
    local v46 = p43.state[p44];

    if v46 == 3 or p43.pieces[p44].fixed then
        return;
    end;

    if v46 == 0 then
        if p43.placed then
            p43:_launch(p44, p43:_surfaced(p44), p45, Vector3.new(0, 0, 0));
            p43.supportStale = true;

            return;
        end;

        if p43.pendingPush[p44] then
            local pendingPush = p43.pendingPush;
            pendingPush[p44] = pendingPush[p44] + p45;

            return;
        end;

        if p43.awake + #p43.pendingWake >= p43.settings.MaxPieces then
            return;
        end;

        p43.pendingPush[p44] = p45;
        table.insert(p43.pendingWake, p44);

        return;
    end;

    if v46 == STATE then
        local driveVelocity = p43.driveVelocity;
        driveVelocity[p44] = driveVelocity[p44] + p45;

        return;
    end;

    local v47 = p43.clock - p43.pathStart[p44];
    local v48 = p43.gravity[p44];
    local v49 = Trajectory.evaluate(p43.path[p44], v47, v48);
    local v50, v51 = Trajectory.velocity(p43.path[p44], v47, v48);
    p43:_launch(p44, v49, v50 + p45, v51);
end;

function u1._applyImpulse(p52, p53, p54) -- Line: 313
    -- upvalues: Fields (copy), Crack (copy)
    local settings = p52.settings;
    local field = p53.field;
    local front = p53.front;
    local strength = p53.strength;
    local v55 = strength < 0;
    local v56 = p52.recracking[p53];

    for i, v in ipairs(p52.pieces) do
        local v57;

        if v56 then
            if v.strike == nil then
                v57 = false;
            else
                v57 = p52.state[i] == 0;
            end;
        else
            v57 = v56;
        end;

        if not (p54[i] or (p52.state[i] == 3 or (v.fixed or v57))) then
            local v58, v59, v60 = Fields.sample(field, p52:_position(i), v55);

            if v58 and v59 <= front then
                p54[i] = true;
                local v61 = Fields.sizeShare(v.size, p53.sizeResponse);
                local v62 = 1 + p53.variation * (settings.random() * 2 - 1);
                local v63 = strength * Fields.kept(p53.falloff, v60) * v61 * v62;

                if math.abs(v63) > p52:_holdOf(i) and not Crack.holds(v) then
                    p52:_push(i, v58 * Fields.throwSpeed(v63, p52:_rolled(i)));
                    p52:_takeTime(p53);
                elseif v.strike then
                    Crack.strike(p52, i);
                end;
            end;
        end;
    end;
end;

function u1._followForces(p64) -- Line: 340
    -- upvalues: Driven (copy)
    for i, v in pairs(p64.kicks) do
        if i.ended then
            p64.kicks[i] = nil;
        elseif i.actsAs == "Impulse" then
            p64:_applyImpulse(i, v);
        else
            Driven.capture(p64, i);
        end;
    end;
end;

function u1._wakePending(p65) -- Line: 353
    local pendingWake = p65.pendingWake;
    local v66 = 0;
    local v67 = 0;

    while v66 < #pendingWake and v67 < p65.settings.wakeBudget do
        v66 = v66 + 1;
        local v68 = pendingWake[v66];
        local v69 = p65.pendingPush[v68];
        p65.pendingPush[v68] = nil;
        v67 = v67 + (p65.display.wake(v68) or 1);
        p65.awake = p65.awake + 1;
        p65.hidden = p65.hidden + 1;
        p65:_launch(v68, p65.crackFrame[v68] or p65:_surfaced(v68), v69, Vector3.new(0, 0, 0));
    end;

    if v66 == 0 then
        return;
    end;

    p65.supportStale = true;
    local v70 = {};

    for i = v66 + 1, #pendingWake do
        table.insert(v70, pendingWake[i]);
        local _ = i;
    end;

    p65.pendingWake = v70;
end;

function u1._collapse(u71) -- Line: 382
    -- upvalues: Support (copy)
    u71.supportStale = false;
    local settings = u71.settings;

    if not settings.Collapse then
        return;
    end;

    if not u71.support then
        u71.support = Support.build(u71.pieces, settings.isAnchored);
    end;

    local v74 = Support.unsupported(u71.support, function(p72) -- Line: 391
        -- upvalues: u71 (copy)
        local v73;

        if u71.state[p72] == 0 then
            v73 = u71.pendingPush[p72] == nil;
        else
            v73 = false;
        end;

        return v73;
    end);

    for _, v in ipairs(v74) do
        u71:_push(v, Vector3.new(0, 0, 0));
    end;
end;

function u1._buildPaths(p75) -- Line: 400
    -- upvalues: Trajectory (copy)
    local buildQueue = p75.buildQueue;
    local math_min_ret = math.min(#buildQueue, p75.settings.buildBudget);

    if math_min_ret == 0 then
        return;
    end;

    for i = 1, math_min_ret do
        local v76 = buildQueue[i];
        local v77;

        if p75.state[v76] == 1 and not p75.pathBuilt[v76] then
            local v78 = p75.path[v76].segs[1];
            p75.path[v76] = Trajectory.build(v78.p0, v78.v0, v78.rot0, v78.w, p75.pieces[v76].halfExt, 1, p75.gravity[v76], p75.bounciness[v76], p75.friction[v76], p75.castRay, p75.pathRules);
            p75.pathBuilt[v76] = true;
            v77 = i;
        else
            v77 = i;
        end;
    end;

    local v79 = {};

    for i = math_min_ret + 1, #buildQueue do
        table.insert(v79, buildQueue[i]);
        local _ = i;
    end;

    p75.buildQueue = v79;
end;

function u1._flush(p80, p81) -- Line: 425
    local moveIndices = p80.moveIndices;
    local moveFrames = p80.moveFrames;

    for i = p81 + 1, p80.moveCount do
        moveIndices[i] = nil;
        moveFrames[i] = nil;
        local _ = i;
    end;

    p80.moveCount = p81;

    if p81 > 0 then
        p80.display.move(moveIndices, moveFrames, p81);
    end;
end;

function u1._moveFlying(p82) -- Line: 439
    -- upvalues: Trajectory (copy)
    local flying = p82.flying;
    local v83 = 1;
    local v84 = 0;

    while v83 <= #flying do
        local v85 = flying[v83];

        if p82.state[v85] == 1 then
            local v86 = p82.path[v85];
            local v87 = p82.clock - p82.pathStart[v85];

            if p82.pathBuilt[v85] and (v86.restT == (1 / 0) and p82.airTime < v87) then
                local v88 = #flying;
                flying[v83] = flying[v88];
                flying[v88] = nil;
                p82.state[v85] = 3;
                p82.display.drop(v85);
                p82.awake = p82.awake - 1;
            else
                local v89 = Trajectory.evaluate(v86, v87, p82.gravity[v85]);
                p82.lastFrame[v85] = v89;
                v84 = v84 + 1;
                p82.moveIndices[v84] = v85;
                p82.moveFrames[v84] = v89;

                if p82.pathBuilt[v85] and v86.restT <= v87 then
                    local v90 = #flying;
                    flying[v83] = flying[v90];
                    flying[v90] = nil;
                    p82.state[v85] = 2;
                    p82.landedAfter[v85] = v86.restT;
                else
                    v83 = v83 + 1;
                end;
            end;
        else
            local v91 = #flying;
            flying[v83] = flying[v91];
            flying[v91] = nil;
        end;
    end;

    return v84;
end;

function u1.step(p92, p93) -- Line: 484
    -- upvalues: After (copy), Crack (copy), Driven (copy)
    p92.clock = p92.clock + p93;

    if p92.phase == "fading" then
        return After.fade(p92, p93);
    end;

    if p92.phase == "returning" then
        return After.back(p92, p93);
    end;

    if p92.phase == "closing" then
        return After.close(p92, p93);
    end;

    p92:_followForces();
    p92:_wakePending();

    if p92.supportStale then
        p92:_collapse();
    end;

    p92:_buildPaths();
    p92:_flush(Crack.settle(p92, Driven.step(p92, p93, p92:_moveFlying())));

    if #p92.flying > 0 or (#p92.driven > 0 or (#p92.pendingWake > 0 or (#p92.pendingCrack > 0 or next(p92.kicks) ~= nil))) then
        p92.idleFor = 0;

        return "active";
    end;

    if p92.hidden == 0 then
        return "done";
    end;

    local After2 = p92.settings.After;
    local v94;

    if p92.awake > 0 then
        v94 = After.anyLanded(p92);
    else
        v94 = false;
    end;

    local v95 = After2 == "Return" and next(p92.crackFrame) ~= nil and true or v94;

    if After2 == "Stay" or not (p92.settings.closes and true or v95) then
        return "dormant";
    end;

    p92.idleFor = p92.idleFor + p93;

    if p92.idleFor >= p92.settings.AfterDelay then
        p92.phaseTime = 0;
        p92.phase = After.begin(p92);
    end;

    return "active";
end;

function u1.place(p96) -- Line: 533
    if p96.placed then
        return;
    end;

    p96.placed = true;

    for i in ipairs(p96.pieces) do
        p96.display.wake(i);
        p96.awake = p96.awake + 1;
        p96.hidden = p96.hidden + 1;
    end;
end;

function u1.restore(p97) -- Line: 547
    for i, v in ipairs(p97.pieces) do
        if p97.state[i] ~= 0 or (p97.placed or p97.crackFrame[i]) then
            p97.display.restore(i);
            p97.state[i] = 0;

            if v.retired then
                p97.state[i] = 3;
            end;
        end;
    end;

    p97.placed = false;
    p97.flying = {};
    p97.driven = {};
    p97.track = {};
    p97.pendingWake = {};
    p97.pendingPush = {};
    p97.cracked = {};
    p97.crackFrame = {};
    p97.pendingCrack = {};
    p97.buildQueue = {};
    p97.kicks = {};
    p97:_flush(0);
    p97.awake = 0;
    p97.hidden = 0;
    p97.phase = "live";
    p97.phaseTime = 0;
    p97.idleFor = 0;
end;

u1.RESTING = 0;
u1.FLYING = 1;
u1.LANDED = 2;
u1.GONE = 3;
u1.DRIVEN = STATE;

return u1;