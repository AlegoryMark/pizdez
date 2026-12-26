-- ModuleScript: EffectRocks
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectRocks

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local EffectMath = require(script.Parent.EffectMath);
local CurveMath = require(script.Parent.CurveMath);
local Attributes = require(script.Parent.Runtime.Attributes);
local Highlight = require(script.Parent.Runtime.Highlight);
local RayFilter = require(script.Parent.Runtime.RayFilter);
local Flight = require(script.Parent.Runtime.Flight);
local Get = Attributes.Get;
local v1 = {};

local function eased(p2, p3) -- Line: 14
    -- upvalues: CurveMath (copy)
    return CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, p2, p3);
end;

local Color3_fromRGB_ret = Color3.fromRGB(110, 106, 100);
local CFrame_new_ret = CFrame.new(0, 10000000, 0);
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;
local u4 = { "TrailLifetime", "TrailWidth", "TrailColor", "TrailTransparency" };
v1.Name = "Rock Burst";
v1.Defaults = {
    EmitCount = 10,
    EmitDuration = 0,
    Rate = 20,
    MaxCount = 200,
    Lifetime = NumberRange.new(2, 3),
    MinSize = Vector3.new(0.6, 0.5, 0.6),
    MaxSize = Vector3.new(1.4, 1.1, 1.4),
    EndScale = 0,
    Size_Curve = CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, "Quint", "In"),
    Spin = NumberRange.new(180, 720),
    MinRadius = Vector3.new(0, 0, 0),
    MaxRadius = Vector3.new(1.5, 0, 1.5),
    Height = 0.5,
    Direction = Vector3.new(0, 1, 0),
    SpreadAngle = NumberRange.new(20, 60),
    Velocity = NumberRange.new(40, 65),
    Gravity = 150,
    Drag = 0,
    OnGround = true,
    Inherit = true,
    Collide = true,
    Bounciness = 0.35,
    Friction = 0.4,
    BreakAmount = NumberRange.new(3, 5),
    BreakChance = 1,
    BreakScale = NumberRange.new(0.25, 0.45),
    BreakVelocity = NumberRange.new(12, 24),
    BreakKeep = false,
    TrailLifetime = 0.25,
    TrailWidth = 0.6,
    TrailMatch = true,
    TrailColor = ColorSequence.new(Color3.fromRGB(235, 235, 235)),
    TrailTransparency = NumberRange.new(0.3, 1),
    Color = ColorSequence.new(Color3_fromRGB_ret),
    Material = Enum.Material.Slate,
    Transparency_Start = 0,
    Transparency_End = 0,
    Transparency_Curve = CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, "Quint", "In")
};
local Defaults = v1.Defaults;

local function number(p5, p6) -- Line: 75
    -- upvalues: EffectMath (copy), Get (copy), Defaults (copy)
    return EffectMath.Finite(Get(p5, p6), Defaults[p6]);
end;

local function range(p7, p8) -- Line: 78
    -- upvalues: Defaults (copy), Get (copy), EffectMath (copy)
    local v9 = Defaults[p8];

    if typeof(v9) == "number" then
        v9 = NumberRange.new(v9);
    end;

    local v10 = Get(p7, p8);

    if typeof(v10) == "number" then
        return NumberRange.new(EffectMath.Finite(v10, v9.Min));
    end;

    if typeof(v10) == "NumberRange" then
        return v10;
    end;

    return v9;
end;

local function vector(p11, p12) -- Line: 89
    -- upvalues: Get (copy), Defaults (copy)
    local v13 = Get(p11, p12);

    if typeof(v13) == "number" then
        return Vector3.new(v13, v13, v13);
    end;

    if typeof(v13) == "Vector3" then
        return v13;
    end;

    return Defaults[p12];
end;

local function flag(p14, p15) -- Line: 96
    -- upvalues: Get (copy), Defaults (copy)
    local v16 = Get(p14, p15);

    if typeof(v16) == "boolean" then
        return v16;
    end;

    return Defaults[p15];
end;

local function pick(p17, p18) -- Line: 103
    if p17.Min == p17.Max then
        return p17.Min;
    end;

    return p18:NextNumber(p17.Min, p17.Max);
end;

local function easer(p19, p20) -- Line: 109
    -- upvalues: EffectMath (copy), Get (copy), Defaults (copy)
    local v21 = p20 .. "_Curve";
    local v22 = EffectMath.Easer(Get(p19, v21), p19, p20, Defaults[v21]);
    local table_create_ret = table.create(65);

    for i = 0, 64 do
        table_create_ret[i + 1] = v22(i / 64);
        local _ = i;
    end;

    return function(p23) -- Line: 116
        -- upvalues: table_create_ret (copy)
        local v24 = math.clamp(p23, 0, 1) * 64;
        local math_floor_ret = math.floor(v24);

        if math_floor_ret >= 64 then
            return table_create_ret[65];
        end;

        local v25 = table_create_ret[math_floor_ret + 1];

        return v25 + (table_create_ret[math_floor_ret + 2] - v25) * (v24 - math_floor_ret);
    end;
end;

local function colorSteps(p26) -- Line: 126
    -- upvalues: EffectMath (copy)
    local table_create_ret = table.create(65);

    for i = 0, 64 do
        table_create_ret[i + 1] = EffectMath.ColorAt(p26, i / 64);
        local _ = i;
    end;

    return table_create_ret;
end;

local function steadyColor(p27) -- Line: 133
    if typeof(p27) == "Color3" then
        return p27;
    end;

    local Value = p27.Keypoints[1].Value;

    for _, v in p27.Keypoints do
        if v.Value ~= Value then
            return nil;
        end;
    end;

    return Value;
end;

local function trailAttributes(p28) -- Line: 146
    -- upvalues: u4 (copy), Get (copy)
    for _, v in u4 do
        if Get(p28, v) ~= nil then
            return true;
        end;
    end;

    return false;
end;

local function legacyRadius(p29, p30) -- Line: 155
    -- upvalues: Get (copy), EffectMath (copy)
    if p30 ~= "MinRadius" and p30 ~= "MaxRadius" then
        return nil;
    end;

    local v31 = Get(p29, "Radius");

    if typeof(v31) == "number" then
        v31 = NumberRange.new(EffectMath.Finite(v31, 0));
    end;

    if typeof(v31) ~= "NumberRange" then
        return nil;
    end;

    local v32;

    if p30 == "MinRadius" then
        v32 = v31.Min;
    else
        v32 = v31.Max;
    end;

    return Vector3.new(v32, 0, v32);
end;

v1.Fallback = legacyRadius;

local function radiusOf(p33, p34) -- Line: 170
    -- upvalues: Get (copy), legacyRadius (copy), Defaults (copy)
    local v35 = Get(p33, p34);

    if typeof(v35) == "Vector3" then
        return v35;
    end;

    if typeof(v35) == "number" then
        return Vector3.new(v35, 0, v35);
    end;

    return legacyRadius(p33, p34) or Defaults[p34];
end;

