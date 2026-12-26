-- ModuleScript: Client
-- Path: ReplicatedStorage/Destruction/Client

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local CollectionService = game:GetService("CollectionService");
local ContentProvider = game:GetService("ContentProvider");
local SoundService = game:GetService("SoundService");
local script_Parent = script.Parent;
local u1 = require(script_Parent);
local Net = require(script_Parent.Net);
local Toss = require(script_Parent:WaitForChild("Toss"));
local Shatter = require(script_Parent.Shatter);
local Event = script_Parent:WaitForChild("Event");
local Physics = script_Parent:WaitForChild("Physics");
local u2 = {
    Unbound = 0,
    EarlyLife = 0.5,
    EarlyMax = 256,
    SteerGain = 12,
    SteerShare = 0.5,
    SteerMax = 40,
    SteerSlack = 0.15,
    SteerSpin = 8,
    SteerSpinMax = 12,
    SteerTurnSlack = 0.2,
    SnapDistance = 8,
    MatchReach = 1.5,
    NearReach = 5,
    NearLag = 0.15,
    SoftEnter = 3,
    SoftLeave = 5,
    PredictEvery = 0.05,
    PredictSpeed = 1.5,
    PredictLead = 0.1,
    PredictReach = 4,
    PredictCluster = 3,
    PredictHold = 0.75,
    PlowSide = 0.8,
    ClusterEvery = 0.2,
    PlowReach = 1.5,
    PlowMax = 70,
    PlowKick = 30,
    PlowMargin = 12,
    RushLead = 0.15,
    DashGhostWidth = 7,
    DashGhostLead = 0.15,
    DashGhostReach = 6,
    DashGhostNear = 8,
    DashGhostMax = 12,
    GhostDistance = 0.5,
    GhostHold = 0.5,
    GhostNear = 1.2,
    PassHalf = 2,
    PassLow = 2.75,
    PassTop = 2.5,
    PassLead = 0.035,
    PassGap = 0.25,
    PassRestore = 1.5,
    SupportShow = 6,
    FallLateSlack = 0.1,
    FallCatchUp = 1.5,
    FallBudget = 0.006,
    FallBudgetFast = 0.002,
    FallFastGap = 0.0165,
    FallSlowFrames = 3,
    FallPuffEvery = 0.035,
    FallSmokeVolume = 600,
    FallPuffRepeat = 0.25,
    FallPuffSpread = 0.7,
    FallSmokeLinger = 12,
    FallAirEvery = 0.025,
    FallCrushPad = 12,
    FallCrushHold = 0.3,
    FallCrushDust = 1.5,
    FallDustTier = {
        HIGH = 1,
        MID = 0.7,
        LOW = 0.45,
        POTATO = 0.25
    },
    FallOthers = 3,
    FallDust = Color3.fromRGB(205, 200, 190),
    FallDustShare = 0.3,
    FallSmokeScale = 0.5,
    FallThinPuffMax = 4,
    FallDustMats = {
        Metal = 0.15,
        DiamondPlate = 0.15,
        CorrodedMetal = 0.2,
        Foil = 0.1,
        Glass = 0.1,
        Neon = 0,
        ForceField = 0,
        Plastic = 0.35,
        SmoothPlastic = 0.35,
        Wood = 0.5,
        WoodPlanks = 0.5,
        Fabric = 0.3
    },
    FallShake = 0.09,
    FallShakeMax = 5,
    FallShakeRange = 260,
    FallRumbleLow = 0.3,
    FallRumbleHigh = 1.2,
    FallRiderPad = 4,
    SoftReach = 6,
    SoftTime = 0.08,
    SoftSpeed = 25,
    PushGrace = 0.6,
    PushEvery = 0.06666666666666667,
    EaseTime = 0.1,
    EasePerStud = 0.1,
    EaseMax = 0.4,
    ChunkTimeout = 6,
    LoadEvery = 1,
    LoadGuess = 0.002,
    LoadBlend = 0.3,
    DustLife = 2.5,
    DustFade = 0.35,
    MaxDust = 40,
    AngularLimit = 8,
    RenderDistance = 400,
    FrameBudget = 0.008,
    LiveWaitMax = 30,
    LiveWaitStep = 0.5,
    CullCell = 64,
    CullBudget = 0.001,
    CullAssertStep = 48,
    CullMove = 48,
    CullPassMax = 3,
    CullNear = 3,
    CullShare = 0.08,
    CutBudget = 0.004,
    BurnHot = Color3.fromRGB(255, 150, 45),
    BurnWarm = Color3.fromRGB(235, 55, 20),
    BurnEmber = Color3.fromRGB(110, 22, 8),
    BurnChar = Color3.fromRGB(28, 24, 22),
    BurnCharShare = 0.8,
    BurnJitter = 0.35,
    BurnHold = 4,
    BurnHoldHeat = 3,
    BurnHoldJitter = 1.5,
    BurnCool = 3,
    BurnSettle = 2,
    BurnLights = 4,
    BurnLightSpacing = 40,
    MaxBurnLights = 16,
    BurnLightRange = 28,
    BurnLightBrightness = 3,
    BurnIgnite = 120,
    BurnSpread = 6,
    BurnSteps = 8,
    BurnSettleSteps = 4,
    SoundRanks = {
        Single = 1,
        Light = 2,
        Medium = 3,
        Heavy = 4
    },
    SoundVolume = {
        Single = 0.5,
        Light = 0.8,
        Medium = 1,
        Heavy = 1.5
    },
    SoundNear = {
        Single = 8,
        Light = 10,
        Medium = 18,
        Heavy = 32
    },
    SoundFar = {
        Single = 150,
        Light = 250,
        Medium = 450,
        Heavy = 900
    },
    SoundSingleSpan = 4,
    SoundMediumSpan = 14,
    SoundHeavySpan = 32,
    SoundKnock = 0.75,
    SoundKnockMany = 8,
    SoundLandMin = 30,
    SoundLandMedium = 250,
    SoundLandHeavy = 1200,
    SoundLandEvery = 0.35,
    SoundFallVolume = 5000,
    SoundFallEvery = 0.9,
    SoundFallShare = 0.5,
    GroanLead = 0.6,
    GroanPitch = 0.45,
    GroanVolume = 1.3,
    GroanFade = 1.2,
    SoundHold = 0.06,
    SoundMerge = 16,
    SoundSpot = 10,
    SoundSpotGap = 0.15,
    SoundPitch = 0.06,
    SoundMax = 16,
    SoundSpare = 4,
    SoundVariety = 3,
    SoundBlockLong = 1.3,
    SoundBlockThin = 0.5,
    SoundLife = 6,
    SoundMaterial = "Concrete",
    SoundMaterials = {
        Concrete = "Concrete",
        Brick = "Concrete",
        Cobblestone = "Concrete",
        Pavement = "Concrete",
        Asphalt = "Concrete",
        Plaster = "Concrete",
        Slate = "Rock",
        Rock = "Rock",
        Basalt = "Rock",
        Granite = "Rock",
        Limestone = "Rock",
        Sandstone = "Rock",
        Marble = "Rock",
        Pebble = "Rock",
        CrackedLava = "Rock",
        Salt = "Rock",
        Glacier = "Rock",
        Wood = "Wood",
        WoodPlanks = "Wood",
        RoofShingles = "Wood",
        Cardboard = "Wood",
        Metal = "Metal",
        CorrodedMetal = "Metal",
        DiamondPlate = "Metal",
        Foil = "Metal",
        Grass = "Dirt",
        Ground = "Dirt",
        Mud = "Dirt",
        Sand = "Dirt",
        Snow = "Dirt",
        LeafyGrass = "Cactus",
        Plastic = "Plastic",
        SmoothPlastic = "Plastic",
        Rubber = "Plastic",
        Leather = "Plastic",
        Fabric = "Plastic",
        Carpet = "Plastic",
        ForceField = "Plastic",
        Glass = "Pottery",
        Ice = "Pottery",
        Neon = "Pottery",
        CeramicTiles = "Pottery",
        ClayRoofTiles = "Pottery"
    },
    SoundFallback = {
        Pottery = "Concrete",
        Plastic = "Concrete",
        Cactus = "Wood",
        Dirt = "Rock",
        Rock = "Concrete",
        Metal = "Concrete",
        Wood = "Concrete"
    },
    SinkEvery = 0.15,
    SinkGrace = 4,
    SinkMax = 8,
    SinkEase = 0.12,
    SinkSpread = 0.7,
    SinkMin = 0.08,
    SinkLife = 12,
    SinkReach = 1.5,
    SinkBudget = 0.0006,
    SinkJoin = 1.42,
    SinkAreas = 32,
    FocusEvery = 0.5,
    FocusGap = 150,
    FocusJump = 250,
    FocusMin = 0.25,
    CatchBurst = 0.006,
    CatchBudget = 0.0015,
    CatchUrgent = 350,
    CatchEvery = 0.25,
    ShadowWatch = 3,
    WatchEvery = 0.1,
    WatchBudget = 0.0005
};
local u3 = false;
local u4 = false;
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = {};
local u9 = {};
local u10 = {};
local u11 = 0;
local u12 = 0;
local u13 = 0;
local u14 = 0;
local u15 = 0;
local u16 = 0;
local u17 = {};
local u18 = {};
local u19 = 0;
local u20 = (-1 / 0);
local u21 = {};
local u22 = 0;
local u23 = 0;
local u24 = 0;
local u25 = -1;
local u26 = 0;
local u27 = {};
local u28 = false;
local u29 = nil;
local u30 = nil;
local u31 = nil;
local u32 = {};
local u33 = false;
local u34 = 0;
local u35 = nil;
local u36 = {
    At = (-1 / 0),
    Cam = Vector3.new(0, 0, 0)
};
local u37 = {
    At = 0,
    Cuts = 0,
    Cost = 0,
    Ema = u2.LoadGuess
};
local u38 = {
    WatchAt = 1,
    WatchNext = 0,
    ShadowAt = 1,
    Resets = 0,
    Spent = 0,
    TickAt = (-1 / 0),
    Guard = setmetatable({}, {
        __mode = "k"
    }),
    List = {},
    ById = {},
    Of = {},
    Pose = {},
    Watch = {},
    WatchList = {},
    ShadowQ = {},
    K = {},
    Names = { "CatchBurst", "CatchBudget", "CatchUrgent", "CatchEvery", "ShadowWatch", "WatchEvery", "WatchBudget" },
    Stat = {
        Catches = 0,
        CatchRows = 0,
        Routed = 0,
        Merges = 0,
        LateApplied = 0,
        CatchMs = 0,
        ShadowIds = 0,
        ShadowShown = 0
    }
};
local u39 = false;
local u40 = 0;

local function kitComplete() -- Line: 239
    -- upvalues: u39 (ref), ReplicatedStorage (copy), u40 (ref)
    if u39 then
        return true;
    end;

    local VoxelFloorKit = ReplicatedStorage:FindFirstChild("VoxelFloorKit");

    if not VoxelFloorKit or os.clock() < u40 then
        return false;
    end;

    u40 = os.clock() + 0.5;
    local Attribute = VoxelFloorKit:GetAttribute("Parts");
    local v41 = 0;

    if Attribute then
        for _, descendant in VoxelFloorKit:GetDescendants() do
            if descendant:IsA("BasePart") then
                v41 = v41 + 1;
            end;
        end;
    end;

    u39 = not Attribute or Attribute <= v41;

    return u39;
end;

local function floorWant() -- Line: 261
    -- upvalues: kitComplete (copy)
    local Map = workspace:FindFirstChild("Map");
    local v42;

    if Map == nil then
        v42 = false;
    else
        v42 = Map:GetAttribute("VoxelFloorOn") == true;
    end;

    local v43;

    if v42 then
        v43 = kitComplete();
    else
        v43 = v42;
    end;

    return v43, Map, v42;
end;

local function floorStale() -- Line: 267
    -- upvalues: kitComplete (copy), u33 (ref), u29 (ref), u31 (ref)
    local Map = workspace:FindFirstChild("Map");
    local v44;

    if Map == nil then
        v44 = false;
    else
        v44 = Map:GetAttribute("VoxelFloorOn") == true;
    end;

    if v44 then
        v44 = kitComplete();
    end;

    local v45 = u33;

    if not v45 then
        if v44 == (u29 ~= nil) then
            if u29 == nil then
                v45 = false;
            else
                v45 = u31 ~= Map;
            end;
        else
            v45 = true;
        end;
    end;

    return v45;
end;

local function guardFloor() -- Line: 272
    -- upvalues: kitComplete (copy), u29 (ref), u35 (ref), CollectionService (copy)
    local Map = workspace:FindFirstChild("Map");
    local v46;

    if Map == nil then
        v46 = false;
    else
        v46 = Map:GetAttribute("VoxelFloorOn") == true;
    end;

    if v46 then
        kitComplete();
    end;

    if not v46 or (u29 or u35 and (u35:IsDescendantOf(Map) and u35.CanCollide)) then
        return;
    end;

    for _, v in CollectionService:GetTagged("VoxelFloorHide") do
        if v:IsA("BasePart") and v:IsDescendantOf(Map) then
            u35 = v;

            if not v.CanCollide then
                v.CanCollide = true;
                v.CanQuery = true;
                v.CanTouch = true;
            end;
        end;
    end;
end;

local function floorOff() -- Line: 289
    -- upvalues: u29 (ref), u1 (copy), u30 (ref), u32 (copy), u31 (ref)
    if u29 then
        u1.RemoveLive(u29);
        u29 = nil;
    end;

    if u30 then
        u30:Destroy();
        u30 = nil;
    end;

    for i, v in u32 do
        if i.Parent then
            i.Transparency = v;
            i.CanCollide = true;
            i.CanQuery = true;
            i.CanTouch = true;
        end;
    end;

    table.clear(u32);
    u31 = nil;
end;

local function syncFloor() -- Line: 310
    -- upvalues: u33 (ref), kitComplete (copy), u29 (ref), u31 (ref), floorOff (copy), u34 (ref), guardFloor (copy), Shatter (copy), u30 (ref), ReplicatedStorage (copy), u1 (copy), CollectionService (copy), u32 (copy)
    if u33 then
        return;
    end;

    local Map = workspace:FindFirstChild("Map");
    local v47;

    if Map == nil then
        v47 = false;
    else
        v47 = Map:GetAttribute("VoxelFloorOn") == true;
    end;

    if v47 then
        v47 = kitComplete();
    end;

    if u29 and (not v47 or u31 ~= Map) then
        floorOff();
    end;

    if not (v47 and (not u29 and os.clock() >= u34)) then
        return;
    end;

    u33 = true;
    guardFloor();
    local success, result = pcall(function() -- Line: 323
        -- upvalues: Shatter (ref), u30 (ref), ReplicatedStorage (ref), u1 (ref), Map (copy), u29 (ref), u31 (ref), CollectionService (ref), u32 (ref)
        if Shatter.HealAll then
            Shatter.HealAll();
        end;

        u30 = ReplicatedStorage.VoxelFloorKit:Clone();
        u30.Name = "VoxelFloorLocal";
        local Folder = Instance.new("Folder");
        Folder.Name = u1.LiveHolder;
        Folder.Parent = u30;
        u30.Parent = Map;
        u29 = u1.AddLive(u30, Folder, false);
        u31 = Map;

        for _, v in CollectionService:GetTagged("VoxelFloorHide") do
            if v:IsA("BasePart") and (v:IsDescendantOf(Map) and (v ~= u30 and not v:IsDescendantOf(u30))) then
                u32[v] = v.Transparency;
                v.Transparency = 1;
                v.CanCollide = false;
                v.CanQuery = false;
                v.CanTouch = false;
            end;
        end;
    end);
    u33 = false;

    if not success then
        warn("VoxelFloor: " .. tostring(result));
        floorOff();
        u34 = os.clock() + 5;
    end;
end;

local function onScreen(p48) -- Line: 353
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return false;
    end;

    local _, v49 = workspace_CurrentCamera:WorldToViewportPoint(p48);

    return v49;
end;

local function isFloor(p50) -- Line: 362
    -- upvalues: u1 (copy)
    local v51 = u1.splitPartsToSourcePart[p50];

    return v51 and v51:GetAttribute("Floor") or p50:GetAttribute("Floor");
end;

local function findNear(p52, p53, p54) -- Line: 367
    -- upvalues: Net (copy), u1 (copy), u2 (copy)
    local v55 = (1 / 0);
    local v56 = nil;

    for _, v in p53 do
        if v and (v.OwnedPart and (not p54[v] and Net.hash(u1.cacheKeyForPart(v.OwnedPart)) == p52.KeyHash)) then
            local Magnitude = (v.CFrame.Position - p52.Position).Magnitude;

            if Magnitude < v55 and Magnitude < u2.MatchReach then
                v56 = v;
                v55 = Magnitude;
            end;
        end;
    end;

    return v56;
end;

local u57 = 0;

local function burnLight(p58, p59) -- Line: 382
    -- upvalues: u57 (ref), u2 (copy), TweenService (copy)
    if u57 >= u2.MaxBurnLights then
        return;
    end;

    u57 = u57 + 1;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "BurnLight";
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p58;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = u2.BurnWarm;
    PointLight.Range = u2.BurnLightRange;
    PointLight.Brightness = u2.BurnLightBrightness;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, TweenInfo.new(u2.BurnCool, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, p59), {
        Brightness = 0
    }):Play();
    task.delay(p59 + u2.BurnCool, function() -- Line: 398
        -- upvalues: Attachment (copy), u57 (ref)
        Attachment:Destroy();
        u57 = u57 - 1;
    end);
end;

local u60 = {};
local u61 = {};
local u62 = 1;

local function burnRim(p63, p64) -- Line: 406
    -- upvalues: u1 (copy), u2 (copy), u60 (copy), burnLight (copy)
    for _, v in p63 do
        local v65 = v[1];
        local v66 = v[2];
        local v67 = u1.burnt[v65];
        local v68 = { v67 and v67[1] or v65.Color, v67 and v67[2] or v65.Material };
        u1.burnt[v65] = v68;
        v68.part = v65;
        v68.char = v68[1]:Lerp(u2.BurnChar, u2.BurnCharShare);

        if p64 then
            v65.Material = v68[2];
            v65.Color = v68.char;
        else
            v68.heat = v66;
            table.insert(u60, v68);
        end;
    end;

    if p64 or #p63 == 0 then
        return;
    end;

    local table_clone_ret = table.clone(p63);
    table.sort(table_clone_ret, function(p69, p70) -- Line: 426
        return p69[2] > p70[2];
    end);
    local v71 = {};

    for _, v in table_clone_ret do
        if #v71 >= u2.BurnLights then
            break;
        end;

        local Position = v[1].Position;
        local v72 = true;

        for _, v2 in v71 do
            if (v2 - Position).Magnitude < u2.BurnLightSpacing then
                v72 = false;
                break;
            end;
        end;

        if v72 then
            table.insert(v71, Position);
            burnLight(Position, u2.BurnHold + u2.BurnHoldHeat * 0.5);
        end;
    end;
end;

local function burnStep(p73) -- Line: 449
    -- upvalues: u60 (copy), u2 (copy), u1 (copy), u61 (copy), u62 (ref)
    for i = 1, math.min(#u60, u2.BurnIgnite) do
        local table_remove_ret = table.remove(u60);
        local part = table_remove_ret.part;
        local v74;

        if u1.burnt[part] == table_remove_ret then
            local v75 = table_remove_ret.heat + (math.random() - 0.5) * u2.BurnJitter;
            local math_clamp_ret = math.clamp(v75, 0, 1);
            table_remove_ret.hot = u2.BurnWarm:Lerp(u2.BurnHot, math_clamp_ret);
            part.Material = Enum.Material.Neon;
            part.Color = table_remove_ret.hot;
            table_remove_ret.t0 = p73;
            table_remove_ret.hold = u2.BurnHold + u2.BurnHoldHeat * table_remove_ret.heat + math.random() * u2.BurnHoldJitter;
            table_remove_ret.step = 0;
            table.insert(u61, table_remove_ret);
            v74 = i;
        else
            v74 = i;
        end;
    end;

    local v76 = #u61;

    if v76 == 0 then
        return;
    end;

    local BurnSteps = u2.BurnSteps;
    local BurnSettleSteps = u2.BurnSettleSteps;
    local math_ceil_ret = math.ceil(v76 / u2.BurnSpread);

    for i = 1, math.max(1, math_ceil_ret) do
        if u62 > #u61 then
            u62 = 1;
        end;

        local v77 = u61[u62];

        if not v77 then
            break;
        end;

        local part = v77.part;
        local v78 = u1.burnt[part] ~= v77;

        if not v78 then
            local v79 = p73 - v77.t0 - v77.hold;

            if v79 > 0 then
                if v79 < u2.BurnCool then
                    local v80 = math.floor(v79 / u2.BurnCool * BurnSteps) + 1;

                    if v80 ~= v77.step then
                        v77.step = v80;
                        local v81 = v80 / BurnSteps;
                        part.Color = v77.hot:Lerp(u2.BurnEmber, v81 * v81);
                    end;
                else
                    local v82 = math.floor((v79 - u2.BurnCool) / u2.BurnSettle * BurnSettleSteps) + 1;
                    local math_min_ret = math.min(BurnSettleSteps, v82);
                    local v83 = BurnSteps + math_min_ret;

                    if v83 ~= v77.step then
                        if v77.step <= BurnSteps then
                            part.Material = v77[2];
                        end;

                        v77.step = v83;
                        local v84 = 1 - math_min_ret / BurnSettleSteps;
                        part.Color = u2.BurnEmber:Lerp(v77.char, 1 - v84 * v84);
                    end;

                    v78 = BurnSettleSteps <= math_min_ret;
                end;
            end;
        end;

        local v85;

        if v78 then
            u61[u62] = u61[#u61];
            u61[#u61] = nil;
            v85 = i;
        else
            u62 = u62 + 1;
            v85 = i;
        end;
    end;
end;

local function launchImpulse(p86, p87, p88) -- Line: 513
    -- upvalues: u1 (copy)
    local Impulse = p86.Impulse;

    if p86.Radial then
        local v89 = (p87.CFrame.Position - p86.CFrame.Position) * Vector3.new(1, 0, 1);
        Impulse = ((v89.Magnitude > 0.05 and v89.Unit * 0.8 or Vector3.new(0, 0, 0)) + Vector3.new(0, 1, 0)).Unit * Impulse.Magnitude;
    end;

    local v90 = u1.splitPartsToSourcePart[p88];

    if v90 and v90:GetAttribute("Floor") or p88:GetAttribute("Floor") then
        Impulse = Impulse / 5;
    end;

    return Impulse;
end;

local function chunkPart(p91) -- Line: 525
    -- upvalues: u1 (copy)
    local OwnedPart = p91.OwnedPart;

    if OwnedPart and u1.chunks[OwnedPart] == p91 then
        return OwnedPart;
    end;

    return nil;
end;

local u92 = nil;
local u93 = u1.HideCFrame.Y * 0.5;

local function farFrom(p94) -- Line: 536
    -- upvalues: u93 (copy), u2 (copy)
    if u93 < p94.Y then
        return true;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return false;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;

    if u2.RideEye then
        local v95 = u2.RideEye(Position, p94);

        if v95 ~= Position then
            return (v95 - p94).Magnitude > u2.RenderDistance;
        end;
    end;

    local v96;

    if (Position - p94).Magnitude > u2.RenderDistance then
        local workspace_CurrentCamera2 = workspace.CurrentCamera;
        local v97;

        if workspace_CurrentCamera2 then
            local v98;
            v98, v97 = workspace_CurrentCamera2:WorldToViewportPoint(p94);
        else
            v97 = false;
        end;

        v96 = not v97;
    else
        v96 = false;
    end;

    return v96;
end;

local function track(p99) -- Line: 560
    -- upvalues: u6 (copy)
    if not p99.Moving then
        p99.Moving = true;
        table.insert(u6, p99);
    end;
end;

local u100 = {};
local u101 = {};
local u102 = {};
local u103 = {};
local u104 = 0;
local u105 = 0;
local u106 = {};
local u107 = 0;
local u108 = 0;
local u109 = nil;
local u110 = false;
local u111 = 1;
local u112 = -1;
local u113 = 0;
local u114 = 0;
local u115 = nil;
local u116 = 0;
local u117 = 0;
local u118 = -1;

local function smokeDrop(p119) -- Line: 580
    -- upvalues: u106 (copy), u2 (copy)
    for i, v in u106 do
        if not p119 or p119 - v.At > u2.FallSmokeLinger then
            v.Mount:Destroy();
            u106[i] = nil;
        end;
    end;
end;

local function smokeEmit(p120, p121, p122, p123, p124, p125) -- Line: 589
    -- upvalues: script_Parent (copy), u112 (ref), Players (copy), u111 (ref), u2 (copy), u106 (copy)
    local CollapseSmoke = script_Parent:FindFirstChild("CollapseSmoke");

    if not CollapseSmoke then
        return;
    end;

    if p121 - u112 > 1 then
        u112 = p121;
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:GetAttribute("LodTier");
        end;

        u111 = type(LocalPlayer) == "string" and (u2.FallDustTier[string.match(LocalPlayer, "^%a+") or ""] or 1) or 1;
    end;

    local v126 = p122 and (math.floor(p122.R * 31 + 0.5) * 1024 + math.floor(p122.G * 31 + 0.5) * 32 + math.floor(p122.B * 31 + 0.5) or -1) or -1;
    local v127 = u106[v126];

    if not v127 then
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "DestructionCollapseSmoke";

        if p122 then
            p122 = ColorSequence.new(p122);
        end;

        for _, child in CollapseSmoke:GetChildren() do
            if child:IsA("ParticleEmitter") then
                local v128 = child:Clone();
                v128.Enabled = false;

                if p122 then
                    v128.Color = p122;
                end;

                v128.Parent = Attachment;
            end;
        end;

        Attachment.Parent = workspace.Terrain;
        v127 = {
            Mount = Attachment,
            At = p121
        };
        u106[v126] = v127;
    end;

    v127.At = p121;
    local Mount = v127.Mount;
    Mount.WorldPosition = p120;
    local v129 = (p124 or 1) * u111 * u2.FallSmokeScale * (p125 or 1);

    for _, child in Mount:GetChildren() do
        local v130;

        if p123 then
            v130 = child:GetAttribute("AirCount") or 0;
        else
            v130 = child:GetAttribute("EmitCount") or 4;
        end;

        local v131 = v130 * v129;
        local math_floor_ret = math.floor(v131);

        if math.random() < v131 - math_floor_ret then
            math_floor_ret = math_floor_ret + 1;
        end;

        if math_floor_ret > 0 then
            child:Emit(math_floor_ret);
        end;
    end;
end;

local function tintOf(p132) -- Line: 636
    -- upvalues: u2 (copy)
    local Sizes = p132.Sizes;
    local v133 = 0;
    local v134 = 0;
    local v135 = 0;
    local v136 = 0;

    for i, v in p132.Parts do
        if v.Transparency < 0.1 and v.Material ~= Enum.Material.Glass then
            local v137 = Sizes[i];
            local v138 = v137.X * v137.Y + v137.Y * v137.Z + v137.Z * v137.X;
            local Color = v.Color;
            v133 = v133 + Color.R * v138;
            v134 = v134 + Color.G * v138;
            v135 = v135 + Color.B * v138;
            v136 = v136 + v138;
        end;
    end;

    if v136 <= 0 then
        return nil;
    end;

    return Color3.new(v133 / v136, v134 / v136, v135 / v136):Lerp(u2.FallDust, u2.FallDustShare);
end;

local function dustOf(p139) -- Line: 656
    -- upvalues: u2 (copy)
    local FallDustMats = u2.FallDustMats;
    local Sizes = p139.Sizes;
    local v140 = 0;
    local v141 = 0;

    for i, v in p139.Parts do
        if v.Transparency < 0.99 then
            local v142 = Sizes[i];
            local v143 = v142.X * v142.Y + v142.Y * v142.Z + v142.Z * v142.X;
            v140 = v140 + (FallDustMats[v.Material.Name] or 1) * v143;
            v141 = v141 + v143;
        end;
    end;

    return v141 > 0 and v140 / v141 or 1;
end;

local function farBox(p144, p145) -- Line: 671
    -- upvalues: farFrom (copy)
    if not farFrom((p144 + p145) / 2) then
        return false;
    end;

    for i = 0, 7 do
        if not farFrom((Vector3.new(i % 2 == 0 and p144.X or p145.X, i // 2 % 2 == 0 and p144.Y or p145.Y, i // 4 == 0 and p144.Z or p145.Z))) then
            return false;
        end;

        local _ = i;
    end;

    return true;
end;

local u146 = {};
local u147 = {};
local u148 = {};
local u149 = {};
local u150 = nil;
local u151 = nil;

local function soundOf(p152) -- Line: 686
    -- upvalues: u1 (copy), u2 (copy)
    local v153 = u1.burnt[p152];

    return u2.SoundMaterials[(v153 and v153[2] or p152.Material).Name] or u2.SoundMaterial;
end;

local function soundKitOf() -- Line: 692
    -- upvalues: script_Parent (copy), u150 (ref), u149 (copy), u151 (ref), u2 (copy)
    local Sounds = script_Parent:FindFirstChild("Sounds");

    if Sounds ~= u150 then
        for _, v in u149 do
            v:Disconnect();
        end;

        table.clear(u149);
        u150 = Sounds;
        u151 = nil;

        if Sounds then
            local function stale() -- Line: 702
                -- upvalues: u151 (ref)
                u151 = nil;
            end;

            u149[1] = Sounds.DescendantAdded:Connect(stale);
            u149[2] = Sounds.DescendantRemoving:Connect(stale);
        end;
    end;

    if Sounds and not u151 then
        u151 = {};

        for _, child in Sounds:GetChildren() do
            local v154 = {
                All = {},
                By = {}
            };

            for _, child2 in child:GetChildren() do
                if child2:IsA("Sound") then
                    table.insert(v154.All, child2);
                    local Attribute = child2:GetAttribute("Material");

                    if type(Attribute) == "string" then
                        local v155 = v154.By[Attribute];

                        if not v155 then
                            v155 = {};
                            v154.By[Attribute] = v155;
                        end;

                        table.insert(v155, child2);
                    end;
                end;
            end;

            local table_clone_ret = table.clone(v154.By);

            for i, v in table_clone_ret do
                local v156;

                if #v < u2.SoundVariety then
                    v156 = table_clone_ret[u2.SoundFallback[i] or ""];
                else
                    v156 = false;
                end;

                if v156 then
                    local table_clone_ret2 = table.clone(v);
                    table.move(v156, 1, #v156, #table_clone_ret2 + 1, table_clone_ret2);
                    v154.By[i] = table_clone_ret2;
                end;
            end;

            u151[child.Name] = v154;
        end;
    end;

    return u151;
end;

local function soundPick(p157, p158) -- Line: 742
    -- upvalues: soundKitOf (copy), u2 (copy), u148 (copy)
    local v159 = soundKitOf();

    if v159 then
        v159 = v159[p157];
    end;

    if not v159 then
        return nil;
    end;

    local v160 = v159.By[p158];
    local v161 = 0;

    while not (v160 or (not p158 or v161 >= 8)) do
        p158 = u2.SoundFallback[p158];

        if p158 then
            v160 = v159.By[p158];
        else
            v160 = p158;
        end;

        v161 = v161 + 1;
    end;

    local v162 = v160 or v159.All;
    local v163 = #v162;

    if v163 == 0 then
        return nil;
    end;

    local math_random_ret = math.random(v163);

    if v163 > 1 and v162[math_random_ret] == u148[p157] then
        math_random_ret = math_random_ret % v163 + 1;
    end;

    for i = 1, v163 do
        local v164 = v162[math_random_ret];

        if v164.IsLoaded then
            u148[p157] = v164;

            return v164;
        end;

        math_random_ret = math_random_ret % v163 + 1;
        local _ = i;
    end;

    return nil;
end;

local function soundPlay(p165, p166, p167, p168) -- Line: 774
    -- upvalues: soundPick (copy), u2 (copy), u146 (copy), SoundService (copy)
    local v169 = soundPick(p165, p167);

    if v169 then
        if u2.RidePoint then
            p166 = u2.RidePoint(p166);
        end;

        local v170 = u2.SoundRanks[p165] or 1;
        local Medium = u2.SoundRanks.Medium;

        if Medium <= v170 then
            local v171 = 0;
            local v172 = nil;
            local v173 = nil;

            for i, v in u146 do
                if Medium <= v[3] then
                    v171 = v171 + 1;

                    if not v172 or v[4] < v172[4] then
                        v173 = i;
                        v172 = v;
                    end;
                end;
            end;

            if v172 and u2.SoundMax - u2.SoundSpare <= v171 then
                table.remove(u146, v173);
                v172[2]:Destroy();
            end;
        end;

        if #u146 >= u2.SoundMax then
            local v174 = nil;
            local v175 = nil;

            for i, v in u146 do
                if not (v174 and (v[3] >= v174[3] and (v[3] ~= v174[3] or v[4] >= v174[4]))) then
                    v175 = i;
                    v174 = v;
                end;
            end;

            if not v174 or v170 < v174[3] then
                return;
            end;

            table.remove(u146, v175);
            v174[2]:Destroy();
        end;

        local Attachment = Instance.new("Attachment");
        Attachment.Name = "DestructionSound";
        Attachment.Position = p166;
        local v176 = v169:Clone();
        local Sounds = SoundService:FindFirstChild("Sounds");

        if Sounds and Sounds:IsA("SoundGroup") then
            v176.SoundGroup = Sounds;
        end;

        v176.Looped = false;
        v176.Volume = v169.Volume * (u2.SoundVolume[p165] or 1);
        v176.RollOffMode = Enum.RollOffMode.InverseTapered;
        v176.RollOffMinDistance = u2.SoundNear[p165] or 10;
        v176.RollOffMaxDistance = u2.SoundFar[p165] or 300;
        v176.PlaybackSpeed = v169.PlaybackSpeed * (1 + (math.random() * 2 - 1) * u2.SoundPitch);
        v176.Parent = Attachment;
        Attachment.Parent = workspace.Terrain;
        v176:Play();
        table.insert(u146, {
            v176,
            Attachment,
            v170,
            p168,
            p166
        });
        v176.Ended:Once(function() -- Line: 830
            -- upvalues: Attachment (copy)
            Attachment:Destroy();
        end);
        local TimeLength = v169.TimeLength;
        task.delay((TimeLength > 0 and TimeLength and TimeLength or u2.SoundLife) / v176.PlaybackSpeed + 0.5, function() -- Line: 834
            -- upvalues: Attachment (copy)
            if Attachment.Parent then
                Attachment:Destroy();
            end;
        end);

        return v176;
    end;
end;

local function dropKnocks(p177, p178) -- Line: 842
    -- upvalues: u2 (copy), u147 (copy)
    local SoundRanks = u2.SoundRanks;
    local v179 = nil;

    for i = #u147, 1, -1 do
        local v180 = u147[i];
        local v181;

        if v180.Knock and (v180.Pos - p177).Magnitude <= p178 then
            if not v179 or SoundRanks[v180.Cat] > SoundRanks[v179] then
                v179 = v180.Cat;
            end;

            u147[i] = u147[#u147];
            u147[#u147] = nil;
            v181 = i;
        else
            v181 = i;
        end;
    end;

    return v179;
end;

local function wantSound(p182, p183, p184, p185, p186) -- Line: 858
    -- upvalues: dropKnocks (copy), u2 (copy), u147 (copy)
    local v187;

    if p186 then
        v187 = p182;
    else
        v187 = dropKnocks(p183, u2.SoundMerge);

        if v187 then
            if u2.SoundRanks[v187] <= u2.SoundRanks[p182] then
                v187 = p182;
            end;
        else
            v187 = p182;
        end;
    end;

    local v188 = {
        Cat = v187,
        Pos = p183,
        Mat = p184,
        At = os.clock() + (p185 or 0),
        Knock = p186
    };
    table.insert(u147, v188);
end;

local function soundStep(p189) -- Line: 868
    -- upvalues: u146 (copy), u147 (copy), u2 (copy), soundPlay (copy)
    for i = #u146, 1, -1 do
        local v190;

        if u146[i][2].Parent then
            v190 = i;
        else
            table.remove(u146, i);
            v190 = i;
        end;
    end;

    if #u147 == 0 then
        return;
    end;

    if workspace:GetAttribute("DestructionSounds") == false then
        table.clear(u147);

        return;
    end;

    local v191 = nil;

    for i = #u147, 1, -1 do
        local v192 = u147[i];
        local v193;

        if v192.At <= p189 then
            v191 = v191 or {};
            table.insert(v191, v192);
            u147[i] = u147[#u147];
            u147[#u147] = nil;
            v193 = i;
        else
            v193 = i;
        end;
    end;

    if not v191 then
        return;
    end;

    local SoundRanks = u2.SoundRanks;
    table.sort(v191, function(p194, p195) -- Line: 895
        -- upvalues: SoundRanks (copy)
        return SoundRanks[p194.Cat] > SoundRanks[p195.Cat];
    end);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    local v196 = {};

    for _, v in v191 do
        local Cat = v.Cat;
        local Pos = v.Pos;
        local v197 = SoundRanks[Cat];
        local v198;

        if workspace_CurrentCamera and u2.RideEye then
            v198 = u2.RideEye(workspace_CurrentCamera, Pos);
        else
            v198 = workspace_CurrentCamera;
        end;

        if not v198 or (Pos - v198).Magnitude <= (u2.SoundFar[Cat] or 300) then
            local v199 = v;
            local v200 = false;

            for _, v2 in v196 do
                if (v2 - Pos).Magnitude <= u2.SoundMerge then
                    v200 = true;
                    break;
                end;
            end;

            if not v200 then
                local math_max_ret = math.max(u2.SoundSpot, u2.SoundNear[Cat] or 0);

                for _, v2 in u146 do
                    if v197 <= v2[3] and (p189 - v2[4] < u2.SoundSpotGap and (v2[5] - Pos).Magnitude <= math_max_ret) then
                        v200 = true;
                        break;
                    end;
                end;
            end;

            if not v200 then
                table.insert(v196, Pos);
                soundPlay(Cat, Pos, v199.Mat, p189);
            end;
        end;
    end;
end;

local function cutSound(p201, p202, p203, p204, p205, p206, p207) -- Line: 934
    -- upvalues: dropKnocks (copy), u2 (copy), u1 (copy), farFrom (copy), wantSound (copy)
    if p204 then
        dropKnocks(p201.CFrame.Position, u2.SoundMerge + (p201.Size and (p201.Size.Magnitude / 2 or 0) or 0));
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    if workspace_CurrentCamera and u2.RideEye then
        workspace_CurrentCamera = u2.RideEye(workspace_CurrentCamera, p201.CFrame.Position);
    end;

    local v208;

    if p201.Shape == "Boxes" then
        v208 = #p201.Boxes > 1;
    else
        v208 = false;
    end;

    local v209 = (1 / 0);
    local v210 = (1 / 0);
    local v211 = (1 / 0);
    local v212 = (1 / 0);
    local v213 = Vector3.new(0, 0, 0);
    local v214 = {};
    local v215 = (-1 / 0);
    local v216 = 0;
    local v217 = {};
    local v218 = (-1 / 0);
    local v219 = (-1 / 0);
    local v220 = nil;

    for i = 1, 2 do
        local v221 = i == 1 and p202 and p202 or p203;
        local v222;

        if v221 then
            v222 = i;

            for _, v in v221 do
                local Regions = v.Regions;
                local Part = v.Part;

                if Regions and Part then
                    local CFrame2 = v.CFrame;
                    local Size = v.Size;
                    local RightVector = CFrame2.RightVector;
                    local UpVector = CFrame2.UpVector;
                    local LookVector = CFrame2.LookVector;
                    local v223 = (math.abs(RightVector.X) * Size.X + math.abs(UpVector.X) * Size.Y + math.abs(LookVector.X) * Size.Z) / 2;
                    local v224 = (math.abs(RightVector.Y) * Size.X + math.abs(UpVector.Y) * Size.Y + math.abs(LookVector.Y) * Size.Z) / 2;
                    local v225 = (math.abs(RightVector.Z) * Size.X + math.abs(UpVector.Z) * Size.Y + math.abs(LookVector.Z) * Size.Z) / 2;
                    local Position = CFrame2.Position;
                    local v226 = Vector3.new(0, 0, 0);
                    local v227 = 0;

                    for _, v2 in Regions do
                        local v228 = v217[v2];

                        if not v228 then
                            local v229 = v2.Reach or 0;
                            local v230;

                            if v2.Kind == "Box" then
                                v230 = v2.CFrame;
                            else
                                v230 = false;
                            end;

                            if v230 then
                                local RightVector2 = v230.RightVector;
                                local UpVector2 = v230.UpVector;
                                local LookVector2 = v230.LookVector;
                                local v231 = math.abs(RightVector2.X) + math.abs(UpVector2.X) + math.abs(LookVector2.X);
                                local v232 = math.abs(RightVector2.Y) + math.abs(UpVector2.Y) + math.abs(LookVector2.Y);
                                local v233 = math.abs(RightVector2.Z) + math.abs(UpVector2.Z) + math.abs(LookVector2.Z);
                                v228 = Vector3.new(v231, v232, v233) * v229;
                            else
                                v228 = Vector3.new(1, 1, 1) * v229;
                            end;

                            v217[v2] = v228;
                        end;

                        local math_max_ret = math.max(Position.X - v223, v2.x0 + v228.X);
                        local math_min_ret = math.min(Position.X + v223, v2.x1 - v228.X);
                        local math_max_ret2 = math.max(Position.Y - v224, v2.y0 + v228.Y);
                        local math_min_ret2 = math.min(Position.Y + v224, v2.y1 - v228.Y);
                        local math_max_ret3 = math.max(Position.Z - v225, v2.z0 + v228.Z);
                        local math_min_ret3 = math.min(Position.Z + v225, v2.z1 - v228.Z);

                        if math_max_ret < math_min_ret and (math_max_ret2 < math_min_ret2 and math_max_ret3 < math_min_ret3) then
                            local v234 = (math_min_ret - math_max_ret) * (math_min_ret2 - math_max_ret2) * (math_min_ret3 - math_max_ret3) * (v2.Kind == "Sphere" and 0.52 or 1);
                            v227 = v227 + v234;
                            v226 = v226 + Vector3.new(math_max_ret + math_min_ret, math_max_ret2 + math_min_ret2, math_max_ret3 + math_min_ret3) * (v234 / 2);
                            v209 = math.min(v209, math_max_ret);
                            v210 = math.min(v210, math_max_ret2);
                            v212 = math.min(v212, math_max_ret3);
                            v218 = math.max(v218, math_min_ret);
                            v219 = math.max(v219, math_min_ret2);
                            v215 = math.max(v215, math_min_ret3);
                        end;
                    end;

                    if v.Whole then
                        v209 = math.min(v209, Position.X - v223);
                        v210 = math.min(v210, Position.Y - v224);
                        v212 = math.min(v212, Position.Z - v225);
                        v218 = math.max(v218, Position.X + v223);
                        v219 = math.max(v219, Position.Y + v224);
                        v215 = math.max(v215, Position.Z + v225);
                    end;

                    if v227 > 0 then
                        local v235 = v226 / v227;
                        local math_min_ret = math.min(v227, Size.X * Size.Y * Size.Z);
                        v216 = v216 + math_min_ret;
                        v213 = v213 + v235 * math_min_ret;
                        local v236 = u1.burnt[Part];
                        local v237 = u2.SoundMaterials[(v236 and v236[2] or Part.Material).Name] or u2.SoundMaterial;
                        v214[v237] = (v214[v237] or 0) + math_min_ret;

                        if v208 and workspace_CurrentCamera then
                            local Magnitude = (v235 - workspace_CurrentCamera).Magnitude;

                            if Magnitude < v211 then
                                v220 = v235;
                                v211 = Magnitude;
                            end;
                        end;
                    end;
                end;
            end;
        else
            v222 = i;
        end;
    end;

    if v216 <= 0 then
        if not p204 and (p205 and (p205 > 0 and (p206 and not farFrom(p206)))) then
            wantSound(p205 == 1 and "Single" or "Light", p206, p207 or u2.SoundMaterial);
        end;

        return;
    end;

    local v238 = v220 or v213 / v216;

    if p204 then
        p204.SoundBank = (p204.SoundBank or 0) + v216;
        p204.SoundSum = (p204.SoundSum or Vector3.new(0, 0, 0)) + v238 * v216;

        return;
    end;

    if farFrom(v238) then
        return;
    end;

    local SoundMaterial = u2.SoundMaterial;
    local v239 = 0;

    for i, v in v214 do
        if v239 < v then
            SoundMaterial = i;
            v239 = v;
        end;
    end;

    local math_max_ret = math.max(v218 - v209, v219 - v210, v215 - v212);
    local v240 = u2.SoundHeavySpan <= math_max_ret and "Heavy" or (u2.SoundMediumSpan <= math_max_ret and "Medium" or "Light");
    wantSound(v240 == "Light" and (p205 == 1 or math_max_ret <= u2.SoundSingleSpan) and "Single" or v240, v238, SoundMaterial);
end;

local function fallMaterial(p241) -- Line: 1037
    -- upvalues: u2 (copy), u1 (copy)
    local SoundMaterial = u2.SoundMaterial;
    local Sizes = p241.Sizes;
    local v242 = {};
    local v243 = 0;

    for i, v in p241.Parts do
        if v.Transparency < 0.99 then
            local v244 = Sizes[i];
            local v245 = u1.burnt[v];
            local v246 = u2.SoundMaterials[(v245 and v245[2] or v.Material).Name] or u2.SoundMaterial;
            local v247 = (v242[v246] or 0) + v244.X * v244.Y * v244.Z;
            v242[v246] = v247;

            if v243 < v247 then
                SoundMaterial = v246;
                v243 = v247;
            end;
        end;
    end;

    return SoundMaterial;
end;

local function landSound(p248, p249) -- Line: 1054
    -- upvalues: wantSound (copy), u2 (copy)
    local SoundBank = p248.SoundBank;
    local SoundSum = p248.SoundSum;
    p248.SoundBank = 0;
    p248.SoundSum = Vector3.new(0, 0, 0);
    p248.SoundAt = p249;
    wantSound(u2.SoundLandHeavy <= SoundBank and "Heavy" or (u2.SoundLandMedium <= SoundBank and "Medium" or "Light"), SoundSum / SoundBank, p248.SoundMat or u2.SoundMaterial);
end;

local function fallSound(p250, p251, p252) -- Line: 1063
    -- upvalues: wantSound (copy), u1 (copy), u2 (copy)
    local Live = p250.Live;
    local LandT = p250.LandT;
    local v253 = #Live;

    if v253 == 0 then
        return;
    end;

    for i = 1, 8 do
        local v254 = Live[math.random(v253)];

        if p252 < LandT[v254] then
            p250.FallSoundAt = p251;
            wantSound("Heavy", (u1.FallPose(p250, p252) * p250.Homes[v254]).Position, p250.SoundMat or u2.SoundMaterial);

            return;
        end;

        local _ = i;
    end;
end;

local function applyFall(p255) -- Line: 1079
    -- upvalues: Net (copy), u1 (copy), u2 (copy), u20 (ref), farBox (copy), fallMaterial (copy), tintOf (copy), dustOf (copy), u100 (copy), soundPlay (copy)
    local v256 = Net.decodeFall(p255);
    local v257 = u1.FallBind(v256);

    if v257 > 0 then
        local v258 = u2;
        v258.Unbound = v258.Unbound + v257;
        local os_clock_ret = os.clock();

        if os_clock_ret - u20 > 60 then
            u20 = os_clock_ret;
            warn(string.format("Destruction: %d falling pieces did not match this client (total %d)", v257, u2.Unbound));
        end;
    end;

    if #v256.Parts == 0 or (workspace:GetServerTimeNow() - v256.T0 >= v256.End or farBox(v256.Lo, v256.Hi)) then
        u1.FallFinish(v256);

        return;
    end;

    v256.Born = workspace:GetServerTimeNow();
    v256.SoundMat = fallMaterial(v256);

    if v256.Volume >= u2.FallSmokeVolume then
        v256.Tint = tintOf(v256);
        v256.Dust = dustOf(v256);
        v256.Frame = u1.FallFrame(v256.Homes, v256.Sizes);
    end;

    table.insert(u100, v256);

    if v256.T0 - v256.Born >= u2.GroanLead and workspace:GetAttribute("DestructionSounds") ~= false then
        local Lo = v256.Lo;
        local Hi = v256.Hi;
        local v259 = soundPlay("Heavy", Vector3.new((Lo.X + Hi.X) / 2, v256.BaseY + 4, (Lo.Z + Hi.Z) / 2), v256.SoundMat or u2.SoundMaterial, os.clock());

        if v259 then
            v259.PlaybackSpeed = v259.PlaybackSpeed * u2.GroanPitch;
            v256.Groan = { v259, v259.Volume * u2.GroanVolume };
            v259.Volume = 0;
        end;
    end;
end;

local function applyLand(p260, p261) -- Line: 1113
    -- upvalues: Net (copy), u1 (copy), u5 (copy), u2 (copy), u18 (copy), u19 (ref), u38 (copy), farFrom (copy), u6 (copy)
    local os_clock_ret = os.clock();

    for _, v in Net.decodeLand(p260) do
        local UID = v.UID;
        local v262 = u1.byId[v.Id];
        local v263, v264;

        if v262 and not u5[UID] then
            v263, v264 = u1.Spawn(v262, v.CFrame, v.Size);
        else
            v263 = nil;
            v264 = nil;
        end;

        if v263 then
            v263.UID = UID;
            u5[UID] = v263;
            v263.Start = os_clock_ret;
            v263.Seen = os_clock_ret;
            local v265 = u18[UID];

            if v265 then
                u18[UID] = nil;
                u19 = u19 - 1;
            end;

            local v266 = p261 == "late";

            if not p261 and u38.Pose[UID] then
                v266 = u38.fresh(UID, v265);
            end;

            if v266 then
                u38.place(v263, v264, UID, v265, os_clock_ret);
            elseif p261 then
                u1.Loosen(v264, v263);
                v264.Anchored = true;
                v264.CFrame = u1.HideAt(v264);
                v264.LocalTransparencyModifier = 1;
                v263.Asleep = true;
                v263.Pending = true;
            elseif farFrom(v.CFrame.Position) then
                u1.Loosen(v264, v263);
                v264.Anchored = true;
                v263.Asleep = false;
                v263.Far = true;

                if not v263.Moving then
                    v263.Moving = true;
                    table.insert(u6, v263);
                end;
            else
                u1.Loosen(v264, v263, nil, os_clock_ret);
                v264.AssemblyLinearVelocity = v.Velocity;
                v264.AssemblyAngularVelocity = v.Angular;
                v263.Asleep = false;

                if not v263.Moving then
                    v263.Moving = true;
                    table.insert(u6, v263);
                end;
            end;
        else
            local v267 = u2;
            v267.Unbound = v267.Unbound + 1;
        end;
    end;
end;

local function fallStep(p268) -- Line: 1164
    -- upvalues: u106 (copy), smokeDrop (copy), u100 (copy), u115 (ref), u116 (ref), u113 (ref), u114 (ref), u107 (ref), u108 (ref), u109 (ref), Players (copy), u117 (ref), u23 (ref), u118 (ref), u24 (ref), u104 (ref), u103 (copy), u1 (copy), u2 (copy), u101 (copy), u102 (copy), wantSound (copy), fallSound (copy), u105 (ref), smokeEmit (copy), u110 (ref)
    if next(u106) ~= nil then
        smokeDrop(p268);
    end;

    if #u100 == 0 then
        u115 = nil;
        u116 = 0;
        u113 = 0;
        u114 = 0;
        u107 = 0;
        u108 = 0;
        u109 = nil;

        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
    end;

    local v269 = {};
    local v270;

    if LocalPlayer then
        v270 = LocalPlayer.Position;
    else
        v270 = LocalPlayer;
    end;

    local v271 = 0;
    local v272 = 0;
    local math_clamp_ret = math.clamp(p268 - u117, 0, 0.05);
    u117 = p268;
    local v273 = u23 ~= u118 and true or p268 - u24 > 0.05;

    if v273 then
        u118 = u23;
    end;

    if LocalPlayer then
        local Position = LocalPlayer.Position;
        v269[1] = Position + Vector3.new(0, 2, 0);
        v269[2] = Position;
        v269[3] = Position - Vector3.new(0, 1.5, 0);
    end;

    if p268 - u104 > 0.25 then
        u104 = p268;
        table.clear(u103);
        local Live = workspace:FindFirstChild("Live");
        local workspace_CurrentCamera = workspace.CurrentCamera;

        if Live and workspace_CurrentCamera then
            local Position = workspace_CurrentCamera.CFrame.Position;

            if LocalPlayer then
                LocalPlayer = LocalPlayer.Parent;
            end;

            local v274 = {};

            for _, v in u100 do
                local v275, v276;

                if v.Kind == "fall" then
                    v275 = v;
                    v276 = nil;
                else
                    local Lo = v.Lo;
                    local Hi = v.Hi;
                    v275 = v;
                    local v277 = (1 / 0);
                    local v278 = (-1 / 0);
                    local v279 = (1 / 0);
                    local v280 = (-1 / 0);

                    for i = 0, 1 do
                        local v281 = u1.FallPose(v275, ServerTimeNow - v275.T0 + i * 0.25);
                        local _ = i;

                        for i2 = 0, 7 do
                            local v282 = v281 * Vector3.new(i2 % 2 == 0 and Lo.X or Hi.X, i2 // 2 % 2 == 0 and Lo.Y or Hi.Y, i2 // 4 == 0 and Lo.Z or Hi.Z);
                            v277 = math.min(v277, v282.X);
                            v279 = math.min(v279, v282.Z);
                            v280 = math.max(v280, v282.X);
                            v278 = math.max(v278, v282.Z);
                            local _ = i2;
                        end;
                    end;

                    v276 = {
                        v277,
                        v279,
                        v280,
                        v278
                    };
                end;

                v275.Sweep = v276;
            end;

            for _, child in Live:GetChildren() do
                local v283;

                if child == LocalPlayer then
                    v283 = false;
                else
                    v283 = child:FindFirstChild("HumanoidRootPart");
                end;

                if v283 then
                    local Position2 = v283.Position;

                    for _, v in u100 do
                        local Lo = v.Lo;
                        local Hi = v.Hi;
                        local Sweep = v.Sweep;

                        if Sweep and (Position2.X > Sweep[1] - 8 and (Position2.X < Sweep[3] + 8 and (Position2.Z > Sweep[2] - 8 and Position2.Z < Sweep[4] + 8))) or not (Sweep or (Position2.X <= Lo.X - 8 or (Position2.X >= Hi.X + 8 or (Position2.Z <= Lo.Z - 8 or Position2.Z >= Hi.Z + 8)))) then
                            table.insert(v274, { v283, (Position2 - Position).Magnitude });
                            break;
                        end;
                    end;
                end;
            end;

            table.sort(v274, function(p284, p285) -- Line: 1228
                return p284[2] < p285[2];
            end);

            for i = 1, math.min(#v274, u2.FallOthers) do
                u103[i] = v274[i][1];
                local _ = i;
            end;
        end;
    end;

    for _, v in u103 do
        if v.Parent then
            local Position = v.Position;
            table.insert(v269, Position + Vector3.new(0, 2, 0));
            table.insert(v269, Position);
        end;
    end;

    local v286 = nil;
    local v287 = 0;
    local v288 = nil;

    for i = #u100, 1, -1 do
        local v289 = u100[i];
        local v290 = ServerTimeNow - v289.T0;
        local Groan = v289.Groan;

        if Groan then
            local v291 = Groan[1];
            local v292;

            if v290 < 0 then
                local v293 = 1 + v290 / math.max(v289.T0 - v289.Born, 0.1);
                v292 = math.clamp(v293, 0, 1) or 1 - v290 / u2.GroanFade;
            else
                v292 = 1 - v290 / u2.GroanFade;
            end;

            if v292 <= 0 or (v289.Done or not v291.Parent) then
                v289.Groan = nil;

                if v291.Parent then
                    v291.Parent:Destroy();
                end;
            else
                v291.Volume = Groan[2] * v292 * v292;
            end;
        end;

        local v294;

        if v289.Done or v289.End > v290 then
            if v289.Done or v290 < 0 then
                if v289.Done or not (v270 and v289.Frame) then
                    v294 = i;
                else
                    local Frame = v289.Frame;

                    if u1.FallInside(Frame, v270, u2.FallRiderPad, (math.min(Frame[7], v289.BaseY))) then
                        local v295 = 1 + v290 / math.max(v289.T0 - v289.Born, 0.1);
                        local math_clamp_ret2 = math.clamp(v295, 0, 1);
                        v272 = math.max(v272, u2.FallRumbleLow + (u2.FallRumbleHigh - u2.FallRumbleLow) * math_clamp_ret2);
                        v294 = i;
                    else
                        v294 = i;
                    end;
                end;
            else
                if not v289.Ghosted then
                    v289.Ghosted = true;
                    u1.FallGhost(v289);

                    if u2.FallLateSlack < v290 then
                        v289.Late = v290;
                        v289.End = math.max(v289.End, v290 + v289.End / u2.FallCatchUp);
                    end;
                end;

                local Late = v289.Late;

                if Late then
                    local v296 = (v290 - Late) * u2.FallCatchUp;

                    if v290 <= v296 then
                        v289.Late = nil;
                    else
                        v290 = v296;
                    end;
                end;

                v289.Shown = v290;

                if v273 then
                    local os_clock_ret = os.clock();
                    local v297 = #u101;
                    local v298 = v289.Volume >= u2.FallSmokeVolume and u101 or u102;
                    local v299 = u1.FallAdvance(v289, v290, v269, v298);
                    v294 = i;

                    for i2 = (v298 == u101 and v297 and v297 or #u102) + 1, #v298 do
                        local v300 = v298[i2];
                        local v301;

                        if v300[5] then
                            v289.SoundBank = (v289.SoundBank or 0) + v300[2];
                            v289.SoundSum = (v289.SoundSum or Vector3.new(0, 0, 0)) + v300[1] * v300[2];
                            v289.SoundLanded = (v289.SoundLanded or 0) + v300[2];
                            v301 = i2;
                        else
                            v301 = i2;
                        end;
                    end;

                    table.clear(u102);
                    v287 = v287 + (os.clock() - os_clock_ret);

                    if (v289.SoundBank or 0) >= u2.SoundLandMin and p268 - (v289.SoundAt or (-1 / 0)) >= u2.SoundLandEvery then
                        local SoundBank = v289.SoundBank;
                        local SoundSum = v289.SoundSum;
                        v289.SoundBank = 0;
                        v289.SoundSum = Vector3.new(0, 0, 0);
                        v289.SoundAt = p268;
                        wantSound(u2.SoundLandHeavy <= SoundBank and "Heavy" or (u2.SoundLandMedium <= SoundBank and "Medium" or "Light"), SoundSum / SoundBank, v289.SoundMat or u2.SoundMaterial);
                    end;

                    if v299 > 0 and (v289.Volume >= u2.SoundFallVolume and ((v289.SoundLanded or 0) < v289.Volume * u2.SoundFallShare and p268 - (v289.FallSoundAt or (-1 / 0)) >= u2.SoundFallEvery)) then
                        fallSound(v289, p268, v290);
                    end;

                    for i2 = v297 + 1, #u101 do
                        local v302 = u101[i2];
                        v302[6] = v289;
                        local v303;

                        if v270 and v302[5] then
                            local v304 = 1 - (v302[1] - v270).Magnitude / u2.FallShakeRange;

                            if v304 > 0 then
                                v271 = v271 + math.sqrt(v302[2]) * v304 * v304;
                                v303 = i2;
                            else
                                v303 = i2;
                            end;
                        else
                            v303 = i2;
                        end;
                    end;

                    if v299 == 0 then
                        u1.FallFinish(v289);
                    elseif v286 then
                        if #v286.Live < v299 then
                            v286 = v289;
                        end;
                    else
                        v286 = v289;
                    end;
                else
                    v294 = i;
                end;
            end;
        else
            if #v289.Live > 1 and v289.Volume >= u2.FallSmokeVolume then
                local v305 = u1.FallThin(v289, 0);
                v288 = v305[1] and {
                    v305[1],
                    v289.Tint,
                    math.min(#v305, u2.FallThinPuffMax),
                    v289.Dust
                } or v288;
            end;

            u1.FallFinish(v289);
            v294 = i;
        end;

        if v289.Done then
            if v289.Groan then
                local Parent = v289.Groan[1].Parent;
                v289.Groan = nil;

                if Parent then
                    Parent:Destroy();
                end;
            end;

            if (v289.SoundBank or 0) >= u2.SoundLandMin then
                local SoundBank = v289.SoundBank;
                local SoundSum = v289.SoundSum;
                v289.SoundBank = 0;
                v289.SoundSum = Vector3.new(0, 0, 0);
                v289.SoundAt = p268;
                wantSound(u2.SoundLandHeavy <= SoundBank and "Heavy" or (u2.SoundLandMedium <= SoundBank and "Medium" or "Light"), SoundSum / SoundBank, v289.SoundMat or u2.SoundMaterial);
            end;

            u100[v294] = u100[#u100];
            u100[#u100] = nil;
        end;
    end;

    local v306 = math_clamp_ret > 0 and math_clamp_ret < u2.FallFastGap and u2.FallBudgetFast or u2.FallBudget;

    if v273 then
        if v306 < v287 then
            u105 = u105 + 1;
        else
            u105 = 0;
        end;
    else
        v287 = 0;
    end;

    if u105 >= u2.FallSlowFrames and (v286 and not v286.Done) then
        u105 = 0;
        local v307 = u1.FallThin(v286, (math.clamp(v306 / v287, 0.2, 0.5)));
        v288 = v286.Volume >= u2.FallSmokeVolume and v307[1] and {
            v307[1],
            v286.Tint,
            math.min(#v307, u2.FallThinPuffMax),
            v286.Dust
        } or v288;
    end;

    u113 = u113 + (v271 * u2.FallShake + v272 * math_clamp_ret * 60);
    u114 = u114 + math_clamp_ret;
    local math_floor_ret = math.floor(u114 * 60);
    local math_min_ret = math.min(math_floor_ret, 3);

    if #u100 == 0 then
        math_min_ret = math.max(math_min_ret, 1);
    end;

    if math_min_ret > 0 then
        u114 = math.clamp(u114 - math_min_ret / 60, 0, 0.016666666666666666);
        local math_min_ret2 = math.min(u113 / math_min_ret, u2.FallShakeMax);
        u113 = 0;
        local shared_addshake = shared.addshake;

        if math_min_ret2 > 0 and shared_addshake then
            for i = 1, math_min_ret do
                shared_addshake(math_min_ret2);
                local _ = i;
            end;
        end;
    end;

    for _, v in u101 do
        local v308 = v[2] * (v[5] and 1 or u2.FallPuffRepeat);
        u116 = u116 + v308;

        if math.random() * u116 < v308 then
            u115 = v;
        end;
    end;

    table.clear(u101);
    local v309 = 0;
    local v310 = nil;

    for _, v in u100 do
        local v311 = v.Shown and (not v.Done and v.Volume >= u2.FallSmokeVolume) and (#v.Live or 0) or 0;

        if v311 > 0 then
            v309 = v309 + v311;

            if math.random() * v309 < v311 then
                v310 = v;
            end;
        end;
    end;

    u107 = math.min(u107 + math_clamp_ret / u2.FallPuffEvery, u115 and 3 or 1);
    u108 = math.min(u108 + math_clamp_ret / u2.FallAirEvery, v310 and 3 or 1);

    if v288 then
        smokeEmit(v288[1], p268, v288[2], false, v288[3], v288[4]);

        return;
    end;

    if v273 or #u100 == 0 then
        if u115 and (#u100 == 0 or u107 >= 1 and (not v310 or u108 <= u107)) then
            local v312 = u115;
            u115 = nil;
            u116 = 0;
            local FallPuffSpread = u2.FallPuffSpread;
            local v313 = v312[1];
            local v314 = (math.random() * 2 - 1) * v312[3] * FallPuffSpread;
            local v315 = (math.random() * 2 - 1) * v312[4] * FallPuffSpread;
            local v316 = v313 + Vector3.new(v314, 0, v315);
            local v317 = v312[6] and v312[6].Tint;
            local math_max_ret = math.max(u107, 1);
            smokeEmit(v316, p268, v317, false, math_max_ret, v312[6] and v312[6].Dust);
            u107 = 0;

            return;
        end;

        if v310 and u108 >= 1 then
            local v318 = u109;
            u110 = not u110;

            if v318 and (u110 and p268 - v318[3] < u2.FallCrushHold) then
                local v319 = v318[2];
                local v320 = v318[1];
                local v321 = (math.random() - 0.5) * v319.X;
                local v322 = (math.random() - 0.5) * v319.Y;
                local v323 = (math.random() - 0.5) * v319.Z;
                smokeEmit(v320 * Vector3.new(v321, v322, v323), p268, v318[4], true, u108 * u2.FallCrushDust, v318[5]);
            else
                local Live = v310.Live;
                local v324 = Live[math.random(#Live)];
                local v325 = v310.Sizes[v324];
                local v326 = u1.FallPose(v310, v310.Shown) * v310.Homes[v324];
                local v327 = (math.random() - 0.5) * v325.X;
                local v328 = (math.random() - 0.5) * v325.Y;
                local v329 = (math.random() - 0.5) * v325.Z;
                smokeEmit(v326 * Vector3.new(v327, v328, v329), p268, v310.Tint, true, u108, v310.Dust);
            end;

            u108 = 0;
        end;
    end;
end;

local function applyCut(p330, p331) -- Line: 1425
    -- upvalues: u2 (copy), Net (copy), u100 (copy), u1 (copy), u109 (ref), burnRim (copy), cutSound (copy), farFrom (copy), findNear (copy), u20 (ref), u8 (copy), u12 (ref), u5 (copy), u18 (copy), u19 (ref), u38 (copy), u6 (copy)
    if u2.RideWear then
        u2.RideWear();
    end;

    local u332 = Net.decodeRequest(p330);
    local u333 = u332.Quiet and not p331 and true or p331;
    local v334 = nil;

    if not (u333 or (#u100 <= 0 or u332.Shape ~= "Box")) then
        local Position = u332.CFrame.Position;

        for _, v in u100 do
            local Frame = v.Frame;

            if Frame and (v.Shown and not (v.Done or (v.Kind == "fall" or (v.Volume < u2.FallSmokeVolume or not u1.FallInside(Frame, u1.FallPose(v, v.Shown):PointToObjectSpace(Position), u2.FallCrushPad))))) then
                u109 = {
                    u332.CFrame,
                    u332.Size,
                    os.clock(),
                    v.Tint,
                    v.Dust
                };
                v334 = v;
                break;
            end;
        end;
    end;

    if u332.DontSimulate and u332.Method == "Delete" then
        local _, _, _, v337, v338, v339 = u1.Cut(u332, u332.Burn and (function(p335, p336) -- Line: 1446
            -- upvalues: burnRim (ref), u333 (ref), u332 (copy)
            if p336 then
                burnRim(p336, u333 or u332.Char);
            end;
        end or nil) or nil);

        if v337 and not (u333 or u332.Burn) then
            cutSound(u332, v338, v339, v334);
        end;

        return;
    end;

    local _, v340, _, _, v341, v342 = u1.Cut(u332);
    local v343 = 0;
    local v344 = nil;
    local v345;

    if u333 or u332.Burn then
        v345 = nil;
    else
        local SoundBlockLong = u2.SoundBlockLong;
        local SoundBlockThin = u2.SoundBlockThin;
        local v346 = Vector3.new(0, 0, 0);

        for _, v in v340 do
            local v347;

            if v then
                v347 = v.OwnedPart;
            else
                v347 = v;
            end;

            local v348;

            if v then
                v348 = v.Size;
            else
                v348 = v;
            end;

            if v347 and (v348 and (SoundBlockLong <= math.max(v348.X, v348.Y, v348.Z) and SoundBlockThin <= math.min(v348.X, v348.Y, v348.Z))) then
                v343 = v343 + 1;
                v346 = v346 + v.CFrame.Position;

                if not v344 then
                    local v349 = u1.burnt[v347];
                    v344 = u2.SoundMaterials[(v349 and v349[2] or v347.Material).Name] or u2.SoundMaterial;
                end;
            end;
        end;

        if v343 > 0 then
            v345 = v346 / v343 or nil;
        else
            v345 = nil;
        end;
    end;

    local v350 = u332.Burn and u1.LastRim;

    if v350 then
        burnRim(v350, u333 or u332.Char);
    end;

    local v351 = farFrom(u332.CFrame.Position);
    local v352 = {};
    local v353 = 0;

    for _, v in u332.Synced do
        local v354 = findNear(v, v340, v352);

        if v354 then
            v352[v354] = true;
            v354.UID = v.UID;
            v354.Blocked = v.Blocked;
        else
            v353 = v353 + 1;
        end;
    end;

    local os_clock_ret = os.clock();

    if v353 > 0 then
        local v355 = u2;
        v355.Unbound = v355.Unbound + v353;

        if os_clock_ret - u20 > 60 then
            u20 = os_clock_ret;
            warn(string.format("Destruction: %d synced chunks did not match this client (total %d)", v353, u2.Unbound));
        end;
    end;

    local v356 = (u333 or v351) and {} or (u1.Overlaps(v340, true) or {});
    local v357 = {};

    for _, v in v340 do
        local v358;

        if v then
            v358 = v.OwnedPart;
        else
            v358 = v;
        end;

        if v358 then
            local UID = v.UID;

            if UID and not u1.groupOf[v358] then
                u5[UID] = v;
                v.Start = os_clock_ret;
                v.Seen = os_clock_ret;
                local v359 = u18[UID];

                if v359 then
                    u18[UID] = nil;
                    u19 = u19 - 1;
                end;

                local v360 = u333 == "late";

                if not u333 and u38.Pose[UID] then
                    v360, v359 = u38.fresh(UID, v359);
                end;

                if v360 then
                    u38.place(v, v358, UID, v359, os_clock_ret);
                elseif u333 then
                    u1.Loosen(v358, v);
                    v358.Anchored = true;
                    v358.CFrame = u1.HideAt(v358);
                    v358.LocalTransparencyModifier = 1;
                    v.Asleep = true;
                    v.Pending = true;
                elseif v351 then
                    u1.Loosen(v358, v);
                    v358.Anchored = true;
                    v.Asleep = false;
                    v.Far = true;

                    if not v.Moving then
                        v.Moving = true;
                        table.insert(u6, v);
                    end;
                elseif v359 and os_clock_ret - v359[4] < u2.EarlyLife then
                    local v361;

                    if v.Blocked or not os_clock_ret then
                        v361 = nil;
                    else
                        v361 = os_clock_ret;
                    end;

                    u1.Loosen(v358, v, nil, v361);
                    v358.CFrame = v359[1];
                    v358.AssemblyLinearVelocity = v359[2];
                    v358.AssemblyAngularVelocity = v359[3];
                    v.Asleep = false;

                    if not v.Moving then
                        v.Moving = true;
                        table.insert(u6, v);
                    end;
                else
                    local v362;

                    if v.Blocked or not os_clock_ret then
                        v362 = nil;
                    else
                        v362 = os_clock_ret;
                    end;

                    u1.Loosen(v358, v, nil, v362);
                    v.Asleep = false;

                    if not v.Moving then
                        v.Moving = true;
                        table.insert(u6, v);
                    end;

                    table.insert(v357, v);
                end;
            elseif u333 or (v351 or (v356[v] or (v358.Transparency >= 0.99 or (u1.groupOf[v358] or #u8 >= u2.MaxDust)))) then
                u1.HideVoxel(v358);
            else
                u12 = u12 + 1;
                u1.Loosen(v358, v, u1.DustGroup);
                v.Weak = true;
                v.Start = os_clock_ret;
                v.Seed = u12 * 131 + (u332.Seq or 0);
                table.insert(u8, v);
                table.insert(v357, v);
            end;
        end;
    end;

    local table_create_ret = table.create(#v357);

    for i, v in v357 do
        local OwnedPart = v.OwnedPart;
        local v363 = {};
        local CFrame2 = v.CFrame;
        local Impulse = u332.Impulse;

        if u332.Radial then
            local v364 = (v.CFrame.Position - u332.CFrame.Position) * Vector3.new(1, 0, 1);
            Impulse = ((v364.Magnitude > 0.05 and v364.Unit * 0.8 or Vector3.new(0, 0, 0)) + Vector3.new(0, 1, 0)).Unit * Impulse.Magnitude;
        end;

        local v365 = u1.splitPartsToSourcePart[OwnedPart];

        if v365 and v365:GetAttribute("Floor") or OwnedPart:GetAttribute("Floor") then
            Impulse = Impulse / 5;
        end;

        v363[1], v363[2], v363[3], v363[4], v363[5] = v, OwnedPart, CFrame2, Impulse, OwnedPart.Size;
        table_create_ret[i] = v363;
    end;

    for i, v in table_create_ret do
        local v366 = v[1];
        local v367 = v[2];
        local v368 = v[4];
        local v369;

        if v366.UID then
            v369 = v366.Blocked or false;
        else
            v369 = u1.Blocked(v367, v366.CFrame, v368, u1.Behind(table_create_ret, i));
        end;

        local v370;

        if u332.Radial then
            v370 = nil;
        else
            v370 = u332.CFrame.Position or nil;
        end;

        u1.Fling(v367, v366, v368, v366.Seed, v370, v369);
    end;

    if not (u333 or u332.Burn) then
        cutSound(u332, v341, v342, v334, v343, v345, v344);
    end;
end;

local function mine(p371, p372) -- Line: 1582
    -- upvalues: u2 (copy)
    if p371.Fresh then
        return false;
    end;

    local Driven = p371.Driven;
    local v373 = p371.Calm and p371.Led;

    if not (v373 and (not Driven or Driven < v373)) then
        v373 = Driven;
    end;

    local v374;

    if v373 == nil then
        v374 = false;
    else
        v374 = p372 - v373 < u2.PushGrace;
    end;

    return v374;
end;

local function glide(p375, p376, p377, p378, p379) -- Line: 1594
    -- upvalues: u7 (copy)
    p375.Ease = {
        p376,
        p377,
        p378,
        p379
    };

    if not p375.Easing then
        p375.Easing = true;
        table.insert(u7, p375);
    end;
end;

local function solid(p380, p381) -- Line: 1602
    -- upvalues: u1 (copy)
    if p380.Ghost then
        p380.Ghost = nil;
        p381.CollisionGroup = u1.DebrisGroup;
    end;
end;

local function settle(p382, p383, p384, p385, p386) -- Line: 1609
    -- upvalues: u10 (copy), u1 (copy), u2 (copy), u7 (copy)
    p382.Asleep = true;
    p382.Calm = true;
    p382.Soft = nil;
    p382.Predicted = nil;
    p382.Target = nil;
    p382.SinkBase = nil;
    u10[p382] = nil;

    if p382.Fresh then
        u1.Harden(p383, p382, p385, true);
    end;

    p383.Anchored = true;
    p383.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    p383.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    local CFrame2 = p383.CFrame;
    local Magnitude = (CFrame2.Position - p384.Position).Magnitude;
    local Far = p382.Far;
    p382.Far = nil;

    if p386 or (Far or u2.SnapDistance < Magnitude) then
        p383.CFrame = p384;
        p382.Ease = nil;

        if p382.Ghost then
            p382.Ghost = nil;
            p383.CollisionGroup = u1.DebrisGroup;
        end;
    else
        if u2.GhostDistance < Magnitude and not p382.Ghost then
            p382.Ghost = true;
            p383.CollisionGroup = u1.FreshGroup;
        end;

        p382.Ease = {
            CFrame2,
            p384,
            p385,
            (math.clamp(Magnitude * u2.EasePerStud, u2.EaseTime, u2.EaseMax))
        };

        if not p382.Easing then
            p382.Easing = true;
            table.insert(u7, p382);
        end;
    end;
end;

local function applyFinal(p387) -- Line: 1640
    -- upvalues: Net (copy), u5 (copy), u1 (copy), u10 (copy), settle (copy), u38 (copy), u18 (copy), u19 (ref)
    local os_clock_ret = os.clock();

    for _, v in Net.decodeFinal(p387) do
        local v388 = u5[v.UID];
        local v389;

        if v388 then
            v389 = v388.OwnedPart;

            if not v389 or u1.chunks[v389] ~= v388 then
                v389 = nil;
            end;
        else
            v389 = v388;
        end;

        if v389 and v388.Waiting then
            v388.Waiting = nil;
            v389.LocalTransparencyModifier = 0;
            local CFrame2 = v.CFrame;
            v388.Asleep = true;
            v388.Calm = true;
            v388.Soft = nil;
            v388.Predicted = nil;
            v388.Target = nil;
            v388.SinkBase = nil;
            u10[v388] = nil;

            if v388.Fresh then
                u1.Harden(v389, v388, os_clock_ret, true);
            end;

            v389.Anchored = true;
            v389.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            v389.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
            local _ = (v389.CFrame.Position - CFrame2.Position).Magnitude;
            local _ = v388.Far;
            v388.Far = nil;
            v389.CFrame = CFrame2;
            v388.Ease = nil;

            if v388.Ghost then
                v388.Ghost = nil;
                v389.CollisionGroup = u1.DebrisGroup;
            end;
        elseif v389 and not v388.Pending then
            settle(v388, v389, v.CFrame, os_clock_ret, false);
        elseif not v388 then
            local v390 = u38.Pose[v.UID];

            if v390 then
                v390.CFrame = v.CFrame;
                v390.Awake = false;
                v390.Sample = nil;

                if u18[v.UID] then
                    u18[v.UID] = nil;
                    u19 = u19 - 1;
                end;
            end;
        end;
    end;
end;

local function rouse(p391, p392, p393, p394, p395) -- Line: 1666
    -- upvalues: u10 (copy), farFrom (copy), u93 (copy), u1 (copy), u6 (copy)
    if p391.Ease then
        p392.CFrame = p391.Ease[2];
        p391.Ease = nil;
    end;

    if p391.SinkBase then
        p392.CFrame = p391.SinkBase;
        p391.SinkBase = nil;
        u10[p391] = nil;
    end;

    local Predicted = p391.Predicted;
    p391.Predicted = nil;
    p391.Target = nil;
    p391.Seq = nil;
    p391.Soft = nil;

    if p391.Asleep then
        p391.Asleep = false;
        p391.Far = farFrom(p392.Position) or nil;
    end;

    if not p391.Far and u93 < p392.Position.Y then
        p391.Far = true;
    end;

    if not p391.Far then
        if p392.Anchored then
            p391.Ghost = nil;
            u1.Loosen(p392, p391);
        end;

        local v396 = p393.Magnitude > u1.FreshSpeed;

        if v396 or not Predicted then
            p392.AssemblyLinearVelocity = p393;
            p392.AssemblyAngularVelocity = p394;
        end;

        if v396 then
            p391.Calm = nil;
            u1.Freshen(p392, p391, p395);
        end;
    end;

    p391.Seen = p395;

    if not p391.Moving then
        p391.Moving = true;
        table.insert(u6, p391);
    end;
end;

function u38.fresh(p397, p398) -- Line: 1707
    -- upvalues: u38 (copy)
    local Pose = u38.Pose;
    local v399 = Pose[p397];

    if v399.Gone or not v399.Awake then
        return true, p398;
    end;

    Pose[p397] = nil;
    local Sample = v399.Sample;

    if not (Sample and (not p398 or Sample[4] > p398[4])) then
        Sample = p398;
    end;

    return false, Sample;
end;

function u38.place(p400, p401, p402, p403, p404) -- Line: 1721
    -- upvalues: u38 (copy), u1 (copy), u5 (copy), u10 (copy), u2 (copy), rouse (copy)
    local Pose = u38.Pose;
    local v405 = Pose[p402];
    Pose[p402] = nil;
    u1.Loosen(p401, p400);
    p401.Anchored = true;
    p400.Asleep = true;

    if v405 and v405.Gone then
        u5[p402] = nil;
        u1.DropChunk(p401);

        return;
    end;

    if not (v405 and (not v405.Awake and v405.CFrame)) then
        local EarlyLife = u2.EarlyLife;
        local v406;

        if v405 then
            v406 = v405.Sample;
        else
            v406 = v405;
        end;

        if not (v406 and (not p403 or v406[4] > p403[4])) then
            v406 = p403;
        end;

        if not (v406 and (p404 - v406[4] < EarlyLife and v406)) then
            v406 = nil;
        end;

        local v407 = not v406 and (v405 and (v405.CFrame and (v405.At and p404 - v405.At < EarlyLife))) and {
            v405.CFrame,
            v405.Velocity or Vector3.new(0, 0, 0),
            v405.Angular or Vector3.new(0, 0, 0),
            v405.At
        } or v406;

        if v407 then
            p401.CFrame = v407[1];
            rouse(p400, p401, v407[2], v407[3], p404);

            return;
        end;

        p401.CFrame = u1.HideAt(p401);
        p401.LocalTransparencyModifier = 1;
        p400.Waiting = p404;

        return;
    end;

    local CFrame2 = v405.CFrame;
    p400.Asleep = true;
    p400.Calm = true;
    p400.Soft = nil;
    p400.Predicted = nil;
    p400.Target = nil;
    p400.SinkBase = nil;
    u10[p400] = nil;

    if p400.Fresh then
        u1.Harden(p401, p400, p404, true);
    end;

    p401.Anchored = true;
    p401.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
    p401.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    local _ = (p401.CFrame.Position - CFrame2.Position).Magnitude;
    local _ = p400.Far;
    p400.Far = nil;
    p401.CFrame = CFrame2;
    p400.Ease = nil;

    if p400.Ghost then
        p400.Ghost = nil;
        p401.CollisionGroup = u1.DebrisGroup;
    end;
end;

local function foresee(p408, p409, p410) -- Line: 1756
    -- upvalues: u10 (copy), u1 (copy), u6 (copy)
    if p408.Asleep then
        local Ease = p408.Ease;

        if Ease then
            p409.CFrame = Ease[2];
            p408.Ease = nil;
        end;

        if p408.SinkBase then
            p409.CFrame = p408.SinkBase;
            p408.SinkBase = nil;
            u10[p408] = nil;
        end;

        p408.Rest = p409.CFrame;
        p408.Asleep = false;
        p408.Predicted = p410;
        p408.Seen = p410;
        p408.Target = nil;
        p408.Ghost = nil;
        u1.Loosen(p409, p408);

        if not p408.Moving then
            p408.Moving = true;
            table.insert(u6, p408);
        end;
    else
        if p408.Soft then
            p408.Soft = nil;
            p408.Ease = nil;
            p408.Target = nil;
            u1.Loosen(p409, p408);

            return;
        end;

        if p408.Predicted then
            p408.Predicted = p410;
        end;
    end;
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
local u411 = { { 0, 0 }, { 1, 1 }, { 1, -1 }, { -1, 1 }, { -1, -1 }, { 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 } };
local u412 = {};
local u413 = 1;

local function baseBottom(p414, p415) -- Line: 1792
    local Size = p414.Size;

    return p415.Y - (math.abs(p415.RightVector.Y) * Size.X + math.abs(p415.UpVector.Y) * Size.Y + math.abs(p415.LookVector.Y) * Size.Z) / 2;
end;

local function supportUnder(p416, p417) -- Line: 1797
    -- upvalues: u2 (copy), u411 (copy), RaycastParams_new_ret (copy), u1 (copy)
    local Size = p416.Size;
    local v418 = { p417.RightVector, p417.UpVector, p417.LookVector };
    local v419 = { Size.X / 2, Size.Y / 2, Size.Z / 2 };
    local v420 = 1;
    local v421 = math.abs(v418[2].Y) > math.abs(v418[v420].Y) and 2 or v420;
    local v422 = math.abs(v418[3].Y) > math.abs(v418[v421].Y) and 3 or v421;
    local v423 = v422 == 1 and 2 or 1;
    local v424 = v422 == 3 and 2 or 3;
    local v425 = 0 + math.abs(v418[1].Y) * v419[1] + math.abs(v418[2].Y) * v419[2] + math.abs(v418[3].Y) * v419[3];
    local Position = p417.Position;
    local v426 = Position.Y - v425;
    local v427 = Position.Y + v425;
    local v428 = v426 - u2.SinkMax;
    local SinkSpread = u2.SinkSpread;
    local v429 = {};

    for _, v in u411 do
        local v430 = (v418[v423] * (v[1] * v419[v423]) + v418[v424] * (v[2] * v419[v424])) * SinkSpread;
        local Vector3_new_ret = Vector3.new(Position.X + v430.X, v427 + 0.1, Position.Z + v430.Z);
        local v431 = nil;

        for i = 1, 4 do
            if Vector3_new_ret.Y <= v428 then
                break;
            end;

            local v432 = workspace:Raycast(Vector3_new_ret, Vector3.new(0, v428 - Vector3_new_ret.Y, 0), RaycastParams_new_ret);

            if not v432 then
                break;
            end;

            local Instance2 = v432.Instance;
            local v433;

            if Instance2 == p416 then
                v433 = false;
            else
                v433 = u1.chunks[Instance2];
            end;

            local v434;

            if Instance2 == p416 then
                Vector3_new_ret = v432.Position - Vector3.new(0, 0.01, 0);
                v434 = i;
            elseif v433 then
                local v435 = v433.SinkBase or Instance2.CFrame;
                local Size2 = Instance2.Size;

                if v435.Y - (math.abs(v435.RightVector.Y) * Size2.X + math.abs(v435.UpVector.Y) * Size2.Y + math.abs(v435.LookVector.Y) * Size2.Z) / 2 >= Position.Y then
                    Vector3_new_ret = v432.Position - Vector3.new(0, 0.01, 0);
                    v434 = i;
                else
                    if Instance2.Transparency < 0.95 and Instance2.LocalTransparencyModifier < 0.99 then
                        v431 = v432.Position.Y;
                        break;
                    end;

                    RaycastParams_new_ret:AddToFilter(Instance2);
                    v434 = i;
                end;
            else
                if Instance2.Transparency < 0.95 and Instance2.LocalTransparencyModifier < 0.99 then
                    v431 = v432.Position.Y;
                    break;
                end;

                RaycastParams_new_ret:AddToFilter(Instance2);
                v434 = i;
            end;
        end;

        if v431 then
            table.insert(v429, v431);
        end;
    end;

    if #v429 == 0 then
        return nil, v426;
    end;

    table.sort(v429);

    return v429[math.max(#v429 - 1, 1)], v426;
end;

local function sinkScan(p436) -- Line: 1852
    -- upvalues: u9 (copy), Shatter (copy), u2 (copy), u412 (copy), u413 (ref), u10 (copy), u1 (copy), u5 (copy), RaycastParams_new_ret (copy)
    for i = #u9, 1, -1 do
        local v437 = u9[i];
        local v438;

        if v437[3] < p436 then
            if Shatter.Covers(v437[1]) then
                v437[3] = p436 + u2.SinkGrace;
                v438 = i;
            else
                table.remove(u9, i);
                v438 = i;
            end;
        else
            v438 = i;
        end;
    end;

    table.clear(u412);
    u413 = 1;

    if #u9 == 0 and next(u10) == nil then
        return;
    end;

    for i in u10 do
        local OwnedPart = i.OwnedPart;

        if not OwnedPart or u1.chunks[OwnedPart] ~= i then
            OwnedPart = nil;
        end;

        if not OwnedPart then
            u10[i] = nil;
        end;
    end;

    for _, v in u5 do
        local OwnedPart = v.OwnedPart;

        if not OwnedPart or u1.chunks[OwnedPart] ~= v then
            OwnedPart = nil;
        end;

        if OwnedPart and (v.Asleep and not (v.Ease or (v.Pending or (v.Far or v.Soft)))) then
            local Position = (v.SinkBase or OwnedPart.CFrame).Position;
            local v439 = v;
            local v440 = false;

            for _, v2 in u9 do
                local v441 = Position - v2[1];

                if math.abs(v441.Y) < v2[2] and v441.X * v441.X + v441.Z * v441.Z < v2[2] * v2[2] then
                    v440 = true;
                    break;
                end;
            end;

            if v440 or v439.SinkBase then
                table.insert(u412, { v439, v440 });
            end;
        end;
    end;

    local v442 = {};

    for _, v in { "Live", "Thrown", "ShatterBowls" } do
        local v443 = workspace:FindFirstChild(v);

        if v443 then
            table.insert(v442, v443);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v442;
end;

local function sinkStep(p444) -- Line: 1901
    -- upvalues: u413 (ref), u412 (copy), u11 (ref), u2 (copy), sinkScan (copy), u1 (copy), supportUnder (copy), u10 (copy), u7 (copy)
    if u413 > #u412 and p444 - u11 >= u2.SinkEvery then
        u11 = p444;
        sinkScan(p444);
    end;

    local os_clock_ret = os.clock();

    while u413 <= #u412 and os.clock() - os_clock_ret < u2.SinkBudget do
        local v445 = u412[u413];
        u413 = u413 + 1;
        local v446 = v445[1];
        local v447 = v445[2];
        local OwnedPart = v446.OwnedPart;

        if not OwnedPart or u1.chunks[OwnedPart] ~= v446 then
            OwnedPart = nil;
        end;

        if OwnedPart and (v446.Asleep and not (v446.Ease or (v446.Pending or (v446.Far or v446.Soft)))) then
            local v448 = v446.SinkBase or OwnedPart.CFrame;
            local v449 = v446.SinkBase and (v448.Y - OwnedPart.CFrame.Y or 0) or 0;
            local v450;

            if v447 then
                local v451, v452 = supportUnder(OwnedPart, v448);

                if v451 then
                    local math_clamp_ret = math.clamp(v452 - v451, 0, u2.SinkMax);
                    v450 = math_clamp_ret < u2.SinkMin and 0 or math_clamp_ret;
                else
                    v450 = v449;
                end;
            else
                v450 = 0;
            end;

            if math.abs(v450 - v449) > 0.05 then
                v446.SinkBase = v450 > 0 and v448 and v448 or nil;
                u10[v446] = v450 > 0 and true or nil;
                v446.Ease = {
                    OwnedPart.CFrame,
                    v448 - Vector3.new(0, v450, 0),
                    p444,
                    u2.SinkEase
                };

                if not v446.Easing then
                    v446.Easing = true;
                    table.insert(u7, v446);
                end;
            end;
        end;
    end;
end;

local function stretchSinks(p453, p454, p455) -- Line: 1937
    -- upvalues: Shatter (copy), u2 (copy), u9 (copy)
    local v456 = Shatter.RunOn * u2.SinkJoin;

    for _, v in u9 do
        local v457 = v[1] - p453;

        if Vector2.new(v457.X, v457.Z).Magnitude < (v[4] + p454) * v456 then
            v[3] = math.max(v[3], p455);
        end;
    end;
end;

local function reaches(p458, p459) -- Line: 1947
    local CFrame2 = p458.CFrame;
    local Size = p458.Size;

    return CFrame2.Y + (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2 >= p459 + 0.1;
end;

local function predict(p460) -- Line: 1952
    -- upvalues: u1 (copy), Players (copy), u5 (copy), u2 (copy), u7 (copy), foresee (copy)
    local overlapParams = u1.overlapParams;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local v461;

    if LocalPlayer then
        v461 = LocalPlayer:FindFirstChild("HumanoidRootPart");
    else
        v461 = LocalPlayer;
    end;

    if not (v461 and (overlapParams and next(u5) ~= nil)) then
        return;
    end;

    local v462 = LocalPlayer:FindFirstChildOfClass("Humanoid");
    local v463 = v462 and (v462.MoveDirection or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
    local AssemblyLinearVelocity = v461.AssemblyLinearVelocity;
    local Vector3_new_ret = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);
    local Magnitude = Vector3_new_ret.Magnitude;
    local Magnitude2 = AssemblyLinearVelocity.Magnitude;

    if math.max(u2.PlowKick, (v462 and (v462.WalkSpeed or 0) or 0) + u2.PlowMargin) < Magnitude and Magnitude2 == Magnitude2 then
        local Position = v461.Position;
        local v464 = u2.PredictReach * 2;
        local v465 = v464 + math.min(Magnitude2, u1.MaxLaunch) * u2.RushLead;
        local v466 = Position + AssemblyLinearVelocity * (u2.RushLead / 2);
        local v467 = Magnitude > 1 and CFrame.lookAt(v466, v466 + AssemblyLinearVelocity) or CFrame.new(v466);
        local chunks = u1.chunks;

        for _, v in workspace:GetPartBoundsInBox(v467, Magnitude > 1 and Vector3.new(v464, v464, v465) or Vector3.new(v464, v465, v464), overlapParams) do
            local v468 = chunks[v];

            if v468 and (v468.UID and not (v468.Pending or (v468.Far or v468.Fade))) then
                if v468.Asleep then
                    if not v468.Ghost then
                        v468.Ghost = true;
                        v.CollisionGroup = u1.FreshGroup;
                    end;

                    local Ease = v468.Ease;

                    if Ease then
                        if Ease[5] then
                            Ease[3] = p460;
                        end;
                    else
                        local CFrame2 = v.CFrame;
                        v468.Ease = {
                            CFrame2,
                            CFrame2,
                            p460,
                            u2.GhostHold
                        };

                        if not v468.Easing then
                            v468.Easing = true;
                            table.insert(u7, v468);
                        end;

                        v468.Ease[5] = true;
                    end;
                else
                    if v468.Soft then
                        foresee(v468, v, p460);
                    end;

                    u1.Freshen(v, v468, p460);
                end;
            end;
        end;

        return;
    end;

    local WalkWake = u1.WalkWake;
    local WalkPush = u1.WalkPush;

    if not (WalkWake or WalkPush) then
        return;
    end;

    local v469 = nil;

    if v463.X * v463.X + v463.Z * v463.Z > 0.01 and Magnitude <= v462.WalkSpeed + 2 then
        v469 = Vector3.new(v463.X, 0, v463.Z).Unit;
        local v470 = Vector3_new_ret:Dot(v469);
        Magnitude = math.max(v470, v462.WalkSpeed);
    elseif u2.PredictSpeed <= Magnitude then
        v469 = Vector3_new_ret / Magnitude;
    end;

    if not v469 or Magnitude < u2.PredictSpeed then
        return;
    end;

    local math_min_ret = math.min(Magnitude, u2.PlowMax);
    local Position = v461.Position;
    local PredictReach = u2.PredictReach;
    local v471 = math_min_ret * u2.PredictLead;
    local v472 = Position + v469 * (v471 / 2);
    local v473 = Position.Y - 1;
    local chunks = u1.chunks;
    local v474 = Vector3.new(1, 1, 1) * u2.PredictCluster;

    for _, v in workspace:GetPartBoundsInBox(CFrame.lookAt(v472, v472 + v469), Vector3.new(PredictReach * 2, 6, PredictReach * 2 + v471), overlapParams) do
        local v475 = chunks[v];

        if v475 and (v475.UID and not (v475.Pending or (v475.Far or v475.Fade))) then
            local CFrame2 = v.CFrame;
            local Size = v.Size;

            if CFrame2.Y + (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2 >= v473 + 0.1 and (not v475.Asleep or WalkWake) then
                foresee(v475, v, p460);

                if WalkPush then
                    v475.Led = p460;
                end;

                local CFrame3 = v.CFrame;
                local Size2 = v.Size;
                local v476 = CFrame3.Position - Position;
                local v477 = v476:Dot(v469);
                local v478 = Vector3.new(v476.X, 0, v476.Z) - v469 * v477;
                local Magnitude3 = v478.Magnitude;
                local PlowReach = u2.PlowReach;

                if WalkPush and not (v475.Fresh or (v477 <= -0.5 or v477 >= PlowReach + u1.Extent(CFrame3, Size2, v469))) and Magnitude3 < PlowReach + u1.Extent(CFrame3, Size2, Magnitude3 > 0.05 and v478 / Magnitude3 or v469:Cross(Vector3.new(0, 1, 0))) then
                    local v479 = Magnitude3 > 0.3 and v478 / Magnitude3 or v469:Cross(Vector3.new(0, 1, 0)) * ((v475.UID or 0) % 2 == 0 and 1 or -1);
                    v475.Drive = v469 * math_min_ret;
                    v475.Aside = v479 * (math_min_ret * u2.PlowSide);
                    v475.DriveUntil = p460 + u2.PredictEvery * 1.5;
                    v475.Driven = p460;
                    local AssemblyLinearVelocity2 = v.AssemblyLinearVelocity;
                    local v480 = u1.Enforce(u1.Enforce(AssemblyLinearVelocity2, v475.Drive), v475.Aside);

                    if v480 ~= AssemblyLinearVelocity2 then
                        v.AssemblyLinearVelocity = v480;
                    end;
                end;

                if WalkWake and p460 - (v475.ClusterAt or 0) >= u2.ClusterEvery then
                    v475.ClusterAt = p460;

                    for _, v2 in workspace:GetPartBoundsInBox(CFrame3, Size2 + v474, overlapParams) do
                        local v481 = chunks[v2];

                        if v481 and (v481 ~= v475 and (v481.UID and not (v481.Pending or (v481.Far or v481.Fade)))) then
                            local CFrame4 = v2.CFrame;
                            local Size3 = v2.Size;

                            if CFrame4.Y + (math.abs(CFrame4.RightVector.Y) * Size3.X + math.abs(CFrame4.UpVector.Y) * Size3.Y + math.abs(CFrame4.LookVector.Y) * Size3.Z) / 2 >= v473 + 0.1 then
                                if WalkPush then
                                    v481.Led = p460;
                                end;

                                if v481.Asleep or v481.Predicted then
                                    foresee(v481, v2, p460);
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

local u482 = {};
local u483 = nil;
local u484 = nil;
local u485 = nil;

local function dashGhost(u486) -- Line: 2072
    -- upvalues: Players (copy), u483 (ref), u2 (copy), u482 (copy), u1 (copy), u7 (copy), u485 (ref), u484 (ref)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local v487;

    if LocalPlayer then
        v487 = LocalPlayer:FindFirstChild("HumanoidRootPart");
    else
        v487 = LocalPlayer;
    end;

    local v488 = false;

    if v487 then
        if LocalPlayer:FindFirstChild("Plough") then
            v488 = true;
        elseif v487:FindFirstChildWhichIsA("BodyVelocity") then
            for _, child in v487:GetChildren() do
                if child:IsA("BodyVelocity") and child:GetAttribute("Plough") then
                    v488 = true;
                    break;
                end;
            end;
        end;
    end;

    if v488 then
        u483 = u483 or u486;

        if u486 - u483 > u2.DashGhostMax then
            v488 = false;
        end;
    else
        u483 = nil;
    end;

    if not v488 then
        if next(u482) then
            for i in u482 do
                u1.Unghost(i);
            end;

            table.clear(u482);
        end;

        if u2.RidePlough then
            u2.RidePlough();
        end;

        return;
    end;

    local overlapParams = u1.overlapParams;

    if not overlapParams then
        return;
    end;

    local AssemblyLinearVelocity = v487.AssemblyLinearVelocity;
    local Vector3_new_ret = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);
    local Magnitude = Vector3_new_ret.Magnitude;
    local v489 = Magnitude > 1 and Vector3_new_ret / Magnitude or v487.CFrame.LookVector * Vector3.new(1, 0, 1);

    if v489.Magnitude < 0.1 then
        return;
    end;

    local Unit = v489.Unit;
    local Position = v487.Position;
    local v490 = u2.DashGhostReach + Magnitude * u2.DashGhostLead;
    local v491 = Position + Unit * (v490 / 2 - 1);
    local u492 = Position.Y - 1;
    local chunks = u1.chunks;

    local function pass(p493) -- Line: 2126
        -- upvalues: chunks (copy), u1 (ref), u486 (copy), u2 (ref), u7 (ref), u492 (copy), u482 (ref)
        local v494 = chunks[p493];

        if v494 then
            if not v494.Asleep then
                u1.Freshen(p493, v494, u486);

                return;
            end;

            if p493.CollisionGroup ~= u1.FreshGroup then
                v494.Ghost = true;
                p493.CollisionGroup = u1.FreshGroup;
            end;

            if v494.Ghost then
                local Ease = v494.Ease;

                if not Ease then
                    local CFrame2 = p493.CFrame;
                    v494.Ease = {
                        CFrame2,
                        CFrame2,
                        u486,
                        u2.GhostHold
                    };

                    if not v494.Easing then
                        v494.Easing = true;
                        table.insert(u7, v494);
                    end;

                    v494.Ease[5] = true;

                    return;
                end;

                if Ease[5] then
                    Ease[3] = u486;
                end;
            end;
        elseif p493.CanCollide and p493.CollisionGroup ~= u1.FreshGroup then
            local CFrame2 = p493.CFrame;
            local Size = p493.Size;

            if CFrame2.Y + (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2 >= u492 + 0.1 and not u1.IsSturdy(p493) then
                u1.Unghost(p493);
                u1.Ghost(p493);
                u482[p493] = true;
            end;
        end;
    end;

    local function loose(p495) -- Line: 2153
        -- upvalues: u1 (ref), u492 (copy), pass (copy)
        local CollisionGroup = p495.CollisionGroup;

        if (CollisionGroup == u1.DebrisGroup or CollisionGroup == u1.RubbleGroup) and p495.CanCollide then
            local CFrame2 = p495.CFrame;
            local Size = p495.Size;

            if CFrame2.Y + (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2 >= u492 + 0.1 then
                pass(p495);
            end;
        end;
    end;

    if u485 ~= LocalPlayer or not u484 then
        u484 = OverlapParams.new();
        u484.FilterType = Enum.RaycastFilterType.Exclude;
        u484.FilterDescendantsInstances = { LocalPlayer, workspace:FindFirstChild("Live") };
        u485 = LocalPlayer;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(v491, v491 + Unit);
    local Vector3_new_ret2 = Vector3.new(u2.DashGhostWidth, 6, v490);
    local CFrame_new_ret = CFrame.new(Position);
    local Vector3_new_ret3 = Vector3.new(u2.DashGhostNear, 6, u2.DashGhostNear);

    for _, v in workspace:GetPartBoundsInBox(CFrame_lookAt_ret, Vector3_new_ret2, overlapParams) do
        pass(v);
    end;

    for _, v in workspace:GetPartBoundsInBox(CFrame_new_ret, Vector3_new_ret3, overlapParams) do
        pass(v);
    end;

    for _, v in u1.LiveAt(CFrame_lookAt_ret, Vector3_new_ret2) do
        pass(v);
    end;

    for _, v in u1.LiveAt(CFrame_new_ret, Vector3_new_ret3) do
        pass(v);
    end;

    for _, v in workspace:GetPartBoundsInBox(CFrame_lookAt_ret, Vector3_new_ret2, u484) do
        local CollisionGroup = v.CollisionGroup;

        if (CollisionGroup == u1.DebrisGroup or CollisionGroup == u1.RubbleGroup) and v.CanCollide then
            local CFrame2 = v.CFrame;
            local Size = v.Size;

            if CFrame2.Y + (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2 >= u492 + 0.1 then
                pass(v);
            end;
        end;
    end;

    for _, v in workspace:GetPartBoundsInBox(CFrame_new_ret, Vector3_new_ret3, u484) do
        local CollisionGroup = v.CollisionGroup;

        if (CollisionGroup == u1.DebrisGroup or CollisionGroup == u1.RubbleGroup) and v.CanCollide then
            local CFrame2 = v.CFrame;
            local Size = v.Size;

            if CFrame2.Y + (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2 >= u492 + 0.1 then
                pass(v);
            end;
        end;
    end;

    if u2.RidePlough then
        u2.RidePlough(CFrame_lookAt_ret, Vector3_new_ret2, CFrame_new_ret, Vector3_new_ret3, u492);
    end;
end;

local u496 = nil;
local u497 = 0;
local u498 = {};
local u499 = {};

local function passStep(p500) -- Line: 2197
    -- upvalues: u499 (copy), u2 (copy), u5 (copy), u1 (copy), Players (copy), u496 (ref), u483 (ref), u497 (ref), u7 (copy), u498 (copy), Event (copy), Net (copy)
    for i, v in u499 do
        if p500 - v >= u2.PassRestore then
            u499[i] = nil;
            local v501;

            if u5[i.UID] == i then
                v501 = i.OwnedPart;

                if not v501 or u1.chunks[v501] ~= i then
                    v501 = nil;
                end;
            else
                v501 = false;
            end;

            if v501 then
                v501.LocalTransparencyModifier = 0;
            end;
        end;
    end;

    local overlapParams = u1.overlapParams;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local v502;

    if LocalPlayer then
        v502 = LocalPlayer:FindFirstChild("HumanoidRootPart");
    else
        v502 = LocalPlayer;
    end;

    if not (overlapParams and v502) then
        u496 = nil;

        return;
    end;

    local v503 = LocalPlayer:FindFirstChildOfClass("Humanoid");
    local AssemblyLinearVelocity = v502.AssemblyLinearVelocity;
    local Vector3_new_ret = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z);
    local Magnitude = Vector3_new_ret.Magnitude;

    if not (Magnitude == Magnitude and Magnitude >= 1 and (u483 or math.max(u2.PlowKick, (v503 and v503.WalkSpeed or 0) + u2.PlowMargin) < Magnitude)) then
        u496 = nil;

        return;
    end;

    local Position = v502.Position;
    local v504 = Vector3_new_ret / Magnitude;
    local v505 = u496;

    if not (v505 and (p500 - u497 <= u2.PassGap and (v505 - Position).Magnitude <= Magnitude * u2.PassGap + 4)) then
        v505 = Position - v504;
    end;

    u496 = Position;
    u497 = p500;
    local v506 = u1.Lane(v505, Position + Vector3_new_ret * u2.PassLead, v504, u2.PassHalf, u2.PassLow, u2.PassTop);
    local chunks = u1.chunks;

    for _, v in workspace:GetPartBoundsInBox(v506.CFrame, v506.Size, overlapParams) do
        local v507 = chunks[v];

        if v507 and (v507.UID and (u5[v507.UID] == v507 and not (u499[v507] or (v507.Pending or (v507.Fade or (v.LocalTransparencyModifier ~= 0 or not u1.LaneHit(v506, v.CFrame, v.Size))))))) then
            u499[v507] = p500;
            v.LocalTransparencyModifier = 1;

            if not v507.Ghost then
                v507.Ghost = true;
                v.CollisionGroup = u1.FreshGroup;
            end;

            local Ease = v507.Ease;

            if Ease then
                if Ease[5] then
                    Ease[3] = p500;
                end;
            else
                local CFrame2 = v.CFrame;
                v507.Ease = {
                    CFrame2,
                    CFrame2,
                    p500,
                    u2.GhostHold
                };

                if not v507.Easing then
                    v507.Easing = true;
                    table.insert(u7, v507);
                end;

                v507.Ease[5] = true;
            end;

            table.insert(u498, v507.UID);
        end;
    end;

    if #u498 > 0 then
        Event:FireServer("pass", Net.encodeGone(u498));
        table.clear(u498);
    end;
end;

local function applyWake(p508) -- Line: 2258
    -- upvalues: u1 (copy), u2 (copy), Net (copy), u5 (copy), u38 (copy), rouse (copy), u147 (copy)
    local os_clock_ret = os.clock();
    local v509 = u1.WalkPush and u1.FreshSpeed or u2.SoundKnock;
    local v510 = 0;
    local v511 = Vector3.new(0, 0, 0);
    local v512 = 0;
    local v513 = nil;

    for _, v in Net.decodeWake(p508) do
        local v514 = u5[v.UID];
        local v515;

        if v514 then
            v515 = v514.OwnedPart;

            if not v515 or u1.chunks[v515] ~= v514 then
                v515 = nil;
            end;
        else
            v515 = v514;
        end;

        if v514 then
            if v515 and not (v514.Pending or v514.Waiting) then
                if not v514.Far and v509 <= v.Velocity.Magnitude then
                    local Size = v515.Size;
                    local v516 = Size.X * Size.Y * Size.Z;
                    v510 = v510 + 1;
                    v511 = v511 + v515.Position * v516;
                    v512 = v512 + v516;
                    v513 = v513 or {};
                    local v517 = u1.burnt[v515];
                    local v518 = u2.SoundMaterials[(v517 and v517[2] or v515.Material).Name] or u2.SoundMaterial;
                    v513[v518] = (v513[v518] or 0) + v516;
                end;

                rouse(v514, v515, v.Velocity, v.Angular, os_clock_ret);
            end;
        else
            local v519 = u38.Pose[v.UID];

            if v519 then
                v519.Awake = true;
            end;
        end;
    end;

    if v510 > 0 and v512 > 0 then
        local SoundMaterial = u2.SoundMaterial;
        local v520 = 0;

        for i, v in v513 do
            if v520 < v then
                SoundMaterial = i;
                v520 = v;
            end;
        end;

        local SoundHold = u2.SoundHold;
        local v521 = {
            Knock = true,
            Cat = v510 == 1 and "Single" or (v510 < u2.SoundKnockMany and "Light" or "Medium"),
            Pos = v511 / v512,
            Mat = SoundMaterial,
            At = os.clock() + (SoundHold or 0)
        };
        table.insert(u147, v521);
    end;
end;

local function applyGone(p522, p523) -- Line: 2295
    -- upvalues: Net (copy), u5 (copy), u1 (copy), u8 (copy), u38 (copy)
    local os_clock_ret = os.clock();

    for _, v in Net.decodeGone(p522) do
        local v524 = u5[v];
        u5[v] = nil;
        local v525;

        if v524 then
            v525 = v524.OwnedPart;

            if not v525 or u1.chunks[v525] ~= v524 then
                v525 = nil;
            end;
        else
            v525 = v524;
        end;

        if v525 then
            v524.Ease = nil;
            v524.Soft = nil;

            if p523 or (v524.Pending or (v524.Far or v525.LocalTransparencyModifier > 0)) then
                u1.DropChunk(v525);
            else
                if v524.Fresh then
                    u1.Harden(v525, v524, os_clock_ret, true);
                end;

                v525.Anchored = true;
                v524.Asleep = true;
                v524.Start = os_clock_ret;
                v524.Fade = os_clock_ret;
                table.insert(u8, v524);
            end;
        elseif not v524 then
            local v526 = u38.Pose[v];

            if v526 then
                v526.Gone = true;
            end;
        end;
    end;
end;

local function applyChunks(p527) -- Line: 2325
    -- upvalues: Net (copy), u5 (copy), u1 (copy), rouse (copy)
    local os_clock_ret = os.clock();

    for _, v in Net.decodeChunks(p527) do
        local v528 = u5[v.UID];
        local v529;

        if v528 then
            v529 = v528.OwnedPart;

            if not v529 or u1.chunks[v529] ~= v528 then
                v529 = nil;
            end;
        else
            v529 = v528;
        end;

        if v529 and v528.Pending then
            v528.Pending = nil;
            v529.LocalTransparencyModifier = 0;
            v529.CFrame = v.CFrame;

            if v.Awake then
                rouse(v528, v529, v.Velocity, v.Angular, os_clock_ret);
            end;
        end;
    end;

    for i, v in u5 do
        if v.Pending then
            u5[i] = nil;
            local OwnedPart = v.OwnedPart;

            if not OwnedPart or u1.chunks[OwnedPart] ~= v then
                OwnedPart = nil;
            end;

            if OwnedPart then
                u1.DropChunk(OwnedPart);
            end;
        end;
    end;
end;

local function applyRestore(p530, p531) -- Line: 2350
    -- upvalues: Net (copy), u1 (copy)
    if type(p530) == "buffer" then
        p530 = Net.decodeIds(p530);
    end;

    local os_clock_ret = os.clock();

    for i, v in p530 do
        local v532 = u1.byId[v];

        if v532 then
            u1.RestorePart(v532);
        end;

        if p531 and (i < #p530 and p531 < os.clock() - os_clock_ret) then
            return table.move(p530, i + 1, #p530, 1, {});
        end;
    end;

    return nil;
end;

local u533 = {};

local function showSupport(p534) -- Line: 2369
    -- upvalues: u533 (copy), u1 (copy), u2 (copy)
    if type(p534) ~= "table" or type(p534.Building) ~= "string" then
        return;
    end;

    local Building = p534.Building;
    local v535 = u533[Building];

    if v535 then
        u533[Building] = nil;
        v535:Destroy();
    end;

    local v536 = type(p534.Boxes) == "table" and (p534.Boxes or {}) or {};

    if type(p534.Ids) == "table" then
        local byId = u1.byId;

        for _, v in p534.Ids do
            local v537 = byId[v];

            if v537 then
                table.insert(v536, { v537.CFrame, v537.Size });
            end;
        end;
    end;

    local v538;

    if type(p534.Lean) == "table" then
        v538 = p534.Lean or nil;
    else
        v538 = nil;
    end;

    local v539 = v538 and type(v538.Boxes) == "table" and (v538.Boxes or {}) or {};

    if v538 and type(v538.Ids) == "table" then
        local byId = u1.byId;

        for _, v in v538.Ids do
            local v540 = byId[v];

            if v540 then
                table.insert(v539, { v540.CFrame, v540.Size });
            end;
        end;
    end;

    local string_format_ret = string.format("Collapse check, %s: %d of %d pieces have no path to the ground (%.2f ms)", Building, p534.Floating or 0, p534.Nodes or 0, (p534.Cost or 0) * 1000);

    if v538 then
        string_format_ret = string_format_ret .. string.format(", topples (%s) at plane y %.2f, %d pieces, planes tested %d (%.2f ms)", tostring(v538.Cause), tonumber(v538.Plane) or 0, tonumber(v538.Count) or #v539, tonumber(p534.Planes) or 0, (tonumber(p534.LeanCost) or 0) * 1000);
    elseif type(p534.Planes) == "number" then
        string_format_ret = string_format_ret .. string.format(", no topple, planes tested %d, exempt %d (%.2f ms)", p534.Planes, tonumber(p534.Spared) or 0, (tonumber(p534.LeanCost) or 0) * 1000);
    end;

    print(string_format_ret);

    if #v536 == 0 and not v538 then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "DestructionSupport";

    local function glow(p541, p542) -- Line: 2412
        -- upvalues: Folder (copy)
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = p542;
        Part.Transparency = 0.55;
        Part.Size = p541[2] + Vector3.new(0.15, 0.15, 0.15);
        Part.CFrame = p541[1];
        Part.Parent = Folder;
    end;

    for _, v in v536 do
        local Color3_fromRGB_ret = Color3.fromRGB(255, 60, 60);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret;
        Part.Transparency = 0.55;
        Part.Size = v[2] + Vector3.new(0.15, 0.15, 0.15);
        Part.CFrame = v[1];
        Part.Parent = Folder;
    end;

    for _, v in v539 do
        local Color3_fromRGB_ret = Color3.fromRGB(255, 150, 40);
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret;
        Part.Transparency = 0.55;
        Part.Size = v[2] + Vector3.new(0.15, 0.15, 0.15);
        Part.CFrame = v[1];
        Part.Parent = Folder;
    end;

    Folder.Parent = workspace;
    u533[Building] = Folder;
    task.delay(u2.SupportShow, function() -- Line: 2434
        -- upvalues: u533 (ref), Building (copy), Folder (copy)
        if u533[Building] == Folder then
            u533[Building] = nil;
        end;

        Folder:Destroy();
    end);

    if not v538 then
        return;
    end;

    local v543 = type(v538.Hull) == "table" and (v538.Hull or {}) or {};
    local v544 = #v543;

    local function rod(p545, p546, p547, p548) -- Line: 2443
        -- upvalues: Folder (copy)
        local Magnitude = (p546 - p545).Magnitude;

        if Magnitude < 0.05 then
            return;
        end;

        local BoxHandleAdornment = Instance.new("BoxHandleAdornment");
        BoxHandleAdornment.Adornee = workspace.Terrain;
        BoxHandleAdornment.AlwaysOnTop = true;
        BoxHandleAdornment.ZIndex = 5;
        BoxHandleAdornment.Color3 = p548;
        BoxHandleAdornment.Transparency = 0.1;
        BoxHandleAdornment.Size = Vector3.new(p547, p547, Magnitude);
        BoxHandleAdornment.CFrame = CFrame.lookAt((p545 + p546) / 2, p546);
        BoxHandleAdornment.Parent = Folder;
    end;

    for i = 1, v544 > 2 and v544 and v544 or v544 - 1 do
        rod(v543[i], v543[i % v544 + 1], 0.3, Color3.fromRGB(255, 230, 70));
        local _ = i;
    end;

    local Q = v538.Q;
    local D = v538.D;
    local C = v538.C;

    if typeof(Q) == "Vector3" and (typeof(D) == "Vector3" and D.Magnitude > 0.5) then
        local Vector3_new_ret = Vector3.new(-D.Z, 0, D.X);
        local v549 = 6;

        for _, v in v543 do
            local v550 = (v - Q):Dot(Vector3_new_ret);
            local v551 = math.abs(v550) + 4;
            v549 = math.max(v549, v551);
        end;

        rod(Q - Vector3_new_ret * v549, Q + Vector3_new_ret * v549, 0.5, Color3.fromRGB(70, 200, 255));
        local v552 = 10;

        if typeof(C) == "Vector3" then
            local v553 = Vector3.new(C.X, Q.Y, C.Z) - Q;
            v552 = math.max(v552, v553:Dot(D));
        end;

        local v554 = Q + D * v552;
        rod(Q, v554, 0.4, Color3.new(1, 1, 1));
        rod(v554, v554 + CFrame.Angles(0, 2.6179938779914944, 0) * D * 3, 0.4, Color3.new(1, 1, 1));
        rod(v554, v554 + CFrame.Angles(0, -2.6179938779914944, 0) * D * 3, 0.4, Color3.new(1, 1, 1));
    end;
end;

local u555 = {
    craters = {},
    owner = {}
};

function u555.play(p556) -- Line: 2484
    -- upvalues: u1 (copy), u555 (copy), TweenService (copy)
    local TileShatter = u1.TileShatter;

    if not (TileShatter and (type(p556) == "table" and (typeof(p556.Tile) == "Instance" and p556.Tile.Parent))) then
        return;
    end;

    local Id = p556.Id;

    if u555.craters[Id] then
        return;
    end;

    if not (u555.root and u555.root.Parent) then
        u555.root = Instance.new("Folder");
        u555.root.Name = "TileShatterLocal";
        u555.root.Parent = workspace;
    end;

    local v557 = TileShatter.Templates();

    if v557 then
        v557 = v557:FindFirstChild((tostring(p556.Set)));
    end;

    if v557 then
        v557 = v557:FindFirstChild((tostring(p556.Template)));
    end;

    if v557 and TileShatter.Warm then
        TileShatter.Warm(v557);
    end;

    if u555.craters[Id] or not p556.Tile.Parent then
        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = tostring(Id);
    local v558 = TileShatter.Build(p556, Folder, p556.Power, p556.Depth);

    if not v558 or #v558.Pieces == 0 then
        Folder:Destroy();

        return;
    end;

    for i in v558.Tiles do
        local v559 = u555.owner[i];

        if v559 then
            v559 = u555.craters[v559];
        end;

        local v560;

        if v559 then
            v560 = i;

            for _, v in v559.pieces do
                if v.tile == v560 and v.part.Parent then
                    v.part:Destroy();
                end;
            end;

            v559.tiles[v560] = nil;
        else
            v560 = i;
        end;

        u555.owner[v560] = Id;
    end;

    local v561;

    if type(p556.At) == "number" then
        local v562 = workspace:GetServerTimeNow() - p556.At;
        v561 = math.max(0, v562) or (tonumber(p556.Elapsed) or 0);
    else
        v561 = tonumber(p556.Elapsed) or 0;
    end;

    local v563 = tonumber(p556.Life) or TileShatter.Life;
    Folder.Parent = u555.root;
    local u564 = {
        pieces = v558.Pieces,
        tiles = v558.Tiles,
        holder = Folder,
        conns = {}
    };
    u555.craters[Id] = u564;

    for i in v558.Tiles do
        local conns = u564.conns;
        local PropertyChangedSignal = i:GetPropertyChangedSignal("Transparency");
        table.insert(conns, PropertyChangedSignal:Connect(function() -- Line: 2533
            -- upvalues: i (copy), u555 (ref), Id (copy), u564 (copy)
            if i.Transparency < 1 and u555.owner[i] == Id then
                for _, v in u564.pieces do
                    if v.tile == i and v.part.Parent then
                        v.part:Destroy();
                    end;
                end;
            end;
        end));
    end;

    local TweenInfo_new_ret = TweenInfo.new(TileShatter.PopTime, Enum.EasingStyle.Back, Enum.EasingDirection.Out);

    for _, v in v558.Pieces do
        if TileShatter.PopTime <= v561 then
            v.part.CFrame = v.goal;
        else
            TweenService:Create(v.part, TweenInfo_new_ret, {
                CFrame = v.goal
            }):Play();
        end;
    end;

    task.delay(math.max(0, v563 - v561), function() -- Line: 2551
        -- upvalues: u555 (ref), Id (copy), u564 (copy), TileShatter (copy), TweenService (ref), Folder (copy)
        if u555.craters[Id] ~= u564 then
            return;
        end;

        local TweenInfo_new_ret2 = TweenInfo.new(TileShatter.HealTime, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);

        for _, v in u564.pieces do
            if v.part.Parent then
                TweenService:Create(v.part, TweenInfo_new_ret2, {
                    CFrame = v.rest
                }):Play();
            end;
        end;

        task.wait(TileShatter.HealTime);
        local v565 = os.clock() + 3;

        while os.clock() < v565 do
            local v566 = false;

            for i in u564.tiles do
                if u555.owner[i] == Id and (i.Parent and i.Transparency >= 1) then
                    v566 = true;
                    break;
                end;
            end;

            if not v566 then
                break;
            end;

            task.wait(0.05);
        end;

        for _, v in u564.conns do
            v:Disconnect();
        end;

        for i in u564.tiles do
            if u555.owner[i] == Id then
                u555.owner[i] = nil;
            end;
        end;

        u555.craters[Id] = nil;
        Folder:Destroy();
    end);
end;

local u567 = Toss.Player({
    Core = u1,
    Client = u2,
    Smoke = smokeEmit,
    Sound = wantSound,

    Root = function() -- Line: 554, Name: localRoot
        -- upvalues: Players (copy)
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer then
            LocalPlayer = LocalPlayer.Character;
        end;

        if LocalPlayer then
            LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
        end;

        return LocalPlayer;
    end
});

local function handle(p568, u569, p570) -- Line: 2591
    -- upvalues: u38 (copy), u1 (copy), showSupport (copy), applyCut (copy), applyFall (copy), u567 (copy), applyLand (copy), applyFinal (copy), applyWake (copy), applyGone (copy), applyChunks (copy), Net (copy), u29 (ref), u2 (copy), stretchSinks (copy), u9 (copy), Shatter (copy), u147 (copy), u100 (copy), u101 (copy), u115 (ref), u116 (ref), smokeDrop (copy), u5 (copy), u6 (copy), u7 (copy), u8 (copy), u18 (copy), u10 (copy), u412 (copy), u413 (ref), u19 (ref), u21 (copy)
    if u38.Job and not u1.Busy() then
        u38.Job = nil;
    end;

    if p570 == false and (#u38.List > 0 and (p568 == "cut" or (p568 == "fall" or p568 == "land"))) and u38.route(p568, u569) then
        return;
    end;

    if p568 == "support" then
        if not p570 then
            showSupport(u569);
        end;
    else
        if p568 == "cut" then
            applyCut(u569, p570);

            return;
        end;

        if p568 == "fall" then
            applyFall(u569);

            return;
        end;

        if p568 == "toss" then
            u567.apply(u569, p570);

            return;
        end;

        if p568 == "tossLand" then
            u567.applyLand(u569);

            return;
        end;

        if p568 == "land" then
            applyLand(u569, p570);

            return;
        end;

        if p568 == "final" then
            if not p570 then
                applyFinal(u569);
            end;
        elseif p568 == "wake" then
            if not p570 then
                applyWake(u569);
            end;
        else
            if p568 == "gone" or p568 == "vanish" then
                applyGone(u569, p568 == "vanish");

                return;
            end;

            if p568 == "chunks" then
                applyChunks(u569);

                return;
            end;

            if p568 == "restore" then
                if type(u569) == "buffer" then
                    u569 = Net.decodeIds(u569);
                end;

                os.clock();

                for _, v in u569 do
                    local v571 = u1.byId[v];

                    if v571 then
                        u1.RestorePart(v571);
                    end;
                end;

                return;
            end;

            if p568 == "catch" then
                u38.catch(u569);

                return;
            end;

            if p568 == "shatter" then
                if not (p570 or u29) then
                    local Position = u569.Position;
                    local Radius = u569.Radius;

                    if typeof(Position) ~= "Vector3" or type(Radius) ~= "number" then
                        task.spawn(Shatter.Play, u569);

                        return;
                    end;

                    local u572 = (type(u569.Life) == "number" and u569.Life or u2.SinkLife) + u2.SinkGrace;
                    stretchSinks(Position, Radius, os.clock() + u572);

                    if u569.Voxelize == true then
                        local v573 = false;

                        for _, v in u9 do
                            local v574 = v[1] - Position;
                            local v575 = v574.X * v574.X + v574.Z * v574.Z;

                            if v575 < v[4] * v[4] then
                                local v576 = v[2];
                                local v577 = math.sqrt(v575) + Radius * u2.SinkReach;
                                v[2] = math.max(v576, v577);
                                local v578 = v[3];
                                local v579 = os.clock() + u572;
                                v[3] = math.max(v578, v579);
                                v[4] = math.max(v[4], Radius);
                                v573 = true;
                                break;
                            end;
                        end;

                        if not v573 then
                            local v580 = {
                                Position,
                                Radius * u2.SinkReach,
                                os.clock() + u572,
                                Radius
                            };
                            table.insert(u9, v580);

                            if #u9 > u2.SinkAreas then
                                table.remove(u9, 1);
                            end;
                        end;
                    end;

                    task.spawn(function() -- Line: 2654
                        -- upvalues: Shatter (ref), u569 (copy), stretchSinks (ref), Position (copy), Radius (copy), u572 (copy)
                        Shatter.Play(u569);
                        stretchSinks(Position, Radius, os.clock() + u572);
                    end);
                end;
            elseif p568 == "shatterGo" then
                if not p570 and Shatter.Release then
                    Shatter.Release(u569);
                end;
            elseif p568 == "shatterDrop" then
                if Shatter.Drop then
                    Shatter.Drop(u569);
                end;
            else
                if p568 == "reset" then
                    u38.Resets = math.max(u38.Resets - 1, 0);
                    u1.RestoreAll();
                    table.clear(u147);
                    table.clear(u100);
                    table.clear(u101);
                    u115 = nil;
                    u116 = 0;
                    smokeDrop();
                    table.clear(u5);
                    table.clear(u6);
                    table.clear(u7);
                    table.clear(u8);
                    table.clear(u18);
                    table.clear(u9);
                    table.clear(u10);
                    table.clear(u412);
                    u413 = 1;
                    u19 = 0;
                    u38.clear();

                    return;
                end;

                if p568 == "replay" then
                    local v581 = #u569;
                    table.move(u21, 1, #u21, v581 + 1);

                    for i = 1, v581 do
                        u21[i] = { u569[i][1], u569[i][2], true };
                        local _ = i;
                    end;
                end;
            end;
        end;
    end;
end;

function u38.knobs() -- Line: 2698
    -- upvalues: u38 (copy), u2 (copy)
    local K = u38.K;

    for _, v in u38.Names do
        local Attribute = workspace:GetAttribute("Destruction" .. v);

        if type(Attribute) ~= "number" then
            Attribute = u2[v];
        end;

        K[v] = Attribute;
    end;
end;

u38.knobs();

function u38.laneOf(p582) -- Line: 2708
    -- upvalues: u38 (copy)
    local Of = u38.Of;
    local v583 = Of[p582];

    if v583 and (v583.Into or v583.Dead) then
        while v583.Into do
            v583 = v583.Into;
        end;

        if v583.Dead then
            v583 = nil;
        end;

        Of[p582] = v583;
    end;

    return v583;
end;

function u38.newLane(p584) -- Line: 2723
    -- upvalues: u38 (copy)
    local v585 = {
        Head = 1,
        Urgent = false,
        Hint = false,
        Live = 0,
        Fixed = 0,
        Items = {},
        Ids = { p584 },
        Rect = { (1 / 0), (1 / 0), (-1 / 0), (-1 / 0) }
    };
    u38.ById[p584] = v585;
    table.insert(u38.List, v585);

    return v585;
end;

function u38.grow(p586, p587, p588, p589, p590) -- Line: 2730
    if type(p587) == "number" and (type(p588) == "number" and (type(p589) == "number" and (type(p590) == "number" and (p587 <= p589 and p588 <= p590)))) then
        local Rect = p586.Rect;

        if p587 < Rect[1] then
            Rect[1] = p587;
        end;

        if p588 < Rect[2] then
            Rect[2] = p588;
        end;

        if Rect[3] < p589 then
            Rect[3] = p589;
        end;

        if Rect[4] < p590 then
            Rect[4] = p590;
        end;
    end;
end;

function u38.merge(p591, p592) -- Line: 2748
    -- upvalues: u38 (copy)
    if p591 == p592 then
        return p591;
    end;

    local Items = p592.Items;
    local v593 = #p592.Items;

    if p592.Head <= v593 then
        table.move(Items, p592.Head, v593, #p591.Items + 1, p591.Items);
    end;

    p592.Items = {};
    p592.Head = 1;
    p592.Into = p591;
    p591.Urgent = p591.Urgent or p592.Urgent;
    p591.Hint = p591.Hint or p592.Hint;
    p591.Live = p591.Live + p592.Live;
    p591.Fixed = p591.Fixed + p592.Fixed;
    p592.Live = 0;
    p592.Fixed = 0;
    local Rect = p592.Rect;
    u38.grow(p591, Rect[1], Rect[2], Rect[3], Rect[4]);
    local ById = u38.ById;

    for _, v in p592.Ids do
        if ById[v] == p592 then
            ById[v] = p591;
            table.insert(p591.Ids, v);
        end;
    end;

    p592.Ids = {};

    if u38.Job == p592 then
        u38.Job = p591;
    end;

    local table_find_ret = table.find(u38.List, p592);

    if table_find_ret then
        table.remove(u38.List, table_find_ret);
    end;

    local Stat = u38.Stat;
    Stat.Merges = Stat.Merges + 1;

    return p591;
end;

function u38.close(p594) -- Line: 2785
    -- upvalues: u38 (copy)
    p594.Dead = true;
    p594.Items = {};
    p594.Head = 1;
    local ById = u38.ById;

    for _, v in p594.Ids do
        if ById[v] == p594 then
            ById[v] = nil;
        end;
    end;

    local List = u38.List;
    local table_find_ret = table.find(List, p594);

    if table_find_ret then
        table.remove(List, table_find_ret);
    end;

    if u38.Job == p594 then
        u38.Job = nil;
    end;

    if #List == 0 then
        table.clear(u38.Of);
        table.clear(u38.Pose);
    end;
end;

function u38.clear() -- Line: 2809
    -- upvalues: u38 (copy)
    for _, v in u38.List do
        v.Dead = true;
        v.Items = {};
        v.Head = 1;
    end;

    table.clear(u38.List);
    table.clear(u38.ById);
    table.clear(u38.Of);
    table.clear(u38.Pose);
    u38.Job = nil;
end;

function u38.route(p595, p596) -- Line: 2822
    -- upvalues: u1 (copy), Net (copy), u38 (copy)
    local byId = u1.byId;
    local v597 = {};
    local v598 = true;
    local v599 = nil;
    local v600 = 0;
    local v601 = 0;
    local v602 = -1;
    local v603 = -1;

    if p595 == "cut" then
        local v604 = Net.decodeRequest(p596);
        local v605, v606;
        v605, v597, v606, v600, v601, v602, v603, v598 = u1.Footprint(v604);
        local v607 = #v604.Synced;

        if v607 > 0 then
            v599 = table.create(v607);

            for i, v in v604.Synced do
                v599[i] = v.UID;
            end;
        end;
    elseif p595 == "fall" then
        local v608 = Net.decodeFall(p596);

        for _, v in v608.Wholes do
            local v609 = byId[v.Id];

            if v609 then
                table.insert(v597, v609);
            end;
        end;

        local v610 = nil;

        for _, v in v608.Pieces do
            if v.Id ~= v610 then
                v610 = v.Id;
                local v611 = byId[v.Id];

                if v611 then
                    table.insert(v597, v611);
                end;
            end;
        end;
    else
        v599 = {};

        for _, v in Net.decodeLand(p596) do
            local v612 = byId[v.Id];

            if v612 then
                table.insert(v597, v612);
            end;

            table.insert(v599, v.UID);
        end;
    end;

    local v613 = u38.ById[0];

    if not (v598 and (v613 and v613.Fixed > 0)) then
        v613 = nil;
    end;

    for _, v in v597 do
        local v614 = u38.laneOf(v);

        if v614 and v614 ~= v613 then
            if v613 then
                v613 = u38.merge(v613, v614) or v614;
            else
                v613 = v614;
            end;
        end;
    end;

    if not v613 then
        return false;
    end;

    local os_clock_ret = os.clock();
    table.insert(v613.Items, {
        p595,
        p596,
        false,
        os_clock_ret,
        v598
    });
    v613.Live = v613.Live + 1;

    if v598 then
        v613.Fixed = v613.Fixed + 1;
    end;

    v613.Urgent = true;
    local Of = u38.Of;

    for _, v in v597 do
        Of[v] = v613;
    end;

    if v598 and u38.ById[0] ~= v613 then
        u38.ById[0] = v613;
        table.insert(v613.Ids, 0);
    end;

    u38.grow(v613, v600, v601, v602, v603);

    if v599 then
        local Pose = u38.Pose;

        for _, v in v599 do
            if not Pose[v] then
                Pose[v] = {
                    Awake = true,
                    At = os_clock_ret
                };
            end;
        end;
    end;

    local Stat = u38.Stat;
    Stat.Routed = Stat.Routed + 1;

    return true;
end;

function u38.split(p615) -- Line: 2905
    -- upvalues: Net (copy), u1 (copy), u38 (copy)
    if type(p615) == "buffer" then
        p615 = Net.decodeIds(p615);
    end;

    local byId = u1.byId;
    local groupOf = u1.groupOf;
    local v616 = u38.ById[0];

    if v616 and v616.Fixed <= 0 then
        v616 = nil;
    end;

    local v617 = nil;
    local v618 = {};
    local v619 = false;

    for _, v in p615 do
        local v620 = byId[v];
        local v621;

        if v620 then
            v621 = u38.laneOf(v620);
        else
            v621 = v620;
        end;

        if not v621 and (v616 and v620) then
            local v622 = groupOf[v620];

            if not (v622 and v622.Deferrable) then
                v621 = v616;
                v619 = true;
            end;
        end;

        if v621 then
            v617 = v617 or {};
            local v623 = v617[v621];

            if not v623 then
                v623 = {};
                v617[v621] = v623;
            end;

            table.insert(v623, v);
        else
            table.insert(v618, v);
        end;
    end;

    if not v617 then
        return p615;
    end;

    local os_clock_ret = os.clock();

    for i, v in v617 do
        local v624;

        if v619 then
            v624 = i == v616;
        else
            v624 = v619;
        end;

        table.insert(i.Items, {
            "restore",
            v,
            false,
            os_clock_ret,
            v624
        });
        i.Live = i.Live + 1;

        if v624 then
            i.Fixed = i.Fixed + 1;
        end;

        i.Urgent = true;
        local Stat = u38.Stat;
        Stat.Routed = Stat.Routed + 1;
    end;

    if #v618 > 0 then
        return v618;
    end;

    return nil;
end;

function u38.consumed(p625, p626) -- Line: 2954
    if p626[3] == false then
        p625.Live = p625.Live - 1;

        if p626[5] then
            p625.Fixed = p625.Fixed - 1;
        end;
    end;
end;

function u38.catch(p627) -- Line: 2963
    -- upvalues: u1 (copy), u38 (copy), Net (copy)
    if type(p627) ~= "table" or type(p627.Id) ~= "number" then
        return;
    end;

    local Id = p627.Id;
    local byId = u1.byId;
    local Of = u38.Of;
    local Watch = u38.Watch;
    local v628 = u38.ById[Id];
    local v629 = type(p627.Ids) ~= "buffer" and {} or Net.decodeIds(p627.Ids);
    local table_create_ret = table.create(#v629);

    for _, v in v629 do
        local v630 = byId[v];

        if v630 then
            table.insert(table_create_ret, v630);
            local v631 = u38.laneOf(v630);

            if v631 and v631 ~= v628 then
                if v628 then
                    v628 = u38.merge(v628, v631);
                else
                    v628 = v631;
                end;
            end;
        end;
    end;

    if v628 then
        if u38.ById[Id] ~= v628 then
            u38.ById[Id] = v628;
            table.insert(v628.Ids, Id);
        end;
    else
        v628 = u38.newLane(Id);
    end;

    for _, v in table_create_ret do
        Of[v] = v628;
        Watch[v] = nil;
    end;

    local Items = v628.Items;
    local v632 = type(p627.Rows) ~= "table" and {} or p627.Rows;

    for _, v in v632 do
        table.insert(Items, { v[1], v[2], "late" });
    end;

    if p627.Urgent == true then
        v628.Urgent = true;
        v628.Hint = true;
    end;

    local Rect = p627.Rect;

    if type(Rect) == "table" then
        u38.grow(v628, Rect[1], Rect[2], Rect[3], Rect[4]);
    end;

    local v633;

    if type(p627.At) == "number" then
        v633 = p627.At;
    else
        v633 = os.clock();
    end;

    local Pose = u38.Pose;

    if type(p627.Chunks) == "buffer" then
        for _, v in Net.decodeChunks(p627.Chunks) do
            Pose[v.UID] = {
                CFrame = v.CFrame,
                Awake = v.Awake,
                Velocity = v.Velocity,
                Angular = v.Angular,
                At = v633
            };
        end;
    end;

    if type(p627.Gone) == "buffer" then
        for _, v in Net.decodeGone(p627.Gone) do
            Pose[v] = {
                Gone = true,
                Awake = true,
                At = v633
            };
        end;
    end;

    local Stat = u38.Stat;
    Stat.Catches = Stat.Catches + 1;
    Stat.CatchRows = Stat.CatchRows + #v632;
end;

function u38.reshow(p634) -- Line: 3022
    -- upvalues: u38 (copy), u28 (ref), u4 (ref), u1 (copy), u92 (ref)
    if u38.Resets > 0 or (u28 or not u4) then
        return;
    end;

    local ShadowQ = u38.ShadowQ;
    local byId = u1.byId;
    local groupOf = u1.groupOf;
    local originalPartInfo = u1.originalPartInfo;
    local homeOf = u1.homeOf;
    local Watch = u38.Watch;
    local WatchList = u38.WatchList;
    local v635 = u1.HideCFrame.Y / 2;
    local v636 = os.clock() + u38.K.ShadowWatch;
    local v637 = {};
    local v638 = {};

    while ShadowQ[1] do
        local v639 = ShadowQ[1];
        local v640 = #v639;
        local ShadowAt = u38.ShadowAt;

        while ShadowAt <= v640 do
            local v641 = byId[v639[ShadowAt]];
            ShadowAt = ShadowAt + 1;

            if v641 and (groupOf[v641] and not originalPartInfo[v641]) then
                if not Watch[v641] then
                    table.insert(WatchList, v641);
                end;

                Watch[v641] = v636;
                local v642 = homeOf[v641];

                if v642 and v635 < v641.Position.Y then
                    table.insert(v637, v641);
                    table.insert(v638, v642);
                end;
            end;

            if ShadowAt % 128 == 0 and p634 < os.clock() then
                break;
            end;
        end;

        if ShadowAt <= v640 then
            u38.ShadowAt = ShadowAt;
            break;
        end;

        table.remove(ShadowQ, 1);
        u38.ShadowAt = 1;
    end;

    if #v637 > 0 then
        if u92 then
            local v643 = u92;
            v643.Bulk = v643.Bulk + #v637;
        end;

        workspace:BulkMoveTo(v637, v638, Enum.BulkMoveMode.FireCFrameChanged);
        local Stat = u38.Stat;
        Stat.ShadowShown = Stat.ShadowShown + #v637;
    end;
end;

function u38.guardEnd(p644, p645) -- Line: 3070
    -- upvalues: u38 (copy), u1 (copy)
    if u38.Guard[p644] ~= p645 then
        return;
    end;

    local v646 = p645.Until - os.clock();

    if v646 > 0 then
        task.delay(v646 + 0.05, u38.guardEnd, p644, p645);

        return;
    end;

    p645.Con:Disconnect();
    u38.Guard[p644] = nil;
    local v647 = u1.homeOf[p644];

    if p645.Hidden and (p644.Parent and not (u1.originalPartInfo[p644] or (u38.Resets ~= p645.Resets or (not v647 or (p644.Position - v647.Position).Magnitude >= 0.01)))) then
        p644.CFrame = p645.Hidden;
    end;
end;

function u38.guardPart(u648, p649) -- Line: 3087
    -- upvalues: u38 (copy), u1 (copy)
    local Guard = u38.Guard;
    local v650 = Guard[u648];

    if v650 then
        v650.Until = os.clock() + p649;

        return;
    end;

    local u651 = {
        Until = os.clock() + p649,
        Resets = u38.Resets
    };
    Guard[u648] = u651;

    local function check() -- Line: 3096
        -- upvalues: Guard (copy), u648 (copy), u651 (ref), u1 (ref)
        if Guard[u648] ~= u651 then
            return;
        end;

        if u648.Parent and not u1.originalPartInfo[u648] then
            local v652 = u648.Position.Y > u1.HideCFrame.Y / 2 and u1.homeOf[u648];

            if v652 then
                u651.Hidden = u648.CFrame;
                u648.CFrame = v652;
            end;

            return;
        end;

        u651.Con:Disconnect();
        Guard[u648] = nil;
    end;

    u651.Con = u648:GetPropertyChangedSignal("CFrame"):Connect(check);
    check();
    task.delay(p649 + 0.05, u38.guardEnd, u648, u651);
end;

function u38.guardCut(p653) -- Line: 3118
    -- upvalues: Net (copy), u1 (copy), u38 (copy)
    local v654 = Net.decodeRequest(p653);
    local v655 = {};

    if v654.Shape == "Boxes" and type(v654.Boxes) == "table" then
        for _, v in v654.Boxes do
            table.insert(v655, { v.CFrame, v.Size });
        end;
    elseif v654.Shape == "Sphere" and (typeof(v654.CFrame) == "CFrame" and type(v654.Radius) == "number") then
        local v656 = { CFrame.new(v654.CFrame.Position), Vector3.new(1, 1, 1) * v654.Radius * 2 };
        table.insert(v655, v656);
    elseif typeof(v654.CFrame) == "CFrame" and typeof(v654.Size) == "Vector3" then
        table.insert(v655, { v654.CFrame, v654.Size });
    end;

    local v657 = 0;

    for _, v in v655 do
        if typeof(v[1]) == "CFrame" and typeof(v[2]) == "Vector3" then
            for _, v2 in u1.LiveAt(v[1], v[2] + Vector3.new(2, 2, 2)) do
                local Size = v2.Size;

                if math.max(Size.X, Size.Y, Size.Z) >= 6 then
                    u38.guardPart(v2, u38.K.ShadowWatch);
                    v657 = v657 + 1;

                    if v657 >= 300 then
                        return;
                    end;
                end;
            end;
        end;
    end;
end;

function u38.shadow(p658) -- Line: 3147
    -- upvalues: Net (copy), u38 (copy)
    if type(p658) ~= "buffer" then
        return;
    end;

    local v659 = Net.decodeIds(p658);
    local Stat = u38.Stat;
    Stat.ShadowIds = Stat.ShadowIds + #v659;
    table.insert(u38.ShadowQ, v659);
    u38.reshow(os.clock() + u38.K.WatchBudget);
end;

function u38.watchStep(p660) -- Line: 3157
    -- upvalues: u38 (copy), u1 (copy), u92 (ref)
    local v661 = os.clock() + u38.K.WatchBudget;

    if u38.ShadowQ[1] then
        u38.reshow(v661);
    end;

    local WatchList = u38.WatchList;
    local v662 = #WatchList;

    if v662 == 0 then
        u38.WatchAt = 1;

        return;
    end;

    if v662 < u38.WatchAt then
        if p660 < u38.WatchNext then
            return;
        end;

        u38.WatchAt = 1;
        u38.WatchNext = p660 + u38.K.WatchEvery;
    end;

    local Watch = u38.Watch;
    local originalPartInfo = u1.originalPartInfo;
    local groupOf = u1.groupOf;
    local homeOf = u1.homeOf;
    local v663 = u1.HideCFrame.Y / 2;
    local WatchAt = u38.WatchAt;
    local v664 = {};
    local v665 = {};

    while WatchAt <= #WatchList do
        local v666 = WatchList[WatchAt];
        local v667 = Watch[v666];

        if v667 and (v667 >= p660 and (not originalPartInfo[v666] and groupOf[v666])) then
            local v668 = homeOf[v666];

            if v668 and v663 < v666.Position.Y then
                table.insert(v664, v666);
                table.insert(v665, v668);
            end;

            WatchAt = WatchAt + 1;
        else
            if v667 then
                Watch[v666] = nil;
            end;

            WatchList[WatchAt] = WatchList[#WatchList];
            WatchList[#WatchList] = nil;
        end;

        if v661 < os.clock() then
            break;
        end;
    end;

    u38.WatchAt = WatchAt;

    if #v664 > 0 then
        if u92 then
            local v669 = u92;
            v669.Bulk = v669.Bulk + #v664;
        end;

        workspace:BulkMoveTo(v664, v665, Enum.BulkMoveMode.FireCFrameChanged);
        local Stat = u38.Stat;
        Stat.ShadowShown = Stat.ShadowShown + #v664;
    end;
end;

function u38.run(p670, p671, p672) -- Line: 3210
    -- upvalues: u38 (copy), u2 (copy), u28 (ref), u33 (ref), u1 (copy), applyRestore (copy), handle (copy)
    local Items = p670.Items;
    local Head = p670.Head;

    if Head > 256 and #Items / 2 < Head then
        local v673 = #Items;
        table.move(Items, Head, v673, 1);

        for i = v673 - Head + 2, v673 do
            Items[i] = nil;
            local _ = i;
        end;

        p670.Head = 1;
    end;

    local Stat = u38.Stat;
    local EarlyLife = u2.EarlyLife;

    while p670.Head <= #Items do
        if u28 or (u33 or (p671 <= u38.Spent or os.clock() - p672 > u2.FrameBudget)) then
            return;
        end;

        if u1.Busy() then
            if u38.Job ~= p670 then
                return;
            end;

            local os_clock_ret = os.clock();
            u1.Step(p671 - u38.Spent);
            local v674 = os.clock() - os_clock_ret;
            local v675 = u38;
            v675.Spent = v675.Spent + v674;
            Stat.CatchMs = Stat.CatchMs + v674 * 1000;

            if u1.Busy() then
                return;
            end;

            u38.Job = nil;
        else
            local Head2 = p670.Head;
            local v676 = Items[Head2];
            local v677 = v676[1];
            local os_clock_ret = os.clock();

            if v677 == "restore" then
                local v678 = applyRestore(v676[2], p671 - u38.Spent);

                if v678 then
                    v676[2] = v678;
                else
                    Items[Head2] = false;
                    p670.Head = Head2 + 1;
                    u38.consumed(p670, v676);
                end;
            else
                Items[Head2] = false;
                p670.Head = Head2 + 1;
                u38.consumed(p670, v676);
                local v679 = v676[3];

                if v679 == false then
                    v679 = os_clock_ret - v676[4] >= EarlyLife and "late" or nil;
                end;

                handle(v677, v676[2], v679);

                if v679 == "late" then
                    Stat.LateApplied = Stat.LateApplied + 1;
                end;

                if u1.Busy() then
                    u38.Job = p670;
                    local v680 = p671 - u38.Spent - (os.clock() - os_clock_ret);

                    if v680 > 0 then
                        u1.Step(v680);
                    end;

                    if not u1.Busy() then
                        u38.Job = nil;
                    end;
                end;
            end;

            local v681 = os.clock() - os_clock_ret;
            local v682 = u38;
            v682.Spent = v682.Spent + v681;
            Stat.CatchMs = Stat.CatchMs + v681 * 1000;
        end;
    end;

    if u38.Job ~= p670 or not u1.Busy() then
        u38.close(p670);
    end;
end;

function u38.lanes(p683, p684, p685) -- Line: 3287
    -- upvalues: u38 (copy), u1 (copy), u2 (copy)
    local List = u38.List;
    local v686 = 1;

    while true do
        local v687;
        local v686, v687;
        local v688 = 0;

        while true do
            if v688 == 0 then
                v688 = -1;

                if v686 > #List then
                    return;
                end;

                v687 = List[v686];

                if v687.Urgent == p683 then
                    v688 = 2;
                    continue;
                end;

                v688 = 1;
                continue;
            elseif v688 == 1 then
                v688 = -1;
                v686 = v686 + 1;
                v688 = 0;
                continue;
            elseif v688 == 2 then
                v688 = -1;
                u38.run(v687, p684, p685);

                if List[v686] == v687 then
                    if p684 <= u38.Spent or (u1.Busy() or os.clock() - p685 > u2.FrameBudget) then
                        return;
                    end;

                    v688 = 1;
                    continue;
                end;

                break;
            else
                break;
            end;
        end;
    end;
end;

function u38.jobStep() -- Line: 3305
    -- upvalues: u1 (copy), u38 (copy), u21 (copy), u26 (ref), u2 (copy)
    if not u1.Busy() then
        u38.Job = nil;

        return;
    end;

    local K = u38.K;
    local CatchBudget = K.CatchBudget;

    if u38.Job.Urgent then
        CatchBudget = K.CatchBurst;
    else
        for _, v in u38.List do
            if v.Urgent then
                CatchBudget = K.CatchBurst;
                break;
            end;
        end;
    end;

    if u38.Spent < CatchBudget then
        local os_clock_ret = os.clock();
        u1.Step(CatchBudget - u38.Spent);
        local v689 = os.clock() - os_clock_ret;
        local v690 = u38;
        v690.Spent = v690.Spent + v689;
        local Stat = u38.Stat;
        Stat.CatchMs = Stat.CatchMs + v689 * 1000;
    end;

    if u1.Busy() and (#u21 > 0 and u26 < u2.CutBudget) then
        local os_clock_ret = os.clock();
        u1.Step(u2.CutBudget - u26);
        u26 = u26 + (os.clock() - os_clock_ret);
    end;

    if not u1.Busy() then
        u38.Job = nil;
    end;
end;

function u38.near(p691, p692, p693) -- Line: 3340
    if not p691 then
        return false;
    end;

    local math_max_ret = math.max(p692[1] - p691.X, 0, p691.X - p692[3]);
    local math_max_ret2 = math.max(p692[2] - p691.Z, 0, p691.Z - p692[4]);

    return math_max_ret * math_max_ret + math_max_ret2 * math_max_ret2 <= p693 * p693;
end;

function u38.tick(p694) -- Line: 3349
    -- upvalues: u38 (copy), Players (copy)
    if p694 - u38.TickAt < u38.K.CatchEvery then
        return;
    end;

    u38.TickAt = p694;
    u38.knobs();

    if #u38.List == 0 then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Position;
    end;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    local CatchUrgent = u38.K.CatchUrgent;

    for _, v in u38.List do
        local Rect = v.Rect;
        local v695 = v.Live > 0;

        if not v695 then
            if Rect[3] >= Rect[1] and Rect[4] >= Rect[2] then
                v695 = u38.near(LocalPlayer, Rect, CatchUrgent) or u38.near(workspace_CurrentCamera, Rect, CatchUrgent);
            else
                v695 = v.Hint;
            end;
        end;

        v.Urgent = v695;
    end;
end;

local u696 = {};
local u697 = {};

local function onPhysics(p698) -- Line: 3378
    -- upvalues: u4 (ref), Players (copy), Net (copy), u92 (ref), u5 (copy), u38 (copy), u18 (copy), u19 (ref), u2 (copy), u1 (copy), rouse (copy), u93 (copy), farFrom (copy), u696 (copy), u697 (copy), u7 (copy)
    if not u4 then
        return;
    end;

    local os_clock_ret = os.clock();
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
    end;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Position;
    end;

    local v699, v700 = Net.decodePhysics(p698);

    if u92 then
        local v701 = u92;
        v701.Packets = v701.Packets + 1;
        local v702 = u92;
        v702.Updates = v702.Updates + #v699;
    end;

    for _, v in v699 do
        local v703 = u5[v.UID];

        if v703 then
            if v703.Waiting then
                local OwnedPart = v703.OwnedPart;

                if not OwnedPart or u1.chunks[OwnedPart] ~= v703 then
                    OwnedPart = nil;
                end;

                if OwnedPart then
                    v703.Waiting = nil;
                    OwnedPart.LocalTransparencyModifier = 0;
                    OwnedPart.CFrame = v.CFrame;
                    rouse(v703, OwnedPart, v.Velocity, v.Angular, os_clock_ret);
                end;
            elseif not (v703.Asleep or v703.Predicted) then
                local OwnedPart = v703.OwnedPart;

                if not OwnedPart or u1.chunks[OwnedPart] ~= v703 then
                    OwnedPart = nil;
                end;

                if OwnedPart then
                    local v704, v705, v706, v707, v708, v709, v710, v711;
                    local v712 = 0;

                    while true do
                        if v712 == 0 then
                            v712 = -1;
                            v707 = v703.Seq;

                            if v707 and os_clock_ret - (v703.TargetAt or 0) < 1 then
                                v712 = 1;
                                continue;
                            end;

                            v703.Seq = v700;
                            v703.Seen = os_clock_ret;
                            v708 = v.CFrame;

                            if u93 < v708.Y then
                                if u92 then
                                    v704 = u92;
                                    v704.Parked = v704.Parked + 1;
                                end;

                                u5[v.UID] = nil;
                                u1.DropChunk(OwnedPart);
                            else
                                v705 = u2.SteerShare / math.clamp(os_clock_ret - (v703.TargetAt or 0), 0.03333333333333333, 0.25);
                                v710 = math.min(v705, u2.SteerGain);
                                v703.Target = v708;
                                v703.TargetAt = os_clock_ret;
                                v709 = v703.Soft and u2.SoftLeave or u2.SoftEnter;

                                if v.Velocity.Magnitude < v709 then
                                    v711 = v.Angular.Magnitude < v709;
                                else
                                    v711 = false;
                                end;

                                if not v703.Far then
                                    v712 = 3;
                                    continue;
                                end;

                                if not farFrom(v708.Position) then
                                    v703.Far = nil;
                                    v712 = 3;
                                    continue;
                                end;

                                if u92 then
                                    v706 = u92;
                                    v706.Far = v706.Far + 1;
                                end;

                                table.insert(u696, OwnedPart);
                                table.insert(u697, v708);
                            end;

                            v712 = 7;
                            continue;
                        elseif v712 == 1 then
                            v712 = -1;
                            local v713 = (v700 - v707) % 256;

                            if v713 ~= 0 and v713 <= 127 then
                                v712 = 2;
                                continue;
                            end;

                            v712 = 7;
                            continue;
                        elseif v712 == 2 then
                            v712 = -1;
                            v703.Seq = v700;
                            v703.Seen = os_clock_ret;
                            v708 = v.CFrame;

                            if u93 < v708.Y then
                                v712 = 6;
                                continue;
                            end;

                            v705 = u2.SteerShare / math.clamp(os_clock_ret - (v703.TargetAt or 0), 0.03333333333333333, 0.25);
                            v710 = math.min(v705, u2.SteerGain);
                            v703.Target = v708;
                            v703.TargetAt = os_clock_ret;
                            v709 = v703.Soft and u2.SoftLeave or u2.SoftEnter;

                            if v.Velocity.Magnitude < v709 then
                                v711 = v.Angular.Magnitude < v709;
                            else
                                v711 = false;
                            end;

                            if v703.Far then
                                v712 = 4;
                                continue;
                            end;

                            v712 = 3;
                            continue;
                        elseif v712 == 3 then
                            v712 = -1;
                            local v714;

                            if v703.Fresh then
                                v714 = false;
                            else
                                local Driven = v703.Driven;
                                local v715 = v703.Calm and v703.Led;

                                if not (v715 and (not Driven or Driven < v715)) then
                                    v715 = Driven;
                                end;

                                if v715 == nil then
                                    v714 = false;
                                else
                                    v714 = os_clock_ret - v715 < u2.PushGrace;
                                end;
                            end;

                            local v716;

                            if LocalPlayer == nil then
                                v716 = false;
                            else
                                v716 = (OwnedPart.Position - LocalPlayer).Magnitude < u2.NearReach;
                            end;

                            if v703.Soft then
                                if v711 and not (v716 or v714) then
                                    local CFrame2 = OwnedPart.CFrame;
                                    v703.Ease = {
                                        CFrame2,
                                        v708,
                                        os_clock_ret,
                                        (math.max(u2.SoftTime, (v708.Position - CFrame2.Position).Magnitude / u2.SoftSpeed))
                                    };

                                    if not v703.Easing then
                                        v703.Easing = true;
                                        table.insert(u7, v703);
                                    end;
                                else
                                    v703.Soft = nil;
                                    v703.Ease = nil;

                                    if u92 then
                                        local v717 = u92;
                                        v717.SoftOut = v717.SoftOut + 1;
                                    end;

                                    u1.Loosen(OwnedPart, v703);
                                    OwnedPart.AssemblyLinearVelocity = v.Velocity;
                                    OwnedPart.AssemblyAngularVelocity = v.Angular;
                                end;
                            elseif OwnedPart.Anchored then
                                if u92 then
                                    local v718 = u92;
                                    v718.Unanchor = v718.Unanchor + 1;
                                end;

                                if u93 < OwnedPart.Position.Y then
                                    OwnedPart.CFrame = v708;
                                end;

                                u1.Loosen(OwnedPart, v703);
                                table.insert(u696, OwnedPart);
                                table.insert(u697, v708);
                                OwnedPart.AssemblyLinearVelocity = v.Velocity;
                                OwnedPart.AssemblyAngularVelocity = v.Angular;
                            else
                                local CFrame2 = OwnedPart.CFrame;
                                local v719 = v708.Position - CFrame2.Position;
                                local Magnitude = v719.Magnitude;

                                if not v714 or Magnitude >= u2.SnapDistance * 2 then
                                    if u2.SnapDistance < Magnitude then
                                        if u92 then
                                            local v720 = u92;
                                            v720.Snaps = v720.Snaps + 1;
                                        end;

                                        table.insert(u696, OwnedPart);
                                        table.insert(u697, v708);
                                        OwnedPart.AssemblyLinearVelocity = v.Velocity;
                                        OwnedPart.AssemblyAngularVelocity = v.Angular;
                                    elseif v711 and not (v716 or (v703.Fresh or Magnitude >= u2.SoftReach)) then
                                        if u92 then
                                            local v721 = u92;
                                            v721.SoftIn = v721.SoftIn + 1;
                                        end;

                                        v703.Soft = true;
                                        OwnedPart.Anchored = true;
                                        OwnedPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                        OwnedPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                        v703.Ease = {
                                            CFrame2,
                                            v708,
                                            os_clock_ret,
                                            (math.max(u2.SoftTime, Magnitude / u2.SoftSpeed))
                                        };

                                        if not v703.Easing then
                                            v703.Easing = true;
                                            table.insert(u7, v703);
                                        end;
                                    else
                                        local SteerSlack = u2.SteerSlack;

                                        if v716 then
                                            SteerSlack = SteerSlack + math.max(v.Velocity.Magnitude, OwnedPart.AssemblyLinearVelocity.Magnitude) * u2.NearLag;
                                        end;

                                        if SteerSlack < Magnitude then
                                            local v722 = v719 * ((Magnitude - SteerSlack) / Magnitude * v710);
                                            local Magnitude2 = v722.Magnitude;

                                            if u2.SteerMax < Magnitude2 then
                                                v722 = v722 * (u2.SteerMax / Magnitude2);
                                            end;

                                            OwnedPart.AssemblyLinearVelocity = v.Velocity + v722;
                                        end;

                                        local v723, v724 = (v708.Rotation * CFrame2.Rotation:Inverse()):ToAxisAngle();

                                        if v724 == v724 and (SteerSlack < Magnitude or not v716 and u2.SteerTurnSlack < v724) then
                                            local v725 = v.Angular + v723 * (v724 * math.min(v710, u2.SteerSpin));
                                            local Magnitude2 = v725.Magnitude;

                                            if u2.SteerSpinMax < Magnitude2 then
                                                v725 = v725 * (u2.SteerSpinMax / Magnitude2);
                                            end;

                                            OwnedPart.AssemblyAngularVelocity = v725;
                                        end;
                                    end;
                                end;
                            end;

                            v712 = 5;
                            continue;
                        elseif v712 == 4 then
                            v712 = -1;

                            if not farFrom(v708.Position) then
                                v703.Far = nil;
                                v712 = 3;
                                continue;
                            end;

                            if u92 then
                                v706 = u92;
                                v706.Far = v706.Far + 1;
                            end;

                            table.insert(u696, OwnedPart);
                            table.insert(u697, v708);
                            v712 = 5;
                            continue;
                        elseif v712 == 5 then
                            v712 = -1;
                            v712 = 7;
                            continue;
                        elseif v712 == 6 then
                            v712 = -1;

                            if u92 then
                                v704 = u92;
                                v704.Parked = v704.Parked + 1;
                            end;

                            u5[v.UID] = nil;
                            u1.DropChunk(OwnedPart);
                            v712 = 7;
                            continue;
                        elseif v712 == 7 then
                            v712 = -1;
                            break;
                        else
                            break;
                        end;
                    end;
                end;
            end;
        else
            local v726 = u38.Pose[v.UID];

            if v726 then
                local Sample = v726.Sample;

                if Sample then
                    local Velocity = v.Velocity;
                    local Angular = v.Angular;
                    Sample[1] = v.CFrame;
                    Sample[2] = Velocity;
                    Sample[3] = Angular;
                    Sample[4] = os_clock_ret;
                else
                    v726.Sample = {
                        v.CFrame,
                        v.Velocity,
                        v.Angular,
                        os_clock_ret
                    };
                end;
            else
                local v727 = u18[v.UID];

                if v727 then
                    local Velocity = v.Velocity;
                    local Angular = v.Angular;
                    v727[1] = v.CFrame;
                    v727[2] = Velocity;
                    v727[3] = Angular;
                    v727[4] = os_clock_ret;
                elseif u19 < u2.EarlyMax then
                    u18[v.UID] = {
                        v.CFrame,
                        v.Velocity,
                        v.Angular,
                        os_clock_ret
                    };
                    u19 = u19 + 1;
                end;
            end;
        end;
    end;

    if #u696 > 0 then
        if u92 then
            local v728 = u92;
            v728.Bulk = v728.Bulk + #u696;
        end;

        workspace:BulkMoveTo(u696, u697, Enum.BulkMoveMode.FireCFrameChanged);
        table.clear(u696);
        table.clear(u697);
    end;
end;

local u729 = {
    Seen = false,
    Map = nil,
    Roots = nil,
    RootAt = 1,
    Pending = nil,
    PendingAt = 1,
    SortAt = 1,
    Index = 1,
    Conn = nil,
    Built = false,
    Passing = false,
    Eye = nil,
    PassAt = 0,
    PassScale = 0,
    Failed = false,
    AssertCell = 1,
    AssertItem = 1,
    Cells = {},
    List = {},
    Known = {}
};

local function cullKey(p730, p731) -- Line: 3556
    return p730 * 1048576 + p731;
end;

local function cullCell(p732) -- Line: 3560
    -- upvalues: u2 (copy), u729 (copy)
    if p732.X ~= p732.X or p732.Z ~= p732.Z then
        return nil;
    end;

    local CullCell = u2.CullCell;
    local v733 = p732.X // CullCell;
    local v734 = p732.Z // CullCell;
    local v735 = v733 * 1048576 + v734;
    local v736 = u729.Cells[v735];

    if not v736 then
        v736 = {
            Hidden = 0,
            Sorted = true,
            Items = {},
            X = (v733 + 0.5) * CullCell,
            Z = (v734 + 0.5) * CullCell
        };
        u729.Cells[v735] = v736;
        table.insert(u729.List, v736);
    end;

    return v736;
end;

local function cullBySize(p737, p738) -- Line: 3576
    return p737[1] < p738[1];
end;

local function cullSkip(p739) -- Line: 3580
    return (string.sub(p739, 1, 7) == "Shatter" or (p739 == "GroundShatter" or p739 == "VoxelFloorLocal")) and true or string.sub(p739, 1, 5) == "Train";
end;

local function cullAdd(p740, p741) -- Line: 3584
    -- upvalues: u729 (copy), u1 (copy), cullCell (copy), u2 (copy)
    if u729.Known[p740] or not p740:IsA("BasePart") then
        return;
    end;

    local Parent = p740.Parent;

    if not (Parent and (Parent.Name ~= u1.LiveHolder and p740.Transparency < 1)) then
        return;
    end;

    local v742;

    if p741 then
        v742 = p740;
    else
        v742 = p740;

        while p740 and p740.Parent ~= u729.Map do
            p740 = p740.Parent;
        end;

        if not p740 then
            return;
        end;

        local Name = p740.Name;

        if (string.sub(Name, 1, 7) == "Shatter" or (Name == "GroundShatter" or Name == "VoxelFloorLocal")) and true or string.sub(Name, 1, 5) == "Train" then
            return;
        end;
    end;

    local Attribute = v742:GetAttribute("DHome");
    local v743 = cullCell(typeof(Attribute) == "CFrame" and Attribute.Position or v742.Position);

    if not v743 then
        return;
    end;

    u729.Known[v742] = true;
    local Size = v742.Size;
    local math_max_ret = math.max(Size.X, Size.Y, Size.Z);

    if u729.Thin and math_max_ret <= u2.CullCell * 2 then
        local v744 = (Size.X + Size.Y + Size.Z - math_max_ret - math.min(Size.X, Size.Y, Size.Z)) * u729.Thin;
        math_max_ret = math.min(math_max_ret, v744);
    end;

    local Attribute2 = v742:GetAttribute("CullDist");

    if type(Attribute2) == "number" then
        u729.Baked = true;
        local v745 = math.max(0, Attribute2 - u2.CullCell * 0.75) * u729.Scale;
        math_max_ret = math.min(math_max_ret, v745);
    end;

    local Attribute3 = v742:GetAttribute("ClearDist");

    if type(Attribute3) == "number" and v742.Transparency > 0 then
        local Glass = v743.Glass;

        if not Glass then
            Glass = {};
            v743.Glass = Glass;
        end;

        v742:SetAttribute("CullGlass", v742.Transparency);
        table.insert(Glass, { v742, v742.Transparency, Attribute3 });
    end;

    local v746 = { math_max_ret, v742 };
    local Items = v743.Items;

    if not (v743.Sorted and u729.Built) then
        table.insert(Items, v746);
        v743.Sorted = false;

        return;
    end;

    local v747 = #Items + 1;
    local v748 = 1;

    while v748 < v747 do
        local v749 = (v748 + v747) // 2;

        if Items[v749][1] < v746[1] then
            v748 = v749 + 1;
        else
            v747 = v749;
        end;
    end;

    table.insert(Items, v748, v746);

    if v748 <= v743.Hidden then
        v742.LocalTransparencyModifier = 1;
        v743.Hidden = v743.Hidden + 1;
    end;
end;

local function cullReset(p750) -- Line: 3651
    -- upvalues: u729 (copy), Players (copy), cullAdd (copy)
    if u729.Conn then
        u729.Conn:Disconnect();
        u729.Conn = nil;
    end;

    for _, v in u729.List do
        local Items = v.Items;

        for i = 1, v.Hidden do
            local v751 = Items[i][2];
            local v752;

            if v751.Parent then
                v751.LocalTransparencyModifier = 0;
                v752 = i;
            else
                v752 = i;
            end;
        end;

        local Glass = v.Glass;

        if Glass then
            for _, v2 in Glass do
                if v2[1].Transparency == 0 then
                    v2[1].Transparency = v2[2];
                end;
            end;
        end;
    end;

    if Players.LocalPlayer then
        Players.LocalPlayer:SetAttribute("CullHidden", nil);
    end;

    u729.Seen = p750;
    u729.Map = nil;
    u729.Cells = {};
    u729.List = {};
    u729.Known = {};
    u729.Roots = nil;
    u729.Pending = nil;
    u729.SortAt = 1;
    u729.Index = 1;
    u729.AssertCell = 1;
    u729.AssertItem = 1;
    u729.Built = false;
    u729.Passing = false;
    u729.Eye = nil;
    local v753;

    if p750 then
        v753 = p750:GetAttribute("CullScale");
    else
        v753 = p750;
    end;

    if u729.Failed or (type(v753) ~= "number" or v753 <= 0) then
        return;
    end;

    u729.Map = p750;
    local Attribute = p750:GetAttribute("CullThin");

    if type(Attribute) ~= "number" or (Attribute <= 0 or not Attribute) then
        Attribute = nil;
    end;

    u729.Thin = Attribute;
    u729.Scale = v753;
    u729.Baked = false;
    u729.Roots = p750:GetChildren();
    u729.RootAt = 1;
    u729.Conn = p750.DescendantAdded:Connect(function(p754) -- Line: 3701
        -- upvalues: cullAdd (ref)
        cullAdd(p754, false);
    end);
end;

local function cullBuild(p755, p756) -- Line: 3706
    -- upvalues: u729 (copy), cullAdd (copy), cullBySize (copy)
    while os.clock() - p755 < p756 do
        local Pending = u729.Pending;

        if Pending then
            local math_min_ret = math.min(#Pending, u729.PendingAt + 499);

            for i = u729.PendingAt, math_min_ret do
                cullAdd(Pending[i], true);
                local _ = i;
            end;

            u729.PendingAt = math_min_ret + 1;

            if u729.PendingAt > #Pending then
                u729.Pending = nil;
            end;
        else
            local v757 = u729.Roots[u729.RootAt];

            if v757 then
                local v758 = u729;
                v758.RootAt = v758.RootAt + 1;
                local Name = v757.Name;

                if string.sub(Name, 1, 7) ~= "Shatter" and (Name ~= "GroundShatter" and Name ~= "VoxelFloorLocal") and string.sub(Name, 1, 5) ~= "Train" then
                    cullAdd(v757, true);
                end;

                local Name2 = v757.Name;
                u729.Pending = (string.sub(Name2, 1, 7) == "Shatter" or (Name2 == "GroundShatter" or Name2 == "VoxelFloorLocal") or string.sub(Name2, 1, 5) == "Train") and {} or (v757:GetDescendants() or {});
                u729.PendingAt = 1;
            else
                local List = u729.List;
                local SortAt = u729.SortAt;

                if #List < SortAt then
                    for _, v in List do
                        if not v.Sorted then
                            table.sort(v.Items, cullBySize);
                            v.Sorted = true;
                        end;
                    end;

                    u729.Built = true;

                    return;
                end;

                local v759 = List[SortAt];

                if not v759.Sorted then
                    table.sort(v759.Items, cullBySize);
                    v759.Sorted = true;
                end;

                u729.SortAt = SortAt + 1;
            end;
        end;
    end;
end;

local function cullUpdate(p760, p761, p762, p763, p764) -- Line: 3751
    -- upvalues: cullBySize (copy), u2 (copy)
    local Items = p760.Items;

    if not p760.Sorted then
        table.sort(Items, cullBySize);
        p760.Sorted = true;
    end;

    local v765 = p761 - p760.X;
    local v766 = p762 - p760.Z;
    local v767 = math.sqrt(v765 * v765 + v766 * v766) - u2.CullCell * 0.75;
    local v768 = math.max(0, v767) * p763;
    local Glass = p760.Glass;

    if Glass then
        for _, v in Glass do
            local v769 = v[1];
            local v770 = (p763 <= 0 or v767 < v[3]) and (v[2] or 0) or 0;
            local Transparency = v769.Transparency;

            if Transparency ~= v770 and (Transparency == 0 or Transparency == v[2]) then
                v769.Transparency = v770;
            end;
        end;
    end;

    local v771 = #Items;
    local v772 = 0;

    while v772 < v771 do
        local v773 = (v772 + v771 + 1) // 2;

        if Items[v773][1] < v768 then
            v772 = v773;
        else
            v771 = v773 - 1;
        end;
    end;

    local Hidden = p760.Hidden;

    if Hidden < v772 then
        for i = Hidden + 1, v772 do
            local v774 = Items[i][2];
            local v775;

            if v774.LocalTransparencyModifier == 1 then
                v775 = i;
            else
                v774.LocalTransparencyModifier = 1;
                v775 = i;
            end;
        end;
    elseif v772 < Hidden then
        for i = v772 + 1, Hidden do
            local v776 = Items[i][2];
            local v777;

            if v776.LocalTransparencyModifier == 0 then
                v777 = i;
            else
                v776.LocalTransparencyModifier = 0;
                v777 = i;
            end;
        end;
    end;

    p760.Hidden = v772;
end;

local function cullStep() -- Line: 3799
    -- upvalues: u729 (copy), cullReset (copy), u2 (copy), cullBuild (copy), cullUpdate (copy), Players (copy)
    local Map = workspace:FindFirstChild("Map");
    local v778;

    if Map then
        v778 = Map:GetAttribute("CullScale");
    else
        v778 = Map;
    end;

    if Map ~= u729.Seen or not (u729.Map or (u729.Failed or (type(v778) ~= "number" or v778 <= 0))) or u729.Map and (u729.Baked and (type(v778) == "number" and (v778 > 0 and v778 ~= u729.Scale))) then
        cullReset(Map);
    end;

    if not u729.Map then
        return;
    end;

    local os_clock_ret = os.clock();
    local v779 = os_clock_ret - (u729.StepAt or os_clock_ret);
    u729.StepAt = os_clock_ret;
    local CullBudget = u2.CullBudget;
    local math_max_ret = math.max(0.0002, v779 * u2.CullShare);
    local math_min_ret = math.min(CullBudget, math_max_ret);

    if not u729.Built then
        cullBuild(os_clock_ret, math_min_ret);

        return;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera then
        return;
    end;

    local Position = workspace_CurrentCamera.CFrame.Position;
    local CullAssertStep = u2.CullAssertStep;
    local List = u729.List;
    local math_min_ret2 = math.min(#List, 64);

    while CullAssertStep > 0 and math_min_ret2 > 0 do
        local v780 = List[u729.AssertCell];

        if not v780 then
            u729.AssertCell = 1;
            u729.AssertItem = 1;
            break;
        end;

        local Items = v780.Items;
        local math_min_ret3 = math.min(v780.Hidden, u729.AssertItem + CullAssertStep - 1);

        for i = u729.AssertItem, math_min_ret3 do
            local v781 = Items[i][2];
            local v782;

            if v781.LocalTransparencyModifier == 1 then
                v782 = i;
            else
                v781.LocalTransparencyModifier = 1;
                v782 = i;
            end;
        end;

        if u729.AssertItem <= math_min_ret3 then
            CullAssertStep = CullAssertStep - (math_min_ret3 - u729.AssertItem + 1);
        end;

        if v780.Hidden <= math_min_ret3 then
            local v783 = u729;
            v783.AssertCell = v783.AssertCell + 1;
            u729.AssertItem = 1;
            math_min_ret2 = math_min_ret2 - 1;
        else
            u729.AssertItem = math_min_ret3 + 1;
        end;
    end;

    local Attribute = u729.Map:GetAttribute("CullScale");
    local v784 = type(Attribute) ~= "number" and 0 or Attribute;
    local os_clock_ret2 = os.clock();

    if not u729.Passing then
        if (u729.Eye and ((Position - u729.Eye).Magnitude or (1 / 0)) or (1 / 0)) < u2.CullMove and (os_clock_ret2 - u729.PassAt < u2.CullPassMax and v784 == u729.PassScale) then
            return;
        end;

        u729.Passing = true;
        u729.Index = 1;
        local CullCell = u2.CullCell;
        local v785 = Position.X // CullCell;
        local v786 = Position.Z // CullCell;
        local CullNear = u2.CullNear;

        for i = -CullNear, CullNear do
            local v787 = i;

            for i2 = -CullNear, CullNear do
                local v788 = u729.Cells[(v785 + v787) * 1048576 + (v786 + i2)];
                local v789;

                if v788 then
                    cullUpdate(v788, Position.X, Position.Z, v784, os_clock_ret2);
                    v789 = i2;
                else
                    v789 = i2;
                end;
            end;
        end;
    end;

    local List2 = u729.List;
    local v790 = #List2;

    while u729.Index <= v790 and os.clock() - os_clock_ret < math_min_ret do
        cullUpdate(List2[u729.Index], Position.X, Position.Z, v784, os_clock_ret2);
        local v791 = u729;
        v791.Index = v791.Index + 1;
    end;

    if v790 < u729.Index then
        u729.Passing = false;
        u729.Eye = Position;
        u729.PassAt = os_clock_ret2;
        u729.PassScale = v784;
        local v792 = 0;

        for _, v in List2 do
            v792 = v792 + v.Hidden;
        end;

        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer and LocalPlayer:GetAttribute("CullHidden") ~= v792 then
            LocalPlayer:SetAttribute("CullHidden", v792);
        end;
    end;
end;

local function cullSafe() -- Line: 3896
    -- upvalues: cullStep (copy), u729 (copy), cullReset (copy)
    local success, result = pcall(cullStep);

    if not success then
        u729.Failed = true;
        warn("Destruction: cull stopped: " .. tostring(result));
        pcall(cullReset, nil);
    end;
end;

local u793 = {
    Root = nil,
    Path = nil,
    Cars = nil,
    Shown = false,
    Failed = false,
    Rode = false,
    RideHalf = 20.5,
    RideLow = 6,
    RideTop = 46,
    RidePad = 2,
    ExitSide = 4,
    ExitLow = 5,
    ExitTop = 70,
    ExitEnd = 10,
    StepOff = 20,
    Drag = 0.3,
    Shake = 0.15,
    ShakeEvery = 0.05,
    ShookAt = 0,
    HumEase = 4,
    BoardHalf = 18.6,
    BoardWait = 1.5,
    GhostPad = 8,
    GhostMin = 1,
    SafeHalf = 13,
    SeatY = 13.5,
    SeatEnd = 5,
    WearEvery = 0.1,
    WearFast = 1.5,
    LeadBias = 0.09,
    LeadMax = 0.4,
    LeadGain = 0.5,
    LeadSlew = 0.15,
    LeadStep = 0.08,
    Trim = 0,
    CastEvery = 0.066,
    PoseLife = 0.5,
    Poses = {},
    ByS = {},
    ByModel = {},
    Ghosts = {},
    Stuck = {},
    Fresh = {},
    StuckCount = 0,
    StickMax = 400,
    StickLow = -10,
    StickFar = 200,
    Chips = {},
    ChipParts = {},
    ChipCFs = {},
    ChipEvery = 0.1,
    ChipSide = 70,
    ChipLow = -60,
    ChipTop = 90,
    ChipEnd = 40,
    ChipPad = 3,
    ChipFloor = 4,
    ChipRoof = 38,
    ChipRest = 0.25,
    Fumes = {},
    Puffs = {},
    PuffQueue = {},
    PuffMax = 300,
    PuffLong = 8,
    FumeEvery = 0.3,
    DrainMax = 0.12,
    HoldMax = 1.5,
    FixNear = 3,
    FollowPad = 0.05,
    OwnKeep = 0.2,
    ExitSky = 600,
    AirFrom = 38,
    AirLinger = 1.5,
    TailMax = 3,
    MapDepth = 2,
    MapTables = 40,
    FixLife = 0.5,
    DelayPad = 0.03,
    MapPad = 2,
    MapLow = 2,
    MapReach = 200,
    GlueTries = 2,
    Busy = { "BeingGrabbed" },
    Quiet = {},
    QuietMax = 200,
    Steps = {},
    Release = 0.1,
    OwnLife = 0.2,
    RetryFirst = 2,
    RetryMax = 30,
    Park = CFrame.new(0, 30000, 0)
};

function u793.Mend() -- Line: 3908
    -- upvalues: u793 (copy)
    local Cars = u793.Cars;

    if not Cars then
        return;
    end;

    for _, v in Cars do
        local v794;

        if v.Pairs then
            v794 = v;

            for _, v2 in v.Pairs do
                local v795;

                if v2.Bits then
                    v795 = v2;

                    for _, v3 in v2.Bits do
                        v3:Destroy();
                    end;

                    v795.Bits = nil;
                else
                    v795 = v2;
                end;

                v795.Cut = false;
                v795.Count = 0;
            end;
        else
            v794 = v;
        end;

        for i in v794.Gone do
            i.LocalTransparencyModifier = 0;
            i.CanCollide = v794.Hard[i] == true;
        end;

        table.clear(v794.Gone);
        table.clear(v794.Bits);
    end;
end;

function u793.Drop() -- Line: 3934
    -- upvalues: u2 (copy), u793 (copy), ReplicatedStorage (copy)
    u2.Hold = false;
    u793.Who = nil;
    u793.Was = nil;
    local HoldRoot = u2.HoldRoot;
    u2.HoldRoot = nil;
    local Map = workspace:FindFirstChild("Map");
    local Root = u793.Root;

    if HoldRoot and (Map and (HoldRoot.Parent ~= Map and (Root and (Root:IsDescendantOf(Map) or Root.Parent == ReplicatedStorage)))) then
        pcall(function() -- Line: 3942
            -- upvalues: HoldRoot (copy), Map (copy)
            HoldRoot.Parent = Map;
        end);
    end;

    u793.Held = nil;
    u793.Late = nil;
    pcall(u793.Mend);
    pcall(u793.Clear);
    pcall(u793.Hush);

    for _, v in u793.Cars or {} do
        if v.Welds and v.Hull then
            pcall(function() -- Line: 3952
                -- upvalues: v (copy)
                v.Base.CFrame = v.Hull.CFrame;

                for _, v2 in v.Welds do
                    if v2.Parent then
                        v2.Enabled = true;
                    end;
                end;
            end);
        end;
    end;

    if u793.Bin then
        u793.Bin:Destroy();
    end;

    if u793.Tones and u793.Tones.Pass then
        u793.Tones.Pass.Sound:Destroy();
    end;

    u793.Root = nil;
    u793.Path = nil;
    u793.Cars = nil;
    u793.Bin = nil;
    u793.Tones = nil;
    u793.Shown = false;
    u793.Kit = nil;
    u793.Copies = nil;
    u793.Docks = nil;
    u793.Bay = nil;
    u793.Rig = nil;
    u793.Units = nil;
    u793.Span = nil;
    u793.At = nil;
    u793.Rode = false;
    u793.Seat = nil;
    u793.Speed = nil;
    u793.Ghost = nil;
    u793.Softened = nil;
    u793.BoardAt = nil;
    u793.Early = nil;
    u793.WearAt = nil;
    u793.WearUntil = nil;
    u793.TryAt = nil;
    table.clear(u793.Poses);
    table.clear(u793.ByS);
    table.clear(u793.ByModel);
    table.clear(u793.Ghosts);
    table.clear(u793.Stuck);
    table.clear(u793.Fresh);
    u793.StuckCount = 0;
    table.clear(u793.Chips);
end;

function u793.Find() -- Line: 3982
    -- upvalues: u793 (copy), ReplicatedStorage (copy), u1 (copy)
    local Root = u793.Root;

    if Root and (Root.Parent == ReplicatedStorage or Root:IsDescendantOf(workspace)) and (u793.Rig and u793.Rig:IsDescendantOf(workspace)) then
        return Root;
    end;

    if Root then
        u793.Drop();
    end;

    local Map = workspace:FindFirstChild("Map");

    if not Map then
        return nil;
    end;

    local v796 = Map:FindFirstChild("Train") or ReplicatedStorage:FindFirstChild("Train");
    local v797 = Map:FindFirstChild("TrainVfx") or ReplicatedStorage:FindFirstChild("TrainVfx");
    local TrainRideVfx = Map:FindFirstChild("TrainRideVfx");
    local v798;

    if v796 then
        v798 = u1.TrainPath(v796);
    else
        v798 = v796;
    end;

    if not (v798 and (v797 and TrainRideVfx)) then
        return nil;
    end;

    local Attribute = v796:GetAttribute("TrainBay");
    local Attribute2 = v796:GetAttribute("TrainStopA");
    local Attribute3 = v796:GetAttribute("TrainStopB");
    local v799 = Map:FindFirstChild("TrainB") or v797:FindFirstChild("TrainB");
    local v800 = Map:FindFirstChild("TrainBay") or v797:FindFirstChild("TrainBay");

    if typeof(Attribute) ~= "CFrame" or (type(Attribute2) ~= "number" or (type(Attribute3) ~= "number" or not (v799 and v800))) then
        return nil;
    end;

    u793.Root = v796;
    u793.Path = v798;
    u793.Kit = v797;
    u793.Bay = Attribute;
    u793.Rig = TrainRideVfx;
    u793.Copies = {
        A = v796,
        B = v799,
        Bay = v800
    };
    u793.Docks = {
        A = u1.TrainFrame(v798, Attribute2),
        B = u1.TrainFrame(v798, Attribute3)
    };

    return v796;
end;

function u793.Adopt() -- Line: 4013
    -- upvalues: u793 (copy), SoundService (copy)
    if os.clock() < (u793.TryAt or 0) then
        return;
    end;

    local Rig = u793.Rig;
    local Kit = u793.Kit;
    local v801 = {};
    local v802 = (1 / 0);
    local v803 = (-1 / 0);
    local v804 = {};

    for _, child in Rig:GetChildren() do
        local Attribute = child:GetAttribute("CarS");
        local Attribute2 = child:GetAttribute("CarParts");
        local Base = child:FindFirstChild("Base");

        if child:IsA("Model") and (type(Attribute) == "number" and (type(Attribute2) == "number" and Base)) then
            local v805 = child:GetAttribute("CarHalf") or 27;
            local v806 = {};
            local v807 = {};
            local v808 = {};
            local v809 = {};

            for _, child2 in child:GetChildren() do
                if child2 ~= Base and child2:IsA("BasePart") then
                    table.insert(v806, child2);
                    table.insert(v807, Base.CFrame:PointToObjectSpace(child2.Position));
                    local Attribute3 = child2:GetAttribute("RideHard");

                    if Attribute3 == nil then
                        Attribute3 = child2.CanCollide;
                    end;

                    if Attribute3 then
                        table.insert(v808, child2);
                        v809[child2] = true;

                        if not u793.FirmHooked[child2] then
                            u793.FirmHooked[child2] = true;
                            child2:GetPropertyChangedSignal("CanCollide"):Connect(function() -- Line: 4038
                                -- upvalues: u793 (ref), child2 (copy)
                                task.defer(u793.Firm, child2);
                            end);
                        end;
                    end;
                end;
            end;

            if #v806 < Attribute2 then
                u793.TryAt = os.clock() + 0.25;

                return;
            end;

            table.insert(v804, {
                Last = nil,
                Base = Base,
                S = Attribute,
                Half = v805,
                Solid = v808,
                Hard = v809,
                Made = v806,
                Spots = v807,
                Gone = {},
                Bits = {}
            });
            table.insert(v801, {
                S = Attribute,
                Half = v805
            });
            v802 = math.min(v802, Attribute - v805);
            v803 = math.max(v803, Attribute + v805);
        end;
    end;

    local Attribute = Rig:GetAttribute("Cars");

    if type(Attribute) ~= "number" or #v804 < Attribute then
        u793.TryAt = os.clock() + 0.25;

        return;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "TrainLocal";
    Folder.Parent = workspace;

    for _, v in v804 do
        local Part = Instance.new("Part");
        Part.Name = "RideEar";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Transparency = 1;
        Part.Size = Vector3.new(1, 1, 1);
        Part.CFrame = v.Base.CFrame;
        Part.Parent = Folder;
        v.Ear = Part;
        local Part2 = Instance.new("Part");
        Part2.Name = "RideHull";
        Part2.Anchored = true;
        Part2.CanCollide = false;
        Part2.CanQuery = false;
        Part2.CanTouch = false;
        Part2.Transparency = 1;
        Part2.Size = Vector3.new(1, 1, 1);
        Part2.CFrame = v.Base.CFrame;
        Part2.Parent = Folder;
        v.Hull = Part2;
        v.Welds = {};
        local v810 = v;

        for _, v2 in v.Made do
            local v811 = v2;
            local v812 = false;

            for _, child in v2:GetChildren() do
                if child:IsA("WeldConstraint") and (child.Part0 == v810.Base and child.Enabled) then
                    child.Enabled = false;
                    table.insert(v810.Welds, child);
                    v812 = true;
                end;
            end;

            if v812 then
                local WeldConstraint = Instance.new("WeldConstraint");
                WeldConstraint.Part0 = Part2;
                WeldConstraint.Part1 = v811;
                WeldConstraint.Parent = Part2;
            end;
        end;

        local Base = v810.Base;
        Base.DescendantAdded:Connect(function(p813) -- Line: 4103
            -- upvalues: Base (copy), Part (copy)
            if p813:IsA("Sound") then
                local Parent = p813.Parent;

                if Parent and (Parent:IsA("Attachment") and Parent.Parent == Base) then
                    task.defer(function() -- Line: 4107
                        -- upvalues: Parent (copy), Base (ref), Part (ref)
                        if Parent.Parent == Base and Part.Parent then
                            Parent.Parent = Part;
                        end;
                    end);
                end;
            end;
        end);
    end;

    local v814 = v804[1];

    for _, v in v804 do
        u793.ByS[v.S] = v;
        u793.ByModel[v.Base.Parent] = v;

        if math.abs(v.S) < math.abs(v814.S) then
            v814 = v;
        end;
    end;

    local Sounds = Kit:FindFirstChild("Sounds");
    local Sounds2 = SoundService:FindFirstChild("Sounds");
    local v815 = {};

    for _, v in { "Ride", "Pass" } do
        local v816;

        if Sounds then
            v816 = Sounds:FindFirstChild(v);
        else
            v816 = Sounds;
        end;

        if v816 and v816:IsA("Sound") then
            local v817 = v816:Clone();

            if Sounds2 and Sounds2:IsA("SoundGroup") then
                v817.SoundGroup = Sounds2;
            end;

            v817.Looped = true;
            v817.Volume = 0;
            local v818;

            if v == "Pass" then
                v818 = v814.Ear or (v814.Base or Folder);
            else
                v818 = Folder;
            end;

            v817.Parent = v818;
            v815[v] = {
                Sound = v817,
                Base = v816.Volume,
                Pitch = v816.PlaybackSpeed
            };
        end;
    end;

    u793.Cars = v804;
    u793.Units = v801;
    u793.Span = { v802, v803 };
    u793.Bin = Folder;
    u793.Tones = v815;
    u793.Tap();
end;

function u793.Ahead(p819) -- Line: 4144
    -- upvalues: Players (copy), u793 (copy)
    local LocalPlayer = Players.LocalPlayer;
    local v820;

    if LocalPlayer then
        v820 = LocalPlayer:GetAttribute("RideErr");
    else
        v820 = LocalPlayer;
    end;

    if type(v820) == "number" and v820 ~= u793.ErrSeen then
        u793.ErrSeen = v820;
        local v821 = u793.Trim + math.clamp(v820, -u793.LeadStep, u793.LeadStep) * u793.LeadGain;
        u793.Trim = math.clamp(v821, -0.1, 0.3);
    end;

    local v822 = LocalPlayer and LocalPlayer:GetNetworkPing() or 0;
    local math_clamp_ret = math.clamp(v822 + u793.LeadBias + u793.Trim, 0, u793.LeadMax);
    local LeadNow = u793.LeadNow;

    if LeadNow then
        local v823 = u793.LeadSlew * p819;
        math_clamp_ret = LeadNow + math.clamp(math_clamp_ret - LeadNow, -v823, v823);
    end;

    u793.LeadNow = math_clamp_ret;

    return math_clamp_ret;
end;

function u793.Spot(p824) -- Line: 4163
    -- upvalues: u793 (copy)
    local v825 = nil;
    local v826 = nil;

    for _, v in u793.Cars or {} do
        local Last = v.Last;

        if Last then
            local v827 = Last:PointToObjectSpace(p824);

            if math.abs(v827.X) <= u793.RideHalf and (v827.Y >= u793.RideLow and (v827.Y <= u793.RideTop and (math.abs(v827.Z) <= v.Half + u793.RidePad and (not v825 or math.abs(v827.Z) < v826)))) then
                v826 = math.abs(v827.Z);
                v825 = v;
            end;
        end;
    end;

    return v825;
end;

function u793.Hear(p828, p829) -- Line: 4177
    -- upvalues: u793 (copy), Players (copy)
    local Cars = u793.Cars;

    if type(p829) == "number" then
        local v830 = workspace:GetServerTimeNow() - p829;
        local math_clamp_ret = math.clamp(v830, 0, 0.5);

        if u793.Delay then
            math_clamp_ret = u793.Delay + (math_clamp_ret - u793.Delay) * 0.1 or math_clamp_ret;
        end;

        u793.Delay = math_clamp_ret;
    end;

    if not Cars or type(p828) ~= "table" then
        return;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local os_clock_ret = os.clock();
    local Poses = u793.Poses;

    for _, v in p828 do
        if type(v) == "table" then
            local u831 = v[1];
            local v832 = v[2];
            local v833 = v[3];
            local v834 = v[4];

            if v832 == 0 and typeof(u831) == "Instance" then
                if u831 ~= LocalPlayer or not (Poses[u831] and Poses[u831].Self) then
                    Poses[u831] = nil;
                end;
            elseif v832 == -1 then
                if typeof(u831) == "Instance" and (typeof(v833) == "CFrame" and u831 ~= LocalPlayer) then
                    local v835 = Poses[u831];

                    if v835 and v835.World then
                        local math_clamp_ret = math.clamp((os_clock_ret - v835.At) / v835.Span, 0, 1);
                        local v836 = v835.From:Lerp(v835.To, math_clamp_ret);
                        local math_clamp_ret2 = math.clamp(os_clock_ret - v835.At, 0.03, 0.2);
                        v835.From = v836;
                        v835.To = v833;
                        v835.Span = math_clamp_ret2;
                        v835.At = os_clock_ret;
                        u793.Bones(v835, v[7], math_clamp_ret);
                    elseif v835 and (v835.Car and v835.Car.Last) then
                        local v837 = {
                            World = true,
                            Span = 0.07,
                            From = v833,
                            To = v833,
                            At = os_clock_ret,
                            Off = (v835.Car.Last * v835.From:Lerp(v835.To, (math.clamp((os_clock_ret - v835.At) / v835.Span, 0, 1)))).Position - v833.Position,
                            OffAt = os_clock_ret
                        };
                        Poses[u831] = v837;
                        u793.Bones(v837, v[7], nil);
                    end;
                end;
            else
                local v838 = u793.ByS[v832];

                if typeof(u831) == "Instance" and (typeof(v833) == "CFrame" and v838) then
                    if u831 == LocalPlayer and not v834 then
                        if not (Poses[u831] and Poses[u831].Self) then
                            Poses[u831] = nil;
                        end;
                    else
                        local v839 = Poses[u831];
                        local v840, v841, v842, v843, v844, v845, v846, v847, v848, v849, v850;

                        if v839 and v839.Hold then
                            if v[6] == true or os_clock_ret >= v839.Hold then
                                v839.Hold = nil;

                                if not u793.Watched[u831] then
                                    u793.Watched[u831] = true;
                                    u831.ChildRemoved:Connect(function(p851) -- Line: 4236
                                        -- upvalues: u793 (ref), u831 (copy)
                                        if p851.Name == "RootAnchor" then
                                            u793.Freeze(u831);
                                        end;
                                    end);
                                end;

                                if v839 then
                                    if v839.Car == v838 then
                                        v840 = math.clamp((os_clock_ret - v839.At) / v839.Span, 0, 1);
                                    else
                                        v840 = false;
                                    end;
                                else
                                    v840 = v839;
                                end;

                                if v839 and v839.Car == v838 then
                                    v839.From = v839.From:Lerp(v839.To, (math.clamp((os_clock_ret - v839.At) / v839.Span, 0, 1)));
                                    v839.Span = math.clamp(os_clock_ret - v839.At, 0.03, 0.2);
                                else
                                    if v839 and (v839.Car and (v839.Car.Last and v838.Last)) then
                                        v841 = v838.Last:ToObjectSpace(v839.Car.Last * v839.From:Lerp(v839.To, (math.clamp((os_clock_ret - v839.At) / v839.Span, 0, 1))));

                                        if (v841.Position - v833.Position).Magnitude >= 25 then
                                            v841 = v833;
                                        end;
                                    elseif v838.Last and u831.Parent then
                                        v841 = v838.Last:ToObjectSpace(u831:GetPivot());

                                        if (v841.Position - v833.Position).Magnitude >= 25 then
                                            v841 = v833;
                                        end;
                                    else
                                        v841 = v833;
                                    end;

                                    v839 = {
                                        Car = v838,
                                        From = v841,
                                        Span = v839 and (math.clamp(os_clock_ret - v839.At, 0.03, 0.2) or 0.07) or 0.07
                                    };
                                    Poses[u831] = v839;
                                end;

                                if v[6] == true then
                                    v839.From = v833;
                                end;

                                v842 = v[5];

                                if type(v842) == "table" then
                                    v843 = v839.Limbs;
                                    v844 = v;
                                    v845 = {};

                                    for i, v2 in v842 do
                                        v846 = v2[1];
                                        v847 = v2[2];

                                        if typeof(v846) == "Instance" and typeof(v847) == "CFrame" then
                                            if v843 then
                                                v848 = v843[v846];
                                            else
                                                v848 = v843;
                                            end;

                                            v849 = {};

                                            if v844[6] == true or not (v848 and v840) then
                                                v850 = v847;
                                            else
                                                v850 = v848.From:Lerp(v848.To, v840) or v847;
                                            end;

                                            v849.From = v850;
                                            v849.To = v847;
                                            v845[v846] = v849;
                                        end;
                                    end;

                                    v839.Limbs = v845;
                                else
                                    v839.Limbs = nil;
                                    v844 = v;
                                end;

                                v839.To = v833;
                                v839.At = os_clock_ret;
                                v839.Self = nil;
                                u793.Bones(v839, v844[7], v840);

                                if v833.Y > u793.AirFrom then
                                    v838.AirUntil = os_clock_ret + u793.AirLinger;
                                end;
                            end;
                        else
                            if not u793.Watched[u831] then
                                u793.Watched[u831] = true;
                                u831.ChildRemoved:Connect(function(p851) -- Line: 4236
                                    -- upvalues: u793 (ref), u831 (copy)
                                    if p851.Name == "RootAnchor" then
                                        u793.Freeze(u831);
                                    end;
                                end);
                            end;

                            if v839 then
                                if v839.Car == v838 then
                                    v840 = math.clamp((os_clock_ret - v839.At) / v839.Span, 0, 1);
                                else
                                    v840 = false;
                                end;
                            else
                                v840 = v839;
                            end;

                            if v839 and v839.Car == v838 then
                                v839.From = v839.From:Lerp(v839.To, (math.clamp((os_clock_ret - v839.At) / v839.Span, 0, 1)));
                                v839.Span = math.clamp(os_clock_ret - v839.At, 0.03, 0.2);
                            else
                                if v839 and (v839.Car and (v839.Car.Last and v838.Last)) then
                                    v841 = v838.Last:ToObjectSpace(v839.Car.Last * v839.From:Lerp(v839.To, (math.clamp((os_clock_ret - v839.At) / v839.Span, 0, 1))));

                                    if (v841.Position - v833.Position).Magnitude >= 25 then
                                        v841 = v833;
                                    end;
                                elseif v838.Last and u831.Parent then
                                    v841 = v838.Last:ToObjectSpace(u831:GetPivot());

                                    if (v841.Position - v833.Position).Magnitude >= 25 then
                                        v841 = v833;
                                    end;
                                else
                                    v841 = v833;
                                end;

                                v839 = {
                                    Car = v838,
                                    From = v841,
                                    Span = v839 and (math.clamp(os_clock_ret - v839.At, 0.03, 0.2) or 0.07) or 0.07
                                };
                                Poses[u831] = v839;
                            end;

                            if v[6] == true then
                                v839.From = v833;
                            end;

                            v842 = v[5];

                            if type(v842) == "table" then
                                v843 = v839.Limbs;
                                v844 = v;
                                v845 = {};

                                for i, v2 in v842 do
                                    v846 = v2[1];
                                    v847 = v2[2];

                                    if typeof(v846) == "Instance" and typeof(v847) == "CFrame" then
                                        if v843 then
                                            v848 = v843[v846];
                                        else
                                            v848 = v843;
                                        end;

                                        v849 = {};

                                        if v844[6] == true or not (v848 and v840) then
                                            v850 = v847;
                                        else
                                            v850 = v848.From:Lerp(v848.To, v840) or v847;
                                        end;

                                        v849.From = v850;
                                        v849.To = v847;
                                        v845[v846] = v849;
                                    end;
                                end;

                                v839.Limbs = v845;
                            else
                                v839.Limbs = nil;
                                v844 = v;
                            end;

                            v839.To = v833;
                            v839.At = os_clock_ret;
                            v839.Self = nil;
                            u793.Bones(v839, v844[7], v840);

                            if v833.Y > u793.AirFrom then
                                v838.AirUntil = os_clock_ret + u793.AirLinger;
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

u793.Watched = setmetatable({}, {
    __mode = "k"
});
u793.FreezeFor = 0.15;
u793.WearQuick = 0.033;

function u793.Freeze(p852) -- Line: 4292
    -- upvalues: u793 (copy), Players (copy)
    local v853 = u793.Poses[p852];
    local v854 = v853 and v853.Car and v853.Car.Last;

    if not (v854 and p852.Parent) then
        return;
    end;

    local v855 = v854:ToObjectSpace(p852:GetPivot());
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer and p852 == LocalPlayer.Character then
        local OwnPut = u793.OwnPut;

        if OwnPut and (OwnPut.Car == v853.Car and os.clock() - OwnPut.At <= u793.PutFresh) then
            v855 = OwnPut.Local;
        else
            local From = v853.From;
            local To = v853.To;
            local v856 = (os.clock() - v853.At) / v853.Span;
            v855 = From:Lerp(To, (math.clamp(v856, 0, 1)));
        end;
    end;

    local os_clock_ret = os.clock();
    v853.From = v855;
    v853.To = v855;
    v853.At = os_clock_ret;
    v853.Span = 0.07;
    v853.Limbs = nil;
    v853.Hold = os.clock() + u793.FreezeFor;
end;

u793.Steering = setmetatable({}, {
    __mode = "k"
});

function u793.Driven(p857) -- Line: 4315
    -- upvalues: u793 (copy)
    if u793.Steering[p857] then
        return true;
    end;

    for _, v in u793.Busy do
        if p857:FindFirstChild(v) then
            return true;
        end;
    end;

    return false;
end;

function u793.Aboard(p858) -- Line: 4327
    -- upvalues: u793 (copy)
    local v859 = u793.Poses[p858];

    if v859 and not v859.World then
        return true;
    end;

    local PrimaryPart = p858.PrimaryPart;
    local v860;

    if PrimaryPart == nil then
        v860 = false;
    else
        v860 = u793.Under(PrimaryPart.Position) ~= nil;
    end;

    return v860;
end;

function u793.RideStep(u861, u862) -- Line: 4336
    -- upvalues: u793 (copy), RunService (copy)
    local u863 = {
        Connected = true,
        Model = u861,
        Fn = u862
    };
    local u864 = nil;
    local u865 = nil;

    function u863.Disconnect() -- Line: 4339
        -- upvalues: u863 (copy), u864 (ref), u865 (ref), u793 (ref), u861 (copy)
        if not u863.Connected then
            return;
        end;

        u863.Connected = false;
        u864:Disconnect();
        u865:Disconnect();
        u793.Steps[u863] = nil;
        local v866 = (u793.Steering[u861] or 1) - 1;
        u793.Steering[u861] = v866 > 0 and v866 and v866 or nil;
    end;

    u793.Steering[u861] = (u793.Steering[u861] or 0) + 1;
    u793.Steps[u863] = true;
    u865 = u861.Destroying:Connect(u863.Disconnect);
    u864 = RunService.Heartbeat:Connect(function(p867) -- Line: 4353
        -- upvalues: u863 (copy), u793 (ref), u862 (copy)
        if u863.Late and (u793.Shown and not u793.Failed) then
            return;
        end;

        u862(p867, false);
    end);

    return u863;
end;

function u793.Steer(p868) -- Line: 4362
    -- upvalues: u793 (copy), Players (copy)
    for i in table.clone(u793.Steps) do
        if i.Connected then
            local v869;

            if i.Model.Parent == nil or u793.Cars == nil then
                v869 = false;
            else
                v869 = u793.Aboard(i.Model);
            end;

            i.Late = v869;

            if i.Late then
                local success, result = pcall(i.Fn, p868 or 0, true);

                if success then
                    local LocalPlayer = Players.LocalPlayer;
                    local Seat = u793.Seat;

                    if Seat and (Seat.Last and (LocalPlayer and (i.Model == LocalPlayer.Character and i.Model.Parent))) then
                        u793.OwnPut = {
                            Car = Seat,
                            Local = Seat.Last:ToObjectSpace(i.Model:GetPivot()),
                            At = os.clock()
                        };
                    end;
                else
                    i.Disconnect();
                    warn("Destruction: ride step stopped: " .. tostring(result));
                end;
            end;
        end;
    end;
end;

function u793.Frame(p870) -- Line: 4383
    -- upvalues: u793 (copy)
    for _, v in u793.Cars or {} do
        if v.Base == p870 then
            return v.Last or v.Pose;
        end;
    end;

    return nil;
end;

u793.MapSkip = {
    Size = true,
    Velocity = true,
    Offset = true,
    GoalOffset = true,
    Push = true,
    C0 = true,
    C1 = true,
    Direction = true,
    Orientation = true,
    Rotation = true
};

function u793.Map(p871) -- Line: 4394
    -- upvalues: u793 (copy), Players (copy), u1 (copy)
    if type(p871) ~= "table" or not (u793.Shown and (u793.Cars and not u793.Early)) then
        return p871;
    end;

    local Root = u793.Root;
    local Path = u793.Path;

    if not (Root and Path) then
        return p871;
    end;

    local MapSkip = u793.MapSkip;
    local u872 = { p871 };

    local function gather(p873, p874) -- Line: 4404
        -- upvalues: MapSkip (copy), u872 (copy), u793 (ref), gather (copy)
        for i, v in p873 do
            if type(v) == "table" and not (MapSkip[i] or (#u872 >= u793.MapTables or table.find(u872, v))) then
                table.insert(u872, v);

                if p874 < u793.MapDepth then
                    gather(v, p874 + 1);
                end;
            end;
        end;
    end;

    gather(p871, 1);
    local v875 = nil;
    local v876 = nil;
    local v877 = nil;

    for _, v in u872 do
        for i, v2 in v do
            local v878 = typeof(v2);

            if not (v878 ~= "CFrame" and v878 ~= "Vector3" or MapSkip[i]) then
                local v879;

                if v875 then
                    v879 = v2;
                else
                    local LocalPlayer = Players.LocalPlayer;
                    local v880 = u793.Delay or (LocalPlayer and LocalPlayer:GetNetworkPing() or 0) * 0.5 + u793.DelayPad;
                    local v881 = u1.TrainNow(Root, Path, workspace:GetServerTimeNow() - v880);

                    if not v881 then
                        return p871;
                    end;

                    v879 = v2;
                    v875 = {};

                    for _, v3 in u793.Cars do
                        if v3.Last then
                            local v882 = { v3, u1.TrainFrame(Path, v881 + v3.S) };
                            table.insert(v875, v882);
                        end;
                    end;
                end;

                if v878 == "CFrame" then
                    v879 = v879.Position or v879;
                end;

                for _, v3 in v875 do
                    local v883 = v3[2]:PointToObjectSpace(v879);

                    if math.abs(v883.X) <= u793.RideHalf + u793.MapPad and (v883.Y >= u793.MapLow and (v883.Y <= u793.RideTop + u793.MapPad or (v3[1].AirUntil or 0) > os.clock() and v883.Y <= u793.ExitSky)) and math.abs(v883.Z) <= v3[1].Half + u793.RidePad + u793.MapPad then
                        v876 = v3[1];
                        v877 = v3[2];
                        break;
                    end;
                end;

                if v876 then
                    break;
                end;
            end;
        end;

        if v876 then
            break;
        end;
    end;

    if not v876 then
        return p871;
    end;

    local v884 = v876.Last * v877:Inverse();

    for _, v in u872 do
        local v885 = v;

        for i, v2 in v do
            local v886 = typeof(v2);

            if not (v886 ~= "CFrame" and v886 ~= "Vector3" or MapSkip[i]) then
                local v887;

                if v886 == "CFrame" then
                    v887 = v2.Position or v2;
                else
                    v887 = v2;
                end;

                if (v887 - v877.Position).Magnitude <= u793.MapReach then
                    v885[i] = v884 * v2;
                end;
            end;
        end;
    end;

    return p871;
end;

function u793.Of(p888) -- Line: 4469
    -- upvalues: u793 (copy), Players (copy)
    if typeof(p888) ~= "Instance" or not (u793.Shown and u793.Cars) then
        return nil;
    end;

    local v889;

    if p888:IsA("BasePart") then
        v889 = p888.Parent;

        if not (v889 and (v889:IsA("Model") and (v889:FindFirstChildOfClass("Humanoid") and v889))) then
            v889 = nil;
        end;
    else
        if not p888:IsA("Model") then
            return nil;
        end;

        v889 = p888;
    end;

    local v890 = nil;
    local v891;

    if v889 then
        local LocalPlayer = Players.LocalPlayer;

        if LocalPlayer and v889 == LocalPlayer.Character then
            v890 = u793.Seat;
        end;

        v891 = u793.Poses[v889];

        if v890 then
            v891 = v890;
        elseif v891 then
            v891 = v891.Car;
        end;
    else
        v891 = v890;
    end;

    if v891 and v891.Last then
        return v891.Base, v891.Last;
    end;

    local Part = u793.Part;
    local v892;

    if p888:IsA("BasePart") then
        v892 = p888.Position;
    else
        v892 = p888:GetPivot().Position;
    end;

    return Part(v892);
end;

function u793.Limbed(p893, p894) -- Line: 4495
    if p894.Name == "HumanoidRootPart" then
        return true;
    end;

    local v895 = p893:FindFirstChildOfClass("Humanoid");

    if not v895 then
        return false;
    end;

    local success, result = pcall(v895.GetLimb, v895, p894);

    if success then
        success = result ~= Enum.Limb.Unknown;
    end;

    return success;
end;

u793.CarryOff = 2;

function u793.Carried(p896, p897) -- Line: 4509
    -- upvalues: u793 (copy)
    for _, v in p897:GetJoints() do
        if v:IsA("JointInstance") or v:IsA("WeldConstraint") then
            local v898 = v.Part0 == p897 and v.Part1 or v.Part0;

            if v898 and (v898 ~= p897 and (v898:IsDescendantOf(p896) and u793.Limbed(p896, v898))) then
                return true;
            end;
        end;
    end;

    return false;
end;

function u793.WorldSpot(p899, p900) -- Line: 4521
    -- upvalues: u793 (copy)
    if typeof(p899) ~= "Instance" or not (p899:IsA("Attachment") and p900) then
        return false;
    end;

    local Parent = p899.Parent;

    if not (Parent and (Parent:IsA("BasePart") and Parent:IsDescendantOf(p900))) then
        return false;
    end;

    local v901 = u793.Limbed(p900, Parent);

    if not v901 then
        if p899.Position.Magnitude > u793.CarryOff then
            v901 = u793.Carried(p900, Parent);
        else
            v901 = false;
        end;
    end;

    return v901;
end;

function u793.Shorten(u902, p903) -- Line: 4532
    -- upvalues: u793 (copy)
    local u904 = nil;

    local function add(p905) -- Line: 4534
        -- upvalues: u793 (ref), u902 (copy), u904 (ref)
        if p905:IsA("Trail") and (p905.MaxLength == 0 or p905.MaxLength > u793.TailMax) then
            local Attachment0 = p905.Attachment0;
            local Attachment1 = p905.Attachment1;

            if p905:IsDescendantOf(u902) or Attachment0 and Attachment0:IsDescendantOf(u902) or Attachment1 and Attachment1:IsDescendantOf(u902) then
                u904 = u904 or {};
                table.insert(u904, { p905, p905.MaxLength });
                p905.MaxLength = u793.TailMax;
            end;
        end;
    end;

    for _, descendant in u902:GetDescendants() do
        add(descendant);
    end;

    local Parent = u902.Parent;

    if Parent and Parent:IsA("Model") then
        for _, child in Parent:GetChildren() do
            add(child);
        end;
    end;

    p903.Tails = u904;
end;

function u793.Lengthen(p906) -- Line: 4556
    local Tails = p906.Tails;

    if Tails then
        p906.Tails = nil;

        for _, v in Tails do
            if v[1].Parent then
                v[1].MaxLength = v[2];
            end;
        end;
    end;
end;

function u793.Pin(p907, p908, p909) -- Line: 4568
    -- upvalues: u793 (copy)
    local Last = p908.Last;
    local Stuck = u793.Stuck;
    local v910 = Stuck[p907];

    if not (Last and (p907.Parent and (v910 or u793.StuckCount < u793.StickMax))) then
        if v910 then
            Stuck[p907] = nil;
            local v911 = u793;
            v911.StuckCount = v911.StuckCount - 1;
            u793.Lengthen(v910);
        end;

        u793.Unlock(p909);

        return;
    end;

    if not v910 then
        v910 = {};
        Stuck[p907] = v910;
        local v912 = u793;
        v912.StuckCount = v912.StuckCount + 1;
        u793.Shorten(p907, v910);
    end;

    local CFrame2 = p907.CFrame;
    local Position = CFrame2.Position;
    local Attribute = p907:GetAttribute("RideServer");
    v910.Car = p908;
    v910.P0 = Position;
    v910.F0 = Last;
    v910.Own = nil;
    v910.Server = Attribute;
    v910.Mine = CFrame2;
    v910.At = Last;

    if v910.Server then
        v910.Zero = Last:ToObjectSpace(CFrame2);
        v910.Raw = nil;
    else
        v910.Zero = Last:Inverse();
        v910.Raw = CFrame2;
    end;

    if v910.Locks then
        table.move(p909, 1, #p909, #v910.Locks + 1, v910.Locks);

        return;
    end;

    v910.Locks = p909;
end;

function u793.Shift(p913) -- Line: 4602
    -- upvalues: u793 (copy), Players (copy), u1 (copy)
    local Root = u793.Root;
    local Path = u793.Path;

    if not (u793.Shown and (u793.Cars and (not u793.Early and (Root and Path)))) then
        return nil;
    end;

    local v914 = nil;

    for _, v in u793.Cars do
        if v.Base == p913 then
            v914 = v;
            break;
        end;
    end;

    if not (v914 and v914.Last) then
        return nil;
    end;

    local LocalPlayer = Players.LocalPlayer;
    local v915 = u793.Delay or (LocalPlayer and LocalPlayer:GetNetworkPing() or 0) * 0.5 + u793.DelayPad;
    local v916 = u1.TrainNow(Root, Path, workspace:GetServerTimeNow() - v915);

    if v916 then
        return v914.Last * u1.TrainFrame(Path, v916 + v914.S):Inverse();
    end;

    return nil;
end;

u793.Tows = setmetatable({}, {
    __mode = "k"
});
u793.CarryNear = 0.02;

function u793.Follow(u917, u918, p919, u920, p921, u922) -- Line: 4629
    -- upvalues: u793 (copy), RunService (copy)
    local u923 = nil;

    for _, v in u793.Cars or {} do
        if v.Base == p919 then
            u923 = v;
            break;
        end;
    end;

    if not (u923 and (typeof(u917) == "Instance" and u917:IsA("BasePart"))) then
        return nil;
    end;

    local v924 = u793.Stuck[u917];

    if v924 and (v924.Car == u923 and (v924.Zero and (v924.At and (v924.Mine and not (v924.Server or (v924.Own or (u917.CFrame ~= v924.Mine or u918.Value ~= v924.Mine))))))) then
        u920 = v924.At:Inverse();
    end;

    local u925 = os.clock() + (p921 or 0) + u793.FollowPad;

    local function place() -- Line: 4645
        -- upvalues: u923 (ref), u917 (copy), u920 (ref), u918 (copy)
        local v926 = u923.Last or u923.Pose;

        if v926 then
            u917.CFrame = v926 * u920 * u918.Value;
        end;
    end;

    local Parent = u917.Parent;

    if not (Parent and (Parent:IsA("Model") and (Parent:FindFirstChildOfClass("Humanoid") and Parent))) then
        Parent = nil;
    end;

    if Parent then
        local u927 = nil;
        u927 = u793.RideStep(Parent, function() -- Line: 4655
            -- upvalues: u917 (copy), u927 (ref), u923 (ref), u920 (ref), u918 (copy), u925 (copy)
            if not u917.Parent then
                u927.Disconnect();

                return;
            end;

            local v928 = u923.Last or u923.Pose;

            if v928 then
                u917.CFrame = v928 * u920 * u918.Value;
            end;

            if u925 <= os.clock() then
                u927.Disconnect();
            end;
        end);

        return u927;
    end;

    local v929 = u793.Tows[u917];
    local u930;

    if v929 then
        u930 = v929.Own;
    else
        u930 = u917:GetAttribute("RideOwn");
    end;

    u917:SetAttribute("RideOwn", true);
    local v931 = u793.Stuck[u917];

    if v931 then
        v931.Own = true;
    end;

    local u932 = {
        Own = u930,
        Locks = u793.Lock(u917, {})
    };

    if v929 then
        table.move(v929.Locks, 1, #v929.Locks, #u932.Locks + 1, u932.Locks);
        table.clear(v929.Locks);
    end;

    u793.Tows[u917] = u932;
    local u933 = nil;
    u933 = RunService.RenderStepped:Connect(function() -- Line: 4686
        -- upvalues: u793 (ref), u917 (copy), u932 (copy), u933 (ref), u922 (copy), u923 (ref), u918 (copy), u920 (ref), u930 (ref), u925 (copy)
        if u793.Tows[u917] ~= u932 then
            u933:Disconnect();

            return;
        end;

        if not u917.Parent then
            u933:Disconnect();
            u793.Tows[u917] = nil;

            return;
        end;

        if u922 == "adopt" and (u932.Placed and (u932.Frame and u917.CFrame ~= u932.Placed)) then
            local v934 = u923.Last or u923.Pose;

            if v934 then
                v934 = v934 * u932.Frame:Inverse() * u932.Placed;
            end;

            if not (v934 and ((v934.Position - u917.Position).Magnitude <= u793.CarryNear and (v934.LookVector:Dot(u917.CFrame.LookVector) >= 0.9999 and v934.UpVector:Dot(u917.CFrame.UpVector) >= 0.9999))) then
                u918.Value = u920:Inverse() * u932.Frame:Inverse() * u917.CFrame;
            end;
        elseif u922 and (u932.Placed and u917.CFrame ~= u932.Placed) then
            u933:Disconnect();
            u793.Tows[u917] = nil;
            u793.Unlock(u932.Locks);

            if not u930 then
                u917:SetAttribute("RideOwn", nil);
                local v935 = u793.Stuck[u917];

                if v935 then
                    u793.Stuck[u917] = nil;
                    local v936 = u793;
                    v936.StuckCount = v936.StuckCount - 1;
                    u793.Lengthen(v935);

                    if v935.Locks then
                        u793.Unlock(v935.Locks);
                    end;
                end;
            end;

            return;
        end;

        local v937 = u923.Last or u923.Pose;

        if v937 then
            u917.CFrame = v937 * u920 * u918.Value;
        end;

        u932.Placed = u917.CFrame;
        u932.Frame = u923.Last or u923.Pose;

        if u925 <= os.clock() then
            u933:Disconnect();
            u793.Tows[u917] = nil;

            if u930 then
                u793.Unlock(u932.Locks);

                return;
            end;

            u917:SetAttribute("RideOwn", nil);
            u793.Pin(u917, u923, u932.Locks);
        end;
    end);

    return u933;
end;

function u793.Set(p938, p939, p940, p941) -- Line: 4737
    -- upvalues: Players (copy), u793 (copy)
    local LocalPlayer = Players.LocalPlayer;

    if not (LocalPlayer and (p938 == LocalPlayer.Character and (typeof(p940) == "CFrame" and (u793.Shown and u793.Cars)))) then
        return;
    end;

    local v942 = u793.ByS[p939];

    if not (v942 and (v942.Last and p938.PrimaryPart)) then
        return;
    end;

    p938:SetPrimaryPartCFrame(v942.Last * p940);
    local v943 = u793.Poses[p938];

    if v943 then
        if v943.Self then
            local os_clock_ret = os.clock();
            v943.Car = v942;
            v943.From = p940;
            v943.To = p940;
            v943.At = os_clock_ret;
        else
            u793.Poses[p938] = nil;
        end;
    end;

    u793.Seat = v942;
    u793.BoardAt = 0;

    if u793.Ghost then
        u793.Ghost = nil;
        u793.Soft(false);
    end;

    u793.Fix = {
        Model = p938,
        Car = v942,
        Local = p940,
        World = typeof(p941) == "CFrame" and p941 and p941 or v942.Last * p940,
        Until = os.clock() + u793.FixLife
    };
end;

u793.Aims = setmetatable({}, {
    __mode = "k"
});

function u793.Turn(p944) -- Line: 4766
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera or workspace_CurrentCamera.CameraType ~= Enum.CameraType.Custom then
        return;
    end;

    local _, v945 = p944:ToEulerAnglesYXZ();

    if math.abs(v945) < 1e-6 then
        return;
    end;

    local Position = workspace_CurrentCamera.Focus.Position;
    local v946 = CFrame.new(Position) * CFrame.Angles(0, v945, 0) * CFrame.new(-Position);
    workspace_CurrentCamera.CFrame = v946 * workspace_CurrentCamera.CFrame;
    workspace_CurrentCamera.Focus = v946 * workspace_CurrentCamera.Focus;
end;

function u793.Aim(p947, p948, p949) -- Line: 4781
    -- upvalues: u793 (copy)
    local Delta = p949.Delta;

    for _, v in { p948, p947:FindFirstChild("Torso") } do
        if v then
            for _, child in v:GetChildren() do
                if child:IsA("BodyPosition") then
                    local v950 = u793.ByS[child:GetAttribute("RideS")];
                    local Attribute = child:GetAttribute("RideL");

                    if v950 and (v950.Last and typeof(Attribute) == "Vector3") then
                        child.Position = v950.Last * Attribute;
                    elseif Delta and u793.Aims[child] == child.Position then
                        child.Position = Delta * child.Position;
                    end;

                    u793.Aims[child] = child.Position;
                end;
            end;
        end;
    end;
end;

function u793.Mind(p951, p952, p953) -- Line: 4801
    -- upvalues: u793 (copy)
    local Fix = u793.Fix;

    if not Fix then
        return false;
    end;

    if Fix.Until < p953 or (Fix.Model ~= p951 or not Fix.Car.Last) then
        u793.Fix = nil;

        return false;
    end;

    if (p952.Position - Fix.World.Position).Magnitude > u793.FixNear then
        return false;
    end;

    p951:SetPrimaryPartCFrame(Fix.Car.Last * Fix.Local);
    u793.Seat = Fix.Car;

    return true;
end;

u793.Hosted = setmetatable({}, {
    __mode = "k"
});

function u793.Glue(p954, p955) -- Line: 4820
    -- upvalues: u793 (copy)
    if p954.Parent ~= workspace.Terrain or not (u793.Shown and u793.Cars) then
        return;
    end;

    local v956 = u793.Under(p954.WorldPosition);

    if not v956 then
        if p955 < u793.GlueTries then
            task.delay(0, u793.Glue, p954, p955 + 1);
        end;

        return;
    end;

    local WorldCFrame = p954.WorldCFrame;
    p954.Parent = v956.Base;
    p954.WorldCFrame = WorldCFrame;

    for _, descendant in p954:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.LockedToPart = true;
        end;
    end;

    u793.Hosted[p954] = true;
end;

function u793.Unglue() -- Line: 4842
    -- upvalues: u793 (copy)
    for _, v in u793.Cars or {} do
        for _, v2 in { v.Base, v.Ear or v.Base } do
            for _, child in v2:GetChildren() do
                if child:IsA("Attachment") then
                    local WorldCFrame = child.WorldCFrame;
                    child.Parent = workspace.Terrain;
                    child.WorldCFrame = WorldCFrame;
                end;
            end;
        end;
    end;

    table.clear(u793.Hosted);
end;

u793.Echoes = {};
u793.Calls = {};
u793.CallAt = 0;
u793.CallKeep = 4;
u793.CallNear = 150;
u793.CharSounds = {
    Climbing = true,
    Died = true,
    FreeFalling = true,
    GettingUp = true,
    Jumping = true,
    Landing = true,
    Running = true,
    Splash = true,
    Swimming = true
};

function u793.EchoRides(p957, p958) -- Line: 4863
    -- upvalues: u793 (copy)
    if u793.Stuck[p957] or (u793.Stuck[p958] or u793.Rig and p958:IsDescendantOf(u793.Rig)) then
        return true;
    end;

    for _, v in { p957, p958 } do
        if v:GetAttribute("RideServer") or (v:GetAttribute("RideCarS") ~= nil or v:GetAttribute("RideLocal") ~= nil) then
            return true;
        end;

        local v959 = v:FindFirstAncestorOfClass("Model");

        if v959 and v959:FindFirstChildOfClass("Humanoid") then
            return true;
        end;
    end;

    return false;
end;

function u793.EchoWant(p960, p961, p962) -- Line: 4879
    -- upvalues: u793 (copy), Players (copy)
    if not p962:IsA("BasePart") or u793.Bin and p962:IsDescendantOf(u793.Bin) then
        return nil;
    end;

    if u793.CharSounds[p960.Name] and p962.Name == "HumanoidRootPart" then
        return nil;
    end;

    local v963 = p962.AssemblyRootPart or p962;
    local v964 = Players.LocalPlayer and Players.LocalPlayer.Character;

    if v964 and (not v963.Anchored and v963:IsDescendantOf(v964)) then
        return nil;
    end;

    if u793.EchoRides(p962, v963) then
        return u793.Under(p961:IsA("Attachment") and p961.WorldPosition or p962.Position);
    end;

    return nil;
end;

function u793.Echo(p965) -- Line: 4897
    -- upvalues: u793 (copy)
    if u793.Echoes[p965] or not (u793.Shown and u793.Cars) then
        return;
    end;

    local Parent = p965.Parent;
    local v966;

    if Parent and Parent:IsA("Attachment") then
        v966 = Parent.Parent or Parent;
    else
        v966 = Parent;
    end;

    if not (v966 and v966:IsA("BasePart")) then
        return;
    end;

    local v967 = u793.EchoWant(p965, Parent, v966);

    if not (v967 and v967.Ear) then
        if not u793.Calls[p965] then
            local Position = v966.Position;

            for _, v in u793.Cars do
                if v.Last and (v.Last.Position - Position).Magnitude < u793.CallNear then
                    u793.Calls[p965] = os.clock() + u793.CallKeep;

                    return;
                end;
            end;
        end;

        return;
    end;

    u793.Calls[p965] = nil;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "RideEcho";
    Attachment.Parent = v967.Ear;
    Attachment.WorldCFrame = Parent:IsA("Attachment") and Parent.WorldCFrame or v966.CFrame;
    u793.Echoes[p965] = {
        Holder = Parent,
        Att = Attachment
    };
    p965.Parent = Attachment;
end;

function u793.Unecho(p968, p969) -- Line: 4928
    -- upvalues: u793 (copy)
    u793.Echoes[p968] = nil;

    if p968.Parent == p969.Att then
        if p969.Holder.Parent and p969.Holder:IsDescendantOf(workspace) then
            p968.Parent = p969.Holder;
        else
            p968:Destroy();
        end;
    end;

    p969.Att:Destroy();
end;

function u793.Hush() -- Line: 4940
    -- upvalues: u793 (copy)
    for i, v in u793.Echoes do
        u793.Unecho(i, v);
    end;

    table.clear(u793.Calls);
end;

function u793.Echoed() -- Line: 4947
    -- upvalues: u793 (copy)
    for i, v in u793.Echoes do
        local Holder = v.Holder;
        local v970 = nil;
        local v971 = nil;

        if i.Parent == v.Att and (Holder.Parent and Holder:IsDescendantOf(workspace)) then
            if Holder:IsA("Attachment") then
                v970 = Holder.WorldCFrame;
                v971 = Holder.Parent;
            elseif Holder:IsA("BasePart") then
                v970 = Holder.CFrame;
                v971 = Holder;
            end;
        end;

        if v970 and (v971 and u793.EchoWant(i, Holder, v971)) then
            v.Att.WorldCFrame = v970;
        else
            u793.Unecho(i, v);
        end;
    end;

    local os_clock_ret = os.clock();

    if u793.CallAt <= os_clock_ret and next(u793.Calls) then
        u793.CallAt = os_clock_ret + 0.1;

        for i, v in u793.Calls do
            if v < os_clock_ret or not i.Parent then
                u793.Calls[i] = nil;
            elseif i.Playing or i.IsPlaying then
                u793.Echo(i);
            end;
        end;
    end;
end;

u793.PutFresh = 0.1;

function u793.Put(p972, p973, p974) -- Line: 4979
    -- upvalues: u793 (copy)
    local Last = p973.Last;

    if not Last then
        return;
    end;

    local v975 = Last * p974;
    local HumanoidRootPart = p972:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart then
        HumanoidRootPart = HumanoidRootPart.AssemblyRootPart;
    end;

    if HumanoidRootPart and HumanoidRootPart:IsDescendantOf(p972) then
        HumanoidRootPart.CFrame = v975 * p972:GetPivot():ToObjectSpace(HumanoidRootPart.CFrame);
    else
        p972:PivotTo(v975);
    end;

    u793.OwnPut = {
        Car = p973,
        Local = p974,
        At = os.clock()
    };
end;

function u793.Move(p976, p977) -- Line: 4995
    local HumanoidRootPart = p976:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart then
        HumanoidRootPart = HumanoidRootPart.AssemblyRootPart;
    end;

    if not (HumanoidRootPart and HumanoidRootPart:IsDescendantOf(p976)) then
        p976:PivotTo(p977);

        return;
    end;

    local v978 = nil;

    for _, child in p976:GetChildren() do
        if child:IsA("BasePart") then
            if child ~= HumanoidRootPart and child.AssemblyRootPart == child then
                v978 = v978 or {};
                table.insert(v978, child);
            end;
        elseif child:IsA("Model") then
            local v979 = child.PrimaryPart or (child:FindFirstChildWhichIsA("BasePart") or child:FindFirstChildWhichIsA("BasePart", true));

            if v979 and v979.AssemblyRootPart ~= HumanoidRootPart then
                p976:PivotTo(p977);

                return;
            end;
        end;
    end;

    local v980 = p977 * p976:GetPivot():Inverse();
    HumanoidRootPart.CFrame = v980 * HumanoidRootPart.CFrame;

    if v978 then
        for _, v in v978 do
            v.CFrame = v980 * v.CFrame;
        end;
    end;
end;

function u793.Place() -- Line: 5026
    -- upvalues: u793 (copy), Players (copy)
    local os_clock_ret = os.clock();
    local Poses = u793.Poses;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    for i, v in Poses do
        if v.World then
            if i.Parent and os_clock_ret - v.At <= u793.PoseLife then
                local math_clamp_ret = math.clamp((os_clock_ret - v.At) / v.Span, 0, 1);
                local v981 = v.From:Lerp(v.To, math_clamp_ret);
                local math_clamp_ret2 = math.clamp(1 - (os_clock_ret - v.OffAt) / u793.TrailBlend, 0, 1);

                if math_clamp_ret2 > 0 then
                    v981 = v981 + v.Off * (math_clamp_ret2 * math_clamp_ret2 * (3 - math_clamp_ret2 * 2));
                end;

                u793.Move(i, v981);
                u793.Pose(v, v981, math_clamp_ret);
            else
                Poses[i] = nil;
            end;
        else
            local Last = v.Car.Last;
            local PoseLife = u793.PoseLife;
            local v982 = false;

            if i == LocalPlayer then
                local HumanoidRootPart = i:FindFirstChild("HumanoidRootPart");

                if HumanoidRootPart then
                    HumanoidRootPart = HumanoidRootPart.AssemblyRootPart;
                end;

                if HumanoidRootPart and (HumanoidRootPart.Anchored and not HumanoidRootPart:IsDescendantOf(i)) then
                    v982 = true;
                elseif HumanoidRootPart and HumanoidRootPart.Anchored then
                    if v.Self then
                        v.At = os_clock_ret;
                    end;
                else
                    PoseLife = v.Self and -1 or u793.OwnLife;
                end;
            end;

            if v982 then
                Poses[i] = nil;
            elseif i.Parent and (Last and PoseLife >= os_clock_ret - v.At) then
                if u793.Driven(i) then
                    v.Driven = true;
                else
                    if v.Driven then
                        v.Driven = nil;
                        local v983 = Last:ToObjectSpace(i:GetPivot());
                        local OwnPut = u793.OwnPut;

                        if i == LocalPlayer and (OwnPut and (OwnPut.Car == v.Car and os_clock_ret - OwnPut.At <= u793.PutFresh)) then
                            v983 = OwnPut.Local;
                        end;

                        local Release = u793.Release;
                        v.From = v983;
                        v.At = os_clock_ret;
                        v.Span = Release;

                        if i == LocalPlayer and v.Self then
                            v.To = v.From;
                        end;
                    end;

                    local math_clamp_ret = math.clamp((os_clock_ret - v.At) / v.Span, 0, 1);

                    if i == LocalPlayer then
                        u793.Put(i, v.Car, v.From:Lerp(v.To, math_clamp_ret));
                    else
                        local v984 = Last * v.From:Lerp(v.To, math_clamp_ret);
                        u793.Move(i, v984);
                        u793.Pose(v, v984, math_clamp_ret);
                    end;

                    if v.Limbs then
                        for i2, v2 in v.Limbs do
                            if i2.Parent and (not i2.Anchored and i2.AssemblyRootPart == i2) then
                                i2.CFrame = Last * v2.From:Lerp(v2.To, math_clamp_ret);
                            end;
                        end;
                    end;
                end;
            else
                if i == LocalPlayer and (v.Self and (Last and i.Parent)) then
                    local OwnPut = u793.OwnPut;
                    local v985;

                    if OwnPut then
                        if OwnPut.Car == v.Car then
                            v985 = os_clock_ret - OwnPut.At <= u793.PutFresh;
                        else
                            v985 = false;
                        end;
                    else
                        v985 = OwnPut;
                    end;

                    if u793.Driven(i) then
                        if v985 then
                            u793.Put(i, v.Car, OwnPut.Local);
                        end;
                    else
                        u793.Put(i, v.Car, v985 and OwnPut.Local or v.To);
                    end;
                end;

                Poses[i] = nil;
            end;
        end;
    end;
end;

function u793.Enforce(p986) -- Line: 5110
    -- upvalues: u793 (copy), ReplicatedStorage (copy)
    local Map = workspace:FindFirstChild("Map");
    local Copies = u793.Copies;
    local Kit = u793.Kit;

    if not (Map and (Copies and Kit)) then
        return;
    end;

    for i, v in Copies do
        if i == p986 then
            if v.Parent ~= Map then
                v.Parent = Map;
            end;
        elseif v.Parent == Map then
            local v987;

            if i == "A" then
                v987 = ReplicatedStorage or Kit;
            else
                v987 = Kit;
            end;

            v.Parent = v987;
        end;
    end;
end;

u793.FirmHooked = setmetatable({}, {
    __mode = "k"
});

function u793.Firm(p988) -- Line: 5129
    -- upvalues: u793 (copy)
    local v989 = p988.Parent and u793.ByModel[p988.Parent];

    if not (v989 and v989.Hard[p988]) then
        return;
    end;

    local v990 = not (v989.Gone[p988] or u793.Softened) and not u793.Ghosts[p988];

    if p988.CanCollide ~= v990 then
        p988.CanCollide = v990;
    end;
end;

function u793.Soft(p991) -- Line: 5140
    -- upvalues: u793 (copy)
    if u793.Softened == p991 or not u793.Cars then
        return;
    end;

    u793.Softened = p991;

    for _, v in u793.Cars do
        local v992 = v;

        for _, v2 in v.Solid do
            v2.CanCollide = not p991 and not v992.Gone[v2];
        end;

        for i in v992.Bits do
            i.CanCollide = not p991;
        end;
    end;
end;

function u793.Jump(p993, p994, p995) -- Line: 5155
    local AssemblyLinearVelocity = p994.AssemblyLinearVelocity;
    p993:PivotTo(p995 * p993:GetPivot());
    p994.AssemblyLinearVelocity = p995:VectorToWorldSpace(AssemblyLinearVelocity);
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local Focus = workspace_CurrentCamera.Focus;
        workspace_CurrentCamera.CFrame = p995 * workspace_CurrentCamera.CFrame;
        workspace_CurrentCamera.Focus = p995 * Focus;
    end;
end;

function u793.Twin(p996) -- Line: 5167
    -- upvalues: u793 (copy)
    local v997 = u793.Copies and u793.Copies.Bay;
    local Bay = u793.Bay;

    if not (v997 and Bay) then
        return nil;
    end;

    local v998 = Bay * CFrame.new(0, 0, -p996.S);
    local Made = p996.Made;
    local Spots = p996.Spots;

    for _, child in v997:GetChildren() do
        if child:IsA("Model") and child:GetAttribute("CarS") == p996.S then
            local v999 = 0;
            local v1000 = {};
            local v1001 = {};

            for _, descendant in child:GetDescendants() do
                local v1002 = descendant:IsA("BasePart") and descendant:GetAttribute("DID") and descendant:GetAttribute("DHome");

                if typeof(v1002) == "CFrame" then
                    v999 = v999 + 1;
                    local v1003 = v998:PointToObjectSpace(v1002.Position);
                    local v1004 = nil;
                    local v1005;

                    if Spots[v999] and (not v1000[v999] and (Spots[v999] - v1003).Magnitude < 0.2) then
                        v1004 = v999;
                        v1005 = descendant;
                    else
                        v1005 = descendant;

                        for i, v in Spots do
                            if not v1000[i] and (v - v1003).Magnitude < 0.2 then
                                v1004 = i;
                                break;
                            end;
                        end;
                    end;

                    if v1004 then
                        v1000[v1004] = true;
                        table.insert(v1001, {
                            Cut = false,
                            Count = 0,
                            Part = v1005,
                            Copy = Made[v1004]
                        });
                    end;
                end;
            end;

            return #v1001 == #Made and v1001 and v1001 or nil;
        end;
    end;

    return nil;
end;

function u793.Wear() -- Line: 5207
    -- upvalues: u793 (copy), u1 (copy)
    local Cars = u793.Cars;
    local Bay = u793.Bay;

    if not (Cars and Bay) then
        return;
    end;

    local originalPartInfo = u1.originalPartInfo;
    local sourcePartToSplits = u1.sourcePartToSplits;
    local chunks = u1.chunks;

    for _, v in Cars do
        local Pairs = v.Pairs;
        local v1006;

        if Pairs == nil then
            Pairs = u793.Twin(v);

            if Pairs then
                v.Pairs = Pairs;
                v1006 = v;
                local v1007 = {};

                for _, v2 in Pairs do
                    v1007[v2.Copy] = v2.Part;
                end;

                v1006.Of = v1007;
            else
                v.Tries = (v.Tries or 0) + 1;

                if v.Tries > 25 then
                    v.Pairs = false;
                    v1006 = v;
                else
                    v1006 = v;
                end;
            end;
        else
            v1006 = v;
        end;

        if Pairs then
            local v1008 = Bay * CFrame.new(0, 0, -v1006.S);
            local Base = v1006.Base;

            for _, v2 in Pairs do
                local Part = v2.Part;
                local v1009 = 0;
                local v1010 = originalPartInfo[Part] and sourcePartToSplits[Part];
                local v1011 = originalPartInfo[Part] and (v1010 and (v1010.LastCut or 0) or 0) or false;
                local v1012;

                if v1010 then
                    v1012 = v2;

                    for i, v3 in v1010 do
                        if i ~= "LastCut" then
                            for _, v4 in v3 do
                                if v4.OwnedPart and not chunks[v4.OwnedPart] then
                                    v1009 = v1009 + 1;
                                end;
                            end;
                        end;
                    end;
                else
                    v1012 = v2;
                end;

                if v1011 ~= v1012.Cut or v1009 ~= v1012.Count then
                    v1012.Cut = v1011;
                    v1012.Count = v1009;
                    local Copy = v1012.Copy;

                    if v1012.Bits then
                        for _, v3 in v1012.Bits do
                            v1006.Bits[v3] = nil;
                            v3:Destroy();
                        end;

                        v1012.Bits = nil;
                    end;

                    if v1011 then
                        v1006.Gone[Copy] = true;
                        Copy.CanCollide = false;
                        Copy.LocalTransparencyModifier = 1;
                        local v1013 = {};

                        if v1010 then
                            for i, v3 in v1010 do
                                if i ~= "LastCut" then
                                    for _, v4 in v3 do
                                        local OwnedPart = v4.OwnedPart;

                                        if OwnedPart and (OwnedPart ~= Part and not (chunks[OwnedPart] or (not OwnedPart.Parent or math.abs(OwnedPart.Position.Y) >= 5000))) then
                                            local v1014 = OwnedPart:Clone();

                                            for i2 in v1014:GetAttributes() do
                                                v1014:SetAttribute(i2, nil);
                                            end;

                                            local CanCollide = OwnedPart.CanCollide;
                                            v1014.LocalTransparencyModifier = 0;
                                            v1014.CanTouch = false;
                                            v1014.CastShadow = false;
                                            v1014.Anchored = false;
                                            local v1015;

                                            if CanCollide then
                                                v1015 = not u793.Softened;
                                            else
                                                v1015 = CanCollide;
                                            end;

                                            v1014.CanCollide = v1015;
                                            v1014.CFrame = (v1006.Hull or Base).CFrame * v1008:ToObjectSpace(OwnedPart.CFrame);
                                            local WeldConstraint = Instance.new("WeldConstraint");
                                            WeldConstraint.Part0 = v1006.Hull or Base;
                                            WeldConstraint.Part1 = v1014;
                                            WeldConstraint.Parent = v1014;
                                            v1014.Parent = Base.Parent;
                                            table.insert(v1013, v1014);

                                            if CanCollide then
                                                v1006.Bits[v1014] = true;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        v1012.Bits = v1013;
                    else
                        v1006.Gone[Copy] = nil;
                        Copy.LocalTransparencyModifier = 0;

                        if v1006.Hard[Copy] then
                            Copy.CanCollide = not u793.Softened;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

function u793.Scoop(p1016) -- Line: 5312
    -- upvalues: u793 (copy), Players (copy)
    u793.Ghost = nil;
    u793.Soft(false);
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local v1017;

    if LocalPlayer then
        v1017 = LocalPlayer:FindFirstChild("HumanoidRootPart");
    else
        v1017 = LocalPlayer;
    end;

    local Units = u793.Units;

    if not (p1016 and (v1017 and Units)) then
        return;
    end;

    local v1018 = p1016:PointToObjectSpace(v1017.Position);

    if math.abs(v1018.X) > u793.RideHalf or (v1018.Y < -u793.GhostPad or v1018.Y > u793.RideTop) then
        return;
    end;

    local v1019 = nil;

    for _, v in Units do
        local math_abs_ret = math.abs(v1018.Z + v.S);

        if math_abs_ret <= v.Half + u793.RidePad and (not v1019 or math_abs_ret < math.abs(v1018.Z + v1019.S)) then
            v1019 = v;
        end;
    end;

    if not (v1019 and (v1018.Y < u793.SeatY - 3 or math.abs(v1018.X) > u793.SafeHalf)) then
        return;
    end;

    local v1020 = v1019.Half - u793.SeatEnd;
    local math_clamp_ret = math.clamp(v1018.X, -u793.SafeHalf, u793.SafeHalf);
    local math_max_ret = math.max(v1018.Y, u793.SeatY);
    local v1021 = math.clamp(v1018.Z + v1019.S, -v1020, v1020) - v1019.S;
    local v1022 = p1016 * Vector3.new(math_clamp_ret, math_max_ret, v1021);
    u793.Jump(LocalPlayer, v1017, CFrame.new(v1022 - v1017.Position));
    v1017.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
end;

function u793.Plough(p1023, p1024, p1025, p1026, p1027) -- Line: 5342
    -- upvalues: u793 (copy), u1 (copy)
    local Ghosts = u793.Ghosts;

    if not (p1023 and (u793.Seat and (u793.Shown and u793.Rig))) then
        u793.Dash = nil;

        if next(Ghosts) then
            for i, v in Ghosts do
                if i.Parent then
                    i.CanCollide = not (u793.Softened or v.Gone[i]) and (v.Hard[i] == true and true or v.Bits[i] == true);
                end;
            end;

            table.clear(Ghosts);
        end;

        return;
    end;

    u793.Dash = true;
    local RigParams = u793.RigParams;

    if not RigParams then
        RigParams = OverlapParams.new();
        RigParams.FilterType = Enum.RaycastFilterType.Include;
        u793.RigParams = RigParams;
    end;

    RigParams.FilterDescendantsInstances = { u793.Rig };

    for i = 1, 2 do
        local v1028, v1029;

        if i == 2 then
            v1028 = p1026;
            v1029 = p1025;
        else
            v1028 = p1024;
            v1029 = p1023;
        end;

        local _ = i;

        for _, v in workspace:GetPartBoundsInBox(v1029, v1028, RigParams) do
            if v.CanCollide and not Ghosts[v] then
                local v1030 = u793.ByModel[v.Parent];
                local v1031 = v1030 and v1030.Of and v1030.Of[v];

                if v1030 and (v1030.Bits[v] or v1031 and not u1.IsSturdy(v1031)) then
                    local CFrame2 = v.CFrame;
                    local Size = v.Size;

                    if CFrame2.Y + (math.abs(CFrame2.RightVector.Y) * Size.X + math.abs(CFrame2.UpVector.Y) * Size.Y + math.abs(CFrame2.LookVector.Y) * Size.Z) / 2 >= p1027 + 0.1 then
                        v.CanCollide = false;
                        Ghosts[v] = v1030;
                    end;
                end;
            end;
        end;
    end;
end;

function u793.Under(p1032) -- Line: 5385
    -- upvalues: u793 (copy)
    for _, v in u793.Cars or {} do
        local Last = v.Last;

        if Last then
            local v1033 = Last:PointToObjectSpace(p1032);

            if math.abs(v1033.X) <= u793.RideHalf + 2 and (v1033.Y >= u793.StickLow and (v1033.Y <= u793.RideTop or (v.AirUntil or 0) > os.clock() and v1033.Y <= u793.ExitSky)) and math.abs(v1033.Z) <= v.Half + u793.RidePad then
                return v;
            end;
        end;
    end;

    return nil;
end;

function u793.Column(p1034, p1035) -- Line: 5398
    -- upvalues: u793 (copy)
    local v1036;

    if p1034 then
        v1036 = p1034.Last;
    else
        v1036 = p1034;
    end;

    if not v1036 then
        return false;
    end;

    local v1037 = v1036:PointToObjectSpace(p1035);
    local v1038;

    if math.abs(v1037.X) <= u793.RideHalf + 2 and (v1037.Y > u793.RideTop and v1037.Y <= u793.ExitSky) then
        v1038 = math.abs(v1037.Z) <= p1034.Half + u793.RidePad;
    else
        v1038 = false;
    end;

    return v1038;
end;

function u793.Part(p1039) -- Line: 5407
    -- upvalues: u793 (copy)
    if not (u793.Shown and u793.Cars) then
        return nil;
    end;

    local v1040 = u793.Under(p1039);

    if v1040 then
        return v1040.Base, v1040.Last;
    end;

    return nil;
end;

function u793.Source(p1041) -- Line: 5418
    -- upvalues: u793 (copy)
    local v1042;

    if p1041 then
        v1042 = u793.ByModel[p1041.Parent];
    else
        v1042 = p1041;
    end;

    return v1042 and (v1042.Of and v1042.Of[p1041]) or nil;
end;

function u793.StuckOf(p1043) -- Line: 5423
    -- upvalues: u793 (copy)
    local v1044 = u793.Shown and u793.Cars and u793.Stuck[p1043];
    local v1045 = v1044 and not v1044.Server and v1044.Car;

    if v1045 and v1045.Last then
        return v1045.Base, v1045.Last;
    end;

    return nil;
end;

u793.PuffSeen = setmetatable({}, {
    __mode = "k"
});

function u793.Lock(p1046, p1047) -- Line: 5434
    for _, descendant in p1046:GetDescendants() do
        if descendant:IsA("ParticleEmitter") and not descendant.LockedToPart then
            descendant.LockedToPart = true;
            descendant:SetAttribute("RideLocked", true);
            table.insert(p1047, descendant);
        end;
    end;

    return p1047;
end;

function u793.Unlock(p1048) -- Line: 5445
    for _, v in p1048 do
        if v.Parent then
            v.LockedToPart = false;
            v:SetAttribute("RideLocked", nil);
        end;
    end;
end;

u793.NoFume = setmetatable({}, {
    __mode = "k"
});

function u793.Settle(p1049) -- Line: 5456
    -- upvalues: u793 (copy)
    local os_clock_ret = os.clock();

    for _, v in p1049 do
        if v.Parent then
            v.LockedToPart = false;
            u793.Fumes[v] = nil;
            u793.NoFume[v] = os_clock_ret + v.Lifetime.Max / math.max(v.TimeScale, 0.01) + 0.5;
        end;
    end;
end;

function u793.Home(p1050) -- Line: 5467
    -- upvalues: u793 (copy)
    local Att = p1050.Att;
    local Home = p1050.Home;

    if not p1050.Lit then
        u793.Settle(p1050.List);
    end;

    if Att.Parent and (Att.Parent == Home and not (p1050.Moved or p1050.Wrote ~= nil and Att.CFrame ~= p1050.Wrote)) then
        Att.CFrame = p1050.Local;
    end;

    if not p1050.Lit then
        return;
    end;

    if Home then
        Home = Home:FindFirstAncestorWhichIsA("Model");
    end;

    local v1051;

    if Home then
        v1051 = Home:FindFirstChild("HumanoidRootPart");
    else
        v1051 = Home;
    end;

    if v1051 and (u793.Shown and (u793.Cars and u793.Spot(v1051.Position))) then
        for _, v in p1050.Locks do
            if v.Parent then
                u793.Fumes[v] = Home;
            end;
        end;

        return;
    end;

    u793.Unlock(p1050.Locks);
end;

function u793.Puff() -- Line: 5491
    -- upvalues: u793 (copy)
    for _, v in u793.Puffs do
        if not v.Free then
            local Att = v.Att;
            local v1052;

            if Att.Parent == v.Home and (v.Wrote == nil or Att.CFrame == v.Wrote) then
                v1052 = v;

                for _, v2 in v.List do
                    if v2.Enabled then
                        v1052.Free = true;
                        v1052.Lit = true;
                        break;
                    end;
                end;
            else
                v.Free = true;
                v.Moved = true;
                u793.Settle(v.List);
                v1052 = v;
            end;

            local Last = v1052.Car.Last;

            if not (v1052.Free or Last) then
                v1052.Free = true;
                u793.Settle(v1052.List);
            end;

            if not v1052.Free and Last then
                v1052.Here = v1052.Here or Last:ToObjectSpace(Att.WorldCFrame);
                Att.WorldCFrame = Last * v1052.Here;
                v1052.Wrote = Att.CFrame;
            end;
        end;
    end;
end;

function u793.Clear() -- Line: 5520
    -- upvalues: u793 (copy)
    for _, v in u793.Puffs do
        u793.Home(v);
    end;

    table.clear(u793.Puffs);
    table.clear(u793.PuffQueue);

    for i in u793.Fumes do
        if i.Parent then
            i.LockedToPart = false;
        end;
    end;

    table.clear(u793.Fumes);

    for _, v in u793.Stuck do
        u793.Lengthen(v);

        if v.Locks then
            u793.Unlock(v.Locks);
        end;
    end;
end;

function u793.Fume(p1053) -- Line: 5540
    -- upvalues: u793 (copy), u1 (copy)
    local PuffQueue = u793.PuffQueue;
    local Puffs = u793.Puffs;

    for i = #PuffQueue, 1, -1 do
        local v1054 = PuffQueue[i];
        PuffQueue[i] = nil;
        local Parent = v1054.Parent;
        local v1055;

        if Parent then
            v1055 = Parent:FindFirstAncestorWhichIsA("Model");
        else
            v1055 = Parent;
        end;

        local v1056 = workspace:FindFirstChild(u1.BodyFolder);
        local v1057 = Parent and (not u793.PuffSeen[v1054] and Parent:IsA("BasePart"));

        if v1057 then
            if v1055 == nil or v1055.Parent ~= v1056 then
                v1057 = false;
            elseif u793.Limbed(v1055, Parent) then
                v1057 = not v1054:FindFirstAncestorWhichIsA("Accessory") and not v1054:FindFirstAncestorWhichIsA("Tool");
            elseif v1054.Position.Magnitude > u793.CarryOff then
                v1057 = u793.Carried(v1055, Parent) and (not v1054:FindFirstAncestorWhichIsA("Accessory") and not v1054:FindFirstAncestorWhichIsA("Tool"));
            else
                v1057 = false;
            end;
        end;

        local v1058;

        if v1057 then
            u793.PuffSeen[v1054] = true;
            local v1059 = u793.Under(Parent.Position);
            v1058 = i;
            local v1060 = {};
            local v1061 = 0;
            local v1062 = true;

            for _, descendant in v1054:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    table.insert(v1060, descendant);
                    local v1063 = descendant.Lifetime.Max / math.max(descendant.TimeScale, 0.01);
                    v1061 = math.max(v1061, v1063);

                    if descendant.Enabled or descendant.LockedToPart and not u793.Fumes[descendant] then
                        v1062 = false;
                    end;
                elseif not (descendant:IsA("Light") or descendant:IsA("Sound")) then
                    v1062 = false;
                end;
            end;

            if #v1060 ~= 0 and v1062 then
                local v1064 = Parent:FindFirstAncestorWhichIsA("Model");

                if v1064 then
                    for _, descendant in v1064:GetDescendants() do
                        if (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Constraint"))) and (descendant.Attachment0 == v1054 or descendant.Attachment1 == v1054) then
                            v1062 = false;
                            break;
                        end;
                    end;
                end;

                if v1062 then
                    if v1059 and (v1059.Last and #Puffs < u793.PuffMax) then
                        local v1065 = {
                            Att = v1054,
                            Home = Parent,
                            Local = v1054.CFrame,
                            Wrote = v1054.CFrame,
                            Locks = {},
                            List = v1060,
                            Car = v1059,
                            Until = p1053 + math.min(v1061, u793.PuffLong) + 0.5
                        };

                        for _, v in v1060 do
                            if not v.LockedToPart then
                                v.LockedToPart = true;
                                table.insert(v1065.Locks, v);
                            end;
                        end;

                        table.insert(Puffs, v1065);
                    else
                        u793.Settle(v1060);
                    end;
                end;
            end;
        else
            v1058 = i;
        end;
    end;

    for i = #Puffs, 1, -1 do
        local v1066 = Puffs[i];
        local v1067;

        if v1066.Att.Parent then
            if v1066.Free or v1066.Until < p1053 then
                u793.Home(v1066);
                table.remove(Puffs, i);
                v1067 = i;
            else
                v1067 = i;
            end;
        else
            table.remove(Puffs, i);
            v1067 = i;
        end;
    end;

    if p1053 < (u793.FumeAt or 0) then
        return;
    end;

    u793.FumeAt = p1053 + u793.FumeEvery;
    local Fumes = u793.Fumes;
    local v1068 = workspace:FindFirstChild(u1.BodyFolder);

    if v1068 then
        for _, child in v1068:GetChildren() do
            local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart and u793.Spot(HumanoidRootPart.Position) then
                local v1069 = child;

                for _, descendant in child:GetDescendants() do
                    if descendant:IsA("ParticleEmitter") and not (descendant.LockedToPart or ((u793.NoFume[descendant] or 0) > p1053 or not descendant.Enabled and u793.WorldSpot(descendant.Parent, v1069))) then
                        descendant.LockedToPart = true;
                        Fumes[descendant] = v1069;
                    elseif descendant:IsA("Sound") and (not u793.Echoes[descendant] and (descendant.Playing or descendant.IsPlaying)) then
                        u793.Echo(descendant);
                    end;
                end;
            end;
        end;
    end;

    for i, v in Fumes do
        if i.Parent then
            local v1070 = v.Parent and v:FindFirstChild("HumanoidRootPart");

            if not (v1070 and u793.Spot(v1070.Position)) then
                i.LockedToPart = false;
                Fumes[i] = nil;
            end;
        else
            Fumes[i] = nil;
        end;
    end;
end;

function u793.Tap() -- Line: 5637
    -- upvalues: u793 (copy), u1 (copy)
    local v1071 = {};

    for _, v in { "Thrown", "Effects", "VFX", "Fx", "Ignore" } do
        local v1072 = workspace:FindFirstChild(v);

        if v1072 then
            table.insert(v1071, v1072);
        end;
    end;

    local FxParams = u793.FxParams;

    if not FxParams then
        FxParams = OverlapParams.new();
        FxParams.FilterType = Enum.RaycastFilterType.Include;
        u793.FxParams = FxParams;
    end;

    FxParams.FilterDescendantsInstances = v1071;
    u793.TapAt = os.clock() + 5;

    if not u793.EchoHook then
        u793.EchoHook = workspace.DescendantAdded:Connect(function(p1073) -- Line: 5654
            -- upvalues: u793 (ref)
            if u793.Shown and p1073:IsA("Sound") then
                task.defer(u793.Echo, p1073);
            end;
        end);
    end;

    local u1074 = workspace:FindFirstChild(u1.BodyFolder);

    if u1074 and u793.Wired ~= u1074 then
        u793.Wired = u1074;
        u1074.DescendantAdded:Connect(function(p1075) -- Line: 5663
            -- upvalues: u793 (ref), u1074 (copy)
            if not u793.Shown then
                return;
            end;

            if p1075:IsA("Attachment") and #u793.PuffQueue < u793.PuffMax then
                table.insert(u793.PuffQueue, p1075);

                return;
            end;

            if p1075:IsA("ParticleEmitter") and (not p1075.LockedToPart and (u793.NoFume[p1075] or 0) <= os.clock()) then
                local v1076 = p1075;

                while p1075 and p1075.Parent ~= u1074 do
                    p1075 = p1075.Parent;
                end;

                local v1077;

                if p1075 then
                    v1077 = p1075:FindFirstChild("HumanoidRootPart");
                else
                    v1077 = p1075;
                end;

                if v1077 and u793.Spot(v1077.Position) then
                    v1076.LockedToPart = true;
                    u793.Fumes[v1076] = p1075;
                end;
            end;
        end);
    end;

    for _, v in v1071 do
        if not u793.Taps[v] then
            u793.Taps[v] = true;
            v.DescendantAdded:Connect(function(p1078) -- Line: 5685
                -- upvalues: u793 (ref)
                if not u793.Shown then
                    return;
                end;

                if p1078:IsA("BasePart") then
                    if #u793.Quiet < u793.QuietMax then
                        table.insert(u793.Quiet, p1078);
                    end;
                elseif p1078:IsA("ParticleEmitter") and (not p1078.LockedToPart and u793.Cars) then
                    local Parent = p1078.Parent;
                    local v1079;

                    if Parent then
                        v1079 = Parent:IsA("Attachment") and Parent.WorldPosition;

                        if not v1079 then
                            if Parent:IsA("BasePart") then
                                v1079 = Parent.Position or nil;
                            else
                                v1079 = nil;
                            end;
                        end;
                    else
                        v1079 = nil;
                    end;

                    if v1079 and u793.Under(v1079) then
                        p1078.LockedToPart = true;
                        p1078:SetAttribute("RideLocked", true);
                    end;
                end;
            end);
        end;
    end;
end;

u793.Taps = setmetatable({}, {
    __mode = "k"
});
u793.ScanEvery = 0.1;
u793.ScanIdle = 0.5;
u793.ScanNear = 30;

function u793.Bodies() -- Line: 5710
    -- upvalues: u1 (copy)
    local v1080 = workspace:FindFirstChild(u1.BodyFolder);
    local v1081 = {};

    for _, v in v1080 and v1080:GetChildren() or {} do
        local HumanoidRootPart = v:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            table.insert(v1081, HumanoidRootPart.Position);
        end;
    end;

    return v1081;
end;

function u793.Occupied(p1082, p1083, p1084) -- Line: 5722
    -- upvalues: u793 (copy)
    for _, v in p1084 do
        local v1085 = p1083:PointToObjectSpace(v);

        if math.abs(v1085.X) <= u793.RideHalf + u793.ScanNear and (v1085.Y >= -u793.ScanNear and (v1085.Y <= u793.ExitSky and math.abs(v1085.Z) <= p1082.Half + u793.ScanNear)) then
            return true;
        end;
    end;

    return false;
end;

u793.TrailMax = 3;
u793.TrailMin = 0.3;
u793.TrailSlow = 6;
u793.TrailBlend = 0.25;
u793.FarSkip = 600;
u793.FarEvery = 0.1;
u793.BoneNames = { "Torso", "Head", "Left Arm", "Right Arm", "Left Leg", "Right Leg" };

function u793.BonesOf(p1086, p1087) -- Line: 5736
    -- upvalues: u793 (copy)
    if not p1086:FindFirstChild("Ragdoll") then
        return nil;
    end;

    local v1088 = p1087.CFrame:Inverse();
    local AssemblyRootPart = p1087.AssemblyRootPart;
    local v1089 = {};

    for _, v in u793.BoneNames do
        local v1090 = p1086:FindFirstChild(v);

        if v1090 and (v1090:IsA("BasePart") and v1090.AssemblyRootPart ~= AssemblyRootPart) then
            table.insert(v1089, { v1090, v1088 * v1090.CFrame });
        end;
    end;

    return #v1089 > 0 and v1089 and v1089 or nil;
end;

function u793.Bones(p1091, p1092, p1093) -- Line: 5752
    if type(p1092) ~= "table" then
        p1091.Bones = nil;

        return;
    end;

    local Bones = p1091.Bones;
    local v1094 = {};

    for _, v in p1092 do
        local v1095;

        if type(v) == "table" then
            v1095 = v[1];
        else
            v1095 = false;
        end;

        local v1096;

        if type(v) == "table" then
            v1096 = v[2];
        else
            v1096 = false;
        end;

        if typeof(v1095) == "Instance" and typeof(v1096) == "CFrame" then
            local v1097;

            if Bones then
                v1097 = Bones[v1095];
            else
                v1097 = Bones;
            end;

            local v1098 = {};
            local v1099;

            if v1097 and p1093 then
                v1099 = v1097.From:Lerp(v1097.To, p1093) or v1096;
            else
                v1099 = v1096;
            end;

            v1098.From = v1099;
            v1098.To = v1096;
            v1094[v1095] = v1098;
        end;
    end;

    p1091.Bones = v1094;
end;

function u793.Pose(p1100, p1101, p1102) -- Line: 5769
    local Bones = p1100.Bones;

    if not Bones then
        return;
    end;

    for i, v in Bones do
        if i.Parent and (not i.Anchored and i.AssemblyRootPart == i) then
            i.CFrame = p1101 * v.From:Lerp(v.To, p1102);
        end;
    end;
end;

function u793.Then(p1103) -- Line: 5781
    -- upvalues: u793 (copy), Players (copy), u1 (copy)
    local os_clock_ret = os.clock();

    if u793.ThenAt ~= os_clock_ret then
        u793.ThenAt = os_clock_ret;
        local LocalPlayer = Players.LocalPlayer;
        local v1104 = u793.Delay or (LocalPlayer and LocalPlayer:GetNetworkPing() or 0) * 0.5 + u793.DelayPad;
        u793.ThenS = u793.Root and (u793.Path and u1.TrainNow(u793.Root, u793.Path, workspace:GetServerTimeNow() - v1104)) or nil;
    end;

    local ThenS = u793.ThenS;

    return ThenS and u1.TrainFrame(u793.Path, ThenS + p1103.S) or nil;
end;

function u793.Serve(p1105, p1106) -- Line: 5793
    -- upvalues: u793 (copy)
    local Attribute = p1105:GetAttribute("RideLocal");

    if typeof(Attribute) == "CFrame" then
        local v1107 = u793.ByS[p1105:GetAttribute("RideCarS")] or p1106.Car;

        if v1107.Last and p1105.Parent then
            p1105.CFrame = v1107.Last * Attribute;
            p1106.Mine = p1105.CFrame;

            if not p1106.Locks then
                p1106.Locks = u793.Lock(p1105, {});
            end;
        end;

        return;
    end;

    local Last = p1106.Car.Last;

    if not (Last and p1105.Parent) then
        return;
    end;

    local CFrame2 = p1105.CFrame;

    if CFrame2 ~= p1106.Mine then
        local v1108 = u793.Then(p1106.Car);

        if not v1108 then
            return;
        end;

        p1106.Zero = v1108:ToObjectSpace(CFrame2);

        if not p1106.Locks then
            p1106.Locks = u793.Lock(p1105, {});
        end;
    end;

    if p1106.Zero then
        p1105.CFrame = Last * p1106.Zero;
        p1106.Mine = p1105.CFrame;
    end;
end;

u793.RestAt = setmetatable({}, {
    __mode = "k"
});
u793.RestEvery = 0.25;
u793.RestAbove = 1.5;
u793.RestBelow = 3;
u793.RestGap = 3;
u793.RestSkip = { "Thrown", "Effects", "VFX", "Fx", "Ignore" };

function u793.Rests(p1109, p1110) -- Line: 5831
    -- upvalues: u1 (copy), u793 (copy)
    local v1111 = p1110 or p1109.CFrame;
    local Size = p1109.Size;
    local v1112 = math.abs(v1111.RightVector.Y) * Size.X + math.abs(v1111.UpVector.Y) * Size.Y + math.abs(v1111.LookVector.Y) * Size.Z;
    local v1113 = { p1109 };
    local v1114 = workspace:FindFirstChild(u1.BodyFolder);

    if v1114 then
        table.insert(v1113, v1114);
    end;

    for _, v in u793.RestSkip do
        local v1115 = workspace:FindFirstChild(v);

        if v1115 then
            table.insert(v1113, v1115);
        end;
    end;

    local RaycastParams_new_ret2 = RaycastParams.new();
    RaycastParams_new_ret2.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret2.RespectCanCollide = true;
    RaycastParams_new_ret2.FilterDescendantsInstances = v1113;
    local v1116 = workspace:Raycast(Vector3.new(v1111.X, v1111.Y + v1112 / 2 + u793.RestAbove, v1111.Z), Vector3.new(0, -(v1112 + u793.RestAbove + u793.RestBelow), 0), RaycastParams_new_ret2);

    if v1116 and v1111.Y - v1112 / 2 - v1116.Position.Y <= u793.RestGap then
        local Instance2 = v1116.Instance;
        local Rig = u793.Rig;
        local Bin = u793.Bin;

        return (Rig and Instance2:IsDescendantOf(Rig) or Bin and (Instance2:IsDescendantOf(Bin) and Instance2.Name ~= "LooseChip")) and "train" or "world";
    end;

    if v1111 == p1109.CFrame then
        local RestOverlap = u793.RestOverlap;

        if not RestOverlap then
            RestOverlap = OverlapParams.new();
            RestOverlap.FilterType = Enum.RaycastFilterType.Exclude;
            RestOverlap.RespectCanCollide = true;
            u793.RestOverlap = RestOverlap;
        end;

        RestOverlap.FilterDescendantsInstances = v1113;
        local Rig = u793.Rig;
        local Bin = u793.Bin;
        local v1117 = false;

        for _, v in workspace:GetPartsInPart(p1109, RestOverlap) do
            if Rig and v:IsDescendantOf(Rig) or Bin and (v:IsDescendantOf(Bin) and v.Name ~= "LooseChip") then
                return "train";
            end;

            v1117 = true;
        end;

        if v1117 then
            return "world";
        end;
    end;

    local v1118 = u793.Under(v1111.Position);

    if v1118 and v1118.Last then
        local X = v1118.Last:PointToObjectSpace(v1111.Position).X;

        if math.abs(X) <= u793.BoardHalf + 2 then
            return nil;
        end;
    end;

    return "world";
end;

function u793.Loose(p1119) -- Line: 5888
    -- upvalues: u793 (copy)
    local v1120 = u793.Stuck[p1119];

    if v1120 then
        u793.Stuck[p1119] = nil;
        local v1121 = u793;
        v1121.StuckCount = v1121.StuckCount - 1;
        u793.Lengthen(v1120);

        if v1120.Locks then
            u793.Unlock(v1120.Locks);
        end;
    end;
end;

function u793.Fits(p1122) -- Line: 5900
    -- upvalues: u793 (copy)
    if p1122:GetAttribute("RideOwn") then
        return true;
    end;

    if p1122:GetAttribute("RideWorld") then
        return false;
    end;

    local os_clock_ret = os.clock();
    local v1123 = u793.RestAt[p1122];

    if v1123 and os_clock_ret - v1123[1] < u793.RestEvery then
        return v1123[2];
    end;

    local v1124 = u793.Rests(p1122) ~= "world";
    u793.RestAt[p1122] = { os_clock_ret, v1124 };

    return v1124;
end;

function u793.Sift() -- Line: 5917
    -- upvalues: u793 (copy)
    local Stuck = u793.Stuck;

    if os.clock() >= (u793.TapAt or 0) then
        u793.Tap();
    end;

    local FxParams = u793.FxParams;
    local v1125 = u793.RideHalf * 2 + 4;
    local os_clock_ret = os.clock();
    local v1126 = (u793.ScanAt or 0) <= os_clock_ret;

    if v1126 then
        u793.ScanAt = os_clock_ret + u793.ScanEvery;
    end;

    local v1127 = v1126 and u793.Bodies() or nil;

    for _, v in u793.Cars or {} do
        local Last = v.Last;
        local v1128 = (os_clock_ret < (v.AirUntil or 0) and u793.ExitSky or u793.RideTop) - u793.StickLow;
        local v1129;

        if v1126 then
            if Last then
                v1129 = (v.IdleScanAt or 0) <= os_clock_ret and true or u793.Occupied(v, Last, v1127);
            else
                v1129 = Last;
            end;
        else
            v1129 = v1126;
        end;

        if v1129 then
            v.IdleScanAt = os_clock_ret + u793.ScanIdle;
        end;

        if v1129 and u793.StuckCount < u793.StickMax then
            local v1130 = v;

            for _, v2 in workspace:GetPartBoundsInBox(Last * CFrame.new(0, u793.StickLow + v1128 / 2, 0), Vector3.new(v1125, v1128, (v.Half + u793.RidePad) * 2), FxParams) do
                if not (Stuck[v2] or (u793.StuckCount >= u793.StickMax or not u793.Fits(v2))) then
                    Stuck[v2] = {
                        Car = v1130,
                        P0 = v2.Position,
                        F0 = v1130.Prev or Last,
                        Own = v2:GetAttribute("RideOwn"),
                        Server = v2:GetAttribute("RideServer")
                    };
                    local v1131 = u793;
                    v1131.StuckCount = v1131.StuckCount + 1;
                    u793.Shorten(v2, Stuck[v2]);
                end;
            end;
        end;
    end;

    local Quiet = u793.Quiet;

    for i = #Quiet, 1, -1 do
        local v1132 = Quiet[i];
        Quiet[i] = nil;
        local v1133;

        if v1132.Parent and (not Stuck[v1132] and u793.StuckCount < u793.StickMax) then
            local v1134 = u793.Under(v1132.Position);

            if v1134 and (v1134.Last and u793.Fits(v1132)) then
                Stuck[v1132] = {
                    Car = v1134,
                    P0 = v1132.Position,
                    F0 = v1134.Prev or v1134.Last,
                    Own = v1132:GetAttribute("RideOwn"),
                    Server = v1132:GetAttribute("RideServer")
                };
                local v1135 = u793;
                v1135.StuckCount = v1135.StuckCount + 1;
                u793.Shorten(v1132, Stuck[v1132]);
                v1133 = i;
            else
                v1133 = i;
            end;
        else
            v1133 = i;
        end;
    end;

    for i, v in Stuck do
        local Car = v.Car;
        local Last = Car.Last;

        if i.Parent and (Last and ((i.Position - Last.Position).Magnitude <= u793.StickFar or (typeof(i:GetAttribute("RideLocal")) == "CFrame" or u793.Column(Car, i.Position)))) then
            if i.Anchored and not (v.Server or (v.Own or u793.Fits(i))) then
                Stuck[i] = nil;
                local v1136 = u793;
                v1136.StuckCount = v1136.StuckCount - 1;
                u793.Lengthen(v);

                if v.Locks then
                    u793.Unlock(v.Locks);
                end;
            elseif not (i.Anchored or v.Server) then
                v.Zero = nil;

                if i.AssemblyRootPart == i then
                    if Car.Delta then
                        i.CFrame = Car.Delta * i.CFrame;
                        i.AssemblyLinearVelocity = Car.Delta.Rotation * i.AssemblyLinearVelocity;
                    end;

                    local v1137 = u793.Under(i.Position);

                    if v1137 and not u793.Fits(i) then
                        v1137 = nil;
                    end;

                    if v1137 or not Car.Last then
                        Car = v1137;
                    else
                        local v1138 = Car.Last:PointToObjectSpace(i.Position);

                        if math.abs(v1138.X) <= u793.RideHalf + 2 and (v1138.Y > u793.RideTop and v1138.Y <= u793.ExitSky) then
                            if math.abs(v1138.Z) > Car.Half + u793.RidePad then
                                Car = v1137;
                            end;
                        else
                            Car = v1137;
                        end;
                    end;

                    if Car then
                        v.Car = Car;

                        if not v.Locks then
                            v.Locks = u793.Lock(i, {});
                        end;
                    else
                        Stuck[i] = nil;
                        local v1139 = u793;
                        v1139.StuckCount = v1139.StuckCount - 1;
                        u793.Lengthen(v);

                        if v.Locks then
                            u793.Unlock(v.Locks);
                        end;
                    end;
                else
                    local AssemblyRootPart = i.AssemblyRootPart;
                    local v1140;

                    if AssemblyRootPart == nil then
                        v1140 = false;
                    elseif Stuck[AssemblyRootPart] == nil then
                        if AssemblyRootPart.Name == "HumanoidRootPart" then
                            v1140 = u793.Spot(AssemblyRootPart.Position) ~= nil;
                        else
                            v1140 = false;
                        end;
                    else
                        v1140 = true;
                    end;

                    if v1140 and not v.Locks then
                        v.Locks = u793.Lock(i, {});
                    elseif not v1140 and v.Locks then
                        u793.Unlock(v.Locks);
                        v.Locks = nil;
                    end;
                end;

                local Last2 = v.Car.Last;
                v.P0 = i.Position;
                v.F0 = Last2;
            end;
        else
            Stuck[i] = nil;
            local v1141 = u793;
            v1141.StuckCount = v1141.StuckCount - 1;
            u793.Lengthen(v);

            if v.Locks then
                u793.Unlock(v.Locks);
            end;
        end;
    end;
end;

function u793.Stick() -- Line: 6022
    -- upvalues: u793 (copy)
    for i, v in u793.Stuck do
        local Last = v.Car.Last;

        if v.Server and not v.Own then
            if i.Anchored then
                u793.Serve(i, v);
            end;
        elseif not v.Own and (Last and (i.Parent and i.Anchored)) then
            local CFrame2 = i.CFrame;

            if v.Zero then
                if CFrame2 ~= v.Mine then
                    local Magnitude = (CFrame2.Position - v.Mine.Position).Magnitude;
                    local v1142 = v.MinePrev and v.AtPrev and ((CFrame2.Position - v.MinePrev.Position).Magnitude or (1 / 0)) or (1 / 0);

                    if (CFrame2.Position - v.Raw.Position).Magnitude > math.min(Magnitude, v1142) then
                        v.Zero = v1142 < Magnitude and v.AtPrev:Inverse() or v.At:Inverse();
                    end;

                    v.Raw = CFrame2;
                end;

                local Mine = v.Mine;
                v.AtPrev = v.At;
                v.MinePrev = Mine;
                v.At = Last;
                i.CFrame = Last * v.Zero * v.Raw;
                v.Mine = i.CFrame;
            elseif Last ~= v.F0 then
                local P0 = v.P0;
                local Position = CFrame2.Position;
                local v1143 = Last * v.F0:Inverse() * P0;

                if (v1143 - P0).Magnitude < 0.05 or (Position - P0).Magnitude > (Position - v1143).Magnitude then
                    v.P0 = Position;
                    v.F0 = Last;
                else
                    v.Zero = v.F0:Inverse();
                    v.Raw = CFrame2;
                    v.At = Last;
                    i.CFrame = Last * v.Zero * CFrame2;
                    v.Mine = i.CFrame;
                    v.Locks = u793.Lock(i, v.Locks or {});
                end;
            end;
        end;
    end;
end;

u793.LooseLife = 10;
u793.LooseFade = 1;
u793.ChipSet = setmetatable({}, {
    __mode = "k"
});
u793.ChipScanAt = 0;
u793.ChipScan = 1;

function u793.Loosen(p1144, p1145, p1146, p1147) -- Line: 6067
    -- upvalues: u793 (copy), TweenService (copy)
    local u1148 = p1144:Clone();
    u1148:ClearAllChildren();
    u1148.Name = "LooseChip";
    u1148.LocalTransparencyModifier = 0;
    u1148.Anchored = false;
    u1148.CanCollide = true;
    u1148.CanQuery = false;
    u1148.CanTouch = false;
    u1148.CFrame = p1147;
    u1148.Parent = u793.Bin;
    local v1149 = Vector3.new(0, 0, 0);

    if p1145.Prev and p1145.Last then
        local v1150 = p1145.Last.Position - p1145.Prev.Position;

        if v1150.Magnitude > 0.001 then
            v1149 = v1150.Unit * math.abs(u793.Speed or 0);
        end;
    end;

    local Rotation = p1145.Map.Rotation;
    u1148.AssemblyLinearVelocity = Rotation * p1146.AssemblyLinearVelocity + v1149;
    u1148.AssemblyAngularVelocity = Rotation * p1146.AssemblyAngularVelocity;
    task.delay(u793.LooseLife, function() -- Line: 6088
        -- upvalues: u1148 (copy), TweenService (ref), u793 (ref)
        if not u1148.Parent then
            return;
        end;

        TweenService:Create(u1148, TweenInfo.new(u793.LooseFade), {
            Transparency = 1
        }):Play();
        task.delay(u793.LooseFade, function() -- Line: 6093
            -- upvalues: u1148 (ref)
            if u1148.Parent then
                u1148:Destroy();
            end;
        end);
    end);

    return u1148;
end;

function u793.Shed() -- Line: 6102
    -- upvalues: u793 (copy)
    for _, v in u793.Chips do
        v.Copy:Destroy();
    end;

    table.clear(u793.Chips);
end;

function u793.Rubble() -- Line: 6109
    -- upvalues: u793 (copy), u1 (copy)
    local Bay = u793.Bay;
    local Cars = u793.Cars;
    local Bin = u793.Bin;
    local Span = u793.Span;

    if not (Bay and (Cars and (Bin and Span))) then
        return;
    end;

    local Chips = u793.Chips;
    local os_clock_ret = os.clock();
    local v1151 = (u793.ChipAt or 0) <= os_clock_ret;

    if v1151 then
        u793.ChipAt = os_clock_ret + u793.ChipEvery;
    end;

    local v1152 = Bay:Inverse();

    for _, v in Cars do
        local v1153;

        if v.Last then
            v1153 = v.Last * CFrame.new(0, 0, v.S) * v1152 or nil;
        else
            v1153 = nil;
        end;

        v.Map = v1153;
    end;

    local v1154 = Span[1] - u793.ChipEnd;
    local v1155 = Span[2] + u793.ChipEnd;
    local ChipParts = u793.ChipParts;
    local ChipCFs = u793.ChipCFs;
    table.clear(ChipParts);
    table.clear(ChipCFs);
    local ChipSet = u793.ChipSet;
    local chunks = u1.chunks;

    if u793.ChipScanAt <= os_clock_ret then
        u793.ChipScanAt = os_clock_ret + u793.ChipScan;

        for i in chunks do
            ChipSet[i] = true;
        end;
    end;

    for i in ChipSet do
        local v1156 = chunks[i];

        if v1156 then
            local CFrame2 = i.CFrame;
            local v1157 = v1152 * CFrame2.Position;

            if math.abs(v1157.X) > u793.ChipSide or (v1157.Y < u793.ChipLow or (v1157.Y > u793.ChipTop or (-v1157.Z < v1154 or v1155 < -v1157.Z))) then
                ChipSet[i] = nil;
            else
                local v1158 = i;
                local v1159 = nil;
                local v1160 = nil;

                for _, v in Cars do
                    local math_abs_ret = math.abs(v1157.Z + v.S);

                    if v.Map and (not v1159 or math_abs_ret < v1160) then
                        v1160 = math_abs_ret;
                        v1159 = v;
                    end;
                end;

                if v1159 then
                    local v1161;

                    if math.abs(v1157.X) <= u793.BoardHalf + u793.ChipPad and (v1157.Y >= u793.ChipFloor and v1157.Y <= u793.ChipRoof) then
                        v1161 = v1160 <= v1159.Half + u793.ChipPad;
                    else
                        v1161 = false;
                    end;

                    local v1162 = Chips[v1158];

                    if not v1162 or v1162.Info ~= v1156 then
                        if v1162 then
                            v1162.Copy:Destroy();
                        end;

                        local v1163 = v1158:Clone();
                        v1163:ClearAllChildren();

                        for i2 in v1163:GetAttributes() do
                            v1163:SetAttribute(i2, nil);
                        end;

                        for _, v in v1163:GetTags() do
                            v1163:RemoveTag(v);
                        end;

                        v1163.Anchored = true;
                        v1163.CanCollide = false;
                        v1163.CanQuery = false;
                        v1163.CanTouch = false;
                        v1163.CastShadow = false;
                        v1163.Parent = Bin;
                        v1162 = {
                            Info = v1156,
                            Copy = v1163,
                            Size = v1163.Size,
                            Color = v1163.Color,
                            Material = v1163.Material,
                            Alpha = v1163.Transparency,
                            Group = v1163.CollisionGroup
                        };
                        Chips[v1158] = v1162;
                    end;

                    v1162.Seen = os_clock_ret;
                    local Copy = v1162.Copy;

                    if v1151 then
                        local Size = v1158.Size;
                        local Color = v1158.Color;
                        local Material = v1158.Material;
                        local Transparency = v1158.Transparency;
                        local CollisionGroup = v1158.CollisionGroup;

                        if v1162.Size ~= Size then
                            v1162.Size = Size;
                            Copy.Size = Size;
                        end;

                        if v1162.Color ~= Color then
                            v1162.Color = Color;
                            Copy.Color = Color;
                        end;

                        if v1162.Material ~= Material then
                            v1162.Material = Material;
                            Copy.Material = Material;
                        end;

                        if v1162.Alpha ~= Transparency then
                            v1162.Alpha = Transparency;
                            Copy.Transparency = Transparency;
                        end;

                        if v1162.Group ~= CollisionGroup then
                            v1162.Group = CollisionGroup;
                            Copy.CollisionGroup = CollisionGroup;
                        end;
                    end;

                    if v1161 then
                        v1162.Was = true;
                    elseif v1162.Was and not (v1162.Loose or (v1156.Waiting ~= nil or v1158.Anchored)) then
                        v1162.Loose = u793.Loosen(Copy, v1159, v1158, v1159.Map * CFrame2);
                    end;

                    local v1164 = v1156.Waiting ~= nil and true or (not v1161 or v1162.Loose ~= nil);

                    if v1162.Hide ~= v1164 then
                        v1162.Hide = v1164;
                        Copy.LocalTransparencyModifier = v1164 and 1 or 0;
                    end;

                    local v1165 = v1161 and v1158.Anchored and (v1158.CanCollide and not u793.Softened) and not u793.Dash;

                    if v1162.Firm ~= v1165 then
                        v1162.Firm = v1165;
                        Copy.CanCollide = v1165;
                    end;

                    if CFrame2 ~= v1162.Last then
                        v1162.Last = CFrame2;
                        v1162.Since = os_clock_ret;
                    end;

                    local v1166 = v1161 and v1158.Anchored and os_clock_ret - v1162.Since >= u793.ChipRest;
                    local Weld = v1162.Weld;

                    if Weld and (not v1166 or v1162.Car ~= v1159) then
                        Copy.Anchored = true;
                        Weld:Destroy();
                        v1162.Weld = nil;
                        Weld = nil;
                    end;

                    if v1166 and not Weld then
                        Copy.CFrame = v1159.Map * CFrame2;
                        local WeldConstraint = Instance.new("WeldConstraint");
                        WeldConstraint.Part0 = v1159.Hull or v1159.Base;
                        WeldConstraint.Part1 = Copy;
                        WeldConstraint.Parent = Copy;
                        Copy.Anchored = false;
                        v1162.Weld = WeldConstraint;
                        v1162.Car = v1159;
                    elseif not Weld then
                        table.insert(ChipParts, Copy);
                        table.insert(ChipCFs, v1159.Map * CFrame2);
                    end;
                end;
            end;
        else
            ChipSet[i] = nil;
        end;
    end;

    if #ChipParts > 0 then
        workspace:BulkMoveTo(ChipParts, ChipCFs, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    for i, v in Chips do
        if v.Seen ~= os_clock_ret then
            v.Copy:Destroy();
            Chips[i] = nil;
        end;
    end;
end;

function u793.Point(p1167) -- Line: 6257
    -- upvalues: u793 (copy)
    local Bay = u793.Bay;
    local Cars = u793.Cars;
    local Span = u793.Span;

    if not (u793.Shown and (Bay and (Cars and (Span and typeof(p1167) == "Vector3")))) then
        return p1167;
    end;

    local v1168 = Bay:PointToObjectSpace(p1167);

    if math.abs(v1168.X) > u793.ChipSide or (v1168.Y < u793.ChipLow or (v1168.Y > u793.ChipTop or (-v1168.Z < Span[1] - u793.ChipEnd or -v1168.Z > Span[2] + u793.ChipEnd))) then
        return p1167;
    end;

    local v1169 = nil;
    local v1170 = nil;

    for _, v in Cars do
        local math_abs_ret = math.abs(v1168.Z + v.S);

        if v.Last and (not v1169 or math_abs_ret < v1170) then
            v1170 = math_abs_ret;
            v1169 = v;
        end;
    end;

    if v1169 then
        return v1169.Last * (v1168 + Vector3.new(0, 0, v1169.S));
    end;

    return p1167;
end;

function u793.Eye(p1171, p1172) -- Line: 6279
    -- upvalues: u793 (copy)
    local Bay = u793.Bay;
    local Cars = u793.Cars;
    local Span = u793.Span;

    if not (u793.Shown and (Bay and (Cars and (Span and typeof(p1172) == "Vector3")))) then
        return p1171;
    end;

    local v1173 = Bay:PointToObjectSpace(p1172);

    if math.abs(v1173.X) > u793.ChipSide or (v1173.Y < u793.ChipLow or (v1173.Y > u793.ChipTop or (-v1173.Z < Span[1] - u793.ChipEnd or -v1173.Z > Span[2] + u793.ChipEnd))) then
        return p1171;
    end;

    local v1174 = nil;
    local v1175 = nil;

    for _, v in Cars do
        local math_abs_ret = math.abs(v1173.Z + v.S);

        if v.Last and (not v1174 or math_abs_ret < v1175) then
            v1175 = math_abs_ret;
            v1174 = v;
        end;
    end;

    if v1174 then
        return Bay * (v1174.Last:PointToObjectSpace(p1171) - Vector3.new(0, 0, v1174.S));
    end;

    return p1171;
end;

function u793.Step() -- Line: 6301
    -- upvalues: u793 (copy), u2 (copy), ReplicatedStorage (copy), u1 (copy), Players (copy)
    local v1176 = u793.Find();

    if not v1176 then
        return;
    end;

    if not u793.Cars then
        u793.Adopt();

        if not u793.Cars then
            return;
        end;
    end;

    local os_clock_ret = os.clock();
    local math_clamp_ret = math.clamp(os_clock_ret - (u793.StepAt or os_clock_ret), 0, 0.25);
    u793.StepAt = os_clock_ret;
    local v1177 = v1176:GetAttribute("TrainAt") or "A";
    local At = u793.At;
    u793.At = v1177;

    if At ~= nil and At ~= v1177 then
        u793.Held = nil;
        u793.Late = nil;
        u793.Enforce(v1177);
        u2.Hold = false;
        u2.HoldRoot = nil;

        if u2.Drain then
            u2.Drain(u793.DrainMax);
        end;

        if v1177 == "Bay" then
            u793.WearUntil = os_clock_ret + u793.WearFast;
            u793.WearAt = 0;
        end;
    end;

    local Cars = u793.Cars;
    local v1178 = nil;
    local v1179;

    if v1177 == "Bay" and u793.Copies then
        v1179 = v1176:GetAttribute("TrainFrom") == "B" and "A" or "B";
        local v1180 = u793.Copies[v1179];
        local Map = workspace:FindFirstChild("Map");
        local v1181 = v1179 == "A" and ReplicatedStorage or u793.Kit;

        if u793.Late ~= v1179 then
            if u793.Held then
                if os_clock_ret - u793.Held > u793.HoldMax then
                    u793.Held = nil;
                    u793.Late = v1179;
                    u2.Hold = false;

                    if v1180 and Map then
                        v1180.Parent = Map;
                    end;

                    u2.HoldRoot = nil;

                    if u2.Drain then
                        u2.Drain(u793.DrainMax);
                    end;
                elseif v1180 and (Map and v1180.Parent == Map) then
                    v1180.Parent = v1181;
                    v1179 = v1178;
                else
                    v1179 = v1178;
                end;
            elseif v1180 and (Map and (v1180.Parent == Map and u793.Shown)) then
                u793.Held = os_clock_ret;
                u2.Hold = true;
                u2.HoldRoot = v1180;
                v1180.Parent = v1181;
                v1179 = v1178;
            else
                v1179 = v1178;
            end;
        end;
    else
        v1179 = v1178;
    end;

    u793.Early = v1179;
    local v1182 = u793.Ahead(math_clamp_ret);

    if v1177 ~= "Bay" or v1179 then
        if u793.Ghost then
            u793.Scoop(u793.Docks and u793.Docks[v1179 or v1177]);
        end;

        if u793.Shown then
            if v1179 and u2.Drain then
                u2.Drain(u793.DrainMax);
            end;

            u793.Shown = false;
            u793.Hush();
            u793.Unglue();

            for i, v in Cars do
                v.Base.CFrame = u793.Park * CFrame.new(0, 0, i * 100);

                if v.Ear then
                    v.Ear.CFrame = v.Base.CFrame;
                end;

                if v.Hull then
                    v.Hull.CFrame = v.Base.CFrame;
                end;

                v.Last = nil;
                v.Delta = nil;
                v.Prev = nil;
            end;

            table.clear(u793.Poses);
            u793.Clear();
            table.clear(u793.Stuck);
            table.clear(u793.Fresh);
            u793.StuckCount = 0;
        end;

        u793.Seat = nil;
        u793.Rode = false;
        u793.Speed = nil;
        u793.WearAt = nil;
        u793.Plough();

        if next(u793.Chips) then
            u793.Shed();
        end;

        return;
    end;

    local Path = u793.Path;
    local v1183, _, v1184 = u1.TrainNow(v1176, Path, workspace:GetServerTimeNow() + v1182);

    if not v1183 then
        return;
    end;

    local v1185 = v1184 or 0;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
    end;

    local v1186;

    if workspace_CurrentCamera == nil then
        v1186 = false;
    else
        v1186 = u793.Seat == nil;
    end;

    for _, v in Cars do
        local v1187 = u1.TrainFrame(Path, v1183 + v.S);
        local v1188;

        if v.Last then
            v1188 = v1187 * v.Last:Inverse() or nil;
        else
            v1188 = nil;
        end;

        v.Delta = v1188;
        v.Prev = v.Last;
        v.Last = v1187;
        v.Pose = v1187;

        if v1186 and (v1187.Position - workspace_CurrentCamera).Magnitude < u793.FarSkip then
            v1186 = false;
        end;
    end;

    u793.Far = v1186;

    if v1186 then
        if (u793.FarAt or 0) <= os_clock_ret then
            u793.FarAt = os_clock_ret + u793.FarEvery;

            for _, v in Cars do
                if v.Hull then
                    v.Hull.CFrame = v.Last;
                end;
            end;
        end;
    else
        for _, v in Cars do
            v.Base.CFrame = v.Last;

            if v.Ear then
                v.Ear.CFrame = v.Last;
            end;

            if v.Hull then
                v.Hull.CFrame = v.Last;
            end;
        end;
    end;

    u793.Shown = true;
    u793.Speed = v1185;
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local v1189;

    if LocalPlayer then
        v1189 = LocalPlayer:FindFirstChild("HumanoidRootPart");
    else
        v1189 = LocalPlayer;
    end;

    if LocalPlayer ~= u793.Who then
        u793.Who = LocalPlayer;
        u793.Seat = nil;
        u793.BoardAt = nil;
        u793.Was = nil;

        if u793.Ghost then
            u793.Ghost = nil;
            u793.Soft(false);
        end;
    end;

    local v1190;

    if LocalPlayer then
        v1190 = LocalPlayer:FindFirstChildOfClass("Humanoid");
    else
        v1190 = LocalPlayer;
    end;

    local v1191;

    if v1190 == nil then
        v1191 = false;
    else
        v1191 = v1190.Health <= 0;
    end;

    if v1189 then
        if not LocalPlayer:FindFirstChild("RideFree") and os_clock_ret >= (u793.Loosed[LocalPlayer] or 0) or u793.Spot(v1189.Position) then
            local v1192 = u793.Mind(LocalPlayer, v1189, os_clock_ret);
            local Seat = u793.Seat;

            if Seat then
                local Delta = Seat.Delta;
                local AssemblyRootPart = v1189.AssemblyRootPart;
                local v1193 = u793.Poses[LocalPlayer];

                if AssemblyRootPart and (AssemblyRootPart.Anchored and (not v1193 and AssemblyRootPart:IsDescendantOf(LocalPlayer))) then
                    local v1194 = Seat.Last:ToObjectSpace(LocalPlayer:GetPivot());
                    local OwnAt = u793.OwnAt;

                    if OwnAt and (OwnAt.Model == LocalPlayer and (OwnAt.Car.Last and os_clock_ret - OwnAt.At <= u793.OwnKeep)) then
                        v1194 = Seat.Last:ToObjectSpace(OwnAt.Car.Last * OwnAt.Local);
                    end;

                    v1193 = {
                        Span = 0.07,
                        Self = true,
                        Car = Seat,
                        From = v1194,
                        To = v1194,
                        At = os_clock_ret
                    };
                    u793.Poses[LocalPlayer] = v1193;
                end;

                if Delta and not (v1192 or (v1193 or not (AssemblyRootPart and AssemblyRootPart:IsDescendantOf(LocalPlayer)))) then
                    u793.Move(LocalPlayer, Delta * LocalPlayer:GetPivot());
                    v1189.AssemblyLinearVelocity = Delta.Rotation * v1189.AssemblyLinearVelocity;
                end;

                if Delta and not (v1192 or (not v1193 or u793.Driven(LocalPlayer))) then
                    for _, descendant in LocalPlayer:GetDescendants() do
                        if descendant:IsA("BasePart") and (descendant.Anchored and (descendant ~= AssemblyRootPart and not descendant:GetAttribute("RideOwn"))) then
                            descendant.CFrame = Delta * descendant.CFrame;
                        end;
                    end;
                end;

                if not v1193 then
                    u793.Aim(LocalPlayer, v1189, Seat);
                    local v1195 = u793.OwnAt or {};
                    local v1196 = Seat.Last:ToObjectSpace(LocalPlayer:GetPivot());
                    v1195.Model = LocalPlayer;
                    v1195.Car = Seat;
                    v1195.Local = v1196;
                    v1195.At = os_clock_ret;
                    u793.OwnAt = v1195;
                end;

                if Delta then
                    u793.Turn(Delta);
                end;

                local v1197 = Seat.Last:PointToObjectSpace(v1189.Position);

                if not v1192 then
                    if u793.Was == nil then
                        v1192 = false;
                    else
                        v1192 = (v1197 - u793.Was).Magnitude > v1189.AssemblyLinearVelocity.Magnitude * math_clamp_ret + 3;
                    end;
                end;

                u793.Was = v1197;

                if v1197.Y > u793.AirFrom then
                    Seat.AirUntil = os_clock_ret + u793.AirLinger;
                end;

                local v1198 = not v1193 and u793.Spot(v1189.Position);

                if v1193 then
                    u793.Seat = v1193.Car;
                elseif v1198 then
                    u793.Seat = v1198;
                elseif not v1191 then
                    local v1199 = math.abs(v1185) > u793.StepOff;
                    local v1200;

                    if math.abs(v1197.X) <= (v1199 and u793.RideHalf or u793.RideHalf + u793.ExitSide) and (v1197.Y >= u793.ExitLow and (v1197.Y <= u793.ExitTop and math.abs(v1197.Z) <= Seat.Half + u793.ExitEnd)) then
                        v1200 = true;
                    elseif v1197.Y > u793.ExitTop and (v1197.Y <= u793.ExitSky and math.abs(v1197.X) <= u793.RideHalf) then
                        v1200 = math.abs(v1197.Z) <= Seat.Half + u793.RidePad;
                    else
                        v1200 = false;
                    end;

                    if not v1200 then
                        for _, v in Cars do
                            if v ~= Seat and v.Last then
                                local v1201 = v.Last:PointToObjectSpace(v1189.Position);

                                if math.abs(v1201.X) <= (v1199 and u793.RideHalf or u793.RideHalf + u793.ExitSide) and (v1201.Y >= u793.ExitLow and (v1201.Y <= u793.ExitTop and math.abs(v1201.Z) <= v.Half + u793.ExitEnd)) or v1201.Y > u793.ExitTop and (v1201.Y <= u793.ExitSky and (math.abs(v1201.X) <= u793.RideHalf and math.abs(v1201.Z) <= v.Half + u793.RidePad)) then
                                    u793.Seat = v;
                                    v1200 = true;
                                    break;
                                end;
                            end;
                        end;
                    end;

                    if not (v1200 or u793.Steering[LocalPlayer]) then
                        u793.Seat = nil;
                        u793.Was = nil;

                        if v1199 and not v1192 then
                            u793.Ghost = os_clock_ret;
                            u793.BoardAt = os_clock_ret + u793.BoardWait;
                            v1189.AssemblyLinearVelocity = v1189.AssemblyLinearVelocity + Seat.Last.LookVector * (v1185 >= 0 and 1 or -1) * math.abs(v1185) * u793.Drag;
                        end;
                    end;
                end;
            elseif u793.Ghost then
                local v1202 = false;

                for _, v in Cars do
                    local v1203 = v.Last:PointToObjectSpace(v1189.Position);

                    if math.abs(v1203.X) <= u793.BoardHalf + u793.GhostPad and (v1203.Y >= -u793.GhostPad and (v1203.Y <= u793.RideTop + u793.GhostPad and math.abs(v1203.Z) <= v.Half + u793.RidePad + u793.GhostPad)) then
                        v1202 = true;
                        break;
                    end;
                end;

                local v1204;

                if os_clock_ret - u793.Ghost >= 0.2 then
                    v1204 = u793.Spot(v1189.Position);
                else
                    v1204 = false;
                end;

                if v1204 then
                    u793.Ghost = nil;
                    u793.Soft(false);
                    u793.Seat = v1204;
                    u793.Was = nil;
                elseif not v1202 and os_clock_ret - u793.Ghost >= u793.GhostMin then
                    u793.Ghost = nil;
                    u793.Soft(false);
                end;
            elseif (u793.BoardAt or 0) <= os_clock_ret then
                u793.Seat = u793.Spot(v1189.Position);
            end;
        else
            u793.Seat = nil;
            u793.Was = nil;
            local v1205 = u793.Poses[LocalPlayer];

            if v1205 and v1205.Self then
                u793.Poses[LocalPlayer] = nil;
            end;
        end;
    else
        u793.Seat = nil;
    end;

    u793.Rode = u793.Seat ~= nil;
    local Seat = u793.Seat;
    local v1206;

    if LocalPlayer then
        v1206 = u793.Poses[LocalPlayer];
    else
        v1206 = LocalPlayer;
    end;

    local v1207;

    if v1189 then
        v1207 = v1189.AssemblyRootPart;
    else
        v1207 = v1189;
    end;

    local v1208;

    if v1206 == nil or (v1206.Self ~= true or (v1206.Car ~= Seat or v1207 == nil)) then
        v1208 = false;
    else
        v1208 = v1207.Anchored and v1207:IsDescendantOf(LocalPlayer);
    end;

    if Seat and (v1189 and (not v1206 or v1208)) and (u793.Wire and os_clock_ret - (u793.CastAt or 0) >= u793.CastEvery) then
        u793.CastAt = os_clock_ret;
        u793.Telling = true;
        u793.Trail = nil;

        if v1208 then
            local v1209 = not v1206.Driven and v1206.From:Lerp(v1206.To, (math.clamp((os_clock_ret - v1206.At) / v1206.Span, 0, 1))) or Seat.Last:ToObjectSpace(LocalPlayer:GetPivot());
            u793.Wire:FireServer(Seat.S, v1209, false, u793.BonesOf(LocalPlayer, v1189), true);
        else
            u793.Wire:FireServer(Seat.S, Seat.Last:ToObjectSpace(LocalPlayer:GetPivot()), v1189.AssemblyLinearVelocity.Magnitude < 2, u793.BonesOf(LocalPlayer, v1189));
        end;
    elseif u793.Telling and (not Seat and u793.Wire) then
        u793.Trail = u793.Trail or os_clock_ret;
        local v1210 = os_clock_ret - u793.Trail;

        if v1189 and not (v1191 or (u793.TrailMax < v1210 or u793.TrailMin < v1210 and v1189.AssemblyLinearVelocity.Magnitude < u793.TrailSlow)) then
            if os_clock_ret - (u793.CastAt or 0) >= u793.CastEvery then
                u793.CastAt = os_clock_ret;
                u793.Wire:FireServer(-1, LocalPlayer:GetPivot(), false, u793.BonesOf(LocalPlayer, v1189));
            end;
        else
            u793.Telling = nil;
            u793.Trail = nil;
            u793.Wire:FireServer(0);
        end;
    end;

    u793.Place();

    if not u793.Far then
        u793.Sift();
        u793.Fume(os_clock_ret);
        u793.Rubble();

        if (u793.WearAt or 0) <= os_clock_ret then
            u793.WearAt = os_clock_ret + (os_clock_ret < (u793.WearUntil or 0) and u793.WearQuick or u793.WearEvery);
            u793.Wear();
        end;
    end;
end;

function u793.Own() -- Line: 6581
    -- upvalues: Players (copy), u793 (copy)
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer = LocalPlayer.Character;
    end;

    local v1211;

    if LocalPlayer then
        v1211 = LocalPlayer:FindFirstChild("HumanoidRootPart");
    else
        v1211 = LocalPlayer;
    end;

    local Seat = u793.Seat;

    if not (v1211 and (Seat and Seat.Last)) then
        u793.OwnExt = nil;

        return;
    end;

    local AssemblyRootPart = v1211.AssemblyRootPart;
    local v1212;

    if AssemblyRootPart == nil then
        v1212 = false;
    else
        v1212 = AssemblyRootPart.Anchored and not AssemblyRootPart:IsDescendantOf(LocalPlayer);
    end;

    local OwnPut = u793.OwnPut;

    if v1212 then
        u793.OwnPut = {
            Car = Seat,
            Local = Seat.Last:ToObjectSpace(LocalPlayer:GetPivot()),
            At = os.clock()
        };
    elseif u793.OwnExt and (OwnPut and (OwnPut.Car == Seat and (os.clock() - OwnPut.At <= u793.PutFresh and not (u793.Driven(LocalPlayer) or u793.Poses[LocalPlayer])))) then
        u793.Put(LocalPlayer, Seat, OwnPut.Local);
    end;

    u793.OwnExt = v1212;
end;

function u793.Hold(p1213) -- Line: 6601
    -- upvalues: u793 (copy)
    local Cars = u793.Cars;

    if not Cars then
        return;
    end;

    if not u793.Shown then
        for i, v in Cars do
            local v1214 = u793.Park * CFrame.new(0, 0, i * 100);

            if v.Base.CFrame ~= v1214 then
                v.Base.CFrame = v1214;

                if v.Ear then
                    v.Ear.CFrame = v1214;
                end;
            end;

            if v.Hull and v.Hull.CFrame ~= v1214 then
                v.Hull.CFrame = v1214;
            end;
        end;

        return;
    end;

    if not u793.Far then
        for _, v in Cars do
            if v.Last then
                v.Base.CFrame = v.Last;

                if v.Ear then
                    v.Ear.CFrame = v.Last;
                end;

                if v.Hull then
                    v.Hull.CFrame = v.Last;
                end;
            end;
        end;
    end;

    u793.Place();

    if not u793.Far then
        u793.Stick();
    end;

    if next(u793.Steps) then
        u793.Steer(p1213);
    end;

    u793.Own();

    if next(u793.Echoes) or next(u793.Calls) then
        u793.Echoed();
    end;
end;

function u793.Tone(p1215, p1216, p1217, p1218) -- Line: 6641
    if not p1215 then
        return;
    end;

    local Sound = p1215.Sound;
    local v1219 = p1216 and p1217 > 0 and (p1215.Base * (0.25 + 0.75 * p1217) or 0) or 0;
    local v1220 = Sound.Volume + (v1219 - Sound.Volume) * p1218;

    if v1219 == 0 and v1220 < 0.005 then
        if Sound.IsPlaying then
            Sound:Stop();
        end;

        Sound.Volume = 0;

        return;
    end;

    Sound.Volume = v1220;
    Sound.PlaybackSpeed = p1215.Pitch * (0.7 + 0.3 * p1217);

    if not Sound.IsPlaying then
        Sound:Play();
    end;
end;

function u793.Hum(p1221) -- Line: 6662
    -- upvalues: u793 (copy)
    local Tones = u793.Tones;
    local Root = u793.Root;

    if not (Tones and Root) then
        return;
    end;

    local v1222 = u793.Shown and u793.Speed or 0;
    local Attribute = Root:GetAttribute("TrainSpeed");
    local math_abs_ret = math.abs(v1222);
    local v1223 = (type(Attribute) ~= "number" or (Attribute <= 0 or not Attribute)) and 80 or Attribute;
    local math_clamp_ret = math.clamp(math_abs_ret / v1223, 0, 1);
    local math_min_ret = math.min(1, (p1221 or 0.016) * u793.HumEase);
    u793.Tone(Tones.Ride, u793.Rode, math_clamp_ret, math_min_ret);
    u793.Tone(Tones.Pass, u793.Shown and not u793.Rode, math_clamp_ret, math_min_ret);

    if not u793.Rode or math_clamp_ret <= 0 then
        return;
    end;

    local os_clock_ret = os.clock();

    if os_clock_ret - u793.ShookAt < u793.ShakeEvery then
        return;
    end;

    u793.ShookAt = os_clock_ret;
    local shared_addshake = shared.addshake;
    local Attribute2 = Root:GetAttribute("TrainShake");

    if shared_addshake then
        shared_addshake((type(Attribute2) == "number" and Attribute2 and Attribute2 or u793.Shake) * math_clamp_ret);
    end;
end;

function u793.Fail(p1224) -- Line: 6688
    -- upvalues: u793 (copy)
    u793.Failed = true;
    u793.Backoff = math.min((u793.Backoff or u793.RetryFirst / 2) * 2, u793.RetryMax);
    u793.RetryAt = os.clock() + u793.Backoff;
    warn("Destruction: train stopped: " .. tostring(p1224));
    pcall(u793.Drop);
end;

function u793.Revive() -- Line: 6696
    -- upvalues: u793 (copy)
    if u793.Failed and os.clock() >= (u793.RetryAt or (1 / 0)) then
        u793.Failed = false;
    end;

    return not u793.Failed;
end;

function u793.Sync() -- Line: 6703
    -- upvalues: u793 (copy)
    local Root = u793.Root;
    local Copies = u793.Copies;

    if not (Root and (Copies and (u793.Cars and u793.At ~= nil))) then
        return;
    end;

    local v1225 = Root:GetAttribute("TrainAt") or "A";
    local v1226 = v1225 ~= u793.At;

    if not (v1226 or (v1225 ~= "Bay" or not u793.Shown)) then
        local v1227 = Copies[Root:GetAttribute("TrainFrom") == "B" and "A" or "B"];

        if v1227 == nil then
            v1226 = false;
        else
            v1226 = v1227.Parent == workspace:FindFirstChild("Map");
        end;
    end;

    if v1226 then
        u793.Step();
    end;
end;

function u793.Draw(p1228) -- Line: 6719
    -- upvalues: u793 (copy)
    if u793.Failed and not u793.Revive() then
        return;
    end;

    local success, result = pcall(u793.Sync);

    if success then
        success, result = pcall(u793.Hold, p1228);
    end;

    if success then
        success, result = pcall(u793.Hum, p1228);
    end;

    if not success then
        u793.Fail(result);
    end;
end;

function u793.Safe() -- Line: 6735
    -- upvalues: u793 (copy)
    if u793.Failed and not u793.Revive() then
        return;
    end;

    local success, result = pcall(u793.Step);

    if not success then
        u793.Fail(result);
    end;
end;

u2.RidePlough = u793.Plough;
u2.RidePoint = u793.Point;
u2.RideEye = u793.Eye;
u1.RidePart = u793.Part;
u1.RideStuck = u793.StuckOf;
u1.RideRests = u793.Rests;
u1.RideSource = u793.Source;
u1.RideLoose = u793.Loose;
u793.Loosed = setmetatable({}, {
    __mode = "k"
});

function u1.RideRelease(p1229, p1230) -- Line: 6754
    -- upvalues: u793 (copy)
    if typeof(p1229) == "Instance" then
        u793.Loosed[p1229] = os.clock() + (p1230 or 1);
    end;
end;

u1.RideStep = u793.RideStep;

function u2.Rail() -- Line: 6760
    -- upvalues: u793 (copy)
    return u793;
end;

u1.RideFrame = u793.Frame;
u1.RideMap = u793.Map;
u1.RideOf = u793.Of;
u1.RideFollow = u793.Follow;
u1.RideShift = u793.Shift;

function u1.OnClaim(p1231) -- Line: 6768
    -- upvalues: u793 (copy)
    if u793.Bay then
        u793.ChipSet[p1231] = true;
    end;
end;

function u2.RideWear() -- Line: 6773
    -- upvalues: u793 (copy)
    u793.WearAt = 0;
    u793.WearUntil = os.clock() + 0.4;
end;

local function step() -- Line: 6778
    -- upvalues: cullStep (copy), u729 (copy), cullReset (copy), syncFloor (copy), u33 (ref), guardFloor (copy), u23 (ref), u25 (ref), u24 (ref), u38 (copy), u1 (copy), burnStep (copy), u26 (ref), u2 (copy), fallStep (copy), u567 (copy), u21 (copy), u28 (ref), applyRestore (copy), handle (copy), u22 (ref), u36 (copy), Players (copy), script_Parent (copy), Event (copy), u13 (ref), u5 (copy), u19 (ref), u18 (copy), u37 (copy), u14 (ref), predict (copy), u15 (ref), u6 (copy), u17 (copy), u16 (ref), Net (copy), Physics (copy), u93 (copy), u92 (ref), settle (copy), u7 (copy), u696 (copy), u697 (copy), u8 (copy), dashGhost (copy), sinkStep (copy), soundStep (copy)
    local success, result = pcall(cullStep);

    if not success then
        u729.Failed = true;
        warn("Destruction: cull stopped: " .. tostring(result));
        pcall(cullReset, nil);
    end;

    syncFloor();

    if u33 then
        guardFloor();
    end;

    local os_clock_ret = os.clock();

    if u23 ~= u25 or os_clock_ret - u24 > 0.05 then
        u25 = u23;
        u38.Spent = 0;
        u1.Tidy(u1.TidyStep);
        burnStep(os_clock_ret);
        u26 = os.clock() - os_clock_ret;
    end;

    if u38.Job then
        u38.jobStep();
    elseif u1.Busy() and u26 < u2.CutBudget then
        local os_clock_ret2 = os.clock();
        u1.Step(u2.CutBudget - u26);
        u26 = u26 + (os.clock() - os_clock_ret2);
    end;

    fallStep(os_clock_ret);
    u567.step(os_clock_ret);
    u38.tick(os_clock_ret);
    local v1232;

    if #u38.List > 0 then
        v1232 = #u21 == 0;
    else
        v1232 = false;
    end;

    if v1232 then
        local os_clock_ret2 = os.clock();
        u38.lanes(true, u38.K.CatchBurst, os_clock_ret);
        os_clock_ret = os_clock_ret + (os.clock() - os_clock_ret2);
    end;

    local v1233 = 1;
    local v1234 = false;

    while true do
        while true do
            local v1235, v1236;
            local v1235, v1234, u26, v1233, os_clock_ret, v1236;
            local v1237 = 0;

            while true do
                if v1237 == 0 then
                    v1237 = -1;

                    if v1233 > #u21 or (u33 or u2.Hold) then
                        if #u38.List > 0 and not v1232 then
                            local os_clock_ret2 = os.clock();
                            u38.lanes(true, u38.K.CatchBurst, os_clock_ret2);
                            os_clock_ret = os_clock_ret + (os.clock() - os_clock_ret2);
                        end;

                        if #u38.List > 0 and #u21 == 0 then
                            u38.lanes(false, u38.K.CatchBudget, os_clock_ret);
                        end;

                        u22 = os.clock() - os_clock_ret;
                        local os_clock_ret2 = os.clock();

                        if u38.WatchList[1] or u38.ShadowQ[1] then
                            u38.watchStep(os_clock_ret2);
                        end;

                        local v1238 = (u1.LowestY or -500) - 150;

                        if os_clock_ret2 - u36.At >= u2.FocusMin then
                            local workspace_CurrentCamera = workspace.CurrentCamera;

                            if workspace_CurrentCamera then
                                workspace_CurrentCamera = workspace_CurrentCamera.CFrame.Position;
                            end;

                            if workspace_CurrentCamera and (os_clock_ret2 - u36.At >= u2.FocusEvery or (workspace_CurrentCamera - u36.Cam).Magnitude > u2.FocusJump) then
                                u36.At = os_clock_ret2;
                                u36.Cam = workspace_CurrentCamera;
                                local LocalPlayer = Players.LocalPlayer;

                                if LocalPlayer then
                                    LocalPlayer = LocalPlayer.Character;
                                end;

                                if LocalPlayer then
                                    LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
                                end;

                                if (not LocalPlayer or (workspace_CurrentCamera - LocalPlayer.Position).Magnitude > u2.FocusGap) and (script_Parent:GetAttribute("StreamFilter") == true or script_Parent:GetAttribute("Defer") == true) then
                                    Event:FireServer("focus", workspace_CurrentCamera);
                                end;
                            end;
                        end;

                        if os_clock_ret2 - u13 > 2 then
                            u13 = os_clock_ret2;

                            for i, v in u5 do
                                local OwnedPart = v.OwnedPart;

                                if not OwnedPart or u1.chunks[OwnedPart] ~= v then
                                    OwnedPart = nil;
                                end;

                                if not OwnedPart then
                                    u5[i] = nil;
                                end;
                            end;

                            if u19 > 0 then
                                for i, v in u18 do
                                    if os_clock_ret2 - v[4] > 1 then
                                        u18[i] = nil;
                                        u19 = u19 - 1;
                                    end;
                                end;
                            end;
                        end;

                        if os_clock_ret2 - u37.At >= u2.LoadEvery then
                            u37.At = os_clock_ret2;
                            local Timing = u1.Timing;
                            local Cuts = Timing.Cuts;
                            local v1239 = Timing.Query + Timing.Split + Timing.Render;

                            if u37.Cuts < Cuts and u37.Cost <= v1239 then
                                local v1240 = u37;
                                v1240.Ema = v1240.Ema + ((v1239 - u37.Cost) / (Cuts - u37.Cuts) - u37.Ema) * u2.LoadBlend;
                            end;

                            u37.Cuts = Cuts;
                            u37.Cost = v1239;

                            if script_Parent:GetAttribute("Valve") == true then
                                local v1241 = 0;

                                for _, v in u21 do
                                    if v[1] == "cut" and not v[3] then
                                        v1241 = v1241 + 1;
                                    end;
                                end;

                                for _, v in u38.List do
                                    local Items = v.Items;

                                    for i = v.Head, #Items do
                                        local v1242 = Items[i];
                                        local v1243;

                                        if v1242 and (v1242[1] == "cut" and v1242[3] == false) then
                                            v1241 = v1241 + 1;
                                            v1243 = i;
                                        else
                                            v1243 = i;
                                        end;
                                    end;
                                end;

                                Event:FireServer("load", v1241 * u37.Ema);
                            end;
                        end;

                        if os_clock_ret2 - u14 >= u2.PredictEvery then
                            u14 = os_clock_ret2;
                            predict(os_clock_ret2);
                        end;

                        if os_clock_ret2 - u15 >= u2.PushEvery then
                            u15 = os_clock_ret2;

                            for _, v in u6 do
                                if not v.Far and (v.Driven or v.Led) then
                                    local v1244;

                                    if v.Fresh then
                                        v1244 = false;
                                    else
                                        local Driven = v.Driven;
                                        local v1245 = v.Calm and v.Led;

                                        if not (v1245 and (not Driven or Driven < v1245)) then
                                            v1245 = Driven;
                                        end;

                                        if v1245 == nil then
                                            v1244 = false;
                                        else
                                            v1244 = os_clock_ret2 - v1245 < u2.PushGrace;
                                        end;
                                    end;

                                    if v1244 then
                                        local OwnedPart = v.OwnedPart;

                                        if not OwnedPart or u1.chunks[OwnedPart] ~= v then
                                            OwnedPart = nil;
                                        end;

                                        if OwnedPart and not OwnedPart.Anchored then
                                            local CFrame2 = OwnedPart.CFrame;
                                            local AssemblyLinearVelocity = OwnedPart.AssemblyLinearVelocity;
                                            local v1246 = AssemblyLinearVelocity.Magnitude > 0.5;
                                            local Pushed = v.Pushed;

                                            if v1246 or (v.PushedBusy or Pushed and (CFrame2.Position - Pushed).Magnitude > 0.05) then
                                                v.Pushed = CFrame2.Position;
                                                v.PushedBusy = v1246 or nil;
                                                table.insert(u17, {
                                                    UID = v.UID,
                                                    CFrame = CFrame2,
                                                    Velocity = AssemblyLinearVelocity,
                                                    Angular = OwnedPart.AssemblyAngularVelocity
                                                });
                                            end;
                                        end;
                                    elseif v.Pushed then
                                        v.Pushed = nil;
                                        v.PushedBusy = nil;
                                    end;
                                end;
                            end;

                            if #u17 > 0 then
                                u16 = (u16 + 1) % 256;

                                for _, v in Net.encodePhysics(u17, u16) do
                                    Physics:FireServer(v);
                                end;

                                table.clear(u17);
                            end;
                        end;

                        for i = #u6, 1, -1 do
                            local v1247 = u6[i];
                            local OwnedPart = v1247.OwnedPart;

                            if not OwnedPart or u1.chunks[OwnedPart] ~= v1247 then
                                OwnedPart = nil;
                            end;

                            local v1248;

                            if OwnedPart and not v1247.Asleep then
                                local CFrame2 = OwnedPart.CFrame;

                                if u93 < CFrame2.Y and not OwnedPart.Anchored then
                                    if u92 then
                                        local v1249 = u92;
                                        v1249.Parked = v1249.Parked + 1;
                                    end;

                                    if v1247.Fresh then
                                        u1.Harden(OwnedPart, v1247, os_clock_ret2, true);
                                    end;

                                    OwnedPart.Anchored = true;
                                    OwnedPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                    OwnedPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                    v1247.Far = true;
                                    v1247.Drive = nil;
                                    v1247.Predicted = nil;
                                    v1248 = i;
                                elseif v1247.Far or v1247.Soft then
                                    v1248 = i;
                                elseif CFrame2.Y < v1238 then
                                    if v1247.Fresh then
                                        u1.Harden(OwnedPart, v1247, os_clock_ret2, true);
                                    end;

                                    OwnedPart.Anchored = true;
                                    OwnedPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                    OwnedPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                    v1247.Far = true;
                                    v1247.Drive = nil;
                                    v1247.Predicted = nil;
                                    v1248 = i;
                                else
                                    local Drive = v1247.Drive;

                                    if Drive then
                                        if v1247.DriveUntil < os_clock_ret2 then
                                            v1247.Drive = nil;
                                        else
                                            local AssemblyLinearVelocity = OwnedPart.AssemblyLinearVelocity;
                                            local v1250 = u1.Enforce(u1.Enforce(AssemblyLinearVelocity, Drive), v1247.Aside);

                                            if v1250 ~= AssemblyLinearVelocity then
                                                OwnedPart.AssemblyLinearVelocity = v1250;
                                            end;
                                        end;
                                    end;

                                    if v1247.Predicted then
                                        if os_clock_ret2 - v1247.Predicted > u2.PredictHold then
                                            settle(v1247, OwnedPart, v1247.Rest, os_clock_ret2, false);
                                            v1248 = i;
                                        else
                                            v1248 = i;
                                        end;
                                    else
                                        local AssemblyAngularVelocity = OwnedPart.AssemblyAngularVelocity;
                                        local Magnitude = AssemblyAngularVelocity.Magnitude;

                                        if u2.AngularLimit < Magnitude then
                                            OwnedPart.AssemblyAngularVelocity = AssemblyAngularVelocity * (u2.AngularLimit / Magnitude);
                                        end;

                                        if v1247.Fresh then
                                            u1.Harden(OwnedPart, v1247, os_clock_ret2, os_clock_ret2 - v1247.Seen > u2.ChunkTimeout);
                                        end;

                                        if os_clock_ret2 - v1247.Seen > u2.ChunkTimeout then
                                            v1247.Target = nil;

                                            if OwnedPart.Anchored then
                                                v1248 = i;
                                            else
                                                OwnedPart.Anchored = true;
                                                OwnedPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                                                OwnedPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                                                v1248 = i;
                                            end;
                                        else
                                            v1248 = i;
                                        end;
                                    end;
                                end;
                            else
                                v1247.Moving = nil;
                                u6[i] = u6[#u6];
                                u6[#u6] = nil;
                                v1248 = i;
                            end;
                        end;

                        if #u7 > 0 then
                            local LocalPlayer = Players.LocalPlayer;

                            if LocalPlayer then
                                LocalPlayer = LocalPlayer.Character;
                            end;

                            if LocalPlayer then
                                LocalPlayer = LocalPlayer:FindFirstChild("HumanoidRootPart");
                            end;

                            if LocalPlayer then
                                LocalPlayer = LocalPlayer.Position;
                            end;

                            for i = #u7, 1, -1 do
                                local v1251 = u7[i];
                                local Ease = v1251.Ease;
                                local Soft = v1251.Soft;
                                local v1252;

                                if Ease then
                                    if v1251.Asleep or Soft then
                                        v1252 = v1251.OwnedPart;

                                        if not v1252 or u1.chunks[v1252] ~= v1251 then
                                            v1252 = nil;
                                        end;
                                    else
                                        v1252 = Soft;
                                    end;
                                else
                                    v1252 = Ease;
                                end;

                                local v1253 = v1252 and ((os_clock_ret2 - Ease[3]) / Ease[4] or 1) or 1;
                                local v1254;

                                if v1253 >= 1 and (v1252 and (Ease[5] or v1251.Ghost)) and u1.Near(v1252.CFrame, v1252.Size, LocalPlayer, u2.GhostNear) then
                                    if not Ease[5] then
                                        table.insert(u696, v1252);
                                        table.insert(u697, Ease[2]);
                                        Ease[1] = Ease[2];
                                        Ease[4] = u2.GhostHold;
                                        Ease[5] = true;
                                    end;

                                    Ease[3] = os_clock_ret2;
                                    v1254 = i;
                                elseif v1253 >= 1 then
                                    if v1252 then
                                        if not Ease[5] then
                                            table.insert(u696, v1252);
                                            table.insert(u697, Ease[2]);
                                        end;

                                        v1251.Ease = nil;

                                        if v1251.Ghost then
                                            v1251.Ghost = nil;
                                            v1252.CollisionGroup = u1.DebrisGroup;
                                        end;
                                    end;

                                    v1251.Easing = nil;
                                    u7[i] = u7[#u7];
                                    u7[#u7] = nil;
                                    v1254 = i;
                                elseif Ease[5] then
                                    v1254 = i;
                                else
                                    table.insert(u696, v1252);
                                    table.insert(u697, Ease[1]:Lerp(Ease[2], Soft and v1253 and v1253 or v1253 * v1253 * (3 - 2 * v1253)));
                                    v1254 = i;
                                end;
                            end;

                            if #u696 > 0 then
                                if u92 then
                                    local v1255 = u92;
                                    v1255.Bulk = v1255.Bulk + #u696;
                                end;

                                workspace:BulkMoveTo(u696, u697, Enum.BulkMoveMode.FireCFrameChanged);
                                table.clear(u696);
                                table.clear(u697);
                            end;
                        end;

                        for i = #u8, 1, -1 do
                            local v1256 = u8[i];
                            local OwnedPart = v1256.OwnedPart;

                            if not OwnedPart or u1.chunks[OwnedPart] ~= v1256 then
                                OwnedPart = nil;
                            end;

                            if OwnedPart then
                                local v1257 = os_clock_ret2 - v1256.Start;

                                if not (v1256.Fade or u2.DustLife >= v1257 and (OwnedPart.Position.Y >= v1238 and (v1257 <= 0.6 or OwnedPart.AssemblyLinearVelocity.Magnitude >= 1))) then
                                    v1256.Fade = os_clock_ret2;
                                end;

                                if v1256.Fade then
                                    local v1258 = (os_clock_ret2 - v1256.Fade) / u2.DustFade;

                                    if v1258 >= 1 then
                                        u1.DropChunk(OwnedPart);
                                        OwnedPart = nil;
                                    else
                                        OwnedPart.LocalTransparencyModifier = v1258;
                                    end;
                                end;
                            end;

                            local v1259;

                            if OwnedPart then
                                v1259 = i;
                            else
                                u8[i] = u8[#u8];
                                u8[#u8] = nil;
                                v1259 = i;
                            end;
                        end;

                        dashGhost(os.clock());
                        sinkStep(os_clock_ret2);
                        soundStep(os_clock_ret2);

                        return;
                    end;

                    v1235 = u21[v1233];
                    local v1260 = v1235[1];

                    if v1260 ~= "shatter" and v1260 ~= "shatterGo" and v1260 ~= "shatterDrop" and (v1234 or (u28 or (u1.Busy() or u26 >= u2.CutBudget))) then
                        v1237 = -2;
                        break;
                    end;

                    v1236 = os.clock();

                    if v1260 ~= "restore" then
                        table.remove(u21, v1233);
                        handle(v1260, v1235[2], v1235[3]);

                        if v1260 == "cut" or (v1260 == "land" or v1260 == "fall") then
                            u26 = u26 + (os.clock() - v1236);
                        end;

                        v1237 = 2;
                        continue;
                    end;

                    if v1235[3] == false and (not v1235[4] and #u38.List > 0) then
                        v1237 = 3;
                        continue;
                    end;

                    v1237 = 1;
                    continue;
                elseif v1237 == 1 then
                    v1237 = -1;
                    local v1261 = applyRestore(v1235[2], u2.CutBudget - u26);

                    if v1261 then
                        v1235[2] = v1261;
                        v1233 = v1233 + 1;
                        v1234 = true;
                    else
                        table.remove(u21, v1233);
                    end;

                    u26 = u26 + (os.clock() - v1236);
                    v1237 = 2;
                    continue;
                elseif v1237 == 2 then
                    v1237 = -1;

                    if os.clock() - os_clock_ret > u2.FrameBudget then
                        v1237 = -2;
                        break;
                    end;

                    v1237 = 4;
                    continue;
                elseif v1237 == 3 then
                    v1237 = -1;
                    v1235[4] = true;
                    local v1262 = u38.split(v1235[2]);

                    if v1262 then
                        v1235[2] = v1262;
                        v1237 = 1;
                        continue;
                    end;

                    table.remove(u21, v1233);
                    v1237 = 4;
                    continue;
                elseif v1237 == 4 then
                    v1237 = -1;
                    break;
                else
                    break;
                end;
            end;

            if v1237 == -2 then
                break;
            end;
        end;

        v1233 = v1233 + 1;
        v1234 = true;
    end;
end;

local function waitForTemplate() -- Line: 7103
    -- upvalues: ReplicatedStorage (copy)
    local DestructibleMap = ReplicatedStorage:WaitForChild("DestructibleMap");
    local Attribute = DestructibleMap:GetAttribute("Parts");

    if Attribute then
        local v1263 = os.clock() + 20;

        while os.clock() < v1263 do
            local v1264 = 0;

            for _, descendant in DestructibleMap:GetDescendants() do
                if descendant:IsA("BasePart") then
                    v1264 = v1264 + 1;
                end;
            end;

            if Attribute <= v1264 then
                break;
            end;

            task.wait(0.5);
        end;
    end;

    return DestructibleMap;
end;

local u1265 = {};
local u1266 = false;

local function liveReady(p1267, p1268) -- Line: 7127
    -- upvalues: u1265 (copy), u2 (copy)
    local v1269 = 0;

    for _, descendant in p1267:GetDescendants() do
        if descendant:IsA("BasePart") and descendant:GetAttribute("DID") then
            v1269 = v1269 + 1;
        end;
    end;

    if p1268 <= v1269 then
        return true;
    end;

    local v1270 = u1265[p1267];

    if not v1270 then
        v1270 = os.clock();
        u1265[p1267] = v1270;
    end;

    return os.clock() - v1270 > u2.LiveWaitMax;
end;

local function attachLiveNow() -- Line: 7145
    -- upvalues: u27 (copy), u2 (copy), u1 (copy), u1265 (copy), liveReady (copy)
    for i, v in u27 do
        if not i:IsDescendantOf(workspace) and i ~= u2.HoldRoot then
            u1.RemoveLive(v);
            u27[i] = nil;
        end;
    end;

    for i in u1265 do
        if not i:IsDescendantOf(workspace) then
            u1265[i] = nil;
        end;
    end;

    local Map = workspace:FindFirstChild("Map");
    local v1271 = false;

    for _, v in Map and Map:GetChildren() or {} do
        local Attribute = v:GetAttribute("DestructionLive");

        if Attribute and not u27[v] then
            if liveReady(v, Attribute) then
                u1265[v] = nil;
                local Folder = Instance.new("Folder");
                Folder.Name = u1.LiveHolder;
                Folder.Parent = v;
                u27[v] = u1.AddLive(v, Folder, false);
            else
                v1271 = true;
            end;
        end;
    end;

    return v1271;
end;

local function attachLive() -- Line: 7176
    -- upvalues: attachLiveNow (copy), u28 (ref), u1266 (ref), u2 (copy), attachLive (copy)
    local success, result = pcall(attachLiveNow);

    if not success then
        warn("Destruction: live attach failed: " .. tostring(result));
        result = false;
    end;

    u28 = result;

    if result and not u1266 then
        u1266 = true;
        task.delay(u2.LiveWaitStep, function() -- Line: 7185
            -- upvalues: u1266 (ref), attachLive (ref)
            u1266 = false;
            attachLive();
        end);
    end;
end;

function u2.Drain(u1272) -- Line: 7192
    -- upvalues: u4 (ref), u33 (ref), u2 (copy), attachLive (copy), u28 (ref), u21 (copy), u1 (copy), u26 (ref), step (copy)
    if not u4 or (u33 or u2.Hold) then
        return false;
    end;

    attachLive();

    if u28 then
        return false;
    end;

    if #u21 == 0 and not u1.Busy() then
        return true;
    end;

    local FrameBudget = u2.FrameBudget;
    local CutBudget = u2.CutBudget;
    u2.FrameBudget = u1272;
    u2.CutBudget = u1272;
    local os_clock_ret = os.clock();
    local success, result = pcall(function() -- Line: 7206
        -- upvalues: u21 (ref), u1 (ref), u33 (ref), u28 (ref), os_clock_ret (copy), u1272 (copy), u26 (ref), step (ref)
        local v1273 = 0;

        while not (#u21 <= 0 and not u1.Busy() or (u33 or (u28 or (v1273 >= 200 or os.clock() - os_clock_ret >= u1272)))) do
            v1273 = v1273 + 1;
            u26 = 0;
            step();
        end;
    end);
    u2.FrameBudget = FrameBudget;
    u2.CutBudget = CutBudget;

    if success then
        local v1274;

        if #u21 == 0 then
            v1274 = not u1.Busy();
        else
            v1274 = false;
        end;

        return v1274;
    end;

    warn("Destruction: drain failed: " .. tostring(result));

    return false;
end;

function u2.Stats() -- Line: 7222
    -- upvalues: u5 (copy), u1 (copy), u38 (copy), u21 (copy), u2 (copy)
    local v1275 = 0;
    local v1276 = 0;
    local v1277 = 0;
    local v1278 = 0;
    local v1279 = 0;
    local v1280 = 0;

    for _, v in u5 do
        if v.Waiting then
            local OwnedPart = v.OwnedPart;

            if not OwnedPart or u1.chunks[OwnedPart] ~= v then
                OwnedPart = nil;
            end;

            if OwnedPart then
                v1275 = v1275 + 1;
            end;
        end;
    end;

    for _, v in u38.List do
        v1276 = v1276 + (#v.Items - v.Head + 1);
        v1277 = v1277 + v.Live;

        if v.Urgent then
            v1278 = v1278 + 1;
        end;
    end;

    for _ in u38.Watch do
        v1279 = v1279 + 1;
    end;

    for _ in u38.Pose do
        v1280 = v1280 + 1;
    end;

    local Stat = u38.Stat;

    return {
        Lanes = #u38.List,
        UrgentLanes = v1278,
        LaneRows = v1276,
        LaneLive = v1277,
        LateApplied = Stat.LateApplied,
        Waiting = v1275,
        CatchMs = Stat.CatchMs,
        ShadowShown = Stat.ShadowShown,
        ShadowIds = Stat.ShadowIds,
        Watched = v1279,
        Catches = Stat.Catches,
        CatchRows = Stat.CatchRows,
        Routed = Stat.Routed,
        Merges = Stat.Merges,
        Pose = v1280,
        Queue = #u21,
        Unbound = u2.Unbound
    };
end;

local function diagStart() -- Line: 7264
    -- upvalues: Players (copy), u92 (ref), u1 (copy), RunService (copy), u5 (copy)
    local LocalPlayer = Players.LocalPlayer;

    if u92 or not (LocalPlayer and LocalPlayer:GetAttribute("DevPanel")) then
        return;
    end;

    u92 = {
        Packets = 0,
        Updates = 0,
        Snaps = 0,
        Far = 0,
        SoftIn = 0,
        SoftOut = 0,
        Unanchor = 0,
        Loosen = 0,
        Bulk = 0,
        Parked = 0,
        Frame = 0,
        Phys = 0,
        Step = 0
    };
    local Loosen = u1.Loosen;

    function u1.Loosen(...) -- Line: 7271
        -- upvalues: u92 (ref), Loosen (copy)
        local v1281 = u92;
        v1281.Loosen = v1281.Loosen + 1;

        return Loosen(...);
    end;

    local u1282 = setmetatable({}, {
        __mode = "k"
    });
    local os_clock_ret = os.clock();
    local os_clock_ret2 = os.clock();
    local os_clock_ret3 = os.clock();
    RunService.PreSimulation:Connect(function() -- Line: 7277
        -- upvalues: os_clock_ret (ref)
        os_clock_ret = os.clock();
    end);
    RunService.PostSimulation:Connect(function() -- Line: 7280
        -- upvalues: os_clock_ret (ref), u92 (ref)
        local v1283 = os.clock() - os_clock_ret;

        if u92.Phys < v1283 then
            u92.Phys = v1283;
        end;
    end);
    RunService.RenderStepped:Connect(function() -- Line: 7286
        -- upvalues: os_clock_ret2 (ref), u92 (ref), os_clock_ret3 (ref), u5 (ref), u1 (ref), u1282 (copy)
        local os_clock_ret4 = os.clock();
        local v1284 = os_clock_ret4 - os_clock_ret2;
        os_clock_ret2 = os_clock_ret4;

        if u92.Frame < v1284 then
            u92.Frame = v1284;
        end;

        if os_clock_ret4 - os_clock_ret3 < 1 then
            return;
        end;

        os_clock_ret3 = os_clock_ret4;
        local v1285 = 0;
        local v1286 = 0;

        for _, v in u5 do
            local OwnedPart = v.OwnedPart;

            if not OwnedPart or u1.chunks[OwnedPart] ~= v then
                OwnedPart = nil;
            end;

            if OwnedPart then
                v1285 = v1285 + 1;
                local Anchored = OwnedPart.Anchored;

                if u1282[OwnedPart] ~= nil and u1282[OwnedPart] ~= Anchored then
                    v1286 = v1286 + 1;
                end;

                u1282[OwnedPart] = Anchored;
            end;
        end;

        if u92.Frame > 0.04 or (u92.Phys > 0.025 or u92.Parked > 0) then
            print(string.format("[DebrisDiag] frame %dms sim %dms step %dms | packets %d updates %d snaps %d far %d softIn %d softOut %d unanchor %d loosen %d bulk %d flips %d parked %d | awake %d chunks %d", math.floor(u92.Frame * 1000 + 0.5), math.floor(u92.Phys * 1000 + 0.5), math.floor(u92.Step * 1000 + 0.5), u92.Packets, u92.Updates, u92.Snaps, u92.Far, u92.SoftIn, u92.SoftOut, u92.Unanchor, u92.Loosen, u92.Bulk, v1286, u92.Parked, workspace:GetNumAwakeParts(), v1285));
        end;

        for i in u92 do
            u92[i] = 0;
        end;
    end);
    print("[DebrisDiag] on");
end;

function u2.Start() -- Line: 7319
    -- upvalues: u3 (ref), script_Parent (copy), ContentProvider (copy), u4 (ref), guardFloor (copy), Event (copy), u555 (copy), u38 (copy), Shatter (copy), handle (copy), u2 (copy), kitComplete (copy), u33 (ref), u29 (ref), u31 (ref), u28 (ref), u21 (copy), u22 (ref), u1 (copy), u26 (ref), Physics (copy), onPhysics (copy), u793 (copy), RunService (copy), u23 (ref), u24 (ref), dashGhost (copy), passStep (copy), waitForTemplate (copy), attachLive (copy), syncFloor (copy), floorWant (copy), u92 (ref), step (copy), Players (copy), diagStart (copy)
    if u3 then
        return;
    end;

    u3 = true;
    task.spawn(function() -- Line: 7324
        -- upvalues: script_Parent (ref), ContentProvider (ref)
        local Sounds = script_Parent:WaitForChild("Sounds", 30);

        if Sounds then
            pcall(ContentProvider.PreloadAsync, ContentProvider, Sounds:GetDescendants());
        end;
    end);
    task.spawn(function() -- Line: 7330
        -- upvalues: u4 (ref), guardFloor (ref)
        while not u4 do
            guardFloor();
            task.wait(0.25);
        end;
    end);
    Event.OnClientEvent:Connect(function(p1287, p1288) -- Line: 7336
        -- upvalues: u555 (ref), u4 (ref), u38 (ref), Shatter (ref), handle (ref), u2 (ref), kitComplete (ref), u33 (ref), u29 (ref), u31 (ref), u28 (ref), u21 (ref), u22 (ref), u1 (ref), u26 (ref)
        if p1287 == "tileshatter" then
            task.spawn(u555.play, p1288);

            return;
        end;

        if p1287 == "cut" and u4 then
            pcall(u38.guardCut, p1288);
        end;

        if p1287 == "shadow" then
            u38.shadow(p1288);

            return;
        end;

        if p1287 == "catch" and type(p1288) == "table" then
            p1288.At = os.clock();
        elseif p1287 == "reset" then
            local v1289 = u38;
            v1289.Resets = v1289.Resets + 1;
        end;

        if u4 and (p1287 == "shatterGo" or p1287 == "shatterDrop") and (Shatter.HasHold and Shatter.HasHold(p1288)) then
            handle(p1287, p1288, false);

            return;
        end;

        if u4 and (not u2.Hold and p1287 ~= "restore") then
            local Map = workspace:FindFirstChild("Map");
            local v1290;

            if Map == nil then
                v1290 = false;
            else
                v1290 = Map:GetAttribute("VoxelFloorOn") == true;
            end;

            if v1290 then
                v1290 = kitComplete();
            end;

            local v1291 = u33;

            if not v1291 then
                if v1290 == (u29 ~= nil) then
                    if u29 == nil then
                        v1291 = false;
                    else
                        v1291 = u31 ~= Map;
                    end;
                else
                    v1291 = true;
                end;
            end;

            if v1291 or u28 and p1287 ~= "shatter" or (#u21 ~= 0 or (u22 >= u2.FrameBudget or (u1.Busy() or p1287 == "land" and u26 >= u2.CutBudget))) then
                table.insert(u21, { p1287, p1288, false });
            else
                local os_clock_ret = os.clock();
                handle(p1287, p1288, false);
                u22 = u22 + (os.clock() - os_clock_ret);

                if p1287 == "cut" or (p1287 == "land" or p1287 == "fall") then
                    u26 = u26 + (os.clock() - os_clock_ret);
                end;
            end;
        else
            table.insert(u21, { p1287, p1288, false });
        end;
    end);
    Physics.OnClientEvent:Connect(onPhysics);
    u793.Wire = script_Parent:WaitForChild("Ride");
    u793.Wire.OnClientEvent:Connect(u793.Hear);
    task.spawn(function() -- Line: 7369
        -- upvalues: script_Parent (ref), u793 (ref)
        local RideSure = script_Parent:WaitForChild("RideSure", 10);

        if RideSure then
            RideSure.OnClientEvent:Connect(function(p1292, p1293, p1294, p1295) -- Line: 7372
                -- upvalues: u793 (ref)
                pcall(u793.Set, p1292, p1293, p1294, p1295);
            end);
        end;
    end);
    workspace.Terrain.ChildAdded:Connect(function(p1296) -- Line: 7377
        -- upvalues: u793 (ref)
        if u793.Shown and p1296:IsA("Attachment") then
            task.defer(u793.Glue, p1296, 0);
        end;
    end);
    RunService.RenderStepped:Connect(function() -- Line: 7382
        -- upvalues: u23 (ref), u24 (ref)
        u23 = u23 + 1;
        u24 = os.clock();
    end);
    RunService:BindToRenderStep("DestructionRail", Enum.RenderPriority.First.Value, u793.Draw);
    RunService:BindToRenderStep("DestructionPuff", Enum.RenderPriority.Last.Value + 5, function() -- Line: 7387
        -- upvalues: u793 (ref)
        if u793.Shown and (#u793.Puffs > 0 and not pcall(u793.Puff)) then
            for _, v in u793.Puffs do
                v.Free = true;
                v.Moved = true;
            end;
        end;
    end);
    RunService.Stepped:Connect(function() -- Line: 7394
        -- upvalues: dashGhost (ref), passStep (ref), u793 (ref)
        local os_clock_ret = os.clock();
        dashGhost(os_clock_ret);
        passStep(os_clock_ret);
        u793.Safe();
    end);
    u1.SetMap(waitForTemplate(), workspace, true);
    local v1297 = os.clock() + 15;

    while script_Parent:GetAttribute("Live") == nil and os.clock() < v1297 do
        task.wait(0.2);
    end;

    attachLive();
    syncFloor();
    local v1298 = os.clock() + 20;

    while not (u29 or (not select(3, floorWant()) or os.clock() >= v1298)) do
        task.wait(0.2);
        syncFloor();
    end;

    local v1299 = os.clock() + u2.LiveWaitMax + 1;

    while u28 and os.clock() < v1299 do
        task.wait(0.25);
    end;

    script_Parent:GetAttributeChangedSignal("Live"):Connect(function() -- Line: 7416
        -- upvalues: attachLive (ref)
        attachLive();

        for _, v in { 0.5, 1.5, 3, 6 } do
            task.delay(v, attachLive);
        end;
    end);
    u4 = true;

    if u1.TileShatter and u1.TileShatter.WarmAll then
        task.spawn(u1.TileShatter.WarmAll);
    end;

    local u1300 = 0;
    local u1301 = 0;
    local u1302 = 0;
    local u1303 = 0;
    local os_clock_ret = os.clock();
    RunService.Heartbeat:Connect(function() -- Line: 7427
        -- upvalues: u92 (ref), step (ref), u1300 (ref), u1301 (ref), u1302 (ref), u2 (ref), u1303 (ref), os_clock_ret (ref), Players (ref)
        if not workspace:GetAttribute("DestructionProfile") then
            if not u92 then
                step();

                return;
            end;

            local os_clock_ret2 = os.clock();
            step();
            local v1304 = os.clock() - os_clock_ret2;

            if u92.Step < v1304 then
                u92.Step = v1304;
            end;

            return;
        end;

        local os_clock_ret2 = os.clock();
        step();
        local os_clock_ret3 = os.clock();
        local v1305 = os_clock_ret3 - os_clock_ret2;
        u1300 = math.max(u1300, v1305);
        u1301 = u1301 + v1305;
        u1302 = u1302 + 1;

        if u2.FrameBudget * 2 < v1305 then
            u1303 = u1303 + 1;
        end;

        if os_clock_ret3 - os_clock_ret >= 1 then
            local LocalPlayer = Players.LocalPlayer;

            if LocalPlayer then
                LocalPlayer:SetAttribute("DestructionStepWorst", u1300 * 1000);
                LocalPlayer:SetAttribute("DestructionStepMean", u1301 / u1302 * 1000);
                LocalPlayer:SetAttribute("DestructionStepSlow", u1303);
            end;

            u1300 = 0;
            u1301 = 0;
            u1302 = 0;
            os_clock_ret = os_clock_ret3;
        end;
    end);
    diagStart();
    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer:GetAttributeChangedSignal("DevPanel"):Connect(diagStart);
    end;

    Event:FireServer("ready");
end;

return u2;