-- ModuleScript: Destruction
-- Path: ReplicatedStorage/Destruction

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local script_PartCache = require(script.PartCache);
local u1 = {
    VoxelSize = 2.65,
    VoxelScalar = Vector3.new(0.96, 0.96, 0.96),
    MaxVoxels = 64,
    BigSpan = 40,
    LiveSpan = 12,
    GridCell = 64,
    GridMin = 4000,
    GridSpan = 48,
    CoarseSpan = 8,
    EdgeBand = 1,
    SmallEdgeBand = 2,
    SmallSpan = 40,
    EdgeChance = 0.8,
    MixedShare = 0.35,
    Slice = true,
    Merge = true,
    SliceChunk = 40,
    BurnBand = 2,
    BurnReach = 1.6,
    BurnMaxSize = 2.5,
    LivePool = 700,
    WarmPool = 200,
    WarmCap = 3000,
    WarmBudget = 0.0015,
    RestoreInline = 120,
    TidyStep = 150,
    TrimAbove = 4000,
    TrimAfter = 45,
    TrimStep = 4,
    TrimEvery = 0.1,
    SupportedBy = {
        GrassTop = "Walls"
    },
    GuardRoots = {
        Walls = true,
        Tunnel = true
    },
    WholeGroups = {
        Tunnel = true
    },
    FloorClamp = {
        Walls = 434
    },
    BlacklistRise = 1,
    maxCoarse = 0,
    LiveBase = 1000000,
    LiveHolder = "DestructionPieces",
    ClassAttribute = "DestructionClass",
    SturdyClass = "Sturdy",
    SturdyClipBox = Vector3.new(2, 4, 0.5),
    SturdyFloorSlack = 0.5,
    SturdyFloorThin = 0.5,
    SturdyFloorUp = 0.9,
    DebrisGroup = "DestructionDebris",
    RubbleGroup = "DestructionRubble",
    DustGroup = "DestructionDust",
    ChunkTag = "DestructionChunk",
    RayGroup = "DestructionRay",
    FreshGroup = "DestructionFresh",
    FreshTime = 0.3,
    FreshMax = 3,
    MaxLaunch = 150,
    FreshCheck = 0.05,
    FreshPush = 10,
    ClashShrink = 0.75,
    OverlapSlack = 2.2,
    FreshSpeed = 20,
    FreshShrink = 0.85,
    FreshFriction = 0.05,
    WalkWake = false,
    WalkPush = false,
    SlickTime = 0.25,
    BodyFolder = "Live",
    ChunkySpan = 24,
    ChunkMass = 8,
    ChunkDensity = 0.35,
    ChunkFriction = 0.6,
    ChunkElasticity = 0.15,
    ScatterSpeed = 0.5,
    ScatterSpread = 0.3,
    ScatterSpin = 5,
    ScatterFan = 0.4,
    BlockRoom = 1.5,
    ColumnShare = 0.8,
    ColumnMax = 128,
    NudgeShare = 0.15,
    NudgeMax = 10,
    FloorSize = 200,
    currentMap = nil,
    overlapParams = nil,
    caches = {},
    groups = {},
    groupOf = {},
    homeOf = {},
    minVoxel = {},
    byId = {},
    didOf = {},
    wholePart = {},
    skip = {},
    Timing = {
        Cuts = 0,
        Query = 0,
        Split = 0,
        Render = 0
    },
    originalPartInfo = {},
    splitPartsToSourcePart = {},
    sourcePartToSplits = {},
    splitPartsToEntry = {},
    burnt = {},
    sturdy = {},
    guard = {},
    sturdyFloor = {},
    sturdyBottom = {},
    LocalHidden = {},
    LastRim = nil,
    chunks = {},
    falling = {},
    falls = {},
    FallKeySlack = 0.05,
    FallTail = 1.5,
    FallMaxTime = 12.75,
    CollapseGravity = 30,
    FallMinLeft = 0.4,
    FallTrimRise = 4,
    FallSinkRise = 3,
    FallBodyReach = 1.5,
    FootprintPad = 0.02
};
local CFrame_new_ret = CFrame.new(0, 10000, 15000);
u1.HideCFrame = CFrame_new_ret;
local CFrame_new_ret2 = CFrame.new(150000, 10000, 0);
local u2 = setmetatable({}, {
    __mode = "k"
});
local u3 = 0;