local function radiusLimits(p36) -- Line: 180
    -- upvalues: Get (copy), EffectMath (copy), Defaults (copy)
    local v37 = Get(p36, "MinRadius");

    if typeof(v37) ~= "Vector3" then
        if typeof(v37) == "number" then
            v37 = Vector3.new(v37, 0, v37);
        else
            local v38 = Get(p36, "Radius");

            if typeof(v38) == "number" then
                v38 = NumberRange.new(EffectMath.Finite(v38, 0));
            end;

            local v39;

            if typeof(v38) == "NumberRange" then
                local Min = v38.Min;
                v39 = Vector3.new(Min, 0, Min);
            else
                v39 = nil;
            end;

            v37 = v39 or Defaults.MinRadius;
        end;
    end;

    local v40 = Get(p36, "MaxRadius");

    if typeof(v40) ~= "Vector3" then
        if typeof(v40) == "number" then
            v40 = Vector3.new(v40, 0, v40);
        else
            local v41 = Get(p36, "Radius");

            if typeof(v41) == "number" then
                v41 = NumberRange.new(EffectMath.Finite(v41, 0));
            end;

            local v42;

            if typeof(v41) == "NumberRange" then
                local Max = v41.Max;
                v42 = Vector3.new(Max, 0, Max);
            else
                v42 = nil;
            end;

            v40 = v42 or Defaults.MaxRadius;
        end;
    end;

    return v37:Min(v40):Max(Vector3.new(0, 0, 0)), v37:Max(v40):Max(Vector3.new(0, 0, 0));
end;

v1.Radius = radiusLimits;

local function settings(p43) -- Line: 186
    -- upvalues: Get (copy), Defaults (copy), range (copy), radiusLimits (copy), EffectMath (copy), number (copy), easer (copy), u4 (copy), colorSteps (copy), Highlight (copy)
    local v44 = Get(p43, "Material");

    if typeof(v44) ~= "EnumItem" or v44.EnumType ~= Enum.Material then
        v44 = Defaults.Material;
    end;

    local v45 = Get(p43, "Color");

    if typeof(v45) ~= "ColorSequence" and typeof(v45) ~= "Color3" then
        v45 = Defaults.Color;
    end;

    local v46 = Get(p43, "TrailColor");

    if typeof(v46) == "Color3" then
        v46 = ColorSequence.new(v46);
    elseif typeof(v46) ~= "ColorSequence" then
        v46 = Defaults.TrailColor;
    end;

    local v47 = Get(p43, "MinSize");

    if typeof(v47) == "number" then
        v47 = Vector3.new(v47, v47, v47);
    elseif typeof(v47) ~= "Vector3" then
        v47 = Defaults.MinSize;
    end;

    local v48 = Get(p43, "MaxSize");

    if typeof(v48) == "number" then
        v48 = Vector3.new(v48, v48, v48);
    elseif typeof(v48) ~= "Vector3" then
        v48 = Defaults.MaxSize;
    end;

    local v49 = Get(p43, "Direction");

    if typeof(v49) == "number" then
        v49 = Vector3.new(v49, v49, v49);
    elseif typeof(v49) ~= "Vector3" then
        v49 = Defaults.Direction;
    end;

    local v50 = range(p43, "SpreadAngle");
    local v51 = range(p43, "TrailTransparency");
    local v52, v53 = radiusLimits(p43);
    local v54 = {};
    local v55 = EffectMath.Finite(Get(p43, "EmitCount"), Defaults.EmitCount);
    local math_floor_ret = math.floor(v55);
    v54.count = math.clamp(math_floor_ret, 0, 10000);
    local v56 = EffectMath.Finite(Get(p43, "Rate"), Defaults.Rate);
    v54.rate = math.clamp(v56, 0, 1000);
    v54.window = math.max(0, number(p43, "EmitDuration"));
    local v57 = EffectMath.Finite(Get(p43, "MaxCount"), Defaults.MaxCount);
    local math_floor_ret2 = math.floor(v57);
    v54.max = math.clamp(math_floor_ret2, 1, 5000);
    v54.lifetime = range(p43, "Lifetime");
    local math_min_ret = math.min(v47.X, v48.X);
    local math_min_ret2 = math.min(v47.Y, v48.Y);
    local math_min_ret3 = math.min(v47.Z, v48.Z);
    v54.minSize = Vector3.new(math_min_ret, math_min_ret2, math_min_ret3);
    local math_max_ret = math.max(v47.X, v48.X);
    local math_max_ret2 = math.max(v47.Y, v48.Y);
    local math_max_ret3 = math.max(v47.Z, v48.Z);
    v54.maxSize = Vector3.new(math_max_ret, math_max_ret2, math_max_ret3);
    v54.endScale = math.max(0, number(p43, "EndScale"));
    v54.sizeEase = easer(p43, "Size");
    v54.spin = range(p43, "Spin");
    v54.innerRadius = v52;
    v54.outerRadius = v53;
    v54.height = EffectMath.Finite(Get(p43, "Height"), Defaults.Height);
    v54.direction = v49.Magnitude <= 0.0001 and Vector3.new(0, 1, 0) or v49.Unit;
    v54.spreadLow = math.clamp(v50.Min, 0, 180);
    v54.spreadHigh = math.clamp(v50.Max, 0, 180);
    v54.velocity = range(p43, "Velocity");
    v54.gravity = EffectMath.Finite(Get(p43, "Gravity"), Defaults.Gravity);
    v54.drag = math.max(0, number(p43, "Drag"));
    local v58 = Get(p43, "OnGround");

    if typeof(v58) ~= "boolean" then
        v58 = Defaults.OnGround;
    end;

    v54.onGround = v58;
    local v59 = Get(p43, "Inherit");

    if typeof(v59) ~= "boolean" then
        v59 = Defaults.Inherit;
    end;

    v54.inherit = v59;
    local v60 = Get(p43, "Collide");

    if typeof(v60) ~= "boolean" then
        v60 = Defaults.Collide;
    end;

    v54.collide = v60;
    local v61 = EffectMath.Finite(Get(p43, "Bounciness"), Defaults.Bounciness);
    v54.bounce = math.clamp(v61, 0, 1);
    local v62 = EffectMath.Finite(Get(p43, "Friction"), Defaults.Friction);
    v54.friction = math.clamp(v62, 0, 1);
    v54.breakAmount = range(p43, "BreakAmount");
    local v63 = EffectMath.Finite(Get(p43, "BreakChance"), Defaults.BreakChance);
    v54.breakChance = math.clamp(v63, 0, 1);
    v54.breakScale = range(p43, "BreakScale");
    v54.breakVelocity = range(p43, "BreakVelocity");
    local v64 = Get(p43, "BreakKeep");

    if typeof(v64) ~= "boolean" then
        v64 = Defaults.BreakKeep;
    end;

    v54.breakKeep = v64;
    v54.trailLife = math.max(0, number(p43, "TrailLifetime"));
    v54.trailWidth = math.max(0, number(p43, "TrailWidth"));
    local v65 = Get(p43, "TrailMatch");

    if typeof(v65) ~= "boolean" then
        v65 = Defaults.TrailMatch;
    end;

    v54.trailMatch = v65;
    local v66 = false;

    for _, v in u4 do
        if Get(p43, v) ~= nil then
            v66 = true;
            break;
        end;
    end;

    v54.attributeTrail = v66;
    v54.trailColor = v46;
    v54.trailFade = NumberSequence.new(math.clamp(v51.Min, 0, 1), (math.clamp(v51.Max, 0, 1)));
    v54.colors = colorSteps(v45);
    local v67;

    if typeof(v45) == "Color3" then
        v67 = v45;
    else
        v67 = v45.Keypoints[1].Value;

        for _, v in v45.Keypoints do
            if v.Value ~= v67 then
                v67 = nil;
                break;
            end;
        end;
    end;

    v54.fixedColor = v67;
    v54.material = v44;
    v54.fadeStart = range(p43, "Transparency_Start");
    v54.fadeEnd = range(p43, "Transparency_End");
    v54.fadeEase = easer(p43, "Transparency");
    v54.highlight = Highlight.Read(p43);

    return v54;
