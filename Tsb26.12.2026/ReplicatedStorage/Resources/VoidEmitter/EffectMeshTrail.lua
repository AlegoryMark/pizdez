-- ModuleScript: EffectMeshTrail
-- Path: ReplicatedStorage/Resources/VoidEmitter/EffectMeshTrail

-- Decompiled with Potassium's decompiler.

local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local u1 = {
    Defaults = {
        EmitCount = 1,
        Rate = 60,
        Spacing = 0,
        EmitDuration = 0.5,
        MaxCopies = 200,
        Scale_End = 0,
        Transparency_Start = 0,
        Transparency_End = 0,
        Spread = Vector3.new(0.25, 0.25, 0.25),
        SpreadAngle = 180,
        Acceleration = Vector3.new(0, 0, 0),
        Drag = 0,
        SyncPosition = false,
        HighlightEnabled = false,
        HighlightFillTransparency = 0,
        HighlightOutlineTransparency = 1,
        HighlightDepthMode = "Occluded",
        Lifetime = NumberRange.new(0.1, 1),
        Scale_Start = NumberRange.new(0.5, 1.5),
        Rotation = NumberRange.new(0, 0),
        RotSpeed = NumberRange.new(0, 0),
        Velocity = NumberRange.new(0, 0),
        HighlightFillColor = Color3.fromRGB(89, 141, 176),
        HighlightOutlineColor = Color3.new(1, 1, 1)
    },
    DepthModes = { "Occluded", "AlwaysOnTop" }
};
local Defaults = u1.Defaults;
local CFrame_new_ret = CFrame.new(0, 10000000, 0);
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;

local function number(p2, p3) -- Line: 29
    -- upvalues: EffectMath (copy), Defaults (copy)
    return EffectMath.Number(p2, p3, Defaults[p3]);
end;

local function range(p4, p5) -- Line: 31
    -- upvalues: Defaults (copy), Get (copy), EffectMath (copy)
    local v6 = Defaults[p5];

    if typeof(v6) == "number" then
        v6 = NumberRange.new(v6);
    end;

    local v7 = Get(p4, p5);

    if typeof(v7) == "number" then
        return NumberRange.new(EffectMath.Finite(v7, v6.Min));
    end;

    return typeof(v7) == "NumberRange" and v7 and v7 or v6;
end;

local function vector(p8, p9) -- Line: 38
    -- upvalues: Get (copy), Defaults (copy)
    local v10 = Get(p8, p9);

    if typeof(v10) == "number" then
        return Vector3.new(v10, v10, v10);
    end;

    return typeof(v10) == "Vector3" and v10 and v10 or Defaults[p9];
end;

local function pick(p11, p12) -- Line: 43
    if p11.Min == p11.Max then
        return p11.Min;
    end;

    return p12:NextNumber(p11.Min, p11.Max);
end;

local function still(p13) -- Line: 47
    local v14;

    if p13.Min == 0 then
        v14 = p13.Max == 0;
    else
        v14 = false;
    end;

    return v14;
end;

local function sequence(p15, p16, p17) -- Line: 48
    -- upvalues: Get (copy)
    local v18 = Get(p15, p16);

    return typeof(v18) == p17 and v18 and v18 or nil;
end;

