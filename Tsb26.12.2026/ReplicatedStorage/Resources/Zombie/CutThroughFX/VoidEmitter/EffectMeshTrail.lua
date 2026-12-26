-- ModuleScript: EffectMeshTrail
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectMeshTrail

-- Decompiled with Potassium's decompiler.

local EffectMath = require(script.Parent.EffectMath);
local Attributes = require(script.Parent.Runtime.Attributes);
local Highlight = require(script.Parent.Runtime.Highlight);
local Get = Attributes.Get;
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
        Lifetime = NumberRange.new(0.1, 1),
        Scale_Start = NumberRange.new(0.5, 1.5),
        Rotation = NumberRange.new(0, 0),
        RotSpeed = NumberRange.new(0, 0),
        Velocity = NumberRange.new(0, 0)
    }
};

for i, v in Highlight.Defaults do
    u1.Defaults[i] = v;
end;

local Defaults = u1.Defaults;
local CFrame_new_ret = CFrame.new(0, 10000000, 0);
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;

local function number(p2, p3) -- Line: 23
    -- upvalues: EffectMath (copy), Defaults (copy)
    return EffectMath.Number(p2, p3, Defaults[p3]);
end;

local function range(p4, p5) -- Line: 24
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

local function vector(p8, p9) -- Line: 31
    -- upvalues: Get (copy), Defaults (copy)
    local v10 = Get(p8, p9);

    if typeof(v10) == "number" then
        return Vector3.new(v10, v10, v10);
    end;

    return typeof(v10) == "Vector3" and v10 and v10 or Defaults[p9];
end;

local function pick(p11, p12) -- Line: 36
    if p11.Min == p11.Max then
        return p11.Min;
    end;

    return p12:NextNumber(p11.Min, p11.Max);
end;

local function still(p13) -- Line: 40
    local v14;

    if p13.Min == 0 then
        v14 = p13.Max == 0;
    else
        v14 = false;
    end;

    return v14;
end;

local function sequence(p15, p16, p17) -- Line: 41
    -- upvalues: Get (copy)
    local v18 = Get(p15, p16);

    return typeof(v18) == p17 and v18 and v18 or nil;
end;

