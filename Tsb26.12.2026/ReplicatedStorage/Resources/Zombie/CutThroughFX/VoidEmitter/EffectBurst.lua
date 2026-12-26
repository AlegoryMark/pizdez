-- ModuleScript: EffectBurst
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectBurst

-- Decompiled with Potassium's decompiler.

local EffectMath = require(script.Parent.EffectMath);
local CurveMath = require(script.Parent.CurveMath);
local Attributes = require(script.Parent.Runtime.Attributes);
local Highlight = require(script.Parent.Runtime.Highlight);
local EffectRocks = require(script.Parent.EffectRocks);
local Get = Attributes.Get;
local u1 = {};

local function eased(p2, p3) -- Line: 10
    -- upvalues: CurveMath (copy)
    return CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, p2, p3);
end;

local NumberSequence_new_ret = NumberSequence.new(0, 1);
local v4 = CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, "Cubic", "Out");
local v5 = CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, "Cubic", "In");
local v6 = CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, "Quad", "Out");
local v7 = CurveMath.Bake(NumberSequence.new(0, 1), 0, 1, "Quad", "In");
local ColorSequence_new_ret = ColorSequence.new(Color3.new(1, 1, 1));
u1.Names = {
    SparkBurst = "Spark Burst",
    SpikeBurst = "Spike Burst",
    RisingOrbs = "Rising Orbs",
    RockBurst = EffectRocks.Name
};
u1.Defaults = {
    SparkBurst = {
        EmitCount = 12,
        EmitDuration = 0,
        Rate = 20,
        MaxCount = 300,
        SpreadAngle = 180,
        Transparency_Start = 0.25,
        Transparency_End = 1,
        SyncPosition = false,
        Lifetime = NumberRange.new(0.4, 0.6),
        Range = NumberRange.new(4, 6),
        Radius = NumberRange.new(0, 1),
        Move_Curve = v4,
        Length_Start = NumberRange.new(1.5, 3),
        Length_End = NumberRange.new(0.5),
        Width_Start = NumberRange.new(0.25, 0.35),
        Width_End = NumberRange.new(0),
        Size_Curve = v5,
        Color = ColorSequence_new_ret,
        Material = Enum.Material.Neon,
        Transparency_Curve = v5
    },
    SpikeBurst = {
        EmitCount = 10,
        EmitDuration = 0,
        Rate = 20,
        MaxCount = 300,
        SpreadAngle = 180,
        Extend = 0.6,
        Retract = 0.3,
        Transparency_Start = 0,
        Transparency_End = 0,
        SyncPosition = false,
        Lifetime = NumberRange.new(0.3, 0.45),
        Range = NumberRange.new(4, 8),
        Move_Curve = v6,
        Thickness_Start = NumberRange.new(0.3, 0.7),
        Thickness_End = NumberRange.new(0),
        Size_Curve = v6,
        Color = ColorSequence_new_ret,
        Material = Enum.Material.Neon,
        Transparency_Curve = NumberSequence_new_ret
    },
    RisingOrbs = {
        EmitCount = 20,
        EmitDuration = 0,
        Rate = 20,
        MaxCount = 300,
        Spread = Vector3.new(8, 4, 8),
        Direction = Vector3.new(0, 1, 0),
        SwaySpeed = 1.5,
        Transparency_Start = 0,
        Transparency_End = 1,
        SyncPosition = false,
        Lifetime = NumberRange.new(0.8, 1.2),
        Range = NumberRange.new(10, 20),
        Move_Curve = NumberSequence_new_ret,
        Sway = NumberRange.new(0),
        Size_Start = NumberRange.new(0.5, 1.2),
        Size_End = NumberRange.new(0),
        Size_Curve = NumberSequence_new_ret,
        Color = ColorSequence_new_ret,
        Material = Enum.Material.Neon,
        Transparency_Curve = v7
    },
    RockBurst = EffectRocks.Defaults
};

for _, v in u1.Defaults do
    local v8 = v;

    for i, v2 in Highlight.Defaults do
        v8[i] = v2;
    end;