local function settings(u19) -- Line: 53
    -- upvalues: EffectMath (copy), Defaults (copy), number (copy), range (copy), Get (copy)
    local v20 = {};
    local v21 = EffectMath.Number(u19, "EmitCount", Defaults.EmitCount);
    local math_floor_ret = math.floor(v21);
    v20.count = math.clamp(math_floor_ret, 0, 10000);
    local v22 = EffectMath.Number(u19, "Rate", Defaults.Rate);
    v20.rate = math.clamp(v22, 0, 1000);
    v20.spacing = math.max(0, number(u19, "Spacing"));
    v20.window = math.max(0, number(u19, "EmitDuration"));
    v20.lifetime = range(u19, "Lifetime");
    local v23 = EffectMath.Number(u19, "MaxCopies", Defaults.MaxCopies);
    local math_floor_ret2 = math.floor(v23);
    v20.max = math.clamp(math_floor_ret2, 1, 5000);
    v20.scaleStart = range(u19, "Scale_Start");
    v20.scaleEnd = range(u19, "Scale_End");
    v20.scaleCurve = Get(u19, "Scale_Curve");
    local v24 = Get(u19, "Scale");
    v20.scaleOver = typeof(v24) == "NumberSequence" and v24 and v24 or nil;
    local v25 = Get(u19, "Transparency");
    v20.fadeOver = typeof(v25) == "NumberSequence" and v25 and v25 or nil;
    local v26 = Get(u19, "Color");
    local v27 = typeof(v26) == "ColorSequence" and v26 and v26 or nil;

    if not v27 then
        local v28 = Get(u19, "Color");
        v27 = typeof(v28) == "Color3" and v28 and v28 or nil;
    end;

    v20.color = v27;
    v20.fadeCurve = Get(u19, "Transparency_Curve");
    local v29 = Get(u19, "Spread");
    local v30;

    if typeof(v29) == "number" then
        v30 = Vector3.new(v29, v29, v29);
    else
        v30 = typeof(v29) == "Vector3" and v29 and v29 or Defaults.Spread;
    end;

    v20.spread = v30;
    v20.rotation = range(u19, "Rotation");
    v20.rotSpeed = range(u19, "RotSpeed");
    v20.velocity = range(u19, "Velocity");
    local v31 = EffectMath.Number(u19, "SpreadAngle", Defaults.SpreadAngle);
    v20.spreadAngle = math.clamp(v31, 0, 180);
    local v32 = Get(u19, "Acceleration");
    local v33;

    if typeof(v32) == "number" then
        v33 = Vector3.new(v32, v32, v32);
    else
        v33 = typeof(v32) == "Vector3" and v32 and v32 or Defaults.Acceleration;
    end;

    v20.acceleration = v33;
    v20.drag = math.max(0, number(u19, "Drag"));
    v20.sync = Get(u19, "SyncPosition") == true;

    if Get(u19, "HighlightEnabled") == true then
        local function color(p34) -- Line: 75
            -- upvalues: Get (ref), u19 (copy), Defaults (ref)
            local v35 = Get(u19, p34);

            return typeof(v35) == "Color3" and v35 and v35 or Defaults[p34];
        end;

        local v36 = {};
        local v37 = Get(u19, "HighlightFillColor");
        v36.FillColor = typeof(v37) == "Color3" and v37 and v37 or Defaults.HighlightFillColor;
        v36.FillTransparency = EffectMath.Number(u19, "HighlightFillTransparency", Defaults.HighlightFillTransparency);
        local v38 = Get(u19, "HighlightOutlineColor");
        v36.OutlineColor = typeof(v38) == "Color3" and v38 and v38 or Defaults.HighlightOutlineColor;
        v36.OutlineTransparency = EffectMath.Number(u19, "HighlightOutlineTransparency", Defaults.HighlightOutlineTransparency);
        local v39;

        if Get(u19, "HighlightDepthMode") == "AlwaysOnTop" then
            v39 = Enum.HighlightDepthMode.AlwaysOnTop;
        else
            v39 = Enum.HighlightDepthMode.Occluded;
        end;

        v36.DepthMode = v39;
        v20.highlight = v36;
    end;

    v20.fades = Get(u19, "Transparency_Start") ~= nil and true or Get(u19, "Transparency_End") ~= nil;

    if v20.fades then
        local v40 = range(u19, "Transparency_Start");
        local v41 = range(u19, "Transparency_End");
        v20.fadeStart = v40;
        v20.fadeEnd = v41;
    end;

    local sync = v20.sync;

    if not sync then
        local rotSpeed = v20.rotSpeed;
        local v42;

        if rotSpeed.Min == 0 then
            v42 = rotSpeed.Max == 0;
        else
            v42 = false;
        end;

        sync = not v42;

        if not sync then
            local velocity = v20.velocity;
            local v43;

            if velocity.Min == 0 then
                v43 = velocity.Max == 0;
            else
                v43 = false;
            end;

            sync = not v43 or v20.acceleration ~= Vector3.new(0, 0, 0);
        end;
    end;

    v20.moving = sync;

    return v20;
end;

function u1.Duration(p44) -- Line: 93
    -- upvalues: range (copy), number (copy)
    local v45 = range(p44, "Lifetime");
    local v46 = math.max(0, number(p44, "EmitDuration")) + math.max(0.01, v45.Max);

    return math.clamp(v46, 0.01, 600);
end;

function u1.Template(p47) -- Line: 99
    local v48 = p47:FindFirstChildOfClass("Part");

    if v48 then
        return v48;
    end;

    for _, child in p47:GetChildren() do
        if child:IsA("BasePart") then
            return child;
        end;
    end;

    return p47:FindFirstChildOfClass("Model");
end;