local function settings(p19) -- Line: 46
    -- upvalues: EffectMath (copy), Defaults (copy), number (copy), range (copy), Get (copy), Highlight (copy)
    local v20 = {};
    local v21 = EffectMath.Number(p19, "EmitCount", Defaults.EmitCount);
    local math_floor_ret = math.floor(v21);
    v20.count = math.clamp(math_floor_ret, 0, 10000);
    local v22 = EffectMath.Number(p19, "Rate", Defaults.Rate);
    v20.rate = math.clamp(v22, 0, 1000);
    v20.spacing = math.max(0, number(p19, "Spacing"));
    v20.window = math.max(0, number(p19, "EmitDuration"));
    v20.lifetime = range(p19, "Lifetime");
    local v23 = EffectMath.Number(p19, "MaxCopies", Defaults.MaxCopies);
    local math_floor_ret2 = math.floor(v23);
    v20.max = math.clamp(math_floor_ret2, 1, 5000);
    v20.scaleStart = range(p19, "Scale_Start");
    v20.scaleEnd = range(p19, "Scale_End");
    v20.scaleCurve = Get(p19, "Scale_Curve");
    local v24 = Get(p19, "Scale");
    v20.scaleOver = typeof(v24) == "NumberSequence" and v24 and v24 or nil;
    local v25 = Get(p19, "Transparency");
    v20.fadeOver = typeof(v25) == "NumberSequence" and v25 and v25 or nil;
    local v26 = Get(p19, "Color");
    local v27 = typeof(v26) == "ColorSequence" and v26 and v26 or nil;

    if not v27 then
        local v28 = Get(p19, "Color");
        v27 = typeof(v28) == "Color3" and v28 and v28 or nil;
    end;

    v20.color = v27;
    v20.fadeCurve = Get(p19, "Transparency_Curve");
    local v29 = Get(p19, "Spread");
    local v30;

    if typeof(v29) == "number" then
        v30 = Vector3.new(v29, v29, v29);
    else
        v30 = typeof(v29) == "Vector3" and v29 and v29 or Defaults.Spread;
    end;

    v20.spread = v30;
    v20.rotation = range(p19, "Rotation");
    v20.rotSpeed = range(p19, "RotSpeed");
    v20.velocity = range(p19, "Velocity");
    local v31 = EffectMath.Number(p19, "SpreadAngle", Defaults.SpreadAngle);
    v20.spreadAngle = math.clamp(v31, 0, 180);
    local v32 = Get(p19, "Acceleration");
    local v33;

    if typeof(v32) == "number" then
        v33 = Vector3.new(v32, v32, v32);
    else
        v33 = typeof(v32) == "Vector3" and v32 and v32 or Defaults.Acceleration;
    end;

    v20.acceleration = v33;
    v20.drag = math.max(0, number(p19, "Drag"));
    v20.sync = Get(p19, "SyncPosition") == true;
    v20.highlight = Highlight.Read(p19);
    v20.fades = Get(p19, "Transparency_Start") ~= nil and true or Get(p19, "Transparency_End") ~= nil;

    if v20.fades then
        local v34 = range(p19, "Transparency_Start");
        local v35 = range(p19, "Transparency_End");
        v20.fadeStart = v34;
        v20.fadeEnd = v35;
    end;

    local sync = v20.sync;

    if not sync then
        local rotSpeed = v20.rotSpeed;
        local v36;

        if rotSpeed.Min == 0 then
            v36 = rotSpeed.Max == 0;
        else
            v36 = false;
        end;

        sync = not v36;

        if not sync then
            local velocity = v20.velocity;
            local v37;

            if velocity.Min == 0 then
                v37 = velocity.Max == 0;
            else
                v37 = false;
            end;

            sync = not v37 or v20.acceleration ~= Vector3.new(0, 0, 0);
        end;
    end;

    v20.moving = sync;

    return v20;
end;

function u1.Duration(p38) -- Line: 72
    -- upvalues: range (copy), number (copy)
    local v39 = range(p38, "Lifetime");
    local v40 = math.max(0, number(p38, "EmitDuration")) + math.max(0.01, v39.Max);

    return math.clamp(v40, 0.01, 600);
end;

function u1.Template(p41) -- Line: 77
    local v42 = p41:FindFirstChildOfClass("Part");

    if v42 then
        return v42;
    end;

    for _, child in p41:GetChildren() do
        if child:IsA("BasePart") then
            return child;
        end;
    end;

    return p41:FindFirstChildOfClass("Model");
end;

local function scatter(p43, p44) -- Line: 87
    local math_rad_ret = math.rad(p44);
    local v45 = p43:NextNumber(math.cos(math_rad_ret), 1);
    local math_max_ret = math.max(0, 1 - v45 * v45);
    local math_sqrt_ret = math.sqrt(math_max_ret);
    local v46 = p43:NextNumber(0, 6.283185307179586);
    local v47 = math_sqrt_ret * math.cos(v46);
    local v48 = math_sqrt_ret * math.sin(v46);

    return Vector3.new(v47, v48, -v45);
end;

local function drawsIt(p49) -- Line: 95
    return p49:IsA("DataModelMesh") or (p49:IsA("Decal") or p49:IsA("SurfaceAppearance"));
end;

local function quiet(p50) -- Line: 98
    p50.Anchored = true;
    p50.CanCollide = false;
    p50.CanTouch = false;
    p50.CanQuery = false;
    p50.CastShadow = false;
    p50.Massless = true;
    p50.Locked = true;
    p50.LocalTransparencyModifier = 0;
end;