end;

local CFrame_new_ret = CFrame.new(0, 10000000, 0);
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;

local function number(p9, p10, p11) -- Line: 98
    -- upvalues: EffectMath (copy), Get (copy)
    return EffectMath.Finite(Get(p9, p11), p10[p11]);
end;

local function range(p12, p13, p14) -- Line: 101
    -- upvalues: Get (copy), EffectMath (copy)
    local v15 = p13[p14];

    if typeof(v15) == "number" then
        v15 = NumberRange.new(v15);
    end;

    local v16 = Get(p12, p14);

    if typeof(v16) == "number" then
        return NumberRange.new(EffectMath.Finite(v16, v15.Min));
    end;

    if typeof(v16) == "NumberRange" then
        return v16;
    end;

    return v15;
end;

local function vector(p17, p18, p19) -- Line: 112
    -- upvalues: Get (copy)
    local v20 = Get(p17, p19);

    if typeof(v20) == "number" then
        return Vector3.new(v20, v20, v20);
    end;

    if typeof(v20) == "Vector3" then
        return v20;
    end;

    return p18[p19];
end;

local function pick(p21, p22) -- Line: 119
    if p21.Min == p21.Max then
        return p21.Min;
    end;

    return p22:NextNumber(p21.Min, p21.Max);
end;

local function easer(p23, p24, p25) -- Line: 126
    -- upvalues: EffectMath (copy), Get (copy)
    local v26 = p25 .. "_Curve";
    local v27 = EffectMath.Easer(Get(p23, v26), p23, p25, p24[v26]);
    local table_create_ret = table.create(65);

    for i = 0, 64 do
        table_create_ret[i + 1] = v27(i / 64);
        local _ = i;
    end;

    return function(p28) -- Line: 133
        -- upvalues: table_create_ret (copy)
        local v29 = math.clamp(p28, 0, 1) * 64;
        local math_floor_ret = math.floor(v29);

        if math_floor_ret >= 64 then
            return table_create_ret[65];
        end;

        local v30 = table_create_ret[math_floor_ret + 1];

        return v30 + (table_create_ret[math_floor_ret + 2] - v30) * (v29 - math_floor_ret);
    end;
end;

local function colorSteps(p31) -- Line: 143
    -- upvalues: EffectMath (copy)
    local table_create_ret = table.create(65);

    for i = 0, 64 do
        table_create_ret[i + 1] = EffectMath.ColorAt(p31, i / 64);
        local _ = i;
    end;

    return table_create_ret;
end;

