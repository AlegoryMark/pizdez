-- ModuleScript: EffectLightning
-- Path: ReplicatedStorage/Resources/VoidEmitter/EffectLightning

-- Decompiled with Potassium's decompiler.

game:GetService("CollectionService");
local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local EffectPath = require(script.Parent.EffectPath);
local LiveSource = require(script.Parent.Runtime.LiveSource);
local PartCache = require(script.Parent.Runtime.PartCache);
local Driven = require(script.Parent.Runtime.Driven);
local RayFilter = require(script.Parent.Runtime.RayFilter);
local u1 = {
    Kit = nil
};
local NumberRange_new_ret = NumberRange.new(1, 1);
local NumberRange_new_ret2 = NumberRange.new(0.5, 1);
local u2 = {
    None = true,
    Retract = true,
    Scale = true
};
local u3 = {
    None = true,
    All = true,
    Head = true,
    Tail = true
};
local u4 = {
    [Enum.PartType.Ball] = "Ball",
    [Enum.PartType.Cylinder] = "Cylinder"
};

local function attr(p5, p6, p7) -- Line: 20
    -- upvalues: Get (copy)
    local v8 = Get(p5, p6);

    if v8 == nil then
        return p7;
    end;

    return v8;
end;

local function choice(p9, p10, p11, p12) -- Line: 25
    -- upvalues: Get (copy)
    local v13 = Get(p9, p10);

    if typeof(v13) == "EnumItem" then
        v13 = v13.Name;
    end;

    if p12[v13] then
        p11 = v13 or p11;
    end;

    return p11;
end;

local function ramping(p14, p15) -- Line: 31
    -- upvalues: EffectMath (copy)
    if p14.stream and p14.stream.ramping ~= nil then
        return p14.stream.ramping == true;
    end;

    local v16;

    if EffectMath.Number(p15, "Speed_Start", 1) == EffectMath.Number(p15, "Speed_End", 1) then
        v16 = false;
    else
        v16 = (p14.elapsed or 0) < EffectMath.Number(p15, "Speed_Duration", 0.1);
    end;

    return v16;
end;

local function waited(p17) -- Line: 37
    local v18;

    if p17.kind == "Randomizer" then
        v18 = false;
    else
        local v19;

        if p17.kind == "Native" then
            v19 = p17.source:IsA("Trail");
        else
            v19 = false;
        end;

        v18 = not v19;
    end;

    return v18;
end;

local function playing(p20) -- Line: 40
    -- upvalues: u1 (copy)
    local LiveChildren = u1.Kit.LiveChildren;

    if LiveChildren and not LiveChildren(p20) then
        return false;
    end;

    for _, v in p20.env.records do
        if v.parentRecord == p20 and not v.dead then
            local v21;

            if v.kind == "Randomizer" then
                v21 = false;
            else
                local v22;

                if v.kind == "Native" then
                    v22 = v.source:IsA("Trail");
                else
                    v22 = false;
                end;

                v21 = not v22;
            end;

            if v21 then
                return true;
            end;
        end;
    end;

    for _, v in p20.env.schedules do
        if v.parentRecord == p20 and not v.dead then
            return true;
        end;
    end;

    return false;
end;

local function templateOf(p23) -- Line: 53
    local v24 = p23:FindFirstChildOfClass("Part");

    if v24 then
        return v24;
    end;

    for _, child in p23:GetChildren() do
        if child:IsA("BasePart") and (child.Name ~= "HitVFX" and child.Name ~= "End") then
            return child;
        end;
    end;

    return nil;
end;

local function drawDuration(p25, p26) -- Line: 62
    -- upvalues: Get (copy), EffectMath (copy)
    local v27 = Get(p25, "Duration");

    if typeof(v27) ~= "NumberRange" and typeof(v27) ~= "number" then
        v27 = Get(p25, "EffectDuration");
    end;

    if typeof(v27) == "number" then
        return math.max(0, EffectMath.Finite(v27, 1));
    end;

    return typeof(v27) ~= "NumberRange" and 1 or math.max(0, p26:NextNumber(v27.Min, v27.Max));
end;

local function over(p28, p29, p30, p31, p32) -- Line: 70
    -- upvalues: EffectMath (copy)
    local v33 = EffectMath.Number(p28, p29 .. "_Start", p30);
    local v34 = EffectMath.Number(p28, p29 .. "_End", p31);

    if v33 == v34 then
        return v33;
    end;

    return EffectMath.Lerp(v33, v34, EffectMath.Curve(p28, p29, p32, EffectMath.OUT_CUBIC));
end;

local function hitVFXTail(p35) -- Line: 76
    -- upvalues: Get (copy), EffectMath (copy)
    local HitVFX = p35:FindFirstChild("HitVFX");

    if HitVFX and HitVFX:IsA("BasePart") then
        local v36 = Get(p35, "HitVFXEnabled");

        if (v36 == nil and true or v36) ~= false then
            local math_max_ret = math.max(0, EffectMath.Number(p35, "HitVFXDuration", 0.75));

            for _, descendant in HitVFX:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    local v37 = EffectMath.Number(descendant, "EmitDelay", 0) + EffectMath.Number(descendant, "EmitDuration", 0) + descendant.Lifetime.Max;
                    math_max_ret = math.max(math_max_ret, v37);
                end;
            end;

            return math_max_ret;
        end;
    end;

    return 0;
