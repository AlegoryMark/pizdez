-- ModuleScript: PanelData
-- Path: ReplicatedStorage/Resources/PanelData

-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {};

local function warnOnce(p2: string, p3: string) -- Line: 5
    -- upvalues: u1 (copy)
    if u1[p2] then
        return;
    end;

    u1[p2] = true;
    warn("[PanelDataDiag] " .. tostring(p3));
end;

local v9 = (function(p4: string) -- Line: 13, Name: resolveImpactFrames
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    local v5 = script:FindFirstChild(p4);

    if v5 and v5:FindFirstChild("Frames") then
        return v5;
    end;

    local Resources = ReplicatedStorage:FindFirstChild("Resources");

    if Resources then
        local v6 = Resources:FindFirstChild(p4 .. "PanelData", true);

        if v6 and v6:FindFirstChild("Frames") then
            return v6;
        end;

        local v7 = Resources:FindFirstChild(p4, true);

        if v7 and v7:FindFirstChild("Frames") then
            return v7;
        end;
    end;

    local v8 = "impact_frames_missing_" .. p4;
    local string_format_ret = string.format("Missing impact frames template %s; expected script.%s or ReplicatedStorage.Resources.%sPanelData", tostring(p4), tostring(p4), (tostring(p4)));

    if not u1[v8] then
        u1[v8] = true;
        warn("[PanelDataDiag] " .. tostring(string_format_ret));
    end;

    return nil;
end)("Default");

return {
    Default = {
        Start = 17390567756,
        Background = 17391127089,
        StartSound = 6590147536,
        DomainSound = 7438381072,
        ClashWin = 7372887229,
        ImpactFrames = v9
    },
    Random1 = {
        Start = 17390707925,
        Background = 17391198627,
        StartSound = 6667923288,
        DomainSound = 7147847068,
        ClashWin = 7372887229,
        ImpactFrames = v9
    },
    Random2 = {
        Start = 17390723255,
        Background = 17391198273,
        StartSound = 17393311855,
        DomainSound = 6733254192,
        ClashWin = 7372887229,
        ImpactFrames = v9,
        Offset = CFrame.new(-0.3, 0, -1)
    },
    DoughMan = {
        Start = 17413756140,
        Background = 18221518753,
        StartSound = 17413867679,
        DomainSound = 17413867880,
        ClashWin = 17413867780,
        Volume = 4,
        ImpactFrames = v9
    },
    ShadowMonarch = {
        Start = 17559680450,
        Background = 17599975309,
        SecondaryStart = 18542739237,
        StartSound = 18437726610,
        DomainSound = 18437726333,
        ClashWin = 18437744104,
        Volume = 4,
        SecondaryVolume = 7,
        ImpactFrames = v9
    },
    DisgracedOne = {
        Start = 18273120892,
        Background = 18273398317,
        SecondaryStart = 18543079937,
        SecondaryVolume = 2,
        StartSound = 6590147536,
        DomainSound = 18675023501,
        ClashWin = 18662391676,
        ImpactFrames = v9
    },
    MenacingVampire = {
        Start = 18253167327,
        Speed = 0.75,
        Background = 18227439054,
        StartSound = 18227413398,
        SecondaryStart = 18542763267,
        SecondaryVolume = 2,
        DomainSound = 18227413545,
        ClashWin = 18227413545,
        Volume = 4,
        StandDelay = 0.1,
        Stand = "The World",
        StandAnim = 18253474650,
        StandSpeed = 1.3,
        ImpactFrames = v9,
        StandOffset = CFrame.new(-2.5, -0.5, 0.5)
    },
    EarthsWarrior = {
        Start = 18385523261,
        Background = 18384268406,
        StartSound = 18438240081,
        SecondaryStart = 18543080262,
        DomainSound = 18438239730,
        ClashWin = 18438239542,
        Volume = 4,
        SecondaryVolume = 2,
        ImpactFrames = v9
    },
    SoulWarrior = {
        Start = 132883912920255,
        Background = 119702633677046,
        SecondaryStart = 123665959119128,
        SecondaryVolume = 0.5,
        StartSound = 138977264854373,
        DomainSound = 132516411711857,
        ClashWin = 75442577623704,
        ImpactFrames = v9
    },
    GhostShinobi = {
        Start = 110706615780628,
        Background = 100912515457928,
        SecondaryStart = 123665959119128,
        SecondaryVolume = 0.5,
        StartSound = 86257343772243,
        Volume = 7,
        DomainSound = 114765959746236,
        ClashWin = 85030585748423,
        ImpactFrames = v9
    },
    FusionDance = {
        NoHands = true,
        Start = 121078431284864,
        Background = 86997629001213,
        StartSound = 106517118281722,
        StartData2 = 131185622103624,
        DomainSound = 6733254192,
        ClashWin = 7372887229,
        ImpactFrames = v9,
        Offset = CFrame.new(-0.3, 0, -1)
    }
};