function u1.HideAt(p4) -- Line: 130
    -- upvalues: u2 (copy), u3 (ref), CFrame_new_ret2 (copy)
    local v5 = u2[p4];

    if not v5 then
        u3 = u3 + 1;
        local v6 = u3 % 65536;
        v5 = CFrame_new_ret2 + Vector3.new(v6 % 256 * 64, 0, v6 // 256 * 64);
        u2[p4] = v5;
    end;

    return v5;
end;

function u1.Parked(p7) -- Line: 142
    -- upvalues: CFrame_new_ret (copy)
    return p7.Y > CFrame_new_ret.Y * 0.5;
end;

local LiveBase = u1.LiveBase;
local u8 = setmetatable({}, {
    __mode = "k"
});
local u9 = setmetatable({}, {
    __mode = "k"
});
local u10 = setmetatable({}, {
    __mode = "k"
});
local u11 = {};
local u12 = {};
local u13 = 1;
local u14 = setmetatable({}, {
    __mode = "k"
});
local u15 = setmetatable({}, {
    __mode = "k"
});
local u16 = setmetatable({}, {
    __mode = "k"
});
local u17 = setmetatable({}, {
    __mode = "k"
});
local u18 = setmetatable({}, {
    __mode = "k"
});
local u19 = {};
local u20 = {};
local u21 = workspace:GetAttribute("DestructionTags") == true;
workspace:GetAttributeChangedSignal("DestructionTags"):Connect(function() -- Line: 160
    -- upvalues: u21 (ref)
    u21 = workspace:GetAttribute("DestructionTags") == true;
end);

local function loosePart(p22) -- Line: 164
    if p22.ClassName == "Part" then
        return p22.Shape ~= Enum.PartType.Block;
    end;

    return p22:IsA("WedgePart") or p22:IsA("CornerWedgePart");
end;

local function cacheKeyForPart(p23) -- Line: 171
    -- upvalues: u8 (copy)
    local v24 = u8[p23];

    if not v24 then
        local Name = p23.Material.Name;
        local Attribute = p23:GetAttribute("CullGlass");
        local v25 = type(Attribute) == "number" and Attribute and Attribute or p23.Transparency;

        if Name == "Neon" then
            v24 = Name .. Color3.new(0, 0, 0):ToHex() .. v25;
        else
            v24 = Name .. p23.Color:ToHex() .. v25;
        end;

        u8[p23] = v24;
    end;

    return v24;
end;

u1.cacheKeyForPart = cacheKeyForPart;

local function clearGlass(p26) -- Line: 188
    local Attribute = p26:GetAttribute("CullGlass");

    if type(Attribute) == "number" then
        p26.Transparency = Attribute;
    end;
end;

local function cachesOf(p27) -- Line: 195
    -- upvalues: u1 (copy)
    local v28;

    if p27 then
        v28 = u1.groupOf[p27];
    else
        v28 = p27;
    end;

    if not v28 then
        return u1.caches, u1.currentMap;
    end;

    if v28.SturdyHolder and u1.sturdy[p27] then
        return v28.SturdyCaches, v28.SturdyHolder;
    end;

    return v28.Caches, v28.Holder;
end;

local GetComponents = CFrame.new().GetComponents;

local function boxCollision(p29, p30, p31, p32) -- Line: 208
    -- upvalues: GetComponents (copy)
    local v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44 = GetComponents(p29);
    local v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56 = GetComponents(p31);
    local v57 = p30.X * 0.5;
    local v58 = p30.Y * 0.5;
    local v59 = p30.Z * 0.5;
    local v60 = p32.X * 0.5;
    local v61 = p32.Y * 0.5;
    local v62 = p32.Z * 0.5;
    local v63 = v45 - v33;
    local v64 = v46 - v34;
    local v65 = v47 - v35;
    local v66 = v36 * v48 + v39 * v51 + v42 * v54;
    local v67 = v36 * v49 + v39 * v52 + v42 * v55;
    local v68 = v36 * v50 + v39 * v53 + v42 * v56;
    local v69 = v37 * v48 + v40 * v51 + v43 * v54;
    local v70 = v37 * v49 + v40 * v52 + v43 * v55;
    local v71 = v37 * v50 + v40 * v53 + v43 * v56;
    local v72 = v38 * v48 + v41 * v51 + v44 * v54;
    local v73 = v38 * v49 + v41 * v52 + v44 * v55;
    local v74 = v38 * v50 + v41 * v53 + v44 * v56;
    local v75 = math.abs(v66) + 1e-6;
    local v76 = math.abs(v67) + 1e-6;
    local v77 = math.abs(v68) + 1e-6;
    local v78 = math.abs(v69) + 1e-6;
    local v79 = math.abs(v70) + 1e-6;
    local v80 = math.abs(v71) + 1e-6;
    local v81 = math.abs(v72) + 1e-6;
    local v82 = math.abs(v73) + 1e-6;
    local v83 = math.abs(v74) + 1e-6;
    local v84 = v63 * v36 + v64 * v39 + v65 * v42;
    local v85 = v63 * v37 + v64 * v40 + v65 * v43;
    local v86 = v63 * v38 + v64 * v41 + v65 * v44;

    if math.abs(v84) > v57 + v60 * v75 + v61 * v76 + v62 * v77 then
        return false;
    end;

    if math.abs(v85) > v58 + v60 * v78 + v61 * v79 + v62 * v80 then
        return false;
    end;

    if math.abs(v86) > v59 + v60 * v81 + v61 * v82 + v62 * v83 then
        return false;
    end;

    if math.abs(v63 * v48 + v64 * v51 + v65 * v54) > v57 * v75 + v58 * v78 + v59 * v81 + v60 then
        return false;
    end;

    if math.abs(v63 * v49 + v64 * v52 + v65 * v55) > v57 * v76 + v58 * v79 + v59 * v82 + v61 then
        return false;
    end;

    if math.abs(v63 * v50 + v64 * v53 + v65 * v56) > v57 * v77 + v58 * v80 + v59 * v83 + v62 then
        return false;
    end;

    if math.abs(v86 * v69 - v85 * v72) > v58 * v81 + v59 * v78 + v61 * v77 + v62 * v76 then
        return false;
    end;

    if math.abs(v86 * v70 - v85 * v73) > v58 * v82 + v59 * v79 + v60 * v77 + v62 * v75 then
        return false;
    end;

    if math.abs(v86 * v71 - v85 * v74) > v58 * v83 + v59 * v80 + v60 * v76 + v61 * v75 then
        return false;
    end;

    if math.abs(v84 * v72 - v86 * v66) > v57 * v81 + v59 * v75 + v61 * v80 + v62 * v79 then
        return false;
    end;

    if math.abs(v84 * v73 - v86 * v67) > v57 * v82 + v59 * v76 + v60 * v80 + v62 * v78 then
        return false;
    end;

    if math.abs(v84 * v74 - v86 * v68) > v57 * v83 + v59 * v77 + v60 * v79 + v61 * v78 then
        return false;
    end;

    if math.abs(v85 * v66 - v84 * v69) > v57 * v78 + v58 * v75 + v61 * v83 + v62 * v82 then
        return false;
    end;

    if math.abs(v85 * v67 - v84 * v70) > v57 * v79 + v58 * v76 + v60 * v83 + v62 * v81 then
        return false;
    end;

    return math.abs(v85 * v68 - v84 * v71) <= v57 * v80 + v58 * v77 + v60 * v82 + v61 * v81;
end;

local function boxSphereCollision(p87, p88, p89, p90) -- Line: 254
    local v91 = p87:PointToObjectSpace(p89);
    local v92 = p88.X * 0.5;
    local v93 = p88.Y * 0.5;
    local v94 = p88.Z * 0.5;
    local X = v91.X;
    local Y = v91.Y;
    local Z = v91.Z;
    local v95 = v92 < X and X - v92 or (X < -v92 and X + v92 or 0);
    local v96 = v93 < Y and Y - v93 or (Y < -v93 and Y + v93 or 0);
    local v97 = v94 < Z and Z - v94 or (Z < -v94 and Z + v94 or 0);

    return v95 * v95 + v96 * v96 + v97 * v97 < p90 * p90;
end;

local function insideBox(p98, p99, p100) -- Line: 264
    -- upvalues: GetComponents (copy)
    local v101 = p98:ToObjectSpace(p100.CFrame);
    local _, _, _, v102, v103, v104, v105, v106, v107, v108, v109, v110 = GetComponents(v101);
    local v111 = p100.Size * 0.5;
    local v112 = math.abs(v102) * v111.X + math.abs(v103) * v111.Y + math.abs(v104) * v111.Z;
    local v113 = math.abs(v105) * v111.X + math.abs(v106) * v111.Y + math.abs(v107) * v111.Z;
    local v114 = math.abs(v108) * v111.X + math.abs(v109) * v111.Y + math.abs(v110) * v111.Z;
    local Position = v101.Position;
    local v115;

    if math.abs(Position.X) + v112 <= p99.X * 0.5 and math.abs(Position.Y) + v113 <= p99.Y * 0.5 then
        v115 = math.abs(Position.Z) + v114 <= p99.Z * 0.5;
    else
        v115 = false;
    end;

    return v115;
end;

local function insideSphere(p116, p117, p118) -- Line: 275
    local v119 = p118.CFrame:PointToObjectSpace(p116);
    local v120 = p118.Size * 0.5;
    local v121 = math.abs(v119.X) + v120.X;
    local v122 = math.abs(v119.Y) + v120.Y;
    local v123 = math.abs(v119.Z) + v120.Z;

    return v121 * v121 + v122 * v122 + v123 * v123 <= p117 * p117;
end;

local function splitPart(p124, p125, p126) -- Line: 282
    local Size = p124.Size;
    local v127, v128;

    if p125 == "X" then
        v127 = Vector3.new(Size.X / 2, Size.Y, Size.Z);
        v128 = Vector3.new(p126 / 4, 0, 0);
    elseif p125 == "Y" then
        v127 = Vector3.new(Size.X, Size.Y / 2, Size.Z);
        v128 = Vector3.new(0, p126 / 4, 0);
    else
        v127 = Vector3.new(Size.X, Size.Y, Size.Z / 2);
        v128 = Vector3.new(0, 0, p126 / 4);
    end;

    return {
        Size = v127,
        Part = p124.Part,
        CFrame = p124.CFrame * CFrame.new(-v128),
        Regions = p124.Regions,
        Voxel = p124.Voxel,
        V = p124.V,
        FloorY = p124.FloorY,
        Up = p124
    }, {
        Size = v127,
        Part = p124.Part,
        CFrame = p124.CFrame * CFrame.new(v128),
        Regions = p124.Regions,
        Voxel = p124.Voxel,
        V = p124.V,
        FloorY = p124.FloorY,
        Up = p124
    };
end;

local function standing(p129, p130) -- Line: 299
    local RightVector = p129.RightVector;
    local UpVector = p129.UpVector;
    local LookVector = p129.LookVector;

    if math.abs(UpVector.Y) >= 0.999 then
        local v131 = 2;
        local Y = p130.Y;

        if UpVector.Y > 0 then
            return v131, Y, 1;
        end;

        return v131, Y, -1;
    end;

    if math.abs(RightVector.Y) >= 0.999 then
        local v132 = 1;
        local X = p130.X;

        if RightVector.Y > 0 then
            return v132, X, 1;
        end;

        return v132, X, -1;
    end;

    if math.abs(LookVector.Y) < 0.999 then
        return nil;
    end;

    local v133 = 3;
    local Z = p130.Z;

    if LookVector.Y > 0 then
        return v133, Z, -1;
    end;

    return v133, Z, 1;
end;

u1.Standing = standing;

local function splitAtFloor(p134) -- Line: 313
    -- upvalues: standing (copy)
    local FloorY = p134.FloorY;
    local CFrame2 = p134.CFrame;
    local Size = p134.Size;

    if not FloorY then
        return;
    end;

    local v135, v136, v137 = standing(CFrame2, Size);

    if not v135 then
        return;
    end;

    local v138 = v136 / 2;
    local v139 = CFrame2.Y - v138;
    local v140 = CFrame2.Y + v138;

    if FloorY - 0.05 > v139 and v140 > FloorY + 0.05 then
        local v141 = FloorY - v139;
        local v142 = v140 - FloorY;
        local v143 = v137 * (v141 / 2 - v138);
        local v144 = v137 * (v138 - v142 / 2);
        local v145, v146, v147, v148;

        if v135 == 1 then
            v145 = Vector3.new(v141, Size.Y, Size.Z);
            v146 = Vector3.new(v142, Size.Y, Size.Z);
            v147 = CFrame2 * CFrame.new(v143, 0, 0);
            v148 = CFrame2 * CFrame.new(v144, 0, 0);
        elseif v135 == 2 then
            v145 = Vector3.new(Size.X, v141, Size.Z);
            v146 = Vector3.new(Size.X, v142, Size.Z);
            v147 = CFrame2 * CFrame.new(0, v143, 0);
            v148 = CFrame2 * CFrame.new(0, v144, 0);
        else
            v145 = Vector3.new(Size.X, Size.Y, v141);
            v146 = Vector3.new(Size.X, Size.Y, v142);
            v147 = CFrame2 * CFrame.new(0, 0, v143);
            v148 = CFrame2 * CFrame.new(0, 0, v144);
        end;

        return {
            Size = v145,
            Part = p134.Part,
            CFrame = v147,
            Regions = p134.Regions,
            Voxel = p134.Voxel,
            V = p134.V,
            FloorY = FloorY,
            Up = p134
        }, {
            Size = v146,
            Part = p134.Part,
            CFrame = v148,
            Regions = p134.Regions,
            Voxel = p134.Voxel,
            V = p134.V,
            FloorY = FloorY,
            Up = p134
        };
    end;
end;

local function mul32(p149, p150) -- Line: 345
    local v151 = p149 % 65536;
    local v152 = p150 % 65536;

    return ((p149 // 65536 * v152 + v151 * (p150 // 65536)) % 65536 * 65536 + v151 * v152) % 4294967296;
end;

local function mix32(p153) -- Line: 351
    local bit32_rshift_ret = bit32.rshift(p153, 16);
    local bit32_bxor_ret = bit32.bxor(p153, bit32_rshift_ret);
    local v154 = bit32_bxor_ret % 65536;
    local v155 = ((bit32_bxor_ret // 65536 * 51819 + v154 * 34283) % 65536 * 65536 + v154 * 51819) % 4294967296;
    local bit32_rshift_ret2 = bit32.rshift(v155, 13);
    local bit32_bxor_ret2 = bit32.bxor(v155, bit32_rshift_ret2);
    local v156 = bit32_bxor_ret2 % 65536;
    local v157 = ((bit32_bxor_ret2 // 65536 * 44597 + v156 * 49842) % 65536 * 65536 + v156 * 44597) % 4294967296;
    local bit32_rshift_ret3 = bit32.rshift(v157, 16);

    return bit32.bxor(v157, bit32_rshift_ret3);
end;

local function cellRoll(p158, p159) -- Line: 359
    local bit32_bxor_ret = bit32.bxor(p159 % 4294967296, 2654435769);
    local bit32_rshift_ret = bit32.rshift(bit32_bxor_ret, 16);
    local bit32_bxor_ret2 = bit32.bxor(bit32_bxor_ret, bit32_rshift_ret);
    local v160 = bit32_bxor_ret2 % 65536;
    local v161 = ((bit32_bxor_ret2 // 65536 * 51819 + v160 * 34283) % 65536 * 65536 + v160 * 51819) % 4294967296;
    local bit32_rshift_ret2 = bit32.rshift(v161, 13);
    local bit32_bxor_ret3 = bit32.bxor(v161, bit32_rshift_ret2);
    local v162 = bit32_bxor_ret3 % 65536;
    local v163 = ((bit32_bxor_ret3 // 65536 * 44597 + v162 * 49842) % 65536 * 65536 + v162 * 44597) % 4294967296;
    local bit32_rshift_ret3 = bit32.rshift(v163, 16);
    local bit32_bxor_ret4 = bit32.bxor(v163, bit32_rshift_ret3);
    local v164 = math.floor(p158.X * 4 + 0.5) % 1048576;
    local bit32_bxor_ret5 = bit32.bxor(bit32_bxor_ret4, v164);
    local bit32_rshift_ret4 = bit32.rshift(bit32_bxor_ret5, 16);
    local bit32_bxor_ret6 = bit32.bxor(bit32_bxor_ret5, bit32_rshift_ret4);
    local v165 = bit32_bxor_ret6 % 65536;
    local v166 = ((bit32_bxor_ret6 // 65536 * 51819 + v165 * 34283) % 65536 * 65536 + v165 * 51819) % 4294967296;
    local bit32_rshift_ret5 = bit32.rshift(v166, 13);
    local bit32_bxor_ret7 = bit32.bxor(v166, bit32_rshift_ret5);
    local v167 = bit32_bxor_ret7 % 65536;
    local v168 = ((bit32_bxor_ret7 // 65536 * 44597 + v167 * 49842) % 65536 * 65536 + v167 * 44597) % 4294967296;
    local bit32_rshift_ret6 = bit32.rshift(v168, 16);
    local bit32_bxor_ret8 = bit32.bxor(v168, bit32_rshift_ret6);
    local v169 = math.floor(p158.Y * 4 + 0.5) % 1048576;
    local bit32_bxor_ret9 = bit32.bxor(bit32_bxor_ret8, v169);
    local bit32_rshift_ret7 = bit32.rshift(bit32_bxor_ret9, 16);
    local bit32_bxor_ret10 = bit32.bxor(bit32_bxor_ret9, bit32_rshift_ret7);
    local v170 = bit32_bxor_ret10 % 65536;
    local v171 = ((bit32_bxor_ret10 // 65536 * 51819 + v170 * 34283) % 65536 * 65536 + v170 * 51819) % 4294967296;
    local bit32_rshift_ret8 = bit32.rshift(v171, 13);
    local bit32_bxor_ret11 = bit32.bxor(v171, bit32_rshift_ret8);
    local v172 = bit32_bxor_ret11 % 65536;
    local v173 = ((bit32_bxor_ret11 // 65536 * 44597 + v172 * 49842) % 65536 * 65536 + v172 * 44597) % 4294967296;
    local bit32_rshift_ret9 = bit32.rshift(v173, 16);
    local bit32_bxor_ret12 = bit32.bxor(v173, bit32_rshift_ret9);
    local v174 = math.floor(p158.Z * 4 + 0.5) % 1048576;
    local bit32_bxor_ret13 = bit32.bxor(bit32_bxor_ret12, v174);
    local bit32_rshift_ret10 = bit32.rshift(bit32_bxor_ret13, 16);
    local bit32_bxor_ret14 = bit32.bxor(bit32_bxor_ret13, bit32_rshift_ret10);
    local v175 = bit32_bxor_ret14 % 65536;
    local v176 = ((bit32_bxor_ret14 // 65536 * 51819 + v175 * 34283) % 65536 * 65536 + v175 * 51819) % 4294967296;
    local bit32_rshift_ret11 = bit32.rshift(v176, 13);
    local bit32_bxor_ret15 = bit32.bxor(v176, bit32_rshift_ret11);
    local v177 = bit32_bxor_ret15 % 65536;
    local v178 = ((bit32_bxor_ret15 // 65536 * 44597 + v177 * 49842) % 65536 * 65536 + v177 * 44597) % 4294967296;
    local bit32_rshift_ret12 = bit32.rshift(v178, 16);

    return bit32.bxor(v178, bit32_rshift_ret12) / 4294967296;
end;

local function edgeChance(p179) -- Line: 367
    -- upvalues: u1 (copy)
    local Position = p179.CFrame.Position;
    local V = p179.V;
    local v180 = 0;

    for i, v in p179.Regions do
        local v181 = V[i] * v.Band;

        if v181 > 0 then
            local v182;

            if v.Kind == "Box" then
                local v183 = v.CFrame:PointToObjectSpace(Position);
                local v184 = v.Size * 0.5;
                local v185 = math.abs(v183.X) - v184.X;
                local math_max_ret = math.max(v185, 0);
                local v186 = math.abs(v183.Y) - v184.Y;
                local math_max_ret2 = math.max(v186, 0);
                local v187 = math.abs(v183.Z) - v184.Z;
                local math_max_ret3 = math.max(v187, 0);
                v182 = math.sqrt(math_max_ret * math_max_ret + math_max_ret2 * math_max_ret2 + math_max_ret3 * math_max_ret3);
            else
                v182 = math.max((Position - v.Center).Magnitude - v.Radius, 0);
            end;

            local v188 = u1.EdgeChance * math.clamp(1 - v182 / v181, 0, 1);

            if v180 < v188 then
                v180 = v188;
            end;
        end;
    end;

    return v180;
end;

local function dividePart(p189, p190) -- Line: 394
    -- upvalues: splitPart (copy)
    local Size = p189.Size;
    local math_max_ret = math.max(Size.X, Size.Y, Size.Z);

    if p190 >= math_max_ret or p190 >= math_max_ret / 2 then
        return p189, nil, true;
    end;

    local v191, v192 = splitPart(p189, math_max_ret == Size.X and "X" or (math_max_ret == Size.Y and "Y" or "Z"), math_max_ret);

    return v191, v192, math.max(v191.Size.X, v191.Size.Y, v191.Size.Z) <= p190;
end;

local function resetPartProps(p193) -- Line: 405
    -- upvalues: u1 (copy), u17 (copy), CollectionService (copy), u14 (copy), u15 (copy), u16 (copy), u10 (copy)
    u1.Unghost(p193);
    u1.splitPartsToEntry[p193] = nil;
    u1.splitPartsToSourcePart[p193] = nil;
    u1.falling[p193] = nil;
    local v194 = u17[p193];

    if v194 then
        u17[p193] = nil;
        p193.Size = v194;
    end;

    local v195 = u1.chunks[p193];

    if v195 then
        u1.chunks[p193] = nil;

        if v195.Tagged then
            v195.Tagged = nil;
            p193:SetAttribute("ChunkId", nil);
            CollectionService:RemoveTag(p193, u1.ChunkTag);
        end;
    end;

    p193.Anchored = true;
    p193.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    p193.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    p193.LocalTransparencyModifier = 0;
    local v196 = u14[p193];

    if v196 ~= nil then
        u14[p193] = nil;
        p193.CustomPhysicalProperties = v196 or nil;
        p193.CollisionGroup = u15[p193] or p193.CollisionGroup;
        u15[p193] = nil;
        local v197 = u16[p193];

        if v197 then
            u16[p193] = nil;
            p193.CanCollide = v197[1];
            p193.CanQuery = v197[2];

            if v197[3] ~= nil then
                p193.CanTouch = v197[3];
                p193.CastShadow = v197[4];
            end;
        end;
    end;

    if u1.LocalHidden[p193] then
        u1.LocalHidden[p193] = nil;

        if u1.Reveal then
            u1.Reveal(p193);
        end;
    end;

    local v198 = u1.burnt[p193];

    if v198 then
        u1.burnt[p193] = nil;

        if v198.Tween then
            v198.Tween:Cancel();
        end;

        p193.Color = v198[1];
        p193.Material = v198[2];
    end;

    local v199 = u10[p193];

    if v199 then
        p193.Name = v199;
        u10[p193] = nil;
    end;
end;

local function release(p200, p201, p202) -- Line: 467
    -- upvalues: resetPartProps (copy), u1 (copy)
    if p201 and not (p201.Final or (p201.WasFinal or (p201.Weak or (p201.UID or (not p200.Anchored or p200.LocalTransparencyModifier ~= 0))))) then
        u1.splitPartsToEntry[p200] = nil;
        u1.splitPartsToSourcePart[p200] = nil;

        if u1.LocalHidden[p200] then
            u1.LocalHidden[p200] = nil;

            if u1.Reveal then
                u1.Reveal(p200);
            end;
        end;

        local v203 = u1.burnt[p200];

        if v203 then
            u1.burnt[p200] = nil;

            if v203.Tween then
                v203.Tween:Cancel();
            end;

            p200.Color = v203[1];
            p200.Material = v203[2];
        end;
    else
        resetPartProps(p200);
        p200.CollisionGroup = u1.RubbleGroup;
    end;

    if p202 then
        p202:MakeAvailable(p200);
    end;
end;

local function sortKey(p204) -- Line: 495
    -- upvalues: u1 (copy)
    local v205 = u1.didOf[p204];

    if v205 then
        return v205, 0, 0, 0;
    end;

    local v206 = u1.splitPartsToSourcePart[p204];
    local Position = p204.Position;

    return v206 and u1.didOf[v206] or 0, Position.X, Position.Y, Position.Z;
end;

local function deterministic(p207) -- Line: 505
    -- upvalues: u1 (copy)
    local table_create_ret = table.create(#p207);

    for i, v in p207 do
        local v208 = u1.didOf[v];
        local v209, v210, v211;

        if v208 then
            v209 = 0;
            v210 = 0;
            v211 = 0;
        else
            local v212 = u1.splitPartsToSourcePart[v];
            local Position = v.Position;
            v208 = v212 and u1.didOf[v212] or 0;
            v209 = Position.X;
            v210 = Position.Y;
            v211 = Position.Z;
        end;

        table_create_ret[i] = {
            v,
            v208,
            v209,
            v210,
            v211
        };
    end;

    table.sort(table_create_ret, function(p213, p214) -- Line: 511
        if p213[2] ~= p214[2] then
            return p213[2] < p214[2];
        end;

        if p213[3] ~= p214[3] then
            return p213[3] < p214[3];
        end;

        if p213[4] == p214[4] then
            return p213[5] < p214[5];
        end;

        return p213[4] < p214[4];
    end);

    for i, v in table_create_ret do
        p207[i] = v[1];
    end;

    return p207;
end;

local function candidate(p215) -- Line: 523
    -- upvalues: u1 (copy), u11 (copy)
    local v216;

    if p215.ClassName == "Part" then
        v216 = not u1.skip[p215] and (not (u11[p215] or u1.chunks[p215]) and (not u1.falling[p215] and p215.Anchored)) and p215.Shape == Enum.PartType.Block;
    else
        v216 = false;
    end;

    return v216;
end;

local function aabb(p217, p218) -- Line: 527
    -- upvalues: GetComponents (copy)
    local v219, v220, v221, v222, v223, v224, v225, v226, v227, v228, v229, v230 = GetComponents(p217);
    local v231 = p218.X * 0.5;
    local v232 = p218.Y * 0.5;
    local v233 = p218.Z * 0.5;
    local v234 = math.abs(v222) * v231 + math.abs(v223) * v232 + math.abs(v224) * v233;
    local v235 = math.abs(v225) * v231 + math.abs(v226) * v232 + math.abs(v227) * v233;
    local v236 = math.abs(v228) * v231 + math.abs(v229) * v232 + math.abs(v230) * v233;

    return v219 - v234, v220 - v235, v221 - v236, v219 + v234, v220 + v235, v221 + v236;
end;

local function render(p237, p238, p239, p240, p241, p242, p243, p244) -- Line: 536
    -- upvalues: u1 (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy), cacheKeyForPart (copy), script_PartCache (copy), u10 (copy), u8 (copy), release (copy)
    local originalPartInfo = u1.originalPartInfo;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local os_clock_ret = os.clock();
    local table_create_ret = table.create(256);
    local table_create_ret2 = table.create(256);
    local v245 = {};
    local v246 = {};
    local v247 = {};
    local v248 = {};

    for _, v in p237 do
        local v249 = v[1];
        local v250 = v[2];
        local v251 = v250[1];

        if #v250 == 1 and (v251.OwnedPart == v249 and not v251.Final) then
            if originalPartInfo[v249] == v251 then
                originalPartInfo[v249] = nil;
            end;
        else
            local u3;
            local v252 = 0;

            while true do
                if v252 == 0 then
                    v252 = -1;

                    if p238 then
                        v252 = 2;
                        continue;
                    end;

                    v252 = 1;
                    continue;
                elseif v252 == 1 then
                    v252 = -1;

                    if #v250 == 0 and not p238 then
                        local v253 = originalPartInfo[v249] or u1.splitPartsToEntry[v249];

                        if v253 and splitPartsToSourcePart[v249] then
                            v253.Final = true;
                            v253.WasFinal = true;
                            v253.InPlace = true;
                        end;

                        table.insert(p239, v249);
                        table.insert(p240, v253);

                        if originalPartInfo[v249] then
                            local v254 = sourcePartToSplits[v249];

                            if v254 then
                                v254.LastCut = os_clock_ret;
                            else
                                sourcePartToSplits[v249] = {
                                    LastCut = os_clock_ret
                                };
                            end;
                        else
                            local v255 = splitPartsToSourcePart[v249];

                            if v255 then
                                v255 = sourcePartToSplits[v255];
                            end;

                            if v255 then
                                v255.LastCut = os_clock_ret;
                            end;
                        end;
                    else
                        if not p238 then
                            table.insert(table_create_ret, v249);
                            local v256 = u2[v249];

                            if not v256 then
                                u3 = u3 + 1;
                                local v257 = u3 % 65536;
                                v256 = CFrame_new_ret2 + Vector3.new(v257 % 256 * 64, 0, v257 // 256 * 64);
                                u2[v249] = v256;
                            end;

                            table.insert(table_create_ret2, v256);

                            if splitPartsToSourcePart[v249] then
                                table.insert(v248, v249);
                            end;
                        end;

                        local v258 = splitPartsToSourcePart[v249];
                        local v259;

                        if v258 then
                            v259 = sourcePartToSplits[v258];

                            if v259 then
                                v259.LastCut = os_clock_ret;
                            else
                                v259 = {
                                    LastCut = os_clock_ret
                                };
                            end;
                        else
                            v259 = sourcePartToSplits[v249] or {
                                LastCut = os_clock_ret
                            };
                            v259.LastCut = os_clock_ret;
                        end;

                        local v260 = v258 or v249;
                        local v261 = cacheKeyForPart(v260);
                        local v262;

                        if v260 then
                            v262 = u1.groupOf[v260];
                        else
                            v262 = v260;
                        end;

                        local v263, v264;

                        if v262 then
                            if v262.SturdyHolder and u1.sturdy[v260] then
                                v263 = v262.SturdyCaches;
                                v264 = v262.SturdyHolder;
                            else
                                v263 = v262.Caches;
                                v264 = v262.Holder;
                            end;
                        else
                            v263 = u1.caches;
                            v264 = u1.currentMap;
                        end;

                        local v265 = v263[v261];

                        if not v265 then
                            local v266 = v249:Clone();
                            v266:ClearAllChildren();
                            local Attribute = v266:GetAttribute("CullGlass");

                            if type(Attribute) == "number" then
                                v266.Transparency = Attribute;
                            end;

                            v266:SetAttribute("DID", nil);
                            v266:SetAttribute("DHome", nil);
                            v266:SetAttribute("Floor", nil);
                            v266.CollisionGroup = u1.RubbleGroup;
                            v265 = script_PartCache.new(v266, v264, 25);
                            v263[v261] = v265;
                        end;

                        v246[v265] = v246[v265] or 0;

                        for _, v2 in v250 do
                            v246[v265] = v246[v265] + 1;
                            v2.CacheKey = v261;
                            v2.Cache = v265;
                            v2.Temp = v260;

                            if v2.OwnedPart then
                                v2.Start = os.clock();
                            else
                                v245[v2] = true;
                                table.insert(v247, v2);

                                if v260:GetAttribute("NoDebris") then
                                    v2.JustDelete = true;
                                elseif v2.Final then
                                    table.insert(p240, v2);
                                end;
                            end;
                        end;

                        table.insert(v259, v250);
                        sourcePartToSplits[v260] = v259;
                    end;

                    v252 = 3;
                    continue;
                elseif v252 == 2 then
                    v252 = -1;
                    local v267 = originalPartInfo[v249];

                    if v267 and (v267.Final and not v267.AlreadySplit) then
                        table.insert(p240, v267);
                        table.insert(p239, v267.OwnedPart);
                        local v268 = sourcePartToSplits[v249];

                        if v268 then
                            v268.LastCut = os_clock_ret;
                        else
                            sourcePartToSplits[v249] = {
                                LastCut = os_clock_ret
                            };
                        end;

                        v267.WasFinal = true;
                    else
                        local v269 = splitPartsToSourcePart[v249];
                        local v270;

                        if v269 then
                            if #v250 == 1 and v251.OwnedPart == v249 then
                                v270 = v251.Final and u1.splitPartsToEntry[v249];
                            else
                                v270 = false;
                            end;
                        else
                            v270 = v269;
                        end;

                        if not v270 or v270.OwnedPart ~= v249 then
                            if not p244 then
                                table.insert(table_create_ret, v249);
                                local v271 = u2[v249];

                                if not v271 then
                                    u3 = u3 + 1;
                                    local v272 = u3 % 65536;
                                    v271 = CFrame_new_ret2 + Vector3.new(v272 % 256 * 64, 0, v272 // 256 * 64);
                                    u2[v249] = v271;
                                end;

                                table.insert(table_create_ret2, v271);

                                if splitPartsToSourcePart[v249] then
                                    table.insert(v248, v249);
                                end;
                            end;

                            v252 = 1;
                            continue;
                        end;

                        v270.Final = true;
                        v270.WasFinal = true;
                        v270.InPlace = true;
                        table.insert(p240, v270);
                        table.insert(p239, v249);
                        local v273 = sourcePartToSplits[v269];

                        if v273 then
                            v273.LastCut = os_clock_ret;
                        end;
                    end;

                    v252 = 3;
                    continue;
                elseif v252 == 3 then
                    v252 = -1;
                    break;
                else
                    break;
                end;
            end;
        end;
    end;

    local v274 = p243 or (p241.MaxVoxels or u1.MaxVoxels);

    if v274 < #p240 then
        if typeof(p242) == "CFrame" then
            p242 = p242.Position or p242;
        end;

        local v275 = {};

        for _, v in p240 do
            if v then
                v.Distance = (p242 - v.CFrame.Position).Magnitude;
                table.insert(v275, v);
            end;
        end;

        table.sort(v275, function(p276, p277) -- Line: 691
            if p276.Distance ~= p277.Distance then
                return p276.Distance < p277.Distance;
            end;

            local Position = p276.CFrame.Position;
            local Position2 = p277.CFrame.Position;

            if Position.X ~= Position2.X then
                return Position.X < Position2.X;
            end;

            if Position.Y == Position2.Y then
                return Position.Z < Position2.Z;
            end;

            return Position.Y < Position2.Y;
        end);
        table.clear(p239);
        table.clear(p240);
        local v278 = 0;

        for _, v in v275 do
            if v.Final and not v.OwnedPart then
                if v278 < v274 then
                    v278 = v278 + 1;
                    table.insert(p240, v);
                else
                    v.Final = false;
                    v245[v] = nil;
                end;
            elseif v.OwnedPart then
                if p238 then
                    if v.InPlace and v278 < v274 then
                        v278 = v278 + 1;
                        table.insert(p240, v);
                        table.insert(p239, v.OwnedPart);
                    elseif v.InPlace then
                        v.Final = false;
                        v.WasFinal = nil;
                        v.InPlace = nil;
                        table.insert(table_create_ret, v.OwnedPart);
                        local OwnedPart = v.OwnedPart;
                        local v279 = u2[OwnedPart];

                        if not v279 then
                            u3 = u3 + 1;
                            local v280 = u3 % 65536;
                            v279 = CFrame_new_ret2 + Vector3.new(v280 % 256 * 64, 0, v280 // 256 * 64);
                            u2[OwnedPart] = v279;
                        end;

                        table.insert(table_create_ret2, v279);
                        table.insert(v248, v.OwnedPart);
                    else
                        table.insert(table_create_ret, v.OwnedPart);
                        local OwnedPart = v.OwnedPart;
                        local v281 = u2[OwnedPart];

                        if not v281 then
                            u3 = u3 + 1;
                            local v282 = u3 % 65536;
                            v281 = CFrame_new_ret2 + Vector3.new(v282 % 256 * 64, 0, v282 // 256 * 64);
                            u2[OwnedPart] = v281;
                        end;

                        table.insert(table_create_ret2, v281);
                        v.OwnedPart = nil;
                    end;
                else
                    table.insert(p240, v);
                    table.insert(p239, v.OwnedPart);
                end;
            end;
        end;
    end;

    for _, v in p240 do
        local v283 = v.InPlace and v.OwnedPart;

        if v283 and not u10[v283] then
            u10[v283] = v283.Name;
            v283.Name = "DestroyedPart";
            v283.Size = v.Size * u1.VoxelScalar;
        end;
    end;

    for i, v in v246 do
        if #i.parts < v then
            i:ExpandCache(v - #i.parts);
        end;
    end;

    for _, v in v247 do
        if v245[v] and not (v.Final and v.JustDelete) then
            local v284 = v.Cache:Get();
            u8[v284] = v.CacheKey;
            u1.splitPartsToEntry[v284] = v;
            table.insert(table_create_ret, v284);
            table.insert(table_create_ret2, v.CFrame);
            v.OwnedPart = v284;
            v.Start = os.clock();
            v.LastValidVel = os.clock();
            splitPartsToSourcePart[v284] = v.Temp;
            v.Temp = nil;

            if v.Final then
                u10[v284] = v284.Name;
                v284.Name = "DestroyedPart";
                v284.Size = v.Size * u1.VoxelScalar;
                table.insert(p239, v284);
                v.WasFinal = true;
            else
                v284.Size = v.Size;
            end;

            v.AlreadySplit = true;
        end;
    end;

    workspace:BulkMoveTo(table_create_ret, table_create_ret2, Enum.BulkMoveMode.FireCFrameChanged);

    for _, v in v248 do
        local v285 = splitPartsToSourcePart[v];
        local v286 = u1.splitPartsToEntry[v];

        if v285 and (v286 and (v286.OwnedPart == v and not (v286.Final or (v286.WasFinal or (v286.Weak or (v286.UID or not v.Anchored)))))) then
            v286.OwnedPart = nil;
            local v287;

            if v285 then
                v287 = u1.groupOf[v285];
            else
                v287 = v285;
            end;

            local v288;

            if v287 then
                if v287.SturdyHolder and u1.sturdy[v285] then
                    v288 = v287.SturdyCaches;
                    local _ = v287.SturdyHolder;
                else
                    v288 = v287.Caches;
                    local _ = v287.Holder;
                end;
            else
                v288 = u1.caches;
                local _ = u1.currentMap;
            end;

            release(v, v286, v288[cacheKeyForPart(v285)]);
        end;
    end;
end;

local function gather(p289) -- Line: 789
    -- upvalues: u1 (copy), u11 (copy), deterministic (copy)
    local v290 = {};

    for _, v in p289 do
        local v291;

        if v.ClassName == "Part" then
            v291 = not u1.skip[v] and (not (u11[v] or u1.chunks[v]) and (not u1.falling[v] and v.Anchored)) and v.Shape == Enum.PartType.Block;
        else
            v291 = false;
        end;

        if v291 then
            table.insert(v290, v);
        end;
    end;

    return deterministic(v290);
end;

local function registerOriginal(p292, p293) -- Line: 799
    -- upvalues: u1 (copy)
    if not (u1.splitPartsToSourcePart[p292] or u1.sourcePartToSplits[p292]) then
        u1.originalPartInfo[p292] = p293;
    end;
end;

local function regionTouches(p294, p295, p296) -- Line: 805
    -- upvalues: boxCollision (copy), boxSphereCollision (copy)
    if p294.Kind ~= "Box" then
        return boxSphereCollision(p295.CFrame, p295.Size, p294.Center, p294.Radius + p296);
    end;

    local Size = p294.Size;

    if p296 > 0 then
        Size = Size + Vector3.new(p296 * 2, p296 * 2, p296 * 2);
    end;

    return boxCollision(p294.CFrame, Size, p295.CFrame, p295.Size);
end;

local function regionContains(p297, p298) -- Line: 816
    -- upvalues: insideBox (copy), insideSphere (copy)
    if p297.Kind == "Box" then
        return insideBox(p297.CFrame, p297.Size, p298);
    end;

    return insideSphere(p297.Center, p297.Radius, p298);
end;

local function touches(p299) -- Line: 823
    -- upvalues: aabb (copy), boxCollision (copy), boxSphereCollision (copy)
    local v300, v301, v302, v303, v304, v305 = aabb(p299.CFrame, p299.Size);

    if p299.FloorY and v304 <= p299.FloorY + 0.05 then
        return false;
    end;

    local Regions = p299.Regions;
    local V = p299.V;
    local v306 = nil;
    local v307 = nil;

    for i, v in Regions do
        if v.x0 <= v303 and (v300 <= v.x1 and (v.y0 <= v304 and (v301 <= v.y1 and (v.z0 <= v305 and v302 <= v.z1)))) then
            local v308 = V[i] * v.Band;
            local v309;

            if v.Kind == "Box" then
                local Size = v.Size;

                if v308 > 0 then
                    Size = Size + Vector3.new(v308 * 2, v308 * 2, v308 * 2);
                end;

                v309 = boxCollision(v.CFrame, Size, p299.CFrame, p299.Size);
            else
                v309 = boxSphereCollision(p299.CFrame, p299.Size, v.Center, v.Radius + v308);
            end;

            if v309 then
                if v306 then
                    table.insert(v306, v);
                    table.insert(v307, V[i]);
                end;
            elseif not v306 then
                v306 = table.move(Regions, 1, i - 1, 1, {});
                v307 = table.move(V, 1, i - 1, 1, {});
            end;
        elseif not v306 then
            v306 = table.move(Regions, 1, i - 1, 1, {});
            v307 = table.move(V, 1, i - 1, 1, {});
        end;
    end;

    if not v306 then
        return #Regions > 0;
    end;

    p299.Regions = v306;
    p299.V = v307;

    if #v307 > 0 then
        local v310 = (1 / 0);

        for _, v in v307 do
            if v < v310 then
                v310 = v;
            end;
        end;

        p299.Voxel = v310;
    end;

    return #v306 > 0;
end;

local function covers(p311, p312, p313) -- Line: 858
    local v314 = p312[2 * p313 - 1];
    local v315 = p312[2 * p313];
    local v316 = true;

    while v316 do
        v316 = false;

        for _, v in p311 do
            local L = v.L;

            if L[2 * p313 - 1] <= v314 + 0.001 and v314 < L[2 * p313] then
                local v317 = true;

                if (p313 == 1 or L[1] <= p312[1] and L[2] >= p312[2]) and (p313 == 2 or L[3] <= p312[3] and L[4] >= p312[4]) then
                    if p313 ~= 3 and (L[5] > p312[5] or L[6] < p312[6]) then
                        v317 = false;
                    end;
                else
                    v317 = false;
                end;

                if v317 then
                    v314 = L[2 * p313];

                    if v315 <= v314 then
                        return true;
                    end;

                    v316 = true;
                end;
            end;
        end;
    end;

    return false;
end;

local function insideUnion(p318) -- Line: 887
    -- upvalues: GetComponents (copy), covers (copy)
    local Regions = p318.Regions;
    local Union = Regions[1].Union;

    if not Union or #Regions < 2 then
        return false;
    end;

    local v319, v320, v321, v322, v323, v324, v325, v326, v327, v328, v329, v330 = GetComponents(Union:ToObjectSpace(p318.CFrame));
    local v331 = p318.Size * 0.5;
    local v332 = math.abs(v322) * v331.X + math.abs(v323) * v331.Y + math.abs(v324) * v331.Z;
    local v333 = math.abs(v325) * v331.X + math.abs(v326) * v331.Y + math.abs(v327) * v331.Z;
    local v334 = math.abs(v328) * v331.X + math.abs(v329) * v331.Y + math.abs(v330) * v331.Z;
    local v335 = {
        v319 - v332,
        v319 + v332,
        v320 - v333,
        v320 + v333,
        v321 - v334,
        v321 + v334
    };

    return covers(Regions, v335, 3) or (covers(Regions, v335, 1) or covers(Regions, v335, 2));
end;

local function inside(p336) -- Line: 902
    -- upvalues: aabb (copy), insideBox (copy), insideSphere (copy), insideUnion (copy)
    local v337, v338, v339, v340, v341, v342 = aabb(p336.CFrame, p336.Size);

    if p336.FloorY and v338 < p336.FloorY - 0.05 then
        return false;
    end;

    for _, v in p336.Regions do
        if v.x0 <= v337 and (v340 <= v.x1 and (v.y0 <= v338 and (v341 <= v.y1 and (v.z0 <= v339 and v342 <= v.z1)))) then
            local v343;

            if v.Kind == "Box" then
                v343 = insideBox(v.CFrame, v.Size, p336);
            else
                v343 = insideSphere(v.Center, v.Radius, p336);
            end;

            if v343 then
                return true;
            end;
        end;
    end;

    return insideUnion(p336);
end;

local function shareFrame(p344) -- Line: 915
    -- upvalues: GetComponents (copy)
    if #p344 < 2 then
        return;
    end;

    local Rotation = p344[1].CFrame.Rotation;
    local _, _, _, v345, v346, v347, v348, v349, v350, v351, v352, v353 = GetComponents(Rotation);

    for i = 2, #p344 do
        local _, _, _, v354, v355, v356, v357, v358, v359, v360, v361, v362 = GetComponents(p344[i].CFrame);

        if math.abs(v345 - v354) > 0.0001 or (math.abs(v346 - v355) > 0.0001 or (math.abs(v347 - v356) > 0.0001 or (math.abs(v348 - v357) > 0.0001 or (math.abs(v349 - v358) > 0.0001 or (math.abs(v350 - v359) > 0.0001 or (math.abs(v351 - v360) > 0.0001 or (math.abs(v352 - v361) > 0.0001 or math.abs(v353 - v362) > 0.0001))))))) then
            return;
        end;

        local _ = i;
    end;

    for _, v in p344 do
        local v363 = Rotation:PointToObjectSpace(v.CFrame.Position);
        local v364 = v.Size * 0.5;
        v.Union = Rotation;
        v.L = {
            v363.X - v364.X,
            v363.X + v364.X,
            v363.Y - v364.Y,
            v363.Y + v364.Y,
            v363.Z - v364.Z,
            v363.Z + v364.Z
        };
    end;
end;

local function buildGrid(p365) -- Line: 937
    -- upvalues: u1 (copy)
    local GridCell = u1.GridCell;
    local v366 = {};
    local v367 = {};

    for _, v in p365.Parts do
        local v368 = p365.Bounds[v];
        local v369 = v368[1] // GridCell;
        local v370 = v368[4] // GridCell;
        local v371 = v368[3] // GridCell;
        local v372 = v368[6] // GridCell;

        if (v370 - v369 + 1) * (v372 - v371 + 1) > u1.GridSpan then
            table.insert(v366, v);
        else
            local v373 = v;

            for i = v369, v370 do
                local v374 = i;

                for i2 = v371, v372 do
                    local v375 = v374 * 1048576 + i2;
                    local v376 = v367[v375];
                    local v377;

                    if v376 then
                        table.insert(v376, v373);
                        v377 = i2;
                    else
                        v367[v375] = { v373 };
                        v377 = i2;
                    end;
                end;
            end;
        end;
    end;

    p365.Grid = v367;
    p365.GridBig = v366;
end;

local function gridParts(p378, p379) -- Line: 963
    -- upvalues: u1 (copy)
    local Grid = p378.Grid;

    if not Grid then
        return p378.Parts;
    end;

    local GridCell = u1.GridCell;
    local v380 = 0;

    for _, v in p379 do
        v380 = v380 + (v.x1 // GridCell - v.x0 // GridCell + 1) * (v.z1 // GridCell - v.z0 // GridCell + 1);
    end;

    if v380 * 8 > #p378.Parts then
        return p378.Parts;
    end;

    local table_clone_ret = table.clone(p378.GridBig);
    local v381 = {};

    for _, v in p379 do
        local v382 = v;

        for i = v.x0 // GridCell, v.x1 // GridCell do
            local v383 = i;

            for i2 = v382.z0 // GridCell, v382.z1 // GridCell do
                local v384 = Grid[v383 * 1048576 + i2];
                local v385;

                if v384 then
                    v385 = i2;

                    for _, v2 in v384 do
                        if not v381[v2] then
                            v381[v2] = true;
                            table.insert(table_clone_ret, v2);
                        end;
                    end;
                else
                    v385 = i2;
                end;
            end;
        end;
    end;

    return table_clone_ret;
end;

function u1.LiveAt(p386, p387, p388) -- Line: 995
    -- upvalues: aabb (copy), u1 (copy), gridParts (copy), boxCollision (copy)
    local v389 = {};

    if typeof(p386) ~= "CFrame" or typeof(p387) ~= "Vector3" then
        return v389;
    end;

    local v390, v391, v392, v393, v394, v395 = aabb(p386, p387);
    local originalPartInfo = u1.originalPartInfo;
    local homeOf = u1.homeOf;
    local v396 = {
        {
            x0 = v390,
            z0 = v392,
            x1 = v393,
            z1 = v395
        }
    };

    for _, v in u1.groups do
        if not (v.Whole or (v.CraterOnly or not (v.Solid or p388 and u1.GuardRoots[v.Root.Name]))) then
            local Box = v.Box;

            if not (Box and (Box[4] < v390 or (v393 < Box[1] or (Box[5] < v391 or (v394 < Box[2] or (Box[6] < v392 or v395 < Box[3])))))) then
                local Bounds = v.Bounds;
                local v397 = v;

                for _, v2 in gridParts(v, v396) do
                    local v398 = Bounds[v2];

                    if v390 <= v398[4] and (v398[1] <= v393 and (v391 <= v398[5] and (v398[2] <= v394 and (v392 <= v398[6] and (v398[3] <= v395 and (not originalPartInfo[v2] and (v2.Parent and (v397.AnyQuery or v2.CanQuery)))))))) and boxCollision(p386, p387, homeOf[v2], v2.Size) then
                        table.insert(v389, v2);
                    end;
                end;
            end;
        end;
    end;

    return v389;
end;

local function overhead(p399, p400) -- Line: 1022
    -- upvalues: u1 (copy)
    local v401;

    if p400 == nil then
        v401 = false;
    else
        v401 = p400 <= (u1.sturdyBottom[p399] or (-1 / 0));
    end;

    return v401;
end;

local function gatherLive(p402, p403, p404, p405, p406, p407, p408, p409) -- Line: 1026
    -- upvalues: u1 (copy), gridParts (copy)
    local originalPartInfo = u1.originalPartInfo;
    local wholePart = u1.wholePart;
    local v410 = p407 and u1.sturdy or nil;
    local v411;

    if p409 then
        v411 = nil;
    else
        v411 = u1.guard or nil;
    end;

    for _, v in u1.groups do
        if not (v.Whole or v.CraterOnly and not p406) then
            local Bounds = v.Bounds;
            local AnyQuery = v.AnyQuery;
            local LocalHidden = u1.LocalHidden;

            for _, v2 in gridParts(v, p402) do
                if not (p403[v2] or originalPartInfo[v2]) then
                    local v412, v413;

                    if v410 and v410[v2] then
                        local v414;

                        if p408 == nil then
                            v414 = false;
                        else
                            v414 = p408 <= (u1.sturdyBottom[v2] or (-1 / 0));
                        end;

                        if v414 then
                            if not (v411 and v411[v2]) then
                                v412 = Bounds[v2];
                                v413 = v2;

                                for _, v3 in p402 do
                                    if v412[4] >= v3.x0 and (v412[1] <= v3.x1 and (v412[5] >= v3.y0 and (v412[2] <= v3.y1 and (v412[6] >= v3.z0 and v412[3] <= v3.z1)))) then
                                        if v413.Parent and (AnyQuery or (v413.CanQuery or LocalHidden[v413])) then
                                            p403[v413] = true;

                                            if wholePart[v413] then
                                                table.insert(p405, v413);
                                            else
                                                table.insert(p404, v413);
                                            end;
                                        end;

                                        break;
                                    end;
                                end;
                            end;
                        end;
                    elseif not (v411 and v411[v2]) then
                        v412 = Bounds[v2];
                        v413 = v2;

                        for _, v3 in p402 do
                            if v412[4] >= v3.x0 and (v412[1] <= v3.x1 and (v412[5] >= v3.y0 and (v412[2] <= v3.y1 and (v412[6] >= v3.z0 and v412[3] <= v3.z1)))) then
                                if v413.Parent and (AnyQuery or (v413.CanQuery or LocalHidden[v413])) then
                                    p403[v413] = true;

                                    if wholePart[v413] then
                                        table.insert(p405, v413);
                                    else
                                        table.insert(p404, v413);
                                    end;
                                end;

                                break;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

local function wreckLoose(p415, p416, p417, p418) -- Line: 1060
    -- upvalues: u1 (copy), boxCollision (copy), boxSphereCollision (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy)
    local os_clock_ret = os.clock();
    table.sort(p416, function(p419, p420) -- Line: 1064
        -- upvalues: u1 (ref)
        return u1.didOf[p419] < u1.didOf[p420];
    end);
    local v421 = {};
    local v422 = {};

    for _, v in p416 do
        local v423 = u1.homeOf[v];
        local v424 = v;
        local v425 = {
            Size = Vector3.new(0.2, 0.2, 0.2),
            CFrame = v423
        };

        for _, v2 in p415 do
            local v426;

            if v2.Kind == "Box" then
                v426 = boxCollision(v2.CFrame, v2.Size, v425.CFrame, v425.Size);
            else
                v426 = boxSphereCollision(v425.CFrame, v425.Size, v2.Center, v2.Radius + 0);
            end;

            if v426 then
                u1.originalPartInfo[v424] = {
                    OwnedPart = v424,
                    Part = v424,
                    CFrame = v423,
                    Size = v424.Size
                };
                u1.sourcePartToSplits[v424] = {
                    LastCut = os_clock_ret
                };
                p417[v424] = true;
                table.insert(v421, v424);
                local v427 = u2[v424];

                if not v427 then
                    u3 = u3 + 1;
                    local v428 = u3 % 65536;
                    v427 = CFrame_new_ret2 + Vector3.new(v428 % 256 * 64, 0, v428 // 256 * 64);
                    u2[v424] = v427;
                end;

                table.insert(v422, v427);
                table.insert(p418, {
                    Whole = true,
                    Part = v424,
                    CFrame = v423,
                    Size = v424.Size,
                    Regions = p415
                });
                break;
            end;
        end;
    end;

    if #v421 > 0 then
        workspace:BulkMoveTo(v421, v422, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end;

local function supported(p429, p430, p431) -- Line: 1087
    -- upvalues: aabb (copy), u1 (copy), boxCollision (copy), u11 (copy)
    local v432 = p429 * CFrame.new(0, -p430.Y / 2 - 1.5, 0);
    local Vector3_new_ret = Vector3.new(p430.X * 0.8, 2, p430.Z * 0.8);
    local v433, v434, v435, v436, v437, v438 = aabb(v432, Vector3_new_ret);
    local homeOf = u1.homeOf;
    local originalPartInfo = u1.originalPartInfo;

    for _, v in p431.Parts do
        local v439 = p431.Bounds[v];

        if not (originalPartInfo[v] or (v433 > v439[4] or (v439[1] > v436 or (v434 > v439[5] or (v439[2] > v437 or (v435 > v439[6] or (v439[3] > v438 or not boxCollision(v432, Vector3_new_ret, homeOf[v], v.Size)))))))) then
            return true;
        end;
    end;

    if not p431.PieceParams then
        p431.PieceParams = OverlapParams.new();
        p431.PieceParams.FilterType = Enum.RaycastFilterType.Include;
        p431.PieceParams.FilterDescendantsInstances = { p431.Holder, p431.SturdyHolder };
    end;

    for _, v in workspace:GetPartBoundsInBox(v432, Vector3_new_ret, p431.PieceParams) do
        if not (u11[v] or (u1.chunks[v] or not boxCollision(v432, Vector3_new_ret, v.CFrame, v.Size))) then
            return true;
        end;
    end;

    for i in u1.LocalHidden do
        if not (i.Parent ~= p431.Holder and (not p431.SturdyHolder or i.Parent ~= p431.SturdyHolder) or (u11[i] or (u1.chunks[i] or not boxCollision(v432, Vector3_new_ret, i.CFrame, i.Size)))) then
            return true;
        end;
    end;

    return false;
end;

local function dropUnsupported(p440) -- Line: 1117
    -- upvalues: u1 (copy), supported (copy)
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;

    for _, v in p440 do
        local v441 = u1.groupOf[v[3] or (splitPartsToSourcePart[v[1]] or v[1])];

        if v441 then
            v441 = u1.SupportedBy[v441.Root.Name];
        end;

        local v442 = nil;
        local v443;

        if v441 then
            v443 = v;

            for _, v2 in u1.groups do
                if v2.Root.Name == v441 then
                    v442 = v2;
                    break;
                end;
            end;
        else
            v443 = v;
        end;

        if v442 then
            for _, v2 in v443[2] do
                local OwnedPart = v2.OwnedPart;

                if OwnedPart and not (v2.Final or (not splitPartsToSourcePart[OwnedPart] or supported(v2.CFrame, v2.Size, v442))) then
                    u1.HideVoxel(OwnedPart);
                end;
            end;
        end;
    end;
end;

local function wreck(p444, p445, p446, p447, p448) -- Line: 1143
    -- upvalues: u1 (copy), boxCollision (copy), boxSphereCollision (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy)
    local os_clock_ret = os.clock();
    local v449 = {};
    local v450 = {};

    for _, v in u1.groups do
        if v.Whole and (not p447 or v.SturdyCount <= 0) then
            local v451 = v.Parts[1];

            if p448 or not (v451 and (u1.guard[v451] and not u1.originalPartInfo[v451])) then
                local v452 = v;
                local v453 = false;

                for _, v2 in v.Parts do
                    local v454 = v452.Bounds[v2];
                    local v455 = {
                        CFrame = u1.homeOf[v2],
                        Size = v2.Size
                    };

                    for _, v3 in p444 do
                        if v454[4] >= v3.x0 and (v454[1] <= v3.x1 and (v454[5] >= v3.y0 and (v454[2] <= v3.y1 and (v454[6] >= v3.z0 and v454[3] <= v3.z1)))) then
                            local v456;

                            if v3.Kind == "Box" then
                                v456 = boxCollision(v3.CFrame, v3.Size, v455.CFrame, v455.Size);
                            else
                                v456 = boxSphereCollision(v455.CFrame, v455.Size, v3.Center, v3.Radius + 0);
                            end;

                            if v456 then
                                v453 = true;
                                break;
                            end;
                        end;
                    end;

                    if v453 then
                        break;
                    end;
                end;

                if v453 then
                    for _, v2 in v452.Parts do
                        local v457 = u1.sourcePartToSplits[v2];

                        if v457 then
                            v457.LastCut = os_clock_ret;
                        else
                            u1.originalPartInfo[v2] = {
                                OwnedPart = v2,
                                Part = v2,
                                CFrame = u1.homeOf[v2],
                                Size = v2.Size
                            };
                            u1.sourcePartToSplits[v2] = {
                                LastCut = os_clock_ret
                            };
                            table.insert(v449, v2);
                            local v458 = u2[v2];

                            if not v458 then
                                u3 = u3 + 1;
                                local v459 = u3 % 65536;
                                v458 = CFrame_new_ret2 + Vector3.new(v459 % 256 * 64, 0, v459 // 256 * 64);
                                u2[v2] = v458;
                            end;

                            table.insert(v450, v458);
                            table.insert(p446, {
                                Whole = true,
                                Part = v2,
                                CFrame = u1.homeOf[v2],
                                Size = v2.Size,
                                Regions = p444
                            });
                        end;

                        p445[v2] = true;
                    end;
                end;
            end;
        end;
    end;

    if #v449 > 0 then
        workspace:BulkMoveTo(v449, v450, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end;

local function gapTo(p460, p461, p462) -- Line: 1189
    -- upvalues: GetComponents (copy)
    local v463 = p462 * 0.5;
    local v464 = (1 / 0);

    for _, v in p460 do
        local v465;

        if v.Kind == "Box" then
            local v466, v467, v468, v469, v470, v471, v472, v473, v474, v475, v476, v477 = GetComponents(v.CFrame:ToObjectSpace(p461));
            local v478 = math.abs(v469) * v463.X + math.abs(v470) * v463.Y + math.abs(v471) * v463.Z;
            local v479 = math.abs(v472) * v463.X + math.abs(v473) * v463.Y + math.abs(v474) * v463.Z;
            local v480 = math.abs(v475) * v463.X + math.abs(v476) * v463.Y + math.abs(v477) * v463.Z;
            local v481 = v.Size * 0.5;
            local v482 = math.abs(v466) - v481.X - v478;
            local math_max_ret = math.max(v482, 0);
            local v483 = math.abs(v467) - v481.Y - v479;
            local math_max_ret2 = math.max(v483, 0);
            local v484 = math.abs(v468) - v481.Z - v480;
            local math_max_ret3 = math.max(v484, 0);
            v465 = math.sqrt(math_max_ret * math_max_ret + math_max_ret2 * math_max_ret2 + math_max_ret3 * math_max_ret3);
        else
            v465 = math.max((p461.Position - v.Center).Magnitude - v.Radius - v463.Magnitude, 0);
        end;

        if v465 < v464 then
            v464 = v465;
        end;
    end;

    return v464;
end;

local function rimOf(p485, p486) -- Line: 1214
    -- upvalues: u1 (copy), gapTo (copy)
    for _, v in p485 do
        local v487 = v[1];

        for _, v2 in v[2] do
            local OwnedPart = v2.OwnedPart;

            if OwnedPart and not (v2.Final or (OwnedPart == v487 or (not v2.Voxel or #v2.Regions == 0))) then
                local Size = v2.Size;
                local v488 = v2.Voxel * u1.BurnReach;

                if math.max(Size.X, Size.Y, Size.Z) <= v2.Voxel * u1.BurnMaxSize then
                    local v489 = gapTo(v2.Regions, v2.CFrame, Size);

                    if v489 <= v488 then
                        table.insert(p486, { OwnedPart, 1 - v489 / v488 });
                    end;
                end;
            end;
        end;
    end;

    return p486;
end;

local function regionsOf(p490) -- Line: 1236
    -- upvalues: u1 (copy), aabb (copy), shareFrame (copy), CFrame_new_ret (copy)
    local v491 = p490.VoxelSize or u1.VoxelSize;
    local v492 = {};

    if p490.Shape == "Boxes" then
        for _, v in p490.Boxes do
            local Size = v.Size;
            local math_max_ret = math.max(Size.X, Size.Y, Size.Z);
            local v493 = Size.X + Size.Y + Size.Z - math_max_ret - math.min(Size.X, Size.Y, Size.Z);
            local v494, v495, v496, v497, v498, v499 = aabb(v.CFrame, Size);
            local math_max_ret2 = math.max(v497 - v494, v498 - v495, v499 - v496);
            local v500 = {
                Kind = "Box",
                CFrame = v.CFrame,
                Size = Size,
                Span = math.max(math_max_ret, math_max_ret2)
            };

            if p490.Burn then
                v493 = math_max_ret or v493;
            end;

            v500.Voxel = math.max(v491, v493 / u1.BigSpan);
            table.insert(v492, v500);
        end;

        shareFrame(v492);
    elseif p490.Shape == "Box" then
        local Size = p490.Size;
        local v501 = {
            Kind = "Box",
            CFrame = p490.CFrame,
            Size = Size,
            Span = math.max(Size.X, Size.Y, Size.Z),
            Voxel = v491
        };
        table.insert(v492, v501);
    else
        table.insert(v492, {
            Kind = "Sphere",
            Center = p490.CFrame.Position,
            Radius = p490.Radius,
            Span = p490.Radius * 2,
            Voxel = v491
        });
    end;

    local v502 = CFrame_new_ret.Y * 0.5;

    for i = #v492, 1, -1 do
        local v503 = v492[i];
        local v504;

        if v503.Kind == "Box" then
            v504 = v503.CFrame.Y;
        else
            v504 = v503.Center.Y;
        end;

        local v505;

        if v504 < v502 then
            v505 = i;
        else
            table.remove(v492, i);
            v505 = i;
        end;
    end;

    local v506 = p490.Method == "Delete";
    local v507 = 0;

    for _, v in v492 do
        v.Band = (not v506 or p490.Clean) and 0 or (v.Span <= u1.SmallSpan and u1.SmallEdgeBand or u1.EdgeBand);

        if v506 and p490.Burn then
            v.Band = math.max(v.Band, u1.BurnBand);
        end;

        local Band = v.Band;
        local Voxel = v.Voxel;
        local math_min_ret = math.min(u1.maxCoarse, v.Span / u1.CoarseSpan);
        v.Reach = Band * math.max(Voxel, math_min_ret);
        v507 = math.max(v507, v.Reach);
    end;

    return v492, v506, v507;
end;

local function padBounds(p508) -- Line: 1276
    -- upvalues: aabb (copy)
    local Reach = p508.Reach;

    if p508.Kind == "Box" then
        local v509 = p508.Size + Vector3.new(Reach * 2, Reach * 2, Reach * 2);
        local v510, v511, v512, v513, v514, v515 = aabb(p508.CFrame, v509);
        p508.x0 = v510;
        p508.y0 = v511;
        p508.z0 = v512;
        p508.x1 = v513;
        p508.y1 = v514;
        p508.z1 = v515;

        return v509;
    end;

    local Center = p508.Center;
    local v516 = p508.Radius + Reach;
    local v517 = Center.Y - v516;
    local v518 = Center.Z - v516;
    local v519 = Center.X + v516;
    local v520 = Center.Y + v516;
    local v521 = Center.Z + v516;
    p508.x0 = Center.X - v516;
    p508.y0 = v517;
    p508.z0 = v518;
    p508.x1 = v519;
    p508.y1 = v520;
    p508.z1 = v521;

    return v516;
end;

local u522 = nil;

local function begin(p523, p524, p525, p526) -- Line: 1290
    -- upvalues: padBounds (copy), u1 (copy), aabb (copy), gatherLive (copy), gather (copy), standing (copy), boxCollision (copy), boxSphereCollision (copy), wreck (copy), wreckLoose (copy)
    local os_clock_ret = os.clock();
    local v527 = {};
    local v528 = {};
    local v529 = {};

    for _, v in p523 do
        local v530 = padBounds(v);
        local v531;

        if v.Kind == "Box" then
            v531 = workspace:GetPartBoundsInBox(v.CFrame, v530, u1.overlapParams);
        else
            v531 = workspace:GetPartBoundsInRadius(v.Center, v530, u1.overlapParams);
        end;

        for _, v2 in v531 do
            if not v527[v2] then
                v527[v2] = true;
                table.insert(v528, v2);
            end;
        end;
    end;

    if next(u1.LocalHidden) then
        local splitPartsToSourcePart = u1.splitPartsToSourcePart;
        local currentMap = u1.currentMap;

        for i in u1.LocalHidden do
            if not v527[i] and (i.Parent and (not u1.groupOf[i] and (splitPartsToSourcePart[i] or currentMap and i:IsDescendantOf(currentMap)))) then
                local v532, v533, v534, v535, v536, v537 = aabb(i.CFrame, i.Size);
                local v538 = i;

                for _, v in p523 do
                    if v.x0 <= v535 and (v532 <= v.x1 and (v.y0 <= v536 and (v533 <= v.y1 and (v.z0 <= v537 and v534 <= v.z1)))) then
                        v527[v538] = true;
                        table.insert(v528, v538);
                        break;
                    end;
                end;
            end;
        end;
    end;

    local v539 = p525.Floor == true;
    local v540 = p525.Gentle == true;

    if #u1.groups > 0 then
        local v541;

        if v540 then
            v541 = p525.SturdyFloorY or nil;
        else
            v541 = nil;
        end;

        gatherLive(p523, v527, v528, v529, v539, v540, v541, p525.Breach == true);
    end;

    local v542 = gather(v528);
    local v543 = p523[1];
    local v544 = {
        index = 1,
        regions = p523,
        opts = p525,
        deleteMode = p524,
        returnAny = not p525.DontSimulate,
        seed = p525.Seed or (p525.Seq or 0),
        roll = p525.Roll,
        infos = {},
        drawQueue = {},
        finalParts = {},
        finalList = {},
        materials = {},
        touched = {},
        wrecked = {},
        done = p526,
        anchor = v543.Center or v543.CFrame
    };
    local v545;

    if p524 then
        if p525.DontSimulate == true then
            v545 = u1.Slice;
        else
            v545 = false;
        end;
    else
        v545 = p524;
    end;

    v544.sliced = v545;
    local v546;

    if p524 then
        if p525.DontSimulate == true then
            v546 = false;
        else
            v546 = not p525.Mixed and v543.Span <= u1.ChunkySpan;
        end;
    else
        v546 = p524;
    end;

    v544.chunky = v546;
    local v547;

    if p524 then
        v547 = p525.Mixed == true;
    else
        v547 = p524;
    end;

    v544.mixed = v547;
    v544.merge = p524 and u1.Merge and not p525.Burn;
    v544.rim = p525.Burn and not u1.IsServer and ({} or nil) or nil;
    local BlacklistY = p525.BlacklistY;
    local homeOf = u1.homeOf;
    local minVoxel = u1.minVoxel;
    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local sturdy = u1.sturdy;
    local v548;

    if p525.Breach == true then
        v548 = nil;
    else
        v548 = u1.guard or nil;
    end;

    local SturdyFloorY = p525.SturdyFloorY;
    local sturdyFloor = u1.sturdyFloor;

    for _, v in v542 do
        local v549 = homeOf[v] or v.CFrame;
        local v550, v551, v552, v553, v554, v555, v556, v557, v558, v559, v560, v561, v562, v563, v564, v565, v566, v567, v568, v569, v570, v571, v572, v573;

        if BlacklistY and v549.Y < BlacklistY then
            local v574, v575 = standing(v549, v.Size);

            if v574 and v549.Y + v575 / 2 >= BlacklistY + u1.BlacklistRise then
                v550 = splitPartsToSourcePart[v] or v;

                if not (v548 and (v548[v] and not u1.originalPartInfo[v])) then
                    if v540 and sturdy[v550] then
                        if SturdyFloorY == nil then
                            v551 = false;
                        else
                            v551 = SturdyFloorY <= (u1.sturdyBottom[v550] or (-1 / 0));
                        end;

                        if v551 then
                            if SturdyFloorY then
                                v552 = sturdyFloor[v550];

                                if not v552 or v552 > SturdyFloorY + u1.SturdyFloorSlack then
                                    if v539 then
                                        v553 = {
                                            OwnedPart = v,
                                            Part = v,
                                            CFrame = v549,
                                            Size = v.Size
                                        };
                                        v554 = minVoxel[v550];
                                        v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                        v561 = v;
                                        v562 = {};
                                        v563 = {};
                                        v564 = (1 / 0);

                                        for i, v2 in p523 do
                                            if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                                v565 = v2.Voxel;

                                                if v554 then
                                                    v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                                    v565 = math.max(v565, v566);
                                                end;

                                                v567 = v565 * v2.Band;

                                                if v2.Kind == "Box" then
                                                    v568 = v2.Size;

                                                    if v567 > 0 then
                                                        v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                                    end;

                                                    v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                                else
                                                    v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                                end;

                                                if v569 then
                                                    table.insert(v563, v2);
                                                    table.insert(v562, v565);
                                                    v564 = math.min(v564, v565);
                                                end;
                                            end;
                                        end;

                                        if #v563 ~= 0 then
                                            v553.Regions = v563;
                                            v553.V = v562;
                                            v553.Voxel = v564;
                                            v553.Owner = v550;
                                            v570 = u1.groupOf[v550];

                                            if v570 then
                                                v571 = v570.Clamp;
                                            else
                                                v571 = v570;
                                            end;

                                            if v571 then
                                                v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                            else
                                                v572 = nil;
                                            end;

                                            v553.FloorY = v572;

                                            if BlacklistY and v549.Y < BlacklistY then
                                                v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                            end;

                                            if not v544.materials[v561.Material.Name] then
                                                v544.materials[v561.Material.Name] = v561;
                                            end;

                                            if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                                u1.originalPartInfo[v561] = v553;
                                            end;

                                            table.insert(v544.infos, v553);
                                        end;
                                    else
                                        v573 = u1.groupOf[v550];

                                        if not (v573 and v573.CraterOnly) then
                                            v553 = {
                                                OwnedPart = v,
                                                Part = v,
                                                CFrame = v549,
                                                Size = v.Size
                                            };
                                            v554 = minVoxel[v550];
                                            v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                            v561 = v;
                                            v562 = {};
                                            v563 = {};
                                            v564 = (1 / 0);

                                            for i, v2 in p523 do
                                                if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                                    v565 = v2.Voxel;

                                                    if v554 then
                                                        v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                                        v565 = math.max(v565, v566);
                                                    end;

                                                    v567 = v565 * v2.Band;

                                                    if v2.Kind == "Box" then
                                                        v568 = v2.Size;

                                                        if v567 > 0 then
                                                            v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                                        end;

                                                        v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                                    else
                                                        v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                                    end;

                                                    if v569 then
                                                        table.insert(v563, v2);
                                                        table.insert(v562, v565);
                                                        v564 = math.min(v564, v565);
                                                    end;
                                                end;
                                            end;

                                            if #v563 ~= 0 then
                                                v553.Regions = v563;
                                                v553.V = v562;
                                                v553.Voxel = v564;
                                                v553.Owner = v550;
                                                v570 = u1.groupOf[v550];

                                                if v570 then
                                                    v571 = v570.Clamp;
                                                else
                                                    v571 = v570;
                                                end;

                                                if v571 then
                                                    v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                                else
                                                    v572 = nil;
                                                end;

                                                v553.FloorY = v572;

                                                if BlacklistY and v549.Y < BlacklistY then
                                                    v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                                end;

                                                if not v544.materials[v561.Material.Name] then
                                                    v544.materials[v561.Material.Name] = v561;
                                                end;

                                                if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                                    u1.originalPartInfo[v561] = v553;
                                                end;

                                                table.insert(v544.infos, v553);
                                            end;
                                        end;
                                    end;
                                end;
                            elseif v539 then
                                v553 = {
                                    OwnedPart = v,
                                    Part = v,
                                    CFrame = v549,
                                    Size = v.Size
                                };
                                v554 = minVoxel[v550];
                                v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                v561 = v;
                                v562 = {};
                                v563 = {};
                                v564 = (1 / 0);

                                for i, v2 in p523 do
                                    if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                        v565 = v2.Voxel;

                                        if v554 then
                                            v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                            v565 = math.max(v565, v566);
                                        end;

                                        v567 = v565 * v2.Band;

                                        if v2.Kind == "Box" then
                                            v568 = v2.Size;

                                            if v567 > 0 then
                                                v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                            end;

                                            v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                        else
                                            v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                        end;

                                        if v569 then
                                            table.insert(v563, v2);
                                            table.insert(v562, v565);
                                            v564 = math.min(v564, v565);
                                        end;
                                    end;
                                end;

                                if #v563 ~= 0 then
                                    v553.Regions = v563;
                                    v553.V = v562;
                                    v553.Voxel = v564;
                                    v553.Owner = v550;
                                    v570 = u1.groupOf[v550];

                                    if v570 then
                                        v571 = v570.Clamp;
                                    else
                                        v571 = v570;
                                    end;

                                    if v571 then
                                        v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                    else
                                        v572 = nil;
                                    end;

                                    v553.FloorY = v572;

                                    if BlacklistY and v549.Y < BlacklistY then
                                        v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                    end;

                                    if not v544.materials[v561.Material.Name] then
                                        v544.materials[v561.Material.Name] = v561;
                                    end;

                                    if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                        u1.originalPartInfo[v561] = v553;
                                    end;

                                    table.insert(v544.infos, v553);
                                end;
                            else
                                v573 = u1.groupOf[v550];

                                if not (v573 and v573.CraterOnly) then
                                    v553 = {
                                        OwnedPart = v,
                                        Part = v,
                                        CFrame = v549,
                                        Size = v.Size
                                    };
                                    v554 = minVoxel[v550];
                                    v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                    v561 = v;
                                    v562 = {};
                                    v563 = {};
                                    v564 = (1 / 0);

                                    for i, v2 in p523 do
                                        if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                            v565 = v2.Voxel;

                                            if v554 then
                                                v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                                v565 = math.max(v565, v566);
                                            end;

                                            v567 = v565 * v2.Band;

                                            if v2.Kind == "Box" then
                                                v568 = v2.Size;

                                                if v567 > 0 then
                                                    v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                                end;

                                                v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                            else
                                                v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                            end;

                                            if v569 then
                                                table.insert(v563, v2);
                                                table.insert(v562, v565);
                                                v564 = math.min(v564, v565);
                                            end;
                                        end;
                                    end;

                                    if #v563 ~= 0 then
                                        v553.Regions = v563;
                                        v553.V = v562;
                                        v553.Voxel = v564;
                                        v553.Owner = v550;
                                        v570 = u1.groupOf[v550];

                                        if v570 then
                                            v571 = v570.Clamp;
                                        else
                                            v571 = v570;
                                        end;

                                        if v571 then
                                            v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                        else
                                            v572 = nil;
                                        end;

                                        v553.FloorY = v572;

                                        if BlacklistY and v549.Y < BlacklistY then
                                            v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                        end;

                                        if not v544.materials[v561.Material.Name] then
                                            v544.materials[v561.Material.Name] = v561;
                                        end;

                                        if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                            u1.originalPartInfo[v561] = v553;
                                        end;

                                        table.insert(v544.infos, v553);
                                    end;
                                end;
                            end;
                        end;
                    elseif SturdyFloorY then
                        v552 = sturdyFloor[v550];

                        if not v552 or v552 > SturdyFloorY + u1.SturdyFloorSlack then
                            if v539 then
                                v553 = {
                                    OwnedPart = v,
                                    Part = v,
                                    CFrame = v549,
                                    Size = v.Size
                                };
                                v554 = minVoxel[v550];
                                v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                v561 = v;
                                v562 = {};
                                v563 = {};
                                v564 = (1 / 0);

                                for i, v2 in p523 do
                                    if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                        v565 = v2.Voxel;

                                        if v554 then
                                            v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                            v565 = math.max(v565, v566);
                                        end;

                                        v567 = v565 * v2.Band;

                                        if v2.Kind == "Box" then
                                            v568 = v2.Size;

                                            if v567 > 0 then
                                                v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                            end;

                                            v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                        else
                                            v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                        end;

                                        if v569 then
                                            table.insert(v563, v2);
                                            table.insert(v562, v565);
                                            v564 = math.min(v564, v565);
                                        end;
                                    end;
                                end;

                                if #v563 ~= 0 then
                                    v553.Regions = v563;
                                    v553.V = v562;
                                    v553.Voxel = v564;
                                    v553.Owner = v550;
                                    v570 = u1.groupOf[v550];

                                    if v570 then
                                        v571 = v570.Clamp;
                                    else
                                        v571 = v570;
                                    end;

                                    if v571 then
                                        v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                    else
                                        v572 = nil;
                                    end;

                                    v553.FloorY = v572;

                                    if BlacklistY and v549.Y < BlacklistY then
                                        v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                    end;

                                    if not v544.materials[v561.Material.Name] then
                                        v544.materials[v561.Material.Name] = v561;
                                    end;

                                    if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                        u1.originalPartInfo[v561] = v553;
                                    end;

                                    table.insert(v544.infos, v553);
                                end;
                            else
                                v573 = u1.groupOf[v550];

                                if not (v573 and v573.CraterOnly) then
                                    v553 = {
                                        OwnedPart = v,
                                        Part = v,
                                        CFrame = v549,
                                        Size = v.Size
                                    };
                                    v554 = minVoxel[v550];
                                    v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                    v561 = v;
                                    v562 = {};
                                    v563 = {};
                                    v564 = (1 / 0);

                                    for i, v2 in p523 do
                                        if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                            v565 = v2.Voxel;

                                            if v554 then
                                                v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                                v565 = math.max(v565, v566);
                                            end;

                                            v567 = v565 * v2.Band;

                                            if v2.Kind == "Box" then
                                                v568 = v2.Size;

                                                if v567 > 0 then
                                                    v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                                end;

                                                v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                            else
                                                v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                            end;

                                            if v569 then
                                                table.insert(v563, v2);
                                                table.insert(v562, v565);
                                                v564 = math.min(v564, v565);
                                            end;
                                        end;
                                    end;

                                    if #v563 ~= 0 then
                                        v553.Regions = v563;
                                        v553.V = v562;
                                        v553.Voxel = v564;
                                        v553.Owner = v550;
                                        v570 = u1.groupOf[v550];

                                        if v570 then
                                            v571 = v570.Clamp;
                                        else
                                            v571 = v570;
                                        end;

                                        if v571 then
                                            v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                        else
                                            v572 = nil;
                                        end;

                                        v553.FloorY = v572;

                                        if BlacklistY and v549.Y < BlacklistY then
                                            v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                        end;

                                        if not v544.materials[v561.Material.Name] then
                                            v544.materials[v561.Material.Name] = v561;
                                        end;

                                        if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                            u1.originalPartInfo[v561] = v553;
                                        end;

                                        table.insert(v544.infos, v553);
                                    end;
                                end;
                            end;
                        end;
                    elseif v539 then
                        v553 = {
                            OwnedPart = v,
                            Part = v,
                            CFrame = v549,
                            Size = v.Size
                        };
                        v554 = minVoxel[v550];
                        v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                        v561 = v;
                        v562 = {};
                        v563 = {};
                        v564 = (1 / 0);

                        for i, v2 in p523 do
                            if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                v565 = v2.Voxel;

                                if v554 then
                                    v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                    v565 = math.max(v565, v566);
                                end;

                                v567 = v565 * v2.Band;

                                if v2.Kind == "Box" then
                                    v568 = v2.Size;

                                    if v567 > 0 then
                                        v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                    end;

                                    v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                else
                                    v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                end;

                                if v569 then
                                    table.insert(v563, v2);
                                    table.insert(v562, v565);
                                    v564 = math.min(v564, v565);
                                end;
                            end;
                        end;

                        if #v563 ~= 0 then
                            v553.Regions = v563;
                            v553.V = v562;
                            v553.Voxel = v564;
                            v553.Owner = v550;
                            v570 = u1.groupOf[v550];

                            if v570 then
                                v571 = v570.Clamp;
                            else
                                v571 = v570;
                            end;

                            if v571 then
                                v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                            else
                                v572 = nil;
                            end;

                            v553.FloorY = v572;

                            if BlacklistY and v549.Y < BlacklistY then
                                v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                            end;

                            if not v544.materials[v561.Material.Name] then
                                v544.materials[v561.Material.Name] = v561;
                            end;

                            if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                u1.originalPartInfo[v561] = v553;
                            end;

                            table.insert(v544.infos, v553);
                        end;
                    else
                        v573 = u1.groupOf[v550];

                        if not (v573 and v573.CraterOnly) then
                            v553 = {
                                OwnedPart = v,
                                Part = v,
                                CFrame = v549,
                                Size = v.Size
                            };
                            v554 = minVoxel[v550];
                            v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                            v561 = v;
                            v562 = {};
                            v563 = {};
                            v564 = (1 / 0);

                            for i, v2 in p523 do
                                if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                    v565 = v2.Voxel;

                                    if v554 then
                                        v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                        v565 = math.max(v565, v566);
                                    end;

                                    v567 = v565 * v2.Band;

                                    if v2.Kind == "Box" then
                                        v568 = v2.Size;

                                        if v567 > 0 then
                                            v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                        end;

                                        v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                    else
                                        v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                    end;

                                    if v569 then
                                        table.insert(v563, v2);
                                        table.insert(v562, v565);
                                        v564 = math.min(v564, v565);
                                    end;
                                end;
                            end;

                            if #v563 ~= 0 then
                                v553.Regions = v563;
                                v553.V = v562;
                                v553.Voxel = v564;
                                v553.Owner = v550;
                                v570 = u1.groupOf[v550];

                                if v570 then
                                    v571 = v570.Clamp;
                                else
                                    v571 = v570;
                                end;

                                if v571 then
                                    v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                else
                                    v572 = nil;
                                end;

                                v553.FloorY = v572;

                                if BlacklistY and v549.Y < BlacklistY then
                                    v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                end;

                                if not v544.materials[v561.Material.Name] then
                                    v544.materials[v561.Material.Name] = v561;
                                end;

                                if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                    u1.originalPartInfo[v561] = v553;
                                end;

                                table.insert(v544.infos, v553);
                            end;
                        end;
                    end;
                end;
            end;
        else
            v550 = splitPartsToSourcePart[v] or v;

            if not (v548 and (v548[v] and not u1.originalPartInfo[v])) then
                if v540 and sturdy[v550] then
                    if SturdyFloorY == nil then
                        v551 = false;
                    else
                        v551 = SturdyFloorY <= (u1.sturdyBottom[v550] or (-1 / 0));
                    end;

                    if v551 then
                        if SturdyFloorY then
                            v552 = sturdyFloor[v550];

                            if not v552 or v552 > SturdyFloorY + u1.SturdyFloorSlack then
                                if v539 then
                                    v553 = {
                                        OwnedPart = v,
                                        Part = v,
                                        CFrame = v549,
                                        Size = v.Size
                                    };
                                    v554 = minVoxel[v550];
                                    v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                    v561 = v;
                                    v562 = {};
                                    v563 = {};
                                    v564 = (1 / 0);

                                    for i, v2 in p523 do
                                        if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                            v565 = v2.Voxel;

                                            if v554 then
                                                v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                                v565 = math.max(v565, v566);
                                            end;

                                            v567 = v565 * v2.Band;

                                            if v2.Kind == "Box" then
                                                v568 = v2.Size;

                                                if v567 > 0 then
                                                    v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                                end;

                                                v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                            else
                                                v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                            end;

                                            if v569 then
                                                table.insert(v563, v2);
                                                table.insert(v562, v565);
                                                v564 = math.min(v564, v565);
                                            end;
                                        end;
                                    end;

                                    if #v563 ~= 0 then
                                        v553.Regions = v563;
                                        v553.V = v562;
                                        v553.Voxel = v564;
                                        v553.Owner = v550;
                                        v570 = u1.groupOf[v550];

                                        if v570 then
                                            v571 = v570.Clamp;
                                        else
                                            v571 = v570;
                                        end;

                                        if v571 then
                                            v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                        else
                                            v572 = nil;
                                        end;

                                        v553.FloorY = v572;

                                        if BlacklistY and v549.Y < BlacklistY then
                                            v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                        end;

                                        if not v544.materials[v561.Material.Name] then
                                            v544.materials[v561.Material.Name] = v561;
                                        end;

                                        if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                            u1.originalPartInfo[v561] = v553;
                                        end;

                                        table.insert(v544.infos, v553);
                                    end;
                                else
                                    v573 = u1.groupOf[v550];

                                    if not (v573 and v573.CraterOnly) then
                                        v553 = {
                                            OwnedPart = v,
                                            Part = v,
                                            CFrame = v549,
                                            Size = v.Size
                                        };
                                        v554 = minVoxel[v550];
                                        v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                        v561 = v;
                                        v562 = {};
                                        v563 = {};
                                        v564 = (1 / 0);

                                        for i, v2 in p523 do
                                            if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                                v565 = v2.Voxel;

                                                if v554 then
                                                    v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                                    v565 = math.max(v565, v566);
                                                end;

                                                v567 = v565 * v2.Band;

                                                if v2.Kind == "Box" then
                                                    v568 = v2.Size;

                                                    if v567 > 0 then
                                                        v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                                    end;

                                                    v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                                else
                                                    v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                                end;

                                                if v569 then
                                                    table.insert(v563, v2);
                                                    table.insert(v562, v565);
                                                    v564 = math.min(v564, v565);
                                                end;
                                            end;
                                        end;

                                        if #v563 ~= 0 then
                                            v553.Regions = v563;
                                            v553.V = v562;
                                            v553.Voxel = v564;
                                            v553.Owner = v550;
                                            v570 = u1.groupOf[v550];

                                            if v570 then
                                                v571 = v570.Clamp;
                                            else
                                                v571 = v570;
                                            end;

                                            if v571 then
                                                v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                            else
                                                v572 = nil;
                                            end;

                                            v553.FloorY = v572;

                                            if BlacklistY and v549.Y < BlacklistY then
                                                v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                            end;

                                            if not v544.materials[v561.Material.Name] then
                                                v544.materials[v561.Material.Name] = v561;
                                            end;

                                            if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                                u1.originalPartInfo[v561] = v553;
                                            end;

                                            table.insert(v544.infos, v553);
                                        end;
                                    end;
                                end;
                            end;
                        elseif v539 then
                            v553 = {
                                OwnedPart = v,
                                Part = v,
                                CFrame = v549,
                                Size = v.Size
                            };
                            v554 = minVoxel[v550];
                            v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                            v561 = v;
                            v562 = {};
                            v563 = {};
                            v564 = (1 / 0);

                            for i, v2 in p523 do
                                if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                    v565 = v2.Voxel;

                                    if v554 then
                                        v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                        v565 = math.max(v565, v566);
                                    end;

                                    v567 = v565 * v2.Band;

                                    if v2.Kind == "Box" then
                                        v568 = v2.Size;

                                        if v567 > 0 then
                                            v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                        end;

                                        v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                    else
                                        v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                    end;

                                    if v569 then
                                        table.insert(v563, v2);
                                        table.insert(v562, v565);
                                        v564 = math.min(v564, v565);
                                    end;
                                end;
                            end;

                            if #v563 ~= 0 then
                                v553.Regions = v563;
                                v553.V = v562;
                                v553.Voxel = v564;
                                v553.Owner = v550;
                                v570 = u1.groupOf[v550];

                                if v570 then
                                    v571 = v570.Clamp;
                                else
                                    v571 = v570;
                                end;

                                if v571 then
                                    v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                else
                                    v572 = nil;
                                end;

                                v553.FloorY = v572;

                                if BlacklistY and v549.Y < BlacklistY then
                                    v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                end;

                                if not v544.materials[v561.Material.Name] then
                                    v544.materials[v561.Material.Name] = v561;
                                end;

                                if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                    u1.originalPartInfo[v561] = v553;
                                end;

                                table.insert(v544.infos, v553);
                            end;
                        else
                            v573 = u1.groupOf[v550];

                            if not (v573 and v573.CraterOnly) then
                                v553 = {
                                    OwnedPart = v,
                                    Part = v,
                                    CFrame = v549,
                                    Size = v.Size
                                };
                                v554 = minVoxel[v550];
                                v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                v561 = v;
                                v562 = {};
                                v563 = {};
                                v564 = (1 / 0);

                                for i, v2 in p523 do
                                    if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                        v565 = v2.Voxel;

                                        if v554 then
                                            v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                            v565 = math.max(v565, v566);
                                        end;

                                        v567 = v565 * v2.Band;

                                        if v2.Kind == "Box" then
                                            v568 = v2.Size;

                                            if v567 > 0 then
                                                v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                            end;

                                            v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                        else
                                            v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                        end;

                                        if v569 then
                                            table.insert(v563, v2);
                                            table.insert(v562, v565);
                                            v564 = math.min(v564, v565);
                                        end;
                                    end;
                                end;

                                if #v563 ~= 0 then
                                    v553.Regions = v563;
                                    v553.V = v562;
                                    v553.Voxel = v564;
                                    v553.Owner = v550;
                                    v570 = u1.groupOf[v550];

                                    if v570 then
                                        v571 = v570.Clamp;
                                    else
                                        v571 = v570;
                                    end;

                                    if v571 then
                                        v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                    else
                                        v572 = nil;
                                    end;

                                    v553.FloorY = v572;

                                    if BlacklistY and v549.Y < BlacklistY then
                                        v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                    end;

                                    if not v544.materials[v561.Material.Name] then
                                        v544.materials[v561.Material.Name] = v561;
                                    end;

                                    if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                        u1.originalPartInfo[v561] = v553;
                                    end;

                                    table.insert(v544.infos, v553);
                                end;
                            end;
                        end;
                    end;
                elseif SturdyFloorY then
                    v552 = sturdyFloor[v550];

                    if not v552 or v552 > SturdyFloorY + u1.SturdyFloorSlack then
                        if v539 then
                            v553 = {
                                OwnedPart = v,
                                Part = v,
                                CFrame = v549,
                                Size = v.Size
                            };
                            v554 = minVoxel[v550];
                            v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                            v561 = v;
                            v562 = {};
                            v563 = {};
                            v564 = (1 / 0);

                            for i, v2 in p523 do
                                if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                    v565 = v2.Voxel;

                                    if v554 then
                                        v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                        v565 = math.max(v565, v566);
                                    end;

                                    v567 = v565 * v2.Band;

                                    if v2.Kind == "Box" then
                                        v568 = v2.Size;

                                        if v567 > 0 then
                                            v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                        end;

                                        v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                    else
                                        v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                    end;

                                    if v569 then
                                        table.insert(v563, v2);
                                        table.insert(v562, v565);
                                        v564 = math.min(v564, v565);
                                    end;
                                end;
                            end;

                            if #v563 ~= 0 then
                                v553.Regions = v563;
                                v553.V = v562;
                                v553.Voxel = v564;
                                v553.Owner = v550;
                                v570 = u1.groupOf[v550];

                                if v570 then
                                    v571 = v570.Clamp;
                                else
                                    v571 = v570;
                                end;

                                if v571 then
                                    v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                else
                                    v572 = nil;
                                end;

                                v553.FloorY = v572;

                                if BlacklistY and v549.Y < BlacklistY then
                                    v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                end;

                                if not v544.materials[v561.Material.Name] then
                                    v544.materials[v561.Material.Name] = v561;
                                end;

                                if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                    u1.originalPartInfo[v561] = v553;
                                end;

                                table.insert(v544.infos, v553);
                            end;
                        else
                            v573 = u1.groupOf[v550];

                            if not (v573 and v573.CraterOnly) then
                                v553 = {
                                    OwnedPart = v,
                                    Part = v,
                                    CFrame = v549,
                                    Size = v.Size
                                };
                                v554 = minVoxel[v550];
                                v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                                v561 = v;
                                v562 = {};
                                v563 = {};
                                v564 = (1 / 0);

                                for i, v2 in p523 do
                                    if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                        v565 = v2.Voxel;

                                        if v554 then
                                            v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                            v565 = math.max(v565, v566);
                                        end;

                                        v567 = v565 * v2.Band;

                                        if v2.Kind == "Box" then
                                            v568 = v2.Size;

                                            if v567 > 0 then
                                                v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                            end;

                                            v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                        else
                                            v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                        end;

                                        if v569 then
                                            table.insert(v563, v2);
                                            table.insert(v562, v565);
                                            v564 = math.min(v564, v565);
                                        end;
                                    end;
                                end;

                                if #v563 ~= 0 then
                                    v553.Regions = v563;
                                    v553.V = v562;
                                    v553.Voxel = v564;
                                    v553.Owner = v550;
                                    v570 = u1.groupOf[v550];

                                    if v570 then
                                        v571 = v570.Clamp;
                                    else
                                        v571 = v570;
                                    end;

                                    if v571 then
                                        v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                                    else
                                        v572 = nil;
                                    end;

                                    v553.FloorY = v572;

                                    if BlacklistY and v549.Y < BlacklistY then
                                        v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                                    end;

                                    if not v544.materials[v561.Material.Name] then
                                        v544.materials[v561.Material.Name] = v561;
                                    end;

                                    if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                        u1.originalPartInfo[v561] = v553;
                                    end;

                                    table.insert(v544.infos, v553);
                                end;
                            end;
                        end;
                    end;
                elseif v539 then
                    v553 = {
                        OwnedPart = v,
                        Part = v,
                        CFrame = v549,
                        Size = v.Size
                    };
                    v554 = minVoxel[v550];
                    v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                    v561 = v;
                    v562 = {};
                    v563 = {};
                    v564 = (1 / 0);

                    for i, v2 in p523 do
                        if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                            v565 = v2.Voxel;

                            if v554 then
                                v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                v565 = math.max(v565, v566);
                            end;

                            v567 = v565 * v2.Band;

                            if v2.Kind == "Box" then
                                v568 = v2.Size;

                                if v567 > 0 then
                                    v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                end;

                                v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                            else
                                v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                            end;

                            if v569 then
                                table.insert(v563, v2);
                                table.insert(v562, v565);
                                v564 = math.min(v564, v565);
                            end;
                        end;
                    end;

                    if #v563 ~= 0 then
                        v553.Regions = v563;
                        v553.V = v562;
                        v553.Voxel = v564;
                        v553.Owner = v550;
                        v570 = u1.groupOf[v550];

                        if v570 then
                            v571 = v570.Clamp;
                        else
                            v571 = v570;
                        end;

                        if v571 then
                            v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                        else
                            v572 = nil;
                        end;

                        v553.FloorY = v572;

                        if BlacklistY and v549.Y < BlacklistY then
                            v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                        end;

                        if not v544.materials[v561.Material.Name] then
                            v544.materials[v561.Material.Name] = v561;
                        end;

                        if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                            u1.originalPartInfo[v561] = v553;
                        end;

                        table.insert(v544.infos, v553);
                    end;
                else
                    v573 = u1.groupOf[v550];

                    if not (v573 and v573.CraterOnly) then
                        v553 = {
                            OwnedPart = v,
                            Part = v,
                            CFrame = v549,
                            Size = v.Size
                        };
                        v554 = minVoxel[v550];
                        v555, v556, v557, v558, v559, v560 = aabb(v549, v553.Size);
                        v561 = v;
                        v562 = {};
                        v563 = {};
                        v564 = (1 / 0);

                        for i, v2 in p523 do
                            if v2.x0 <= v558 and (v555 <= v2.x1 and (v2.y0 <= v559 and (v556 <= v2.y1 and (v2.z0 <= v560 and v557 <= v2.z1)))) then
                                v565 = v2.Voxel;

                                if v554 then
                                    v566 = math.min(v554, v2.Span / u1.CoarseSpan);
                                    v565 = math.max(v565, v566);
                                end;

                                v567 = v565 * v2.Band;

                                if v2.Kind == "Box" then
                                    v568 = v2.Size;

                                    if v567 > 0 then
                                        v568 = v568 + Vector3.new(v567 * 2, v567 * 2, v567 * 2);
                                    end;

                                    v569 = boxCollision(v2.CFrame, v568, v553.CFrame, v553.Size);
                                else
                                    v569 = boxSphereCollision(v553.CFrame, v553.Size, v2.Center, v2.Radius + v567);
                                end;

                                if v569 then
                                    table.insert(v563, v2);
                                    table.insert(v562, v565);
                                    v564 = math.min(v564, v565);
                                end;
                            end;
                        end;

                        if #v563 ~= 0 then
                            v553.Regions = v563;
                            v553.V = v562;
                            v553.Voxel = v564;
                            v553.Owner = v550;
                            v570 = u1.groupOf[v550];

                            if v570 then
                                v571 = v570.Clamp;
                            else
                                v571 = v570;
                            end;

                            if v571 then
                                v572 = v571 - (v570.FloorLevel and v570.FloorLevel[v550] or 0) * 0.12 or nil;
                            else
                                v572 = nil;
                            end;

                            v553.FloorY = v572;

                            if BlacklistY and v549.Y < BlacklistY then
                                v553.FloorY = math.max(v553.FloorY or BlacklistY, BlacklistY);
                            end;

                            if not v544.materials[v561.Material.Name] then
                                v544.materials[v561.Material.Name] = v561;
                            end;

                            if not (u1.splitPartsToSourcePart[v561] or u1.sourcePartToSplits[v561]) then
                                u1.originalPartInfo[v561] = v553;
                            end;

                            table.insert(v544.infos, v553);
                        end;
                    end;
                end;
            end;
        end;
    end;

    wreck(p523, v544.touched, v544.wrecked, v540, p525.Breach == true);

    if #v529 > 0 then
        wreckLoose(p523, v529, v544.touched, v544.wrecked);
    end;

    local Timing = u1.Timing;
    Timing.Query = Timing.Query + (os.clock() - os_clock_ret);

    return v544;
end;

local function keep(p576, p577, p578) -- Line: 1430
    if p578 then
        local Up = p577.Up;

        while Up do
            local Kept = Up.Kept;

            if Kept == nil then
                Up.Kept = p577;
                break;
            end;

            Kept.Gone = true;
            p577 = Up;
            Up = Up.Up;
        end;
    end;

    table.insert(p576, p577);
end;

local function carveSome(p579, p580, p581) -- Line: 1447
    -- upvalues: splitAtFloor (copy), keep (copy), touches (copy), inside (copy), dividePart (copy), boxCollision (copy), boxSphereCollision (copy), cellRoll (copy), u1 (copy), edgeChance (copy)
    local deleteMode = p579.deleteMode;
    local returnAny = p579.returnAny;
    local seed = p579.seed;
    local roll = p579.roll;
    local chunky = p579.chunky;
    local mixed = p579.mixed;
    local merge = p580.merge;
    local queue = p580.queue;
    local v582 = 0;

    while true do
        local v583, v584, v585;

        while true do
            if p581 and v582 >= 12 then
                if p581 <= os.clock() then
                    return false;
                end;

                v582 = 0;
            end;

            v582 = v582 + 1;
            local active = p580.active;

            if p580.i > #active then
                if #p580.nextActive == 0 then
                    return true;
                end;

                p580.active = p580.nextActive;
                p580.nextActive = {};
                p580.i = 1;
            else
                local nextActive = p580.nextActive;
                v583 = active[p580.i];
                p580.i = p580.i + 1;
                local v586, v587 = splitAtFloor(v583);

                if v586 then
                    keep(queue, v586, merge);

                    if touches(v587) then
                        if not (deleteMode and (not chunky and inside(v587))) then
                            table.insert(nextActive, v587);
                        end;
                    else
                        keep(queue, v587, merge);
                    end;
                else
                    local v588, v589, v590 = dividePart(v583, v583.Voxel);

                    if v589 then
                        if deleteMode then
                            if touches(v588) then
                                if chunky or not inside(v588) then
                                    table.insert(nextActive, v588);
                                end;
                            else
                                keep(queue, v588, merge);
                            end;

                            if touches(v589) then
                                if chunky or not inside(v589) then
                                    table.insert(nextActive, v589);
                                end;
                            else
                                keep(queue, v589, merge);
                            end;
                        elseif v590 then
                            v588.Final = true;
                            v589.Final = true;
                            table.insert(queue, v588);
                            table.insert(queue, v589);
                        else
                            if touches(v588) then
                                table.insert(nextActive, v588);
                            else
                                table.insert(queue, v588);
                            end;

                            if touches(v589) then
                                table.insert(nextActive, v589);
                            else
                                table.insert(queue, v589);
                            end;
                        end;
                    elseif deleteMode then
                        if chunky or not inside(v583) then
                            v584 = false;

                            for _, v in v583.Regions do
                                if v.Kind == "Box" then
                                    v585 = boxCollision(v.CFrame, v.Size, v583.CFrame, v583.Size);
                                else
                                    v585 = boxSphereCollision(v583.CFrame, v583.Size, v.Center, v.Radius + 0);
                                end;

                                if v585 then
                                    v584 = true;
                                    break;
                                end;
                            end;

                            if v584 then
                                if returnAny and (not mixed or cellRoll(roll and roll * v583.CFrame.Position or v583.CFrame.Position, seed + 104729) < u1.MixedShare) then
                                    v583.Final = true;
                                    table.insert(queue, v583);
                                end;
                            elseif cellRoll(roll and roll * v583.CFrame.Position or v583.CFrame.Position, seed) >= edgeChance(v583) then
                                keep(queue, v583, merge);
                            elseif chunky then
                                v583.Final = true;
                                table.insert(queue, v583);
                            end;
                        end;
                    else
                        v583.Final = true;

                        if not v583.OwnedPart then
                            table.insert(queue, v583);
                        end;
                    end;
                end;
            end;
        end;

        if chunky or not inside(v583) then
            v584 = false;

            for _, v in v583.Regions do
                if v.Kind == "Box" then
                    v585 = boxCollision(v.CFrame, v.Size, v583.CFrame, v583.Size);
                else
                    v585 = boxSphereCollision(v583.CFrame, v583.Size, v.Center, v.Radius + 0);
                end;

                if v585 then
                    v584 = true;
                    break;
                end;
            end;

            if v584 then
                if returnAny and (not mixed or cellRoll(roll and roll * v583.CFrame.Position or v583.CFrame.Position, seed + 104729) < u1.MixedShare) then
                    v583.Final = true;
                    table.insert(queue, v583);
                end;
            elseif cellRoll(roll and roll * v583.CFrame.Position or v583.CFrame.Position, seed) >= edgeChance(v583) then
                keep(queue, v583, merge);
            elseif chunky then
                v583.Final = true;
                table.insert(queue, v583);
            end;
        end;
    end;
end;

local function mergeFor(p591, p592) -- Line: 1551
    -- upvalues: u1 (copy)
    if not p591.merge then
        return false;
    end;

    local v593 = u1.groupOf[p592.Owner or p592.Part];

    if v593 then
        v593 = u1.SupportedBy[v593.Root.Name];
    end;

    return not v593;
end;

local function settle(p594) -- Line: 1559
    local queue = p594.queue;
    local v595 = 0;

    for i = 1, #queue do
        local v596 = queue[i];

        if not v596.Gone then
            v595 = v595 + 1;
            queue[v595] = v596;
        end;

        v596.Up = nil;
        v596.Kept = nil;
        local _ = i;
    end;

    for i = #queue, v595 + 1, -1 do
        queue[i] = nil;
        local _ = i;
    end;

    p594.root.Kept = nil;

    return queue;
end;

local function carve(p597, p598) -- Line: 1578
    -- upvalues: u1 (copy), carveSome (copy), settle (copy)
    local v599 = {
        i = 1,
        queue = {},
        active = { p598 },
        nextActive = {},
        root = p598
    };
    local v600;

    if p597.merge then
        local v601 = u1.groupOf[p598.Owner or p598.Part];

        if v601 then
            v601 = u1.SupportedBy[v601.Root.Name];
        end;

        v600 = not v601;
    else
        v600 = false;
    end;

    v599.merge = v600;
    carveSome(p597, v599, nil);

    return settle(v599);
end;

local function finishJob(p602) -- Line: 1584
    -- upvalues: u522 (ref), dropUnsupported (copy), u1 (copy)
    if u522 == p602 then
        u522 = nil;
    end;

    local os_clock_ret = os.clock();
    dropUnsupported(p602.drawQueue);
    local v603;

    if p602.rim then
        local splitPartsToSourcePart = u1.splitPartsToSourcePart;
        v603 = {};

        for _, v in p602.rim do
            if splitPartsToSourcePart[v[1]] then
                table.insert(v603, v);
            end;
        end;

        u1.LastRim = v603;
    else
        v603 = nil;
    end;

    local touched = p602.touched;

    for _, v in p602.drawQueue do
        if u1.originalPartInfo[v[3]] then
            touched[v[3]] = true;
        end;
    end;

    if p602.sliced then
        for _, v in p602.finalList do
            local v604;

            if v then
                v604 = v.OwnedPart;
            else
                v604 = v;
            end;

            if v604 then
                u1.HideVoxel(v604);
            end;
        end;

        table.clear(p602.finalList);
        table.clear(p602.finalParts);
    end;

    u1.LastTouched = touched;
    u1.LastCutAt = os.clock();
    local Timing = u1.Timing;
    Timing.Cuts = Timing.Cuts + 1;
    Timing.Render = Timing.Render + (os.clock() - os_clock_ret);

    if p602.done then
        p602.done(touched, v603);
    end;
end;

local function stepJob(p605, p606) -- Line: 1627
    -- upvalues: u1 (copy), render (copy), rimOf (copy), carveSome (copy), settle (copy), carve (copy), finishJob (copy)
    local Timing = u1.Timing;

    if p605.sliced then
        local infos = p605.infos;
        local SliceChunk = u1.SliceChunk;

        while p605.chunk or (p605.carving or p605.index <= #infos) do
            local os_clock_ret = os.clock();
            local chunk = p605.chunk;
            local v607;

            if chunk then
                local entry = chunk.entry;
                local v608 = entry[2];
                local v609 = #v608;

                if v609 - chunk.at + 1 > SliceChunk + SliceChunk / 2 then
                    v609 = chunk.at + SliceChunk - 1;
                end;

                local v610 = #v608 <= v609;
                render({
                    { entry[1], table.move(v608, chunk.at, v609, 1, {}), entry[3] }
                }, true, p605.finalParts, p605.finalList, p605.opts, p605.anchor, (1 / 0), not v610);
                chunk.at = v609 + 1;

                if v610 then
                    p605.chunk = nil;

                    if p605.rim then
                        rimOf({ entry }, p605.rim);
                        v607 = os_clock_ret;
                    else
                        v607 = os_clock_ret;
                    end;
                else
                    v607 = os_clock_ret;
                end;
            else
                local carving = p605.carving;

                if not carving then
                    local v611 = infos[p605.index];
                    p605.index = p605.index + 1;
                    carving = {
                        i = 1,
                        info = v611,
                        queue = {},
                        active = { v611 },
                        nextActive = {},
                        root = v611
                    };
                    local v612;

                    if p605.merge then
                        local v613 = u1.groupOf[v611.Owner or v611.Part];

                        if v613 then
                            v613 = u1.SupportedBy[v613.Root.Name];
                        end;

                        v612 = not v613;
                    else
                        v612 = false;
                    end;

                    carving.merge = v612;
                    p605.carving = carving;
                end;

                local v614 = carveSome(p605, carving, p606);
                v607 = os.clock();

                if v614 then
                    p605.carving = nil;
                    local v615 = { carving.info.Part, settle(carving), carving.info.Owner };
                    table.insert(p605.drawQueue, v615);
                    p605.chunk = {
                        at = 1,
                        entry = v615
                    };
                end;
            end;

            local os_clock_ret2 = os.clock();
            Timing.Split = Timing.Split + (v607 - os_clock_ret);
            Timing.Render = Timing.Render + (os_clock_ret2 - v607);

            if p606 and (p606 <= os_clock_ret2 and (p605.chunk or (p605.carving or p605.index <= #infos))) then
                return false;
            end;
        end;
    else
        local os_clock_ret = os.clock();

        for _, v in p605.infos do
            local drawQueue = p605.drawQueue;
            local v616 = { v.Part, carve(p605, v), v.Owner };
            table.insert(drawQueue, v616);
        end;

        local os_clock_ret2 = os.clock();
        render(p605.drawQueue, p605.deleteMode, p605.finalParts, p605.finalList, p605.opts, p605.anchor);

        if p605.rim then
            rimOf(p605.drawQueue, p605.rim);
        end;

        Timing.Split = Timing.Split + (os_clock_ret2 - os_clock_ret);
        Timing.Render = Timing.Render + (os.clock() - os_clock_ret2);
    end;

    finishJob(p605);

    return true;
end;

function u1.Busy() -- Line: 1693
    -- upvalues: u522 (ref)
    return u522 ~= nil;
end;

function u1.Step(p617) -- Line: 1697
    -- upvalues: u522 (ref), stepJob (copy)
    local v618 = u522;

    return not v618 and true or stepJob(v618, os.clock() + p617);
end;

function u1.Flush() -- Line: 1705
    -- upvalues: u522 (ref), stepJob (copy)
    while u522 do
        stepJob(u522, nil);
    end;
end;

function u1.Touches(p619, p620, p621, p622, p623) -- Line: 1711
    -- upvalues: u1 (copy), aabb (copy), gridParts (copy)
    if not u1.overlapParams then
        return false;
    end;

    local v624 = p621 and u1.sturdy or nil;
    local v625;

    if p623 then
        v625 = nil;
    else
        v625 = u1.guard or nil;
    end;

    local PartBoundsInBox = workspace:GetPartBoundsInBox(p619, p620, u1.overlapParams);

    if v624 then
        local splitPartsToSourcePart = u1.splitPartsToSourcePart;

        for _, v in PartBoundsInBox do
            local v626 = splitPartsToSourcePart[v] or v;

            if not v624[v626] then
                return true;
            end;

            local v627;

            if p622 == nil then
                v627 = false;
            else
                v627 = p622 <= (u1.sturdyBottom[v626] or (-1 / 0));
            end;

            if v627 then
                return true;
            end;
        end;
    elseif #PartBoundsInBox > 0 then
        return true;
    end;

    local v628, v629, v630, v631, v632, v633 = aabb(p619, p620);
    local originalPartInfo = u1.originalPartInfo;

    for _, v in u1.groups do
        local Bounds = v.Bounds;

        for _, v2 in gridParts(v, {
            {
                x0 = v628,
                z0 = v630,
                x1 = v631,
                z1 = v633
            }
        }) do
            if not originalPartInfo[v2] then
                local v634;

                if v624 and v624[v2] then
                    local v635;

                    if p622 == nil then
                        v635 = false;
                    else
                        v635 = p622 <= (u1.sturdyBottom[v2] or (-1 / 0));
                    end;

                    if v635 then
                        if not (v625 and v625[v2]) then
                            v634 = Bounds[v2];

                            if v628 <= v634[4] and (v634[1] <= v631 and (v629 <= v634[5] and (v634[2] <= v632 and (v630 <= v634[6] and v634[3] <= v633)))) then
                                return true;
                            end;
                        end;
                    end;
                elseif not (v625 and v625[v2]) then
                    v634 = Bounds[v2];

                    if v628 <= v634[4] and (v634[1] <= v631 and (v629 <= v634[5] and (v634[2] <= v632 and (v630 <= v634[6] and v634[3] <= v633)))) then
                        return true;
                    end;
                end;
            end;
        end;
    end;

    return false;
end;

function u1.Footprint(p636, p637) -- Line: 1747
    -- upvalues: regionsOf (copy), u1 (copy), padBounds (copy), gridParts (copy), boxCollision (copy), boxSphereCollision (copy)
    local v638 = p637 or (1 / 0);
    local v639 = regionsOf(p636);
    local v640 = {};
    local v641 = {};
    local v642 = (1 / 0);
    local v643 = (1 / 0);
    local v644 = (-1 / 0);
    local v645 = (-1 / 0);

    if #v639 == 0 then
        return false, v640, v641, v642, v643, v644, v645, false;
    end;

    local FootprintPad = u1.FootprintPad;
    local table_create_ret = table.create(#v639);
    local v646 = (-1 / 0);
    local v647 = (1 / 0);
    local v648 = (1 / 0);
    local v649 = (-1 / 0);

    for i, v in v639 do
        padBounds(v);
        local v650 = v.x0 - FootprintPad;
        local v651 = v.z0 - FootprintPad;
        local v652 = v.x1 + FootprintPad;
        local v653 = v.z1 + FootprintPad;
        table_create_ret[i] = {
            x0 = v650,
            z0 = v651,
            x1 = v652,
            z1 = v653
        };
        v647 = math.min(v647, v650);
        v648 = math.min(v648, v651);
        v649 = math.max(v649, v652);
        v646 = math.max(v646, v653);
    end;

    local mapBox = u1.mapBox;
    local v654 = mapBox and (mapBox[1] <= v649 and (v647 <= mapBox[4] and (mapBox[3] <= v646 and v648 <= mapBox[6]))) and true or false;
    local BlacklistY = p636.BlacklistY;
    local v655;

    if p636.Gentle == true then
        v655 = u1.sturdy or nil;
    else
        v655 = nil;
    end;

    local homeOf = u1.homeOf;
    local wholePart = u1.wholePart;
    local minVoxel = u1.minVoxel;
    local CoarseSpan = u1.CoarseSpan;
    local v656 = v654;

    for _, v in u1.groups do
        local Box = v.Box;

        if Box and (v649 >= Box[1] and (Box[4] >= v647 and (v646 >= Box[3] and Box[6] >= v648))) then
            if v.Deferrable then
                local Bounds = v.Bounds;

                for _, v2 in gridParts(v, table_create_ret) do
                    if not v641[v2] then
                        local v657, v658, v659, v660, v661, v662, v663, v664, v665, v666, v667, v668, v669, v670, v671;

                        if v655 and v655[v2] then
                            local SturdyFloorY = p636.SturdyFloorY;
                            local v672;

                            if SturdyFloorY == nil then
                                v672 = false;
                            else
                                v672 = SturdyFloorY <= (u1.sturdyBottom[v2] or (-1 / 0));
                            end;

                            if v672 then
                                v657 = Bounds[v2];
                                v658 = homeOf[v2];

                                if v657 and v658 then
                                    v659 = false;

                                    if wholePart[v2] then
                                        v660 = v2;
                                        v661 = false;

                                        for _, v3 in v639 do
                                            if v657[4] >= v3.x0 - FootprintPad and (v657[1] <= v3.x1 + FootprintPad and (v657[5] >= v3.y0 - FootprintPad and (v657[2] <= v3.y1 + FootprintPad and (v657[6] >= v3.z0 - FootprintPad and v657[3] <= v3.z1 + FootprintPad)))) then
                                                v661 = true;
                                                break;
                                            end;
                                        end;

                                        if v661 then
                                            v662 = {
                                                Size = Vector3.new(0.2, 0.2, 0.2),
                                                CFrame = v658
                                            };

                                            for _, v3 in v639 do
                                                if v3.Kind == "Box" then
                                                    v663 = v3.Size;

                                                    if FootprintPad > 0 then
                                                        v663 = v663 + Vector3.new(FootprintPad * 2, FootprintPad * 2, FootprintPad * 2);
                                                    end;

                                                    v664 = boxCollision(v3.CFrame, v663, v662.CFrame, v662.Size);
                                                else
                                                    v664 = boxSphereCollision(v662.CFrame, v662.Size, v3.Center, v3.Radius + FootprintPad);
                                                end;

                                                if v664 then
                                                    v659 = true;
                                                    break;
                                                end;
                                            end;
                                        end;
                                    elseif BlacklistY and v657[5] < BlacklistY - FootprintPad then
                                        v660 = v2;
                                    else
                                        v665 = minVoxel[v2];
                                        v660 = v2;
                                        v666 = nil;

                                        for _, v3 in v639 do
                                            if v657[4] >= v3.x0 - FootprintPad and (v657[1] <= v3.x1 + FootprintPad and (v657[5] >= v3.y0 - FootprintPad and (v657[2] <= v3.y1 + FootprintPad and (v657[6] >= v3.z0 - FootprintPad and v657[3] <= v3.z1 + FootprintPad)))) then
                                                v667 = v3.Voxel;

                                                if v665 then
                                                    v668 = math.min(v665, v3.Span / CoarseSpan);
                                                    v667 = math.max(v667, v668);
                                                end;

                                                v666 = v666 or {
                                                    CFrame = v658,
                                                    Size = v660.Size
                                                };
                                                v669 = v667 * v3.Band + FootprintPad;

                                                if v3.Kind == "Box" then
                                                    v670 = v3.Size;

                                                    if v669 > 0 then
                                                        v670 = v670 + Vector3.new(v669 * 2, v669 * 2, v669 * 2);
                                                    end;

                                                    v671 = boxCollision(v3.CFrame, v670, v666.CFrame, v666.Size);
                                                else
                                                    v671 = boxSphereCollision(v666.CFrame, v666.Size, v3.Center, v3.Radius + v669);
                                                end;

                                                if v671 then
                                                    v659 = true;
                                                    break;
                                                end;
                                            end;
                                        end;
                                    end;

                                    if v659 then
                                        v654 = (v638 < v657[4] - v657[1] or v638 < v657[6] - v657[3]) and true or v654;
                                        v641[v660] = true;
                                        table.insert(v640, v660);
                                        v642 = math.min(v642, v657[1]);
                                        v643 = math.min(v643, v657[3]);
                                        v644 = math.max(v644, v657[4]);
                                        v645 = math.max(v645, v657[6]);
                                    end;
                                end;
                            end;
                        else
                            v657 = Bounds[v2];
                            v658 = homeOf[v2];

                            if v657 and v658 then
                                v659 = false;

                                if wholePart[v2] then
                                    v660 = v2;
                                    v661 = false;

                                    for _, v3 in v639 do
                                        if v657[4] >= v3.x0 - FootprintPad and (v657[1] <= v3.x1 + FootprintPad and (v657[5] >= v3.y0 - FootprintPad and (v657[2] <= v3.y1 + FootprintPad and (v657[6] >= v3.z0 - FootprintPad and v657[3] <= v3.z1 + FootprintPad)))) then
                                            v661 = true;
                                            break;
                                        end;
                                    end;

                                    if v661 then
                                        v662 = {
                                            Size = Vector3.new(0.2, 0.2, 0.2),
                                            CFrame = v658
                                        };

                                        for _, v3 in v639 do
                                            if v3.Kind == "Box" then
                                                v663 = v3.Size;

                                                if FootprintPad > 0 then
                                                    v663 = v663 + Vector3.new(FootprintPad * 2, FootprintPad * 2, FootprintPad * 2);
                                                end;

                                                v664 = boxCollision(v3.CFrame, v663, v662.CFrame, v662.Size);
                                            else
                                                v664 = boxSphereCollision(v662.CFrame, v662.Size, v3.Center, v3.Radius + FootprintPad);
                                            end;

                                            if v664 then
                                                v659 = true;
                                                break;
                                            end;
                                        end;
                                    end;
                                elseif BlacklistY and v657[5] < BlacklistY - FootprintPad then
                                    v660 = v2;
                                else
                                    v665 = minVoxel[v2];
                                    v660 = v2;
                                    v666 = nil;

                                    for _, v3 in v639 do
                                        if v657[4] >= v3.x0 - FootprintPad and (v657[1] <= v3.x1 + FootprintPad and (v657[5] >= v3.y0 - FootprintPad and (v657[2] <= v3.y1 + FootprintPad and (v657[6] >= v3.z0 - FootprintPad and v657[3] <= v3.z1 + FootprintPad)))) then
                                            v667 = v3.Voxel;

                                            if v665 then
                                                v668 = math.min(v665, v3.Span / CoarseSpan);
                                                v667 = math.max(v667, v668);
                                            end;

                                            v666 = v666 or {
                                                CFrame = v658,
                                                Size = v660.Size
                                            };
                                            v669 = v667 * v3.Band + FootprintPad;

                                            if v3.Kind == "Box" then
                                                v670 = v3.Size;

                                                if v669 > 0 then
                                                    v670 = v670 + Vector3.new(v669 * 2, v669 * 2, v669 * 2);
                                                end;

                                                v671 = boxCollision(v3.CFrame, v670, v666.CFrame, v666.Size);
                                            else
                                                v671 = boxSphereCollision(v666.CFrame, v666.Size, v3.Center, v3.Radius + v669);
                                            end;

                                            if v671 then
                                                v659 = true;
                                                break;
                                            end;
                                        end;
                                    end;
                                end;

                                if v659 then
                                    v654 = (v638 < v657[4] - v657[1] or v638 < v657[6] - v657[3]) and true or v654;
                                    v641[v660] = true;
                                    table.insert(v640, v660);
                                    v642 = math.min(v642, v657[1]);
                                    v643 = math.min(v643, v657[3]);
                                    v644 = math.max(v644, v657[4]);
                                    v645 = math.max(v645, v657[6]);
                                end;
                            end;
                        end;
                    end;
                end;
            else
                v654 = true;
                v656 = true;
            end;
        end;
    end;

    return v654, v640, v641, v642, v643, v644, v645, v656;
end;

function u1.Cut(p673, p674) -- Line: 1842
    -- upvalues: u1 (copy), regionsOf (copy), begin (copy), finishJob (copy), u522 (ref), stepJob (copy)
    u1.Flush();
    u1.LastRim = nil;
    u1.LastTouched = {};

    if not u1.overlapParams then
        if p674 then
            p674(u1.LastTouched, nil);
        end;

        return {}, {}, {}, false;
    end;

    local v675, v676, v677 = regionsOf(p673);

    if #v675 == 0 then
        if p674 then
            p674(u1.LastTouched, nil);
        end;

        return {}, {}, {}, false;
    end;

    u1.LastReach = v677;
    local v678 = begin(v675, v676, p673, p674);
    local v679 = #v678.infos > 0 and true or next(v678.touched) ~= nil;

    if #v678.infos == 0 then
        finishJob(v678);

        return v678.finalParts, v678.finalList, v678.materials, v679, v678.infos, v678.wrecked;
    end;

    u522 = v678;

    if not v678.sliced then
        stepJob(v678, nil);
    end;

    return v678.finalParts, v678.finalList, v678.materials, v679, v678.infos, v678.wrecked;
end;

function u1.RestorePart(p680) -- Line: 1873
    -- upvalues: u1 (copy), cacheKeyForPart (copy), release (copy), u11 (copy), u12 (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy), u9 (copy), resetPartProps (copy)
    u1.Flush();
    local v681 = u1.originalPartInfo[p680];

    if v681 then
        u1.originalPartInfo[p680] = nil;
        local v682 = u1.sourcePartToSplits[p680];
        u1.sourcePartToSplits[p680] = nil;
        local v683;

        if p680 then
            v683 = u1.groupOf[p680];
        else
            v683 = p680;
        end;

        local v684;

        if v683 then
            if v683.SturdyHolder and u1.sturdy[p680] then
                v684 = v683.SturdyCaches;
                local _ = v683.SturdyHolder;
            else
                v684 = v683.Caches;
                local _ = v683.Holder;
            end;
        else
            v684 = u1.caches;
            local _ = u1.currentMap;
        end;

        local v685 = v684[cacheKeyForPart(p680)];
        local v686 = {};
        local v687 = {};

        if v682 then
            local v688 = 0;

            for i, v in v682 do
                if i ~= "LastCut" then
                    v688 = v688 + #v;
                end;
            end;

            local v689 = u1.RestoreInline < v688;

            for i, v in v682 do
                if i ~= "LastCut" then
                    for _, v2 in v do
                        local OwnedPart = v2.OwnedPart;

                        if OwnedPart and OwnedPart ~= v2.Part then
                            u1.sourcePartToSplits[OwnedPart] = nil;
                            v2.OwnedPart = nil;

                            if v689 then
                                release(OwnedPart, v2, nil);
                                u11[OwnedPart] = v685 or true;
                                table.insert(u12, OwnedPart);
                            else
                                release(OwnedPart, v2, v685);
                                table.insert(v686, OwnedPart);
                                local v690 = u2[OwnedPart];

                                if not v690 then
                                    u3 = u3 + 1;
                                    local v691 = u3 % 65536;
                                    v690 = CFrame_new_ret2 + Vector3.new(v691 % 256 * 64, 0, v691 // 256 * 64);
                                    u2[OwnedPart] = v690;
                                end;

                                table.insert(v687, v690);
                            end;
                        end;
                    end;
                end;
            end;
        end;

        if u9[p680] then
            p680.Color = u9[p680];
        end;

        resetPartProps(p680);
        table.insert(v686, p680);
        table.insert(v687, v681.CFrame);
        workspace:BulkMoveTo(v686, v687, Enum.BulkMoveMode.FireCFrameChanged);

        return true;
    end;
end;

function u1.Tidy(p692) -- Line: 1924
    -- upvalues: u12 (copy), u13 (ref), u11 (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy)
    local v693 = #u12;

    if v693 < u13 then
        if v693 > 0 then
            table.clear(u12);
            u13 = 1;
        end;

        return;
    end;

    local v694 = {};
    local v695 = {};

    while u13 <= v693 and #v694 < p692 do
        local v696 = u12[u13];
        u13 = u13 + 1;
        local v697 = u11[v696];

        if v697 then
            u11[v696] = nil;

            if v696.Parent then
                table.insert(v694, v696);
                local v698 = u2[v696];

                if not v698 then
                    u3 = u3 + 1;
                    local v699 = u3 % 65536;
                    v698 = CFrame_new_ret2 + Vector3.new(v699 % 256 * 64, 0, v699 // 256 * 64);
                    u2[v696] = v698;
                end;

                table.insert(v695, v698);

                if v697 ~= true then
                    v697:MakeAvailable(v696);
                end;
            end;
        end;
    end;

    if #v694 > 0 then
        workspace:BulkMoveTo(v694, v695, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end;

function u1.RestoreAll() -- Line: 1954
    -- upvalues: u1 (copy)
    u1.Flush();
    u1.FallClear();
    local v700 = {};

    for i in u1.originalPartInfo do
        table.insert(v700, i);
    end;

    for _, v in v700 do
        u1.RestorePart(v);
    end;

    return v700;
end;

function u1.Expired(p701) -- Line: 1967
    -- upvalues: u1 (copy)
    local os_clock_ret = os.clock();
    local v702 = {};

    for i, v in u1.sourcePartToSplits do
        if u1.originalPartInfo[i] and p701 <= os_clock_ret - v.LastCut then
            table.insert(v702, i);
        end;
    end;

    return v702;
end;

function u1.HideVoxel(p703) -- Line: 1978
    -- upvalues: u1 (copy), resetPartProps (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy), cacheKeyForPart (copy)
    u1.Flush();

    if u1.sourcePartToSplits[p703] then
        resetPartProps(p703);
        local v704 = u2[p703];

        if not v704 then
            u3 = u3 + 1;
            local v705 = u3 % 65536;
            v704 = CFrame_new_ret2 + Vector3.new(v705 % 256 * 64, 0, v705 // 256 * 64);
            u2[p703] = v704;
        end;

        p703.CFrame = v704;

        return;
    end;

    local v706 = u1.splitPartsToSourcePart[p703];
    local v707 = u1.splitPartsToEntry[p703];
    resetPartProps(p703);

    if not v706 then
        return;
    end;

    p703.CollisionGroup = u1.RubbleGroup;
    local v708;

    if v706 then
        v708 = u1.groupOf[v706];
    else
        v708 = v706;
    end;

    local v709;

    if v708 then
        if v708.SturdyHolder and u1.sturdy[v706] then
            v709 = v708.SturdyCaches;
            local _ = v708.SturdyHolder;
        else
            v709 = v708.Caches;
            local _ = v708.Holder;
        end;
    else
        v709 = u1.caches;
        local _ = u1.currentMap;
    end;

    local v710 = v709[cacheKeyForPart(v706)];

    if v707 then
        if v710 then
            v710:MakeAvailable(p703);
        end;

        local v711 = u2[p703];

        if not v711 then
            u3 = u3 + 1;
            local v712 = u3 % 65536;
            v711 = CFrame_new_ret2 + Vector3.new(v712 % 256 * 64, 0, v712 // 256 * 64);
            u2[p703] = v711;
        end;

        p703.CFrame = v711;
        v707.OwnedPart = nil;
    end;
end;

function u1.DropChunk(p713) -- Line: 2002
    -- upvalues: u1 (copy), resetPartProps (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy), cacheKeyForPart (copy)
    if u1.sourcePartToSplits[p713] then
        resetPartProps(p713);
        local v714 = u2[p713];

        if not v714 then
            u3 = u3 + 1;
            local v715 = u3 % 65536;
            v714 = CFrame_new_ret2 + Vector3.new(v715 % 256 * 64, 0, v715 // 256 * 64);
            u2[p713] = v714;
        end;

        p713.CFrame = v714;

        return;
    end;

    local v716 = u1.splitPartsToEntry[p713];

    if not v716 or v716.OwnedPart ~= p713 then
        u1.HideVoxel(p713);

        return;
    end;

    local v717 = u1.splitPartsToSourcePart[p713];
    resetPartProps(p713);
    p713.CollisionGroup = u1.RubbleGroup;
    local v718 = u2[p713];

    if not v718 then
        u3 = u3 + 1;
        local v719 = u3 % 65536;
        v718 = CFrame_new_ret2 + Vector3.new(v719 % 256 * 64, 0, v719 // 256 * 64);
        u2[p713] = v718;
    end;

    p713.CFrame = v718;
    v716.OwnedPart = nil;

    if v717 then
        local v720;

        if v717 then
            v720 = u1.groupOf[v717];
        else
            v720 = v717;
        end;

        local v721;

        if v720 then
            if v720.SturdyHolder and u1.sturdy[v717] then
                v721 = v720.SturdyCaches;
                local _ = v720.SturdyHolder;
            else
                v721 = v720.Caches;
                local _ = v720.Holder;
            end;
        else
            v721 = u1.caches;
            local _ = u1.currentMap;
        end;

        v717 = v721[cacheKeyForPart(v717)];
    end;

    if v717 then
        v717:MakeAvailable(p713);
    end;
end;

function u1.FallKey(p722, p723, p724) -- Line: 2024
    local v725 = p722:PointToObjectSpace(p724);
    local math_floor_ret = math.floor((v725.X / p723.X + 0.5) * 65536 + 0.5);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 65535);
    local math_floor_ret2 = math.floor((v725.Y / p723.Y + 0.5) * 65536 + 0.5);
    local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 65535);
    local math_floor_ret3 = math.floor((v725.Z / p723.Z + 0.5) * 65536 + 0.5);

    return math_clamp_ret, math_clamp_ret2, math.clamp(math_floor_ret3, 0, 65535);
end;

function u1.Spawn(p726, p727, p728) -- Line: 2031
    -- upvalues: u1 (copy), cacheKeyForPart (copy), u16 (copy), script_PartCache (copy), u8 (copy), u10 (copy)
    local v729 = u1.sourcePartToSplits[p726];

    if not (v729 and u1.originalPartInfo[p726]) then
        return nil;
    end;

    local v730 = cacheKeyForPart(p726);
    local v731;

    if p726 then
        v731 = u1.groupOf[p726];
    else
        v731 = p726;
    end;

    local v732, v733;

    if v731 then
        if v731.SturdyHolder and u1.sturdy[p726] then
            v732 = v731.SturdyCaches;
            v733 = v731.SturdyHolder;
        else
            v732 = v731.Caches;
            v733 = v731.Holder;
        end;
    else
        v732 = u1.caches;
        v733 = u1.currentMap;
    end;

    local v734 = v732[v730];

    if not v734 then
        local v735 = p726:Clone();
        v735:ClearAllChildren();
        local Attribute = v735:GetAttribute("CullGlass");

        if type(Attribute) == "number" then
            v735.Transparency = Attribute;
        end;

        v735:SetAttribute("DID", nil);
        v735:SetAttribute("DHome", nil);
        v735:SetAttribute("Floor", nil);
        v735.CollisionGroup = u1.RubbleGroup;
        v735.Anchored = true;
        local v736 = u16[p726];

        if v736 then
            v735.CanCollide = v736[1];
            v735.CanQuery = v736[2];

            if v736[3] ~= nil then
                v735.CanTouch = v736[3];
                v735.CastShadow = v736[4];
            end;
        end;

        v734 = script_PartCache.new(v735, v733, 4);
        v732[v730] = v734;
    end;

    local os_clock_ret = os.clock();
    local v737 = {
        Final = true,
        WasFinal = true,
        AlreadySplit = true,
        Size = p728,
        Part = p726,
        CFrame = p727,
        CacheKey = v730,
        Cache = v734,
        Start = os_clock_ret,
        LastValidVel = os_clock_ret
    };
    local v738 = v734:Get();
    u8[v738] = v730;
    u1.splitPartsToEntry[v738] = v737;
    u1.splitPartsToSourcePart[v738] = p726;
    v737.OwnedPart = v738;

    if not u10[v738] then
        u10[v738] = v738.Name;
    end;

    v738.Name = "DestroyedPart";
    v738.Size = p728 * u1.VoxelScalar;
    v738.CFrame = p727;
    table.insert(v729, { v737 });

    return v737, v738;
end;

u1.FlingGravity = 150;

function u1.FallGravity() -- Line: 2079
    -- upvalues: u1 (copy)
    local Attribute = workspace:GetAttribute("DestructionCollapseGravity");

    if type(Attribute) ~= "number" or (Attribute < 1 or not Attribute) then
        Attribute = u1.CollapseGravity or workspace.Gravity;
    end;

    return Attribute;
end;

function u1.FallFrame(p739, p740) -- Line: 2084
    local v741 = {};
    local v742 = {};

    for i, v in p739 do
        local v743 = p740[i];
        local RightVector = v.RightVector;
        local UpVector = v.UpVector;
        local LookVector = v.LookVector;

        if math.abs(UpVector.Y) >= math.abs(RightVector.Y) then
            UpVector = RightVector;
        end;

        if math.abs(LookVector.Y) >= math.abs(UpVector.Y) then
            LookVector = UpVector;
        end;

        if math.abs(LookVector.Y) < 0.02 then
            local v744 = v743.X * v743.Y * v743.Z;
            local v745 = math.atan2(LookVector.Z, LookVector.X) % 1.5707963267948966;
            local math_floor_ret = math.floor(v745 / 1.5707963267948966 * 360 + 0.5);
            local v746 = math_floor_ret % 360;
            v741[v746] = (v741[v746] or 0) + v744;
            v742[v746] = (v742[v746] or 0) + v744 * (v745 - math_floor_ret * 1.5707963267948966 / 360);
        end;
    end;

    local v747 = 0;
    local v748 = 0;

    for i, v in v741 do
        if v747 < v or v == v747 and i < v748 then
            v748 = i;
            v747 = v;
        end;
    end;

    local v749 = v747 > 0 and v748 * 1.5707963267948966 / 360 + v742[v748] / v747 or 0;
    local v750 = math.abs(v749) < 0.0005 and 0 or v749;
    local math_cos_ret = math.cos(v750);
    local math_sin_ret = math.sin(v750);
    local v751 = (-1 / 0);
    local v752 = (1 / 0);
    local v753 = (-1 / 0);
    local v754 = (1 / 0);
    local v755 = (1 / 0);
    local v756 = (-1 / 0);

    for i, v in p739 do
        local v757 = p740[i];
        local Position = v.Position;
        local RightVector = v.RightVector;
        local UpVector = v.UpVector;
        local LookVector = v.LookVector;
        local v758 = v757.X / 2;
        local v759 = v757.Y / 2;
        local v760 = v757.Z / 2;
        local v761 = Position.X * math_cos_ret + Position.Z * math_sin_ret;
        local v762 = Position.Z * math_cos_ret - Position.X * math_sin_ret;
        local v763 = math.abs(RightVector.X * math_cos_ret + RightVector.Z * math_sin_ret) * v758 + math.abs(UpVector.X * math_cos_ret + UpVector.Z * math_sin_ret) * v759 + math.abs(LookVector.X * math_cos_ret + LookVector.Z * math_sin_ret) * v760;
        local v764 = math.abs(RightVector.Z * math_cos_ret - RightVector.X * math_sin_ret) * v758 + math.abs(UpVector.Z * math_cos_ret - UpVector.X * math_sin_ret) * v759 + math.abs(LookVector.Z * math_cos_ret - LookVector.X * math_sin_ret) * v760;
        local v765 = math.abs(RightVector.Y) * v758 + math.abs(UpVector.Y) * v759 + math.abs(LookVector.Y) * v760;
        v754 = math.min(v754, v761 - v763);
        v755 = math.min(v755, v762 - v764);
        v756 = math.max(v756, v761 + v763);
        v751 = math.max(v751, v762 + v764);
        v752 = math.min(v752, Position.Y - v765);
        v753 = math.max(v753, Position.Y + v765);
    end;

    return {
        math_cos_ret,
        math_sin_ret,
        v754,
        v755,
        v756,
        v751,
        v752,
        v753
    };
end;

function u1.FallInside(p766, p767, p768, p769) -- Line: 2132
    local v770 = p767.X * p766[1] + p767.Z * p766[2];
    local v771 = p767.Z * p766[1] - p767.X * p766[2];
    local v772;

    if p766[3] - p768 < v770 and (v770 < p766[5] + p768 and (p766[4] - p768 < v771 and v771 < p766[6] + p768)) and p767.Y > (p769 or p766[7]) - p768 then
        v772 = p767.Y < p766[8] + p768 * 2.5;
    else
        v772 = false;
    end;

    return v772;
end;

function u1.FallBind(u773) -- Line: 2137
    -- upvalues: u1 (copy), u11 (copy)
    local byId = u1.byId;
    local originalPartInfo = u1.originalPartInfo;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local falling = u1.falling;
    local chunks = u1.chunks;
    local os_clock_ret = os.clock();
    local u774 = {};
    local u775 = {};
    local u776 = {};
    local u777 = {};
    local u778 = {};
    local u779 = {};
    local v780 = 0;
    local u781 = 0;
    local u782 = 0;
    local u783 = nil;
    local u784 = nil;

    local function take(p785, p786, p787, p788, p789) -- Line: 2143
        -- upvalues: falling (copy), u773 (copy), u782 (ref), u774 (copy), u775 (copy), u776 (copy), u777 (copy), u778 (copy), u779 (copy), u781 (ref), u783 (ref), u784 (ref)
        falling[p785] = u773;
        u782 = u782 + p787.X * p787.Y * p787.Z;
        table.insert(u774, p785);
        table.insert(u775, p786);
        table.insert(u776, p787);
        table.insert(u777, p788);
        table.insert(u778, p789);
        local v790 = p787.Magnitude / 2;
        table.insert(u779, v790);

        if u781 < p788 then
            u781 = p788;
        end;

        local Position = p786.Position;
        local Vector3_new_ret = Vector3.new(v790, v790, v790);
        u783 = u783 and u783:Min(Position - Vector3_new_ret) or Position - Vector3_new_ret;
        u784 = u784 and u784:Max(Position + Vector3_new_ret) or Position + Vector3_new_ret;
    end;

    for _, v in u773.Wholes do
        local v791 = byId[v.Id];

        if v791 and not (originalPartInfo[v791] or (sourcePartToSplits[v791] or (falling[v791] or (chunks[v791] or u11[v791])))) then
            local v792 = u1.homeOf[v791] or v791.CFrame;
            originalPartInfo[v791] = {
                OwnedPart = v791,
                Part = v791,
                CFrame = v792,
                Size = v791.Size
            };
            sourcePartToSplits[v791] = {
                LastCut = os_clock_ret
            };
            take(v791, v792, v791.Size, v.T, v.Y);
        else
            v780 = v780 + 1;
        end;
    end;

    local v793 = nil;
    local v794 = nil;
    local v795 = nil;

    for _, v in u773.Pieces do
        local v796;

        if v.Id == v793 then
            v796 = v;
        else
            v793 = v.Id;
            v794 = nil;
            local v797 = byId[v.Id];
            local v798;

            if v797 then
                v798 = sourcePartToSplits[v797];
            else
                v798 = v797;
            end;

            local v799;

            if v797 then
                v799 = originalPartInfo[v797];
            else
                v799 = v797;
            end;

            if v798 and v799 then
                local CFrame2 = v799.CFrame;
                local Size = v797.Size;
                v795 = Size;
                v796 = v;
                v794 = {};

                for i, v2 in v798 do
                    if i ~= "LastCut" then
                        for _, v3 in v2 do
                            local OwnedPart = v3.OwnedPart;

                            if OwnedPart and (OwnedPart ~= v3.Part and (OwnedPart.Anchored and not (chunks[OwnedPart] or falling[OwnedPart]))) then
                                local v800, v801, v802 = u1.FallKey(CFrame2, Size, v3.CFrame.Position);
                                table.insert(v794, {
                                    v3,
                                    v800,
                                    v801,
                                    v802
                                });
                            end;
                        end;
                    end;
                end;

                v798.LastCut = os_clock_ret;
            else
                v796 = v;
            end;
        end;

        local v803 = nil;
        local v804 = u1.FallKeySlack * 65536;

        if v794 then
            local X = v795.X;
            local Y = v795.Y;
            local Z = v795.Z;

            for i, v2 in v794 do
                local v805 = math.abs(v2[2] - v796.FX) * X;
                local v806 = math.abs(v2[3] - v796.FY) * Y;
                local v807 = math.abs(v2[4] - v796.FZ) * Z;
                local math_max_ret = math.max(v805, v806, v807);

                if math_max_ret < v804 then
                    v803 = i;
                    v804 = math_max_ret;
                end;
            end;
        end;

        if v803 then
            local v808 = v794[v803][1];
            v794[v803] = v794[#v794];
            v794[#v794] = nil;
            local OwnedPart = v808.OwnedPart;
            v808.OwnedPart = nil;
            take(OwnedPart, v808.CFrame, OwnedPart.Size, v796.T, v796.Y);
        else
            v780 = v780 + 1;
        end;
    end;

    local table_create_ret = table.create(#u774);

    for i = 1, #u774 do
        table_create_ret[i] = i;
        local _ = i;
    end;

    u773.Parts = u774;
    u773.Homes = u775;
    u773.Sizes = u776;
    u773.LandT = u777;
    u773.LandY = u778;
    u773.Reach = u779;
    u773.Live = table_create_ret;
    u773.Lo = u783;
    u773.Hi = u784;
    u773.Missed = v780;
    u773.Volume = u782;
    u773.G = u1.FallGravity();
    u1.FallSetup(u773);
    u773.End = math.min(u781, u1.FallMaxTime) + u1.FallTail;
    u773.MoveParts = {};
    u773.MoveCFs = {};
    u773.Seen = {};
    u1.falls[u773.Id] = u773;

    return v780;
end;

function u1.FallGhost(p809) -- Line: 2235
    -- upvalues: u1 (copy), u14 (copy), u15 (copy), u16 (copy)
    local falling = u1.falling;

    for _, v in p809.Parts do
        if falling[v] == p809 then
            if u14[v] == nil then
                u14[v] = v.CustomPhysicalProperties or false;
                u15[v] = v.CollisionGroup;
            end;

            if not u16[v] then
                u16[v] = {
                    v.CanCollide,
                    v.CanQuery,
                    v.CanTouch,
                    v.CastShadow
                };
            end;

            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;
        end;
    end;
end;

function u1.FallHide(p810, p811) -- Line: 2253
    -- upvalues: u1 (copy), resetPartProps (copy), cacheKeyForPart (copy)
    local v812 = p810.Parts[p811];

    if u1.falling[v812] ~= p810 then
        return nil;
    end;

    local v813 = u1.splitPartsToSourcePart[v812];
    resetPartProps(v812);

    if v813 then
        v812.CollisionGroup = u1.RubbleGroup;
        local v814;

        if v813 then
            v814 = u1.groupOf[v813];
        else
            v814 = v813;
        end;

        local v815;

        if v814 then
            if v814.SturdyHolder and u1.sturdy[v813] then
                v815 = v814.SturdyCaches;
                local _ = v814.SturdyHolder;
            else
                v815 = v814.Caches;
                local _ = v814.Holder;
            end;
        else
            v815 = u1.caches;
            local _ = u1.currentMap;
        end;

        local v816 = v815[cacheKeyForPart(v813)];

        if v816 then
            v816:MakeAvailable(v812);
        end;
    end;

    return v812;
end;

function u1.FallFinish(p817) -- Line: 2270
    -- upvalues: u1 (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy)
    local v818 = {};
    local v819 = {};

    for i = 1, #p817.Parts do
        local v820 = u1.FallHide(p817, i);
        local v821;

        if v820 then
            table.insert(v818, v820);
            local v822 = u2[v820];

            if not v822 then
                u3 = u3 + 1;
                local v823 = u3 % 65536;
                v822 = CFrame_new_ret2 + Vector3.new(v823 % 256 * 64, 0, v823 // 256 * 64);
                u2[v820] = v822;
            end;

            table.insert(v819, v822);
            v821 = i;
        else
            v821 = i;
        end;
    end;

    if #v818 > 0 then
        workspace:BulkMoveTo(v818, v819, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    table.clear(p817.Live);
    p817.Done = true;

    if u1.falls[p817.Id] == p817 then
        u1.falls[p817.Id] = nil;
    end;
end;

function u1.FallThin(p824, p825) -- Line: 2289
    -- upvalues: u1 (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy)
    local Sizes = p824.Sizes;
    local table_clone_ret = table.clone(p824.Live);
    table.sort(table_clone_ret, function(p826, p827) -- Line: 2292
        -- upvalues: Sizes (copy)
        local v828 = Sizes[p826];
        local v829 = Sizes[p827];
        local v830 = v828.X * v828.Y * v828.Z;
        local v831 = v829.X * v829.Y * v829.Z;

        if v830 == v831 then
            return p826 < p827;
        end;

        return v831 < v830;
    end);
    local math_ceil_ret = math.ceil(#table_clone_ret * p825);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v832 = {};
    local v833 = {};
    local v834 = {};
    local v835 = {};

    for i, v in table_clone_ret do
        local v836 = p824.Parts[v];

        if math_max_ret < i and u1.falling[v836] == p824 then
            if #v832 < 4 then
                table.insert(v832, v836.Position);
            end;

            u1.FallHide(p824, v);
            table.insert(v833, v836);
            local v837 = u2[v836];

            if not v837 then
                u3 = u3 + 1;
                local v838 = u3 % 65536;
                v837 = CFrame_new_ret2 + Vector3.new(v838 % 256 * 64, 0, v838 // 256 * 64);
                u2[v836] = v837;
            end;

            table.insert(v834, v837);
        else
            table.insert(v835, v);
        end;
    end;

    p824.Live = v835;

    if #v833 > 0 then
        workspace:BulkMoveTo(v833, v834, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    return v832;
end;

function u1.FallClear() -- Line: 2322
    -- upvalues: u1 (copy)
    local v839 = {};

    for _, v in u1.falls do
        table.insert(v839, v);
    end;

    for _, v in v839 do
        u1.FallFinish(v);
    end;
end;

local buffer_create_ret = buffer.create(4);

local function fround(p840) -- Line: 2339
    -- upvalues: buffer_create_ret (copy)
    buffer.writef32(buffer_create_ret, 0, p840);

    return buffer.readf32(buffer_create_ret, 0);
end;

local function fallTrig(p841) -- Line: 2344
    local v842 = p841 / 8;
    local v843 = v842 * v842;
    local v844 = v842 * (1 - v843 / 6 * (1 - v843 / 20 * (1 - v843 / 42 * (1 - v843 / 72 * (1 - v843 / 110 * (1 - v843 / 156))))));
    local v845 = 2 * v844 * (1 - v843 / 2 * (1 - v843 / 12 * (1 - v843 / 30 * (1 - v843 / 56 * (1 - v843 / 90 * (1 - v843 / 132 * (1 - v843 / 182)))))));
    local v846 = 2 * v845 * (1 - 2 * v844 * v844);

    return 2 * v846 * (1 - 2 * v845 * v845), 1 - 2 * v846 * v846;
end;

local function fallFlat(p847) -- Line: 2355
    local X = p847.X;
    local Z = p847.Z;
    local math_sqrt_ret = math.sqrt(X * X + Z * Z);

    if math_sqrt_ret > 1e-6 then
        return X / math_sqrt_ret, Z / math_sqrt_ret;
    end;

    return 1, 0;
end;

local function fallSetup(p848, p849) -- Line: 2364
    -- upvalues: fallTrig (copy)
    if p848.Kind ~= "topple" then
        return p848;
    end;

    local Dir = p848.Dir;
    local X = Dir.X;
    local Z = Dir.Z;
    local math_sqrt_ret = math.sqrt(X * X + Z * Z);
    local v850, v851;

    if math_sqrt_ret > 1e-6 then
        v850 = X / math_sqrt_ret;
        v851 = Z / math_sqrt_ret;
    else
        v850 = 1;
        v851 = 0;
    end;

    local Pivot = p848.Pivot;
    local Phi0 = p848.Phi0;
    local R = p848.R;
    local K = p848.K;
    local v852 = math.abs(Phi0) >= 6.283185307179586 and 0.05 or Phi0;
    local math_max_ret = math.max(v852, 0.05);
    local v853 = {};
    local v854 = 0;
    local v855 = 0.2;
    local v856 = 2880;

    for i = 0, 2880 do
        v853[i + 1] = v854;
        local v857 = math_max_ret + v854;
        local v858, v859 = fallTrig(v857);

        if i == 2880 or (v857 >= 1.5707963267948966 or p849 - R * (K * v858 * v858 + v855 * v855 * v859) <= 0) then
            v856 = i;
            break;
        end;

        v855 = v855 + K * v858 * 0.004166666666666667;
        v854 = v854 + v855 * 0.004166666666666667;
        local _ = i;
    end;

    local v860, v861 = fallTrig(v852);
    local v862, v863 = fallTrig(v852 + v854);
    local v864 = Pivot.X * v850 + Pivot.Z * v851;
    local Y = Pivot.Y;
    p848.Thetas = v853;
    p848.ReleaseStep = v856;
    p848.ReleaseT = v856 / 240;
    p848.ReleaseTheta = v854;
    p848.ReleaseRate = v855;
    p848.DirX = v850;
    p848.DirZ = v851;
    p848.PivotAlong = v864;
    p848.PivotY = Y;
    p848.CenterAlong = v864 + R * v860;
    p848.CenterY = Y + R * v861;
    p848.ReleaseAlong = v864 + R * v862;
    p848.ReleaseY = Y + R * v863;
    p848.ReleaseVelAlong = R * v855 * v863;
    p848.ReleaseVelY = -R * v855 * v862;

    return p848;
end;

local function fallPose(p865, p866, p867) -- Line: 2413
    -- upvalues: u1 (copy), fallSetup (copy)
    local v868 = p866 <= 0 and 0 or p866;

    if p865.Kind == "fling" then
        local Pivot = p865.Pivot;
        local Dir = p865.Dir;
        local X = Dir.X;
        local Z = Dir.Z;
        local math_sqrt_ret = math.sqrt(X * X + Z * Z);
        local v869, v870;

        if math_sqrt_ret > 1e-6 then
            v869 = X / math_sqrt_ret;
            v870 = Z / math_sqrt_ret;
        else
            v869 = 1;
            v870 = 0;
        end;

        local v871 = p865.R * v868;
        local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(Vector3.new(v870, 0, -v869), p865.K * v868);

        return CFrame.new(Pivot.X + v869 * v871, Pivot.Y + p865.Phi0 * v868 - u1.FlingGravity * v868 * v868 / 2, Pivot.Z + v870 * v871) * CFrame_fromAxisAngle_ret * CFrame.new(-Pivot);
    end;

    if p865.Kind ~= "topple" then
        return CFrame.new(0, -p867 * v868 * v868 / 2, 0);
    end;

    local Thetas = p865.Thetas;

    if not Thetas then
        fallSetup(p865, p867);
        Thetas = p865.Thetas;
    end;

    local v872 = v868 * 240;
    local ReleaseStep = p865.ReleaseStep;
    local v873, v874, v875, v876, v877;

    if v872 < ReleaseStep then
        local math_floor_ret = math.floor(v872);
        local v878 = Thetas[math_floor_ret + 1];
        v873 = v878 + (Thetas[math_floor_ret + 2] - v878) * (v872 - math_floor_ret);
        v874 = p865.PivotAlong;
        v875 = p865.PivotY;
        v876 = v875;
        v877 = v874;
    else
        local v879 = (v872 - ReleaseStep) / 240;
        v873 = p865.ReleaseTheta + p865.ReleaseRate * v879;
        v874 = p865.CenterAlong;
        v875 = p865.CenterY;
        v877 = p865.ReleaseAlong + p865.ReleaseVelAlong * v879;
        v876 = p865.ReleaseY + p865.ReleaseVelY * v879 - p867 * v879 * v879 / 2;
    end;

    local DirX = p865.DirX;
    local DirZ = p865.DirZ;
    local math_cos_ret = math.cos(v873);
    local math_sin_ret = math.sin(v873);
    local v880 = 1 - math_cos_ret;
    local v881 = v877 - v874 * math_cos_ret - v875 * math_sin_ret;

    return CFrame.new(v881 * DirX, v876 + v874 * math_sin_ret - v875 * math_cos_ret, v881 * DirZ, math_cos_ret + v880 * DirZ * DirZ, math_sin_ret * DirX, -v880 * DirX * DirZ, -math_sin_ret * DirX, math_cos_ret, -math_sin_ret * DirZ, -v880 * DirX * DirZ, math_sin_ret * DirZ, math_cos_ret + v880 * DirX * DirX);
end;

function u1.FallSetup(p882) -- Line: 2493
    -- upvalues: fallSetup (copy)
    return fallSetup(p882, p882.G);
end;

function u1.FallPose(p883, p884) -- Line: 2497
    -- upvalues: fallPose (copy)
    return fallPose(p883, p884, p883.G);
end;

function u1.FallMoment(p885, p886, p887, p888) -- Line: 2459
    -- upvalues: buffer_create_ret (copy)
    local X = p887.X;
    local Z = p887.Z;
    local math_sqrt_ret = math.sqrt(X * X + Z * Z);
    local v889, v890;

    if math_sqrt_ret > 1e-6 then
        v889 = X / math_sqrt_ret;
        v890 = Z / math_sqrt_ret;
    else
        v889 = 1;
        v890 = 0;
    end;

    local X2 = p886.X;
    local Y = p886.Y;
    local Z2 = p886.Z;
    local v891 = 0;
    local v892 = 0;
    local v893 = 0;
    local v894 = 0;
    local v895 = 0;

    for _, v in p885 do
        local CF = v.CF;
        local Size = v.Size;
        local X3 = Size.X;
        local Y2 = Size.Y;
        local Z3 = Size.Z;
        local v896 = X3 * Y2 * Z3;
        local Position = CF.Position;
        local v897 = Position.X - X2;
        local v898 = Position.Y - Y;
        local v899 = Position.Z - Z2;
        local v900 = v897 * v889 + v899 * v890;
        local RightVector = CF.RightVector;
        local UpVector = CF.UpVector;
        local LookVector = CF.LookVector;
        local v901 = RightVector.X * v890 - RightVector.Z * v889;
        local v902 = UpVector.X * v890 - UpVector.Z * v889;
        local v903 = LookVector.X * v890 - LookVector.Z * v889;
        v894 = v894 + v896;
        v895 = v895 + v896 * v897;
        v891 = v891 + v896 * v898;
        v892 = v892 + v896 * v899;
        v893 = v893 + v896 * (v900 * v900 + v898 * v898 + (X3 * X3 * (1 - v901 * v901) + Y2 * Y2 * (1 - v902 * v902) + Z3 * Z3 * (1 - v903 * v903)) / 12);
    end;

    if v894 <= 0 or v893 <= 0 then
        return nil;
    end;

    local v904 = v895 / v894;
    local v905 = v891 / v894;
    local v906 = v892 / v894;
    local v907 = v904 * v889 + v906 * v890;
    local math_sqrt_ret2 = math.sqrt(v907 * v907 + v905 * v905);
    local math_atan2_ret = math.atan2(v907, v905);

    if math_atan2_ret < 0 and v905 < 0 then
        math_atan2_ret = math_atan2_ret + 6.283185307179586;
    end;

    buffer.writef32(buffer_create_ret, 0, math_atan2_ret);
    local buffer_readf32_ret = buffer.readf32(buffer_create_ret, 0);
    buffer.writef32(buffer_create_ret, 0, math_sqrt_ret2);
    local buffer_readf32_ret2 = buffer.readf32(buffer_create_ret, 0);
    buffer.writef32(buffer_create_ret, 0, p888 * math_sqrt_ret2 * v894 / v893);

    return buffer_readf32_ret, buffer_readf32_ret2, buffer.readf32(buffer_create_ret, 0), Vector3.new(X2 + v904, Y + v905, Z2 + v906);
end;

function u1.FallAdvance(p908, p909, p910, p911) -- Line: 2504
    -- upvalues: u1 (copy), u17 (copy), u2 (copy), u3 (ref), CFrame_new_ret2 (copy)
    local v912 = u1.FallPose(p908, p909);
    local Parts = p908.Parts;
    local Homes = p908.Homes;
    local Sizes = p908.Sizes;
    local LandT = p908.LandT;
    local LandY = p908.LandY;
    local Reach = p908.Reach;
    local Seen = p908.Seen;
    local falling = u1.falling;
    local MoveParts = p908.MoveParts;
    local MoveCFs = p908.MoveCFs;
    table.clear(MoveParts);
    table.clear(MoveCFs);
    local Live = p908.Live;
    local v913 = #Live;
    local FallMinLeft = u1.FallMinLeft;
    local FallBodyReach = u1.FallBodyReach;
    local FallTrimRise = u1.FallTrimRise;
    local v914 = p910 and (#p910 or 0) or 0;
    local Trimmed = p908.Trimmed;

    if not Trimmed then
        Trimmed = {};
        p908.Trimmed = Trimmed;
    end;

    local v915 = 1;

    while true do
        local v916, v917;

        while true do
            if v915 > v913 then
                if #MoveParts > 0 then
                    workspace:BulkMoveTo(MoveParts, MoveCFs, Enum.BulkMoveMode.FireCFrameChanged);
                end;

                return v913;
            end;

            v916 = Live[v915];
            v917 = Parts[v916];

            if falling[v917] == p908 then
                break;
            end;

            Live[v915] = Live[v913];
            Live[v913] = nil;
            v913 = v913 - 1;
        end;

        local v918 = v912 * Homes[v916];
        local v919 = Sizes[v916];
        local Position = v918.Position;
        local v920 = false;

        if LandT[v916] <= p909 then
            local RightVector = v918.RightVector;
            local UpVector = v918.UpVector;
            local LookVector = v918.LookVector;
            local v921 = math.abs(RightVector.Y) * v919.X;
            local v922 = math.abs(UpVector.Y) * v919.Y;
            local v923 = math.abs(LookVector.Y) * v919.Z;
            local v924 = (v921 + v922 + v923) / 2;
            local v925 = LandY[v916];
            local v926 = v925 - (Position.Y - v924);

            if v926 > 0 then
                local v927 = {
                    Vector3.new(Position.X, v925, Position.Z),
                    v919.X * v919.Y * v919.Z,
                    (math.abs(RightVector.X) * v919.X + math.abs(UpVector.X) * v919.Y + math.abs(LookVector.X) * v919.Z) / 2,
                    (math.abs(RightVector.Z) * v919.X + math.abs(UpVector.Z) * v919.Y + math.abs(LookVector.Z) * v919.Z) / 2,
                    not Seen[v916]
                };
                table.insert(p911, v927);
                Seen[v916] = true;

                if Position.Y + v924 - v925 < FallMinLeft then
                    v920 = true;
                else
                    local v928, v929, v930;

                    if v921 <= v922 and v923 <= v922 then
                        v928 = v919.Y;
                        v929 = v921 + v923;
                        RightVector = UpVector;
                        v930 = 2;
                    elseif v923 <= v921 then
                        v928 = v919.X;
                        v929 = v922 + v923;
                        v930 = 1;
                    else
                        v928 = v919.Z;
                        v929 = v921 + v922;
                        RightVector = LookVector;
                        v930 = 3;
                    end;

                    if FallTrimRise < v929 then
                        if Trimmed[v916] then
                            Trimmed[v916] = nil;
                            v917.Size = v919;
                        end;

                        if Position.Y < v925 and p908.BaseY + u1.FallSinkRise < v925 then
                            v920 = true;
                        end;
                    else
                        local math_abs_ret = math.abs(RightVector.Y);
                        local v931 = v926 / math.max(math_abs_ret, 0.05);
                        local math_min_ret = math.min(v931, v928);
                        local v932 = v928 - math_min_ret;

                        if v932 < FallMinLeft then
                            v920 = true;
                        else
                            if not u17[v917] then
                                u17[v917] = v919;
                            end;

                            Trimmed[v916] = true;
                            v917.Size = v930 == 1 and Vector3.new(v932, v919.Y, v919.Z) or (v930 == 2 and Vector3.new(v919.X, v932, v919.Z) or Vector3.new(v919.X, v919.Y, v932));
                            v918 = v918 + RightVector * ((RightVector.Y < 0 and -1 or 1) * math_min_ret / 2);
                        end;
                    end;
                end;
            end;
        end;

        if not v920 and v914 > 0 then
            local v933 = Reach[v916] + FallBodyReach;
            local v934 = nil;
            local v935 = nil;

            for i = 1, v914 do
                local v936 = p910[i];
                local v937;

                if (v936 - Position).Magnitude < v933 then
                    if not v934 then
                        if u17[v917] then
                            v934 = v917.Size or v919;
                        else
                            v934 = v919;
                        end;

                        local UpVector = v918.UpVector;
                        local LookVector = v918.LookVector;
                        v935 = v918.Y + (math.abs(v918.RightVector.Y) * v934.X + math.abs(UpVector.Y) * v934.Y + math.abs(LookVector.Y) * v934.Z) / 2;
                    end;

                    if v936.Y <= v935 and u1.Near(v918, v934, v936, FallBodyReach) then
                        table.insert(p911, {
                            v936,
                            v919.X * v919.Y * v919.Z,
                            0,
                            0,
                            true
                        });
                        v920 = true;
                        break;
                    end;

                    v937 = i;
                else
                    v937 = i;
                end;
            end;
        end;

        if v920 then
            u1.FallHide(p908, v916);
            table.insert(MoveParts, v917);
            local v938 = u2[v917];

            if not v938 then
                u3 = u3 + 1;
                local v939 = u3 % 65536;
                v938 = CFrame_new_ret2 + Vector3.new(v939 % 256 * 64, 0, v939 // 256 * 64);
                u2[v917] = v938;
            end;

            table.insert(MoveCFs, v938);
            Live[v915] = Live[v913];
            Live[v913] = nil;
            v913 = v913 - 1;
        else
            table.insert(MoveParts, v917);
            table.insert(MoveCFs, v918);
            v915 = v915 + 1;
        end;
    end;
end;

function u1.Claim(p940, p941) -- Line: 2623
    -- upvalues: u1 (copy), u21 (ref), CollectionService (copy)
    u1.chunks[p940] = p941;
    local OnClaim = u1.OnClaim;

    if OnClaim then
        OnClaim(p940);
    end;

    if u21 and (p941.UID and not p941.Tagged) then
        p941.Tagged = true;
        p940:SetAttribute("ChunkId", p941.UID);
        CollectionService:AddTag(p940, u1.ChunkTag);
    end;
end;

local function physFor(p942, p943) -- Line: 2636
    -- upvalues: u1 (copy), u20 (copy), u19 (copy)
    local Size = p942.Size;
    local v944 = math.clamp(u1.ChunkMass / (Size.X * Size.Y * Size.Z), 0.02, u1.ChunkDensity) * 50 + 0.5;
    local math_floor_ret = math.floor(v944);
    local v945 = p943 and u20 or u19;
    local v946 = v945[math_floor_ret];

    if not v946 then
        if p943 then
            v946 = PhysicalProperties.new(math.max(math_floor_ret / 50, 0.02), u1.FreshFriction, u1.ChunkElasticity, 100, 1);
        else
            v946 = PhysicalProperties.new(math.max(math_floor_ret / 50, 0.02), u1.ChunkFriction, u1.ChunkElasticity);
        end;

        v945[math_floor_ret] = v946;
    end;

    return v946;
end;

function u1.Ghost(p947) -- Line: 2653
    -- upvalues: u18 (copy), u1 (copy)
    if u18[p947] == nil then
        u18[p947] = p947.CollisionGroup;
        p947.CollisionGroup = u1.FreshGroup;
    end;
end;

function u1.Unghost(p948) -- Line: 2660
    -- upvalues: u18 (copy), u1 (copy)
    local v949 = u18[p948];

    if v949 ~= nil then
        u18[p948] = nil;

        if p948.CollisionGroup == u1.FreshGroup then
            p948.CollisionGroup = v949;
        end;
    end;
end;

function u1.Loosen(p950, p951, p952, p953) -- Line: 2670
    -- upvalues: u1 (copy), u14 (copy), u15 (copy), u16 (copy), physFor (copy)
    u1.Unghost(p950);

    if u1.LocalHidden[p950] then
        u1.LocalHidden[p950] = nil;

        if u1.Reveal then
            u1.Reveal(p950);
        end;
    end;

    if u14[p950] == nil then
        u14[p950] = p950.CustomPhysicalProperties or false;
        u15[p950] = p950.CollisionGroup;

        if not (p950.CanCollide and p950.CanQuery) then
            u16[p950] = { p950.CanCollide, p950.CanQuery };
            p950.CanCollide = true;
            p950.CanQuery = true;
        end;
    end;

    if p952 or not p953 then
        p953 = nil;
    end;

    p950.CustomPhysicalProperties = physFor(p950, p953 ~= nil);
    p950.CollisionGroup = p952 or (p953 and u1.FreshGroup or u1.DebrisGroup);
    p950.Anchored = false;
    p951.Fresh = p953;
    p951.Slick = p953 and true or nil;
    p951.FreshNext = nil;
    u1.Claim(p950, p951);
end;

function u1.Freshen(p954, p955, p956) -- Line: 2697
    -- upvalues: u1 (copy), u20 (copy), u19 (copy)
    if not p955.Fresh then
        p954.CollisionGroup = u1.FreshGroup;
    end;

    if not p955.Slick then
        p955.Slick = true;
        local Size = p954.Size;
        local v957 = math.clamp(u1.ChunkMass / (Size.X * Size.Y * Size.Z), 0.02, u1.ChunkDensity) * 50 + 0.5;
        local math_floor_ret = math.floor(v957);
        local v958 = u20 or u19;
        local v959 = v958[math_floor_ret];

        if not v959 then
            v959 = PhysicalProperties.new(math.max(math_floor_ret / 50, 0.02), u1.FreshFriction, u1.ChunkElasticity, 100, 1);
            v958[math_floor_ret] = v959;
        end;

        p954.CustomPhysicalProperties = v959;
    end;

    p955.Fresh = p956;
    p955.FreshNext = nil;
end;

local u960 = nil;
local u961 = nil;

function u1.Harden(p962, p963, p964, p965) -- Line: 2711
    -- upvalues: u1 (copy), u19 (copy), boxCollision (copy), u961 (ref), u960 (ref)
    local v966 = p964 - p963.Fresh;

    if p963.Slick and (p965 or u1.SlickTime <= v966) then
        p963.Slick = nil;
        local Size = p962.Size;
        local v967 = math.clamp(u1.ChunkMass / (Size.X * Size.Y * Size.Z), 0.02, u1.ChunkDensity) * 50 + 0.5;
        local math_floor_ret = math.floor(v967);
        local v968 = u19;
        local v969 = v968[math_floor_ret];

        if not v969 then
            v969 = PhysicalProperties.new(math.max(math_floor_ret / 50, 0.02), u1.ChunkFriction, u1.ChunkElasticity);
            v968[math_floor_ret] = v969;
        end;

        p962.CustomPhysicalProperties = v969;
    end;

    if not p965 then
        if v966 < u1.FreshTime or p964 < (p963.FreshNext or 0) then
            return false;
        end;

        if v966 < u1.FreshMax then
            local CFrame2 = p962.CFrame;
            local v970 = p962.Size * u1.FreshShrink;
            local overlapParams = u1.overlapParams;

            if overlapParams then
                local chunks = u1.chunks;
                local Position = CFrame2.Position;
                local v971 = nil;

                for _, v in workspace:GetPartBoundsInBox(CFrame2, v970, overlapParams) do
                    local v972 = chunks[v];

                    if v972 and (v972.Fresh and (v ~= p962 and boxCollision(CFrame2, v970, v.CFrame, v.Size * u1.FreshShrink))) then
                        local v973 = Position - v.Position;
                        local Magnitude = v973.Magnitude;

                        if Magnitude < 0.2 then
                            local v974 = p963.UID or 0;
                            local v975 = v972.UID or 0;
                            local v976 = math.min(v974, v975) % 16 * 0.3927;
                            local math_cos_ret = math.cos(v976);
                            local math_sin_ret = math.sin(v976);
                            v973 = Vector3.new(math_cos_ret, 0.6, math_sin_ret) * (v975 <= v974 and 1 or -1);
                            Magnitude = v973.Magnitude;
                        end;

                        v971 = (v971 or Vector3.new(0, 0, 0)) + v973 / Magnitude;
                    end;
                end;

                if v971 then
                    if v971.Magnitude > 0.05 then
                        local Unit = v971.Unit;
                        local AssemblyLinearVelocity = p962.AssemblyLinearVelocity;
                        local v977 = AssemblyLinearVelocity:Dot(Unit);

                        if v977 < u1.FreshPush then
                            p962.AssemblyLinearVelocity = AssemblyLinearVelocity + Unit * (u1.FreshPush - v977);
                        end;
                    end;

                    return false;
                end;
            end;

            p963.FreshNext = p964 + u1.FreshCheck;

            if p962.AssemblyLinearVelocity.Magnitude >= u1.FreshSpeed then
                return false;
            end;

            local v978 = workspace:FindFirstChild(u1.BodyFolder);

            if v978 then
                if v978 ~= u961 then
                    u961 = v978;
                    u960 = OverlapParams.new();
                    u960.FilterType = Enum.RaycastFilterType.Include;
                    u960.FilterDescendantsInstances = { v978 };
                    u960.MaxParts = 1;
                    u960.RespectCanCollide = true;
                end;

                local v979 = workspace:GetPartBoundsInBox(CFrame2, v970, u960)[1];

                if v979 then
                    local v980 = (CFrame2.Position - v979.Position) * Vector3.new(1, 0, 1);
                    local Magnitude = v980.Magnitude;

                    if Magnitude < 0.2 then
                        local v981 = (p963.UID or 0) % 16 * 0.3927;
                        local math_cos_ret = math.cos(v981);
                        local math_sin_ret = math.sin(v981);
                        v980 = Vector3.new(math_cos_ret, 0, math_sin_ret);
                        Magnitude = 1;
                    end;

                    p962.AssemblyLinearVelocity = u1.Enforce(p962.AssemblyLinearVelocity, v980 * (u1.FreshPush / Magnitude));
                    p963.FreshNext = nil;

                    return false;
                end;
            end;
        end;
    end;

    p963.Fresh = nil;
    p962.CollisionGroup = u1.DebrisGroup;

    return true;
end;

function u1.Clash(p982) -- Line: 2789
    -- upvalues: u1 (copy), boxCollision (copy)
    local overlapParams = u1.overlapParams;

    if not overlapParams then
        return nil;
    end;

    local chunks = u1.chunks;
    local CFrame2 = p982.CFrame;
    local v983 = p982.Size * u1.ClashShrink;

    for _, v in workspace:GetPartBoundsInBox(CFrame2, v983, overlapParams) do
        if v ~= p982 then
            local v984 = chunks[v];

            if v984 and (v984.UID and boxCollision(CFrame2, v983, v.CFrame, v.Size * u1.ClashShrink)) then
                return v984, v;
            end;
        end;
    end;

    return nil;
end;

u1.BoxHit = boxCollision;

function u1.Overlaps(p985, p986) -- Line: 2809
    -- upvalues: u1 (copy), boxCollision (copy)
    local v987 = {};
    local OverlapSlack = u1.OverlapSlack;
    local overlapParams = u1.overlapParams;

    if not (OverlapSlack and overlapParams) then
        return v987;
    end;

    local function trim(p988) -- Line: 2815
        -- upvalues: OverlapSlack (copy)
        local math_max_ret = math.max(p988.X - OverlapSlack, p988.X * 0.5);
        local math_max_ret2 = math.max(p988.Y - OverlapSlack, p988.Y * 0.5);
        local math_max_ret3 = math.max(p988.Z - OverlapSlack, p988.Z * 0.5);

        return Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
    end;

    local splitPartsToSourcePart = u1.splitPartsToSourcePart;
    local didOf = u1.didOf;
    local chunks = u1.chunks;
    local falling = u1.falling;
    local v989 = {};
    local u990 = {};
    local v991 = {};

    for _, v in p985 do
        local v992;

        if v then
            v992 = v.OwnedPart;
        else
            v992 = v;
        end;

        if v992 then
            v989[v992] = true;

            if not (v.Weak or u1.groupOf[v992]) then
                local Size = v992.Size;
                local v993 = Size.X * Size.Y * Size.Z;
                local v994 = splitPartsToSourcePart[v992] or v992;
                u990[v994] = (u990[v994] or 0) + v993;
                local v995 = {
                    Info = v,
                    CFrame = v992.CFrame
                };
                local math_max_ret = math.max(Size.X - OverlapSlack, Size.X * 0.5);
                local math_max_ret2 = math.max(Size.Y - OverlapSlack, Size.Y * 0.5);
                local math_max_ret3 = math.max(Size.Z - OverlapSlack, Size.Z * 0.5);
                v995.Size = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
                v995.Source = v994;
                v995.Volume = v993;
                v995.Led = p986 and v.UID ~= nil and true or false;
                table.insert(v991, v995);
            end;
        end;
    end;

    table.sort(v991, function(p996, p997) -- Line: 2835
        -- upvalues: u990 (copy), didOf (copy)
        if p996.Led ~= p997.Led then
            return p996.Led;
        end;

        if p996.Source ~= p997.Source then
            local v998 = u990[p996.Source];
            local v999 = u990[p997.Source];

            if v998 == v999 then
                return (didOf[p996.Source] or 0) < (didOf[p997.Source] or 0);
            end;

            return v999 < v998;
        end;

        if p996.Volume ~= p997.Volume then
            return p996.Volume > p997.Volume;
        end;

        local Position = p996.CFrame.Position;
        local Position2 = p997.CFrame.Position;

        if Position.X ~= Position2.X then
            return Position.X < Position2.X;
        end;

        if Position.Y == Position2.Y then
            return Position.Z < Position2.Z;
        end;

        return Position.Y < Position2.Y;
    end);
    local v1000 = {};

    for _, v in v991 do
        local CFrame2 = v.CFrame;
        local Size = v.Size;
        local v1001 = false;
        local v1002;

        if v.Led then
            v1002 = v;
        else
            v1002 = v;

            for _, v2 in v1000 do
                if v2.Source ~= v1002.Source and boxCollision(CFrame2, Size, v2.CFrame, v2.Size) then
                    v1001 = true;
                    break;
                end;
            end;

            if not v1001 then
                for _, v2 in workspace:GetPartBoundsInBox(CFrame2, Size, overlapParams) do
                    if not v989[v2] and (v2.Anchored and (v2.CanCollide and not (chunks[v2] or falling[v2]))) then
                        local CFrame3 = v2.CFrame;
                        local Size2 = v2.Size;
                        local math_max_ret = math.max(Size2.X - OverlapSlack, Size2.X * 0.5);
                        local math_max_ret2 = math.max(Size2.Y - OverlapSlack, Size2.Y * 0.5);
                        local math_max_ret3 = math.max(Size2.Z - OverlapSlack, Size2.Z * 0.5);

                        if boxCollision(CFrame2, Size, CFrame3, (Vector3.new(math_max_ret, math_max_ret2, math_max_ret3))) then
                            v1001 = true;
                            break;
                        end;
                    end;
                end;
            end;

            v1001 = v1001 or #u1.LiveAt(CFrame2, Size) > 0;
        end;

        if v1001 then
            v987[v1002.Info] = true;
        else
            table.insert(v1000, v1002);
        end;
    end;

    return v987;
end;

function u1.Near(p1003, p1004, p1005, p1006) -- Line: 2888
    if not p1005 then
        return false;
    end;

    local v1007 = p1003:PointToObjectSpace(p1005);
    local v1008 = math.abs(v1007.X) - p1004.X / 2;
    local math_max_ret = math.max(v1008, 0);
    local v1009 = math.abs(v1007.Y) - p1004.Y / 2;
    local math_max_ret2 = math.max(v1009, 0);
    local v1010 = math.abs(v1007.Z) - p1004.Z / 2;
    local math_max_ret3 = math.max(v1010, 0);

    return math_max_ret * math_max_ret + math_max_ret2 * math_max_ret2 + math_max_ret3 * math_max_ret3 < p1006 * p1006;
end;

function u1.Enforce(p1011, p1012) -- Line: 2899
    local Magnitude = p1012.Magnitude;

    if Magnitude < 0.01 then
        return p1011;
    end;

    local v1013 = p1011:Dot(p1012) / Magnitude;

    if v1013 < Magnitude then
        return p1011 + p1012 * ((Magnitude - v1013) / Magnitude);
    end;

    return p1011;
end;

function u1.Extent(p1014, p1015, p1016) -- Line: 2911
    local v1017 = p1014.RightVector:Dot(p1016);
    local v1018 = math.abs(v1017) * p1015.X;
    local v1019 = p1014.UpVector:Dot(p1016);
    local v1020 = v1018 + math.abs(v1019) * p1015.Y;
    local v1021 = p1014.LookVector:Dot(p1016);

    return (v1020 + math.abs(v1021) * p1015.Z) / 2;
end;

local u1022 = nil;

function u1.Span(p1023) -- Line: 2917
    if p1023.Shape == "Sphere" then
        return (p1023.Radius or 0) * 2;
    end;

    local Size = p1023.Size;

    return Size and math.max(Size.X, Size.Y, Size.Z) or 0;
end;

function u1.Blocked(p1024, p1025, p1026, p1027) -- Line: 2925
    -- upvalues: u1022 (ref), u1 (copy)
    local Magnitude = p1026.Magnitude;

    if Magnitude <= 1 then
        return false;
    end;

    if not u1022 then
        u1022 = RaycastParams.new();
        u1022.CollisionGroup = u1.DustGroup;
        u1022.RespectCanCollide = true;
    end;

    local v1028 = p1027 or u1.Extent(p1025, p1024.Size, p1026 / Magnitude);

    return workspace:Raycast(p1025.Position, p1026 * ((v1028 + u1.BlockRoom) / Magnitude), u1022) ~= nil;
end;

function u1.Behind(p1029, p1030, p1031) -- Line: 2939
    -- upvalues: u1 (copy)
    local v1032 = p1029[p1030];
    local v1033 = v1032[4];
    local Magnitude = v1033.Magnitude;

    if Magnitude <= 1 then
        return nil;
    end;

    local v1034 = v1033 / Magnitude;
    local v1035 = v1032[3];
    local v1036 = v1032[5];
    local v1037 = u1.Extent(v1035, v1036, v1034);

    if #p1029 > u1.ColumnMax then
        return v1037;
    end;

    local Position = v1035.Position;
    local Unit = v1034:Cross(math.abs(v1034.Y) < 0.99 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
    local v1038 = v1034:Cross(Unit);
    local v1039 = u1.Extent(v1035, v1036, Unit);
    local v1040 = u1.Extent(v1035, v1036, v1038);
    local ColumnShare = u1.ColumnShare;
    local v1041 = nil;

    for i = 1, p1031 and 2 or 1 do
        local v1042 = i;

        for i2, v in i == 1 and p1029 and p1029 or p1031 do
            if v1042 == 2 or i2 ~= p1030 then
                local v1043 = v[3];
                local v1044 = v1043.Position - Position;
                local v1045 = v1044:Dot(v1034);

                if v1045 > 0 then
                    local v1046 = v[5];
                    local v1047 = v1044:Dot(Unit);

                    if math.abs(v1047) < (v1039 + u1.Extent(v1043, v1046, Unit)) * ColumnShare then
                        local v1048 = v1044:Dot(v1038);

                        if math.abs(v1048) < (v1040 + u1.Extent(v1043, v1046, v1038)) * ColumnShare then
                            local v1049 = u1.Extent(v1043, v1046, v1034);
                            v1041 = v1041 or {};
                            table.insert(v1041, { v1045 - v1049, v1045 + v1049 });
                        end;
                    end;
                end;
            end;
        end;
    end;

    if v1041 then
        table.sort(v1041, function(p1050, p1051) -- Line: 2976
            return p1050[1] < p1051[1];
        end);
        local BlockRoom = u1.BlockRoom;

        for _, v in v1041 do
            if v[1] > v1037 + BlockRoom then
                break;
            end;

            if v1037 < v[2] then
                v1037 = v[2];
            end;
        end;
    end;

    return v1037;
end;

function u1.Nudge(p1052) -- Line: 2992
    -- upvalues: u1 (copy)
    local Magnitude = p1052.Magnitude;

    if Magnitude <= 1 then
        return p1052;
    end;

    local math_min_ret = math.min(Magnitude * u1.NudgeShare, u1.NudgeMax);
    local math_max_ret = math.max(math_min_ret, 1.05);

    return p1052 * (math.min(Magnitude, math_max_ret) / Magnitude);
end;

function u1.Fling(p1053, p1054, p1055, p1056, p1057, p1058) -- Line: 3000
    -- upvalues: u1 (copy)
    local Magnitude = p1055.Magnitude;

    if Magnitude > 1 then
        local v1059 = p1055 / Magnitude;

        if p1058 == nil then
            p1058 = u1.Blocked(p1053, p1054.CFrame, p1055);
        end;

        if p1058 then
            p1055 = u1.Nudge(p1055);
        elseif p1057 then
            local v1060 = p1054.CFrame.Position - p1057;
            local v1061 = v1060 - v1059 * v1060:Dot(v1059);
            local Magnitude2 = v1061.Magnitude;

            if Magnitude2 > 0.5 then
                p1055 = p1055 + v1061 * (p1055.Magnitude * u1.ScatterFan * math.min(Magnitude2 / 4, 1) / Magnitude2);
            end;
        end;
    end;

    local v1062, v1063 = u1.Scatter(p1056 or (p1054.UID or 0), p1055);
    p1053.AssemblyLinearVelocity = v1062;
    p1053.AssemblyAngularVelocity = v1063;

    return v1062, v1063;
end;

function u1.Scatter(p1064, p1065) -- Line: 3024
    -- upvalues: u1 (copy)
    local bit32_bxor_ret = bit32.bxor(p1064 % 4294967296, 1374496523);
    local bit32_rshift_ret = bit32.rshift(bit32_bxor_ret, 16);
    local bit32_bxor_ret2 = bit32.bxor(bit32_bxor_ret, bit32_rshift_ret);
    local v1066 = bit32_bxor_ret2 % 65536;
    local v1067 = ((bit32_bxor_ret2 // 65536 * 51819 + v1066 * 34283) % 65536 * 65536 + v1066 * 51819) % 4294967296;
    local bit32_rshift_ret2 = bit32.rshift(v1067, 13);
    local bit32_bxor_ret3 = bit32.bxor(v1067, bit32_rshift_ret2);
    local v1068 = bit32_bxor_ret3 % 65536;
    local v1069 = ((bit32_bxor_ret3 // 65536 * 44597 + v1068 * 49842) % 65536 * 65536 + v1068 * 44597) % 4294967296;
    local bit32_rshift_ret3 = bit32.rshift(v1069, 16);
    local bit32_bxor_ret4 = bit32.bxor(v1069, bit32_rshift_ret3);
    local table_create_ret = table.create(8);

    for i = 1, 8 do
        local v1070 = (bit32_bxor_ret4 + 2654435769) % 4294967296;
        local bit32_rshift_ret4 = bit32.rshift(v1070, 16);
        local bit32_bxor_ret5 = bit32.bxor(v1070, bit32_rshift_ret4);
        local v1071 = bit32_bxor_ret5 % 65536;
        local v1072 = ((bit32_bxor_ret5 // 65536 * 51819 + v1071 * 34283) % 65536 * 65536 + v1071 * 51819) % 4294967296;
        local bit32_rshift_ret5 = bit32.rshift(v1072, 13);
        local bit32_bxor_ret6 = bit32.bxor(v1072, bit32_rshift_ret5);
        local v1073 = bit32_bxor_ret6 % 65536;
        local v1074 = ((bit32_bxor_ret6 // 65536 * 44597 + v1073 * 49842) % 65536 * 65536 + v1073 * 44597) % 4294967296;
        local bit32_rshift_ret6 = bit32.rshift(v1074, 16);
        bit32_bxor_ret4 = bit32.bxor(v1074, bit32_rshift_ret6);
        table_create_ret[i] = bit32_bxor_ret4 / 4294967296;
        local _ = i;
    end;

    local Vector3_new_ret = Vector3.new(table_create_ret[5] - 0.5, table_create_ret[6] - 0.5, table_create_ret[7] - 0.5);
    local v1075 = Vector3_new_ret.Magnitude > 0.01 and Vector3_new_ret.Unit or Vector3.new(0, 1, 0);
    local Magnitude = p1065.Magnitude;

    if u1.MaxLaunch < Magnitude then
        p1065 = p1065 * (u1.MaxLaunch / Magnitude);
        Magnitude = u1.MaxLaunch;
    end;

    if Magnitude < 1 then
        return Vector3.new((table_create_ret[2] - 0.5) * 3, 0, (table_create_ret[4] - 0.5) * 3), v1075 * (0.5 + table_create_ret[8] * 1.5);
    end;

    local ScatterSpread = u1.ScatterSpread;

    return (p1065 / Magnitude + Vector3.new((table_create_ret[2] - 0.5) * ScatterSpread, (table_create_ret[3] - 0.5) * ScatterSpread * 0.6 + ScatterSpread * 0.25, (table_create_ret[4] - 0.5) * ScatterSpread)).Unit * Magnitude * (1 - u1.ScatterSpeed / 2 + u1.ScatterSpeed * table_create_ret[1]), v1075 * math.min(1, Magnitude / 30) * (u1.ScatterSpin * 0.4 + u1.ScatterSpin * table_create_ret[8]);
end;

local function refreshParams() -- Line: 3047
    -- upvalues: u1 (copy)
    local v1076 = {};

    if u1.currentMap then
        table.insert(v1076, u1.currentMap);
    end;

    local v1077 = {};

    for _, v in u1.groups do
        table.insert(v1076, v.Holder);

        if v.SturdyHolder then
            table.insert(v1076, v.SturdyHolder);
            table.insert(v1077, v.SturdyHolder);
            table.move(v.SturdyParts, 1, #v.SturdyParts, #v1077 + 1, v1077);
        end;
    end;

    if #v1077 > 0 then
        local v1078 = u1.sturdyParams or RaycastParams.new();
        v1078.FilterType = Enum.RaycastFilterType.Include;
        v1078.FilterDescendantsInstances = v1077;
        u1.sturdyParams = v1078;
    else
        u1.sturdyParams = nil;
    end;

    if #v1076 == 0 then
        u1.overlapParams = nil;

        return;
    end;

    local v1079 = u1.overlapParams or OverlapParams.new();
    v1079.FilterType = Enum.RaycastFilterType.Include;
    v1079.FilterDescendantsInstances = v1076;
    u1.overlapParams = v1079;
end;

local function countSplits(p1080, p1081) -- Line: 3079
    -- upvalues: u1 (copy), cacheKeyForPart (copy)
    local Size = p1081.Size;
    local math_max_ret = math.max(Size.X, Size.Y, Size.Z);

    if math_max_ret < u1.VoxelSize or (p1081.Shape ~= Enum.PartType.Block or p1081:GetAttribute("NoSplit")) then
        return;
    end;

    local v1082 = cacheKeyForPart(p1081);
    local v1083 = math.log(math_max_ret / u1.VoxelSize) / 0.6931471805599453;
    local math_ceil_ret = math.ceil(v1083);
    local v1084 = p1080[v1082];

    if v1084 then
        v1084.count = v1084.count + math_ceil_ret;

        return;
    end;

    p1080[v1082] = {
        count = math_ceil_ret,
        object = p1081
    };
end;

local function fillCaches(p1085, p1086, p1087, p1088, p1089, p1090) -- Line: 3095
    -- upvalues: u1 (copy), script_PartCache (copy)
    local v1091 = 0;

    for i, v in p1085 do
        v1091 = v1091 + 1;

        if p1088 and v1091 % 50 == 0 then
            task.wait();
        end;

        local v1092 = p1089 and math.min(p1090 or u1.LivePool, v.count);

        if not v1092 then
            local math_min_ret = math.min(100, v.count / 25);
            v1092 = math.floor(math_min_ret);
        end;

        local v1093 = v.object:Clone();
        v1093.CollisionGroup = u1.RubbleGroup;
        v1093:ClearAllChildren();
        local Attribute = v1093:GetAttribute("CullGlass");

        if type(Attribute) == "number" then
            v1093.Transparency = Attribute;
        end;

        v1093:SetAttribute("DID", nil);
        v1093:SetAttribute("DHome", nil);
        v1093:SetAttribute("Floor", nil);

        if v1093.Material == Enum.Material.Neon then
            v1093.Color = Color3.new(0, 0, 0);
        end;

        p1086[i] = script_PartCache.new(v1093, p1087, v1092);
        p1086[i].want = v1092;
    end;
end;

function u1.SetMap(p1094, p1095, p1096) -- Line: 3118
    -- upvalues: u1 (copy), refreshParams (copy), aabb (copy), u9 (copy), countSplits (copy), fillCaches (copy)
    u1.Flush();

    if u1.currentMap then
        u1.currentMap:Destroy();
    end;

    table.clear(u1.caches);
    table.clear(u1.byId);
    table.clear(u1.didOf);
    table.clear(u1.skip);
    table.clear(u1.originalPartInfo);
    table.clear(u1.splitPartsToSourcePart);
    table.clear(u1.sourcePartToSplits);
    table.clear(u1.splitPartsToEntry);
    table.clear(u1.chunks);
    table.clear(u1.falling);
    table.clear(u1.falls);
    local v1097 = p1094:Clone();
    v1097.Name = "DestructibleMap";
    u1.currentMap = v1097;
    refreshParams();
    local v1098 = 0;
    local v1099 = {};
    local v1100 = { (1 / 0), (1 / 0), (1 / 0), (-1 / 0), (-1 / 0), (-1 / 0) };
    local v1101 = (1 / 0);

    for _, descendant in v1097:GetDescendants() do
        v1098 = v1098 + 1;

        if p1096 and v1098 % 200 == 0 then
            task.wait();
        end;

        if descendant.ClassName == "Part" then
            local v1102, v1103, v1104, v1105, v1106, v1107 = aabb(descendant.CFrame, descendant.Size);
            local math_min_ret = math.min(v1100[1], v1102);
            local math_min_ret2 = math.min(v1100[2], v1103);
            local math_min_ret3 = math.min(v1100[3], v1104);
            v1100[1] = math_min_ret;
            v1100[2] = math_min_ret2;
            v1100[3] = math_min_ret3;
            local math_max_ret = math.max(v1100[4], v1105);
            local math_max_ret2 = math.max(v1100[5], v1106);
            local math_max_ret3 = math.max(v1100[6], v1107);
            v1100[4] = math_max_ret;
            v1100[5] = math_max_ret2;
            v1100[6] = math_max_ret3;
            local Attribute = descendant:GetAttribute("DID");

            if Attribute then
                u1.byId[Attribute] = descendant;
                u1.didOf[descendant] = Attribute;
            end;

            if descendant:GetAttribute("Invincible") or descendant.Transparency == 1 and not descendant:GetAttribute("CanDestroy") then
                u1.skip[descendant] = true;
            end;

            v1101 = math.min(v1101, descendant.Position.Y - descendant.Size.Magnitude / 2);

            if descendant.Material == Enum.Material.Neon then
                u9[descendant] = descendant.Color;
            end;

            local Size = descendant.Size;

            if Size.X > u1.FloorSize and Size.Z > 20 or Size.Z > u1.FloorSize and Size.X > 20 then
                descendant:SetAttribute("Floor", true);
            end;

            countSplits(v1099, descendant);
        end;
    end;

    u1.LowestY = math.min(u1.LowestY or (1 / 0), v1101);
    u1.mapBox = v1100[1] <= v1100[4] and v1100 and v1100 or nil;
    v1097.Parent = p1095;
    fillCaches(v1099, u1.caches, v1097, p1096);

    return v1097;
end;

local u1108 = nil;
local u1109 = 0;
local u1110 = {};
local u1111 = 0;
u1.WarmIdle = 0.1;

local function warmPools() -- Line: 3187
    -- upvalues: u1111 (ref), u1 (copy), u1110 (copy), u522 (ref), u1109 (ref)
    local os_clock_ret = os.clock();

    if os_clock_ret < u1111 then
        return;
    end;

    local v1112 = 0;

    for _, v in u1.groups do
        for _, v2 in { v.Caches, v.SturdyCaches or u1110 } do
            for _, v3 in v2 do
                v1112 = v1112 + #v3.parts;
            end;
        end;
    end;

    if u1.WarmCap <= v1112 and v1112 <= u1.TrimAbove then
        u1111 = os_clock_ret + u1.WarmIdle;

        return;
    end;

    local v1113 = v1112;

    for _, v in u1.groups do
        for _, v2 in { v.Caches, v.SturdyCaches or u1110 } do
            for _, v3 in v2 do
                local v1114 = v3;

                while #v1114.parts < math.max(u1.WarmPool, v1114.want or 0) and v1112 < u1.WarmCap do
                    v1114:ExpandCache(1);
                    v1112 = v1112 + 1;

                    if os.clock() - os_clock_ret > u1.WarmBudget then
                        return;
                    end;
                end;
            end;
        end;
    end;

    if u1.TrimAbove < v1112 and not (u522 or (os_clock_ret - (u1.LastCutAt or 0) <= u1.TrimAfter or os_clock_ret - u1109 <= u1.TrimEvery)) then
        u1109 = os_clock_ret;
        local TrimStep = u1.TrimStep;

        for _, v in u1.groups do
            for _, v2 in { v.Caches, v.SturdyCaches or u1110 } do
                for _, v3 in v2 do
                    local parts = v3.parts;
                    local v1115 = v3;

                    while TrimStep > 0 and (u1.TrimAbove < v1112 and #parts > math.max(u1.WarmPool, v1115.want or 0)) do
                        local table_remove_ret = table.remove(parts);
                        v1115.total = v1115.total - 1;
                        table_remove_ret:Destroy();
                        v1112 = v1112 - 1;
                        TrimStep = TrimStep - 1;
                    end;
                end;
            end;
        end;
    end;

    if v1112 == v1113 then
        u1111 = os_clock_ret + u1.WarmIdle;
    end;
end;

local function recoarse() -- Line: 3241
    -- upvalues: u1 (copy)
    local v1116 = 0;

    for _, v in u1.groups do
        v1116 = math.max(v1116, v.MaxCoarse or 0);
    end;

    u1.maxCoarse = v1116;
end;

function u1.AddLive(u1117, p1118, p1119) -- Line: 3249
    -- upvalues: u1 (copy), LiveBase (ref), aabb (copy), cacheKeyForPart (copy), u9 (copy), countSplits (copy), buildGrid (copy), fillCaches (copy), boxCollision (copy), refreshParams (copy), u1108 (ref), RunService (copy), warmPools (copy)
    u1.Flush();
    local v1120 = u1.WholeGroups[u1117.Name] or nil;
    local Attribute = u1117:GetAttribute("DestructionLiveSpan");

    if type(Attribute) ~= "number" then
        Attribute = u1.LiveSpan;
    end;

    local u1121 = {
        SturdyCount = 0,
        Root = u1117,
        Holder = p1118,
        Caches = {},
        Parts = {},
        Bounds = {},
        Whole = v1120,
        AnyQuery = u1117:GetAttribute("DestructionAnyQuery") == true,
        CraterOnly = u1117:GetAttribute("DestructionCraterOnly") == true,
        Solid = u1117:GetAttribute("DestructionSolid") == true,
        SturdyParts = {}
    };
    local ClassAttribute = u1.ClassAttribute;
    local SturdyClass = u1.SturdyClass;
    local u1122 = {};

    local function sturdyOf(p1123) -- Line: 3260
        -- upvalues: u1122 (copy), ClassAttribute (copy), SturdyClass (copy), u1117 (copy), sturdyOf (copy)
        local v1124 = u1122[p1123];

        if v1124 ~= nil then
            return v1124;
        end;

        local Attribute2 = p1123:GetAttribute(ClassAttribute);
        local v1125;

        if Attribute2 == nil then
            if p1123 == u1117 or not p1123.Parent then
                v1125 = false;
            else
                v1125 = sturdyOf(p1123.Parent);
            end;
        else
            v1125 = Attribute2 == SturdyClass;
        end;

        u1122[p1123] = v1125;

        return v1125;
    end;

    local u1126 = {};
    local v1127 = {};
    local v1128 = {};

    for _, descendant in u1117:GetDescendants() do
        if descendant:IsA("BasePart") and (v1120 or (descendant.ClassName == "Part" or (descendant:IsA("WedgePart") or descendant:IsA("CornerWedgePart")))) and (descendant.Archivable and not descendant:IsDescendantOf(p1118)) then
            if p1119 and (not descendant:GetAttribute("DID") and descendant.Anchored) then
                if v1120 then
                    if not (descendant:GetAttribute("Invincible") or descendant.Transparency >= 1 and not descendant:GetAttribute("CanDestroy")) then
                        LiveBase = LiveBase + 1;
                        descendant:SetAttribute("DHome", descendant.CFrame);
                        descendant:SetAttribute("DID", LiveBase);
                    end;
                else
                    local v1129;

                    if descendant.ClassName == "Part" then
                        v1129 = descendant.Shape ~= Enum.PartType.Block;
                    else
                        v1129 = descendant:IsA("WedgePart") or descendant:IsA("CornerWedgePart");
                    end;

                    if v1129 or descendant.Shape == Enum.PartType.Block then
                        if not (descendant:GetAttribute("Invincible") or descendant.Transparency >= 1 and not descendant:GetAttribute("CanDestroy")) then
                            LiveBase = LiveBase + 1;
                            descendant:SetAttribute("DHome", descendant.CFrame);
                            descendant:SetAttribute("DID", LiveBase);
                        end;
                    end;
                end;
            end;

            local Attribute2 = descendant:GetAttribute("DID");
            local Attribute3 = descendant:GetAttribute("DHome");

            if type(Attribute2) == "number" and typeof(Attribute3) == "CFrame" then
                u1.byId[Attribute2] = descendant;
                u1.didOf[descendant] = Attribute2;
                u1.groupOf[descendant] = u1121;
                u1.homeOf[descendant] = Attribute3;

                if u1.GuardRoots[u1117.Name] then
                    u1.guard[descendant] = true;
                end;

                local v1130 = u1122[descendant];

                if v1130 == nil then
                    local Attribute4 = descendant:GetAttribute(ClassAttribute);

                    if Attribute4 == nil then
                        if descendant == u1117 or not descendant.Parent then
                            v1130 = false;
                        else
                            v1130 = sturdyOf(descendant.Parent);
                        end;
                    else
                        v1130 = Attribute4 == SturdyClass;
                    end;

                    u1122[descendant] = v1130;
                end;

                local v1131;

                if v1130 then
                    u1.sturdy[descendant] = true;
                    u1121.SturdyCount = u1121.SturdyCount + 1;
                    table.insert(u1121.SturdyParts, descendant);
                    local Size = descendant.Size;
                    local RightVector = Attribute3.RightVector;
                    local UpVector = Attribute3.UpVector;
                    local LookVector = Attribute3.LookVector;
                    u1.sturdyBottom[descendant] = Attribute3.Y - math.abs(RightVector.Y) * Size.X / 2 - math.abs(UpVector.Y) * Size.Y / 2 - math.abs(LookVector.Y) * Size.Z / 2;
                    local v1132 = { Size.X, Size.Y, Size.Z };
                    local v1133 = { RightVector, UpVector, LookVector };
                    local v1134 = 1;
                    local v1135 = v1132[2] < v1132[v1134] and 2 or v1134;
                    local v1136 = v1132[3] < v1132[v1135] and 3 or v1135;
                    local v1137 = (1 / 0);

                    if v1136 ~= 1 then
                        v1137 = math.min(v1137, v1132[1]);
                    end;

                    if v1136 ~= 2 then
                        v1137 = math.min(v1137, v1132[2]);
                    end;

                    if v1136 ~= 3 then
                        v1137 = math.min(v1137, v1132[3]);
                    end;

                    if math.abs(v1133[v1136].Y) > u1.SturdyFloorUp and v1132[v1136] <= v1137 * u1.SturdyFloorThin then
                        u1.sturdyFloor[descendant] = Attribute3.Y + math.abs(RightVector.Y) * Size.X / 2 + math.abs(UpVector.Y) * Size.Y / 2 + math.abs(LookVector.Y) * Size.Z / 2;
                    end;

                    local Parent = descendant.Parent;
                    v1131 = descendant;

                    while Parent and (Parent ~= u1117 and not u1126[Parent]) do
                        u1126[Parent] = true;
                        Parent = Parent.Parent;
                    end;
                else
                    v1131 = descendant;
                end;

                local v1138, v1139, v1140, v1141, v1142, v1143 = aabb(Attribute3, v1131.Size);
                u1121.Bounds[v1131] = {
                    v1138,
                    v1139,
                    v1140,
                    v1141,
                    v1142,
                    v1143
                };
                table.insert(u1121.Parts, v1131);

                if not v1120 then
                    local v1144;

                    if v1131.ClassName == "Part" then
                        v1144 = v1131.Shape ~= Enum.PartType.Block;
                    else
                        v1144 = v1131:IsA("WedgePart") or v1131:IsA("CornerWedgePart");
                    end;

                    if v1144 then
                        u1.wholePart[v1131] = true;
                    else
                        cacheKeyForPart(v1131);

                        if v1131.Material == Enum.Material.Neon then
                            u9[v1131] = v1131.Color;
                        end;

                        if Attribute > 0 then
                            local v1145 = math.max(v1131.Size.X, v1131.Size.Y, v1131.Size.Z) / Attribute;
                            u1.minVoxel[v1131] = v1145;
                            u1121.MaxCoarse = math.max(u1121.MaxCoarse or 0, v1145);
                        end;

                        u1.LowestY = math.min(u1.LowestY or (1 / 0), v1139);
                        countSplits(u1.sturdy[v1131] and v1127 and v1127 or v1128, v1131);
                    end;
                end;
            end;
        end;
    end;

    if #u1121.Parts >= u1.GridMin then
        buildGrid(u1121);
    end;

    if u1121.SturdyCount > 0 then
        local Instance_new_ret = Instance.new(p1118.ClassName);
        Instance_new_ret.Name = p1118.Name;
        Instance_new_ret.Parent = u1117;
        u1121.SturdyHolder = Instance_new_ret;
        u1121.SturdyCaches = {};
        local u1146 = {};
        local sturdy = u1.sturdy;

        local function walk(p1147) -- Line: 3359
            -- upvalues: Instance_new_ret (copy), sturdy (copy), u1126 (copy), walk (copy), u1146 (copy)
            for _, child in p1147:GetChildren() do
                if child ~= Instance_new_ret and not sturdy[child] then
                    if u1126[child] then
                        walk(child);
                    else
                        table.insert(u1146, child);
                    end;
                end;
            end;
        end;

        walk(u1117);
        u1121.PassCover = u1146;
    else
        u1121.PassCover = { u1117 };
    end;

    local v1148 = (1 / 0);
    local v1149 = (1 / 0);
    local v1150 = (1 / 0);
    local v1151 = (-1 / 0);
    local v1152 = (-1 / 0);
    local v1153 = (-1 / 0);

    for _, v in u1121.Bounds do
        v1148 = math.min(v1148, v[1]);
        v1149 = math.min(v1149, v[2]);
        v1150 = math.min(v1150, v[3]);
        v1151 = math.max(v1151, v[4]);
        v1152 = math.max(v1152, v[5]);
        v1153 = math.max(v1153, v[6]);
    end;

    u1121.Box = v1148 <= v1151 and {
        v1148,
        v1149,
        v1150,
        v1151,
        v1152,
        v1153
    } or nil;
    local v1154 = false;

    for _, v in u1.SupportedBy do
        if v == u1117.Name then
            v1154 = true;
        end;
    end;

    local v1155;

    if u1121.Grid == nil then
        v1155 = false;
    else
        v1155 = u1121.AnyQuery and not (u1121.Whole or u1121.CraterOnly) and (not u1.SupportedBy[u1117.Name] and not v1154);
    end;

    u1121.Deferrable = v1155;
    local Attribute2 = u1117:GetAttribute("DestructionPool");
    fillCaches(v1128, u1121.Caches, p1118, false, true, type(Attribute2) == "number" and Attribute2 and Attribute2 or nil);

    if u1121.SturdyHolder then
        fillCaches(v1127, u1121.SturdyCaches, u1121.SturdyHolder, false, true, type(Attribute2) == "number" and Attribute2 and Attribute2 or nil);
    end;

    local Attribute3 = u1117:GetAttribute("DestructionFloorY");

    if type(Attribute3) ~= "number" then
        Attribute3 = u1.FloorClamp[u1117.Name];
    end;

    u1121.Clamp = Attribute3;

    if Attribute3 then
        local v1156 = {};

        for _, v in u1121.Parts do
            if u1121.Bounds[v][2] < Attribute3 + 0.05 then
                table.insert(v1156, v);
            end;
        end;

        table.sort(v1156, function(p1157, p1158) -- Line: 3406
            -- upvalues: u1121 (copy), u1 (ref)
            local v1159 = u1121.Bounds[p1157][1];
            local v1160 = u1121.Bounds[p1158][1];

            if v1159 == v1160 then
                return u1.didOf[p1157] < u1.didOf[p1158];
            end;

            return v1159 < v1160;
        end);
        local v1161 = {};
        local v1162 = {};

        for _, v in v1156 do
            local v1163 = u1121.Bounds[v];
            local v1164 = v;
            local v1165 = {};

            for i = #v1161, 1, -1 do
                local v1166 = v1161[i];
                local v1167 = u1121.Bounds[v1166];
                local v1168;

                if v1167[4] < v1163[1] then
                    table.remove(v1161, i);
                    v1168 = i;
                elseif v1163[5] >= v1167[2] and (v1163[2] <= v1167[5] and (v1163[6] >= v1167[3] and (v1163[3] <= v1167[6] and boxCollision(u1.homeOf[v1164], v1164.Size, u1.homeOf[v1166], v1166.Size)))) then
                    v1165[v1162[v1166]] = true;
                    v1168 = i;
                else
                    v1168 = i;
                end;
            end;

            local v1169 = 0;

            while v1165[v1169] do
                v1169 = v1169 + 1;
            end;

            v1162[v1164] = v1169;
            table.insert(v1161, v1164);
        end;

        u1121.FloorLevel = v1162;
    end;

    table.insert(u1.groups, u1121);
    local v1170 = 0;

    for _, v in u1.groups do
        v1170 = math.max(v1170, v.MaxCoarse or 0);
    end;

    u1.maxCoarse = v1170;
    refreshParams();

    if not u1108 then
        u1108 = RunService.Heartbeat:Connect(warmPools);
    end;

    return u1121;
end;

function u1.RemoveLive(p1171) -- Line: 3446
    -- upvalues: u1 (copy), u9 (copy), refreshParams (copy)
    u1.Flush();
    local table_find_ret = table.find(u1.groups, p1171);

    if not table_find_ret then
        return;
    end;

    table.remove(u1.groups, table_find_ret);
    local v1172 = 0;

    for _, v in u1.groups do
        v1172 = math.max(v1172, v.MaxCoarse or 0);
    end;

    u1.maxCoarse = v1172;

    for _, v in p1171.Parts do
        if u1.originalPartInfo[v] then
            u1.RestorePart(v);
        end;

        local v1173 = u1.didOf[v];

        if v1173 and u1.byId[v1173] == v then
            u1.byId[v1173] = nil;
        end;

        u1.didOf[v] = nil;
        u1.groupOf[v] = nil;
        u1.homeOf[v] = nil;
        u1.minVoxel[v] = nil;
        u1.wholePart[v] = nil;
        u1.sturdy[v] = nil;
        u1.guard[v] = nil;
        u1.sturdyFloor[v] = nil;
        u1.sturdyBottom[v] = nil;
        u9[v] = nil;
    end;

    p1171.Holder:Destroy();

    if p1171.SturdyHolder then
        p1171.SturdyHolder:Destroy();
    end;

    refreshParams();
end;

function u1.IsDestructible(p1174) -- Line: 3480
    -- upvalues: u1 (copy)
    if typeof(p1174) ~= "Instance" or not (p1174:IsA("BasePart") and p1174.Anchored) then
        return false;
    end;

    if u1.groupOf[p1174] or u1.currentMap and p1174:IsDescendantOf(u1.currentMap) then
        return true;
    end;

    for _, v in u1.groups do
        if p1174:IsDescendantOf(v.Holder) or v.SturdyHolder and p1174:IsDescendantOf(v.SturdyHolder) then
            return true;
        end;
    end;

    return false;
end;

u1.RigFloor = 8.75;

function u1.RigCover() -- Line: 3497
    -- upvalues: u1 (copy)
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("TrainRideVfx");
    end;

    if not Map then
        return nil;
    end;

    if u1.RigCoverOf == Map and u1.RigCoverList then
        return u1.RigCoverList;
    end;

    local v1175 = {};
    local v1176 = true;

    for _, child in Map:GetChildren() do
        local v1177 = child:IsA("Model") and child:FindFirstChild("Base");

        if v1177 then
            local v1178 = 0;

            for _, child2 in child:GetChildren() do
                if child2 ~= v1177 and child2:IsA("BasePart") then
                    v1178 = v1178 + 1;
                    local v1179 = v1177.CFrame:ToObjectSpace(child2.CFrame);
                    local Size = child2.Size;
                    local v1180 = math.abs(v1179.RightVector.Y) * Size.X + math.abs(v1179.UpVector.Y) * Size.Y + math.abs(v1179.LookVector.Y) * Size.Z;

                    if v1179.Y + v1180 / 2 > u1.RigFloor then
                        table.insert(v1175, child2);
                    end;
                end;
            end;

            local Attribute = child:GetAttribute("CarParts");

            if type(Attribute) == "number" and v1178 < Attribute then
                v1176 = false;
            end;
        end;
    end;

    if v1176 and #v1175 > 0 then
        u1.RigCoverOf = Map;
        u1.RigCoverList = v1175;
    end;

    return v1175;
end;

function u1.Passable(p1181) -- Line: 3534
    -- upvalues: u1 (copy)
    local v1182 = p1181 or {};

    if u1.currentMap then
        table.insert(v1182, u1.currentMap);
    end;

    local v1183 = u1.RigCover();

    if v1183 then
        table.move(v1183, 1, #v1183, #v1182 + 1, v1182);
    end;

    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("TrainRideVfx");
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v1184 = workspace_CurrentCamera and workspace_CurrentCamera:FindFirstChild("ServerBits");

    if v1184 then
        Map = v1184;
    elseif Map then
        Map = Map:FindFirstChild("ServerBits");
    end;

    if Map then
        for _, child in Map:GetChildren() do
            local v1185 = child:IsA("BasePart") and child:FindFirstChildOfClass("WeldConstraint");

            if v1185 then
                v1185 = v1185.Part0;
            end;

            if v1185 then
                local v1186 = v1185.CFrame:ToObjectSpace(child.CFrame);
                local Size = child.Size;
                local v1187 = math.abs(v1186.RightVector.Y) * Size.X + math.abs(v1186.UpVector.Y) * Size.Y + math.abs(v1186.LookVector.Y) * Size.Z;

                if v1186.Y + v1187 / 2 > u1.RigFloor then
                    table.insert(v1182, child);
                end;
            end;
        end;
    end;

    for _, v in u1.groups do
        if v.Solid and not (v.Whole or (v.CraterOnly or not v.Root.Parent)) then
            local PassCover = v.PassCover;
            table.move(PassCover, 1, #PassCover, #v1182 + 1, v1182);
            local SturdyHolder = v.SturdyHolder;

            if SturdyHolder then
                for i in u1.chunks do
                    if i.Parent == SturdyHolder then
                        table.insert(v1182, i);
                    end;
                end;
            end;
        end;
    end;

    return v1182;
end;

function u1.Broken(p1188) -- Line: 3578
    -- upvalues: u1 (copy)
    local v1189 = p1188 or {};

    for _, v in u1.groups do
        if not (v.Whole or (v.CraterOnly or not v.Holder)) then
            table.insert(v1189, v.Holder);
        end;
    end;

    return v1189;
end;

function u1.Breakable(p1190) -- Line: 3588
    -- upvalues: u1 (copy)
    local v1191 = p1190 or {};

    if u1.currentMap then
        table.insert(v1191, u1.currentMap);
    end;

    for _, v in u1.groups do
        if (v.Solid or u1.GuardRoots[v.Root.Name]) and not (v.Whole or (v.CraterOnly or not v.Root.Parent)) then
            table.insert(v1191, v.Root);
        end;
    end;

    return v1191;
end;

function u1.Lane(p1192, p1193, p1194, p1195, p1196, p1197) -- Line: 3601
    local Vector3_new_ret = Vector3.new(p1193.X - p1192.X, 0, p1193.Z - p1192.Z);
    local Magnitude = Vector3_new_ret.Magnitude;

    if Magnitude > 0.01 then
        p1194 = Vector3_new_ret / Magnitude or p1194;
    end;

    local v1198 = math.min(p1192.Y, p1193.Y) - p1196;
    local v1199 = math.max(p1192.Y, p1193.Y) + p1197;
    local Vector3_new_ret2 = Vector3.new((p1192.X + p1193.X) / 2, (v1198 + v1199) / 2, (p1192.Z + p1193.Z) / 2);
    local v1200 = (v1199 - v1198) / 2;
    local v1201 = Magnitude / 2 + 0.5;

    return {
        Centre = Vector3_new_ret2,
        Right = p1194:Cross(Vector3.new(0, 1, 0)),
        Look = p1194,
        X = p1195,
        Y = v1200,
        Z = v1201,
        CFrame = CFrame.lookAt(Vector3_new_ret2, Vector3_new_ret2 + p1194),
        Size = Vector3.new(p1195 * 2, v1200 * 2, v1201 * 2)
    };
end;

function u1.LaneHit(p1202, p1203, p1204) -- Line: 3612
    local Right = p1202.Right;
    local Look = p1202.Look;
    local X = p1202.X;
    local Y = p1202.Y;
    local Z = p1202.Z;
    local v1205 = p1203.Position - p1202.Centre;
    local RightVector = p1203.RightVector;
    local UpVector = p1203.UpVector;
    local LookVector = p1203.LookVector;
    local v1206 = p1204.X / 2;
    local v1207 = p1204.Y / 2;
    local v1208 = p1204.Z / 2;
    local v1209 = v1205:Dot(Right);
    local math_abs_ret = math.abs(v1209);
    local v1210 = RightVector:Dot(Right);
    local v1211 = X + math.abs(v1210) * v1206;
    local v1212 = UpVector:Dot(Right);
    local v1213 = v1211 + math.abs(v1212) * v1207;
    local v1214 = LookVector:Dot(Right);
    local v1215;

    if math_abs_ret <= v1213 + math.abs(v1214) * v1208 and math.abs(v1205.Y) <= Y + math.abs(RightVector.Y) * v1206 + math.abs(UpVector.Y) * v1207 + math.abs(LookVector.Y) * v1208 then
        local v1216 = v1205:Dot(Look);
        local math_abs_ret2 = math.abs(v1216);
        local v1217 = RightVector:Dot(Look);
        local v1218 = Z + math.abs(v1217) * v1206;
        local v1219 = UpVector:Dot(Look);
        local v1220 = v1218 + math.abs(v1219) * v1207;
        local v1221 = LookVector:Dot(Look);

        if math_abs_ret2 <= v1220 + math.abs(v1221) * v1208 then
            local v1222 = v1205:Dot(RightVector);
            local math_abs_ret3 = math.abs(v1222);
            local v1223 = Right:Dot(RightVector);
            local v1224 = v1206 + X * math.abs(v1223) + Y * math.abs(RightVector.Y);
            local v1225 = Look:Dot(RightVector);

            if math_abs_ret3 <= v1224 + Z * math.abs(v1225) then
                local v1226 = v1205:Dot(UpVector);
                local math_abs_ret4 = math.abs(v1226);
                local v1227 = Right:Dot(UpVector);
                local v1228 = v1207 + X * math.abs(v1227) + Y * math.abs(UpVector.Y);
                local v1229 = Look:Dot(UpVector);

                if math_abs_ret4 <= v1228 + Z * math.abs(v1229) then
                    local v1230 = v1205:Dot(LookVector);
                    local math_abs_ret5 = math.abs(v1230);
                    local v1231 = Right:Dot(LookVector);
                    local v1232 = v1208 + X * math.abs(v1231) + Y * math.abs(LookVector.Y);
                    local v1233 = Look:Dot(LookVector);
                    v1215 = math_abs_ret5 <= v1232 + Z * math.abs(v1233);
                else
                    v1215 = false;
                end;
            else
                v1215 = false;
            end;
        else
            v1215 = false;
        end;
    else
        v1215 = false;
    end;

    return v1215;
end;

function u1.SturdyClip(p1234, p1235, p1236) -- Line: 3626
    -- upvalues: u1 (copy)
    local sturdyParams = u1.sturdyParams;

    if not sturdyParams then
        return p1235;
    end;

    local v1237 = p1235 - p1234;

    if v1237.Magnitude < 0.05 then
        return p1235;
    end;

    local Unit = v1237.Unit;
    local v1238 = workspace:Blockcast(CFrame.lookAt(p1234, p1235, math.abs(Unit.Y) > 0.95 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)), u1.SturdyClipBox, v1237, sturdyParams);

    if v1238 and not u1.chunks[v1238.Instance] then
        local v1239 = u1.splitPartsToSourcePart[v1238.Instance] or v1238.Instance;
        local v1240;

        if p1236 == nil then
            v1240 = false;
        else
            v1240 = p1236 <= (u1.sturdyBottom[v1239] or (-1 / 0));
        end;

        if not v1240 then
            return p1234 + Unit * math.max(v1238.Distance - 0.5, 0);
        end;
    end;

    return p1235;
end;

function u1.IsSturdy(p1241) -- Line: 3643
    -- upvalues: u1 (copy)
    return u1.sturdy[u1.splitPartsToSourcePart[p1241] or p1241] == true;
end;

u1.TrainBogie = 18;
local u1242 = {};

function u1.TrainPath(p1243) -- Line: 3650
    -- upvalues: u1242 (copy)
    if p1243 then
        p1243 = p1243:GetAttribute("TrainPath");
    end;

    if type(p1243) ~= "string" then
        return nil;
    end;

    local v1244 = u1242[p1243];

    if v1244 then
        return v1244;
    end;

    local v1245 = {};
    local v1246 = { 0 };

    for i, v, v2 in string.gmatch(p1243, "([^,;]+),([^,;]+),([^,;]+)") do
        local v1247 = tonumber(i);
        local v1248 = tonumber(v);
        local v1249 = tonumber(v2);
        local Vector3_new_ret = Vector3.new(v1247, v1248, v1249);
        table.insert(v1245, Vector3_new_ret);
    end;

    if #v1245 < 2 then
        return nil;
    end;

    for i = 2, #v1245 do
        v1246[i] = v1246[i - 1] + (v1245[i] - v1245[i - 1]).Magnitude;
        local _ = i;
    end;

    local v1250 = {
        Points = v1245,
        Cum = v1246,
        Length = v1246[#v1246]
    };
    u1242[p1243] = v1250;

    return v1250;
end;

function u1.TrainPoint(p1251, p1252) -- Line: 3674
    local Cum = p1251.Cum;
    local Points = p1251.Points;
    local v1253 = #Points;

    if p1252 <= 0 then
        return Points[1] + (Points[2] - Points[1]).Unit * p1252;
    end;

    if p1251.Length <= p1252 then
        return Points[v1253] + (Points[v1253] - Points[v1253 - 1]).Unit * (p1252 - p1251.Length);
    end;

    local v1254 = 1;

    while v1253 - v1254 > 1 do
        local v1255 = (v1254 + v1253) // 2;

        if Cum[v1255] <= p1252 then
            v1254 = v1255;
            v1255 = v1253;
        end;

        v1253 = v1255;
    end;

    return Points[v1254]:Lerp(Points[v1253], (p1252 - Cum[v1254]) / (Cum[v1253] - Cum[v1254]));
end;

function u1.TrainFrame(p1256, p1257) -- Line: 3694
    -- upvalues: u1 (copy)
    local v1258 = u1.TrainPoint(p1256, p1257 - u1.TrainBogie);
    local v1259 = u1.TrainPoint(p1256, p1257 + u1.TrainBogie);

    return CFrame.lookAt((v1258 + v1259) / 2, v1259);
end;

function u1.RidePart(p1260) -- Line: 3699
    return nil;
end;

function u1.RideFrame(p1261) -- Line: 3703
    return nil;
end;

function u1.RideStep(p1262, p1263) -- Line: 3707
    return game:GetService("RunService").Heartbeat:Connect(p1263);
end;

function u1.RideMap(p1264) -- Line: 3711
    return p1264;
end;

function u1.RideShift(p1265) -- Line: 3715
    return nil;
end;

function u1.RideHost(p1266) -- Line: 3719
    -- upvalues: u1 (copy)
    return u1.RidePart(p1266);
end;

function u1.RideMove(p1267, p1268, p1269) -- Line: 3724
    if p1267.PrimaryPart and not p1269 then
        p1267:SetPrimaryPartCFrame(p1268);

        return;
    end;

    p1267:PivotTo(p1268);
end;

function u1.RideAim(p1270) -- Line: 3732
    return p1270.Position;
end;

function u1.RideOf(p1271) -- Line: 3736
    -- upvalues: u1 (copy)
    if typeof(p1271) ~= "Instance" then
        return nil;
    end;

    if p1271:IsA("BasePart") then
        return u1.RidePart(p1271.Position);
    end;

    if p1271:IsA("Model") then
        return u1.RidePart(p1271:GetPivot().Position);
    end;

    return nil;
end;

function u1.RideFollow(u1272, u1273, u1274, u1275, p1276) -- Line: 3748
    -- upvalues: u1 (copy)
    local u1277 = os.clock() + (p1276 or 0);
    local u1278 = nil;
    u1278 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 3751
        -- upvalues: u1272 (copy), u1 (ref), u1274 (copy), u1278 (ref), u1275 (copy), u1273 (copy), u1277 (copy)
        local v1279 = u1272.Parent and u1.RideFrame(u1274);

        if not v1279 then
            u1278:Disconnect();

            return;
        end;

        u1272.CFrame = v1279 * u1275 * u1273.Value;

        if u1277 <= os.clock() then
            u1278:Disconnect();
        end;
    end);

    return u1278;
end;

function u1.RideKeep(p1280) -- Line: 3765
    -- upvalues: u1 (copy)
    local v1281;

    if typeof(p1280) == "CFrame" then
        v1281 = p1280.Position or p1280;
    else
        v1281 = p1280;
    end;

    if typeof(v1281) ~= "Vector3" then
        return p1280;
    end;

    local v1282, v1283 = u1.RidePart(v1281);

    if v1282 and v1283 then
        return typeof(p1280) == "CFrame" and {
            Ride = v1282,
            Local = v1283:ToObjectSpace(p1280),
            Raw = p1280
        } or {
            Ride = v1282,
            Local = v1283:PointToObjectSpace(p1280),
            Raw = p1280
        };
    end;

    return p1280;
end;

function u1.RideGet(p1284) -- Line: 3780
    -- upvalues: u1 (copy)
    if type(p1284) ~= "table" or p1284.Ride == nil then
        return p1284;
    end;

    local v1285 = u1.RideFrame(p1284.Ride);

    if not v1285 then
        return p1284.Raw;
    end;

    if typeof(p1284.Local) == "CFrame" then
        return v1285 * p1284.Local;
    end;

    return v1285:PointToWorldSpace(p1284.Local);
end;

function u1.TrainMove(p1286, p1287, p1288, p1289) -- Line: 3794
    local v1290 = p1287 / p1288;

    if p1286 < p1287 * v1290 then
        v1290 = math.sqrt(p1286 / p1288);
        p1287 = p1288 * v1290;
    end;

    local v1291 = (p1286 - p1287 * v1290) / p1287;
    local v1292 = v1290 * 2 + v1291;

    if p1289 <= 0 then
        return 0, v1292, 0;
    end;

    if p1289 < v1290 then
        return p1288 * p1289 * p1289 / 2, v1292, p1288 * p1289;
    end;

    if p1289 < v1290 + v1291 then
        return p1287 * v1290 / 2 + p1287 * (p1289 - v1290), v1292, p1287;
    end;

    if p1289 >= v1292 then
        return p1286, v1292, 0;
    end;

    local v1293 = v1292 - p1289;

    return p1286 - p1288 * v1293 * v1293 / 2, v1292, p1288 * v1293;
end;

function u1.TrainNow(p1294, p1295, p1296) -- Line: 3815
    -- upvalues: u1 (copy)
    local Attribute = p1294:GetAttribute("TrainStopA");
    local Attribute2 = p1294:GetAttribute("TrainStopB");

    if type(Attribute) ~= "number" or type(Attribute2) ~= "number" then
        return nil;
    end;

    if p1294:GetAttribute("TrainFrom") ~= "B" then
        local v1297 = Attribute2;
        Attribute2 = Attribute;
        Attribute = v1297;
    end;

    local Attribute3 = p1294:GetAttribute("TrainT0");

    if type(Attribute3) ~= "number" then
        return Attribute2, false, 0, 0;
    end;

    local Attribute4 = p1294:GetAttribute("TrainSpeed");
    local Attribute5 = p1294:GetAttribute("TrainAccel");
    local v1298, v1299, v1300 = u1.TrainMove(math.abs(Attribute - Attribute2), type(Attribute4) == "number" and Attribute4 and Attribute4 or 80, type(Attribute5) == "number" and Attribute5 and Attribute5 or 25, p1296 - Attribute3);
    local v1301 = Attribute2 < Attribute and 1 or -1;

    return Attribute2 + v1301 * v1298, true, v1300 * v1301, v1299;
end;

local u1302 = {
    TileName = "Stadium",
    SizeSlack = 0.05,
    Crater = 0.42,
    Rim = 0.71,
    Sink = 0.7,
    EdgeSink = 0.19,
    EdgeTip = 8,
    HitTip = 24,
    CraterTwist = 26,
    RimLift = 0.17,
    RimLiftMax = 1.2,
    RimTip = 9,
    RimTwist = 9,
    HairTip = 1.2,
    HairSink = 0.04,
    HairRise = 0.03,
    HairLift = 0.027,
    HairDeep = 0.06,
    MostEndRise = 0.9,
    MostSink = 0.95,
    MostLift = 0.6,
    MostTilt = 20,
    PivotDepth = 1.5,
    Depth = 3,
    Power = 1,
    Life = 12,
    PopTime = 0.18,
    HealTime = 0.6,
    HoleDepth = 6,
    HoleStep = 0.1,
    AlignSlack = 0.05
};
local u1303 = {};

function u1302.Templates() -- Line: 3871
    return script:FindFirstChild("TileShatter");
end;

function u1302.IsTile(p1304) -- Line: 3875
    -- upvalues: u1302 (copy)
    local v1305 = u1302.Templates();

    if v1305 then
        v1305 = v1305:GetAttribute("Tile");
    end;

    local SizeSlack = u1302.SizeSlack;
    local v1306;

    if v1305 == nil or typeof(p1304) ~= "Instance" then
        v1306 = false;
    else
        v1306 = p1304:IsA("BasePart");

        if v1306 then
            if p1304.Name == u1302.TileName and (math.abs(p1304.Size.X - v1305.X) < SizeSlack and math.abs(p1304.Size.Y - v1305.Y) < SizeSlack) then
                v1306 = math.abs(p1304.Size.Z - v1305.Z) < SizeSlack;
            else
                v1306 = false;
            end;
        end;
    end;

    return v1306;
end;

local function isTile(p1307, p1308) -- Line: 3882
    -- upvalues: u1302 (copy)
    local SizeSlack = u1302.SizeSlack;
    local v1309 = p1307:IsA("BasePart");

    if v1309 then
        if p1307.Name == u1302.TileName and (math.abs(p1307.Size.X - p1308.X) < SizeSlack and math.abs(p1307.Size.Y - p1308.Y) < SizeSlack) then
            v1309 = math.abs(p1307.Size.Z - p1308.Z) < SizeSlack;
        else
            v1309 = false;
        end;
    end;

    return v1309;
end;

local function tiles(p1310) -- Line: 3887
    -- upvalues: u1303 (copy), u1302 (copy), isTile (copy)
    local Map = workspace:FindFirstChild("Map");

    if u1303.map ~= Map or not u1303.list then
        local v1311 = {};

        if Map then
            for _, descendant in Map:GetDescendants() do
                if descendant.Name == u1302.TileName and isTile(descendant, p1310) then
                    table.insert(v1311, descendant);
                end;
            end;
        end;

        u1303.map = Map;
        u1303.list = v1311;
    end;

    return u1303.list;
end;

function u1302.TileAt(p1312, p1313) -- Line: 3903
    -- upvalues: u1302 (copy), isTile (copy), tiles (copy)
    local v1314 = u1302.Templates();

    if not v1314 or typeof(p1312) ~= "Vector3" then
        return nil;
    end;

    local Attribute = v1314:GetAttribute("Tile");
    local Attribute2 = v1314:GetAttribute("Step");

    if typeof(p1313) == "Instance" and (p1313:IsDescendantOf(workspace) and isTile(p1313, Attribute)) then
        return p1313;
    end;

    local v1315 = nil;
    local v1316 = nil;

    for _, v in tiles(Attribute) do
        if v.Parent then
            local v1317 = v.CFrame:PointToObjectSpace(p1312);

            if math.abs(v1317.X) <= Attribute2.X / 2 and (math.abs(v1317.Z) <= Attribute2.Z / 2 and (v1317.Y > Attribute.Y / 2 - 6 and v1317.Y < Attribute.Y / 2 + 4)) then
                local v1318 = v1317.X * v1317.X + v1317.Z * v1317.Z;

                if not v1315 or v1318 < v1315 then
                    v1316 = v;
                    v1315 = v1318;
                end;
            end;
        end;
    end;

    return v1316;
end;

function u1302.Plan(p1319, p1320, p1321, p1322) -- Line: 3927
    -- upvalues: u1302 (copy)
    local v1323 = u1302.Templates();
    local v1324;

    if v1323 then
        v1324 = u1302.TileAt(p1319, p1322);
    else
        v1324 = v1323;
    end;

    if not v1324 then
        return nil;
    end;

    local v1325 = tonumber(p1320) or 90;
    local v1326 = nil;
    local v1327 = nil;

    for _, child in v1323:GetChildren() do
        local Attribute = child:GetAttribute("Count");

        if Attribute and (not v1326 or math.abs(Attribute - v1325) < v1326) then
            v1326 = math.abs(Attribute - v1325);
            v1327 = child;
        end;
    end;

    if not v1327 then
        return nil;
    end;

    local v1328 = v1324.CFrame:PointToObjectSpace(p1319);
    local Random_new_ret = Random.new(p1321);
    local v1329 = nil;
    local v1330 = nil;
    local v1331 = nil;

    for _, child in v1327:GetChildren() do
        local Attribute = child:GetAttribute("CrackX");
        local Attribute2 = child:GetAttribute("CrackZ");

        if Attribute and Attribute2 then
            local v1332 = child;

            for _, v in { false, true } do
                local v1333;

                if v then
                    v1333 = -Attribute or Attribute;
                else
                    v1333 = Attribute;
                end;

                local v1334;

                if v then
                    v1334 = -Attribute2 or Attribute2;
                else
                    v1334 = Attribute2;
                end;

                local v1335 = (v1328.X - v1333) ^ 2 + (v1328.Z - v1334) ^ 2 + Random_new_ret:NextNumber() * 0.001;

                if not v1329 or v1335 < v1329 then
                    v1331 = v;
                    v1330 = v1332;
                    v1329 = v1335;
                end;
            end;
        end;
    end;

    return v1330 and {
        Tile = v1324,
        Set = v1327.Name,
        Template = v1330.Name,
        Turn = v1331,
        Seed = p1321
    } or nil;
end;

local function grid(p1336, p1337, p1338) -- Line: 3965
    -- upvalues: isTile (copy)
    local v1339 = {};

    for _, child in p1336.Parent:GetChildren() do
        if isTile(child, p1337) then
            local v1340 = p1336.CFrame:PointToObjectSpace(child.Position);
            local math_round_ret = math.round(v1340.X / p1338.X);
            local math_round_ret2 = math.round(v1340.Z / p1338.Z);

            if math.abs(v1340.Y) < 0.5 and (math.abs(v1340.X - math_round_ret * p1338.X) < 0.5 and math.abs(v1340.Z - math_round_ret2 * p1338.Z) < 0.5) then
                v1339[math_round_ret * 1000 + math_round_ret2] = child;
            end;
        end;
    end;

    return v1339;
end;

local function pose(p1341, p1342, p1343, p1344, p1345, p1346, p1347) -- Line: 3979
    -- upvalues: u1302 (copy)
    local v1348 = u1302;
    local v1349 = p1343 - p1342;
    local v1350 = (p1342 + p1343) / 2;
    local Y = p1343.Y;
    local X = v1350.X;
    local v1351 = Y - math.min(Y - v1350.Y, v1348.PivotDepth);
    local Vector3_new_ret = Vector3.new(X, v1351, v1350.Z);
    local Vector3_new_ret2 = Vector3.new(Vector3_new_ret.X - p1344.X, 0, Vector3_new_ret.Z - p1344.Z);
    local Magnitude = Vector3_new_ret2.Magnitude;
    local v1352 = Magnitude > 0.0001 and (Vector3_new_ret2 / Magnitude or Vector3.new(1, 0, 0)) or Vector3.new(1, 0, 0);
    local v1353 = v1352:Cross(Vector3.new(0, 1, 0));
    local v1354 = math.abs(v1352.X) * v1349.X / 2 + math.abs(v1352.Z) * v1349.Z / 2;
    local v1355 = math.abs(v1353.X) * v1349.X / 2 + math.abs(v1353.Z) * v1349.Z / 2;
    local v1356 = Magnitude / p1345;
    local v1357 = p1347 * v1348.Sink;
    local v1358, v1359, v1360;

    if v1356 < v1348.Crater then
        local v1361 = 1 - v1356 / v1348.Crater;
        v1358 = -v1357 * (v1348.EdgeSink + (1 - v1348.EdgeSink) * v1361 ^ 1.3) * (0.7 + 0.6 * p1341:NextNumber()) * p1346;
        v1359 = (v1348.EdgeTip + (v1348.HitTip - v1348.EdgeTip) * v1361) * (0.5 + p1341:NextNumber()) * p1346;
        v1360 = (p1341:NextNumber() - 0.5) * v1348.CraterTwist * p1346;
    elseif v1356 < v1348.Rim then
        local v1362 = 1 - (v1356 - v1348.Crater) / (v1348.Rim - v1348.Crater);
        local v1363 = v1357 * v1348.RimLift * v1362 * (0.5 + p1341:NextNumber()) * p1346;
        v1358 = math.min(v1363, v1348.RimLiftMax);
        v1359 = -v1348.RimTip * v1362 * (0.4 + p1341:NextNumber()) * p1346;
        v1360 = (p1341:NextNumber() - 0.5) * v1348.RimTwist * v1362 * p1346;
    else
        local v1364 = v1348.HairRise / math.max(v1354, 0.1);
        local math_min_ret = math.min(1, v1364);
        local math_asin_ret = math.asin(math_min_ret);
        local math_deg_ret = math.deg(math_asin_ret);
        local v1365 = (p1341:NextNumber() - 0.5) * v1348.HairTip;
        v1359 = math.clamp(v1365, -math_deg_ret, math_deg_ret);
        local HairSink = v1348.HairSink;
        local math_rad_ret = math.rad(v1359);
        local math_sin_ret = math.sin(math_rad_ret);
        local v1366 = -(HairSink + v1354 * math.abs(math_sin_ret) + v1357 * v1348.HairLift * 0.5 * p1341:NextNumber());
        v1358 = math.max(v1366, -v1348.HairDeep);
        v1360 = 0;
    end;

    local v1367 = p1345 * v1348.Crater / math.max(v1354, v1355, 0.1);
    local v1368 = v1358 * math.min(1, v1367);
    local math_clamp_ret = math.clamp(v1368, -p1347 * v1348.MostSink, p1347 * v1348.MostLift);
    local math_min_ret = math.min(p1347 * v1348.MostLift, v1348.MostEndRise);
    local v1369 = math_min_ret / math.max(v1354, 0.1);
    local math_min_ret2 = math.min(1, v1369);
    local math_asin_ret = math.asin(math_min_ret2);
    local math_deg_ret = math.deg(math_asin_ret);
    local v1370 = math_min_ret / math.max(v1355, 0.1);
    local math_min_ret3 = math.min(1, v1370);
    local math_asin_ret2 = math.asin(math_min_ret3);
    local math_deg_ret2 = math.deg(math_asin_ret2);
    local math_clamp_ret2 = math.clamp(v1359, -math_deg_ret, math_deg_ret);
    local math_clamp_ret3 = math.clamp(v1360, -math_deg_ret2, math_deg_ret2);
    local v1371 = CFrame.fromAxisAngle(v1353, (math.rad(math_clamp_ret2))) * CFrame.fromAxisAngle(v1352, (math.rad(math_clamp_ret3)));
    local v1372 = v1371:VectorToWorldSpace(Vector3.new(0, 1, 0)):Dot(Vector3.new(0, 1, 0));
    local math_clamp_ret4 = math.clamp(v1372, -1, 1);
    local math_acos_ret = math.acos(math_clamp_ret4);
    local math_deg_ret3 = math.deg(math_acos_ret);

    if v1348.MostTilt < math_deg_ret3 then
        v1371 = CFrame.identity:Lerp(v1371, v1348.MostTilt / math_deg_ret3);
    end;

    return CFrame.new(Vector3_new_ret + Vector3.new(0, 1, 0) * math_clamp_ret) * v1371 * CFrame.new(-Vector3_new_ret);
end;

local GeometryService = game:GetService("GeometryService");
local u1373 = {};
local u1374 = {};

function u1302.Warm(p1375) -- Line: 4030
    -- upvalues: u1374 (copy), u1302 (copy), GeometryService (copy), u1373 (copy)
    local v1376 = u1374[p1375];

    if v1376 == true then
        return;
    end;

    if v1376 then
        while u1374[p1375] ~= true do
            task.wait();
        end;

        return;
    end;

    u1374[p1375] = "busy";
    local v1377 = u1302.Templates();
    local Attribute = p1375:GetAttribute("Seeds");

    if not v1377 or type(Attribute) ~= "string" then
        u1374[p1375] = true;

        return;
    end;

    local Attribute2 = v1377:GetAttribute("Tile");
    local Attribute3 = v1377:GetAttribute("Step");
    local CFrame_new_ret3 = CFrame.new(0, -5000, 0);
    local v1378 = {};

    for i, v in Attribute:gmatch("([^,;]+),([^;]+)") do
        local v1379 = tonumber(i);
        local v1380 = -Attribute2.Y / 2;
        local v1381 = tonumber(v);
        local v1382 = CFrame_new_ret3 * Vector3.new(v1379, v1380, v1381);
        table.insert(v1378, v1382);
    end;

    local v1383 = {};

    for _, child in p1375:GetChildren() do
        local Attribute4 = child:GetAttribute("SX");
        local Attribute5 = child:GetAttribute("SZ");
        local Attribute6 = child:GetAttribute("Cell");

        if Attribute4 and (Attribute5 and Attribute6) then
            local v1384 = Attribute4 * 1000 + Attribute5;
            local v1385 = v1383[v1384];

            if not v1385 then
                v1385 = {
                    sx = Attribute4,
                    sz = Attribute5,
                    cells = {}
                };
                v1383[v1384] = v1385;
            end;

            v1385.cells[Attribute6] = child;
        end;
    end;

    for _, v in v1383 do
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.Size = Attribute2;
        Part.CFrame = CFrame_new_ret3 * CFrame.new(v.sx * Attribute3.X, -Attribute2.Y / 2, v.sz * Attribute3.Z);
        local success, result = pcall(GeometryService.FragmentAsync, GeometryService, Part, v1378, {
            RenderFidelity = Enum.RenderFidelity.Precise,
            CollisionFidelity = Enum.CollisionFidelity.Hull
        });

        if success then
            local v1386 = v;

            for _, v2 in result do
                local v1387 = v1386.cells[v2.Index];
                local Instance2 = v2.Instance;

                if v1387 then
                    Instance2.Name = "Piece";
                    Instance2.Anchored = true;
                    Instance2.CanTouch = false;
                    Instance2.Archivable = true;
                    Instance2.CFrame = CFrame_new_ret3:ToObjectSpace(Instance2.CFrame);
                    u1373[v1387] = Instance2;
                else
                    Instance2:Destroy();
                end;
            end;
        end;

        Part:Destroy();
    end;

    u1374[p1375] = true;
end;

function u1302.WarmAll() -- Line: 4094
    -- upvalues: u1302 (copy)
    local v1388 = u1302.Templates();

    if not v1388 then
        return;
    end;

    for _, child in v1388:GetChildren() do
        for _, child2 in child:GetChildren() do
            u1302.Warm(child2);
        end;
    end;
end;

function u1302.Build(p1389, p1390, p1391, p1392) -- Line: 4106
    -- upvalues: u1302 (copy), grid (copy), pose (copy), u1373 (copy)
    local v1393 = u1302.Templates();
    local v1394;

    if v1393 then
        v1394 = v1393:FindFirstChild(p1389.Set);
    else
        v1394 = v1393;
    end;

    if v1394 then
        v1394 = v1394:FindFirstChild(p1389.Template);
    end;

    local Tile = p1389.Tile;

    if not (v1394 and (typeof(Tile) == "Instance" and Tile.Parent)) then
        return nil;
    end;

    local Attribute = v1393:GetAttribute("Tile");
    local Attribute2 = v1393:GetAttribute("Step");
    local Attribute3 = v1393:GetAttribute("Reach");
    local v1395 = grid(Tile, Attribute, Attribute2);
    local v1396 = Tile.CFrame * CFrame.new(0, Tile.Size.Y / 2, 0);

    if p1389.Turn then
        v1396 = v1396 * CFrame.Angles(0, 3.141592653589793, 0);
    end;

    local Attribute4 = v1394:GetAttribute("CrackX");
    local Vector3_new_ret = Vector3.new(Attribute4, 0, v1394:GetAttribute("CrackZ"));
    local v1397 = {};

    for _, child in v1394:GetChildren() do
        local v1398 = child:GetAttribute("Cell") or 0;
        local v1399 = child.ExtentsSize / 2;
        local Position = child.ExtentsCFrame.Position;
        local v1400 = v1397[v1398];

        if v1400 then
            v1400.lo = v1400.lo:Min(Position - v1399);
            v1400.hi = v1400.hi:Max(Position + v1399);
            table.insert(v1400.list, child);
        else
            v1397[v1398] = {
                lo = Position - v1399,
                hi = Position + v1399,
                list = { child }
            };
        end;
    end;

    local v1401 = tonumber(p1391) or u1302.Power;
    local v1402 = tonumber(p1392) or u1302.Depth;
    local v1403 = {
        Pieces = {},
        Tiles = {}
    };

    for i, v in v1397 do
        local v1404 = pose(Random.new((p1389.Seed or 0) + i * 7919), v.lo, v.hi, Vector3_new_ret, Attribute3, v1401, v1402);

        for _, v2 in v.list do
            local Attribute5 = v2:GetAttribute("SX");
            local Attribute6 = v2:GetAttribute("SZ");

            if p1389.Turn then
                Attribute5 = -Attribute5;
                Attribute6 = -Attribute6;
            end;

            local v1405 = v1395[Attribute5 * 1000 + Attribute6];

            if v1405 then
                local v1406 = (u1373[v2] or v2):Clone();
                v1406.Material = v1405.Material;
                v1406.MaterialVariant = v1405.MaterialVariant;
                v1406.Color = v1405.Color;
                v1406.Reflectance = v1405.Reflectance;
                v1406.CastShadow = v1405.CastShadow;
                v1406.CollisionGroup = v1405.CollisionGroup;
                local v1407 = v1396 * v2.CFrame;
                v1406.CFrame = v1407;
                v1406.Parent = p1390;
                table.insert(v1403.Pieces, {
                    part = v1406,
                    rest = v1407,
                    goal = v1396 * v1404 * v2.CFrame,
                    tile = v1405
                });
                v1403.Tiles[v1405] = true;
            end;
        end;
    end;

    return v1403;
end;

u1.TileShatter = u1302;
u1.IsServer = RunService:IsServer();

return u1;