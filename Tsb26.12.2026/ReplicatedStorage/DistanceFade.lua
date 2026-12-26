-- ModuleScript: DistanceFade
-- Path: ReplicatedStorage/DistanceFade

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local u2 = {
    DistanceOuter = 118,
    DistanceInner = 4,
    EffectRadius = 96,
    EffectRadiusMin = 0,
    Texture = "rbxassetid://106608742642683",
    TextureTransparency = 0,
    TextureTransparencyMin = 1,
    BackgroundTransparency = 1,
    BackgroundTransparencyMin = 1,
    ZOffset = 0,
    AlwaysOnTop = false,
    Brightness = 1,
    LightInfluence = 0,
    MaxDistance = 1000,
    PixelsPerStud = 100,
    TextureColor = Color3.fromRGB(255, 255, 255),
    BackgroundColor = Color3.fromRGB(255, 255, 255),
    TextureSize = Vector2.new(8, 8),
    TextureOffset = Vector2.new(0, 0),
    SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
};
local Players = game:GetService("Players");
local Vector3_new = Vector3.new;
local Vector2_new = Vector2.new;
local UDim2_new = UDim2.new;
local CFrame_new = CFrame.new;
local CFrame_Angles = CFrame.Angles;
local CFrame_fromMatrix = CFrame.fromMatrix;
local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
local NumberSequence_new = NumberSequence.new;
local Enum_NormalId = Enum.NormalId;
local math_clamp = math.clamp;
local _ = math.floor;
local math_abs = math.abs;
local math_min = math.min;
local math_max = math.max;
local math_rad = math.rad;
local math_cos = math.cos;
local math_sin = math.sin;
local Front = Enum_NormalId.Front;
local Back = Enum_NormalId.Back;
local Left = Enum_NormalId.Left;
local Right = Enum_NormalId.Right;
local Top = Enum_NormalId.Top;
local _ = Enum_NormalId.Bottom;
local u3 = CFrame_Angles(0, 0, 0);
local u4 = CFrame_Angles(0, 3.141592653589793, 0);
local u5 = CFrame_Angles(0, 1.5707963267948966, 0);
local u6 = CFrame_Angles(0, -1.5707963267948966, 0);
local u7 = CFrame_Angles(1.5707963267948966, 0, 0);
local u8 = CFrame_Angles(-1.5707963267948966, 0, 0);

local function setupFolder(p9) -- Line: 69
    if p9.WorkspaceFolder and p9.WorkspaceFolder.Parent then
        return;
    end;

    local DistanceFade_SurfaceParts = workspace:FindFirstChild("DistanceFade_SurfaceParts");

    if not DistanceFade_SurfaceParts then
        DistanceFade_SurfaceParts = Instance.new("Folder");
        DistanceFade_SurfaceParts.Name = "DistanceFade_SurfaceParts";
        DistanceFade_SurfaceParts.Parent = workspace;
    end;

    p9.WorkspaceFolder = DistanceFade_SurfaceParts;
end;

local function clampSettings(p10) -- Line: 80
    if p10.EffectRadiusMin > p10.EffectRadius then
        p10.EffectRadiusMin = p10.EffectRadius;
    end;

    if p10.DistanceInner > p10.DistanceOuter then
        p10.DistanceInner = p10.DistanceOuter;
    end;
end;

local function buildMerged(p11, p12) -- Line: 85
    local v13 = {};

    for i, v in p11 do
        v13[i] = v;
    end;

    for i, v in p12 do
        v13[i] = v;
    end;

    if v13.EffectRadiusMin > v13.EffectRadius then
        v13.EffectRadiusMin = v13.EffectRadius;
    end;

    if v13.DistanceInner > v13.DistanceOuter then
        v13.DistanceInner = v13.DistanceOuter;
    end;

    return v13;
end;

function u1.new() -- Line: 93
    -- upvalues: u1 (copy), u2 (copy)
    local v14 = setmetatable({
        WorkspaceFolder = nil,
        _lastPos = nil,
        _dirty = true,
        Settings = {},
        FaceSettings = {},
        TargetParts = {}
    }, u1);

    for i, v in u2 do
        v14.Settings[i] = v;
    end;

    local Settings = v14.Settings;

    if Settings.EffectRadiusMin > Settings.EffectRadius then
        Settings.EffectRadiusMin = Settings.EffectRadius;
    end;

    if Settings.DistanceInner > Settings.DistanceOuter then
        Settings.DistanceInner = Settings.DistanceOuter;
    end;

    if v14.WorkspaceFolder and v14.WorkspaceFolder.Parent then
        return v14;
    end;

    local DistanceFade_SurfaceParts = workspace:FindFirstChild("DistanceFade_SurfaceParts");

    if not DistanceFade_SurfaceParts then
        DistanceFade_SurfaceParts = Instance.new("Folder");
        DistanceFade_SurfaceParts.Name = "DistanceFade_SurfaceParts";
        DistanceFade_SurfaceParts.Parent = workspace;
    end;

    v14.WorkspaceFolder = DistanceFade_SurfaceParts;

    return v14;
end;

