-- ModuleScript: NativeData
-- Path: ReplicatedStorage/Resources/VoidEmitter/NativeData

-- Decompiled with Potassium's decompiler.

local Schema = require(script.Parent.Runtime.Schema);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local EffectRegistry = require(script.Parent.EffectRegistry);
local EffectAfterImage = require(script.Parent.EffectAfterImage);
local EffectOutlineRim = require(script.Parent.EffectOutlineRim);
local EffectCharge = require(script.Parent.EffectCharge);
local EffectMeshTrail = require(script.Parent.EffectMeshTrail);
local EffectScatter = require(script.Parent.EffectScatter);
local EffectHide = require(script.Parent.EffectHide);
local EffectMath = require(script.Parent.EffectMath);
local CurveMath = require(script.Parent.CurveMath);

local function NO_TAG() -- Line: 22
    return "none";
end;

local function filterKindOf(p1) -- Line: 37
    -- upvalues: EffectRegistry (copy)
    if p1:IsA("Attachment") and p1:HasTag("Shockwave") then
        return "Shockwave";
    end;

    local v2 = EffectRegistry.Kind(p1);

    if v2 == "Lightning" or v2 == "Path" then
        return v2;
    end;

    return nil;
end;

local u3 = {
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
local u4 = {
    Shockwave = "",
    Lightning = "Hitbox",
    Path = "Hitbox"
};

local function filterGroup(p5, p6, p7) -- Line: 25
    -- upvalues: NO_TAG (copy)
    local v8 = {
        {
            Label = "Filter Type",
            Type = "string",
            Native = true,
            Unset = "Exclude",
            Hint = "Exclude: skips the tag and Filter · Include: hits only those",
            Key = p6 .. "FilterType"
        },
        {
            Label = "Filter Tag",
            Type = "string",
            Native = true,
            Unset = "",
            Hint = "A CollectionService tag the filter covers",
            Key = p6 .. "FilterTag",
            Placeholder = NO_TAG
        },
        {
            Key = "Filter",
            Label = "Filter",
            Type = "string",
            Native = true,
            Reference = true,
            Class = "Instance",
            AllowParent = true,
            NoReset = true,
            Hint = "An object or folder the filter covers · click, then pick it in the Explorer"
        }
    };

    for _, v in v8 do
        p7[v.Key] = true;
    end;

    return {
        Name = p5 .. " · Filter",
        Fields = v8
    };
end;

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
    ParticleEmitter = true,
    Beam = true,
    Trail = true,
    Sound = true,
    PointLight = true,
    SpotLight = true,
    SurfaceLight = true
};
local u11 = {};

for i, v in {
    ParticleEmitter = { "Texture", "Squash", "Rotation", "RotSpeed", "Drag", "VelocityInheritance", "TimeScale", "ZOffset", "Brightness", "LockedToPart", "WindAffectsDrag", "FlipbookLayout", "FlipbookFramerate", "FlipbookStartRandom", "ShapePartial" },
    Beam = { "Texture", "TextureLength", "TextureSpeed", "TextureMode", "CurveSize0", "CurveSize1", "Segments", "FaceCamera", "LightInfluence", "Brightness", "ZOffset" },
    Trail = { "Texture", "TextureLength", "TextureMode", "WidthScale", "MinLength", "MaxLength", "FaceCamera", "LightInfluence", "Brightness" },
    Sound = { "SoundId", "RollOffMode", "RollOffMinDistance", "RollOffMaxDistance" },
    PointLight = { "Shadows" }
} do
    local v12 = i;

    for _, v2 in v do
        table.insert(u3[v12], v2);
    end;
end;

u3.SpotLight = { "Enabled", "Color", "Brightness", "Range", "Shadows", "Angle", "Face" };
u3.SurfaceLight = table.clone(u3.SpotLight);
u3.Texture = { "Transparency", "Texture", "Face", "ZIndex", "OffsetStudsU", "OffsetStudsV", "StudsPerTileU", "StudsPerTileV" };

for _, v in { "Animation", "KeyframeSequence", "CurveAnimation" } do
    u3[v] = {};
end;

local success = pcall(function() -- Line: 71
    return Instance.new("Decal").UVOffset;
end);

if success then
    for _, v in { "Decal", "Texture" } do
        table.insert(u3[v], "UVOffset");
        table.insert(u3[v], "UVScale");
    end;
end;

local function decalCompose(p13, p14) -- Line: 80
    -- upvalues: EffectMath (copy)
    return EffectMath.Glow(p13, p14);
end;

local function decalSplit(p15) -- Line: 83
    -- upvalues: EffectMath (copy)
    local Color32 = p15.Color3;
    local Attribute = p15:GetAttribute("Color");
    local Attribute2 = p15:GetAttribute("Brightness");

    if typeof(Attribute) == "Color3" and (typeof(Attribute2) == "number" and Attribute2 >= 0) then
        local v16 = EffectMath.Glow(Attribute, Attribute2);

        if math.abs(v16.R - Color32.R) <= 0.002 and (math.abs(v16.G - Color32.G) <= 0.002 and math.abs(v16.B - Color32.B) <= 0.002) then
            return Attribute, Attribute2;
        end;
    end;

    local math_max_ret = math.max(Color32.R, Color32.G, Color32.B);

    if math_max_ret <= 1 then
        return Color32, 1;
    end;

    local math_clamp_ret = math.clamp(math_max_ret - 1, 0, 1);

    local function channel(p17) -- Line: 93
        -- upvalues: math_clamp_ret (copy), math_max_ret (copy)
        return math.clamp((p17 - math_clamp_ret) / (math_max_ret - math_clamp_ret), 0, 1);
    end;

    return Color3.new(math.clamp((Color32.R - math_clamp_ret) / (math_max_ret - math_clamp_ret), 0, 1), math.clamp((Color32.G - math_clamp_ret) / (math_max_ret - math_clamp_ret), 0, 1), (math.clamp((Color32.B - math_clamp_ret) / (math_max_ret - math_clamp_ret), 0, 1))), math_max_ret;
end;

local function decalApply(p18, p19, p20) -- Line: 96
    -- upvalues: EffectMath (copy)
    p18:SetAttribute("Color", p19);
    p18:SetAttribute("Brightness", p20);
    p18.Color3 = EffectMath.Glow(p19, p20);
end;

function u11.DecalColorField(p21) -- Line: 101
    return p21 == "Color" and {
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
        Hint = "1 plain · 2+ glows: white core, coloured edges (red 10 → 2550, 255, 255)"
    };
end;

local function decalColorGroup(p22) -- Line: 109
    -- upvalues: u11 (copy)
    p22.Color = true;
    p22.Brightness = true;

    return {
        Name = "Decal · Color",
        Fields = { u11.DecalColorField("Color"), u11.DecalColorField("Brightness") }
    };
end;

function u11.Objects(p23) -- Line: 115
    -- upvalues: Schema (copy), ParticleRuntime (copy), EffectRegistry (copy), u10 (copy), u3 (copy)
    local u24 = {};
    local u25 = {};
    local u26 = {};

    for _, v in p23 do
        u24[v] = true;
    end;

    local function visit(p27) -- Line: 118
        -- upvalues: u25 (copy), Schema (ref), ParticleRuntime (ref), u26 (copy), EffectRegistry (ref), u10 (ref), u24 (copy), u3 (ref), visit (copy)
        if u25[p27] or (Schema.IsEffect(p27) or p27:IsA("LuaSourceContainer")) then
            return;
        end;

        u25[p27] = true;

        if ParticleRuntime.IsEmitter(p27) then
            table.insert(u26, p27);

            return;
        end;

        local v28 = EffectRegistry.Kind(p27);
        local v29;

        if v28 == nil then
            v29 = false;
        else
            v29 = v28 ~= "Native";
        end;

        if u10[p27.ClassName] or (v29 or u24[p27] and u3[p27.ClassName]) or (p27:HasTag("Shockwave") or p27:GetAttribute("EmitCount") ~= nil) then
            table.insert(u26, p27);

            if v29 then
                return;
            end;
        end;

        for _, child in p27:GetChildren() do
            visit(child);
        end;
    end;

    for _, v in p23 do
        visit(v);
    end;

    return u26;
end;

local function target(p30, p31) -- Line: 135
    if not p31.Container then
        return p30;
    end;

    local v32 = p30:FindFirstChild(p31.Container);

    if not (v32 and (v32:IsA("Configuration") and v32)) then
        v32 = nil;
    end;

    return v32;
end;

local function holdsFlipbook(p33) -- Line: 141
    local v34;

    if p33:GetAttribute("FlipbookTextures") == nil and p33:GetAttribute("FlipbookEnabled") == nil then
        v34 = p33:IsA("Decal") and p33:FindFirstChildWhichIsA("Decal") ~= nil;
    else
        v34 = true;
    end;

    return v34;
end;

function u11.StartFlipbooks(p35) -- Line: 147
    local Start = p35:FindFirstChild("Start");
    local v36 = {};

    for _, v in Start and Start:GetChildren() or {} do
        if v:IsA("Decal") then
            local v37;

            if v:GetAttribute("FlipbookTextures") == nil and v:GetAttribute("FlipbookEnabled") == nil then
                v37 = v:IsA("Decal") and v:FindFirstChildWhichIsA("Decal") ~= nil;
            else
                v37 = true;
            end;

            if v37 then
                table.insert(v36, v);
            end;
        end;
    end;

    return v36;
end;

local function flipbookField(p38) -- Line: 158
    local table_clone_ret = table.clone(p38);
    table_clone_ret.Flipbooks = nil;

    return table_clone_ret;
end;

local function switchSettings(p39) -- Line: 165
    local v40 = p39:FindFirstChild("VFXGodSettings") or p39:FindFirstChild("PartIcleProperties");

    if not (v40 and (v40:IsA("Configuration") and v40)) then
        v40 = nil;
    end;

    return v40;
end;

local function switchOf(p41) -- Line: 169
    if p41:GetAttribute("Enabled") == true then
        return true;
    end;

    local v42 = p41:FindFirstChild("VFXGodSettings") or p41:FindFirstChild("PartIcleProperties");

    if not (v42 and (v42:IsA("Configuration") and v42)) then
        v42 = nil;
    end;

    local v43;

    if v42 == nil then
        v43 = false;
    else
        v43 = v42:GetAttribute("Enabled") == true;
    end;

    return v43;
end;

local u44 = {
    HitCircleWidth = "NumberRange",
    HitCircleHeight = "NumberRange",
    HitCircleGrowTime = "NumberRange",
    HitCircleShrinkTime = "NumberRange",
    HitCircleTransparency = "NumberSequence"
};

local function shaped(p45, p46) -- Line: 177
    if not p45 or typeof(p46) ~= "number" then
        return p46;
    end;

    if p45 == "NumberRange" then
        return NumberRange.new(p46);
    end;

    return NumberSequence.new(p46);
end;

local function attachmentRoot(p47) -- Line: 183
    return p47:FindFirstAncestorWhichIsA("Model") or p47;
end;

local function attachmentLabel(p48, p49, p50) -- Line: 187
    if not (p49 and p49:IsA(p50 or "Attachment")) then
        return "None";
    end;

    local v51 = (p50 or "Attachment") == "Attachment" and (p48:FindFirstAncestorWhichIsA("Model") or p48) or workspace;

    if not p49:IsDescendantOf(v51) then
        return p49:GetFullName();
    end;

    local v52 = {};

    while p49 and p49 ~= v51 do
        table.insert(v52, 1, p49.Name);
        p49 = p49.Parent;
    end;

    return table.concat(v52, " / ");
end;

local function attachmentValue(p53, p54) -- Line: 200
    local v55 = p53:FindFirstChild(p54);

    return v55 and (v55:IsA("ObjectValue") and v55.Value) or nil;
end;

local u56 = nil;

local function particlesRead(p57) -- Line: 206
    -- upvalues: u56 (ref), ParticleRuntime (copy)
    if not u56 then
        return ParticleRuntime.Read(p57);
    end;

    local v58 = u56[p57];

    if v58 == nil then
        v58 = ParticleRuntime.Read(p57);
        u56[p57] = v58;
    end;

    return v58;
end;