end;

function u1.Duration(p38) -- Line: 86
    -- upvalues: Get (copy), EffectMath (copy), u2 (copy), hitVFXTail (copy)
    local v39 = Get(p38, "Duration");

    if typeof(v39) ~= "NumberRange" and typeof(v39) ~= "number" then
        v39 = Get(p38, "EffectDuration");
    end;

    local v40 = typeof(v39) == "number" and v39 and v39 or (typeof(v39) == "NumberRange" and v39.Max or 1);
    local v41 = Get(p38, "ProjectileEnabled");

    if v41 == nil then
        v41 = false;
    end;

    local v42;

    if v41 == true then
        local v43 = Get(p38, "ProjectileLifetime");
        v42 = v40 + (typeof(v43) == "NumberRange" and v43.Max or (typeof(v43) == "number" and v43 and v43 or 1));
    else
        v42 = v40 + math.max(0, EffectMath.Number(p38, "DestroyDelay", 0));
    end;

    local v44 = Get(p38, "Dissipate_Mode");

    if typeof(v44) == "EnumItem" then
        v44 = v44.Name;
    end;

    local v45 = (u2[v44] and v44 and v44 or "None") ~= "None" and EffectMath.Number(p38, "Dissipate_Duration", 0.5) or EffectMath.Number(p38, "Fade_Out_Duration", 0);
    local v46 = v42 + math.max(0, v45);

    return math.max(0.01, v46) + hitVFXTail(p38);
end;

local function across(p47) -- Line: 102
    local v48 = p47:Cross(Vector3.new(0, 1, 0));

    if v48.Magnitude < 0.001 then
        v48 = p47:Cross(Vector3.new(0, 0, 1));
    end;

    local Unit = v48.Unit;

    return Unit, p47:Cross(Unit).Unit;
end;

local function jag(p49, p50, p51, p52) -- Line: 109
    local v53 = p49.random:NextNumber(p49.jag.Min, p49.jag.Max) * p49.jagScale * p50;
    local math_min_ret = math.min(v53, p50 * 0.8);
    local v54 = p49.random:NextNumber(0, 6.283185307179586);

    return (p51 * math.cos(v54) + p52 * math.sin(v54)) * math_min_ret;
end;

local function changed(p55, p56, p57) -- Line: 116
    local Points = p55.Curve.Points;
    local Points2 = p56.Curve.Points;

    if #Points ~= #Points2 then
        return true;
    end;

    for i = 1, p57 and #Points2 - 2 or #Points2 do
        local v58 = Points[i];

        if (Points2[i] - v58).Magnitude > 0.01 + v58.Magnitude * 1e-6 then
            return true;
        end;

        local _ = i;
    end;

    return false;
end;

local function onPath(p59) -- Line: 126
    -- upvalues: jag (copy)
    local Curve = p59.path.Curve;
    local count = p59.count;
    local v60 = { Curve:At(0) };
    local v61 = v60[1];

    for i = 1, count - 1 do
        local v62 = i / count;
        local v63 = Curve:At(v62);
        local v64 = Curve:At((math.min(v62 + 0.01, 1))) - v63;
        local v65 = v64.Magnitude > 0.001 and v64.Unit or Vector3.new(0, 1, 0);
        local v66 = v65:Cross(Vector3.new(0, 1, 0));

        if v66.Magnitude < 0.001 then
            v66 = v65:Cross(Vector3.new(0, 0, 1));
        end;

        local Unit = v66.Unit;
        local Unit2 = v65:Cross(Unit).Unit;
        v61 = v63 + jag(p59, (v63 - v61).Magnitude, Unit, Unit2);
        v60[i + 1] = v61;
        local _ = i;
    end;

    v60[count + 1] = Curve:At(1);

    return v60;
end;

local function blended(p67, p68) -- Line: 143
    local fly = p67.fly;
    local v69 = (fly.distance - (1 - p68) * fly.length) / math.max(1e-6, fly.buffer);
    local math_clamp_ret = math.clamp(v69, 0, 1);
    local v70 = fly.distance / math.max(1e-6, fly.length);
    local v71 = math.min(v70, 1) * fly.span;

    return p67.path.Curve:At((math.min(1, fly.from + p68 * fly.span + v71))):Lerp(fly.tail:Lerp(fly.head, p68), math_clamp_ret);
end;