function u1.UpdateSettings(p15, p16) -- Line: 108
    -- upvalues: u2 (copy)
    if p16 == nil then
        for i, v in u2 do
            p15.Settings[i] = v;
        end;

        local Settings = p15.Settings;

        if Settings.EffectRadiusMin > Settings.EffectRadius then
            Settings.EffectRadiusMin = Settings.EffectRadius;
        end;

        if Settings.DistanceInner > Settings.DistanceOuter then
            Settings.DistanceInner = Settings.DistanceOuter;
        end;

        p15._dirty = true;

        return;
    end;

    local v17 = type(p16) == "table";
    assert(v17, "Expected table as parameter");

    for i in u2 do
        if p16[i] ~= nil then
            p15.Settings[i] = p16[i];
        end;
    end;

    local Settings = p15.Settings;

    if Settings.EffectRadiusMin > Settings.EffectRadius then
        Settings.EffectRadiusMin = Settings.EffectRadius;
    end;

    if Settings.DistanceInner > Settings.DistanceOuter then
        Settings.DistanceInner = Settings.DistanceOuter;
    end;

    p15._dirty = true;
end;

function u1.UpdateFaceSettings(p18, p19, p20, p21) -- Line: 123
    if not p18.FaceSettings[p19] then
        p18.FaceSettings[p19] = {};
    end;

    if not p18.FaceSettings[p19][p20] then
        p18.FaceSettings[p19][p20] = {};
    end;

    local v22 = p18.TargetParts[p19] and p18.TargetParts[p19][p20];

    if p21 == nil then
        p18.FaceSettings[p19][p20] = nil;

        if v22 then
            v22.MergedSettings = nil;
        end;

        p18._dirty = true;

        return;
    end;

    local v23 = type(p21) == "table";
    assert(v23, "Expected table as parameter");

    for i, v in p21 do
        p18.FaceSettings[p19][p20][i] = v;
    end;

    if v22 then
        local v24 = p18.FaceSettings[p19][p20];
        local v25 = {};

        for i, v in p18.Settings do
            v25[i] = v;
        end;

        for i, v in v24 do
            v25[i] = v;
        end;

        if v25.EffectRadiusMin > v25.EffectRadius then
            v25.EffectRadiusMin = v25.EffectRadius;
        end;

        if v25.DistanceInner > v25.DistanceOuter then
            v25.DistanceInner = v25.DistanceOuter;
        end;

        v22.MergedSettings = v25;
    end;

    p18._dirty = true;
end;

local function normalToOffsetRotation(p26, p27) -- Line: 139
    -- upvalues: Front (copy), Vector3_new (copy), u3 (copy), Back (copy), u4 (copy), Left (copy), u5 (copy), Right (copy), u6 (copy), Top (copy), u7 (copy), u8 (copy)
    local Size = p27.Size;

    if p26 == Front then
        return Vector3_new(0, 0, -Size.Z * 0.5), u3;
    end;

    if p26 == Back then
        return Vector3_new(0, 0, Size.Z * 0.5), u4;
    end;

    if p26 == Left then
        return Vector3_new(-Size.X * 0.5, 0, 0), u5;
    end;

    if p26 == Right then
        return Vector3_new(Size.X * 0.5, 0, 0), u6;
    end;

    if p26 == Top then
        return Vector3_new(0, Size.Y * 0.5, 0), u7;
    end;

    return Vector3_new(0, -Size.Y * 0.5, 0), u8;
end;

local function normalDirection(p28, p29) -- Line: 155
    -- upvalues: Front (copy), Back (copy), Left (copy), Right (copy), Top (copy)
    local CFrame2 = p29.CFrame;

    if p28 == Front then
        return CFrame2.LookVector;
    end;

    if p28 == Back then
        return -CFrame2.LookVector;
    end;

    if p28 == Left then
        return -CFrame2.RightVector;
    end;

    if p28 == Right then
        return CFrame2.RightVector;
    end;

    if p28 == Top then
        return CFrame2.UpVector;
    end;

    return -CFrame2.UpVector;
end;

local function faceHalfDims(p30, p31) -- Line: 166
    -- upvalues: Front (copy), Back (copy), Left (copy), Right (copy)
    if p30 == Front or p30 == Back then
        return p31.X * 0.5, p31.Y * 0.5;
    end;

    if p30 == Left or p30 == Right then
        return p31.Z * 0.5, p31.Y * 0.5;
    end;

    return p31.X * 0.5, p31.Z * 0.5;
end;

local function toNormalSpace(p32, p33, p34) -- Line: 175
    -- upvalues: Front (copy), Back (copy), Vector3_new (copy), Left (copy), Right (copy), Top (copy)
    local v35 = p32:PointToObjectSpace(p33);

    if p34 == Front then
        return v35;
    end;

    if p34 == Back then
        return Vector3_new(-v35.X, v35.Y, v35.Z);
    end;

    if p34 == Left then
        return Vector3_new(-v35.Z, v35.Y, v35.X);
    end;

    if p34 == Right then
        return Vector3_new(v35.Z, v35.Y, v35.X);
    end;

    if p34 == Top then
        return Vector3_new(v35.X, v35.Z, v35.Y);
    end;

    return Vector3_new(v35.X, -v35.Z, v35.Y);
