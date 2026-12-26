-- ModuleScript: FX
-- Path: ReplicatedStorage/Resources/Shinji/FX

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local SoundService = game:GetService("SoundService");
local CollectionService = game:GetService("CollectionService");
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local Assets = script_Parent:WaitForChild("Assets");
local Sounds = Assets:WaitForChild("Sounds");
local Thrown = workspace:WaitForChild("Thrown");
local Map = workspace:WaitForChild("Map");
local Helpers = script_Parent:WaitForChild("Helpers");

local function helper(p1) -- Line: 15
    -- upvalues: Helpers (copy)
    return require(Helpers:WaitForChild(p1));
end;

local u2 = {};
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { Map };
u2.RockParams = RaycastParams_new_ret;
local u3 = {
    [Enum.Material.Grass] = {
        Color = Color3.fromRGB(136, 120, 98),
        Material = Enum.Material.Slate,
        Sequence = ColorSequence.new(Color3.fromRGB(136, 120, 98))
    },
    [Enum.Material.Fabric] = {
        Color = Color3.fromRGB(95, 78, 67),
        Material = Enum.Material.WoodPlanks,
        Sequence = ColorSequence.new(Color3.fromRGB(95, 78, 67))
    }
};
u2.GroundLooks = u3;

local function rnd(p4, p5) -- Line: 32
    if p4 == nil then
        return p5;
    end;

    local v6 = typeof(p4);

    if v6 == "number" then
        return p4;
    end;

    if v6 == "NumberRange" then
        return p4.Min + math.random() * (p4.Max - p4.Min);
    end;

    if v6 ~= "table" then
        return p5;
    end;

    local v7 = p4[1] or (p4.Min or 0);
    local v8 = p4[2] or (p4.Max or v7);

    return v7 + math.random() * (v8 - v7);
end;

u2.Random = rnd;

local function sign() -- Line: 46
    return math.random(1, 2) == 1 and -1 or 1;
end;

local function alive(p9) -- Line: 50
    local v10;

    if p9 == nil or typeof(p9) ~= "Instance" then
        v10 = false;
    else
        v10 = p9.Parent ~= nil;
    end;

    return v10;
end;

local function kill(u11, p12) -- Line: 54
    if u11 == nil then
        return;
    end;

    task.delay(p12 or 0, function() -- Line: 56
        -- upvalues: u11 (copy)
        if u11 and u11.Parent then
            u11:Destroy();
        end;
    end);
end;

local function enumStyle(u13, p14) -- Line: 61
    if typeof(u13) == "EnumItem" then
        return u13;
    end;

    if type(u13) == "string" then
        local success, result = pcall(function() -- Line: 64
            -- upvalues: u13 (copy)
            return Enum.EasingStyle[u13];
        end);

        if success and result then
            return result;
        end;

        if u13 == "Smooth" then
            return Enum.EasingStyle.Sine;
        end;

        if u13:find("Accelerate") then
            return Enum.EasingStyle.Quint;
        end;
    end;

    return p14 or Enum.EasingStyle.Quad;
end;

local function enumDir(u15, p16) -- Line: 72
    if typeof(u15) == "EnumItem" then
        return u15;
    end;

    if type(u15) == "string" then
        local success, result = pcall(function() -- Line: 75
            -- upvalues: u15 (copy)
            return Enum.EasingDirection[u15];
        end);

        if success and result then
            return result;
        end;
    end;

    return p16 or Enum.EasingDirection.Out;
end;

local function ease(p17, p18, p19) -- Line: 81
    -- upvalues: TweenService (copy)
    return TweenService:GetValue(math.clamp(p17, 0, 1), p18, p19);
end;

local function tween(p20, p21, p22, p23, p24) -- Line: 85
    -- upvalues: TweenService (copy)
    local v25 = TweenService:Create(p20, TweenInfo.new(p21, p22 or Enum.EasingStyle.Quad, p23 or Enum.EasingDirection.Out), p24);
    v25:Play();

    return v25;
end;

local function cfOf(p26) -- Line: 91
    local v27 = typeof(p26);

    if v27 == "CFrame" then
        return p26;
    end;

    if v27 == "Vector3" then
        return CFrame.new(p26);
    end;

    if v27 == "Instance" then
        if p26:IsA("Attachment") then
            return p26.WorldCFrame;
        end;

        if p26:IsA("BasePart") then
            return p26.CFrame;
        end;

        if p26:IsA("Model") then
            return p26:GetPivot();
        end;

        if p26:IsA("Bone") then
            return p26.TransformedWorldCFrame;
        end;
    end;

    return CFrame.new();
end;

u2.CFrameOf = cfOf;

local function newPart(p28) -- Line: 105
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;

    if p28 then
        for i, v in p28 do
            Part[i] = v;
        end;
    end;

    return Part;
end;

local u29 = {};

local function everyFrame(u30) -- Line: 120
    -- upvalues: u29 (copy)
    u29[u30] = true;

    return function() -- Line: 122
        -- upvalues: u29 (ref), u30 (copy)
        u29[u30] = nil;
    end;
end;

RunService.Heartbeat:Connect(function(p31) -- Line: 124
    -- upvalues: u29 (copy)
    for i in u29 do
        local success, result = pcall(i, p31);

        if not success or result == false then
            u29[i] = nil;
        end;
    end;
end);
local u32 = {};
RunService.RenderStepped:Connect(function(p33) -- Line: 132
    -- upvalues: u32 (copy)
    for i in u32 do
        local success, result = pcall(i, p33);

        if not success or result == false then
            u32[i] = nil;
        end;
    end;
end);

local function volumeScale() -- Line: 139
    -- upvalues: LocalPlayer (copy)
    local Attribute = LocalPlayer:GetAttribute("S_SFXVolume");

    return type(Attribute) ~= "number" and 1 or Attribute;
end;

local SoundGroup = Instance.new("SoundGroup");
SoundGroup.Name = "ShinjiTheme";
SoundGroup.Volume = 1;
SoundGroup.Parent = SoundService:FindFirstChild("Sounds") or SoundService;
local u34 = {};
local u35 = false;

local function updateTheme() -- Line: 152
    -- upvalues: u34 (copy), u35 (ref), SoundGroup (copy), TweenService (copy)
    local v36 = false;

    for i in u34 do
        if typeof(i) ~= "Instance" or i.PlaybackSpeed > 0 then
            v36 = true;
            break;
        end;
    end;

    if v36 == u35 then
        return;
    end;

    u35 = v36;
    TweenService:Create(SoundGroup, TweenInfo.new(v36 and 0.15 or 0.3, Enum.EasingStyle.Sine or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out), {
        Volume = v36 and 0 or 1
    }):Play();
end;

function u2.HoldTheme(p37) -- Line: 165
    -- upvalues: u34 (copy), updateTheme (copy)
    u34[p37] = true;
    task.defer(updateTheme);
end;

function u2.ReleaseTheme(p38) -- Line: 170
    -- upvalues: u34 (copy), updateTheme (copy)
    if p38 == nil or not u34[p38] then
        return;
    end;

    u34[p38] = nil;
    updateTheme();
end;

function u2.HandOverTheme(p39) -- Line: 176
    -- upvalues: LocalPlayer (copy), CollectionService (copy), u2 (copy)
    local Character = LocalPlayer.Character;

    if Character then
        local v40;

        if p39 == nil or typeof(p39) ~= "Instance" then
            v40 = false;
        else
            v40 = p39.Parent ~= nil;
        end;

        if v40 then
            for _, v in CollectionService:GetTagged("AwakeningTheme") do
                if v:IsDescendantOf(Character) then
                    v.TimePosition = p39.TimePosition;
                end;
            end;
        end;
    end;

    u2.ReleaseTheme(p39);
end;

local function adoptTheme(p41) -- Line: 186
    -- upvalues: LocalPlayer (copy), u34 (copy), u35 (ref), SoundGroup (copy), TweenService (copy), u2 (copy)
    if not p41:IsA("Sound") then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character and (p41:IsDescendantOf(Character) and p41.TimePosition < 1) then
        u34[p41] = true;
        u35 = true;
        TweenService:Create(SoundGroup, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = 0
        }):Play();
        SoundGroup.Volume = 0;
        task.delay(1, u2.ReleaseTheme, p41);
    end;

    p41.SoundGroup = SoundGroup;
end;

for _, v in CollectionService:GetTagged("AwakeningTheme") do
    adoptTheme(v);
end;

CollectionService:GetInstanceAddedSignal("AwakeningTheme"):Connect(adoptTheme);

