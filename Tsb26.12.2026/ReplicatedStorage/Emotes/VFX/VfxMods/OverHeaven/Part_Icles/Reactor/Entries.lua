-- ModuleScript: Entries
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Entries

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Range = require(script.Parent.Parent.Range);
local Play = require(script.Parent.Play);
local Pieces = require(script.Parent.Pieces);
local Support = require(script.Parent.Support);
local Display = require(script.Parent.Display);
local Shards = require(script.Parent.Shards);
local Sites = require(script.Parent.Sites);
local Recrack = require(script.Parent.Recrack);
local Wounds = require(script.Parent.Wounds);
local Patches = require(script.Parent.Patches);
local GroundDisplay = require(script.Parent.GroundDisplay);
local u1 = {};

local function playSettings(u2, p3) -- Line: 60
    -- upvalues: Range (copy)
    return {
        wakeBudget = 100,
        buildBudget = 150,
        Hold = u2.Hold,
        HoldSpread = u2.HoldSpread,
        Collapse = u2.Collapse,
        isAnchored = p3,
        After = u2.After,
        AfterDelay = u2.AfterDelay,
        AfterTime = u2.AfterTime,
        MaxPieces = u2.MaxPieces,
        MaxAirTime = u2.MaxAirTime,
        random = math.random,

        rollGravity = function() -- Line: 74, Name: rollGravity
            -- upvalues: Range (ref), u2 (copy)
            return Range.RandomValueFromRange(u2.Gravity);
        end,

        rollBounciness = function() -- Line: 77, Name: rollBounciness
            -- upvalues: Range (ref), u2 (copy)
            return Range.RandomValueFromRange(u2.Bounciness);
        end,

        rollFriction = function() -- Line: 80, Name: rollFriction
            -- upvalues: Range (ref), u2 (copy)
            return Range.RandomValueFromRange(u2.Friction);
        end,

        rollTumble = function() -- Line: 83, Name: rollTumble
            -- upvalues: Range (ref), u2 (copy)
            local v4 = Range.RandomValueFromRange(u2.TumbleSpeed);

            return math.rad(v4);
        end
    };
end;

local function hostFrame(p5) -- Line: 90
    if p5:IsA("Model") then
        return p5:GetPivot();
    end;

    return p5.CFrame;
end;

function u1.emitOrigin(p6) -- Line: 98
    if not p6 then
        return nil;
    end;

    local v7;

    if p6.EventOriginResolver then
        v7 = p6.EventOriginResolver();
    else
        v7 = nil;
    end;

    local v8 = v7 or p6.EventOriginCF;

    if v8 then
        return v8, p6.UseFullOrigin == true;
    end;

    return nil;
end;

local function hasGrounds(p9, p10) -- Line: 114
    -- upvalues: u1 (copy)
    local v11;

    if p9.Break == "Shards" and p9.ShardPattern == "Cracks" then
        v11 = u1.emitOrigin(p10) == nil;
    else
        v11 = false;
    end;

    return v11;
end;