end;

local u36 = {
    [1] = 45,
    [3] = 135,
    [7] = -45,
    [9] = -135
};
local u37 = {
    [2] = 90,
    [4] = 0,
    [6] = 180,
    [8] = -90
};
local u38 = { {
        OffsetX = 2,
        OffsetY = 2
    }, {
        OffsetX = 1,
        OffsetY = 2
    }, {
        OffsetX = 0,
        OffsetY = 2
    }, {
        OffsetX = 2,
        OffsetY = 1
    }, {
        OffsetX = 1,
        OffsetY = 1
    }, {
        OffsetX = 0,
        OffsetY = 1
    }, {
        OffsetX = 2,
        OffsetY = 0
    }, {
        OffsetX = 1,
        OffsetY = 0
    }, {
        OffsetX = 0,
        OffsetY = 0
    } };

local function newTile() -- Line: 204
    -- upvalues: Vector2_new (copy), UDim2_new (copy), u2 (copy)
    local Frame = Instance.new("Frame");
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "ScaleFrame";
    Frame2.BackgroundTransparency = 1;
    Frame2.ClipsDescendants = true;
    Frame2.AnchorPoint = Vector2_new(0.5, 0.5);
    Frame2.Position = UDim2_new(0.5, 0, 0.5, 0);
    Frame2.Size = UDim2_new(1, 0, 1, 0);
    Frame2.Parent = Frame;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.AnchorPoint = Vector2_new(0.5, 0.5);
    ImageLabel.Position = UDim2_new(0.5, 0, 0.5, 0);
    ImageLabel.Size = UDim2_new(9, 0, 9, 0);
    ImageLabel.ScaleType = Enum.ScaleType.Tile;
    ImageLabel.TileSize = UDim2_new(0.111, 0, 0.111, 0);
    ImageLabel.Image = u2.Texture;
    ImageLabel.ImageColor3 = u2.TextureColor;
    ImageLabel.BackgroundColor3 = u2.BackgroundColor;
    ImageLabel.Parent = Frame2;

    return Frame;
end;

local function createGrid(p39) -- Line: 230
    -- upvalues: newTile (copy), UDim2_new (copy)
    local v40 = 0;
    local v41 = {};

    for i = 1, 3 do
        local v42 = i;

        for i2 = 1, 3 do
            local v43 = newTile();
            v43.Size = UDim2_new(0.3333333333333333, 0, 0.3333333333333333, 0);
            v43.Position = UDim2_new((i2 - 1) * 0.3333333333333333, 0, (v42 - 1) * 0.3333333333333333, 0);
            v43.Parent = p39;
            v40 = v40 + 1;
            v41[v40] = v43;
            v43.Name = tostring(v40);
            local _ = i2;
        end;
    end;

    return v41;
end;

local function applyGradients(p44) -- Line: 247
    -- upvalues: u36 (copy), u37 (copy)
    for i = 1, #p44 do
        local v45 = u36[i] or u37[i];
        local v46;

        if v45 then
            local UIGradient = Instance.new("UIGradient");
            UIGradient.Rotation = v45;
            UIGradient.Parent = p44[i].ScaleFrame.ImageLabel;
            v46 = i;
        else
            v46 = i;
        end;
    end;
end;

local function setupSurface(p47, p48, p49) -- Line: 258
    -- upvalues: normalToOffsetRotation (copy), CFrame_new (copy), Front (copy), UDim2_new (copy), Vector2_new (copy), createGrid (copy), applyGradients (copy), Players (copy)
    local Settings = p49.Settings;
    local Part = Instance.new("Part");
    Part.Transparency = 1;
    Part.Size = Vector3.new(0, 0, 0);
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.Locked = true;
    local v50, v51 = normalToOffsetRotation(p48, p47);
    Part.CFrame = p47.CFrame * CFrame_new(v50) * v51;
    Part.Parent = p49.WorkspaceFolder;
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.ResetOnSpawn = false;
    SurfaceGui.ClipsDescendants = true;
    SurfaceGui.Adornee = Part;
    SurfaceGui.Face = Front;
    SurfaceGui.SizingMode = Settings.SizingMode;
    SurfaceGui.PixelsPerStud = Settings.PixelsPerStud;
    SurfaceGui.ZOffset = Settings.ZOffset;
    SurfaceGui.AlwaysOnTop = Settings.AlwaysOnTop;
    SurfaceGui.Brightness = Settings.Brightness;
    SurfaceGui.LightInfluence = Settings.LightInfluence;
    SurfaceGui.MaxDistance = Settings.MaxDistance;
    SurfaceGui.Enabled = false;
    local Frame = Instance.new("Frame");
    Frame.Name = "ScaleFrame";
    Frame.Size = UDim2_new(1, 0, 1, 0);
    Frame.AnchorPoint = Vector2_new(0.5, 0.5);
    Frame.Position = UDim2_new(0.5, 0, 0.5, 0);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = SurfaceGui;
    local v52 = createGrid(Frame);
    applyGradients(v52);
    SurfaceGui.Parent = Players.LocalPlayer.PlayerGui;

    return Part, SurfaceGui, v52, Frame;