local function scatter(p49, p50) -- Line: 110
    local math_rad_ret = math.rad(p50);
    local v51 = p49:NextNumber(math.cos(math_rad_ret), 1);
    local math_max_ret = math.max(0, 1 - v51 * v51);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v52 = p49:NextNumber(0, 6.283185307179586);
    local v53 = math_sqrt_ret * math.cos(v52);
    local v54 = math_sqrt_ret * math.sin(v52);

    return Vector3.new(v53, v54, -v51);
end;

local function drawsIt(p55) -- Line: 118
    return p55:IsA("DataModelMesh") or (p55:IsA("Decal") or p55:IsA("SurfaceAppearance"));
end;

local function quiet(p56) -- Line: 121
    p56.Anchored = true;
    p56.CanCollide = false;
    p56.CanTouch = false;
    p56.CanQuery = false;
    p56.CastShadow = false;
    p56.Massless = true;
    p56.Locked = true;
    p56.LocalTransparencyModifier = 0;
end;

local function prototype(p57) -- Line: 126
    local Archivable = p57.Archivable;

    if not Archivable then
        p57.Archivable = true;
    end;

    local v58 = p57:Clone();

    if not Archivable then
        p57.Archivable = false;
    end;

    assert(v58, "Mesh Trail needs an Archivable Template");

    for _, descendant in v58:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanTouch = false;
            descendant.CanQuery = false;
            descendant.CastShadow = false;
            descendant.Massless = true;
            descendant.Locked = true;
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("Model") or (descendant:IsA("DataModelMesh") or (descendant:IsA("Decal") or descendant:IsA("SurfaceAppearance"))) then
            if descendant.Parent then
                local Parent = descendant.Parent;

                if Parent:IsA("DataModelMesh") or (Parent:IsA("Decal") or Parent:IsA("SurfaceAppearance")) then
                    descendant:Destroy();
                end;
            end;
        else
            descendant:Destroy();
        end;
    end;

    if v58:IsA("BasePart") then
        v58.Anchored = true;
        v58.CanCollide = false;
        v58.CanTouch = false;
        v58.CanQuery = false;
        v58.CastShadow = false;
        v58.Massless = true;
        v58.Locked = true;
        v58.LocalTransparencyModifier = 0;
    end;

    v58.Name = "Copy";

    for _, v in v58:GetTags() do
        v58:RemoveTag(v);
    end;

    for i in v58:GetAttributes() do
        v58:SetAttribute(i, nil);
    end;

    return v58;
end;

local function lookOf(p59) -- Line: 144
    local v60 = p59:FindFirstChildWhichIsA("SpecialMesh");
    local v61 = nil;

    for _, child in p59:GetChildren() do
        if child:IsA("Decal") then
            v61 = v61 or {};
            table.insert(v61, child);
        end;
    end;

    local v62 = {
        part = p59
    };
    local v63;

    if v60 and (v60.MeshType == Enum.MeshType.FileMesh and v60) then
        v63 = v60;
    else
        v63 = nil;
    end;

    v62.mesh = v63;

    if v60 then
        v60 = v60.Scale;
    end;

    v62.meshScale = v60;
    v62.decals = v61;
    v62.size = p59.Size;
    v62.transparency = p59.Transparency;
    v62.color = p59.Color;

    return v62;
end;

local function newCopy(p64) -- Line: 154
    -- upvalues: lookOf (copy)
    local v65 = p64.prototype:Clone();
    v65.Archivable = false;
    v65.Parent = p64.model;
    local v66 = {
        object = v65,
        parts = {},
        generation = p64.generation
    };

    if v65:IsA("Model") then
        local Scale = v65:GetScale();
        v66.model = v65;
        v66.baseScale = Scale;

        for _, descendant in v65:GetDescendants() do
            if descendant:IsA("BasePart") then
                local parts = v66.parts;
                local v67 = lookOf(descendant);
                table.insert(parts, v67);
            end;
        end;

        return v66;
    end;

    v66.part = v65;
    local parts = v66.parts;
    local v68 = lookOf(v65);
    table.insert(parts, v68);

    return v66;
end;

local function placeCopy(p69, p70) -- Line: 172
    if p69.model then
        p69.model:PivotTo(p70);

        return;
    end;

    p69.part.CFrame = p70;
end;