local function makeSound(p42) -- Line: 201
    -- upvalues: Sounds (copy), SoundService (copy), LocalPlayer (copy)
    local v43 = Sounds:FindFirstChild(p42);

    if v43 and v43:IsA("Sound") then
        local v44 = v43:Clone();
        v44:SetAttribute("DefaultVolume", v43.Volume);

        if p42:find("Music") then
            v44:SetAttribute("ShinjiSong", true);
            v44.SoundGroup = SoundService:FindFirstChild("Sounds");
            v44:AddTag("UltimateMusic");
        else
            local Volume = v43.Volume;
            local Attribute = LocalPlayer:GetAttribute("S_SFXVolume");
            v44.Volume = Volume * (type(Attribute) ~= "number" and 1 or Attribute);
        end;

        v44:AddTag("NormalSFX");

        return v44;
    end;

    warn("[Shinji] missing sound " .. tostring(p42));
    local Sound = Instance.new("Sound");
    Sound.Name = tostring(p42);
    Sound:SetAttribute("DefaultVolume", 0);
    Sound.Volume = 0;

    return Sound;
end;

local function startSound(u45, u46) -- Line: 224
    -- upvalues: u2 (copy)
    u45.Ended:Once(function() -- Line: 225
        -- upvalues: u45 (copy), u46 (copy)
        if not u45.Looped then
            u45:Destroy();

            if u46 then
                u46:Destroy();
            end;
        end;
    end);

    if u45:HasTag("UltimateMusic") then
        u2.HoldTheme(u45);
        u45.Destroying:Once(function() -- Line: 233
            -- upvalues: u2 (ref), u45 (copy)
            u2.ReleaseTheme(u45);
        end);
    end;

    u45:Play();
    task.delay(math.max(u45.TimeLength, 0) + 30, function() -- Line: 236
        -- upvalues: u45 (copy), u46 (copy)
        if u45.Parent and not (u45.Looped or u45.IsPlaying and u45.PlaybackSpeed ~= 0) then
            u45:Destroy();

            if u46 then
                u46:Destroy();
            end;
        end;
    end);

    return u45;
end;

u2.SFXService = {
    PlaySoundInInstance = function(p47, p48) -- Line: 246, Name: PlaySoundInInstance
        -- upvalues: makeSound (copy), SoundService (copy), startSound (copy)
        local v49 = makeSound(p48);

        if typeof(p47) == "Instance" and p47:IsA("Model") then
            p47 = p47.PrimaryPart or p47:FindFirstChild("HumanoidRootPart");
        end;

        if typeof(p47) ~= "Instance" then
            p47 = SoundService;
        end;

        v49.Parent = p47;

        return startSound(v49);
    end,

    PlaySoundAtCFrame = function(p50, p51) -- Line: 254, Name: PlaySoundAtCFrame
        -- upvalues: cfOf (copy), makeSound (copy), startSound (copy)
        local Attachment = Instance.new("Attachment");
        Attachment.WorldCFrame = cfOf(p50);
        Attachment.Parent = workspace.Terrain;
        local v52 = makeSound(p51);
        v52.Parent = Attachment;
        startSound(v52, Attachment);

        return v52, Attachment;
    end,

    PlaySound = function(p53) -- Line: 263, Name: PlaySound
        -- upvalues: makeSound (copy), LocalPlayer (copy), SoundService (copy), startSound (copy)
        local v54 = makeSound(p53);
        v54.Parent = v54:HasTag("UltimateMusic") and LocalPlayer.Character or SoundService;

        return startSound(v54);
    end
};
local u55 = {};
local u56 = nil;

local function shakeTotal(p57) -- Line: 273
    -- upvalues: u55 (copy), u56 (ref)
    local v58 = 0;

    for i in u55 do
        local v59 = p57 - i.start;
        local v60;

        if v59 < i.fadeIn then
            v60 = i.mag * (i.fadeIn > 0 and (v59 / i.fadeIn or 1) or 1);
        else
            local v61 = v59 - i.fadeIn;

            if i.fadeOut <= v61 then
                u55[i] = nil;
                v60 = 0;
            else
                v60 = i.mag * (1 - v61 / i.fadeOut);
            end;
        end;

        v58 = v58 + (u56 and (u56.noShake and not i.inCutscene) and 0 or v60);
    end;

    return v58;
end;

RunService.RenderStepped:Connect(function(p62) -- Line: 295
    -- upvalues: u55 (copy), shakeTotal (copy)
    if next(u55) == nil then
        return;
    end;

    local v63 = shakeTotal(os.clock());

    if v63 > 0 and shared.addshake then
        local shared_addshake = shared.addshake;
        local v64 = math.min(v63, 30) * 0.12 * math.min(p62 * 60, 3);
        pcall(shared_addshake, v64, false);
    end;
end);

function u2.ShakeCamera(p65, p66, p67, p68, p69, p70, p71, p72) -- Line: 303
    -- upvalues: u56 (ref), u55 (copy)
    local v73 = p65 or 0;
    local v74 = ((p67 or 15) / 33) ^ 2 * 10 * math.clamp(((p68 or 0.25) + (p69 or 0.5) + (p70 or 0.25)) / 3 / 0.3, 0.4, 2.5);
    local v75 = {
        start = os.clock(),
        fadeIn = v73,
        fadeOut = math.max(p66 or 0.4, 0.05),
        mag = v74,
        inCutscene = p71
    };

    if u56 and (u56.noShake and not p71) then
        return v75;
    end;

    u55[v75] = true;

    if v73 <= 0 and shared.addshake then
        local shared_addshake = shared.addshake;
        local v76 = math.min(v74, 30) * 0.6;
        pcall(shared_addshake, v76, p72 == true);
    end;

    return v75;
end;

function u2.RemoveCameraShake(p77) -- Line: 318
    -- upvalues: u55 (copy)
    if type(p77) == "table" then
        u55[p77] = nil;
    end;
end;

function u2.EndCameraShake() -- Line: 322
    -- upvalues: u55 (copy)
    local os_clock_ret = os.clock();

    for i in u55 do
        local mag = i.mag;
        i.start = os_clock_ret;
        i.fadeIn = 0;
        i.fadeOut = 0.3;
        i.mag = mag;
    end;
end;

local u78 = {};

local function loadFOVList(p79) -- Line: 334
    -- upvalues: u78 (copy), Assets (copy)
    if not p79 then
        return nil;
    end;

    if u78[p79] ~= nil then
        return u78[p79];
    end;

    local v80 = Assets:FindFirstChild("Cutscenes") and Assets.Cutscenes:FindFirstChild(p79);

    if v80 then
        v80 = v80:FindFirstChild("FOV");
    end;

    local v81 = false;
    local v82;

    if v80 then
        local v83;
        v83, v82 = pcall(require, v80);

        if v83 then
            if type(v82) ~= "table" then
                v82 = v81;
            end;
        else
            v82 = v81;
        end;
    else
        v82 = v81;
    end;

    u78[p79] = v82;

    return v82 or nil;
end;

local function buildCamRig(p84) -- Line: 348
    local Model = Instance.new("Model");
    Model.Name = p84;
    local v85 = {
        Name = "HumanoidRootPart",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1
    };
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;

    if v85 then
        for i, v in v85 do
            Part[i] = v;
        end;
    end;

    Part.Parent = Model;
    local v86 = {
        Name = "Camera",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1
    };
    local Part2 = Instance.new("Part");
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Massless = true;
    Part2.TopSurface = Enum.SurfaceType.Smooth;
    Part2.BottomSurface = Enum.SurfaceType.Smooth;

    if v86 then
        for i, v in v86 do
            Part2[i] = v;
        end;
    end;

    Part2.Anchored = false;
    Part2.Parent = Model;
    local Motor6D = Instance.new("Motor6D");
    Motor6D.Name = "Camera";
    Motor6D.Part0 = Part;
    Motor6D.Part1 = Part2;
    Motor6D.Parent = Part;
    Model.PrimaryPart = Part;
    local AnimationController = Instance.new("AnimationController");
    AnimationController.Parent = Model;
    local Animator = Instance.new("Animator");
    Animator.Parent = AnimationController;

    return Model, Part, Part2, Motor6D, Animator;
end;

local function playOn(p87, p88) -- Line: 369
    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. tostring(p88);
    local v89 = p87:LoadAnimation(Animation);
    v89.Priority = Enum.AnimationPriority.Action4;
    v89:Play(0);

    return v89;
end;

local function smoothInfo(p90, p91, p92) -- Line: 378
    -- upvalues: enumStyle (copy), enumDir (copy)
    if p90 == nil then
        return p91, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out;
    end;

    return p90.Time or (p90[1] or p91), enumStyle(p90.EasingStyle or p90[2], p92), enumDir(p90.EasingDirection or p90[3], Enum.EasingDirection.Out);