local function settings(p32, p33) -- Line: 151
    -- upvalues: u1 (copy), Get (copy), EffectMath (copy), number (copy), range (copy), colorSteps (copy), easer (copy), Highlight (copy)
    local v34 = u1.Defaults[p33];
    local v35 = Get(p32, "Material");

    if typeof(v35) ~= "EnumItem" or v35.EnumType ~= Enum.Material then
        v35 = v34.Material;
    end;

    local v36 = Get(p32, "Color");

    if typeof(v36) ~= "ColorSequence" and typeof(v36) ~= "Color3" then
        v36 = v34.Color;
    end;

    local v37;

    if typeof(v36) == "Color3" then
        v37 = v36;
    else
        v37 = v36.Keypoints[1].Value;
    end;

    if typeof(v36) == "ColorSequence" then
        for _, v in v36.Keypoints do
            if v.Value ~= v37 then
                v37 = nil;
                break;
            end;
        end;
    end;

    local v38 = {};
    local v39 = EffectMath.Finite(Get(p32, "EmitCount"), v34.EmitCount);
    local math_floor_ret = math.floor(v39);
    v38.count = math.clamp(math_floor_ret, 0, 10000);
    local v40 = EffectMath.Finite(Get(p32, "Rate"), v34.Rate);
    v38.rate = math.clamp(v40, 0, 1000);
    v38.window = math.max(0, number(p32, v34, "EmitDuration"));
    local v41 = EffectMath.Finite(Get(p32, "MaxCount"), v34.MaxCount);
    local math_floor_ret2 = math.floor(v41);
    v38.max = math.clamp(math_floor_ret2, 1, 5000);
    v38.lifetime = range(p32, v34, "Lifetime");
    v38.range = range(p32, v34, "Range");
    v38.colors = colorSteps(v36);
    v38.fixedColor = v37;
    v38.material = v35;
    v38.fadeStart = range(p32, v34, "Transparency_Start");
    v38.fadeEnd = range(p32, v34, "Transparency_End");
    v38.fadeEase = easer(p32, v34, "Transparency");
    v38.moveEase = easer(p32, v34, "Move");
    v38.sizeEase = easer(p32, v34, "Size");
    v38.sync = Get(p32, "SyncPosition") == true;
    v38.highlight = Highlight.Read(p32);

    if p33 == "SparkBurst" or p33 == "SpikeBurst" then
        local v42 = EffectMath.Finite(Get(p32, "SpreadAngle"), v34.SpreadAngle);
        v38.spreadAngle = math.clamp(v42, 0, 180);
    end;

    if p33 == "SparkBurst" then
        v38.radius = range(p32, v34, "Radius");
        local v43 = range(p32, v34, "Length_Start");
        local v44 = range(p32, v34, "Length_End");
        v38.lengthStart = v43;
        v38.lengthEnd = v44;
        local v45 = range(p32, v34, "Width_Start");
        local v46 = range(p32, v34, "Width_End");
        v38.widthStart = v45;
        v38.widthEnd = v46;

        return v38;
    end;

    if p33 == "SpikeBurst" then
        local v47 = EffectMath.Finite(Get(p32, "Extend"), v34.Extend);
        v38.extend = math.clamp(v47, 0, 1);
        local v48 = EffectMath.Finite(Get(p32, "Retract"), v34.Retract);
        v38.retract = math.clamp(v48, 0, 0.99);
        local v49 = range(p32, v34, "Thickness_Start");
        local v50 = range(p32, v34, "Thickness_End");
        v38.thickStart = v49;
        v38.thickEnd = v50;

        return v38;
    end;

    local v51 = Get(p32, "Spread");

    if typeof(v51) == "number" then
        v51 = Vector3.new(v51, v51, v51);
    elseif typeof(v51) ~= "Vector3" then
        v51 = v34.Spread;
    end;

    v38.spread = v51;
    local v52 = Get(p32, "Direction");

    if typeof(v52) == "number" then
        v52 = Vector3.new(v52, v52, v52);
    elseif typeof(v52) ~= "Vector3" then
        v52 = v34.Direction;
    end;

    v38.direction = v52.Magnitude <= 0.0001 and Vector3.new(0, 1, 0) or v52.Unit;
    v38.sway = range(p32, v34, "Sway");
    v38.swaySpeed = EffectMath.Finite(Get(p32, "SwaySpeed"), v34.SwaySpeed);
    local v53 = range(p32, v34, "Size_Start");
    local v54 = range(p32, v34, "Size_End");
    v38.sizeStart = v53;
    v38.sizeEnd = v54;

    return v38;
end;

function u1.Duration(p55, p56) -- Line: 210
    -- upvalues: EffectRocks (copy), u1 (copy), range (copy), number (copy)
    if p56 == "RockBurst" then
        return EffectRocks.Duration(p55);
    end;

    local v57 = u1.Defaults[p56] or u1.Defaults.SparkBurst;
    local v58 = range(p55, v57, "Lifetime");
    local v59 = math.max(0, number(p55, v57, "EmitDuration")) + math.max(0.01, v58.Max);

    return math.clamp(v59, 0.01, 600);
end;

function u1.Template(p60) -- Line: 219
    local v61 = p60:FindFirstChildOfClass("Part");

    if v61 then
        return v61;
    end;

    for _, child in p60:GetChildren() do
        if child:IsA("BasePart") then
            return child;
        end;
    end;

    return nil;
end;

local function drawsIt(p62) -- Line: 233
    return p62:IsA("DataModelMesh") or (p62:IsA("Decal") or p62:IsA("SurfaceAppearance"));