local function makePlay(p12, p13, p14, u15, p16) -- Line: 122
    -- upvalues: RunService (copy), Display (copy), Support (copy), playSettings (copy), Play (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.RespectCanCollide = true;
    RaycastParams_new_ret.FilterDescendantsInstances = { p12:GetFolder(), p12:GetPoolFolder() };
    local v17 = RunService:IsServer() and not RunService:IsClient();
    local u18 = Display.new(u15, p12:GetFolder(), v17, p16);
    local wake = u18.wake;
    local u19 = {};

    function u18.wake(p20) -- Line: 132
        -- upvalues: wake (copy), u18 (copy), u19 (copy), Display (ref), u15 (copy), RaycastParams_new_ret (copy)
        local v21 = wake(p20);
        local v22 = u18.original(p20);

        if not (u19[v22] or Display.cracked(u15[p20])) then
            u19[v22] = true;
            RaycastParams_new_ret:AddToFilter(v22);
        end;

        return v21;
    end;

    local RaycastParams_new_ret2 = RaycastParams.new();
    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret2.RespectCanCollide = true;
    RaycastParams_new_ret2.FilterDescendantsInstances = { p13, p12:GetFolder(), p12:GetPoolFolder() };
    local v26 = playSettings(p14, function(p23) -- Line: 151, Name: isAnchored
        -- upvalues: u15 (copy), Support (ref), RaycastParams_new_ret2 (copy)
        local v24 = u15[p23];

        if v24.fixed then
            return true;
        end;

        local v25 = Support.worldHalf(v24).Y + 0.3;

        return workspace:Raycast(v24.rest.Position, Vector3.new(0, -v25, 0), RaycastParams_new_ret2) ~= nil;
    end);
    v26.closes = p16 == true;

    return Play.new(u15, v26, u18, function(p27, p28) -- Line: 142, Name: castRay
        -- upvalues: RaycastParams_new_ret (copy)
        return workspace:Raycast(p27, p28, RaycastParams_new_ret);
    end), u18;
end;

local function woundsOf(u29, u30, u31, u32, p33) -- Line: 167
    -- upvalues: RunService (copy), GroundDisplay (copy), Wounds (copy), Patches (copy), makePlay (copy), u1 (copy)
    if #p33 == 0 then
        return nil;
    end;

    local v34 = RunService:IsServer() and not RunService:IsClient();
    local v35 = GroundDisplay.new(u29:GetFolder(), v34);

    return Wounds.new({
        snap = 2,
        grounds = p33,
        pieceCount = u32.Pieces,
        maxPieces = u32.MaxPieces,
        after = u32.After,
        afterDelay = u32.AfterDelay,
        cut = Patches.cut,

        play = function(p36) -- Line: 181, Name: play
            -- upvalues: makePlay (ref), u29 (copy), u31 (copy), u32 (copy)
            return makePlay(u29, u31, u32, p36, true);
        end,

        draw = v35.draw,

        isCurrent = function() -- Line: 185, Name: isCurrent
            -- upvalues: u29 (copy), u31 (copy), u30 (copy)
            return u29._reactorPlays[u31] == u30;
        end,

        revive = function() -- Line: 188, Name: revive
            -- upvalues: u1 (ref), u29 (copy), u30 (copy)
            if not u1.resume(u29, u30) then
                u1.discard(u29, u30);
            end;
        end
    });
end;

local function newEntry(p37, p38, p39, p40, u41) -- Line: 198
    -- upvalues: u1 (copy), Pieces (copy), makePlay (copy), woundsOf (copy)
    local v42 = {};
    local u43 = {};
    local v44;

    if p39.Break == "Shards" and p39.ShardPattern == "Cracks" then
        v44 = u1.emitOrigin(p40) == nil;
    else
        v44 = false;
    end;

    if v44 then
        for _, v in ipairs(Pieces.parts(p38)) do
            if Pieces.isPlainBlock(v) then
                u43[v] = true;
                table.insert(v42, {
                    part = v,
                    frame = v.CFrame,
                    size = v.Size
                });
            end;
        end;
    end;

    local v47 = Pieces.collect(p38, p39.Break, p39.Pieces, u41 and function(p45) -- Line: 209
        -- upvalues: u41 (copy)
        return u41[p45];
    end, function(p46) -- Line: 211
        -- upvalues: u43 (copy)
        return u43[p46] == true;
    end);

    if #v47 == 0 and #v42 == 0 then
        return nil;
    end;

    local v48, v49 = u1.emitOrigin(p40);

    if v48 then
        local carry = Pieces.carry;
        local v50;

        if p38:IsA("Model") then
            v50 = p38:GetPivot();
        else
            v50 = p38.CFrame;
        end;

        carry(v47, v50, v48, v49);
    end;

    local v51 = {
        pData = nil,
        reactor = p38,
        group = p39.Group,
        play = makePlay(p37, p38, p39, v47, false)
    };
    local v52;

    if p39.Break == "Shards" then
        v52 = p39.ShardPattern == "Cracks";
    else
        v52 = false;
    end;

    v51.cracksAgain = v52;
    v51.pieceCount = p39.Pieces;
    v51.cracks = {};
    v51.wounds = woundsOf(p37, v51, p38, p39, v42);

    return v51;
end;

function u1.resume(p53, u54) -- Line: 236
    if u54.pData then
        return true;
    end;

    local u55 = {
        Type = "Reactor",
        VisualPart = nil,
        TotalKeyFrames = 1,
        CurrentStep = -1,
        LifeTime = (1 / 0),
        PartLife = 0,
        _effectiveElapsed = 0,
        StartTime = os.clock(),
        Graphs = {},
        Seeds = {},
        _sourceItem = u54.reactor,
        _entry = u54
    };

    function u55._onReclaim() -- Line: 254
        -- upvalues: u54 (copy), u55 (copy)
        if u54.pData == u55 then
            u54.pData = nil;
        end;
    end;

    p53._seedTsOverride(u55, u54.reactor);
    u54.pData = u55;
    p53:_registerEmit(u55, nil);

    return u54.pData == u55;
end;

function u1.putBack(p56) -- Line: 265
    p56.play:restore();

    if p56.wounds then
        p56.wounds:restore();
    end;
end;

function u1.discard(p57, p58) -- Line: 272
    -- upvalues: u1 (copy)
    u1.putBack(p58);
    p57._reactorPlays[p58.reactor] = nil;
end;

function u1.crackAgain(u59, u60, p61, p62) -- Line: 278
    -- upvalues: Recrack (copy), u1 (copy)
    if not u60.cracksAgain or p61.actsAs ~= "Impulse" then
        return;
    end;

    Recrack.request(u60, p61, p62, function() -- Line: 282
        -- upvalues: u59 (copy), u60 (copy)
        return u59._reactorPlays[u60.reactor] == u60;
    end, function() -- Line: 284
        -- upvalues: u1 (ref), u59 (copy), u60 (copy)
        if not u1.resume(u59, u60) then
            u1.discard(u59, u60);
        end;
    end);
end;

function u1.follow(p63, p64, p65) -- Line: 291
    -- upvalues: u1 (copy)
    local v66 = p64.play:watch(p65);
    local wounds = p64.wounds;

    if wounds then
        wounds:strike(p65);
        v66 = (wounds:watch(p65) or wounds:busy()) and true or v66;
    end;

    if not v66 then
        return;
    end;

    if u1.resume(p63, p64) then
        u1.crackAgain(p63, p64, p65, p64.play.kicks[p65]);

        return;
    end;

    u1.discard(p63, p64);
end;

function u1.step(p67, p68, p69, p70, p71) -- Line: 311
    local v72 = p67.play:step(p68);

    if not p67.wounds then
        return v72;
    end;

    local v73 = p67.wounds:step(p69, p70, p71);

    return (v72 == "active" or v73 == "active") and "active" or (v72 == "done" and v73 == "done" and "done" or "dormant");
end;

local function cutAroundHit(p74) -- Line: 327
    return p74 == "Around hit" and true or p74 == "Cracks";
end;

local function cutByEngine(p75) -- Line: 332
    return p75.Break == "Shards" and true or p75.Break == "Blocks";
end;

local function waitsForHit(p76) -- Line: 335
    local v77;

    if p76.Break == "Shards" then
        local ShardPattern = p76.ShardPattern;
        v77 = ShardPattern == "Around hit" and true or ShardPattern == "Cracks";
    else
        v77 = false;
    end;

    return v77;
end;

local function shardPlan(p78, p79, p80, p81, p82) -- Line: 345
    -- upvalues: Pieces (copy), Sites (copy), Shards (copy)
    local v83 = p79.Break == "Blocks";
    local v84 = {};
    local v85 = {};

    for i, v in ipairs(Pieces.parts(p78)) do
        local v86 = Sites.count(v.Size, p79.Pieces);

        if v83 or p82 then
            v86 = Pieces.isPlainBlock(v) and 0 or v86;
        end;

        local v87;

        if p80 then
            v87 = v.CFrame:PointToObjectSpace(p80);
            local v88 = Sites.hitIn(v.Size, v87);

            if p81 then
                if (v87 - v88).Magnitude > p81 * Sites.RUN_ON then
                    v86 = 0;
                end;
            else
                v87 = v88;
            end;
        else
            v87 = nil;
        end;

        if v86 >= 2 and Shards.cuttable(v) then
            local v89 = i * 7919 + 13;
            local v90 = Shards.key(v, v86, v89, v87, p81, v83);
            local v91 = Shards.get(v, v90);

            if v91 == nil then
                table.insert(v85, {
                    part = v,
                    key = v90,
                    count = v86,
                    seed = v89,
                    hit = v87,
                    reach = p81,
                    grid = v83
                });
            elseif v91 then
                v84[v] = v91;
            end;
        end;
    end;

    return v84, v85;
end;

local function startCutting(u92, u93, u94, u95, u96, u97) -- Line: 383
    -- upvalues: Shards (copy), newEntry (copy), u1 (copy), Recrack (copy)
    local u98 = {
        place = false,
        emitCtx = nil,
        records = {}
    };
    u92._reactorCutting[u93] = u98;
    Shards.prepare(u96, function() -- Line: 386
        -- upvalues: u92 (copy), u93 (copy), u98 (copy), u96 (copy), u95 (copy), Shards (ref), newEntry (ref), u94 (copy), u1 (ref), u97 (copy), Recrack (ref)
        if u92._reactorCutting[u93] ~= u98 then
            return;
        end;

        u92._reactorCutting[u93] = nil;

        if not ((u98.place or #u98.records > 0) and (u92.Connection and (u93.Parent and not u92._reactorPlays[u93]))) then
            return;
        end;

        for _, v in ipairs(u96) do
            u95[v.part] = Shards.get(v.part, v.key) or nil;
        end;

        local v99 = newEntry(u92, u93, u94, u98.emitCtx, u95);

        if not v99 then
            return;
        end;

        u92._reactorPlays[u93] = v99;
        local place = u98.place;

        if u98.place then
            v99.play:place();
        end;

        local v100 = {};

        for _, v in ipairs(u98.records) do
            if v.actsAs == "Impulse" then
                local v101, v102 = v99.play:strike(v);
                v100[v] = v102;
                place = v101 or place;
            elseif not v.ended then
                place = v99.play:watch(v) or place;
            end;
        end;

        if not (place and u1.resume(u92, v99)) then
            u1.discard(u92, v99);

            return;
        end;

        if u97 then
            Recrack.opened(v99, u98.records, u97);
        end;

        for _, v in ipairs(u98.records) do
            u1.crackAgain(u92, v99, v, v100[v]);

            if v99.wounds then
                v99.wounds:strike(v);
            end;
        end;
    end);

    return u98;
end;

function u1.forget(p103) -- Line: 437
    if p103 then
        table.clear(p103.records);
        p103.place = false;
        p103.emitCtx = nil;
    end;
end;

function u1.entryFor(p104, p105, p106, p107) -- Line: 445
    -- upvalues: shardPlan (copy), u1 (copy), startCutting (copy), newEntry (copy), Recrack (copy)
    local v108 = p104._reactorPlays[p105];

    if v108 then
        return v108;
    end;

    local v109 = p104._reactorCutting[p105];

    if v109 then
        return nil, v109;
    end;

    local Data = p104:GetData(p105);

    if not Data then
        return nil;
    end;

    local v110 = nil;
    local v111;

    if Data.Break == "Shards" and true or Data.Break == "Blocks" then
        local v112 = nil;

        if p107 then
            local v113;

            if Data.Break == "Shards" then
                local ShardPattern = Data.ShardPattern;
                v113 = ShardPattern == "Around hit" and true or ShardPattern == "Cracks";
            else
                v113 = false;
            end;

            if v113 then
                v110 = p107.field.origin.Position;

                if Data.ShardPattern == "Cracks" then
                    v112 = p107.field.range;
                end;
            end;
        end;

        local v114;

        if Data.Break == "Shards" and Data.ShardPattern == "Cracks" then
            v114 = u1.emitOrigin(p106) == nil;
        else
            v114 = false;
        end;

        local v115;
        v111, v115 = shardPlan(p105, Data, v110, v112, v114);

        if #v115 > 0 then
            return nil, startCutting(p104, p105, Data, v111, v115, v110);
        end;
    else
        v111 = nil;
    end;

    local v116 = newEntry(p104, p105, Data, p106, v111);
    p104._reactorPlays[p105] = v116;

    if v116 and v110 then
        Recrack.opened(v116, { p107 }, v110);
    end;

    return v116;
end;

function u1.prepare(p117, p118) -- Line: 485
    -- upvalues: shardPlan (copy), startCutting (copy)
    if p117._reactorPlays[p118] or p117._reactorCutting[p118] then
        return;
    end;

    local Data = p117:GetData(p118);

    if Data and (Data.Break == "Shards" or Data.Break == "Blocks") then
        local v119;

        if Data.Break == "Shards" then
            local ShardPattern = Data.ShardPattern;
            v119 = ShardPattern == "Around hit" and true or ShardPattern == "Cracks";
        else
            v119 = false;
        end;

        if not v119 then
            local v120, v121 = shardPlan(p118, Data, nil, nil, false);

            if #v121 > 0 then
                startCutting(p117, p118, Data, v120, v121);
            end;
        end;
    end;
end;

return u1;