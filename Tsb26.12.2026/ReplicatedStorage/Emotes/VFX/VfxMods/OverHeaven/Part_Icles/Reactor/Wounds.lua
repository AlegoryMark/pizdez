-- ModuleScript: Wounds
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Wounds

-- Decompiled with Potassium's decompiler.

local Ground = require(script.Parent.Ground);
local Sites = require(script.Parent.Sites);
local Pieces = require(script.Parent.Pieces);
local Recrack = require(script.Parent.Recrack);
local Index = require(script.Parent.Index);
local Fields = require(script.Parent.Parent.Force.Fields);
local Registry = require(script.Parent.Parent.Force.Registry);
local u1 = {};
u1.__index = u1;
u1.PATCH_REACH = 1.3;

function u1.new(p2) -- Line: 92
    -- upvalues: u1 (copy)
    local v3 = setmetatable({}, u1);
    v3.grounds = p2.grounds;
    v3.pieceCount = p2.pieceCount;
    v3.maxPieces = p2.maxPieces;
    v3.after = p2.after;
    v3.afterDelay = p2.afterDelay;
    v3.snap = p2.snap;
    v3.cut = p2.cut;
    v3.play = p2.play;
    v3.draw = p2.draw;
    v3.isCurrent = p2.isCurrent;
    v3.revive = p2.revive;
    v3.open = {};
    v3.groups = {};
    v3.struck = setmetatable({}, {
        __mode = "k"
    });

    return v3;
end;

local function jobOf(p4, p5, p6, p7, p8, p9, p10, p11) -- Line: 116
    -- upvalues: Sites (copy)
    local v12 = p5.maxU - p5.minU;
    local v13 = p5.maxV - p5.minV;
    local axis = p4.face.axis;
    local v14 = Sites.alongFace(axis, (p5.minU + p5.maxU) / 2, (p5.minV + p5.maxV) / 2, 0);
    local v15 = Sites.alongFace(axis, v12, v13, p4.size[axis]);
    local math_floor_ret = math.floor(p11 * (v12 * v13 / (4 * p8 * p8)) + 0.5);
    local math_max_ret = math.max(math_floor_ret, 2);
    local v16 = {
        size = v15,
        frame = p4.frame * CFrame.new(v14.X, v14.Y, v14.Z),
        hit = p6 - v14,
        reach = p7,
        count = Sites.count(v15, math_max_ret),
        seed = p9,
        face = p4.face
    };

    if p10 and (math.abs(v12 - 2 * p8) < 0.001 and math.abs(v13 - 2 * p8) < 0.001) then
        v16.whole = true;
        v16.variant = math.floor(p9 / 4) % 3;
        v16.hit = Sites.alongFace(axis, 0, 0, p4.face.side * p4.size[axis] / 2);
    end;

    return v16;
end;

local function settle(p17) -- Line: 144
    if p17.sheet and p17.sheet:isWhole() then
        p17.sheet = nil;
        p17.face = nil;
    end;
end;

local function livePieces(p18) -- Line: 152
    local v19 = 0;

    for _, v in ipairs(p18.play.pieces) do
        if not v.retired then
            v19 = v19 + 1;
        end;
    end;

    return v19;
end;

function u1._held(p20) -- Line: 164
    local v21 = 0;

    for _, v in ipairs(p20.open) do
        if not v.group.leaving then
            if v.play then
                local v22 = 0;

                for _, v2 in ipairs(v.play.pieces) do
                    if not v2.retired then
                        v22 = v22 + 1;
                    end;
                end;

                v21 = v21 + v22;
            else
                v21 = v21 + v.expected;
            end;
        end;
    end;

    return v21;
end;

function u1._send(p23, p24, p25, p26) -- Line: 180
    p24.sent = true;

    for _, v in ipairs(p24.wounds) do
        local play = v.play;

        if play and play.phase == "live" then
            play.settings.After = p25;
            play.settings.AfterDelay = 0;

            if p26 then
                play.settings.AfterTime = p26;
            end;
        end;
    end;
end;