end;

function v1.Duration(p68) -- Line: 252
    -- upvalues: range (copy), number (copy)
    local Max = range(p68, "Lifetime").Max;
    local math_max_ret = math.max(0.01, Max);
    local v69 = range(p68, "BreakAmount").Max > 0;
    local math_max_ret2 = math.max(0, number(p68, "EmitDuration"));

    return math.clamp(math_max_ret2 + math_max_ret * (v69 and 2 or 1), 0.01, 600);
end;

local function owner(p70) -- Line: 259
    local Parent = p70.Parent;

    while Parent and Parent ~= workspace do
        if Parent:IsA("Model") and Parent:FindFirstChildOfClass("Humanoid") then
            return Parent;
        end;

        Parent = Parent.Parent;
    end;

    return nil;
end;

local function rayParams(p71) -- Line: 270
    -- upvalues: RayFilter (copy), owner (copy), Get (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = RayFilter.Type(p71);
    RaycastParams_new_ret.FilterDescendantsInstances = RayFilter.List(p71, nil, { workspace:FindFirstChild("Live") or workspace.Terrain, workspace:FindFirstChild("Thrown") or workspace.Terrain, (owner(p71)) });
    RaycastParams_new_ret.IgnoreWater = Get(p71, "IgnoreWater") ~= false;
    RaycastParams_new_ret.RespectCanCollide = Get(p71, "IgnoreCanCollide") ~= true;
    local u72 = Get(p71, "RayCollisionGroup");

    if typeof(u72) == "string" and u72 ~= "" then
        pcall(function() -- Line: 278
            -- upvalues: RaycastParams_new_ret (copy), u72 (copy)
            RaycastParams_new_ret.CollisionGroup = u72;
        end);
    end;

    return RaycastParams_new_ret;
end;

v1.RayParams = rayParams;

local function groundLook(p73) -- Line: 286
    -- upvalues: Color3_fromRGB_ret (copy)
    local Instance2 = p73.Instance;

    if not Instance2:IsA("Terrain") then
        return Instance2.Transparency < 0.9 and {
            material = p73.Material,
            variant = Instance2.MaterialVariant,
            color = Instance2.Color
        } or nil;
    end;

    local success, result = pcall(Instance2.GetMaterialColor, Instance2, p73.Material);
    local v74 = {
        variant = "",
        material = p73.Material
    };

    if not success then
        result = Color3_fromRGB_ret;
    end;

    v74.color = result;

    return v74;
end;

local function surfaceFrame(p75) -- Line: 298
    local Normal = p75.Normal;
    local v76 = Normal:Cross(math.abs(Normal.Y) < 0.99 and Vector3.new(0, 1, 0) or Vector3.new(0, 0, 1));

    return CFrame.fromMatrix(p75.Position, v76.Unit, Normal);
end;

local function templateOf(p77) -- Line: 305
    local v78 = p77:FindFirstChildOfClass("Part");

    if v78 then
        return v78;
    end;

    for _, child in p77:GetChildren() do
        if child:IsA("BasePart") then
            return child;
        end;
    end;

    return nil;
end;

v1.Template = templateOf;

function v1.TrailSource(p79) -- Line: 318
    -- upvalues: templateOf (copy), u4 (copy), Get (copy)
    local v80 = templateOf(p79);

    if v80 and v80:FindFirstChildOfClass("Trail") then
        return "Template";
    end;

    local v81 = false;

    for _, v in u4 do
        if Get(p79, v) ~= nil then
            v81 = true;
            break;
        end;
    end;

    return v81 and "Attributes" or nil;
end;

local function drawsIt(p82) -- Line: 329
    return p82:IsA("DataModelMesh") or (p82:IsA("Decal") or p82:IsA("SurfaceAppearance"));
end;

local function addTrail(p83, p84) -- Line: 333
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "TrailA";
    Attachment.Parent = p83;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "TrailB";
    Attachment2.Parent = p83;
    local Trail = Instance.new("Trail");
    Trail.Name = "Trail";
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Lifetime = p84.trailLife;
    Trail.FaceCamera = true;
    Trail.Color = p84.trailColor;
    Trail.Transparency = p84.trailFade;
    Trail.WidthScale = NumberSequence.new(1, 0);
    Trail.Enabled = false;
    Trail.Parent = p83;
end;

local function keepTrail(p85, p86, p87) -- Line: 353
    local Attachment0 = p86.Attachment0;
    local Attachment1 = p86.Attachment1;

    if not (Attachment0 and (Attachment0.Parent == p85 and (Attachment1 and Attachment1.Parent == p85))) then
        local v88 = math.max(p85.Size.X, p85.Size.Y, p85.Size.Z) * p87.trailWidth * 0.5;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "TrailA";
        Attachment.Position = Vector3.new(-v88, 0, 0);
        Attachment.Parent = p85;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.Name = "TrailB";
        Attachment2.Position = Vector3.new(v88, 0, 0);
        Attachment2.Parent = p85;
        p86.Attachment0 = Attachment;
        p86.Attachment1 = Attachment2;
    end;

    p86.Enabled = false;
end;

local function prototype(p89, p90) -- Line: 371
    -- upvalues: CFrame_new_ret (copy), keepTrail (copy), addTrail (copy)
    local v91;

    if p89 then
        local Archivable = p89.Archivable;

        if not Archivable then
            p89.Archivable = true;
        end;

        v91 = p89:Clone();

        if not Archivable then
            p89.Archivable = false;
        end;
    else
        v91 = nil;
    end;

    if not v91 then
        v91 = Instance.new("Part");
        v91.Size = Vector3.new(1, 1, 1);
    end;

    local v92 = v91:FindFirstChildOfClass("Trail");
    local v93 = {};

    if v92 then
        v93[v92] = true;

        if v92.Attachment0 then
            v93[v92.Attachment0] = true;
        end;

        if v92.Attachment1 then
            v93[v92.Attachment1] = true;
        end;
    end;

    for _, descendant in v91:GetDescendants() do
        if not (descendant:IsA("DataModelMesh") or (descendant:IsA("Decal") or descendant:IsA("SurfaceAppearance")) or v93[descendant]) or descendant.Parent ~= v91 then
            descendant:Destroy();
        end;
    end;

    for _, v in v91:GetTags() do
        v91:RemoveTag(v);
    end;

    for i in v91:GetAttributes() do
        v91:SetAttribute(i, nil);
    end;

    v91.Anchored = true;
    v91.CanCollide = false;
    v91.CanTouch = false;
    v91.CanQuery = false;
    v91.CastShadow = true;
    v91.Massless = true;
    v91.Locked = true;
    v91.Name = "Rock";
    v91.Transparency = 1;
    v91.CFrame = CFrame_new_ret;

    if v92 then
        keepTrail(v91, v92, p90);

        return v91;
    end;

    if p90.attributeTrail and (p90.trailLife > 0 and p90.trailWidth > 0) then
        addTrail(v91, p90);
    end;

    return v91;
end;

local function newPiece(p94) -- Line: 420
    local v95 = p94.prototype:Clone();
    v95.Archivable = false;
    v95.Parent = p94.model;
    local v96 = v95:FindFirstChildOfClass("Trail");
    local v97 = {
        part = v95
    };
    local v98 = p94.fileMesh and v95:FindFirstChildWhichIsA("SpecialMesh");
    v97.mesh = v98;
    v97.trail = v96;
    local v99;

    if v96 then
        v99 = v96.Attachment0;
    else
        v99 = v96;
    end;

    v97.first = v99;

    if v96 then
        v96 = v96.Attachment1;
    end;

    v97.second = v96;
    v97.generation = p94.generation;

    return v97;
end;

local function setSize(p100, p101, p102) -- Line: 435
    -- upvalues: EffectMath (copy)
    local v103 = EffectMath.Size(p102);

    if p101.size == v103 then
        return;
    end;

    p101.size = v103;
    p101.part.Size = v103;

    if p101.mesh then
        p101.mesh.Scale = p100.meshScale * v103 / p100.baseSize;
    end;
end;

local function setTransparency(p104, p105) -- Line: 446
    if p104.transparency ~= p105 then
        p104.transparency = p105;
        p104.part.Transparency = p105;
    end;
end;

local function setColor(p106, p107) -- Line: 452
    if p106.color ~= p107 then
        p106.color = p107;
        p106.part.Color = p107;
    end;
end;

local function dress(p108, p109, p110) -- Line: 459
    local config = p108.config;
    local part = p109.part;
    p109.look = p110;

    if p110 then
        part.Material = p110.material;
        part.MaterialVariant = p110.variant;
        local color = p110.color;

        if p109.color ~= color then
            p109.color = color;
            p109.part.Color = color;
        end;
    else
        part.Material = config.material;
        part.MaterialVariant = p108.prototype.MaterialVariant;
        local v111 = config.fixedColor or config.colors[1];

        if p109.color ~= v111 then
            p109.color = v111;
            p109.part.Color = v111;
        end;
    end;

    local trail = p109.trail;

    if trail then
        trail.Enabled = false;
        local trailBase = p108.trailBase;

        if trailBase then
            local v112 = p109.size / p108.baseSize;
            p109.first.Position = trailBase[1] * v112;
            p109.second.Position = trailBase[2] * v112;
        else
            local v113 = math.max(p109.size.X, p109.size.Y, p109.size.Z) * config.trailWidth * 0.5;
            p109.first.Position = Vector3.new(-v113, 0, 0);
            p109.second.Position = Vector3.new(v113, 0, 0);
        end;

        if config.trailMatch then
            trail.Color = ColorSequence.new(p109.color);
        end;

        p109.trailPending = true;
    end;
end;

local function retire(p114, p115) -- Line: 491
    -- upvalues: CFrame_new_ret (copy)
    if p115.tweens then
        for _, v in p115.tweens do
            v:Cancel();
        end;

        p115.tweens = nil;
    end;

    p115.flying = nil;
    p115.landClock = nil;
    p115.bounced = nil;
    p115.part.Anchored = true;
    p115.waiting = false;
    p115.trailPending = false;

    if p115.trail then
        p115.trail.Enabled = false;
    end;

    if p115.generation ~= p114.generation or #p114.free >= p114.config.max then
        p115.part:Destroy();

        return;
    end;

    if p115.transparency ~= 1 then
        p115.transparency = 1;
        p115.part.Transparency = 1;
    end;

    p115.part.CFrame = CFrame_new_ret;
    table.insert(p114.free, p115);
end;

local function axesAround(p116) -- Line: 515
    local Unit = p116:Cross(math.abs(p116.Y) < 0.99 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;

    return Unit, p116:Cross(Unit);
end;

local function cone(p117, p118, p119, p120, p121, p122, p123) -- Line: 520
    local math_rad_ret = math.rad(p121);
    local math_cos_ret = math.cos(math_rad_ret);
    local math_rad_ret2 = math.rad(p122);
    local math_cos_ret2 = math.cos(math_rad_ret2);
    local v124 = p117:NextNumber(math.min(math_cos_ret, math_cos_ret2), (math.max(math_cos_ret, math_cos_ret2)));
    local math_max_ret = math.max(0, 1 - v124 * v124);
    local math_sqrt_ret = math.sqrt(math_max_ret);

    return p118 * v124 + (p119 * math.cos(p123) + p120 * math.sin(p123)) * math_sqrt_ret;
end;

local function reachOf(p125) -- Line: 527
    return math.max(0.05, (p125.X + p125.Y + p125.Z) / 6);
end;

local function place(p126, p127, p128, p129, p130, p131, p132, p133) -- Line: 531
    -- upvalues: EffectMath (copy), pick (copy), dress (copy)
    local config = p126.config;
    local random = p126.random;
    p127.size = nil;
    p127.size0 = EffectMath.Size(p128);
    local v134 = EffectMath.Size(p127.size0);

    if p127.size ~= v134 then
        p127.size = v134;
        p127.part.Size = v134;

        if p127.mesh then
            p127.mesh.Scale = p126.meshScale * v134 / p126.baseSize;
        end;
    end;

    local size0 = p127.size0;
    p127.reach = math.max(0.05, (size0.X + size0.Y + size0.Z) / 6);
    p127.position = p129;
    p127.velocity = p130;
    p127.rotation = CFrame.fromOrientation(random:NextNumber(-3.141592653589793, 3.141592653589793), random:NextNumber(-3.141592653589793, 3.141592653589793), random:NextNumber(-3.141592653589793, 3.141592653589793));
    local v135 = random:NextUnitVector();
    local spin = config.spin;
    local v136;

    if spin.Min == spin.Max then
        v136 = spin.Min;
    else
        v136 = random:NextNumber(spin.Min, spin.Max);
    end;

    p127.spin = v135 * math.rad(v136);
    local math_max_ret = math.max(0.01, pick(config.lifetime, random));
    p127.age = p133;
    p127.life = math_max_ret;
    local fadeStart = config.fadeStart;
    local v137;

    if fadeStart.Min == fadeStart.Max then
        v137 = fadeStart.Min;
    else
        v137 = random:NextNumber(fadeStart.Min, fadeStart.Max);
    end;

    local fadeEnd = config.fadeEnd;
    local v138;

    if fadeEnd.Min == fadeEnd.Max then
        v138 = fadeEnd.Min;
    else
        v138 = random:NextNumber(fadeEnd.Min, fadeEnd.Max);
    end;

    p127.fade0 = v137;
    p127.fade1 = v138;
    p127.landed = false;
    p127.resting = false;
    p127.chip = p132;
    p127.native = p126.native;
    p127.waiting = true;
    dress(p126, p127, p131);
    table.insert(p126.live, p127);
    table.insert(p126.fresh, p127);
end;

local function burstSpace(p139, p140) -- Line: 551
    local v141 = p139:VectorToWorldSpace(p140);
    local v142 = p139.RightVector - v141 * p139.RightVector:Dot(v141);

    if v142.Magnitude < 0.001 then
        v142 = p139.ZVector - v141 * p139.ZVector:Dot(v141);
    end;

    return CFrame.fromMatrix(p139.Position, v142.Unit, v141);
end;

v1.Space = burstSpace;

local function startReach(p143, p144, p145) -- Line: 561
    local v146 = (p144.X + p144.Z) * 0.5;
    local v147 = (p145.X + p145.Z) * 0.5;

    if v147 - v146 < 0.0001 then
        return p143:NextNumber();
    end;

    local v148 = p143:NextNumber(v146 * v146, v147 * v147);

    return (math.sqrt(v148) - v146) / (v147 - v146);
end;

local function sendRock(p149, p150, p151) -- Line: 569
    -- upvalues: retire (copy), groundLook (copy), cone (copy), newPiece (copy), place (copy)
    local config = p149.config;
    local random = p149.random;
    local live = p149.live;

    if #live >= config.max then
        retire(p149, table.remove(live, 1));
    end;

    local YVector = p150.YVector;
    local innerRadius = config.innerRadius;
    local outerRadius = config.outerRadius;
    local v152 = random:NextNumber(0, 6.283185307179586);
    local v153 = (innerRadius.X + innerRadius.Z) * 0.5;
    local v154 = (outerRadius.X + outerRadius.Z) * 0.5;
    local v155;

    if v154 - v153 < 0.0001 then
        v155 = random:NextNumber();
    else
        local v156 = random:NextNumber(v153 * v153, v154 * v154);
        v155 = (math.sqrt(v156) - v153) / (v154 - v153);
    end;

    local v157 = math.cos(v152) * (innerRadius.X + (outerRadius.X - innerRadius.X) * v155);
    local v158 = math.sin(v152) * (innerRadius.Z + (outerRadius.Z - innerRadius.Z) * v155);
    local v159 = random:NextNumber(config.minSize.X, config.maxSize.X);
    local v160 = random:NextNumber(config.minSize.Y, config.maxSize.Y);
    local Vector3_new_ret = Vector3.new(v159, v160, random:NextNumber(config.minSize.Z, config.maxSize.Z));
    local v161;

    if outerRadius.Y > 0 then
        v161 = random:NextNumber(innerRadius.Y, outerRadius.Y);

        if random:NextNumber() < 0.5 then
            v161 = -v161;
        end;
    else
        v161 = 0;
    end;

    local v162 = p150:VectorToWorldSpace((Vector3.new(v157, 0, v158)));
    local v163 = p150.Position + v162 + YVector * (config.height + v161);
    local v164 = nil;

    if config.onGround or config.inherit then
        local v165 = workspace:Raycast(p150.Position + v162 + YVector * 2, -YVector * 30, p149.params);

        if v165 then
            if config.onGround then
                local Position = v165.Position;
                local Normal = v165.Normal;
                local height = config.height;
                local math_max_ret = math.max(0.05, (Vector3_new_ret.X + Vector3_new_ret.Y + Vector3_new_ret.Z) / 6);
                v163 = Position + Normal * (math.max(height, math_max_ret) + math.abs(v161));
            end;

            if config.inherit then
                v164 = groundLook(v165);
            end;
        end;
    end;

    local v166;

    if math.abs(v157) + math.abs(v158) > 0.0001 then
        v166 = math.atan2(v158, v157);
    else
        v166 = random:NextNumber(0, 6.283185307179586);
    end;

    local v167 = cone(random, YVector, p150.XVector, p150.ZVector, config.spreadLow, config.spreadHigh, v166);
    local v168 = table.remove(p149.free) or newPiece(p149);
    local velocity = config.velocity;
    local v169;

    if velocity.Min == velocity.Max then
        v169 = velocity.Min;
    else
        v169 = random:NextNumber(velocity.Min, velocity.Max);
    end;

    place(p149, v168, Vector3_new_ret, v163, v167 * v169, v164, false, p151);
end;

local function sendChips(p170, p171, p172, p173) -- Line: 612
    -- upvalues: newPiece (copy), place (copy)
    local config = p170.config;
    local random = p170.random;
    local live = p170.live;
    local breakAmount = config.breakAmount;
    local v174;

    if breakAmount.Min == breakAmount.Max then
        v174 = breakAmount.Min;
    else
        v174 = random:NextNumber(breakAmount.Min, breakAmount.Max);
    end;

    local math_floor_ret = math.floor(v174 + 0.5);
    local Normal = p172.Normal;
    local v175 = p173 - Normal * (2 * p173:Dot(Normal));
    local v176;

    if v175.Magnitude > 0.0001 then
        v176 = v175.Unit;
    else
        v176 = Normal;
    end;

    local Unit = Normal:Cross(math.abs(Normal.Y) < 0.99 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
    local v177 = Normal:Cross(Unit);

    for i = 1, math_floor_ret do
        if #live >= config.max then
            return;
        end;

        local size0 = p171.size0;
        local breakScale = config.breakScale;
        local v178;

        if breakScale.Min == breakScale.Max then
            v178 = breakScale.Min;
        else
            v178 = random:NextNumber(breakScale.Min, breakScale.Max);
        end;

        local v179 = random:NextNumber(0.75, 1.25);
        local v180 = random:NextNumber(0.75, 1.25);
        local v181 = size0 * v178 * Vector3.new(v179, v180, random:NextNumber(0.75, 1.25));
        local v182 = random:NextNumber(0, 6.283185307179586);
        local v183 = random:NextNumber(0.25881904510252074, 0.9659258262890683);
        local math_max_ret = math.max(0, 1 - v183 * v183);
        local math_sqrt_ret = math.sqrt(math_max_ret);
        local Unit2 = (Normal * v183 + (Unit * math.cos(v182) + v177 * math.sin(v182)) * math_sqrt_ret + v176 * 0.6).Unit;
        local v184 = table.remove(p170.free) or newPiece(p170);
        local v185 = p172.Position + Normal * (math.max(0.05, (v181.X + v181.Y + v181.Z) / 6) + 0.05);
        local breakVelocity = config.breakVelocity;
        local v186;

        if breakVelocity.Min == breakVelocity.Max then
            v186 = breakVelocity.Min;
        else
            v186 = random:NextNumber(breakVelocity.Min, breakVelocity.Max);
        end;

        place(p170, v184, v181, v185, Unit2 * v186, p171.look, true, 0);
        local _ = i;
    end;
end;

local function turn(p187, p188) -- Line: 637
    local spin = p187.spin;
    local v189 = spin.Magnitude * p188;

    if v189 > 0.00001 then
        p187.rotation = CFrame.fromAxisAngle(spin.Unit, v189) * p187.rotation;
    end;
end;

local function settle(p190, p191) -- Line: 645
    -- upvalues: Flight (copy)
    local v192, v193 = Flight.LyingFlat(p190.rotation, p191.Normal);
    p190.resting = true;
    p190.velocity = Vector3.new(0, 0, 0);
    p190.spin = Vector3.new(0, 0, 0);
    p190.axis = v193;
    p190.ground = p191.Position;
    p190.normal = p191.Normal;
    p190.tipFrom = p190.rotation;
    p190.tipTo = v192;
    p190.tip = 0;
end;

local function rest(p194, p195) -- Line: 658
    -- upvalues: Flight (copy)
    if p194.tip < 1 then
        p194.tip = math.min(1, p194.tip + p195 / 0.12);
        p194.rotation = p194.tipFrom:Lerp(p194.tipTo, p194.tip);
    end;

    p194.position = p194.ground + p194.normal * Flight.HalfAlong(p194.size, p194.axis);
end;

local function bounce(p196, p197, p198, p199, p200, p201) -- Line: 666
    -- upvalues: Flight (copy)
    local Normal = p198.Normal;
    local v202 = p199 - Normal * p200;
    local v203 = -p200 * p196.bounce;

    if v203 > 3 then
        p197.spin = p197.spin * 0.5 + Normal:Cross(v202) / p197.reach * 0.5;

        return v202 * (1 - p196.friction * 0.5) + Normal * v203;
    end;

    local Magnitude = v202.Magnitude;
    local v204 = Magnitude - p196.friction * math.max(p196.gravity, 30) * p201;
    local math_max_ret = math.max(0, v204);

    if math_max_ret >= 3 or Normal.Y <= 0.5 then
        if Magnitude < 1e-6 then
            return Vector3.new(0, 0, 0);
        end;

        local v205 = v202 * (math_max_ret / Magnitude);
        p197.spin = Normal:Cross(v205) / p197.reach;

        return v205;
    end;

    local v206, v207 = Flight.LyingFlat(p197.rotation, p198.Normal);
    p197.resting = true;
    p197.velocity = Vector3.new(0, 0, 0);
    p197.spin = Vector3.new(0, 0, 0);
    p197.axis = v207;
    p197.ground = p198.Position;
    p197.normal = p198.Normal;
    p197.tipFrom = p197.rotation;
    p197.tipTo = v206;
    p197.tip = 0;

    return Vector3.new(0, 0, 0);
end;

local function impact(p208, p209, p210, p211, p212) -- Line: 688
    -- upvalues: sendChips (copy)
    local config = p208.config;
    p210.landed = true;

    if p210.chip then
        return false;
    end;

    local EmitOnImpact = p209.source:FindFirstChild("EmitOnImpact");

    if EmitOnImpact and (EmitOnImpact:IsA("Folder") and p209.PlayFolder) then
        local PlayFolder = p209.PlayFolder;
        local Normal = p211.Normal;
        local v213 = Normal:Cross(math.abs(Normal.Y) < 0.99 and Vector3.new(0, 1, 0) or Vector3.new(0, 0, 1));
        local CFrame_fromMatrix_ret = CFrame.fromMatrix(p211.Position, v213.Unit, Normal);
        pcall(PlayFolder, EmitOnImpact, CFrame_fromMatrix_ret, Vector3.new(1, 1, 1), nil);
    end;

    if config.breakAmount.Max <= 0 or -p212:Dot(p211.Normal) < 6 then
        return false;
    end;

    if p208.random:NextNumber() >= config.breakChance then
        return false;
    end;

    sendChips(p208, p210, p211, p212);

    return not config.breakKeep;
end;

local function fly(p214, p215, p216, p217) -- Line: 708
    -- upvalues: impact (copy), bounce (copy)
    local config = p214.config;
    local v218 = p216.velocity - Vector3.new(0, 1, 0) * (config.gravity * p217);

    if config.drag > 0 then
        v218 = v218 * math.exp(-config.drag * p217);
    end;

    local v219 = v218 * p217;
    local v220 = nil;

    if config.collide then
        local Magnitude = v219.Magnitude;

        if Magnitude > 1e-6 then
            v220 = workspace:Raycast(p216.position, v219 * ((Magnitude + p216.reach) / Magnitude), p214.params);
        end;

        if not (v220 or (not p216.landed or v218.Y > 0)) then
            v220 = workspace:Raycast(p216.position + v219, Vector3.new(-0, -1, -0) * (p216.reach + 0.2), p214.params);
        end;
    end;

    if not v220 then
        p216.position = p216.position + v219;
        p216.velocity = v218;
        local spin = p216.spin;
        local v221 = spin.Magnitude * p217;

        if v221 > 0.00001 then
            p216.rotation = CFrame.fromAxisAngle(spin.Unit, v221) * p216.rotation;
        end;

        return true;
    end;

    local v222 = v218:Dot(v220.Normal);
    p216.position = v220.Position + v220.Normal * p216.reach;

    if v222 < 0 then
        if not p216.landed and impact(p214, p215, p216, v220, v218) then
            return false;
        end;

        v218 = bounce(config, p216, v220, v218, v222, p217);
    end;

    p216.velocity = v218;
    local spin = p216.spin;
    local v223 = spin.Magnitude * p217;

    if v223 > 0.00001 then
        p216.rotation = CFrame.fromAxisAngle(spin.Unit, v223) * p216.rotation;
    end;

    return true;
end;

local function draw(p224, p225, p226) -- Line: 744
    -- upvalues: EffectMath (copy)
    local config = p224.config;
    local v227 = 1 + (config.endScale - 1) * config.sizeEase(p226);
    local v228 = p225.size0 * math.max(0, v227);
    local v229 = EffectMath.Size(v228);

    if p225.size ~= v229 then
        p225.size = v229;
        p225.part.Size = v229;

        if p225.mesh then
            p225.mesh.Scale = p224.meshScale * v229 / p224.baseSize;
        end;
    end;

    local fade0 = p225.fade0;

    if p225.fade1 ~= p225.fade0 then
        fade0 = fade0 + (p225.fade1 - p225.fade0) * config.fadeEase(p226);
    end;

    local math_clamp_ret = math.clamp(fade0, 0, 1);

    if p225.transparency ~= math_clamp_ret then
        p225.transparency = math_clamp_ret;
        p225.part.Transparency = math_clamp_ret;
    end;

    if not (p225.look or config.fixedColor) then
        local colors = config.colors;
        local v230 = math.clamp(p226, 0, 1) * 64 + 0.5;
        local v231 = colors[math.floor(v230) + 1];

        if p225.color ~= v231 then
            p225.color = v231;
            p225.part.Color = v231;
        end;
    end;
end;

local function styleOf(p232) -- Line: 758
    local success, result = pcall(p232, 0.5);
    local v233 = (not success or type(result) ~= "number") and 0.5 or result;

    if v233 < 0.1 then
        return Enum.EasingStyle.Quint, Enum.EasingDirection.In;
    end;

    if v233 < 0.3 then
        return Enum.EasingStyle.Quad, Enum.EasingDirection.In;
    end;

    if v233 < 0.7 then
        return Enum.EasingStyle.Linear, Enum.EasingDirection.In;
    end;

    if v233 < 0.9 then
        return Enum.EasingStyle.Quad, Enum.EasingDirection.Out;
    end;

    return Enum.EasingStyle.Quint, Enum.EasingDirection.Out;
end;

local function plan(p234, p235, p236) -- Line: 773
    local config = p234.config;
    p235.landClock = nil;

    if not config.collide then
        return;
    end;

    local gravity = config.gravity;
    local position = p235.position;
    local velocity = p235.velocity;
    local reach = p235.reach;

    local function timeTo(p237) -- Line: 782
        -- upvalues: velocity (copy), gravity (copy), position (copy)
        local v238 = velocity.Y * velocity.Y + 2 * gravity * (position.Y - p237);

        if v238 < 0 then
            return nil;
        end;

        return (velocity.Y + math.sqrt(v238)) / gravity;
    end;

    local v239 = workspace:Raycast(position + Vector3.new(0, 2, 0), Vector3.new(-0, -300, -0), p234.params);

    if not v239 then
        return;
    end;

    local v240 = velocity.Y * velocity.Y + 2 * gravity * (position.Y - (v239.Position.Y + reach));
    local v241;

    if v240 < 0 then
        v241 = nil;
    else
        v241 = (velocity.Y + math.sqrt(v240)) / gravity;
    end;

    if not v241 then
        return;
    end;

    local v242 = position + Vector3.new(velocity.X, 0, velocity.Z) * v241;
    local v243 = math.max(position.Y, v239.Position.Y) + math.max(velocity.Y, 0) ^ 2 / (2 * gravity) + 3;
    local v244 = workspace:Raycast(Vector3.new(v242.X, v243, v242.Z), Vector3.new(-0, -1, -0) * (v243 - v239.Position.Y + 60), p234.params);

    if v244 then
        local v245 = velocity.Y * velocity.Y + 2 * gravity * (position.Y - (v244.Position.Y + reach));
        local v246;

        if v245 < 0 then
            v246 = nil;
        else
            v246 = (velocity.Y + math.sqrt(v245)) / gravity;
        end;

        v241 = v246 or v241;
    else
        v244 = v239;
    end;

    p235.landHit = v244;
    p235.landVelocity = Vector3.new(velocity.X, velocity.Y - gravity * v241, velocity.Z);
    p235.landClock = p236 + v241 / p235.scale;
end;

local function launch(p247, p248) -- Line: 810
    -- upvalues: plan (copy), styleOf (copy), EffectMath (copy), TweenService (copy)
    local config = p247.config;
    local part = p248.part;
    local os_clock_ret = os.clock();
    local math_max_ret = math.max(0.05, p248.life - p248.age);
    local math_sqrt_ret = math.sqrt(workspace.Gravity / config.gravity);

    if config.drag > 0 then
        local v249 = -config.drag * math.max(p248.velocity.Y, 0) / config.gravity;
        local math_exp_ret = math.exp(v249);
        p248.velocity = Vector3.new(p248.velocity.X * math_exp_ret, p248.velocity.Y, p248.velocity.Z * math_exp_ret);
    end;

    p248.flying = true;
    p248.scale = math_sqrt_ret;
    p248.endClock = os_clock_ret + math_max_ret;
    part.Anchored = false;
    part.AssemblyLinearVelocity = p248.velocity * math_sqrt_ret;
    part.AssemblyAngularVelocity = p248.spin * math_sqrt_ret;
    plan(p247, p248, os_clock_ret);

    if p247.styleFor ~= config then
        p247.styleFor = config;
        p247.sizeStyle = table.pack(styleOf(config.sizeEase));
        p247.fadeStyle = table.pack(styleOf(config.fadeEase));
    end;

    local v250 = {};

    if config.endScale ~= 1 then
        local v251 = EffectMath.Size(p248.size0 * math.max(config.endScale, 0.001));
        local TweenInfo_new_ret = TweenInfo.new(math_max_ret, p247.sizeStyle[1], p247.sizeStyle[2]);
        table.insert(v250, TweenService:Create(part, TweenInfo_new_ret, {
            Size = v251
        }));

        if p248.mesh then
            table.insert(v250, TweenService:Create(p248.mesh, TweenInfo_new_ret, {
                Scale = p247.meshScale * v251 / p247.baseSize
            }));
        end;
    end;

    if p248.fade1 ~= p248.fade0 then
        local TweenInfo_new_ret = TweenInfo.new(math_max_ret, p247.fadeStyle[1], p247.fadeStyle[2]);
        local v252 = {
            Transparency = math.clamp(p248.fade1, 0, 1)
        };
        table.insert(v250, TweenService:Create(part, TweenInfo_new_ret, v252));
    end;

    for _, v in v250 do
        v:Play();
    end;

    p248.tweens = v250;
end;

local function land(p253, p254, p255, p256) -- Line: 847
    -- upvalues: impact (copy)
    local config = p253.config;
    local part = p255.part;
    local landHit = p255.landHit;
    local landVelocity = p255.landVelocity;
    p255.landClock = nil;

    if not p255.landed and impact(p253, p254, p255, landHit, landVelocity) then
        return true;
    end;

    p255.landed = true;
    part.Anchored = true;
    local Size = part.Size;
    part.CFrame = CFrame.new(part.Position.X, landHit.Position.Y + math.max(0.05, (Size.X + Size.Y + Size.Z) / 6), part.Position.Z) * part.CFrame.Rotation;
    local v257 = -landVelocity.Y * config.bounce;

    if not p255.bounced and v257 > 6 then
        p255.bounced = true;
        local v258 = Vector3.new(landVelocity.X, 0, landVelocity.Z) * (1 - config.friction * 0.5);
        p255.landVelocity = Vector3.new(v258.X, -v257, v258.Z);
        p255.landClock = p256 + 2 * v257 / config.gravity / p255.scale;
        part.Anchored = false;
        part.AssemblyLinearVelocity = (v258 + Vector3.new(0, 1, 0) * v257) * p255.scale;
        part.AssemblyAngularVelocity = p255.spin * 0.5 * p255.scale;
    end;

    return false;
end;

local function emitting(p259, p260) -- Line: 871
    if p259.stopEmission or not p259.source.Parent then
        return false;
    end;

    return p259.continuous and true or (not p260.started or p260.clock < p260.config.window);
end;

local function refresh(p261, p262) -- Line: 882
    -- upvalues: templateOf (copy), settings (copy), RunService (copy), rayParams (copy), prototype (copy), Highlight (copy)
    local v263 = templateOf(p262.source);
    p261.config = settings(p262.source);
    local v264 = RunService:IsRunning() and p261.config.gravity > 1;
    p261.native = v264;
    p261.params = rayParams(p262.source);
    p261.generation = p261.generation + 1;

    if p261.prototype then
        p261.prototype:Destroy();
    end;

    p261.prototype = prototype(v263, p261.config);
    local v265 = p261.prototype:FindFirstChildWhichIsA("SpecialMesh");
    local v266;

    if v265 == nil then
        v266 = false;
    else
        v266 = v265.MeshType == Enum.MeshType.FileMesh;
    end;

    p261.fileMesh = v266;
    local v267 = v265 and v265.Scale or Vector3.new(1, 1, 1);
    p261.baseSize = p261.prototype.Size;
    p261.meshScale = v267;
    local v268 = v263 and v263:FindFirstChildOfClass("Trail") and p261.prototype:FindFirstChildOfClass("Trail");
    p261.trailBase = v268 and { v268.Attachment0.Position, v268.Attachment1.Position } or nil;

    for _, v in p261.free do
        v.part:Destroy();
    end;

    table.clear(p261.free);

    if p261.highlight then
        p261.highlight:Destroy();
    end;

    p261.highlight = Highlight.Add(p261.model, p261.config.highlight, v263);
end;

function v1.Create(p269) -- Line: 907
    -- upvalues: refresh (copy)
    p269.managed = true;
    local Model = Instance.new("Model");
    Model.Name = "RockBurst";
    Model.Archivable = false;
    local v270 = {
        clock = 0,
        generation = 0,
        model = Model,
        live = {},
        free = {},
        fresh = {},
        parts = {},
        frames = {},
        random = Random.new(math.floor(p269.seed * 1000000) + 23)
    };
    p269.holder = Model;
    p269.rocks = v270;
    refresh(v270, p269);
    Model.Parent = p269.folder;
end;

function v1.Update(p271, p272, p273) -- Line: 927
    -- upvalues: refresh (copy), retire (copy), land (copy), draw (copy), rest (copy), fly (copy), Flight (copy), burstSpace (copy), EffectMath (copy), sendRock (copy), FireCFrameChanged (copy), launch (copy)
    local rocks = p271.rocks;

    if not rocks then
        return;
    end;

    if p273 then
        refresh(rocks, p271);
    end;

    rocks.clock = rocks.clock + p272;
    local config = rocks.config;
    local live = rocks.live;
    local parts = rocks.parts;
    local frames = rocks.frames;
    local math_ceil_ret = math.ceil(p272 / 0.03333333333333333);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v274 = p272 / math_max_ret;
    local os_clock_ret = os.clock();
    local v275 = 0;

    for i = #live, 1, -1 do
        local v276 = live[i];
        local v277;

        if v276.flying then
            if v276.endClock <= os_clock_ret or not v276.part.Parent then
                table.remove(live, i);
                retire(rocks, v276);
                v277 = i;
            elseif v276.landClock and (v276.landClock <= os_clock_ret and land(rocks, p271, v276, os_clock_ret)) then
                table.remove(live, i);
                retire(rocks, v276);
                v277 = i;
            else
                v277 = i;
            end;
        else
            v276.age = v276.age + p272;
            local v278 = v276.age / v276.life;

            if v278 >= 1 then
                table.remove(live, i);
                retire(rocks, v276);
                v277 = i;
            else
                draw(rocks, v276, v278);
                local v279 = true;

                if v276.resting then
                    rest(v276, p272);
                    v277 = i;
                else
                    v277 = i;

                    for i2 = 1, math_max_ret do
                        v279 = fly(rocks, p271, v276, v274);

                        if not v279 or v276.resting then
                            break;
                        end;

                        local _ = i2;
                    end;

                    if v279 and v276.resting then
                        if v276.tip < 1 then
                            v276.tip = math.min(1, v276.tip + 0);
                            v276.rotation = v276.tipFrom:Lerp(v276.tipTo, v276.tip);
                        end;

                        v276.position = v276.ground + v276.normal * Flight.HalfAlong(v276.size, v276.axis);
                    end;
                end;

                if v279 then
                    v275 = v275 + 1;
                    local part = v276.part;
                    local v280 = CFrame.new(v276.position) * v276.rotation;
                    parts[v275] = part;
                    frames[v275] = v280;
                else
                    table.remove(live, v277);
                    retire(rocks, v276);
                end;
            end;
        end;
    end;

    local v281;

    if p271.stopEmission or not p271.source.Parent then
        v281 = false;
    else
        v281 = p271.continuous and true or (not rocks.started or rocks.clock < rocks.config.window);
    end;

    if v281 then
        local v282 = burstSpace(EffectMath.Frame(p271.source), config.direction);
        local v283 = {};

        if not rocks.started then
            rocks.started = true;
            rocks.due = config.rate <= 0 and (1 / 0) or 1 / config.rate;

            for i = 1, config.count do
                table.insert(v283, 0);
                local _ = i;
            end;
        end;

        local v284;

        if p271.continuous then
            v284 = rocks.clock;
        else
            v284 = math.min(rocks.clock, config.window);
        end;

        while rocks.due <= v284 and #v283 < 256 do
            table.insert(v283, rocks.clock - rocks.due);
            rocks.due = rocks.due + 1 / config.rate;
        end;

        for _, v in v283 do
            sendRock(rocks, v282, v);
        end;
    end;

    local fresh = rocks.fresh;

    for _, v in fresh do
        if v.waiting then
            v.waiting = false;
            draw(rocks, v, (math.min(1, v.age / v.life)));
            v275 = v275 + 1;
            local part = v.part;
            local v285 = CFrame.new(v.position) * v.rotation;
            parts[v275] = part;
            frames[v275] = v285;
        end;
    end;

    if v275 > 0 then
        if not pcall(workspace.BulkMoveTo, workspace, parts, frames, FireCFrameChanged) then
            for i = 1, v275 do
                local v286 = parts[i];
                local v287;

                if v286.Parent then
                    v286.CFrame = frames[i];
                    v287 = i;
                else
                    v287 = i;
                end;
            end;
        end;

        table.clear(parts);
        table.clear(frames);
    end;

    for _, v in fresh do
        if v.native and (not v.flying and v.part.Parent) then
            launch(rocks, v);
        end;
    end;

    for _, v in fresh do
        if v.trailPending and v.part.Parent then
            v.trailPending = false;
            v.trail:Clear();
            v.trail.Enabled = true;
        end;
    end;

    table.clear(fresh);
    p271.ready = not v281 and #live == 0;
end;

function v1.Remove(p288) -- Line: 1040
    local rocks = p288.rocks;

    if not rocks then
        return;
    end;

    p288.rocks = nil;

    if rocks.prototype then
        rocks.prototype:Destroy();
    end;

    table.clear(rocks.live);
    table.clear(rocks.free);
    table.clear(rocks.fresh);
end;

return v1;