local function prototype(p51) -- Line: 102
    local Archivable = p51.Archivable;

    if not Archivable then
        p51.Archivable = true;
    end;

    local v52 = p51:Clone();

    if not Archivable then
        p51.Archivable = false;
    end;

    assert(v52, "Mesh Trail needs an Archivable Template");

    for _, descendant in v52:GetDescendants() do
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

    if v52:IsA("BasePart") then
        v52.Anchored = true;
        v52.CanCollide = false;
        v52.CanTouch = false;
        v52.CanQuery = false;
        v52.CastShadow = false;
        v52.Massless = true;
        v52.Locked = true;
        v52.LocalTransparencyModifier = 0;
    end;

    v52.Name = "Copy";

    for _, v in v52:GetTags() do
        v52:RemoveTag(v);
    end;

    for i in v52:GetAttributes() do
        v52:SetAttribute(i, nil);
    end;

    return v52;
end;

local function lookOf(p53) -- Line: 119
    local v54 = p53:FindFirstChildWhichIsA("SpecialMesh");
    local v55 = nil;

    for _, child in p53:GetChildren() do
        if child:IsA("Decal") then
            v55 = v55 or {};
            table.insert(v55, child);
        end;
    end;

    local v56 = {
        part = p53
    };
    local v57;

    if v54 and (v54.MeshType == Enum.MeshType.FileMesh and v54) then
        v57 = v54;
    else
        v57 = nil;
    end;

    v56.mesh = v57;

    if v54 then
        v54 = v54.Scale;
    end;

    v56.meshScale = v54;
    v56.decals = v55;
    v56.size = p53.Size;
    v56.transparency = p53.Transparency;
    v56.color = p53.Color;

    return v56;
end;

local function newCopy(p58) -- Line: 129
    -- upvalues: lookOf (copy)
    local v59 = p58.prototype:Clone();
    v59.Archivable = false;
    v59.Parent = p58.model;
    local v60 = {
        object = v59,
        parts = {},
        generation = p58.generation
    };

    if v59:IsA("Model") then
        local Scale = v59:GetScale();
        v60.model = v59;
        v60.baseScale = Scale;

        for _, descendant in v59:GetDescendants() do
            if descendant:IsA("BasePart") then
                local parts = v60.parts;
                local v61 = lookOf(descendant);
                table.insert(parts, v61);
            end;
        end;

        return v60;
    end;

    v60.part = v59;
    local parts = v60.parts;
    local v62 = lookOf(v59);
    table.insert(parts, v62);

    return v60;
end;

local function placeCopy(p63, p64) -- Line: 146
    if p63.model then
        p63.model:PivotTo(p64);

        return;
    end;

    p63.part.CFrame = p64;
end;

local function retire(p65, p66) -- Line: 150
    -- upvalues: CFrame_new_ret (copy)
    if p66.generation ~= p65.generation or #p65.free >= p65.config.max then
        p66.object:Destroy();

        return;
    end;

    local v67 = CFrame_new_ret;

    if p66.model then
        p66.model:PivotTo(v67);
    else
        p66.part.CFrame = v67;
    end;

    for _, v in p66.parts do
        v.part.Transparency = 1;
    end;

    table.insert(p65.free, p66);
end;

local function flush(p68) -- Line: 158
    for _, v in p68.free do
        v.object:Destroy();
    end;

    table.clear(p68.free);
end;

local function frameOf(p69, p70, p71) -- Line: 163
    -- upvalues: EffectMath (copy)
    local v72;

    if p69.config.sync then
        v72 = EffectMath.Frame(p70.source) * p71.base;
    else
        v72 = p71.base;
    end;

    if p71.roll ~= 0 or p71.spin ~= 0 then
        v72 = v72 * CFrame.Angles(0, 0, p71.roll + p71.spin * p71.age);
    end;

    return v72 + p71.drift;
end;