end;

local function quiet(p63) -- Line: 236
    p63.Anchored = true;
    p63.CanCollide = false;
    p63.CanTouch = false;
    p63.CanQuery = false;
    p63.CastShadow = false;
    p63.Massless = true;
    p63.Locked = true;
end;

local function prototype(p64) -- Line: 240
    -- upvalues: CFrame_new_ret (copy)
    local v65;

    if p64 then
        local Archivable = p64.Archivable;

        if not Archivable then
            p64.Archivable = true;
        end;

        v65 = p64:Clone();

        if not Archivable then
            p64.Archivable = false;
        end;
    else
        v65 = nil;
    end;

    if not v65 then
        v65 = Instance.new("Part");
        v65.Size = Vector3.new(1, 1, 1);
        local SpecialMesh = Instance.new("SpecialMesh");
        SpecialMesh.MeshType = Enum.MeshType.Sphere;
        SpecialMesh.Parent = v65;
    end;

    for _, descendant in v65:GetDescendants() do
        if not (descendant:IsA("DataModelMesh") or (descendant:IsA("Decal") or descendant:IsA("SurfaceAppearance"))) or descendant.Parent ~= v65 then
            descendant:Destroy();
        end;
    end;

    for _, v in v65:GetTags() do
        v65:RemoveTag(v);
    end;

    for i in v65:GetAttributes() do
        v65:SetAttribute(i, nil);
    end;

    v65.Anchored = true;
    v65.CanCollide = false;
    v65.CanTouch = false;
    v65.CanQuery = false;
    v65.CastShadow = false;
    v65.Massless = true;
    v65.Locked = true;
    v65.Name = "Piece";
    v65.Transparency = 1;
    v65.CFrame = CFrame_new_ret;

    return v65;
end;

local function newPiece(p66) -- Line: 275
    local v67 = p66.prototype:Clone();
    v67.Archivable = false;
    v67.Material = p66.config.material;
    v67.Parent = p66.model;
    local v68 = {
        part = v67
    };
    local v69 = p66.fileMesh and v67:FindFirstChildWhichIsA("SpecialMesh");
    v68.mesh = v69;
    v68.generation = p66.generation;

    return v68;
end;

local function setSize(p70, p71, p72) -- Line: 282
    -- upvalues: EffectMath (copy)
    local v73 = EffectMath.Size(p72);

    if p71.size == v73 then
        return;
    end;

    p71.size = v73;
    p71.part.Size = v73;

    if p71.mesh then
        p71.mesh.Scale = p70.meshScale * v73 / p70.baseSize;
    end;
end;

local function setTransparency(p74, p75) -- Line: 293
    if p74.transparency ~= p75 then
        p74.transparency = p75;
        p74.part.Transparency = p75;
    end;
end;

local function setColor(p76, p77) -- Line: 299
    if p76.color ~= p77 then
        p76.color = p77;
        p76.part.Color = p77;
    end;
end;

local function retire(p78, p79) -- Line: 305
    -- upvalues: CFrame_new_ret (copy)
    if p79.generation ~= p78.generation or #p78.free >= p78.config.max then
        p79.part:Destroy();

        return;
    end;

    if p79.transparency ~= 1 then
        p79.transparency = 1;
        p79.part.Transparency = 1;
    end;

    p79.part.CFrame = CFrame_new_ret;
    table.insert(p78.free, p79);
end;

local function scatter(p80, p81) -- Line: 315
    local math_rad_ret = math.rad(p81);
    local v82 = p80:NextNumber(math.cos(math_rad_ret), 1);
    local math_max_ret = math.max(0, 1 - v82 * v82);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v83 = p80:NextNumber(0, 6.283185307179586);
    local v84 = math_sqrt_ret * math.cos(v83);
    local v85 = math_sqrt_ret * math.sin(v83);

    return Vector3.new(v84, v85, -v82);
end;

local function facing(p86) -- Line: 322
    return CFrame.lookAt(Vector3.new(0, 0, 0), p86);