end;

function u1.AddFace(p53, p54, p55) -- Line: 301
    -- upvalues: Front (copy), setupSurface (copy), normalToOffsetRotation (copy), CFrame_new (copy), Back (copy), Left (copy), Right (copy), Top (copy), u36 (copy), u37 (copy), u38 (copy), toNormalSpace (copy)
    local v56 = p55 or Front;

    if p53.TargetParts[p54] and p53.TargetParts[p54][v56] then
        return;
    end;

    if not (p53.WorkspaceFolder and p53.WorkspaceFolder.Parent) then
        local DistanceFade_SurfaceParts = workspace:FindFirstChild("DistanceFade_SurfaceParts");

        if not DistanceFade_SurfaceParts then
            DistanceFade_SurfaceParts = Instance.new("Folder");
            DistanceFade_SurfaceParts.Name = "DistanceFade_SurfaceParts";
            DistanceFade_SurfaceParts.Parent = workspace;
        end;

        p53.WorkspaceFolder = DistanceFade_SurfaceParts;
    end;

    local v57, v58, v59, v60 = setupSurface(p54, v56, p53);
    local v61, v62 = normalToOffsetRotation(v56, p54);
    local v63 = p54.CFrame * CFrame_new(v61) * v62;
    local CFrame2 = p54.CFrame;
    local v64;

    if v56 == Front then
        v64 = CFrame2.LookVector;
    elseif v56 == Back then
        v64 = -CFrame2.LookVector;
    elseif v56 == Left then
        v64 = -CFrame2.RightVector;
    elseif v56 == Right then
        v64 = CFrame2.RightVector;
    elseif v56 == Top then
        v64 = CFrame2.UpVector;
    else
        v64 = -CFrame2.UpVector;
    end;

    local Size = p54.Size;
    local v65, v66;

    if v56 == Front or v56 == Back then
        v65 = Size.X * 0.5;
        v66 = Size.Y * 0.5;
    elseif v56 == Left or v56 == Right then
        v65 = Size.Z * 0.5;
        v66 = Size.Y * 0.5;
    else
        v65 = Size.X * 0.5;
        v66 = Size.Z * 0.5;
    end;

    local Position = v63.Position;
    local RightVector = v63.RightVector;
    local UpVector = v63.UpVector;
    local v67 = {};

    for i = 1, #v59 do
        local v68 = v59[i];
        local ImageLabel = v68.ScaleFrame.ImageLabel;
        v67[i] = {
            Tile = v68,
            ImageLabel = ImageLabel,
            Gradient = ImageLabel:FindFirstChildOfClass("UIGradient"),
            Index = i,
            Name = v68.Name,
            IsCorner = u36[i] ~= nil,
            IsSide = u37[i] ~= nil,
            Mult = u38[i]
        };
        local _ = i;
    end;

    local v69 = {
        MergedSettings = nil,
        LastEnabled = false,
        SurfaceNormal = v56,
        SurfacePart = v57,
        SurfaceGui = v58,
        ScaleFrame = v60,
        TileMeta = v67,
        TargetPart = p54,
        TargetCF = p54.CFrame,
        NormalOffset = v61,
        Rotation = v62,
        TargetNormal = v64,
        BaseCFrame = v63,
        FacePos = Position,
        RightVec = RightVector,
        UpVec = UpVector,
        HalfWidth = v65,
        HalfHeight = v66,
        LeftWorld = Position - RightVector * v65,
        RightWorld = Position + RightVector * v65,
        TopWorld = Position + UpVector * v66,
        BotWorld = Position - UpVector * v66,
        GradCache = {}
    };
    v69.LeftLocal = toNormalSpace(v69.TargetCF, v69.LeftWorld, v56);
    v69.RightLocal = toNormalSpace(v69.TargetCF, v69.RightWorld, v56);
    v69.TopLocal = toNormalSpace(v69.TargetCF, v69.TopWorld, v56);
    v69.BotLocal = toNormalSpace(v69.TargetCF, v69.BotWorld, v56);

    if not p53.TargetParts[p54] then
        p53.TargetParts[p54] = {};
    end;

    p53.TargetParts[p54][v56] = v69;

    if p53.FaceSettings[p54] and p53.FaceSettings[p54][v56] then
        local v70 = p53.FaceSettings[p54][v56];
        local v71 = {};

        for i, v in p53.Settings do
            v71[i] = v;
        end;

        for i, v in v70 do
            v71[i] = v;
        end;

        if v71.EffectRadiusMin > v71.EffectRadius then
            v71.EffectRadiusMin = v71.EffectRadius;
        end;

        if v71.DistanceInner > v71.DistanceOuter then
            v71.DistanceInner = v71.DistanceOuter;
        end;

        v69.MergedSettings = v71;
    end;

    p53._dirty = true;
end;