local function retire(p71, p72) -- Line: 177
    -- upvalues: CFrame_new_ret (copy)
    if p72.generation ~= p71.generation or #p71.free >= p71.config.max then
        p72.object:Destroy();

        return;
    end;

    local v73 = CFrame_new_ret;

    if p72.model then
        p72.model:PivotTo(v73);
    else
        p72.part.CFrame = v73;
    end;

    for _, v in p72.parts do
        v.part.Transparency = 1;
    end;

    table.insert(p71.free, p72);
end;

local function flush(p74) -- Line: 185
    for _, v in p74.free do
        v.object:Destroy();
    end;

    table.clear(p74.free);
end;

local function frameOf(p75, p76, p77) -- Line: 190
    -- upvalues: EffectMath (copy)
    local v78;

    if p75.config.sync then
        v78 = EffectMath.Frame(p76.source) * p77.base;
    else
        v78 = p77.base;
    end;

    if p77.roll ~= 0 or p77.spin ~= 0 then
        v78 = v78 * CFrame.Angles(0, 0, p77.roll + p77.spin * p77.age);
    end;

    return v78 + p77.drift;
end;

local function draw(p79, p80, p81, p82) -- Line: 196
    -- upvalues: EffectMath (copy)
    local config = p79.config;

    if config.scaleOver or (p81.scale0 ~= p81.scale1 or p82 == 0) then
        local v83;

        if config.scaleOver then
            v83 = EffectMath.Sample(config.scaleOver, p82, 1);
        else
            v83 = p81.scale0 + (p81.scale1 - p81.scale0) * EffectMath.Ease(config.scaleCurve, p82, p80.source, "Scale", EffectMath.OUT_CUBIC);
        end;

        if p81.model then
            local model = p81.model;
            local v84 = p81.baseScale * math.abs(v83);
            model:ScaleTo((math.max(0.001, v84)));
        else
            local v85 = p81.parts[1];
            v85.part.Size = EffectMath.Size(v85.size * v83);

            if v85.mesh then
                v85.mesh.Scale = v85.meshScale * v83;
            end;
        end;
    end;

    local v86 = nil;

    if config.fadeOver then
        v86 = EffectMath.Sample(config.fadeOver, p82, 0);
    elseif p81.fade0 then
        if p81.fade0 == p81.fade1 then
            v86 = p81.fade0;
        else
            v86 = p81.fade0 + (p81.fade1 - p81.fade0) * EffectMath.Ease(config.fadeCurve, p82, p80.source, "Transparency");
        end;
    end;

    local v87;

    if config.color then
        v87 = EffectMath.ColorAt(config.color, p82) or nil;
    else
        v87 = nil;
    end;

    for _, v in p81.parts do
        local v88;

        if v86 then
            v88 = v86;
        elseif p82 == 0 then
            v88 = v.transparency or nil;
        else
            v88 = nil;
        end;

        local v89;

        if v88 then
            v.part.Transparency = v88;
            v89 = v;

            for _, v2 in v.decals or {} do
                v2.Transparency = v88;
            end;
        else
            v89 = v;
        end;

        if v87 then
            v89.part.Color = v87;
        elseif p82 == 0 then
            v89.part.Color = v89.color;
        end;
    end;
end;