end;

local u136 = {
    SparkBurst = {
        start = function(p87, p88, p89, p90) -- Line: 329, Name: start
            -- upvalues: scatter (copy)
            local v91 = p90:VectorToWorldSpace((scatter(p89, p87.spreadAngle)));
            local Position = p90.Position;
            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v91);
            p88.origin = Position;
            p88.direction = v91;
            p88.turn = CFrame_lookAt_ret;
            local radius = p87.radius;
            local v92;

            if radius.Min == radius.Max then
                v92 = radius.Min;
            else
                v92 = p89:NextNumber(radius.Min, radius.Max);
            end;

            local range2 = p87.range;
            local v93;

            if range2.Min == range2.Max then
                v93 = range2.Min;
            else
                v93 = p89:NextNumber(range2.Min, range2.Max);
            end;

            p88.radius = v92;
            p88.reach = v93;
            local lengthStart = p87.lengthStart;
            local v94;

            if lengthStart.Min == lengthStart.Max then
                v94 = lengthStart.Min;
            else
                v94 = p89:NextNumber(lengthStart.Min, lengthStart.Max);
            end;

            local lengthEnd = p87.lengthEnd;
            local v95;

            if lengthEnd.Min == lengthEnd.Max then
                v95 = lengthEnd.Min;
            else
                v95 = p89:NextNumber(lengthEnd.Min, lengthEnd.Max);
            end;

            p88.length0 = v94;
            p88.length1 = v95;
            local widthStart = p87.widthStart;
            local v96;

            if widthStart.Min == widthStart.Max then
                v96 = widthStart.Min;
            else
                v96 = p89:NextNumber(widthStart.Min, widthStart.Max);
            end;

            local widthEnd = p87.widthEnd;
            local v97;

            if widthEnd.Min == widthEnd.Max then
                v97 = widthEnd.Min;
            else
                v97 = p89:NextNumber(widthEnd.Min, widthEnd.Max);
            end;

            p88.width0 = v96;
            p88.width1 = v97;
        end,

        pose = function(p98, p99, p100) -- Line: 336, Name: pose
            local v101 = p99.origin + p99.direction * (p99.radius + p99.reach * p98.moveEase(p100));
            local v102 = p98.sizeEase(p100);
            local v103 = p99.width0 + (p99.width1 - p99.width0) * v102;

            return p99.turn + v101, Vector3.new(v103, v103, p99.length0 + (p99.length1 - p99.length0) * v102);
        end
    },
    SpikeBurst = {
        start = function(p104, p105, p106, p107) -- Line: 345, Name: start
            -- upvalues: scatter (copy)
            local v108 = p107:VectorToWorldSpace((scatter(p106, p104.spreadAngle)));
            local Position = p107.Position;
            local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v108);
            p105.origin = Position;
            p105.direction = v108;
            p105.turn = CFrame_lookAt_ret;
            local range2 = p104.range;
            local v109;

            if range2.Min == range2.Max then
                v109 = range2.Min;
            else
                v109 = p106:NextNumber(range2.Min, range2.Max);
            end;

            p105.reach = v109;
            local thickStart = p104.thickStart;
            local v110;

            if thickStart.Min == thickStart.Max then
                v110 = thickStart.Min;
            else
                v110 = p106:NextNumber(thickStart.Min, thickStart.Max);
            end;

            local thickEnd = p104.thickEnd;
            local v111;

            if thickEnd.Min == thickEnd.Max then
                v111 = thickEnd.Min;
            else
                v111 = p106:NextNumber(thickEnd.Min, thickEnd.Max);
            end;

            p105.thick0 = v110;
            p105.thick1 = v111;
        end,

        pose = function(p112, p113, p114) -- Line: 351, Name: pose
            local v115 = p112.extend <= 0 and 1 or p112.moveEase((math.min(1, p114 / p112.extend)));
            local math_max_ret = math.max(0, (p114 - p112.retract) / (1 - p112.retract));
            local v116 = p112.moveEase(math_max_ret);
            local v117 = p113.thick0 + (p113.thick1 - p113.thick0) * p112.sizeEase(math_max_ret);
            local v118 = p113.turn + (p113.origin + p113.direction * (p113.reach * (v115 + v116) / 2));
            local v119 = p113.reach * math.max(0, v115 - v116);

            return v118, Vector3.new(v117, v117, v119);
        end
    },
    RisingOrbs = {
        start = function(p120, p121, p122, p123) -- Line: 361, Name: start
            local spread = p120.spread;
            local v124 = p122:NextNumber(-spread.X, spread.X);
            local v125 = p122:NextNumber(-spread.Y, spread.Y);
            local Vector3_new_ret = Vector3.new(v124, v125, p122:NextNumber(-spread.Z, spread.Z));
            local direction = p120.direction;
            p121.origin = p123:PointToWorldSpace(Vector3_new_ret);
            p121.direction = direction;
            p121.turn = CFrame.lookAt(Vector3.new(0, 0, 0), -direction);
            local range2 = p120.range;
            local v126;

            if range2.Min == range2.Max then
                v126 = range2.Min;
            else
                v126 = p122:NextNumber(range2.Min, range2.Max);
            end;

            p121.reach = v126;
            local sizeStart = p120.sizeStart;
            local v127;

            if sizeStart.Min == sizeStart.Max then
                v127 = sizeStart.Min;
            else
                v127 = p122:NextNumber(sizeStart.Min, sizeStart.Max);
            end;

            local sizeEnd = p120.sizeEnd;
            local v128;

            if sizeEnd.Min == sizeEnd.Max then
                v128 = sizeEnd.Min;
            else
                v128 = p122:NextNumber(sizeEnd.Min, sizeEnd.Max);
            end;

            p121.size0 = v127;
            p121.size1 = v128;
            local sway = p120.sway;
            local v129;

            if sway.Min == sway.Max then
                v129 = sway.Min;
            else
                v129 = p122:NextNumber(sway.Min, sway.Max);
            end;

            p121.sway = v129;

            if p121.sway ~= 0 then
                local Unit = direction:Cross(math.abs(direction.Y) < 0.99 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)).Unit;
                local v130 = p122:NextNumber(0, 6.283185307179586);
                p121.swayAxis = Unit * math.cos(v130) + direction:Cross(Unit) * math.sin(v130);
                p121.phase = p122:NextNumber(0, 6.283185307179586);
            end;
        end,

        pose = function(p131, p132, p133) -- Line: 381, Name: pose
            local v134 = p132.origin + p132.direction * (p132.reach * p131.moveEase(p133));

            if p132.sway ~= 0 then
                v134 = v134 + p132.swayAxis * (p132.sway * math.sin(p132.phase + p132.age * p131.swaySpeed * 3.141592653589793 * 2));
            end;

            local v135 = p132.size0 + (p132.size1 - p132.size0) * p131.sizeEase(p133);

            return p132.turn + v134, Vector3.new(v135, v135, v135);
        end
    }
};

