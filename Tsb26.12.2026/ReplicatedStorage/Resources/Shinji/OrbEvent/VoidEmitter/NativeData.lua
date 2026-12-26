-- ModuleScript: NativeData
-- Path: ReplicatedStorage/Resources/Shinji/OrbEvent/VoidEmitter/NativeData

-- Decompiled with Potassium's decompiler.

local Schema = require(script.Parent.Runtime.Schema);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local EffectRegistry = require(script.Parent.EffectRegistry);
local EffectAfterImage = require(script.Parent.EffectAfterImage);
local EffectOutlineRim = require(script.Parent.EffectOutlineRim);
local EffectCharge = require(script.Parent.EffectCharge);
local EffectMeshTrail = require(script.Parent.EffectMeshTrail);
local EffectScatter = require(script.Parent.EffectScatter);
local EffectBurst = require(script.Parent.EffectBurst);
local EffectRocks = require(script.Parent.EffectRocks);
local EffectHide = require(script.Parent.EffectHide);
local EffectColorTint = require(script.Parent.EffectColorTint);
local Adornee = require(script.Parent.Runtime.Adornee);
local Highlight = require(script.Parent.Runtime.Highlight);
local EffectMath = require(script.Parent.EffectMath);
local CurveMath = require(script.Parent.CurveMath);
local RayFilter = require(script.Parent.Runtime.RayFilter);

local function NO_TAG() -- Line: 29
    return "none";
end;

local function filterGroup(p1, p2, p3, p4) -- Line: 32
    -- upvalues: NO_TAG (copy)
    local v5 = {
        {
            Label = "Filter Type",
            Type = "string",
            Native = true,
            Unset = "Exclude",
            Hint = "Exclude skips the tag and Filter, Include hits only those",
            Key = p2 .. "FilterType"
        },
        {
            Label = "Saved Filter",
            Type = "string",
            Native = true,
            Unset = "",
            Saved = true,
            Hint = "A filter saved in the game module",
            Key = p2 .. "FilterName",
            TypeKey = p2 .. "FilterType"
        },
        {
            Label = "Filter Tag",
            Type = "string",
            Native = true,
            Unset = "",
            Hint = "A CollectionService tag the filter covers",
            Key = p2 .. "FilterTag",
            Placeholder = NO_TAG
        }
    };

    if p4 then
        table.insert(v5, {
            Key = "Filter",
            Label = "Filter",
            Type = "string",
            Native = true,
            Reference = true,
            Class = "Instance",
            AllowParent = true,
            NoReset = true,
            Hint = "An object or folder the filter covers"
        });
    end;

    for _, v in v5 do
        p3[v.Key] = true;
    end;

    return {
        Name = p1 .. ": Filter",
        Fields = v5
    };
end;

local function filterKindOf(p6) -- Line: 45
    -- upvalues: EffectRegistry (copy)
    if p6:IsA("Attachment") and p6:HasTag("Shockwave") then
        return "Shockwave";
    end;

    local v7 = EffectRegistry.Kind(p6);

    if v7 == "Lightning" or v7 == "Path" then
        return v7;
    end;

    return nil;
end;

local u8 = {
    ParticleEmitter = { "Enabled", "Rate", "Lifetime", "Speed", "SpreadAngle", "Acceleration", "Color", "Size", "Transparency", "LightEmission", "LightInfluence", "EmissionDirection", "Shape", "ShapeInOut", "ShapeStyle", "Orientation", "FlipbookMode" },
    Beam = { "Enabled", "Width0", "Width1", "Color", "Transparency", "LightEmission" },
    Trail = { "Enabled", "Lifetime", "Color", "Transparency", "LightEmission" },
    Sound = { "Volume", "PlaybackSpeed", "Looped" },
    PointLight = { "Enabled", "Color", "Brightness", "Range" },
    Part = { "Color", "Size", "Transparency", "Material", "Reflectance", "CastShadow" },
    MeshPart = { "Color", "Size", "Transparency", "Material", "Reflectance", "CastShadow", "TextureID" },
    Decal = { "Transparency", "Texture", "Face", "ZIndex" },
    SpecialMesh = { "Scale", "Offset", "VertexColor", "TextureId", "MeshId", "MeshType" }
};
local u9 = {
    number = true,
    string = true,
    boolean = true,
    EnumItem = true,
    Color3 = true,
    Vector2 = true,
    Vector3 = true,
    NumberRange = true,
    NumberSequence = true,
    ColorSequence = true,
    CFrame = true
};
local u10 = {
    EditFilters = "Edit Filters…"
};
local u11 = {
    ParticleEmitter = true,
    Beam = true,
    Trail = true,
    Sound = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true
};
local u12 = {
    Shockwave = "",
    Lightning = "Hitbox",
    Path = "Hitbox",
    RockBurst = ""
};