local function draw(p73, p74, p75, p76) -- Line: 169
    -- upvalues: EffectMath (copy)
    local config = p73.config;

    if config.scaleOver or (p75.scale0 ~= p75.scale1 or p76 == 0) then
        local v77;

        if config.scaleOver then
            v77 = EffectMath.Sample(config.scaleOver, p76, 1);
        else
            v77 = p75.scale0 + (p75.scale1 - p75.scale0) * EffectMath.Ease(config.scaleCurve, p76, p74.source, "Scale", EffectMath.OUT_CUBIC);
        end;

        if p75.model then
            local model = p75.model;
            local v78 = p75.baseScale * math.abs(v77);
            model:ScaleTo((math.max(0.001, v78)));
        else
            local v79 = p75.parts[1];
            v79.part.Size = EffectMath.Size(v79.size * v77);

            if v79.mesh then
                v79.mesh.Scale = v79.meshScale * v77;
            end;
        end;
    end;

    local v80 = nil;

    if config.fadeOver then
        v80 = EffectMath.Sample(config.fadeOver, p76, 0);
    elseif p75.fade0 then
        if p75.fade0 == p75.fade1 then
            v80 = p75.fade0;
        else
            v80 = p75.fade0 + (p75.fade1 - p75.fade0) * EffectMath.Ease(config.fadeCurve, p76, p74.source, "Transparency");
        end;
    end;

    local v81;

    if config.color then
        v81 = EffectMath.ColorAt(config.color, p76) or nil;
    else
        v81 = nil;
    end;

    for _, v in p75.parts do
        local v82;

        if v80 then
            v82 = v80;
        elseif p76 == 0 then
            v82 = v.transparency or nil;
        else
            v82 = nil;
        end;

        local v83;

        if v82 then
            v.part.Transparency = v82;
            v83 = v;

            for _, v2 in v.decals or {} do
                v2.Transparency = v82;
            end;
        else
            v83 = v;
        end;

        if v81 then
            v83.part.Color = v81;
        elseif p76 == 0 then
            v83.part.Color = v83.color;
        end;
    end;
end;

local function drop(p84, p85, p86) -- Line: 198
    -- upvalues: retire (copy), newCopy (copy), pick (copy), scatter (copy), EffectMath (copy), frameOf (copy), draw (copy)
    local config = p84.config;
    local live = p84.live;
    local random = p84.random;

    for i = 1, config.count do
        if #live >= config.max then
            retire(p84, table.remove(live, 1));
        end;

        local v87 = table.remove(p84.free) or newCopy(p84);
        local math_max_ret = math.max(0.01, pick(config.lifetime, random));
        v87.age = 0;
        v87.life = math_max_ret;
        local scaleStart = config.scaleStart;
        local v88;

        if scaleStart.Min == scaleStart.Max then
            v88 = scaleStart.Min;
        else
            v88 = random:NextNumber(scaleStart.Min, scaleStart.Max);
        end;

        local scaleEnd = config.scaleEnd;
        local v89;

        if scaleEnd.Min == scaleEnd.Max then
            v89 = scaleEnd.Min;
        else
            v89 = random:NextNumber(scaleEnd.Min, scaleEnd.Max);
        end;

        v87.scale0 = v88;
        v87.scale1 = v89;

        if config.fades then
            local fadeStart = config.fadeStart;
            local v90;

            if fadeStart.Min == fadeStart.Max then
                v90 = fadeStart.Min;
            else
                v90 = random:NextNumber(fadeStart.Min, fadeStart.Max);
            end;

            local fadeEnd = config.fadeEnd;
            local v91;

            if fadeEnd.Min == fadeEnd.Max then
                v91 = fadeEnd.Min;
            else
                v91 = random:NextNumber(fadeEnd.Min, fadeEnd.Max);
            end;

            v87.fade0 = v90;
            v87.fade1 = v91;
        else
            v87.fade0 = nil;
            v87.fade1 = nil;
        end;

        local rotation = config.rotation;
        local v92;

        if rotation.Min == rotation.Max then
            v92 = rotation.Min;
        else
            v92 = random:NextNumber(rotation.Min, rotation.Max);
        end;

        local math_rad_ret = math.rad(v92);
        local rotSpeed = config.rotSpeed;
        local v93;

        if rotSpeed.Min == rotSpeed.Max then
            v93 = rotSpeed.Min;
        else
            v93 = random:NextNumber(rotSpeed.Min, rotSpeed.Max);
        end;

        local math_rad_ret2 = math.rad(v93);
        v87.roll = math_rad_ret;
        v87.spin = math_rad_ret2;
        local velocity = config.velocity;
        local v94;

        if velocity.Min == velocity.Max then
            v94 = velocity.Min;
        else
            v94 = random:NextNumber(velocity.Min, velocity.Max);
        end;

        v87.velocity = v94 == 0 and Vector3.new(0, 0, 0) or p86:VectorToWorldSpace((scatter(random, config.spreadAngle))) * v94;
        v87.drift = Vector3.new(0, 0, 0);
        local spread = config.spread;
        local v95 = p86 * p84.offset;

        if spread ~= Vector3.new(0, 0, 0) then
            v95 = v95 * CFrame.new(random:NextNumber(-math.abs(spread.X), (math.abs(spread.X))), random:NextNumber(-math.abs(spread.Y), (math.abs(spread.Y))), random:NextNumber(-math.abs(spread.Z), (math.abs(spread.Z))));
        end;

        if config.sync then
            v95 = EffectMath.Frame(p85.source):ToObjectSpace(v95);
        end;

        v87.base = v95;
        v87.moves = config.moving;
        local v96 = frameOf(p84, p85, v87);

        if v87.model then
            v87.model:PivotTo(v96);
        else
            v87.part.CFrame = v96;
        end;

        draw(p84, p85, v87, 0);
        table.insert(live, v87);
        local _ = i;
    end;