local function inFlight(p72, p73) -- Line: 152
    -- upvalues: jag (copy), blended (copy)
    local fly = p72.fly;
    local count = p72.count;
    local direction = fly.direction;
    local v74 = direction:Cross(Vector3.new(0, 1, 0));

    if v74.Magnitude < 0.001 then
        v74 = direction:Cross(Vector3.new(0, 0, 1));
    end;

    local Unit = v74.Unit;
    local Unit2 = direction:Cross(Unit).Unit;
    local v75 = {};

    if fly.distance < fly.length + fly.buffer then
        if p73 or not fly.offsets then
            fly.offsets = {};
            local v76 = (fly.head - fly.tail).Magnitude / count;

            for i = 0, count do
                fly.offsets[i + 1] = i > 0 and i < count and (jag(p72, v76, Unit, Unit2) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                local _ = i;
            end;
        end;

        for i = 0, count do
            v75[i + 1] = blended(p72, i / count) + fly.offsets[i + 1];
            local _ = i;
        end;

        return v75;
    end;

    local v77 = fly.length / count;

    for i = 0, count do
        local v78 = fly.tail:Lerp(fly.head, i / count);

        if i > 0 and i < count then
            v78 = v78 + jag(p72, v77, Unit, Unit2);
        end;

        v75[i + 1] = v78;
        local _ = i;
    end;

    fly.offsets = nil;

    return v75;
end;

local function hitboxParams(u79, p80) -- Line: 178
    -- upvalues: RayFilter (copy), Get (copy)
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.MaxParts = 1;
    OverlapParams_new_ret.FilterType = RayFilter.Type(u79, "Hitbox");
    pcall(function() -- Line: 182
        -- upvalues: OverlapParams_new_ret (copy), u79 (copy), Get (ref)
        local v81 = Get(u79, "HitboxCollisionGroup");
        OverlapParams_new_ret.CollisionGroup = v81 == nil and "Default" or v81;
    end);
    local v82 = Get(u79, "HitboxIgnoreCanCollide");

    if v82 == nil then
        v82 = false;
    end;

    OverlapParams_new_ret.RespectCanCollide = not v82;
    local Points = u79:FindFirstChild("Points");

    if Points then
        Points = Points:FindFirstAncestorOfClass("Part");
    end;

    OverlapParams_new_ret.FilterDescendantsInstances = RayFilter.List(u79, "Hitbox", { workspace.Terrain, p80, Points });

    return OverlapParams_new_ret;
end;

local function rayParams(u83, p84) -- Line: 190
    -- upvalues: RayFilter (copy), Get (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = RayFilter.Type(u83, "Hitbox");
    local v85 = { u83, p84, (u83:FindFirstAncestorWhichIsA("BasePart")) };
    RaycastParams_new_ret.FilterDescendantsInstances = RayFilter.List(u83, "Hitbox", v85);
    RaycastParams_new_ret.IgnoreWater = true;
    local v86 = Get(u83, "HitboxIgnoreCanCollide");

    if v86 == nil then
        v86 = false;
    end;

    RaycastParams_new_ret.RespectCanCollide = not v86;
    pcall(function() -- Line: 197
        -- upvalues: RaycastParams_new_ret (copy), u83 (copy), Get (ref)
        local v87 = Get(u83, "HitboxCollisionGroup");
        RaycastParams_new_ret.CollisionGroup = v87 == nil and "Default" or v87;
    end);

    return RaycastParams_new_ret;
end;

local function shift(p88) -- Line: 201
    -- upvalues: Get (copy), EffectMath (copy)
    local v89 = Get(p88.source, "SyncPosition");

    if v89 == nil then
        v89 = false;
    end;

    if v89 == true and (p88.path.Parent and p88.path.Parent.Parent) then
        return EffectMath.Origin(p88.path.Parent) * p88.path.Origin:Inverse();
    end;

    return nil;
end;

local function draw(p90, p91, p92, p93) -- Line: 206
    -- upvalues: shift (copy), Get (copy), EffectMath (copy), PartCache (copy)
    local source = p90.source;
    local points = p90.points;
    local count = p90.count;
    local v94 = shift(p90);
    local v95 = Get(source, "Raycast");

    if v95 == nil then
        v95 = false;
    end;

    local v96 = v95 == true;
    local v97 = false;
    local v98 = nil;
    local v99 = EffectMath.Number(source, "Fade_In_Duration", 0);
    local v100 = v99 > 0 and (math.clamp(p90.age / v99, 0, 1) or 1) or 1;
    local v101 = EffectMath.Number(source, "Fade_Out_Duration", 0);
    local v102 = Get(source, "IndependentSegments");

    if v102 == nil then
        v102 = false;
    end;

    local v103 = v102 == true;
    local rayCache = p90.rayCache;

    if v96 and not rayCache then
        rayCache = {};
        p90.rayCache = rayCache;
    end;

    p90.head = p91;

    for i = 1, count do
        local v104 = p90.segments[i];
        local v105 = p90.states[i];
        local v106 = (i - 1) / count;
        local v107 = i / count;
        local v108;

        if v107 <= p92 or (p91 <= v106 or v97) then
            PartCache.SetTransparency(v104, 1);
            v105.born = nil;
            v108 = i;
        else
            if not v105.born then
                local width = p90.width;
                local transparency = p90.transparency;
                v105.born = true;
                v105.width = width;
                v105.transparency = transparency;
            end;

            PartCache.SetColor(v104, p90.color);
            local v109 = v103 and v105.transparency or p90.transparency;

            if v100 < 1 then
                v109 = EffectMath.Lerp(EffectMath.Number(source, "Fade_In_Start", 1), v109, EffectMath.Curve(source, "Fade_In", v100, EffectMath.OUT_CUBIC));
            elseif p90.phase == "fade" and v101 > 0 then
                v109 = EffectMath.Lerp(v109, EffectMath.Number(source, "Fade_Out_End", 1), EffectMath.Curve(source, "Fade_Out", math.clamp(p90.phaseAge / v101, 0, 1), EffectMath.OUT_CUBIC));
            end;

            local v110 = v103 and v105.width or p90.width;

            if p93 then
                v110 = v110 * (p90.width > 0 and (p93 / p90.width or 0) or 0);
            end;

            local v111 = points[i];
            local v112 = points[i + 1];
            local v113;

            if v111 and v112 then
                local v114;

                if v106 < p92 then
                    v114 = v111:Lerp(v112, (p92 - v106) / (v107 - v106)) or v111;
                else
                    v114 = v111;
                end;

                if p91 < v107 then
                    v112 = v111:Lerp(v112, (p91 - v106) / (v107 - v106)) or v112;
                end;

                if v94 then
                    v114 = v94 * v114;
                    v112 = v94 * v112;
                end;

                if v96 and (v112 - v114).Magnitude > 0.00001 then
                    local v115 = rayCache[i];

                    if v115 and (v115.From == v114 and v115.To == v112) then
                        v113 = v115.Hit;
                    else
                        v113 = workspace:Raycast(v114, v112 - v114, p90.rayParams);
                        rayCache[i] = {
                            From = v114,
                            To = v112,
                            Hit = v113
                        };
                    end;

                    if v113 then
                        v112 = v113.Position;
                        v97 = true;
                    else
                        v113 = v98;
                    end;
                else
                    v113 = v98;
                end;

                local Magnitude = (v112 - v114).Magnitude;

                if Magnitude > 0.001 then
                    PartCache.SetSize(v104, (Vector3.new(v110, v110, Magnitude)));
                    p90.mover:Place(v104, CFrame.lookAt((v114 + v112) / 2, v112));
                end;

                p90.tip = v112;
            else
                v113 = v98;
            end;

            PartCache.SetTransparency(v104, v109);
            v98 = v113;
            v108 = i;
        end;
    end;

    p90.mover:Flush();

    if p90.fill then
        p90.fill.FillColor = EffectMath.ColorAt(Get(source, "Fill_Color"), EffectMath.Ease(Get(source, "Fill_Color_Curve"), p90.fillColorAlpha, source, "Fill_Color"));
        p90.fill.FillTransparency = p90.fillTransparency;
        local fill = p90.fill;
        local v116 = Get(source, "Fill_DepthMode");
        fill.DepthMode = (v116 == nil and "Occluded" or v116) == "AlwaysOnTop" and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded;
    end;

    if p90.headNest then
        local segments = p90.segments;
        local math_ceil_ret = math.ceil(p91 * count);
        local v117 = segments[math.clamp(math_ceil_ret, 1, count)];

        if p90.headNest.segment ~= v117 then
            for _, v in p90.headNest.children do
                if v.Parent then
                    v.Parent = v117;
                end;
            end;

            p90.headNest.segment = v117;
        end;
    end;

    return v98;
end;

local function headHit(p118) -- Line: 282
    if not p118.hitbox then
        return false;
    end;

    local segments = p118.segments;
    local math_ceil_ret = math.ceil((p118.head or 0) * p118.count);
    local v119 = segments[math.clamp(math_ceil_ret, 1, p118.count)];

    if not v119 or v119.Transparency >= 1 then
        return false;
    end;

    local success, result = pcall(workspace.GetPartsInPart, workspace, v119, p118.hitbox);

    if success then
        success = result[1] ~= nil;
    end;

    return success;
end;

local function updateHitVFX(p120, p121, p122) -- Line: 291
    -- upvalues: u1 (copy), Get (copy), LiveSource (copy)
    local Kit = u1.Kit;
    local source = p120.source;

    if not source.Parent then
        return;
    end;

    local HitVFX = source:FindFirstChild("HitVFX");

    if not (HitVFX and HitVFX:IsA("BasePart")) then
        HitVFX = nil;
    end;

    local v123 = Get(source, "HitVFXEnabled");
    local v124 = v123 == nil and true or v123;

    if v124 then
        v124 = Get(source, "Raycast");

        if v124 == nil then
            v124 = false;
        end;

        if not v124 then
            v124 = Get(source, "RaycastTarget");

            if v124 == nil then
                v124 = false;
            end;
        end;
    end;

    if p120.hitVisual and not (v124 and (HitVFX and (HitVFX == p120.hitTemplate and (not p122 or p121)))) then
        Kit.Forget(p120.hitState and p120.hitState.map);
        p120.hitVisual:Destroy();
        p120.hitVisual = nil;
        p120.hitState = nil;
    end;

    if not (v124 and (HitVFX and p121)) then
        return;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(p121.Position, p121.Position + p121.Normal);

    if p120.hitVisual then
        if p122 then
            for i, v in p120.hitState.map do
                if i.Parent and v.Parent then
                    LiveSource.Copy(i, v);
                end;
            end;

            Kit.Place(p120.hitVisual, CFrame_lookAt_ret);
        end;

        return;
    end;

    local v125, v126 = Kit.Clone(HitVFX, p120.holder);
    Kit.Place(v125, CFrame_lookAt_ret);
    local realAge = p120.realAge;
    p120.hitVisual = v125;
    p120.hitTemplate = HitVFX;
    p120.hitAge = realAge;
    p120.hitState = {
        age = 0,
        continuous = false,
        source = HitVFX,
        map = v126,
        EmitNested = p120.EmitNested,
        copyRoot = HitVFX
    };
    Kit.Children(p120.hitState);
end;

local function nest(u127) -- Line: 315
    -- upvalues: u1 (copy), u3 (copy), Get (copy)
    local Kit = u1.Kit;
    local v128 = Get(u127.source, "NestedEffectMode");

    if typeof(v128) == "EnumItem" then
        v128 = v128.Name;
    end;

    local v129 = u3[v128] and v128 and v128 or "None";
    u127.nests = {};

    if v129 == "None" or not u127.template then
        return;
    end;

    local function attach(p130) -- Line: 320
        -- upvalues: Kit (copy), u127 (copy)
        local v131, v132 = Kit.Clone(u127.template, u127.folder);
        local EmitOnFinish = v131:FindFirstChild("EmitOnFinish");

        if EmitOnFinish then
            EmitOnFinish:Destroy();
        end;

        local Children = v131:GetChildren();

        for _, v in Children do
            v.Parent = p130;
        end;

        v131:Destroy();
        local v133 = {
            age = 0,
            continuous = false,
            source = u127.source,
            map = v132,
            EmitNested = u127.EmitNested,
            copyRoot = u127.template
        };
        Kit.Children(v133);
        local v134 = {
            map = v132,
            children = Children,
            state = v133,
            segment = p130
        };
        table.insert(u127.nests, v134);

        return v134;
    end;

    if v129 == "All" then
        for _, v in u127.segments do
            attach(v);
        end;

        return;
    end;

    if v129 == "Tail" then
        attach(u127.segments[1]);

        return;
    end;

    u127.headNest = attach(u127.segments[1]);
end;

local function dissipate(p135) -- Line: 343
    -- upvalues: u3 (copy), Get (copy), u2 (copy), EffectMath (copy)
    if p135.phase == "fade" or p135.phase == "done" then
        return;
    end;

    local source = p135.source;

    if not p135.stopped then
        p135.stopped = true;
        local v136 = Get(source, "NestedEffectMode");

        if typeof(v136) == "EnumItem" then
            v136 = v136.Name;
        end;

        if (u3[v136] and v136 and v136 or "None") == "None" or ((p135.groupIndex or 1) ~= 1 or not (p135.EmitFinish and p135.template)) then
            p135.finishPlayed = true;
        else
            p135.EmitFinish(p135.template.CFrame, p135.template.Size);
        end;
    end;

    local v137 = Get(source, "Dissipate_Mode");

    if typeof(v137) == "EnumItem" then
        v137 = v137.Name;
    end;

    local v138 = u2[v137] and v137 and v137 or "None";
    local v139 = v138 ~= "None" and EffectMath.Number(source, "Dissipate_Duration", 0.5) or EffectMath.Number(source, "Fade_Out_Duration", 0);
    local math_max_ret = math.max(0, v139);
    p135.fadeMode = v138;
    p135.fadeTime = math_max_ret;
    local v140 = p135.head or 1;
    local math_max_ret2 = math.max(0, (p135.head or 1) - p135.length);
    local width = p135.width;
    p135.fadeHead = v140;
    p135.fadeTail = math_max_ret2;
    p135.fadeWidth = width;
    p135.phase = p135.fadeTime > 0 and "fade" or "done";
    p135.phaseAge = 0;
end;

local function arrived(p141) -- Line: 362
    -- upvalues: EffectMath (copy), dissipate (copy), Get (copy)
    local source = p141.source;

    if not p141.projectile then
        if EffectMath.Number(source, "DestroyDelay", 0) <= 0 then
            dissipate(p141);

            return;
        end;

        p141.phase = "hold";
        p141.phaseAge = 0;

        return;
    end;

    local v142 = p141.velocity.Magnitude > 0.001 and (p141.velocity.Unit or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1);
    local End = p141.path.End;
    local v143 = Get(source, "MatchEndDirection");

    if v143 == nil then
        v143 = false;
    end;

    if v143 == true and (End and End:IsA("Attachment")) then
        v142 = End.WorldCFrame.LookVector;
    end;

    local Curve = p141.path.Curve;
    local math_max_ret = math.max(0, 1 - p141.length);
    local v144 = Curve:At(1);
    local v145 = Curve:At(math_max_ret);
    local Magnitude = (v144 - v145).Magnitude;
    local v146 = {
        distance = 0,
        direction = v142,
        start = v144,
        head = v144,
        tail = v145,
        length = Magnitude,
        buffer = Magnitude * 0.3,
        from = math_max_ret,
        span = 1 - math_max_ret,
        offsets = {}
    };

    for i = 0, p141.count do
        v146.offsets[i + 1] = p141.points[i + 1] - Curve:At(math_max_ret + i / p141.count * v146.span);
        local _ = i;
    end;

    p141.fly = v146;
    p141.phase = "fly";
    p141.phaseAge = 0;
end;

local function advanceColour(p147, p148) -- Line: 381
    -- upvalues: EffectMath (copy), Get (copy)
    local source = p147.source;
    p147.colorAlpha = (p147.colorAlpha + p148 / math.max(1e-6, EffectMath.Number(source, "Color_Duration", 1))) % 1;
    p147.fillColorAlpha = (p147.fillColorAlpha + p148 / math.max(1e-6, EffectMath.Number(source, "Fill_Color_Duration", 1))) % 1;
    p147.color = EffectMath.ColorAt(Get(source, "Color"), EffectMath.Ease(Get(source, "Color_Curve"), p147.colorAlpha, source, "Color"));
end;

local function refresh(p149, p150, p151) -- Line: 388
    -- upvalues: EffectMath (copy)
    local v152 = EffectMath.Number(p149.source, "RefreshRate", 15);

    if v152 <= 0 then
        return false;
    end;

    p149.sinceRefresh = p149.sinceRefresh + p150;

    if p149.sinceRefresh < 1 / v152 then
        return false;
    end;

    p149.sinceRefresh = 0;
    p149.points = p151(p149);

    return true;
end;

function u1.Create(p153) -- Line: 399
    -- upvalues: u1 (copy), templateOf (copy), drawDuration (copy), Get (copy), EffectMath (copy), NumberRange_new_ret (copy), rayParams (copy), EffectPath (copy), hitboxParams (copy), NumberRange_new_ret2 (copy), u4 (copy), PartCache (copy), over (copy), onPath (copy), nest (copy)
    local source = p153.source;
    local _ = u1.Kit;
    p153.managed = true;
    p153.template = templateOf(source);
    p153.copyRoot = p153.template;
    p153.random = Random.new(math.floor(p153.seed * 1000000) + 3);
    p153.pathSeed = math.floor(p153.seed * 1000000) + 11;
    p153.motion = drawDuration(source, p153.random);
    local v154 = Get(source, "ProjectileEnabled");

    if v154 == nil then
        v154 = false;
    end;

    p153.projectile = v154 == true;
    p153.lifetime = p153.projectile and (math.max(0, EffectMath.Range(source, "ProjectileLifetime", NumberRange_new_ret, p153.random)) or 0) or 0;
    p153.rayParams = rayParams(source, p153.folder);
    p153.path = EffectPath.New(source, Random.new(p153.pathSeed), true);

    if Get(source, "RaycastTarget") == true then
        EffectPath.RaycastTarget(p153.path, source, Random.new(p153.pathSeed + 1), p153.rayParams);
    end;

    local v155 = Get(source, "HitboxEnabled");

    if v155 == nil then
        v155 = false;
    end;

    local v156;

    if v155 == true then
        v156 = hitboxParams(source, p153.path.Parent) or nil;
    else
        v156 = nil;
    end;

    p153.hitbox = v156;
    local v157 = Get(source, "Jaggedness");
    p153.jag = typeof(v157) == "NumberRange" and v157 and v157 or (typeof(v157) == "number" and NumberRange.new(v157) or NumberRange_new_ret2);
    p153.jagScale = EffectMath.Number(source, "OffsetScale", 1);
    local v158 = EffectMath.Number(source, "Segments", 8);
    local math_floor_ret = math.floor(v158);
    p153.count = math.clamp(math_floor_ret, 2, 1024);
    p153.holder = Instance.new("Model");
    p153.holder.Name = "VoidEmitterLightning";
    p153.holder.Parent = p153.folder;
    local v159 = p153.template and p153.template:IsA("Part") and (u4[p153.template.Shape] or "Block") or "Block";
    local v160 = PartCache.Mover();
    p153.segments = {};
    p153.states = {};
    p153.mover = v160;

    for i = 1, p153.count do
        local v161 = PartCache.Take(v159, p153.holder);

        if p153.template then
            local MaterialVariant = p153.template.MaterialVariant;
            local Reflectance = p153.template.Reflectance;
            local CastShadow = p153.template.CastShadow;
            v161.Material = p153.template.Material;
            v161.MaterialVariant = MaterialVariant;
            v161.Reflectance = Reflectance;
            v161.CastShadow = CastShadow;
        end;

        local states = p153.states;
        p153.segments[i] = v161;
        states[i] = {};
        local _ = i;
    end;

    if EffectMath.Number(source, "Fill_Transparency_Start", 1) < 1 or EffectMath.Number(source, "Fill_Transparency_End", 1) < 1 then
        p153.fill = Instance.new("Highlight");
        p153.fill.Name = "Fill";
        p153.fill.Adornee = p153.holder;
        p153.fill.OutlineTransparency = 1;
        p153.fill.Parent = p153.holder;
    end;

    p153.colorAlpha = 0;
    p153.fillColorAlpha = 0;
    p153.sinceRefresh = 0;
    p153.phase = "grow";
    p153.phaseAge = 0;
    p153.velocity = Vector3.new(0, 0, 0);
    p153.head = 0;
    local v162 = over(source, "Width", 2, 0.2, 0);
    local v163 = over(source, "Transparency", 0, 0, 0);
    local v164 = over(source, "Length", 1, 1, 0);
    p153.width = v162;
    p153.transparency = v163;
    p153.length = v164;
    p153.fillTransparency = 1;
    p153.color = EffectMath.ColorAt(Get(source, "Color"), EffectMath.Ease(Get(source, "Color_Curve"), 0, source, "Color"));
    p153.points = onPath(p153);
    p153.lastHead = p153.path.Curve:At(0);
    nest(p153);
end;

function u1.Update(p165, p166, p167, p168) -- Line: 439
    -- upvalues: u1 (copy), Driven (copy), rayParams (copy), EffectPath (copy), changed (copy), Get (copy), hitboxParams (copy), NumberRange_new_ret2 (copy), EffectMath (copy), onPath (copy), ramping (copy), over (copy), advanceColour (copy), draw (copy), headHit (copy), dissipate (copy), arrived (copy), inFlight (copy), updateHitVFX (copy), playing (copy)
    local source = p165.source;
    local Kit = u1.Kit;
    local v169 = p168 or p166;
    local v170 = Driven.Scaling(source);
    local v171 = p165.moved and not p167;

    if v171 then
        v171 = not (v170 or p165.spinScaled);
    end;

    p165.spinScaled = v170;
    local v172;

    if (p167 or v171) and source.Parent then
        local path = p165.path;
        p165.rayParams = rayParams(source, p165.folder);

        if v171 and path then
            local v173 = EffectPath.New(source, Random.new(p165.pathSeed), true, path.Origin, path.Mirrored);
            EffectPath.Rebase(v173, path);
            local v174 = Get(source, "SharedEnd");

            if v174 == nil then
                v174 = false;
            end;

            v172 = changed(path, v173, v174 == true);

            if v172 then
                p165.path = v173;
            end;
        else
            p165.path = EffectPath.New(source, Random.new(p165.pathSeed), true);

            if Get(source, "RaycastTarget") == true then
                EffectPath.RaycastTarget(p165.path, source, Random.new(p165.pathSeed + 1), p165.rayParams);
                v172 = true;
            else
                v172 = true;
            end;
        end;

        local v175 = Get(source, "HitboxEnabled");

        if v175 == nil then
            v175 = false;
        end;

        local v176;

        if v175 == true then
            v176 = hitboxParams(source, p165.path.Parent) or nil;
        else
            v176 = nil;
        end;

        p165.hitbox = v176;
        local v177 = Get(source, "Jaggedness");
        p165.jag = typeof(v177) == "NumberRange" and v177 and v177 or (typeof(v177) == "number" and NumberRange.new(v177) or NumberRange_new_ret2);
        p165.jagScale = EffectMath.Number(source, "OffsetScale", 1);

        if v172 and not p165.fly then
            p165.points = onPath(p165);
        end;
    else
        v172 = false;
    end;

    local v178 = Get(source, "SharedEnd");

    if v178 == nil then
        v178 = false;
    end;

    if v178 == true then
        EffectPath.FollowEnd(p165.path);
    end;

    p165.childClock = p165.realAge;
    local v179 = ramping(p165, source);
    local v180;

    if (p165.speed or 1) <= 1e-9 then
        v180 = not v179;
    else
        v180 = false;
    end;

    local v181 = v180 and v169 and v169 or p166;
    local v182 = p165.age / math.max(1e-6, p165.motion);
    local math_clamp_ret = math.clamp(v182, 0, 1);
    local v183 = over(source, "Width", 2, 0.2, math_clamp_ret);
    local v184 = over(source, "Transparency", 0, 0, math_clamp_ret);
    local v185 = over(source, "Length", 1, 1, math_clamp_ret);
    p165.width = v183;
    p165.transparency = v184;
    p165.length = v185;
    local v186 = EffectMath.Number(source, "Fill_Transparency_Start", 1);
    local v187 = EffectMath.Number(source, "Fill_Transparency_End", 1);
    p165.fillTransparency = v186 == v187 and v186 and v186 or EffectMath.Lerp(v186, v187, EffectMath.Ease(Get(source, "FillTransparency_Curve"), p165.age / math.max(1e-6, EffectMath.Number(source, "Fill_Color_Duration", 1)), nil, nil, EffectMath.OUT_CUBIC));
    local v188 = nil;
    local phase = p165.phase;

    if phase == "grow" then
        advanceColour(p165, p166);
        local v189 = onPath;
        local v190 = EffectMath.Number(p165.source, "RefreshRate", 15);

        if v190 > 0 then
            p165.sinceRefresh = p165.sinceRefresh + p166;

            if p165.sinceRefresh >= 1 / v190 then
                p165.sinceRefresh = 0;
                p165.points = v189(p165);
            end;
        end;

        local v191 = EffectMath.Ease(Get(source, "Easing_Curve"), math_clamp_ret, source, "Easing");
        v188 = draw(p165, v191, (math.max(0, v191 - p165.length)));
        local v192 = p165.path.Curve:At((math.min(v191, 1)));

        if p166 > 0 then
            p165.velocity = (v192 - p165.lastHead) / p166;
        end;

        p165.lastHead = v192;

        if headHit(p165) then
            dissipate(p165);
        elseif v180 then
            arrived(p165);
        elseif p165.projectile and v191 * p165.motion >= p165.lifetime then
            dissipate(p165);
        elseif p165.age >= p165.motion and not v179 then
            arrived(p165);
        end;
    elseif phase == "hold" then
        advanceColour(p165, p166);
        local v193 = onPath;
        local v194 = EffectMath.Number(p165.source, "RefreshRate", 15);

        if v194 > 0 then
            p165.sinceRefresh = p165.sinceRefresh + p166;

            if p165.sinceRefresh >= 1 / v194 then
                p165.sinceRefresh = 0;
                p165.points = v193(p165);
            end;
        end;

        v188 = draw(p165, 1, (math.max(0, 1 - p165.length)));

        if headHit(p165) or p165.phaseAge >= EffectMath.Number(source, "DestroyDelay", 0) then
            dissipate(p165);
        end;

        p165.phaseAge = p165.phaseAge + v181;
    elseif phase == "fly" then
        local fly = p165.fly;
        advanceColour(p165, p166);
        fly.distance = p165.phaseAge * EffectMath.Number(source, "ProjectileSpeed", 30);
        fly.head = fly.start + fly.direction * fly.distance;
        fly.tail = fly.head - fly.direction * fly.length;

        local function _(p195) -- Line: 502
            -- upvalues: inFlight (ref)
            return inFlight(p195, true);
        end;

        local v196 = EffectMath.Number(p165.source, "RefreshRate", 15);
        local v197;

        if v196 <= 0 then
            v197 = false;
        else
            p165.sinceRefresh = p165.sinceRefresh + p166;

            if p165.sinceRefresh < 1 / v196 then
                v197 = false;
            else
                p165.sinceRefresh = 0;
                p165.points = inFlight(p165, true);
                v197 = true;
            end;
        end;

        if not v197 then
            if fly.distance >= fly.length + fly.buffer then
                local v198 = fly.direction * EffectMath.Number(source, "ProjectileSpeed", 30) * v169;

                for i, v in p165.points do
                    p165.points[i] = v + v198;
                end;
            else
                p165.points = inFlight(p165, false);
            end;
        end;

        v188 = draw(p165, 1, (math.max(0, 1 - p165.length)));

        if headHit(p165) or (p165.phaseAge >= p165.lifetime or v180) then
            dissipate(p165);
        end;

        p165.phaseAge = p165.phaseAge + p166;
    elseif phase == "fade" then
        local v199 = Get(source, "RefreshDuringDissipate");

        if v199 == nil then
            v199 = false;
        end;

        if v199 == true then
            advanceColour(p165, p166);
            local v201 = p165.fly and function(p200) -- Line: 517
                -- upvalues: inFlight (ref)
                return inFlight(p200, true);
            end or onPath;
            local v202 = EffectMath.Number(p165.source, "RefreshRate", 15);

            if v202 > 0 then
                p165.sinceRefresh = p165.sinceRefresh + p166;

                if p165.sinceRefresh >= 1 / v202 then
                    p165.sinceRefresh = 0;
                    p165.points = v201(p165);
                end;
            end;
        end;

        local Curve = EffectMath.Curve;
        local v203 = p165.fadeMode == "None" and "Fade_Out" or "Dissipate";
        local v204 = p165.phaseAge / math.max(1e-6, p165.fadeTime);
        local v205 = Curve(source, v203, math.clamp(v204, 0, 1), EffectMath.OUT_CUBIC);
        local v206 = p165.fadeMode == "Retract" and EffectMath.Lerp(p165.fadeTail, p165.fadeHead, v205) or math.max(0, p165.fadeHead - p165.length);
        local fadeHead = p165.fadeHead;
        local v207;

        if p165.fadeMode == "Scale" then
            v207 = EffectMath.Lerp(p165.fadeWidth, 0, v205) or nil;
        else
            v207 = nil;
        end;

        v188 = draw(p165, fadeHead, v206, v207);

        if p165.phaseAge >= p165.fadeTime then
            p165.phase = "done";
        end;

        p165.phaseAge = p165.phaseAge + v181;
    end;

    if v188 == nil and (p165.path.Hit and (p165.head or 0) >= 0.999) then
        v188 = p165.path.Hit;
    end;

    updateHitVFX(p165, v188, p167 or v172);

    for _, v in p165.nests do
        v.state.age = p165.realAge;
        Kit.UpdateChildren(v.state);
    end;

    if p165.hitState then
        p165.hitState.age = p165.realAge - p165.hitAge;
        Kit.UpdateChildren(p165.hitState);
    end;

    local v208 = Kit.Tail(p165);

    for _, v in p165.nests do
        v208 = math.max(v208, Kit.Tail(v.state));
    end;

    if p165.hitState then
        local hitAge = p165.hitAge;
        local v209 = EffectMath.Number(source, "HitVFXDuration", 0.75);
        local v210 = hitAge + math.max(v209, Kit.Tail(p165.hitState));
        v208 = math.max(v208, v210);
    end;

    local v211;

    if p165.phase == "done" and v208 <= p165.realAge then
        v211 = not playing(p165);
    else
        v211 = false;
    end;

    p165.ready = v211;
end;

function u1.Remove(p212) -- Line: 535
    -- upvalues: u1 (copy), PartCache (copy)
    local Kit = u1.Kit;

    for _, v in p212.nests or {} do
        Kit.Forget(v.map);

        for _, v2 in v.children do
            v2:Destroy();
        end;
    end;

    if p212.hitState then
        Kit.Forget(p212.hitState.map);
    end;

    if p212.segments and #p212.segments > 0 then
        for _, v in p212.segments do
            v.Material = Enum.Material.Neon;
            v.MaterialVariant = "";
            v.Reflectance = 0;
            v.CastShadow = false;
        end;

        PartCache.GiveAll(p212.segments);
        table.clear(p212.segments);
    end;
end;

return u1;