function u1.RemoveFace(p72, p73, p74) -- Line: 374
    -- upvalues: Front (copy)
    local v75 = p74 or Front;

    if not p72.TargetParts[p73] then
        return;
    end;

    local v76 = p72.TargetParts[p73][v75];

    if not v76 then
        return;
    end;

    v76.SurfacePart:Destroy();
    v76.SurfaceGui:Destroy();
    p72.TargetParts[p73][v75] = nil;

    if next(p72.TargetParts[p73]) == nil then
        p72.TargetParts[p73] = nil;

        if p72.WorkspaceFolder and #p72.WorkspaceFolder:GetChildren() == 0 then
            p72.WorkspaceFolder:Destroy();
            p72.WorkspaceFolder = nil;
        end;
    end;

    p72._dirty = true;
end;

function u1.Clear(p77) -- Line: 392
    for _, v in p77.TargetParts do
        for _, v2 in v do
            v2.SurfacePart:Destroy();
            v2.SurfaceGui:Destroy();
        end;
    end;

    if p77.WorkspaceFolder and #p77.WorkspaceFolder:GetChildren() == 0 then
        p77.WorkspaceFolder:Destroy();
        p77.WorkspaceFolder = nil;
    end;

    table.clear(p77.TargetParts);
    p77._dirty = true;
end;

local u78 = {
    NumberSequenceKeypoint_new(0, 1),
    NumberSequenceKeypoint_new(0.444, 1),
    NumberSequenceKeypoint_new(0.466, 1),
    NumberSequenceKeypoint_new(0.555, 0),
    NumberSequenceKeypoint_new(1, 0)
};
local u79 = #u78;
local u80 = {
    NumberSequenceKeypoint_new(0, 1),
    NumberSequenceKeypoint_new(0.444, 1),
    NumberSequenceKeypoint_new(0.51, 1),
    NumberSequenceKeypoint_new(0.555, 0.2),
    NumberSequenceKeypoint_new(1, 0.2)
};
local u81 = #u80;
local u82 = {};

for _, v in { 45, 135, -45, -135, 90, 0, 180, -90 } do
    local v83 = math_rad(v);
    u82[v] = {
        c = math_cos(v83),
        s = math_sin(v83)
    };
end;

local function adjustGradOffset(p84, p85) -- Line: 436
    -- upvalues: u82 (copy), Vector2_new (copy)
    local v86 = u82[p84];
    local c = v86.c;
    local s = v86.s;
    local X = p85.X;
    local Y = p85.Y;

    return Vector2_new(X * c - Y * s, X * s + Y * c);
end;

local function toRange(p87, p88) -- Line: 443
    -- upvalues: math_abs (copy)
    local v89 = math_abs(p87) / p88 % 1;

    if p87 < 0 then
        v89 = -v89 or v89;
    end;

    return v89;
end;

local function updateTextureOffset(p90, p91, p92, p93) -- Line: 448
    -- upvalues: UDim2_new (copy), math_abs (copy)
    local v94 = math_abs(p90) / p92 % 1;

    if p90 < 0 then
        v94 = -v94 or v94;
    end;

    local v95 = math_abs(p91) / p93 % 1;

    if p91 < 0 then
        v95 = -v95 or v95;
    end;

    return UDim2_new(0.5 + v94 * p92, 0, 0.5 + v95 * p93, 0);
end;

local function updateSideGradient(p96, p97) -- Line: 455
    -- upvalues: math_abs (copy), u79 (copy), u78 (copy), NumberSequenceKeypoint_new (copy), math_clamp (copy), NumberSequence_new (copy), Vector2_new (copy), u82 (copy)
    local Gradient = p96.Gradient;
    local Position = p96.ImageLabel.Position;
    local Name = p96.Name;
    local Index = p96.Index;
    local Scale = Position.X.Scale;
    local Scale2 = Position.Y.Scale;
    local v98 = (Scale - 0.5) / 9 + ((Index == 2 or Index == 8) and 0 or -(Scale + 0.5) / 200);
    local v99 = (Scale2 - 0.5) / 9 + ((Index == 4 or Index == 6) and 0 or -(Scale2 + 0.5) / 200);

    if Index == 2 or Index == 4 then
        v99 = -v99;
    end;

    if Index == 6 or Index == 8 then
        v98 = -v98;
    end;

    if Index ~= 2 and Index ~= 8 then
        local v100 = v98;
        v98 = v99;
        v99 = v100;
    end;

    local v101 = p97.GradCache[Name];

    if v101 and (math_abs(v101[1] - v99) < 0.003 and math_abs(v101[2] - v98) < 0.003) then
        return;
    end;

    if v101 then
        v101[1] = v99;
        v101[2] = v98;
    else
        p97.GradCache[Name] = { v99, v98 };
    end;

    local table_create_ret = table.create(u79 + 2);
    local v102 = 0;

    for i = 1, u79 do
        local v103 = u78[i];
        v102 = v102 + 1;
        table_create_ret[v102] = NumberSequenceKeypoint_new(math_clamp(v103.Time + v99, 0, 1), v103.Value);
        local _ = i;
    end;

    if table_create_ret[1].Time > 0 then
        table.insert(table_create_ret, 1, NumberSequenceKeypoint_new(0, table_create_ret[1].Value));
        v102 = v102 + 1;
    end;

    if table_create_ret[v102].Time < 1 then
        local v104 = v102 + 1;
        table_create_ret[v104] = NumberSequenceKeypoint_new(1, table_create_ret[v104 - 1].Value);
    end;

    Gradient.Transparency = NumberSequence_new(table_create_ret);
    local Rotation = Gradient.Rotation;
    local v105 = Vector2_new(-v98 / 4, 0);
    local v106 = u82[Rotation];
    local c = v106.c;
    local s = v106.s;
    local X = v105.X;
    local Y = v105.Y;
    Gradient.Offset = Vector2_new(X * c - Y * s, X * s + Y * c);