local function draw(p137, p138, p139, p140) -- Line: 391
    -- upvalues: EffectMath (copy)
    local config = p137.config;
    local v141, v142 = p137.shape.pose(config, p138, p139);
    local v143 = EffectMath.Size(v142);

    if p138.size ~= v143 then
        p138.size = v143;
        p138.part.Size = v143;

        if p138.mesh then
            p138.mesh.Scale = p137.meshScale * v143 / p137.baseSize;
        end;
    end;

    local fade0 = p138.fade0;

    if p138.fade1 ~= p138.fade0 then
        fade0 = fade0 + (p138.fade1 - p138.fade0) * config.fadeEase(p139);
    end;

    local math_clamp_ret = math.clamp(fade0, 0, 1);

    if p138.transparency ~= math_clamp_ret then
        p138.transparency = math_clamp_ret;
        p138.part.Transparency = math_clamp_ret;
    end;

    if not config.fixedColor then
        local colors = config.colors;
        local v144 = math.clamp(p139, 0, 1) * 64 + 0.5;
        local v145 = colors[math.floor(v144) + 1];

        if p138.color ~= v145 then
            p138.color = v145;
            p138.part.Color = v145;
        end;
    end;

    if p140 then
        v141 = v141 + (p140 - p138.anchor);
    end;

    return v141;
