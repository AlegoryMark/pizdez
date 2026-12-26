-- ModuleScript: Shatter
-- Path: ReplicatedStorage/Destruction/Shatter

-- Decompiled with Potassium's decompiler.

local GeometryService = game:GetService("GeometryService");
local TweenService = game:GetService("TweenService");
local script_Parent = require(script.Parent);
local u1 = {
    Radius = 24,
    NoVoxel = false,
    Depth = 3,
    Pieces = 90,
    Power = 1,
    Crater = 0.42,
    Rim = 0.71,
    RunOn = 1.4,
    HairReach = 1.3,
    Sink = 0.7,
    EdgeSink = 0.19,
    EdgeTip = 8,
    HitTip = 24,
    CraterTwist = 26,
    RimLift = 0.17,
    RimLiftMax = 1.2,
    RimTip = 9,
    RimTwist = 9,
    HairLift = 0.027,
    HairTip = 1.2,
    HairSink = 0.04,
    HairRise = 0.03,
    MostEndRise = 0.9,
    Segment = 8,
    Indent = false,
    Plate = 9,
    NearLayer = 0.02,
    HairDeep = 0.06,
    CoreMargin = 2,
    EdgeFlush = 0.005,
    FloorStep = 0.03,
    QuietGap = 0.3,
    Density = 5,
    FenceStep = 2.5,
    FenceGap = 0.3,
    ThinPiece = 0.6,
    EdgeInset = 0.12,
    GroundArea = 16,
    GroundWidth = 2,
    MostSink = 0.95,
    MostLift = 0.6,
    MostRise = 0.8,
    MostTilt = 20,
    Rubble = 0.1,
    RubbleReach = 0.12,
    BandCrowding = 1.3,
    ForkAt = 2.4,
    Uneven = 0.3,
    Across = 0.3,
    MaxBands = 14,
    MaxPoints = 240,
    Layered = 1,
    Upper = 0.28,
    Lower = 0.72,
    Stagger = 0.3,
    Inset = 0.95,
    FrontSpeed = 240,
    MaxAge = 5,
    ResetTime = 0.15,
    PivotDepth = 1.5,
    MaxDrop = 0,
    MaxRise = 0,
    PlateThick = 2,
    PillarDepth = 400,
    PillarLimit = 0,
    WallRegion = 16,
    MaxWedge = 2.5,
    GapStrip = 0.6,
    SplitAbove = 1.3,
    WholeBelow = 0.6,
    PopTime = 0.14,
    Life = 12,
    HealTime = 0.6,
    Collide = true,
    FloorReach = 2,
    FloorSlack = 1.5,
    MinFloorWidth = 0.8,
    MinFloorArea = 4,
    SeamSnap = 0.6,
    TopTie = 0.1,
    SampleSpacing = 3,
    MaxSamples = 30,
    Reshatter = true,
    MaxPieces = 6000,
    JobTimeout = 8,
    MaxWait = 1.5,
    SlowWarn = 1,
    FrameBudget = 0.005,
    RenderBudget = 0.008,
    RenderWait = 0.05,
    TweenBatch = 320,
    LaunchAhead = 0.03,
    HoldGrace = 2.5,
    HoldSink = 0.06,
    HoldFrameBudget = 0.003,
    HoldRenderBudget = 0.006,
    HoldRush = 1.5,
    HoldBatch = 64,
    RevealBatch = 96,
    SnapUnder = 0.1,
    TeardownBatch = 400,
    Budget = 3500,
    FastHeal = 0.15,
    MinLifeShare = 0.25,
    MaxFence = 120,
    KeepDrawn = true,
    WarmUp = false,
    ClearRocks = false,
    ClearBits = 2.2,
    Progressive = true,
    ProgressiveFrom = 40,
    FirstWave = 0.4,
    FirstWaveMin = 14,
    FirstWaveShapes = 0.15,
    NpcSink = true,
    NpcSinkSnap = 0.6,
    NpcSinkFade = 1.5,
    NpcSinkSpeed = 15,
    NpcSinkFeet = 0.6
};
local u2 = 0;
local u3 = {};
local u4 = {};

if game:GetService("RunService"):IsClient() then
    local os_clock_ret = os.clock();
    game:GetService("RunService").RenderStepped:Connect(function() -- Line: 134
        -- upvalues: u2 (ref), os_clock_ret (ref)
        u2 = u2 + 1;
        os_clock_ret = os.clock();
    end);
    game:GetService("RunService").Heartbeat:Connect(function() -- Line: 138
        -- upvalues: os_clock_ret (ref), u1 (copy), u2 (ref)
        if os.clock() - os_clock_ret > u1.RenderWait then
            u2 = u2 + 1;
        end;
    end);
end;

local u5 = {};
local u6 = {};

local function tally(p7) -- Line: 146
    -- upvalues: u5 (copy)
    u5[p7] = (u5[p7] or 0) + 1;
end;

local function geo(p8, p9) -- Line: 149
    -- upvalues: u6 (copy)
    local os_clock_ret = os.clock();
    local table_pack_ret = table.pack(pcall(p9));
    local v10 = { p8, os_clock_ret, os.clock() };
    table.insert(u6, v10);

    return table.unpack(table_pack_ret, 1, table_pack_ret.n);
end;

local u11 = {
    SplitApart = false,
    RenderFidelity = Enum.RenderFidelity.Precise,
    CollisionFidelity = Enum.CollisionFidelity.PreciseConvexDecomposition
};
local u12 = {
    SplitApart = false,
    RenderFidelity = Enum.RenderFidelity.Precise
};
local u13 = {
    SplitApart = false,
    RenderFidelity = Enum.RenderFidelity.Precise,
    CollisionFidelity = Enum.CollisionFidelity.Hull
};
local u14 = {
    RenderFidelity = Enum.RenderFidelity.Precise
};
local u15 = { Vector3.new(1, 0, 0), Vector3.new(0, 1, 0), Vector3.new(0, 0, 1) };
local u16 = {};
local u17 = {};
local u18 = {};
local u19 = {};
local u20 = {};
local u21 = {};
local u22 = {};
local u23 = 0;
local u24 = {};
local u25 = setmetatable({}, {
    __mode = "k"
});
local u26 = {};
local u27 = {};
local u28 = 0;
local u29 = false;
local u30 = {};
local u31 = {};

local function note(p32, p33) -- Line: 177
    -- upvalues: u31 (copy)
    local v34 = p32:GetFullName() .. "|" .. p33:gsub("%d", ""):sub(1, 12);

    if u31[v34] then
        return;
    end;

    u31[v34] = true;
    warn("Shatter: " .. p33);
end;

local function lock(p35) -- Line: 186
    -- upvalues: u29 (ref), u30 (copy)
    if u29 then
        if p35 then
            table.insert(u30, 1, coroutine.running());
        else
            table.insert(u30, coroutine.running());
        end;

        coroutine.yield();
    end;

    u29 = true;
end;

local function unlock() -- Line: 198
    -- upvalues: u30 (copy), u29 (ref)
    local table_remove_ret = table.remove(u30, 1);

    while table_remove_ret and coroutine.status(table_remove_ret) == "dead" do
        table_remove_ret = table.remove(u30, 1);
    end;

    if table_remove_ret then
        task.spawn(table_remove_ret);

        return;
    end;

    u29 = false;
end;

local function settings(p36) -- Line: 210
    -- upvalues: u1 (copy)
    local v37 = setmetatable({}, {
        __index = u1
    });

    for i, v in p36 do
        if u1[i] ~= nil and type(v) == type(u1[i]) then
            v37[i] = v;
        end;
    end;

    return v37;
end;

local function floorFolder(p38) -- Line: 220
    -- upvalues: u1 (copy)
    local v39 = p38 or (workspace:FindFirstChild("Map") or workspace);
    local ShatterFloor = v39:FindFirstChild("ShatterFloor");

    if not ShatterFloor then
        ShatterFloor = Instance.new("Model");
        ShatterFloor.Name = "ShatterFloor";

        if u1.KeepDrawn then
            local Highlight = Instance.new("Highlight");
            Highlight.Name = "KeepDrawn";
            Highlight.Enabled = false;
            Highlight.Parent = ShatterFloor;
        end;

        ShatterFloor.Parent = v39;
    end;

    return ShatterFloor;
end;

local function ghostFolder(p40) -- Line: 237
    local v41 = p40 or (workspace:FindFirstChild("Map") or workspace);
    local ShatterGhost = v41:FindFirstChild("ShatterGhost");

    if not ShatterGhost then
        ShatterGhost = Instance.new("Folder");
        ShatterGhost.Name = "ShatterGhost";
        ShatterGhost.Parent = v41;
    end;

    return ShatterGhost;
end;

local function homeOf(p42) -- Line: 248
    -- upvalues: u26 (copy)
    for _, v in u26 do
        if p42:IsDescendantOf(v.root) then
            return v.root;
        end;
    end;

    return nil;
end;

local function nextIn(p43, p44) -- Line: 257
    return p43[p44 + 1] or p43[1] + 6.283185307179586;
end;

local function rings(u45, p46, u47, p48, u49) -- Line: 261
    local u50 = {};

    local function add(p51, p52) -- Line: 263
        -- upvalues: u49 (copy), u50 (copy)
        if u49(p51, p52) then
            table.insert(u50, { p51, p52 });
        end;
    end;

    local math_floor_ret = math.floor(p46 * u45.Rubble);

    for i = 1, math_floor_ret do
        local v53 = p48:NextNumber() * 3.141592653589793 * 2;
        local v54 = u47 * u45.RubbleReach;
        local v55 = p48:NextNumber();
        local v56 = v54 * math.sqrt(v55);
        local v57 = math.cos(v53) * v56;
        local v58 = math.sin(v53) * v56;
        local v59;

        if u49(v57, v58) then
            table.insert(u50, { v57, v58 });
            v59 = i;
        else
            v59 = i;
        end;
    end;

    local v60 = math.sqrt(p46) * 0.9;
    local math_round_ret = math.round(v60);
    local math_clamp_ret = math.clamp(math_round_ret, 6, 16);
    local v61 = p48:NextNumber() * 3;
    local u62 = math_clamp_ret + math.floor(v61);
    local v63 = p48:NextNumber() * 3.141592653589793 * 2;
    local v64 = {};

    for i = 1, u62 do
        v64[i] = v63 + (i - 1 + (p48:NextNumber() - 0.5) * 2 * u45.Uneven) / u62 * 3.141592653589793 * 2;
        local _ = i;
    end;

    local function edges(p65, p66) -- Line: 280
        -- upvalues: u47 (copy), u45 (copy)
        return u47 * (u45.RubbleReach + (1 - u45.RubbleReach) * ((p65 - 1) / p66) ^ u45.BandCrowding), u47 * (u45.RubbleReach + (1 - u45.RubbleReach) * (p65 / p66) ^ u45.BandCrowding);
    end;

    local v67 = 1;

    local function cost(p68) -- Line: 285
        -- upvalues: u62 (copy), u47 (copy), u45 (copy)
        local v69 = u62;
        local v70 = 0;

        for i = 1, p68 do
            local v71 = u47 * (u45.RubbleReach + (1 - u45.RubbleReach) * ((i - 1) / p68) ^ u45.BandCrowding);
            local v72 = u47 * (u45.RubbleReach + (1 - u45.RubbleReach) * (i / p68) ^ u45.BandCrowding);

            if 3.141592653589793 * (v71 + v72) / v69 > u45.ForkAt * (v72 - v71) then
                v69 = v69 * 2;
            end;

            v70 = v70 + v69;
            local _ = i;
        end;

        return v70 + v69;
    end;

    while v67 < u45.MaxBands and cost(v67 + 1) <= p46 - math_floor_ret do
        v67 = v67 + 1;
    end;

    for i = 1, v67 + 1 do
        local math_min_ret = math.min(i, v67);
        local v73 = u47 * (u45.RubbleReach + (1 - u45.RubbleReach) * ((math_min_ret - 1) / v67) ^ u45.BandCrowding);
        local v74 = u47 * (u45.RubbleReach + (1 - u45.RubbleReach) * (math_min_ret / v67) ^ u45.BandCrowding);

        if v67 < i then
            v74 = u47 * u45.RunOn;
            v73 = u47;
        end;

        local v75 = v74 - v73;
        local v76, v77;

        if i <= v67 and 3.141592653589793 * (v73 + v74) / #v64 > u45.ForkAt * v75 then
            v76 = i;
            v77 = {};

            for i2, v in v64 do
                table.insert(v77, v);
                local v78 = v + ((v64[i2 + 1] or v64[1] + 6.283185307179586) - v) * (0.5 + (p48:NextNumber() - 0.5) * 0.3);
                table.insert(v77, v78);
            end;
        else
            v76 = i;
            v77 = v64;
        end;

        for i2, v in v77 do
            local v79 = (v + (v77[i2 + 1] or v77[1] + 6.283185307179586)) / 2;
            local v80 = (v73 + v74) / 2 + (p48:NextNumber() - 0.5) * 2 * u45.Across * v75;
            local v81 = math.cos(v79) * v80;
            local v82 = math.sin(v79) * v80;

            if u49(v81, v82) then
                table.insert(u50, { v81, v82 });
            end;
        end;

        v64 = v77;
    end;

    return u50;
end;

local function layered(p83, p84, p85, p86, p87) -- Line: 323
    local v88 = {};

    if p85 < p83.Layered then
        for _, v in p84 do
            local Vector3_new_ret = Vector3.new(v[1], -p85 / 2, v[2]);
            table.insert(v88, Vector3_new_ret);
        end;

        return v88;
    end;

    for i, v in p84 do
        local v89 = p86 * 2;
        local v90 = v;
        local v91 = i;

        for i2, v2 in p84 do
            if i2 ~= v91 then
                local math_sqrt_ret = math.sqrt((v2[1] - v90[1]) ^ 2 + (v2[2] - v90[2]) ^ 2);
                v89 = math.min(v89, math_sqrt_ret);
            end;
        end;

        local v92 = p87:NextNumber() * 3.141592653589793 * 2;
        local v93 = math.cos(v92) * v89 * p83.Stagger;
        local v94 = math.sin(v92) * v89 * p83.Stagger;
        local math_clamp_ret = math.clamp(v90[1] + v93, -p86, p86);
        local v95 = -p85 * p83.Upper;
        local math_clamp_ret2 = math.clamp(v90[2] + v94, -p86, p86);
        local Vector3_new_ret = Vector3.new(math_clamp_ret, v95, math_clamp_ret2);
        table.insert(v88, Vector3_new_ret);
        local math_clamp_ret3 = math.clamp(v90[1] - v93, -p86, p86);
        local v96 = -p85 * p83.Lower;
        local math_clamp_ret4 = math.clamp(v90[2] - v94, -p86, p86);
        local Vector3_new_ret2 = Vector3.new(math_clamp_ret3, v96, math_clamp_ret4);
        table.insert(v88, Vector3_new_ret2);
    end;

    return v88;
end;

local function comp(p97, p98) -- Line: 346
    if p98 == 1 then
        return p97.X;
    end;

    if p98 == 2 then
        return p97.Y;
    end;

    return p97.Z;
end;

local function uprightAxis(p99) -- Line: 355
    local v100 = -1;
    local v101 = 2;

    for i, v in { p99.XVector, p99.YVector, p99.ZVector } do
        local math_abs_ret = math.abs(v.Y);

        if v100 < math_abs_ret then
            v101 = i;
            v100 = math_abs_ret;
        end;
    end;

    return v101, v100;
end;

local function topOfBox(p102, p103) -- Line: 366
    local _, _, _, _, _, _, v104, v105, v106 = p102:GetComponents();

    return p102.Y + (math.abs(v104) * p103.X + math.abs(v105) * p103.Y + math.abs(v106) * p103.Z) / 2;
end;

local function topOf(p107) -- Line: 371
    local ExtentsCFrame = p107.ExtentsCFrame;
    local ExtentsSize = p107.ExtentsSize;
    local _, _, _, _, _, _, v108, v109, v110 = ExtentsCFrame:GetComponents();

    return ExtentsCFrame.Y + (math.abs(v108) * ExtentsSize.X + math.abs(v109) * ExtentsSize.Y + math.abs(v110) * ExtentsSize.Z) / 2;
end;

local function faceCorners(p111, p112, p113) -- Line: 375
    -- upvalues: uprightAxis (copy), u15 (copy)
    local v114 = uprightAxis(p111);
    local v115 = p111:VectorToWorldSpace(u15[v114]).Y >= 0 and 1 or -1;

    if not p113 then
        v115 = -v115;
    end;

    local v116 = v114 == 1 and 2 or 1;
    local v117 = v114 == 3 and 2 or 3;
    local v118 = {};

    for _, v in { -0.5, 0.5 } do
        local v119 = v;

        for _, v2 in { -0.5, 0.5 } do
            local v120 = { 0, 0, 0 };
            local v121;

            if v114 == 1 then
                v121 = p112.X;
            elseif v114 == 2 then
                v121 = p112.Y;
            else
                v121 = p112.Z;
            end;

            v120[v114] = v115 * v121 / 2;
            local v122;

            if v116 == 1 then
                v122 = p112.X;
            elseif v116 == 2 then
                v122 = p112.Y;
            else
                v122 = p112.Z;
            end;

            v120[v116] = v119 * v122;
            local v123;

            if v117 == 1 then
                v123 = p112.X;
            elseif v117 == 2 then
                v123 = p112.Y;
            else
                v123 = p112.Z;
            end;

            v120[v117] = v2 * v123;
            local v124 = p111 * Vector3.new(v120[1], v120[2], v120[3]);
            table.insert(v118, v124);
        end;
    end;

    return v118;
end;

local function topCorners(p125, p126) -- Line: 396
    -- upvalues: faceCorners (copy)
    return faceCorners(p125, p126, true);
end;

local function pillarOf(p127, p128, p129) -- Line: 400
    -- upvalues: uprightAxis (copy)
    p127.Archivable = true;
    local v130 = p127:Clone();

    if not v130 then
        return nil;
    end;

    v130.CFrame = p128;
    local ExtentsCFrame = v130.ExtentsCFrame;
    local ExtentsSize = v130.ExtentsSize;
    local v131 = uprightAxis(ExtentsCFrame);
    local v132;

    if v131 == 1 then
        v132 = ExtentsSize.X;
    elseif v131 == 2 then
        v132 = ExtentsSize.Y;
    else
        v132 = ExtentsSize.Z;
    end;

    local v133 = ExtentsCFrame.Y - v132 / 2;
    local v134 = v133 - p129;

    if v134 <= 0.05 then
        v130:Destroy();

        return nil;
    end;

    local v135 = {
        ExtentsSize.X,
        ExtentsSize.Y,
        ExtentsSize.Z,
        [v131] = v134
    };
    v130.Size = Vector3.new(v135[1], v135[2], v135[3]);
    v130.CFrame = v130.CFrame + Vector3.new(0, v133 - (v130.ExtentsCFrame.Y + v134 / 2), 0);

    return v130;
end;

local function bottomDrop(p136, p137) -- Line: 423
    -- upvalues: faceCorners (copy)
    local v138 = (1 / 0);

    for _, v in p137 do
        for _, v2 in faceCorners(v[1], v[2], false) do
            v138 = math.min(v138, (p136 * v2).Y - v2.Y);
        end;
    end;

    return v138;
end;

local function flatSize(p139) -- Line: 433
    -- upvalues: uprightAxis (copy)
    local ExtentsSize = p139.ExtentsSize;
    local v140 = uprightAxis(p139.ExtentsCFrame);

    if v140 == 1 then
        return ExtentsSize.Y, ExtentsSize.Z;
    end;

    if v140 == 2 then
        return ExtentsSize.X, ExtentsSize.Z;
    end;

    return ExtentsSize.X, ExtentsSize.Y;
end;

local function footprintHas(p141, p142, p143) -- Line: 444
    -- upvalues: uprightAxis (copy)
    local ExtentsCFrame = p141.ExtentsCFrame;
    local ExtentsSize = p141.ExtentsSize;
    local v144 = uprightAxis(ExtentsCFrame);
    local v145 = ExtentsCFrame:PointToObjectSpace(p142);

    for i = 1, 3 do
        local v146;

        if i == v144 then
            v146 = i;
        else
            local v147;

            if i == 1 then
                v147 = v145.X;
            elseif i == 2 then
                v147 = v145.Y;
            else
                v147 = v145.Z;
            end;

            local math_abs_ret = math.abs(v147);
            local v148;

            if i == 1 then
                v148 = ExtentsSize.X;
            elseif i == 2 then
                v148 = ExtentsSize.Y;
            else
                v148 = ExtentsSize.Z;
            end;

            if v148 / 2 + p143 < math_abs_ret then
                return false;
            end;

            v146 = i;
        end;
    end;

    return true;
end;

local function corners(p149) -- Line: 456
    -- upvalues: uprightAxis (copy), u15 (copy)
    local ExtentsCFrame = p149.ExtentsCFrame;
    local ExtentsSize = p149.ExtentsSize;
    local v150 = uprightAxis(ExtentsCFrame);
    local v151 = v150 == 1 and 2 or 1;
    local v152 = v150 == 3 and 2 or 3;
    local v153;

    if v151 == 1 then
        v153 = ExtentsSize.X;
    elseif v151 == 2 then
        v153 = ExtentsSize.Y;
    else
        v153 = ExtentsSize.Z;
    end;

    local v154 = u15[v151] * (v153 / 2);
    local v155;

    if v152 == 1 then
        v155 = ExtentsSize.X;
    elseif v152 == 2 then
        v155 = ExtentsSize.Y;
    else
        v155 = ExtentsSize.Z;
    end;

    local v156 = u15[v152] * (v155 / 2);

    return {
        ExtentsCFrame * (v154 + v156),
        ExtentsCFrame * (v154 - v156),
        ExtentsCFrame * (v156 - v154),
        ExtentsCFrame * (-v154 - v156)
    };
end;

local function outline(p157) -- Line: 466
    -- upvalues: corners (copy)
    local v158 = corners(p157);

    return {
        v158[1],
        v158[2],
        v158[4],
        v158[3]
    };
end;

local function boundsIn(p159, p160, p161) -- Line: 471
    local v162 = p159:ToObjectSpace(p160);
    local _, _, _, v163, v164, v165, v166, v167, v168, v169, v170, v171 = v162:GetComponents();
    local v172 = p161 / 2;
    local v173 = math.abs(v163) * v172.X + math.abs(v164) * v172.Y + math.abs(v165) * v172.Z;
    local v174 = math.abs(v166) * v172.X + math.abs(v167) * v172.Y + math.abs(v168) * v172.Z;
    local v175 = math.abs(v169) * v172.X + math.abs(v170) * v172.Y + math.abs(v171) * v172.Z;
    local Vector3_new_ret = Vector3.new(v173, v174, v175);

    return {
        min = v162.Position - Vector3_new_ret,
        max = v162.Position + Vector3_new_ret
    };
end;

local function boxIn(p176, p177, p178) -- Line: 482
    -- upvalues: boundsIn (copy)
    local _, _, _, v179, v180, v181, v182, v183, v184, v185, v186, v187 = p176:ToObjectSpace(p177):GetComponents();

    for _, v in {
        v179,
        v180,
        v181,
        v182,
        v183,
        v184,
        v185,
        v186,
        v187
    } do
        local math_abs_ret = math.abs(v);

        if math_abs_ret > 0.001 and math_abs_ret < 0.999 then
            return nil;
        end;
    end;

    return boundsIn(p176, p177, p178);
end;

local function touching(p188, p189) -- Line: 494
    local v190;

    if p188.max.X > p189.min.X and (p188.min.X < p189.max.X and (p188.max.Y > p189.min.Y and (p188.min.Y < p189.max.Y and p188.max.Z > p189.min.Z))) then
        v190 = p188.min.Z < p189.max.Z;
    else
        v190 = false;
    end;

    return v190;
end;

local function within(p191, p192, p193) -- Line: 498
    local v194;

    if p191.min.X >= p192.min.X - p193 and (p191.min.Y >= p192.min.Y - p193 and (p191.min.Z >= p192.min.Z - p193 and (p191.max.X <= p192.max.X + p193 and p191.max.Y <= p192.max.Y + p193))) then
        v194 = p191.max.Z <= p192.max.Z + p193;
    else
        v194 = false;
    end;

    return v194;
end;

local function subtract(p195, p196) -- Line: 503
    if p196.max.X <= p195.min.X or (p196.min.X >= p195.max.X or (p196.max.Y <= p195.min.Y or (p196.min.Y >= p195.max.Y or (p196.max.Z <= p195.min.Z or p196.min.Z >= p195.max.Z)))) then
        return { p195 };
    end;

    local u197 = {};

    local function keep(p198, p199) -- Line: 508
        -- upvalues: u197 (copy)
        local v200 = p199 - p198;

        if v200.X > 0.001 and (v200.Y > 0.001 and v200.Z > 0.001) then
            table.insert(u197, {
                min = p198,
                max = p199
            });
        end;
    end;

    local math_max_ret = math.max(p195.min.X, p196.min.X);
    local math_min_ret = math.min(p195.max.X, p196.max.X);
    local math_max_ret2 = math.max(p195.min.Z, p196.min.Z);
    local math_min_ret2 = math.min(p195.max.Z, p196.max.Z);
    local math_max_ret3 = math.max(p195.min.Y, p196.min.Y);
    local math_min_ret3 = math.min(p195.max.Y, p196.max.Y);
    local min = p195.min;
    local Vector3_new_ret = Vector3.new(math_max_ret, p195.max.Y, p195.max.Z);
    local v201 = Vector3_new_ret - min;

    if v201.X > 0.001 and (v201.Y > 0.001 and v201.Z > 0.001) then
        table.insert(u197, {
            min = min,
            max = Vector3_new_ret
        });
    end;

    local Vector3_new_ret2 = Vector3.new(math_min_ret, p195.min.Y, p195.min.Z);
    local max = p195.max;
    local v202 = max - Vector3_new_ret2;

    if v202.X > 0.001 and (v202.Y > 0.001 and v202.Z > 0.001) then
        table.insert(u197, {
            min = Vector3_new_ret2,
            max = max
        });
    end;

    local Vector3_new_ret3 = Vector3.new(math_max_ret, p195.min.Y, p195.min.Z);
    local Vector3_new_ret4 = Vector3.new(math_min_ret, p195.max.Y, math_max_ret2);
    local v203 = Vector3_new_ret4 - Vector3_new_ret3;

    if v203.X > 0.001 and (v203.Y > 0.001 and v203.Z > 0.001) then
        table.insert(u197, {
            min = Vector3_new_ret3,
            max = Vector3_new_ret4
        });
    end;

    local Vector3_new_ret5 = Vector3.new(math_max_ret, p195.min.Y, math_min_ret2);
    local Vector3_new_ret6 = Vector3.new(math_min_ret, p195.max.Y, p195.max.Z);
    local v204 = Vector3_new_ret6 - Vector3_new_ret5;

    if v204.X > 0.001 and (v204.Y > 0.001 and v204.Z > 0.001) then
        table.insert(u197, {
            min = Vector3_new_ret5,
            max = Vector3_new_ret6
        });
    end;

    local Vector3_new_ret7 = Vector3.new(math_max_ret, p195.min.Y, math_max_ret2);
    local Vector3_new_ret8 = Vector3.new(math_min_ret, math_max_ret3, math_min_ret2);
    local v205 = Vector3_new_ret8 - Vector3_new_ret7;

    if v205.X > 0.001 and (v205.Y > 0.001 and v205.Z > 0.001) then
        table.insert(u197, {
            min = Vector3_new_ret7,
            max = Vector3_new_ret8
        });
    end;

    local Vector3_new_ret9 = Vector3.new(math_max_ret, math_min_ret3, math_max_ret2);
    local Vector3_new_ret10 = Vector3.new(math_min_ret, p195.max.Y, math_min_ret2);
    local v206 = Vector3_new_ret10 - Vector3_new_ret9;

    if v206.X > 0.001 and (v206.Y > 0.001 and v206.Z > 0.001) then
        table.insert(u197, {
            min = Vector3_new_ret9,
            max = Vector3_new_ret10
        });
    end;

    return u197;
end;

local function intersectBox(p207, p208) -- Line: 526
    local v209 = p207.min:Max(p208.min);
    local v210 = p207.max:Min(p208.max);
    local v211 = v210 - v209;

    return v211.X > 0.001 and (v211.Y > 0.001 and v211.Z > 0.001) and {
        min = v209,
        max = v210
    } or nil;
end;

local function subtractAll(p212, p213) -- Line: 535
    -- upvalues: subtract (copy)
    local v214 = {};

    for _, v in p212 do
        for _, v2 in subtract(v, p213) do
            table.insert(v214, v2);
        end;
    end;

    return v214;
end;

local function joinBoxes(p215, p216) -- Line: 545
    local v217 = {};

    for i = 1, 3 do
        local v218 = false;
        local min = p215.min;
        local v219;

        if i == 1 then
            v219 = min.X;
        elseif i == 2 then
            v219 = min.Y;
        else
            v219 = min.Z;
        end;

        local min2 = p216.min;
        local v220;

        if i == 1 then
            v220 = min2.X;
        elseif i == 2 then
            v220 = min2.Y;
        else
            v220 = min2.Z;
        end;

        if math.abs(v219 - v220) < 0.001 then
            local max = p215.max;
            local v221;

            if i == 1 then
                v221 = max.X;
            elseif i == 2 then
                v221 = max.Y;
            else
                v221 = max.Z;
            end;

            local max2 = p216.max;
            local v222;

            if i == 1 then
                v222 = max2.X;
            elseif i == 2 then
                v222 = max2.Y;
            else
                v222 = max2.Z;
            end;

            v218 = math.abs(v221 - v222) < 0.001;
        end;

        v217[i] = v218;
        local _ = i;
    end;

    for i = 1, 3 do
        local v223;

        if v217[i % 3 + 1] and v217[(i + 1) % 3 + 1] then
            local max = p215.max;
            local v224;

            if i == 1 then
                v224 = max.X;
            elseif i == 2 then
                v224 = max.Y;
            else
                v224 = max.Z;
            end;

            local min = p216.min;
            local v225;

            if i == 1 then
                v225 = min.X;
            elseif i == 2 then
                v225 = min.Y;
            else
                v225 = min.Z;
            end;

            if math.abs(v224 - v225) < 0.001 then
                return {
                    min = p215.min:Min(p216.min),
                    max = p215.max:Max(p216.max)
                };
            end;

            local max2 = p216.max;
            local v226;

            if i == 1 then
                v226 = max2.X;
            elseif i == 2 then
                v226 = max2.Y;
            else
                v226 = max2.Z;
            end;

            local min2 = p215.min;
            local v227;

            if i == 1 then
                v227 = min2.X;
            elseif i == 2 then
                v227 = min2.Y;
            else
                v227 = min2.Z;
            end;

            if math.abs(v226 - v227) < 0.001 then
                return {
                    min = p215.min:Min(p216.min),
                    max = p215.max:Max(p216.max)
                };
            end;

            v223 = i;
        else
            v223 = i;
        end;
    end;

    return nil;
end;

local function mergeBoxes() -- Line: 560
    -- upvalues: joinBoxes (copy)
    -- failed to decompile: called `Result::unwrap()` on an `Err` value: NumForNext(NumForNext { counter: (Local(RcLocal(ByAddress(Mutex { data: Local(None) } @ 0x1e203995558))), Local(RcLocal(ByAddress(Mutex { data: Local(None) } @ 0x1e203992fd8)))), limit: Local(RcLocal(ByAddress(Mutex { data: Local(None) } @ 0x1e2039954f8))), step: Local(RcLocal(ByAddress(Mutex { data: Local(None) } @ 0x1e203995768))) })
    -- Backtrace:
    -- disabled backtrace
end;

local function leftoverOf(p228, p229, p230, p231, p232) -- Line: 585
    local min = p228.min;
    local v233;

    if p230 == 1 then
        v233 = min.X;
    elseif p230 == 2 then
        v233 = min.Y;
    else
        v233 = min.Z;
    end;

    local max = p228.max;
    local v234;

    if p230 == 1 then
        v234 = max.X;
    elseif p230 == 2 then
        v234 = max.Y;
    else
        v234 = max.Z;
    end;

    local min2 = p228.min;
    local v235;

    if p231 == 1 then
        v235 = min2.X;
    elseif p231 == 2 then
        v235 = min2.Y;
    else
        v235 = min2.Z;
    end;

    local max2 = p228.max;
    local v236;

    if p231 == 1 then
        v236 = max2.X;
    elseif p231 == 2 then
        v236 = max2.Y;
    else
        v236 = max2.Z;
    end;

    local min3 = p228.min;
    local v237;

    if p232 == 1 then
        v237 = min3.X;
    elseif p232 == 2 then
        v237 = min3.Y;
    else
        v237 = min3.Z;
    end;

    local max3 = p228.max;
    local v238;

    if p232 == 1 then
        v238 = max3.X;
    elseif p232 == 2 then
        v238 = max3.Y;
    else
        v238 = max3.Z;
    end;

    local v239 = { v233, v234 };
    local v240 = { v235, v236 };
    local v241 = {};

    for _, v in p229 do
        local min4 = v.min;
        local v242;

        if p232 == 1 then
            v242 = min4.X;
        elseif p232 == 2 then
            v242 = min4.Y;
        else
            v242 = min4.Z;
        end;

        if v237 + 0.001 < v242 then
            return nil;
        end;

        local max4 = v.max;
        local v243;

        if p232 == 1 then
            v243 = max4.X;
        elseif p232 == 2 then
            v243 = max4.Y;
        else
            v243 = max4.Z;
        end;

        if v243 < v238 - 0.001 then
            return nil;
        end;

        local min5 = v.min;
        local v244;

        if p230 == 1 then
            v244 = min5.X;
        elseif p230 == 2 then
            v244 = min5.Y;
        else
            v244 = min5.Z;
        end;

        local math_max_ret = math.max(v244, v233);
        local max5 = v.max;
        local v245;

        if p230 == 1 then
            v245 = max5.X;
        elseif p230 == 2 then
            v245 = max5.Y;
        else
            v245 = max5.Z;
        end;

        local math_min_ret = math.min(v245, v234);
        local min6 = v.min;
        local v246;

        if p231 == 1 then
            v246 = min6.X;
        elseif p231 == 2 then
            v246 = min6.Y;
        else
            v246 = min6.Z;
        end;

        local math_max_ret2 = math.max(v246, v235);
        local max6 = v.max;
        local v247;

        if p231 == 1 then
            v247 = max6.X;
        elseif p231 == 2 then
            v247 = max6.Y;
        else
            v247 = max6.Z;
        end;

        local math_min_ret2 = math.min(v247, v236);

        if math_min_ret - math_max_ret > 0.0001 and math_min_ret2 - math_max_ret2 > 0.0001 then
            table.insert(v241, {
                math_max_ret,
                math_min_ret,
                math_max_ret2,
                math_min_ret2
            });
            table.insert(v239, math_max_ret);
            table.insert(v239, math_min_ret);
            table.insert(v240, math_max_ret2);
            table.insert(v240, math_min_ret2);
        end;
    end;

    local function squash(p248) -- Line: 604
        table.sort(p248);
        local v249 = {};

        for _, v in p248 do
            if #v249 == 0 or v - v249[#v249] > 0.0001 then
                table.insert(v249, v);
            end;
        end;

        return v249;
    end;

    local v250 = squash(v239);
    local v251 = squash(v240);
    local v252 = #v250 - 1;
    local v253 = #v251 - 1;

    if v252 * v253 > 40000 then
        return nil;
    end;

    local function find(p254, p255) -- Line: 619
        local v256 = #p254;
        local v257 = 1;

        while v257 < v256 do
            local v258 = (v257 + v256) // 2;

            if p254[v258] < p255 - 0.0001 then
                v257 = v258 + 1;
            else
                v256 = v258;
            end;
        end;

        return v257;
    end;

    local v259 = {};

    for _, v in v241 do
        local v260 = v;

        for i = find(v250, v[1]), find(v250, v[2]) - 1 do
            local v261 = v259[i];

            if not v261 then
                v261 = {};
                v259[i] = v261;
            end;

            local _ = i;

            for i2 = find(v251, v260[3]), find(v251, v260[4]) - 1 do
                v261[i2] = true;
                local _ = i2;
            end;
        end;
    end;

    local v262 = {};

    for i = 1, v252 do
        local v263 = v259[i];

        if not v263 then
            v263 = {};
            v259[i] = v263;
        end;

        local v264 = i;
        local v265 = 1;

        while v265 <= v253 do
            if v263[v265] then
                v265 = v265 + 1;
            else
                local v266 = v265;

                while v265 < v253 and not v263[v265 + 1] do
                    v265 = v265 + 1;
                end;

                local v267 = v264;

                while v264 < v252 do
                    local v268 = v259[v264 + 1];
                    local v269 = true;

                    if v268 then
                        for i2 = v266, v265 do
                            if v268[i2] then
                                v269 = false;
                                break;
                            end;

                            local _ = i2;
                        end;
                    end;

                    if not v269 then
                        break;
                    end;

                    v264 = v264 + 1;
                end;

                for i2 = v267, v264 do
                    local v270 = v259[i2];

                    if not v270 then
                        v270 = {};
                        v259[i2] = v270;
                    end;

                    local _ = i2;

                    for i3 = v266, v265 do
                        v270[i3] = true;
                        local _ = i3;
                    end;
                end;

                local v271 = { 0, 0, 0 };
                local v272 = { 0, 0, 0 };
                local v273 = v250[v264 + 1];
                v271[p230] = v250[v267];
                v272[p230] = v273;
                local v274 = v251[v265 + 1];
                v271[p231] = v251[v266];
                v272[p231] = v274;
                v271[p232] = v237;
                v272[p232] = v238;
                local v275 = {
                    min = Vector3.new(v271[1], v271[2], v271[3]),
                    max = Vector3.new(v272[1], v272[2], v272[3])
                };
                table.insert(v262, v275);
                v265 = v265 + 1;
                v264 = v267;
            end;
        end;
    end;

    return v262;
end;

local function block(p276, p277) -- Line: 699
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.Size = p277;
    Part.CFrame = p276;

    return Part;
end;

local function looks(p278, p279) -- Line: 707
    -- upvalues: u19 (copy)
    local v280 = u19[p279];

    if v280 then
        local v281 = v280[3];
        local v282 = v280[4];
        local v283 = v280[5];
        local v284 = v280[6];
        p278.Transparency = v280[2];
        p278.CanCollide = v281;
        p278.CanQuery = v282;
        p278.CanTouch = v283;
        p278.CastShadow = v284;
    end;

    p278.Archivable = false;
    p278.Anchored = true;
end;

local function paint(p285, p286) -- Line: 716
    if p286:IsA("PartOperation") and not p286.UsePartColor then
        return;
    end;

    if p285:IsA("PartOperation") then
        p285.UsePartColor = true;
    end;

    p285.Color = p286.Color;
    p285.Material = p286.Material;
    p285.MaterialVariant = p286.MaterialVariant;
end;

local function sane(p287, p288, p289) -- Line: 728
    -- upvalues: boundsIn (copy)
    local v290 = boundsIn(CFrame.identity, p287.ExtentsCFrame, p287.ExtentsSize);
    local math_max_ret = math.max(p289, (p288.max.Y - p288.min.Y) * 0.5 + 1);

    if v290.min.Y < p288.min.Y - math_max_ret or v290.max.Y > p288.max.Y + math_max_ret then
        return false;
    end;

    local v291 = (p288.max.X - p288.min.X) * 0.25 + 2;
    local v292 = (p288.max.Z - p288.min.Z) * 0.25 + 2;
    local v293;

    if v290.min.X >= p288.min.X - v291 and (v290.max.X <= p288.max.X + v291 and v290.min.Z >= p288.min.Z - v292) then
        v293 = v290.max.Z <= p288.max.Z + v292;
    else
        v293 = false;
    end;

    return v293;
end;

local function junk(p294) -- Line: 739
    local ExtentsSize = p294.ExtentsSize;
    local ExtentsCFrame = p294.ExtentsCFrame;
    local X = ExtentsSize.X;
    local XVector = ExtentsCFrame.XVector;

    if ExtentsSize.Y < X then
        X = ExtentsSize.Y;
        XVector = ExtentsCFrame.YVector;
    end;

    if ExtentsSize.Z < X then
        X = ExtentsSize.Z;
        XVector = ExtentsCFrame.ZVector;
    end;

    local v295;

    if X < 0.005 then
        v295 = true;
    elseif X < 0.1 then
        v295 = math.abs(XVector.Y) > 0.3;
    else
        v295 = false;
    end;

    return v295;
end;

local function clipLabelled(p296, p297, p298, p299, p300) -- Line: 752
    local v301 = #p296;
    local v302 = {};

    for i = 1, v301 do
        local v303 = p296[i];
        local v304 = p296[i % v301 + 1];
        local v305 = v303[1] * p297 + v303[2] * p298 - p299;
        local v306 = v304[1] * p297 + v304[2] * p298 - p299;
        local v307;

        if v305 <= 0 then
            table.insert(v302, { v303[1], v303[2], v303[3] });

            if v306 > 0 then
                local v308 = v305 / (v305 - v306);
                table.insert(v302, { v303[1] + (v304[1] - v303[1]) * v308, v303[2] + (v304[2] - v303[2]) * v308, p300 });
                v307 = i;
            else
                v307 = i;
            end;
        elseif v306 <= 0 then
            local v309 = v305 / (v305 - v306);
            table.insert(v302, { v303[1] + (v304[1] - v303[1]) * v309, v303[2] + (v304[2] - v303[2]) * v309, v303[3] });
            v307 = i;
        else
            v307 = i;
        end;
    end;

    return v302;
end;

local function voronoiCell(p310, p311, p312) -- Line: 773
    -- upvalues: clipLabelled (copy)
    local u313 = p310[p311];
    local v314 = {};

    for i, v in p310 do
        if i ~= p311 then
            local v315 = v[1] - u313[1];
            local v316 = v[2] - u313[2];
            table.insert(v314, { i, v315 * v315 + v316 * v316 });
        end;
    end;

    table.sort(v314, function(p317, p318) -- Line: 782
        return p317[2] < p318[2];
    end);
    local u319 = {
        { p312[1], p312[3], 0 },
        { p312[2], p312[3], 0 },
        { p312[2], p312[4], 0 },
        { p312[1], p312[4], 0 }
    };

    local function radius() -- Line: 786
        -- upvalues: u319 (ref), u313 (copy)
        local v320 = 0;

        for _, v in u319 do
            local v321 = v[1] - u313[1];
            local v322 = v[2] - u313[2];
            v320 = math.max(v320, v321 * v321 + v322 * v322);
        end;

        return math.sqrt(v320);
    end;

    local v323 = radius();

    for _, v in v314 do
        local math_sqrt_ret = math.sqrt(v[2]);

        if math_sqrt_ret > 0.0001 then
            if v323 < math_sqrt_ret / 2 then
                break;
            end;

            local v324 = p310[v[1]];
            local v325 = (v324[1] - u313[1]) / math_sqrt_ret;
            local v326 = (v324[2] - u313[2]) / math_sqrt_ret;
            u319 = clipLabelled(u319, v325, v326, ((u313[1] + v324[1]) * v325 + (u313[2] + v324[2]) * v326) / 2, v[1]);

            if #u319 < 3 then
                return nil;
            end;

            v323 = radius();
        end;
    end;

    return u319;
end;

local function cellsOf(u327, u328, p329) -- Line: 814
    -- upvalues: u5 (copy), geo (copy), GeometryService (copy), u14 (copy), voronoiCell (copy), clipLabelled (copy), u11 (copy)
    local Unit = p329.Unit;
    local ExtentsCFrame = u327.ExtentsCFrame;
    local ExtentsSize = u327.ExtentsSize;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.Size = ExtentsSize;
    Part.CFrame = ExtentsCFrame;
    local MaterialVariant = u327.MaterialVariant;
    local Color = u327.Color;
    local Reflectance = u327.Reflectance;
    Part.Material = u327.Material;
    Part.MaterialVariant = MaterialVariant;
    Part.Color = Color;
    Part.Reflectance = Reflectance;
    local CastShadow = u327.CastShadow;
    local CanCollide = u327.CanCollide;
    local CanQuery = u327.CanQuery;
    local CanTouch = u327.CanTouch;
    Part.Transparency = u327.Transparency;
    Part.CastShadow = CastShadow;
    Part.CanCollide = CanCollide;
    Part.CanQuery = CanQuery;
    Part.CanTouch = CanTouch;
    u5.cellbox = (u5.cellbox or 0) + 1;
    local v330, v331 = geo(string.format("cellbox %s %d", u327.Name, #u328), function() -- Line: 821
        -- upvalues: GeometryService (ref), Part (copy), u328 (copy), u14 (ref)
        return GeometryService:FragmentAsync(Part, u328, u14);
    end);
    Part:Destroy();

    if not v330 or type(v331) ~= "table" then
        return nil;
    end;

    local Position = ExtentsCFrame.Position;
    local Unit2 = Unit:Cross(math.abs(Unit.X) < 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 0, 1)).Unit;
    local Unit3 = Unit:Cross(Unit2).Unit;
    local v332 = (-1 / 0);
    local v333 = (-1 / 0);
    local v334 = (-1 / 0);
    local v335 = (1 / 0);
    local v336 = (1 / 0);
    local v337 = (1 / 0);

    for _, v in { -0.5, 0.5 } do
        local v338 = v;

        for _, v2 in { -0.5, 0.5 } do
            local v339 = v2;

            for _, v3 in { -0.5, 0.5 } do
                local v340 = ExtentsCFrame * Vector3.new(ExtentsSize.X * v338, ExtentsSize.Y * v339, ExtentsSize.Z * v3) - Position;
                v337 = math.min(v337, v340:Dot(Unit2));
                v333 = math.max(v333, v340:Dot(Unit2));
                v335 = math.min(v335, v340:Dot(Unit3));
                v334 = math.max(v334, v340:Dot(Unit3));
                v336 = math.min(v336, v340:Dot(Unit));
                v332 = math.max(v332, v340:Dot(Unit));
            end;
        end;
    end;

    local v341 = {};

    for i, v in u328 do
        v341[i] = { (v - Position):Dot(Unit2), (v - Position):Dot(Unit3) };
    end;

    local v342 = {
        v337 - 1,
        v333 + 1,
        v335 - 1,
        v334 + 1
    };
    local v343 = ExtentsSize.Magnitude + 4;
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { u327 };
    local Parent = u327.Parent;
    local CanQuery2 = u327.CanQuery;
    u327.CanQuery = true;
    u327.Parent = workspace;
    local v344 = {};
    local v345 = {};

    for _, v in v331 do
        local v346 = v341[v.Index] and voronoiCell(v341, v.Index, v342);
        v344[v] = v346;

        if v346 then
            local v347 = v;

            for _, v2 in {
                { 1, 0, v333 - 0.05 },
                { -1, 0, -(v337 + 0.05) },
                { 0, 1, v334 - 0.05 },
                { 0, -1, -(v335 + 0.05) }
            } do
                v346 = clipLabelled(v346, v2[1], v2[2], v2[3], 0);

                if #v346 == 0 then
                    break;
                end;
            end;

            if #v346 >= 3 then
                local v348 = 0;
                local v349 = 0;

                for _, v2 in v346 do
                    v348 = v348 + v2[1] / #v346;
                    v349 = v349 + v2[2] / #v346;
                end;

                local v350 = {
                    { v348, v349 }
                };

                for _, v2 in v346 do
                    table.insert(v350, { v2[1] + (v348 - v2[1]) * 0.15, v2[2] + (v349 - v2[2]) * 0.15 });
                end;

                local v351 = true;

                for _, v2 in v350 do
                    local v352 = Position + Unit2 * v2[1] + Unit3 * v2[2];
                    local v353 = workspace:Raycast(v352 + Unit * v343, -Unit * (2 * v343), RaycastParams_new_ret);
                    local v354;

                    if v353 then
                        v354 = workspace:Raycast(v352 - Unit * v343, Unit * (2 * v343), RaycastParams_new_ret);
                    else
                        v354 = v353;
                    end;

                    if not (v353 and (v354 and ((v353.Position - Position):Dot(Unit) >= v332 - 0.05 and (v354.Position - Position):Dot(Unit) <= v336 + 0.05))) then
                        v351 = false;
                        break;
                    end;
                end;

                v345[v347] = v351;
            end;
        end;
    end;

    u327.Parent = Parent;
    u327.CanQuery = CanQuery2;
    local u355 = {};
    local u356 = false;
    local u357 = 0;

    for _, v in v331 do
        local v358 = v344[v];

        if v345[v] then
            table.insert(u355, v);
        elseif v358 then
            v.Instance:Destroy();
            local v359 = v341[v.Index];
            local u360 = v;
            local v361 = {};
            local u362 = {};

            for _, v2 in v358 do
                local v363 = v2[3];

                if v363 > 0 and not v361[v363] then
                    v361[v363] = true;
                    local v364 = v341[v363];
                    local Unit4 = (Unit2 * (v364[1] - v359[1]) + Unit3 * (v364[2] - v359[2])).Unit;
                    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Position + Unit2 * ((v359[1] + v364[1]) / 2) + Unit3 * ((v359[2] + v364[2]) / 2) + Unit4 * v343, Unit4, Unit);
                    local Vector3_new_ret = Vector3.new(v343 * 2, v343 * 2, v343 * 2);
                    local Part2 = Instance.new("Part");
                    Part2.Anchored = true;
                    Part2.Size = Vector3_new_ret;
                    Part2.CFrame = CFrame_fromMatrix_ret;
                    table.insert(u362, Part2);
                end;
            end;

            if #u362 == 0 then
                local v365 = {
                    Instance = u327:Clone(),
                    Index = u360.Index
                };
                table.insert(u355, v365);
            else
                u357 = u357 + 1;
                u5.cellcut = (u5.cellcut or 0) + 1;
                task.spawn(function() -- Line: 917
                    -- upvalues: geo (ref), u327 (copy), GeometryService (ref), u362 (copy), u11 (ref), u356 (ref), u355 (copy), u360 (copy), u357 (ref)
                    local v366, v367 = geo("cellcut " .. u327.Name, function() -- Line: 918
                        -- upvalues: GeometryService (ref), u327 (ref), u362 (ref), u11 (ref)
                        return GeometryService:SubtractAsync(u327, u362, u11);
                    end);

                    for _, v2 in u362 do
                        v2:Destroy();
                    end;

                    if v366 and type(v367) == "table" then
                        for i = 2, #v367 do
                            v367[i]:Destroy();
                            local _ = i;
                        end;

                        if v367[1] then
                            if u356 then
                                v367[1]:Destroy();
                            else
                                table.insert(u355, {
                                    Instance = v367[1],
                                    Index = u360.Index
                                });
                            end;
                        end;
                    end;

                    u357 = u357 - 1;
                end);
            end;
        else
            v.Instance:Destroy();
        end;
    end;

    local os_clock_ret = os.clock();

    while u357 > 0 and os.clock() - os_clock_ret < 6 do
        task.wait();
    end;

    return u355;
end;

local function fragmentSafely(u368, p369, p370, p371, p372, p373) -- Line: 951
    -- upvalues: cellsOf (copy), u5 (copy), geo (copy), GeometryService (copy), u14 (copy), sane (copy)
    for i = 1, 2 do
        local v374, u375;

        if i == 2 or not p372 then
            local v376 = i == 1 and 0.04 or 0.3;
            v374 = i;
            u375 = {};

            for _, v in p369 do
                local v377 = math.random() - 0.5;
                local v378 = math.random() - 0.5;
                local v379 = math.random() - 0.5;
                local v380 = v + Vector3.new(v377, v378, v379) * v376;
                table.insert(u375, v380);
            end;
        else
            v374 = i;
            u375 = p369;
        end;

        local v381, v382;

        if p373 then
            v381, v382 = pcall(cellsOf, u368, u375, p373);
        else
            u5.frag = (u5.frag or 0) + 1;
            v381, v382 = geo(string.format("frag %s %s %d", u368.ClassName, u368.Name, #u375), function() -- Line: 967
                -- upvalues: GeometryService (ref), u368 (copy), u375 (ref), u14 (ref)
                return GeometryService:FragmentAsync(u368, u375, u14);
            end);
        end;

        if v381 and type(v382) == "table" then
            local v383 = {};
            local v384 = {};

            for _, v in v382 do
                local Instance2 = v.Instance;
                local ExtentsSize = Instance2.ExtentsSize;
                local ExtentsCFrame = Instance2.ExtentsCFrame;
                local X = ExtentsSize.X;
                local XVector = ExtentsCFrame.XVector;

                if ExtentsSize.Y < X then
                    X = ExtentsSize.Y;
                    XVector = ExtentsCFrame.YVector;
                end;

                if ExtentsSize.Z < X then
                    X = ExtentsSize.Z;
                    XVector = ExtentsCFrame.ZVector;
                end;

                local v385;

                if X < 0.005 then
                    v385 = true;
                elseif X < 0.1 then
                    v385 = math.abs(XVector.Y) > 0.3;
                else
                    v385 = false;
                end;

                if v385 then
                    v.Instance:Destroy();
                else
                    local v386 = sane(v.Instance, p370, p371) and v384 and v384 or v383;
                    table.insert(v386, v);
                end;
            end;

            if #v383 == 0 or v374 == 2 then
                for _, v in v383 do
                    v.Instance:Destroy();
                end;

                return v384, #v383;
            end;

            for _, v in v384 do
                v.Instance:Destroy();
            end;

            for _, v in v383 do
                v.Instance:Destroy();
            end;
        end;
    end;

    return nil, 0;
end;

local function oneCell(p387, p388, p389) -- Line: 998
    local Position = p388.Position;
    local v390 = (1 / 0);
    local v391 = nil;

    for i, v in p387 do
        local Magnitude = (v - Position).Magnitude;

        if Magnitude < v390 then
            v391 = i;
            v390 = Magnitude;
        end;
    end;

    if not v391 then
        return nil;
    end;

    local v392 = v390 + p389.Magnitude;
    local v393 = {};

    for _, v in p387 do
        if (v - Position).Magnitude <= v392 then
            table.insert(v393, v);
        end;
    end;

    if #v393 <= 1 then
        return v391;
    end;

    local v394 = p387[v391];

    for i = 0, 5 do
        local v395 = i;

        for i2 = 0, 5 do
            local v396 = i2;

            for i3 = 0, 2 do
                local v397 = p388 * Vector3.new((v395 / 5 - 0.5) * p389.X, (i3 / 2 - 0.5) * p389.Y, (v396 / 5 - 0.5) * p389.Z);
                local v398 = (v397 - v394).Magnitude - 0.05;
                local _ = i3;

                for _, v in v393 do
                    if v ~= v394 and (v397 - v).Magnitude < v398 then
                        return nil;
                    end;
                end;
            end;
        end;
    end;

    return v391;
end;

local function isBlock(p399) -- Line: 1037
    local v400 = p399:IsA("Part") and p399.Shape == Enum.PartType.Block;

    return v400;
end;

local function frameOf(p401) -- Line: 1041
    local v402 = p401:IsA("Part") and p401.Shape == Enum.PartType.Block;

    if v402 then
        return p401.CFrame, p401.Size;
    end;

    return p401.ExtentsCFrame, p401.ExtentsSize;
end;

local function clip(p403, p404) -- Line: 1048
    local v405 = p404 / 2;
    local v406 = p403.min:Max(-v405);
    local v407 = p403.max:Min(v405);
    local v408 = v407 - v406;

    return v408.X > 0.001 and (v408.Y > 0.001 and v408.Z > 0.001) and {
        min = v406,
        max = v407
    } or nil;
end;

local function open(p409, p410) -- Line: 1058
    local v411 = { p410.X / 2, p410.Y / 2, p410.Z / 2 };
    local v412 = { p409.min.X, p409.min.Y, p409.min.Z };
    local v413 = { p409.max.X, p409.max.Y, p409.max.Z };

    for i = 1, 3 do
        if v412[i] <= -v411[i] + 0.001 then
            v412[i] = v412[i] - 0.5;
        end;

        local v414;

        if v413[i] >= v411[i] - 0.001 then
            v413[i] = v413[i] + 0.5;
            v414 = i;
        else
            v414 = i;
        end;
    end;

    return {
        min = Vector3.new(v412[1], v412[2], v412[3]),
        max = Vector3.new(v413[1], v413[2], v413[3])
    };
end;

local function deepen(p415, p416, p417, p418) -- Line: 1073
    -- upvalues: uprightAxis (copy), u15 (copy), clip (copy)
    if p418 <= 0 then
        return p415;
    end;

    local v419 = uprightAxis(p416);
    local v420 = { p415.min.X, p415.min.Y, p415.min.Z };
    local v421 = { p415.max.X, p415.max.Y, p415.max.Z };

    if p416:VectorToWorldSpace(u15[v419]).Y > 0 then
        v420[v419] = v420[v419] - p418;
    else
        v421[v419] = v421[v419] + p418;
    end;

    return clip({
        min = Vector3.new(v420[1], v420[2], v420[3]),
        max = Vector3.new(v421[1], v421[2], v421[3])
    }, p417) or p415;
end;

local function centreOf(p422, p423) -- Line: 1088
    return p422 * CFrame.new((p423.min + p423.max) / 2);
end;

local function worldOf(p424, p425) -- Line: 1092
    -- upvalues: boundsIn (copy)
    return boundsIn(CFrame.identity, p424 * CFrame.new((p425.min + p425.max) / 2), p425.max - p425.min);
end;

local function boxCopy(p426, p427, p428, p429) -- Line: 1096
    -- upvalues: u19 (copy)
    local Instance_fromExisting_ret = Instance.fromExisting(p426);
    Instance_fromExisting_ret.Size = p428.max - p428.min;
    Instance_fromExisting_ret.CFrame = p427 * CFrame.new((p428.min + p428.max) / 2);
    local v430 = u19[p426];

    if v430 then
        local v431 = v430[3];
        local v432 = v430[4];
        local v433 = v430[5];
        local v434 = v430[6];
        Instance_fromExisting_ret.Transparency = v430[2];
        Instance_fromExisting_ret.CanCollide = v431;
        Instance_fromExisting_ret.CanQuery = v432;
        Instance_fromExisting_ret.CanTouch = v433;
        Instance_fromExisting_ret.CastShadow = v434;
    end;

    Instance_fromExisting_ret.Archivable = false;
    Instance_fromExisting_ret.Anchored = true;

    if p429 then
        for _, child in p426:GetChildren() do
            if child:IsA("Texture") then
                local v435 = child:Clone();
                v435.Transparency = u19[p426] and u19[p426][7][child] or child.Transparency;
                v435.Parent = Instance_fromExisting_ret;
            end;
        end;
    end;

    return Instance_fromExisting_ret;
end;

local function flatAxes(p436) -- Line: 1113
    -- upvalues: uprightAxis (copy)
    local v437 = uprightAxis(p436);
    local v438 = v437 == 1 and 2 or 1;

    if v437 == 3 then
        return v438, 2;
    end;

    return v438, 3;
end;

local function clipFlat(p439, p440, p441, p442) -- Line: 1118
    local v443 = #p439;
    local v444 = {};

    for i = 1, v443 do
        local v445 = p439[i];
        local v446 = p439[i % v443 + 1];
        local v447 = p441 * v445[p440] - p442;
        local v448 = p441 * v446[p440] - p442;

        if v447 <= 0 then
            table.insert(v444, v445);
        end;

        local v449;

        if v447 < 0 and v448 > 0 or v447 > 0 and v448 < 0 then
            local v450 = v447 / (v447 - v448);
            table.insert(v444, { v445[1] + (v446[1] - v445[1]) * v450, v445[2] + (v446[2] - v445[2]) * v450 });
            v449 = i;
        else
            v449 = i;
        end;
    end;

    return v444;
end;

local function slabHole(p451, p452, p453, p454) -- Line: 1135
    -- upvalues: clip (copy), boundsIn (copy), uprightAxis (copy), clipFlat (copy)
    local v455 = clip(boundsIn(p451, p453, p454), p452);

    if not v455 then
        return nil;
    end;

    local _, v456 = uprightAxis(p451);
    local _, v457 = uprightAxis(p453);

    if v456 < 0.999 or v457 < 0.999 then
        return v455;
    end;

    local v458 = uprightAxis(p451);
    local v459 = v458 == 1 and 2 or 1;
    local v460 = v458 == 3 and 2 or 3;
    local v461 = {};

    for _, v in { { -1, -1 }, { 1, -1 }, { 1, 1 }, { -1, 1 } } do
        local v462 = p451:PointToObjectSpace(p453 * Vector3.new(v[1] * p454.X / 2, 0, v[2] * p454.Z / 2));
        local v463 = {};
        local v464;

        if v459 == 1 then
            v464 = v462.X;
        elseif v459 == 2 then
            v464 = v462.Y;
        else
            v464 = v462.Z;
        end;

        local v465;

        if v460 == 1 then
            v465 = v462.X;
        elseif v460 == 2 then
            v465 = v462.Y;
        else
            v465 = v462.Z;
        end;

        v463[1], v463[2] = v464, v465;
        table.insert(v461, v463);
    end;

    local v466;

    if v459 == 1 then
        v466 = p452.X;
    elseif v459 == 2 then
        v466 = p452.Y;
    else
        v466 = p452.Z;
    end;

    local v467 = v466 / 2;
    local v468;

    if v460 == 1 then
        v468 = p452.X;
    elseif v460 == 2 then
        v468 = p452.Y;
    else
        v468 = p452.Z;
    end;

    local v469 = v468 / 2;

    for _, v in {
        { 1, -1, v467 },
        { 1, 1, v467 },
        { 2, -1, v469 },
        { 2, 1, v469 }
    } do
        v461 = clipFlat(v461, v[1], v[2], v[3]);

        if #v461 == 0 then
            return nil;
        end;
    end;

    local v470 = (1 / 0);
    local v471 = (-1 / 0);
    local v472 = (1 / 0);
    local v473 = (-1 / 0);

    for _, v in v461 do
        v470 = math.min(v470, v[1]);
        v471 = math.max(v471, v[1]);
        v472 = math.min(v472, v[2]);
        v473 = math.max(v473, v[2]);
    end;

    local v474 = { v455.min.X, v455.min.Y, v455.min.Z };
    local v475 = { v455.max.X, v455.max.Y, v455.max.Z };
    local math_max_ret = math.max(v474[v459], v470);
    local math_min_ret = math.min(v475[v459], v471);
    v474[v459] = math_max_ret;
    v475[v459] = math_min_ret;
    local math_max_ret2 = math.max(v474[v460], v472);
    local math_min_ret2 = math.min(v475[v460], v473);
    v474[v460] = math_max_ret2;
    v475[v460] = math_min_ret2;

    return v475[v459] - v474[v459] > 0.001 and v475[v460] - v474[v460] > 0.001 and {
        min = Vector3.new(v474[1], v474[2], v474[3]),
        max = Vector3.new(v475[1], v475[2], v475[3])
    } or nil;
end;

local function holds(p476, p477, p478, p479) -- Line: 1173
    -- upvalues: uprightAxis (copy)
    local v480 = uprightAxis(p476);
    local v481 = v480 == 1 and 2 or 1;
    local v482 = v480 == 3 and 2 or 3;
    local v483 = p476:PointToObjectSpace(p478);
    local v484;

    if v481 == 1 then
        v484 = v483.X;
    elseif v481 == 2 then
        v484 = v483.Y;
    else
        v484 = v483.Z;
    end;

    local v485;

    if v482 == 1 then
        v485 = v483.X;
    elseif v482 == 2 then
        v485 = v483.Y;
    else
        v485 = v483.Z;
    end;

    local v486 = false;
    local min = p477.min;
    local v487;

    if v481 == 1 then
        v487 = min.X;
    elseif v481 == 2 then
        v487 = min.Y;
    else
        v487 = min.Z;
    end;

    if v487 - p479 <= v484 then
        v486 = false;
        local max = p477.max;
        local v488;

        if v481 == 1 then
            v488 = max.X;
        elseif v481 == 2 then
            v488 = max.Y;
        else
            v488 = max.Z;
        end;

        if v484 <= v488 + p479 then
            v486 = false;
            local min2 = p477.min;
            local v489;

            if v482 == 1 then
                v489 = min2.X;
            elseif v482 == 2 then
                v489 = min2.Y;
            else
                v489 = min2.Z;
            end;

            if v489 - p479 <= v485 then
                local max2 = p477.max;
                local v490;

                if v482 == 1 then
                    v490 = max2.X;
                elseif v482 == 2 then
                    v490 = max2.Y;
                else
                    v490 = max2.Z;
                end;

                v486 = v485 <= v490 + p479;
            end;
        end;
    end;

    return v486;
end;

local function samplesIn(p491, p492, p493, p494) -- Line: 1180
    -- upvalues: uprightAxis (copy)
    local v495 = uprightAxis(p491);
    local v496 = v495 == 1 and 2 or 1;
    local v497 = v495 == 3 and 2 or 3;
    local min = p492.min;
    local v498;

    if v496 == 1 then
        v498 = min.X;
    elseif v496 == 2 then
        v498 = min.Y;
    else
        v498 = min.Z;
    end;

    local max = p492.max;
    local v499;

    if v496 == 1 then
        v499 = max.X;
    elseif v496 == 2 then
        v499 = max.Y;
    else
        v499 = max.Z;
    end;

    local min2 = p492.min;
    local v500;

    if v497 == 1 then
        v500 = min2.X;
    elseif v497 == 2 then
        v500 = min2.Y;
    else
        v500 = min2.Z;
    end;

    local max2 = p492.max;
    local v501;

    if v497 == 1 then
        v501 = max2.X;
    elseif v497 == 2 then
        v501 = max2.Y;
    else
        v501 = max2.Z;
    end;

    local math_ceil_ret = math.ceil((v499 - v498) / p493);
    local math_clamp_ret = math.clamp(math_ceil_ret, 1, p494);
    local math_ceil_ret2 = math.ceil((v501 - v500) / p493);
    local math_clamp_ret2 = math.clamp(math_ceil_ret2, 1, p494);
    local v502 = (p492.min + p492.max) / 2;
    local v503 = {};

    for i = 0, math_clamp_ret - 1 do
        local v504 = i;

        for i2 = 0, math_clamp_ret2 - 1 do
            local v505 = {
                v502.X,
                v502.Y,
                v502.Z,
                [v496] = v498 + (v504 + 0.5) * (v499 - v498) / math_clamp_ret,
                [v497] = v500 + (i2 + 0.5) * (v501 - v500) / math_clamp_ret2
            };
            local v506 = p491 * Vector3.new(v505[1], v505[2], v505[3]);
            table.insert(v503, v506);
            local _ = i2;
        end;
    end;

    return v503;
end;

local function edgeSamples(p507, p508, p509, p510, p511) -- Line: 1199
    -- upvalues: uprightAxis (copy)
    local v512 = uprightAxis(p507);
    local v513 = v512 == 1 and 2 or 1;
    local v514 = v512 == 3 and 2 or 3;
    local v515 = (p508.min + p508.max) / 2;
    local v516 = {};

    for _, v in { v513, v514 } do
        local v517 = v == v513 and v514 and v514 or v513;
        local min = p508.min;
        local v518;

        if v517 == 1 then
            v518 = min.X;
        elseif v517 == 2 then
            v518 = min.Y;
        else
            v518 = min.Z;
        end;

        local max = p508.max;
        local v519;

        if v517 == 1 then
            v519 = max.X;
        elseif v517 == 2 then
            v519 = max.Y;
        else
            v519 = max.Z;
        end;

        local math_ceil_ret = math.ceil((v519 - v518) / p510);
        local math_clamp_ret = math.clamp(math_ceil_ret, 1, 60);
        local max2 = p508.max;
        local v520;

        if v == 1 then
            v520 = max2.X;
        elseif v == 2 then
            v520 = max2.Y;
        else
            v520 = max2.Z;
        end;

        local min2 = p508.min;
        local v521;

        if v == 1 then
            v521 = min2.X;
        elseif v == 2 then
            v521 = min2.Y;
        else
            v521 = min2.Z;
        end;

        local math_min_ret = math.min(p511, (v520 - v521) / 2);
        local v522 = v;

        for _, v2 in { -1, 1 } do
            local v523, v524;

            if v2 < 0 then
                local min3 = p508.min;

                if v522 == 1 then
                    v523 = min3.X;
                elseif v522 == 2 then
                    v523 = min3.Y;
                else
                    v523 = min3.Z;
                end;

                if not v523 then
                    v524 = p508.max;

                    if v522 == 1 then
                        v523 = v524.X;
                    elseif v522 == 2 then
                        v523 = v524.Y;
                    else
                        v523 = v524.Z;
                    end;
                end;
            else
                v524 = p508.max;

                if v522 == 1 then
                    v523 = v524.X;
                elseif v522 == 2 then
                    v523 = v524.Y;
                else
                    v523 = v524.Z;
                end;
            end;

            local math_abs_ret = math.abs(v523);
            local v525;

            if v522 == 1 then
                v525 = p509.X;
            elseif v522 == 2 then
                v525 = p509.Y;
            else
                v525 = p509.Z;
            end;

            if math.abs(math_abs_ret - v525 / 2) < 0.01 then
                local v526 = v2;

                for i = 0, math_clamp_ret - 1 do
                    local v527 = {
                        v515.X,
                        v515.Y,
                        v515.Z,
                        [v522] = v523 - v526 * math_min_ret,
                        [v517] = v518 + (i + 0.5) * (v519 - v518) / math_clamp_ret
                    };
                    local v528 = p507 * Vector3.new(v527[1], v527[2], v527[3]);
                    table.insert(v516, v528);
                    local _ = i;
                end;
            end;
        end;
    end;

    return v516;
end;

local function hide(p529) -- Line: 1223
    -- upvalues: u19 (copy), script_Parent (copy)
    if u19[p529] then
        return;
    end;

    local v530 = {
        p529,
        p529.Transparency,
        p529.CanCollide,
        p529.CanQuery,
        p529.CanTouch,
        p529.CastShadow,
        {}
    };

    for _, child in p529:GetChildren() do
        if child:IsA("Decal") or child:IsA("Texture") then
            v530[7][child] = child.Transparency;
            child.Transparency = 1;
        end;
    end;

    u19[p529] = v530;

    if script_Parent.IsDestructible(p529) then
        script_Parent.LocalHidden[p529] = true;
    end;

    p529.Transparency = 1;
    p529.CanCollide = false;
    p529.CanQuery = false;
    p529.CanTouch = false;
    p529.CastShadow = false;
end;

local function unhide(p531) -- Line: 1245
    -- upvalues: u19 (copy), script_Parent (copy)
    local v532 = u19[p531];

    if not v532 then
        return;
    end;

    u19[p531] = nil;
    script_Parent.LocalHidden[p531] = nil;
    local v533 = v532[3];
    local v534 = v532[4];
    local v535 = v532[5];
    local v536 = v532[6];
    p531.Transparency = v532[2];
    p531.CanCollide = v533;
    p531.CanQuery = v534;
    p531.CanTouch = v535;
    p531.CastShadow = v536;

    for i, v in v532[7] do
        if i.Parent then
            i.Transparency = v;
        end;
    end;
end;

script_Parent.Reveal = unhide;

local function planBlock(p537, p538) -- Line: 1261
    -- upvalues: u17 (copy), u18 (copy), touching (copy), subtract (copy), subtractAll (copy)
    local v539 = p537:IsA("Part") and p537.Shape == Enum.PartType.Block;
    local v540;

    if v539 then
        local _ = p537.CFrame;
        v540 = p537.Size;
    else
        local _ = p537.ExtentsCFrame;
        v540 = p537.ExtentsSize;
    end;

    local v541 = u17[p537] or {};
    local v542 = u18[p537];
    local v543 = {
        block = true,
        part = p537,
        keep = {},
        add = {},
        drop = {}
    };

    if #v541 == 0 then
        v543.clear = true;
        v543.drop = v542 or {};

        return v543;
    end;

    if v542 and p538 then
        for _, v in p538 do
            local v544 = v;
            v542 = {};

            for _, v2 in v542 do
                if touching(v2, v544.box) then
                    if v2.inst then
                        table.insert(v543.drop, v2);
                    end;

                    for _, v3 in subtract(v2, v544.box) do
                        table.insert(v542, v3);
                    end;
                else
                    table.insert(v542, v2);
                end;
            end;
        end;

        for _, v in v542 do
            if v.inst then
                table.insert(v543.keep, v);
            else
                table.insert(v543.add, v);
            end;
        end;

        return v543;
    end;

    v543.drop = v542 or {};
    local v545 = {
        {
            min = -v540 / 2,
            max = v540 / 2
        }
    };

    for _, v in v541 do
        v545 = subtractAll(v545, v.box);
    end;

    v543.add = v545;

    return v543;
end;

local function planMesh(p546) -- Line: 1307
    -- upvalues: u17 (copy), u18 (copy), open (copy), u5 (copy), geo (copy), GeometryService (copy), u12 (copy), u11 (copy), sane (copy), boundsIn (copy), u19 (copy)
    local v547 = u17[p546] or {};
    local v548 = {
        block = false,
        part = p546,
        keep = {},
        add = {},
        drop = u18[p546] or {}
    };

    if #v547 == 0 then
        v548.clear = true;

        return v548;
    end;

    local v549 = p546:IsA("Part") and p546.Shape == Enum.PartType.Block;
    local v550, v551;

    if v549 then
        v550 = p546.CFrame;
        v551 = p546.Size;
    else
        v550 = p546.ExtentsCFrame;
        v551 = p546.ExtentsSize;
    end;

    local Instance_fromExisting_ret = Instance.fromExisting(p546);
    Instance_fromExisting_ret.Archivable = true;
    local u552 = {};

    for _, v in v547 do
        local v553 = open(v.box, v551);
        local v554 = v550 * CFrame.new((v553.min + v553.max) / 2);
        local v555 = v553.max - v553.min;
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.Size = v555;
        Part.CFrame = v554;
        table.insert(u552, Part);
    end;

    u5.rest = (u5.rest or 0) + 1;
    local u556 = p546:IsA("Part") and (p546.Shape == Enum.PartType.Cylinder and true or p546.Shape == Enum.PartType.Ball);
    local v557, v558 = geo(string.format("rest %s %d", p546.Name, #u552), function() -- Line: 1324
        -- upvalues: GeometryService (ref), Instance_fromExisting_ret (copy), u552 (copy), u556 (copy), u12 (ref), u11 (ref)
        return GeometryService:SubtractAsync(Instance_fromExisting_ret, u552, u556 and u12 or u11);
    end);
    Instance_fromExisting_ret:Destroy();

    for _, v in u552 do
        v:Destroy();
    end;

    if not v557 or type(v558) ~= "table" then
        return nil, tostring(v558);
    end;

    for i = 2, #v558 do
        v558[i]:Destroy();
        local _ = i;
    end;

    local v559 = v558[1];

    if v559 then
        if not sane(v559, boundsIn(CFrame.identity, p546.ExtentsCFrame, p546.ExtentsSize), 0.3) then
            v559:Destroy();

            return nil, "result out of bounds";
        end;

        local v560 = u19[p546];

        if v560 then
            local v561 = v560[3];
            local v562 = v560[4];
            local v563 = v560[5];
            local v564 = v560[6];
            v559.Transparency = v560[2];
            v559.CanCollide = v561;
            v559.CanQuery = v562;
            v559.CanTouch = v563;
            v559.CastShadow = v564;
        end;

        v559.Archivable = false;
        v559.Anchored = true;

        if not p546:IsA("PartOperation") or p546.UsePartColor then
            if v559:IsA("PartOperation") then
                v559.UsePartColor = true;
            end;

            v559.Color = p546.Color;
            v559.Material = p546.Material;
            v559.MaterialVariant = p546.MaterialVariant;
        end;

        table.insert(v548.add, {
            inst = v559
        });
    end;

    return v548;
end;

local function planAll(p565, p566, p567) -- Line: 1350
    -- upvalues: u18 (copy), planBlock (copy), planMesh (copy), u31 (copy)
    local u568 = {};
    local u569 = 0;
    local u570 = {};
    local u571 = false;

    for i, v in p565 do
        if p567 and i % 24 == 0 then
            p567();
        end;

        if v:IsDescendantOf(workspace) then
            local v572 = v:IsA("Part") and v.Shape == Enum.PartType.Block;

            if v572 then
                local v573;

                if p566 then
                    v573 = p566[v];
                else
                    v573 = p566;
                end;

                local v574 = planBlock(v, v573);
                table.insert(u568, v574);
            else
                u569 = u569 + 1;
                u570[v] = "timed out";
                task.spawn(function() -- Line: 1365
                    -- upvalues: planMesh (ref), v (copy), u571 (ref), u570 (copy), u568 (copy), u569 (ref)
                    local v575, v576, v577 = pcall(planMesh, v);

                    if u571 then
                        for _, v2 in v575 and (v576 and v576.add) or {} do
                            if v2.inst then
                                v2.inst:Destroy();
                            end;
                        end;
                    elseif v575 and v576 then
                        u570[v] = nil;
                        table.insert(u568, v576);
                    else
                        u570[v] = v575 and v577 and v577 or tostring(v576);
                    end;

                    u569 = u569 - 1;
                end);
            end;
        else
            table.insert(u568, {
                clear = true,
                part = v,
                keep = {},
                add = {},
                drop = u18[v] or {}
            });
        end;
    end;

    local os_clock_ret = os.clock();

    while u569 > 0 and os.clock() - os_clock_ret < 10 do
        task.wait();
    end;

    for i, v in u570 do
        local v578 = "kept the old floor for " .. i:GetFullName() .. " (" .. v .. ")";
        local v579 = i:GetFullName() .. "|" .. v578:gsub("%d", ""):sub(1, 12);

        if not u31[v579] then
            u31[v579] = true;
            warn("Shatter: " .. v578);
        end;
    end;

    return u568, u570;
end;

local function fill(p580) -- Line: 1394
    -- upvalues: boxCopy (copy), u21 (copy)
    if p580.clear then
        return;
    end;

    local part = p580.part;
    local block2 = p580.block;

    if block2 then
        local v581 = part:IsA("Part") and part.Shape == Enum.PartType.Block;

        if v581 then
            block2 = part.CFrame;
            local _ = part.Size;
        else
            block2 = part.ExtentsCFrame;
            local _ = part.ExtentsSize;
        end;
    end;

    for _, v in p580.add do
        if not v.inst then
            v.inst = boxCopy(part, block2, v, true);

            if u21[part] then
                local v582 = v;

                for _, child in part:GetChildren() do
                    if child:IsA("DataModelMesh") then
                        local v583 = child:Clone();

                        if v583 then
                            v583.Parent = v582.inst;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

local function applyAll(p584) -- Line: 1417
    -- upvalues: u20 (copy), u18 (copy), u17 (copy), unhide (copy), u21 (copy), u26 (copy), floorFolder (copy), fill (copy), hide (copy), u22 (copy), u23 (ref)
    for _, v in p584 do
        local part = v.part;
        local v585 = v;

        for _, v2 in v.drop do
            if v2.inst then
                u20[v2.inst] = nil;
                v2.inst:Destroy();
                v2.inst = nil;
            end;
        end;

        if v585.clear then
            u18[part] = nil;
            u17[part] = nil;
            unhide(part);
            u21[part] = nil;
        else
            local table_clone_ret = table.clone(v585.keep);
            local v586 = nil;

            for _, v2 in u26 do
                if part:IsDescendantOf(v2.root) then
                    v586 = v2.root;
                    break;
                end;
            end;

            local v587 = u21[part];

            if v587 then
                local v588 = v586 or (workspace:FindFirstChild("Map") or workspace);
                v587 = v588:FindFirstChild("ShatterGhost");

                if not v587 then
                    v587 = Instance.new("Folder");
                    v587.Name = "ShatterGhost";
                    v587.Parent = v588;
                end;
            end;

            if not v587 and #v585.add > 0 then
                v587 = floorFolder(v586);
            end;

            fill(v585);

            for _, v2 in v585.add do
                u20[v2.inst] = part;
                v2.inst.Parent = v587;
                table.insert(table_clone_ret, v2);
            end;

            u18[part] = table_clone_ret;
            hide(part);
        end;

        if v585.clear then
            u22[part] = nil;
        else
            u23 = u23 + 1;
            u22[part] = u23;
        end;
    end;
end;

local function slabMesh(p589) -- Line: 1457
    if not (p589:IsA("MeshPart") and (p589.TextureID == "" and not p589:FindFirstChildOfClass("SurfaceAppearance"))) then
        return false;
    end;

    local ExtentsSize = p589.ExtentsSize;
    local v590;

    if ExtentsSize.Y >= 0.2 then
        v590 = ExtentsSize.Y <= math.min(ExtentsSize.X, ExtentsSize.Z) * 0.35;
    else
        v590 = false;
    end;

    return v590;
end;

local function isFloor(p591, p592) -- Line: 1465
    -- upvalues: u21 (copy), script_Parent (copy), u19 (copy), uprightAxis (copy)
    if u21[p591] or (script_Parent.chunks[p591] or (not p591.Anchored or p591:FindFirstChildWhichIsA("DataModelMesh"))) then
        return false;
    end;

    if p592.NoVoxel and script_Parent.IsDestructible(p591) then
        return false;
    end;

    if not (p591:IsA("Part") or (p591:IsA("WedgePart") or (p591:IsA("CornerWedgePart") or p591:IsA("UnionOperation")))) then
        local v593;

        if p591:IsA("MeshPart") and (p591.TextureID == "" and not p591:FindFirstChildOfClass("SurfaceAppearance")) then
            local ExtentsSize = p591.ExtentsSize;

            if ExtentsSize.Y >= 0.2 then
                v593 = ExtentsSize.Y <= math.min(ExtentsSize.X, ExtentsSize.Z) * 0.35;
            else
                v593 = false;
            end;
        else
            v593 = false;
        end;

        if not v593 then
            return false;
        end;
    end;

    if p591.Transparency >= 0.95 and not u19[p591] then
        return false;
    end;

    local ExtentsSize = p591.ExtentsSize;
    local v594 = uprightAxis(p591.ExtentsCFrame);
    local v595, v596;

    if v594 == 1 then
        v595 = ExtentsSize.Y;
        v596 = ExtentsSize.Z;
    elseif v594 == 2 then
        v595 = ExtentsSize.X;
        v596 = ExtentsSize.Z;
    else
        v595 = ExtentsSize.X;
        v596 = ExtentsSize.Y;
    end;

    if math.min(v595, v596) < p592.MinFloorWidth or v595 * v596 < p592.MinFloorArea then
        return false;
    end;

    local Parent = p591.Parent;

    return not (Parent and (Parent.Name == "DestructionPieces" or Parent:FindFirstChildOfClass("Humanoid")));
end;

local function isGround(p597, p598) -- Line: 1489
    -- upvalues: isFloor (copy), uprightAxis (copy)
    if not isFloor(p597, p598) then
        return false;
    end;

    local ExtentsSize = p597.ExtentsSize;
    local v599 = uprightAxis(p597.ExtentsCFrame);
    local v600, v601;

    if v599 == 1 then
        v600 = ExtentsSize.Y;
        v601 = ExtentsSize.Z;
    elseif v599 == 2 then
        v600 = ExtentsSize.X;
        v601 = ExtentsSize.Z;
    else
        v600 = ExtentsSize.X;
        v601 = ExtentsSize.Y;
    end;

    local v602;

    if v600 * v601 >= p598.GroundArea then
        v602 = math.min(v600, v601) >= p598.GroundWidth;
    else
        v602 = false;
    end;

    return v602;
end;

local function unseen(p603) -- Line: 1497
    if p603.Transparency >= 0.95 then
        return true;
    end;

    local v604 = p603:FindFirstChildWhichIsA("DataModelMesh");

    if not v604 then
        return false;
    end;

    local Scale = v604.Scale;
    local v605;

    if math.max(Scale.X, Scale.Y, Scale.Z) < 0.01 then
        v605 = true;
    else
        v605 = v604:IsA("SpecialMesh");

        if v605 then
            if v604.MeshType == Enum.MeshType.FileMesh then
                v605 = v604.MeshId == "";
            else
                v605 = false;
            end;
        end;
    end;

    return v605;
end;

local function ghostLike(p606) -- Line: 1509
    -- upvalues: u21 (copy), u19 (copy), u20 (copy), uprightAxis (copy), unseen (copy), u1 (copy)
    if u21[p606] then
        return true;
    end;

    if not (p606:IsA("Part") and (p606.Shape == Enum.PartType.Block and (p606.Anchored and (p606.CanCollide and not (u19[p606] or u20[p606]))))) then
        return false;
    end;

    local _, v607 = uprightAxis(p606.CFrame);

    if v607 < 0.999 or not unseen(p606) then
        return false;
    end;

    local ExtentsSize = p606.ExtentsSize;
    local v608 = uprightAxis(p606.ExtentsCFrame);
    local v609, v610;

    if v608 == 1 then
        v609 = ExtentsSize.Y;
        v610 = ExtentsSize.Z;
    elseif v608 == 2 then
        v609 = ExtentsSize.X;
        v610 = ExtentsSize.Z;
    else
        v609 = ExtentsSize.X;
        v610 = ExtentsSize.Y;
    end;

    local v611;

    if math.min(v609, v610) >= u1.MinFloorWidth then
        v611 = v609 * v610 >= u1.MinFloorArea;
    else
        v611 = false;
    end;

    return v611;
end;

local function ghostsIn(u612) -- Line: 1524
    -- upvalues: u25 (copy), ghostLike (copy)
    if u25[u612] then
        return u25[u612];
    end;

    local u613 = {};
    local u614 = {};
    u25[u612] = u613;

    local function _(p615) -- Line: 1530
        -- upvalues: u614 (copy), ghostLike (ref), u613 (copy)
        if not u614[p615] and ghostLike(p615) then
            u614[p615] = true;
            table.insert(u613, p615);
        end;
    end;

    for _, descendant in u612:GetDescendants() do
        if descendant:IsA("BasePart") and (not u614[descendant] and ghostLike(descendant)) then
            u614[descendant] = true;
            table.insert(u613, descendant);
        end;
    end;

    local u616 = nil;
    u616 = u612.DescendantAdded:Connect(function(p617) -- Line: 1542
        -- upvalues: u25 (ref), u612 (copy), u613 (copy), u616 (ref), u614 (copy), ghostLike (ref)
        if u25[u612] == u613 then
            if p617:IsA("BasePart") then
                if not u614[p617] and ghostLike(p617) then
                    u614[p617] = true;
                    table.insert(u613, p617);

                    return;
                end;
            elseif p617:IsA("DataModelMesh") and (p617.Parent and p617.Parent:IsA("BasePart")) then
                local Parent = p617.Parent;

                if not u614[Parent] and ghostLike(Parent) then
                    u614[Parent] = true;
                    table.insert(u613, Parent);
                end;
            end;

            return;
        end;

        u616:Disconnect();
    end);

    return u613;
end;

local u618 = {};
local u619 = {};
local u620 = {};
local u621 = {};
local u622 = {};
local u623 = nil;

local function fragile(p624) -- Line: 1560
    -- upvalues: u618 (copy)
    local v625 = p624:IsA("PartOperation");

    if v625 then
        if p624.UsePartColor or p624.Material == Enum.Material.Grass then
            v625 = u618[p624] == false;
        else
            v625 = false;
        end;
    end;

    return v625;
end;

local function buildProxy(p626) -- Line: 1564
    -- upvalues: u621 (copy), u622 (copy), u623 (ref), u5 (copy), geo (copy), GeometryService (copy), u11 (copy)
    if u621[p626] then
        return u621[p626];
    end;

    local ShatterProxies = game:GetService("ReplicatedStorage"):FindFirstChild("ShatterProxies");

    if ShatterProxies then
        for _, child in ShatterProxies:GetChildren() do
            local Source = child:FindFirstChild("Source");

            if Source and (Source:IsA("ObjectValue") and Source.Value == p626) then
                local v627 = child:Clone();

                for _, descendant in v627:GetDescendants() do
                    if descendant:IsA("BasePart") then
                        descendant.Transparency = 1;
                        descendant.CanCollide = false;
                        descendant.CanTouch = false;
                        descendant.CanQuery = true;
                        descendant.CastShadow = false;
                        descendant.Anchored = true;
                        u622[descendant] = p626;
                    end;
                end;

                if not u623 then
                    u623 = Instance.new("WorldModel");
                    u623.Name = "ShatterProbe";
                    u623.Parent = game:GetService("ReplicatedStorage");
                end;

                v627.Parent = u623;
                u621[p626] = v627;
                u622[v627] = p626;

                return v627;
            end;
        end;
    end;

    local Instance_fromExisting_ret = Instance.fromExisting(p626);
    Instance_fromExisting_ret.Archivable = true;
    local ExtentsCFrame = p626.ExtentsCFrame;
    local v628 = p626.ExtentsSize + Vector3.new(2, 2, 2);
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.Size = v628;
    Part.CFrame = ExtentsCFrame;
    u5.proxy = (u5.proxy or 0) + 1;
    local v629, v630 = geo("proxy " .. p626.Name, function() -- Line: 1601
        -- upvalues: GeometryService (ref), Instance_fromExisting_ret (copy), Part (copy), u11 (ref)
        return GeometryService:IntersectAsync(Instance_fromExisting_ret, { Part }, u11);
    end);
    Instance_fromExisting_ret:Destroy();
    Part:Destroy();

    if not (v629 and (type(v630) == "table" and v630[1])) then
        return nil;
    end;

    for i = 2, #v630 do
        v630[i]:Destroy();
        local _ = i;
    end;

    local v631 = v630[1];
    v631.Transparency = 1;
    v631.CanCollide = false;
    v631.CanTouch = false;
    v631.CanQuery = true;
    v631.CastShadow = false;
    v631.Anchored = true;

    if not u623 then
        u623 = Instance.new("WorldModel");
        u623.Name = "ShatterProbe";
        u623.Parent = game:GetService("ReplicatedStorage");
    end;

    v631.Parent = u623;
    u621[p626] = v631;
    u622[v631] = p626;

    return v631;
end;

local function measure(p632) -- Line: 1630
    -- upvalues: u5 (copy), geo (copy), GeometryService (copy), u12 (copy), uprightAxis (copy), u620 (copy)
    local ExtentsCFrame = p632.ExtentsCFrame;
    local ExtentsSize = p632.ExtentsSize;
    local Instance_fromExisting_ret = Instance.fromExisting(p632);
    Instance_fromExisting_ret.Archivable = true;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.Size = ExtentsSize + Vector3.new(2, 2, 2);
    Part.CFrame = ExtentsCFrame;
    u5.measure = (u5.measure or 0) + 1;
    local v633, v634 = geo("measure " .. p632.Name, function() -- Line: 1636
        -- upvalues: GeometryService (ref), Instance_fromExisting_ret (copy), Part (copy), u12 (ref)
        return GeometryService:IntersectAsync(Instance_fromExisting_ret, { Part }, u12);
    end);
    Instance_fromExisting_ret:Destroy();
    Part:Destroy();

    if not (v633 and (type(v634) == "table" and v634[1])) then
        return false;
    end;

    for i = 2, #v634 do
        v634[i]:Destroy();
        local _ = i;
    end;

    local v635 = v634[1];
    v635.Transparency = 1;
    v635.CanCollide = false;
    v635.CanTouch = false;
    v635.CanQuery = true;
    v635.Anchored = true;
    local RaycastParams_new_ret = RaycastParams.new();
    local RaycastParams_new_ret2 = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = { p632 };
    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret2.FilterDescendantsInstances = { v635 };
    local v636 = uprightAxis(ExtentsCFrame);
    local v637 = v636 == 1 and 2 or 1;
    local v638 = v636 == 3 and 2 or 3;
    local v639;

    if v637 == 1 then
        v639 = ExtentsSize.X;
    elseif v637 == 2 then
        v639 = ExtentsSize.Y;
    else
        v639 = ExtentsSize.Z;
    end;

    local v640;

    if v638 == 1 then
        v640 = ExtentsSize.X;
    elseif v638 == 2 then
        v640 = ExtentsSize.Y;
    else
        v640 = ExtentsSize.Z;
    end;

    local v641 = math.max(v639, v640) / 50;
    local math_clamp_ret = math.clamp(v641, 0.25, 4);
    local ExtentsCFrame2 = p632.ExtentsCFrame;
    local ExtentsSize2 = p632.ExtentsSize;
    local _, _, _, _, _, _, v642, v643, v644 = ExtentsCFrame2:GetComponents();
    local v645 = ExtentsCFrame2.Y + (math.abs(v642) * ExtentsSize2.X + math.abs(v643) * ExtentsSize2.Y + math.abs(v644) * ExtentsSize2.Z) / 2 + 2;
    local Vector3_new_ret = Vector3.new(0, -(ExtentsSize.Magnitude + 4), 0);
    local u646 = {};
    local v647;

    if v637 == 1 then
        v647 = ExtentsSize.X;
    elseif v637 == 2 then
        v647 = ExtentsSize.Y;
    else
        v647 = ExtentsSize.Z;
    end;

    local v648;

    if v637 == 1 then
        v648 = ExtentsSize.X;
    elseif v637 == 2 then
        v648 = ExtentsSize.Y;
    else
        v648 = ExtentsSize.Z;
    end;

    for i = -v647 / 2, v648 / 2, math_clamp_ret do
        local v649;

        if v638 == 1 then
            v649 = ExtentsSize.X;
        elseif v638 == 2 then
            v649 = ExtentsSize.Y;
        else
            v649 = ExtentsSize.Z;
        end;

        local v650;

        if v638 == 1 then
            v650 = ExtentsSize.X;
        elseif v638 == 2 then
            v650 = ExtentsSize.Y;
        else
            v650 = ExtentsSize.Z;
        end;

        local v651 = i;

        for i2 = -v649 / 2, v650 / 2, math_clamp_ret do
            local v652 = {
                0,
                0,
                0,
                [v637] = v651,
                [v638] = i2
            };
            local v653 = ExtentsCFrame * Vector3.new(v652[1], v652[2], v652[3]);
            local Vector3_new_ret2 = Vector3.new(v653.X, v645, v653.Z);
            table.insert(u646, Vector3_new_ret2);
            local _ = i2;
        end;
    end;

    local u654 = 0;
    local u655 = 1;
    local u656 = {};

    while u655 <= #u646 do
        if not p632.Parent then
            v635:Destroy();

            return false;
        end;

        local CanQuery = p632.CanQuery;
        v635.Parent = workspace;
        p632.CanQuery = true;
        local success = pcall(function() -- Line: 1682
            -- upvalues: u655 (ref), u646 (copy), Vector3_new_ret (copy), RaycastParams_new_ret (copy), RaycastParams_new_ret2 (copy), u654 (ref), u656 (copy)
            for i = u655, math.min(#u646, u655 + 299) do
                local v657 = workspace:Raycast(u646[i], Vector3_new_ret, RaycastParams_new_ret);
                local v658 = workspace:Raycast(u646[i], Vector3_new_ret, RaycastParams_new_ret2);

                if v657 == nil ~= (v658 == nil) or v657 and (v658 and math.abs(v657.Position.Y - v658.Position.Y) > 0.1) then
                    u654 = u654 + 1;
                end;

                local v659;

                if v657 then
                    table.insert(u656, v657.Position.Y);
                    v659 = i;
                else
                    v659 = i;
                end;
            end;
        end);
        p632.CanQuery = CanQuery;
        v635.Parent = nil;

        if not success then
            v635:Destroy();

            return false;
        end;

        u655 = u655 + 300;

        if u655 <= #u646 then
            task.wait();
        end;
    end;

    v635:Destroy();
    local v660 = (-1 / 0);

    for _, v in u656 do
        v660 = math.max(v660, v);
    end;

    local v661 = 0;

    for _, v in u656 do
        if v660 - v <= 0.1 then
            v661 = v661 + 1;
        end;
    end;

    local v662;

    if #u656 > 0 then
        v662 = #u656 * 0.98 <= v661;
    else
        v662 = false;
    end;

    u620[p632] = v662;

    return u654 <= #u646 * 0.005;
end;

local function treeLike(p663) -- Line: 1720
    local Parent = p663.Parent;

    while Parent and Parent ~= workspace do
        if Parent:GetAttribute("IsTree") ~= nil or Parent.Name == "Trees" then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function trusty(p664) -- Line: 1731
    -- upvalues: u618 (copy), u619 (copy), u620 (copy), buildProxy (copy), measure (copy)
    if not p664:IsA("PartOperation") then
        return true;
    end;

    if u618[p664] ~= nil then
        return u618[p664];
    end;

    local Attribute = p664:GetAttribute("ShatterTrusty");

    if type(Attribute) == "boolean" and not u619[p664] then
        u619[p664] = true;
        u618[p664] = Attribute;
        u620[p664] = p664:GetAttribute("ShatterFlatTop") == true;

        if not Attribute then
            local v665 = p664:IsA("PartOperation");

            if v665 then
                if p664.UsePartColor or p664.Material == Enum.Material.Grass then
                    v665 = u618[p664] == false;
                else
                    v665 = false;
                end;
            end;

            if v665 then
                pcall(buildProxy, p664);
            end;
        end;

        u619[p664] = nil;

        return Attribute;
    end;

    if u619[p664] then
        local os_clock_ret = os.clock();

        while u619[p664] and os.clock() - os_clock_ret < 5 do
            task.wait();
        end;

        return u618[p664] == true;
    end;

    u619[p664] = true;
    local success, result = pcall(measure, p664);

    if success then
        success = result == true;
    end;

    u618[p664] = success;

    if not success then
        local v666 = p664:IsA("PartOperation");

        if v666 then
            if p664.UsePartColor or p664.Material == Enum.Material.Grass then
                v666 = u618[p664] == false;
            else
                v666 = false;
            end;
        end;

        if v666 then
            pcall(buildProxy, p664);
        end;
    end;

    u619[p664] = nil;

    return success;
end;

local function floorParts(p667, p668, u669, u670, u671, p672, u673) -- Line: 1767
    -- upvalues: isFloor (copy), boundsIn (copy), u17 (copy), touching (copy)
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    OverlapParams_new_ret.FilterDescendantsInstances = p672;
    local u674 = {};
    local u675 = {};
    local u676 = {};
    local u677;

    if u671.NoVoxel then
        u677 = setmetatable({
            NoVoxel = false
        }, {
            __index = u671
        }) or nil;
    else
        u677 = nil;
    end;

    local u678 = 0;

    local function consider(p679) -- Line: 1774
        -- upvalues: u675 (copy), u678 (ref), u673 (copy), isFloor (ref), u671 (copy), u677 (copy), u669 (copy), u670 (copy), u676 (copy), u674 (copy)
        if u675[p679] then
            return;
        end;

        u675[p679] = true;
        u678 = u678 + 1;

        if u673 and u678 % 32 == 0 then
            u673();
        end;

        if not isFloor(p679, u671) then
            if u677 and isFloor(p679, u677) then
                local ExtentsCFrame = p679.ExtentsCFrame;
                local ExtentsSize = p679.ExtentsSize;
                local _, _, _, _, _, _, v680, v681, v682 = ExtentsCFrame:GetComponents();
                local v683 = ExtentsCFrame.Y + (math.abs(v680) * ExtentsSize.X + math.abs(v681) * ExtentsSize.Y + math.abs(v682) * ExtentsSize.Z) / 2;

                if u669 <= v683 and v683 <= u670 then
                    table.insert(u676, p679);
                end;
            end;

            return;
        end;

        local ExtentsCFrame = p679.ExtentsCFrame;
        local ExtentsSize = p679.ExtentsSize;
        local _, _, _, _, _, _, v684, v685, v686 = ExtentsCFrame:GetComponents();
        local v687 = ExtentsCFrame.Y + (math.abs(v684) * ExtentsSize.X + math.abs(v685) * ExtentsSize.Y + math.abs(v686) * ExtentsSize.Z) / 2;

        if u669 <= v687 and v687 <= u670 then
            table.insert(u674, p679);
        end;
    end;

    for _, v in workspace:GetPartBoundsInBox(p667, p668, OverlapParams_new_ret) do
        consider(v);
    end;

    local v688 = boundsIn(CFrame.identity, p667, p668);

    for i in u17 do
        if i.Parent and touching(v688, (boundsIn(CFrame.identity, i.ExtentsCFrame, i.ExtentsSize))) then
            consider(i);
        end;
    end;

    return u674, u676;
end;

local function prismOf(p689, p690, p691) -- Line: 1809
    -- upvalues: uprightAxis (copy), u15 (copy)
    local ExtentsCFrame = p689.ExtentsCFrame;
    local ExtentsSize = p689.ExtentsSize;
    local v692 = uprightAxis(ExtentsCFrame);
    local math_max_ret = math.max(0, p690 - p691 + 0.05 - 2 * (p690 - ExtentsCFrame.Y));

    return {
        box = {
            cf = ExtentsCFrame - Vector3.new(0, 1, 0) * (math_max_ret / 2),
            size = ExtentsSize + u15[v692] * math_max_ret
        }
    };
end;

local function displacement(p693, p694, u695, u696, p697, p698, p699, p700, p701) -- Line: 1817
    -- upvalues: faceCorners (copy)
    local _, _, _, _, _, _, v702, v703, v704 = u695:GetComponents();
    local v705 = u695.Y + (math.abs(v702) * u696.X + math.abs(v703) * u696.Y + math.abs(v704) * u696.Z) / 2;
    local X = u695.X;
    local v706 = v705 - math.min(v705 - u695.Y, p693.PivotDepth);
    local Vector3_new_ret = Vector3.new(X, v706, u695.Z);
    local v707 = (Vector3_new_ret - p697) * Vector3.new(1, 0, 1);
    local Magnitude = v707.Magnitude;
    local v708 = Magnitude > 0.0001 and (v707 / Magnitude or Vector3.new(1, 0, 0)) or Vector3.new(1, 0, 0);
    local v709 = v708:Cross(Vector3.new(0, 1, 0));

    local function halfAlong(p710) -- Line: 1825
        -- upvalues: u695 (copy), u696 (copy)
        local v711 = u695.XVector:Dot(p710);
        local v712 = math.abs(v711) * u696.X / 2;
        local v713 = u695.YVector:Dot(p710);
        local v714 = v712 + math.abs(v713) * u696.Y / 2;
        local v715 = u695.ZVector:Dot(p710);

        return v714 + math.abs(v715) * u696.Z / 2;
    end;

    local v716 = halfAlong(v708);
    local v717 = halfAlong(v709);
    local v718 = Magnitude / p698;
    local v719 = p699 * p693.Sink;
    local Power = p693.Power;
    local v720, v721, v722;

    if v718 < p693.Crater then
        local v723 = 1 - v718 / p693.Crater;
        v720 = -v719 * (p693.EdgeSink + (1 - p693.EdgeSink) * v723 ^ 1.3) * (0.7 + 0.6 * p694:NextNumber()) * Power;
        v721 = (p693.EdgeTip + (p693.HitTip - p693.EdgeTip) * v723) * (0.5 + p694:NextNumber()) * Power;
        v722 = (p694:NextNumber() - 0.5) * p693.CraterTwist * Power;
    elseif v718 < p693.Rim then
        local v724 = 1 - (v718 - p693.Crater) / (p693.Rim - p693.Crater);
        local v725 = v719 * p693.RimLift * v724 * (0.5 + p694:NextNumber()) * Power;
        v720 = math.min(v725, p693.RimLiftMax);
        v721 = -p693.RimTip * v724 * (0.4 + p694:NextNumber()) * Power;
        v722 = (p694:NextNumber() - 0.5) * p693.RimTwist * v724 * Power;
    else
        local v726 = p693.HairRise / math.max(v716, 0.1);
        local math_min_ret = math.min(1, v726);
        local math_asin_ret = math.asin(math_min_ret);
        local math_deg_ret = math.deg(math_asin_ret);
        local v727 = (p694:NextNumber() - 0.5) * p693.HairTip;
        local math_clamp_ret = math.clamp(v727, -math_deg_ret, math_deg_ret);
        local HairSink = p693.HairSink;
        local math_rad_ret = math.rad(math_clamp_ret);
        local math_sin_ret = math.sin(math_rad_ret);
        local v728 = -(HairSink + v716 * math.abs(math_sin_ret) + v719 * p693.HairLift * 0.5 * p694:NextNumber());
        local v729 = p700 or 1;
        v721 = math_clamp_ret * v729;
        v720 = math.max(v728 * v729, -p693.HairDeep);
        v722 = 0;
    end;

    local v730 = p698 * p693.Crater / math.max(v716, v717, 0.1);
    local v731 = v720 * math.min(1, v730);
    local math_clamp_ret = math.clamp(v731, -p699 * p693.MostSink, p699 * p693.MostLift);
    local math_min_ret = math.min(p699 * p693.MostLift, p693.MostEndRise);
    local v732 = math_min_ret / math.max(v716, 0.1);
    local math_min_ret2 = math.min(1, v732);
    local math_asin_ret = math.asin(math_min_ret2);
    local math_deg_ret = math.deg(math_asin_ret);
    local v733 = math_min_ret / math.max(v717, 0.1);
    local math_min_ret3 = math.min(1, v733);
    local math_asin_ret2 = math.asin(math_min_ret3);
    local math_deg_ret2 = math.deg(math_asin_ret2);
    local math_clamp_ret2 = math.clamp(v721, -math_deg_ret, math_deg_ret);
    local math_clamp_ret3 = math.clamp(v722, -math_deg_ret2, math_deg_ret2);

    if p701 then
        math_clamp_ret2 = 0;
        math_clamp_ret3 = 0;
    end;

    local v734 = CFrame.fromAxisAngle(v709, (math.rad(math_clamp_ret2))) * CFrame.fromAxisAngle(v708, (math.rad(math_clamp_ret3)));
    local v735 = v734:VectorToWorldSpace(Vector3.new(0, 1, 0)):Dot(Vector3.new(0, 1, 0));
    local math_clamp_ret4 = math.clamp(v735, -1, 1);
    local math_acos_ret = math.acos(math_clamp_ret4);
    local math_deg_ret3 = math.deg(math_acos_ret);

    if p693.MostTilt < math_deg_ret3 then
        v734 = CFrame.identity:Lerp(v734, p693.MostTilt / math_deg_ret3);
    end;

    if p693.MaxDrop > 0 or p693.MaxRise > 0 then
        local v736 = CFrame.new(Vector3_new_ret + Vector3.new(0, 1, 0) * math_clamp_ret) * v734 * CFrame.new(-Vector3_new_ret);
        local _, _, _, _, _, _, v737, v738, v739 = u695:GetComponents();
        local v740 = u695.Y + (math.abs(v737) * u696.X + math.abs(v738) * u696.Y + math.abs(v739) * u696.Z) / 2;
        local v741 = (1 / 0);
        local v742 = (-1 / 0);

        for _, v in faceCorners(u695, u696, true) do
            local Y = (v736 * v).Y;
            v741 = math.min(v741, Y);
            v742 = math.max(v742, Y);
        end;

        if p693.MaxRise > 0 and v740 + p693.MaxRise < v742 then
            local v743 = v742 - (v740 + p693.MaxRise);
            math_clamp_ret = math_clamp_ret - v743;
            v741 = v741 - v743;
        end;

        if p693.MaxDrop > 0 and v741 < v740 - p693.MaxDrop then
            math_clamp_ret = math_clamp_ret + (v740 - p693.MaxDrop - v741);
        end;
    end;

    return Vector3_new_ret, math_clamp_ret, v734, v718;
end;

local function moved(p744, p745, p746, p747) -- Line: 1888
    return CFrame.new(p744 + Vector3.new(0, 1, 0) * (p745 * p747)) * CFrame.identity:Lerp(p746, p747) * CFrame.new(-p744);
end;

local function allowed(p748, p749, p750) -- Line: 1892
    -- upvalues: faceCorners (copy)
    local v751 = p749.rest * p749.offset;
    local v752 = p750 * p749.offset;
    local v753 = v752.Y - v751.Y;

    if v753 < -p749.crust * p748.MostSink - 0.01 or p749.crust * p748.MostLift + 0.01 < v753 then
        return false;
    end;

    local Y = (p750 * p749.rest:Inverse()):VectorToWorldSpace(Vector3.new(0, 1, 0)).Y;
    local math_clamp_ret = math.clamp(Y, -1, 1);
    local math_acos_ret = math.acos(math_clamp_ret);

    if math.deg(math_acos_ret) > p748.MostTilt + 0.01 then
        return false;
    end;

    if p748.MaxDrop > 0 or p748.MaxRise > 0 then
        local size = p749.size;
        local _, _, _, _, _, _, v754, v755, v756 = v751:GetComponents();
        local v757 = v751.Y + (math.abs(v754) * size.X + math.abs(v755) * size.Y + math.abs(v756) * size.Z) / 2;
        local v758 = p750 * p749.rest:Inverse();

        for _, v in faceCorners(v751, p749.size, true) do
            local Y2 = (v758 * v).Y;

            if p748.MaxDrop > 0 and Y2 < v757 - p748.MaxDrop - 0.01 or p748.MaxRise > 0 and v757 + p748.MaxRise + 0.01 < Y2 then
                return false;
            end;
        end;
    end;

    local size = p749.size;
    local _, _, _, _, _, _, v759, v760, v761 = v752:GetComponents();
    local v762 = v752.Y + (math.abs(v759) * size.X + math.abs(v760) * size.Y + math.abs(v761) * size.Z) / 2;
    local size2 = p749.size;
    local _, _, _, _, _, _, v763, v764, v765 = v751:GetComponents();

    return v762 - (v751.Y + (math.abs(v763) * size2.X + math.abs(v764) * size2.Y + math.abs(v765) * size2.Z) / 2) <= p749.crust * p748.MostRise + 0.01;
end;

local function settleAll(u766, u767, u768, u769, u770) -- Line: 1916
    -- upvalues: u27 (copy), faceCorners (copy), allowed (copy)
    local function spread(p771) -- Line: 1917
        -- upvalues: u767 (copy), u27 (ref), faceCorners (ref)
        local v772 = (1 / 0);
        local v773 = (-1 / 0);

        for _, v in u767 do
            local v774 = u27[v];

            if not v774.pillar then
                local v775 = p771 * v774.goal * v774.rest:Inverse();

                for _, v2 in faceCorners(v774.rest * v774.offset, v774.size, false) do
                    local v776 = (v775 * v2).Y - v2.Y;
                    v772 = math.min(v772, v776);
                    v773 = math.max(v773, v776);
                end;
            end;
        end;

        return v772 < v773 and v773 - v772 or 0;
    end;

    local MaxWedge = u766.MaxWedge;
    local v777 = spread(CFrame.identity) + 0.01;
    local math_max_ret = math.max(MaxWedge, v777);

    local function pose(p778, p779) -- Line: 1933
        -- upvalues: u768 (copy), u769 (copy), u770 (copy)
        return CFrame.new(u768 + Vector3.new(0, 1, 0) * (u769 * p778)) * CFrame.identity:Lerp(u770, p779) * CFrame.new(-u768);
    end;

    local function fits(p780, p781) -- Line: 1936
        -- upvalues: u768 (copy), u769 (copy), u770 (copy), u767 (copy), u27 (ref), allowed (ref), u766 (copy), spread (copy), math_max_ret (copy)
        local v782 = CFrame.new(u768 + Vector3.new(0, 1, 0) * (u769 * p780)) * CFrame.identity:Lerp(u770, p781) * CFrame.new(-u768);

        for _, v in u767 do
            local v783 = u27[v];

            if not allowed(u766, v783, v782 * v783.goal) then
                return false;
            end;
        end;

        return spread(v782) <= math_max_ret;
    end;

    if fits(1, 1) then
        return 1, 1;
    end;

    if fits(1, 0) then
        local v784 = 0;
        local v785 = 1;

        for i = 1, 7 do
            local v786 = (v784 + v785) / 2;
            local v787;

            if fits(1, v786) then
                v784 = v786;
                v787 = i;
            else
                v785 = v786;
                v787 = i;
            end;
        end;

        return 1, v784;
    end;

    local v788 = 0;
    local v789 = 1;

    for i = 1, 6 do
        local v790 = (v788 + v789) / 2;
        local v791;

        if fits(v790, v790) then
            v788 = v790;
            v791 = i;
        else
            v789 = v790;
            v791 = i;
        end;
    end;

    return v788, v788;
end;

local function spanOf(p792) -- Line: 1973
    -- upvalues: boundsIn (copy)
    local v793 = nil;
    local v794 = nil;

    for _, v in p792 do
        local v795 = boundsIn(CFrame.identity, v[1], v[2]);
        v793 = v793 and v793:Min(v795.min) or v795.min;
        v794 = v794 and v794:Max(v795.max) or v795.max;
    end;

    return CFrame.new((v793 + v794) / 2), v794 - v793;
end;

local function register(p796, p797, p798, p799, p800, p801, p802) -- Line: 1983
    -- upvalues: u27 (copy), u28 (ref)
    u27[p796] = {
        rest = p798,
        goal = p799,
        offset = p796.CFrame:ToObjectSpace(p796.ExtentsCFrame),
        size = p796.ExtentsSize,
        crust = p800,
        cluster = p797,
        group = p801,
        source = p802
    };
    p797.pieces[p796] = true;
    p797.count = p797.count + 1;
    u28 = u28 + 1;
end;

local function unregister(p803) -- Line: 1999
    -- upvalues: u27 (copy), u28 (ref)
    local v804 = u27[p803];

    if v804 then
        u27[p803] = nil;

        if v804.cluster.pieces[p803] then
            v804.cluster.pieces[p803] = nil;
            local cluster = v804.cluster;
            cluster.count = cluster.count - 1;
            u28 = u28 - 1;
        end;
    end;
end;

local u805 = nil;

local function crowd() -- Line: 2013
    -- upvalues: u1 (copy), u28 (ref)
    local Budget = u1.Budget;

    return u28 <= Budget * 0.5 and 1 or math.clamp(1 - (u28 - Budget * 0.5) / (Budget * 0.5) * (1 - u1.MinLifeShare), u1.MinLifeShare, 1);
end;

local function watch(u806) -- Line: 2021
    -- upvalues: u1 (copy), u28 (ref), u805 (ref)
    if u806.watching then
        return;
    end;

    u806.watching = true;
    task.spawn(function() -- Line: 2026
        -- upvalues: u806 (copy), u1 (ref), u28 (ref), u805 (ref)
        while not u806.dead do
            local expires = u806.expires;

            if u806.lastHit and u806.life then
                local lastHit = u806.lastHit;
                local life = u806.life;
                local Budget = u1.Budget;
                local v807 = u28 <= Budget * 0.5 and 1 or math.clamp(1 - (u28 - Budget * 0.5) / (Budget * 0.5) * (1 - u1.MinLifeShare), u1.MinLifeShare, 1);
                expires = math.min(expires, lastHit + life * v807);
            end;

            local v808 = expires - os.clock();

            if u806.parked then
                task.wait(0.25);
            elseif v808 > 0 then
                task.wait((math.min(v808, 0.5)));
            elseif u805(u806) then
                break;
            end;
        end;
    end);
end;

local function trim(p809, p810) -- Line: 2044
    -- upvalues: u28 (ref), u16 (copy)
    local v811 = u28 - p809.Budget;

    if v811 <= 0 then
        return;
    end;

    local v812 = {};

    for _, v in u16 do
        if v ~= p810 and not (v.dead or (v.healing or (v.parked or v.count <= 0))) then
            table.insert(v812, v);
        end;
    end;

    table.sort(v812, function(p813, p814) -- Line: 2055
        return (p813.lastHit or p813.born) < (p814.lastHit or p814.born);
    end);

    for _, v in v812 do
        if v811 <= 0 then
            break;
        end;

        v.expires = 0;
        v.healTime = p809.FastHeal;
        v811 = v811 - v.count;
    end;
end;

local function settleBack(p815, p816, p817) -- Line: 2068
    -- upvalues: u2 (ref), u27 (copy), u1 (copy), TweenService (copy)
    local v818 = {};

    for i in p815.pieces do
        table.insert(v818, i);
    end;

    local TweenInfo_new_ret = TweenInfo.new(p816, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut);
    local v819 = u2;
    local v820 = 0;

    for _, v in v818 do
        if p815.dead or p817 and p815.token ~= p817 then
            return false;
        end;

        local v821 = u27[v];

        if v821 and (v821.cluster == p815 and v.Parent) then
            if v821.tween then
                v821.tween:Cancel();
                v821.tween = nil;
            end;

            if v.CFrame ~= v821.rest then
                local v822;

                if u1.TweenBatch <= v820 then
                    v822 = v;

                    repeat
                        task.wait();
                    until u2 ~= v819;

                    v819 = u2;

                    if p815.dead or p817 and p815.token ~= p817 or u27[v822] ~= v821 then
                        return false;
                    end;

                    v820 = 0;
                else
                    v822 = v;
                end;

                v821.tween = TweenService:Create(v822, TweenInfo_new_ret, {
                    CFrame = v821.rest
                });
                v821.tween:Play();
                v820 = v820 + 1;
            end;
        end;
    end;

    return true;
end;

local function finishHeal(u823) -- Line: 2105
    -- upvalues: u20 (copy), u17 (copy), u22 (copy), u18 (copy), u21 (copy), applyAll (copy), planAll (copy), u27 (copy), u28 (ref), u16 (copy), u1 (copy), u24 (copy), u2 (ref)
    local success, result = pcall(function() -- Line: 2106
        -- upvalues: u823 (copy), u20 (ref), u17 (ref), u22 (ref), u18 (ref), u21 (ref), applyAll (ref), planAll (ref)
        local sunk = u823.sunk;
        u823.sunk = nil;
        local v824 = {};
        local v825 = {};
        local v826 = {};
        local v827 = {};

        for _, v in sunk or {} do
            v824[v.part] = v;

            for _, v2 in v.add do
                if v2.inst and not u20[v2.inst] then
                    v2.inst:Destroy();
                    v2.inst = nil;
                end;
            end;
        end;

        for _, v in u823.holes do
            local v828 = u17[v.part];
            local v829;

            if v828 then
                v829 = table.find(v828, v.entry);
            else
                v829 = v828;
            end;

            if v829 then
                table.remove(v828, v829);
            end;

            if not v825[v.part] then
                v825[v.part] = true;
                local v830 = v824[v.part];

                if v830 and u22[v.part] == v830.rev then
                    table.insert(v826, v.part);
                else
                    table.insert(v827, v.part);
                end;
            end;
        end;

        for _, v in v826 do
            local v831 = u17[v];

            if v831 and (#v831 == 0 and not u18[v]) then
                u17[v] = nil;
                u21[v] = nil;
            end;
        end;

        applyAll(planAll(v827, nil));
    end);

    if not success then
        warn("Shatter heal: " .. tostring(result));
    end;

    local u832 = {};

    for i in u823.pieces do
        local v833 = u27[i];

        if v833 and v833.tween then
            v833.tween:Cancel();
        end;

        u27[i] = nil;
        table.insert(u832, i);
    end;

    u28 = u28 - u823.count;
    u823.count = 0;
    u823.pieces = {};
    u823.dead = true;
    local folder = u823.folder;
    local table_find_ret = table.find(u16, u823);

    if table_find_ret then
        table.remove(u16, table_find_ret);
    end;

    if #u832 <= u1.TeardownBatch or not folder.Parent then
        folder:Destroy();

        return;
    end;

    local table_create_ret = table.create(#u832);
    local Vector3_new_ret = Vector3.new(0, -u1.HoldSink, 0);

    for i, v in u832 do
        table_create_ret[i] = v.CFrame + Vector3_new_ret;
    end;

    workspace:BulkMoveTo(u832, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
    u24[folder] = true;
    task.spawn(function() -- Line: 2174
        -- upvalues: u832 (copy), u1 (ref), u2 (ref), folder (copy), u24 (ref)
        for i = 1, #u832, u1.TeardownBatch do
            local v834 = i;

            repeat
                task.wait();
            until u2 ~= u2;

            for i2 = v834, math.min(v834 + u1.TeardownBatch - 1, #u832) do
                u832[i2]:Destroy();
                local _ = i2;
            end;
        end;

        folder:Destroy();
        u24[folder] = nil;
    end);
end;

u805 = function(p835) -- Line: 2192
    -- upvalues: u1 (copy), settleBack (copy), u29 (ref), u30 (copy), unlock (copy), finishHeal (copy)
    p835.token = p835.token + 1;
    local token = p835.token;
    p835.healing = true;
    local v836 = p835.healTime or u1.HealTime;

    if not p835.sunk then
        settleBack(p835, v836, token);
        task.wait(v836);
    end;

    if u29 then
        table.insert(u30, coroutine.running());
        coroutine.yield();
    end;

    u29 = true;

    if p835.dead or p835.token ~= token then
        unlock();

        return p835.dead == true;
    end;

    finishHeal(p835);
    unlock();

    return true;
end;

local function dropGone() -- Line: 2211
    -- upvalues: u16 (copy), finishHeal (copy), u621 (copy), u622 (copy), u618 (copy), u620 (copy)
    for i = #u16, 1, -1 do
        local v837 = u16[i];
        local v838;

        if v837 and not (v837.dead or v837.folder:IsDescendantOf(workspace)) then
            v837.token = v837.token + 1;
            finishHeal(v837);
            v838 = i;
        else
            v838 = i;
        end;
    end;

    for i, v in u621 do
        if not i:IsDescendantOf(workspace) then
            u621[i] = nil;
            u622[v] = nil;
            local v839 = i;

            for _, descendant in v:GetDescendants() do
                u622[descendant] = nil;
            end;

            v:Destroy();
            u618[v839] = nil;
            u620[v839] = nil;
        end;
    end;
end;

function u1.HealAll() -- Line: 2233
    -- upvalues: u29 (ref), u30 (copy), u16 (copy), finishHeal (copy), u1 (copy), unlock (copy)
    if u29 then
        table.insert(u30, coroutine.running());
        coroutine.yield();
    end;

    u29 = true;
    pcall(function() -- Line: 2235
        -- upvalues: u16 (ref), finishHeal (ref), u1 (ref)
        for i = #u16, 1, -1 do
            local v840 = u16[i];
            local v841;

            if v840 and not v840.dead then
                v840.token = v840.token + 1;
                finishHeal(v840);
                v841 = i;
            else
                v841 = i;
            end;
        end;

        if u1.CloseSpaces then
            u1.CloseSpaces();
        end;
    end);
    unlock();
end;

local function run(u842, p843) -- Line: 2250
    -- upvalues: settings (copy), dropGone (copy), u2 (ref), u3 (copy), u5 (copy), u6 (copy), finishHeal (copy), u16 (copy), settleBack (copy), floorFolder (copy), u26 (copy), u24 (copy), u621 (copy), u618 (copy), u623 (ref), isFloor (copy), uprightAxis (copy), script_Parent (copy), u17 (copy), u19 (copy), u21 (copy), footprintHas (copy), floorParts (copy), treeLike (copy), trusty (copy), boundsIn (copy), u1 (copy), slabHole (copy), u28 (ref), u27 (copy), TweenService (copy), rings (copy), layered (copy), u622 (copy), u20 (copy), edgeSamples (copy), samplesIn (copy), corners (copy), prismOf (copy), boxIn (copy), touching (copy), leftoverOf (copy), subtractAll (copy), mergeBoxes (copy), u620 (copy), open (copy), geo (copy), GeometryService (copy), u11 (copy), u13 (copy), sane (copy), u15 (copy), u31 (copy), holds (copy), intersectBox (copy), subtract (copy), pillarOf (copy), oneCell (copy), fragmentSafely (copy), comp (copy), u805 (ref), isBlock (copy), deepen (copy), within (copy), centreOf (copy), planAll (copy), u18 (copy), ghostsIn (copy), frameOf (copy), flatAxes (copy), clip (copy), planBlock (copy), register (copy), bottomDrop (copy), unregister (copy), spanOf (copy), displacement (copy), settleAll (copy), faceCorners (copy), moved (copy), u22 (copy), fill (copy), applyAll (copy), u30 (copy), u29 (ref), unlock (copy), trim (copy)
    local u844 = settings(u842);
    dropGone();
    local os_clock_ret = os.clock();
    local os_clock_ret2 = os.clock();
    local u845 = 0;
    local v846 = 0;
    local v847 = 0;
    local u848 = u2;
    local u849 = 0;
    local v850 = {};
    local u851;

    if type(u842.Hold) == "string" then
        u851 = u3[u842.Hold] or nil;
    else
        u851 = nil;
    end;

    local function calm() -- Line: 2258
        -- upvalues: u851 (copy), u842 (copy), u844 (copy)
        local v852;

        if u851 == nil or u851.state ~= "preparing" then
            v852 = false;
        else
            v852 = not (u851.go or u851.dropped);

            if v852 then
                if type(u842.At) == "number" then
                    v852 = u842.At - workspace:GetServerTimeNow() > u844.HoldRush;
                else
                    v852 = false;
                end;
            end;
        end;

        return v852;
    end;

    local function breathe() -- Line: 2262
        -- upvalues: os_clock_ret2 (ref), u851 (copy), u842 (copy), u844 (copy), u2 (ref), u848 (ref), u849 (ref), u845 (ref)
        local os_clock_ret3 = os.clock();
        local v853;

        if u851 == nil or u851.state ~= "preparing" then
            v853 = false;
        else
            v853 = not (u851.go or u851.dropped);

            if v853 then
                if type(u842.At) == "number" then
                    v853 = u842.At - workspace:GetServerTimeNow() > u844.HoldRush;
                else
                    v853 = false;
                end;
            end;
        end;

        if (v853 and u844.HoldFrameBudget or u844.FrameBudget) < os_clock_ret3 - os_clock_ret2 then
            if u2 ~= u848 then
                u848 = u2;
                u849 = 0;
            end;

            u849 = u849 + (os_clock_ret3 - os_clock_ret2);
            local v854 = u2;
            local v855, v856;

            repeat
                if true then
                    task.wait();

                    if u2 == u848 then
                        if u2 == v854 and os.clock() - os_clock_ret3 > u844.RenderWait then
                            u849 = 0;
                        end;
                    else
                        u848 = u2;
                        u849 = 0;
                    end;
                end;

                v855 = u849;

                if u851 == nil or u851.state ~= "preparing" then
                    v856 = false;
                else
                    v856 = not (u851.go or u851.dropped);

                    if v856 then
                        if type(u842.At) == "number" then
                            v856 = u842.At - workspace:GetServerTimeNow() > u844.HoldRush;
                        else
                            v856 = false;
                        end;
                    end;
                end;
            until v855 < (v856 and u844.HoldRenderBudget or u844.RenderBudget);

            u845 = u845 + (os.clock() - os_clock_ret3);
            os_clock_ret2 = os.clock();
        end;
    end;

    table.clear(u5);
    table.clear(u6);
    local v857 = os_clock_ret - p843;

    if u842.Hold and type(u842.At) == "number" then
        v857 = workspace:GetServerTimeNow() - u842.At;
    end;

    if u844.MaxWait < v857 then
        warn(string.format("Shatter: skipped a crater, it waited %.1f s in line", os_clock_ret - p843));

        return nil;
    end;

    local Position = u842.Position;
    local Radius = u844.Radius;

    if typeof(Position) ~= "Vector3" then
        return nil;
    end;

    if u851 and u851.dropped then
        return nil;
    end;

    if not u842.WallSpace then
        local v858 = {};

        for _, v in u3 do
            if v ~= u851 and (v.state == "parked" and (v.cluster and ((v.centre - Position) * Vector3.new(1, 0, 1)).Magnitude < (Radius * u844.RunOn + v.half) * 1.5 + 8)) then
                table.insert(v858, v);
            end;
        end;

        for _, v in v858 do
            local cluster = v.cluster;
            v.cluster = nil;
            v.launch = nil;
            v.state = "plain";

            if cluster then
                cluster.parked = nil;
                cluster.token = cluster.token + 1;

                if not cluster.dead then
                    finishHeal(cluster);
                end;
            end;
        end;
    end;

    if u844.ClearRocks then
        local Thrown = workspace:FindFirstChild("Thrown");
        local v859 = Radius * u844.RunOn;

        for _, v in Thrown and Thrown:GetChildren() or {} do
            if v:IsA("BasePart") then
                local v860 = v.Anchored and v:GetAttribute("OGCframe");
                local v861 = not v860;

                if v861 then
                    if v.ClassName == "Part" and v.Shape == Enum.PartType.Block then
                        v861 = v:GetAttribute("CanGoThroughCamera");

                        if v861 then
                            if math.max(v.Size.X, v.Size.Y, v.Size.Z) <= u844.ClearBits then
                                v861 = #v:GetChildren() == 0;
                            else
                                v861 = false;
                            end;
                        end;
                    else
                        v861 = false;
                    end;
                end;

                if (v860 or v861) and (((v.Position - Position) * Vector3.new(1, 0, 1)).Magnitude <= v859 and math.abs(v.Position.Y - Position.Y) <= v859) then
                    if v861 then
                        v.Anchored = true;
                    end;

                    v.CFrame = CFrame.new(100000000, 100000000, 100000000);
                end;
            end;
        end;
    end;

    local Random_new_ret = Random.new(u842.Seed or 1);
    local v862 = u844.Radius * u844.RunOn;
    local v863 = {};

    for _, v in u16 do
        if not (v.dead or (not v.closes or os.clock() + u844.Life <= v.closes)) then
            local v864 = v;

            for _, v2 in v.craters do
                if ((v2.frame.Position - Position) * Vector3.new(1, 0, 1)).Magnitude < v862 + math.max(v2.size.X, v2.size.Z) * 0.75 then
                    table.insert(v863, v864);
                    break;
                end;
            end;
        end;
    end;

    if u851 and #v863 > 0 then
        u851.state = "plain";

        return nil;
    end;

    if #v863 > 0 then
        for _, v in v863 do
            v.token = v.token + 1;
            v.healing = true;
            settleBack(v, u844.ResetTime);
        end;

        task.wait(u844.ResetTime);

        for _, v in v863 do
            if not v.dead then
                finishHeal(v);
            end;
        end;
    end;

    local v865 = u842.WallSpace or (workspace:FindFirstChild("Map") or workspace);
    local v866 = floorFolder(u842.WallSpace);
    local v867 = {};
    local v868 = u842.WallSpace or (workspace:FindFirstChild("Map") or workspace);
    local ShatterGhost = v868:FindFirstChild("ShatterGhost");

    if not ShatterGhost then
        ShatterGhost = Instance.new("Folder");
        ShatterGhost.Name = "ShatterGhost";
        ShatterGhost.Parent = v868;
    end;

    v867[1], v867[2] = v866, ShatterGhost;

    for _, v in u26 do
        table.insert(v867, v.view);

        if v.root ~= u842.WallSpace then
            table.insert(v867, v.root);
        end;
    end;

    for _, v in { "Live", "Thrown" } do
        local v869 = workspace:FindFirstChild(v);

        if v869 then
            table.insert(v867, v869);
        end;
    end;

    local v870 = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("VoxelFloorLocal");

    if v870 then
        table.insert(v867, v870);
    end;

    for _, v in u16 do
        table.insert(v867, v.folder);
    end;

    for i in u24 do
        table.insert(v867, i);
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local table_clone_ret = table.clone(v867);
    local v871 = nil;
    local v872 = nil;

    for i = 1, 8 do
        RaycastParams_new_ret.FilterDescendantsInstances = table_clone_ret;
        local v873 = workspace:Raycast(Position + Vector3.new(0, 6, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret);

        if not v873 then
            break;
        end;

        local v874 = true;
        local v875 = u621[v873.Instance];

        if v875 and v875.Parent then
            local Instance2 = v873.Instance;
            local v876 = Instance2:IsA("PartOperation");

            if v876 then
                if Instance2.UsePartColor or Instance2.Material == Enum.Material.Grass then
                    v876 = u618[Instance2] == false;
                else
                    v876 = false;
                end;
            end;

            if v876 then
                local RaycastParams_new_ret2 = RaycastParams.new();
                RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret2.FilterDescendantsInstances = { v875 };
                local v877 = u623:Raycast(Position + Vector3.new(0, 6, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret2);

                if v877 == nil then
                    v874 = false;
                else
                    v874 = v877.Position.Y >= v873.Position.Y - 0.05;
                end;
            end;
        end;

        if v874 and v873.Normal.Y >= 0.7 then
            local Instance2 = v873.Instance;
            local v878;

            if isFloor(Instance2, u844) then
                local ExtentsSize = Instance2.ExtentsSize;
                local v879 = uprightAxis(Instance2.ExtentsCFrame);
                local v880, v881;

                if v879 == 1 then
                    v880 = ExtentsSize.Y;
                    v881 = ExtentsSize.Z;
                elseif v879 == 2 then
                    v880 = ExtentsSize.X;
                    v881 = ExtentsSize.Z;
                else
                    v880 = ExtentsSize.X;
                    v881 = ExtentsSize.Y;
                end;

                if v880 * v881 >= u844.GroundArea then
                    v878 = math.min(v880, v881) >= u844.GroundWidth;
                else
                    v878 = false;
                end;
            else
                v878 = false;
            end;

            if v878 then
                v871 = v873.Instance;
                v872 = v873.Position.Y;
                break;
            end;
        end;

        if u844.NoVoxel and (v874 and (v873.Normal.Y >= 0.7 and (v873.Position.Y <= Position.Y + 1 and (not script_Parent.chunks[v873.Instance] and script_Parent.IsDestructible(v873.Instance))))) then
            return nil;
        end;

        table.insert(table_clone_ret, v873.Instance);
        local _ = i;
    end;

    for i in u17 do
        if u19[i] and (i.Parent and not u21[i]) then
            local ExtentsCFrame = i.ExtentsCFrame;
            local ExtentsSize = i.ExtentsSize;
            local _, _, _, _, _, _, v882, v883, v884 = ExtentsCFrame:GetComponents();
            local v885 = ExtentsCFrame.Y + (math.abs(v882) * ExtentsSize.X + math.abs(v883) * ExtentsSize.Y + math.abs(v884) * ExtentsSize.Z) / 2;

            if v885 <= Position.Y + 6 and (not v872 or v872 + 0.05 < v885) and footprintHas(i, Position, 0) then
                v871 = i;
                v872 = v885;
            end;
        end;
    end;

    if not v871 then
        return nil;
    end;

    local v886, v887 = uprightAxis(v871.CFrame);
    local v888 = ({ v871.CFrame.XVector, v871.CFrame.YVector, v871.CFrame.ZVector })[v886 == 1 and 2 or 1] * Vector3.new(1, 0, 1);
    local v889 = (v887 < 0.999 or v888.Magnitude < 0.1) and Vector3.new(1, 0, 0) or v888;
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(Position.X, v872, Position.Z), v889.Unit, Vector3.new(0, 1, 0));
    local u890 = Radius * u844.RunOn;
    local Depth = u844.Depth;
    local u891 = v872 - Depth;
    local u892, v893 = floorParts(CFrame_fromMatrix_ret * CFrame.new(0, (u844.FloorSlack - Depth) / 2, 0), Vector3.new(u890 * 2, Depth + u844.FloorSlack, u890 * 2), v872 - u844.FloorReach, v872 + u844.FloorSlack, u844, v867, breathe);
    local u894 = {};

    for i = #u892, 1, -1 do
        if i % 16 == 0 then
            breathe();
        end;

        local v895 = u892[i];
        local v896;

        if u17[v895] then
            v896 = i;
        elseif treeLike(v895) then
            table.remove(u892, i);
            table.insert(u894, v895);
            v896 = i;
        elseif trusty(v895) then
            v896 = i;
        else
            local v897 = v895:IsA("PartOperation");

            if v897 then
                if v895.UsePartColor or v895.Material == Enum.Material.Grass then
                    v897 = u618[v895] == false;
                else
                    v897 = false;
                end;
            end;

            if v897 then
                v896 = i;
            else
                table.remove(u892, i);
                table.insert(u894, v895);
                v896 = i;
            end;
        end;
    end;

    for _, v in v893 do
        table.insert(u894, v);
    end;

    if #u892 == 0 then
        return nil;
    end;

    local v898 = v872;
    local u899 = {};
    local u900 = {};
    local u901 = {};

    for _, v in u892 do
        breathe();
        local ExtentsCFrame = v.ExtentsCFrame;
        local ExtentsSize = v.ExtentsSize;
        local _, _, _, _, _, _, v902, v903, v904 = ExtentsCFrame:GetComponents();
        u899[v] = ExtentsCFrame.Y + (math.abs(v902) * ExtentsSize.X + math.abs(v903) * ExtentsSize.Y + math.abs(v904) * ExtentsSize.Z) / 2;
        local ExtentsSize2 = v.ExtentsSize;
        local v905 = uprightAxis(v.ExtentsCFrame);
        local v906, v907;

        if v905 == 1 then
            v906 = ExtentsSize2.Y;
            v907 = ExtentsSize2.Z;
        elseif v905 == 2 then
            v906 = ExtentsSize2.X;
            v907 = ExtentsSize2.Z;
        else
            v906 = ExtentsSize2.X;
            v907 = ExtentsSize2.Y;
        end;

        u900[v] = v906 * v907;
        u901[v] = boundsIn(CFrame.identity, v.ExtentsCFrame, v.ExtentsSize);
        v872 = math.max(v872, u899[v]);
    end;

    for _, v in u894 do
        local ExtentsCFrame = v.ExtentsCFrame;
        local ExtentsSize = v.ExtentsSize;
        local _, _, _, _, _, _, v908, v909, v910 = ExtentsCFrame:GetComponents();
        u899[v] = ExtentsCFrame.Y + (math.abs(v908) * ExtentsSize.X + math.abs(v909) * ExtentsSize.Y + math.abs(v910) * ExtentsSize.Z) / 2;
        local ExtentsSize2 = v.ExtentsSize;
        local v911 = uprightAxis(v.ExtentsCFrame);
        local v912, v913;

        if v911 == 1 then
            v912 = ExtentsSize2.Y;
            v913 = ExtentsSize2.Z;
        elseif v911 == 2 then
            v912 = ExtentsSize2.X;
            v913 = ExtentsSize2.Z;
        else
            v912 = ExtentsSize2.X;
            v913 = ExtentsSize2.Y;
        end;

        u900[v] = v912 * v913;
        u901[v] = boundsIn(CFrame.identity, v.ExtentsCFrame, v.ExtentsSize);
    end;

    local function tiedWith(p914, p915) -- Line: 2481
        -- upvalues: u900 (copy), u899 (copy), u844 (copy)
        local v916;

        if p915 == p914 or u900[p915] >= u900[p914] then
            v916 = false;
        else
            v916 = math.abs(u899[p915] - u899[p914]) <= u844.TopTie;
        end;

        return v916;
    end;

    local u917 = {};

    for _, v in u892 do
        if u900[v] > 150 then
            breathe();
            local v918 = u901[v];
            local v919 = v;

            for _, v2 in u892 do
                local v920;

                if v2 == v919 or u900[v2] >= u900[v919] then
                    v920 = false;
                else
                    v920 = math.abs(u899[v2] - u899[v919]) <= u844.TopTie;
                end;

                if v920 then
                    local v921 = u901[v2];

                    if v921.max.X > v918.min.X and (v921.min.X < v918.max.X and (v921.max.Z > v918.min.Z and v921.min.Z < v918.max.Z)) then
                        u917[v919] = u917[v919] or {};
                        table.insert(u917[v919], v2);
                    end;
                end;
            end;
        end;
    end;

    local u922 = v872 + 0.02;
    local u923 = CFrame_fromMatrix_ret * CFrame.new(0, (u922 + u891) / 2 - v898, 0);
    local Vector3_new_ret = Vector3.new(u890 * 2, u922 - u891, u890 * 2);
    local v924 = {
        frame = u923,
        size = Vector3_new_ret,
        surface = v898
    };
    local math_min_ret = math.min(u890, Radius * u844.Rim + u844.CoreMargin);
    local u925 = Radius * u844.HairReach;
    local math_max_ret = math.max(1, Radius / u1.Radius);
    local v926 = u1.Pieces / math.max(u844.Pieces, 1);
    local math_sqrt_ret = math.sqrt(v926);
    local math_max_ret2 = math.max(1, math_sqrt_ret);
    local v927 = u844.Indent and u844.Plate;

    if not v927 then
        local Density = u844.Density;
        local v928 = u1.Pieces / math.max(u844.Pieces, 1);
        v927 = Density * math.sqrt(v928);
    end;

    local u929 = v927 * math_max_ret;
    local u930 = (u844.Indent and math.max(u844.Segment, u844.Plate) or u844.Segment) * math_max_ret;
    local u931 = u844.FenceStep * math_max_ret * math_max_ret2;
    local Vector3_new_ret2 = Vector3.new(math_min_ret * 2, Vector3_new_ret.Y, math_min_ret * 2);
    local math_max_ret3 = math.max(Radius * u844.FirstWave, u844.FirstWaveMin);
    local math_min_ret2 = math.min(u890, math_max_ret3);
    local v932 = u844.Progressive and not (u842.WallSpace or u842.Hold);

    if v932 then
        if u844.ProgressiveFrom <= Radius then
            v932 = math_min_ret2 < u890 - 1;
        else
            v932 = false;
        end;
    end;

    local Vector3_new_ret3 = Vector3.new(math_min_ret2 * 2, Vector3_new_ret.Y, math_min_ret2 * 2);
    local u933 = {};
    local u934 = {};
    local v935 = {};
    local v936 = {};

    for _, v in u892 do
        breathe();
        local v937 = v:IsA("Part") and v.Shape == Enum.PartType.Block;
        local v938, v939;

        if v937 then
            v938 = v.CFrame;
            v939 = v.Size;
        else
            v938 = v.ExtentsCFrame;
            v939 = v.ExtentsSize;
        end;

        local v940 = slabHole(v938, v939, u923, Vector3_new_ret);

        if v940 then
            u934[v] = v940;
            v935[v] = slabHole(v938, v939, u923, Vector3_new_ret2);
            u933[v] = v938;

            if v932 then
                local v941 = slabHole(v938, v939, u923, Vector3_new_ret3);

                if v941 then
                    local v942 = uprightAxis(v938);
                    local v943 = { v941.min.X, v941.min.Y, v941.min.Z };
                    local v944 = { v941.max.X, v941.max.Y, v941.max.Z };
                    local min = v940.min;
                    local v945;

                    if v942 == 1 then
                        v945 = min.X;
                    elseif v942 == 2 then
                        v945 = min.Y;
                    else
                        v945 = min.Z;
                    end;

                    local max = v940.max;
                    local v946;

                    if v942 == 1 then
                        v946 = max.X;
                    elseif v942 == 2 then
                        v946 = max.Y;
                    else
                        v946 = max.Z;
                    end;

                    v943[v942] = v945;
                    v944[v942] = v946;
                    v941 = {
                        min = Vector3.new(v943[1], v943[2], v943[3]),
                        max = Vector3.new(v944[1], v944[2], v944[3])
                    };
                end;

                v936[v] = v941;
            end;
        end;
    end;

    local v947 = {};

    local function overlapping(p948) -- Line: 2539
        -- upvalues: u891 (copy), u922 (copy), u923 (copy), CFrame_fromMatrix_ret (copy), u890 (copy)
        if p948.frame.Y + p948.size.Y / 2 < u891 or u922 < p948.frame.Y - p948.size.Y / 2 then
            return false;
        end;

        local v949 = (p948.frame.Position - u923.Position) * Vector3.new(1, 0, 1);

        for _, v in {
            CFrame_fromMatrix_ret.XVector,
            CFrame_fromMatrix_ret.ZVector,
            p948.frame.XVector,
            p948.frame.ZVector
        } do
            local v950 = CFrame_fromMatrix_ret.XVector:Dot(v);
            local math_abs_ret = math.abs(v950);
            local v951 = CFrame_fromMatrix_ret.ZVector:Dot(v);
            local v952 = u890 * (math_abs_ret + math.abs(v951));
            local v953 = p948.size.X / 2;
            local v954 = p948.frame.XVector:Dot(v);
            local v955 = v953 * math.abs(v954);
            local v956 = p948.size.Z / 2;
            local v957 = p948.frame.ZVector:Dot(v);
            local v958 = v955 + v956 * math.abs(v957);
            local v959 = v949:Dot(v);

            if math.abs(v959) >= v952 + v958 then
                return false;
            end;
        end;

        return true;
    end;

    for _, v in u16 do
        if not v.dead then
            local v960 = v;

            for _, v2 in v.holes do
                v947[v2.entry] = v960;
            end;
        end;
    end;

    local u961 = {};

    local function join(p962) -- Line: 2562
        -- upvalues: u961 (copy)
        if p962 and not (p962.dead or table.find(u961, p962)) then
            table.insert(u961, p962);
        end;
    end;

    for _, v in u16 do
        if not v.dead then
            local v963 = v;

            for _, v2 in v.craters do
                if overlapping(v2) then
                    if v963 and not (v963.dead or table.find(u961, v963)) then
                        table.insert(u961, v963);
                    end;

                    break;
                end;
            end;
        end;
    end;

    for i, v in u934 do
        local v964 = uprightAxis(u933[i]);
        local v965 = v964 == 1 and 2 or 1;
        local v966 = v964 == 3 and 2 or 3;
        local v967 = v;

        for _, v2 in u17[i] or {} do
            local box = v2.box;
            local max = box.max;
            local v968;

            if v965 == 1 then
                v968 = max.X;
            elseif v965 == 2 then
                v968 = max.Y;
            else
                v968 = max.Z;
            end;

            local min = v967.min;
            local v969;

            if v965 == 1 then
                v969 = min.X;
            elseif v965 == 2 then
                v969 = min.Y;
            else
                v969 = min.Z;
            end;

            if v969 < v968 then
                local min2 = box.min;
                local v970;

                if v965 == 1 then
                    v970 = min2.X;
                elseif v965 == 2 then
                    v970 = min2.Y;
                else
                    v970 = min2.Z;
                end;

                local max2 = v967.max;
                local v971;

                if v965 == 1 then
                    v971 = max2.X;
                elseif v965 == 2 then
                    v971 = max2.Y;
                else
                    v971 = max2.Z;
                end;

                if v970 < v971 then
                    local max3 = box.max;
                    local v972;

                    if v966 == 1 then
                        v972 = max3.X;
                    elseif v966 == 2 then
                        v972 = max3.Y;
                    else
                        v972 = max3.Z;
                    end;

                    local min3 = v967.min;
                    local v973;

                    if v966 == 1 then
                        v973 = min3.X;
                    elseif v966 == 2 then
                        v973 = min3.Y;
                    else
                        v973 = min3.Z;
                    end;

                    if v973 < v972 then
                        local min4 = box.min;
                        local v974;

                        if v966 == 1 then
                            v974 = min4.X;
                        elseif v966 == 2 then
                            v974 = min4.Y;
                        else
                            v974 = min4.Z;
                        end;

                        local max4 = v967.max;
                        local v975;

                        if v966 == 1 then
                            v975 = max4.X;
                        elseif v966 == 2 then
                            v975 = max4.Y;
                        else
                            v975 = max4.Z;
                        end;

                        if v974 < v975 then
                            local v976 = v947[v2.entry];

                            if v976 and not (v976.dead or table.find(u961, v976)) then
                                table.insert(u961, v976);
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    local v977 = {};
    local v978 = {};

    for i = #u961, 1, -1 do
        local v979 = u961[i];
        local v980;

        if v979.closes and os.clock() + u844.Life > v979.closes then
            table.insert(v977, v979);
            table.remove(u961, i);
            v980 = i;
        elseif u28 > u844.Budget * 0.7 and v979.count > u844.Budget * 0.35 then
            table.insert(v978, v979);
            table.remove(u961, i);
            v980 = i;
        else
            v980 = i;
        end;
    end;

    if u851 and (#u961 > 0 or (#v977 > 0 or #v978 > 0)) then
        u851.state = "plain";

        return nil;
    end;

    for _, v in v978 do
        v.token = v.token + 1;

        if not v.dead then
            finishHeal(v);
        end;
    end;

    if #v977 > 0 then
        for _, v in v977 do
            v.token = v.token + 1;
            v.healing = true;
            settleBack(v, u844.ResetTime);
        end;

        task.wait(u844.ResetTime);

        for _, v in v977 do
            if not v.dead then
                finishHeal(v);
            end;
        end;
    end;

    local u981 = u961[1];

    if u981 then
        for i = 2, #u961 do
            local v982 = u961[i];
            v982.dead = true;
            local _ = i;

            for _, v in v982.holes do
                table.insert(u981.holes, v);
            end;

            for _, v in v982.craters do
                table.insert(u981.craters, v);
            end;

            for i2 in v982.pieces do
                u981.pieces[i2] = true;
                u27[i2].cluster = u981;
                i2.Parent = u981.folder;
            end;

            u981.count = u981.count + v982.count;
            u981.expires = math.max(u981.expires, v982.expires);
            u981.closes = math.min(u981.closes or (1 / 0), v982.closes or (1 / 0));
            u981.healing = u981.healing or v982.healing;
            u981.born = math.min(u981.born, v982.born);
            v982.pieces = {};
            v982.count = 0;
            v982.folder:Destroy();
            local table_find_ret = table.find(u16, v982);

            if table_find_ret then
                table.remove(u16, table_find_ret);
            end;
        end;

        u981.token = u981.token + 1;
        u981.lastHit = os.clock();
        local expires = u981.expires;
        local v983 = os.clock() + u844.Life;
        local math_max_ret4 = math.max(expires, v983);
        u981.expires = math.min(math_max_ret4, u981.closes or (1 / 0));

        if u981.healing then
            u981.healing = false;

            for i in u981.pieces do
                local v984 = u27[i];

                if v984 then
                    if v984.tween then
                        v984.tween:Cancel();
                    end;

                    v984.tween = TweenService:Create(i, TweenInfo.new(0.15), {
                        CFrame = v984.goal
                    });
                    v984.tween:Play();
                end;
            end;
        end;
    end;

    local v985 = u981 and (u981.count or 0) or 0;
    local os_clock_ret3 = os.clock();
    local u986 = u890 * u844.Inset;
    local v987 = {};

    if u844.Indent then
        local math_floor_ret = math.floor(u986 * 2 / (u844.Plate * math_max_ret));
        local math_max_ret4 = math.max(1, math_floor_ret);
        local math_sqrt_ret2 = math.sqrt(u844.MaxPoints);
        local math_floor_ret2 = math.floor(math_sqrt_ret2);
        local math_max_ret5 = math.max(1, math_floor_ret2);
        local math_min_ret3 = math.min(math_max_ret4, math_max_ret5);
        local v988 = u986 * 2 / math_min_ret3;

        for i = 0, math_min_ret3 - 1 do
            local v989 = i;

            for i2 = 0, math_min_ret3 - 1 do
                local v990 = -u986 + (v989 + 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.8) * v988;
                local v991 = -u986 + (i2 + 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.8) * v988;
                local Vector3_new_ret4 = Vector3.new(v990, -Depth / 2, v991);
                table.insert(v987, Vector3_new_ret4);
                local _ = i2;
            end;
        end;
    else
        v987 = layered(u844, rings(u844, u844.Pieces, Radius, Random_new_ret, function(p992, p993) -- Line: 2683
            -- upvalues: u986 (copy)
            local v994;

            if math.abs(p992) < u986 then
                v994 = math.abs(p993) < u986;
            else
                v994 = false;
            end;

            return v994;
        end), Depth, u986, Random_new_ret);
    end;

    while #v987 > u844.MaxPoints do
        table.remove(v987);
    end;

    local u995 = {};
    local v996 = { v866 };

    for _, v in u892 do
        if not u19[v] then
            local v997 = v:IsA("PartOperation");

            if v997 then
                if v.UsePartColor or v.Material == Enum.Material.Grass then
                    v997 = u618[v] == false;
                else
                    v997 = false;
                end;
            end;

            if v997 then
                v997 = u621[v];
            end;

            if v997 and v997.Parent then
                table.insert(u995, v997);
            else
                table.insert(v996, v);
            end;
        end;
    end;

    if u981 then
        table.insert(v996, u981.folder);
    end;

    local RaycastParams_new_ret2 = RaycastParams.new();
    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret2.FilterDescendantsInstances = v996;
    local RaycastParams_new_ret3 = RaycastParams.new();
    RaycastParams_new_ret3.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret3.FilterDescendantsInstances = u995;
    local u998 = u922 + 6;
    local Vector3_new_ret4 = Vector3.new(0, -(u998 - (u891 - Depth - 6)), 0);
    local u999 = 0;

    local function probe(p1000, p1001) -- Line: 2715
        -- upvalues: u999 (ref), breathe (copy), u998 (copy), Vector3_new_ret4 (copy), RaycastParams_new_ret2 (copy), u995 (copy), u623 (ref), RaycastParams_new_ret3 (copy), u622 (ref), u27 (ref), u981 (ref), u20 (ref)
        u999 = u999 + 1;
        breathe();
        local Vector3_new_ret5 = Vector3.new(p1000, u998, p1001);
        local v1002 = workspace:Raycast(Vector3_new_ret5, Vector3_new_ret4, RaycastParams_new_ret2);

        if #u995 > 0 then
            local v1003 = u623:Raycast(Vector3_new_ret5, Vector3_new_ret4, RaycastParams_new_ret3);

            if v1003 and (not v1002 or v1003.Position.Y > v1002.Position.Y) then
                return "part", u622[v1003.Instance], v1003.Position.Y;
            end;
        end;

        if not v1002 then
            return nil;
        end;

        local Instance2 = v1002.Instance;
        local v1004 = u27[Instance2];

        if not v1004 then
            return "part", u20[Instance2] or Instance2, v1002.Position.Y;
        end;

        if v1004.cluster == u981 then
            return "piece", Instance2, v1002.Position.Y;
        end;

        return nil;
    end;

    local u1005 = {};

    local function plainOwner(p1006, p1007) -- Line: 2740
        -- upvalues: u1005 (copy), probe (copy), u899 (copy), u917 (copy), footprintHas (ref), u844 (copy)
        local v1008 = math.floor(p1006 * 10 + 0.5) * 1000003 + math.floor(p1007 * 10 + 0.5);
        local v1009 = u1005[v1008];

        if v1009 then
            return v1009[1] or nil, v1009[2];
        end;

        local v1010, v1011, v1012 = probe(p1006, p1007);

        if v1010 == "part" then
            local v1013 = u899[v1011];

            if v1013 and v1012 >= v1013 - 0.3 then
                if u917[v1011] then
                    local Vector3_new_ret5 = Vector3.new(p1006, v1013, p1007);

                    for _, v in u917[v1011] do
                        if footprintHas(v, Vector3_new_ret5, u844.SeamSnap) then
                            v1011 = v;
                            break;
                        end;
                    end;
                end;
            else
                v1010 = nil;
                v1011 = nil;
            end;
        end;

        u1005[v1008] = { v1010 or false, v1011 };

        return v1010, v1011;
    end;

    local v1014 = {};

    for _, v in v987 do
        local v1015 = CFrame_fromMatrix_ret:PointToWorldSpace(v);
        local v1016 = Random_new_ret:NextNumber() - 0.5;
        local v1017 = Random_new_ret:NextNumber() - 0.5;
        local v1018 = Random_new_ret:NextNumber() - 0.5;
        local v1019 = v1015 + Vector3.new(v1016, v1017, v1018) * 0.04;
        table.insert(v1014, v1019);
    end;

    local u1020 = {};
    local v1021 = {};

    for _, v in v1014 do
        local v1022, v1023 = plainOwner(v.X, v.Z);

        if v1022 == "piece" then
            v1021[v1023] = v1021[v1023] or {};
            table.insert(v1021[v1023], v);
        elseif v1022 == "part" and u934[v1023] then
            u1020[v1023] = u1020[v1023] or {};
            table.insert(u1020[v1023], v);
        end;
    end;

    local v1024 = {};

    for i in u1020 do
        v1024[i] = true;
    end;

    for _, v in u892 do
        local v1025 = u934[v];

        if v1025 and not v1024[v] then
            local v1026 = u933[v];
            local v1027 = v:IsA("Part") and v.Shape == Enum.PartType.Block;
            local v1028;

            if v1027 then
                local _ = v.CFrame;
                v1028 = v.Size;
            else
                local _ = v.ExtentsCFrame;
                v1028 = v.ExtentsSize;
            end;

            local v1029 = edgeSamples(v1026, v1025, v1028, u844.SampleSpacing, u844.EdgeInset);
            local v1030 = v;

            for _, v2 in samplesIn(v1026, v1025, u844.SampleSpacing, u844.MaxSamples) do
                table.insert(v1029, v2);
            end;

            for _, v2 in v1029 do
                local v1031, v1032 = plainOwner(v2.X, v2.Z);

                if v1031 == "part" and v1032 == v1030 then
                    v1024[v1030] = true;
                    break;
                end;
            end;
        end;
    end;

    local u1033 = nil;
    local u1034 = boundsIn(CFrame.identity, u923, Vector3_new_ret);
    local math_max_ret4 = math.max(8, u890 / 6);

    local function eachCell(p1035, p1036) -- Line: 2806
        -- upvalues: u1034 (copy), math_max_ret4 (copy)
        local v1037 = math.max(p1035.min.X, u1034.min.X) / math_max_ret4;
        local math_floor_ret = math.floor(v1037);
        local v1038 = math.min(p1035.max.X, u1034.max.X) / math_max_ret4;
        local math_floor_ret2 = math.floor(v1038);
        local v1039 = math.max(p1035.min.Z, u1034.min.Z) / math_max_ret4;
        local math_floor_ret3 = math.floor(v1039);
        local v1040 = math.min(p1035.max.Z, u1034.max.Z) / math_max_ret4;
        local math_floor_ret4 = math.floor(v1040);

        for i = math_floor_ret, math_floor_ret2 do
            local v1041 = i;

            for i2 = math_floor_ret3, math_floor_ret4 do
                p1036(v1041 * 100003 + i2);
                local _ = i2;
            end;
        end;
    end;

    local function nearbyFloor(p1042) -- Line: 2817
        -- upvalues: u1033 (ref), u892 (copy), eachCell (copy), u901 (copy)
        if not u1033 then
            u1033 = {};

            for _, v in u892 do
                eachCell(u901[v], function(p1043) -- Line: 2821
                    -- upvalues: u1033 (ref), v (copy)
                    local v1044 = u1033[p1043];

                    if not v1044 then
                        v1044 = {};
                        u1033[p1043] = v1044;
                    end;

                    table.insert(v1044, v);
                end);
            end;
        end;

        local u1045 = {};
        local u1046 = {};
        eachCell(p1042, function(p1047) -- Line: 2832
            -- upvalues: u1033 (ref), u1045 (copy), u1046 (copy)
            for _, v in u1033[p1047] or {} do
                if not u1045[v] then
                    u1045[v] = true;
                    table.insert(u1046, v);
                end;
            end;
        end);

        return u1046;
    end;

    local function higherThan(p1048) -- Line: 2843
        -- upvalues: u933 (copy), u934 (copy), boundsIn (ref), nearbyFloor (copy), u899 (copy), u844 (copy), u900 (copy), u901 (copy), corners (ref), footprintHas (ref)
        local v1049 = u934[p1048];
        local v1050 = boundsIn(CFrame.identity, u933[p1048] * CFrame.new((v1049.min + v1049.max) / 2), v1049.max - v1049.min);
        local v1051 = {};

        for _, v in nearbyFloor(v1050) do
            if v ~= p1048 then
                local v1052;

                if u899[v] > u899[p1048] + u844.TopTie then
                    v1052 = u901[v];

                    if v1052.max.X > v1050.min.X and (v1052.min.X < v1050.max.X and (v1052.max.Z > v1050.min.Z and v1052.min.Z < v1050.max.Z)) then
                        table.insert(v1051, v);
                    end;
                else
                    local v1053;

                    if v == p1048 or u900[v] >= u900[p1048] then
                        v1053 = false;
                    else
                        v1053 = math.abs(u899[v] - u899[p1048]) <= u844.TopTie;
                    end;

                    if v1053 then
                        v1052 = u901[v];

                        if v1052.max.X > v1050.min.X and (v1052.min.X < v1050.max.X and (v1052.max.Z > v1050.min.Z and v1052.min.Z < v1050.max.Z)) then
                            table.insert(v1051, v);
                        end;
                    end;
                end;
            end;
        end;

        local table_clone_ret2 = table.clone(v1051);
        table.sort(table_clone_ret2, function(p1054, p1055) -- Line: 2856
            -- upvalues: u900 (ref)
            return u900[p1054] > u900[p1055];
        end);
        local v1056 = {};

        for _, v in v1051 do
            local v1057 = u901[v];
            local v1058 = u900[v];
            local v1059 = v;
            local v1060 = false;

            for _, v2 in table_clone_ret2 do
                if u900[v2] <= v1058 then
                    break;
                end;

                local v1061 = u901[v2];

                if v1061.min.X <= v1057.min.X + 0.05 and (v1061.max.X >= v1057.max.X - 0.05 and (v1061.min.Z <= v1057.min.Z + 0.05 and v1061.max.Z >= v1057.max.Z - 0.05)) then
                    local v1062 = v2:IsA("Part") and v2.Shape == Enum.PartType.Block;

                    if v1062 then
                        local v1063 = v2;
                        local v1064 = true;

                        for _, v3 in corners(v1059) do
                            if not footprintHas(v1063, v3, 0.01) then
                                v1064 = false;
                                break;
                            end;
                        end;

                        if v1064 then
                            v1060 = true;
                        end;
                    end;
                end;
            end;

            if not v1060 then
                table.insert(v1056, v1059);
            end;
        end;

        return v1056;
    end;

    local u1065 = {};

    local function rawAt(p1066, p1067) -- Line: 2890
        -- upvalues: u1065 (copy), probe (copy)
        local v1068 = math.floor(p1066 * 10 + 0.5) * 1000003 + math.floor(p1067 * 10 + 0.5);
        local v1069 = u1065[v1068];

        if v1069 then
            return v1069[1] or nil, v1069[2], v1069[3];
        end;

        local v1070, v1071, v1072 = probe(p1066, p1067);
        u1065[v1068] = { v1070 or false, v1071, v1072 };

        return v1070, v1071, v1072;
    end;

    local function sourceOf(p1073, p1074) -- Line: 2900
        -- upvalues: u27 (ref)
        if p1073 ~= "piece" then
            return p1074;
        end;

        local v1075 = u27[p1074];

        if v1075 then
            v1075 = v1075.source;
        end;

        return v1075;
    end;

    local function coveredAt(p1076, p1077, p1078, p1079) -- Line: 2907
        -- upvalues: rawAt (copy), u27 (ref), u899 (copy)
        local v1080, v1081, v1082 = rawAt(p1077, p1078);

        if not v1080 then
            return false;
        end;

        if v1080 == "piece" then
            v1081 = u27[v1081];

            if v1081 then
                v1081 = v1081.source;
            end;
        end;

        if v1081 == p1076 then
            return false;
        end;

        if v1080 ~= "piece" then
            return p1079 + 0.05 < v1082;
        end;

        if not (v1081 and v1081.Parent) then
            return p1079 + 0.05 < v1082;
        end;

        local v1083 = u899[v1081];

        if not v1083 then
            local ExtentsCFrame = v1081.ExtentsCFrame;
            local ExtentsSize = v1081.ExtentsSize;
            local _, _, _, _, _, _, v1084, v1085, v1086 = ExtentsCFrame:GetComponents();
            v1083 = ExtentsCFrame.Y + (math.abs(v1084) * ExtentsSize.X + math.abs(v1085) * ExtentsSize.Y + math.abs(v1086) * ExtentsSize.Z) / 2;
        end;

        return p1079 + 0.05 < v1083;
    end;

    local function planCrust(p1087) -- Line: 2925
        -- upvalues: u933 (copy), u934 (copy), uprightAxis (ref), u17 (ref), higherThan (copy), prismOf (ref), u899 (copy), u891 (copy), boxIn (ref), touching (ref), boundsIn (ref), leftoverOf (ref), breathe (copy), subtractAll (ref), u925 (copy), Radius (copy), u844 (copy), mergeBoxes (ref), u618 (ref), u620 (ref)
        local v1088 = u933[p1087];
        local v1089 = u934[p1087];
        local v1090 = p1087:IsA("Part") and p1087.Shape == Enum.PartType.Block;
        local v1091;

        if v1090 then
            local _ = p1087.CFrame;
            v1091 = p1087.Size;
        else
            local _ = p1087.ExtentsCFrame;
            v1091 = p1087.ExtentsSize;
        end;

        local v1092 = uprightAxis(v1088);
        local v1093 = uprightAxis(v1088);
        local v1094 = v1093 == 1 and 2 or 1;
        local v1095 = v1093 == 3 and 2 or 3;
        local v1096 = {};
        local v1097 = {};
        local v1098 = {};

        for _, v in u17[p1087] or {} do
            local box = v.box;
            local max = box.max;
            local v1099;

            if v1094 == 1 then
                v1099 = max.X;
            elseif v1094 == 2 then
                v1099 = max.Y;
            else
                v1099 = max.Z;
            end;

            local min = v1089.min;
            local v1100;

            if v1094 == 1 then
                v1100 = min.X;
            elseif v1094 == 2 then
                v1100 = min.Y;
            else
                v1100 = min.Z;
            end;

            if v1100 < v1099 then
                local min2 = box.min;
                local v1101;

                if v1094 == 1 then
                    v1101 = min2.X;
                elseif v1094 == 2 then
                    v1101 = min2.Y;
                else
                    v1101 = min2.Z;
                end;

                local max2 = v1089.max;
                local v1102;

                if v1094 == 1 then
                    v1102 = max2.X;
                elseif v1094 == 2 then
                    v1102 = max2.Y;
                else
                    v1102 = max2.Z;
                end;

                if v1101 < v1102 then
                    local max3 = box.max;
                    local v1103;

                    if v1095 == 1 then
                        v1103 = max3.X;
                    elseif v1095 == 2 then
                        v1103 = max3.Y;
                    else
                        v1103 = max3.Z;
                    end;

                    local min3 = v1089.min;
                    local v1104;

                    if v1095 == 1 then
                        v1104 = min3.X;
                    elseif v1095 == 2 then
                        v1104 = min3.Y;
                    else
                        v1104 = min3.Z;
                    end;

                    if v1104 < v1103 then
                        local min4 = box.min;
                        local v1105;

                        if v1095 == 1 then
                            v1105 = min4.X;
                        elseif v1095 == 2 then
                            v1105 = min4.Y;
                        else
                            v1105 = min4.Z;
                        end;

                        local max4 = v1089.max;
                        local v1106;

                        if v1095 == 1 then
                            v1106 = max4.X;
                        elseif v1095 == 2 then
                            v1106 = max4.Y;
                        else
                            v1106 = max4.Z;
                        end;

                        if v1105 < v1106 then
                            local v1107 = { box.min.X, box.min.Y, box.min.Z };
                            local v1108 = { box.max.X, box.max.Y, box.max.Z };
                            local min5 = v1089.min;
                            local v1109;

                            if v1092 == 1 then
                                v1109 = min5.X;
                            elseif v1092 == 2 then
                                v1109 = min5.Y;
                            else
                                v1109 = min5.Z;
                            end;

                            v1107[v1092] = math.min(v1107[v1092], v1109 - 0.01);
                            local max5 = v1089.max;
                            local v1110;

                            if v1092 == 1 then
                                v1110 = max5.X;
                            elseif v1092 == 2 then
                                v1110 = max5.Y;
                            else
                                v1110 = max5.Z;
                            end;

                            v1108[v1092] = math.max(v1108[v1092], v1110 + 0.01);
                            local v1111 = {
                                min = Vector3.new(v1107[1], v1107[2], v1107[3]),
                                max = Vector3.new(v1108[1], v1108[2], v1108[3])
                            };
                            table.insert(v1096, v1111);
                        end;
                    end;
                end;
            end;
        end;

        local v1112 = p1087:IsA("Part") and p1087.Shape == Enum.PartType.Block;
        local v1113 = 0;

        for _, v in higherThan(p1087) do
            local _, v1114 = uprightAxis(v.ExtentsCFrame);
            local v1115 = v:IsA("Part") and v.Shape == Enum.PartType.Block;

            if v1115 and v1114 >= 0.999 then
                local v1116 = prismOf(v, u899[v], u891);
                local v1117 = boxIn(v1088, v1116.box.cf, v1116.box.size);

                if v1117 then
                    if touching(v1089, v1117) then
                        table.insert(v1096, v1117);
                        v1113 = v1113 + 1;
                    end;
                elseif touching(v1089, (boundsIn(v1088, v1116.box.cf, v1116.box.size))) then
                    table.insert(v1098, v);
                end;
            else
                table.insert(v1097, v);
            end;
        end;

        local v1118 = {};

        for _, v in v1096 do
            if touching(v1089, v) then
                table.insert(v1118, v);
            end;
        end;

        local v1119;

        if #v1118 > 0 then
            v1119 = leftoverOf(v1089, v1118, v1094, v1095, v1092);
        else
            v1119 = false;
        end;

        local v1120;

        if v1119 == nil then
            v1120 = false;
        else
            v1120 = v1119 ~= false;
        end;

        if not v1120 then
            v1119 = { v1089 };

            for _, v in v1118 do
                breathe();
                v1119 = subtractAll(v1119, v);
            end;
        end;

        local v1121 = (1 / 0);

        for _, v in v1098 do
            v1121 = math.min(v1121, u899[v] - u899[p1087]);
        end;

        for _, v in v1097 do
            v1121 = math.min(v1121, u899[v] - u899[p1087]);
        end;

        local v1122 = v1121 < 0.2 and u925 + 1 or Radius * u844.Rim;

        if not v1120 then
            v1119 = mergeBoxes(v1119, breathe);
        end;

        if v1113 > 0 then
            local v1123 = 0;

            for _, v in v1119 do
                local v1124 = v.max - v.min;
                local v1125;

                if v1094 == 1 then
                    v1125 = v1124.X;
                elseif v1094 == 2 then
                    v1125 = v1124.Y;
                else
                    v1125 = v1124.Z;
                end;

                local v1126;

                if v1095 == 1 then
                    v1126 = v1124.X;
                elseif v1095 == 2 then
                    v1126 = v1124.Y;
                else
                    v1126 = v1124.Z;
                end;

                v1123 = v1123 + v1125 * v1126;
            end;

            local v1127 = v1089.max - v1089.min;
            local v1128;

            if v1094 == 1 then
                v1128 = v1127.X;
            elseif v1094 == 2 then
                v1128 = v1127.Y;
            else
                v1128 = v1127.Z;
            end;

            local v1129;

            if v1095 == 1 then
                v1129 = v1127.X;
            elseif v1095 == 2 then
                v1129 = v1127.Y;
            else
                v1129 = v1127.Z;
            end;

            if v1123 < v1128 * v1129 * 0.3 then
                v1119 = {};

                for _, v in v1119 do
                    local v1130 = v.max - v.min;
                    local v1131;

                    if v1094 == 1 then
                        v1131 = v1130.X;
                    elseif v1094 == 2 then
                        v1131 = v1130.Y;
                    else
                        v1131 = v1130.Z;
                    end;

                    local v1132;

                    if v1095 == 1 then
                        v1132 = v1130.X;
                    elseif v1095 == 2 then
                        v1132 = v1130.Y;
                    else
                        v1132 = v1130.Z;
                    end;

                    if math.min(v1131, v1132) >= u844.GapStrip then
                        table.insert(v1119, v);
                    end;
                end;
            end;
        end;

        local v1133 = not v1112 and p1087:IsA("PartOperation");

        if v1133 then
            if p1087.UsePartColor or p1087.Material == Enum.Material.Grass then
                v1133 = u618[p1087] == false;
            else
                v1133 = false;
            end;
        end;

        local v1134 = {
            part = p1087,
            frame = v1088,
            size = v1091,
            box = v1089,
            top = u899[p1087],
            cuts = v1096,
            covers = v1098,
            shapes = v1097,
            left = v1119,
            block = v1112,
            dropAt = v1122,
            cells = v1133
        };

        if v1133 then
            v1133 = u620[p1087] == true;
        end;

        v1134.flat = v1133;

        return v1134;
    end;

    local function nearest(p1135) -- Line: 3008
        -- upvalues: boundsIn (ref), Position (copy)
        local v1136 = boundsIn(CFrame.identity, p1135.ExtentsCFrame, p1135.ExtentsSize);
        local math_max_ret5 = math.max(v1136.min.X - Position.X, 0, Position.X - v1136.max.X);
        local math_max_ret6 = math.max(v1136.min.Z - Position.Z, 0, Position.Z - v1136.max.Z);

        return math.sqrt(math_max_ret5 * math_max_ret5 + math_max_ret6 * math_max_ret6);
    end;

    local function exposedIn(p1137, p1138, p1139, p1140) -- Line: 3015
        -- upvalues: uprightAxis (ref), footprintHas (ref), coveredAt (copy)
        local v1141 = p1138[p1139];

        if not v1141 then
            return false;
        end;

        local ExtentsCFrame = p1140.ExtentsCFrame;
        local ExtentsSize = p1140.ExtentsSize;
        local v1142 = uprightAxis(ExtentsCFrame);
        local v1143 = v1142 == 1 and 2 or 1;
        local v1144 = v1142 == 3 and 2 or 3;
        local ExtentsCFrame2 = p1140.ExtentsCFrame;
        local ExtentsSize2 = p1140.ExtentsSize;
        local _, _, _, _, _, _, v1145, v1146, v1147 = ExtentsCFrame2:GetComponents();
        local v1148 = ExtentsCFrame2.Y + (math.abs(v1145) * ExtentsSize2.X + math.abs(v1146) * ExtentsSize2.Y + math.abs(v1147) * ExtentsSize2.Z) / 2 - 0.05;
        local v1149 = (ExtentsCFrame.Position - v1141).Magnitude + ExtentsSize.Magnitude;
        local v1150 = {};

        for i, v in p1138 do
            if i ~= p1139 and (v - ExtentsCFrame.Position).Magnitude <= v1149 + ExtentsSize.Magnitude then
                table.insert(v1150, v);
            end;
        end;

        local v1151;

        if v1143 == 1 then
            v1151 = ExtentsSize.X;
        elseif v1143 == 2 then
            v1151 = ExtentsSize.Y;
        else
            v1151 = ExtentsSize.Z;
        end;

        local math_ceil_ret = math.ceil(v1151 / 1.2);
        local math_clamp_ret = math.clamp(math_ceil_ret, 4, 12);
        local v1152;

        if v1144 == 1 then
            v1152 = ExtentsSize.X;
        elseif v1144 == 2 then
            v1152 = ExtentsSize.Y;
        else
            v1152 = ExtentsSize.Z;
        end;

        local math_ceil_ret2 = math.ceil(v1152 / 1.2);
        local math_clamp_ret2 = math.clamp(math_ceil_ret2, 4, 12);

        for i = 0, math_clamp_ret do
            local v1153 = i;

            for i2 = 0, math_clamp_ret2 do
                local v1154 = { 0, 0, 0 };
                local v1155;

                if v1143 == 1 then
                    v1155 = ExtentsSize.X;
                elseif v1143 == 2 then
                    v1155 = ExtentsSize.Y;
                else
                    v1155 = ExtentsSize.Z;
                end;

                v1154[v1143] = (v1153 / math_clamp_ret - 0.5) * 0.98 * v1155;
                local v1156;

                if v1144 == 1 then
                    v1156 = ExtentsSize.X;
                elseif v1144 == 2 then
                    v1156 = ExtentsSize.Y;
                else
                    v1156 = ExtentsSize.Z;
                end;

                v1154[v1144] = (i2 / math_clamp_ret2 - 0.5) * 0.98 * v1156;
                local v1157 = ExtentsCFrame * Vector3.new(v1154[1], v1154[2], v1154[3]);
                local _ = i2;
                local v1158 = false;

                for _, v in p1137.covers do
                    if footprintHas(v, v1157, -0.25) then
                        v1158 = true;
                        break;
                    end;
                end;

                if not (v1158 or coveredAt(p1137.part, v1157.X, v1157.Z, p1137.top - 0.05)) then
                    local Vector3_new_ret5 = Vector3.new(v1157.X, v1148, v1157.Z);
                    local Magnitude = (Vector3_new_ret5 - v1141).Magnitude;
                    local v1159 = true;

                    for _, v in v1150 do
                        if (Vector3_new_ret5 - v).Magnitude < Magnitude then
                            v1159 = false;
                            break;
                        end;
                    end;

                    if v1159 then
                        return true;
                    end;
                end;
            end;
        end;

        return false;
    end;

    local function boxBuried(p1160, p1161) -- Line: 3066
        -- upvalues: uprightAxis (ref), footprintHas (ref), coveredAt (copy)
        local frame = p1160.frame;
        local v1162 = uprightAxis(frame);
        local v1163 = v1162 == 1 and 2 or 1;
        local v1164 = v1162 == 3 and 2 or 3;
        local max = p1161.max;
        local v1165;

        if v1163 == 1 then
            v1165 = max.X;
        elseif v1163 == 2 then
            v1165 = max.Y;
        else
            v1165 = max.Z;
        end;

        local min = p1161.min;
        local v1166;

        if v1163 == 1 then
            v1166 = min.X;
        elseif v1163 == 2 then
            v1166 = min.Y;
        else
            v1166 = min.Z;
        end;

        local math_ceil_ret = math.ceil((v1165 - v1166) / 1.5);
        local math_clamp_ret = math.clamp(math_ceil_ret, 1, 16);
        local max2 = p1161.max;
        local v1167;

        if v1164 == 1 then
            v1167 = max2.X;
        elseif v1164 == 2 then
            v1167 = max2.Y;
        else
            v1167 = max2.Z;
        end;

        local min2 = p1161.min;
        local v1168;

        if v1164 == 1 then
            v1168 = min2.X;
        elseif v1164 == 2 then
            v1168 = min2.Y;
        else
            v1168 = min2.Z;
        end;

        local math_ceil_ret2 = math.ceil((v1167 - v1168) / 1.5);
        local math_clamp_ret2 = math.clamp(math_ceil_ret2, 1, 16);
        local v1169 = (p1161.min + p1161.max) / 2;

        for i = 0, math_clamp_ret do
            local v1170 = i;

            for i2 = 0, math_clamp_ret2 do
                local v1171 = { v1169.X, v1169.Y, v1169.Z };
                local min3 = p1161.min;
                local v1172;

                if v1163 == 1 then
                    v1172 = min3.X;
                elseif v1163 == 2 then
                    v1172 = min3.Y;
                else
                    v1172 = min3.Z;
                end;

                local max3 = p1161.max;
                local v1173;

                if v1163 == 1 then
                    v1173 = max3.X;
                elseif v1163 == 2 then
                    v1173 = max3.Y;
                else
                    v1173 = max3.Z;
                end;

                local min4 = p1161.min;
                local v1174;

                if v1163 == 1 then
                    v1174 = min4.X;
                elseif v1163 == 2 then
                    v1174 = min4.Y;
                else
                    v1174 = min4.Z;
                end;

                v1171[v1163] = v1172 + (v1170 * 0.98 / math_clamp_ret + 0.01) * (v1173 - v1174);
                local min5 = p1161.min;
                local v1175;

                if v1164 == 1 then
                    v1175 = min5.X;
                elseif v1164 == 2 then
                    v1175 = min5.Y;
                else
                    v1175 = min5.Z;
                end;

                local max4 = p1161.max;
                local v1176;

                if v1164 == 1 then
                    v1176 = max4.X;
                elseif v1164 == 2 then
                    v1176 = max4.Y;
                else
                    v1176 = max4.Z;
                end;

                local min6 = p1161.min;
                local v1177;

                if v1164 == 1 then
                    v1177 = min6.X;
                elseif v1164 == 2 then
                    v1177 = min6.Y;
                else
                    v1177 = min6.Z;
                end;

                v1171[v1164] = v1175 + (i2 * 0.98 / math_clamp_ret2 + 0.01) * (v1176 - v1177);
                local v1178 = frame * Vector3.new(v1171[1], v1171[2], v1171[3]);
                local _ = i2;
                local v1179 = false;

                for _, v in p1160.covers do
                    if footprintHas(v, v1178, -0.25) then
                        v1179 = true;
                        break;
                    end;
                end;

                if not (v1179 or coveredAt(p1160.part, v1178.X, v1178.Z, p1160.top - 0.05)) then
                    return false;
                end;
            end;
        end;

        return true;
    end;

    local function carve(u1180, p1181) -- Line: 3093
        -- upvalues: boundsIn (ref), open (ref), u19 (ref), u5 (ref), geo (ref), GeometryService (ref), u11 (ref), u13 (ref), sane (ref)
        local part = u1180.part;
        local frame = u1180.frame;
        local v1182 = boundsIn(CFrame.identity, frame * CFrame.new((p1181.min + p1181.max) / 2), p1181.max - p1181.min);
        local v1183 = open(p1181, u1180.size);
        local Instance_fromExisting_ret = Instance.fromExisting(part);
        local v1184 = u19[part];

        if v1184 then
            local v1185 = v1184[3];
            local v1186 = v1184[4];
            local v1187 = v1184[5];
            local v1188 = v1184[6];
            Instance_fromExisting_ret.Transparency = v1184[2];
            Instance_fromExisting_ret.CanCollide = v1185;
            Instance_fromExisting_ret.CanQuery = v1186;
            Instance_fromExisting_ret.CanTouch = v1187;
            Instance_fromExisting_ret.CastShadow = v1188;
        end;

        Instance_fromExisting_ret.Archivable = false;
        Instance_fromExisting_ret.Anchored = true;
        Instance_fromExisting_ret.Archivable = true;
        local v1189 = frame * CFrame.new((v1183.min + v1183.max) / 2);
        local v1190 = v1183.max - v1183.min;
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.Size = v1190;
        Part.CFrame = v1189;
        u5.carve = (u5.carve or 0) + 1;
        local v1191, v1192 = geo(string.format("carve %s %s", part.ClassName, part.Name), function() -- Line: 3102
            -- upvalues: GeometryService (ref), Instance_fromExisting_ret (copy), Part (copy), u1180 (copy), u11 (ref), u13 (ref)
            return GeometryService:IntersectAsync(Instance_fromExisting_ret, { Part }, u1180.cells and u11 or u13);
        end);
        Instance_fromExisting_ret:Destroy();
        Part:Destroy();

        if not v1191 then
            return nil, tostring(v1192);
        end;

        if type(v1192) ~= "table" or not v1192[1] then
            return false;
        end;

        for i = 2, #v1192 do
            v1192[i]:Destroy();
            local _ = i;
        end;

        local v1193 = v1192[1];

        if not sane(v1193, v1182, 0.3) then
            v1193:Destroy();

            return nil, "intersect out of bounds";
        end;

        local v1194 = u19[part];

        if v1194 then
            local v1195 = v1194[3];
            local v1196 = v1194[4];
            local v1197 = v1194[5];
            local v1198 = v1194[6];
            v1193.Transparency = v1194[2];
            v1193.CanCollide = v1195;
            v1193.CanQuery = v1196;
            v1193.CanTouch = v1197;
            v1193.CastShadow = v1198;
        end;

        v1193.Archivable = false;
        v1193.Anchored = true;

        if not part:IsA("PartOperation") or part.UsePartColor then
            if v1193:IsA("PartOperation") then
                v1193.UsePartColor = true;
            end;

            v1193.Color = part.Color;
            v1193.Material = part.Material;
            v1193.MaterialVariant = part.MaterialVariant;
        end;

        v1193.Archivable = true;

        return v1193;
    end;

    local function keepWhole(p1199, p1200) -- Line: 3127
        -- upvalues: u929 (copy), u844 (copy), nearest (copy), Radius (copy)
        local ExtentsSize = p1200.ExtentsSize;
        local math_max_ret5 = math.max(ExtentsSize.X, ExtentsSize.Z);

        if u929 * u844.WholeBelow < math_max_ret5 and (u929 * 1.2 < math_max_ret5 or nearest(p1200) < Radius * u844.Rim) then
            return nil;
        end;

        local Position2 = p1200.ExtentsCFrame.Position;
        local v1201 = (1 / 0);
        local v1202 = nil;

        for i, v in p1199 do
            local Magnitude = (v - Position2).Magnitude;

            if Magnitude < v1201 then
                v1202 = i;
                v1201 = Magnitude;
            end;
        end;

        return v1202;
    end;

    local function topSlice(p1203, p1204, p1205) -- Line: 3144
        -- upvalues: u844 (copy)
        local v1206 = { p1203.min.X, p1203.min.Y, p1203.min.Z };
        local v1207 = { p1203.max.X, p1203.max.Y, p1203.max.Z };

        if v1207[p1204] - v1206[p1204] <= u844.PlateThick + 0.05 then
            return p1203;
        end;

        if p1205 > 0 then
            v1206[p1204] = v1207[p1204] - u844.PlateThick;
        else
            v1207[p1204] = v1206[p1204] + u844.PlateThick;
        end;

        return {
            min = Vector3.new(v1206[1], v1206[2], v1206[3]),
            max = Vector3.new(v1207[1], v1207[2], v1207[3])
        };
    end;

    local function buildGeometry(p1208) -- Line: 3158
        -- upvalues: uprightAxis (ref), u15 (ref), topSlice (copy), u19 (ref), carve (copy), u844 (copy), boundsIn (ref), u31 (ref)
        local part = p1208.part;
        local frame = p1208.frame;
        local v1209 = uprightAxis(frame);
        local v1210 = v1209 == 1 and 2 or 1;
        local v1211 = v1209 == 3 and 2 or 3;
        local v1212 = uprightAxis(frame);
        local v1213 = frame:VectorToWorldSpace(u15[v1212]).Y >= 0 and 1 or -1;
        local v1214 = {};

        for _, v in p1208.left do
            local v1215 = nil;
            local v1216, v1217;

            if p1208.block then
                v1216 = topSlice(v, v1212, v1213);
                v1217 = Instance.fromExisting(part);
                v1217.Size = v1216.max - v1216.min;
                v1217.CFrame = frame * CFrame.new((v1216.min + v1216.max) / 2);
                local v1218 = u19[part];

                if v1218 then
                    local v1219 = v1218[3];
                    local v1220 = v1218[4];
                    local v1221 = v1218[5];
                    local v1222 = v1218[6];
                    v1217.Transparency = v1218[2];
                    v1217.CanCollide = v1219;
                    v1217.CanQuery = v1220;
                    v1217.CanTouch = v1221;
                    v1217.CastShadow = v1222;
                end;

                v1217.Archivable = false;
                v1217.Anchored = true;
            else
                if p1208.flat then
                    v1216 = topSlice(v, v1212, v1213);
                else
                    v1216 = v;
                end;

                v1217, v1215 = carve(p1208, v1216);
            end;

            if v1217 then
                v1217.Archivable = true;
                local v1223 = v.max - v.min;
                local v1224;

                if v1210 == 1 then
                    v1224 = v1223.X;
                elseif v1210 == 2 then
                    v1224 = v1223.Y;
                else
                    v1224 = v1223.Z;
                end;

                local v1225;

                if v1211 == 1 then
                    v1225 = v1223.X;
                elseif v1211 == 2 then
                    v1225 = v1223.Y;
                else
                    v1225 = v1223.Z;
                end;

                local v1226 = math.min(v1224, v1225) < u844.ThinPiece;
                local v1227 = {
                    piece = v1217,
                    box = v,
                    region = boundsIn(CFrame.identity, frame * CFrame.new((v1216.min + v1216.max) / 2), v1216.max - v1216.min),
                    thin = v1226
                };
                table.insert(v1214, v1227);
            elseif v1217 == nil then
                for _, v2 in v1214 do
                    v2.piece:Destroy();
                end;

                local v1228 = "no crust for " .. part:GetFullName() .. " (" .. tostring(v1215) .. ")";
                local v1229 = part:GetFullName() .. "|" .. v1228:gsub("%d", ""):sub(1, 12);

                if not u31[v1229] then
                    u31[v1229] = true;
                    warn("Shatter: " .. v1228);
                end;

                return nil;
            end;
        end;

        return v1214;
    end;

    local u1230 = u925 + 4;

    local function nearHit(p1231) -- Line: 3193
        -- upvalues: Position (copy), u1230 (copy)
        return ((p1231 - Position) * Vector3.new(1, 0, 1)).Magnitude <= u1230;
    end;

    local function seedsOf(u1232) -- Line: 3197
        -- upvalues: u1230 (copy), Position (copy), uprightAxis (ref), u1020 (copy), corners (ref), u931 (copy), u844 (copy), holds (ref), rawAt (copy), u27 (ref), u930 (copy), Random_new_ret (copy), u929 (copy), Radius (copy), plainOwner (copy), coveredAt (copy), math_max_ret2 (copy)
        local frame = u1232.frame;
        local box = u1232.box;
        local u1233 = {};
        local u1234 = {};
        local math_min_ret3 = math.min(u1230, u1232.dropAt + 2);

        local function nearFence(p1235) -- Line: 3201
            -- upvalues: Position (ref), math_min_ret3 (copy)
            return ((p1235 - Position) * Vector3.new(1, 0, 1)).Magnitude <= math_min_ret3;
        end;

        local u1236 = nil;
        local u1237 = nil;
        local u1238 = nil;

        local function free(p1239) -- Line: 3205
            -- upvalues: u1232 (copy), u1238 (ref), u1236 (ref), u1237 (ref), frame (copy), uprightAxis (ref)
            local cuts = u1232.cuts;

            if #cuts == 0 then
                return true;
            end;

            if not u1238 then
                local v1240 = uprightAxis(frame);
                u1236 = v1240 == 1 and 2 or 1;
                u1237 = v1240 == 3 and 2 or 3;
                u1238 = table.create(#cuts);

                for i, v in cuts do
                    local v1241 = {};
                    local min = v.min;
                    local v1242 = u1236;
                    local v1243;

                    if v1242 == 1 then
                        v1243 = min.X;
                    elseif v1242 == 2 then
                        v1243 = min.Y;
                    else
                        v1243 = min.Z;
                    end;

                    local max = v.max;
                    local v1244 = u1236;
                    local v1245;

                    if v1244 == 1 then
                        v1245 = max.X;
                    elseif v1244 == 2 then
                        v1245 = max.Y;
                    else
                        v1245 = max.Z;
                    end;

                    local min2 = v.min;
                    local v1246 = u1237;
                    local v1247;

                    if v1246 == 1 then
                        v1247 = min2.X;
                    elseif v1246 == 2 then
                        v1247 = min2.Y;
                    else
                        v1247 = min2.Z;
                    end;

                    local max2 = v.max;
                    local v1248 = u1237;
                    local v1249;

                    if v1248 == 1 then
                        v1249 = max2.X;
                    elseif v1248 == 2 then
                        v1249 = max2.Y;
                    else
                        v1249 = max2.Z;
                    end;

                    v1241[1], v1241[2], v1241[3], v1241[4] = v1243 - 0.05, v1245 + 0.05, v1247 - 0.05, v1249 + 0.05;
                    u1238[i] = v1241;
                end;
            end;

            local v1250 = frame:PointToObjectSpace(p1239);
            local v1251 = u1236;
            local v1252;

            if v1251 == 1 then
                v1252 = v1250.X;
            elseif v1251 == 2 then
                v1252 = v1250.Y;
            else
                v1252 = v1250.Z;
            end;

            local v1253 = u1237;
            local v1254;

            if v1253 == 1 then
                v1254 = v1250.X;
            elseif v1253 == 2 then
                v1254 = v1250.Y;
            else
                v1254 = v1250.Z;
            end;

            for i = 1, #cuts do
                local v1255 = u1238[i];

                if v1255[1] <= v1252 and (v1252 <= v1255[2] and (v1255[3] <= v1254 and v1254 <= v1255[4])) then
                    return false;
                end;

                local _ = i;
            end;

            return true;
        end;

        local function _(p1256, p1257) -- Line: 3227
            -- upvalues: u1233 (copy), u1234 (copy)
            table.insert(u1233, p1256);
            table.insert(u1234, p1257);
        end;

        local u1258 = {};

        local function fenceAdd(p1259, p1260) -- Line: 3232
            -- upvalues: u1258 (copy), Position (ref)
            table.insert(u1258, { ((p1259 - Position) * Vector3.new(1, 0, 1)).Magnitude, p1259, p1260 });
        end;

        for _, v in u1020[u1232.part] or {} do
            table.insert(u1233, v);
            table.insert(u1234, "point");
        end;

        local Position2 = (frame * CFrame.new((box.min + box.max) / 2)).Position;

        for _, v in u1232.covers do
            local v1261 = corners(v);
            local v1262 = {
                v1261[1],
                v1261[2],
                v1261[4],
                v1261[3]
            };
            local Position3 = v.ExtentsCFrame.Position;

            for i = 1, 4 do
                local v1263 = v1262[i];
                local v1264 = v1262[i % 4 + 1];
                local v1265 = (v1264 - v1263) * Vector3.new(1, 0, 1);
                local Magnitude = v1265.Magnitude;
                local v1266;

                if Magnitude > 0.5 then
                    local v1267 = v1265 / Magnitude;
                    local Vector3_new_ret5 = Vector3.new(v1267.Z, 0, -v1267.X);

                    if (((v1263 + v1264) / 2 - Position3) * Vector3.new(1, 0, 1)):Dot(Vector3_new_ret5) < 0 then
                        Vector3_new_ret5 = -Vector3_new_ret5;
                    end;

                    local math_ceil_ret = math.ceil(Magnitude / u931);
                    local math_min_ret4 = math.min(60, math_ceil_ret);
                    v1266 = i;

                    for i2 = 1, math_min_ret4 do
                        local v1268 = v1263 + v1265 * ((i2 - 0.5) / math_min_ret4);
                        local v1269;

                        if ((v1268 - Position) * Vector3.new(1, 0, 1)).Magnitude <= math_min_ret3 then
                            v1269 = i2;

                            for _, v2 in { 1, -1 } do
                                local v1270 = Vector3.new(v1268.X, Position2.Y, v1268.Z) + Vector3_new_ret5 * (u844.FenceGap * v2);

                                if holds(frame, box, v1270, 0) and free(v1270) then
                                    table.insert(u1258, { ((v1270 - Position) * Vector3.new(1, 0, 1)).Magnitude, v1270, v2 > 0 and "out" or "in" });
                                end;
                            end;
                        else
                            v1269 = i2;
                        end;
                    end;
                else
                    v1266 = i;
                end;
            end;
        end;

        local v1271 = uprightAxis(frame);
        local v1272 = v1271 == 1 and 2 or 1;
        local v1273 = v1271 == 3 and 2 or 3;
        local u1274 = {};

        for _, v in u1232.shapes do
            u1274[v] = true;
        end;

        local function underShape(p1275, p1276) -- Line: 3272
            -- upvalues: rawAt (ref), u27 (ref), u1274 (copy), u1232 (copy)
            local v1277, v1278, v1279 = rawAt(p1275, p1276);

            if v1277 ~= "piece" then
                local v1280;

                if v1277 == "part" and u1274[v1278] == true then
                    v1280 = u1232.top < v1279;
                else
                    v1280 = false;
                end;

                return v1280;
            end;

            if v1277 == "piece" then
                v1278 = u27[v1278];

                if v1278 then
                    v1278 = v1278.source;
                end;
            end;

            local v1281;

            if v1278 == nil then
                v1281 = false;
            else
                v1281 = u1274[v1278] == true;
            end;

            return v1281;
        end;

        if #u1232.shapes > 0 then
            local max = box.max;
            local v1282;

            if v1272 == 1 then
                v1282 = max.X;
            elseif v1272 == 2 then
                v1282 = max.Y;
            else
                v1282 = max.Z;
            end;

            local min = box.min;
            local v1283;

            if v1272 == 1 then
                v1283 = min.X;
            elseif v1272 == 2 then
                v1283 = min.Y;
            else
                v1283 = min.Z;
            end;

            local math_ceil_ret = math.ceil((v1282 - v1283) / u931);
            local math_clamp_ret = math.clamp(math_ceil_ret, 1, 60);
            local max2 = box.max;
            local v1284;

            if v1273 == 1 then
                v1284 = max2.X;
            elseif v1273 == 2 then
                v1284 = max2.Y;
            else
                v1284 = max2.Z;
            end;

            local min2 = box.min;
            local v1285;

            if v1273 == 1 then
                v1285 = min2.X;
            elseif v1273 == 2 then
                v1285 = min2.Y;
            else
                v1285 = min2.Z;
            end;

            local math_ceil_ret2 = math.ceil((v1284 - v1285) / u931);
            local math_clamp_ret2 = math.clamp(math_ceil_ret2, 1, 60);
            local v1286 = (box.min + box.max) / 2;
            local v1287 = {};
            local v1288 = {};

            for i = 0, math_clamp_ret do
                v1287[i] = {};
                v1288[i] = {};
                local v1289 = i;

                for i2 = 0, math_clamp_ret2 do
                    local v1290 = { v1286.X, v1286.Y, v1286.Z };
                    local min3 = box.min;
                    local v1291;

                    if v1272 == 1 then
                        v1291 = min3.X;
                    elseif v1272 == 2 then
                        v1291 = min3.Y;
                    else
                        v1291 = min3.Z;
                    end;

                    local max3 = box.max;
                    local v1292;

                    if v1272 == 1 then
                        v1292 = max3.X;
                    elseif v1272 == 2 then
                        v1292 = max3.Y;
                    else
                        v1292 = max3.Z;
                    end;

                    local min4 = box.min;
                    local v1293;

                    if v1272 == 1 then
                        v1293 = min4.X;
                    elseif v1272 == 2 then
                        v1293 = min4.Y;
                    else
                        v1293 = min4.Z;
                    end;

                    v1290[v1272] = v1291 + v1289 / math_clamp_ret * (v1292 - v1293);
                    local min5 = box.min;
                    local v1294;

                    if v1273 == 1 then
                        v1294 = min5.X;
                    elseif v1273 == 2 then
                        v1294 = min5.Y;
                    else
                        v1294 = min5.Z;
                    end;

                    local max4 = box.max;
                    local v1295;

                    if v1273 == 1 then
                        v1295 = max4.X;
                    elseif v1273 == 2 then
                        v1295 = max4.Y;
                    else
                        v1295 = max4.Z;
                    end;

                    local min6 = box.min;
                    local v1296;

                    if v1273 == 1 then
                        v1296 = min6.X;
                    elseif v1273 == 2 then
                        v1296 = min6.Y;
                    else
                        v1296 = min6.Z;
                    end;

                    v1290[v1273] = v1294 + i2 / math_clamp_ret2 * (v1295 - v1296);
                    local v1297 = frame * Vector3.new(v1290[1], v1290[2], v1290[3]);
                    v1288[v1289][i2] = v1297;
                    local v1298;

                    if ((v1297 - Position) * Vector3.new(1, 0, 1)).Magnitude <= math_min_ret3 then
                        local v1299 = v1287[v1289];
                        local v1300, v1301, v1302 = rawAt(v1297.X, v1297.Z);
                        local v1303;

                        if v1300 == "piece" then
                            if v1300 == "piece" then
                                v1301 = u27[v1301];

                                if v1301 then
                                    v1301 = v1301.source;
                                end;
                            end;

                            if v1301 == nil then
                                v1303 = false;
                            else
                                v1303 = u1274[v1301] == true;
                            end;
                        elseif v1300 == "part" and u1274[v1301] == true then
                            v1303 = u1232.top < v1302;
                        else
                            v1303 = false;
                        end;

                        v1299[i2] = v1303;
                        v1298 = i2;
                    else
                        v1298 = i2;
                    end;
                end;
            end;

            local function fence(p1304, p1305, p1306) -- Line: 3298
                -- upvalues: rawAt (ref), u27 (ref), u1274 (copy), u1232 (copy), Position2 (copy), u844 (ref), holds (ref), frame (copy), box (copy), free (copy), u1258 (copy), Position (ref)
                local v1307 = p1304;
                local v1308 = p1305;

                for i = 1, 4 do
                    local v1309 = (p1304 + p1305) / 2;
                    local v1310, v1311, v1312 = rawAt(v1309.X, v1309.Z);
                    local v1313;

                    if v1310 == "piece" then
                        if v1310 == "piece" then
                            v1311 = u27[v1311];

                            if v1311 then
                                v1311 = v1311.source;
                            end;
                        end;

                        if v1311 == nil then
                            v1313 = false;
                        else
                            v1313 = u1274[v1311] == true;
                        end;
                    elseif v1310 == "part" and u1274[v1311] == true then
                        v1313 = u1232.top < v1312;
                    else
                        v1313 = false;
                    end;

                    local v1314;

                    if v1313 == p1306 then
                        p1304 = v1309;
                        v1314 = i;
                    else
                        p1305 = v1309;
                        v1314 = i;
                    end;
                end;

                local v1315 = (p1304 + p1305) / 2;
                local Unit = ((v1308 - v1307) * Vector3.new(1, 0, 1)).Unit;

                for _, v in { 1, -1 } do
                    local v1316 = Vector3.new(v1315.X, Position2.Y, v1315.Z) + Unit * (u844.FenceGap * v);
                    local v1317 = v > 0 and not p1306;

                    if not v1317 then
                        if v < 0 then
                            v1317 = p1306;
                        else
                            v1317 = false;
                        end;
                    end;

                    if holds(frame, box, v1316, 0) and free(v1316) then
                        table.insert(u1258, { ((v1316 - Position) * Vector3.new(1, 0, 1)).Magnitude, v1316, v1317 and "in" or "out" });
                    end;
                end;
            end;

            for i = 0, math_clamp_ret do
                local v1318 = i;

                for i2 = 0, math_clamp_ret2 do
                    local v1319 = v1287[v1318][i2];
                    local v1320;

                    if v1319 == nil then
                        v1320 = i2;
                    else
                        if v1318 < math_clamp_ret and (v1287[v1318 + 1][i2] ~= nil and v1287[v1318 + 1][i2] ~= v1319) then
                            fence(v1288[v1318][i2], v1288[v1318 + 1][i2], v1319);
                        end;

                        if i2 < math_clamp_ret2 and (v1287[v1318][i2 + 1] ~= nil and v1287[v1318][i2 + 1] ~= v1319) then
                            fence(v1288[v1318][i2], v1288[v1318][i2 + 1], v1319);
                            v1320 = i2;
                        else
                            v1320 = i2;
                        end;
                    end;
                end;
            end;
        end;

        table.sort(u1258, function(p1321, p1322) -- Line: 3332
            return p1321[1] < p1322[1];
        end);

        for i = 1, math.min(#u1258, u844.MaxFence) do
            local v1323 = u1258[i][3];
            table.insert(u1233, u1258[i][2]);
            table.insert(u1234, v1323);
            local _ = i;
        end;

        local v1324 = box.max - box.min;
        local v1325;

        if v1273 == 1 then
            v1325 = v1324.X;
        elseif v1273 == 2 then
            v1325 = v1324.Y;
        else
            v1325 = v1324.Z;
        end;

        local v1326;

        if v1272 == 1 then
            v1326 = v1324.X;
        elseif v1272 == 2 then
            v1326 = v1324.Y;
        else
            v1326 = v1324.Z;
        end;

        local v1327, v1328;

        if v1326 < v1325 then
            v1327 = v1272;
            v1328 = v1273;
        else
            v1327 = v1273;
            v1328 = v1272;
        end;

        local v1329;

        if v1328 == 1 then
            v1329 = v1324.X;
        elseif v1328 == 2 then
            v1329 = v1324.Y;
        else
            v1329 = v1324.Z;
        end;

        local v1330;

        if v1327 == 1 then
            v1330 = v1324.X;
        elseif v1327 == 2 then
            v1330 = v1324.Y;
        else
            v1330 = v1324.Z;
        end;

        if u930 * 1.25 < v1329 and v1330 * 3 < v1329 then
            local math_floor_ret = math.floor(v1329 / u930);
            local math_max_ret5 = math.max(2, math_floor_ret);
            local v1331 = (box.min + box.max) / 2;

            for i = 1, math_max_ret5 do
                local v1332 = { v1331.X, v1331.Y, v1331.Z };
                local min = box.min;
                local v1333;

                if v1328 == 1 then
                    v1333 = min.X;
                elseif v1328 == 2 then
                    v1333 = min.Y;
                else
                    v1333 = min.Z;
                end;

                v1332[v1328] = v1333 + (i - 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.6) / math_max_ret5 * v1329;
                local v1334;

                if v1327 == 1 then
                    v1334 = v1331.X;
                elseif v1327 == 2 then
                    v1334 = v1331.Y;
                else
                    v1334 = v1331.Z;
                end;

                v1332[v1327] = v1334 + (Random_new_ret:NextNumber() - 0.5) * 0.5 * v1330;
                local v1335 = frame * Vector3.new(v1332[1], v1332[2], v1332[3]);
                local v1336;

                if free(v1335) then
                    table.insert(u1233, v1335);
                    table.insert(u1234, "seg");
                    v1336 = i;
                else
                    v1336 = i;
                end;
            end;
        end;

        local v1337 = u929;
        local v1338 = Radius * u844.Rim + v1337;
        local min = box.min;
        local v1339;

        if v1272 == 1 then
            v1339 = min.X;
        elseif v1272 == 2 then
            v1339 = min.Y;
        else
            v1339 = min.Z;
        end;

        local max = box.max;
        local v1340;

        if v1272 == 1 then
            v1340 = max.X;
        elseif v1272 == 2 then
            v1340 = max.Y;
        else
            v1340 = max.Z;
        end;

        local min2 = box.min;
        local v1341;

        if v1273 == 1 then
            v1341 = min2.X;
        elseif v1273 == 2 then
            v1341 = min2.Y;
        else
            v1341 = min2.Z;
        end;

        local max2 = box.max;
        local v1342;

        if v1273 == 1 then
            v1342 = max2.X;
        elseif v1273 == 2 then
            v1342 = max2.Y;
        else
            v1342 = max2.Z;
        end;

        local v1343 = frame:PointToObjectSpace(Position);
        local v1344;

        if v1272 == 1 then
            v1344 = v1343.X;
        elseif v1272 == 2 then
            v1344 = v1343.Y;
        else
            v1344 = v1343.Z;
        end;

        local v1345 = (math.max(v1339, v1344 - v1338) - v1339) / v1337;
        local math_floor_ret = math.floor(v1345);
        local v1346;

        if v1272 == 1 then
            v1346 = v1343.X;
        elseif v1272 == 2 then
            v1346 = v1343.Y;
        else
            v1346 = v1343.Z;
        end;

        local v1347 = (math.min(v1340, v1346 + v1338) - v1339) / v1337;
        local math_ceil_ret = math.ceil(v1347);
        local v1348;

        if v1273 == 1 then
            v1348 = v1343.X;
        elseif v1273 == 2 then
            v1348 = v1343.Y;
        else
            v1348 = v1343.Z;
        end;

        local v1349 = (math.max(v1341, v1348 - v1338) - v1341) / v1337;
        local math_floor_ret2 = math.floor(v1349);
        local v1350;

        if v1273 == 1 then
            v1350 = v1343.X;
        elseif v1273 == 2 then
            v1350 = v1343.Y;
        else
            v1350 = v1343.Z;
        end;

        local v1351 = (math.min(v1342, v1350 + v1338) - v1341) / v1337;
        local math_ceil_ret2 = math.ceil(v1351);
        local v1352 = (box.min + box.max) / 2;

        for i = math.max(math_floor_ret, 0), u844.Indent and -1 or math_ceil_ret do
            local v1353 = i;

            for i2 = math.max(math_floor_ret2, 0), math_ceil_ret2 do
                local v1354 = {
                    v1352.X,
                    v1352.Y,
                    v1352.Z,
                    [v1272] = v1339 + (v1353 + 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.7) * v1337,
                    [v1273] = v1341 + (i2 + 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.7) * v1337
                };
                local v1355 = frame * Vector3.new(v1354[1], v1354[2], v1354[3]);
                local v1356;

                if v1354[v1272] < v1340 and v1354[v1273] < v1342 and (((v1355 - Position) * Vector3.new(1, 0, 1)).Magnitude <= u1230 and (((v1355 - Position) * Vector3.new(1, 0, 1)).Magnitude <= v1338 and free(v1355))) then
                    v1356 = i2;
                    local v1357 = false;

                    for _, v in u1233 do
                        if ((v - v1355) * Vector3.new(1, 0, 1)).Magnitude < v1337 * 0.6 then
                            v1357 = true;
                            break;
                        end;
                    end;

                    if not v1357 then
                        local v1358, v1359 = plainOwner(v1355.X, v1355.Z);

                        if v1358 == "part" and v1359 == u1232.part then
                            table.insert(u1233, v1355);
                            table.insert(u1234, "fill");
                        elseif coveredAt(u1232.part, v1355.X, v1355.Z, u1232.top - 0.05) then
                            table.insert(u1233, v1355);
                            table.insert(u1234, "in");
                        end;
                    end;
                else
                    v1356 = i2;
                end;
            end;
        end;

        local v1360 = u930 * 1.5 * math_max_ret2;
        local v1361 = not u844.Indent and v1360 < math.max(v1340 - v1339, v1342 - v1341);

        for i = 0, v1361 and (math.ceil((v1340 - v1339) / v1360) - 1 or -1) or -1 do
            local v1362 = i;

            for i2 = 0, math.ceil((v1342 - v1341) / v1360) - 1 do
                local v1363 = { v1352.X, v1352.Y, v1352.Z };
                local v1364 = v1339 + (v1362 + 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.7) * v1360;
                v1363[v1272] = math.min(v1340 - 0.1, v1364);
                local v1365 = v1341 + (i2 + 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.7) * v1360;
                v1363[v1273] = math.min(v1342 - 0.1, v1365);
                local v1366 = frame * Vector3.new(v1363[1], v1363[2], v1363[3]);
                local v1367;

                if free(v1366) then
                    v1367 = i2;
                    local v1368 = false;

                    for _, v in u1233 do
                        if ((v - v1366) * Vector3.new(1, 0, 1)).Magnitude < v1360 * 0.6 then
                            v1368 = true;
                            break;
                        end;
                    end;

                    if not v1368 then
                        local v1369, v1370 = plainOwner(v1366.X, v1366.Z);

                        if v1369 == "part" and v1370 == u1232.part then
                            table.insert(u1233, v1366);
                            table.insert(u1234, "fill");
                        elseif coveredAt(u1232.part, v1366.X, v1366.Z, u1232.top - 0.05) then
                            table.insert(u1233, v1366);
                            table.insert(u1234, "in");
                        end;
                    end;
                else
                    v1367 = i2;
                end;
            end;
        end;

        for _, v in u1232.left do
            local v1371 = v.max - v.min;
            local v1372;

            if v1273 == 1 then
                v1372 = v1371.X;
            elseif v1273 == 2 then
                v1372 = v1371.Y;
            else
                v1372 = v1371.Z;
            end;

            local v1373;

            if v1272 == 1 then
                v1373 = v1371.X;
            elseif v1272 == 2 then
                v1373 = v1371.Y;
            else
                v1373 = v1371.Z;
            end;

            local v1374, v1375;

            if v1373 < v1372 then
                v1374 = v1272;
                v1375 = v1273;
            else
                v1374 = v1273;
                v1375 = v1272;
            end;

            local v1376;

            if v1375 == 1 then
                v1376 = v1371.X;
            elseif v1375 == 2 then
                v1376 = v1371.Y;
            else
                v1376 = v1371.Z;
            end;

            local v1377;

            if v1374 == 1 then
                v1377 = v1371.X;
            elseif v1374 == 2 then
                v1377 = v1371.Y;
            else
                v1377 = v1371.Z;
            end;

            if v1377 <= 3 and math.max(u930 * 1.25, v1377 * 3) < v1376 then
                local v1378 = (v.min + v.max) / 2;
                local min3 = v.min;
                local v1379, v1380;

                if v1375 == 1 then
                    v1379 = min3.X;
                    v1380 = v;
                elseif v1375 == 2 then
                    v1379 = min3.Y;
                    v1380 = v;
                else
                    v1379 = min3.Z;
                    v1380 = v;
                end;

                while true do
                    local v1381, v1382;

                    if true then
                        v1381 = { v1378.X, v1378.Y, v1378.Z };

                        if v1374 == 1 then
                            v1382 = v1378.X;
                        elseif v1374 == 2 then
                            v1382 = v1378.Y;
                        else
                            v1382 = v1378.Z;
                        end;
                    end;

                    v1381[v1374] = v1382 + (Random_new_ret:NextNumber() - 0.5) * 0.5 * v1377;
                    v1381[v1375] = v1379;
                    v1379 = v1379 + (((frame * Vector3.new(v1381[1], v1381[2], v1381[3]) - Position) * Vector3.new(1, 0, 1)).Magnitude <= v1338 and v1337 and v1337 or u930) * (0.75 + Random_new_ret:NextNumber() * 0.5);
                    local max3 = v1380.max;
                    local v1383;

                    if v1375 == 1 then
                        v1383 = max3.X;
                    elseif v1375 == 2 then
                        v1383 = max3.Y;
                    else
                        v1383 = max3.Z;
                    end;

                    if v1383 <= v1379 then
                        break;
                    end;

                    v1381[v1375] = v1379;
                    local v1384 = frame * Vector3.new(v1381[1], v1381[2], v1381[3]);
                    table.insert(u1233, v1384);
                    table.insert(u1234, "seg");
                end;
            end;
        end;

        if #u1233 < 2 and not u844.Indent then
            local v1385 = box.max - box.min;
            local v1386;

            if v1272 == 1 then
                v1386 = v1385.X;
            elseif v1272 == 2 then
                v1386 = v1385.Y;
            else
                v1386 = v1385.Z;
            end;

            local v1387 = box.max - box.min;
            local v1388;

            if v1273 == 1 then
                v1388 = v1387.X;
            elseif v1273 == 2 then
                v1388 = v1387.Y;
            else
                v1388 = v1387.Z;
            end;

            if u930 < math.max(v1386, v1388) then
                local max3 = box.max;
                local v1389;

                if v1272 == 1 then
                    v1389 = max3.X;
                elseif v1272 == 2 then
                    v1389 = max3.Y;
                else
                    v1389 = max3.Z;
                end;

                local min3 = box.min;
                local v1390;

                if v1272 == 1 then
                    v1390 = min3.X;
                elseif v1272 == 2 then
                    v1390 = min3.Y;
                else
                    v1390 = min3.Z;
                end;

                local math_ceil_ret3 = math.ceil((v1389 - v1390) / u930);
                local math_clamp_ret = math.clamp(math_ceil_ret3, 1, 16);
                local max4 = box.max;
                local v1391;

                if v1273 == 1 then
                    v1391 = max4.X;
                elseif v1273 == 2 then
                    v1391 = max4.Y;
                else
                    v1391 = max4.Z;
                end;

                local min4 = box.min;
                local v1392;

                if v1273 == 1 then
                    v1392 = min4.X;
                elseif v1273 == 2 then
                    v1392 = min4.Y;
                else
                    v1392 = min4.Z;
                end;

                local math_ceil_ret4 = math.ceil((v1391 - v1392) / u930);
                local math_clamp_ret2 = math.clamp(math_ceil_ret4, 1, 16);
                local v1393 = (box.min + box.max) / 2;

                for i = 0, math_clamp_ret - 1 do
                    local v1394 = i;

                    for i2 = 0, math_clamp_ret2 - 1 do
                        local v1395 = { v1393.X, v1393.Y, v1393.Z };
                        local min5 = box.min;
                        local v1396;

                        if v1272 == 1 then
                            v1396 = min5.X;
                        elseif v1272 == 2 then
                            v1396 = min5.Y;
                        else
                            v1396 = min5.Z;
                        end;

                        local v1397 = (v1394 + 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.7) / math_clamp_ret;
                        local max5 = box.max;
                        local v1398;

                        if v1272 == 1 then
                            v1398 = max5.X;
                        elseif v1272 == 2 then
                            v1398 = max5.Y;
                        else
                            v1398 = max5.Z;
                        end;

                        local min6 = box.min;
                        local v1399;

                        if v1272 == 1 then
                            v1399 = min6.X;
                        elseif v1272 == 2 then
                            v1399 = min6.Y;
                        else
                            v1399 = min6.Z;
                        end;

                        v1395[v1272] = v1396 + v1397 * (v1398 - v1399);
                        local min7 = box.min;
                        local v1400;

                        if v1273 == 1 then
                            v1400 = min7.X;
                        elseif v1273 == 2 then
                            v1400 = min7.Y;
                        else
                            v1400 = min7.Z;
                        end;

                        local v1401 = (i2 + 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.7) / math_clamp_ret2;
                        local max6 = box.max;
                        local v1402;

                        if v1273 == 1 then
                            v1402 = max6.X;
                        elseif v1273 == 2 then
                            v1402 = max6.Y;
                        else
                            v1402 = max6.Z;
                        end;

                        local min8 = box.min;
                        local v1403;

                        if v1273 == 1 then
                            v1403 = min8.X;
                        elseif v1273 == 2 then
                            v1403 = min8.Y;
                        else
                            v1403 = min8.Z;
                        end;

                        v1395[v1273] = v1400 + v1401 * (v1402 - v1403);
                        local v1404 = frame * Vector3.new(v1395[1], v1395[2], v1395[3]);
                        local v1405;

                        if free(v1404) then
                            table.insert(u1233, v1404);
                            table.insert(u1234, "fill");
                            v1405 = i2;
                        else
                            v1405 = i2;
                        end;
                    end;
                end;
            end;
        end;

        return u1233, u1234;
    end;

    local u1406 = {};
    local u1407 = {};
    local u1408 = {};
    local u1409 = { {}, {} };
    local v1410 = {};
    local v1411 = {};
    local u1412 = false;
    local u1413 = 0;
    local u1414 = false;
    local u1415 = {};

    local function job(u1416, u1417) -- Line: 3466
        -- upvalues: u1413 (ref), u1415 (copy)
        u1413 = u1413 + 1;
        task.spawn(function() -- Line: 3468
            -- upvalues: u1416 (copy), u1415 (ref), u1417 (copy), u1413 (ref)
            local os_clock_ret4 = os.clock();
            local success, result = pcall(u1416);

            if not success then
                warn("Shatter job: " .. tostring(result));
            end;

            local v1418 = { u1417 or "job", os.clock() - os_clock_ret4 };
            table.insert(u1415, v1418);
            u1413 = u1413 - 1;
        end);
    end;

    local v1419 = u891 - Depth * math.max(u844.MostLift, u844.MostRise);
    local math_min_ret3 = math.min(v1419, v898 - u844.PillarDepth);

    if u844.PillarLimit > 0 then
        math_min_ret3 = math.max(math_min_ret3, v898 - u844.PillarLimit);
    end;

    if u981 and u981.floorY then
        math_min_ret3 = math.min(math_min_ret3, u981.floorY);
    end;

    if v932 then
        local v1420 = 0;
        local v1421 = false;

        for i in v1024 do
            local v1422 = v936[i];

            if v1422 then
                local v1423 = i:IsA("Part") and i.Shape == Enum.PartType.Block;

                if not v1423 then
                    local v1424 = uprightAxis(u933[i]);
                    local v1425 = v1424 == 1 and 2 or 1;
                    local v1426 = v1424 == 3 and 2 or 3;
                    local max = v1422.max;
                    local v1427;

                    if v1425 == 1 then
                        v1427 = max.X;
                    elseif v1425 == 2 then
                        v1427 = max.Y;
                    else
                        v1427 = max.Z;
                    end;

                    local min = v1422.min;
                    local v1428;

                    if v1425 == 1 then
                        v1428 = min.X;
                    elseif v1425 == 2 then
                        v1428 = min.Y;
                    else
                        v1428 = min.Z;
                    end;

                    local max2 = v1422.max;
                    local v1429;

                    if v1426 == 1 then
                        v1429 = max2.X;
                    elseif v1426 == 2 then
                        v1429 = max2.Y;
                    else
                        v1429 = max2.Z;
                    end;

                    local min2 = v1422.min;
                    local v1430;

                    if v1426 == 1 then
                        v1430 = min2.X;
                    elseif v1426 == 2 then
                        v1430 = min2.Y;
                    else
                        v1430 = min2.Z;
                    end;

                    v1420 = v1420 + (v1427 - v1428) * (v1429 - v1430);
                end;
            end;

            if u934[i] and (i:IsA("UnionOperation") or i:IsA("MeshPart")) then
                if v1422 and touching(u934[i], v1422) then
                    v1420 = (1 / 0);
                else
                    v1421 = true;
                end;
            end;
        end;

        if not v1421 or math_min_ret2 * math_min_ret2 * 4 * u844.FirstWaveShapes < v1420 then
            v932 = false;
        end;
    end;

    local v1431 = v898 - 1;
    local v1432 = 0;

    for _, v in u892 do
        if v1024[v] and u934[v] then
            local u1433 = v1432 + 1;
            breathe();
            local os_clock_ret4 = os.clock();
            local v1434 = planCrust(v);
            local v1435 = u845;
            local os_clock_ret5 = os.clock();
            local u1436, u1437 = seedsOf(v1434);
            v846 = v846 + (os_clock_ret5 - os_clock_ret4 - (v1435 - u845));
            v847 = v847 + (os.clock() - os_clock_ret5 - (u845 - v1435));
            local u1438;

            if u844.SlowWarn <= 0 and #u1436 > 60 then
                v1432 = u1433;
                u1438 = v;
                local v1439 = {};

                for _, v2 in u1437 do
                    v1439[v2] = (v1439[v2] or 0) + 1;
                end;

                local v1440 = {};

                for i, v2 in v1439 do
                    table.insert(v1440, i .. " " .. v2);
                end;

                table.insert(v850, string.format("%s %s=%d(%s)", u1438.ClassName, u1438.Name, #u1436, table.concat(v1440, ",")));
            else
                v1432 = u1433;
                u1438 = v;
            end;

            for i, v2 in u1436 do
                u1436[i] = Vector3.new(v2.X, v1431, v2.Z);
            end;

            local v1441 = {
                { 1, v1434 }
            };

            if v932 then
                local v1442 = v936[u1438];

                if v1442 and touching(u934[u1438], v1442) then
                    if v1434.block and not v1434.cells then
                        local v1443 = {};
                        local v1444 = {};

                        for _, v2 in v1434.left do
                            local v1445 = intersectBox(v2, v1442);

                            if v1445 then
                                table.insert(v1443, v1445);
                            end;

                            for _, v3 in subtract(v2, v1442) do
                                table.insert(v1444, v3);
                            end;
                        end;

                        if #v1443 == 0 then
                            v1441 = {
                                { 2, v1434 }
                            };
                        elseif #v1444 > 0 then
                            local table_clone_ret2 = table.clone(v1434);
                            local table_clone_ret3 = table.clone(v1434);
                            table_clone_ret2.left = v1443;
                            table_clone_ret3.left = v1444;
                            v1411[u1438] = true;
                            v1441 = {
                                { 1, table_clone_ret2 },
                                { 2, table_clone_ret3 }
                            };
                        end;
                    end;
                else
                    v1441 = {
                        { 2, v1434 }
                    };
                end;
            end;

            for _, v2 in v1441 do
                local u1446 = v2[1];
                local u1447 = v2[2];

                local function shut() -- Line: 3561
                    -- upvalues: u1446 (copy), u1414 (ref), u1412 (ref)
                    if u1446 == 1 then
                        return u1414;
                    end;

                    return u1412;
                end;

                local function body() -- Line: 3567
                    -- upvalues: buildGeometry (copy), u1447 (copy), u1438 (copy), u1433 (copy), u1446 (copy), u1406 (copy), pillarOf (ref), math_min_ret3 (ref), breathe (copy), u1436 (copy), keepWhole (copy), oneCell (ref), u1414 (ref), u1412 (ref), u1437 (copy), nearest (copy), exposedIn (copy), fragmentSafely (ref), u31 (ref), boxBuried (copy), u1409 (copy), u1408 (copy)
                    local v1448 = buildGeometry(u1447);

                    if not v1448 then
                        return;
                    end;

                    local function v1457(p1449, p1450, p1451, p1452) -- Line: 3572
                        -- upvalues: u1438 (ref), u1433 (ref), u1446 (ref), u1406 (ref), pillarOf (ref), math_min_ret3 (ref)
                        local v1453 = u1438;

                        if not v1453:IsA("PartOperation") or v1453.UsePartColor then
                            if p1449:IsA("PartOperation") then
                                p1449.UsePartColor = true;
                            end;

                            p1449.Color = v1453.Color;
                            p1449.Material = v1453.Material;
                            p1449.MaterialVariant = v1453.MaterialVariant;
                        end;

                        local v1454 = {
                            Instance = p1449,
                            Order = u1433,
                            Sub = p1450,
                            Index = p1451 or 0,
                            Part = u1438
                        };
                        local v1455;

                        if p1451 then
                            v1455 = u1433 * 100000 + p1451;
                        else
                            v1455 = p1451;
                        end;

                        v1454.Group = v1455;
                        v1454.Thin = p1452;
                        v1454.Wave = u1446;
                        table.insert(u1406, v1454);
                        p1449.Archivable = true;
                        local v1456 = pillarOf(p1449, p1449.CFrame, math_min_ret3);

                        if v1456 then
                            table.insert(u1406, {
                                Pillar = true,
                                Instance = v1456,
                                Order = u1433,
                                Sub = p1450,
                                Index = p1451 or 0,
                                Part = u1438,
                                Mate = v1454,
                                Wave = u1446
                            });
                        end;
                    end;

                    for i, v3 in v1448 do
                        breathe();
                        local v1458 = nil;
                        local v1459;

                        if #u1436 >= 1 then
                            v1459 = keepWhole(u1436, v3.piece) or oneCell(u1436, v3.piece.ExtentsCFrame, v3.piece.ExtentsSize);
                        else
                            v1459 = false;
                        end;

                        if v1459 then
                            local v1460;

                            if u1446 == 1 then
                                v1460 = u1414;
                            else
                                v1460 = u1412;
                            end;

                            if v1460 or u1437[v1459] == "in" and (nearest(v3.piece) < u1447.dropAt and not exposedIn(u1447, u1436, v1459, v3.piece)) then
                                v3.piece:Destroy();
                            else
                                v1457(v3.piece, i, v1459, v3.thin);
                            end;
                        else
                            local v1461, v1462;

                            if #u1436 >= 2 then
                                local v1463, v1464 = fragmentSafely(v3.piece, u1436, v3.region, 0.3, true, u1447.cells and Vector3.new(0, 1, 0) or nil);

                                if v1464 > 0 then
                                    local string_format_ret = string.format("dropped %d broken fragments of %s", v1464, u1438:GetFullName());
                                    local v1465 = u1438:GetFullName() .. "|" .. string_format_ret:gsub("%d", ""):sub(1, 12);

                                    if not u31[v1465] then
                                        u31[v1465] = true;
                                        warn("Shatter: " .. string_format_ret);
                                    end;
                                end;

                                if v1463 and #v1463 >= 1 then
                                    v1461 = i;
                                    v1462 = v3;
                                    v1458 = {};

                                    for i2, v4 in v1463 do
                                        if u1437[v4.Index or 0] == "in" and (nearest(v4.Instance) < u1447.dropAt and not exposedIn(u1447, u1436, v4.Index, v4.Instance)) then
                                            v4.Instance:Destroy();
                                        else
                                            table.insert(v1458, v4);
                                        end;

                                        if i2 % 8 == 0 then
                                            breathe();
                                        end;
                                    end;
                                else
                                    v1461 = i;
                                    v1462 = v3;

                                    for _, v4 in v1463 or {} do
                                        v4.Instance:Destroy();
                                    end;
                                end;
                            else
                                v1461 = i;
                                v1462 = v3;
                            end;

                            local v1466;

                            if u1446 == 1 then
                                v1466 = u1414;
                            else
                                v1466 = u1412;
                            end;

                            if v1466 then
                                v1462.piece:Destroy();

                                for _, v4 in v1458 or {} do
                                    v4.Instance:Destroy();
                                end;
                            elseif v1458 then
                                v1462.piece:Destroy();

                                for i2, v4 in v1458 do
                                    local v1467;

                                    if u1446 == 1 then
                                        v1467 = u1414;
                                    else
                                        v1467 = u1412;
                                    end;

                                    if v1467 then
                                        v4.Instance:Destroy();
                                    else
                                        v1457(v4.Instance, v1461, v4.Index, v1462.thin);

                                        if i2 % 8 == 0 then
                                            breathe();
                                        end;
                                    end;
                                end;
                            elseif nearest(v1462.piece) < u1447.dropAt and boxBuried(u1447, v1462.box) then
                                v1462.piece:Destroy();
                            else
                                v1457(v1462.piece, v1461, nil, v1462.thin);
                            end;
                        end;
                    end;

                    local v1468;

                    if u1446 == 1 then
                        v1468 = u1414;
                    else
                        v1468 = u1412;
                    end;

                    if not v1468 then
                        u1409[u1446][u1438] = true;
                        u1408[u1438] = true;
                    end;
                end;

                if u1446 == 1 then
                    local u1469 = u1438.Name .. (u1447.cells and "*" or "");
                    u1413 = u1413 + 1;
                    task.spawn(function() -- Line: 3468
                        -- upvalues: body (copy), u1415 (copy), u1469 (copy), u1413 (ref)
                        local os_clock_ret6 = os.clock();
                        local success, result = pcall(body);

                        if not success then
                            warn("Shatter job: " .. tostring(result));
                        end;

                        local v1470 = { u1469 or "job", os.clock() - os_clock_ret6 };
                        table.insert(u1415, v1470);
                        u1413 = u1413 - 1;
                    end);
                else
                    table.insert(v1410, { body, u1438.Name .. (u1447.cells and "*" or "") .. "+" });
                end;
            end;
        end;
    end;

    local v1471 = u844.MaxPieces - u28;
    local v1472 = {};
    local Vector3_new_ret5 = Vector3.new(Position.X, v898, Position.Z);

    if u981 and u844.Reshatter then
        local v1473 = Radius * u844.Rim + u929;
        local v1474 = Radius * u844.Rim;
        local v1475 = {};

        for i in u981.pieces do
            local v1476 = u27[i];
            local v1477;

            if v1476 then
                v1477 = (((v1476.rest * v1476.offset).Position - Vector3_new_ret5) * Vector3.new(1, 0, 1)).Magnitude;
            else
                v1477 = v1476;
            end;

            if v1476 and (not v1476.pillar and v1477 < v1474) then
                local v1478 = v1476.group or i;

                if not v1475[v1478] then
                    v1475[v1478] = true;

                    for _, v in type(v1478) == "table" and (v1478.members or { v1478 }) or { v1478 } do
                        local v1479 = u27[v];

                        if v1479 and v.Parent then
                            v1479.prev = v1479.goal;
                            v1479.goal = v1479.rest;
                            table.insert(v1472, { v, v1477 });
                        end;
                    end;
                end;
            end;
        end;

        local v1480 = {};

        for i, v in v1021 do
            local v1481 = u27[i];
            local v1482;

            if v1481 and v1481.pillar then
                v1482 = v1481.mate or i;
            else
                v1482 = i;
            end;

            if v1482 and (u27[v1482] and not u27[v1482].pillar) then
                local v1483 = v1480[v1482] or {};

                for _, v2 in v do
                    table.insert(v1483, v2);
                end;

                v1480[v1482] = v1483;
            end;
        end;

        for i in u981.pieces do
            local v1484 = u27[i];

            if v1484 and not (v1484.pillar or (v1480[i] or (((v1484.goal * v1484.offset).Position - Vector3_new_ret5) * Vector3.new(1, 0, 1)).Magnitude >= v1473 + v1484.size.Magnitude / 2)) then
                v1480[i] = {};
            end;
        end;

        for i, v in v1480 do
            local u1485 = u27[i];
            local v1486;

            if u1485 then
                v1486 = ((u1485.goal * u1485.offset).Position - Vector3_new_ret5) * Vector3.new(1, 0, 1);
            else
                v1486 = u1485;
            end;

            if v1486 then
                v1486 = v1486.Magnitude < Radius * u844.Rim + u1485.size.Magnitude / 2;
            end;

            local u1487 = {};
            local u1488;

            if u1485 then
                local v1489 = u1485.goal * u1485.rest:Inverse();
                local v1490 = v1489:Inverse();
                local Y = (u1485.rest * u1485.offset).Y;
                u1488 = i;
                local v1491 = {};

                for _, v2 in v do
                    table.insert(v1491, v2);
                end;

                local v1492 = u1485.goal * u1485.offset;
                local v1493 = uprightAxis(v1492);
                local v1494 = v1493 == 1 and 2 or 1;
                local v1495 = v1493 == 3 and 2 or 3;
                local size = u1485.size;
                local v1496;

                if v1494 == 1 then
                    v1496 = size.X;
                elseif v1494 == 2 then
                    v1496 = size.Y;
                else
                    v1496 = size.Z;
                end;

                local math_floor_ret = math.floor(v1496 / u929);
                local math_min_ret4 = math.min(12, math_floor_ret);
                local size2 = u1485.size;
                local v1497;

                if v1495 == 1 then
                    v1497 = size2.X;
                elseif v1495 == 2 then
                    v1497 = size2.Y;
                else
                    v1497 = size2.Z;
                end;

                local math_floor_ret2 = math.floor(v1497 / u929);
                local math_min_ret5 = math.min(12, math_floor_ret2);

                for i2 = 1, math_min_ret4 do
                    local v1498 = i2;

                    for i3 = 1, math_min_ret5 do
                        local v1499 = {
                            0,
                            0,
                            0,
                            [v1494] = ((v1498 - 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.7) / math_min_ret4 - 0.5) * comp(u1485.size, v1494),
                            [v1495] = ((i3 - 0.5 + (Random_new_ret:NextNumber() - 0.5) * 0.7) / math_min_ret5 - 0.5) * comp(u1485.size, v1495)
                        };
                        local v1500 = v1492 * Vector3.new(v1499[1], v1499[2], v1499[3]);
                        local v1501;

                        if ((v1500 - Vector3_new_ret5) * Vector3.new(1, 0, 1)).Magnitude <= v1473 then
                            local v1502 = v1490 * v1500;
                            v1501 = i3;
                            local v1503 = false;

                            for _, v2 in v1491 do
                                if ((v2 - v1502) * Vector3.new(1, 0, 1)).Magnitude < u929 * 0.6 then
                                    v1503 = true;
                                    break;
                                end;
                            end;

                            if not v1503 then
                                table.insert(v1491, v1502);
                            end;
                        else
                            v1501 = i3;
                        end;
                    end;
                end;

                for _, v2 in v1491 do
                    local v1504 = v1489 * Vector3.new(v2.X, Y, v2.Z);
                    table.insert(u1487, v1504);
                end;
            else
                u1488 = i;
            end;

            local v1505;

            if u1485 then
                v1505 = math.max(u1485.size.X, u1485.size.Z) <= u929 * u844.SplitAbove;
            else
                v1505 = u1485;
            end;

            if not (not u1485 or (v1505 or (#u1487 < 2 or not v1486 and #u1487 > v1471)) or oneCell(u1487, u1485.goal * u1485.offset, u1485.size)) then
                v1471 = v1471 - #u1487;

                if u1485.tween then
                    u1485.tween:Cancel();
                    u1485.tween = nil;
                end;

                u1488.CFrame = u1485.goal;

                local function u1510() -- Line: 3749
                    -- upvalues: boundsIn (ref), u1488 (copy), u1485 (copy), u618 (ref), fragmentSafely (ref), u1487 (copy), u1414 (ref), u1407 (copy)
                    local v1506 = boundsIn(CFrame.identity, u1488.ExtentsCFrame, u1488.ExtentsSize);
                    u1488.Archivable = true;
                    local v1507;

                    if u1488:IsA("PartOperation") and u1485.source ~= nil then
                        local source = u1485.source;
                        local v1508 = source:IsA("PartOperation");

                        if v1508 then
                            if source.UsePartColor or source.Material == Enum.Material.Grass then
                                v1508 = u618[source] == false;
                            else
                                v1508 = false;
                            end;
                        end;

                        if v1508 then
                            v1507 = (u1485.goal * u1485.rest:Inverse()).UpVector or nil;
                        else
                            v1507 = nil;
                        end;
                    else
                        v1507 = nil;
                    end;

                    local v1509, _ = fragmentSafely(u1488, u1487, v1506, 0.5, nil, v1507);
                    u1488.Archivable = false;

                    if v1509 and (#v1509 >= 2 and not u1414) then
                        u1407[u1488] = v1509;

                        return;
                    end;

                    for _, v2 in v1509 or {} do
                        v2.Instance:Destroy();
                    end;
                end;

                local u1511 = "refrag " .. (u1485.source and u1485.source.Name or "?");
                u1413 = u1413 + 1;
                task.spawn(function() -- Line: 3468
                    -- upvalues: u1510 (copy), u1415 (copy), u1511 (copy), u1413 (ref)
                    local os_clock_ret4 = os.clock();
                    local success, result = pcall(u1510);

                    if not success then
                        warn("Shatter job: " .. tostring(result));
                    end;

                    local v1512 = { u1511 or "job", os.clock() - os_clock_ret4 };
                    table.insert(u1415, v1512);
                    u1413 = u1413 - 1;
                end);
            end;
        end;
    end;

    local os_clock_ret4 = os.clock();
    local os_clock_ret5 = os.clock();

    while u1413 > 0 and os.clock() - os_clock_ret5 < u844.JobTimeout do
        task.wait();
    end;

    local os_clock_ret6 = os.clock();
    local v1513 = #v1410 > 0 and 2 or 1;
    local v1514 = os_clock_ret6;
    local v1515 = true;
    local v1516 = {};
    local u1517 = nil;
    local v1518 = {};

    for i = 1, v1513 do
        local v1519;

        if i == 2 then
            v1519 = i;

            for _, v in v1410 do
                local u1520 = v[1];
                local u1521 = v[2];
                u1413 = u1413 + 1;
                task.spawn(function() -- Line: 3468
                    -- upvalues: u1520 (copy), u1415 (copy), u1521 (copy), u1413 (ref)
                    local os_clock_ret7 = os.clock();
                    local success, result = pcall(u1520);

                    if not success then
                        warn("Shatter job: " .. tostring(result));
                    end;

                    local v1522 = { u1521 or "job", os.clock() - os_clock_ret7 };
                    table.insert(u1415, v1522);
                    u1413 = u1413 - 1;
                end);
            end;

            while u1413 > 0 and os.clock() - os_clock_ret5 < u844.JobTimeout do
                task.wait();
            end;

            for i2 in v1411 do
                if not u1409[1][i2] then
                    u1409[2][i2] = nil;
                end;
            end;

            if u981 then
                u981.token = u981.token + 1;

                if u981.healing then
                    u981.healing = false;

                    for i2 in u981.pieces do
                        local v1523 = u27[i2];

                        if v1523 then
                            if v1523.tween then
                                v1523.tween:Cancel();
                            end;

                            v1523.tween = TweenService:Create(i2, TweenInfo.new(0.15), {
                                CFrame = v1523.goal
                            });
                            v1523.tween:Play();
                        end;
                    end;
                end;
            end;
        else
            v1519 = i;
        end;

        local v1524 = false;

        for _, v in u1406 do
            if v.Wave == v1519 then
                v1524 = true;
                break;
            end;
        end;

        if v1519 >= v1513 or (v1524 or (next(u1407) ~= nil or u981)) then
            if v1519 == v1513 and (#u1406 == 0 and (next(u1407) == nil and not u981)) then
                return nil;
            end;

            if not u981 then
                u981 = {
                    count = 0,
                    expires = 0,
                    token = 0,
                    folder = Instance.new("Model"),
                    holes = {},
                    craters = {},
                    pieces = {},
                    born = os.clock(),
                    closes = os.clock() + u844.Life * u844.MaxAge
                };
                u981.folder.Name = "GroundShatter";

                if u1.KeepDrawn then
                    local Highlight = Instance.new("Highlight");
                    Highlight.Name = "KeepDrawn";
                    Highlight.Enabled = false;
                    Highlight.Parent = u981.folder;
                end;

                table.insert(u16, u981);

                if v1519 < v1513 then
                    RaycastParams_new_ret2:AddToFilter(u981.folder);
                end;
            end;

            if v1515 then
                table.insert(u981.craters, v924);
                u981.space = u981.space or u842.WallSpace;
                u981.floorY = math.min(u981.floorY or math_min_ret3, math_min_ret3);
            end;

            local expires = u981.expires;
            local v1525 = os.clock() + u844.Life;
            local math_max_ret5 = math.max(expires, v1525);
            u981.expires = math.min(math_max_ret5, u981.closes or (1 / 0));
            u981.healTime = u844.HealTime;
            u981.life = u844.Life;
            u981.lastHit = os.clock();
            local u1526 = u981;

            if not u1526.watching then
                u1526.watching = true;
                task.spawn(function() -- Line: 2026
                    -- upvalues: u1526 (copy), u1 (ref), u28 (ref), u805 (ref)
                    while not u1526.dead do
                        local expires2 = u1526.expires;

                        if u1526.lastHit and u1526.life then
                            local lastHit = u1526.lastHit;
                            local life = u1526.life;
                            local Budget = u1.Budget;
                            local v1527 = u28 <= Budget * 0.5 and 1 or math.clamp(1 - (u28 - Budget * 0.5) / (Budget * 0.5) * (1 - u1.MinLifeShare), u1.MinLifeShare, 1);
                            expires2 = math.min(expires2, lastHit + life * v1527);
                        end;

                        local v1528 = expires2 - os.clock();

                        if u1526.parked then
                            task.wait(0.25);
                        elseif v1528 > 0 then
                            task.wait((math.min(v1528, 0.5)));
                        elseif u805(u1526) then
                            break;
                        end;
                    end;
                end);
            end;

            u981.token = u981.token + 1;

            if u981.healing then
                u981.healing = false;

                for i2 in u981.pieces do
                    local v1529 = u27[i2];

                    if v1529 then
                        if v1529.tween then
                            v1529.tween:Cancel();
                        end;

                        v1529.tween = TweenService:Create(i2, TweenInfo.new(0.15), {
                            CFrame = v1529.goal
                        });
                        v1529.tween:Play();
                    end;
                end;
            end;

            local table_clone_ret2 = table.clone(u892);
            table.sort(table_clone_ret2, function(p1530, p1531) -- Line: 3862
                -- upvalues: u899 (copy)
                return u899[p1530] > u899[p1531];
            end);
            local v1532 = {};

            for i2, v in table_clone_ret2 do
                v1532[v] = i2 - 1;
            end;

            local v1533 = {};
            local v1534 = {};
            local v1535 = {};

            for i2, v in u892 do
                if i2 % 24 == 0 then
                    breathe();
                end;

                local v1536 = v1519 == 1 and v1411[v] and v936[v] or u934[v];
                local v1537;

                if v1536 and not v1024[v] then
                    local v1538 = u901[v];
                    v1537 = v;
                    local v1539 = false;

                    for i3 in v1024 do
                        if i3 ~= v1537 and math.abs(u899[i3] - u899[v1537]) <= u844.NearLayer then
                            local v1540 = u901[i3];

                            if v1540 and (v1540.max.X > v1538.min.X and (v1540.min.X < v1538.max.X and (v1540.max.Z > v1538.min.Z and v1540.min.Z < v1538.max.Z))) then
                                v1539 = true;
                                break;
                            end;
                        end;
                    end;

                    if not v1539 then
                        v1536 = v935[v1537];
                        v1533[v1537] = true;
                    end;
                else
                    v1537 = v;
                end;

                if v1536 then
                    local v1541;

                    if isBlock(v1537) then
                        local _ = v1537.CFrame;
                        v1541 = v1537.Size;
                    else
                        local _ = v1537.ExtentsCFrame;
                        v1541 = v1537.ExtentsSize;
                    end;

                    v1536 = deepen(v1536, u933[v1537], v1541, v1532[v1537] * u844.FloorStep);
                end;

                if v1536 and (v1537.Parent and (u1409[v1519][v1537] or v1515 and not v1024[v1537])) then
                    local v1542 = u17[v1537] or {};
                    local v1543 = false;

                    for _, v2 in v1542 do
                        if within(v1536, v2.box, 0.01) then
                            v1543 = true;
                            break;
                        end;
                    end;

                    if not v1543 then
                        local v1544 = {
                            box = v1536,
                            frame = centreOf(u933[v1537], v1536),
                            size = v1536.max - v1536.min
                        };
                        u17[v1537] = v1542;
                        table.insert(v1542, v1544);
                        table.insert(u981.holes, {
                            part = v1537,
                            entry = v1544
                        });
                        v1535[v1537] = { v1544 };
                        table.insert(v1534, v1537);
                    end;
                end;
            end;

            local v1545, v1546 = planAll(v1534, v1535, breathe);
            os_clock_ret6 = os.clock();

            if v1519 < v1513 then
                for _, v in v1410 do
                    local u1547 = v[1];
                    local u1548 = v[2];
                    u1413 = u1413 + 1;
                    task.spawn(function() -- Line: 3468
                        -- upvalues: u1547 (copy), u1415 (copy), u1548 (copy), u1413 (ref)
                        local os_clock_ret7 = os.clock();
                        local success, result = pcall(u1547);

                        if not success then
                            warn("Shatter job: " .. tostring(result));
                        end;

                        local v1549 = { u1548 or "job", os.clock() - os_clock_ret7 };
                        table.insert(u1415, v1549);
                        u1413 = u1413 - 1;
                    end);
                end;

                table.clear(v1410);
            end;

            for i2 in v1546 do
                local v1550 = v1535[i2] and v1535[i2][1];
                local v1551 = u17[i2];
                local v1552;

                if v1551 then
                    v1552 = table.find(v1551, v1550);
                else
                    v1552 = v1551;
                end;

                if v1552 then
                    table.remove(v1551, v1552);
                end;

                if v1551 and (#v1551 == 0 and not u18[i2]) then
                    u17[i2] = nil;
                end;

                for i3 = #u981.holes, 1, -1 do
                    local v1553;

                    if u981.holes[i3].entry == v1550 then
                        table.remove(u981.holes, i3);
                        v1553 = i3;
                    else
                        v1553 = i3;
                    end;
                end;
            end;

            local v1554 = {};

            for _, v in v1534 do
                if not v1546[v] and v1535[v] then
                    table.insert(v1554, v1535[v][1]);
                end;
            end;

            local v1555;

            if #v1554 > 0 then
                v1555 = u891;

                for _, v in v1554 do
                    local Y = boundsIn(CFrame.identity, v.frame, v.size).min.Y;
                    u891 = math.min(u891, Y);
                end;

                for _, v in ghostsIn(v865) do
                    local Parent = v.Parent;

                    if Parent then
                        local ExtentsCFrame = v.ExtentsCFrame;
                        local ExtentsSize = v.ExtentsSize;
                        local _, _, _, _, _, _, v1556, v1557, v1558 = ExtentsCFrame:GetComponents();
                        Parent = ExtentsCFrame.Y + (math.abs(v1556) * ExtentsSize.X + math.abs(v1557) * ExtentsSize.Y + math.abs(v1558) * ExtentsSize.Z) / 2;
                    end;

                    local v1559;

                    if Parent then
                        v1559 = boundsIn(CFrame.identity, v.ExtentsCFrame, v.ExtentsSize).min.Y;
                    else
                        v1559 = Parent;
                    end;

                    if Parent and (u891 + 0.01 < Parent and (Parent <= v898 + u844.FloorSlack and v1559 < v898 - 0.5)) then
                        local v1560, v1561 = frameOf(v);
                        local v1562 = slabHole(v1560, v1561, u923, Vector3_new_ret2);

                        if v1562 then
                            local v1563, v1564 = flatAxes(v1560);
                            local v1565 = uprightAxis(v1560);
                            local v1566 = v;
                            local v1567 = (1 / 0);
                            local v1568 = (-1 / 0);
                            local v1569 = (1 / 0);
                            local v1570 = (-1 / 0);

                            for _, v2 in v1554 do
                                local v1571 = boundsIn(v1560, v2.frame, v2.size);
                                local v1572 = comp(v1571.min, v1563);
                                v1569 = math.min(v1569, v1572);
                                local v1573 = comp(v1571.max, v1563);
                                v1570 = math.max(v1570, v1573);
                                local v1574 = comp(v1571.min, v1564);
                                v1567 = math.min(v1567, v1574);
                                local v1575 = comp(v1571.max, v1564);
                                v1568 = math.max(v1568, v1575);
                            end;

                            local v1576 = comp(v1562.min, v1563);
                            local math_max_ret6 = math.max(v1569, v1576);
                            local v1577 = comp(v1562.max, v1563);
                            local math_min_ret4 = math.min(v1570, v1577);
                            local v1578 = comp(v1562.min, v1564);
                            local math_max_ret7 = math.max(v1567, v1578);
                            local v1579 = comp(v1562.max, v1564);
                            local math_min_ret5 = math.min(v1568, v1579);

                            if math_max_ret6 < math_min_ret4 and math_max_ret7 < math_min_ret5 then
                                local v1580 = comp(v1560:VectorToWorldSpace(u15[v1565]), 2) >= 0 and 1 or -1;
                                local v1581 = (u891 - v1560.Y) * v1580;
                                local v1582 = { 0, 0, 0 };
                                local v1583 = { 0, 0, 0 };
                                v1582[v1563] = math_max_ret6;
                                v1583[v1563] = math_min_ret4;
                                v1582[v1564] = math_max_ret7;
                                v1583[v1564] = math_min_ret5;

                                if v1580 > 0 then
                                    local v1584 = comp(v1561, v1565) / 2;
                                    v1582[v1565] = v1581;
                                    v1583[v1565] = v1584;
                                else
                                    v1582[v1565] = -comp(v1561, v1565) / 2;
                                    v1583[v1565] = v1581;
                                end;

                                local v1585 = clip({
                                    min = Vector3.new(v1582[1], v1582[2], v1582[3]),
                                    max = Vector3.new(v1583[1], v1583[2], v1583[3])
                                }, v1561);
                                local v1586 = {};

                                for _, v2 in u981.holes do
                                    if v2.part == v1566 then
                                        v1586[v2.entry] = true;
                                    end;
                                end;

                                local v1587 = u17[v1566] or {};
                                local v1588 = v1585 == nil;

                                for _, v2 in v1587 do
                                    if v1588 then
                                        break;
                                    end;

                                    if v1586[v2] == true then
                                        v1588 = within(v1585, v2.box, 0.01);
                                    else
                                        v1588 = false;
                                    end;
                                end;

                                if not v1588 then
                                    u21[v1566] = true;
                                    local v1589 = {
                                        box = v1585,
                                        frame = centreOf(v1560, v1585),
                                        size = v1585.max - v1585.min
                                    };
                                    u17[v1566] = v1587;
                                    table.insert(v1587, v1589);
                                    table.insert(u981.holes, {
                                        part = v1566,
                                        entry = v1589
                                    });
                                    local v1590 = planBlock(v1566, { v1589 });
                                    table.insert(v1545, v1590);
                                end;
                            end;
                        end;
                    end;
                end;
            else
                v1555 = u891;
            end;

            for i2 = #u1406, 1, -1 do
                local v1591 = u1406[i2];
                local v1592;

                if v1591.Wave == v1519 and (v1546[v1591.Part] or not u1409[v1519][v1591.Part]) then
                    v1591.Instance:Destroy();
                    table.remove(u1406, i2);
                    v1592 = i2;
                else
                    v1592 = i2;
                end;
            end;

            local v1593 = {};

            for _, v in u1406 do
                if v.Wave == v1519 then
                    table.insert(v1593, v);
                end;
            end;

            local Vector3_new_ret6 = Vector3.new(Position.X, v898, Position.Z);
            local u1594 = {};

            local function farCorners(p1595, p1596) -- Line: 4022
                local v1597 = {};

                for _, v in { -0.5, 0.5 } do
                    local v1598 = v;

                    for _, v2 in { -0.5, 0.5 } do
                        local v1599 = v2;

                        for _, v3 in { -0.5, 0.5 } do
                            local v1600 = p1595 * Vector3.new(v1598 * p1596.X, v1599 * p1596.Y, v3 * p1596.Z);
                            table.insert(v1597, v1600);
                        end;
                    end;
                end;

                return v1597;
            end;

            local RaycastParams_new_ret4 = RaycastParams.new();
            RaycastParams_new_ret4.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret4.FilterDescendantsInstances = u894;

            local function underBlocker(p1601, p1602) -- Line: 4036
                -- upvalues: u894 (copy), boundsIn (ref), u901 (copy), corners (ref), RaycastParams_new_ret4 (copy)
                if #u894 == 0 then
                    return false;
                end;

                local v1603 = boundsIn(CFrame.identity, p1601, p1602);
                local v1604 = false;

                for _, v in u894 do
                    local v1605 = u901[v];

                    if v1605.max.X > v1603.min.X and (v1605.min.X < v1603.max.X and (v1605.max.Z > v1603.min.Z and v1605.min.Z < v1603.max.Z)) then
                        v1604 = true;
                        break;
                    end;
                end;

                if not v1604 then
                    return false;
                end;

                local v1606 = { p1601.Position };

                for _, v in corners({
                    ExtentsCFrame = p1601,
                    ExtentsSize = p1602
                }) do
                    table.insert(v1606, p1601.Position:Lerp(v, 0.9));
                end;

                for _, v in v1606 do
                    local v1607 = workspace:Raycast(Vector3.new(v.X, v1603.max.Y + 30, v.Z), Vector3.new(0, -60, 0), RaycastParams_new_ret4);

                    if v1607 and v1607.Position.Y > v1603.max.Y - 0.05 then
                        return true;
                    end;
                end;

                return false;
            end;

            local function noRise(u1608, u1609, u1610, u1611, p1612) -- Line: 4064
                local function v1616(p1613) -- Line: 4065
                    -- upvalues: u1609 (copy), u1610 (copy), u1611 (copy), u1608 (copy)
                    local v1614 = u1609;
                    local v1615 = CFrame.new(v1614 + Vector3.new(0, 1, 0) * (u1610 * p1613)) * CFrame.identity:Lerp(u1611, p1613) * CFrame.new(-v1614);

                    for _, v in u1608 do
                        if (v1615 * v).Y > v.Y + 0.02 then
                            return false;
                        end;
                    end;

                    return true;
                end;

                if v1616(p1612) then
                    return p1612;
                end;

                local v1617 = 0;

                for i2 = 1, 7 do
                    local v1618 = (v1617 + p1612) / 2;
                    local v1619;

                    if v1616(v1618) then
                        v1617 = v1618;
                        v1619 = i2;
                    else
                        p1612 = v1618;
                        v1619 = i2;
                    end;
                end;

                return v1617;
            end;

            if v1515 then
                for _, v in v1472 do
                    if u27[v[1]] and v[1].Parent then
                        table.insert(u1594, v);
                    end;
                end;

                for i2, v in u1407 do
                    local v1620 = u27[i2];

                    if v1620 and i2.Parent then
                        local v1621 = v1620.rest * v1620.goal:Inverse();
                        local mate = v1620.mate;
                        local v1622 = i2;

                        for _, v2 in v do
                            local Instance2 = v2.Instance;
                            Instance2.Anchored = true;
                            Instance2.Color = v1622.Color;
                            Instance2.Material = v1622.Material;
                            Instance2.MaterialVariant = v1622.MaterialVariant;
                            Instance2.Transparency = v1622.Transparency;
                            Instance2.CanCollide = v1622.CanCollide;
                            Instance2.CanQuery = true;
                            Instance2.CanTouch = false;
                            Instance2.CastShadow = v1622.CastShadow;
                            local CFrame2 = Instance2.CFrame;
                            local v1623 = v1621 * CFrame2;
                            local v1624 = v1620.floorY and math.min(v1620.floorY, u981.floorY or v1620.floorY);
                            local v1625;

                            if v1624 then
                                v1625 = pillarOf(Instance2, v1623, v1624);
                            else
                                v1625 = v1624;
                            end;

                            Instance2.Archivable = false;
                            register(Instance2, u981, v1623, CFrame2, v1620.crust, nil, v1620.source);
                            local v1626 = u27[Instance2];
                            v1626.floorY = v1624;

                            if v1620.prev then
                                v1626.prev = v1620.prev * v1620.rest:Inverse() * v1623;
                                table.insert(v1472, { Instance2, (((v1623 * v1626.offset).Position - Vector3_new_ret6) * Vector3.new(1, 0, 1)).Magnitude });
                            end;

                            Instance2.Parent = u981.folder;

                            if v1625 then
                                local v1627 = bottomDrop((v1626.prev or CFrame2) * v1623:Inverse(), {
                                    { v1623 * v1626.offset, v1626.size }
                                });
                                v1625.Archivable = false;
                                local CFrame3 = v1625.CFrame;
                                local v1628 = CFrame.new(0, v1627, 0) * CFrame3;
                                v1625.CFrame = v1628;
                                register(v1625, u981, CFrame3, v1628, v1620.crust, nil, v1620.source);
                                local v1629 = u27[v1625];
                                v1629.floorY = v1624;
                                v1629.pillar = true;
                                v1629.mate = Instance2;
                                v1626.mate = v1625;
                                local v1630 = {
                                    members = { Instance2, v1625 }
                                };
                                v1626.group = v1630;
                                v1629.group = v1630;
                                v1625.Parent = u981.folder;
                            end;
                        end;

                        unregister(v1622);
                        v1622:Destroy();

                        if mate and u27[mate] then
                            unregister(mate);
                            mate:Destroy();
                        end;
                    else
                        for _, v2 in v do
                            v2.Instance:Destroy();
                        end;
                    end;
                end;

                local v1631 = {};
                local v1632 = {};

                for i2 in u981.pieces do
                    local v1633 = u27[i2];

                    if v1633 then
                        local Position2 = (v1633.goal * v1633.offset).Position;

                        if ((Position2 - Vector3_new_ret6) * Vector3.new(1, 0, 1)).Magnitude < Radius * u844.Rim + v1633.size.Magnitude / 2 then
                            local v1634 = v1633.group or i2;

                            if not v1631[v1634] then
                                v1631[v1634] = true;
                                table.insert(v1632, { v1634, Position2 });
                            end;
                        end;
                    end;
                end;

                table.sort(v1632, function(p1635, p1636) -- Line: 4169
                    if math.abs(p1635[2].X - p1636[2].X) > 0.001 then
                        return p1635[2].X < p1636[2].X;
                    end;

                    return p1635[2].Z < p1636[2].Z;
                end);

                for _, v in v1632 do
                    breathe();
                    local v1637 = v[1];
                    local v1638 = {};

                    if type(v1637) == "table" then
                        for _, v2 in v1637.members do
                            if u27[v2] and v2.Parent then
                                table.insert(v1638, v2);
                            end;
                        end;
                    else
                        v1638[1] = v1637;
                    end;

                    if #v1638 > 0 then
                        local v1639 = {};
                        local v1640 = {};

                        for _, v2 in v1638 do
                            local v1641 = u27[v2];

                            if not v1641.pillar then
                                table.insert(v1639, v2);
                                table.insert(v1640, { v1641.goal * v1641.offset, v1641.size });
                            end;
                        end;

                        local v1642 = #v1639 > 0 and v1639 and v1639 or v1638;
                        local table_clone_ret3 = table.clone(v1640);

                        if #table_clone_ret3 == 0 then
                            for _, v2 in v1638 do
                                local v1643 = u27[v2];
                                table.insert(table_clone_ret3, { v1643.goal * v1643.offset, v1643.size });
                            end;
                        end;

                        local v1644 = u27[v1642[1]];
                        local v1645 = table_clone_ret3[1][1];
                        local v1646 = table_clone_ret3[1][2];

                        if #table_clone_ret3 > 1 then
                            v1645, v1646 = spanOf(table_clone_ret3);
                        end;

                        local u1647, u1648, u1649, v1650 = displacement(u844, Random_new_ret, v1645, v1646, Vector3_new_ret6, Radius, (math.max(v1644.crust, Depth)));

                        if v1650 < u844.Rim then
                            for _, v2 in v1638 do
                                u27[v2].crust = math.max(u27[v2].crust, Depth);
                            end;

                            local u1651, u1652 = settleAll(u844, v1642, u1647, u1648, u1649);
                            local u1653 = {};

                            local function shrink(p1654) -- Line: 4219
                                if p1654(1) then
                                    return 1;
                                end;

                                local v1655 = 0;
                                local v1656 = 1;

                                for i2 = 1, 7 do
                                    local v1657 = (v1655 + v1656) / 2;
                                    local v1658;

                                    if p1654(v1657) then
                                        v1655 = v1657;
                                        v1658 = i2;
                                    else
                                        v1656 = v1657;
                                        v1658 = i2;
                                    end;
                                end;

                                return v1655;
                            end;

                            local u1659 = 1;

                            local function v1661(p1660) -- Line: 4216
                                -- upvalues: u1647 (copy), u1648 (copy), u1651 (copy), u1649 (copy), u1652 (copy)
                                return CFrame.new(u1647 + Vector3.new(0, 1, 0) * (u1648 * u1651 * p1660)) * CFrame.identity:Lerp(u1649, u1652 * p1660) * CFrame.new(-u1647);
                            end;

                            for _, v2 in farCorners(v1645, v1646) do
                                if u925 < ((v2 - Vector3_new_ret6) * Vector3.new(1, 0, 1)).Magnitude then
                                    table.insert(u1653, v2);
                                end;
                            end;

                            if #u1653 > 0 then
                                u1659 = shrink(function(p1662) -- Line: 4242
                                    -- upvalues: u1647 (copy), u1648 (copy), u1651 (copy), u1649 (copy), u1652 (copy), u1653 (copy), u844 (copy)
                                    local v1663 = CFrame.new(u1647 + Vector3.new(0, 1, 0) * (u1648 * u1651 * p1662)) * CFrame.identity:Lerp(u1649, u1652 * p1662) * CFrame.new(-u1647);

                                    for _, v2 in u1653 do
                                        if (v1663 * v2).Y < v2.Y - u844.EdgeFlush then
                                            return false;
                                        end;
                                    end;

                                    return true;
                                end);
                            end;

                            if underBlocker(v1645, v1646) then
                                local u1664 = farCorners(v1645, v1646);
                                u1659 = u1659 * shrink(function(p1665) -- Line: 4255
                                    -- upvalues: u1659 (copy), u1647 (copy), u1648 (copy), u1651 (copy), u1649 (copy), u1652 (copy), u1664 (copy)
                                    local v1666 = u1659 * p1665;
                                    local v1667 = CFrame.new(u1647 + Vector3.new(0, 1, 0) * (u1648 * u1651 * v1666)) * CFrame.identity:Lerp(u1649, u1652 * v1666) * CFrame.new(-u1647);

                                    for _, v2 in u1664 do
                                        if (v1667 * v2).Y > v2.Y + 0.02 then
                                            return false;
                                        end;
                                    end;

                                    return true;
                                end);
                            end;

                            local v1668 = v1661(u1659);
                            local Magnitude = ((v1645.Position - Vector3_new_ret6) * Vector3.new(1, 0, 1)).Magnitude;
                            local v1669 = (v1668 * v1645.Position).Y - v1645.Position.Y;
                            local v1670 = v1644.prev and (v1668 * v1644.goal * v1644.offset).Position.Y > (v1644.prev * v1644.offset).Position.Y - 0.05;

                            for _, v2 in v1638 do
                                local v1671 = u27[v2];

                                if v1670 then
                                    v1671.goal = v1671.prev or v1671.goal;
                                elseif v1671.pillar then
                                    if #v1639 == 0 then
                                        v1671.goal = CFrame.new(0, v1669, 0) * v1671.goal;
                                    end;
                                else
                                    v1671.goal = v1668 * v1671.goal;
                                end;

                                v1671.prev = nil;
                                table.insert(u1594, { v2, Magnitude });
                            end;

                            if #v1639 > 0 then
                                local v1672 = (1 / 0);

                                for _, v2 in v1639 do
                                    local v1673 = u27[v2];
                                    local v1674 = v1673.goal * v1673.rest:Inverse();

                                    for _, v3 in faceCorners(v1673.rest * v1673.offset, v1673.size, false) do
                                        v1672 = math.min(v1672, (v1674 * v3).Y - v3.Y);
                                    end;
                                end;

                                for _, v2 in v1638 do
                                    local v1675 = u27[v2];

                                    if v1675.pillar then
                                        v1675.goal = CFrame.new(0, v1672, 0) * v1675.rest;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;

                for _, v in v1472 do
                    local v1676 = u27[v[1]];

                    if v1676 and (v1676.prev and v[1].Parent) then
                        v1676.goal = v1676.prev;
                        v1676.prev = nil;
                        table.insert(u1594, v);
                    end;
                end;

                local floorY = u981.floorY;

                for i2 in u981.pieces do
                    local v1677 = u27[i2];

                    if floorY and (v1677 and (v1677.pillar and i2.Parent)) then
                        local v1678 = v1677.rest * v1677.offset;
                        local v1679 = uprightAxis(v1678);
                        local v1680 = v1678.Y - comp(v1677.size, v1679) / 2;

                        if floorY + 0.05 < v1680 then
                            local v1681 = v1680 - floorY;
                            local v1682 = { i2.Size.X, i2.Size.Y, i2.Size.Z };
                            v1682[v1679] = v1682[v1679] + v1681;
                            local CFrame_new_ret = CFrame.new(0, -v1681 / 2, 0);

                            if v1677.tween then
                                v1677.tween:Cancel();
                                v1677.tween = nil;
                            end;

                            i2.Size = Vector3.new(v1682[1], v1682[2], v1682[3]);
                            i2.CFrame = CFrame_new_ret * i2.CFrame;
                            v1677.rest = CFrame_new_ret * v1677.rest;
                            v1677.goal = CFrame_new_ret * v1677.goal;
                            v1677.size = i2.ExtentsSize;
                            v1677.floorY = floorY;
                            table.insert(u1594, { i2, (((v1677.goal * v1677.offset).Position - Vector3_new_ret6) * Vector3.new(1, 0, 1)).Magnitude });
                        end;
                    end;
                end;
            end;

            table.sort(v1593, function(p1683, p1684) -- Line: 4336
                if p1683.Order ~= p1684.Order then
                    return p1683.Order < p1684.Order;
                end;

                if p1683.Sub == p1684.Sub then
                    return p1683.Index < p1684.Index;
                end;

                return p1683.Sub < p1684.Sub;
            end);

            local function adopt(p1685, p1686) -- Line: 4346
                for _, v in p1686 do
                    v.Held = true;
                    table.insert(p1685.entries, v);

                    if not v.Pillar then
                        p1685.thin = p1685.thin and v.Thin == true;
                    end;
                end;
            end;

            local v1687 = {};
            local v1688 = {};

            for _, v in v1593 do
                local v1689 = v.Mate and (v.Mate.Group or v.Mate) or (v.Group or v);
                local v1690 = v1687[v1689];

                if not v1690 then
                    v1690 = {
                        thin = true,
                        entries = {},
                        key = v1689
                    };
                    v1687[v1689] = v1690;
                    table.insert(v1688, v1690);
                    local v1691 = v1518[v1689];

                    if v1691 then
                        v1518[v1689] = nil;
                        adopt(v1690, v1691);
                    end;
                end;

                table.insert(v1690.entries, v);

                if not v.Pillar then
                    v1690.thin = v1690.thin and v.Thin == true;
                end;
            end;

            if v1519 == v1513 then
                for i2, v in v1518 do
                    local v1692 = {
                        thin = true,
                        entries = {},
                        key = i2,
                        stay = not u1409[2][v[1].Part]
                    };
                    adopt(v1692, v);
                    table.insert(v1688, v1692);
                end;

                table.clear(v1518);
            end;

            local v1693 = {};

            for i2 in v1024 do
                local v1694 = u901[i2];
                local v1695 = i2;

                for i3 in v1533 do
                    local v1696 = u899[v1695] - u899[i3];
                    local v1697 = u901[i3];

                    if v1694 and (v1697 and (v1696 > 0 and (v1696 <= u844.QuietGap and (v1694.max.X > v1697.min.X and (v1694.min.X < v1697.max.X and (v1694.max.Z > v1697.min.Z and v1694.min.Z < v1697.max.Z)))))) then
                        v1693[v1695] = true;
                        break;
                    end;
                end;
            end;

            local u1698 = {};

            for _, v in v1688 do
                breathe();
                local v1699 = v;
                local v1700 = {};
                local v1701 = {};

                for _, v2 in v.entries do
                    local Instance2 = v2.Instance;
                    Instance2.Anchored = true;
                    Instance2.CanCollide = u844.Collide;
                    Instance2.CanTouch = false;
                    Instance2.CanQuery = true;
                    Instance2.Archivable = false;
                    table.insert(v1700, Instance2);

                    if not v2.Pillar then
                        table.insert(v1701, { Instance2.ExtentsCFrame, Instance2.ExtentsSize });
                    end;
                end;

                local v1702 = false;

                if v1519 < v1513 then
                    for _, v2 in v1699.entries do
                        local v1703 = not v2.Pillar and v1411[v2.Part] and v936[v2.Part];

                        if v1703 then
                            local v1704 = u934[v2.Part];
                            local v1705 = u933[v2.Part];
                            local v1706 = boundsIn(v1705, v2.Instance.ExtentsCFrame, v2.Instance.ExtentsSize);
                            local v1707, v1708 = flatAxes(v1705);

                            for _, v3 in { v1707, v1708 } do
                                v1702 = comp(v1703.min, v3) > comp(v1704.min, v3) + 0.05 and comp(v1706.min, v3) <= comp(v1703.min, v3) + 0.05 and true or v1702;

                                if comp(v1703.max, v3) < comp(v1704.max, v3) - 0.05 and comp(v1706.max, v3) >= comp(v1703.max, v3) - 0.05 then
                                    v1702 = true;
                                end;
                            end;
                        end;

                        if v1702 then
                            break;
                        end;
                    end;
                end;

                if v1702 then
                    v1518[v1699.key] = v1699.entries;

                    for i2, v2 in v1700 do
                        local v1709 = v1699.entries[i2];
                        local CFrame2 = v2.CFrame;
                        register(v2, u981, CFrame2, CFrame2, Depth, nil, v1709.Part);
                        u27[v2].floorY = math_min_ret3;
                        u27[v2].pillar = v1709.Pillar == true;
                        u1698[v2] = v1709.Part;
                    end;

                    for _, v2 in v1699.entries do
                        if v2.Pillar and (v2.Mate and (u27[v2.Instance] and u27[v2.Mate.Instance])) then
                            u27[v2.Instance].mate = v2.Mate.Instance;
                            u27[v2.Mate.Instance].mate = v2.Instance;
                        end;
                    end;
                else
                    local table_clone_ret3 = table.clone(v1701);

                    if #v1701 == 0 then
                        for _, v2 in v1700 do
                            table.insert(v1701, { v2.ExtentsCFrame, v2.ExtentsSize });
                        end;
                    end;

                    local v1710 = v1701[1][1];
                    local v1711 = v1701[1][2];

                    if #v1701 > 1 then
                        v1710, v1711 = spanOf(v1701);
                    end;

                    local Magnitude = ((v1710.Position - Vector3_new_ret6) * Vector3.new(1, 0, 1)).Magnitude;
                    local v1712 = boundsIn(CFrame_fromMatrix_ret, v1710, v1711);
                    local math_abs_ret = math.abs(v1712.min.X);
                    local math_abs_ret2 = math.abs(v1712.max.X);
                    local math_abs_ret3 = math.abs(v1712.min.Z);
                    local math_abs_ret4 = math.abs(v1712.max.Z);
                    local v1713 = u890 - math.max(math_abs_ret, math_abs_ret2, math_abs_ret3, math_abs_ret4);
                    local math_abs_ret5 = math.abs(v1712.min.X);
                    local math_abs_ret6 = math.abs(v1712.max.X);
                    local math_max_ret6 = math.max(math_abs_ret5, math_abs_ret6);
                    local math_abs_ret7 = math.abs(v1712.min.Z);
                    local math_abs_ret8 = math.abs(v1712.max.Z);
                    local math_max_ret7 = math.max(math_abs_ret7, math_abs_ret8);
                    local math_sqrt_ret2 = math.sqrt(math_max_ret6 * math_max_ret6 + math_max_ret7 * math_max_ret7);
                    local v1714;

                    if v1693[v1699.entries[1].Part] then
                        v1714 = math.min(u925, math_min_ret - 1) or u925;
                    else
                        v1714 = u925;
                    end;

                    local math_max_ret8 = math.max(v1714 - Radius * u844.Rim, 1);
                    local u1715, u1716, u1717 = displacement(u844, Random_new_ret, v1710, v1711, Vector3_new_ret6, Radius, Depth, math.clamp((v1714 - math_sqrt_ret2) / math_max_ret8, 0, 1), v1699.thin);
                    moved(u1715, u1716, u1717, 1);
                    local v1718;

                    if v1699.stay or Magnitude / Radius >= u844.Rim and v1713 <= 0.05 then
                        v1718 = CFrame.identity;
                    else
                        local v1719 = 1;

                        if v1714 < math_sqrt_ret2 then
                            local EdgeFlush = u844.EdgeFlush;
                            local u1720 = {};

                            for _, v2 in farCorners(v1710, v1711) do
                                if v1714 < ((v2 - Vector3_new_ret6) * Vector3.new(1, 0, 1)).Magnitude then
                                    table.insert(u1720, v2);
                                end;
                            end;

                            local function v1724(p1721) -- Line: 4482
                                -- upvalues: u1715 (copy), u1716 (copy), u1717 (copy), u1720 (copy), EdgeFlush (copy)
                                local v1722 = u1715;
                                local v1723 = CFrame.new(v1722 + Vector3.new(0, 1, 0) * (u1716 * p1721)) * CFrame.identity:Lerp(u1717, p1721) * CFrame.new(-v1722);

                                for _, v2 in u1720 do
                                    if (v1723 * v2).Y < v2.Y - EdgeFlush then
                                        return false;
                                    end;
                                end;

                                return true;
                            end;

                            if #u1720 > 0 and not v1724(1) then
                                v1719 = 0;
                                local v1725 = 1;

                                for i2 = 1, 7 do
                                    local v1726 = (v1719 + v1725) / 2;
                                    local v1727;

                                    if v1724(v1726) then
                                        v1719 = v1726;
                                        v1727 = i2;
                                    else
                                        v1725 = v1726;
                                        v1727 = i2;
                                    end;
                                end;
                            end;
                        end;

                        if underBlocker(v1710, v1711) then
                            v1719 = noRise(farCorners(v1710, v1711), u1715, u1716, u1717, v1719);
                        end;

                        v1718 = moved(u1715, u1716, u1717, v1719);
                    end;

                    local v1728 = #table_clone_ret3 > 0 and bottomDrop(v1718, table_clone_ret3) or (v1718 * v1710.Position).Y - v1710.Position.Y;
                    local v1729 = #v1700 > 1 and ({
                        members = v1700
                    } or nil) or nil;

                    for i2, v2 in v1700 do
                        local v1730 = v1699.entries[i2];
                        local CFrame2 = v2.CFrame;
                        local v1731 = v1730.Pillar and CFrame.new(0, v1728, 0) * CFrame2 or v1718 * CFrame2;
                        local v1732 = v1730.Held and u27[v2];

                        if v1732 then
                            v1732.goal = v1731;
                            v1732.group = v1729;
                            v1732.floorY = math_min_ret3;
                        else
                            register(v2, u981, CFrame2, v1731, Depth, v1729, v1730.Part);
                            u27[v2].floorY = math_min_ret3;
                            u27[v2].pillar = v1730.Pillar == true;
                        end;

                        u1698[v2] = v1730.Part;
                        table.insert(u1594, { v2, Magnitude });
                    end;

                    for _, v2 in v1699.entries do
                        if v2.Pillar and (v2.Mate and (u27[v2.Instance] and u27[v2.Mate.Instance])) then
                            u27[v2.Instance].mate = v2.Mate.Instance;
                            u27[v2.Mate.Instance].mate = v2.Instance;
                        end;
                    end;
                end;
            end;

            u981.folder.Parent = v865;
            local u1733 = {};
            local u1734 = {};

            local function unitFor(p1735) -- Line: 4538
                -- upvalues: u1734 (copy), u1733 (copy)
                local v1736 = u1734[p1735];

                if not v1736 then
                    v1736 = {
                        changes = {},
                        pieces = {}
                    };
                    u1734[p1735] = v1736;
                    table.insert(u1733, v1736);
                end;

                return v1736;
            end;

            local u1737 = nil;

            if v1515 and (v1513 == 1 and not (u842.WallSpace or (u844.HoldSink <= 0 or not (u851 and (u851.state == "preparing" and not (u851.go or u851.dropped)))))) then
                u1737 = {};

                for _, v in v1545 do
                    v.rev = u22[v.part];
                    u1737[v.part] = true;
                end;

                u981.sunk = v1545;
                local Vector3_new_ret7 = Vector3.new(0, -u844.HoldSink, 0);
                local v1738 = 0;

                for i2 in u1698 do
                    if i2.Parent ~= u981.folder then
                        i2.CFrame = i2.CFrame + Vector3_new_ret7;
                        i2.Parent = u981.folder;
                        v1738 = v1738 + 1;

                        if v1738 % u844.HoldBatch == 0 then
                            if calm() then
                                repeat
                                    task.wait();
                                until u2 ~= u2;

                                os_clock_ret2 = os.clock();
                            else
                                breathe();
                            end;
                        end;
                    end;
                end;

                for _, v in v1545 do
                    fill(v);
                    breathe();
                end;
            else
                for _, v in v1545 do
                    local changes = unitFor(v.part).changes;
                    table.insert(changes, v);
                end;

                for i2, v in u1698 do
                    if i2.Parent ~= u981.folder then
                        local pieces = unitFor(v).pieces;
                        table.insert(pieces, i2);
                    end;
                end;

                for _, v in u1733 do
                    breathe();

                    if #v.changes > 0 then
                        applyAll(v.changes);
                    end;

                    for _, v2 in v.pieces do
                        v2.Parent = u981.folder;
                    end;
                end;
            end;

            local function reveal() -- Line: 4598
                -- upvalues: u981 (ref), u22 (ref), u20 (ref), planBlock (ref), u1594 (copy), u1698 (copy), u844 (copy), applyAll (ref)
                local sunk = u981.sunk;

                if sunk then
                    u981.sunk = nil;
                    local v1739 = {};

                    for _, v in sunk do
                        if u22[v.part] == v.rev then
                            table.insert(v1739, v);
                        else
                            local v1740 = v;

                            for _, v2 in v.add do
                                if v2.inst and not u20[v2.inst] then
                                    v2.inst:Destroy();
                                    v2.inst = nil;
                                end;
                            end;

                            if v1740.block and v1740.part.Parent then
                                local v1741 = {};

                                for _, v2 in u981.holes do
                                    if v2.part == v1740.part then
                                        table.insert(v1741, v2.entry);
                                    end;
                                end;

                                if #v1741 > 0 then
                                    local v1742 = planBlock(v1740.part, v1741);
                                    table.insert(v1739, v1742);
                                end;
                            end;
                        end;
                    end;

                    local u1743 = {};

                    for _, v in u1594 do
                        local v1744 = u1698[v[1]];

                        if v1744 and (u1743[v1744] == nil or v[2] < u1743[v1744]) then
                            u1743[v1744] = v[2];
                        end;
                    end;

                    table.sort(v1739, function(p1745, p1746) -- Line: 4635
                        -- upvalues: u1743 (copy)
                        return (u1743[p1745.part] or 0) < (u1743[p1746.part] or 0);
                    end);
                    local v1747 = 0;
                    local v1748 = {};
                    local v1749 = {};

                    for _, v in v1739 do
                        local v1750 = v.clear and 0 or #v.add;

                        if v1750 == 0 or v1747 + v1750 <= u844.RevealBatch then
                            v1747 = v1747 + v1750;
                            table.insert(v1748, v);
                        else
                            table.insert(v1749, v);
                        end;
                    end;

                    applyAll(v1748);

                    if #v1749 == 0 then
                        return nil;
                    end;

                    local v1751 = 0;
                    local v1752 = {};
                    local v1753 = {};

                    for _, v in v1749 do
                        if v1751 > 0 and v1751 + #v.add > u844.RevealBatch then
                            table.insert(v1752, v1753);
                            v1753 = {};
                            v1751 = 0;
                        end;

                        table.insert(v1753, v);
                        v1751 = v1751 + #v.add;
                    end;

                    table.insert(v1752, v1753);

                    return v1752;
                end;
            end;

            if v1515 then
                u1517 = os.clock();
            end;

            local u1754 = u844.FrontSpeed * math.max(1, Radius / u1.Radius);

            local function launch(p1755, p1756, p1757) -- Line: 4668
                -- upvalues: u844 (copy), u1754 (copy), u1517 (ref), TweenService (ref)
                if p1756.tween then
                    p1756.tween:Cancel();
                    p1756.tween = nil;
                end;

                local CFrame2 = p1755.CFrame;
                local goal = p1756.goal;

                if CFrame2 == goal then
                    return false;
                end;

                if CFrame2.Rotation == goal.Rotation and (CFrame2.Position - goal.Position).Magnitude < u844.SnapUnder then
                    p1755.CFrame = goal;

                    return false;
                end;

                local v1758;

                if u844.FrontSpeed > 0 then
                    local v1759 = p1757 / u1754 - (os.clock() - u1517);
                    v1758 = math.max(0, v1759) or 0;
                else
                    v1758 = 0;
                end;

                p1756.tween = TweenService:Create(p1755, TweenInfo.new(u844.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, v1758), {
                    CFrame = goal
                });
                p1756.tween:Play();

                return true;
            end;

            local function launchAll(p1760) -- Line: 4686
                -- upvalues: u1594 (copy), u27 (ref), u1698 (copy), launch (copy), u2 (ref), u844 (copy), u30 (ref), u1754 (copy), u1517 (ref)
                local v1761 = {};

                for _, v in u1594 do
                    local v1762 = u27[v[1]];

                    if u1698[v[1]] then
                        table.insert(v1761, v);
                    elseif v1762 then
                        launch(v[1], v1762, v[2]);
                    end;
                end;

                table.sort(v1761, function(p1763, p1764) -- Line: 4696
                    return p1763[2] < p1764[2];
                end);
                local v1765 = u2;
                local v1766 = 0;
                local v1767 = nil;

                for _, v in v1761 do
                    local v1768 = v[1];
                    local v1769 = v[2];
                    local v1770 = u27[v1768];

                    if v1770 then
                        local v1771;

                        if u844.FrontSpeed > 0 and (#v1761 > u844.TweenBatch and (p1760 or #u30 == 0)) then
                            v1771 = v1769 / u1754 - (os.clock() - u1517) > u844.LaunchAhead;
                        else
                            v1771 = false;
                        end;

                        if v1766 > 0 and (v1769 ~= v1767 and (u844.TweenBatch <= v1766 or v1771)) then
                            local os_clock_ret7 = os.clock();

                            repeat
                                task.wait();
                            until u2 ~= v1765 or os.clock() - os_clock_ret7 > u844.RenderWait;

                            v1765 = u2;
                            v1766 = 0;
                        end;

                        if launch(v1768, v1770, v1769) then
                            v1766 = v1766 + 1;
                            v1767 = v1769;
                        end;
                    end;
                end;
            end;

            local function inView() -- Line: 4720
                -- upvalues: math_min_ret (copy), CFrame_fromMatrix_ret (copy), u998 (copy), Vector3_new_ret4 (copy), u981 (ref), u1737 (ref), u27 (ref)
                local RaycastParams_new_ret5 = RaycastParams.new();
                RaycastParams_new_ret5.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret5.IgnoreWater = true;
                local v1772 = {};

                for _, v in { "Live", "Thrown" } do
                    local v1773 = workspace:FindFirstChild(v);

                    if v1773 then
                        table.insert(v1772, v1773);
                    end;
                end;

                RaycastParams_new_ret5.FilterDescendantsInstances = v1772;
                local v1774 = math_min_ret * 0.35;
                local v1775 = 0;
                local v1776 = 0;

                for i2 = -2, 2 do
                    local v1777 = i2;

                    for i3 = -2, 2 do
                        local v1778 = CFrame_fromMatrix_ret:PointToWorldSpace((Vector3.new(v1777 * v1774, 0, i3 * v1774)));
                        local Vector3_new_ret7 = Vector3.new(v1778.X, u998, v1778.Z);
                        v1775 = v1775 + 1;
                        local _ = i3;

                        for i4 = 1, 6 do
                            local v1779 = workspace:Raycast(Vector3_new_ret7, Vector3_new_ret4, RaycastParams_new_ret5);

                            if not v1779 then
                                break;
                            end;

                            local Instance2 = v1779.Instance;

                            if Instance2.Transparency < 0.95 and not (u981.sunk and (u1737 and u1737[Instance2])) then
                                local v1780 = u27[Instance2];

                                if v1780 and v1780.cluster == u981 then
                                    v1776 = v1776 + 1;
                                end;

                                break;
                            end;

                            RaycastParams_new_ret5:AddToFilter(Instance2);
                            local _ = i4;
                        end;
                    end;
                end;

                return v1775 * 0.4 <= v1776;
            end;

            if u851 and (u851.state == "preparing" and not (u851.go or u851.dropped)) then
                u851.seen = inView();
                local v1781 = (type(u842.At) == "number" and (u842.At or 0) or 0) - workspace:GetServerTimeNow();
                local math_max_ret6 = math.max(0, v1781);
                u981.lastHit = os.clock() + math_max_ret6;
                local math_max_ret7 = math.max(u981.expires, u981.lastHit + u844.Life);
                u981.expires = math.min(math_max_ret7, u981.closes or (1 / 0));
                u981.parked = true;
                u851.state = "parked";
                u851.cluster = u981;
                u851.centre = v924.frame.Position;
                u851.half = u890;

                function u851.launch() -- Line: 4769
                    -- upvalues: u981 (ref), u29 (ref), u30 (ref), unlock (ref), reveal (copy), u2 (ref), applyAll (ref), u1517 (ref), u844 (copy), launchAll (copy), trim (ref)
                    if u981.sunk then
                        if u29 then
                            table.insert(u30, 1, coroutine.running());
                            coroutine.yield();
                        end;

                        u29 = true;

                        if u981.dead then
                            unlock();

                            return;
                        end;

                        local u1782 = reveal();

                        if u1782 then
                            task.spawn(function() -- Line: 4778
                                -- upvalues: u1782 (copy), u2 (ref), applyAll (ref), unlock (ref)
                                for _, v in u1782 do
                                    repeat
                                        task.wait();
                                    until u2 ~= u2;

                                    applyAll(v);
                                end;

                                unlock();
                            end);
                        else
                            unlock();
                        end;
                    end;

                    u981.parked = nil;
                    local v1783 = u981;
                    v1783.token = v1783.token + 1;
                    u981.healing = false;
                    u1517 = os.clock();
                    u981.lastHit = os.clock();
                    local expires2 = u981.expires;
                    local v1784 = os.clock() + u844.Life;
                    local math_max_ret8 = math.max(expires2, v1784);
                    u981.expires = math.min(math_max_ret8, u981.closes or (1 / 0));
                    launchAll(true);

                    if u29 then
                        table.insert(u30, coroutine.running());
                        coroutine.yield();
                    end;

                    u29 = true;
                    trim(u844, u981);
                    unlock();
                end;
            elseif u851 and u851.dropped then
                u851.state = "dropped";
                u981.expires = 0;
                u981.healTime = u844.FastHeal;
            else
                for _, v in reveal() or {} do
                    applyAll(v);
                end;

                if u851 then
                    u851.state = "done";
                    u851.seen = inView();
                elseif v1519 == v1513 and (type(u842.Replay) == "table" and u842.Replay.seen == nil) then
                    u842.Replay.seen = inView();
                end;

                launchAll();
            end;

            local v1785 = os.clock() - p843;
            table.insert(v1516, v1785);
            u891 = v1555;
            v1515 = false;
        end;
    end;

    if not (u981.parked or u851 and u851.state == "dropped") then
        trim(u844, u981);
    end;

    local os_clock_ret7 = os.clock();
    print(string.format("Shatter: crack made in %.2f s%s (radius %g, depth %g%s, %d new pieces, %d in this crater group, %d on the map)", os_clock_ret7 - p843, #v1516 > 1 and string.format(", first cracks at %.2f s", v1516[1]) or "", u844.Radius, u844.Depth, u844.Indent and ", indent" or "", u981.count - v985, u981.count, u28));

    if os_clock_ret7 - p843 > u844.SlowWarn then
        table.sort(u1415, function(p1786, p1787) -- Line: 4829
            return p1786[2] > p1787[2];
        end);
        local v1788 = {};
        local v1789 = {};

        for i = 1, math.min(3, #u1415) do
            table.insert(v1788, string.format("%s %.2f", u1415[i][1], u1415[i][2]));
            local _ = i;
        end;

        for i, v in u5 do
            table.insert(v1789, i .. "=" .. v);
        end;

        table.sort(u6, function(p1790, p1791) -- Line: 4839
            return p1790[3] < p1791[3];
        end);
        local v1792 = (-1 / 0);
        local v1793 = 0;
        local v1794 = {};

        for _, v in u6 do
            local v1795 = v[3] - math.max(v[2], v1792);
            v1792 = math.max(v1792, v[3]);
            v1793 = v1793 + math.max(v1795, 0);
            table.insert(v1794, { v[1], v1795 });
        end;

        table.sort(v1794, function(p1796, p1797) -- Line: 4849
            return p1796[2] > p1797[2];
        end);
        local v1798 = {};

        for i = 1, math.min(6, #v1794) do
            table.insert(v1798, string.format("%s %.0fms", v1794[i][1], v1794[i][2] * 1000));
            local _ = i;
        end;

        warn(string.format("Shatter: slow crater %.2f s (queue %.2f, find %.2f, probe %.2f, cracks %.2f, floor %.2f, place %.2f) parts=%d pieces=%d jobs=%d [%s] calls [%s] geo busy %.2f s: %s | lua plan %.3f seeds %.3f rays %d yielded %.3f || seeds: %s", os_clock_ret7 - p843, os_clock_ret - p843, os_clock_ret3 - os_clock_ret, os_clock_ret4 - os_clock_ret3, v1514 - os_clock_ret4, os_clock_ret6 - v1514, os_clock_ret7 - os_clock_ret6, #u892, u28, #u1415, table.concat(v1788, ", "), table.concat(v1789, " "), v1793, table.concat(v1798, " | "), v846, v847, u999, u845, table.concat(v850, "; ")));
    end;

    return u981.folder;
end;

local u1799 = 0;

local function wallFrameOf(p1800, p1801) -- Line: 4864
    local Unit = p1801.Unit;
    local v1802 = Unit:Cross(Vector3.new(0, 1, 0));

    if v1802.Magnitude < 0.1 then
        v1802 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    local Unit2 = v1802.Unit;

    return CFrame.fromMatrix(p1800, Unit2, Unit, Unit2:Cross(Unit));
end;

local function alongOf(p1803, p1804) -- Line: 4874
    local ExtentsCFrame = p1803.ExtentsCFrame;
    local ExtentsSize = p1803.ExtentsSize;
    local v1805 = ExtentsCFrame.Position:Dot(p1804);
    local v1806 = ExtentsCFrame.RightVector:Dot(p1804);
    local v1807 = math.abs(v1806) * ExtentsSize.X;
    local v1808 = ExtentsCFrame.UpVector:Dot(p1804);
    local v1809 = v1807 + math.abs(v1808) * ExtentsSize.Y;
    local v1810 = ExtentsCFrame.LookVector:Dot(p1804);
    local v1811 = (v1809 + math.abs(v1810) * ExtentsSize.Z) / 2;
    local v1812 = ExtentsCFrame.RightVector:Dot(p1804);
    local math_abs_ret = math.abs(v1812);
    local v1813 = ExtentsCFrame.UpVector:Dot(p1804);
    local math_abs_ret2 = math.abs(v1813);
    local v1814 = ExtentsCFrame.LookVector:Dot(p1804);
    local math_abs_ret3 = math.abs(v1814);
    local math_max_ret = math.max(math_abs_ret, math_abs_ret2, math_abs_ret3);

    return v1805 + v1811, v1805 - v1811, math_max_ret;
end;

local function syncLooks(p1815) -- Line: 4882
    local p = p1815.p;
    local q = p1815.q;
    q.Transparency = p.Transparency;
    q.CanCollide = p.CanCollide;
    q.CanQuery = p.CanQuery;
    q.CanTouch = p.CanTouch;
    q.CastShadow = p.CastShadow;

    for i, v in p1815.marks do
        local v1816 = p1815.copies[i];

        if v1816.Parent then
            v1816.Transparency = v.Transparency;
        end;
    end;
end;

local function unmirror(p1817, p1818) -- Line: 4897
    local v1819 = p1817.links[p1818];

    if not v1819 then
        return;
    end;

    p1817.links[p1818] = nil;

    for _, v in v1819.conns do
        v:Disconnect();
    end;

    v1819.q:Destroy();
end;

local function mirrorPart(u1820, u1821) -- Line: 4909
    -- upvalues: syncLooks (copy)
    if u1820.links[u1821] or u1820.closed then
        return;
    end;

    local Archivable = u1821.Archivable;
    u1821.Archivable = true;
    local u1822 = u1821:Clone();
    u1821.Archivable = Archivable;

    if not u1822 then
        return;
    end;

    local Children = u1821:GetChildren();
    local Children2 = u1822:GetChildren();
    local v1823 = {};
    local v1824 = {};

    for i, v in Children do
        local v1825 = Children2[i];

        if v:IsA("Decal") and (v1825 and v1825.ClassName == v.ClassName) then
            table.insert(v1823, v);
            table.insert(v1824, v1825);
        end;
    end;

    for _, descendant in u1822:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") or descendant:IsA("BasePart") then
            descendant:Destroy();
        end;
    end;

    u1822.Archivable = false;
    u1822.LocalTransparencyModifier = 0;
    u1822.CFrame = u1820.back * u1821.CFrame;
    u1822.Parent = u1820.view;
    u1821.LocalTransparencyModifier = 1;
    local u1826 = {
        p = u1821,
        q = u1822,
        marks = v1823,
        copies = v1824,
        conns = {}
    };
    u1820.links[u1821] = u1826;
    local conns = u1826.conns;
    local PropertyChangedSignal = u1821:GetPropertyChangedSignal("CFrame");
    table.insert(conns, PropertyChangedSignal:Connect(function() -- Line: 4942
        -- upvalues: u1822 (copy), u1820 (copy), u1821 (copy)
        u1822.CFrame = u1820.back * u1821.CFrame;
    end));

    for _, v in { "Size", "Color", "Material", "MaterialVariant" } do
        local PropertyChangedSignal2 = u1821:GetPropertyChangedSignal(v);
        table.insert(conns, PropertyChangedSignal2:Connect(function() -- Line: 4946
            -- upvalues: u1822 (copy), v (copy), u1821 (copy)
            u1822[v] = u1821[v];
        end));
    end;

    for _, v in { "Transparency", "CanCollide", "CanQuery", "CanTouch", "CastShadow" } do
        local PropertyChangedSignal2 = u1821:GetPropertyChangedSignal(v);
        table.insert(conns, PropertyChangedSignal2:Connect(function() -- Line: 4951
            -- upvalues: syncLooks (ref), u1826 (copy)
            syncLooks(u1826);
        end));
    end;

    for _, v in v1823 do
        local PropertyChangedSignal2 = v:GetPropertyChangedSignal("Transparency");
        table.insert(conns, PropertyChangedSignal2:Connect(function() -- Line: 4956
            -- upvalues: syncLooks (ref), u1826 (copy)
            syncLooks(u1826);
        end));
    end;

    local PropertyChangedSignal2 = u1821:GetPropertyChangedSignal("LocalTransparencyModifier");
    table.insert(conns, PropertyChangedSignal2:Connect(function() -- Line: 4960
        -- upvalues: u1821 (copy)
        if u1821.LocalTransparencyModifier < 1 then
            u1821.LocalTransparencyModifier = 1;
        end;
    end));
    table.insert(conns, u1821.AncestryChanged:Connect(function() -- Line: 4965
        -- upvalues: u1821 (copy), u1820 (copy)
        if not u1821:IsDescendantOf(u1820.root) then
            local v1827 = u1820;
            local v1828 = u1821;
            local v1829 = v1827.links[v1828];

            if not v1829 then
                return;
            end;

            v1827.links[v1828] = nil;

            for _, v in v1829.conns do
                v:Disconnect();
            end;

            v1829.q:Destroy();
        end;
    end));
    syncLooks(u1826);
end;

local u1830 = {};

local function closeSpace(p1831) -- Line: 4975
    -- upvalues: u17 (copy), u1830 (copy), applyAll (copy), planAll (copy), u26 (copy), u18 (copy), u19 (copy), u21 (copy), u20 (copy), dropGone (copy)
    p1831.closed = true;

    if p1831.added then
        p1831.added:Disconnect();
    end;

    local v1832 = {};
    local v1833 = {};

    for _, v in p1831.claims do
        local part = v.part;
        local v1834 = u17[part];
        local v1835;

        if v1834 then
            v1835 = table.find(v1834, v.entry);
        else
            v1835 = v1834;
        end;

        if v1835 then
            table.remove(v1834, v1835);
        end;

        local v1836 = u1830[part];
        local v1837;

        if v1836 then
            v1837 = table.find(v1836, v);
        else
            v1837 = v1836;
        end;

        if v1837 then
            table.remove(v1836, v1837);
        end;

        if v1836 and #v1836 == 0 then
            u1830[part] = nil;
        end;

        if not v1832[part] and part.Parent then
            v1832[part] = true;
            table.insert(v1833, part);
        end;
    end;

    table.clear(p1831.claims);

    if #v1833 > 0 then
        applyAll(planAll(v1833, nil));
    end;

    local v1838 = {};

    for i in p1831.links do
        table.insert(v1838, i);
    end;

    for _, v in v1838 do
        local v1839 = p1831.links[v];

        if v1839 then
            p1831.links[v] = nil;

            for _, v2 in v1839.conns do
                v2:Disconnect();
            end;

            v1839.q:Destroy();
        end;
    end;

    local table_find_ret = table.find(u26, p1831);

    if table_find_ret then
        table.remove(u26, table_find_ret);
    end;

    p1831.root:Destroy();
    p1831.view:Destroy();

    for _, v in {
        u17,
        u18,
        u19,
        u21,
        u20
    } do
        local v1840 = v;

        for i in v do
            if typeof(i) == "Instance" and not i:IsDescendantOf(workspace) then
                v1840[i] = nil;
            end;
        end;
    end;

    dropGone();
end;

local function watchSpace(u1841) -- Line: 5028
    -- upvalues: u16 (copy), u29 (ref), u30 (copy), closeSpace (copy), unlock (copy)
    task.spawn(function() -- Line: 5029
        -- upvalues: u1841 (copy), u16 (ref), u29 (ref), u30 (ref), closeSpace (ref), unlock (ref)
        while true do
            if u1841.closed then
                return;
            end;

            task.wait(1);
            local v1842 = false;

            for _, v in u16 do
                if v.space == u1841.root and not v.dead then
                    v1842 = true;
                    break;
                end;
            end;

            if not v1842 and os.clock() - u1841.lastHit > 3 then
                if u29 then
                    table.insert(u30, coroutine.running());
                    coroutine.yield();
                end;

                u29 = true;
                local v1843 = false;

                for _, v in u16 do
                    if v.space == u1841.root and not v.dead then
                        v1843 = true;
                        break;
                    end;
                end;

                if not (v1843 or u1841.closed) then
                    local success, result = pcall(closeSpace, u1841);

                    if not success then
                        warn("Shatter wall cleanup: " .. tostring(result));
                    end;
                end;

                unlock();
            end;
        end;
    end);
end;

function u1.CloseSpaces() -- Line: 5060
    -- upvalues: u26 (copy), closeSpace (copy)
    for i = #u26, 1, -1 do
        local v1844 = u26[i];
        local v1845;

        if v1844 and not v1844.closed then
            local success, result = pcall(closeSpace, v1844);

            if success then
                v1845 = i;
            else
                warn("Shatter wall cleanup: " .. tostring(result));
                v1845 = i;
            end;
        else
            v1845 = i;
        end;
    end;
end;

local function addWallParts(p1846, p1847, p1848, p1849, p1850, p1851) -- Line: 5072
    -- upvalues: u26 (copy), u16 (copy), u24 (copy), wallFrameOf (copy), boundsIn (copy), u17 (copy), touching (copy), u19 (copy), u20 (copy), u27 (copy), script_Parent (copy), alongOf (copy), u1 (copy), u1830 (copy), subtract (copy), applyAll (copy), planAll (copy), boxCopy (copy), GeometryService (copy), u11 (copy)
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v1852 = {};

    for _, v in { "Live", "Thrown", "ShatterBowls", "Debris" } do
        local v1853 = workspace:FindFirstChild(v);

        if v1853 then
            table.insert(v1852, v1853);
        end;
    end;

    for _, v in u26 do
        table.insert(v1852, v.root);
        table.insert(v1852, v.view);
    end;

    for _, v in u16 do
        table.insert(v1852, v.folder);
    end;

    for i in u24 do
        table.insert(v1852, i);
    end;

    local Map = workspace:FindFirstChild("Map");

    if Map then
        for _, v in { "ShatterFloor", "ShatterGhost", "VoxelFloorLocal" } do
            local v1854 = Map:FindFirstChild(v);

            if v1854 then
                table.insert(v1852, v1854);
            end;
        end;
    end;

    OverlapParams_new_ret.FilterDescendantsInstances = v1852;
    local normal = p1846.normal;
    local v1855 = p1847:Dot(normal);
    local v1856 = wallFrameOf(p1847, normal) * CFrame.new(0, 0.75 - p1849 / 2, 0);
    local Vector3_new_ret = Vector3.new(p1848 * 2, p1849 + 1.5, p1848 * 2);
    local v1857 = boundsIn(CFrame.identity, v1856, Vector3_new_ret);
    local u1858 = {};
    local u1859 = {};

    local function _(p1860) -- Line: 5109
        -- upvalues: u1858 (copy), u1859 (copy)
        if not u1858[p1860] then
            u1858[p1860] = true;
            table.insert(u1859, p1860);
        end;
    end;

    for _, v in workspace:GetPartBoundsInBox(v1856, Vector3_new_ret, OverlapParams_new_ret) do
        if not u1858[v] then
            u1858[v] = true;
            table.insert(u1859, v);
        end;
    end;

    for i in u17 do
        if typeof(i) == "Instance" and (i.Parent and (touching(v1857, (boundsIn(CFrame.identity, i.ExtentsCFrame, i.ExtentsSize))) and not u1858[i])) then
            u1858[i] = true;
            table.insert(u1859, i);
        end;
    end;

    local v1861 = {};
    local v1862 = {};
    local v1863 = 0;

    for _, v in u1859 do
        local v1864 = u19[v];
        local v1865 = v1864 and v1864[2] or v.Transparency;

        if v:IsA("BasePart") and (not v:IsA("Terrain") and (v.Anchored and (v1865 < 0.95 and v.LocalTransparencyModifier < 1))) then
            local v1866 = v;
            local v1867 = nil;

            for _, v2 in u26 do
                if v1866:IsDescendantOf(v2.root) then
                    v1867 = v2.root;
                    break;
                end;
            end;

            if not (v1867 or (u20[v1866] or (u27[v1866] or (script_Parent.chunks[v1866] or p1851 and script_Parent.IsDestructible(v1866))))) then
                local v1868, _, v1869 = alongOf(v1866, normal);

                if v1869 >= 0.995 and (v1868 <= v1855 + 0.6 and v1855 - p1849 <= v1868) then
                    local v1870 = v1866:IsA("Part") and v1866.Shape == Enum.PartType.Block;
                    local v1871, v1872;

                    if v1870 then
                        v1871 = v1866.CFrame;
                        v1872 = v1866.Size;
                    else
                        v1871 = v1866.ExtentsCFrame;
                        v1872 = v1866.ExtentsSize;
                    end;

                    local v1873 = v1871:PointToObjectSpace(p1847);
                    local v1874 = v1871:VectorToObjectSpace(normal);
                    local v1875 = { math.abs(v1874.X), math.abs(v1874.Y), (math.abs(v1874.Z)) };
                    local v1876 = v1875[1] >= v1875[2] and v1875[1] >= v1875[3] and 1 or (v1875[2] >= v1875[3] and 2 or 3);
                    local v1877;

                    if v1876 == 1 then
                        v1877 = v1874.X;
                    elseif v1876 == 2 then
                        v1877 = v1874.Y;
                    else
                        v1877 = v1874.Z;
                    end;

                    local v1878 = v1877 >= 0 and 1 or -1;
                    local v1879;

                    if v1876 == 1 then
                        v1879 = v1872.X;
                    elseif v1876 == 2 then
                        v1879 = v1872.Y;
                    else
                        v1879 = v1872.Z;
                    end;

                    local math_max_ret = math.max(u1.WallRegion, p1850 * 5);
                    local math_min_ret = math.min(v1879, math_max_ret);
                    local v1880 = {};
                    local v1881 = {};

                    for i = 1, 3 do
                        local v1882;

                        if i == 1 then
                            v1882 = v1872.X;
                        elseif i == 2 then
                            v1882 = v1872.Y;
                        else
                            v1882 = v1872.Z;
                        end;

                        local v1883 = v1882 / 2;
                        local v1884;

                        if i == v1876 then
                            local v1885 = v1878 * v1883;
                            local v1886 = v1885 - v1878 * math_min_ret;
                            local math_min_ret2 = math.min(v1885, v1886);
                            local math_max_ret2 = math.max(v1885, v1886);
                            v1880[i] = math_min_ret2;
                            v1881[i] = math_max_ret2;
                            v1884 = i;
                        else
                            local v1887;

                            if i == 1 then
                                v1887 = v1873.X;
                            elseif i == 2 then
                                v1887 = v1873.Y;
                            else
                                v1887 = v1873.Z;
                            end;

                            local math_max_ret2 = math.max(-v1883, v1887 - p1848);
                            local math_min_ret2 = math.min(v1883, v1887 + p1848);
                            v1880[i] = math_max_ret2;
                            v1881[i] = math_min_ret2;
                            v1884 = i;
                        end;
                    end;

                    local v1888 = {
                        {
                            min = Vector3.new(v1880[1], v1880[2], v1880[3]),
                            max = Vector3.new(v1881[1], v1881[2], v1881[3])
                        }
                    };

                    for _, v2 in u1830[v1866] or {} do
                        local v1889 = v2;
                        v1888 = {};

                        for _, v3 in v1888 do
                            for _, v4 in subtract(v3, v1889.box) do
                                table.insert(v1888, v4);
                            end;
                        end;
                    end;

                    for _, v2 in v1888 do
                        local v1890 = v2.max - v2.min;

                        if math.min(v1890.X, v1890.Y, v1890.Z) >= 0.3 then
                            local v1891 = {
                                box = v2,
                                frame = v1871 * CFrame.new((v2.min + v2.max) / 2),
                                size = v1890
                            };
                            u17[v1866] = u17[v1866] or {};
                            table.insert(u17[v1866], v1891);
                            local v1892 = {
                                part = v1866,
                                box = v2,
                                entry = v1891
                            };
                            u1830[v1866] = u1830[v1866] or {};
                            table.insert(u1830[v1866], v1892);
                            table.insert(p1846.claims, v1892);
                            table.insert(v1861, v1892);
                            v1862[v1866] = true;
                            v1863 = math.max(v1863, math_min_ret);
                        end;
                    end;
                end;
            end;
        end;
    end;

    local v1893 = {};

    for i in v1862 do
        table.insert(v1893, i);
    end;

    if #v1893 > 0 then
        applyAll(planAll(v1893, nil));
    end;

    for _, v in v1861 do
        local part = v.part;
        local box = v.box;
        local v1894 = part:IsA("Part") and part.Shape == Enum.PartType.Block;
        local v1895;

        if v1894 then
            v1895 = part.CFrame;
            local _ = part.Size;
        else
            v1895 = part.ExtentsCFrame;
            local _ = part.ExtentsSize;
        end;

        local v1896 = nil;
        local v1897 = part:IsA("Part") and part.Shape == Enum.PartType.Block;
        local v1898;

        if v1897 then
            v1896 = boxCopy(part, v1895, box, true);
            v1898 = v;
        else
            local Instance_fromExisting_ret = Instance.fromExisting(part);
            Instance_fromExisting_ret.Archivable = true;
            local v1899 = v1895 * CFrame.new((box.min + box.max) / 2);
            local v1900 = box.max - box.min;
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.Size = v1900;
            Part.CFrame = v1899;
            local success, result = pcall(function() -- Line: 5194
                -- upvalues: GeometryService (ref), Instance_fromExisting_ret (copy), Part (copy), u11 (ref)
                return GeometryService:IntersectAsync(Instance_fromExisting_ret, { Part }, u11);
            end);
            Instance_fromExisting_ret:Destroy();
            Part:Destroy();

            if success and (type(result) == "table" and result[1]) then
                v1898 = v;

                for i = 2, #result do
                    result[i]:Destroy();
                    local _ = i;
                end;

                v1896 = result[1];
                local v1901 = u19[part];

                if v1901 then
                    local v1902 = v1901[3];
                    local v1903 = v1901[4];
                    local v1904 = v1901[5];
                    local v1905 = v1901[6];
                    v1896.Transparency = v1901[2];
                    v1896.CanCollide = v1902;
                    v1896.CanQuery = v1903;
                    v1896.CanTouch = v1904;
                    v1896.CastShadow = v1905;
                end;

                v1896.Archivable = false;
                v1896.Anchored = true;

                if not part:IsA("PartOperation") or part.UsePartColor then
                    if v1896:IsA("PartOperation") then
                        v1896.UsePartColor = true;
                    end;

                    v1896.Color = part.Color;
                    v1896.Material = part.Material;
                    v1896.MaterialVariant = part.MaterialVariant;
                end;
            else
                v1898 = v;
            end;
        end;

        if v1896 then
            v1896.CFrame = p1846.to * v1896.CFrame;
            v1896.Parent = p1846.root;
            v1898.clone = v1896;
        end;
    end;

    if v1863 > 0 then
        p1846.pillarLimit = math.max(p1846.pillarLimit or 0, v1863);
    end;
end;

function u1.Wall(u1906, u1907) -- Line: 5219
    -- upvalues: u1 (copy), u29 (ref), u30 (copy), u26 (copy), u1799 (ref), wallFrameOf (copy), mirrorPart (copy), u16 (copy), closeSpace (copy), unlock (copy), addWallParts (copy), run (copy)
    local Unit = u1906.Normal.Unit;
    local Position = u1906.Position;
    local u1908 = type(u1906.Radius) == "number" and u1906.Radius or u1.Radius;
    local u1909 = type(u1906.Depth) == "number" and u1906.Depth or u1.Depth;

    if u29 then
        table.insert(u30, coroutine.running());
        coroutine.yield();
    end;

    u29 = true;
    local v1920, v1921 = xpcall(function() -- Line: 5225
        -- upvalues: u26 (ref), Unit (copy), Position (copy), u1908 (copy), u1 (ref), u1799 (ref), wallFrameOf (ref), mirrorPart (ref), u16 (ref), u29 (ref), u30 (ref), closeSpace (ref), unlock (ref), addWallParts (ref), u1909 (copy), u1906 (copy), run (ref), u1907 (copy)
        local u1910 = nil;

        for _, v in u26 do
            if not v.closed and v.normal:Dot(Unit) > 0.99 then
                local v1911 = Position - v.point;
                local v1912 = v1911 - Unit * v1911:Dot(Unit);
                local v1913 = v1911:Dot(Unit);

                if math.abs(v1913) < 1 and v1912.Magnitude < v.reach + u1908 * u1.RunOn then
                    u1910 = v;
                    break;
                end;
            end;
        end;

        if not u1910 then
            u1799 = u1799 + 1;
            local v1914 = wallFrameOf(Position, Unit);
            local CFrame_new_ret = CFrame.new(Vector3.new(20000, 600, 20000) + Vector3.new(u1799 % 40 * 1500, 0, 0));
            u1910 = {
                reach = 0,
                normal = Unit,
                point = Position,
                lastHit = os.clock(),
                to = CFrame_new_ret * v1914:Inverse(),
                back = v1914 * CFrame_new_ret:Inverse(),
                links = {},
                claims = {},
                root = Instance.new("Model")
            };
            u1910.root.Name = "ShatterWallSpace";
            u1910.view = Instance.new("Model");
            u1910.view.Name = "ShatterWallView";

            if u1.KeepDrawn then
                local Highlight = Instance.new("Highlight");
                Highlight.Name = "KeepDrawn";
                Highlight.Enabled = false;
                Highlight.Parent = u1910.view;
            end;

            u1910.view.Parent = workspace;
            u1910.root.Parent = workspace;
            u1910.added = u1910.root.DescendantAdded:Connect(function(p1915) -- Line: 5254
                -- upvalues: mirrorPart (ref), u1910 (ref)
                if p1915:IsA("BasePart") then
                    mirrorPart(u1910, p1915);
                end;
            end);
            table.insert(u26, u1910);
            local u1916 = u1910;
            task.spawn(function() -- Line: 5029
                -- upvalues: u1916 (copy), u16 (ref), u29 (ref), u30 (ref), closeSpace (ref), unlock (ref)
                while true do
                    if u1916.closed then
                        return;
                    end;

                    task.wait(1);
                    local v1917 = false;

                    for _, v in u16 do
                        if v.space == u1916.root and not v.dead then
                            v1917 = true;
                            break;
                        end;
                    end;

                    if not v1917 and os.clock() - u1916.lastHit > 3 then
                        if u29 then
                            table.insert(u30, coroutine.running());
                            coroutine.yield();
                        end;

                        u29 = true;
                        local v1918 = false;

                        for _, v in u16 do
                            if v.space == u1916.root and not v.dead then
                                v1918 = true;
                                break;
                            end;
                        end;

                        if not (v1918 or u1916.closed) then
                            local success, result = pcall(closeSpace, u1916);

                            if not success then
                                warn("Shatter wall cleanup: " .. tostring(result));
                            end;
                        end;

                        unlock();
                    end;
                end;
            end);
        end;

        local v1919 = Position - u1910.point;
        local Magnitude = (v1919 - Unit * v1919:Dot(Unit)).Magnitude;
        u1910.reach = math.max(u1910.reach, Magnitude + u1908 * u1.RunOn);
        u1910.lastHit = os.clock();
        addWallParts(u1910, Position, u1908 * u1.RunOn * 1.5 + 4, u1909 * 2 + u1.FloorReach + 2, u1909, u1906.NoVoxel == true);
        local table_clone_ret = table.clone(u1906);
        table_clone_ret.Normal = nil;
        table_clone_ret.Position = u1910.to * Position;
        table_clone_ret.WallSpace = u1910.root;
        table_clone_ret.PillarLimit = u1910.pillarLimit or u1909;

        return run(table_clone_ret, u1907);
    end, debug.traceback);
    unlock();

    if v1920 then
        return v1921;
    end;

    warn("Shatter wall: " .. tostring(v1921));

    return nil;
end;

local function playPlain(u1922) -- Line: 5282
    -- upvalues: u1 (copy)
    if u1922.played or u1922.dropped then
        return;
    end;

    u1922.played = true;
    local table_clone_ret = table.clone(u1922.data);
    table_clone_ret.Hold = nil;
    table_clone_ret.At = nil;
    table_clone_ret.MaxWait = 3;
    table_clone_ret.Replay = u1922;
    task.spawn(function() -- Line: 5292
        -- upvalues: u1 (ref), table_clone_ret (copy), u1922 (copy)
        u1.Play(table_clone_ret);

        if u1922.seen == nil then
            u1922.seen = false;
        end;
    end);
end;

function u1.Release(p1923) -- Line: 5300
    -- upvalues: u3 (copy), playPlain (copy)
    local v1924;

    if type(p1923) == "string" then
        v1924 = u3[p1923];
    else
        v1924 = false;
    end;

    if not v1924 or v1924.dropped then
        return;
    end;

    v1924.go = true;

    if v1924.state == "parked" then
        local cluster = v1924.cluster;
        local launch = v1924.launch;
        v1924.cluster = nil;
        v1924.launch = nil;

        if cluster and (launch and not cluster.dead) then
            v1924.state = "done";
            task.spawn(launch);

            return;
        end;

        v1924.state = "plain";
    end;

    if v1924.state == "plain" then
        playPlain(v1924);
    end;
end;

function u1.Drop(p1925) -- Line: 5322
    -- upvalues: u3 (copy), u1 (copy)
    local v1926;

    if type(p1925) == "string" then
        v1926 = u3[p1925];
    else
        v1926 = false;
    end;

    if not v1926 or (v1926.go or (v1926.played or v1926.state == "done")) then
        return;
    end;

    v1926.dropped = true;

    if v1926.state == "parked" then
        local cluster = v1926.cluster;
        v1926.cluster = nil;
        v1926.launch = nil;

        if cluster and not cluster.dead then
            cluster.parked = nil;
            cluster.expires = 0;
            cluster.healTime = u1.FastHeal;
        end;
    end;

    if v1926.state ~= "preparing" then
        v1926.state = "dropped";
    end;
end;

function u1.Showing(u1927) -- Line: 5343
    -- upvalues: u3 (copy), u4 (copy)
    local v1928;

    if type(u1927) == "string" then
        v1928 = u3[u1927];
    else
        v1928 = false;
    end;

    if not (v1928 or (type(u1927) ~= "string" or u4[u1927])) then
        u4[u1927] = true;
        task.delay(60, function() -- Line: 5347
            -- upvalues: u4 (ref), u1927 (copy)
            u4[u1927] = nil;
        end);
    end;

    if not (v1928 and (not v1928.dropped and v1928.state ~= "failed")) then
        return false;
    end;

    if v1928.seen == nil then
        return nil;
    end;

    return v1928.seen;
end;

function u1.HasHold(p1929) -- Line: 5360
    -- upvalues: u3 (copy)
    local v1930;

    if type(p1929) == "string" then
        v1930 = u3[p1929] ~= nil;
    else
        v1930 = false;
    end;

    return v1930;
end;

function u1.Covers(p1931) -- Line: 5364
    -- upvalues: u16 (copy)
    for _, v in u16 do
        if not (v.dead or v.space) then
            for _, v2 in v.craters do
                if v2.frame and v2.size then
                    local v1932 = v2.frame:PointToObjectSpace(p1931);

                    if math.abs(v1932.X) <= v2.size.X / 2 and math.abs(v1932.Z) <= v2.size.Z / 2 then
                        return true;
                    end;
                end;
            end;
        end;
    end;

    return false;
end;

function u1.Play(p1933) -- Line: 5380
    -- upvalues: u1 (copy), u3 (copy), u4 (copy), u29 (ref), u30 (copy), run (copy), unlock (copy), playPlain (copy)
    local os_clock_ret = os.clock();

    if typeof(p1933.Normal) == "Vector3" and (p1933.Normal.Magnitude > 0.5 and math.abs(p1933.Normal.Unit.Y) < 0.9) then
        return u1.Wall(p1933, os_clock_ret);
    end;

    local u1934;

    if type(p1933.Hold) == "string" then
        u1934 = p1933.Hold or nil;
    else
        u1934 = nil;
    end;

    local u1935;

    if u1934 then
        if u3[u1934] or u4[u1934] then
            return nil;
        end;

        u1935 = {
            state = "preparing",
            data = p1933
        };
        u3[u1934] = u1935;
        local v1936 = (type(p1933.At) == "number" and (p1933.At or 0) or 0) - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v1936);
        task.delay(math_max_ret + u1.HoldGrace, u1.Drop, u1934);
        task.delay(math_max_ret + u1.HoldGrace + 60, function() -- Line: 5395
            -- upvalues: u3 (ref), u1934 (copy), u1935 (ref)
            if u3[u1934] == u1935 then
                u3[u1934] = nil;
            end;
        end);
    else
        u1935 = nil;
    end;

    if u29 then
        table.insert(u30, coroutine.running());
        coroutine.yield();
    end;

    u29 = true;
    local v1937, v1938 = xpcall(run, debug.traceback, p1933, os_clock_ret);
    unlock();

    if u1935 then
        if u1935.state == "preparing" then
            u1935.state = u1935.dropped and "dropped" or "failed";
        elseif u1935.state == "plain" and u1935.go then
            playPlain(u1935);
        end;
    end;

    if v1937 then
        return v1938;
    end;

    warn("Shatter: " .. tostring(v1938));

    return nil;
end;

local u1939 = {};

local function warmMesh(p1940) -- Line: 5420
    -- upvalues: u1939 (copy), GeometryService (copy), u13 (copy)
    if u1939[p1940] then
        return;
    end;

    u1939[p1940] = true;
    local Instance_fromExisting_ret = Instance.fromExisting(p1940);
    Instance_fromExisting_ret.Archivable = true;
    local ExtentsCFrame = p1940.ExtentsCFrame;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.Size = Vector3.new(1, 1, 1);
    Part.CFrame = ExtentsCFrame;
    pcall(function() -- Line: 5428
        -- upvalues: GeometryService (ref), Instance_fromExisting_ret (copy), Part (copy), u13 (ref)
        for _, v in GeometryService:IntersectAsync(Instance_fromExisting_ret, { Part }, u13) do
            v:Destroy();
        end;
    end);
    Instance_fromExisting_ret:Destroy();
    Part:Destroy();
end;

local function warmMap(p1941) -- Line: 5438
    -- upvalues: ghostsIn (copy), u1 (copy), uprightAxis (copy), u618 (copy), trusty (copy), warmMesh (copy)
    ghostsIn(p1941);

    if not u1.WarmUp then
        return;
    end;

    local v1942 = {};

    for _, descendant in p1941:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Anchored and descendant.Transparency < 0.95) then
            local v1943, v1944, v1945, v1946;

            if descendant:IsA("PartOperation") then
                v1943 = descendant.ExtentsSize;
                v1944 = uprightAxis(descendant.ExtentsCFrame);

                if v1944 == 1 then
                    v1945 = v1943.Y;
                    v1946 = v1943.Z;
                elseif v1944 == 2 then
                    v1945 = v1943.X;
                    v1946 = v1943.Z;
                else
                    v1945 = v1943.X;
                    v1946 = v1943.Y;
                end;

                if v1945 * v1946 >= u1.MinFloorArea and math.min(v1945, v1946) >= u1.MinFloorWidth then
                    table.insert(v1942, descendant);
                end;
            else
                local v1947;

                if descendant:IsA("MeshPart") and (descendant.TextureID == "" and not descendant:FindFirstChildOfClass("SurfaceAppearance")) then
                    local ExtentsSize = descendant.ExtentsSize;

                    if ExtentsSize.Y >= 0.2 then
                        v1947 = ExtentsSize.Y <= math.min(ExtentsSize.X, ExtentsSize.Z) * 0.35;
                    else
                        v1947 = false;
                    end;
                else
                    v1947 = false;
                end;

                if v1947 then
                    v1943 = descendant.ExtentsSize;
                    v1944 = uprightAxis(descendant.ExtentsCFrame);

                    if v1944 == 1 then
                        v1945 = v1943.Y;
                        v1946 = v1943.Z;
                    elseif v1944 == 2 then
                        v1945 = v1943.X;
                        v1946 = v1943.Z;
                    else
                        v1945 = v1943.X;
                        v1946 = v1943.Y;
                    end;

                    if v1945 * v1946 >= u1.MinFloorArea and math.min(v1945, v1946) >= u1.MinFloorWidth then
                        table.insert(v1942, descendant);
                    end;
                end;
            end;
        end;
    end;

    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local os_clock_ret = os.clock();

    while not (LocalPlayer and (LocalPlayer.Character and LocalPlayer.Character.PrimaryPart)) and os.clock() - os_clock_ret < 10 do
        task.wait(0.25);
    end;

    while #v1942 > 0 and p1941.Parent == workspace do
        local v1948;

        if LocalPlayer then
            v1948 = LocalPlayer.Character;
        else
            v1948 = LocalPlayer;
        end;

        local v1949 = v1948 and (v1948.PrimaryPart and v1948.PrimaryPart.Position) or workspace.CurrentCamera.Focus.Position;
        local v1950 = (1 / 0);
        local v1951 = nil;

        for i, v in v1942 do
            local Magnitude = ((v.ExtentsCFrame.Position - v1949) * Vector3.new(1, 0, 1)).Magnitude;

            if Magnitude < v1950 then
                v1951 = i;
                v1950 = Magnitude;
            end;
        end;

        local table_remove_ret = table.remove(v1942, v1951);

        if table_remove_ret.Parent then
            if table_remove_ret:IsA("PartOperation") then
                if u618[table_remove_ret] == nil then
                    trusty(table_remove_ret);
                end;
            else
                warmMesh(table_remove_ret);
            end;

            task.wait();
        end;
    end;
end;

local u1952 = {};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local u1953 = { Vector3.new(0, 0, 0), Vector3.new(1, 0, 1), Vector3.new(-1, 0, 1), Vector3.new(1, 0, -1), Vector3.new(-1, 0, -1) };

local function rootJointOf(p1954, p1955) -- Line: 5486
    local RootJoint = p1955:FindFirstChild("RootJoint");

    if RootJoint and RootJoint:IsA("Motor6D") then
        return RootJoint;
    end;

    local LowerTorso = p1954:FindFirstChild("LowerTorso");

    if LowerTorso then
        LowerTorso = LowerTorso:FindFirstChild("Root");
    end;

    if LowerTorso and LowerTorso:IsA("Motor6D") then
        return LowerTorso;
    end;

    return nil;
end;

local function unsink(p1956) -- Line: 5499
    -- upvalues: u1952 (copy)
    local v1957 = u1952[p1956];

    if not v1957 then
        return;
    end;

    u1952[p1956] = nil;

    if v1957.joint.Parent and (v1957.joint.C0.Position - v1957.wrote.Position).Magnitude < 0.001 then
        v1957.joint.C0 = v1957.base;
    end;
end;

local function sinkNpcs(p1958) -- Line: 5510
    -- upvalues: u1 (copy), u16 (copy), u1952 (copy), RaycastParams_new_ret (copy), u1953 (copy), rootJointOf (copy)
    local v1959 = {};

    if u1.NpcSink then
        for _, v in u16 do
            if not (v.dead or v.space) then
                for _, v2 in v.craters do
                    if v2.surface then
                        table.insert(v1959, v2);
                    end;
                end;
            end;
        end;
    end;

    if #v1959 == 0 then
        for i in u1952 do
            local v1960 = u1952[i];

            if v1960 then
                u1952[i] = nil;

                if v1960.joint.Parent and (v1960.joint.C0.Position - v1960.wrote.Position).Magnitude < 0.001 then
                    v1960.joint.C0 = v1960.base;
                end;
            end;
        end;

        return;
    end;

    local Live = workspace:FindFirstChild("Live");

    if not Live then
        return;
    end;

    local Players = game:GetService("Players");
    RaycastParams_new_ret.FilterDescendantsInstances = { Live, workspace:FindFirstChild("Thrown") };
    local v1961 = {};

    for _, child in Live:GetChildren() do
        local v1962 = child:FindFirstChildOfClass("Humanoid");
        local v1963;

        if v1962 then
            v1963 = v1962.RootPart;
        else
            v1963 = v1962;
        end;

        if v1963 and (v1962.Health > 0 and not Players:GetPlayerFromCharacter(child)) then
            local v1964 = child;
            local v1965 = nil;

            for _, v in v1959 do
                local v1966 = v.frame:PointToObjectSpace(v1963.Position);

                if math.abs(v1966.X) <= v.size.X / 2 and math.abs(v1966.Z) <= v.size.Z / 2 then
                    v1965 = math.max(v1965 or (-1 / 0), v.surface);
                end;
            end;

            local v1967 = 0;

            if v1965 then
                local v1968 = v1963.Position.Y - v1963.Size.Y / 2 - (v1962.RigType == Enum.HumanoidRigType.R6 and 2 or v1962.HipHeight);
                local v1969 = 1 - (math.abs(v1968 - v1965) - u1.NpcSinkSnap) / u1.NpcSinkFade;
                local math_clamp_ret = math.clamp(v1969, 0, 1);

                if math_clamp_ret > 0 then
                    local v1970 = nil;

                    for _, v in u1953 do
                        local v1971 = workspace:Raycast(v1963.Position + v * u1.NpcSinkFeet, Vector3.new(0, -400, 0), RaycastParams_new_ret);

                        if v1971 and (not v1970 or v1970 < v1971.Position.Y) then
                            v1970 = v1971.Position.Y;
                        end;
                    end;

                    if v1970 then
                        v1967 = (v1968 - v1970) * math_clamp_ret;
                    end;
                end;
            end;

            local v1972 = u1952[v1964];

            if v1972 and not v1972.joint.Parent then
                u1952[v1964] = nil;
                v1972 = nil;
            end;

            if not v1972 and math.abs(v1967) > 0.05 then
                local v1973 = rootJointOf(v1964, v1963);

                if v1973 then
                    v1972 = {
                        offset = 0,
                        joint = v1973,
                        base = v1973.C0,
                        wrote = v1973.C0
                    };
                    u1952[v1964] = v1972;
                end;
            end;

            if v1972 then
                v1961[v1964] = true;

                if (v1972.joint.C0.Position - v1972.wrote.Position).Magnitude > 0.001 then
                    v1972.base = v1972.joint.C0;
                end;

                v1972.offset = v1972.offset + (v1967 - v1972.offset) * math.min(1, p1958 * u1.NpcSinkSpeed);

                if v1967 == 0 and math.abs(v1972.offset) < 0.02 then
                    local v1974 = u1952[v1964];

                    if v1974 then
                        u1952[v1964] = nil;

                        if v1974.joint.Parent and (v1974.joint.C0.Position - v1974.wrote.Position).Magnitude < 0.001 then
                            v1974.joint.C0 = v1974.base;
                        end;
                    end;
                else
                    v1972.wrote = CFrame.new(0, -v1972.offset, 0) * v1972.base;
                    v1972.joint.C0 = v1972.wrote;
                end;
            end;
        end;
    end;

    for i in u1952 do
        if not v1961[i] then
            local v1975 = u1952[i];

            if v1975 then
                u1952[i] = nil;

                if v1975.joint.Parent and (v1975.joint.C0.Position - v1975.wrote.Position).Magnitude < 0.001 then
                    v1975.joint.C0 = v1975.base;
                end;
            end;
        end;
    end;
end;

if game:GetService("RunService"):IsClient() then
    local u1976 = false;
    game:GetService("RunService").Heartbeat:Connect(function(p1977) -- Line: 5601
        -- upvalues: sinkNpcs (copy), u1976 (ref)
        local success, result = pcall(sinkNpcs, p1977);

        if not (success or u1976) then
            u1976 = true;
            warn("Shatter: npc sink " .. tostring(result));
        end;
    end);
    task.defer(function() -- Line: 5608
        -- upvalues: warmMap (copy), u29 (ref), u30 (copy), dropGone (copy), unlock (copy)
        local Map = workspace:FindFirstChild("Map");

        if Map then
            task.spawn(warmMap, Map);
        end;

        workspace.ChildAdded:Connect(function(p1978) -- Line: 5613
            -- upvalues: warmMap (ref)
            if p1978.Name == "Map" then
                task.defer(warmMap, p1978);
            end;
        end);
        workspace.ChildRemoved:Connect(function(p1979) -- Line: 5618
            -- upvalues: u29 (ref), u30 (ref), dropGone (ref), unlock (ref)
            if p1979.Name == "Map" then
                task.spawn(function() -- Line: 5620
                    -- upvalues: u29 (ref), u30 (ref), dropGone (ref), unlock (ref)
                    if u29 then
                        table.insert(u30, coroutine.running());
                        coroutine.yield();
                    end;

                    u29 = true;
                    pcall(dropGone);
                    unlock();
                end);
            end;
        end);
    end);
end;

return u1;