end;

local u93 = nil;
local u94 = nil;

local function zoomRadius() -- Line: 386
    -- upvalues: u93 (ref), LocalPlayer (copy)
    if u93 == nil then
        local PlayerScripts = LocalPlayer:FindFirstChild("PlayerScripts");

        if PlayerScripts then
            PlayerScripts = PlayerScripts:FindFirstChild("ZoomController", true);
        end;

        local success, result = pcall(require, PlayerScripts);

        if not (success and (type(result) == "table" and result)) then
            result = false;
        end;

        u93 = result;
    end;

    local success, result = pcall(function() -- Line: 393
        -- upvalues: u93 (ref)
        return u93.GetZoomRadius();
    end);

    return success and tonumber(result) or 12.5;
end;

local function setZoom(p95) -- Line: 397
    -- upvalues: LocalPlayer (copy)
    if LocalPlayer.CameraMaxZoomDistance < p95 then
        LocalPlayer.CameraMaxZoomDistance = p95;
        LocalPlayer.CameraMinZoomDistance = p95;

        return;
    end;

    LocalPlayer.CameraMinZoomDistance = p95;
    LocalPlayer.CameraMaxZoomDistance = p95;
end;

function u2.PushZoom(p96) -- Line: 407
    -- upvalues: u94 (ref), LocalPlayer (copy), zoomRadius (copy)
    if not u94 then
        local CameraMinZoomDistance = LocalPlayer.CameraMinZoomDistance;
        local CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance;
        local v97 = {
            low = CameraMinZoomDistance,
            high = CameraMaxZoomDistance
        };
        local v98 = zoomRadius();
        v97.rest = math.clamp(v98, CameraMinZoomDistance, CameraMaxZoomDistance);
        u94 = v97;
    end;

    u94.job = nil;

    if LocalPlayer.CameraMaxZoomDistance < p96 then
        LocalPlayer.CameraMaxZoomDistance = p96;
        LocalPlayer.CameraMinZoomDistance = p96;

        return;
    end;

    LocalPlayer.CameraMinZoomDistance = p96;
    LocalPlayer.CameraMaxZoomDistance = p96;
end;

function u2.PopZoom() -- Line: 416
    -- upvalues: u94 (ref), LocalPlayer (copy), TweenService (copy), u32 (copy)
    local u99 = u94;

    if not u99 then
        return;
    end;

    local CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance;
    local u100 = CameraMaxZoomDistance;
    local u101 = 0;
    local u102 = 0;
    local u103 = false;

    local function job(p104) -- Line: 423
        -- upvalues: u94 (ref), u99 (copy), job (copy), LocalPlayer (ref), u100 (ref), u103 (ref), u102 (ref), u101 (ref), CameraMaxZoomDistance (copy), TweenService (ref)
        if u94 ~= u99 or u99.job ~= job then
            return false;
        end;

        if math.abs(LocalPlayer.CameraMaxZoomDistance - u100) > 0.05 then
            u94 = nil;
            LocalPlayer.CameraMinZoomDistance = math.min(u99.low, LocalPlayer.CameraMaxZoomDistance);

            return false;
        end;

        if u103 then
            u94 = nil;
            LocalPlayer.CameraMaxZoomDistance = u99.high;
            LocalPlayer.CameraMinZoomDistance = u99.low;

            return false;
        end;

        u102 = u102 + p104;

        if workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable and u102 < 60 then
            return true;
        end;

        u101 = u101 + p104;
        local math_min_ret = math.min(u101 / 1.3, 1);
        local Quad = Enum.EasingStyle.Quad;
        local InOut = Enum.EasingDirection.InOut;
        local v105 = CameraMaxZoomDistance + (u99.rest - CameraMaxZoomDistance) * TweenService:GetValue(math.clamp(math_min_ret, 0, 1), Quad, InOut);

        if LocalPlayer.CameraMaxZoomDistance < v105 then
            LocalPlayer.CameraMaxZoomDistance = v105;
            LocalPlayer.CameraMinZoomDistance = v105;
        else
            LocalPlayer.CameraMinZoomDistance = v105;
            LocalPlayer.CameraMaxZoomDistance = v105;
        end;

        u100 = LocalPlayer.CameraMaxZoomDistance;
        u103 = math_min_ret >= 1;

        return true;
    end;

    u99.job = job;
    u32[job] = true;
end;

function u2.EndCutscene() -- Line: 449
    -- upvalues: u56 (ref)
    if u56 then
        u56.stop();
    end;
end;