local function packPath(p59) -- Line: 217
    local buffer_create_ret = buffer.create(#p59 * 24);

    for i, v in p59 do
        local v60 = v;
        local v61 = i;

        for i2 = 1, 6 do
            buffer.writef32(buffer_create_ret, (v61 - 1) * 24 + (i2 - 1) * 4, v60[i2] or 0);
            local _ = i2;
        end;
    end;

    return buffer.tostring(buffer_create_ret);
end;

u11.ForgeOutCubic = packPath({ { 0, 1, 0.215, 0.39, 0.355, 0 }, { 1, 0 } });
u11.ForgeLinear = packPath({ { 0, 1, 0, 1, 1, 0 }, { 1, 0 } });

function u11.ForgeCurve(p62) -- Line: 228
    -- upvalues: packPath (copy)
    local Keypoints = p62.Keypoints;
    local v63 = {};

    for i, v in Keypoints do
        local Time = v.Time;
        local v64 = 1 - v.Value;
        local v65 = { Time, v64 };
        local v66 = Keypoints[i + 1];

        if v66 then
            local v67 = v66.Time - Time;
            local v68 = 1 - v66.Value - v64;
            v65[3] = Time + v67 / 3;
            v65[4] = v64 + v68 / 3;
            v65[5] = Time + v67 * 2 / 3;
            v65[6] = v64 + v68 * 2 / 3;
        end;

        table.insert(v63, v65);
    end;

    return packPath(v63);
end;

local function unpackPath(p69) -- Line: 241
    if typeof(p69) ~= "string" or (#p69 < 48 or (#p69 % 24 ~= 0 or #p69 > 480)) then
        return nil;
    end;

    local buffer_fromstring_ret = buffer.fromstring(p69);
    local v70 = {};

    for i = 0, #p69 - 24, 24 do
        local v71 = {
            buffer.readf32(buffer_fromstring_ret, i + 0),
            buffer.readf32(buffer_fromstring_ret, i + 4),
            buffer.readf32(buffer_fromstring_ret, i + 8),
            buffer.readf32(buffer_fromstring_ret, i + 12),
            buffer.readf32(buffer_fromstring_ret, i + 16),
            buffer.readf32(buffer_fromstring_ret, i + 20)
        };
        table.insert(v70, v71);
        local _ = i;
    end;

    return v70;
end;

local function straight(p72) -- Line: 252
    for i = 1, #p72 - 1 do
        local v73 = p72[i];
        local v74 = p72[i + 1];
        local v75 = v74[1] - v73[1];
        local v76 = v74[2] - v73[2];
        local v77 = math.abs(v75) + math.abs(v76);
        local math_max_ret = math.max(1e-6, v77);
        local _ = i;

        for _, v in {
            { v73[3], v73[4] },
            { v73[5], v73[6] }
        } do
            local v78 = v[1] - v73[1];

            if math.abs(v78 * v76 - (v[2] - v73[2]) * v75) > math_max_ret * 0.0001 or (v78 < -0.0001 or v75 + 0.0001 < v78) then
                return false;
            end;
        end;
    end;

    return true;
end;

local function pathTimes(p79) -- Line: 265
    local v80 = 0;
    local v81 = {};

    for i, v in p79 do
        v80 = i == 1 and 0 or (i == #p79 and 1 or math.clamp(v[1], v80, 1));
        v81[i] = v80;
    end;

    return v81;
end;

local function pathShapes(p82) -- Line: 275
    -- upvalues: straight (copy), pathTimes (copy)
    if straight(p82) or (math.abs(p82[1][1]) > 0.0001 or math.abs(p82[#p82][1] - 1) > 0.0001) then
        return nil;
    end;

    local v83 = pathTimes(p82);
    local v84 = {};

    for i = 1, #p82 - 1 do
        if v83[i + 1] <= v83[i] then
            return nil;
        end;

        local v85 = p82[i];
        local v86 = { Vector2.new(v85[3], 1 - v85[4]), Vector2.new(v85[5], 1 - v85[6]) };
        table.insert(v84, {
            From = v83[i],
            To = v83[i + 1],
            Handles = v86
        });
        local _ = i;
    end;

    return v84;
end;

function u11.ReadForgeCurve(u87) -- Line: 286
    -- upvalues: unpackPath (copy), pathTimes (copy), straight (copy), pathShapes (copy), CurveMath (copy), EffectMath (copy)
    local v88 = unpackPath(u87);

    if not v88 then
        return nil;
    end;

    local v89 = pathTimes(v88);
    local v90 = {};

    for i, v in v88 do
        table.insert(v90, NumberSequenceKeypoint.new(v89[i], 1 - v[2]));
    end;

    local success2, result = pcall(NumberSequence.new, v90);

    if success2 and straight(v88) then
        return result;
    end;

    if success2 then
        success2 = pathShapes(v88);
    end;

    if not success2 then
        return CurveMath.Simplify(function(p91) -- Line: 299
            -- upvalues: EffectMath (ref), u87 (copy)
            return EffectMath.Ease(u87, p91);
        end);
    end;

    local math_floor_ret = math.floor((20 - #v88) / #success2);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 8);

    for _, v in success2 do
        local From = v.From;
        local To = v.To;
        result = CurveMath.BakeShape(result, From, To, function(p92) -- Line: 304, Name: segment
            -- upvalues: EffectMath (ref), u87 (copy), From (copy), To (copy)
            return EffectMath.Ease(u87, From + (To - From) * p92);
        end, nil, nil, math_clamp_ret);
    end;

    return result;
end;

function u11.ForgeShapes(p93) -- Line: 310
    -- upvalues: unpackPath (copy), pathShapes (copy)
    local v94 = unpackPath(p93);

    return v94 and pathShapes(v94) or nil;
end;

function u11.Read(p95, p96) -- Line: 315
    -- upvalues: u11 (copy), attachmentLabel (copy), u56 (ref), ParticleRuntime (copy), decalSplit (copy)
    if p96.Info then
        return u11.AnimationInfo(p95)[p96.Info] or "—";
    end;

    if p96.Tween then
        return p95.Name;
    end;

    if p96.Switch then
        if p95:GetAttribute("Enabled") == true then
            return true;
        end;

        local v97 = p95:FindFirstChild("VFXGodSettings") or p95:FindFirstChild("PartIcleProperties");

        if not (v97 and (v97:IsA("Configuration") and v97)) then
            v97 = nil;
        end;

        local v98;

        if v97 == nil then
            v98 = false;
        else
            v98 = v97:GetAttribute("Enabled") == true;
        end;

        return v98;
    end;

    if p96.Reference then
        local v99 = p95:FindFirstChild(p96.Key);

        return attachmentLabel(p95, v99 and (v99:IsA("ObjectValue") and v99.Value) or nil, p96.Class);
    end;

    if p96.Particles then
        local v100;

        if u56 then
            v100 = u56[p95];

            if v100 == nil then
                v100 = ParticleRuntime.Read(p95);
                u56[p95] = v100;
            end;
        else
            v100 = ParticleRuntime.Read(p95);
        end;

        local v101 = v100[p96.Key];

        if v101 == nil then
            v101 = p96.Default or v101;
        end;

        return v101;
    end;

    if p96.DecalColor then
        local v102, v103 = decalSplit(p95);

        return p96.DecalColor == "Color" and v102 and v102 or v103;
    end;

    if p96.Property then
        return p95[p96.Key];
    end;

    if p96.Flipbooks then
        p95 = u11.StartFlipbooks(p95)[1];
    elseif p96.Container then
        p95 = p95:FindFirstChild(p96.Container);

        if not (p95 and (p95:IsA("Configuration") and p95)) then
            p95 = nil;
        end;
    end;

    if not p95 then
        return nil;
    end;

    local Attribute = p95:GetAttribute(p96.Key);

    if Attribute == nil then
        return p96.Unset;
    end;

    if p96.Shape then
        local Shape = p96.Shape;

        if Shape and typeof(Attribute) == "number" then
            if Shape == "NumberRange" then
                Attribute = NumberRange.new(Attribute);
            else
                Attribute = NumberSequence.new(Attribute);
            end;
        end;
    end;

    if (p96.ImportedCurve or p96.ForgeCurve) and typeof(Attribute) == "string" then
        return u11.ReadForgeCurve(Attribute) or p96.Unset;
    end;

    return Attribute;
end;

function u11.Common(p104, p105) -- Line: 343
    -- upvalues: u11 (copy)
    if p105.Flipbooks then
        local v106 = {};

        for _, v in p104 do
            for _, v2 in u11.StartFlipbooks(v) do
                table.insert(v106, v2);
            end;
        end;

        if #v106 > 0 then
            local Common = u11.Common;
            local table_clone_ret = table.clone(p105);
            table_clone_ret.Flipbooks = nil;

            return Common(v106, table_clone_ret);
        end;
    end;

    local v107 = u11.Read(p104[1], p105);

    for i = 2, #p104 do
        if u11.Read(p104[i], p105) ~= v107 then
            return v107, true;
        end;

        local _ = i;
    end;

    return v107, false;
end;

local function hidden(p108) -- Line: 361
    if p108 == "FlipbookTextures" then
        return true;
    end;

    if p108 == "_START_VALUE" or p108 == "_END_VALUE" then
        return false;
    end;

    return (p108:sub(1, 1) == "_" or (p108 == "Qwinkle" or p108 == "Transformed")) and true or p108:match("^Is[A-Z]") ~= nil;
end;

local function label(p109, p110) -- Line: 368
    if p110 and (#p109 > #p110 and string.sub(p109, 1, #p110) == p110) then
        p109 = string.sub(p109, #p110 + 1);
    end;

    return p109:gsub("_", " ");
end;

local function blackListField() -- Line: 378
    return {
        Key = "VoidEmitterBlackList",
        Label = "VoidEmitterBlackList",
        Type = "boolean",
        Native = true,
        Unset = false,
        Default = false,
        Hint = "On: emits skip it, and what\'s inside it"
    };
end;

local u111 = {
    AfterImage = {
        Mode = "Viewport: tinted overlay · Model: neon copies",
        Enabled = "Plays on its own until turned off",
        EmitDelay = "Wait before the first snapshot",
        Interval = "Seconds between snapshots",
        Transparency = "Start transparency (Model)",
        DisappearTime = "Fade-out time per snapshot",
        Color = "Gradient a snapshot fades along: fresh → gone",
        SizeScale = "Size vs. the part (1 = same)",
        Material = "Snapshot material",
        EffectDuration = "How long it takes snapshots"
    },
    Screen = {
        Enabled = "Shows when emitted"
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
        EmitDuration = "Seconds an emit keeps sending, Rate copies a second · 0 = EmitCount alone",
        EffectDuration = "Seconds one copy flies · range = random",
        DestroyDelay = "Seconds a copy stays once there",
        Direction = "In: from Range to here · Out: from here to Range",
        Range = "Studs out the curves start (In) or end (Out) · range = random",
        SpreadAngle = "Degrees off the front they spread · 180 = all around",
        Bend = "Studs a curve bows sideways · range = random",
        Easing_Curve = "Flight easing (linear unless set)",
        FacePath = "Copies face where they fly",
        SyncPosition = "Copies follow the attachment as it moves"
    },
    MeshTrail = {
        Enabled = "Plays on its own until turned off",
        Rate = "Copies a second (with Spacing 0)",
        Spacing = "Studs between copies · 0: by Rate",
        EmitCount = "Copies each time",
        EmitDelay = "Wait before the first copy",
        EmitDuration = "Seconds an emit keeps dropping copies",
        Lifetime = "Seconds a copy lasts · range = random",
        MaxCopies = "Most copies at once · the oldest go first",
        Scale_Start = "Size vs. the Template at birth · range = random",
        Scale_End = "Size vs. the Template at the end",
        Scale_Curve = "Size easing over a copy\'s life",
        Transparency_Start = "Transparency at birth",
        Transparency_End = "Transparency at the end",
        Spread = "Random offset, ± studs on each axis",
        Rotation = "Roll at birth in degrees · range = random",
        RotSpeed = "Degrees a second a copy keeps turning",
        Velocity = "Studs a second a copy drifts · range = random",
        SpreadAngle = "Degrees off the front the drift spreads · 180 = all around",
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
        Enabled = "On: everything in its model stays hidden · off, or deleting it, shows all again",
        EffectDuration = "Seconds an emit keeps it hidden · range = random",
        EmitDelay = "Wait before it hides"
    },
    Scatter = {
        Enabled = "Plays on its own until turned off",
        EmitCount = "Copies an emit sends at once",
        Rate = "Copies a second while Enabled, or through EmitDuration",
        EmitDelay = "Wait before the first copy",
        EmitDuration = "Seconds an emit keeps sending, Rate copies a second · 0 = EmitCount alone",
        DestroyDelay = "Seconds a copy stays (longer if its effects run on)",
        Volume = "Box they land in, studs · 0 = the part it sits in",
        Rotation = "Random turn, ± degrees on each axis"
    }
};
local u112 = {
    EmitCount = 1,
    EmitDelay = 0,
    EmitDuration = 0
};

local function resetDefault(p113, p114) -- Line: 471
    -- upvalues: u11 (copy)
    local v115 = p113[1];

    if p114.Key == "_START_VALUE" or p114.Key == "_END_VALUE" then
        if #p113 ~= 1 or u11.TweenTemplates[v115.Name] then
            return nil;
        end;

        local v116 = u11.TweenTarget(v115);

        if not (v116 and (v116 ~= workspace and v116 ~= game)) then
            return nil;
        end;

        local v117, v118, v118 = pcall(u11.TweenValues, v116, v115.Name, u11.TweenAttributeMode(v115));

        if not v117 then
            return nil;
        end;

        local _ = p114.Key == "_START_VALUE";

        return typeof(v118) == p114.Type and v118 and v118 or nil;
    end;

    local v119 = u11.Pristine and u11.Pristine(v115);

    if not v119 then
        return nil;
    end;

    for i = 2, #p113 do
        if u11.Pristine(p113[i]) ~= v119 then
            return nil;
        end;

        local _ = i;
    end;

    local success2, result = pcall(u11.Read, v119, p114);

    if success2 and (result ~= nil and typeof(result) == p114.Type) then
        return result;
    end;

    return nil;
end;

local function attributeSection(p120) -- Line: 490
    local string_lower_ret = string.lower(p120);

    return string_lower_ret:find("hitvfx", 1, true) and "Shape" or ((string_lower_ret:find("emit", 1, true) or (string_lower_ret:find("repeat", 1, true) or (string_lower_ret:find("delay", 1, true) or (string_lower_ret:find("duration", 1, true) or (string_lower_ret:find("lifetime", 1, true) or (string_lower_ret:find("interval", 1, true) or (string_lower_ret:find("rate", 1, true) or (string_lower_ret:find("timescale", 1, true) or string_lower_ret == "enabled")))))))) and "Timing" or ((string_lower_ret:find("color", 1, true) or (string_lower_ret:find("transparency", 1, true) or (string_lower_ret:find("size", 1, true) or (string_lower_ret:find("scale", 1, true) or (string_lower_ret:find("brightness", 1, true) or (string_lower_ret:find("light", 1, true) or (string_lower_ret:find("texture", 1, true) or (string_lower_ret:find("width", 1, true) or (string_lower_ret:find("material", 1, true) or (string_lower_ret:find("fade", 1, true) or string_lower_ret:find("tint", 1, true))))))))))) and "Look" or ((string_lower_ret:find("speed", 1, true) or (string_lower_ret:find("spin", 1, true) or (string_lower_ret:find("rotation", 1, true) or (string_lower_ret:find("velocity", 1, true) or (string_lower_ret:find("accel", 1, true) or (string_lower_ret:find("gravity", 1, true) or (string_lower_ret:find("drag", 1, true) or (string_lower_ret:find("position", 1, true) or (string_lower_ret:find("offset", 1, true) or string_lower_ret:find("turbulence", 1, true)))))))))) and "Motion" or ((string_lower_ret:find("shape", 1, true) or (string_lower_ret:find("target", 1, true) or (string_lower_ret:find("ray", 1, true) or (string_lower_ret:find("seek", 1, true) or (string_lower_ret:find("fork", 1, true) or (string_lower_ret:find("hit", 1, true) or (string_lower_ret:find("collision", 1, true) or (string_lower_ret:find("surface", 1, true) or (string_lower_ret:find("spread", 1, true) or (string_lower_ret:find("direction", 1, true) or string_lower_ret:find("filter", 1, true))))))))))) and "Shape" or "Other"))));
end;

local u121 = {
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
        Keys = { "Speed", "Acceleration", "AccelStrength", "AccelerationTowardsInstance", "Drag", "Turbulence", "TurbulenceFrequency", "EmissionDirection", "SpreadAngle", "DirMode", "VelocityVectored", "InvertMotion", "LookAtInitially", "PosMode", "RotMode", "RotOrder", "UseShape", "Shape", "ShapeDirection", "ShapeInOut", "ShapePartial" }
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

local function isCurve(p122) -- Line: 521
    return p122 == "NumberSequence" and true or p122 == "ColorSequence";
end;

local function held(u123) -- Line: 526
    return function() -- Line: 526
        -- upvalues: u123 (copy)
        return u123;
    end;
end;

local function own(u124) -- Line: 527
    return function(p125) -- Line: 527
        -- upvalues: u124 (copy)
        return p125[u124];
    end;
end;

local function either(u126, u127) -- Line: 528
    return function(p128) -- Line: 529
        -- upvalues: u126 (copy), u127 (copy)
        local Attribute = p128:GetAttribute(u126);

        if Attribute == nil then
            return u127(p128);
        end;

        return Attribute;
    end;
end;

local function ranged(p129) -- Line: 535
    if typeof(p129) == "number" then
        return NumberRange.new(p129);
    end;

    return p129;
end;

local function decalOwn(u130, u131) -- Line: 537
    return function(p132) -- Line: 538
        -- upvalues: u130 (copy), u131 (copy)
        local Start = p132:FindFirstChild("Start");

        if Start then
            Start = Start:FindFirstChildWhichIsA("Decal");
        end;

        if Start then
            Start = Start:GetAttribute(u130);
        end;

        if typeof(Start) == "number" then
            return Start;
        end;

        return u131;
    end;
end;

local u133 = {};
local v134 = {
    Name = "Timing"
};
local v135 = {};
local v136 = {};
local u137 = 0;
v136[1], v136[2], v136[3], v136[4], v136[5] = "EmitDelay", "EmitDelay", "number", function() -- Line: 526
    -- upvalues: u137 (copy)
    return u137;
end, "Wait before it shows";
local v138 = {};
local u139 = 1;
v138[1], v138[2], v138[3], v138[4], v138[5] = "Speed_Start", "Speed Start", "number", function() -- Line: 526
    -- upvalues: u139 (copy)
    return u139;
end, "Play speed at start (1 = normal)";
local v140 = {};
local u141 = 1;
v140[1], v140[2], v140[3], v140[4], v140[5] = "Speed_End", "Speed End", "number", function() -- Line: 526
    -- upvalues: u141 (copy)
    return u141;
end, "Play speed it eases to";
local v142 = {};
local u143 = 0.1;
v142[1], v142[2], v142[3], v142[4], v142[5] = "Speed_Duration", "Speed Duration", "number", function() -- Line: 526
    -- upvalues: u143 (copy)
    return u143;
end, "Seconds to reach Speed_End";
v135[1], v135[2], v135[3], v135[4], v135[5], v135[6] = v136, {
    "EffectDuration",
    "EffectDuration",
    "NumberRange",

    function(p144) -- Line: 549
        local u145 = 1;

        local function u146() -- Line: 526
            -- upvalues: u145 (copy)
            return u145;
        end;

        local u147 = "Duration";
        local v149 = (function(p148) -- Line: 529
            -- upvalues: u147 (copy), u146 (copy)
            local Attribute = p148:GetAttribute(u147);

            if Attribute == nil then
                return u146(p148);
            end;

            return Attribute;
        end)(p144);

        if typeof(v149) == "number" then
            return NumberRange.new(v149);
        end;

        return v149;
    end,

    "Seconds it plays · range = random"
}, v138, v140, v142, { "Speed_Curve", "Speed Curve", "curve", nil, "Speed easing" };
v134.Fields = v135;
local v150 = {
    Name = "Width"
};
local v151 = {};
local v152 = {};
local u153 = "Width0";

local function u155(p154) -- Line: 527
    -- upvalues: u153 (copy)
    return p154[u153];
end;

local u156 = "StartWidth0";
v152[1], v152[2], v152[3], v152[4], v152[5] = "Width0_Start", "Width0 Start", "number", function(p157) -- Line: 529
    -- upvalues: u156 (copy), u155 (copy)
    local Attribute = p157:GetAttribute(u156);

    if Attribute == nil then
        return u155(p157);
    end;

    return Attribute;
end, "Width0 at start";
local v158 = {};
local u159 = "Width0";

local function u161(p160) -- Line: 527
    -- upvalues: u159 (copy)
    return p160[u159];
end;

local u162 = "Width0";
v158[1], v158[2], v158[3], v158[4], v158[5] = "Width0_End", "Width0 End", "number", function(p163) -- Line: 529
    -- upvalues: u162 (copy), u161 (copy)
    local Attribute = p163:GetAttribute(u162);

    if Attribute == nil then
        return u161(p163);
    end;

    return Attribute;
end, "Width0 at end";
local v164 = {};
local u165 = "Width1";

local function u167(p166) -- Line: 527
    -- upvalues: u165 (copy)
    return p166[u165];
end;

local u168 = "StartWidth1";
v164[1], v164[2], v164[3], v164[4], v164[5] = "Width1_Start", "Width1 Start", "number", function(p169) -- Line: 529
    -- upvalues: u168 (copy), u167 (copy)
    local Attribute = p169:GetAttribute(u168);

    if Attribute == nil then
        return u167(p169);
    end;

    return Attribute;
end, "Width1 at start";
local v170 = {};
local u171 = "Width1";

local function u173(p172) -- Line: 527
    -- upvalues: u171 (copy)
    return p172[u171];
end;

local u174 = "Width1";
v170[1], v170[2], v170[3], v170[4], v170[5] = "Width1_End", "Width1 End", "number", function(p175) -- Line: 529
    -- upvalues: u174 (copy), u173 (copy)
    local Attribute = p175:GetAttribute(u174);

    if Attribute == nil then
        return u173(p175);
    end;

    return Attribute;
end, "Width1 at end";
v151[1], v151[2], v151[3], v151[4], v151[5], v151[6] = v152, v158, { "Width0_Curve", "Width0 Curve", "curve", nil, "Width0 easing" }, v164, v170, { "Width1_Curve", "Width1 Curve", "curve", nil, "Width1 easing" };
v150.Fields = v151;
local v176 = {
    Name = "CurveSize"
};
local v177 = {};
local v178 = {};
local u179 = "CurveSize0";
v178[1], v178[2], v178[3], v178[4], v178[5] = "CurveSize0_Start", "CurveSize0 Start", "number", function(p180) -- Line: 527
    -- upvalues: u179 (copy)
    return p180[u179];
end, "CurveSize0 at start";
local v181 = {};
local u182 = "CurveSize0";
v181[1], v181[2], v181[3], v181[4], v181[5] = "CurveSize0_End", "CurveSize0 End", "number", function(p183) -- Line: 527
    -- upvalues: u182 (copy)
    return p183[u182];
end, "CurveSize0 at end";
local v184 = {};
local u185 = "CurveSize1";
v184[1], v184[2], v184[3], v184[4], v184[5] = "CurveSize1_Start", "CurveSize1 Start", "number", function(p186) -- Line: 527
    -- upvalues: u185 (copy)
    return p186[u185];
end, "CurveSize1 at start";
local v187 = {};
local u188 = "CurveSize1";
v187[1], v187[2], v187[3], v187[4], v187[5] = "CurveSize1_End", "CurveSize1 End", "number", function(p189) -- Line: 527
    -- upvalues: u188 (copy)
    return p189[u188];
end, "CurveSize1 at end";
v177[1], v177[2], v177[3], v177[4], v177[5], v177[6] = v178, v181, { "CurveSize0_Curve", "CurveSize0 Curve", "curve", nil, "CurveSize0 easing" }, v184, v187, { "CurveSize1_Curve", "CurveSize1 Curve", "curve", nil, "CurveSize1 easing" };
v176.Fields = v177;
local v190 = {
    Name = "Transparency"
};
local v191 = {};
local v192 = {};
local u193 = 1;
v192[1], v192[2], v192[3], v192[4], v192[5] = "Transparency_Scale_Start", "Transparency Scale Start", "number", function() -- Line: 526
    -- upvalues: u193 (copy)
    return u193;
end, "Transparency scale · 0 solid, 2 gone";
local v194 = {};
local u195 = 1;

local function u196() -- Line: 526
    -- upvalues: u195 (copy)
    return u195;
end;

local u197 = "EndTransparencyScale";
v194[1], v194[2], v194[3], v194[4], v194[5] = "Transparency_Scale_End", "Transparency Scale End", "number", function(p198) -- Line: 529
    -- upvalues: u197 (copy), u196 (copy)
    local Attribute = p198:GetAttribute(u197);

    if Attribute == nil then
        return u196(p198);
    end;

    return Attribute;
end, "Scale at end · 2 = gone";
v191[1], v191[2], v191[3] = v192, v194, { "Transparency_Scale_Curve", "Transparency Scale Curve", "curve", nil, "Fade easing" };
v190.Fields = v191;
local v199 = {
    Name = "Length"
};
local v200 = {};
local v201 = {};
local NumberRange_new_ret = NumberRange.new(1);
v201[1], v201[2], v201[3], v201[4], v201[5] = "Length_Scale_Start", "Length Scale Start", "NumberRange", function() -- Line: 526
    -- upvalues: NumberRange_new_ret (copy)
    return NumberRange_new_ret;
end, "Length scale at start · range = random";
local v202 = {};
local NumberRange_new_ret2 = NumberRange.new(1);
v202[1], v202[2], v202[3], v202[4], v202[5] = "Length_Scale_End", "Length Scale End", "NumberRange", function() -- Line: 526
    -- upvalues: NumberRange_new_ret2 (copy)
    return NumberRange_new_ret2;
end, "Length scale at end · range = random";
v200[1], v200[2], v200[3] = v201, v202, { "Length_Scale_Curve", "Length Scale Curve", "curve", nil, "Length easing" };
v199.Fields = v200;
local v203 = {
    Name = "Texture"
};
local v204 = {};
local v205 = {};
local u206 = "TextureLength";
v205[1], v205[2], v205[3], v205[4], v205[5] = "Length_Texture_Start", "Length Texture Start", "number", function(p207) -- Line: 527
    -- upvalues: u206 (copy)
    return p207[u206];
end, "TextureLength at start";
local v208 = {};
local u209 = "TextureLength";
v208[1], v208[2], v208[3], v208[4], v208[5] = "Length_Texture_End", "Length Texture End", "number", function(p210) -- Line: 527
    -- upvalues: u209 (copy)
    return p210[u209];
end, "TextureLength at end";
local v211 = {};
local u212 = "TextureSpeed";
v211[1], v211[2], v211[3], v211[4], v211[5] = "Speed_Texture_Start", "Speed Texture Start", "number", function(p213) -- Line: 527
    -- upvalues: u212 (copy)
    return p213[u212];
end, "TextureSpeed at start";
local v214 = {};
local u215 = "TextureSpeed";
v214[1], v214[2], v214[3], v214[4], v214[5] = "Speed_Texture_End", "Speed Texture End", "number", function(p216) -- Line: 527
    -- upvalues: u215 (copy)
    return p216[u215];
end, "TextureSpeed at end";
v204[1], v204[2], v204[3], v204[4], v204[5], v204[6] = v205, v208, { "Length_Texture_Curve", "Length Texture Curve", "curve", nil, "TextureLength easing" }, v211, v214, { "Speed_Texture_Curve", "Speed Texture Curve", "curve", nil, "TextureSpeed easing" };
v203.Fields = v204;
u133[1], u133[2], u133[3], u133[4], u133[5], u133[6] = v134, v150, v176, v190, v199, v203;
local u217 = {};
local v218 = {};
local u219 = false;
v218[1], v218[2], v218[3], v218[4], v218[5] = "FlipbookEnabled", "FlipbookEnabled", "boolean", function() -- Line: 526
    -- upvalues: u219 (copy)
    return u219;
end, "Plays the frames (set in ••• → Flipbook)";
local v220 = {};
local u221 = 0;
v220[1], v220[2], v220[3], v220[4], v220[5] = "Flipbook_FPS", "Flipbook FPS", "number", function() -- Line: 526
    -- upvalues: u221 (copy)
    return u221;
end, "Frames per second · overrides Duration";
local v222 = {};
local u223 = 1;
v222[1], v222[2], v222[3], v222[4], v222[5] = "Flipbook_Speed", "Flipbook Speed", "number", function() -- Line: 526
    -- upvalues: u223 (copy)
    return u223;
end, "Pace multiplier (0 = hold)";
local v224 = {};
local u225 = 0;
v224[1], v224[2], v224[3], v224[4], v224[5] = "Flipbook_Loops", "Flipbook Loops", "number", function() -- Line: 526
    -- upvalues: u225 (copy)
    return u225;
end, "Plays before it holds · 0 = endless";
v224.Integer = true;
local v226 = {};
local u227 = 0;
v226[1], v226[2], v226[3], v226[4], v226[5] = "Flipbook_Delay", "Flipbook Delay", "number", function() -- Line: 526
    -- upvalues: u227 (copy)
    return u227;
end, "Wait before it plays";
local v228 = {};
local u229 = 1;
v228[1], v228[2], v228[3], v228[4], v228[5] = "Flipbook_StartFrame", "Flipbook StartFrame", "number", function() -- Line: 526
    -- upvalues: u229 (copy)
    return u229;
end, "Frame it starts at";
v228.Integer = true;
local v230 = {};
local u231 = false;
v230[1], v230[2], v230[3], v230[4], v230[5] = "Flipbook_Reverse", "Flipbook Reverse", "boolean", function() -- Line: 526
    -- upvalues: u231 (copy)
    return u231;
end, "Play backwards";
local v232 = {};
local u233 = false;
v232[1], v232[2], v232[3], v232[4], v232[5] = "Flipbook_StartRandom", "Flipbook StartRandom", "boolean", function() -- Line: 526
    -- upvalues: u233 (copy)
    return u233;
end, "Each copy starts at a random point";
local v234 = {};
local u235 = false;
v234[1], v234[2], v234[3], v234[4], v234[5] = "SyncDuration", "SyncDuration", "boolean", function() -- Line: 526
    -- upvalues: u235 (copy)
    return u235;
end, "Fit plays into the effect\'s duration";
u217[1], u217[2], u217[3], u217[4], u217[5], u217[6], u217[7], u217[8], u217[9], u217[10], u217[11], u217[12], u217[13] = v218, {
    "Flipbook_Mode",
    "Flipbook Mode",
    "string",
    nil,
    "Once (holds last) · Loop · PingPong · Random",
    Unset = "Once"
}, {
    "Flipbook_Change_Duration",
    "Flipbook Change Duration",
    "number",
    nil,
    "Seconds per play (unset: effect\'s)",
    Shown = "Duration"
}, v220, v222, v224, v226, v228, {
    "Flipbook_EndFrame",
    "Flipbook EndFrame",
    "number",
    nil,
    "Frame it ends at · 0 = last",
    Integer = true,
    Shown = "Last"
}, v230, v232, {
    "Flipbook_Change_Curve",
    "Flipbook Change Curve",
    "curve",
    nil,
    "Frame easing (linear unless set)",
    Linear = true
}, v234;
table.insert(u133, {
    Name = "Flipbook",
    Fields = u217
});
local u236 = {};
local v237 = {};
local u238 = "UVOffset";
v237[1], v237[2], v237[3], v237[4], v237[5] = "UVOffset_Start", "UVOffset Start", "Vector2", function(p239) -- Line: 527
    -- upvalues: u238 (copy)
    return p239[u238];
end, "UVOffset at start (1 = one texture)";
local v240 = {};
local u241 = "UVOffset";

local function u243(p242) -- Line: 527
    -- upvalues: u241 (copy)
    return p242[u241];
end;

local u244 = "UVOffset_Start";
v240[1], v240[2], v240[3], v240[4], v240[5] = "UVOffset_End", "UVOffset End", "Vector2", function(p245) -- Line: 529
    -- upvalues: u244 (copy), u243 (copy)
    local Attribute = p245:GetAttribute(u244);

    if Attribute == nil then
        return u243(p245);
    end;

    return Attribute;
end, "UVOffset at end · 0,0 → 1,0 on Loop scrolls";
local v246 = {};
local u247 = "UVScale";
v246[1], v246[2], v246[3], v246[4], v246[5] = "UVScale_Start", "UVScale Start", "Vector2", function(p248) -- Line: 527
    -- upvalues: u247 (copy)
    return p248[u247];
end, "UVScale at start (1,1 = once)";
local v249 = {};
local u250 = "UVScale";

local function u252(p251) -- Line: 527
    -- upvalues: u250 (copy)
    return p251[u250];
end;

local u253 = "UVScale_Start";
v249[1], v249[2], v249[3], v249[4], v249[5] = "UVScale_End", "UVScale End", "Vector2", function(p254) -- Line: 529
    -- upvalues: u253 (copy), u252 (copy)
    local Attribute = p254:GetAttribute(u253);

    if Attribute == nil then
        return u252(p254);
    end;

    return Attribute;
end, "UVScale at end";
local v255 = {};
local u256 = 1;
v255[1], v255[2], v255[3], v255[4], v255[5] = "UV_Speed", "UV Speed", "number", function() -- Line: 526
    -- upvalues: u256 (copy)
    return u256;
end, "Pace multiplier (0 = hold)";
local v257 = {};
local u258 = 0;
v257[1], v257[2], v257[3], v257[4], v257[5] = "UV_Loops", "UV Loops", "number", function() -- Line: 526
    -- upvalues: u258 (copy)
    return u258;
end, "Plays before it holds · 0 = endless";
v257.Integer = true;
local v259 = {};
local u260 = 0;
v259[1], v259[2], v259[3], v259[4], v259[5] = "UV_Delay", "UV Delay", "number", function() -- Line: 526
    -- upvalues: u260 (copy)
    return u260;
end, "Wait before it moves";
local v261 = {};
local u262 = false;
v261[1], v261[2], v261[3], v261[4], v261[5] = "UV_StartRandom", "UV StartRandom", "boolean", function() -- Line: 526
    -- upvalues: u262 (copy)
    return u262;
end, "Each copy starts at a random point";
u236[1], u236[2], u236[3], u236[4], u236[5], u236[6], u236[7], u236[8], u236[9], u236[10], u236[11] = v237, v240, v246, v249, {
    "UV_Mode",
    "UV Mode",
    "string",
    nil,
    "Once (holds end) · Loop · PingPong",
    Unset = "Once"
}, {
    "UV_Duration",
    "UV Duration",
    "number",
    nil,
    "Seconds start → end (0: effect\'s)",
    Shown = "Duration"
}, v255, v257, v259, v261, {
    "UV_Curve",
    "UV Curve",
    "curve",
    nil,
    "Easing (linear unless set)",
    Linear = true
};

local function partDefault(p263) -- Line: 626
    local Start = p263:FindFirstChild("Start");

    return Start and Start:FindFirstChildWhichIsA("Decal") and 1 or 0;
end;

local u264 = {};
local v265 = {
    Name = "Timing"
};
local v266 = {};
local v267 = {};
local u268 = 0;
v267[1], v267[2], v267[3], v267[4], v267[5] = "EmitDelay", "EmitDelay", "number", function() -- Line: 526
    -- upvalues: u268 (copy)
    return u268;
end, "Wait before it starts";
local v269 = {};
local u270 = 1;
v269[1], v269[2], v269[3], v269[4], v269[5] = "EmitCount", "EmitCount", "number", function() -- Line: 526
    -- upvalues: u270 (copy)
    return u270;
end, "Copies per emit";
v269.Integer = true;
local v271 = {};
local u272 = 0;
v271[1], v271[2], v271[3], v271[4], v271[5] = "EmitDuration", "EmitDuration", "number", function() -- Line: 526
    -- upvalues: u272 (copy)
    return u272;
end, "Seconds an emit keeps sending EmitCount, Rate times a second (a VFXForge mesh needs ConstantVFX) · 0 = once";
local v273 = {};
local u274 = 5;
v273[1], v273[2], v273[3], v273[4], v273[5] = "Rate", "Rate", "number", function() -- Line: 526
    -- upvalues: u274 (copy)
    return u274;
end, "Sends a second while Enabled, or through EmitDuration";
local v275 = {};
local u276 = 0;
v275[1], v275[2], v275[3], v275[4], v275[5] = "DestroyDelay", "DestroyDelay", "number", function() -- Line: 526
    -- upvalues: u276 (copy)
    return u276;
end, "Seconds it stays at End";
local v277 = {};
local u278 = 1;
v277[1], v277[2], v277[3], v277[4], v277[5] = "Speed_Start", "Speed Start", "number", function() -- Line: 526
    -- upvalues: u278 (copy)
    return u278;
end, "Play speed at start (1 = normal)";
local v279 = {};
local u280 = 1;
v279[1], v279[2], v279[3], v279[4], v279[5] = "Speed_End", "Speed End", "number", function() -- Line: 526
    -- upvalues: u280 (copy)
    return u280;
end, "Play speed it eases to";
local v281 = {};
local u282 = 0.1;
v281[1], v281[2], v281[3], v281[4], v281[5] = "Speed_Duration", "Speed Duration", "number", function() -- Line: 526
    -- upvalues: u282 (copy)
    return u282;
end, "Seconds to reach Speed_End";
v266[1], v266[2], v266[3], v266[4], v266[5], v266[6], v266[7], v266[8], v266[9], v266[10] = {
    "EffectDuration",
    "EffectDuration",
    "NumberRange",

    function(p283) -- Line: 632
        local u284 = 1;

        local function u285() -- Line: 526
            -- upvalues: u284 (copy)
            return u284;
        end;

        local u286 = "Duration";
        local v288 = (function(p287) -- Line: 529
            -- upvalues: u286 (copy), u285 (copy)
            local Attribute = p287:GetAttribute(u286);

            if Attribute == nil then
                return u285(p287);
            end;

            return Attribute;
        end)(p283);

        if typeof(v288) == "number" then
            return NumberRange.new(v288);
        end;

        return v288;
    end,

    "Seconds Start → End · range = random"
}, v267, v269, v271, v273, v275, v277, v279, v281, { "Speed_Curve", "Speed Curve", "curve", nil, "Speed easing" };
v265.Fields = v266;
local v289 = {
    Name = "TimeScale"
};
local v290 = {};
local v291 = {};
local u292 = 1;
v291[1], v291[2], v291[3], v291[4], v291[5] = "TimeScale_Start", "TimeScale Start", "number", function() -- Line: 526
    -- upvalues: u292 (copy)
    return u292;
end, "Pace at start · Start or End set: they take over";
local v293 = {};
local u294 = 1;
v293[1], v293[2], v293[3], v293[4], v293[5] = "TimeScale_End", "TimeScale End", "number", function() -- Line: 526
    -- upvalues: u294 (copy)
    return u294;
end, "Pace it eases to";
v290[1], v290[2], v290[3], v290[4], v290[5] = {
    "TimeScale",
    "TimeScale",
    "NumberSequence",
    nil,
    "Its pace along its life: 1 normal, 0.5 half, 2 double · Graph draws it",
    Unset = NumberSequence.new(1)
}, v291, v293, {
    "TimeScale_Duration",
    "TimeScale Duration",
    "number",
    nil,
    "Seconds Start → End, or TimeScale\'s curve (unset: EffectDuration)",
    Shown = "EffectDuration"
}, { "TimeScale_Curve", "TimeScale Curve", "curve", nil, "Start → End easing" };
v289.Fields = v290;
local v295 = {
    Name = "Motion"
};
local v296 = {};
local v297 = {};
local u298 = false;
v297[1], v297[2], v297[3], v297[4], v297[5] = "SyncPosition", "SyncPosition", "boolean", function() -- Line: 526
    -- upvalues: u298 (copy)
    return u298;
end, "Copies follow the origin";
local v299 = {};
local u300 = Vector3.new(0, 0, 0);
v299[1], v299[2], v299[3], v299[4], v299[5] = "MinInitRot", "MinInitRot", "Vector3", function() -- Line: 526
    -- upvalues: u300 (copy)
    return u300;
end, "Random start rotation, min (°)";
local v301 = {};
local u302 = Vector3.new(0, 0, 0);
v301[1], v301[2], v301[3], v301[4], v301[5] = "MaxInitRot", "MaxInitRot", "Vector3", function() -- Line: 526
    -- upvalues: u302 (copy)
    return u302;
end, "Random start rotation, max (°)";
local v303 = {};
local u304 = Vector3.new(0, 0, 0);
v303[1], v303[2], v303[3], v303[4], v303[5] = "SpreadAngle", "SpreadAngle", "Vector3", function() -- Line: 526
    -- upvalues: u304 (copy)
    return u304;
end, "Random tilt per copy (°)";
local v305 = {};
local u306 = false;
v305[1], v305[2], v305[3], v305[4], v305[5] = "RotAroundOrigin", "RotAroundOrigin", "boolean", function() -- Line: 526
    -- upvalues: u306 (copy)
    return u306;
end, "Spin around the origin";
local v307 = {};
local NumberRange_new_ret3 = NumberRange.new(0);
v307[1], v307[2], v307[3], v307[4], v307[5] = "Part_RotSpeed_Start", "Part RotSpeed Start", "NumberRange", function() -- Line: 526
    -- upvalues: NumberRange_new_ret3 (copy)
    return NumberRange_new_ret3;
end, "Spin at start (rad/s) · range = random";
local v308 = {};
local NumberRange_new_ret4 = NumberRange.new(0);
v308[1], v308[2], v308[3], v308[4], v308[5] = "Part_RotSpeed_End", "Part RotSpeed End", "NumberRange", function() -- Line: 526
    -- upvalues: NumberRange_new_ret4 (copy)
    return NumberRange_new_ret4;
end, "Spin it eases to";
v296[1], v296[2], v296[3], v296[4], v296[5], v296[6], v296[7], v296[8], v296[9] = { "Part_CFrame_Curve", "Part CFrame Curve", "curve", nil, "Start → End move easing" }, v297, v299, v301, v303, v305, v307, v308, { "Part_RotSpeed_Curve", "Part RotSpeed Curve", "curve", nil, "Spin easing" };
v295.Fields = v296;
local v309 = {
    Name = "Look",
    Fields = {
        {
            "Part_Transparency_Start",
            "Part Transparency Start",
            "number",
            partDefault,
            "Transparency at start · past 1 or below 0 holds before it shows / fades"
        },
        {
            "Part_Transparency_End",
            "Part Transparency End",
            "number",
            partDefault,
            "Transparency at end · past 1 fades out early"
        },
        { "Part_Transparency_Curve", "Part Transparency Curve", "curve", nil, "Transparency easing" },
        { "Part_Size_Curve", "Part Size Curve", "curve", nil, "Size easing, Start → End" },
        {
            "Part_Color",
            "Part Color",
            "ColorSequence",
            nil,
            "Gradient over its life · Start and End take its first and last colours",
            Unset = ColorSequence.new(Color3.new(1, 1, 1)),
            MeshColor = true
        },
        { "Part_Color_Curve", "Part Color Curve", "curve", nil, "Color easing along the gradient, or Start → End · unset keeps Start\'s" },
        { "Mesh_Scale_Curve", "Mesh Scale Curve", "curve", nil, "SpecialMesh Scale easing" }
    }
};
local v310 = {
    Name = "Decals",
    Decals = true
};
local v311 = {};
local v312 = {};
local u313 = "Transparency_Start";
local u314 = 0;
v312[1], v312[2], v312[3], v312[4], v312[5] = "Decal_Transparency_Start", "Decal Transparency Start", "number", function(p315) -- Line: 538
    -- upvalues: u313 (copy), u314 (copy)
    local Start = p315:FindFirstChild("Start");

    if Start then
        Start = Start:FindFirstChildWhichIsA("Decal");
    end;

    if Start then
        Start = Start:GetAttribute(u313);
    end;

    if typeof(Start) == "number" then
        return Start;
    end;

    return u314;
end, "Decal transparency at start · below 0 holds it solid a while";
v312.Mirror = "Transparency_Start";
local v316 = {};
local u317 = "Transparency_End";
local u318 = 1;
v316[1], v316[2], v316[3], v316[4], v316[5] = "Decal_Transparency_End", "Decal Transparency End", "number", function(p319) -- Line: 538
    -- upvalues: u317 (copy), u318 (copy)
    local Start = p319:FindFirstChild("Start");

    if Start then
        Start = Start:FindFirstChildWhichIsA("Decal");
    end;

    if Start then
        Start = Start:GetAttribute(u317);
    end;

    if typeof(Start) == "number" then
        return Start;
    end;

    return u318;
end, "Decal transparency at end · past 1 fades out early";
v316.Mirror = "Transparency_End";
local v320 = {};
local u321 = 0;
v320[1], v320[2], v320[3], v320[4], v320[5] = "FlipbookFadeOffset", "FlipbookFadeOffset", "number", function() -- Line: 526
    -- upvalues: u321 (copy)
    return u321;
end, "Extra time for a decal flipbook";
v311[1], v311[2], v311[3], v311[4], v311[5], v311[6] = v312, v316, {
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
    "Gradient over its life · Start and End decals take its first and last colours, a glow keeps its Brightness",
    Unset = ColorSequence.new(Color3.new(1, 1, 1)),
    DecalGradient = true
}, { "Decal_Color_Curve", "Decal Color Curve", "curve", nil, "Color easing along the gradient" }, v320;
v310.Fields = v311;
local v322 = {
    Name = "Flipbook",
    Flipbooks = true
};
local v323 = {};
local v324 = {};
local u325 = false;
v324[1], v324[2], v324[3], v324[4], v324[5] = "SyncDuration", "SyncDuration", "boolean", function() -- Line: 526
    -- upvalues: u325 (copy)
    return u325;
end, "On: it ends exactly when the mesh reaches End";
v324.Flipbooks = true;
v323[1], v323[2] = {
    "Flipbook_Change_Duration",
    "Duration",
    "number",
    nil,
    "Seconds it plays (unset: EffectDuration) · SyncDuration overrides it",
    Shown = "EffectDuration",
    Flipbooks = true
}, v324;
v322.Fields = v323;
u264[1], u264[2], u264[3], u264[4], u264[5], u264[6] = v265, v289, v295, v309, v310, v322;
local u326 = {};

local function forgeDefault(p327) -- Line: 716
    -- upvalues: u326 (copy), u11 (copy)
    local v328 = p327 and "Linear" or "OutCubic";

    if not u326[v328] then
        u326[v328] = u11.ReadForgeCurve(p327 and u11.ForgeLinear or u11.ForgeOutCubic);
    end;

    return u326[v328];
end;

function u11.ForgeData(p329, p330) -- Line: 723
    -- upvalues: u326 (copy), u11 (copy)
    if not (p330.ImportedCurve or p330.ForgeCurve) then
        return nil;
    end;

    local v331;

    if p330.Container then
        v331 = p329:FindFirstChild(p330.Container);

        if not (v331 and (v331:IsA("Configuration") and v331)) then
            v331 = nil;
        end;
    else
        v331 = p329;
    end;

    if v331 then
        v331 = v331:GetAttribute(p330.Key);
    end;

    if v331 == nil and p330.Mirror then
        v331 = p329:FindFirstChild("Start");

        if v331 then
            v331 = v331:FindFirstChildWhichIsA("Decal");
        end;

        if v331 then
            v331 = v331:GetAttribute(p330.Mirror);
        end;
    end;

    if v331 == nil then
        local Unset = p330.Unset;

        if not u326.OutCubic then
            u326.OutCubic = u11.ReadForgeCurve(u11.ForgeOutCubic);
        end;

        if Unset == u326.OutCubic then
            v331 = u11.ForgeOutCubic;
        end;
    end;

    return typeof(v331) == "string" and v331 and v331 or nil;
end;

local function placeholder(u332) -- Line: 738
    -- upvalues: u11 (copy)
    return function(p333) -- Line: 739
        -- upvalues: u332 (copy), u11 (ref)
        local v334 = u332(p333[1]);

        for i = 2, #p333 do
            if u332(p333[i]) ~= v334 then
                return "Default";
            end;

            local _ = i;
        end;

        return u11.Format(v334);
    end;
end;

local function specGroup(p335, p336, p337) -- Line: 745
    -- upvalues: u326 (copy), u11 (copy)
    local v338 = {};

    for _, v in p336 do
        local v339 = v[1];
        local v340 = v[3];
        local u341 = v[4];
        local v342 = {
            Native = true,
            NoReset = false,
            Key = v339,
            Label = v[2],
            Type = v340,
            Hint = v[5],
            Integer = v.Integer
        };
        local v343;

        if v340 == "curve" then
            v343 = nil;
        else
            v343 = v340 == "NumberSequence" and true or v340 == "ColorSequence" or nil;
        end;

        v342.Curve = v343;
        v342.MeshColor = v.MeshColor;
        v342.DecalGradient = v.DecalGradient;
        v342.Mirror = v.Mirror;

        if v340 == "curve" then
            v342.Type = "NumberSequence";
            v342.Curve = true;
            v342.Easing = true;
            v342.ForgeCurve = true;
            local Linear = v.Linear;
            local v344 = Linear and "Linear" or "OutCubic";

            if not u326[v344] then
                u326[v344] = u11.ReadForgeCurve(Linear and u11.ForgeLinear or u11.ForgeOutCubic);
            end;

            v342.Unset = u326[v344];
        elseif v.Unset == nil then
            if u341 then
                function v342.Placeholder(p345) -- Line: 739
                    -- upvalues: u341 (copy), u11 (ref)
                    local v346 = u341(p345[1]);

                    for i = 2, #p345 do
                        if u341(p345[i]) ~= v346 then
                            return "Default";
                        end;

                        local _ = i;
                    end;

                    return u11.Format(v346);
                end;
            elseif v.Shown then
                local Shown = v.Shown;

                function v342.Placeholder() -- Line: 526
                    -- upvalues: Shown (copy)
                    return Shown;
                end;
            end;
        else
            v342.Unset = v.Unset;
        end;

        v342.Flipbooks = v.Flipbooks;

        if not v.Flipbooks then
            p337[v339] = true;
        end;

        table.insert(v338, v342);
    end;

    return {
        Name = p335,
        Fields = v338
    };
end;

local function beamGroups(p347) -- Line: 770
    -- upvalues: u133 (copy), specGroup (copy)
    local v348 = {};

    for _, v in u133 do
        local v349 = specGroup("Beam · " .. v.Name, v.Fields, p347);
        table.insert(v348, v349);
    end;

    return v348;
end;

function u11.MeshType(p350) -- Line: 776
    -- upvalues: EffectRegistry (copy)
    if not p350:IsA("Model") or EffectRegistry.Kind(p350) ~= "Mesh" then
        return nil;
    end;

    local Start = p350:FindFirstChild("Start");

    return Start:IsA("MeshPart") and "MeshPart" or (Start:FindFirstChildWhichIsA("Decal") and "DecalMesh" or "PartMesh");
end;

local function meshGroups(p351, p352) -- Line: 783
    -- upvalues: u11 (copy), u264 (copy), specGroup (copy), decalSplit (copy)
    local v353 = u11.MeshType(p351[1]);
    local v354 = true;
    local v355 = true;

    for _, v in p351 do
        v353 = u11.MeshType(v) ~= v353 and "Mesh" or v353;
        local Start = v:FindFirstChild("Start");

        if not (Start and Start:FindFirstChildWhichIsA("Decal")) then
            v354 = false;
        end;

        if #u11.StartFlipbooks(v) == 0 then
            v355 = false;
        end;
    end;

    local v356 = {};

    for _, v in u264 do
        if not (v.Decals and not v354 or v.Flipbooks and not v355) then
            local v357 = specGroup(v353 .. " · " .. v.Name, v.Fields, p352);
            table.insert(v356, v357);
        end;
    end;

    local Start = p351[1]:FindFirstChild("Start");
    local End = p351[1]:FindFirstChild("End");
    local v358;

    if Start then
        v358 = Start:FindFirstChildWhichIsA("Decal");
    else
        v358 = Start;
    end;

    local v359;

    if End then
        v359 = End:FindFirstChildWhichIsA("Decal");
    else
        v359 = End;
    end;

    for _, v in v356 do
        for _, v2 in v.Fields do
            if v2.MeshColor and (Start and (End and (Start:IsA("BasePart") and End:IsA("BasePart")))) then
                v2.Unset = ColorSequence.new(Start.Color, End.Color);
            elseif v2.DecalGradient and v358 then
                local v360 = decalSplit(v358);
                local ColorSequence_new = ColorSequence.new;
                local v361;

                if v359 then
                    v361 = decalSplit(v359) or v360;
                else
                    v361 = v360;
                end;

                v2.Unset = ColorSequence_new(v360, v361);
            elseif v2.Mirror and (v2.ForgeCurve and v358) then
                local Attribute = v358:GetAttribute(v2.Mirror);

                if typeof(Attribute) == "NumberSequence" then
                    v2.Unset = Attribute;
                elseif typeof(Attribute) == "string" then
                    v2.Unset = u11.ReadForgeCurve(Attribute) or v2.Unset;
                end;
            end;
        end;
    end;

    return v356;
end;

local u362 = { "Decal", "Trail", "MeshPart", "SpecialMesh" };

local function flipbookHolder(p363) -- Line: 821
    -- upvalues: EffectRegistry (copy), u362 (copy)
    local v364 = EffectRegistry.Kind(p363) == "Mesh";

    for _, v in u362 do
        if p363:IsA(v) then
            v364 = true;
            break;
        end;
    end;

    if not v364 then
        return false;
    end;

    local v365;

    if p363:GetAttribute("FlipbookTextures") == nil and p363:GetAttribute("FlipbookEnabled") == nil then
        v365 = p363:IsA("Decal") and p363:FindFirstChildWhichIsA("Decal") ~= nil;
    else
        v365 = true;
    end;

    return v365;
end;

u11.InfoLoaded = Instance.new("BindableEvent");
local u366 = {
    Animation = true,
    KeyframeSequence = true,
    CurveAnimation = true
};
local u367 = {};

local function seconds(p368) -- Line: 834
    return string.gsub(string.format("%.3f", p368), "%.?0+$", "");
end;

local function names(p369) -- Line: 835
    local v370 = {};

    for i in p369 do
        table.insert(v370, i);
    end;

    table.sort(v370);

    if #v370 == 0 then
        return "None";
    end;

    if #v370 > 6 then
        return table.concat(v370, ", ", 1, 6) .. " … (" .. #v370 .. ")";
    end;

    return table.concat(v370, ", ");
end;

local function describeClip(p371) -- Line: 843
    -- upvalues: names (copy)
    local v372 = 0;
    local v373 = 0;
    local v374 = {};
    local v375 = {};
    local v376 = p371:IsA("KeyframeSequence");

    if v376 then
        local Keyframes = p371:GetKeyframes();
        v373 = #Keyframes;

        for _, v in Keyframes do
            v372 = math.max(v372, v.Time);

            if v.Name ~= "Keyframe" then
                v374[v.Name] = true;
            end;

            for _, v2 in v:GetMarkers() do
                v374[v2.Name] = true;
            end;

            for _, descendant in v:GetDescendants() do
                if descendant:IsA("Pose") and (descendant.Weight > 0 and descendant.Name ~= "HumanoidRootPart") then
                    v375[descendant.Name] = true;
                end;
            end;
        end;
    else
        for _, descendant in p371:GetDescendants() do
            if descendant:IsA("FloatCurve") or descendant:IsA("RotationCurve") then
                local Keys = descendant:GetKeys();
                v373 = v373 + #Keys;

                if #Keys > 0 then
                    v372 = math.max(v372, Keys[#Keys].Time);
                end;

                local v377 = descendant:FindFirstAncestorWhichIsA("Folder");

                if v377 then
                    v375[v377.Name] = true;
                end;
            elseif descendant:IsA("MarkerCurve") then
                v374[descendant.Name] = true;

                for _, v in descendant:GetMarkers() do
                    v372 = math.max(v372, v.Time);
                end;
            end;
        end;
    end;

    local v378 = 0;

    for _ in v375 do
        v378 = v378 + 1;
    end;

    local v379 = {
        Type = p371.ClassName,
        Length = string.gsub(string.format("%.3f", v372), "%.?0+$", "") .. "s · " .. math.round(v372 * 60) .. " frames",
        Priority = p371.Priority.Name,
        Looped = p371.Loop and "Yes" or "No"
    };
    local v380;

    if v376 then
        v380 = tostring(v373);
    else
        v380 = v373 .. " keys";
    end;

    v379.Keyframes = v380;
    v379.Events = names(v374);
    v379.Parts = tostring(v378);
    v379.HipHeight = not v376 and "—" or string.gsub(string.format("%.3f", p371.AuthoredHipHeight), "%.?0+$", "");
    v379.Status = v373 > 0 and "Loaded" or "No keys";
    v379.Count = v373;

    return v379;
end;

local u381 = setmetatable({}, {
    __mode = "k"
});

function u11.AnimationInfo(p382) -- Line: 889
    -- upvalues: u381 (copy), describeClip (copy), u367 (copy), u11 (copy)
    if p382:IsA("AnimationClip") then
        local v383 = u381[p382];

        if v383 and os.clock() - v383.At < 1 then
            return v383.Info;
        end;

        local success2, result = pcall(describeClip, p382);
        local v384 = not success2 and {
            Status = "Error: " .. tostring(result)
        } or result;
        u381[p382] = {
            Info = v384,
            At = os.clock()
        };

        return v384;
    end;

    if not p382:IsA("Animation") then
        return {};
    end;

    local AnimationId = p382.AnimationId;

    if AnimationId == "" then
        return {
            Id = "None",
            Status = "No ID"
        };
    end;

    local v385 = u367[AnimationId];

    if v385 and (not v385.Failed or os.clock() - v385.Failed <= 20) then
        return v385;
    end;

    local u386 = {
        Status = "Loading…",
        Id = AnimationId
    };
    u367[AnimationId] = u386;
    task.spawn(function() -- Line: 905
        -- upvalues: describeClip (ref), AnimationId (copy), u367 (ref), u386 (ref), u11 (ref)
        local u387 = nil;
        local u388 = nil;

        local function read(p389) -- Line: 907
            -- upvalues: describeClip (ref), u387 (ref), u388 (ref)
            local success2, result = pcall(describeClip, p389);

            if success2 then
                u387 = result;
            else
                u388 = result;
            end;

            if success2 then
                success2 = result.Count > 0;
            end;

            return success2;
        end;

        local success2, result = pcall(function() -- Line: 912
            -- upvalues: AnimationId (ref)
            return game:GetService("AnimationClipProvider"):GetAnimationClipAsync(AnimationId);
        end);

        if success2 and result then
            for i = 1, 8 do
                local success3, result2 = pcall(describeClip, result);

                if success3 then
                    u387 = result2;
                else
                    u388 = result2;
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
            u388 = result;
        end;

        if not u387 or u387.Count <= 0 then
            local success3, result2 = pcall(function() -- Line: 924
                -- upvalues: AnimationId (ref)
                return game:GetService("KeyframeSequenceProvider"):GetKeyframeSequenceAsync(AnimationId);
            end);

            if success3 and (result2 and #result2:GetKeyframes() > 0) then
                local success4, result3 = pcall(describeClip, result2);

                if success4 then
                    u387 = result3;
                else
                    u388 = result3;
                end;

                if success4 then
                    local _ = result3.Count > 0;
                end;
            end;
        end;

        if not u387 then
            local string_gsub_ret = string.gsub(tostring(u388), "^.-:%d+: ", "");
            u387 = {
                Status = string.find(string_gsub_ret, "failed to load", 1, true) and "Can\'t load" or "Failed: " .. string.sub(string_gsub_ret, 1, 40)
            };
        end;

        if u387.Count == nil or u387.Count == 0 then
            u387.Failed = os.clock();
        end;

        u387.Id = AnimationId;

        if u367[AnimationId] == u386 then
            u367[AnimationId] = u387;
        end;

        u11.InfoLoaded:Fire();
    end);

    return u386;
end;

local u390 = { {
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

local function animationGroup(p391) -- Line: 951
    -- upvalues: u390 (copy)
    local v392 = true;

    for _, v in p391 do
        if not v:IsA("Animation") then
            v392 = false;
            break;
        end;
    end;

    local v393 = {};

    for _, v in u390 do
        if not v.Asset or v392 then
            table.insert(v393, {
                Type = "string",
                Native = true,
                ReadOnly = true,
                NoReset = true,
                Key = "Animation_" .. v[1],
                Label = v[2],
                Info = v[1],
                Hint = v[3] .. " · read-only"
            });
        end;
    end;

    return {
        Name = "Animation",
        Fields = v393
    };
end;

u11.TweenTemplates = {
    TweenProperty = true,
    TweenAttribute = true
};
local Color3_fromRGB_ret = Color3.fromRGB(183, 137, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(130, 225, 255);
local u394 = {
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
local u395 = {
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

function u11.IsTween(p396) -- Line: 1000
    -- upvalues: EffectRegistry (copy)
    local v397 = EffectRegistry.Kind(p396);

    return v397 == "Tween" and true or v397 == "Randomizer";
end;

function u11.TweenAttributeMode(p398) -- Line: 1004
    return p398:HasTag("AttributeTweener") or p398:HasTag("AttributeRandomizer");
end;

function u11.TweenTarget(p399) -- Line: 1005
    local v400 = p399:FindFirstChildOfClass("ObjectValue");

    if v400 and v400.Value then
        return v400.Value;
    end;

    local Parent = p399.Parent;

    while Parent and Parent:IsA("Folder") do
        Parent = Parent.Parent;
    end;

    return Parent;
end;

function u11.TweenValues(u401, u402, p403) -- Line: 1013
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local v404;

    if p403 then
        v404 = u401:GetAttribute(u402);
    else
        local v405;
        v405, v404 = pcall(function() -- Line: 1017
            -- upvalues: u401 (copy), u402 (copy)
            return u401[u402];
        end);

        if v405 then
            if typeof(v404) == "Instance" or typeof(v404) == "RBXScriptSignal" then
                v405 = false;
            else
                v405 = type(v404) ~= "function";
            end;
        end;

        assert(v405, u401.ClassName .. " has no property " .. u402);
    end;

    if v404 == nil then
        return 0, 1;
    end;

    local v406 = typeof(v404);
    local v407 = string.find(u402, "Transparency", 1, true) ~= nil;

    if v406 == "number" then
        if v407 then
            if v404 < 1 then
                return v404, 1;
            end;

            return v404, 0;
        end;

        if v404 == 0 then
            return v404, 1;
        end;

        return v404, 0;
    end;

    if v406 == "NumberSequence" then
        return v404, NumberSequence.new(v407 and 1 or 0);
    end;

    if v406 == "Color3" then
        return v404, v404 == Color3_fromRGB_ret and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
    end;

    if v406 == "ColorSequence" then
        return v404, ColorSequence.new(Color3_fromRGB_ret);
    end;

    if v406 == "Vector3" or v406 == "Vector2" then
        return v404, v404 * 2;
    end;

    if v406 == "NumberRange" then
        return v404, NumberRange.new(v404.Min * 2, v404.Max * 2);
    end;

    if v406 == "CFrame" then
        return CFrame.identity, CFrame.new(0, 0, -5);
    end;

    if v406 == "boolean" then
        return v404, not v404;
    end;

    if v406 == "UDim" or (v406 == "UDim2" or (v406 == "string" or (v406 == "EnumItem" or (v406 == "BrickColor" or v406 == "Rect")))) then
        return v404, v404;
    end;

    error("Can\'t animate " .. u402 .. " (" .. v406 .. ")", 0);
end;

local u408 = {};

function u11.TweenChoices(p409) -- Line: 1037
    -- upvalues: u11 (copy), u394 (copy), u408 (copy), u395 (copy)
    local u410 = u11.TweenTarget(p409);

    if not (u410 and (u410 ~= workspace and u410 ~= game)) then
        return {};
    end;

    local u411 = {};
    local u412 = {};

    if u11.TweenAttributeMode(p409) then
        for i, v in u410:GetAttributes() do
            if u394[typeof(v)] and (i:sub(1, 1) ~= "_" and not i:match("^Is[A-Z]")) then
                table.insert(u411, i);
            end;
        end;

        table.sort(u411);

        return u411;
    end;

    local v413 = u408[u410.ClassName];

    if v413 then
        return table.clone(v413);
    end;

    local function add(u414) -- Line: 1050
        -- upvalues: u412 (copy), u410 (copy), u394 (ref), u411 (copy)
        if u412[u414] then
            return;
        end;

        u412[u414] = true;
        local success2, result = pcall(function() -- Line: 1053
            -- upvalues: u410 (ref), u414 (copy)
            return u410[u414];
        end);

        if success2 and u394[typeof(result)] then
            table.insert(u411, u414);
        end;
    end;

    for _, v in u395 do
        if u410:IsA(v[1]) then
            for _, v2 in v[2] do
                if not u412[v2] then
                    u412[v2] = true;
                    local success2, result = pcall(function() -- Line: 1053
                        -- upvalues: u410 (copy), v2 (copy)
                        return u410[v2];
                    end);

                    if success2 and u394[typeof(result)] then
                        table.insert(u411, v2);
                    end;
                end;
            end;
        end;
    end;

    if #u411 == 0 then
        pcall(function() -- Line: 1060
            -- upvalues: u410 (copy), u394 (ref), u412 (copy), u411 (copy)
            for _, v in game:GetService("ReflectionService"):GetPropertiesOfClass(u410.ClassName) do
                local Name = v.Name;

                if v.Permits and (v.Permits.Write ~= nil and (u394[v.Type and v.Type.ScriptType] and Name:match("^%u"))) then
                    if not u412[Name] then
                        u412[Name] = true;
                        local success2, result = pcall(function() -- Line: 1053
                            -- upvalues: u410 (ref), Name (copy)
                            return u410[Name];
                        end);

                        if success2 and u394[typeof(result)] then
                            table.insert(u411, Name);
                        end;
                    end;
                end;
            end;
        end);
    end;

    if #u411 > 0 then
        u408[u410.ClassName] = table.clone(u411);
    end;

    return u411;
end;

local u415 = {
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
local u416 = {
    Shape = { "Box", "Cylinder", "Sphere", "Disc" },
    ShapeStyle = { "Volume", "Surface" },
    ShapeFace = { "InAndOut", "Inward", "Outward" },
    EmissionDirection = { "Top", "Bottom", "Left", "Right", "Front", "Back" },
    FilterType = { "Exclude", "Include" },
    HitboxFilterType = { "Exclude", "Include" },
    Dissipate_Mode = { "None", "Retract", "Scale" },
    NestedEffectMode = { "None", "All", "Head", "Tail" },
    Fill_DepthMode = { "AlwaysOnTop", "Occluded" },
    ShapeMode = { "Jitter", "Smooth" },
    Flipbook_Mode = { "Once", "Loop", "PingPong", "Random" },
    UV_Mode = { "Once", "Loop", "PingPong" },
    Direction = { "In", "Out" }
};

function u11.Choices(p417, u418) -- Line: 1085
    -- upvalues: u11 (copy), attachmentLabel (copy), ParticleRuntime (copy), u415 (copy), u56 (ref), u416 (copy)
    local u419 = p417[1];

    if not u419 then
        return nil;
    end;

    if u418.Tween then
        local v420 = u11.TweenChoices(u419);

        for i = 2, #p417 do
            local _ = i;
            local v421 = {};

            for _, v in u11.TweenChoices(p417[i]) do
                v421[v] = true;
            end;

            for i2 = #v420, 1, -1 do
                local v422;

                if v421[v420[i2]] then
                    v422 = i2;
                else
                    table.remove(v420, i2);
                    v422 = i2;
                end;
            end;
        end;

        if #v420 == 0 then
            return nil;
        end;

        for _, v in p417 do
            if not (u11.TweenTemplates[v.Name] or table.find(v420, v.Name)) then
                table.insert(v420, v.Name);
            end;
        end;

        return v420;
    end;

    if u418.Reference then
        return function() -- Line: 1101
            -- upvalues: u418 (copy), u419 (copy), attachmentLabel (ref), u11 (ref)
            local v423 = u418.Class or "Attachment";
            local v424 = { "None" };

            if v423 == "Attachment" then
                table.insert(v424, "New Attachment");
            end;

            local v425;

            if v423 == "Attachment" then
                local v426 = u419;
                v425 = v426:FindFirstAncestorWhichIsA("Model") or v426 or workspace;
            else
                v425 = workspace;
            end;

            local Parent = u419.Parent;
            local v427 = 0;

            for _, descendant in v425:GetDescendants() do
                if descendant:IsA(v423) and (descendant ~= Parent and descendant ~= u419) then
                    table.insert(v424, attachmentLabel(u419, descendant, v423));
                    v427 = v427 + 1;

                    if v427 >= 300 then
                        break;
                    end;
                end;
            end;

            local v428 = u11.Read(u419, u418);

            if v428 ~= "None" and not table.find(v424, v428) then
                table.insert(v424, v428);
            end;

            return v424;
        end;
    end;

    local v429 = u11.Read(u419, u418);
    local v430 = nil;

    if typeof(v429) == "EnumItem" then
        v430 = v429.EnumType:GetEnumItems();
    elseif u418.Particles then
        local v431 = ParticleRuntime.Binding(u419, u418.Key);
        local v432 = v431 and v431.Property and v431.Object[v431.Property];

        if typeof(v432) == "EnumItem" then
            v430 = {};

            for _, v in v432.EnumType:GetEnumItems() do
                table.insert(v430, v.Name);
            end;
        elseif u415[u418.Key] then
            v430 = table.clone(u415[u418.Key]);
        elseif u418.Key:match("LinkedTo$") and typeof(v429) == "string" then
            v430 = { "" };
            local v433 = u418.Key:gsub("LinkedTo$", "");
            local v434, v435, v436;

            if u56 then
                v434 = u56[u419];

                if v434 == nil then
                    v434 = ParticleRuntime.Read(u419);
                    u56[u419] = v434;
                end;

                v435 = nil;
                v436 = nil;
            else
                v434, v435, v436 = ParticleRuntime.Read(u419);
            end;

            for i, v in v434, v435, v436 do
                if i ~= v433 and (typeof(v) == "number" or (typeof(v) == "NumberRange" or typeof(v) == "NumberSequence")) then
                    local v437 = i;
                    local v438 = true;

                    for _, v2 in p417 do
                        local v439;

                        if u56 then
                            v439 = u56[v2];

                            if v439 == nil then
                                v439 = ParticleRuntime.Read(v2);
                                u56[v2] = v439;
                            end;
                        else
                            v439 = ParticleRuntime.Read(v2);
                        end;

                        if v439[v437] == nil then
                            v438 = false;
                            break;
                        end;
                    end;

                    if v438 then
                        table.insert(v430, v437);
                    end;
                end;
            end;

            table.sort(v430);
        end;
    elseif typeof(v429) == "string" then
        if u416[u418.Key] then
            v430 = table.clone(u416[u418.Key]);
        end;

        local v440 = u418.Key:match("EasingStyle$") and Enum.EasingStyle or u418.Key:match("EasingDirection$") and Enum.EasingDirection;

        if v440 then
            v430 = {};

            for _, v in v440:GetEnumItems() do
                table.insert(v430, v.Name);
            end;
        end;
    end;

    if v430 then
        for _, v in p417 do
            local v441 = u11.Read(v, u418);

            if v441 ~= nil and not table.find(v430, v441) then
                table.insert(v430, v441);
            end;
        end;
    end;

    return v430;
end;

local u442 = {
    Enabled = "Plays on its own until turned off",
    HighlightEnabled = "Highlight outline and fill",
    HighlightOutlineColor = "Outline color",
    HighlightOutlineTransparency = "0 solid · 1 hidden",
    HighlightFillColor = "Fill color",
    HighlightFillTransparency = "0 solid · 1 none",
    HighlightDepthMode = "Occluded hides it behind walls",
    Color = "Bolt color (start → end)",
    Thickness = "Bolt width",
    Length = "Reach without an end point",
    Transparency = "Transparency over its life",
    Brightness = "Color multiplier (> 1 glows)",
    ShapeMode = "Strike · Jitter · Smooth · Scroll",
    SegmentCount = "Segments per bolt",
    MaxRadius = "How far it bends off the line",
    Waves = "Bends along the bolt",
    Sag = "Droop like a slack cable",
    AnimationSpeed = "Shape change speed (0 = frozen)",
    Attachment0 = "Bolt start point",
    Attachment1 = "Bolt end point (empty: Length)",
    TargetMode = "Seek: nearest target · Directional: straight",
    Raycast = "Stop at the first surface hit",
    FilterType = "Exclude: skips the tag and Filter · Include: hits only those",
    FilterTag = "A CollectionService tag the filter covers",
    Filter = "An object or folder the filter covers · click, then pick it in the Explorer",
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
    HitCircleWidth = "Width in studs · range = random",
    HitCircleHeight = "Thickness in studs · range = random",
    HitCircleGrowTime = "Seconds to grow · range = random",
    HitCircleShrinkTime = "Seconds to shrink · range = random",
    HitCircleTransparency = "Circle transparency over its life",
    EmitCount = "Bolts an emit sends at once",
    EmitDelay = "Wait before the first bolts",
    EmitDuration = "Seconds an emit keeps sending, Rate bolts a second · 0 = EmitCount alone",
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
local u443 = {
    {
        Name = "Lightning · Bolt",
        Fields = { { "Color", "Color" }, { "Thickness", "Thickness" }, { "Length", "Length" }, { "Transparency", "Transparency" }, { "Brightness", "Brightness" }, { "ShapeMode", "ShapeMode" }, { "SegmentCount", "SegmentCount" } }
    },
    {
        Name = "Lightning · Highlight",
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
        Name = "Lightning · Shape",
        Fields = { { "MaxRadius", "MaxRadius" }, { "Waves", "Waves" }, { "Sag", "Sag" }, { "AnimationSpeed", "AnimationSpeed" }, {
                "Amplitude",
                "Amplitude",
                When = "LegacyRadius"
            } }
    },
    {
        Name = "Lightning · Ends",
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
        Name = "Lightning · Timing",
        Fields = { {
                "Enabled",
                "Enabled",
                Source = "switch"
            }, { "EmitCount", "EmitCount" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "Rate", "Rate" }, { "Lifetime", "Lifetime" }, {
                "VoidEmitterBlackList",
                "VoidEmitterBlackList",
                Source = "attribute"
            } }
    },
    {
        Name = "Lightning · Forks",
        Fields = { { "ForkChance", "ForkChance" }, { "ForkDepth", "ForkDepth" }, { "ForkLengthScale", "ForkLengthScale" } }
    },
    {
        Name = "Lightning · Hit",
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
        Name = "Lightning · Advanced",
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
local u444 = {
    EmissionMode = true,
    HitCircleSize = true
};
local u445 = {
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
    FilterTag = ""
};

local function otherGroup(p446, p447, p448, p449, p450) -- Line: 1294
    -- upvalues: u9 (copy), resetDefault (copy)
    local v451 = {};

    for i in p447[1]:GetAttributes() do
        if not p448[i] then
            local v452;

            if i == "FlipbookTextures" then
                v452 = true;
            elseif i == "_START_VALUE" or i == "_END_VALUE" then
                v452 = false;
            else
                v452 = (i:sub(1, 1) == "_" or (i == "Qwinkle" or i == "Transformed")) and true or i:match("^Is[A-Z]") ~= nil;
            end;

            if not v452 then
                table.insert(v451, i);
            end;
        end;
    end;

    table.sort(v451);
    local v453 = {};

    for _, v in v451 do
        local Attribute = p447[1]:GetAttribute(v);
        local v454 = typeof(Attribute);

        if u9[v454] then
            local v455 = v;
            local v456 = true;

            for i = 2, #p447 do
                if typeof(p447[i]:GetAttribute(v455)) ~= v454 then
                    v456 = false;
                    break;
                end;

                local _ = i;
            end;

            if v456 then
                local v457;

                if v454 == "string" and (v455:match("_Curve$") ~= nil and #Attribute >= 48) then
                    v457 = #Attribute % 24 == 0;
                else
                    v457 = false;
                end;

                local v458 = {
                    Native = true,
                    Key = v455,
                    Label = v455:gsub("_", " "),
                    Type = v457 and "NumberSequence" or v454,
                    ImportedCurve = v457,
                    Curve = v457 or (v454 == "NumberSequence" and true or v454 == "ColorSequence"),
                    Hint = p449 and (p449[v455] or "Attribute") or "Attribute"
                };
                v458.Easing = v455:match("_Curve$") ~= nil and v458.Type == "NumberSequence" and true or nil;

                if not v457 then
                    v458.Default = resetDefault(p447, v458);
                end;

                v458.NoReset = v458.Default == nil;

                if v454 == "EnumItem" then
                    v458.Choices = Attribute.EnumType:GetEnumItems();
                end;

                if p450 == "" or string.find(string.lower(p446 .. " " .. v455 .. " " .. v458.Label), p450, 1, true) then
                    table.insert(v453, v458);
                end;
            end;
        end;
    end;

    return #v453 > 0 and {
        Name = p446,
        Fields = v453
    } or nil;
end;

local function lightningGroups(p459, p460) -- Line: 1321
    -- upvalues: u56 (ref), ParticleRuntime (copy), u11 (copy), shaped (copy), u44 (copy), u445 (copy), attachmentLabel (copy), u443 (copy), u9 (copy), u442 (copy), NO_TAG (copy), u444 (copy), otherGroup (copy)
    local u461 = {};

    for _, v in p459 do
        local v462;

        if u56 then
            v462 = u56[v];

            if v462 == nil then
                v462 = ParticleRuntime.Read(v);
                u56[v] = v462;
            end;
        else
            v462 = ParticleRuntime.Read(v);
        end;

        u461[v] = v462;
    end;

    local u463 = u11.Pristine and u11.Pristine(p459[1]);
    local u464;

    if u463 then
        local v465;

        if u56 then
            v465 = u56[u463];

            if v465 == nil then
                v465 = ParticleRuntime.Read(u463);
                u56[u463] = v465;
            end;
        else
            v465 = ParticleRuntime.Read(u463);
        end;

        u464 = v465 or {};
    else
        u464 = {};
    end;

    local function fallback(p466, p467) -- Line: 1326
        -- upvalues: shaped (ref), u44 (ref), u463 (copy), u445 (ref), u464 (copy)
        if p467 == "switch" or p466 == "VoidEmitterBlackList" then
            return false;
        end;

        if p467 ~= "attribute" then
            local v468 = u445[p466];

            if v468 == nil then
                v468 = u464[p466];
            end;

            return v468;
        end;

        local v469 = u44[p466];
        local v470 = u463 and u463:GetAttribute(p466);

        return shaped(v469, v470);
    end;

    local function v482(p471, p472, p473, p474) -- Line: 1333
        -- upvalues: attachmentLabel (ref), u44 (ref), u461 (copy), u463 (copy), u445 (ref), u464 (copy)
        if p473 == "property" then
            return p471[p472];
        end;

        if p473 == "reference" then
            local v475 = p471:FindFirstChild(p472);

            return attachmentLabel(p471, v475 and (v475:IsA("ObjectValue") and v475.Value) or nil, p474);
        end;

        if p473 ~= "switch" then
            local v476;

            if p473 == "attribute" then
                local v477 = u44[p472];
                v476 = p471:GetAttribute(p472);

                if v477 and typeof(v476) == "number" then
                    if v477 == "NumberRange" then
                        v476 = NumberRange.new(v476);
                    else
                        v476 = NumberSequence.new(v476);
                    end;
                end;
            else
                v476 = u461[p471][p472];
            end;

            if v476 == nil then
                if p473 == "switch" or p472 == "VoidEmitterBlackList" then
                    return false;
                end;

                if p473 == "attribute" then
                    local v478 = u44[p472];
                    local v479 = u463 and u463:GetAttribute(p472);

                    if not v478 or typeof(v479) ~= "number" then
                        return v479;
                    end;

                    if v478 == "NumberRange" then
                        return NumberRange.new(v479);
                    end;

                    return NumberSequence.new(v479);
                end;

                v476 = u445[p472];

                if v476 == nil then
                    v476 = u464[p472];
                end;
            end;

            return v476;
        end;

        if p471:GetAttribute("Enabled") == true then
            return true;
        end;

        local v480 = p471:FindFirstChild("VFXGodSettings") or p471:FindFirstChild("PartIcleProperties");

        if not (v480 and (v480:IsA("Configuration") and v480)) then
            v480 = nil;
        end;

        local v481;

        if v480 == nil then
            v481 = false;
        else
            v481 = v480:GetAttribute("Enabled") == true;
        end;

        return v481;
    end;

    local v483 = false;
    local v484 = false;
    local v485 = false;
    local v486 = false;
    local v487 = false;
    local v488 = false;
    local v489 = false;
    local v490 = false;
    local v491 = false;
    local v492 = false;
    local v493 = false;

    for _, v in p459 do
        local v494 = u461[v];
        v483 = v483 or v494.TargetMode == "Seek";
        v491 = v491 or v494.TargetMode ~= "Seek";
        v488 = v488 or (v494.TargetMode == "Seek" and true or v494.Raycast == true);

        if not v492 then
            if v494.TargetMode == "Seek" then
                v492 = v494.SeekRetarget == true;
            else
                v492 = false;
            end;
        end;

        v487 = v487 or v:GetAttribute("HitVFXEnabled") ~= false;
        v485 = v485 or v:GetAttribute("HitCircleEnabled") ~= false;
        v484 = v484 or v494.ShapeMode ~= "Jitter";
        v489 = v489 or v494.MaxRadius == nil;
        v490 = v490 or v494.AnimationSpeed == nil;
        v486 = v486 or v494.PulseSpeed == nil;
        v493 = v493 or v494.HighlightEnabled == true;
    end;

    local string_lower_ret = string.lower(p460 or "");
    local v495 = {};

    for _, v in u443 do
        local v496 = v;
        local v497 = {};

        for _, v2 in v.Fields do
            local v498 = v2[1];
            local Source = v2.Source;

            if not (Source == "reference" and #p459 ~= 1 or (v2.When == "Seek" and not v483 or (v2.When == "Retarget" and not v492 or (v2.When == "Hit" and not v487 or (v2.When == "Smooth" and not v484 or (v2.When == "LegacyRadius" and not v489 or (v2.When == "LegacyMotion" and not v490 or (v2.When == "LegacyPulse" and not v486 or (v2.When == "Highlight" and not v493 or (v2.When == "Circle" and not v485 or (v2.When == "Directional" and not v491 or v2.When == "Ray" and not v488))))))))))) then
                local v499 = v482(p459[1], v498, Source, v2.Class);
                local v500 = typeof(v499);

                if v499 ~= nil and u9[v500] then
                    local v501 = v2;
                    local v502 = true;

                    for i = 2, #p459 do
                        local v503 = v482(p459[i], v498, Source, v501.Class);

                        if typeof(v503) ~= v500 then
                            v502 = false;
                            break;
                        end;

                        local _ = i;
                    end;

                    if v502 then
                        local v504 = {
                            Native = true,
                            Key = v498,
                            Label = v501[2],
                            Type = v500,
                            Particles = Source == nil,
                            Property = Source == "property",
                            Reference = Source == "reference",
                            Switch = Source == "switch",
                            Class = v501.Class,
                            AllowParent = v498 == "Filter" and true or nil,
                            NoReset = Source == "property" and true or Source == "reference",
                            Curve = v500 == "NumberSequence" and true or v500 == "ColorSequence"
                        };
                        local v505;

                        if Source == nil then
                            v505 = "Particles/" .. v498 or nil;
                        else
                            v505 = nil;
                        end;

                        v504.Id = v505;
                        v504.Shape = u44[v498];
                        v504.Hint = v498 == "VoidEmitterBlackList" and "On: emits skip it, and what\'s inside it" or (u442[v498] or "Lightning setting");

                        if Source == "attribute" then
                            local v506;

                            if Source == "switch" or v498 == "VoidEmitterBlackList" then
                                v506 = false;
                            elseif Source == "attribute" then
                                local v507 = u44[v498];

                                if u463 then
                                    v506 = u463:GetAttribute(v498);
                                else
                                    v506 = u463;
                                end;

                                if v507 and typeof(v506) == "number" then
                                    if v507 == "NumberRange" then
                                        v506 = NumberRange.new(v506);
                                    else
                                        v506 = NumberSequence.new(v506);
                                    end;
                                end;
                            else
                                v506 = u445[v498];

                                if v506 == nil then
                                    v506 = u464[v498];
                                end;
                            end;

                            v504.Unset = v506;
                        end;

                        if v498 == "FilterTag" then
                            v504.Placeholder = NO_TAG;
                        end;

                        if not v504.NoReset then
                            local v508;

                            if Source == "switch" or v498 == "VoidEmitterBlackList" then
                                v508 = false;
                            elseif Source == "attribute" then
                                local v509 = u44[v498];

                                if u463 then
                                    v508 = u463:GetAttribute(v498);
                                else
                                    v508 = u463;
                                end;

                                if v509 and typeof(v508) == "number" then
                                    if v509 == "NumberRange" then
                                        v508 = NumberRange.new(v508);
                                    else
                                        v508 = NumberSequence.new(v508);
                                    end;
                                end;
                            else
                                v508 = u445[v498];

                                if v508 == nil then
                                    v508 = u464[v498];
                                end;
                            end;

                            if v508 == nil or typeof(v508) ~= v500 then
                                v504.NoReset = true;
                            else
                                v504.Default = v508;
                            end;
                        end;

                        if v498 == "EmitCount" then
                            v504.Integer = true;
                        end;

                        v504.Choices = u11.Choices(p459, v504);

                        if string_lower_ret == "" or string.find(string.lower(v496.Name .. " " .. v498 .. " " .. v504.Label), string_lower_ret, 1, true) then
                            table.insert(v497, v504);
                        end;
                    end;
                end;
            end;
        end;

        local v510 = nil;

        if v496.Name == "Lightning · Highlight" then
            for _, v2 in p459 do
                v510 = v510 or ParticleRuntime.HighlightWarning(u461[v2], v2);
            end;
        end;

        if #v497 > 0 then
            table.insert(v495, {
                Name = v496.Name,
                Fields = v497,
                Warning = v510
            });
        end;
    end;

    local table_clone_ret = table.clone(u444);

    for _, v in u443 do
        for _, v2 in v.Fields do
            table_clone_ret[v2[1]] = true;
        end;
    end;

    local v511 = otherGroup("Lightning · Other", p459, table_clone_ret, u442, string_lower_ret);

    if v511 then
        table.insert(v495, v511);
    end;

    return v495;
end;

local u512 = {
    AfterImage = { {
            Name = "After Image · Type",
            Fields = { { "Mode", "Mode" } }
        }, {
            Name = "After Image · Look",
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
            Name = "After Image · Timing",
            Fields = { { "Enabled", "Enabled" }, { "EffectDuration", "EffectDuration" }, { "Interval", "Interval" }, { "DisappearTime", "DisappearTime" }, { "EmitDelay", "EmitDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" } }
        } },
    OutlineRim = { {
            Name = "Outline Rim · Look",
            Fields = { { "Color", "Color" }, { "ColorCycle", "ColorCycle" }, { "Transparency", "Transparency" }, { "Material", "Material" } }
        }, {
            Name = "Outline Rim · Shape",
            Fields = { { "Thickness", "Thickness" }, { "Push", "Push" }, { "Rotation", "Rotation" } }
        }, {
            Name = "Outline Rim · Timing",
            Fields = { { "Enabled", "Enabled" }, { "EffectDuration", "EffectDuration" }, { "EmitDelay", "EmitDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" } }
        } },
    Charge = { {
            Name = "Charge · Timing",
            Fields = { { "Enabled", "Enabled" }, { "EmitCount", "EmitCount" }, { "Rate", "Rate" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "EffectDuration", "EffectDuration" }, { "DestroyDelay", "DestroyDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" } }
        }, {
            Name = "Charge · Path",
            Fields = { { "Direction", "Direction" }, { "Range", "Range" }, { "SpreadAngle", "SpreadAngle" }, { "Bend", "Bend" }, { "Easing_Curve", "Easing Curve" }, { "FacePath", "FacePath" }, { "SyncPosition", "SyncPosition" } }
        } },
    MeshTrail = {
        {
            Name = "Mesh Trail · Timing",
            Fields = { { "Enabled", "Enabled" }, { "Rate", "Rate" }, { "Spacing", "Spacing" }, { "EmitCount", "EmitCount" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "Lifetime", "Lifetime" }, { "MaxCopies", "MaxCopies" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" } }
        },
        {
            Name = "Mesh Trail · Look",
            Fields = { { "Scale_Start", "Scale Start" }, { "Scale_End", "Scale End" }, { "Scale_Curve", "Scale Curve" }, { "Transparency_Start", "Transparency Start" }, { "Transparency_End", "Transparency End" } }
        },
        {
            Name = "Mesh Trail · Motion",
            Fields = { { "Spread", "Spread" }, { "Rotation", "Rotation" }, { "RotSpeed", "RotSpeed" }, { "Velocity", "Velocity" }, { "SpreadAngle", "SpreadAngle" }, { "Acceleration", "Acceleration" }, { "Drag", "Drag" }, { "SyncPosition", "SyncPosition" } }
        },
        {
            Name = "Mesh Trail · Highlight",
            Fields = { { "HighlightEnabled", "Enabled" }, { "HighlightFillColor", "FillColor" }, { "HighlightFillTransparency", "FillTransparency" }, { "HighlightOutlineColor", "OutlineColor" }, { "HighlightOutlineTransparency", "OutlineTransparency" }, { "HighlightDepthMode", "DepthMode" } }
        }
    },
    Hide = { {
            Name = "Hide · Timing",
            Fields = { { "Enabled", "Enabled" }, { "EffectDuration", "EffectDuration" }, { "EmitDelay", "EmitDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" } }
        } },
    Scatter = { {
            Name = "Scatter · Timing",
            Fields = { { "Enabled", "Enabled" }, { "EmitCount", "EmitCount" }, { "Rate", "Rate" }, { "EmitDelay", "EmitDelay" }, { "EmitDuration", "EmitDuration" }, { "DestroyDelay", "DestroyDelay" }, { "VoidEmitterBlackList", "VoidEmitterBlackList" } }
        }, {
            Name = "Scatter · Shape",
            Fields = { { "Volume", "Volume" }, { "Rotation", "Rotation" } }
        } }
};
local u513 = {
    AfterImage = "After Image",
    OutlineRim = "Outline Rim",
    Hide = "Hide",
    Charge = "Charge",
    MeshTrail = "Mesh Trail",
    Scatter = "Scatter"
};
local u514 = {
    EmitCount = true,
    MaxCopies = true
};
local u515 = {
    AfterImage = EffectAfterImage.Defaults,
    OutlineRim = EffectOutlineRim.Defaults,
    Hide = EffectHide.Defaults,
    Charge = EffectCharge.Defaults,
    MeshTrail = EffectMeshTrail.Defaults,
    Scatter = EffectScatter.Defaults
};
local u516 = {
    EffectDuration = NumberRange.new(1),
    EmitDelay = 0,
    Enabled = false,
    VoidEmitterBlackList = false
};
local u517 = {
    EmitCount = true,
    EmitDuration = true,
    Rate = true,
    StartColor = true,
    FinalColor = true,
    ColorA = true,
    ColorB = true
};

local function overlayGroups(p518, p519, p520) -- Line: 1474
    -- upvalues: u515 (copy), u111 (copy), u516 (copy), u512 (copy), u9 (copy), EffectAfterImage (copy), u416 (copy), EffectMeshTrail (copy), u514 (copy), resetDefault (copy), u517 (copy), otherGroup (copy), u513 (copy)
    local u521 = u515[p519];
    local v522 = u111[p519] or {};

    local function unsetValue(p523) -- Line: 1476
        -- upvalues: u521 (copy), u516 (ref)
        local v524 = u521[p523];

        if v524 == nil then
            v524 = u516[p523];
        end;

        return v524;
    end;

    local function _(p525, p526) -- Line: 1481
        -- upvalues: u521 (copy), u516 (ref)
        local Attribute = p525:GetAttribute(p526);

        if Attribute == nil then
            Attribute = u521[p526];

            if Attribute == nil then
                Attribute = u516[p526];
            end;
        end;

        return Attribute;
    end;

    local v527 = true;

    if p519 == "AfterImage" then
        for _, v in p518 do
            local Attribute = v:GetAttribute("Mode");

            if Attribute == nil then
                Attribute = u521.Mode;

                if Attribute == nil then
                    Attribute = u516.Mode;
                end;
            end;

            if Attribute ~= "Model" then
                v527 = false;
                break;
            end;
        end;
    end;

    local string_lower_ret = string.lower(p520 or "");
    local v528 = {};

    for _, v in u512[p519] do
        local v529 = v;
        local v530 = {};

        for _, v2 in v.Fields do
            local v531 = v2[1];

            if v2.When ~= "Model" or v527 then
                local Attribute = p518[1]:GetAttribute(v531);

                if Attribute == nil then
                    Attribute = u521[v531];

                    if Attribute == nil then
                        Attribute = u516[v531];
                    end;
                end;

                local v532 = typeof(Attribute);

                if Attribute ~= nil and u9[v532] then
                    local v533 = v2;
                    local v534 = true;

                    for i = 2, #p518 do
                        local Attribute2 = p518[i]:GetAttribute(v531);

                        if Attribute2 == nil then
                            Attribute2 = u521[v531];

                            if Attribute2 == nil then
                                Attribute2 = u516[v531];
                            end;
                        end;

                        if typeof(Attribute2) ~= v532 then
                            v534 = false;
                            break;
                        end;

                        local _ = i;
                    end;

                    if v534 then
                        local v535 = {
                            Native = true,
                            Key = v531,
                            Label = v533[2],
                            Type = v532,
                            Curve = v532 == "NumberSequence" and true or v532 == "ColorSequence"
                        };
                        local v536 = u521[v531];

                        if v536 == nil then
                            v536 = u516[v531];
                        end;

                        v535.Unset = v536;
                        v535.Hint = v531 == "VoidEmitterBlackList" and "On: emits skip it, and what\'s inside it" or (v522[v531] or "Attribute");

                        if v531 == "Mode" then
                            v535.Choices = table.clone(EffectAfterImage.Modes);
                        elseif v532 == "EnumItem" then
                            v535.Choices = Attribute.EnumType:GetEnumItems();
                        elseif v532 == "string" and u416[v531] then
                            v535.Choices = table.clone(u416[v531]);
                        elseif v531 == "HighlightDepthMode" then
                            v535.Choices = table.clone(EffectMeshTrail.DepthModes);
                        end;

                        v535.Easing = v531:match("_Curve$") ~= nil and v532 == "NumberSequence" and true or nil;
                        v535.Integer = u514[v531];
                        v535.Default = resetDefault(p518, v535);
                        v535.NoReset = v535.Default == nil;

                        if string_lower_ret == "" or string.find(string.lower(v529.Name .. " " .. v531 .. " " .. v535.Label), string_lower_ret, 1, true) then
                            table.insert(v530, v535);
                        end;
                    end;
                end;
            end;
        end;

        if #v530 > 0 then
            table.insert(v528, {
                Name = v529.Name,
                Fields = v530
            });
        end;
    end;

    local table_clone_ret = table.clone(u517);

    for _, v in u512[p519] do
        for _, v2 in v.Fields do
            table_clone_ret[v2[1]] = true;
        end;
    end;

    local v537 = otherGroup((u513[p519] or p519) .. " · Other", p518, table_clone_ret, v522, string_lower_ret);

    if v537 then
        table.insert(v528, v537);
    end;

    return v528;
end;

local u538 = nil;

local function buildGroups(p539, p540) -- Line: 1525
    -- upvalues: EffectRegistry (copy), u512 (copy), overlayGroups (copy), ParticleRuntime (copy), lightningGroups (copy), u366 (copy), animationGroup (copy), beamGroups (copy), u11 (copy), meshGroups (copy), success (copy), flipbookHolder (copy), decalColorGroup (copy), specGroup (copy), u217 (copy), u236 (copy), u4 (copy), filterGroup (copy), u538 (ref), resetDefault (copy), u112 (copy), u3 (copy), u111 (copy), u9 (copy), attributeSection (copy), particlesRead (copy), u121 (copy)
    if #p539 == 0 then
        return {};
    end;

    local v541 = EffectRegistry.Kind(p539[1]);

    if u512[v541] then
        for i = 2, #p539 do
            if EffectRegistry.Kind(p539[i]) ~= v541 then
                v541 = nil;
                break;
            end;

            local _ = i;
        end;

        if v541 then
            return overlayGroups(p539, v541, p540);
        end;
    end;

    local v542 = true;

    for _, v in p539 do
        if not ParticleRuntime.IsEmitter(v) or v:GetAttribute("IsLightning") ~= true then
            v542 = false;
            break;
        end;
    end;

    if v542 then
        return lightningGroups(p539, p540);
    end;

    local v543 = {
        Name = "Emit",
        Fields = {}
    };
    local v544 = {
        Name = "Properties",
        Fields = {}
    };
    local v545 = {};
    local v546 = { v543, v544 };
    local v547 = true;

    for _, v in p539 do
        if EffectRegistry.Kind(v) == nil and not ParticleRuntime.IsEmitter(v) then
            v547 = false;
            break;
        end;
    end;

    if v547 then
        table.insert(v543.Fields, {
            Key = "VoidEmitterBlackList",
            Label = "VoidEmitterBlackList",
            Type = "boolean",
            Native = true,
            Unset = false,
            Default = false,
            Hint = "On: emits skip it, and what\'s inside it"
        });
        v545.VoidEmitterBlackList = true;
    end;

    local v548 = true;

    for _, v in p539 do
        if not u366[v.ClassName] then
            v548 = false;
            break;
        end;
    end;

    if v548 then
        local v549 = animationGroup(p539);
        table.insert(v546, 1, v549);
    end;

    local v550 = true;

    for _, v in p539 do
        if not v:IsA("Beam") then
            v550 = false;
            break;
        end;
    end;

    if v550 then
        for i, v in beamGroups(v545) do
            table.insert(v546, 1 + i, v);
        end;
    end;

    local v551 = 0;
    local v552 = true;

    for _, v in p539 do
        if not u11.MeshType(v) then
            v552 = false;
            break;
        end;
    end;

    if v552 then
        for i, v in meshGroups(p539, v545) do
            table.insert(v546, 1 + i, v);
            v551 = i;
        end;
    end;

    local v553 = success;
    local v554 = not v550;
    local v555 = true;

    for _, v in p539 do
        if v554 and not flipbookHolder(v) then
            v554 = false;
        end;

        if not v:IsA("Decal") then
            v555 = false;
            v553 = false;
        end;
    end;

    local v556 = v551 + 2;

    if v555 then
        local v557 = decalColorGroup(v545);
        table.insert(v546, v556, v557);
        v556 = v556 + 1;
    end;

    if v554 then
        local v558 = specGroup("Flipbook", u217, v545);
        table.insert(v546, v556, v558);
        v556 = v556 + 1;
    end;

    if v553 then
        local v559 = specGroup("Decal · UV", u236, v545);
        table.insert(v546, v556, v559);
    end;

    local v560 = true;

    for _, v in p539 do
        if not u11.IsTween(v) then
            v560 = false;
            break;
        end;
    end;

    local v561;

    if v560 then
        local v562 = u11.TweenAttributeMode(p539[1]);
        local v563 = u11.TweenTarget(p539[1]);
        v561 = {
            Name = "Tween",
            Fields = {
                {
                    Key = "TweenKey",
                    Type = "string",
                    Native = true,
                    Tween = true,
                    NoReset = true,
                    Label = v562 and "Attribute" or "Property",
                    Hint = "Animates on " .. (v563 and (v563 ~= workspace and v563 ~= game) and (v563.Name or "its target") or "its target")
                }
            }
        };
        table.insert(v546, 1, v561);
    else
        v561 = nil;
    end;

    local v564;

    if #p539 == 1 then
        v564 = EffectRegistry.Kind(p539[1]) or nil;
    else
        v564 = nil;
    end;

    if v564 == "PositionAttach" or v564 == "CFrameAttach" then
        table.insert(v546, 1, {
            Name = "Attach",
            Fields = { {
                    Key = "AttachTo",
                    Label = "AttachTo",
                    Type = "string",
                    Native = true,
                    Reference = true,
                    Class = "BasePart",
                    NoReset = true,
                    Hint = "Part it follows · Offset is the gap"
                } }
        });
    end;

    local v565 = p539[1];
    local v566;

    if v565:IsA("Attachment") and v565:HasTag("Shockwave") then
        v566 = "Shockwave";
    else
        v566 = EffectRegistry.Kind(v565);

        if v566 ~= "Lightning" and v566 ~= "Path" then
            v566 = nil;
        end;
    end;

    for i = 2, #p539 do
        local v567 = p539[i];
        local v568;

        if v567:IsA("Attachment") and v567:HasTag("Shockwave") then
            v568 = "Shockwave";
        else
            v568 = EffectRegistry.Kind(v567);

            if v568 ~= "Lightning" and v568 ~= "Path" then
                v568 = nil;
            end;
        end;

        if v568 ~= v566 then
            v566 = nil;
            break;
        end;

        local _ = i;
    end;

    local v569;

    if v566 and u4[v566] then
        v569 = filterGroup(u538(v566), u4[v566], v545);

        if #p539 > 1 then
            table.remove(v569.Fields, 3);
        end;
    else
        v569 = nil;
    end;

    local v570 = {};

    for _, v in { "Timing", "Look", "Motion", "Shape", "Other" } do
        v570[v] = {
            Name = "Attributes · " .. v,
            Fields = {}
        };
    end;

    for _, v in { "EmitCount", "EmitDelay", "EmitDuration" } do
        if not v545[v] then
            local v571 = v;
            local v572 = true;

            for _, v2 in p539 do
                local Attribute = v2:GetAttribute(v571);

                if not (v2:IsA("ParticleEmitter") or (ParticleRuntime.IsEmitter(v2) or typeof(Attribute) == "number")) then
                    v572 = false;
                end;

                if Attribute ~= nil and typeof(Attribute) ~= "number" then
                    v572 = false;
                end;
            end;

            if v572 then
                local v573 = true;

                for _, v2 in p539 do
                    if not (v2:IsA("ParticleEmitter") or ParticleRuntime.IsEmitter(v2)) then
                        v573 = false;
                        break;
                    end;
                end;

                local v574 = {
                    Type = "number",
                    Native = true,
                    Key = v571,
                    Label = v571:gsub("_", " "),
                    Integer = v571 == "EmitCount",
                    Hint = v573 and "Attribute · Reset removes it" or "Attribute"
                };

                if not v573 then
                    v574.Default = resetDefault(p539, v574) or u112[v571];
                end;

                table.insert(v543.Fields, v574);
                v545[v571] = true;
            end;
        end;
    end;

    local ClassName = p539[1].ClassName;

    for _, v in p539 do
        if v.ClassName ~= ClassName then
            ClassName = nil;
            break;
        end;
    end;

    for _, v in ClassName and (u3[ClassName] or {}) or {} do
        local v575 = p539[1][v];
        local Fields = v544.Fields;
        local v576 = {
            Property = true,
            Native = true,
            NoReset = true,
            Key = v,
            Label = v:gsub("_", " "),
            Type = typeof(v575),
            Curve = typeof(v575) == "NumberSequence" and true or typeof(v575) == "ColorSequence",
            Hint = ClassName .. " property"
        };
        table.insert(Fields, v576);
    end;

    local v577 = {};

    for i in p539[1]:GetAttributes() do
        table.insert(v577, i);
    end;

    table.sort(v577);
    local v578 = u111[EffectRegistry.Kind(p539[1]) or ""];

    for _, v in v577 do
        if not v545[v] then
            local v579;

            if v == "FlipbookTextures" then
                v579 = true;
            elseif v == "_START_VALUE" or v == "_END_VALUE" then
                v579 = false;
            else
                v579 = (v:sub(1, 1) == "_" or (v == "Qwinkle" or v == "Transformed")) and true or v:match("^Is[A-Z]") ~= nil;
            end;

            if not v579 then
                local v580 = typeof(p539[1]:GetAttribute(v));

                if u9[v580] then
                    local v581 = v;
                    local v582 = true;

                    for _, v2 in p539 do
                        if typeof(v2:GetAttribute(v581)) ~= v580 then
                            v582 = false;
                            break;
                        end;
                    end;

                    local v583;

                    if v580 == "string" then
                        v583 = v581:match("_Curve$");

                        if v583 then
                            if #p539[1]:GetAttribute(v581) >= 48 then
                                v583 = #p539[1]:GetAttribute(v581) % 24 == 0;
                            else
                                v583 = false;
                            end;
                        end;
                    else
                        v583 = false;
                    end;

                    local v584 = v570[attributeSection(v581)];

                    if v561 and (v581 == "_START_VALUE" or v581 == "_END_VALUE") then
                        v584 = v561;
                    end;

                    if v582 then
                        local v585 = {
                            Native = true,
                            Key = v581,
                            Label = v581 == "_START_VALUE" and "Start Value" or (v581 == "_END_VALUE" and "End Value" or v581:gsub("_", " ")),
                            Type = v583 and "NumberSequence" or v580,
                            ImportedCurve = v583,
                            Curve = v583 or (v580 == "NumberSequence" and true or v580 == "ColorSequence"),
                            Hint = v578 and v578[v581] or (v581:sub(1, 1) == "_" and "Tween start / end value" or "Attribute")
                        };
                        v585.Easing = v581:match("_Curve$") ~= nil and v585.Type == "NumberSequence" and true or nil;

                        if not v583 then
                            v585.Default = resetDefault(p539, v585);
                        end;

                        v585.NoReset = v585.Default == nil;
                        table.insert(v584.Fields, v585);
                    end;
                end;
            end;
        end;
    end;

    if v561 then
        local u586 = {
            TweenKey = 1,
            _START_VALUE = 2,
            _END_VALUE = 3
        };
        table.sort(v561.Fields, function(p587, p588) -- Line: 1646
            -- upvalues: u586 (copy)
            return (u586[p587.Key] or 9) < (u586[p588.Key] or 9);
        end);
    end;

    local v589 = {};
    local v590 = true;

    for _, v in p539 do
        if not ParticleRuntime.IsEmitter(v) then
            v590 = false;
            break;
        end;

        table.insert(v589, particlesRead(v));
    end;

    if v590 then
        local v591 = {};
        local v592 = {};

        for _, v in u121 do
            local v593 = {
                Name = "Emitter · " .. v.Name,
                Fields = {},
                Strip = v.Strip
            };
            table.insert(v546, v593);
            v591[v.Name] = v593;

            for i, v2 in v.Keys do
                v592[v2] = {
                    Group = v593,
                    Order = i
                };
            end;
        end;

        local v594 = {};

        for i in v589[1] do
            table.insert(v594, i);
        end;

        table.sort(v594);

        for _, v in v594 do
            local v595;

            if v == "FlipbookTextures" then
                v595 = true;
            elseif v == "_START_VALUE" or v == "_END_VALUE" then
                v595 = false;
            else
                v595 = (v:sub(1, 1) == "_" or (v == "Qwinkle" or v == "Transformed")) and true or v:match("^Is[A-Z]") ~= nil;
            end;

            if not (v595 or (v == "Legacy" or v545[v])) then
                local v596 = typeof(v589[1][v]);

                if u9[v596] then
                    local v597 = v;
                    local v598 = false;
                    local v599 = true;

                    for i, v2 in v589 do
                        local u600 = ParticleRuntime.Binding(p539[i], v597);

                        if typeof(v2[v597]) ~= v596 or not u600 then
                            v599 = false;
                            break;
                        end;

                        if u600.Property then
                            if not pcall(function() -- Line: 1670
                                -- upvalues: u600 (copy)
                                return u600.Object[u600.Property];
                            end) then
                                v599 = false;
                                break;
                            end;

                            v598 = true;
                        end;
                    end;

                    if v599 then
                        local v601 = v592[v597];
                        local v602 = v601 and v601.Group or v591[v597:match("^Size") and "Look" or ((v597:match("^Pos") or v597:match("^Rot")) and "Motion" or "Options")];
                        local v603 = {
                            Native = true,
                            Particles = true,
                            Key = v597
                        };
                        local Strip = v602.Strip;
                        local v604;

                        if Strip and (#v597 > #Strip and string.sub(v597, 1, #Strip) == Strip) then
                            v604 = string.sub(v597, #Strip + 1);
                        else
                            v604 = v597;
                        end;

                        v603.Label = v604:gsub("_", " ");
                        v603.Type = v596;
                        v603.Curve = v596 == "NumberSequence" and true or v596 == "ColorSequence";
                        v603.NoReset = v598;
                        v603.Id = "Particles/" .. v597;
                        v603.Order = v601 and v601.Order or 100;
                        v603.Hint = v597:match("^Highlight") and "Shared EmitParent Highlight" or (v598 and "Emitter Factors property" or "Emitter setting");

                        if not v598 then
                            v603.Default = resetDefault(p539, v603);
                            v603.NoReset = v603.Default == nil;
                        end;

                        table.insert(v602.Fields, v603);
                    end;
                end;
            end;
        end;

        for _, v in u121 do
            table.sort(v591[v.Name].Fields, function(p605, p606) -- Line: 1689
                return p605.Order == p606.Order and p605.Key < p606.Key and true or p605.Order < p606.Order;
            end);
        end;

        for i, v in v589 do
            if p539[i]:GetAttribute("IsLightning") == true then
                v591.Highlight.Warning = v591.Highlight.Warning or ParticleRuntime.HighlightWarning(v, p539[i]);
            end;
        end;
    end;

    for _, v in { "Timing", "Look", "Motion", "Shape", "Other" } do
        table.insert(v546, v570[v]);
    end;

    if v569 then
        table.insert(v546, v569);
    end;

    local string_lower_ret = string.lower(p540 or "");
    local v607 = {};

    for _, v in v546 do
        local v608 = v;
        local v609 = {};

        for _, v2 in v.Fields do
            v2.Choices = u11.Choices(p539, v2);

            if string_lower_ret == "" or string.find(string.lower(v608.Name .. " " .. v2.Key .. " " .. (v2.Label or "") .. " " .. (v2.Container or "")), string_lower_ret, 1, true) then
                table.insert(v609, v2);
            end;
        end;

        if #v609 > 0 then
            table.insert(v607, {
                Name = v608.Name,
                Fields = v609,
                Warning = v608.Warning
            });
        end;
    end;

    return v607;
end;

function u11.Batch(p610, ...) -- Line: 1712
    -- upvalues: u56 (ref)
    if u56 then
        return p610(...);
    end;

    u56 = {};
    local table_pack_ret = table.pack(pcall(p610, ...));
    u56 = nil;

    if not table_pack_ret[1] then
        error(table_pack_ret[2], 0);
    end;

    return table.unpack(table_pack_ret, 2, table_pack_ret.n);
end;

function u11.Groups(p611, p612) -- Line: 1721
    -- upvalues: u11 (copy), buildGroups (copy)
    return u11.Batch(buildGroups, p611, p612);
end;

local u613 = { "Emitter:Lightning", "Emitter", "Class:ParticleEmitter", "Class:Beam", "Class:Trail", "Kind:Lightning", "Kind:Shockwave", "Kind:Mesh", "Kind:Spin", "Kind:Path", "Kind:Charge", "Kind:MeshTrail", "Kind:Scatter", "Kind:Screen", "Kind:CameraShake", "Kind:Tween", "Kind:Randomizer", "Class:PointLight", "Class:SpotLight", "Class:SurfaceLight", "Class:Sound", "Class:MeshPart", "Class:Part", "Class:Decal", "Class:SpecialMesh" };
local u614 = {};
local u615 = {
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
    ["Kind:Tween"] = "Tweens",
    ["Kind:Randomizer"] = "Randomizers",
    ["Kind:Mesh"] = "Mesh Effects",
    ["Kind:Spin"] = "Spins",
    ["Kind:Screen"] = "Screen Effects",
    ["Kind:Shockwave"] = "Shockwaves"
};

for i, v in u613 do
    u614[v] = i;
end;

u538 = function(p616) -- Line: 1742
    -- upvalues: u615 (copy)
    return string.gsub(u615["Kind:" .. p616] or p616, "s$", "");
end;

local function setKey(p617) -- Line: 1747
    -- upvalues: ParticleRuntime (copy), EffectRegistry (copy)
    if ParticleRuntime.IsEmitter(p617) then
        return p617:GetAttribute("IsLightning") == true and "Emitter:Lightning" or "Emitter";
    end;

    local v618 = EffectRegistry.Kind(p617);

    if v618 == nil or v618 == "Native" then
        return "Class:" .. p617.ClassName;
    end;

    return "Kind:" .. v618;
end;

function u11.GroupSets(p619, p620) -- Line: 1754
    -- upvalues: ParticleRuntime (copy), EffectRegistry (copy), u11 (copy), u613 (copy), u614 (copy), u615 (copy)
    local v621 = {};
    local v622 = {};

    for _, v in p619 do
        local v623;

        if ParticleRuntime.IsEmitter(v) then
            v623 = v:GetAttribute("IsLightning") == true and "Emitter:Lightning" or "Emitter";
        else
            local v624 = EffectRegistry.Kind(v);

            if v624 == nil or v624 == "Native" then
                v623 = "Class:" .. v.ClassName;
            else
                v623 = "Kind:" .. v624;
            end;
        end;

        local v625 = v621[v623];

        if not v625 then
            v625 = {
                Key = v623,
                Objects = {}
            };
            v621[v623] = v625;
            table.insert(v622, v625);
        end;

        table.insert(v625.Objects, v);
    end;

    if #v622 <= 1 then
        for _, v in v622 do
            v.Objects = p619;
            v.Groups = u11.Groups(p619, p620);
        end;

        return v622;
    end;

    local u626 = #u613 + 1;
    table.sort(v622, function(p627, p628) -- Line: 1767
        -- upvalues: u614 (ref), u626 (copy)
        local v629 = u614[p627.Key] or u626;
        local v630 = u614[p628.Key] or u626;

        if v629 == v630 then
            return p627.Key < p628.Key;
        end;

        return v629 < v630;
    end);

    for _, v in v622 do
        local v631 = u615[v.Key] or string.gsub(v.Key, "^%a+:", "");

        if #v.Objects > 1 then
            v631 = v631 .. " ×" .. #v.Objects or v631;
        end;

        v.Label = v631;
        v.Groups = {};
        local v632 = v;

        for _, v2 in u11.Groups(v.Objects, p620) do
            local v633 = v2;
            local v634 = {};

            for _, v3 in v2.Fields do
                local table_clone_ret = table.clone(v3);
                table_clone_ret.Id = v632.Key .. "/" .. (v3.Id or v3.Key);
                table.insert(v634, table_clone_ret);
            end;

            table.insert(v632.Groups, {
                Name = v632.Label .. " · " .. v633.Name,
                Base = v633.Name,
                Fields = v634,
                Warning = v633.Warning
            });
        end;
    end;

    return v622;
end;

function u11.Format(p635) -- Line: 1790
    if p635 == nil then
        return "";
    end;

    if typeof(p635) == "EnumItem" then
        return p635.Name;
    end;

    if typeof(p635) == "Color3" then
        return p635:ToHex();
    end;

    if typeof(p635) == "number" then
        return string.format("%.6g", p635);
    end;

    if typeof(p635) == "NumberRange" then
        return string.format("%g, %g", p635.Min, p635.Max);
    end;

    if typeof(p635) == "Vector2" then
        return string.format("%g, %g", p635.X, p635.Y);
    end;

    if typeof(p635) == "Vector3" then
        return string.format("%g, %g, %g", p635.X, p635.Y, p635.Z);
    end;

    if typeof(p635) ~= "CFrame" then
        return tostring(p635);
    end;

    local X = p635.Position.X;
    local Y = p635.Position.Y;
    local Z = p635.Position.Z;
    local v636, v637, v638 = p635:ToOrientation();

    return string.format("%g, %g, %g, %g, %g, %g", X, Y, Z, math.deg(v636), math.deg(v637), (math.deg(v638)));
end;

function u11.Parse(p639, p640, p641) -- Line: 1806
    if p640 == "string" then
        return p639;
    end;

    if p640 == "Color3" then
        local v642 = p639:gsub("#", ""):gsub("%s", "");
        local v643 = v642:match("^%x%x%x%x%x%x$");
        assert(v643, "Enter a hex color");

        return Color3.fromHex(v642);
    end;

    local v644 = {};

    for i in p639:gmatch("[^,]+") do
        local v645 = tonumber(i);
        local v646;

        if v645 then
            if v645 == v645 then
                v646 = math.abs(v645) < (1 / 0);
            else
                v646 = false;
            end;
        else
            v646 = v645;
        end;

        assert(v646, "Enter numbers");
        table.insert(v644, v645);
    end;

    if p640 == "number" then
        assert(#v644 == 1, "Enter a number");

        return v644[1];
    end;

    if p640 == "NumberRange" then
        local v647;

        if #v644 == 2 then
            v647 = true;
        elseif #v644 == 1 then
            v647 = not p641;
        else
            v647 = false;
        end;

        assert(v647, "Enter n or min, max");
        assert(v644[1] <= (v644[2] or v644[1]), "Min is above max");

        return NumberRange.new(v644[1], v644[2] or v644[1]);
    end;

    if p640 == "Vector2" then
        local v648;

        if #v644 == 2 then
            v648 = true;
        elseif #v644 == 1 then
            v648 = not p641;
        else
            v648 = false;
        end;

        assert(v648, "Enter n or x, y");

        if #v644 == 1 then
            return Vector2.new(v644[1], v644[1]);
        end;

        return Vector2.new(v644[1], v644[2]);
    end;

    if p640 == "Vector3" then
        local v649;

        if #v644 == 3 then
            v649 = true;
        elseif #v644 == 1 then
            v649 = not p641;
        else
            v649 = false;
        end;

        assert(v649, "Enter n or x, y, z");

        if #v644 == 1 then
            return Vector3.new(v644[1], v644[1], v644[1]);
        end;

        return Vector3.new(v644[1], v644[2], v644[3]);
    end;

    if p640 == "CFrame" then
        assert(#v644 == 3 and true or #v644 == 6, "Enter x, y, z[, rx, ry, rz]");
        local CFrame_new_ret = CFrame.new(v644[1], v644[2], v644[3]);

        if #v644 == 3 then
            return CFrame_new_ret;
        end;

        return CFrame_new_ret * CFrame.fromOrientation(math.rad(v644[4]), math.rad(v644[5]), (math.rad(v644[6])));
    end;

    error("Edit in Studio Properties");
end;

function u11.Write(u650, u651, u652) -- Line: 1847
    -- upvalues: u11 (copy), attachmentLabel (copy), decalSplit (copy), EffectMath (copy), ParticleRuntime (copy)
    assert(not u651.ReadOnly, (u651.Label or u651.Key) .. " is read-only");

    if u651.Tween then
        local v653;

        if typeof(u652) == "string" then
            v653 = u652:match("%S");
        else
            v653 = false;
        end;

        assert(v653, "Pick what to animate");
        local v654 = u652:match("^%s*(.-)%s*$");
        assert(not u11.TweenTemplates[v654], "Pick what to animate");
        local v655 = {};

        for i, v in u650 do
            local v656 = u11.TweenTarget(v);
            local v657;

            if v656 then
                if v656 == workspace then
                    v657 = false;
                else
                    v657 = v656 ~= game;
                end;
            else
                v657 = v656;
            end;

            assert(v657, v.Name .. " has no target");
            local v658, v659 = u11.TweenValues(v656, v654, u11.TweenAttributeMode(v));
            v655[i] = { v658, v659 };
        end;

        for i, v in u650 do
            v.Name = v654;
            v:SetAttribute("_START_VALUE", v655[i][1]);
            v:SetAttribute("_END_VALUE", v655[i][2]);
        end;

        return;
    end;

    if not u651.Reference then
        if u651.DecalColor then
            assert(u652 ~= nil, "Can\'t remove " .. u651.Key);

            if u651.DecalColor == "Color" then
                local v660 = typeof(u652) == "Color3";
                assert(v660, "Pick a colour");

                for _, v in { u652.R, u652.G, u652.B } do
                    local v661;

                    if v == v and v >= 0 then
                        v661 = v <= 1;
                    else
                        v661 = false;
                    end;

                    assert(v661, "Color must be 0–1");
                end;
            else
                local v662;

                if typeof(u652) == "number" and (u652 == u652 and u652 >= 0) then
                    v662 = u652 < (1 / 0);
                else
                    v662 = false;
                end;

                assert(v662, "Brightness is 0 or more");
            end;

            for _, v in u650 do
                local v663 = v.Parent and v:IsA("Decal");
                assert(v663, "Pick decals");
            end;

            for _, v in u650 do
                local v664, v665 = decalSplit(v);

                if u651.DecalColor == "Color" then
                    v664 = u652;
                else
                    v665 = u652;
                end;

                v:SetAttribute("Color", v664);
                v:SetAttribute("Brightness", v665);
                v.Color3 = EffectMath.Glow(v664, v665);
            end;

            return;
        end;

        if u651.Switch then
            local v666 = typeof(u652) == "boolean";
            assert(v666, "Enabled is on or off");

            for _, v in u650 do
                assert(v.Parent, "Object was removed");
            end;

            for _, v in u650 do
                v:SetAttribute("Enabled", u652);
                local v667 = v:FindFirstChild("VFXGodSettings") or v:FindFirstChild("PartIcleProperties");

                if not (v667 and (v667:IsA("Configuration") and v667)) then
                    v667 = nil;
                end;

                if v667 and v667:GetAttribute("Enabled") ~= nil then
                    v667:SetAttribute("Enabled", u652);
                end;
            end;

            return;
        end;

        assert(u652 ~= nil and true or not u651.Property, "Can\'t remove a property");

        local function finite(p668) -- Line: 1935
            -- upvalues: u651 (ref)
            local v669;

            if p668 == p668 then
                v669 = math.abs(p668) < (1 / 0);
            else
                v669 = false;
            end;

            assert(v669, "Invalid number: " .. u651.Key);
        end;

        local function validate(p670) -- Line: 1936
            -- upvalues: u651 (ref), validate (copy)
            local v671 = typeof(p670);

            if v671 == "number" then
                local v672;

                if p670 == p670 then
                    v672 = math.abs(p670) < (1 / 0);
                else
                    v672 = false;
                end;

                assert(v672, "Invalid number: " .. u651.Key);

                return;
            end;

            if v671 == "Vector2" then
                local X = p670.X;
                local v673;

                if X == X then
                    v673 = math.abs(X) < (1 / 0);
                else
                    v673 = false;
                end;

                assert(v673, "Invalid number: " .. u651.Key);
                local Y = p670.Y;
                local v674;

                if Y == Y then
                    v674 = math.abs(Y) < (1 / 0);
                else
                    v674 = false;
                end;

                assert(v674, "Invalid number: " .. u651.Key);

                return;
            end;

            if v671 == "Vector3" then
                local X = p670.X;
                local v675;

                if X == X then
                    v675 = math.abs(X) < (1 / 0);
                else
                    v675 = false;
                end;

                assert(v675, "Invalid number: " .. u651.Key);
                local Y = p670.Y;
                local v676;

                if Y == Y then
                    v676 = math.abs(Y) < (1 / 0);
                else
                    v676 = false;
                end;

                assert(v676, "Invalid number: " .. u651.Key);
                local Z = p670.Z;
                local v677;

                if Z == Z then
                    v677 = math.abs(Z) < (1 / 0);
                else
                    v677 = false;
                end;

                assert(v677, "Invalid number: " .. u651.Key);

                return;
            end;

            if v671 == "Color3" then
                for _, v in { p670.R, p670.G, p670.B } do
                    local v678;

                    if v == v then
                        v678 = math.abs(v) < (1 / 0);
                    else
                        v678 = false;
                    end;

                    assert(v678, "Invalid number: " .. u651.Key);
                end;

                return;
            end;

            if v671 ~= "NumberRange" then
                if v671 == "NumberSequence" and true or v671 == "ColorSequence" then
                    local Keypoints = p670.Keypoints;
                    local v679;

                    if #Keypoints >= 2 and (#Keypoints <= 20 and Keypoints[1].Time == 0) then
                        v679 = Keypoints[#Keypoints].Time == 1;
                    else
                        v679 = false;
                    end;

                    assert(v679, "Use 2–20 points, time 0–1");
                    local v680 = -1;

                    for _, v in Keypoints do
                        local Time = v.Time;
                        local v681;

                        if Time == Time then
                            v681 = math.abs(Time) < (1 / 0);
                        else
                            v681 = false;
                        end;

                        assert(v681, "Invalid number: " .. u651.Key);
                        local v682;

                        if v680 <= v.Time and v.Time >= 0 then
                            v682 = v.Time <= 1;
                        else
                            v682 = false;
                        end;

                        assert(v682, "Times must go 0 → 1");
                        validate(v.Value);

                        if v671 == "NumberSequence" then
                            local Envelope = v.Envelope;
                            local v683;

                            if Envelope == Envelope then
                                v683 = math.abs(Envelope) < (1 / 0);
                            else
                                v683 = false;
                            end;

                            assert(v683, "Invalid number: " .. u651.Key);
                            assert(v.Envelope >= 0, "Spread can\'t be negative");
                        end;

                        v680 = v.Time;
                    end;
                end;

                return;
            end;

            local Min = p670.Min;
            local v684;

            if Min == Min then
                v684 = math.abs(Min) < (1 / 0);
            else
                v684 = false;
            end;

            assert(v684, "Invalid number: " .. u651.Key);
            local Max = p670.Max;
            local v685;

            if Max == Max then
                v685 = math.abs(Max) < (1 / 0);
            else
                v685 = false;
            end;

            assert(v685, "Invalid number: " .. u651.Key);
            assert(p670.Min <= p670.Max, "Min is above max");
        end;

        if u652 ~= nil then
            local v686 = typeof(u652) == u651.Type;
            assert(v686, "Invalid type for " .. u651.Key);
            validate(u652);

            if typeof(u652) == "number" and u651.Integer then
                u652 = math.floor(u652);
            end;
        end;

        if u652 ~= nil and (u651.ImportedCurve or u651.ForgeCurve) and typeof(u652) == "NumberSequence" then
            u652 = u11.ForgeCurve(u652);
        end;

        if u651.Flipbooks then
            u650 = {};

            for _, v in u650 do
                assert(v.Parent, "Object was removed");

                for _, v2 in u11.StartFlipbooks(v) do
                    table.insert(u650, v2);
                end;
            end;

            assert(#u650 > 0, "Start has no flipbook");
            local table_clone_ret = table.clone(u651);
            table_clone_ret.Flipbooks = nil;
            u651 = table_clone_ret;
        end;

        local u687 = {};
        local u688 = {};
        local u689 = {};

        for i, v in u650 do
            assert(v.Parent, "Object was removed");

            if u651.Particles then
                local v690 = ParticleRuntime.Binding(v, u651.Key);
                local v691;

                if v690 then
                    v691 = v690.Object.Parent;
                else
                    v691 = v690;
                end;

                assert(v691, "Setting was removed");
                assert(u652 ~= nil and true or not v690.Property, "Can\'t remove a property");
                u687[i] = v690;
                local v692;

                if v690.Property then
                    v692 = v690.Object[v690.Property];
                else
                    v692 = v690.Object:GetAttribute(v690.Attribute);
                end;

                u688[i] = {
                    value = v692
                };
                local v693 = u11.Read(v, u651);
                local v694 = v693 == nil and true or typeof(v693) == u651.Type;
                assert(v694, "Type of " .. u651.Key .. " changed · reselect");
            else
                local v695 = u651;
                local v696;

                if v695.Container then
                    v696 = v:FindFirstChild(v695.Container);

                    if not (v696 and (v696:IsA("Configuration") and v696)) then
                        v696 = nil;
                    end;
                else
                    v696 = v;
                end;

                u689[i] = v696;
                local v697 = u689[i];
                local v698 = "Missing " .. tostring(u651.Container) .. " config";
                assert(v697, v698);
                local v699 = u11.Read(v, u651);

                if u651.ImportedCurve or u651.ForgeCurve then
                    u688[i] = {
                        value = u689[i]:GetAttribute(u651.Key)
                    };
                else
                    u688[i] = {
                        value = v699
                    };
                end;

                local v700 = v699 == nil and true or typeof(v699) == u651.Type;
                assert(v700, "Type of " .. u651.Key .. " changed · reselect");
            end;
        end;

        local success2, result = pcall(function() -- Line: 1998
            -- upvalues: u650 (ref), u687 (copy), u652 (ref), u688 (copy), u651 (ref), u689 (copy), decalSplit (ref), EffectMath (ref)
            for i, v in u650 do
                local v701 = u687[i];

                if v701 then
                    if v701.Property then
                        local v702 = u652;

                        if typeof(u688[i].value) == "EnumItem" and typeof(u652) == "string" then
                            v702 = u688[i].value.EnumType[u652];
                            assert(v702, "Invalid value: " .. u651.Key);
                        end;

                        v701.Object[v701.Property] = v702;
                    else
                        v701.Object:SetAttribute(v701.Attribute, u652);
                    end;
                elseif u651.Property then
                    v[u651.Key] = u652;
                else
                    u689[i]:SetAttribute(u651.Key, u652);
                end;

                if u651.MeshColor and u652 ~= nil then
                    local Keypoints = u652.Keypoints;
                    local Start = v:FindFirstChild("Start");
                    local End = v:FindFirstChild("End");

                    if Start and Start:IsA("BasePart") then
                        Start.Color = Keypoints[1].Value;
                    end;

                    if End and End:IsA("BasePart") then
                        End.Color = Keypoints[#Keypoints].Value;
                    end;
                end;

                local v703;

                if u651.Mirror then
                    local Start = v:FindFirstChild("Start");
                    v703 = v;

                    for _, v2 in Start and Start:GetChildren() or {} do
                        if v2:IsA("Decal") then
                            v2:SetAttribute(u651.Mirror, u652);
                        end;
                    end;
                else
                    v703 = v;
                end;

                if u651.DecalGradient and u652 ~= nil then
                    local Keypoints = u652.Keypoints;

                    for _, v2 in {
                        { "Start", Keypoints[1].Value },
                        { "End", Keypoints[#Keypoints].Value }
                    } do
                        local v704 = v703:FindFirstChild(v2[1]);
                        local v705 = v2;

                        for _, v3 in v704 and v704:GetChildren() or {} do
                            if v3:IsA("Decal") then
                                local _, v706 = decalSplit(v3);
                                local v707 = v705[2];
                                v3:SetAttribute("Color", v707);
                                v3:SetAttribute("Brightness", v706);
                                v3.Color3 = EffectMath.Glow(v707, v706);
                            end;
                        end;
                    end;
                end;
            end;
        end);

        if not success2 then
            for i, v in u650 do
                pcall(function() -- Line: 2038
                    -- upvalues: u687 (copy), i (copy), u688 (copy), u651 (ref), v (copy), u689 (copy)
                    local v708 = u687[i];

                    if v708 then
                        if v708.Property then
                            v708.Object[v708.Property] = u688[i].value;

                            return;
                        end;

                        v708.Object:SetAttribute(v708.Attribute, u688[i].value);

                        return;
                    end;

                    if u651.Property then
                        v[u651.Key] = u688[i].value;

                        return;
                    end;

                    u689[i]:SetAttribute(u651.Key, u688[i].value);
                end);
            end;

            error(result, 0);
        end;

        return;
    end;

    local v709;

    if #u650 == 1 then
        v709 = (u652 == nil or typeof(u652) == "string") and true or typeof(u652) == "Instance";
    else
        v709 = false;
    end;

    assert(v709, "Pick one effect");
    local v710 = u650[1];
    local v711 = v710:FindFirstChild(u651.Key);

    if not v711 then
        v711 = Instance.new("ObjectValue");
        v711.Name = u651.Key;
        v711.Parent = v710;
    end;

    local v712 = v711:IsA("ObjectValue");
    assert(v712, u651.Key .. " must be an ObjectValue");

    if u652 == nil or u652 == "None" then
        v711.Value = nil;

        return;
    end;

    if typeof(u652) == "Instance" then
        local v713 = u652:IsA(u651.Class or "Attachment");
        assert(v713, "Pick a " .. (u651.Class or "Attachment"));
        local v714;

        if u652 == v710 then
            v714 = false;
        else
            v714 = u651.AllowParent or u652 ~= v710.Parent;
        end;

        assert(v714, "Can\'t follow itself");
        local v715 = not v710:IsDescendantOf(u652) or u651.AllowParent;
        assert(v715, "Can\'t follow what it is in");
        v711.Value = u652;

        return;
    end;

    if u652 ~= "New Attachment" then
        local v716 = u651.Class or "Attachment";

        for _, descendant in (v716 == "Attachment" and (v710:FindFirstAncestorWhichIsA("Model") or v710) or workspace):GetDescendants() do
            if descendant:IsA(v716) and attachmentLabel(v710, descendant, v716) == u652 then
                local v717;

                if descendant == v710.Parent then
                    v717 = false;
                else
                    v717 = descendant ~= v710;
                end;

                assert(v717, "Can\'t follow itself");
                v711.Value = descendant;

                return;
            end;
        end;

        local v718 = attachmentLabel(v710, v711.Value, v716) == u652;
        assert(v718, "Target is gone");

        return;
    end;

    local v719 = v710:IsA("BasePart") and v710 and v710 or v710.Parent;
    local v720;

    if v719 then
        v720 = v719:IsA("BasePart");
    else
        v720 = v719;
    end;

    assert(v720, "Needs a part to attach to");
    local Attachment = Instance.new("Attachment");
    Attachment.Name = u651.Key == "Attachment0" and "BoltStart" or "BoltEnd";
    Attachment.Position = u651.Key == "Attachment0" and Vector3.new(0, 0, 0) or Vector3.new(0, 0, -24);
    Attachment.Parent = v719;
    v711.Value = Attachment;
end;

return u11;