end;

local function send(p146, p147, p148, p149) -- Line: 409
    -- upvalues: CFrame_new_ret (copy), newPiece (copy), pick (copy)
    local config = p146.config;
    local live = p146.live;
    local random = p146.random;

    if #live >= config.max then
        local table_remove_ret = table.remove(live, 1);

        if table_remove_ret.generation == p146.generation and #p146.free < p146.config.max then
            if table_remove_ret.transparency ~= 1 then
                table_remove_ret.transparency = 1;
                table_remove_ret.part.Transparency = 1;
            end;

            table_remove_ret.part.CFrame = CFrame_new_ret;
            table.insert(p146.free, table_remove_ret);
        else
            table_remove_ret.part:Destroy();
        end;
    end;

    local v150 = table.remove(p146.free) or newPiece(p146);
    local math_max_ret = math.max(0.01, pick(config.lifetime, random));
    v150.age = p149;
    v150.life = math_max_ret;
    local fadeStart = config.fadeStart;
    local v151;

    if fadeStart.Min == fadeStart.Max then
        v151 = fadeStart.Min;
    else
        v151 = random:NextNumber(fadeStart.Min, fadeStart.Max);
    end;

    local fadeEnd = config.fadeEnd;
    local v152;

    if fadeEnd.Min == fadeEnd.Max then
        v152 = fadeEnd.Min;
    else
        v152 = random:NextNumber(fadeEnd.Min, fadeEnd.Max);
    end;

    v150.fade0 = v151;
    v150.fade1 = v152;
    v150.anchor = p148.Position;
    p146.shape.start(config, v150, random, p148);

    if config.fixedColor then
        local fixedColor = config.fixedColor;

        if v150.color ~= fixedColor then
            v150.color = fixedColor;
            v150.part.Color = fixedColor;
        end;
    end;

    table.insert(live, v150);

    return v150;
end;

local function emitting(p153, p154) -- Line: 427
    if p153.stopEmission or not p153.source.Parent then
        return false;
    end;

    return p153.continuous and true or (not p154.started or p154.clock < p154.config.window);
end;

local function refresh(p155, p156) -- Line: 438
    -- upvalues: u1 (copy), settings (copy), prototype (copy), Highlight (copy)
    local v157 = u1.Template(p156.source);
    p155.config = settings(p156.source, p156.kind);
    p155.generation = p155.generation + 1;

    if p155.prototype then
        p155.prototype:Destroy();
    end;

    p155.prototype = prototype(v157);
    local v158 = p155.prototype:FindFirstChildWhichIsA("SpecialMesh");
    local v159;

    if v158 == nil then
        v159 = false;
    else
        v159 = v158.MeshType == Enum.MeshType.FileMesh;
    end;

    p155.fileMesh = v159;
    local v160 = v158 and v158.Scale or Vector3.new(1, 1, 1);
    p155.baseSize = p155.prototype.Size;
    p155.meshScale = v160;

    for _, v in p155.free do
        v.part:Destroy();
    end;

    table.clear(p155.free);

    if p155.highlight then
        p155.highlight:Destroy();
    end;

    p155.highlight = Highlight.Add(p155.model, p155.config.highlight, v157);
end;

function u1.Create(p161) -- Line: 459
    -- upvalues: EffectRocks (copy), u1 (copy), u136 (copy), refresh (copy), newPiece (copy)
    if p161.kind == "RockBurst" then
        EffectRocks.Create(p161);

        return;
    end;

    p161.managed = true;
    p161.template = u1.Template(p161.source);
    local Model = Instance.new("Model");
    Model.Name = p161.kind;
    Model.Archivable = false;
    local v162 = {
        clock = 0,
        generation = 0,
        model = Model,
        shape = u136[p161.kind],
        live = {},
        free = {},
        parts = {},
        frames = {},
        random = Random.new(math.floor(p161.seed * 1000000) + 11)
    };
    p161.holder = Model;
    p161.burst = v162;
    refresh(v162, p161);

    for i = 1, math.min(v162.config.count, v162.config.max) do
        local free = v162.free;
        local v163 = newPiece(v162);
        table.insert(free, v163);
        local _ = i;
    end;

    Model.Parent = p161.folder;