local function drop(p90, p91, p92) -- Line: 228
    -- upvalues: retire (copy), newCopy (copy), pick (copy), scatter (copy), EffectMath (copy), frameOf (copy), draw (copy)
    local config = p90.config;
    local live = p90.live;
    local random = p90.random;

    for i = 1, config.count do
        if #live >= config.max then
            retire(p90, table.remove(live, 1));
        end;

        local v93 = table.remove(p90.free) or newCopy(p90);
        local math_max_ret = math.max(0.01, pick(config.lifetime, random));
        v93.age = 0;
        v93.life = math_max_ret;
        local scaleStart = config.scaleStart;
        local v94;

        if scaleStart.Min == scaleStart.Max then
            v94 = scaleStart.Min;
        else
            v94 = random:NextNumber(scaleStart.Min, scaleStart.Max);
        end;

        local scaleEnd = config.scaleEnd;
        local v95;

        if scaleEnd.Min == scaleEnd.Max then
            v95 = scaleEnd.Min;
        else
            v95 = random:NextNumber(scaleEnd.Min, scaleEnd.Max);
        end;

        v93.scale0 = v94;
        v93.scale1 = v95;

        if config.fades then
            local fadeStart = config.fadeStart;
            local v96;

            if fadeStart.Min == fadeStart.Max then
                v96 = fadeStart.Min;
            else
                v96 = random:NextNumber(fadeStart.Min, fadeStart.Max);
            end;

            local fadeEnd = config.fadeEnd;
            local v97;

            if fadeEnd.Min == fadeEnd.Max then
                v97 = fadeEnd.Min;
            else
                v97 = random:NextNumber(fadeEnd.Min, fadeEnd.Max);
            end;

            v93.fade0 = v96;
            v93.fade1 = v97;
        else
            v93.fade0 = nil;
            v93.fade1 = nil;
        end;

        local rotation = config.rotation;
        local v98;

        if rotation.Min == rotation.Max then
            v98 = rotation.Min;
        else
            v98 = random:NextNumber(rotation.Min, rotation.Max);
        end;

        local math_rad_ret = math.rad(v98);
        local rotSpeed = config.rotSpeed;
        local v99;

        if rotSpeed.Min == rotSpeed.Max then
            v99 = rotSpeed.Min;
        else
            v99 = random:NextNumber(rotSpeed.Min, rotSpeed.Max);
        end;

        local math_rad_ret2 = math.rad(v99);
        v93.roll = math_rad_ret;
        v93.spin = math_rad_ret2;
        local velocity = config.velocity;
        local v100;

        if velocity.Min == velocity.Max then
            v100 = velocity.Min;
        else
            v100 = random:NextNumber(velocity.Min, velocity.Max);
        end;

        v93.velocity = v100 == 0 and Vector3.new(0, 0, 0) or p92:VectorToWorldSpace((scatter(random, config.spreadAngle))) * v100;
        v93.drift = Vector3.new(0, 0, 0);
        local spread = config.spread;
        local v101 = p92 * p90.offset;

        if spread ~= Vector3.new(0, 0, 0) then
            v101 = v101 * CFrame.new(random:NextNumber(-math.abs(spread.X), (math.abs(spread.X))), random:NextNumber(-math.abs(spread.Y), (math.abs(spread.Y))), random:NextNumber(-math.abs(spread.Z), (math.abs(spread.Z))));
        end;

        if config.sync then
            v101 = EffectMath.Frame(p91.source):ToObjectSpace(v101);
        end;

        v93.base = v101;
        v93.moves = config.moving;
        local v102 = frameOf(p90, p91, v93);

        if v93.model then
            v93.model:PivotTo(v102);
        else
            v93.part.CFrame = v102;
        end;

        draw(p90, p91, v93, 0);
        table.insert(live, v93);
        local _ = i;
    end;
end;

local function emitting(p103, p104) -- Line: 256
    if p103.stopEmission or not p103.source.Parent then
        return false;
    end;

    return p103.continuous and true or (not p104.started or p104.clock < p104.config.window);
end;

local function emit(p105, p106, p107, p108) -- Line: 262
    -- upvalues: drop (copy)
    local config = p105.config;
    local last = p105.last;

    if p105.started then
        if config.spacing > 0 then
            local Magnitude = (p107.Position - last.Position).Magnitude;
            p105.travel = p105.travel + Magnitude;
            local v109 = 0;

            while p105.travel >= config.spacing and v109 < 256 do
                p105.travel = p105.travel - config.spacing;
                drop(p105, p106, last:Lerp(p107, (math.clamp(Magnitude <= 1e-6 and 1 or 1 - p105.travel / Magnitude, 0, 1))));
                v109 = v109 + 1;
            end;

            if v109 >= 256 then
                p105.travel = 0;

                return;
            end;
        elseif config.rate > 0 then
            local v110 = 0;

            while p105.clock >= p105.due and v110 < 256 do
                drop(p105, p106, last:Lerp(p107, (math.clamp(p108 <= 0 and 1 or 1 - (p105.clock - p105.due) / p108, 0, 1))));
                p105.due = p105.due + 1 / config.rate;
                v110 = v110 + 1;
            end;
        end;

        return;
    end;

    p105.started = true;
    p105.travel = 0;
    p105.due = p105.clock + (config.rate <= 0 and (1 / 0) or 1 / config.rate);
    drop(p105, p106, p107);
end;