function u2.InitiateCutscene(p106, p107, p108, u109, p110, p111, p112, p113, p114, p115) -- Line: 453
    -- upvalues: u2 (copy), smoothInfo (copy), buildCamRig (copy), cfOf (copy), Thrown (copy), loadFOVList (copy), u56 (ref), LocalPlayer (copy), TweenService (copy), u32 (copy), RunService (copy)
    u2.EndCutscene();
    local u116 = p107 or 60;
    local u117 = p110 or CFrame.new();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v118 = type(p108) == "table";
    local v119;

    if v118 then
        v119 = p108[1] or p108;
    else
        v119 = p108;
    end;

    local v120 = v118 and p108[2] or nil;
    local u121, u122, u123 = smoothInfo(p111, 0.8, Enum.EasingStyle.Exponential);
    local u124, u125, u126;

    if p112 == nil then
        u124 = Enum.EasingStyle.Exponential;
        u125 = Enum.EasingDirection.Out;
        u126 = 0.6;
    else
        local v127, v128;
        v127, u124, v128 = smoothInfo(p112, 0.6, Enum.EasingStyle.Sine);
        u126 = v127;
        u125 = v128;

        if p112.EasingStyle == nil and p112[2] == nil then
            u124 = Enum.EasingStyle.Sine;
        end;
    end;

    local u129, u130, _, u131, v132 = buildCamRig("ShinjiCutscene");
    local u133, u134, u135, v136;

    if v118 then
        local v137;
        u133, u134, v137, u135, v136 = buildCamRig("ShinjiCutsceneFOV");
    else
        u133 = nil;
        u134 = nil;
        v136 = nil;
        u135 = nil;
    end;

    local function baseCF() -- Line: 475
        -- upvalues: cfOf (ref), u109 (copy), u117 (ref)
        return cfOf(u109) * u117;
    end;

    u130.CFrame = cfOf(u109) * u117;
    u129.Parent = Thrown;

    if u133 then
        u134.CFrame = u130.CFrame;
        u133.Parent = Thrown;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://" .. tostring(v119);
    local u138 = v132:LoadAnimation(Animation);
    u138.Priority = Enum.AnimationPriority.Action4;
    u138:Play(0);
    local u139;

    if v120 then
        local Animation2 = Instance.new("Animation");
        Animation2.AnimationId = "rbxassetid://" .. tostring(v120);
        local v140 = v136:LoadAnimation(Animation2);
        v140.Priority = Enum.AnimationPriority.Action4;
        v140:Play(0);
        u139 = v140 or nil;
    else
        u139 = nil;
    end;

    local u141;

    if v118 then
        u141 = nil;
    else
        u141 = loadFOVList(p106) or nil;
    end;

    local u142 = {
        jig = Vector3.new(0, 0, 0),
        done = false,
        noShake = p114 ~= false,
        started = os.clock(),
        fromCF = workspace_CurrentCamera.CFrame,
        fromFov = workspace_CurrentCamera.FieldOfView
    };
    u56 = u142;

    if p115 ~= false then
        u2.HoldTheme(u142);
    end;

    if p106 == "WarriorGrief" or p106 == "WarriorGriefEnd" then
        local v143 = workspace.Terrain:FindFirstChildOfClass("Clouds");

        if v143 and v143.Enabled then
            v143.Enabled = false;
            u142.clouds = v143;
        end;
    end;

    local Attribute = LocalPlayer:GetAttribute("cameramode");
    LocalPlayer:SetAttribute("cameramode", true);
    workspace_CurrentCamera:SetAttribute("InCutscene", true);
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local FieldOfView = workspace_CurrentCamera.FieldOfView;

    local function step(p144) -- Line: 511
        -- upvalues: u142 (copy), u130 (copy), u129 (copy), u138 (copy), cfOf (ref), u109 (copy), u117 (ref), u134 (ref), u116 (ref), u131 (copy), u135 (ref), u141 (copy), u121 (copy), u122 (copy), u123 (copy), TweenService (ref), CFrame2 (ref), FieldOfView (ref), workspace_CurrentCamera (copy)
        if u142.done then
            return false;
        end;

        local v145 = os.clock() - u142.started;

        if not (u130.Parent and u129.Parent) then
            u142.stop();

            return false;
        end;

        if v145 > 60 or u138.Length == 0 and v145 > 4 or u138.Length > 0 and (not u138.IsPlaying and v145 > 0.2) then
            u142.stop();

            return false;
        end;

        local v146 = cfOf(u109) * u117;
        u130.CFrame = v146;

        if u134 then
            u134.CFrame = v146;
        end;

        if u138.Length > 0 then
            u129:SetAttribute("Frame", (math.floor(u138.TimePosition * u116)));
        end;

        local v147 = shared.shakes or { 0, 0, 0 };
        u142.jig = u142.jig:Lerp(Vector3.new(v147[1] or 0, v147[2] or 0, v147[3] or 0), 1 - 0.89 ^ (p144 * 60));
        local v148 = v146 * u131.C0 * u131.Transform * CFrame.new(u142.jig * 0.3);
        local v149 = 70;
        local v150;

        if u135 then
            v150 = (u135.C0 * u135.Transform * u135.C1:Inverse()).Position.Y;
        else
            v150 = u141 and (u141[math.floor(u138.TimePosition * u116)] or (u141[#u141] or 70)) or v149;
        end;

        local v151;

        if u121 > 0 then
            v151 = TweenService:GetValue(math.clamp(v145 / u121, 0, 1), u122, u123) or 1;
        else
            v151 = 1;
        end;

        CFrame2 = u142.fromCF:Lerp(v148, v151);
        FieldOfView = u142.fromFov + (math.clamp(v150 < 1 and 70 or v150, 1, 120) - u142.fromFov) * v151;
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        workspace_CurrentCamera.CFrame = CFrame2;
        workspace_CurrentCamera.FieldOfView = FieldOfView;

        return true;
    end;

    u32[step] = true;

    function u142.stop() -- Line: 546
        -- upvalues: u142 (copy), u2 (ref), u32 (ref), step (copy), u56 (ref), u138 (copy), u139 (copy), u129 (copy), u133 (ref), LocalPlayer (ref), Attribute (copy), workspace_CurrentCamera (copy), u126 (ref), CFrame2 (ref), FieldOfView (ref), RunService (ref), u124 (ref), u125 (ref), TweenService (ref)
        if u142.done then
            return;
        end;

        u142.done = true;
        u2.ReleaseTheme(u142);

        if u142.clouds then
            u142.clouds.Enabled = true;
        end;

        u32[step] = nil;

        if u56 == u142 then
            u56 = nil;
        end;

        pcall(function() -- Line: 553
            -- upvalues: u138 (ref)
            u138:Stop(0);
        end);

        if u139 then
            pcall(function() -- Line: 554
                -- upvalues: u139 (ref)
                u139:Stop(0);
            end);
        end;

        if u129.Parent then
            u129:Destroy();
        end;

        if u133 and u133.Parent then
            u133:Destroy();
        end;

        LocalPlayer:SetAttribute("cameramode", Attribute);
        workspace_CurrentCamera:SetAttribute("InCutscene", nil);
        workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;
        local u152 = LocalPlayer:GetAttribute("S_FOV") or 70;

        if not u126 or u126 <= 0 then
            workspace_CurrentCamera.FieldOfView = u152;

            return;
        end;

        local u153 = CFrame2;
        local u154 = FieldOfView;
        local os_clock_ret = os.clock();
        local u155 = "ShinjiCutsceneOut" .. tostring(os_clock_ret);
        local u156 = nil;
        RunService:BindToRenderStep(u155 .. "Aim", Enum.RenderPriority.Camera.Value - 1, function() -- Line: 565
            -- upvalues: u156 (ref), u56 (ref), workspace_CurrentCamera (ref)
            if u156 and u56 == nil then
                workspace_CurrentCamera.CFrame = u156;
            end;
        end);
        RunService:BindToRenderStep(u155, Enum.RenderPriority.Camera.Value + 2, function() -- Line: 568
            -- upvalues: os_clock_ret (copy), u126 (ref), u56 (ref), RunService (ref), u155 (copy), workspace_CurrentCamera (ref), u152 (copy), u124 (ref), u125 (ref), TweenService (ref), u156 (ref), u153 (copy), u154 (copy)
            local v157 = (os.clock() - os_clock_ret) / u126;

            if v157 >= 1 or u56 ~= nil then
                RunService:UnbindFromRenderStep(u155);
                RunService:UnbindFromRenderStep(u155 .. "Aim");

                if u56 == nil then
                    workspace_CurrentCamera.FieldOfView = u152;
                end;

                return;
            end;

            local Value = TweenService:GetValue(math.clamp(v157, 0, 1), u124, u125);
            u156 = workspace_CurrentCamera.CFrame;
            workspace_CurrentCamera.CFrame = u153:Lerp(u156, Value);
            workspace_CurrentCamera.FieldOfView = u154 + (u152 - u154) * Value;
        end);
    end;

    u138.Stopped:Once(function() -- Line: 585
        -- upvalues: u142 (copy)
        task.defer(function() -- Line: 586
            -- upvalues: u142 (ref)
            if not u142.done then
                u142.stop();
            end;
        end);
    end);

    if v118 then
        return u129, u133, u138, u139;
    end;

    return u129, u138;
end;

local function screenGui(p158, p159) -- Line: 595
    -- upvalues: LocalPlayer (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = p158;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = p159 or 50;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");

    return ScreenGui;
end;

function u2.ScreenFlash(p160, p161, p162, p163, p164, p165) -- Line: 605
    -- upvalues: LocalPlayer (copy), enumStyle (copy), enumDir (copy), TweenService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ShinjiFlash";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 60;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p160 or Color3.new(1, 1, 1);
    Frame.BackgroundTransparency = p161 or 0;
    Frame.Parent = ScreenGui;
    local v166 = p163 or 0.35;
    local v167 = enumStyle(p164, Enum.EasingStyle.Exponential);
    local v168 = enumDir(p165);
    TweenService:Create(Frame, TweenInfo.new(v166, v167 or Enum.EasingStyle.Quad, v168 or Enum.EasingDirection.Out), {
        BackgroundTransparency = p162 or 1
    }):Play();

    if ScreenGui == nil then
        return ScreenGui;
    end;

    task.delay(v166 + 0.05 or 0, function() -- Line: 56
        -- upvalues: ScreenGui (copy)
        if ScreenGui and ScreenGui.Parent then
            ScreenGui:Destroy();
        end;
    end);

    return ScreenGui;
end;

function u2.PreloadImages(p169, p170) -- Line: 619
    -- upvalues: LocalPlayer (copy)
    if type(p169) ~= "table" then
        return;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "ShinjiPreload";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = -10;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local v171 = type(p170) == "number" and p170 and p170 or 5;

    if ScreenGui ~= nil then
        task.delay(v171 or 0, function() -- Line: 56
            -- upvalues: ScreenGui (copy)
            if ScreenGui and ScreenGui.Parent then
                ScreenGui:Destroy();
            end;
        end);
    end;

    for _, v in p169 do
        if type(v) == "string" then
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Size = UDim2.fromOffset(2, 2);
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.ImageTransparency = 0.99;
            ImageLabel.Image = v;
            ImageLabel.Parent = ScreenGui;
        end;
    end;
end;

local u172 = 0;
local u173 = nil;

function u2.FadeCooldowns() -- Line: 637
    -- upvalues: u172 (ref), LocalPlayer (copy), u173 (ref), u56 (ref), u2 (copy)
    u172 = u172 + 1;
    local v174 = LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("Hotbar");

    if v174 and (v174:IsA("ScreenGui") and u172 == 1) then
        local u175 = { v174, v174.Enabled };
        u173 = u175;
        v174.Enabled = false;
        task.spawn(function() -- Line: 644
            -- upvalues: u173 (ref), u175 (copy), u56 (ref), u172 (ref), u2 (ref)
            local v176 = os.clock() + 60;
            local os_clock_ret = os.clock();

            while u173 == u175 do
                task.wait(0.25);

                if u56 then
                    os_clock_ret = os.clock();
                end;

                if u173 == u175 and (v176 < os.clock() or os.clock() - os_clock_ret > 3) then
                    u172 = 1;
                    u2.UnfadeCooldowns();
                end;
            end;
        end);
    end;
end;

function u2.UnfadeCooldowns() -- Line: 660
    -- upvalues: u172 (ref), u173 (ref)
    u172 = math.max(u172 - 1, 0);

    if u172 == 0 and u173 then
        local v177 = u173[1];
        local v178 = u173[2];
        u173 = nil;

        if v177 and v177.Parent then
            v177.Enabled = v178;
        end;
    end;
end;

LocalPlayer.CharacterAdded:Connect(function() -- Line: 669
    -- upvalues: u172 (ref), u2 (copy), CollectionService (copy), TweenService (copy)
    u172 = 0;
    u2.UnfadeCooldowns();
    u2.EndCutscene();

    for _, v in CollectionService:GetTagged("SFXFadeOnRespawn") do
        if v:IsA("Sound") then
            local v179 = TweenService:Create(v, TweenInfo.new(0.25), {
                Volume = 0
            });
            v179.Completed:Once(function() -- Line: 676
                -- upvalues: v (copy)
                v:Destroy();
            end);
            v179:Play();
        end;
    end;
end);
local u180 = nil;

function u2.SetCore(p181) -- Line: 684
    -- upvalues: u180 (ref)
    u180 = u180 or p181;
end;

local function groundLook(p182) -- Line: 688
    -- upvalues: u3 (copy)
    if not p182 then
        return nil, nil;
    end;

    if p182.Material == Enum.Material.Grass then
        local Dirt = workspace.Preload.Dirt;

        return Dirt.Color, Dirt.Material;
    end;

    local v183 = u3[p182.Material];

    if v183 then
        return v183.Color, v183.Material;
    end;

    return p182.Instance:GetAttribute("CraterColor") or p182.Instance.Color, p182.Material;
end;

local function spreadDir(p184, p185) -- Line: 699
    local math_rad_ret = math.rad(p185 or 45);
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), p184.Unit);
    local v186 = math.random() * 3.141592653589793 * 2;
    local v187 = math.random() * math_rad_ret;

    return (CFrame_lookAt_ret * CFrame.Angles(0, 0, v186) * CFrame.Angles(v187, 0, 0)).LookVector;
end;

local function lowDetail() -- Line: 710
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode");
end;

local function surface(p188, p189) -- Line: 714
    -- upvalues: u180 (ref)
    if not u180 then
        return nil;
    end;

    local v190, v191, _, v192 = u180.ray({
        orig = p188,
        dir = p189
    });

    return v190 and {
        Instance = v190,
        Position = v191,
        Normal = v192,
        Material = v190.Material
    } or nil;
end;

local function ground(p193, p194) -- Line: 721
    -- upvalues: surface (copy)
    return surface(p193 + Vector3.new(0, 1, 0), (Vector3.new(0, -(p194 or 12), 0)));
end;

local u195 = {};

local function flushSmoke() -- Line: 727
    -- upvalues: u195 (ref), LocalPlayer (copy), u180 (ref)
    local v196 = u195;
    u195 = {};

    if not LocalPlayer.Character then
        return;
    end;

    for _, v in v196 do
        local v197 = {
            Effect = "Ground Crater",
            Seed = math.random(1, 2000000000),
            start = v.position + v.normal * 0.5,
            ["end"] = v.normal * -6,
            NoCrater2 = true,
            nosound = true
        };

        if v.radius < 3.5 then
            v197.Closerr = true;
        elseif v.radius >= 7 then
            local math_clamp_ret = math.clamp(v.radius / 6, 1.6, 10);
            v197.stronger = {
                size1 = math_clamp_ret,
                size2 = math_clamp_ret,
                minus = 4.5 - math.clamp(v.radius / 10, 1, 4.5)
            };
        end;

        u180.repfire(v197);
    end;
end;

local function craterSmoke(p198, p199) -- Line: 750
    -- upvalues: u195 (ref), flushSmoke (copy)
    if not p198 then
        return;
    end;

    for _, v in u195 do
        if (v.position - p198.Position).Magnitude < 8 then
            v.radius = math.max(v.radius, p199);

            return;
        end;
    end;

    table.insert(u195, {
        position = p198.Position,
        normal = p198.Normal,
        radius = p199
    });

    if #u195 == 1 then
        task.defer(flushSmoke);
    end;
end;

function u2.CraterSmoke(p200, p201) -- Line: 762
    -- upvalues: craterSmoke (copy), surface (copy)
    craterSmoke(surface(p200 + Vector3.new(0, 2, 0) + Vector3.new(0, 1, 0), Vector3.new(0, -25, 0)), p201);
end;

local function groundRing(p202, p203, p204, p205, p206, p207) -- Line: 766
    -- upvalues: craterSmoke (copy), u180 (ref)
    if not p202 then
        return;
    end;

    local math_max_ret = math.max(p204, 1);
    craterSmoke(p202, math_max_ret);
    local v208 = u180.grounddebris({
        nosound = true,
        nodebris = true,
        ground = p202.Instance,
        cframe = CFrame.new(p202.Position),
        normal = p202.Normal,
        amount = p203,
        sizemult = p205,
        new = p206 and { 5, 2 * math_max_ret - 5 } or { math_max_ret - 0.26, math_max_ret + 0.26 },
        add = {
            sounds = true
        },
        notiles = not p207,
        Seed = math.random(1, 2000000000)
    });

    if p205 > 3 then
        for _, v in v208 or {} do
            v.CollisionGroup = "nocol";
        end;
    end;
end;

local function giveBack(p209) -- Line: 790
    -- upvalues: u180 (ref)
    p209.Anchored = true;
    u180.novel(p209);
    p209.CanCollide = false;
    p209.CFrame = CFrame.new(100000000, 100000000, 100000000);
    u180.returnToCache(p209);
end;

local function wallRing(p210, p211, p212, p213) -- Line: 798
    -- upvalues: craterSmoke (copy), groundLook (copy), u180 (ref), rnd (copy), LocalPlayer (copy), surface (copy), Thrown (copy), TweenService (copy)
    if not p210 then
        return;
    end;

    craterSmoke(p210, p212);
    local v214, v215 = groundLook(p210);

    if v215 == Enum.Material.Neon then
        v215 = Enum.Material.Concrete;
    end;

    local v216 = CFrame.new(p210.Position) * u180.surfaceRotation(Vector3.new(0, 1, 0), p210.Normal, Vector3.new(0, 1, 0)) * CFrame.Angles(0, math.random() * 3.141592653589793 * 2, 0);
    local CFrame_Angles = CFrame.Angles;
    local v217 = rnd({ -16, 16 });
    local v218 = v216 * CFrame_Angles(0, math.rad(v217), 0);

    if LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode") then
        p211 = p211 / 2;
    end;

    local v219 = 6.283185307179586 / p211;

    for i = 1, p211 do
        local v220 = i;

        for i2 = 1, 2 do
            local v221 = v219 * (v220 + 1);
            local v222 = (i2 == 1 and v216 and v216 or v218) * CFrame.new(p212 * math.sin(v221), 0, p212 * math.cos(v221));
            local v223 = surface(v222.Position + p210.Normal * 3, -p210.Normal * 6);
            local v224;

            if v223 and v223.Normal:Dot(p210.Normal) > 0.9 then
                local u225 = u180.getavailablepart() or Instance.new("Part");
                u225.Anchored = true;
                u225.CanTouch = false;
                u225.CollisionGroup = "nocol";
                u225.Material = v215;
                u225.Color = v214;
                u225.Transparency = p210.Instance.Transparency;
                local v226 = rnd({ 2, 5 }) * (i2 == 1 and 1.35 or 1.8);
                local v227 = rnd({ 1.9, 2.4 });
                local v228 = rnd({ 2, 6 });
                u225.Size = Vector3.new(v226, v227, v228) * p213;
                local v229 = v222 * CFrame.Angles(0, v221, 0);
                local CFrame_Angles2 = CFrame.Angles;
                local v230 = -rnd({ 6, 42 });
                local u231 = v229 * CFrame_Angles2(math.rad(v230), 0, 0) * CFrame.new(0, -(u225.Size.Y + u225.Size.Z) / 9, 0);
                local v232 = u231 * CFrame.new(0, -3, -1.5);
                local CFrame_Angles3 = CFrame.Angles;
                local v233 = rnd({ -11, 11 });
                local math_rad_ret = math.rad(v233);
                local v234 = rnd({ -11, 11 });
                local math_rad_ret2 = math.rad(v234);
                local v235 = rnd({ -11, 11 });
                u225.CFrame = v232 * CFrame_Angles3(math_rad_ret, math_rad_ret2, (math.rad(v235)));
                u225.Parent = Thrown;
                local v236 = rnd({ 0.2, 0.3 });
                TweenService:Create(u225, TweenInfo.new(v236, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out), {
                    CFrame = u231
                }):Play();
                task.delay(rnd({ 5, 7 }), function() -- Line: 825
                    -- upvalues: u225 (copy), u231 (copy), TweenService (ref), u180 (ref)
                    local Quad = Enum.EasingStyle.Quad;
                    local In = Enum.EasingDirection.In;
                    local v237 = {
                        CFrame = u231 * CFrame.new(0, -7, 0),
                        Size = u225.Size / 1.5
                    };
                    TweenService:Create(u225, TweenInfo.new(2, Quad or Enum.EasingStyle.Quad, In or Enum.EasingDirection.Out), v237):Play();
                    task.wait(2);
                    local v238 = u225;
                    v238.Anchored = true;
                    u180.novel(v238);
                    v238.CanCollide = false;
                    v238.CFrame = CFrame.new(100000000, 100000000, 100000000);
                    u180.returnToCache(v238);
                end);
                v224 = i2;
            else
                v224 = i2;
            end;
        end;
    end;
end;

local function flyingRock(p239, p240, u241, p242, p243, p244) -- Line: 835
    -- upvalues: u180 (ref), Thrown (copy), rnd (copy), TweenService (copy)
    local u245 = u180.getavailablepart() or Instance.new("Part");
    u245.CollisionGroup = "nocol";
    u245.CFrame = CFrame.new(p240) * CFrame.Angles(math.random() * 6.28, math.random() * 6.28, math.random() * 6.28);
    u245.Size = u241;
    u245.Color = p239.Instance:GetAttribute("CraterColor") or p239.Instance.Color;
    u245.Material = p239.Material == Enum.Material.Neon and Enum.Material.Concrete or p239.Material;
    u245.Transparency = p239.Instance.Transparency;
    u245.CanCollide = true;
    u245.Anchored = false;
    u245.Parent = Thrown;
    u245.AssemblyLinearVelocity = p242;
    local v246 = rnd({ -p243, p243 });
    local v247 = rnd({ -p243, p243 });
    local v248 = rnd({ -p243, p243 });
    u245.AssemblyAngularVelocity = Vector3.new(v246, v247, v248);
    task.delay(p244, function() -- Line: 848
        -- upvalues: u245 (copy), u241 (copy), TweenService (ref), u180 (ref)
        local v249 = {
            Transparency = 1,
            Size = u241 / 1.5
        };
        TweenService:Create(u245, TweenInfo.new(0.3, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out), v249):Play();
        task.wait(0.3);
        local v250 = u245;
        v250.Anchored = true;
        u180.novel(v250);
        v250.CanCollide = false;
        v250.CFrame = CFrame.new(100000000, 100000000, 100000000);
        u180.returnToCache(v250);
    end);
end;

local function flyingAmount(p251) -- Line: 855
    -- upvalues: LocalPlayer (copy)
    if LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode") then
        p251 = math.ceil(p251 / 2) or p251;
    end;

    return p251;
end;

local function volumeSize(p252, p253, p254, p255) -- Line: 859
    -- upvalues: rnd (copy)
    return (rnd({ p252[1], p252[2] }) * rnd({ p253[1], p253[2] }) * rnd({ p254[1], p254[2] }) / p255) ^ 0.3333333333333333;
end;

local function range(p256, p257) -- Line: 863
    return type(p256) ~= "table" and { p256 or p257, p256 or p257 } or p256;
end;

local v258 = {
    Presets = {}
};
u2.Crater = v258;

function v258.Presets.SpiralImpact(p259) -- Line: 871
    -- upvalues: surface (copy), cfOf (copy), groundRing (copy)
    local v260 = p259.Amount or 8;
    local v261 = typeof(p259.Direction) == "Vector3" and (p259.Direction.Unit or Vector3.new(-0, -1, -0)) or Vector3.new(-0, -1, -0);
    groundRing(surface(cfOf(p259.Origin).Position - v261, v261 * 12), v260, (p259.Radius or 10) + ((p259.RadiusStep or 1) - 1) * (v260 - 1) / 2, p259.SizeMultiplier or 1, false, not p259.NoTiles);
end;

function v258.Create(p262) -- Line: 879
    -- upvalues: rnd (copy), groundRing (copy), cfOf (copy), surface (copy)
    local v263 = p262.Shape == "Circle" and p262.Radius or ((p262.MinDistance or 0) + p262.Radius) / 2;
    local v264 = p262.RockSize * rnd(p262.SizeRange, 1);
    groundRing(surface(cfOf(p262.Origin).Position + Vector3.new(0, 2, 0) + Vector3.new(0, 1, 0), Vector3.new(0, -12, 0)), p262.Count, v263, (v264.X * v264.Y * v264.Z / 30.099999999999998) ^ 0.3333333333333333, true, true);
end;

function v258.FlyingRocksSimulated(p265) -- Line: 885
    -- upvalues: cfOf (copy), surface (copy), LocalPlayer (copy), flyingRock (copy), spreadDir (copy), rnd (copy)
    local Position = cfOf(p265.Origin).Position;
    local v266 = surface(Position + Vector3.new(0, 1, 0), Vector3.new(0, -12, 0));

    if not v266 then
        return;
    end;

    local v267 = typeof(p265.Direction) == "Vector3" and (p265.Direction or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
    local v268 = p265.SpreadAngle or math.max(p265.SpreadAngleX or 45, p265.SpreadAngleY or 0);
    local v269 = p265.Amount or 8;

    if LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode") then
        v269 = math.ceil(v269 / 2) or v269;
    end;

    for i = 1, v269 do
        local v270 = p265.MinSize:Lerp(p265.MaxSize, math.random());
        local X = Position.X;
        local math_max_ret = math.max(Position.Y, v266.Position.Y + v270.Y * 0.6);
        flyingRock(v266, Vector3.new(X, math_max_ret, Position.Z), v270, spreadDir(v267, v268) * rnd({ p265.SpeedMin, p265.SpeedMax }), p265.SpinAmount or 10, (math.max((p265.Lifetime or 3) - 0.3, 0.5)));
        local _ = i;
    end;
end;

function v258.FlyingRocksPhysics(p271) -- Line: 898
    -- upvalues: cfOf (copy), surface (copy), LocalPlayer (copy), rnd (copy), flyingRock (copy)
    local v272 = surface(cfOf(p271.Origin).Position + Vector3.new(0, 1, 0), Vector3.new(0, -12, 0));

    if not v272 then
        return;
    end;

    local v273 = p271.Amount or 4;

    if LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode") then
        v273 = math.ceil(v273 / 2) or v273;
    end;

    for i = 1, v273 do
        local v274 = rnd({ 1, 3 }) * (p271.SizeMultiplier or 1);
        local v275 = math.random() * 3.141592653589793 * 2;
        local v276 = rnd({ 10, 30 }) * (p271.SpeedMultiplierX or 1);
        local v277 = v272.Position + Vector3.new(0, v274 * 0.6, 0);
        local Vector3_new_ret = Vector3.new(v274, v274, v274);
        local v278 = math.cos(v275) * v276;
        local v279 = rnd({ 10, 50 }) * (p271.SpeedMultiplierY or 1);
        local v280 = math.sin(v275) * v276;
        flyingRock(v272, v277, Vector3_new_ret, Vector3.new(v278, v279, v280), 6, (rnd({ 3, 4 })));
        local _ = i;
    end;
end;

function u2.GetCircularRocksProperties(p281, p282, p283, p284, p285, p286, p287, p288, p289, p290, p291, p292, p293, p294, p295) -- Line: 909
    -- upvalues: cfOf (copy), surface (copy), volumeSize (copy)
    if p294 then
        p294 = p294.IncludeDuplicate;
    end;

    local v296 = (p283[1] + p283[2]) / 2;
    local v297 = {
        hit = surface(cfOf(p282).Position + Vector3.new(0, 2, 0) + Vector3.new(0, 1, 0), (Vector3.new(0, -(p295 or 25 or 12), 0))),
        amount = p284
    };

    if p294 then
        v296 = v296 - (p284 - 1) / 2 or v296;
    end;

    v297.radius = v296;
    v297.size = volumeSize(p285, p286, p287, p294 and 47.40749999999999 or 30.099999999999998);
    v297.single = not p294;
    table.insert(p281, v297);
end;

function u2.GetCircularWallRocksProperties(p298, p299, p300, p301, p302, p303, p304) -- Line: 921
    -- upvalues: cfOf (copy), surface (copy), volumeSize (copy)
    local v305 = cfOf(p299);
    local v306 = {
        wall = true,
        hit = surface(v305.Position + v305.UpVector * 2, -v305.UpVector * 6),
        amount = p301,
        radius = (p300[1] + p300[2]) / 2,
        size = volumeSize(p302, p303, p304, 47.40749999999999)
    };
    table.insert(p298, v306);
end;

function u2.ApplyCircularRocksProperties(p307) -- Line: 932
    -- upvalues: wallRing (copy), groundRing (copy)
    for _, v in p307 do
        if v.wall then
            wallRing(v.hit, v.amount, v.radius, v.size);
        else
            groundRing(v.hit, v.amount, v.radius, v.size, v.single, true);
        end;
    end;

    table.clear(p307);
end;

function u2.GetFlyingRocksProperties(p308, p309, p310, p311, p312, p313, p314, p315, p316, p317, p318) -- Line: 943
    -- upvalues: cfOf (copy), surface (copy), LocalPlayer (copy), rnd (copy)
    local v319 = surface(cfOf(p309).Position + Vector3.new(0, 1, 0), Vector3.new(0, -12, 0));

    if not v319 then
        return;
    end;

    local v320 = type(p311) ~= "table" and { p311 or 20, p311 or 20 } or p311;
    local v321 = type(p312) ~= "table" and { p312 or 40, p312 or 40 } or p312;
    local v322 = type(p313) ~= "table" and { p313 or 20, p313 or 20 } or p313;
    local v323 = p310 or 4;

    if LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode") then
        v323 = math.ceil(v323 / 2) or v323;
    end;

    for i = 1, v323 do
        local v324 = rnd(p314, 1.5);
        local v325 = rnd(p315, 1.5);
        local v326 = rnd(p316, 1.5);
        local Vector3_new_ret = Vector3.new(v324, v325, v326);
        local v327 = {
            hit = v319,
            position = v319.Position + Vector3.new(0, Vector3_new_ret.Y * 0.6, 0),
            size = Vector3_new_ret
        };
        local v328 = rnd(v320) * (math.random(1, 2) == 1 and -1 or 1);
        local v329 = rnd(v321);
        local v330 = rnd(v322);
        local v331 = math.random(1, 2) == 1 and -1 or 1;
        v327.velocity = Vector3.new(v328, v329, v330 * v331);
        v327.spin = rnd(p317, 6);
        v327.life = p318 or 4;
        table.insert(p308, v327);
        local _ = i;
    end;
end;

function u2.ApplyFlyingRocksProperties(p332) -- Line: 961
    -- upvalues: flyingRock (copy)
    for _, v in p332 do
        flyingRock(v.hit, v.position, v.size, v.velocity, v.spin, v.life);
    end;

    table.clear(p332);
end;

function u2.GetTile() -- Line: 968
    return nil;
end;

function u2.DestroyTile() -- Line: 969
end;

local u333 = setmetatable({}, {
    __mode = "k"
});

function u2.CreateBind(u334, p335, u336) -- Line: 972
    -- upvalues: u333 (copy)
    local Configuration = Instance.new("Configuration");
    Configuration.Name = p335;
    local u337 = false;
    local u338 = {};

    local function finish(p339) -- Line: 977
        -- upvalues: u337 (ref), u338 (copy), u336 (copy), Configuration (copy)
        if u337 then
            return;
        end;

        u337 = true;

        for _, v in u338 do
            v:Disconnect();
        end;

        if u336 then
            task.spawn(u336);
        end;

        if not p339 and Configuration.Parent then
            Configuration:Destroy();
        end;
    end;

    u338[#u338 + 1] = Configuration.Destroying:Connect(function() -- Line: 984
        -- upvalues: u337 (ref), u338 (copy), u336 (copy)
        if u337 then
            return;
        end;

        u337 = true;

        for _, v in u338 do
            v:Disconnect();
        end;

        if u336 then
            task.spawn(u336);
        end;
    end);

    if typeof(u334) == "Instance" then
        u338[#u338 + 1] = u334.AncestryChanged:Connect(function() -- Line: 986
            -- upvalues: u334 (copy), finish (copy)
            if not u334:IsDescendantOf(workspace) then
                finish();
            end;
        end);
        u338[#u338 + 1] = u334.Destroying:Connect(function() -- Line: 989
            -- upvalues: u337 (ref), u338 (copy), u336 (copy)
            if u337 then
                return;
            end;

            u337 = true;

            for _, v in u338 do
                v:Disconnect();
            end;

            if u336 then
                task.spawn(u336);
            end;
        end);
        Configuration.Parent = u334;
    end;

    u333[Configuration] = finish;

    return Configuration;
end;

local function hasOverride(p340, p341) -- Line: 996
    while p340 and p340 ~= p341 do
        if p340:GetAttribute("OverrideInvisible") then
            return true;
        end;

        p340 = p340.Parent;
    end;

    return false;
end;

local function hideOne(p342, p343) -- Line: 1005
    if p342:GetAttribute("IE") ~= nil then
        return;
    end;

    local v344 = p342;
    local v345;

    while true do
        if not p342 or p342 == p343 then
            v345 = false;
            break;
        end;

        if p342:GetAttribute("OverrideInvisible") then
            v345 = true;
            break;
        end;

        p342 = p342.Parent;
    end;

    if v345 then
        return;
    end;

    if v344:IsA("BasePart") then
        if v344.Name == "HumanoidRootPart" then
            return;
        end;

        v344:SetAttribute("IE", v344.Transparency);
        v344.Transparency = 1;

        return;
    end;

    if v344:IsA("Decal") or v344:IsA("Texture") then
        v344:SetAttribute("IE", v344.Transparency);
        v344.Transparency = 1;

        return;
    end;

    if not (v344:IsA("ParticleEmitter") or (v344:IsA("Beam") or v344:IsA("Trail"))) then
        if v344:IsA("Highlight") or (v344:IsA("BillboardGui") or (v344:IsA("SurfaceGui") or (v344:IsA("PointLight") or v344:IsA("SpotLight")))) then
            v344:SetAttribute("IE", v344.Enabled);
            v344.Enabled = false;
        end;

        return;
    end;

    v344:SetAttribute("IE", v344.Transparency);
    v344.Transparency = NumberSequence.new(1);
end;

local function showOne(u346) -- Line: 1024
    local Attribute = u346:GetAttribute("IE");

    if Attribute == nil then
        return;
    end;

    u346:SetAttribute("IE", nil);

    if type(Attribute) == "number" or typeof(Attribute) == "NumberSequence" then
        pcall(function() -- Line: 1029
            -- upvalues: u346 (copy), Attribute (copy)
            u346.Transparency = Attribute;
        end);

        return;
    end;

    if type(Attribute) == "boolean" then
        pcall(function() -- Line: 1031
            -- upvalues: u346 (copy), Attribute (copy)
            u346.Enabled = Attribute;
        end);
    end;
end;

function u2.SetCharacterInvisible(u347) -- Line: 1035
    -- upvalues: hideOne (copy), u2 (copy), showOne (copy)
    local v348;

    if u347 == nil or typeof(u347) ~= "Instance" then
        v348 = false;
    else
        v348 = u347.Parent ~= nil;
    end;

    if not v348 then
        return nil;
    end;

    for _, descendant in u347:GetDescendants() do
        hideOne(descendant, u347);
    end;

    local u350 = u347.DescendantAdded:Connect(function(u349) -- Line: 1038
        -- upvalues: hideOne (ref), u347 (copy)
        task.defer(function() -- Line: 1039
            -- upvalues: u349 (copy), hideOne (ref), u347 (ref)
            if u349.Parent then
                hideOne(u349, u347);
            end;
        end);
    end);

    return u2.CreateBind(u347, "IE", function() -- Line: 1041
        -- upvalues: u350 (copy), u347 (copy), showOne (ref)
        u350:Disconnect();

        if u347.Parent then
            for _, descendant in u347:GetDescendants() do
                showOne(descendant);
            end;
        end;
    end);
end;

function u2.SetCharacterVisible(p351) -- Line: 1049
    -- upvalues: u2 (copy), showOne (copy)
    u2.DestroyBind(p351, "IE", true);

    if typeof(p351) == "Instance" then
        for _, descendant in p351:GetDescendants() do
            showOne(descendant);
        end;
    end;
end;

function u2.GetCharacterClone(p352) -- Line: 1056
    local v353;

    if p352 == nil or typeof(p352) ~= "Instance" then
        v353 = false;
    else
        v353 = p352.Parent ~= nil;
    end;

    if not v353 then
        return nil;
    end;

    local Archivable = p352.Archivable;
    p352.Archivable = true;
    local v354 = p352:Clone();
    p352.Archivable = Archivable;

    if not v354 then
        return nil;
    end;

    for _, descendant in v354:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") or (descendant:IsA("Highlight") or (descendant:IsA("Configuration") or (descendant:IsA("ForceField") or (descendant:IsA("BodyMover") or (descendant:IsA("Sound") or descendant:IsA("Constraint") and not descendant:IsA("WeldConstraint")))))) then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.Anchored = false;
            local Attribute = descendant:GetAttribute("IE");

            if type(Attribute) == "number" then
                descendant.Transparency = Attribute;
            end;

            descendant:SetAttribute("IE", nil);
        end;
    end;

    for _, child in v354:GetChildren() do
        if not (child:IsA("Accessory") or (child:IsA("Clothing") or (child:IsA("BodyColors") or (child:IsA("Humanoid") or (child:IsA("BasePart") or (child:IsA("ShirtGraphic") or (child:IsA("CharacterMesh") or (child:IsA("Model") or child:IsA("Folder"))))))))) then
            child:Destroy();
        end;
    end;

    local v355 = v354:FindFirstChildOfClass("Humanoid");

    if v355 then
        v355.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v355.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        v355.BreakJointsOnDeath = false;

        if not v355:FindFirstChildOfClass("Animator") then
            Instance.new("Animator").Parent = v355;
        end;
    end;

    v354.Name = p352.Name .. "Clone";

    return v354;
end;

function u2.MatchCharacter(p356, p357) -- Line: 1091
    local v358;

    if p356 == nil or typeof(p356) ~= "Instance" then
        v358 = false;
    else
        v358 = p356.Parent ~= nil;
    end;

    if not v358 and typeof(p356) ~= "Instance" or typeof(p357) ~= "Instance" then
        return;
    end;

    for _, child in p357:GetChildren() do
        if child:IsA("Accessory") or (child:IsA("Clothing") or (child:IsA("BodyColors") or (child:IsA("ShirtGraphic") or child:IsA("CharacterMesh")))) then
            child:Destroy();
        end;
    end;

    local u359 = p357:FindFirstChildOfClass("Humanoid");
    local Archivable = p356.Archivable;
    p356.Archivable = true;

    for _, child in p356:GetChildren() do
        if child:IsA("Clothing") or (child:IsA("BodyColors") or (child:IsA("ShirtGraphic") or child:IsA("CharacterMesh"))) then
            local success, result = pcall(function() -- Line: 1101
                -- upvalues: child (copy)
                return child:Clone();
            end);

            if success and result then
                result.Parent = p357;
            end;
        elseif child:IsA("Accessory") then
            local success, result = pcall(function() -- Line: 1104
                -- upvalues: child (copy)
                return child:Clone();
            end);

            if success and result then
                local Handle = result:FindFirstChild("Handle");

                if Handle then
                    Handle.Anchored = false;
                    Handle.CanCollide = false;
                    Handle.CanQuery = false;
                    Handle.CanTouch = false;
                    local Attribute = Handle:GetAttribute("IE");

                    if type(Attribute) == "number" then
                        Handle.Transparency = Attribute;
                    end;
                end;

                local v360;

                if Handle then
                    v360 = Handle:FindFirstChild("AccessoryWeld");
                else
                    v360 = Handle;
                end;

                local v361 = v360 and v360.Part1 and p357:FindFirstChild(v360.Part1.Name);

                if v361 then
                    result.Parent = p357;
                    v360.Part0 = Handle;
                    v360.Part1 = v361;
                    Handle.CFrame = v361.CFrame * v360.C1 * v360.C0:Inverse();
                elseif u359 then
                    pcall(function() -- Line: 1122
                        -- upvalues: u359 (copy), result (copy)
                        u359:AddAccessory(result);
                    end);
                else
                    result.Parent = p357;
                end;
            end;
        end;
    end;

    p356.Archivable = Archivable;
    local Head = p356:FindFirstChild("Head");
    local Head2 = p357:FindFirstChild("Head");

    if Head and Head2 then
        local v362 = Head:FindFirstChildOfClass("Decal");
        local v363 = Head2:FindFirstChildOfClass("Decal");

        if v362 then
            if v363 then
                v363.Texture = v362.Texture;
            else
                v362:Clone().Parent = Head2;
            end;
        end;

        local v364 = Head:FindFirstChildOfClass("SpecialMesh");
        local v365 = Head2:FindFirstChildOfClass("SpecialMesh");

        if v364 then
            if v365 then
                v365:Destroy();
            end;

            v364:Clone().Parent = Head2;
        end;
    end;

    for _, v in { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" } do
        local v366 = p356:FindFirstChild(v);
        local v367 = p357:FindFirstChild(v);

        if v366 and (v367 and (v366:IsA("BasePart") and v367:IsA("BasePart"))) then
            v367.Color = v366.Color;
        end;
    end;
end;

function u2.PushTargetCFrame() -- Line: 1149
end;

local function ragdolled(p368) -- Line: 1151
    return p368:FindFirstChild("Ragdoll") ~= nil and true or p368:GetAttribute("Ragdolled") == true;
end;

function u2.IsRagdolled(p369) -- Line: 1155
    return p369:FindFirstChild("Ragdoll") ~= nil and true or p369:GetAttribute("Ragdolled") == true;
end;

function u2.BindImpact(u370, p371, u372) -- Line: 1159
    -- upvalues: RaycastParams_new_ret (copy), u29 (copy)
    local v373 = p371 or {};
    local v374;

    if u370 == nil or typeof(u370) ~= "Instance" then
        v374 = false;
    else
        v374 = u370.Parent ~= nil;
    end;

    if not v374 then
        return;
    end;

    local u375 = v373.RayLength or 6.85;
    local Unit = (v373.Direction or Vector3.new(0, -1, 0)).Unit;
    local os_clock_ret = os.clock();
    local u376 = false;
    u29[function() -- Line: 1166
        -- upvalues: u370 (copy), os_clock_ret (copy), u376 (ref), Unit (copy), u375 (copy), RaycastParams_new_ret (ref), u372 (copy)
        local v377 = u370;
        local v378;

        if v377 == nil or typeof(v377) ~= "Instance" then
            v378 = false;
        else
            v378 = v377.Parent ~= nil;
        end;

        if not v378 then
            return false;
        end;

        local v379 = os.clock() - os_clock_ret;

        if v379 > 5 then
            return false;
        end;

        local v380 = u370;
        local v381 = v380:FindFirstChild("Ragdoll") ~= nil and true or v380:GetAttribute("Ragdolled") == true;

        if v381 then
            u376 = true;
        end;

        if not (v381 or not u376 and v379 <= 0.6) then
            return false;
        end;

        if not v381 then
            return true;
        end;

        local v382 = u370:FindFirstChild("HumanoidRootPart") or u370:FindFirstChild("Torso");

        if not v382 then
            return false;
        end;

        local v383 = workspace:Raycast(v382.Position, Unit * u375, RaycastParams_new_ret);

        if not v383 then
            return true;
        end;

        task.spawn(u372, v383);

        return false;
    end] = true;
end;

u2.Debris = require(Helpers:WaitForChild("Debris"));
u2.ParticleScheduler = require(Helpers:WaitForChild("ParticleScheduler"));
u2.PartCache = require(Helpers:WaitForChild("PartCache")).new(200);
u2.UniqueIdGenerator = require(Helpers:WaitForChild("UniqueIdGenerator"));
u2.Pool = require(Helpers:WaitForChild("VFXPool"));
u2.AttachInstance = require(Helpers:WaitForChild("AttachInstance")).Attach;
u2.UnattachInstance = require(Helpers:WaitForChild("AttachInstance")).Unattach;
u2.HighQualityAccessories = require(Helpers:WaitForChild("HighQualityAccessories"));
u2.AfterImage = require(Helpers:WaitForChild("AfterImage"));
u2.Sparks = require(Helpers:WaitForChild("Sparks"));
u2.Lightning = require(Helpers:WaitForChild("Lightning"));
u2.MeshEmit = require(Helpers:WaitForChild("MeshEmit"));
u2.BeamEmit = require(Helpers:WaitForChild("BeamEmit"));
u2.BeamLightning = require(Helpers:WaitForChild("BeamLightning"));
u2.BezierChargeEffect = require(Helpers:WaitForChild("BezierChargeEffect"));
u2.BezierCurve = require(Helpers:WaitForChild("Bezier"));
u2.SpringModule = require(Helpers:WaitForChild("Spring"));
u2.EditableMeshShader = require(Helpers:WaitForChild("EditableMeshShader"));
u2.Vermillion = require(Helpers:WaitForChild("Vermillion"));

for i, v in require(Helpers:WaitForChild("VFXService"))(u2, Assets, RaycastParams_new_ret, u3) do
    u2[i] = v;
end;

return u2;