end;

function u1.Update(p164, p165, p166) -- Line: 487
    -- upvalues: EffectRocks (copy), refresh (copy), EffectMath (copy), CFrame_new_ret (copy), draw (copy), send (copy), FireCFrameChanged (copy)
    if p164.rocks then
        EffectRocks.Update(p164, p165, p166);

        return;
    end;

    local burst = p164.burst;

    if not burst then
        return;
    end;

    if p166 then
        refresh(burst, p164);
    end;

    burst.clock = burst.clock + p165;
    local config = burst.config;
    local live = burst.live;
    local parts = burst.parts;
    local frames = burst.frames;
    local v167 = EffectMath.Frame(p164.source);
    local v168;

    if config.sync then
        v168 = v167.Position;
    else
        v168 = nil;
    end;

    local v169 = 0;

    for i = #live, 1, -1 do
        local v170 = live[i];
        v170.age = v170.age + p165;
        local v171 = v170.age / v170.life;
        local v172;

        if v171 >= 1 then
            table.remove(live, i);

            if v170.generation == burst.generation and #burst.free < burst.config.max then
                if v170.transparency ~= 1 then
                    v170.transparency = 1;
                    v170.part.Transparency = 1;
                end;

                v170.part.CFrame = CFrame_new_ret;
                table.insert(burst.free, v170);
                v172 = i;
            else
                v170.part:Destroy();
                v172 = i;
            end;
        else
            v169 = v169 + 1;
            local part = v170.part;
            local v173 = draw(burst, v170, v171, v168);
            parts[v169] = part;
            frames[v169] = v173;
            v172 = i;
        end;
    end;

    local v174;

    if p164.stopEmission or not p164.source.Parent then
        v174 = false;
    else
        v174 = p164.continuous and true or (not burst.started or burst.clock < burst.config.window);
    end;

    if v174 then
        local v175 = {};

        if not burst.started then
            burst.started = true;
            burst.due = config.rate <= 0 and (1 / 0) or 1 / config.rate;

            for i = 1, config.count do
                table.insert(v175, 0);
                local _ = i;
            end;
        end;

        local v176;

        if p164.continuous then
            v176 = burst.clock;
        else
            v176 = math.min(burst.clock, config.window);
        end;

        while burst.due <= v176 and #v175 < 256 do
            table.insert(v175, burst.clock - burst.due);
            burst.due = burst.due + 1 / config.rate;
        end;

        for _, v in v175 do
            local v177 = send(burst, p164, v167, v);
            v169 = v169 + 1;
            local part = v177.part;
            local v178 = draw(burst, v177, math.min(1, v177.age / v177.life), v168);
            parts[v169] = part;
            frames[v169] = v178;
        end;
    end;

    if v169 > 0 then
        if not pcall(workspace.BulkMoveTo, workspace, parts, frames, FireCFrameChanged) then
            for i = 1, v169 do
                local v179 = parts[i];
                local v180;

                if v179.Parent then
                    v179.CFrame = frames[i];
                    v180 = i;
                else
                    v180 = i;
                end;
            end;
        end;

        table.clear(parts);
        table.clear(frames);
    end;

    p164.ready = not v174 and #live == 0;
end;

function u1.Remove(p181) -- Line: 552
    -- upvalues: EffectRocks (copy)
    if p181.rocks then
        EffectRocks.Remove(p181);

        return;
    end;

    local burst = p181.burst;

    if not burst then
        return;
    end;

    p181.burst = nil;

    if burst.prototype then
        burst.prototype:Destroy();
    end;

    table.clear(burst.live);
    table.clear(burst.free);
end;

return u1;