end;

local function emitting(p97, p98) -- Line: 225
    if p97.stopEmission or not p97.source.Parent then
        return false;
    end;

    return p97.continuous and true or (not p98.started or p98.clock < p98.config.window);
end;

local function emit(p99, p100, p101, p102) -- Line: 231
    -- upvalues: drop (copy)
    local config = p99.config;
    local last = p99.last;

    if p99.started then
        if config.spacing > 0 then
            local Magnitude = (p101.Position - last.Position).Magnitude;
            p99.travel = p99.travel + Magnitude;
            local v103 = 0;

            while p99.travel >= config.spacing and v103 < 256 do
                p99.travel = p99.travel - config.spacing;
                drop(p99, p100, last:Lerp(p101, (math.clamp(Magnitude <= 1e-6 and 1 or 1 - p99.travel / Magnitude, 0, 1))));
                v103 = v103 + 1;
            end;

            if v103 >= 256 then
                p99.travel = 0;

                return;
            end;
        elseif config.rate > 0 then
            local v104 = 0;

            while p99.clock >= p99.due and v104 < 256 do
                drop(p99, p100, last:Lerp(p101, (math.clamp(p102 <= 0 and 1 or 1 - (p99.clock - p99.due) / p102, 0, 1))));
                p99.due = p99.due + 1 / config.rate;
                v104 = v104 + 1;
            end;
        end;

        return;
    end;

    p99.started = true;
    p99.travel = 0;
    p99.due = p99.clock + (config.rate <= 0 and (1 / 0) or 1 / config.rate);
    drop(p99, p100, p101);
end;

local function refresh(p105, p106) -- Line: 260
    -- upvalues: settings (copy), EffectMath (copy), prototype (copy), Highlight (copy)
    local source = p106.source;
    local template = p106.template;
    p105.config = settings(source);
    p105.generation = p105.generation + 1;
    p105.offset = EffectMath.Frame(source):ToObjectSpace(EffectMath.Frame(template));

    if p105.prototype then
        p105.prototype:Destroy();
    end;

    p105.prototype = prototype(template);

    for _, v in p105.free do
        v.object:Destroy();
    end;

    table.clear(p105.free);

    if p105.highlight then
        p105.highlight:Destroy();
    end;

    p105.highlight = Highlight.Add(p105.model, p105.config.highlight, template);