local function debrisFilterGroup(p13, p14) -- Line: 51
    -- upvalues: filterGroup (copy)
    for _, v in p13 do
        if not v:GetAttribute("IsRocks") then
            return nil;
        end;

        if not (v:FindFirstChild("VFXGodSettings") or v:FindFirstChild("PartIcleProperties")) then
            return nil;
        end;
    end;

    local v15 = filterGroup("Emitter", "", p14, #p13 == 1);

    for _, v in v15.Fields do
        if not v.Reference then
            v.Particles = true;
            v.Default = v.Unset;
            v.Id = "Particles/" .. v.Key;
        end;
    end;

    return v15;
end;

for i, v in {
    ParticleEmitter = { "Texture", "Squash", "Rotation", "RotSpeed", "Drag", "VelocityInheritance", "TimeScale", "ZOffset", "Brightness", "LockedToPart", "WindAffectsDrag", "FlipbookLayout", "FlipbookFramerate", "FlipbookStartRandom", "ShapePartial" },
    Beam = { "Texture", "TextureLength", "TextureSpeed", "TextureMode", "CurveSize0", "CurveSize1", "Segments", "FaceCamera", "LightInfluence", "Brightness", "ZOffset" },
    Trail = { "Texture", "TextureLength", "TextureMode", "WidthScale", "MinLength", "MaxLength", "FaceCamera", "LightInfluence", "Brightness" },
    Sound = { "SoundId", "RollOffMode", "RollOffMinDistance", "RollOffMaxDistance" },
    PointLight = { "Shadows" }
} do
    local v16 = i;

    for _, v2 in v do
        table.insert(u8[v16], v2);
    end;
end;

u8.SpotLight = { "Enabled", "Color", "Brightness", "Range", "Shadows", "Angle", "Face" };
u8.SurfaceLight = table.clone(u8.SpotLight);
u8.Texture = { "Transparency", "Texture", "Face", "ZIndex", "OffsetStudsU", "OffsetStudsV", "StudsPerTileU", "StudsPerTileV" };

for _, v in { "Animation", "KeyframeSequence", "CurveAnimation" } do
    u8[v] = {};
end;

local success = pcall(function() -- Line: 97
    return Instance.new("Decal").UVOffset;
end);

if success then
    for _, v in { "Decal", "Texture" } do
        table.insert(u8[v], "UVOffset");
        table.insert(u8[v], "UVScale");
    end;
end;

local function decalCompose(p17, p18) -- Line: 101
    -- upvalues: EffectMath (copy)
    return EffectMath.Glow(p17, p18);
end;

local function decalSplit(p19) -- Line: 104
    -- upvalues: EffectMath (copy)
    local Color32 = p19.Color3;
    local Attribute = p19:GetAttribute("Color");
    local Attribute2 = p19:GetAttribute("Brightness");

    if typeof(Attribute) == "Color3" and (typeof(Attribute2) == "number" and Attribute2 >= 0) then
        local v20 = EffectMath.Glow(Attribute, Attribute2);

        if math.abs(v20.R - Color32.R) <= 0.002 and (math.abs(v20.G - Color32.G) <= 0.002 and math.abs(v20.B - Color32.B) <= 0.002) then
            return Attribute, Attribute2;
        end;
    end;

    local math_max_ret = math.max(Color32.R, Color32.G, Color32.B);

    if math_max_ret <= 1 then
        return Color32, 1;
    end;

    local math_clamp_ret = math.clamp(math_max_ret - 1, 0, 1);

    local function channel(p21) -- Line: 114
        -- upvalues: math_clamp_ret (copy), math_max_ret (copy)
        return math.clamp((p21 - math_clamp_ret) / (math_max_ret - math_clamp_ret), 0, 1);
    end;

    return Color3.new(math.clamp((Color32.R - math_clamp_ret) / (math_max_ret - math_clamp_ret), 0, 1), math.clamp((Color32.G - math_clamp_ret) / (math_max_ret - math_clamp_ret), 0, 1), (math.clamp((Color32.B - math_clamp_ret) / (math_max_ret - math_clamp_ret), 0, 1))), math_max_ret;
end;

local function decalApply(p22, p23, p24) -- Line: 117
    -- upvalues: EffectMath (copy)
    p22:SetAttribute("Color", p23);
    p22:SetAttribute("Brightness", p24);
    p22.Color3 = EffectMath.Glow(p23, p24);
end;

function u10.DecalColorField(p25) -- Line: 122
    return p25 == "Color" and {
        Key = "Color",
        Label = "Color",
        Type = "Color3",
        Native = true,
        DecalColor = "Color",
        Hint = "The tint at Brightness 1, the glow\'s colour above",
        Default = Color3.new(1, 1, 1)
    } or {
        Key = "Brightness",
        Label = "Brightness",
        Type = "number",
        Native = true,
        DecalColor = "Brightness",
        Default = 1,
        Hint = "1 plain, 2+ glows with a white core and coloured edges"
    };
end;

local function decalColorGroup(p26) -- Line: 130
    -- upvalues: u10 (copy)
    p26.Color = true;
    p26.Brightness = true;

    return {
        Name = "Decal: Color",
        Fields = { u10.DecalColorField("Color"), u10.DecalColorField("Brightness") }
    };
end;

function u10.Objects(p27) -- Line: 136
    -- upvalues: Schema (copy), ParticleRuntime (copy), EffectRegistry (copy), u11 (copy), u8 (copy)
    local u28 = {};
    local u29 = {};
    local u30 = {};

    for _, v in p27 do
        u28[v] = true;
    end;

    local function visit(p31) -- Line: 139
        -- upvalues: u29 (copy), Schema (ref), ParticleRuntime (ref), u30 (copy), EffectRegistry (ref), u11 (ref), u28 (copy), u8 (ref), visit (copy)
        if u29[p31] or (Schema.IsEffect(p31) or p31:IsA("LuaSourceContainer")) then
            return;
        end;

        u29[p31] = true;

        if ParticleRuntime.IsEmitter(p31) then
            table.insert(u30, p31);

            return;
        end;

        local v32 = EffectRegistry.Kind(p31);
        local v33;

        if v32 == nil then
            v33 = false;
        else
            v33 = v32 ~= "Native";
        end;

        if u11[p31.ClassName] or (v33 or u28[p31] and u8[p31.ClassName]) or (p31:HasTag("Shockwave") or p31:GetAttribute("EmitCount") ~= nil) then
            table.insert(u30, p31);

            if v33 then
                return;
            end;
        end;

        for _, child in p31:GetChildren() do
            visit(child);
        end;
    end;

    for _, v in p27 do
        if not Schema.Skipped(v) then
            visit(v);
        end;
    end;

    return u30;
end;

local function target(p34, p35) -- Line: 156
    if not p35.Container then
        return p34;
    end;

    local v36 = p34:FindFirstChild(p35.Container);

    if not (v36 and (v36:IsA("Configuration") and v36)) then
        v36 = nil;
    end;

    return v36;
end;

local function holdsFlipbook(p37) -- Line: 161
    local v38;

    if p37:GetAttribute("FlipbookTextures") == nil and p37:GetAttribute("FlipbookEnabled") == nil then
        v38 = p37:IsA("Decal") and p37:FindFirstChildWhichIsA("Decal") ~= nil;
    else
        v38 = true;
    end;

    return v38;
end;

function u10.StartFlipbooks(p39) -- Line: 166
    local Start = p39:FindFirstChild("Start");
    local v40 = {};

    for _, v in Start and Start:GetChildren() or {} do
        if v:IsA("Decal") then
            local v41;

            if v:GetAttribute("FlipbookTextures") == nil and v:GetAttribute("FlipbookEnabled") == nil then
                v41 = v:IsA("Decal") and v:FindFirstChildWhichIsA("Decal") ~= nil;
            else
                v41 = true;
            end;

            if v41 then
                table.insert(v40, v);
            end;
        end;
    end;

    return v40;
end;

local function flipbookField(p42) -- Line: 176
    local table_clone_ret = table.clone(p42);
    table_clone_ret.Flipbooks = nil;

    return table_clone_ret;
end;

local function switchSettings(p43) -- Line: 182
    local v44 = p43:FindFirstChild("VFXGodSettings") or p43:FindFirstChild("PartIcleProperties");

    if not (v44 and (v44:IsA("Configuration") and v44)) then
        v44 = nil;
    end;

    return v44;
end;

local function switchOf(p45) -- Line: 186
    if p45:GetAttribute("Enabled") == true then
        return true;
    end;

    local v46 = p45:FindFirstChild("VFXGodSettings") or p45:FindFirstChild("PartIcleProperties");

    if not (v46 and (v46:IsA("Configuration") and v46)) then
        v46 = nil;
    end;

    local v47;

    if v46 == nil then
        v47 = false;
    else
        v47 = v46:GetAttribute("Enabled") == true;
    end;

    return v47;
end;

local u48 = {
    HitCircleWidth = "NumberRange",
    HitCircleHeight = "NumberRange",
    HitCircleGrowTime = "NumberRange",
    HitCircleShrinkTime = "NumberRange",
    HitCircleTransparency = "NumberSequence"
};

local function shaped(p49, p50) -- Line: 194
    if not p49 or typeof(p50) ~= "number" then
        return p50;
    end;

    if p49 == "NumberRange" then
        return NumberRange.new(p50);
    end;

    return NumberSequence.new(p50);
end;

u10.Follow = "Follow";

function u10.Accepts(p51, p52) -- Line: 202
    -- upvalues: Adornee (copy)
    if p51 == "Follow" then
        return Adornee.Follows(p52);
    end;

    return p52:IsA(p51 or "Attachment");
end;

function u10.ClassText(p53) -- Line: 208
    if p53 == "Follow" then
        return "a part, attachment or bone";
    end;

    if p53 == "Instance" then
        return "an object";
    end;

    local v54 = p53 or "Attachment";

    return (string.find(v54, "^[AEIOU]") and "an " or "a ") .. v54;
end;

local function followsItself(p55, p56) -- Line: 218
    -- upvalues: Adornee (copy)
    if not p56:IsA("Attachment") then
        return false;
    end;

    local v57 = Adornee.Of(p55) or Adornee.Holder(p55);
    local v58;

    if v57 == nil then
        v58 = false;
    else
        v58 = p56:IsDescendantOf(v57);
    end;

    return v58;
end;

local function attachmentRoot(p59) -- Line: 226
    return p59:FindFirstAncestorWhichIsA("Model") or p59;
end;

local function attachmentLabel(p60, p61, p62) -- Line: 230
    -- upvalues: u10 (copy)
    if not (p61 and u10.Accepts(p62, p61)) then
        return "None";
    end;

    local v63 = (p62 or "Attachment") == "Attachment" and (p60:FindFirstAncestorWhichIsA("Model") or p60) or workspace;

    if not p61:IsDescendantOf(v63) then
        return p61:GetFullName();
    end;

    local v64 = {};

    while p61 and p61 ~= v63 do
        table.insert(v64, 1, p61.Name);
        p61 = p61.Parent;
    end;

    return table.concat(v64, " / ");
end;

local function attachmentValue(p65, p66) -- Line: 243
    local v67 = p65:FindFirstChild(p66);

    return v67 and (v67:IsA("ObjectValue") and v67.Value) or nil;
end;

local u68 = nil;

local function particlesRead(p69) -- Line: 249
    -- upvalues: u68 (ref), ParticleRuntime (copy)
    if not u68 then
        return ParticleRuntime.Read(p69);
    end;

    local v70 = u68[p69];

    if v70 == nil then
        v70 = ParticleRuntime.Read(p69);
        u68[p69] = v70;
    end;

    return v70;
end;

local function packPath(p71) -- Line: 257
    local buffer_create_ret = buffer.create(#p71 * 24);

    for i, v in p71 do
        local v72 = v;
        local v73 = i;

        for i2 = 1, 6 do
            buffer.writef32(buffer_create_ret, (v73 - 1) * 24 + (i2 - 1) * 4, v72[i2] or 0);
            local _ = i2;
        end;
    end;

    return buffer.tostring(buffer_create_ret);
end;

u10.ForgeOutCubic = packPath({ { 0, 1, 0.215, 0.39, 0.355, 0 }, { 1, 0 } });
u10.ForgeLinear = packPath({ { 0, 1, 0, 1, 1, 0 }, { 1, 0 } });

function u10.ForgeCurve(p74) -- Line: 266
    -- upvalues: packPath (copy)
    local Keypoints = p74.Keypoints;
    local v75 = {};

    for i, v in Keypoints do
        local Time = v.Time;
        local v76 = 1 - v.Value;
        local v77 = { Time, v76 };
        local v78 = Keypoints[i + 1];

        if v78 then
            local v79 = v78.Time - Time;
            local v80 = 1 - v78.Value - v76;
            v77[3] = Time + v79 / 3;
            v77[4] = v76 + v80 / 3;
            v77[5] = Time + v79 * 2 / 3;
            v77[6] = v76 + v80 * 2 / 3;
        end;

        table.insert(v75, v77);
    end;

    return packPath(v75);
end;

local function unpackPath(p81) -- Line: 279
    if typeof(p81) ~= "string" or (#p81 < 48 or (#p81 % 24 ~= 0 or #p81 > 480)) then
        return nil;
    end;

    local buffer_fromstring_ret = buffer.fromstring(p81);
    local v82 = {};

    for i = 0, #p81 - 24, 24 do
        local v83 = {
            buffer.readf32(buffer_fromstring_ret, i + 0),
            buffer.readf32(buffer_fromstring_ret, i + 4),
            buffer.readf32(buffer_fromstring_ret, i + 8),
            buffer.readf32(buffer_fromstring_ret, i + 12),
            buffer.readf32(buffer_fromstring_ret, i + 16),
            buffer.readf32(buffer_fromstring_ret, i + 20)
        };
        table.insert(v82, v83);
        local _ = i;
    end;

    return v82;
end;

local function straight(p84) -- Line: 289
    for i = 1, #p84 - 1 do
        local v85 = p84[i];
        local v86 = p84[i + 1];
        local v87 = v86[1] - v85[1];
        local v88 = v86[2] - v85[2];
        local v89 = math.abs(v87) + math.abs(v88);
        local math_max_ret = math.max(1e-6, v89);
        local _ = i;

        for _, v in {
            { v85[3], v85[4] },
            { v85[5], v85[6] }
        } do
            local v90 = v[1] - v85[1];

            if math.abs(v90 * v88 - (v[2] - v85[2]) * v87) > math_max_ret * 0.0001 or (v90 < -0.0001 or v87 + 0.0001 < v90) then
                return false;
            end;
        end;
    end;

    return true;
end;

local function pathTimes(p91) -- Line: 301
    local v92 = 0;
    local v93 = {};

    for i, v in p91 do
        v92 = i == 1 and 0 or (i == #p91 and 1 or math.clamp(v[1], v92, 1));
        v93[i] = v92;
    end;

    return v93;
end;

local function pathShapes(p94) -- Line: 309
    -- upvalues: straight (copy), pathTimes (copy)
    if straight(p94) or (math.abs(p94[1][1]) > 0.0001 or math.abs(p94[#p94][1] - 1) > 0.0001) then
        return nil;
    end;

    local v95 = pathTimes(p94);
    local v96 = {};

    for i = 1, #p94 - 1 do
        if v95[i + 1] <= v95[i] then
            return nil;
        end;

        local v97 = p94[i];
        local v98 = { Vector2.new(v97[3], 1 - v97[4]), Vector2.new(v97[5], 1 - v97[6]) };
        table.insert(v96, {
            From = v95[i],
            To = v95[i + 1],
            Handles = v98
        });
        local _ = i;
    end;

    return v96;
end;

function u10.ReadForgeCurve(u99) -- Line: 320
    -- upvalues: unpackPath (copy), pathTimes (copy), straight (copy), pathShapes (copy), CurveMath (copy), EffectMath (copy)
    local v100 = unpackPath(u99);

    if not v100 then
        return nil;
    end;

    local v101 = pathTimes(v100);
    local v102 = {};

    for i, v in v100 do
        table.insert(v102, NumberSequenceKeypoint.new(v101[i], 1 - v[2]));
    end;

    local success2, result = pcall(NumberSequence.new, v102);

    if success2 and straight(v100) then
        return result;
    end;

    if success2 then
        success2 = pathShapes(v100);
    end;

    if not success2 then
        return CurveMath.Simplify(function(p103) -- Line: 331
            -- upvalues: EffectMath (ref), u99 (copy)
            return EffectMath.Ease(u99, p103);
        end);
    end;

    local math_floor_ret = math.floor((20 - #v100) / #success2);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 8);

    for _, v in success2 do
        local From = v.From;
        local To = v.To;
        result = CurveMath.BakeShape(result, From, To, function(p104) -- Line: 336, Name: segment
            -- upvalues: EffectMath (ref), u99 (copy), From (copy), To (copy)
            return EffectMath.Ease(u99, From + (To - From) * p104);
        end, nil, nil, math_clamp_ret);
    end;

    return result;
end;

function u10.ForgeShapes(p105) -- Line: 341
    -- upvalues: unpackPath (copy), pathShapes (copy)
    local v106 = unpackPath(p105);

    return v106 and pathShapes(v106) or nil;
end;

function u10.Read(p107, p108) -- Line: 346
    -- upvalues: u10 (copy), attachmentLabel (copy), u68 (ref), ParticleRuntime (copy), decalSplit (copy)
    if p108.Info then
        return u10.AnimationInfo(p107)[p108.Info] or "—";
    end;

    if p108.Tween then
        return p107.Name;
    end;

    if p108.Switch then
        if p107:GetAttribute("Enabled") == true then
            return true;
        end;

        local v109 = p107:FindFirstChild("VFXGodSettings") or p107:FindFirstChild("PartIcleProperties");

        if not (v109 and (v109:IsA("Configuration") and v109)) then
            v109 = nil;
        end;

        local v110;

        if v109 == nil then
            v110 = false;
        else
            v110 = v109:GetAttribute("Enabled") == true;
        end;

        return v110;
    end;

    if p108.Reference then
        local v111 = p107:FindFirstChild(p108.Child or p108.Key);

        return attachmentLabel(p107, v111 and (v111:IsA("ObjectValue") and v111.Value) or nil, p108.Class);
    end;

    if p108.Particles then
        local v112;

        if u68 then
            v112 = u68[p107];

            if v112 == nil then
                v112 = ParticleRuntime.Read(p107);
                u68[p107] = v112;
            end;
        else
            v112 = ParticleRuntime.Read(p107);
        end;

        local v113 = v112[p108.Key];

        if v113 == nil then
            v113 = p108.Default or v113;
        end;

        return v113;
    end;

    if p108.DecalColor then
        local v114, v115 = decalSplit(p107);

        return p108.DecalColor == "Color" and v114 and v114 or v115;
    end;

    if p108.Property then
        return p107[p108.Key];
    end;

    if p108.Flipbooks then
        p107 = u10.StartFlipbooks(p107)[1];
    elseif p108.Container then
        p107 = p107:FindFirstChild(p108.Container);

        if not (p107 and (p107:IsA("Configuration") and p107)) then
            p107 = nil;
        end;
    end;

    if not p107 then
        return nil;
    end;

    local Attribute = p107:GetAttribute(p108.Key);

    if Attribute == nil and p108.Fallback then
        Attribute = p108.Fallback(p107, p108.Key);
    end;

    if Attribute == nil then
        return p108.Unset;
    end;

    if p108.Shape then
        local Shape = p108.Shape;

        if Shape and typeof(Attribute) == "number" then
            if Shape == "NumberRange" then
                Attribute = NumberRange.new(Attribute);
            else
                Attribute = NumberSequence.new(Attribute);
            end;
        end;
    end;

    if (p108.ImportedCurve or p108.ForgeCurve) and typeof(Attribute) == "string" then
        return u10.ReadForgeCurve(Attribute) or p108.Unset;
    end;

    return Attribute;
end;

function u10.Common(p116, p117) -- Line: 374
    -- upvalues: u10 (copy)
    if p117.Flipbooks then
        local v118 = {};

        for _, v in p116 do
            for _, v2 in u10.StartFlipbooks(v) do
                table.insert(v118, v2);
            end;
        end;

        if #v118 > 0 then
            local Common = u10.Common;
            local table_clone_ret = table.clone(p117);
            table_clone_ret.Flipbooks = nil;

            return Common(v118, table_clone_ret);
        end;
    end;

    local v119 = u10.Read(p116[1], p117);

    for i = 2, #p116 do
        if u10.Read(p116[i], p117) ~= v119 then
            return v119, true;
        end;

        local _ = i;
    end;

    return v119, false;
end;

local function hidden(p120) -- Line: 391
    if p120 == "FlipbookTextures" then
        return true;
    end;

    if p120 == "ScreenLockOrigin" or p120 == "ScreenLockSize" then
        return true;
    end;

    if p120 == "_START_VALUE" or p120 == "_END_VALUE" then
        return false;
    end;

    return (p120:sub(1, 1) == "_" or (p120 == "Qwinkle" or p120 == "Transformed")) and true or p120:match("^Is[A-Z]") ~= nil;
end;

local function label(p121, p122) -- Line: 397
    if p122 and (#p121 > #p122 and string.sub(p121, 1, #p122) == p122) then
        p121 = string.sub(p121, #p122 + 1);
    end;

    return p121:gsub("_", " ");
end;

local u123 = {
    VoidEmitterBlackList = "Emits skip it and what\'s inside it",
    VoidEmitterTimeScaleBlackList = "Global time scale skips it and what\'s inside it"
};

local function blackListField(p124) -- Line: 408
    -- upvalues: u123 (copy)
    local v125 = p124 or "VoidEmitterBlackList";

    return {
        Type = "boolean",
        Native = true,
        Unset = false,
        Default = false,
        Key = v125,
        Label = v125,
        Hint = u123[v125]
    };
end;

local u126 = {
    AfterImage = {
        Mode = "Tinted overlay (Viewport) or neon copies (Model)",
        Enabled = "Plays on its own until turned off",
        EmitDelay = "Wait before the first snapshot",
        Interval = "Seconds between snapshots",
        Transparency = "Start transparency (Model)",
        DisappearTime = "Fade-out time per snapshot",
        Color = "Gradient a snapshot fades along, fresh → gone",
        SizeScale = "Size vs. the part (1 = same)",
        Material = "Snapshot material",
        EffectDuration = "How long it takes snapshots"
    },
    Screen = {
        Enabled = "Shows when emitted",
        LockToScreen = "Follows the camera, off keeps it where it is"
    },
    OutlineRim = {
        Enabled = "Plays on its own until turned off",
        EmitDelay = "Wait before the rim shows",
        Thickness = "Rim size in studs",
        Push = "Studs pushed away from camera",
        Rotation = "Rim rotation (X, Y, Z)",
        Transparency = "Rim transparency",
        Color = "Gradient the rim sweeps along and back",
        ColorCycle = "Seconds per sweep along the gradient and back",
        Material = "Rim material",
        EffectDuration = "How long the rim lasts"
    },
    Charge = {
        Enabled = "Plays on its own until turned off",
        EmitCount = "Copies an emit sends at once",
        Rate = "Copies a second while Enabled, or through EmitDuration",
        EmitDelay = "Wait before the first copy",
        EmitDuration = "Seconds an emit keeps sending, Rate copies a second (0 = EmitCount alone)",
        EffectDuration = "Seconds one copy flies (range = random)",
        DestroyDelay = "Seconds a copy stays once there",
        Direction = "In flies from Range to here, Out from here to Range",
        Range = "Studs out the curves start for In or end for Out (range = random)",
        SpreadAngle = "Degrees off the front they spread (180 = all around)",
        Bend = "Studs a curve bows sideways (range = random)",
        Easing_Curve = "Flight easing (linear unless set)",
        FacePath = "Copies face where they fly",
        SyncPosition = "Copies follow the attachment as it moves"
    },
    MeshTrail = {
        Enabled = "Plays on its own until turned off",
        Rate = "Copies a second (with Spacing 0)",
        Spacing = "Studs between copies (0 = by Rate)",
        EmitCount = "Copies each time",
        EmitDelay = "Wait before the first copy",
        EmitDuration = "Seconds an emit keeps dropping copies",
        Lifetime = "Seconds a copy lasts (range = random)",
        MaxCopies = "Most copies at once, the oldest go first",
        Scale_Start = "Size vs. the Template at birth (range = random)",
        Scale_End = "Size vs. the Template at the end",
        Scale_Curve = "Size easing over a copy\'s life",
        Transparency_Start = "Transparency at birth",
        Transparency_End = "Transparency at the end",
        Spread = "Random offset, ± studs on each axis",
        Rotation = "Roll at birth in degrees (range = random)",
        RotSpeed = "Degrees a second a copy keeps turning",
        Velocity = "Studs a second a copy drifts (range = random)",
        SpreadAngle = "Degrees off the front the drift spreads (180 = all around)",
        Acceleration = "Studs a second² pulling the drift (world)",
        Drag = "How fast the drift dies down",
        SyncPosition = "Copies follow the attachment instead of staying behind",
        HighlightEnabled = "One Highlight over the whole trail",
        HighlightFillColor = "Highlight fill",
        HighlightFillTransparency = "0 = solid fill",
        HighlightOutlineColor = "Highlight outline",
        HighlightOutlineTransparency = "1 = no outline",
        HighlightDepthMode = "AlwaysOnTop shows through walls"
    },
    Hide = {
        Enabled = "Hides everything in its model until turned off or deleted",
        EffectDuration = "Seconds an emit keeps it hidden (range = random)",
        EmitDuration = "Seconds an emit keeps it hidden (0 = EffectDuration)",
        EmitDelay = "Wait before it hides"
    },
    ColorTint = {
        Color = "Tint color, white keeps it gray",
        Enabled = "Keeps everything in its parent tinted until turned off or deleted",
        EffectDuration = "Seconds an emit keeps it tinted (range = random)",
        EmitDuration = "Seconds an emit keeps it tinted (0 = EffectDuration)",
        EmitDelay = "Wait before it tints"
    },
    Scatter = {
        Enabled = "Plays on its own until turned off",
        EmitCount = "Copies an emit sends at once",
        Rate = "Copies a second while Enabled, or through EmitDuration",
        EmitDelay = "Wait before the first copy",
        EmitDuration = "Seconds an emit keeps sending, Rate copies a second (0 = EmitCount alone)",
        DestroyDelay = "Seconds a copy stays (longer if its effects run on)",
        Volume = "Box they land in, studs (0 = the part it sits in)",
        Rotation = "Random turn, ± degrees on each axis"
    }
};

local function burstHints(p127, p128) -- Line: 508
    local v129 = {
        Enabled = "Plays on its own until turned off",
        EmitDelay = "Wait before the first",
        EmitDuration = "Seconds an emit keeps sending, Rate a second (0 = EmitCount alone)",
        Lifetime = "Seconds each lasts (range = random)",
        MaxCount = "Most at once, the oldest go first",
        Move_Curve = "Movement easing over its life",
        Size_Curve = "Size easing over its life",
        Color = "Colour over its life",
        Material = "Material (the Template part gives the shape)",
        Transparency_Start = "Transparency at the start (range = random)",
        Transparency_End = "Transparency at the end",
        Transparency_Curve = "Transparency easing",
        SyncPosition = "Follow the attachment as it moves",
        HighlightEnabled = "One Highlight over the whole burst",
        HighlightFillColor = "Highlight fill",
        HighlightFillTransparency = "0 = solid fill",
        HighlightOutlineColor = "Highlight outline",
        HighlightOutlineTransparency = "1 = no outline",
        HighlightDepthMode = "AlwaysOnTop shows through walls",
        EmitCount = p127 .. " an emit sends at once",
        Rate = p127 .. " a second while Enabled, or through EmitDuration"
    };

    for i, v in p128 do
        v129[i] = v;
    end;

    return v129;
end;

u126.SparkBurst = burstHints(
    "Sparks",
    {
        Range = "Studs a spark flies (range = random)",
        Radius = "Studs from the centre it starts (range = random)",
        SpreadAngle = "Degrees off the front they spread (180 = all around)",
        Length_Start = "Spark length at the start, studs",
        Length_End = "Spark length at the end",
        Width_Start = "Spark thickness at the start, studs",
        Width_End = "Spark thickness at the end",
        Size_Curve = "Length and thickness easing"
    }
);
u126.SpikeBurst = burstHints(
    "Spikes",
    {
        Range = "Studs a spike reaches (range = random)",
        SpreadAngle = "Degrees off the front they spread (180 = all around)",
        Extend = "Share of its life the tip takes to get there",
        Retract = "Share of its life before the base follows",
        Thickness_Start = "Spike thickness at first, studs",
        Thickness_End = "Spike thickness once drawn in",
        Size_Curve = "Thickness easing as it draws in"
    }
);
u126.RisingOrbs = burstHints(
    "Orbs",
    {
        Spread = "Box they start in, ± studs on each axis",
        Direction = "Way they go in world space (0, 1, 0 = up)",
        Range = "Studs an orb travels (range = random)",
        Sway = "Studs they sway side to side (range = random)",
        SwaySpeed = "Sways a second",
        Size_Start = "Orb size at the start, studs",
        Size_End = "Orb size at the end"
    }
);
u126.RockBurst = burstHints("Rocks", {
    Lifetime = "Seconds a rock lasts (range = random)",
    MinSize = "Smallest rock, studs",
    MaxSize = "Biggest rock, studs",
    EndScale = "Size at the end vs. the start (0 = shrinks away)",
    Size_Curve = "Shrink easing over its life",
    Spin = "Degrees a second they tumble (range = random)",
    MinRadius = "Nearest they start to the centre, studs on X Y Z",
    MaxRadius = "Farthest they start from the centre, studs on X Y Z",
    Height = "Studs above the ground they start",
    Direction = "Way they fly, from the attachment (0, 1, 0 = up)",
    SpreadAngle = "Degrees off Direction they fly (range = random)",
    Velocity = "Launch speed, studs a second (range = random)",
    Gravity = "Pull down, studs a second² (Roblox is 196)",
    Drag = "How fast they slow down in the air",
    OnGround = "Start on the ground found by a raycast",
    Inherit = "Take the ground\'s material and colour",
    Collide = "Bounce off parts and terrain",
    Bounciness = "Bounce kept on each hit (0 to 1)",
    Friction = "How fast they stop sliding (0 to 1)",
    BreakAmount = "Pieces a rock breaks into when it lands (0 = none)",
    BreakChance = "Share of rocks that break (0 to 1)",
    BreakScale = "Piece size vs. the rock (range = random)",
    BreakVelocity = "Studs a second pieces fly off (range = random)",
    BreakKeep = "Keep the rock after it breaks",
    TrailLifetime = "Seconds a trail lasts (0 = no trail)",
    TrailWidth = "Trail width vs. the rock",
    TrailMatch = "Trail takes the rock\'s colour",
    TrailColor = "Trail colour when TrailMatch is off",
    TrailTransparency = "Trail transparency, head to tail",
    Color = "Rock colour when not taking the ground\'s look",
    Material = "Rock material when not taking the ground\'s look"
});

local function resetDefault(p130, p131) -- Line: 600
    -- upvalues: u10 (copy)
    local v132 = p130[1];

    if p131.Key == "_START_VALUE" or p131.Key == "_END_VALUE" then
        if #p130 ~= 1 or u10.TweenTemplates[v132.Name] then
            return nil;
        end;

        local v133 = u10.TweenTarget(v132);

        if not (v133 and (v133 ~= workspace and v133 ~= game)) then
            return nil;
        end;

        local v134, v135, v135 = pcall(u10.TweenValues, v133, v132.Name, u10.TweenAttributeMode(v132));

        if not v134 then
            return nil;
        end;

        local _ = p131.Key == "_START_VALUE";

        return typeof(v135) == p131.Type and v135 and v135 or nil;
    end;

    local v136 = u10.Pristine and u10.Pristine(v132);

    if not v136 then
        return nil;
    end;

    for i = 2, #p130 do
        if u10.Pristine(p130[i]) ~= v136 then
            return nil;
        end;

        local _ = i;
    end;

    local success2, result = pcall(u10.Read, v136, p131);

    if success2 and (result ~= nil and typeof(result) == p131.Type) then
        return result;
    end;

    return nil;
end;

local function isCurve(p137) -- Line: 650
    return p137 == "NumberSequence" and true or p137 == "ColorSequence";
end;

local function held(u138) -- Line: 653
    return function() -- Line: 653
        -- upvalues: u138 (copy)
        return u138;
    end;
end;

local function own(u139) -- Line: 654
    return function(p140) -- Line: 654
        -- upvalues: u139 (copy)
        return p140[u139];
    end;
end;

local function either(u141, u142) -- Line: 655
    return function(p143) -- Line: 656
        -- upvalues: u141 (copy), u142 (copy)
        local Attribute = p143:GetAttribute(u141);

        if Attribute == nil then
            return u142(p143);
        end;

        return Attribute;
    end;
end;

local function ranged(p144) -- Line: 662
    if typeof(p144) == "number" then
        return NumberRange.new(p144);
    end;

    return p144;
end;

local function decalOwn(u145, u146) -- Line: 663
    return function(p147) -- Line: 664
        -- upvalues: u145 (copy), u146 (copy)
        local Start = p147:FindFirstChild("Start");

        if Start then
            Start = Start:FindFirstChildWhichIsA("Decal");
        end;

        if Start then
            Start = Start:GetAttribute(u145);
        end;

        if typeof(Start) == "number" then
            return Start;
        end;

        return u146;
    end;
end;

local u148 = {};
local v149 = {
    Name = "Timing"
};
local v150 = {};
local v151 = {};
local u152 = 0;
v151[1], v151[2], v151[3], v151[4], v151[5] = "EmitDelay", "EmitDelay", "number", function() -- Line: 653
    -- upvalues: u152 (copy)
    return u152;
end, "Wait before it shows";
local v153 = {};
local u154 = 1;
v153[1], v153[2], v153[3], v153[4], v153[5] = "Speed_Start", "Speed Start", "number", function() -- Line: 653
    -- upvalues: u154 (copy)
    return u154;
end, "Play speed at start (1 = normal)";
local v155 = {};
local u156 = 1;
v155[1], v155[2], v155[3], v155[4], v155[5] = "Speed_End", "Speed End", "number", function() -- Line: 653
    -- upvalues: u156 (copy)
    return u156;
end, "Play speed it eases to";
local v157 = {};
local u158 = 0.1;
v157[1], v157[2], v157[3], v157[4], v157[5] = "Speed_Duration", "Speed Duration", "number", function() -- Line: 653
    -- upvalues: u158 (copy)
    return u158;
end, "Seconds to reach Speed_End";
v150[1], v150[2], v150[3], v150[4], v150[5], v150[6] = v151, {
    "EffectDuration",
    "EffectDuration",
    "NumberRange",

    function(p159) -- Line: 675
        local u160 = 1;

        local function u161() -- Line: 653
            -- upvalues: u160 (copy)
            return u160;
        end;

        local u162 = "Duration";
        local v164 = (function(p163) -- Line: 656
            -- upvalues: u162 (copy), u161 (copy)
            local Attribute = p163:GetAttribute(u162);

            if Attribute == nil then
                return u161(p163);
            end;

            return Attribute;
        end)(p159);

        if typeof(v164) == "number" then
            return NumberRange.new(v164);
        end;

        return v164;
    end,

    "Seconds it plays (range = random)"
}, v153, v155, v157, { "Speed_Curve", "Speed Curve", "curve", nil, "Speed easing" };
v149.Fields = v150;
local v165 = {
    Name = "Width"
};
local v166 = {};
local v167 = {};
local u168 = "Width0";

local function u170(p169) -- Line: 654
    -- upvalues: u168 (copy)
    return p169[u168];
end;

local u171 = "StartWidth0";
v167[1], v167[2], v167[3], v167[4], v167[5] = "Width0_Start", "Width0 Start", "number", function(p172) -- Line: 656
    -- upvalues: u171 (copy), u170 (copy)
    local Attribute = p172:GetAttribute(u171);

    if Attribute == nil then
        return u170(p172);
    end;

    return Attribute;
end, "Width0 at start";
local v173 = {};
local u174 = "Width0";

local function u176(p175) -- Line: 654
    -- upvalues: u174 (copy)
    return p175[u174];
end;

local u177 = "Width0";
v173[1], v173[2], v173[3], v173[4], v173[5] = "Width0_End", "Width0 End", "number", function(p178) -- Line: 656
    -- upvalues: u177 (copy), u176 (copy)
    local Attribute = p178:GetAttribute(u177);

    if Attribute == nil then
        return u176(p178);
    end;

    return Attribute;
end, "Width0 at end";
local v179 = {};
local u180 = "Width1";

local function u182(p181) -- Line: 654
    -- upvalues: u180 (copy)
    return p181[u180];
end;

local u183 = "StartWidth1";
v179[1], v179[2], v179[3], v179[4], v179[5] = "Width1_Start", "Width1 Start", "number", function(p184) -- Line: 656
    -- upvalues: u183 (copy), u182 (copy)
    local Attribute = p184:GetAttribute(u183);

    if Attribute == nil then
        return u182(p184);
    end;

    return Attribute;
end, "Width1 at start";
local v185 = {};
local u186 = "Width1";

local function u188(p187) -- Line: 654
    -- upvalues: u186 (copy)
    return p187[u186];
end;

local u189 = "Width1";
v185[1], v185[2], v185[3], v185[4], v185[5] = "Width1_End", "Width1 End", "number", function(p190) -- Line: 656
    -- upvalues: u189 (copy), u188 (copy)
    local Attribute = p190:GetAttribute(u189);

    if Attribute == nil then
        return u188(p190);
    end;

    return Attribute;
end, "Width1 at end";
v166[1], v166[2], v166[3], v166[4], v166[5], v166[6] = v167, v173, { "Width0_Curve", "Width0 Curve", "curve", nil, "Width0 easing" }, v179, v185, { "Width1_Curve", "Width1 Curve", "curve", nil, "Width1 easing" };
v165.Fields = v166;
local v191 = {
    Name = "CurveSize"
};
local v192 = {};
local v193 = {};
local u194 = "CurveSize0";
v193[1], v193[2], v193[3], v193[4], v193[5] = "CurveSize0_Start", "CurveSize0 Start", "number", function(p195) -- Line: 654
    -- upvalues: u194 (copy)
    return p195[u194];
end, "CurveSize0 at start";
local v196 = {};
local u197 = "CurveSize0";
v196[1], v196[2], v196[3], v196[4], v196[5] = "CurveSize0_End", "CurveSize0 End", "number", function(p198) -- Line: 654
    -- upvalues: u197 (copy)
    return p198[u197];
end, "CurveSize0 at end";
local v199 = {};
local u200 = "CurveSize1";
v199[1], v199[2], v199[3], v199[4], v199[5] = "CurveSize1_Start", "CurveSize1 Start", "number", function(p201) -- Line: 654
    -- upvalues: u200 (copy)
    return p201[u200];
end, "CurveSize1 at start";
local v202 = {};
local u203 = "CurveSize1";
v202[1], v202[2], v202[3], v202[4], v202[5] = "CurveSize1_End", "CurveSize1 End", "number", function(p204) -- Line: 654
    -- upvalues: u203 (copy)
    return p204[u203];
end, "CurveSize1 at end";
v192[1], v192[2], v192[3], v192[4], v192[5], v192[6] = v193, v196, { "CurveSize0_Curve", "CurveSize0 Curve", "curve", nil, "CurveSize0 easing" }, v199, v202, { "CurveSize1_Curve", "CurveSize1 Curve", "curve", nil, "CurveSize1 easing" };
v191.Fields = v192;
local v205 = {
    Name = "Transparency"
};
local v206 = {};
local v207 = {};
local u208 = 1;
v207[1], v207[2], v207[3], v207[4], v207[5] = "Transparency_Scale_Start", "Transparency Scale Start", "number", function() -- Line: 653
    -- upvalues: u208 (copy)
    return u208;
end, "Transparency scale (0 solid, 2 gone)";
local v209 = {};
local u210 = 1;

local function u211() -- Line: 653
    -- upvalues: u210 (copy)
    return u210;
end;

local u212 = "EndTransparencyScale";
v209[1], v209[2], v209[3], v209[4], v209[5] = "Transparency_Scale_End", "Transparency Scale End", "number", function(p213) -- Line: 656
    -- upvalues: u212 (copy), u211 (copy)
    local Attribute = p213:GetAttribute(u212);

    if Attribute == nil then
        return u211(p213);
    end;

    return Attribute;
end, "Scale at end (2 = gone)";
v206[1], v206[2], v206[3] = v207, v209, { "Transparency_Scale_Curve", "Transparency Scale Curve", "curve", nil, "Fade easing" };
v205.Fields = v206;
local v214 = {
    Name = "Length"
};
local v215 = {};
local v216 = {};
local NumberRange_new_ret = NumberRange.new(1);
v216[1], v216[2], v216[3], v216[4], v216[5] = "Length_Scale_Start", "Length Scale Start", "NumberRange", function() -- Line: 653
    -- upvalues: NumberRange_new_ret (copy)
    return NumberRange_new_ret;
end, "Length scale at start (range = random)";
local v217 = {};
local NumberRange_new_ret2 = NumberRange.new(1);
v217[1], v217[2], v217[3], v217[4], v217[5] = "Length_Scale_End", "Length Scale End", "NumberRange", function() -- Line: 653
    -- upvalues: NumberRange_new_ret2 (copy)
    return NumberRange_new_ret2;
end, "Length scale at end (range = random)";
v215[1], v215[2], v215[3] = v216, v217, { "Length_Scale_Curve", "Length Scale Curve", "curve", nil, "Length easing" };
v214.Fields = v215;
local v218 = {
    Name = "Texture"
};
local v219 = {};
local v220 = {};
local u221 = "TextureLength";
v220[1], v220[2], v220[3], v220[4], v220[5] = "Length_Texture_Start", "Length Texture Start", "number", function(p222) -- Line: 654
    -- upvalues: u221 (copy)
    return p222[u221];
end, "TextureLength at start";
local v223 = {};
local u224 = "TextureLength";
v223[1], v223[2], v223[3], v223[4], v223[5] = "Length_Texture_End", "Length Texture End", "number", function(p225) -- Line: 654
    -- upvalues: u224 (copy)
    return p225[u224];
end, "TextureLength at end";
local v226 = {};
local u227 = "TextureSpeed";
v226[1], v226[2], v226[3], v226[4], v226[5] = "Speed_Texture_Start", "Speed Texture Start", "number", function(p228) -- Line: 654
    -- upvalues: u227 (copy)
    return p228[u227];
end, "TextureSpeed at start";
local v229 = {};
local u230 = "TextureSpeed";
v229[1], v229[2], v229[3], v229[4], v229[5] = "Speed_Texture_End", "Speed Texture End", "number", function(p231) -- Line: 654
    -- upvalues: u230 (copy)
    return p231[u230];
end, "TextureSpeed at end";
v219[1], v219[2], v219[3], v219[4], v219[5], v219[6] = v220, v223, { "Length_Texture_Curve", "Length Texture Curve", "curve", nil, "TextureLength easing" }, v226, v229, { "Speed_Texture_Curve", "Speed Texture Curve", "curve", nil, "TextureSpeed easing" };
v218.Fields = v219;
u148[1], u148[2], u148[3], u148[4], u148[5], u148[6] = v149, v165, v191, v205, v214, v218;
local u232 = {};
local v233 = {};
local u234 = false;
v233[1], v233[2], v233[3], v233[4], v233[5] = "FlipbookEnabled", "FlipbookEnabled", "boolean", function() -- Line: 653
    -- upvalues: u234 (copy)
    return u234;
end, "Plays the frames (set in ••• → Flipbook)";
local v235 = {};
local u236 = 0;
v235[1], v235[2], v235[3], v235[4], v235[5] = "Flipbook_FPS", "Flipbook FPS", "number", function() -- Line: 653
    -- upvalues: u236 (copy)
    return u236;
end, "Frames per second, overrides Duration";
local v237 = {};
local u238 = 1;
v237[1], v237[2], v237[3], v237[4], v237[5] = "Flipbook_Speed", "Flipbook Speed", "number", function() -- Line: 653
    -- upvalues: u238 (copy)
    return u238;
end, "Pace multiplier (0 = hold)";
local v239 = {};
local u240 = 0;
v239[1], v239[2], v239[3], v239[4], v239[5] = "Flipbook_Loops", "Flipbook Loops", "number", function() -- Line: 653
    -- upvalues: u240 (copy)
    return u240;
end, "Plays before it holds (0 = endless)";
v239.Integer = true;
local v241 = {};
local u242 = 0;
v241[1], v241[2], v241[3], v241[4], v241[5] = "Flipbook_Delay", "Flipbook Delay", "number", function() -- Line: 653
    -- upvalues: u242 (copy)
    return u242;
end, "Wait before it plays";
local v243 = {};
local u244 = 1;
v243[1], v243[2], v243[3], v243[4], v243[5] = "Flipbook_StartFrame", "Flipbook StartFrame", "number", function() -- Line: 653
    -- upvalues: u244 (copy)
    return u244;
end, "Frame it starts at";
v243.Integer = true;
local v245 = {};
local u246 = false;
v245[1], v245[2], v245[3], v245[4], v245[5] = "Flipbook_Reverse", "Flipbook Reverse", "boolean", function() -- Line: 653
    -- upvalues: u246 (copy)
    return u246;
end, "Play backwards";
local v247 = {};
local u248 = false;
v247[1], v247[2], v247[3], v247[4], v247[5] = "Flipbook_StartRandom", "Flipbook StartRandom", "boolean", function() -- Line: 653
    -- upvalues: u248 (copy)
    return u248;
end, "Each copy starts at a random point";
local v249 = {};
local u250 = false;
v249[1], v249[2], v249[3], v249[4], v249[5] = "SyncDuration", "SyncDuration", "boolean", function() -- Line: 653
    -- upvalues: u250 (copy)
    return u250;
end, "Fit plays into the effect\'s duration";
u232[1], u232[2], u232[3], u232[4], u232[5], u232[6], u232[7], u232[8], u232[9], u232[10], u232[11], u232[12], u232[13] = v233, {
    "Flipbook_Mode",
    "Flipbook Mode",
    "string",
    nil,
    "Once (holds last), Loop, PingPong or Random",
    Unset = "Once"
}, {
    "Flipbook_Change_Duration",
    "Flipbook Change Duration",
    "number",
    nil,
    "Seconds per play (unset: effect\'s)",
    Shown = "Duration"
}, v235, v237, v239, v241, v243, {
    "Flipbook_EndFrame",
    "Flipbook EndFrame",
    "number",
    nil,
    "Frame it ends at (0 = last)",
    Integer = true,
    Shown = "Last"
}, v245, v247, {
    "Flipbook_Change_Curve",
    "Flipbook Change Curve",
    "curve",
    nil,
    "Frame easing (linear unless set)",
    Linear = true
}, v249;
table.insert(u148, {
    Name = "Flipbook",
    Fields = u232
});
local u251 = {};
local v252 = {};
local u253 = "UVOffset";
v252[1], v252[2], v252[3], v252[4], v252[5] = "UVOffset_Start", "UVOffset Start", "Vector2", function(p254) -- Line: 654
    -- upvalues: u253 (copy)
    return p254[u253];
end, "UVOffset at start (1 = one texture)";
local v255 = {};
local u256 = "UVOffset";

local function u258(p257) -- Line: 654
    -- upvalues: u256 (copy)
    return p257[u256];
end;

local u259 = "UVOffset_Start";
v255[1], v255[2], v255[3], v255[4], v255[5] = "UVOffset_End", "UVOffset End", "Vector2", function(p260) -- Line: 656
    -- upvalues: u259 (copy), u258 (copy)
    local Attribute = p260:GetAttribute(u259);

    if Attribute == nil then
        return u258(p260);
    end;

    return Attribute;
end, "UVOffset at end (0,0 → 1,0 on Loop scrolls)";
local v261 = {};
local u262 = "UVScale";
v261[1], v261[2], v261[3], v261[4], v261[5] = "UVScale_Start", "UVScale Start", "Vector2", function(p263) -- Line: 654
    -- upvalues: u262 (copy)
    return p263[u262];
end, "UVScale at start (1,1 = once)";
local v264 = {};
local u265 = "UVScale";

local function u267(p266) -- Line: 654
    -- upvalues: u265 (copy)
    return p266[u265];
end;

local u268 = "UVScale_Start";
v264[1], v264[2], v264[3], v264[4], v264[5] = "UVScale_End", "UVScale End", "Vector2", function(p269) -- Line: 656
    -- upvalues: u268 (copy), u267 (copy)
    local Attribute = p269:GetAttribute(u268);

    if Attribute == nil then
        return u267(p269);
    end;

    return Attribute;
end, "UVScale at end";
local v270 = {};
local u271 = 1;
v270[1], v270[2], v270[3], v270[4], v270[5] = "UV_Speed", "UV Speed", "number", function() -- Line: 653
    -- upvalues: u271 (copy)
    return u271;
end, "Pace multiplier (0 = hold)";
local v272 = {};
local u273 = 0;
v272[1], v272[2], v272[3], v272[4], v272[5] = "UV_Loops", "UV Loops", "number", function() -- Line: 653
    -- upvalues: u273 (copy)
    return u273;
end, "Plays before it holds (0 = endless)";
v272.Integer = true;
local v274 = {};
local u275 = 0;
v274[1], v274[2], v274[3], v274[4], v274[5] = "UV_Delay", "UV Delay", "number", function() -- Line: 653
    -- upvalues: u275 (copy)
    return u275;
end, "Wait before it moves";
local v276 = {};
local u277 = false;
v276[1], v276[2], v276[3], v276[4], v276[5] = "UV_StartRandom", "UV StartRandom", "boolean", function() -- Line: 653
    -- upvalues: u277 (copy)
    return u277;
end, "Each copy starts at a random point";
u251[1], u251[2], u251[3], u251[4], u251[5], u251[6], u251[7], u251[8], u251[9], u251[10], u251[11] = v252, v255, v261, v264, {
    "UV_Mode",
    "UV Mode",
    "string",
    nil,
    "Once (holds end), Loop or PingPong",
    Unset = "Once"
}, {
    "UV_Duration",
    "UV Duration",
    "number",
    nil,
    "Seconds start → end (0: effect\'s)",
    Shown = "Duration"
}, v270, v272, v274, v276, {
    "UV_Curve",
    "UV Curve",
    "curve",
    nil,
    "Easing (linear unless set)",
    Linear = true
};

local function partDefault(p278) -- Line: 747
    local Start = p278:FindFirstChild("Start");

    return Start and Start:FindFirstChildWhichIsA("Decal") and 1 or 0;
end;

local u279 = {};
local v280 = {};
local u281 = 1;
v280[1], v280[2], v280[3], v280[4], v280[5] = "TimeScale_Start", "TimeScale Start", "number", function() -- Line: 653
    -- upvalues: u281 (copy)
    return u281;
end, "Pace at start (overrides TimeScale when set)";
local v282 = {};
local u283 = 1;
v282[1], v282[2], v282[3], v282[4], v282[5] = "TimeScale_End", "TimeScale End", "number", function() -- Line: 653
    -- upvalues: u283 (copy)
    return u283;
end, "Pace it eases to";
u279[1], u279[2], u279[3], u279[4], u279[5] = {
    "TimeScale",
    "TimeScale",
    "NumberSequence",
    nil,
    "Its pace along its life (1 normal, 0.5 half, 2 double), Graph draws it",
    Unset = NumberSequence.new(1)
}, v280, v282, {
    "TimeScale_Duration",
    "TimeScale Duration",
    "number",
    nil,
    "Seconds Start → End, or TimeScale\'s curve (unset: its length)",
    Shown = "Its length"
}, { "TimeScale_Curve", "TimeScale Curve", "curve", nil, "Start → End easing" };
local u284 = {};
local v285 = {};
local u286 = 1;
v285[1], v285[2], v285[3], v285[4], v285[5] = "TimeScale_Start", "TimeScale Start", "number", function() -- Line: 653
    -- upvalues: u286 (copy)
    return u286;
end, "Pace at start, 0 to 1 (overrides the graph when set)";
local v287 = {};
local u288 = 1;
v287[1], v287[2], v287[3], v287[4], v287[5] = "TimeScale_End", "TimeScale End", "number", function() -- Line: 653
    -- upvalues: u288 (copy)
    return u288;
end, "Pace it eases to";
u284[1], u284[2], u284[3], u284[4], u284[5] = {
    "TimeScale",
    "TimeScale Graph",
    "NumberSequence",
    nil,
    "Its pace along its life (1 normal, 0.5 half, 0 frozen), Graph draws it",
    Unset = NumberSequence.new(1)
}, v285, v287, {
    "TimeScale_Duration",
    "TimeScale Duration",
    "number",

    function(p289) -- Line: 787
        -- upvalues: EffectMath (copy)
        return EffectMath.TimeScaleLength(p289);
    end,

    "Seconds Start → End (unset 0.1), or the graph\'s span (unset: its life)"
}, { "TimeScale_Curve", "TimeScale Curve", "curve", nil, "Start → End easing" };
local u290 = {};
local v291 = {
    Name = "Timing"
};
local v292 = {};
local v293 = {};
local u294 = 0;
v293[1], v293[2], v293[3], v293[4], v293[5] = "EmitDelay", "EmitDelay", "number", function() -- Line: 653
    -- upvalues: u294 (copy)
    return u294;
end, "Wait before it starts";
local v295 = {};
local u296 = 1;
v295[1], v295[2], v295[3], v295[4], v295[5] = "EmitCount", "EmitCount", "number", function() -- Line: 653
    -- upvalues: u296 (copy)
    return u296;
end, "Copies per emit";
v295.Integer = true;
local v297 = {};
local u298 = 0;
v297[1], v297[2], v297[3], v297[4], v297[5] = "EmitDuration", "EmitDuration", "number", function() -- Line: 653
    -- upvalues: u298 (copy)
    return u298;
end, "Seconds an emit keeps sending EmitCount, Rate times a second (0 = once, a VFXForge mesh needs ConstantVFX)";
local v299 = {};
local u300 = 5;
v299[1], v299[2], v299[3], v299[4], v299[5] = "Rate", "Rate", "number", function() -- Line: 653
    -- upvalues: u300 (copy)
    return u300;
end, "Sends a second while Enabled, or through EmitDuration";
local v301 = {};
local u302 = 0;
v301[1], v301[2], v301[3], v301[4], v301[5] = "DestroyDelay", "DestroyDelay", "number", function() -- Line: 653
    -- upvalues: u302 (copy)
    return u302;
end, "Seconds it stays at End";
local v303 = {};
local u304 = 1;
v303[1], v303[2], v303[3], v303[4], v303[5] = "Speed_Start", "Speed Start", "number", function() -- Line: 653
    -- upvalues: u304 (copy)
    return u304;
end, "Play speed at start (1 = normal)";
local v305 = {};
local u306 = 1;
v305[1], v305[2], v305[3], v305[4], v305[5] = "Speed_End", "Speed End", "number", function() -- Line: 653
    -- upvalues: u306 (copy)
    return u306;
end, "Play speed it eases to";
local v307 = {};
local u308 = 0.1;
v307[1], v307[2], v307[3], v307[4], v307[5] = "Speed_Duration", "Speed Duration", "number", function() -- Line: 653
    -- upvalues: u308 (copy)
    return u308;
end, "Seconds to reach Speed_End";
v292[1], v292[2], v292[3], v292[4], v292[5], v292[6], v292[7], v292[8], v292[9], v292[10] = {
    "EffectDuration",
    "EffectDuration",
    "NumberRange",

    function(p309) -- Line: 798
        local u310 = 1;

        local function u311() -- Line: 653
            -- upvalues: u310 (copy)
            return u310;
        end;

        local u312 = "Duration";
        local v314 = (function(p313) -- Line: 656
            -- upvalues: u312 (copy), u311 (copy)
            local Attribute = p313:GetAttribute(u312);

            if Attribute == nil then
                return u311(p313);
            end;

            return Attribute;
        end)(p309);

        if typeof(v314) == "number" then
            return NumberRange.new(v314);
        end;

        return v314;
    end,

    "Seconds Start → End (range = random)"
}, v293, v295, v297, v299, v301, v303, v305, v307, { "Speed_Curve", "Speed Curve", "curve", nil, "Speed easing" };
v291.Fields = v292;
local v315 = {
    Name = "Motion"
};
local v316 = {};
local v317 = {};
local u318 = false;
v317[1], v317[2], v317[3], v317[4], v317[5] = "SyncPosition", "SyncPosition", "boolean", function() -- Line: 653
    -- upvalues: u318 (copy)
    return u318;
end, "Copies follow the origin";
local v319 = {};
local u320 = Vector3.new(0, 0, 0);
v319[1], v319[2], v319[3], v319[4], v319[5] = "MinInitRot", "MinInitRot", "Vector3", function() -- Line: 653
    -- upvalues: u320 (copy)
    return u320;
end, "Random start rotation, min (°)";
local v321 = {};
local u322 = Vector3.new(0, 0, 0);
v321[1], v321[2], v321[3], v321[4], v321[5] = "MaxInitRot", "MaxInitRot", "Vector3", function() -- Line: 653
    -- upvalues: u322 (copy)
    return u322;
end, "Random start rotation, max (°)";
local v323 = {};
local u324 = Vector3.new(0, 0, 0);
v323[1], v323[2], v323[3], v323[4], v323[5] = "SpreadAngle", "SpreadAngle", "Vector3", function() -- Line: 653
    -- upvalues: u324 (copy)
    return u324;
end, "Random tilt per copy (°)";
local v325 = {};
local u326 = false;
v325[1], v325[2], v325[3], v325[4], v325[5] = "RotAroundOrigin", "RotAroundOrigin", "boolean", function() -- Line: 653
    -- upvalues: u326 (copy)
    return u326;
end, "Spin around the origin";
local v327 = {};
local NumberRange_new_ret3 = NumberRange.new(0);
v327[1], v327[2], v327[3], v327[4], v327[5] = "Part_RotSpeed_Start", "Part RotSpeed Start", "NumberRange", function() -- Line: 653
    -- upvalues: NumberRange_new_ret3 (copy)
    return NumberRange_new_ret3;
end, "Spin at start in rad/s (range = random)";
local v328 = {};
local NumberRange_new_ret4 = NumberRange.new(0);
v328[1], v328[2], v328[3], v328[4], v328[5] = "Part_RotSpeed_End", "Part RotSpeed End", "NumberRange", function() -- Line: 653
    -- upvalues: NumberRange_new_ret4 (copy)
    return NumberRange_new_ret4;
end, "Spin it eases to";
v316[1], v316[2], v316[3], v316[4], v316[5], v316[6], v316[7], v316[8], v316[9] = { "Part_CFrame_Curve", "Part CFrame Curve", "curve", nil, "Start → End move easing" }, v317, v319, v321, v323, v325, v327, v328, { "Part_RotSpeed_Curve", "Part RotSpeed Curve", "curve", nil, "Spin easing" };
v315.Fields = v316;
local v329 = {
    Name = "Around Part"
};
local v330 = {};
local v331 = {};
local u332 = false;
v331[1], v331[2], v331[3], v331[4], v331[5] = "AroundPart", "Enabled", "boolean", function() -- Line: 653
    -- upvalues: u332 (copy)
    return u332;
end, "Each copy starts around the part it\'s in";
local v333 = {};
local u334 = Vector3.new(0, 1, 0);
v333[1], v333[2], v333[3], v333[4], v333[5] = "Direction", "Direction", "Vector3", function() -- Line: 653
    -- upvalues: u334 (copy)
    return u334;
end, "Way they spread from the part (world)";
local v335 = {};
local u336 = 180;
v335[1], v335[2], v335[3], v335[4], v335[5] = "AroundPartSpreadAngle", "SpreadAngle", "number", function() -- Line: 653
    -- upvalues: u336 (copy)
    return u336;
end, "Degrees off Direction (180 = all around)";
local v337 = {};
local u338 = 4;
v337[1], v337[2], v337[3], v337[4], v337[5] = "RandomLengthMin", "RandomLengthMin", "number", function() -- Line: 653
    -- upvalues: u338 (copy)
    return u338;
end, "Least studs from the part";
local v339 = {};
local u340 = 8;
v339[1], v339[2], v339[3], v339[4], v339[5] = "RandomLengthMax", "RandomLengthMax", "number", function() -- Line: 653
    -- upvalues: u340 (copy)
    return u340;
end, "Most studs from the part";
v330[1], v330[2], v330[3], v330[4], v330[5] = v331, v333, v335, v337, v339;
v329.Fields = v330;
local v341 = {
    Name = "Look",
    Fields = {
        {
            "Part_Transparency_Start",
            "Part Transparency Start",
            "number",
            partDefault,
            "Transparency at start, past 1 or below 0 holds before it shows or fades"
        },
        {
            "Part_Transparency_End",
            "Part Transparency End",
            "number",
            partDefault,
            "Transparency at end, past 1 fades out early"
        },
        { "Part_Transparency_Curve", "Part Transparency Curve", "curve", nil, "Transparency easing" },
        { "Part_Size_Curve", "Part Size Curve", "curve", nil, "Size easing, Start → End" },
        {
            "Part_Color",
            "Part Color",
            "ColorSequence",
            nil,
            "Gradient over its life, Start and End take its first and last colours",
            Unset = ColorSequence.new(Color3.new(1, 1, 1)),
            MeshColor = true
        },
        { "Part_Color_Curve", "Part Color Curve", "curve", nil, "Color easing along the gradient, or Start → End (unset keeps Start\'s)" },
        { "Mesh_Scale_Curve", "Mesh Scale Curve", "curve", nil, "SpecialMesh Scale easing" }
    }
};
local v342 = {
    Name = "Decals",
    Decals = true
};
local v343 = {};
local v344 = {};
local u345 = "Transparency_Start";
local u346 = 0;
v344[1], v344[2], v344[3], v344[4], v344[5] = "Decal_Transparency_Start", "Decal Transparency Start", "number", function(p347) -- Line: 664
    -- upvalues: u345 (copy), u346 (copy)
    local Start = p347:FindFirstChild("Start");

    if Start then
        Start = Start:FindFirstChildWhichIsA("Decal");
    end;

    if Start then
        Start = Start:GetAttribute(u345);
    end;

    if typeof(Start) == "number" then
        return Start;
    end;

    return u346;
end, "Decal transparency at start, below 0 holds it solid a while";
v344.Mirror = "Transparency_Start";
local v348 = {};
local u349 = "Transparency_End";
local u350 = 1;
v348[1], v348[2], v348[3], v348[4], v348[5] = "Decal_Transparency_End", "Decal Transparency End", "number", function(p351) -- Line: 664
    -- upvalues: u349 (copy), u350 (copy)
    local Start = p351:FindFirstChild("Start");

    if Start then
        Start = Start:FindFirstChildWhichIsA("Decal");
    end;

    if Start then
        Start = Start:GetAttribute(u349);
    end;

    if typeof(Start) == "number" then
        return Start;
    end;

    return u350;
end, "Decal transparency at end, past 1 fades out early";
v348.Mirror = "Transparency_End";
local v352 = {};
local u353 = 0;
v352[1], v352[2], v352[3], v352[4], v352[5] = "FlipbookFadeOffset", "FlipbookFadeOffset", "number", function() -- Line: 653
    -- upvalues: u353 (copy)
    return u353;
end, "Extra time for a decal flipbook";
v343[1], v343[2], v343[3], v343[4], v343[5], v343[6] = v344, v348, {
    "Decal_Transparency_Curve",
    "Decal Transparency Curve",
    "curve",
    nil,
    "Decal fade easing",
    Mirror = "Transparency_Curve"
}, {
    "Decal_Color",
    "Decal Color",
    "ColorSequence",
    nil,
    "Gradient over its life (Start and End decals take its first and last colours)",
    Unset = ColorSequence.new(Color3.new(1, 1, 1)),
    DecalGradient = true
}, { "Decal_Color_Curve", "Decal Color Curve", "curve", nil, "Color easing along the gradient" }, v352;
v342.Fields = v343;
local v354 = {
    Name = "Flipbook",
    Flipbooks = true
};
local v355 = {};
local v356 = {};
local u357 = false;
v356[1], v356[2], v356[3], v356[4], v356[5] = "SyncDuration", "SyncDuration", "boolean", function() -- Line: 653
    -- upvalues: u357 (copy)
    return u357;
end, "Ends exactly when the mesh reaches End";
v356.Flipbooks = true;
v355[1], v355[2] = {
    "Flipbook_Change_Duration",
    "Duration",
    "number",
    nil,
    "Seconds it plays (unset: EffectDuration), SyncDuration overrides it",
    Shown = "EffectDuration",
    Flipbooks = true
}, v356;
v354.Fields = v355;
u290[1], u290[2], u290[3], u290[4], u290[5], u290[6], u290[7] = v291, {
    Name = "TimeScale",
    Fields = u279
}, v315, v329, v341, v342, v354;
local u358 = {};

local function forgeDefault(p359) -- Line: 867
    -- upvalues: u358 (copy), u10 (copy)
    local v360 = p359 and "Linear" or "OutCubic";

    if not u358[v360] then
        u358[v360] = u10.ReadForgeCurve(p359 and u10.ForgeLinear or u10.ForgeOutCubic);
    end;

    return u358[v360];
end;

function u10.ForgeData(p361, p362) -- Line: 872
    -- upvalues: u358 (copy), u10 (copy)
    if not (p362.ImportedCurve or p362.ForgeCurve) then
        return nil;
    end;

    local v363;

    if p362.Container then
        v363 = p361:FindFirstChild(p362.Container);

        if not (v363 and (v363:IsA("Configuration") and v363)) then
            v363 = nil;
        end;
    else
        v363 = p361;
    end;

    if v363 then
        v363 = v363:GetAttribute(p362.Key);
    end;

    if v363 == nil and p362.Mirror then
        v363 = p361:FindFirstChild("Start");

        if v363 then
            v363 = v363:FindFirstChildWhichIsA("Decal");
        end;

        if v363 then
            v363 = v363:GetAttribute(p362.Mirror);
        end;
    end;

    if v363 == nil then
        local Unset = p362.Unset;

        if not u358.OutCubic then
            u358.OutCubic = u10.ReadForgeCurve(u10.ForgeOutCubic);
        end;

        if Unset == u358.OutCubic then
            v363 = u10.ForgeOutCubic;
        end;
    end;

    return typeof(v363) == "string" and v363 and v363 or nil;
end;

local function placeholder(u364) -- Line: 886
    -- upvalues: u10 (copy)
    return function(p365) -- Line: 887
        -- upvalues: u364 (copy), u10 (ref)
        local v366 = u364(p365[1]);

        for i = 2, #p365 do
            if u364(p365[i]) ~= v366 then
                return "Default";
            end;

            local _ = i;
        end;

        return u10.Format(v366);
    end;
end;

local function specGroup(p367, p368, p369) -- Line: 893
    -- upvalues: u358 (copy), u10 (copy)
    local v370 = {};

    for _, v in p368 do
        local v371 = v[1];
        local v372 = v[3];
        local u373 = v[4];
        local v374 = {
            Native = true,
            NoReset = false,
            Key = v371,
            Label = v[2],
            Type = v372,
            Hint = v[5],
            Integer = v.Integer
        };
        local v375;

        if v372 == "curve" then
            v375 = nil;
        else
            v375 = v372 == "NumberSequence" and true or v372 == "ColorSequence" or nil;
        end;

        v374.Curve = v375;
        v374.MeshColor = v.MeshColor;
        v374.DecalGradient = v.DecalGradient;
        v374.Mirror = v.Mirror;

        if v372 == "curve" then
            v374.Type = "NumberSequence";
            v374.Curve = true;
            v374.Easing = true;
            v374.ForgeCurve = true;
            local Linear = v.Linear;
            local v376 = Linear and "Linear" or "OutCubic";

            if not u358[v376] then
                u358[v376] = u10.ReadForgeCurve(Linear and u10.ForgeLinear or u10.ForgeOutCubic);
            end;

            v374.Unset = u358[v376];
        elseif v.Unset == nil then
            if u373 then
                function v374.Placeholder(p377) -- Line: 887
                    -- upvalues: u373 (copy), u10 (ref)
                    local v378 = u373(p377[1]);

                    for i = 2, #p377 do
                        if u373(p377[i]) ~= v378 then
                            return "Default";
                        end;

                        local _ = i;
                    end;

                    return u10.Format(v378);
                end;
            elseif v.Shown then
                local Shown = v.Shown;

                function v374.Placeholder() -- Line: 653
                    -- upvalues: Shown (copy)
                    return Shown;
                end;
            end;
        else
            v374.Unset = v.Unset;
        end;

        v374.Flipbooks = v.Flipbooks;

        if not v.Flipbooks then
            p369[v371] = true;
        end;

        table.insert(v370, v374);
    end;

    return {
        Name = p367,
        Fields = v370
    };
end;

local u379 = {};
local v380 = {};
local u381 = 1;
v380[1], v380[2], v380[3], v380[4], v380[5] = "GroundColor_Mix", "Mix", "number", function() -- Line: 653
    -- upvalues: u381 (copy)
    return u381;
end, "1 ground color, 0 its own color";
local v382 = {};
local u383 = 20;
v382[1], v382[2], v382[3], v382[4], v382[5] = "GroundColor_Length", "Ray Length", "number", function() -- Line: 653
    -- upvalues: u383 (copy)
    return u383;
end, "How far the ray reaches";
u379[1], u379[2], u379[3], u379[4], u379[5] = {
    "GroundColor",
    "Ground Color",
    "boolean",
    nil,
    "Take the color of the surface its ray hits",
    Unset = false
}, v380, {
    "GroundColor_Direction",
    "Ray Direction",
    "Vector3",
    nil,
    "Where the ray points",
    Unset = Vector3.new(0, -1, 0)
}, {
    "GroundColor_Local",
    "Local Direction",
    "boolean",
    nil,
    "Ray Direction turns with Ray From",
    Unset = false
}, v382;
local u384 = {
    Key = "GroundColorFrom",
    Label = "Ray From",
    Type = "string",
    Native = true,
    Reference = true,
    Class = "Instance",
    AllowParent = true,
    NoReset = true,
    Origin = true,
    Hint = "Attachment or part the ray starts at (none: where it emits)"
};
local u385 = { {
        "Scale_Start",
        "Scale Start",
        "number",
        nil,
        "Rock size at the start of the line",
        Unset = 1
    }, {
        "Scale_End",
        "Scale End",
        "number",
        nil,
        "Rock size at the end of the line",
        Unset = 1
    } };

function u10.MeshType(p386) -- Line: 972
    -- upvalues: EffectRegistry (copy)
    if not p386:IsA("Model") or EffectRegistry.Kind(p386) ~= "Mesh" then
        return nil;
    end;

    local Start = p386:FindFirstChild("Start");

    return Start:IsA("MeshPart") and "MeshPart" or (Start:FindFirstChildWhichIsA("Decal") and "DecalMesh" or "PartMesh");
end;

local u387 = { "Decal", "Trail", "MeshPart", "SpecialMesh" };
u10.InfoLoaded = Instance.new("BindableEvent");
local u388 = {};

local function seconds(p389) -- Line: 1025
    return string.gsub(string.format("%.3f", p389), "%.?0+$", "");
end;

local function names(p390) -- Line: 1026
    local v391 = {};

    for i in p390 do
        table.insert(v391, i);
    end;

    table.sort(v391);

    if #v391 == 0 then
        return "None";
    end;

    if #v391 > 6 then
        return table.concat(v391, ", ", 1, 6) .. " … (" .. #v391 .. ")";
    end;

    return table.concat(v391, ", ");
end;

local function describeClip(p392) -- Line: 1034
    -- upvalues: names (copy)
    local v393 = 0;
    local v394 = 0;
    local v395 = {};
    local v396 = {};
    local v397 = p392:IsA("KeyframeSequence");

    if v397 then
        local Keyframes = p392:GetKeyframes();
        v394 = #Keyframes;

        for _, v in Keyframes do
            v393 = math.max(v393, v.Time);

            if v.Name ~= "Keyframe" then
                v395[v.Name] = true;
            end;

            for _, v2 in v:GetMarkers() do
                v395[v2.Name] = true;
            end;

            for _, descendant in v:GetDescendants() do
                if descendant:IsA("Pose") and (descendant.Weight > 0 and descendant.Name ~= "HumanoidRootPart") then
                    v396[descendant.Name] = true;
                end;
            end;
        end;
    else
        for _, descendant in p392:GetDescendants() do
            if descendant:IsA("FloatCurve") or descendant:IsA("RotationCurve") then
                local Keys = descendant:GetKeys();
                v394 = v394 + #Keys;

                if #Keys > 0 then
                    v393 = math.max(v393, Keys[#Keys].Time);
                end;

                local v398 = descendant:FindFirstAncestorWhichIsA("Folder");

                if v398 then
                    v396[v398.Name] = true;
                end;
            elseif descendant:IsA("MarkerCurve") then
                v395[descendant.Name] = true;

                for _, v in descendant:GetMarkers() do
                    v393 = math.max(v393, v.Time);
                end;
            end;
        end;
    end;

    local v399 = 0;

    for _ in v396 do
        v399 = v399 + 1;
    end;

    local v400 = {
        Type = p392.ClassName,
        Length = string.gsub(string.format("%.3f", v393), "%.?0+$", "") .. "s (" .. math.round(v393 * 60) .. " frames)",
        Priority = p392.Priority.Name,
        Looped = p392.Loop and "Yes" or "No"
    };
    local v401;

    if v397 then
        v401 = tostring(v394);
    else
        v401 = v394 .. " keys";
    end;

    v400.Keyframes = v401;
    v400.Events = names(v395);
    v400.Parts = tostring(v399);
    v400.HipHeight = not v397 and "—" or string.gsub(string.format("%.3f", p392.AuthoredHipHeight), "%.?0+$", "");
    v400.Status = v394 > 0 and "Loaded" or "No keys";
    v400.Count = v394;

    return v400;
end;

local u402 = setmetatable({}, {
    __mode = "k"
});

function u10.AnimationInfo(p403) -- Line: 1078
    -- upvalues: u402 (copy), describeClip (copy), u388 (copy), u10 (copy)
    if p403:IsA("AnimationClip") then
        local v404 = u402[p403];

        if v404 and os.clock() - v404.At < 1 then
            return v404.Info;
        end;

        local success2, result = pcall(describeClip, p403);
        local v405 = not success2 and {
            Status = "Error: " .. tostring(result)
        } or result;
        u402[p403] = {
            Info = v405,
            At = os.clock()
        };

        return v405;
    end;

    if not p403:IsA("Animation") then
        return {};
    end;

    local AnimationId = p403.AnimationId;

    if AnimationId == "" then
        return {
            Id = "None",
            Status = "No ID"
        };
    end;

    local v406 = u388[AnimationId];

    if v406 and (not v406.Failed or os.clock() - v406.Failed <= 20) then
        return v406;
    end;

    local u407 = {
        Status = "Loading…",
        Id = AnimationId
    };
    u388[AnimationId] = u407;
    task.spawn(function() -- Line: 1094
        -- upvalues: describeClip (ref), AnimationId (copy), u388 (ref), u407 (ref), u10 (ref)
        local u408 = nil;
        local u409 = nil;

        local function read(p410) -- Line: 1096
            -- upvalues: describeClip (ref), u408 (ref), u409 (ref)
            local success2, result = pcall(describeClip, p410);

            if success2 then
                u408 = result;
            else
                u409 = result;
            end;

            if success2 then
                success2 = result.Count > 0;
            end;

            return success2;
        end;

        local success2, result = pcall(function() -- Line: 1101
            -- upvalues: AnimationId (ref)
            return game:GetService("AnimationClipProvider"):GetAnimationClipAsync(AnimationId);
        end);

        if success2 and result then
            for i = 1, 8 do
                local success3, result2 = pcall(describeClip, result);

                if success3 then
                    u408 = result2;
                else
                    u409 = result2;
                end;

                if success3 then
                    success3 = result2.Count > 0;
                end;

                if success3 or i == 8 then
                    break;
                end;

                task.wait(0.25);
                local _ = i;
            end;
        else
            u409 = result;
        end;

        if not u408 or u408.Count <= 0 then
            local success3, result2 = pcall(function() -- Line: 1111
                -- upvalues: AnimationId (ref)
                return game:GetService("KeyframeSequenceProvider"):GetKeyframeSequenceAsync(AnimationId);
            end);

            if success3 and (result2 and #result2:GetKeyframes() > 0) then
                local success4, result3 = pcall(describeClip, result2);

                if success4 then
                    u408 = result3;
                else
                    u409 = result3;
                end;

                if success4 then
                    local _ = result3.Count > 0;
                end;
            end;
        end;

        if not u408 then
            local string_gsub_ret = string.gsub(tostring(u409), "^.-:%d+: ", "");
            u408 = {
                Status = string.find(string_gsub_ret, "failed to load", 1, true) and "Can\'t load" or "Failed: " .. string.sub(string_gsub_ret, 1, 40)
            };
        end;

        if u408.Count == nil or u408.Count == 0 then
            u408.Failed = os.clock();
        end;

        u408.Id = AnimationId;

        if u388[AnimationId] == u407 then
            u388[AnimationId] = u408;
        end;

        u10.InfoLoaded:Fire();
    end);

    return u407;
end;

local u411 = { {
        "Id",
        "AnimationId",
        "The asset it plays",
        Asset = true
    }, {
        "Status",
        "Status",
        "Clip load status",
        Asset = true
    }, { "Length", "Length", "One play at speed 1" }, { "Priority", "Priority", "Action4 > … > Action > Movement > Idle > Core" }, { "Looped", "Looped", "Loops on its own" }, { "Keyframes", "Keyframes", "Keyframes (or curve keys)" }, { "Events", "Markers", "Keyframe names and markers" }, { "Parts", "Parts", "Joints it moves" }, { "HipHeight", "AuthoredHipHeight", "Rig HipHeight it was made for" }, { "Type", "Type", "KeyframeSequence or CurveAnimation" } };
u10.TweenTemplates = {
    TweenProperty = true,
    TweenAttribute = true
};
local Color3_fromRGB_ret = Color3.fromRGB(183, 137, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(130, 225, 255);
local u412 = {
    number = true,
    boolean = true,
    Vector3 = true,
    Vector2 = true,
    Color3 = true,
    CFrame = true,
    UDim2 = true,
    NumberRange = true,
    NumberSequence = true,
    ColorSequence = true
};
local u413 = {
    { "BasePart", { "Transparency", "Size", "Color", "Position", "Orientation", "CFrame", "Reflectance" } },
    { "ParticleEmitter", { "Rate", "Size", "Transparency", "Color", "Speed", "Lifetime", "Brightness", "LightEmission", "LightInfluence", "Rotation", "RotSpeed", "SpreadAngle", "Acceleration", "Drag", "Squash", "TimeScale", "ZOffset", "VelocityInheritance", "FlipbookFramerate", "Enabled" } },
    { "Beam", { "Width0", "Width1", "Transparency", "Color", "Brightness", "LightEmission", "LightInfluence", "CurveSize0", "CurveSize1", "TextureLength", "TextureSpeed", "ZOffset", "Enabled" } },
    { "Trail", { "Transparency", "Color", "Lifetime", "WidthScale", "Brightness", "LightEmission", "LightInfluence", "MinLength", "MaxLength", "TextureLength", "Enabled" } },
    { "Light", { "Brightness", "Range", "Color", "Angle", "Enabled" } },
    { "Sound", { "Volume", "PlaybackSpeed", "RollOffMinDistance", "RollOffMaxDistance", "TimePosition" } },
    { "Decal", { "Transparency", "Color3", "UVOffset", "UVScale" } },
    { "Texture", { "OffsetStudsU", "OffsetStudsV", "StudsPerTileU", "StudsPerTileV" } },
    { "SpecialMesh", { "Scale", "Offset", "VertexColor" } },
    { "Attachment", { "Position", "Orientation", "CFrame" } },
    { "Highlight", { "FillTransparency", "OutlineTransparency", "FillColor", "OutlineColor", "Enabled" } },
    { "Fire", { "Size", "Heat", "Color", "SecondaryColor", "Enabled" } },
    { "Smoke", { "Size", "Opacity", "RiseVelocity", "Color", "Enabled" } },
    { "Sparkles", { "SparkleColor", "Enabled" } },
    { "ColorCorrectionEffect", { "Brightness", "Contrast", "Saturation", "TintColor", "Enabled" } },
    { "BloomEffect", { "Intensity", "Size", "Threshold", "Enabled" } },
    { "BlurEffect", { "Size", "Enabled" } },
    { "SunRaysEffect", { "Intensity", "Spread", "Enabled" } },
    { "DepthOfFieldEffect", { "FarIntensity", "FocusDistance", "InFocusRadius", "NearIntensity", "Enabled" } },
    { "Atmosphere", { "Density", "Offset", "Color", "Decay", "Glare", "Haze" } },
    { "Camera", { "FieldOfView" } },
    { "GuiObject", { "Size", "Position", "Rotation", "BackgroundTransparency", "BackgroundColor3" } },
    { "ImageLabel", { "ImageTransparency", "ImageColor3" } },
    { "ImageButton", { "ImageTransparency", "ImageColor3" } },
    { "TextLabel", { "TextTransparency", "TextColor3", "TextStrokeTransparency" } },
    { "TextButton", { "TextTransparency", "TextColor3", "TextStrokeTransparency" } },
    { "UIScale", { "Scale" } },
    { "UIStroke", { "Thickness", "Transparency", "Color" } },
    { "UIGradient", { "Offset", "Rotation", "Transparency", "Color" } },
    { "BillboardGui", { "Size", "StudsOffset", "ExtentsOffset" } },
    { "SurfaceGui", { "Brightness", "LightInfluence" } }
};

function u10.IsTween(p414) -- Line: 1185
    -- upvalues: EffectRegistry (copy)
    local v415 = EffectRegistry.Kind(p414);

    return v415 == "Tween" and true or v415 == "Randomizer";
end;

function u10.TweenAttributeMode(p416) -- Line: 1189
    return p416:HasTag("AttributeTweener") or p416:HasTag("AttributeRandomizer");
end;

function u10.TweenTarget(p417) -- Line: 1190
    -- upvalues: Adornee (copy)
    return Adornee.Target(p417);
end;

function u10.TweenValues(u418, u419, p420) -- Line: 1194
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v421;

    if p420 then
        v421 = u418:GetAttribute(u419);
    else
        local v422;
        v422, v421 = pcall(function() -- Line: 1198
            -- upvalues: u418 (copy), u419 (copy)
            return u418[u419];
        end);

        if v422 then
            if typeof(v421) == "Instance" or typeof(v421) == "RBXScriptSignal" then
                v422 = false;
            else
                v422 = type(v421) ~= "function";
            end;
        end;

        assert(v422, u418.ClassName .. " has no property " .. u419);
    end;

    if v421 == nil then
        return 0, 1;
    end;

    local v423 = typeof(v421);
    local v424 = string.find(u419, "Transparency", 1, true) ~= nil;

    if v423 == "number" then
        if v424 then
            if v421 < 1 then
                return v421, 1;
            end;

            return v421, 0;
        end;

        if v421 == 0 then
            return v421, 1;
        end;

        return v421, 0;
    end;

    if v423 == "NumberSequence" then
        return v421, NumberSequence.new(v424 and 1 or 0);
    end;

    if v423 == "Color3" then
        return v421, v421 == Color3_fromRGB_ret and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
    end;

    if v423 == "ColorSequence" then
        return v421, ColorSequence.new(Color3_fromRGB_ret);
    end;

    if v423 == "Vector3" or v423 == "Vector2" then
        return v421, v421 * 2;
    end;

    if v423 == "NumberRange" then
        return v421, NumberRange.new(v421.Min * 2, v421.Max * 2);
    end;

    if v423 == "CFrame" then
        return CFrame.identity, CFrame.new(0, 0, -5);
    end;

    if v423 == "boolean" then
        return v421, not v421;
    end;

    if v423 == "UDim" or (v423 == "UDim2" or (v423 == "string" or (v423 == "EnumItem" or (v423 == "BrickColor" or v423 == "Rect")))) then
        return v421, v421;
    end;

    error("Can\'t animate " .. u419 .. " (" .. v423 .. ")", 0);
end;

local u425 = {};

function u10.TweenChoices(p426) -- Line: 1217
    -- upvalues: u10 (copy), u412 (copy), u425 (copy), u413 (copy)
    local u427 = u10.TweenTarget(p426);

    if not (u427 and (u427 ~= workspace and u427 ~= game)) then
        return {};
    end;

    local u428 = {};
    local u429 = {};

    if u10.TweenAttributeMode(p426) then
        for i, v in u427:GetAttributes() do
            if u412[typeof(v)] and (i:sub(1, 1) ~= "_" and not i:match("^Is[A-Z]")) then
                table.insert(u428, i);
            end;
        end;

        table.sort(u428);

        return u428;
    end;

    local v430 = u425[u427.ClassName];

    if v430 then
        return table.clone(v430);
    end;

    local function add(u431) -- Line: 1230
        -- upvalues: u429 (copy), u427 (copy), u412 (ref), u428 (copy)
        if u429[u431] then
            return;
        end;

        u429[u431] = true;
        local success2, result = pcall(function() -- Line: 1233
            -- upvalues: u427 (ref), u431 (copy)
            return u427[u431];
        end);

        if success2 and u412[typeof(result)] then
            table.insert(u428, u431);
        end;
    end;

    for _, v in u413 do
        if u427:IsA(v[1]) then
            for _, v2 in v[2] do
                if not u429[v2] then
                    u429[v2] = true;
                    local success2, result = pcall(function() -- Line: 1233
                        -- upvalues: u427 (copy), v2 (copy)
                        return u427[v2];
                    end);

                    if success2 and u412[typeof(result)] then
                        table.insert(u428, v2);
                    end;
                end;
            end;
        end;
    end;

    if #u428 == 0 then
        pcall(function() -- Line: 1240
            -- upvalues: u427 (copy), u412 (ref), u429 (copy), u428 (copy)
            for _, v in game:GetService("ReflectionService"):GetPropertiesOfClass(u427.ClassName) do
                local Name = v.Name;

                if v.Permits and (v.Permits.Write ~= nil and (u412[v.Type and v.Type.ScriptType] and Name:match("^%u"))) then
                    if not u429[Name] then
                        u429[Name] = true;
                        local success2, result = pcall(function() -- Line: 1233
                            -- upvalues: u427 (ref), Name (copy)
                            return u427[Name];
                        end);

                        if success2 and u412[typeof(result)] then
                            table.insert(u428, Name);
                        end;
                    end;
                end;
            end;
        end);
    end;

    if #u428 > 0 then
        u425[u427.ClassName] = table.clone(u428);
    end;

    return u428;
end;

local u432 = {
    ShapeMode = { "Strike", "Jitter", "JitterScroll", "Scroll", "Smooth" },
    TargetMode = { "Directional", "Seek" },
    DisplacementMode = { "Local", "Global" },
    PosMode = { "Local", "Global" },
    ShapeDirection = { "Emitter", "Surface" },
    FilterType = { "Exclude", "Include" },
    DirMode = { "RigidLocal", "Follow", "Rotated" },
    Shape = { "Box", "Sphere", "Cylinder" },
    ShapeInOut = { "Outward", "Inward" },
    EmissionDirection = { "Top", "Bottom", "Front", "Back", "Left", "Right" }
};
local u433 = {
    Shape = { "Box", "Cylinder", "Sphere", "Disc" },
    ShapeStyle = { "Volume", "Surface" },
    ShapeFace = { "InAndOut", "Inward", "Outward" },
    EmissionDirection = { "Top", "Bottom", "Left", "Right", "Front", "Back" },
    FilterType = { "Exclude", "Include" },
    HitboxFilterType = { "Exclude", "Include" },
    GroundColorFilterType = { "Exclude", "Include" },
    Dissipate_Mode = { "None", "Retract", "Scale" },
    NestedEffectMode = { "None", "All", "Head", "Tail" },
    Fill_DepthMode = { "AlwaysOnTop", "Occluded" },
    ShapeMode = { "Jitter", "Smooth" },
    Flipbook_Mode = { "Once", "Loop", "PingPong", "Random" },
    UV_Mode = { "Once", "Loop", "PingPong" },
    Direction = { "In", "Out" }
};

function u10.Choices(p434, u435) -- Line: 1265
    -- upvalues: RayFilter (copy), u10 (copy), attachmentLabel (copy), ParticleRuntime (copy), u432 (copy), u68 (ref), u433 (copy)
    local u436 = p434[1];

    if not u436 then
        return nil;
    end;

    if u435.Saved then
        return function() -- Line: 1268
            -- upvalues: RayFilter (ref), u10 (ref), u436 (copy), u435 (copy)
            local v437 = { "None" };

            for _, v in RayFilter.Names() do
                table.insert(v437, v);
            end;

            local v438 = u10.Read(u436, u435);

            if typeof(v438) == "string" and (v438 ~= "" and not table.find(v437, v438)) then
                table.insert(v437, v438);
            end;

            table.insert(v437, u10.EditFilters);

            return v437;
        end;
    end;

    if u435.Tween then
        local v439 = u10.TweenChoices(u436);

        for i = 2, #p434 do
            local _ = i;
            local v440 = {};

            for _, v in u10.TweenChoices(p434[i]) do
                v440[v] = true;
            end;

            for i2 = #v439, 1, -1 do
                local v441;

                if v440[v439[i2]] then
                    v441 = i2;
                else
                    table.remove(v439, i2);
                    v441 = i2;
                end;
            end;
        end;

        if #v439 == 0 then
            return nil;
        end;

        for _, v in p434 do
            if not (u10.TweenTemplates[v.Name] or table.find(v439, v.Name)) then
                table.insert(v439, v.Name);
            end;
        end;

        return v439;
    end;

    if u435.Reference then
        return function() -- Line: 1294
            -- upvalues: u435 (copy), u436 (copy), u10 (ref), attachmentLabel (ref)
            local v442 = u435.Class or "Attachment";
            local v443 = { "None" };

            if v442 == "Attachment" then
                table.insert(v443, "New Attachment");
            end;

            local v444;

            if v442 == "Attachment" then
                local v445 = u436;
                v444 = v445:FindFirstAncestorWhichIsA("Model") or v445 or workspace;
            else
                v444 = workspace;
            end;

            local Parent = u436.Parent;
            local v446 = 0;

            for _, descendant in v444:GetDescendants() do
                if u10.Accepts(v442, descendant) and (descendant ~= Parent and descendant ~= u436) then
                    table.insert(v443, attachmentLabel(u436, descendant, v442));
                    v446 = v446 + 1;

                    if v446 >= 300 then
                        break;
                    end;
                end;
            end;

            local v447 = u10.Read(u436, u435);

            if v447 ~= "None" and not table.find(v443, v447) then
                table.insert(v443, v447);
            end;

            return v443;
        end;
    end;

    local v448 = u10.Read(u436, u435);
    local v449 = nil;

    if typeof(v448) == "EnumItem" then
        v449 = v448.EnumType:GetEnumItems();
    elseif u435.Particles then
        local v450 = ParticleRuntime.Binding(u436, u435.Key);
        local v451 = v450 and v450.Property and v450.Object[v450.Property];

        if typeof(v451) == "EnumItem" then
            v449 = {};

            for _, v in v451.EnumType:GetEnumItems() do
                table.insert(v449, v.Name);
            end;
        elseif u432[u435.Key] then
            v449 = table.clone(u432[u435.Key]);
        elseif u435.Key:match("LinkedTo$") and typeof(v448) == "string" then
            v449 = { "" };
            local v452 = u435.Key:gsub("LinkedTo$", "");
            local v453, v454, v455;

            if u68 then
                v453 = u68[u436];

                if v453 == nil then
                    v453 = ParticleRuntime.Read(u436);
                    u68[u436] = v453;
                end;

                v454 = nil;
                v455 = nil;
            else
                v453, v454, v455 = ParticleRuntime.Read(u436);
            end;

            for i, v in v453, v454, v455 do
                if i ~= v452 and (typeof(v) == "number" or (typeof(v) == "NumberRange" or typeof(v) == "NumberSequence")) then
                    local v456 = i;
                    local v457 = true;

                    for _, v2 in p434 do
                        local v458;

                        if u68 then
                            v458 = u68[v2];

                            if v458 == nil then
                                v458 = ParticleRuntime.Read(v2);
                                u68[v2] = v458;
                            end;
                        else
                            v458 = ParticleRuntime.Read(v2);
                        end;

                        if v458[v456] == nil then
                            v457 = false;
                            break;
                        end;
                    end;

                    if v457 then
                        table.insert(v449, v456);
                    end;
                end;
            end;

            table.sort(v449);
        end;
    elseif typeof(v448) == "string" then
        if u433[u435.Key] then
            v449 = table.clone(u433[u435.Key]);
        end;

        local v459 = u435.Key:match("EasingStyle$") and Enum.EasingStyle or u435.Key:match("EasingDirection$") and Enum.EasingDirection;

        if v459 then
            v449 = {};

            for _, v in v459:GetEnumItems() do
                table.insert(v449, v.Name);
            end;
        end;
    end;

    if v449 then
        for _, v in p434 do
            local v460 = u10.Read(v, u435);

            if v460 ~= nil and not table.find(v449, v460) then
                table.insert(v449, v460);
            end;
        end;
    end;

    return v449;
end;

local u461 = {
    Enabled = "Plays on its own until turned off",
    HighlightEnabled = "Highlight outline and fill",
    HighlightOutlineColor = "Outline color",
    HighlightOutlineTransparency = "0 solid, 1 hidden",
    HighlightFillColor = "Fill color",
    HighlightFillTransparency = "0 solid, 1 none",
    HighlightDepthMode = "Occluded hides it behind walls",
    Color = "Bolt color (start → end)",
    Thickness = "Bolt width",
    Length = "Reach without an end point",
    Transparency = "Transparency over its life",
    Brightness = "Color multiplier (> 1 glows)",
    ShapeMode = "Strike, Jitter, Smooth or Scroll",
    SegmentCount = "Segments per bolt",
    MaxRadius = "How far it bends off the line",
    Waves = "Bends along the bolt",
    Sag = "Droop like a slack cable",
    AnimationSpeed = "Shape change speed (0 = frozen)",
    Attachment0 = "Bolt start point",
    Attachment1 = "Bolt end point (empty: Length)",
    TargetMode = "Nearest target (Seek) or straight (Directional)",
    Raycast = "Stop at the first surface hit",
    FilterType = "Exclude skips the tag and Filter, Include hits only those",
    FilterName = "A filter saved in the game module",
    FilterTag = "A CollectionService tag the filter covers",
    Filter = "An object or folder the filter covers",
    SeekRadius = "Seek search radius",
    SeekRetarget = "Keep following the target",
    RetargetSpeed = "How fast it follows",
    Size = "Spawn area",
    Shape = "Spawn area shape",
    SpreadAngle = "Fire cone",
    EmissionDirection = "Face bolts leave from",
    ForkChance = "Branch chance per segment",
    ForkDepth = "Branch levels",
    ForkLengthScale = "Branch length vs. parent",
    HitVFXEnabled = "Impact effect where it lands",
    HitVFXDuration = "Impact effect length",
    HitCircleEnabled = "Neon ground circle where it lands",
    HitCircleWidth = "Width in studs (range = random)",
    HitCircleHeight = "Thickness in studs (range = random)",
    HitCircleGrowTime = "Seconds to grow (range = random)",
    HitCircleShrinkTime = "Seconds to shrink (range = random)",
    HitCircleTransparency = "Circle transparency over its life",
    EmitCount = "Bolts an emit sends at once",
    EmitDelay = "Wait before the first bolts",
    EmitDuration = "Seconds an emit keeps sending, Rate bolts a second (0 = EmitCount alone)",
    Rate = "Bolts a second while Enabled, or through EmitDuration",
    Lifetime = "Bolt lifetime",
    ColorOffsetSpeed = "Scroll colors along the bolt",
    CurveSize0 = "Bow near the start",
    CurveSize1 = "Bow near the end",
    MinRadius = "Minimum bend",
    Frequency = "Noise detail (higher = rougher)",
    MinThicknessMultiplier = "Thinnest segment (× Thickness)",
    MaxThicknessMultiplier = "Thickest segment (× Thickness)",
    PulseSpeed = "Pulse travel speed",
    PulseLength = "Pulse length (huge = whole bolt)",
    FadeLength = "Pulse edge softness",
    ContractFrom = "Shrink above this transparency",
    MinTransparency = "Transparency at the pulse peak",
    MaxTransparency = "Transparency outside the pulse",
    Amplitude = "Old bend (when Bend is unset)",
    JitterRate = "Old churn (when Anim Speed is unset)",
    ScrollSpeed = "Shape slide speed",
    GrowthSpeed = "Old reveal (when Pulse Speed is unset)"
};
local u462 = {
    {
        Name = "Lightning: Bolt",
        Fields = { { "Color", "Color" }, { "Thickness", "Thickness" }, { "Length", "Length" }, { "Transparency", "Transparency" }, { "Brightness", "Brightness" }, { "ShapeMode", "ShapeMode" }, { "SegmentCount", "SegmentCount" } }
    },
    {
        Name = "Lightning: Highlight",
        Fields = { { "HighlightEnabled", "Enabled" }, {
                "HighlightOutlineColor",
                "OutlineColor",
                When = "Highlight"
            }, {
                "HighlightOutlineTransparency",
                "OutlineTransparency",
                When = "Highlight"
            }, {
                "HighlightFillColor",
                "FillColor",
                When = "Highlight"
            }, {
                "HighlightFillTransparency",
                "FillTransparency",
                When = "Highlight"
            }, {
                "HighlightDepthMode",
                "DepthMode",
                When = "Highlight"
            } }
    },
    {
        Name = "Lightning: Shape",
        Fields = { { "MaxRadius", "MaxRadius" }, { "Waves", "Waves" }, { "Sag", "Sag" }, { "AnimationSpeed", "AnimationSpeed" }, {
                "Amplitude",
                "Amplitude",
                When = "LegacyRadius"
            } }
    },
    {
        Name = "Lightning: Ends",
        Fields = { {
                "Attachment0",
                "Attachment0",
                Source = "reference"
            }, {
                "Attachment1",
                "Attachment1",
                Source = "reference"
            }, { "TargetMode", "TargetMode" }, {
                "Raycast",
                "Raycast",
                When = "Directional"
            }, {
                "SeekRadius",
                "SeekRadius",
                When = "Seek"
            }, {
                "SeekRetarget",
                "SeekRetarget",
                When = "Seek"
            }, {
                "RetargetSpeed",
                "RetargetSpeed",
                When = "Retarget"
            }, {
                "FilterType",
                "Filter Type",
                When = "Ray"
            }, {
                "FilterName",
                "Saved Filter",
                When = "Ray",
                Saved = true
            }, {
                "FilterTag",
                "Filter Tag",
                When = "Ray"
            }, {
                "Filter",
                "Filter",
                Source = "reference",
                Class = "Instance",
                When = "Ray"
            }, {
                "Size",
                "Size",
                Source = "property"
            }, { "Shape", "Shape" }, { "SpreadAngle", "SpreadAngle" }, { "EmissionDirection", "EmissionDirection" } }
    },
    {
        Name = "Lightning: Timing",
        Fields = { {
                "Enabled",
                "Enabled",
                Source = "switch"
            }, { "EmitCount", "EmitCount" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "Rate", "Rate" }, { "Lifetime", "Lifetime" }, {
                "VoidEmitterBlackList",
                "VoidEmitterBlackList",
                Source = "attribute"
            }, {
                "VoidEmitterTimeScaleBlackList",
                "VoidEmitterTimeScaleBlackList",
                Source = "attribute"
            } }
    },
    {
        Name = "Lightning: Forks",
        Fields = { { "ForkChance", "ForkChance" }, { "ForkDepth", "ForkDepth" }, { "ForkLengthScale", "ForkLengthScale" } }
    },
    {
        Name = "Lightning: Hit",
        Fields = { {
                "HitVFXEnabled",
                "HitVFXEnabled",
                Source = "attribute"
            }, {
                "HitVFXDuration",
                "HitVFXDuration",
                Source = "attribute",
                When = "Hit"
            }, {
                "HitCircleEnabled",
                "HitCircleEnabled",
                Source = "attribute"
            }, {
                "HitCircleWidth",
                "HitCircleWidth",
                Source = "attribute",
                When = "Circle"
            }, {
                "HitCircleHeight",
                "HitCircleHeight",
                Source = "attribute",
                When = "Circle"
            }, {
                "HitCircleGrowTime",
                "HitCircleGrowTime",
                Source = "attribute",
                When = "Circle"
            }, {
                "HitCircleShrinkTime",
                "HitCircleShrinkTime",
                Source = "attribute",
                When = "Circle"
            }, {
                "HitCircleTransparency",
                "HitCircleTransparency",
                Source = "attribute",
                When = "Circle"
            } }
    },
    {
        Name = "Lightning: Advanced",
        Fields = { { "ColorOffsetSpeed", "ColorOffsetSpeed" }, { "CurveSize0", "CurveSize0" }, { "CurveSize1", "CurveSize1" }, { "MinRadius", "MinRadius" }, { "Frequency", "Frequency" }, { "MinThicknessMultiplier", "MinThicknessMultiplier" }, { "MaxThicknessMultiplier", "MaxThicknessMultiplier" }, { "PulseSpeed", "PulseSpeed" }, { "PulseLength", "PulseLength" }, { "FadeLength", "FadeLength" }, { "ContractFrom", "ContractFrom" }, { "MinTransparency", "MinTransparency" }, { "MaxTransparency", "MaxTransparency" }, {
                "ScrollSpeed",
                "ScrollSpeed",
                When = "Smooth"
            }, {
                "JitterRate",
                "JitterRate",
                When = "LegacyMotion"
            }, {
                "GrowthSpeed",
                "GrowthSpeed",
                When = "LegacyPulse"
            } }
    }
};
local u463 = {
    EmissionMode = true,
    HitCircleSize = true
};
local u464 = {
    CurveSize0 = 0,
    CurveSize1 = 0,
    MinRadius = 0,
    MaxRadius = 2.4,
    Frequency = 1,
    AnimationSpeed = 7,
    MinThicknessMultiplier = 1,
    MaxThicknessMultiplier = 1,
    MinTransparency = 0,
    MaxTransparency = 1,
    PulseSpeed = 0,
    PulseLength = 1000000,
    FadeLength = 0.2,
    ContractFrom = 2,
    ColorOffsetSpeed = 0,
    Raycast = false,
    FilterType = "Exclude",
    FilterName = "",
    FilterTag = ""
};

local function otherGroup(p465, p466, p467, p468, p469) -- Line: 1488
    -- upvalues: hidden (copy), u9 (copy), resetDefault (copy)
    local v470 = {};

    for i in p466[1]:GetAttributes() do
        if not (p467[i] or hidden(i)) then
            table.insert(v470, i);
        end;
    end;

    table.sort(v470);
    local v471 = {};

    for _, v in v470 do
        local Attribute = p466[1]:GetAttribute(v);
        local v472 = typeof(Attribute);

        if u9[v472] then
            local v473 = v;
            local v474 = true;

            for i = 2, #p466 do
                if typeof(p466[i]:GetAttribute(v473)) ~= v472 then
                    v474 = false;
                    break;
                end;

                local _ = i;
            end;

            if v474 then
                local v475;

                if v472 == "string" and (v473:match("_Curve$") ~= nil and #Attribute >= 48) then
                    v475 = #Attribute % 24 == 0;
                else
                    v475 = false;
                end;

                local v476 = {
                    Native = true,
                    Key = v473,
                    Label = v473:gsub("_", " "),
                    Type = v475 and "NumberSequence" or v472,
                    ImportedCurve = v475,
                    Curve = v475 or (v472 == "NumberSequence" and true or v472 == "ColorSequence"),
                    Hint = p468 and (p468[v473] or "Attribute") or "Attribute"
                };
                v476.Easing = v473:match("_Curve$") ~= nil and v476.Type == "NumberSequence" and true or nil;

                if not v475 then
                    v476.Default = resetDefault(p466, v476);
                end;

                v476.NoReset = v476.Default == nil;

                if v472 == "EnumItem" then
                    v476.Choices = Attribute.EnumType:GetEnumItems();
                end;

                if p469 == "" or string.find(string.lower(p465 .. " " .. v473 .. " " .. v476.Label), p469, 1, true) then
                    table.insert(v471, v476);
                end;
            end;
        end;
    end;

    return #v471 > 0 and {
        Name = p465,
        Fields = v471
    } or nil;
end;

local function lightningGroups(p477, p478) -- Line: 1514
    -- upvalues: u68 (ref), ParticleRuntime (copy), u10 (copy), u123 (copy), shaped (copy), u48 (copy), u464 (copy), attachmentLabel (copy), u462 (copy), u9 (copy), u461 (copy), NO_TAG (copy), u463 (copy), otherGroup (copy)
    local u479 = {};

    for _, v in p477 do
        local v480;

        if u68 then
            v480 = u68[v];

            if v480 == nil then
                v480 = ParticleRuntime.Read(v);
                u68[v] = v480;
            end;
        else
            v480 = ParticleRuntime.Read(v);
        end;

        u479[v] = v480;
    end;

    local u481 = u10.Pristine and u10.Pristine(p477[1]);
    local u482;

    if u481 then
        local v483;

        if u68 then
            v483 = u68[u481];

            if v483 == nil then
                v483 = ParticleRuntime.Read(u481);
                u68[u481] = v483;
            end;
        else
            v483 = ParticleRuntime.Read(u481);
        end;

        u482 = v483 or {};
    else
        u482 = {};
    end;

    local function fallback(p484, p485) -- Line: 1519
        -- upvalues: u123 (ref), shaped (ref), u48 (ref), u481 (copy), u464 (ref), u482 (copy)
        if p485 == "switch" or u123[p484] then
            return false;
        end;

        if p485 ~= "attribute" then
            local v486 = u464[p484];

            if v486 == nil then
                v486 = u482[p484];
            end;

            return v486;
        end;

        local v487 = u48[p484];
        local v488 = u481 and u481:GetAttribute(p484);

        return shaped(v487, v488);
    end;

    local function v500(p489, p490, p491, p492) -- Line: 1526
        -- upvalues: attachmentLabel (ref), u48 (ref), u479 (copy), u123 (ref), u481 (copy), u464 (ref), u482 (copy)
        if p491 == "property" then
            return p489[p490];
        end;

        if p491 == "reference" then
            local v493 = p489:FindFirstChild(p490);

            return attachmentLabel(p489, v493 and (v493:IsA("ObjectValue") and v493.Value) or nil, p492);
        end;

        if p491 ~= "switch" then
            local v494;

            if p491 == "attribute" then
                local v495 = u48[p490];
                v494 = p489:GetAttribute(p490);

                if v495 and typeof(v494) == "number" then
                    if v495 == "NumberRange" then
                        v494 = NumberRange.new(v494);
                    else
                        v494 = NumberSequence.new(v494);
                    end;
                end;
            else
                v494 = u479[p489][p490];
            end;

            if v494 == nil then
                if p491 == "switch" or u123[p490] then
                    return false;
                end;

                if p491 == "attribute" then
                    local v496 = u48[p490];
                    local v497 = u481 and u481:GetAttribute(p490);

                    if not v496 or typeof(v497) ~= "number" then
                        return v497;
                    end;

                    if v496 == "NumberRange" then
                        return NumberRange.new(v497);
                    end;

                    return NumberSequence.new(v497);
                end;

                v494 = u464[p490];

                if v494 == nil then
                    v494 = u482[p490];
                end;
            end;

            return v494;
        end;

        if p489:GetAttribute("Enabled") == true then
            return true;
        end;

        local v498 = p489:FindFirstChild("VFXGodSettings") or p489:FindFirstChild("PartIcleProperties");

        if not (v498 and (v498:IsA("Configuration") and v498)) then
            v498 = nil;
        end;

        local v499;

        if v498 == nil then
            v499 = false;
        else
            v499 = v498:GetAttribute("Enabled") == true;
        end;

        return v499;
    end;

    local v501 = false;
    local v502 = false;
    local v503 = false;
    local v504 = false;
    local v505 = false;
    local v506 = false;
    local v507 = false;
    local v508 = false;
    local v509 = false;
    local v510 = false;
    local v511 = false;

    for _, v in p477 do
        local v512 = u479[v];
        v501 = v501 or v512.TargetMode == "Seek";
        v503 = v503 or v512.TargetMode ~= "Seek";
        v511 = v511 or (v512.TargetMode == "Seek" and true or v512.Raycast == true);

        if not v506 then
            if v512.TargetMode == "Seek" then
                v506 = v512.SeekRetarget == true;
            else
                v506 = false;
            end;
        end;

        v509 = v509 or v:GetAttribute("HitVFXEnabled") ~= false;
        v507 = v507 or v:GetAttribute("HitCircleEnabled") ~= false;
        v505 = v505 or v512.ShapeMode ~= "Jitter";
        v510 = v510 or v512.MaxRadius == nil;
        v502 = v502 or v512.AnimationSpeed == nil;
        v508 = v508 or v512.PulseSpeed == nil;
        v504 = v504 or v512.HighlightEnabled == true;
    end;

    local string_lower_ret = string.lower(p478 or "");
    local v513 = {};

    for _, v in u462 do
        local v514 = v;
        local v515 = {};

        for _, v2 in v.Fields do
            local v516 = v2[1];
            local Source = v2.Source;

            if not (Source == "reference" and #p477 ~= 1 or (v2.When == "Seek" and not v501 or (v2.When == "Retarget" and not v506 or (v2.When == "Hit" and not v509 or (v2.When == "Smooth" and not v505 or (v2.When == "LegacyRadius" and not v510 or (v2.When == "LegacyMotion" and not v502 or (v2.When == "LegacyPulse" and not v508 or (v2.When == "Highlight" and not v504 or (v2.When == "Circle" and not v507 or (v2.When == "Directional" and not v503 or v2.When == "Ray" and not v511))))))))))) then
                local v517 = v500(p477[1], v516, Source, v2.Class);
                local v518 = typeof(v517);

                if v517 ~= nil and u9[v518] then
                    local v519 = v2;
                    local v520 = true;

                    for i = 2, #p477 do
                        local v521 = v500(p477[i], v516, Source, v519.Class);

                        if typeof(v521) ~= v518 then
                            v520 = false;
                            break;
                        end;

                        local _ = i;
                    end;

                    if v520 then
                        local v522 = {
                            Native = true,
                            Key = v516,
                            Label = v519[2],
                            Type = v518,
                            Particles = Source == nil,
                            Property = Source == "property",
                            Reference = Source == "reference",
                            Switch = Source == "switch",
                            Class = v519.Class,
                            AllowParent = v516 == "Filter" and true or nil,
                            NoReset = Source == "property" and true or Source == "reference",
                            Curve = v518 == "NumberSequence" and true or v518 == "ColorSequence"
                        };
                        local v523;

                        if Source == nil then
                            v523 = "Particles/" .. v516 or nil;
                        else
                            v523 = nil;
                        end;

                        v522.Id = v523;
                        v522.Shape = u48[v516];
                        v522.Hint = u123[v516] or (u461[v516] or "Lightning setting");

                        if Source == "attribute" then
                            local v524;

                            if Source == "switch" or u123[v516] then
                                v524 = false;
                            elseif Source == "attribute" then
                                local v525 = u48[v516];

                                if u481 then
                                    v524 = u481:GetAttribute(v516);
                                else
                                    v524 = u481;
                                end;

                                if v525 and typeof(v524) == "number" then
                                    if v525 == "NumberRange" then
                                        v524 = NumberRange.new(v524);
                                    else
                                        v524 = NumberSequence.new(v524);
                                    end;
                                end;
                            else
                                v524 = u464[v516];

                                if v524 == nil then
                                    v524 = u482[v516];
                                end;
                            end;

                            v522.Unset = v524;
                        end;

                        if v516 == "FilterTag" then
                            v522.Placeholder = NO_TAG;
                        end;

                        if v519.Saved then
                            v522.Saved = true;
                            v522.TypeKey = "FilterType";
                        end;

                        if not v522.NoReset then
                            local v526;

                            if Source == "switch" or u123[v516] then
                                v526 = false;
                            elseif Source == "attribute" then
                                local v527 = u48[v516];

                                if u481 then
                                    v526 = u481:GetAttribute(v516);
                                else
                                    v526 = u481;
                                end;

                                if v527 and typeof(v526) == "number" then
                                    if v527 == "NumberRange" then
                                        v526 = NumberRange.new(v526);
                                    else
                                        v526 = NumberSequence.new(v526);
                                    end;
                                end;
                            else
                                v526 = u464[v516];

                                if v526 == nil then
                                    v526 = u482[v516];
                                end;
                            end;

                            if v526 == nil or typeof(v526) ~= v518 then
                                v522.NoReset = true;
                            else
                                v522.Default = v526;
                            end;
                        end;

                        if v516 == "EmitCount" then
                            v522.Integer = true;
                        end;

                        v522.Choices = u10.Choices(p477, v522);

                        if string_lower_ret == "" or string.find(string.lower(v514.Name .. " " .. v516 .. " " .. v522.Label), string_lower_ret, 1, true) then
                            table.insert(v515, v522);
                        end;
                    end;
                end;
            end;
        end;

        local v528 = nil;

        if v514.Name == "Lightning: Highlight" then
            for _, v2 in p477 do
                v528 = v528 or ParticleRuntime.HighlightWarning(u479[v2], v2);
            end;
        end;

        if #v515 > 0 then
            table.insert(v513, {
                Name = v514.Name,
                Fields = v515,
                Warning = v528
            });
        end;
    end;

    local table_clone_ret = table.clone(u463);

    for _, v in u462 do
        for _, v2 in v.Fields do
            table_clone_ret[v2[1]] = true;
        end;
    end;

    local v529 = otherGroup("Lightning: Other", p477, table_clone_ret, u461, string_lower_ret);

    if v529 then
        table.insert(v513, v529);
    end;

    return v513;
end;

local u530 = {
    AfterImage = { {
            Name = "After Image: Type",
            Fields = { { "Mode", "Mode" } }
        }, {
            Name = "After Image: Look",
            Fields = { { "Color", "Color" }, {
                    "Transparency",
                    "Transparency",
                    When = "Model"
                }, {
                    "Material",
                    "Material",
                    When = "Model"
                }, {
                    "SizeScale",
                    "SizeScale",
                    When = "Model"
                } }
        }, {
            Name = "After Image: Timing",
            Fields = { { "Enabled", "Enabled" }, { "EffectDuration", "EffectDuration" }, { "Interval", "Interval" }, { "DisappearTime", "DisappearTime" }, { "EmitDelay", "EmitDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
        } },
    OutlineRim = { {
            Name = "Outline Rim: Look",
            Fields = { { "Color", "Color" }, { "ColorCycle", "ColorCycle" }, { "Transparency", "Transparency" }, { "Material", "Material" } }
        }, {
            Name = "Outline Rim: Shape",
            Fields = { { "Thickness", "Thickness" }, { "Push", "Push" }, { "Rotation", "Rotation" } }
        }, {
            Name = "Outline Rim: Timing",
            Fields = { { "Enabled", "Enabled" }, { "EffectDuration", "EffectDuration" }, { "EmitDelay", "EmitDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
        } },
    Charge = { {
            Name = "Charge: Timing",
            Fields = { { "Enabled", "Enabled" }, { "EmitCount", "EmitCount" }, { "Rate", "Rate" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "EffectDuration", "EffectDuration" }, { "DestroyDelay", "DestroyDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
        }, {
            Name = "Charge: Path",
            Fields = { { "Direction", "Direction" }, { "Range", "Range" }, { "SpreadAngle", "SpreadAngle" }, { "Bend", "Bend" }, { "Easing_Curve", "Easing Curve" }, { "FacePath", "FacePath" }, { "SyncPosition", "SyncPosition" } }
        } },
    MeshTrail = {
        {
            Name = "Mesh Trail: Timing",
            Fields = { { "Enabled", "Enabled" }, { "Rate", "Rate" }, { "Spacing", "Spacing" }, { "EmitCount", "EmitCount" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "Lifetime", "Lifetime" }, { "MaxCopies", "MaxCopies" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
        },
        {
            Name = "Mesh Trail: Look",
            Fields = { { "Scale_Start", "Scale Start" }, { "Scale_End", "Scale End" }, { "Scale_Curve", "Scale Curve" }, { "Transparency_Start", "Transparency Start" }, { "Transparency_End", "Transparency End" } }
        },
        {
            Name = "Mesh Trail: Motion",
            Fields = { { "Spread", "Spread" }, { "Rotation", "Rotation" }, { "RotSpeed", "RotSpeed" }, { "Velocity", "Velocity" }, { "SpreadAngle", "SpreadAngle" }, { "Acceleration", "Acceleration" }, { "Drag", "Drag" }, { "SyncPosition", "SyncPosition" } }
        },
        {
            Name = "Mesh Trail: Highlight",
            Fields = { { "HighlightEnabled", "Enabled" }, { "HighlightFillColor", "FillColor" }, { "HighlightFillTransparency", "FillTransparency" }, { "HighlightOutlineColor", "OutlineColor" }, { "HighlightOutlineTransparency", "OutlineTransparency" }, { "HighlightDepthMode", "DepthMode" } }
        }
    },
    Hide = { {
            Name = "Hide: Timing",
            Fields = { { "Enabled", "Enabled" }, { "EffectDuration", "EffectDuration" }, { "EmitDuration", "EmitDuration" }, { "EmitDelay", "EmitDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
        } },
    ColorTint = { {
            Name = "Color Tint: Look",
            Fields = { { "Color", "Color" } }
        }, {
            Name = "Color Tint: Timing",
            Fields = { { "Enabled", "Enabled" }, { "EffectDuration", "EffectDuration" }, { "EmitDuration", "EmitDuration" }, { "EmitDelay", "EmitDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
        } },
    Scatter = { {
            Name = "Scatter: Timing",
            Fields = { { "Enabled", "Enabled" }, { "EmitCount", "EmitCount" }, { "Rate", "Rate" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "DestroyDelay", "DestroyDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
        }, {
            Name = "Scatter: Shape",
            Fields = { { "Volume", "Volume" }, { "Rotation", "Rotation" } }
        } }
};
local u531 = {
    AfterImage = EffectAfterImage.Defaults,
    OutlineRim = EffectOutlineRim.Defaults,
    Hide = EffectHide.Defaults,
    ColorTint = EffectColorTint.Defaults,
    Charge = EffectCharge.Defaults,
    MeshTrail = EffectMeshTrail.Defaults,
    Scatter = EffectScatter.Defaults
};

local function opaque(p532) -- Line: 1671
    if typeof(p532) == "NumberRange" then
        return p532.Max <= 0;
    end;

    return typeof(p532) ~= "number" and true or p532 <= 0;
end;

local function burstHighlightWarning(p533, p534) -- Line: 1677
    for _, v in p533 do
        local v535 = p534(v, "Transparency_Start");
        local v536;

        if typeof(v535) == "NumberRange" then
            v536 = v535.Max <= 0;
        else
            v536 = typeof(v535) ~= "number" and true or v535 <= 0;
        end;

        if v536 then
            local v537 = p534(v, "Transparency_End");

            if typeof(v537) == "NumberRange" then
                v536 = v537.Max <= 0;
            else
                v536 = typeof(v537) ~= "number" and true or v537 <= 0;
            end;
        end;

        if p534(v, "HighlightEnabled") == true and not v536 then
            return "Only shows while Transparency is 0";
        end;
    end;

    return nil;
end;

local function burstFields(p538, p539) -- Line: 1686
    -- upvalues: EffectBurst (copy), burstHighlightWarning (copy)
    local v540 = EffectBurst.Names[p538];

    return {
        {
            Name = v540 .. ": Timing",
            Fields = { { "Enabled", "Enabled" }, { "EmitCount", "EmitCount" }, { "Rate", "Rate" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "Lifetime", "Lifetime" }, { "MaxCount", "MaxCount" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
        },
        {
            Name = v540 .. ": Shape",
            Fields = p539
        },
        {
            Name = v540 .. ": Look",
            Fields = { { "Color", "Color" }, { "Material", "Material" }, { "Transparency_Start", "Transparency Start" }, { "Transparency_End", "Transparency End" }, { "Transparency_Curve", "Transparency Curve" } }
        },
        {
            Name = v540 .. ": Highlight",
            Warning = burstHighlightWarning,
            Fields = { { "HighlightEnabled", "Enabled" }, { "HighlightFillColor", "FillColor" }, { "HighlightFillTransparency", "FillTransparency" }, { "HighlightOutlineColor", "OutlineColor" }, { "HighlightOutlineTransparency", "OutlineTransparency" }, { "HighlightDepthMode", "DepthMode" } }
        }
    };
end;

u530.SparkBurst = burstFields(
    "SparkBurst",
    { { "Range", "Range" }, { "Radius", "Radius" }, { "SpreadAngle", "SpreadAngle" }, { "Move_Curve", "Move Curve" }, { "Length_Start", "Length Start" }, { "Length_End", "Length End" }, { "Width_Start", "Width Start" }, { "Width_End", "Width End" }, { "Size_Curve", "Size Curve" }, { "SyncPosition", "SyncPosition" } }
);
u530.SpikeBurst = burstFields(
    "SpikeBurst",
    { { "Range", "Range" }, { "SpreadAngle", "SpreadAngle" }, { "Extend", "Extend" }, { "Retract", "Retract" }, { "Move_Curve", "Move Curve" }, { "Thickness_Start", "Thickness Start" }, { "Thickness_End", "Thickness End" }, { "Size_Curve", "Size Curve" }, { "SyncPosition", "SyncPosition" } }
);
u530.RisingOrbs = burstFields(
    "RisingOrbs",
    { { "Spread", "Spread" }, { "Direction", "Direction" }, { "Range", "Range" }, { "Move_Curve", "Move Curve" }, { "Sway", "Sway" }, { "SwaySpeed", "SwaySpeed" }, { "Size_Start", "Size Start" }, { "Size_End", "Size End" }, { "Size_Curve", "Size Curve" }, { "SyncPosition", "SyncPosition" } }
);
u530.RockBurst = {
    {
        Name = "Rock Burst: Timing",
        Fields = { { "Enabled", "Enabled" }, { "EmitCount", "EmitCount" }, { "Rate", "Rate" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "Lifetime", "Lifetime" }, { "MaxCount", "MaxCount" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" }, { "VoidEmitterTimeScaleBlackList", "VoidEmitterTimeScaleBlackList" } }
    },
    {
        Name = "Rock Burst: Rocks",
        Fields = { { "MinSize", "MinSize" }, { "MaxSize", "MaxSize" }, { "EndScale", "EndScale" }, { "Size_Curve", "Size Curve" }, { "Spin", "Spin" } }
    },
    {
        Name = "Rock Burst: Launch",
        Fields = { { "MinRadius", "MinRadius" }, { "MaxRadius", "MaxRadius" }, { "Height", "Height" }, { "Direction", "Direction" }, { "SpreadAngle", "SpreadAngle" }, { "Velocity", "Velocity" }, { "Gravity", "Gravity" }, { "Drag", "Drag" } }
    },
    {
        Name = "Rock Burst: Ground",
        Fields = { { "OnGround", "OnGround" }, { "Inherit", "Inherit" }, { "Collide", "Collide" }, { "Bounciness", "Bounciness" }, { "Friction", "Friction" } }
    },
    {
        Name = "Rock Burst: Break",
        Fields = { { "BreakAmount", "BreakAmount" }, { "BreakChance", "BreakChance" }, { "BreakScale", "BreakScale" }, { "BreakVelocity", "BreakVelocity" }, { "BreakKeep", "BreakKeep" } }
    },
    {
        Name = "Rock Burst: Trail",
        Fields = { {
                "TrailLifetime",
                "TrailLifetime",
                When = "TrailAttributes"
            }, {
                "TrailWidth",
                "TrailWidth",
                When = "TrailAttributes"
            }, {
                "TrailMatch",
                "TrailMatch",
                When = "Trail"
            }, {
                "TrailColor",
                "TrailColor",
                When = "TrailAttributes"
            }, {
                "TrailTransparency",
                "TrailTransparency",
                When = "TrailAttributes"
            } }
    },
    {
        Name = "Rock Burst: Look",
        Fields = { { "Color", "Color" }, { "Material", "Material" }, { "Transparency_Start", "Transparency Start" }, { "Transparency_End", "Transparency End" }, { "Transparency_Curve", "Transparency Curve" } }
    },
    {
        Name = "Rock Burst: Highlight",
        Warning = burstHighlightWarning,
        Fields = { { "HighlightEnabled", "Enabled" }, { "HighlightFillColor", "FillColor" }, { "HighlightFillTransparency", "FillTransparency" }, { "HighlightOutlineColor", "OutlineColor" }, { "HighlightOutlineTransparency", "OutlineTransparency" }, { "HighlightDepthMode", "DepthMode" } }
    }
};
local u541 = {
    AfterImage = "After Image",
    OutlineRim = "Outline Rim",
    Hide = "Hide",
    ColorTint = "Color Tint",
    Charge = "Charge",
    MeshTrail = "Mesh Trail",
    Scatter = "Scatter"
};

local function beamGroups(p542) -- Line: 967
    -- upvalues: u148 (copy), specGroup (copy)
    local v543 = {};

    for _, v in u148 do
        local v544 = specGroup("Beam: " .. v.Name, v.Fields, p542);
        table.insert(v543, v544);
    end;

    return v543;
end;

local function animationGroup(p545) -- Line: 1137
    -- upvalues: u411 (copy)
    local v546 = true;

    for _, v in p545 do
        if not v:IsA("Animation") then
            v546 = false;
            break;
        end;
    end;

    local v547 = {};

    for _, v in u411 do
        if not v.Asset or v546 then
            table.insert(v547, {
                Type = "string",
                Native = true,
                ReadOnly = true,
                NoReset = true,
                Key = "Animation_" .. v[1],
                Label = v[2],
                Info = v[1],
                Hint = v[3] .. " (read-only)"
            });
        end;
    end;

    return {
        Name = "Animation",
        Fields = v547
    };
end;

local u548 = {
    EmitCount = 1,
    EmitDelay = 0,
    EmitDuration = 0
};
local u549 = {
    {
        Name = "Emission",
        Keys = { "Enabled", "Rate", "Lifetime", "PartLife", "Timescale", "TotalKeyFrames", "Pool" }
    },
    {
        Name = "Look",
        Keys = { "Color", "Brightness", "Transparency", "Scale", "SizeX", "SizeY", "SizeZ", "PLColor", "PLRange", "PLBrightness", "ZOffset", "Orientation", "FlipbookMode", "FlipbookFramerate", "FlipbookReverse", "FlipbookStartRandom" }
    },
    {
        Name = "Beam",
        Keys = { "Width0", "Width1", "CurveSize0", "CurveSize1", "Segments", "LightEmission", "TextureLength", "TextureSpeed" }
    },
    {
        Name = "Highlight",
        Strip = "Highlight",
        Keys = { "HighlightEnabled", "HighlightFillColor", "HighlightFillTransparency", "HighlightOutlineColor", "HighlightOutlineTransparency", "HighlightDepthMode" }
    },
    {
        Name = "Motion",
        Keys = { "SyncPosition", "Speed", "Acceleration", "AccelStrength", "AccelerationTowardsInstance", "Drag", "Turbulence", "TurbulenceFrequency", "EmissionDirection", "SpreadAngle", "DirMode", "VelocityVectored", "InvertMotion", "LookAtInitially", "PosMode", "RotMode", "RotOrder", "UseShape", "Shape", "ShapeDirection", "ShapeInOut", "ShapePartial" }
    },
    {
        Name = "Bolt Shape",
        Keys = { "Thickness", "Length", "SegmentCount", "Amplitude", "AmplitudeDecay", "Waves", "Sag", "SagShape", "ShapeMode" }
    },
    {
        Name = "Bolt Motion",
        Keys = { "JitterRate", "ScrollSpeed", "GrowthSpeed", "DisplacementMode" }
    },
    {
        Name = "Bolt Target",
        Keys = { "TargetMode", "SeekRadius", "SeekBias", "SeekRetarget", "RetargetSpeed" }
    },
    {
        Name = "Bolt Forks",
        Keys = { "ForkChance", "ForkDepth", "ForkLengthScale" }
    },
    {
        Name = "Debris",
        Keys = { "BurstMode", "ChunkCount", "ChunkScale", "Bounciness", "Friction", "Gravity", "InheritFloor", "SettleSpeed", "SinkOut", "TumbleSpeed" }
    },
    {
        Name = "Camera",
        Keys = { "ShakeAmplitude", "ShakeRotAmplitude", "ShakeFrequency", "ShakeFalloff" }
    },
    {
        Name = "Options",
        Keys = {}
    }
};
local u550 = {
    Key = "TimeScale",
    Label = "TimeScale",
    Type = "number",
    Property = true,
    Native = true,
    NoReset = true,
    Hint = "Base pace, 0 to 1 (the graph and Start → End multiply it)"
};
local u551 = {
    Animation = true,
    KeyframeSequence = true,
    CurveAnimation = true
};

local function groundGroupOf(p552, p553) -- Line: 926
    -- upvalues: specGroup (copy), u379 (copy), filterGroup (copy), u384 (copy)
    local v554 = specGroup("Ground Color", u379, p553);
    local v555 = filterGroup("Ground Color", "GroundColor", p553, #p552 == 1);

    for _, v in p552 do
        if v:GetAttribute("GroundColor") ~= true then
            v554.Fields = { v554.Fields[1] };

            return v554;
        end;
    end;

    if #p552 == 1 then
        table.insert(v554.Fields, 3, table.clone(u384));
    end;

    for _, v in v555.Fields do
        table.insert(v554.Fields, v);
    end;

    return v554;
end;

local function lineGroupOf(p556, p557) -- Line: 947
    -- upvalues: EffectRegistry (copy), specGroup (copy), u385 (copy)
    for _, v in p556 do
        if EffectRegistry.Kind(v) ~= "Shockwave" or (not v.Parent or v.Parent.Name ~= "Lines") then
            return nil;
        end;
    end;

    local v558 = specGroup("Rock Line: Size", u385, p557);
    local v559 = true;

    for _, v in p556 do
        if typeof(v:GetAttribute("Scale_Curve")) ~= "NumberSequence" then
            v559 = false;
            break;
        end;
    end;

    if v559 then
        table.insert(v558.Fields, {
            Key = "Scale_Curve",
            Label = "Scale Curve",
            Type = "NumberSequence",
            Native = true,
            Curve = true,
            Easing = true,
            NoReset = true,
            Hint = "How the size grows along the line"
        });
        p557.Scale_Curve = true;
    end;

    return v558;
end;

local function meshGroups(p560, p561) -- Line: 979
    -- upvalues: u10 (copy), u290 (copy), specGroup (copy), decalSplit (copy)
    local v562 = u10.MeshType(p560[1]);
    local v563 = true;
    local v564 = true;

    for _, v in p560 do
        v562 = u10.MeshType(v) ~= v562 and "Mesh" or v562;
        local Start = v:FindFirstChild("Start");

        if not (Start and Start:FindFirstChildWhichIsA("Decal")) then
            v563 = false;
        end;

        if #u10.StartFlipbooks(v) == 0 then
            v564 = false;
        end;
    end;

    local v565 = {};

    for _, v in u290 do
        if not (v.Decals and not v563 or v.Flipbooks and not v564) then
            local v566 = specGroup(v562 .. ": " .. v.Name, v.Fields, p561);
            table.insert(v565, v566);
        end;
    end;

    local Start = p560[1]:FindFirstChild("Start");
    local End = p560[1]:FindFirstChild("End");
    local v567;

    if Start then
        v567 = Start:FindFirstChildWhichIsA("Decal");
    else
        v567 = Start;
    end;

    local v568;

    if End then
        v568 = End:FindFirstChildWhichIsA("Decal");
    else
        v568 = End;
    end;

    for _, v in v565 do
        for _, v2 in v.Fields do
            if v2.MeshColor and (Start and (End and (Start:IsA("BasePart") and End:IsA("BasePart")))) then
                v2.Unset = ColorSequence.new(Start.Color, End.Color);
            elseif v2.DecalGradient and v567 then
                local v569 = decalSplit(v567);
                local ColorSequence_new = ColorSequence.new;
                local v570;

                if v568 then
                    v570 = decalSplit(v568) or v569;
                else
                    v570 = v569;
                end;

                v2.Unset = ColorSequence_new(v569, v570);
            elseif v2.Mirror and (v2.ForgeCurve and v567) then
                local Attribute = v567:GetAttribute(v2.Mirror);

                if typeof(Attribute) == "NumberSequence" then
                    v2.Unset = Attribute;
                elseif typeof(Attribute) == "string" then
                    v2.Unset = u10.ReadForgeCurve(Attribute) or v2.Unset;
                end;
            end;
        end;
    end;

    return v565;
end;

local u571 = {
    EmitCount = true,
    MaxCopies = true
};

local function flipbookHolder(p572) -- Line: 1014
    -- upvalues: EffectRegistry (copy), u387 (copy)
    local v573 = EffectRegistry.Kind(p572) == "Mesh";

    for _, v in u387 do
        if p572:IsA(v) then
            v573 = true;
            break;
        end;
    end;

    if not v573 then
        return false;
    end;

    local v574;

    if p572:GetAttribute("FlipbookTextures") == nil and p572:GetAttribute("FlipbookEnabled") == nil then
        v574 = p572:IsA("Decal") and p572:FindFirstChildWhichIsA("Decal") ~= nil;
    else
        v574 = true;
    end;

    return v574;
end;

local function attributeSection(p575) -- Line: 619
    local string_lower_ret = string.lower(p575);

    return string_lower_ret:find("hitvfx", 1, true) and "Shape" or ((string_lower_ret:find("emit", 1, true) or (string_lower_ret:find("repeat", 1, true) or (string_lower_ret:find("delay", 1, true) or (string_lower_ret:find("duration", 1, true) or (string_lower_ret:find("lifetime", 1, true) or (string_lower_ret:find("interval", 1, true) or (string_lower_ret:find("rate", 1, true) or (string_lower_ret:find("timescale", 1, true) or string_lower_ret == "enabled")))))))) and "Timing" or ((string_lower_ret:find("color", 1, true) or (string_lower_ret:find("transparency", 1, true) or (string_lower_ret:find("size", 1, true) or (string_lower_ret:find("scale", 1, true) or (string_lower_ret:find("brightness", 1, true) or (string_lower_ret:find("light", 1, true) or (string_lower_ret:find("texture", 1, true) or (string_lower_ret:find("width", 1, true) or (string_lower_ret:find("material", 1, true) or (string_lower_ret:find("fade", 1, true) or string_lower_ret:find("tint", 1, true))))))))))) and "Look" or ((string_lower_ret:find("speed", 1, true) or (string_lower_ret:find("spin", 1, true) or (string_lower_ret:find("rotation", 1, true) or (string_lower_ret:find("velocity", 1, true) or (string_lower_ret:find("accel", 1, true) or (string_lower_ret:find("gravity", 1, true) or (string_lower_ret:find("drag", 1, true) or (string_lower_ret:find("position", 1, true) or (string_lower_ret:find("offset", 1, true) or string_lower_ret:find("turbulence", 1, true)))))))))) and "Motion" or ((string_lower_ret:find("shape", 1, true) or (string_lower_ret:find("target", 1, true) or (string_lower_ret:find("ray", 1, true) or (string_lower_ret:find("seek", 1, true) or (string_lower_ret:find("fork", 1, true) or (string_lower_ret:find("hit", 1, true) or (string_lower_ret:find("collision", 1, true) or (string_lower_ret:find("surface", 1, true) or (string_lower_ret:find("spread", 1, true) or (string_lower_ret:find("direction", 1, true) or string_lower_ret:find("filter", 1, true))))))))))) and "Shape" or "Other"))));
end;

for i, v in EffectBurst.Names do
    u541[i] = v;
    u531[i] = EffectBurst.Defaults[i];
end;

u571.MaxCount = true;
local u576 = {
    EffectDuration = NumberRange.new(1),
    EmitDelay = 0,
    Enabled = false,
    VoidEmitterBlackList = false,
    VoidEmitterTimeScaleBlackList = false
};
local u577 = {
    EmitCount = true,
    EmitDuration = true,
    Rate = true,
    StartColor = true,
    FinalColor = true,
    ColorA = true,
    ColorB = true
};
local u578 = {
    RockBurst = { "Radius" }
};
local Name = Adornee.Name;

local function adorneeGroup(p579, p580, p581) -- Line: 1806
    -- upvalues: Name (copy), EffectRegistry (copy)
    p581[Name] = true;
    local v582 = {
        {
            Type = "boolean",
            Native = true,
            Unset = false,
            Default = false,
            Adornee = true,
            Hint = "Plays on what its Adornee ObjectValue points at",
            Key = Name,
            Label = Name
        }
    };
    local v583;

    if #p580 == 1 then
        v583 = p580[1];
    else
        v583 = nil;
    end;

    if v583 and v583:GetAttribute(Name) == true then
        local v584 = EffectRegistry.Kind(v583);
        table.insert(v582, {
            Label = "Value",
            Type = "string",
            Native = true,
            Reference = true,
            AllowParent = true,
            NoReset = true,
            Hint = "What it plays on",
            Key = Name .. ".Value",
            Child = Name,
            Class = (v584 == "PositionAttach" or v584 == "CFrameAttach") and "BasePart" or "Instance"
        });
    end;

    return {
        Name = p579,
        Fields = v582
    };
end;

function u10.AdorneeSynced(p585) -- Line: 1838
    -- upvalues: Name (copy)
    local v586 = p585:FindFirstChild(Name);

    if p585:GetAttribute(Name) == true then
        return v586 ~= nil;
    end;

    local v587 = v586 and v586:IsA("ObjectValue") and v586.Value == nil;

    return not v587;
end;

function u10.SyncAdornee(p588) -- Line: 1845
    -- upvalues: u10 (copy), Name (copy)
    if u10.AdorneeSynced(p588) then
        return;
    end;

    local v589 = p588:FindFirstChild(Name);

    if v589 then
        v589:Destroy();

        return;
    end;

    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Name = Name;
    ObjectValue.Parent = p588;
end;

local function searched(p590, p591) -- Line: 1858
    local v592 = {};

    for _, v in p590.Fields do
        if p591 == "" or string.find(string.lower(p590.Name .. " " .. v.Key .. " " .. v.Label), p591, 1, true) then
            table.insert(v592, v);
        end;
    end;

    return #v592 ~= 0 and {
        Name = p590.Name,
        Fields = v592
    } or nil;
end;

local function overlayGroups(p593, p594, p595) -- Line: 1871
    -- upvalues: u531 (copy), u126 (copy), u576 (copy), EffectRocks (copy), u530 (copy), u9 (copy), u123 (copy), EffectAfterImage (copy), u433 (copy), Highlight (copy), u571 (copy), resetDefault (copy), EffectRegistry (copy), searched (copy), adorneeGroup (copy), u541 (copy), specGroup (copy), u279 (copy), u12 (copy), filterGroup (copy), u10 (copy), u577 (copy), u578 (copy), otherGroup (copy)
    local u596 = u531[p594];
    local v597 = u126[p594] or {};

    local function unsetValue(p598) -- Line: 1873
        -- upvalues: u596 (copy), u576 (ref)
        local v599 = u596[p598];

        if v599 == nil then
            v599 = u576[p598];
        end;

        return v599;
    end;

    local function v602(p600, p601) -- Line: 1878
        -- upvalues: u596 (copy), u576 (ref)
        local Attribute = p600:GetAttribute(p601);

        if Attribute == nil then
            Attribute = u596[p601];

            if Attribute == nil then
                Attribute = u576[p601];
            end;
        end;

        return Attribute;
    end;

    local v603 = true;

    if p594 == "AfterImage" then
        for _, v in p593 do
            local Attribute = v:GetAttribute("Mode");

            if Attribute == nil then
                Attribute = u596.Mode;

                if Attribute == nil then
                    Attribute = u576.Mode;
                end;
            end;

            if Attribute ~= "Model" then
                v603 = false;
                break;
            end;
        end;
    end;

    local v604 = p594 == "RockBurst";
    local v605 = p594 == "RockBurst";

    if p594 == "RockBurst" then
        for _, v in p593 do
            local v606 = EffectRocks.TrailSource(v);

            if v604 then
                v604 = v606 ~= nil;
            end;

            if v605 then
                v605 = v606 == "Attributes";
            end;
        end;
    end;

    local string_lower_ret = string.lower(p595 or "");
    local v607 = {};

    for _, v in u530[p594] do
        local v608 = v;
        local v609 = {};

        for _, v2 in v.Fields do
            local v610 = v2[1];

            if not (v2.When == "Model" and not v603 or (v2.When == "Trail" and not v604 or v2.When == "TrailAttributes" and not v605)) then
                local Attribute = p593[1]:GetAttribute(v610);

                if Attribute == nil then
                    Attribute = u596[v610];

                    if Attribute == nil then
                        Attribute = u576[v610];
                    end;
                end;

                local v611 = typeof(Attribute);

                if Attribute ~= nil and u9[v611] then
                    local v612 = v2;
                    local v613 = true;

                    for i = 2, #p593 do
                        local Attribute2 = p593[i]:GetAttribute(v610);

                        if Attribute2 == nil then
                            Attribute2 = u596[v610];

                            if Attribute2 == nil then
                                Attribute2 = u576[v610];
                            end;
                        end;

                        if typeof(Attribute2) ~= v611 then
                            v613 = false;
                            break;
                        end;

                        local _ = i;
                    end;

                    if v613 then
                        local v614 = {
                            Native = true,
                            Key = v610,
                            Label = v612[2],
                            Type = v611,
                            Curve = v611 == "NumberSequence" and true or v611 == "ColorSequence"
                        };
                        local v615 = u596[v610];

                        if v615 == nil then
                            v615 = u576[v610];
                        end;

                        v614.Unset = v615;
                        v614.Hint = u123[v610] or (v597[v610] or "Attribute");

                        if v610 == "Mode" then
                            v614.Choices = table.clone(EffectAfterImage.Modes);
                        elseif v611 == "EnumItem" then
                            v614.Choices = Attribute.EnumType:GetEnumItems();
                        elseif v611 == "string" and u433[v610] then
                            v614.Choices = table.clone(u433[v610]);
                        elseif v610 == "HighlightDepthMode" then
                            v614.Choices = table.clone(Highlight.DepthModes);
                        end;

                        v614.Easing = v610:match("_Curve$") ~= nil and v611 == "NumberSequence" and true or nil;
                        v614.Integer = u571[v610];
                        local v616;

                        if p594 == "RockBurst" then
                            v616 = EffectRocks.Fallback;
                        else
                            v616 = nil;
                        end;

                        v614.Fallback = v616;
                        v614.Default = resetDefault(p593, v614);
                        v614.NoReset = v614.Default == nil;

                        if string_lower_ret == "" or string.find(string.lower(v608.Name .. " " .. v610 .. " " .. v614.Label), string_lower_ret, 1, true) then
                            table.insert(v609, v614);
                        end;
                    end;
                end;
            end;
        end;

        if #v609 > 0 then
            local v617;

            if v608.Warning then
                v617 = v608.Warning(p593, v602);
            else
                v617 = nil;
            end;

            table.insert(v607, {
                Name = v608.Name,
                Fields = v609,
                Warning = v617
            });
        end;
    end;

    local v618 = {};
    local v619 = EffectRegistry.Drivers[p594] and searched(adorneeGroup((u541[p594] or p594) .. ": Adornee", p593, v618), string_lower_ret);

    if v619 then
        table.insert(v607, v619);
    end;

    local v620 = {};
    local v621 = EffectRegistry.Paced[p594] and searched(specGroup((u541[p594] or p594) .. ": TimeScale", u279, v620), string_lower_ret);

    if v621 then
        table.insert(v607, v621);
    end;

    local v622 = {};

    if u12[p594] then
        local v623 = filterGroup(u541[p594] or p594, u12[p594], v622, #p593 == 1);

        for _, v in v623.Fields do
            v.Choices = u10.Choices(p593, v);
        end;

        local v624 = searched(v623, string_lower_ret);

        if v624 then
            table.insert(v607, v624);
        end;
    end;

    local table_clone_ret = table.clone(u577);

    for _, v in u578[p594] or {} do
        table_clone_ret[v] = true;
    end;

    for i in v620 do
        table_clone_ret[i] = true;
    end;

    for i in v622 do
        table_clone_ret[i] = true;
    end;

    for i in v618 do
        table_clone_ret[i] = true;
    end;

    for _, v in u530[p594] do
        for _, v2 in v.Fields do
            table_clone_ret[v2[1]] = true;
        end;
    end;

    local v625 = otherGroup((u541[p594] or p594) .. ": Other", p593, table_clone_ret, v597, string_lower_ret);

    if v625 then
        table.insert(v607, v625);
    end;

    return v607;
end;

local u626 = nil;

local function buildGroups(p627, p628) -- Line: 1971
    -- upvalues: EffectRegistry (copy), u530 (copy), overlayGroups (copy), ParticleRuntime (copy), lightningGroups (copy), u123 (copy), u551 (copy), animationGroup (copy), beamGroups (copy), u10 (copy), meshGroups (copy), specGroup (copy), u626 (ref), u279 (copy), u284 (copy), u550 (copy), success (copy), flipbookHolder (copy), decalColorGroup (copy), u232 (copy), u251 (copy), adorneeGroup (copy), u12 (copy), filterGroup (copy), groundGroupOf (copy), lineGroupOf (copy), resetDefault (copy), u548 (copy), u8 (copy), u126 (copy), hidden (copy), u9 (copy), attributeSection (copy), particlesRead (copy), debrisFilterGroup (copy), u549 (copy)
    if #p627 == 0 then
        return {};
    end;

    local v629 = EffectRegistry.Kind(p627[1]);

    if u530[v629] then
        for i = 2, #p627 do
            if EffectRegistry.Kind(p627[i]) ~= v629 then
                v629 = nil;
                break;
            end;

            local _ = i;
        end;

        if v629 then
            return overlayGroups(p627, v629, p628);
        end;
    end;

    local v630 = true;

    for _, v in p627 do
        if not ParticleRuntime.IsEmitter(v) or v:GetAttribute("IsLightning") ~= true then
            v630 = false;
            break;
        end;
    end;

    if v630 then
        return lightningGroups(p627, p628);
    end;

    local v631 = {
        Name = "Emit",
        Fields = {}
    };
    local v632 = {
        Name = "Properties",
        Fields = {}
    };
    local v633 = {};
    local v634 = { v631, v632 };
    local v635 = true;

    for _, v in p627 do
        if EffectRegistry.Kind(v) == nil and not ParticleRuntime.IsEmitter(v) then
            v635 = false;
            break;
        end;
    end;

    if v635 then
        local v636 = nil or "VoidEmitterBlackList";
        table.insert(v631.Fields, {
            Type = "boolean",
            Native = true,
            Unset = false,
            Default = false,
            Key = v636,
            Label = v636,
            Hint = u123[v636]
        });
        v633.VoidEmitterBlackList = true;
    end;

    local v637 = "VoidEmitterTimeScaleBlackList" or "VoidEmitterBlackList";
    table.insert(v631.Fields, {
        Type = "boolean",
        Native = true,
        Unset = false,
        Default = false,
        Key = v637,
        Label = v637,
        Hint = u123[v637]
    });
    v633.VoidEmitterTimeScaleBlackList = true;
    local v638 = true;

    for _, v in p627 do
        if not u551[v.ClassName] then
            v638 = false;
            break;
        end;
    end;

    if v638 then
        local v639 = animationGroup(p627);
        table.insert(v634, 1, v639);
    end;

    local v640 = true;

    for _, v in p627 do
        if not v:IsA("Beam") then
            v640 = false;
            break;
        end;
    end;

    if v640 then
        for i, v in beamGroups(v633) do
            table.insert(v634, 1 + i, v);
        end;
    end;

    local v641 = 0;
    local v642 = true;

    for _, v in p627 do
        if not u10.MeshType(v) then
            v642 = false;
            break;
        end;
    end;

    if v642 then
        for i, v in meshGroups(p627, v633) do
            table.insert(v634, 1 + i, v);
            v641 = i;
        end;
    end;

    local v643 = EffectRegistry.Kind(p627[1]);

    for _, v in p627 do
        if EffectRegistry.Kind(v) ~= v643 then
            v643 = nil;
        end;
    end;

    local v644;

    if v643 and (v643 ~= "Mesh" and EffectRegistry.Paced[v643]) then
        v644 = specGroup(u626(v643) .. ": TimeScale", u279, v633);
    else
        v644 = nil;
    end;

    local v645 = true;

    for _, v in p627 do
        if v.ClassName ~= "ParticleEmitter" then
            v645 = false;
            break;
        end;
    end;

    if v645 then
        v644 = specGroup("TimeScale", u284, v633);
        table.insert(v644.Fields, 1, table.clone(u550));
    end;

    local v646 = success;
    local v647 = not v640;
    local v648 = true;

    for _, v in p627 do
        if v647 and not flipbookHolder(v) then
            v647 = false;
        end;

        if not v:IsA("Decal") then
            v648 = false;
            v646 = false;
        end;
    end;

    local v649 = v641 + 2;

    if v648 then
        local v650 = decalColorGroup(v633);
        table.insert(v634, v649, v650);
        v649 = v649 + 1;
    end;

    if v647 then
        local v651 = specGroup("Flipbook", u232, v633);
        table.insert(v634, v649, v651);
        v649 = v649 + 1;
    end;

    if v646 then
        local v652 = specGroup("Decal: UV", u251, v633);
        table.insert(v634, v649, v652);
    end;

    local v653 = true;

    for _, v in p627 do
        if not u10.IsTween(v) then
            v653 = false;
            break;
        end;
    end;

    local v654;

    if v653 then
        local v655 = u10.TweenAttributeMode(p627[1]);
        local v656 = u10.TweenTarget(p627[1]);
        v654 = {
            Name = "Tween",
            Fields = {
                {
                    Key = "TweenKey",
                    Type = "string",
                    Native = true,
                    Tween = true,
                    NoReset = true,
                    Label = v655 and "Attribute" or "Property",
                    Hint = "Animates on " .. (v656 and (v656 ~= workspace and v656 ~= game) and (v656.Name or "its target") or "its target")
                }
            }
        };
        table.insert(v634, 1, v654);
    else
        v654 = nil;
    end;

    local v657;

    if #p627 == 1 then
        v657 = EffectRegistry.Kind(p627[1]) or nil;
    else
        v657 = nil;
    end;

    if v657 == "PositionAttach" or v657 == "CFrameAttach" then
        table.insert(v634, 1, {
            Name = "Attach",
            Fields = { {
                    Key = "AttachTo",
                    Label = "AttachTo",
                    Type = "string",
                    Native = true,
                    Reference = true,
                    Class = "Follow",
                    NoReset = true,
                    Hint = "What it follows, Offset is the gap"
                } }
        });
    end;

    local v658 = true;

    for _, v in p627 do
        if not EffectRegistry.Drivers[EffectRegistry.Kind(v)] then
            v658 = false;
            break;
        end;
    end;

    if v658 then
        local v659 = adorneeGroup("Adornee", p627, v633);
        table.insert(v634, ((v654 or (v657 == "PositionAttach" or v657 == "CFrameAttach")) and 1 or 0) + 1, v659);
    end;

    local v660 = p627[1];
    local v661;

    if v660:IsA("Attachment") and v660:HasTag("Shockwave") then
        v661 = "Shockwave";
    else
        v661 = EffectRegistry.Kind(v660);

        if v661 ~= "Lightning" and v661 ~= "Path" then
            v661 = nil;
        end;
    end;

    for i = 2, #p627 do
        local v662 = p627[i];
        local v663;

        if v662:IsA("Attachment") and v662:HasTag("Shockwave") then
            v663 = "Shockwave";
        else
            v663 = EffectRegistry.Kind(v662);

            if v663 ~= "Lightning" and v663 ~= "Path" then
                v663 = nil;
            end;
        end;

        if v663 ~= v661 then
            v661 = nil;
            break;
        end;

        local _ = i;
    end;

    local v664;

    if v661 and u12[v661] then
        v664 = filterGroup(u626(v661), u12[v661], v633, #p627 == 1);
    else
        v664 = nil;
    end;

    local v665;

    if v645 then
        v665 = groundGroupOf(p627, v633);
    else
        v665 = nil;
    end;

    local v666 = lineGroupOf(p627, v633);
    local v667 = {};

    for _, v in { "Timing", "Look", "Motion", "Shape", "Other" } do
        v667[v] = {
            Name = v .. " Attributes",
            Fields = {}
        };
    end;

    for _, v in { "EmitCount", "EmitDelay", "EmitDuration" } do
        if not v633[v] then
            local v668 = v;
            local v669 = true;

            for _, v2 in p627 do
                local Attribute = v2:GetAttribute(v668);

                if not (v2:IsA("ParticleEmitter") or (ParticleRuntime.IsEmitter(v2) or typeof(Attribute) == "number")) then
                    v669 = false;
                end;

                if Attribute ~= nil and typeof(Attribute) ~= "number" then
                    v669 = false;
                end;
            end;

            if v669 then
                local v670 = true;

                for _, v2 in p627 do
                    if not (v2:IsA("ParticleEmitter") or ParticleRuntime.IsEmitter(v2)) then
                        v670 = false;
                        break;
                    end;
                end;

                local v671 = {
                    Type = "number",
                    Native = true,
                    Key = v668,
                    Label = v668:gsub("_", " "),
                    Integer = v668 == "EmitCount",
                    Hint = v670 and "Attribute (Reset removes it)" or "Attribute"
                };

                if not v670 then
                    v671.Default = resetDefault(p627, v671) or u548[v668];
                end;

                table.insert(v631.Fields, v671);
                v633[v668] = true;
            end;
        end;
    end;

    local ClassName = p627[1].ClassName;

    for _, v in p627 do
        if v.ClassName ~= ClassName then
            ClassName = nil;
            break;
        end;
    end;

    for _, v in ClassName and (u8[ClassName] or {}) or {} do
        if not v645 or v ~= "TimeScale" then
            local v672 = p627[1][v];
            local Fields = v632.Fields;
            local v673 = {
                Property = true,
                Native = true,
                NoReset = true,
                Key = v,
                Label = v:gsub("_", " "),
                Type = typeof(v672),
                Curve = typeof(v672) == "NumberSequence" and true or typeof(v672) == "ColorSequence",
                Hint = ClassName .. " property"
            };
            table.insert(Fields, v673);
        end;
    end;

    local v674 = {};

    for i in p627[1]:GetAttributes() do
        table.insert(v674, i);
    end;

    table.sort(v674);
    local v675 = u126[EffectRegistry.Kind(p627[1]) or ""];

    for _, v in v674 do
        if not (v633[v] or hidden(v)) then
            local v676 = typeof(p627[1]:GetAttribute(v));

            if u9[v676] then
                local v677 = v;
                local v678 = true;

                for _, v2 in p627 do
                    if typeof(v2:GetAttribute(v677)) ~= v676 then
                        v678 = false;
                        break;
                    end;
                end;

                local v679;

                if v676 == "string" then
                    v679 = v677:match("_Curve$");

                    if v679 then
                        if #p627[1]:GetAttribute(v677) >= 48 then
                            v679 = #p627[1]:GetAttribute(v677) % 24 == 0;
                        else
                            v679 = false;
                        end;
                    end;
                else
                    v679 = false;
                end;

                local v680 = v667[attributeSection(v677)];

                if v654 and (v677 == "_START_VALUE" or v677 == "_END_VALUE") then
                    v680 = v654;
                end;

                if v678 then
                    local v681 = {
                        Native = true,
                        Key = v677,
                        Label = v677 == "_START_VALUE" and "Start Value" or (v677 == "_END_VALUE" and "End Value" or v677:gsub("_", " ")),
                        Type = v679 and "NumberSequence" or v676,
                        ImportedCurve = v679,
                        Curve = v679 or (v676 == "NumberSequence" and true or v676 == "ColorSequence"),
                        Hint = v675 and v675[v677] or (v677:sub(1, 1) == "_" and "Tween start / end value" or "Attribute")
                    };
                    v681.Easing = v677:match("_Curve$") ~= nil and v681.Type == "NumberSequence" and true or nil;

                    if not v679 then
                        v681.Default = resetDefault(p627, v681);
                    end;

                    v681.NoReset = v681.Default == nil;
                    table.insert(v680.Fields, v681);
                end;
            end;
        end;
    end;

    if v654 then
        local u682 = {
            TweenKey = 1,
            _START_VALUE = 2,
            _END_VALUE = 3
        };
        table.sort(v654.Fields, function(p683, p684) -- Line: 2124
            -- upvalues: u682 (copy)
            return (u682[p683.Key] or 9) < (u682[p684.Key] or 9);
        end);
    end;

    local v685 = {};
    local v686 = true;

    for _, v in p627 do
        if not ParticleRuntime.IsEmitter(v) then
            v686 = false;
            break;
        end;

        table.insert(v685, particlesRead(v));
    end;

    if v686 then
        local v687 = debrisFilterGroup(p627, v633);
        local v688 = {};
        local v689 = {};

        for _, v in u549 do
            local v690 = {
                Name = "Emitter: " .. v.Name,
                Fields = {},
                Strip = v.Strip
            };
            table.insert(v634, v690);
            v688[v.Name] = v690;

            for i, v2 in v.Keys do
                v689[v2] = {
                    Group = v690,
                    Order = i
                };
            end;

            if v.Name == "Debris" and v687 then
                table.insert(v634, v687);
            end;
        end;

        local v691 = {};

        for i in v685[1] do
            table.insert(v691, i);
        end;

        table.sort(v691);

        for _, v in v691 do
            if not (hidden(v) or (v == "Legacy" or v633[v])) then
                local v692 = typeof(v685[1][v]);

                if u9[v692] then
                    local v693 = v;
                    local v694 = false;
                    local v695 = true;

                    for i, v2 in v685 do
                        local u696 = ParticleRuntime.Binding(p627[i], v693);

                        if typeof(v2[v693]) ~= v692 or not u696 then
                            v695 = false;
                            break;
                        end;

                        if u696.Property then
                            if not pcall(function() -- Line: 2150
                                -- upvalues: u696 (copy)
                                return u696.Object[u696.Property];
                            end) then
                                v695 = false;
                                break;
                            end;

                            v694 = true;
                        end;
                    end;

                    if v695 then
                        local v697 = v689[v693];
                        local v698 = v697 and v697.Group or v688[v693:match("^Size") and "Look" or ((v693:match("^Pos") or v693:match("^Rot")) and "Motion" or "Options")];
                        local v699 = {
                            Native = true,
                            Particles = true,
                            Key = v693
                        };
                        local Strip = v698.Strip;
                        local v700;

                        if Strip and (#v693 > #Strip and string.sub(v693, 1, #Strip) == Strip) then
                            v700 = string.sub(v693, #Strip + 1);
                        else
                            v700 = v693;
                        end;

                        v699.Label = v700:gsub("_", " ");
                        v699.Type = v692;
                        v699.Curve = v692 == "NumberSequence" and true or v692 == "ColorSequence";
                        v699.NoReset = v694;
                        v699.Id = "Particles/" .. v693;
                        v699.Order = v697 and v697.Order or 100;
                        v699.Hint = v693 == "SyncPosition" and "Particles follow the emitter as it moves" or (v693:match("^Highlight") and "Shared EmitParent Highlight" or (v694 and "Emitter Factors property" or "Emitter setting"));

                        if not v694 then
                            v699.Default = resetDefault(p627, v699);
                            v699.NoReset = v699.Default == nil;
                        end;

                        table.insert(v698.Fields, v699);
                    end;
                end;
            end;
        end;

        for _, v in u549 do
            table.sort(v688[v.Name].Fields, function(p701, p702) -- Line: 2169
                return p701.Order == p702.Order and p701.Key < p702.Key and true or p701.Order < p702.Order;
            end);
        end;

        for i, v in v685 do
            if p627[i]:GetAttribute("IsLightning") == true then
                v688.Highlight.Warning = v688.Highlight.Warning or ParticleRuntime.HighlightWarning(v, p627[i]);
            end;
        end;
    end;

    if v666 then
        table.insert(v634, v666);
    end;

    for _, v in { "Timing", "Look", "Motion", "Shape", "Other" } do
        table.insert(v634, v667[v]);

        if v == "Timing" and v644 then
            table.insert(v634, v644);
        end;
    end;

    if v665 then
        table.insert(v634, v665);
    end;

    if v664 then
        table.insert(v634, v664);
    end;

    local string_lower_ret = string.lower(p628 or "");
    local v703 = {};

    for _, v in v634 do
        local v704 = v;
        local v705 = {};

        for _, v2 in v.Fields do
            v2.Choices = u10.Choices(p627, v2);

            if string_lower_ret == "" or string.find(string.lower(v704.Name .. " " .. v2.Key .. " " .. (v2.Label or "") .. " " .. (v2.Container or "")), string_lower_ret, 1, true) then
                table.insert(v705, v2);
            end;
        end;

        if #v705 > 0 then
            table.insert(v703, {
                Name = v704.Name,
                Fields = v705,
                Warning = v704.Warning
            });
        end;
    end;

    return v703;
end;

function u10.Batch(p706, ...) -- Line: 2198
    -- upvalues: u68 (ref)
    if u68 then
        return p706(...);
    end;

    u68 = {};
    local table_pack_ret = table.pack(pcall(p706, ...));
    u68 = nil;

    if not table_pack_ret[1] then
        error(table_pack_ret[2], 0);
    end;

    return table.unpack(table_pack_ret, 2, table_pack_ret.n);
end;

function u10.Groups(p707, p708) -- Line: 2207
    -- upvalues: u10 (copy), buildGroups (copy)
    return u10.Batch(buildGroups, p707, p708);
end;

local u709 = {
    ["Emitter:Lightning"] = "Lightning",
    Emitter = "Emitters",
    ["Class:ParticleEmitter"] = "Particles",
    ["Class:Beam"] = "Beams",
    ["Class:Trail"] = "Trails",
    ["Class:PointLight"] = "Point Lights",
    ["Class:SpotLight"] = "Spot Lights",
    ["Class:SurfaceLight"] = "Surface Lights",
    ["Class:Sound"] = "Sounds",
    ["Class:Part"] = "Parts",
    ["Class:MeshPart"] = "MeshParts",
    ["Class:Decal"] = "Decals",
    ["Class:SpecialMesh"] = "Meshes",
    ["Class:Attachment"] = "Attachments",
    ["Class:Model"] = "Models",
    ["Kind:Lightning"] = "Bolts",
    ["Kind:Path"] = "Paths",
    ["Kind:Charge"] = "Charges",
    ["Kind:MeshTrail"] = "Mesh Trails",
    ["Kind:Scatter"] = "Scatters",
    ["Kind:CameraShake"] = "Camera Shake",
    ["Kind:AfterImage"] = "After Images",
    ["Kind:OutlineRim"] = "Outline Rims",
    ["Kind:Hide"] = "Hides",
    ["Kind:ColorTint"] = "Color Tints",
    ["Kind:Tween"] = "Tweens",
    ["Kind:Randomizer"] = "Randomizers",
    ["Kind:Mesh"] = "Mesh Effects",
    ["Kind:Spin"] = "Spins",
    ["Kind:Screen"] = "Screen Effects",
    ["Kind:Shockwave"] = "Shockwaves"
};
local u710 = { "Emitter:Lightning", "Emitter", "Class:ParticleEmitter", "Class:Beam", "Class:Trail", "Kind:Lightning", "Kind:Shockwave", "Kind:Mesh", "Kind:Spin", "Kind:Path", "Kind:Charge", "Kind:MeshTrail", "Kind:Scatter", "Kind:Screen", "Kind:CameraShake", "Kind:Tween", "Kind:Randomizer", "Class:PointLight", "Class:SpotLight", "Class:SurfaceLight", "Class:Sound", "Class:MeshPart", "Class:Part", "Class:Decal", "Class:SpecialMesh" };

for i, v in EffectBurst.Names do
    local v711;

    if string.sub(v, -1) == "s" then
        v711 = v;
    else
        v711 = v .. "s";
    end;

    u709["Kind:" .. i] = v711;
end;

local table_find_ret = table.find(u710, "Kind:Scatter");

for i, v in { "SparkBurst", "SpikeBurst", "RisingOrbs", "RockBurst" } do
    table.insert(u710, table_find_ret + i, "Kind:" .. v);
end;

local u712 = {};

for i, v in u710 do
    u712[v] = i;
end;

u626 = function(p713) -- Line: 2235
    -- upvalues: u709 (copy)
    return string.gsub(u709["Kind:" .. p713] or p713, "s$", "");
end;

local function setKey(p714) -- Line: 2240
    -- upvalues: ParticleRuntime (copy), EffectRegistry (copy)
    if ParticleRuntime.IsEmitter(p714) then
        return p714:GetAttribute("IsLightning") == true and "Emitter:Lightning" or "Emitter";
    end;

    local v715 = EffectRegistry.Kind(p714);

    if v715 == nil or v715 == "Native" then
        return "Class:" .. p714.ClassName;
    end;

    return "Kind:" .. v715;
end;

function u10.GroupSets(p716, p717) -- Line: 2247
    -- upvalues: ParticleRuntime (copy), EffectRegistry (copy), u10 (copy), u710 (copy), u712 (copy), u709 (copy)
    local v718 = {};
    local v719 = {};

    for _, v in p716 do
        local v720;

        if ParticleRuntime.IsEmitter(v) then
            v720 = v:GetAttribute("IsLightning") == true and "Emitter:Lightning" or "Emitter";
        else
            local v721 = EffectRegistry.Kind(v);

            if v721 == nil or v721 == "Native" then
                v720 = "Class:" .. v.ClassName;
            else
                v720 = "Kind:" .. v721;
            end;
        end;

        local v722 = v718[v720];

        if not v722 then
            v722 = {
                Key = v720,
                Objects = {}
            };
            v718[v720] = v722;
            table.insert(v719, v722);
        end;

        table.insert(v722.Objects, v);
    end;

    if #v719 <= 1 then
        for _, v in v719 do
            v.Objects = p716;
            v.Groups = u10.Groups(p716, p717);
        end;

        return v719;
    end;

    local u723 = #u710 + 1;
    table.sort(v719, function(p724, p725) -- Line: 2260
        -- upvalues: u712 (ref), u723 (copy)
        local v726 = u712[p724.Key] or u723;
        local v727 = u712[p725.Key] or u723;

        if v726 == v727 then
            return p724.Key < p725.Key;
        end;

        return v726 < v727;
    end);

    for _, v in v719 do
        local v728 = u709[v.Key] or string.gsub(v.Key, "^%a+:", "");

        if #v.Objects > 1 then
            v728 = v728 .. " ×" .. #v.Objects or v728;
        end;

        v.Label = v728;
        v.Groups = {};
        local v729 = v;

        for _, v2 in u10.Groups(v.Objects, p717) do
            local v730 = v2;
            local v731 = {};

            for _, v3 in v2.Fields do
                local table_clone_ret = table.clone(v3);
                table_clone_ret.Id = v729.Key .. "/" .. (v3.Id or v3.Key);
                table.insert(v731, table_clone_ret);
            end;

            local v732 = v729.Label .. ": " .. v730.Name;

            if string.find(v730.Name, ": ", 1, true) then
                v732 = v730.Name;
            end;

            table.insert(v729.Groups, {
                Name = v732,
                Base = v730.Name,
                Fields = v731,
                Warning = v730.Warning
            });
        end;
    end;

    return v719;
end;

function u10.Format(p733) -- Line: 2287
    if p733 == nil then
        return "";
    end;

    if typeof(p733) == "EnumItem" then
        return p733.Name;
    end;

    if typeof(p733) == "Color3" then
        return p733:ToHex();
    end;

    if typeof(p733) == "number" then
        return string.format("%.6g", p733);
    end;

    if typeof(p733) == "NumberRange" then
        return string.format("%g, %g", p733.Min, p733.Max);
    end;

    if typeof(p733) == "Vector2" then
        return string.format("%g, %g", p733.X, p733.Y);
    end;

    if typeof(p733) == "Vector3" then
        return string.format("%g, %g, %g", p733.X, p733.Y, p733.Z);
    end;

    if typeof(p733) ~= "CFrame" then
        return tostring(p733);
    end;

    local X = p733.Position.X;
    local Y = p733.Position.Y;
    local Z = p733.Position.Z;
    local v734, v735, v736 = p733:ToOrientation();

    return string.format("%g, %g, %g, %g, %g, %g", X, Y, Z, math.deg(v734), math.deg(v735), (math.deg(v736)));
end;

function u10.Parse(p737, p738, p739) -- Line: 2303
    if p738 == "string" then
        return p737;
    end;

    if p738 == "Color3" then
        local v740 = p737:gsub("#", ""):gsub("%s", "");
        local v741 = v740:match("^%x%x%x%x%x%x$");
        assert(v741, "Enter a hex color");

        return Color3.fromHex(v740);
    end;

    local v742 = {};

    for i in p737:gmatch("[^,]+") do
        local v743 = tonumber(i);
        local v744;

        if v743 then
            if v743 == v743 then
                v744 = math.abs(v743) < (1 / 0);
            else
                v744 = false;
            end;
        else
            v744 = v743;
        end;

        assert(v744, "Enter numbers");
        table.insert(v742, v743);
    end;

    if p738 == "number" then
        assert(#v742 == 1, "Enter a number");

        return v742[1];
    end;

    if p738 == "NumberRange" then
        local v745;

        if #v742 == 2 then
            v745 = true;
        elseif #v742 == 1 then
            v745 = not p739;
        else
            v745 = false;
        end;

        assert(v745, "Enter n or min, max");
        assert(v742[1] <= (v742[2] or v742[1]), "Min is above max");

        return NumberRange.new(v742[1], v742[2] or v742[1]);
    end;

    if p738 == "Vector2" then
        local v746;

        if #v742 == 2 then
            v746 = true;
        elseif #v742 == 1 then
            v746 = not p739;
        else
            v746 = false;
        end;

        assert(v746, "Enter n or x, y");

        if #v742 == 1 then
            return Vector2.new(v742[1], v742[1]);
        end;

        return Vector2.new(v742[1], v742[2]);
    end;

    if p738 == "Vector3" then
        local v747;

        if #v742 == 3 then
            v747 = true;
        elseif #v742 == 1 then
            v747 = not p739;
        else
            v747 = false;
        end;

        assert(v747, "Enter n or x, y, z");

        if #v742 == 1 then
            return Vector3.new(v742[1], v742[1], v742[1]);
        end;

        return Vector3.new(v742[1], v742[2], v742[3]);
    end;

    if p738 == "CFrame" then
        assert(#v742 == 3 and true or #v742 == 6, "Enter x, y, z[, rx, ry, rz]");
        local CFrame_new_ret = CFrame.new(v742[1], v742[2], v742[3]);

        if #v742 == 3 then
            return CFrame_new_ret;
        end;

        return CFrame_new_ret * CFrame.fromOrientation(math.rad(v742[4]), math.rad(v742[5]), (math.rad(v742[6])));
    end;

    error("Edit in Studio Properties");
end;

function u10.Write(u748, u749, u750) -- Line: 2342
    -- upvalues: u10 (copy), RayFilter (copy), ParticleRuntime (copy), Adornee (copy), attachmentLabel (copy), decalSplit (copy), EffectMath (copy)
    assert(not u749.ReadOnly, (u749.Label or u749.Key) .. " is read-only");

    if u749.Saved then
        if u750 == u10.EditFilters then
            return;
        end;

        if u750 == "None" or u750 == "" then
            u750 = nil;
        elseif typeof(u750) == "string" and u749.TypeKey then
            local v751 = RayFilter.Find(u750);

            if v751 then
                v751 = v751:GetAttribute("FilterType");
            end;

            if v751 == "Include" or v751 == "Exclude" then
                for _, v in u748 do
                    local v752 = u749.Particles and ParticleRuntime.Binding(v, u749.TypeKey);

                    if v752 and v752.Attribute then
                        v752.Object:SetAttribute(v752.Attribute, v751);
                    else
                        v:SetAttribute(u749.TypeKey, v751);
                    end;
                end;
            end;
        end;
    end;

    if u749.Tween then
        local v753;

        if typeof(u750) == "string" then
            v753 = u750:match("%S");
        else
            v753 = false;
        end;

        assert(v753, "Pick what to animate");
        local v754 = u750:match("^%s*(.-)%s*$");
        assert(not u10.TweenTemplates[v754], "Pick what to animate");
        local v755 = {};

        for i, v in u748 do
            local v756 = u10.TweenTarget(v);
            local v757;

            if v756 then
                if v756 == workspace then
                    v757 = false;
                else
                    v757 = v756 ~= game;
                end;
            else
                v757 = v756;
            end;

            assert(v757, v.Name .. " has no target");
            local v758, v759 = u10.TweenValues(v756, v754, u10.TweenAttributeMode(v));
            v755[i] = { v758, v759 };
        end;

        for i, v in u748 do
            v.Name = v754;
            v:SetAttribute("_START_VALUE", v755[i][1]);
            v:SetAttribute("_END_VALUE", v755[i][2]);
        end;

        return;
    end;

    if not u749.Reference then
        if u749.DecalColor then
            assert(u750 ~= nil, "Can\'t remove " .. u749.Key);

            if u749.DecalColor == "Color" then
                local v760 = typeof(u750) == "Color3";
                assert(v760, "Pick a colour");

                for _, v in { u750.R, u750.G, u750.B } do
                    local v761;

                    if v == v and v >= 0 then
                        v761 = v <= 1;
                    else
                        v761 = false;
                    end;

                    assert(v761, "Color must be 0–1");
                end;
            else
                local v762;

                if typeof(u750) == "number" and (u750 == u750 and u750 >= 0) then
                    v762 = u750 < (1 / 0);
                else
                    v762 = false;
                end;

                assert(v762, "Brightness is 0 or more");
            end;

            for _, v in u748 do
                local v763 = v.Parent and v:IsA("Decal");
                assert(v763, "Pick decals");
            end;

            for _, v in u748 do
                local v764, v765 = decalSplit(v);

                if u749.DecalColor == "Color" then
                    v764 = u750;
                else
                    v765 = u750;
                end;

                v:SetAttribute("Color", v764);
                v:SetAttribute("Brightness", v765);
                v.Color3 = EffectMath.Glow(v764, v765);
            end;

            return;
        end;

        if u749.Switch then
            local v766 = typeof(u750) == "boolean";
            assert(v766, "Enabled is on or off");

            for _, v in u748 do
                assert(v.Parent, "Object was removed");
            end;

            for _, v in u748 do
                v:SetAttribute("Enabled", u750);
                local v767 = v:FindFirstChild("VFXGodSettings") or v:FindFirstChild("PartIcleProperties");

                if not (v767 and (v767:IsA("Configuration") and v767)) then
                    v767 = nil;
                end;

                if v767 and v767:GetAttribute("Enabled") ~= nil then
                    v767:SetAttribute("Enabled", u750);
                end;
            end;

            return;
        end;

        assert(u750 ~= nil and true or not u749.Property, "Can\'t remove a property");

        local function finite(p768) -- Line: 2453
            -- upvalues: u749 (ref)
            local v769;

            if p768 == p768 then
                v769 = math.abs(p768) < (1 / 0);
            else
                v769 = false;
            end;

            assert(v769, "Invalid number: " .. u749.Key);
        end;

        local function validate(p770) -- Line: 2454
            -- upvalues: u749 (ref), validate (copy)
            local v771 = typeof(p770);

            if v771 == "number" then
                local v772;

                if p770 == p770 then
                    v772 = math.abs(p770) < (1 / 0);
                else
                    v772 = false;
                end;

                assert(v772, "Invalid number: " .. u749.Key);

                return;
            end;

            if v771 == "Vector2" then
                local X = p770.X;
                local v773;

                if X == X then
                    v773 = math.abs(X) < (1 / 0);
                else
                    v773 = false;
                end;

                assert(v773, "Invalid number: " .. u749.Key);
                local Y = p770.Y;
                local v774;

                if Y == Y then
                    v774 = math.abs(Y) < (1 / 0);
                else
                    v774 = false;
                end;

                assert(v774, "Invalid number: " .. u749.Key);

                return;
            end;

            if v771 == "Vector3" then
                local X = p770.X;
                local v775;

                if X == X then
                    v775 = math.abs(X) < (1 / 0);
                else
                    v775 = false;
                end;

                assert(v775, "Invalid number: " .. u749.Key);
                local Y = p770.Y;
                local v776;

                if Y == Y then
                    v776 = math.abs(Y) < (1 / 0);
                else
                    v776 = false;
                end;

                assert(v776, "Invalid number: " .. u749.Key);
                local Z = p770.Z;
                local v777;

                if Z == Z then
                    v777 = math.abs(Z) < (1 / 0);
                else
                    v777 = false;
                end;

                assert(v777, "Invalid number: " .. u749.Key);

                return;
            end;

            if v771 == "Color3" then
                for _, v in { p770.R, p770.G, p770.B } do
                    local v778;

                    if v == v then
                        v778 = math.abs(v) < (1 / 0);
                    else
                        v778 = false;
                    end;

                    assert(v778, "Invalid number: " .. u749.Key);
                end;

                return;
            end;

            if v771 ~= "NumberRange" then
                if v771 == "NumberSequence" and true or v771 == "ColorSequence" then
                    local Keypoints = p770.Keypoints;
                    local v779;

                    if #Keypoints >= 2 and (#Keypoints <= 20 and Keypoints[1].Time == 0) then
                        v779 = Keypoints[#Keypoints].Time == 1;
                    else
                        v779 = false;
                    end;

                    assert(v779, "Use 2–20 points, time 0–1");
                    local v780 = -1;

                    for _, v in Keypoints do
                        local Time = v.Time;
                        local v781;

                        if Time == Time then
                            v781 = math.abs(Time) < (1 / 0);
                        else
                            v781 = false;
                        end;

                        assert(v781, "Invalid number: " .. u749.Key);
                        local v782;

                        if v780 <= v.Time and v.Time >= 0 then
                            v782 = v.Time <= 1;
                        else
                            v782 = false;
                        end;

                        assert(v782, "Times must go 0 → 1");
                        validate(v.Value);

                        if v771 == "NumberSequence" then
                            local Envelope = v.Envelope;
                            local v783;

                            if Envelope == Envelope then
                                v783 = math.abs(Envelope) < (1 / 0);
                            else
                                v783 = false;
                            end;

                            assert(v783, "Invalid number: " .. u749.Key);
                            assert(v.Envelope >= 0, "Spread can\'t be negative");
                        end;

                        v780 = v.Time;
                    end;
                end;

                return;
            end;

            local Min = p770.Min;
            local v784;

            if Min == Min then
                v784 = math.abs(Min) < (1 / 0);
            else
                v784 = false;
            end;

            assert(v784, "Invalid number: " .. u749.Key);
            local Max = p770.Max;
            local v785;

            if Max == Max then
                v785 = math.abs(Max) < (1 / 0);
            else
                v785 = false;
            end;

            assert(v785, "Invalid number: " .. u749.Key);
            assert(p770.Min <= p770.Max, "Min is above max");
        end;

        if u750 ~= nil then
            local v786 = typeof(u750) == u749.Type;
            assert(v786, "Invalid type for " .. u749.Key);
            validate(u750);

            if typeof(u750) == "number" and u749.Integer then
                u750 = math.floor(u750);
            end;
        end;

        if u750 ~= nil and (u749.ImportedCurve or u749.ForgeCurve) and typeof(u750) == "NumberSequence" then
            u750 = u10.ForgeCurve(u750);
        end;

        if u749.Flipbooks then
            u748 = {};

            for _, v in u748 do
                assert(v.Parent, "Object was removed");

                for _, v2 in u10.StartFlipbooks(v) do
                    table.insert(u748, v2);
                end;
            end;

            assert(#u748 > 0, "Start has no flipbook");
            local table_clone_ret = table.clone(u749);
            table_clone_ret.Flipbooks = nil;
            u749 = table_clone_ret;
        end;

        local u787 = {};
        local u788 = {};
        local u789 = {};

        for i, v in u748 do
            assert(v.Parent, "Object was removed");

            if u749.Particles then
                local v790 = ParticleRuntime.Binding(v, u749.Key);
                local v791;

                if v790 then
                    v791 = v790.Object.Parent;
                else
                    v791 = v790;
                end;

                assert(v791, "Setting was removed");
                assert(u750 ~= nil and true or not v790.Property, "Can\'t remove a property");
                u787[i] = v790;
                local v792;

                if v790.Property then
                    v792 = v790.Object[v790.Property];
                else
                    v792 = v790.Object:GetAttribute(v790.Attribute);
                end;

                u788[i] = {
                    value = v792
                };
                local v793 = u10.Read(v, u749);
                local v794 = v793 == nil and true or typeof(v793) == u749.Type;
                assert(v794, "Type of " .. u749.Key .. " changed, reselect it");
            else
                local v795 = u749;
                local v796;

                if v795.Container then
                    v796 = v:FindFirstChild(v795.Container);

                    if not (v796 and (v796:IsA("Configuration") and v796)) then
                        v796 = nil;
                    end;
                else
                    v796 = v;
                end;

                u789[i] = v796;
                local v797 = u789[i];
                local v798 = "Missing " .. tostring(u749.Container) .. " config";
                assert(v797, v798);
                local v799 = u10.Read(v, u749);

                if u749.ImportedCurve or u749.ForgeCurve then
                    u788[i] = {
                        value = u789[i]:GetAttribute(u749.Key)
                    };
                else
                    u788[i] = {
                        value = v799
                    };
                end;

                local v800 = v799 == nil and true or typeof(v799) == u749.Type;
                assert(v800, "Type of " .. u749.Key .. " changed, reselect it");
            end;
        end;

        local success2, result = pcall(function() -- Line: 2513
            -- upvalues: u748 (ref), u787 (copy), u750 (ref), u788 (copy), u749 (ref), u789 (copy), decalSplit (ref), EffectMath (ref)
            for i, v in u748 do
                local v801 = u787[i];

                if v801 then
                    if v801.Property then
                        local v802 = u750;

                        if typeof(u788[i].value) == "EnumItem" and typeof(u750) == "string" then
                            v802 = u788[i].value.EnumType[u750];
                            assert(v802, "Invalid value: " .. u749.Key);
                        end;

                        v801.Object[v801.Property] = v802;
                    else
                        v801.Object:SetAttribute(v801.Attribute, u750);
                    end;
                elseif u749.Property then
                    v[u749.Key] = u750;
                else
                    u789[i]:SetAttribute(u749.Key, u750);
                end;

                if u749.MeshColor and u750 ~= nil then
                    local Keypoints = u750.Keypoints;
                    local Start = v:FindFirstChild("Start");
                    local End = v:FindFirstChild("End");

                    if Start and Start:IsA("BasePart") then
                        Start.Color = Keypoints[1].Value;
                    end;

                    if End and End:IsA("BasePart") then
                        End.Color = Keypoints[#Keypoints].Value;
                    end;
                end;

                local v803;

                if u749.Mirror then
                    local Start = v:FindFirstChild("Start");
                    v803 = v;

                    for _, v2 in Start and Start:GetChildren() or {} do
                        if v2:IsA("Decal") then
                            v2:SetAttribute(u749.Mirror, u750);
                        end;
                    end;
                else
                    v803 = v;
                end;

                if u749.DecalGradient and u750 ~= nil then
                    local Keypoints = u750.Keypoints;

                    for _, v2 in {
                        { "Start", Keypoints[1].Value },
                        { "End", Keypoints[#Keypoints].Value }
                    } do
                        local v804 = v803:FindFirstChild(v2[1]);
                        local v805 = v2;

                        for _, v3 in v804 and v804:GetChildren() or {} do
                            if v3:IsA("Decal") then
                                local _, v806 = decalSplit(v3);
                                local v807 = v805[2];
                                v3:SetAttribute("Color", v807);
                                v3:SetAttribute("Brightness", v806);
                                v3.Color3 = EffectMath.Glow(v807, v806);
                            end;
                        end;
                    end;
                end;
            end;
        end);

        if not success2 then
            for i, v in u748 do
                pcall(function() -- Line: 2550
                    -- upvalues: u787 (copy), i (copy), u788 (copy), u749 (ref), v (copy), u789 (copy)
                    local v808 = u787[i];

                    if v808 then
                        if v808.Property then
                            v808.Object[v808.Property] = u788[i].value;

                            return;
                        end;

                        v808.Object:SetAttribute(v808.Attribute, u788[i].value);

                        return;
                    end;

                    if u749.Property then
                        v[u749.Key] = u788[i].value;

                        return;
                    end;

                    u789[i]:SetAttribute(u749.Key, u788[i].value);
                end);
            end;

            error(result, 0);
        end;

        if u749.Adornee then
            for _, v in u748 do
                u10.SyncAdornee(v);
            end;
        end;

        return;
    end;

    local v809;

    if #u748 == 1 then
        v809 = (u750 == nil or typeof(u750) == "string") and true or typeof(u750) == "Instance";
    else
        v809 = false;
    end;

    assert(v809, "Pick one effect");
    local v810 = u748[1];
    local v811 = u749.Child or u749.Key;
    local v812 = v810:FindFirstChild(v811);

    if not v812 then
        v812 = Instance.new("ObjectValue");
        v812.Name = v811;
        v812.Parent = v810;
    end;

    local v813 = v812:IsA("ObjectValue");
    assert(v813, v811 .. " must be an ObjectValue");

    if u750 == nil or u750 == "None" then
        v812.Value = nil;

        return;
    end;

    if typeof(u750) ~= "Instance" then
        if u750 ~= "New Attachment" then
            local v814 = u749.Class or "Attachment";

            for _, descendant in (v814 == "Attachment" and (v810:FindFirstAncestorWhichIsA("Model") or v810) or workspace):GetDescendants() do
                if u10.Accepts(v814, descendant) and attachmentLabel(v810, descendant, v814) == u750 then
                    local v815;

                    if descendant == v810.Parent then
                        v815 = false;
                    else
                        v815 = descendant ~= v810;
                    end;

                    assert(v815, "Can\'t follow itself");
                    local v816;

                    if v814 == "Follow" then
                        local v817;

                        if descendant:IsA("Attachment") then
                            local v818 = Adornee.Of(v810) or Adornee.Holder(v810);

                            if v818 == nil then
                                v817 = false;
                            else
                                v817 = descendant:IsDescendantOf(v818);
                            end;
                        else
                            v817 = false;
                        end;

                        v816 = not v817;
                    else
                        v816 = true;
                    end;

                    assert(v816, "Can\'t follow an attachment on what it moves");
                    v812.Value = descendant;

                    return;
                end;
            end;

            local v819 = attachmentLabel(v810, v812.Value, v814) == u750;
            assert(v819, "Target is gone");

            return;
        end;

        local v820 = v810:IsA("BasePart") and v810 and v810 or v810.Parent;
        local v821;

        if v820 then
            v821 = v820:IsA("BasePart");
        else
            v821 = v820;
        end;

        assert(v821, "Needs a part to attach to");
        local Attachment = Instance.new("Attachment");
        Attachment.Name = u749.Key == "Attachment0" and "BoltStart" or "BoltEnd";
        Attachment.Position = u749.Key == "Attachment0" and Vector3.new(0, 0, 0) or Vector3.new(0, 0, -24);
        Attachment.Parent = v820;
        v812.Value = Attachment;

        return;
    end;

    local v822 = u10.Accepts(u749.Class, u750);
    local v823 = "Pick " .. u10.ClassText(u749.Class);
    assert(v822, v823);
    local v824 = not u749.Origin or u750:IsA("Attachment") or (u750:IsA("BasePart") or u750:IsA("Model"));
    assert(v824, "Pick an attachment or part");
    local v825;

    if u750 == v810 then
        v825 = false;
    else
        v825 = u749.AllowParent or u750 ~= v810.Parent;
    end;

    assert(v825, "Can\'t follow itself");
    local v826 = not v810:IsDescendantOf(u750) or u749.AllowParent;
    assert(v826, "Can\'t follow what it is in");
    local v827;

    if u749.Class == "Follow" then
        local v828;

        if u750:IsA("Attachment") then
            local v829 = Adornee.Of(v810) or Adornee.Holder(v810);

            if v829 == nil then
                v828 = false;
            else
                v828 = u750:IsDescendantOf(v829);
            end;
        else
            v828 = false;
        end;

        v827 = not v828;
    else
        v827 = true;
    end;

    assert(v827, "Can\'t follow an attachment on what it moves");
    v812.Value = u750;
end;

return u10;