function u1._leave(p27, p28) -- Line: 196
    p28.leaving = true;

    for _, v in ipairs(table.clone(p28.wounds)) do
        local play = v.play;

        if play.phase == "live" and (#play.flying > 0 or (#play.driven > 0 or #play.pendingWake > 0)) then
            p27:_close(v);
            local ground = v.ground;

            if ground.sheet and ground.sheet:isWhole() then
                ground.sheet = nil;
                ground.face = nil;
            end;
        end;
    end;

    p27:_send(p28, "Return", 0.25);
end;

local function beingCut(p29) -- Line: 208
    for _, v in ipairs(p29.wounds) do
        if not v.play then
            return true;
        end;
    end;

    return false;
end;

function u1._makeRoom(p30, p31, p32) -- Line: 220
    local v33 = 1;

    while true do
        while true do
            if v33 > #p30.groups or p30:_held() + p31 <= p30.maxPieces then
                return;
            end;

            local v34 = p30.groups[v33];

            if v34 == p32 or v34.leaving then
                break;
            end;

            local v35 = false;

            for _, v in ipairs(v34.wounds) do
                if not v.play then
                    v35 = true;
                    break;
                end;
            end;

            if v35 then
                v33 = v33 + 1;
            else
                p30:_leave(v34);

                if p30.groups[v33] == v34 then
                    v33 = v33 + 1;
                end;
            end;
        end;

        v33 = v33 + 1;
    end;
end;

function u1._draw(p36, p37) -- Line: 236
    local sheet = p37.sheet;
    local v38 = {};
    local v39 = false;

    for _, v in ipairs(p36.open) do
        if v.ground == p37 then
            if v.shown then
                v39 = true;
            else
                v38[v] = true;
            end;
        end;
    end;

    if sheet and v39 then
        p36.draw(p37, sheet:remainder(v38), p37.face);

        return;
    end;

    p36.draw(p37, nil, nil);
end;

function u1._close(p40, p41, p42) -- Line: 256
    if p41.closed then
        return;
    end;

    p41.closed = true;
    table.remove(p40.open, table.find(p40.open, p41));
    table.clear(p41.cracks);
    local group = p41.group;
    table.remove(group.wounds, table.find(group.wounds, p41));

    if #group.wounds == 0 then
        table.remove(p40.groups, table.find(p40.groups, group));
    end;

    if p41.display then
        p41.display.clear();
    end;

    local ground = p41.ground;

    if ground.sheet then
        ground.sheet:release(p41);
    end;

    if not p42 then
        p40:_draw(ground);
    end;
end;

local function touch(p43, p44) -- Line: 284
    p43.idle = 0;

    if p44.after and not p43.leaving then
        p43.after = p44.after;
        p43.delay = p44.afterDelay;
    end;
end;

function u1._closeGroup(p45, p46) -- Line: 293
    for _, v in ipairs(table.clone(p46.wounds)) do
        p45:_close(v);
    end;
end;

function u1._merge(p47, p48, p49) -- Line: 300
    if not p48 or p48 == p49 then
        return p49;
    end;

    if table.find(p47.groups, p49) >= table.find(p47.groups, p48) then
        local v50 = p49;
        p49 = p48;
        p48 = v50;
    end;

    for _, v in ipairs(p48.wounds) do
        v.group = p49;
        table.insert(p49.wounds, v);
    end;

    table.remove(p47.groups, table.find(p47.groups, p48));

    return p49;
end;

local function stillOpen(u51, u52) -- Line: 317
    return function() -- Line: 318
        -- upvalues: u52 (copy), u51 (copy)
        local v53 = not u52.closed and u51.isCurrent();

        return v53;
    end;
end;

function u1._crackAgain(u54, u55, p56) -- Line: 325
    -- upvalues: Recrack (copy)
    local play = u55.play;

    if play then
        if play:watch(p56) then
            local group = u55.group;
            group.idle = 0;

            if p56.after and not group.leaving then
                group.after = p56.after;
                group.delay = p56.afterDelay;
            end;

            u54:_makeRoom(p56.pieces or u54.pieceCount, u55.group);
            local settings = play.settings;
            local v57 = 0;

            for _, v in ipairs(u55.play.pieces) do
                if not v.retired then
                    v57 = v57 + 1;
                end;
            end;

            local v58 = u54.maxPieces - u54:_held();
            settings.MaxPieces = v57 + math.max(v58, 0);
            Recrack.request(u55, p56, play.kicks[p56], function() -- Line: 318
                -- upvalues: u55 (copy), u54 (copy)
                local v59 = not u55.closed and u54.isCurrent();

                return v59;
            end, u54.revive);
        end;

        return;
    end;

    table.insert(u55.waiting, p56);
end;

function u1._show(u60, u61, p62, p63) -- Line: 342
    -- upvalues: Pieces (copy), Recrack (copy)
    if u61.closed or not u60.isCurrent() then
        return;
    end;

    local ground = u61.ground;
    local v64 = {};
    local v65 = {};

    for i, v in ipairs(p62) do
        local v66 = p63[i];

        if v66 and #v66 >= 2 then
            Pieces.ofSet(v64, ground.part, v.frame, v66, v65, {
                size = v.size,
                face = v.face
            });
        else
            local v67 = Pieces.ofBlock(ground.part, v.frame, v.size);
            v67.fixed = true;
            v67.siblings = v65;
            table.insert(v64, v67);
            table.insert(v65, #v64);
        end;
    end;

    local v68, v69 = u60.play(v64, u61.record);
    u61.play = v68;
    u61.display = v69;
    u61.shown = true;
    v68.settings.After = "Stay";
    local group = u61.group;
    local record = u61.record;
    group.idle = 0;

    if record.after and not group.leaving then
        group.after = record.after;
        group.delay = record.afterDelay;
    end;

    v69.wake(1);
    u60:_draw(ground);
    v68:strike(u61.record);

    for _, v in ipairs(u61.waiting) do
        local v70, v71 = v68:strike(v);

        if v70 then
            local group2 = u61.group;
            group2.idle = 0;

            if v.after and not group2.leaving then
                group2.after = v.after;
                group2.delay = v.afterDelay;
            end;

            Recrack.request(u61, v, v71, function() -- Line: 318
                -- upvalues: u61 (copy), u60 (copy)
                local v72 = not u61.closed and u60.isCurrent();

                return v72;
            end, u60.revive);
        end;
    end;

    table.clear(u61.waiting);
    u60.revive();
end;

function u1._crack(u73, p74, p75, p76, p77) -- Line: 386
    -- upvalues: Sites (copy), Ground (copy), Fields (copy), jobOf (copy)
    local size = p74.size;
    local v78 = p74.frame:PointToObjectSpace(p76);

    if p77 < (v78 - Sites.hitIn(size, v78)).Magnitude then
        return;
    end;

    local v79, v80 = Sites.face(size, v78);
    local face = p74.face;

    if face and (face.axis ~= v79 or face.side ~= v80) then
        return;
    end;

    if not face then
        p74.face = {
            axis = v79,
            side = v80
        };
        local v81, v82 = Sites.faceAxes(v79);
        p74.uAxis = v81;
        p74.vAxis = v82;
        p74.sheet = Ground.new(size[p74.uAxis] / 2, size[p74.vAxis] / 2, u73.snap);
    end;

    local sheet = p74.sheet;
    local v83 = v78[p74.uAxis];
    local v84 = v78[p74.vAxis];
    local v85 = p77 * 1.3;
    local v86 = sheet:touching(v83 - v85, v84 - v85, v83 + v85, v84 + v85);
    local v87 = nil;

    for _, v in ipairs(v86) do
        if not v.closed then
            if v.group.sent then
                u73:_closeGroup(v.group);
            else
                v87 = u73:_merge(v87, v.group);
            end;
        end;
    end;

    for _, v in ipairs(v86) do
        if not v.closed then
            u73:_crackAgain(v, p75);
        end;
    end;

    if not Fields.reachesAny(p75.field, p74.frame, Sites.probes(size, v79, v80, v83, v84, p77), p75.strength < 0) then
        if p74.sheet and p74.sheet:isWhole() then
            p74.sheet = nil;
            p74.face = nil;
        end;

        return;
    end;

    local v88 = p75.pieces or u73.pieceCount;
    local u89 = {
        ground = p74,
        record = p75,
        cracks = {},
        waiting = {},
        pieceCount = u73.pieceCount
    };
    local v90 = sheet:claim(u89, v83, v84, v85);
    local v91 = false;

    for _, v in ipairs(v90) do
        local math_max_ret = math.max(v.minU - v83, 0, v83 - v.maxU);
        local math_max_ret2 = math.max(v.minV - v84, 0, v84 - v.maxV);

        if math_max_ret * math_max_ret + math_max_ret2 * math_max_ret2 <= p77 * p77 then
            v91 = true;
        end;
    end;

    if not v91 then
        sheet:release(u89);

        if p74.sheet and p74.sheet:isWhole() then
            p74.sheet = nil;
            p74.face = nil;
        end;

        return;
    end;

    u89.centre = p74.frame:PointToWorldSpace(Sites.alongFace(v79, v83, v84, v80 * size[v79] / 2));
    u89.radius = v85 * 1.4142135623730951 * 1.5;

    if not v87 then
        v87 = {
            idle = 0,
            sent = false,
            leaving = false,
            wounds = {},
            after = u73.after,
            delay = u73.afterDelay
        };
        table.insert(u73.groups, v87);
    end;

    u89.group = v87;
    table.insert(v87.wounds, u89);
    v87.idle = 0;
    table.insert(u73.open, u89);
    local v92 = Sites.seedAt(p76);
    u89.expected = 0;
    local u93 = {};

    for i, v in ipairs(v90) do
        u93[i] = jobOf(p74, v, v78, p77, v85, v92 + i * 7919, #v90 == 1, v88);
        u89.expected = u89.expected + (u93[i].count + 1);
    end;

    u73:_makeRoom(0, nil);
    u73.cut(u93, function(p94) -- Line: 471
        -- upvalues: u73 (copy), u89 (copy), u93 (copy)
        u73:_show(u89, u93, p94);
    end);
end;

function u1.strike(p95, p96) -- Line: 476
    if p96.actsAs ~= "Impulse" then
        return;
    end;

    local Position = p96.field.origin.Position;
    local range = p96.field.range;
    local v97 = p95.struck[p96];

    if v97 and (v97 - Position).Magnitude < range * 0.5 then
        return;
    end;

    p95.struck[p96] = Position;

    for _, v in ipairs(p95.grounds) do
        p95:_crack(v, p96, Position, range);
    end;
end;

function u1.watch(p98, p99) -- Line: 493
    -- upvalues: Index (copy)
    local v100 = false;

    for _, v in ipairs(p98.open) do
        if v.play and (Index.reaches(p99.field, v.centre, v.radius) and v.play:watch(p99)) then
            v100 = true;
        end;
    end;

    return v100;
end;

function u1.step(p101, p102, p103, p104) -- Line: 503
    -- upvalues: Registry (copy)
    local v105 = "done";

    for _, v in ipairs(p101.groups) do
        v.busy = false;
    end;

    local v106 = 1;

    while v106 <= #p101.open do
        local v107 = p101.open[v106];
        local v108;

        if v107.play then
            local v109 = p104 and 0 or (p103 or Registry.slowest(v107.play.times));
            v108 = v107.play:step(p102 * math.max(v109, 0));
        else
            v108 = "active";
        end;

        if v108 == "done" then
            p101:_close(v107);
            local ground = v107.ground;

            if ground.sheet and ground.sheet:isWhole() then
                ground.sheet = nil;
                ground.face = nil;
            end;
        else
            v106 = v106 + 1;

            if v108 == "active" then
                v107.group.busy = true;
                v105 = "active";
            elseif v105 == "done" then
                v105 = "dormant";
            end;
        end;
    end;

    for _, v in ipairs(p101.groups) do
        if v.busy then
            v.idle = 0;
        elseif not v.sent and v.after ~= "Stay" then
            v105 = "active";

            if not p104 then
                v.idle = v.idle + p102;

                if v.idle >= v.delay then
                    p101:_send(v, v.after, nil);
                end;
            end;
        end;
    end;

    return v105;
end;

function u1.restore(p110) -- Line: 549
    for _, v in ipairs(table.clone(p110.open)) do
        p110:_close(v, true);
    end;

    p110.groups = {};

    for _, v in ipairs(p110.grounds) do
        p110.draw(v, nil, nil);
        v.sheet = nil;
        v.face = nil;
    end;
end;

function u1.busy(p111) -- Line: 562
    for _, v in ipairs(p111.open) do
        if not v.play then
            return true;
        end;
    end;

    return false;
end;

function u1.count(p112) -- Line: 571
    local v113 = 0;

    for _, v in ipairs(p112.open) do
        if v.play then
            local v114 = 0;

            for _, v2 in ipairs(v.play.pieces) do
                if not v2.retired then
                    v114 = v114 + 1;
                end;
            end;

            v113 = v113 + v114;
        end;
    end;

    return #p112.open, v113;
end;

return u1;