end;

function u1.Create(p107) -- Line: 274
    -- upvalues: u1 (copy), refresh (copy)
    local v108 = u1.Template(p107.source);
    assert(v108, "Mesh Trail needs a Part to copy");
    p107.template = v108;
    p107.copyRoot = v108;
    p107.managed = true;
    local Model = Instance.new("Model");
    Model.Name = "MeshTrail";
    Model.Archivable = false;
    local v109 = {
        clock = 0,
        generation = 0,
        model = Model,
        live = {},
        free = {},
        parts = {},
        frames = {},
        random = Random.new(math.floor(p107.seed * 1000000) + 7)
    };
    p107.holder = Model;
    p107.meshTrail = v109;
    refresh(v109, p107);
    Model.Parent = p107.folder;
end;

function u1.Update(p110, p111, p112) -- Line: 287
    -- upvalues: refresh (copy), EffectMath (copy), emit (copy), retire (copy), draw (copy), frameOf (copy), FireCFrameChanged (copy)
    local meshTrail = p110.meshTrail;

    if not meshTrail then
        return;
    end;

    if p112 then
        refresh(meshTrail, p110);
    end;

    meshTrail.clock = meshTrail.clock + p111;
    local v113 = EffectMath.Frame(p110.source);
    meshTrail.last = meshTrail.last or v113;
    local v114;

    if p110.stopEmission or not p110.source.Parent then
        v114 = false;
    else
        v114 = p110.continuous and true or (not meshTrail.started or meshTrail.clock < meshTrail.config.window);
    end;

    if v114 then
        emit(meshTrail, p110, v113, p111);
    end;

    meshTrail.last = v113;
    local config = meshTrail.config;
    local live = meshTrail.live;
    local parts = meshTrail.parts;
    local frames = meshTrail.frames;
    local v115 = 0;

    for i = #live, 1, -1 do
        local v116 = live[i];
        v116.age = v116.age + p111;
        local v117 = v116.age / v116.life;
        local v118;

        if v117 >= 1 then
            table.remove(live, i);
            retire(meshTrail, v116);
            v118 = i;
        else
            draw(meshTrail, p110, v116, v117);

            if v116.moves then
                if v116.velocity ~= Vector3.new(0, 0, 0) or config.acceleration ~= Vector3.new(0, 0, 0) then
                    v116.velocity = v116.velocity + config.acceleration * p111;

                    if config.drag > 0 then
                        v116.velocity = v116.velocity * math.exp(-config.drag * p111);
                    end;

                    v116.drift = v116.drift + v116.velocity * p111;
                end;

                if v116.model then
                    v116.model:PivotTo((frameOf(meshTrail, p110, v116)));
                    v118 = i;
                else
                    v115 = v115 + 1;
                    local part = v116.part;
                    local v119 = frameOf(meshTrail, p110, v116);
                    parts[v115] = part;
                    frames[v115] = v119;
                    v118 = i;
                end;
            else
                v118 = i;
            end;
        end;
    end;

    if v115 > 0 then
        if not pcall(workspace.BulkMoveTo, workspace, parts, frames, FireCFrameChanged) then
            for i = 1, v115 do
                local v120 = parts[i];
                local v121;

                if v120.Parent then
                    v120.CFrame = frames[i];
                    v121 = i;
                else
                    v121 = i;
                end;
            end;
        end;

        table.clear(parts);
        table.clear(frames);
    end;

    p110.ready = not v114 and #live == 0;
end;

function u1.Remove(p122) -- Line: 327
    local meshTrail = p122.meshTrail;

    if not meshTrail then
        return;
    end;

    p122.meshTrail = nil;

    if meshTrail.prototype then
        meshTrail.prototype:Destroy();
    end;

    table.clear(meshTrail.live);
    table.clear(meshTrail.free);
end;

return u1;