end;

local function updateCornerGradient(p107, p108) -- Line: 510
    -- upvalues: math_abs (copy), u81 (copy), u80 (copy), NumberSequenceKeypoint_new (copy), math_clamp (copy), NumberSequence_new (copy), Vector2_new (copy), u82 (copy)
    local Gradient = p107.Gradient;
    local Position = p107.ImageLabel.Position;
    local Name = p107.Name;
    local Index = p107.Index;
    local Scale = Position.X.Scale;
    local Scale2 = Position.Y.Scale;
    local v109 = (Scale - 0.5) / 9 + -(Scale + 0.5) / 75;
    local v110 = (Scale2 - 0.5) / 9 + -(Scale2 + 0.5) / 75;

    if Index == 1 or Index == 7 then
        v109 = -v109;
    end;

    if Index == 1 or Index == 3 then
        v110 = -v110;
    end;

    local v111 = (v109 + v110) * 0.7071067811865475 + (Index == 1 and -0.015 or (Index == 3 and 0.0025 or (Index == 9 and 0.02 or (Index == 7 and 0.0025 or 0))));
    local v112 = p108.GradCache[Name];

    if v112 and math_abs(v112[1] - v111) < 0.003 then
        return;
    end;

    if v112 then
        v112[1] = v111;
    else
        p108.GradCache[Name] = { v111 };
    end;

    local table_create_ret = table.create(u81 + 2);
    local v113 = 0;

    for i = 1, u81 do
        local v114 = u80[i];
        v113 = v113 + 1;
        table_create_ret[v113] = NumberSequenceKeypoint_new(math_clamp(v114.Time + v111, 0, 1), v114.Value);
        local _ = i;
    end;

    if table_create_ret[1].Time > 0 then
        table.insert(table_create_ret, 1, NumberSequenceKeypoint_new(0, table_create_ret[1].Value));
        v113 = v113 + 1;
    end;

    if table_create_ret[v113].Time < 1 then
        v113 = v113 + 1;
        table_create_ret[v113] = NumberSequenceKeypoint_new(1, table_create_ret[v113 - 1].Value);
    end;

    if Index == 1 or Index == 3 then
        for i = 1, v113 do
            if table_create_ret[i].Time == 1 then
                local _ = i;

                for i2 = i + 1, v113 do
                    table_create_ret[i2] = nil;
                    local _ = i2;
                end;

                break;
            end;

            local _ = i;
        end;
    end;

    Gradient.Transparency = NumberSequence_new(table_create_ret);
    local Rotation = Gradient.Rotation;
    local v115 = Vector2_new(-v111 / 4, 0);
    local v116 = u82[Rotation];
    local c = v116.c;
    local s = v116.s;
    local X = v115.X;
    local Y = v115.Y;
    Gradient.Offset = Vector2_new(X * c - Y * s, X * s + Y * c);
end;