local function refresh(p111, p112) -- Line: 294
    -- upvalues: settings (copy), EffectMath (copy), prototype (copy)
    local source = p112.source;
    local template = p112.template;
    p111.config = settings(source);
    p111.generation = p111.generation + 1;
    p111.offset = EffectMath.Frame(source):ToObjectSpace(EffectMath.Frame(template));

    if p111.prototype then
        p111.prototype:Destroy();
    end;

    p111.prototype = prototype(template);

    for _, v in p111.free do
        v.object:Destroy();
    end;

    table.clear(p111.free);

    if p111.highlight then
        p111.highlight:Destroy();
        p111.highlight = nil;
    end;

    local highlight = p111.config.highlight;

    if not highlight then
        local v113 = template:FindFirstChildWhichIsA("Highlight");
        local v114 = v113 and v113:Clone();

        if v114 then
            v114.Adornee = nil;
            v114.Parent = p111.model;
            p111.highlight = v114;
        end;

        return;
    end;

    local Highlight = Instance.new("Highlight");

    for i, v in highlight do
        Highlight[i] = v;
    end;

    local model = p111.model;
    Highlight.Name = "Highlight";
    Highlight.Archivable = false;
    Highlight.Parent = model;
    p111.highlight = Highlight;
end;

function u1.Create(p115) -- Line: 321
    -- upvalues: u1 (copy), refresh (copy)
    local v116 = u1.Template(p115.source);
    assert(v116, "Mesh Trail needs a Part to copy");
    p115.template = v116;
    p115.copyRoot = v116;
    p115.managed = true;
    local Model = Instance.new("Model");
    Model.Name = "MeshTrail";
    Model.Archivable = false;
    local v117 = {
        clock = 0,
        generation = 0,
        model = Model,
        live = {},
        free = {},
        parts = {},
        frames = {},
        random = Random.new(math.floor(p115.seed * 1000000) + 7)
    };
    p115.holder = Model;
    p115.meshTrail = v117;
    refresh(v117, p115);
    Model.Parent = p115.folder;
end;

function u1.Update(p118, p119, p120) -- Line: 334
    -- upvalues: refresh (copy), EffectMath (copy), emit (copy), retire (copy), draw (copy), frameOf (copy), FireCFrameChanged (copy)
    local meshTrail = p118.meshTrail;

    if not meshTrail then
        return;
    end;

    if p120 then
        refresh(meshTrail, p118);
    end;

    meshTrail.clock = meshTrail.clock + p119;
    local v121 = EffectMath.Frame(p118.source);
    meshTrail.last = meshTrail.last or v121;
    local v122;

    if p118.stopEmission or not p118.source.Parent then
        v122 = false;
    else
        v122 = p118.continuous and true or (not meshTrail.started or meshTrail.clock < meshTrail.config.window);
    end;

    if v122 then
        emit(meshTrail, p118, v121, p119);
    end;

    meshTrail.last = v121;
    local config = meshTrail.config;
    local live = meshTrail.live;
    local parts = meshTrail.parts;
    local frames = meshTrail.frames;
    local v123 = 0;

    for i = #live, 1, -1 do
        local v124 = live[i];
        v124.age = v124.age + p119;
        local v125 = v124.age / v124.life;
        local v126;

        if v125 >= 1 then
            table.remove(live, i);
            retire(meshTrail, v124);
            v126 = i;
        else
            draw(meshTrail, p118, v124, v125);

            if v124.moves then
                if v124.velocity ~= Vector3.new(0, 0, 0) or config.acceleration ~= Vector3.new(0, 0, 0) then
                    v124.velocity = v124.velocity + config.acceleration * p119;

                    if config.drag > 0 then
                        v124.velocity = v124.velocity * math.exp(-config.drag * p119);
                    end;

                    v124.drift = v124.drift + v124.velocity * p119;
                end;

                if v124.model then
                    v124.model:PivotTo((frameOf(meshTrail, p118, v124)));
                    v126 = i;
                else
                    v123 = v123 + 1;
                    local part = v124.part;
                    local v127 = frameOf(meshTrail, p118, v124);
                    parts[v123] = part;
                    frames[v123] = v127;
                    v126 = i;
                end;
            else
                v126 = i;
            end;
        end;
    end;

    if v123 > 0 then
        if not pcall(workspace.BulkMoveTo, workspace, parts, frames, FireCFrameChanged) then
            for i = 1, v123 do
                local v128 = parts[i];
                local v129;

                if v128.Parent then
                    v128.CFrame = frames[i];
                    v129 = i;
                else
                    v129 = i;
                end;
            end;
        end;

        table.clear(parts);
        table.clear(frames);
    end;

    p118.ready = not v122 and #live == 0;
end;

function u1.Remove(p130) -- Line: 375
    local meshTrail = p130.meshTrail;

    if not meshTrail then
        return;
    end;

    p130.meshTrail = nil;

    if meshTrail.prototype then
        meshTrail.prototype:Destroy();
    end;

    table.clear(meshTrail.live);
    table.clear(meshTrail.free);
end;

return u1;