function u1.Step(p117, p118) -- Line: 577
    -- upvalues: Players (copy), math_clamp (copy), Vector3_new (copy), CFrame_fromMatrix (copy), toNormalSpace (copy), math_abs (copy), CFrame_new (copy), UDim2_new (copy), math_min (copy), math_max (copy), updateSideGradient (copy), updateCornerGradient (copy)
    if not p118 then
        local Character = Players.LocalPlayer.Character;

        if not Character then
            return;
        end;

        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

        if not HumanoidRootPart then
            return;
        end;

        p118 = HumanoidRootPart.Position;
    end;

    if not (p117._dirty or (not p117._lastPos or (p118 - p117._lastPos).Magnitude >= 0.01)) then
        return;
    end;

    p117._lastPos = p118;
    p117._dirty = false;
    local Settings = p117.Settings;

    for _, v in p117.TargetParts do
        for i, v2 in v do
            local v119 = v2.MergedSettings or Settings;
            local FacePos = v2.FacePos;
            local RightVec = v2.RightVec;
            local UpVec = v2.UpVec;
            local HalfWidth = v2.HalfWidth;
            local HalfHeight = v2.HalfHeight;
            local v120 = p118.X - FacePos.X;
            local v121 = p118.Y - FacePos.Y;
            local v122 = p118.Z - FacePos.Z;
            local X = RightVec.X;
            local Y = RightVec.Y;
            local Z = RightVec.Z;
            local X2 = UpVec.X;
            local Y2 = UpVec.Y;
            local Z2 = UpVec.Z;
            local v123 = v120 * X + v121 * Y + v122 * Z;
            local v124 = v120 * X2 + v121 * Y2 + v122 * Z2;
            local v125 = math_clamp(v123, -HalfWidth, HalfWidth);
            local v126 = math_clamp(v124, -HalfHeight, HalfHeight);
            local v127 = p118.X - (FacePos.X + X * v125 + X2 * v126);
            local v128 = p118.Y - (FacePos.Y + Y * v125 + Y2 * v126);
            local v129 = p118.Z - (FacePos.Z + Z * v125 + Z2 * v126);
            local v130 = (v127 * v127 + v128 * v128 + v129 * v129) ^ 0.5;
            local SurfaceGui = v2.SurfaceGui;
            local DistanceOuter = v119.DistanceOuter;

            if DistanceOuter <= v130 then
                if v2.LastEnabled then
                    SurfaceGui.Enabled = false;
                    v2.LastEnabled = false;
                end;
            else
                if not v2.LastEnabled then
                    SurfaceGui.Enabled = true;
                    v2.LastEnabled = true;
                end;

                local SurfacePart = v2.SurfacePart;
                SurfacePart.CFrame = CFrame_fromMatrix(Vector3_new(FacePos.X + X * v123 + X2 * v124, FacePos.Y + Y * v123 + Y2 * v124, FacePos.Z + Z * v123 + Z2 * v124), RightVec, UpVec);
                local TextureSize = v119.TextureSize;
                local X3 = TextureSize.X;
                local EffectRadius = v119.EffectRadius;
                local DistanceInner = v119.DistanceInner;
                local EffectRadiusMin = v119.EffectRadiusMin;
                local v131 = X3 * 2 / EffectRadius;
                local v132 = 1 / v131;
                local v133;

                if v130 < DistanceInner then
                    v133 = v132;
                else
                    v133 = v132 - math_clamp((v130 - DistanceInner) / (DistanceOuter - DistanceInner), 0, 1);
                end;

                local v134 = EffectRadius / v132;
                local v135 = (EffectRadiusMin + (EffectRadius - EffectRadiusMin) * v133 * v131) * 2;
                local Z3 = SurfacePart.Size.Z;
                SurfacePart.Size = Vector3_new(v135, v135, Z3);
                local TargetCF = v2.TargetCF;
                local LeftLocal = v2.LeftLocal;
                local RightLocal = v2.RightLocal;
                local TopLocal = v2.TopLocal;
                local BotLocal = v2.BotLocal;
                local v136 = v135 * 0.5;
                local v137 = v135 * 0.5;
                local Position = SurfacePart.Position;
                local v138 = toNormalSpace(TargetCF, Position - RightVec * v136, i);
                local v139 = toNormalSpace(TargetCF, Position + RightVec * v136, i);
                local v140 = toNormalSpace(TargetCF, Position + UpVec * v137, i);
                local v141 = toNormalSpace(TargetCF, Position - UpVec * v137, i);
                local v142 = 1 / v135;
                local v143 = v138.X >= LeftLocal.X and 1 or 1 - (LeftLocal.X - v138.X) * v142;
                local v144 = v139.X <= RightLocal.X and 1 or 1 - (v139.X - RightLocal.X) * v142;
                local v145 = v141.Y >= BotLocal.Y and 1 or 1 - (BotLocal.Y - v141.Y) * v142;
                local v146 = v140.Y <= TopLocal.Y and 1 or 1 - (v140.Y - TopLocal.Y) * v142;

                if v146 < 0 or (v145 < 0 or (v143 < 0 or v144 < 0)) then
                    if v2.LastEnabled then
                        SurfaceGui.Enabled = false;
                        v2.LastEnabled = false;
                    end;
                else
                    local v147 = 1 - (1 - v143 + (1 - v144));
                    local v148 = 1 - (1 - v146 + (1 - v145));
                    local v149 = v143 <= v144 and 1 or -1;
                    local v150 = v145 <= v146 and 1 or -1;
                    local v151 = v135 * v147;
                    local v152 = v135 * v148;
                    local v153;

                    if v144 < 1 and v143 < 1 then
                        local v154 = (v144 - v143) * 2;
                        local v155 = (v135 - v151) * 0.5 * v154;
                        local v156 = (v139.X + v138.X) * 0.5;
                        local v157 = (RightLocal.X + LeftLocal.X) * 0.5;
                        local v158 = math_abs(RightLocal.X - LeftLocal.X);
                        v153 = v155 - (v156 + v155 + v151 - (v157 + v158));
                        v149 = v154 / ((1 - (v144 + v143 - 1)) * 2);
                    else
                        v153 = (v135 - v151) * 0.5 * v149;
                    end;

                    local v159;

                    if v146 < 1 and v145 < 1 then
                        local v160 = (v146 - v145) * 2;
                        local v161 = (v135 - v152) * 0.5 * v160;
                        local v162 = (v140.Y + v141.Y) * 0.5;
                        local v163 = (TopLocal.Y + BotLocal.Y) * 0.5;
                        local v164 = math_abs(TopLocal.Y - BotLocal.Y);
                        v159 = v161 - (v162 + v161 + v152 - (v163 + v164));
                        v150 = v160 / ((1 - (v146 + v145 - 1)) * 2);
                    else
                        v159 = (v135 - v152) * 0.5 * v150;
                    end;

                    SurfacePart.CFrame = SurfacePart.CFrame * CFrame_new(v153, v159, 0);
                    SurfacePart.Size = Vector3_new(v151, v152, Z3);
                    local ScaleFrame = v2.ScaleFrame;
                    local v165 = 1 / v147;
                    local v166 = 1 / v148;
                    ScaleFrame.Size = UDim2_new(v165, 0, v166, 0);
                    ScaleFrame.Position = UDim2_new(0.5 - (1 - v165) * 0.5 * v149, 0, 0.5 - (1 - v166) * 0.5 * v150, 0);
                    local v167 = 1 - v132;
                    local v168 = math_min((1 - (v133 + v167)) / (0.8 - v167), 1) * (v132 > 1 and v132 and v132 or 1);
                    local v169 = v168 < 0 and 1 or v168;
                    local TextureTransparency = v119.TextureTransparency;
                    local BackgroundTransparency = v119.BackgroundTransparency;
                    local v170 = TextureTransparency + (v119.TextureTransparencyMin - TextureTransparency) * v169;
                    local v171 = BackgroundTransparency + (v119.BackgroundTransparencyMin - BackgroundTransparency) * v169;
                    local v172 = 1 / (v133 + (v132 - v133) * (EffectRadiusMin / EffectRadius));
                    local v173 = 1 / v172;
                    local Position2 = SurfacePart.Position;
                    local TargetNormal = v2.TargetNormal;
                    local v174 = toNormalSpace(TargetCF, Position2 - TargetNormal * Position2:Dot(TargetNormal), i);
                    local v175 = (v173 - 1) * 3 * v172;
                    local v176 = -(1 - v147) / 0.5 * v149;
                    local v177 = -(1 - v148) / 0.5 * v150;
                    local TextureOffset = v119.TextureOffset;
                    local v178 = -TextureOffset.X / X3 * v172;
                    local v179 = TextureSize.Y / X3;
                    local v180 = -TextureOffset.Y / X3 * v172;
                    local v181 = v134 * 0.5;
                    local v182 = v174.X / v181 * v172;
                    local v183 = v174.Y / v181 * v172;
                    local v184 = (v179 - 1) * v172;
                    local v185 = UDim2_new(math_max(0.111 * v172, 0.001), 0, math_max(0.111 * v172 * v179, 0.001), 0);
                    local v186 = (v173 - 1) * v172;
                    local v187 = v133 < 0.125;
                    local TileMeta = v2.TileMeta;
                    local v188 = v2;

                    for i2 = 1, #TileMeta do
                        local v189 = TileMeta[i2];
                        local ImageLabel = v189.ImageLabel;
                        ImageLabel.ImageTransparency = v170;
                        ImageLabel.BackgroundTransparency = v171;
                        local Mult = v189.Mult;
                        local v190 = v178 + v186 * Mult.OffsetX + v176 + v175 + v182;
                        local v191 = v180 + v186 * Mult.OffsetY + v177 + v175 + v183;
                        ImageLabel.TileSize = v185;

                        if i2 <= 3 then
                            v191 = v191 - v184;
                        elseif i2 >= 7 then
                            v191 = v191 + v184;
                        end;

                        local v192 = v172 * v179;
                        local v193 = math_abs(v190) / v172 % 1;

                        if v190 < 0 then
                            v193 = -v193 or v193;
                        end;

                        local v194 = math_abs(v191) / v192 % 1;

                        if v191 < 0 then
                            v194 = -v194 or v194;
                        end;

                        local v195 = UDim2_new(0.5 + v193 * v172, 0, 0.5 + v194 * v192, 0);
                        local Scale = v195.X.Scale;
                        local Scale2 = v195.Y.Scale;
                        local v196 = 0;
                        local v197 = 0;

                        if Scale > 4.5 then
                            v196 = Scale - 4.5;
                        elseif Scale < -3.5 then
                            v196 = Scale + 3.5;
                        end;

                        if Scale2 > 4.5 then
                            v197 = Scale2 - 4.5;
                        elseif Scale2 < -3.5 then
                            v197 = Scale2 + 3.5;
                        end;

                        local v198 = -v196;
                        local v199 = -v197;

                        if v197 < 0 then
                            if v187 then
                                v199 = -v197 or v172;
                            else
                                v199 = v172;
                            end;
                        end;

                        if v196 < 0 then
                            if v187 then
                                v198 = -v196 or v172;
                            else
                                v198 = v172;
                            end;
                        end;

                        ImageLabel.Position = UDim2_new(Scale + v198, 0, Scale2 + v199, 0);
                        local v200;

                        if v189.IsSide then
                            updateSideGradient(v189, v188);
                            v200 = i2;
                        elseif v189.IsCorner then
                            updateCornerGradient(v189, v188);
                            v200 = i2;
                        else
                            v200 = i2;
                        end;
                    end;
                end;
            end;
        end;
    end;
end;

return u1;