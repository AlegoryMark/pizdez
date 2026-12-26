-- ModuleScript: EffectLightning
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectLightning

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

local function waited(p17) -- Line: 36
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

local function playing(p20) -- Line: 39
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

local function templateOf(p23) -- Line: 51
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

local function drawDuration(p25, p26) -- Line: 60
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

local function over(p28, p29, p30, p31, p32) -- Line: 68
    -- upvalues: EffectMath (copy)
    local v33 = EffectMath.Number(p28, p29 .. "_Start", p30);
    local v34 = EffectMath.Number(p28, p29 .. "_End", p31);

    if v33 == v34 then
        return v33;
    end;

    return EffectMath.Lerp(v33, v34, EffectMath.Curve(p28, p29, p32, EffectMath.OUT_CUBIC));
end;

local function hitVFXTail(p35) -- Line: 74
    -- upvalues: Get (copy), EffectMath (copy)
    local HitVFX = p35:FindFirstChild("HitVFX");

    if HitVFX and HitVFX:IsA("BasePart") then
        local v36 = Get(p35, "HitVFXEnabled");

        if (v36 == nil and true or v36) ~= false then
            local math_max_ret = math.max(0, EffectMath.Number(p35, "HitVFXDuration", 0.75));

            for _, descendant in HitVFX:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    local v37 = EffectMath.Number(descendant, "EmitDuration", 0);
                    local v38 = EffectMath.Number(descendant, "EmitDelay", 0) + v37 + EffectMath.EmitterTail(descendant, v37, 0.5);
                    math_max_ret = math.max(math_max_ret, v38);
                end;
            end;

            return math_max_ret;
        end;
    end;

    return 0;
end;

function u1.Duration(p39) -- Line: 87
    -- upvalues: Get (copy), EffectMath (copy), u2 (copy), hitVFXTail (copy)
    local v40 = Get(p39, "Duration");

    if typeof(v40) ~= "NumberRange" and typeof(v40) ~= "number" then
        v40 = Get(p39, "EffectDuration");
    end;

    local v41 = typeof(v40) == "number" and v40 and v40 or (typeof(v40) == "NumberRange" and v40.Max or 1);
    local v42 = Get(p39, "ProjectileEnabled");

    if v42 == nil then
        v42 = false;
    end;

    local v43;

    if v42 == true then
        local v44 = Get(p39, "ProjectileLifetime");
        v43 = v41 + (typeof(v44) == "NumberRange" and v44.Max or (typeof(v44) == "number" and v44 and v44 or 1));
    else
        v43 = v41 + math.max(0, EffectMath.Number(p39, "DestroyDelay", 0));
    end;

    local v45 = Get(p39, "Dissipate_Mode");

    if typeof(v45) == "EnumItem" then
        v45 = v45.Name;
    end;

    local v46 = (u2[v45] and v45 and v45 or "None") ~= "None" and EffectMath.Number(p39, "Dissipate_Duration", 0.5) or EffectMath.Number(p39, "Fade_Out_Duration", 0);
    local v47 = v43 + math.max(0, v46);

    return math.max(0.01, v47) + hitVFXTail(p39);
end;

local function across(p48) -- Line: 103
    local v49 = p48:Cross(Vector3.new(0, 1, 0));

    if v49.Magnitude < 0.001 then
        v49 = p48:Cross(Vector3.new(0, 0, 1));
    end;

    local Unit = v49.Unit;

    return Unit, p48:Cross(Unit).Unit;
end;

local function jag(p50, p51, p52, p53) -- Line: 110
    local v54 = p50.random:NextNumber(p50.jag.Min, p50.jag.Max) * p50.jagScale * p51;
    local math_min_ret = math.min(v54, p51 * 0.8);
    local v55 = p50.random:NextNumber(0, 6.283185307179586);

    return (p52 * math.cos(v55) + p53 * math.sin(v55)) * math_min_ret;
end;

local function changed(p56, p57, p58) -- Line: 116
    local Points = p56.Curve.Points;
    local Points2 = p57.Curve.Points;

    if #Points ~= #Points2 then
        return true;
    end;

    for i = 1, p58 and #Points2 - 2 or #Points2 do
        local v59 = Points[i];

        if (Points2[i] - v59).Magnitude > 0.01 + v59.Magnitude * 1e-6 then
            return true;
        end;

        local _ = i;
    end;

    return false;
end;

local function onPath(p60) -- Line: 126
    -- upvalues: jag (copy)
    local Curve = p60.path.Curve;
    local count = p60.count;
    local v61 = { Curve:At(0) };
    local v62 = v61[1];

    for i = 1, count - 1 do
        local v63 = i / count;
        local v64 = Curve:At(v63);
        local v65 = Curve:At((math.min(v63 + 0.01, 1))) - v64;
        local v66 = v65.Magnitude > 0.001 and v65.Unit or Vector3.new(0, 1, 0);
        local v67 = v66:Cross(Vector3.new(0, 1, 0));

        if v67.Magnitude < 0.001 then
            v67 = v66:Cross(Vector3.new(0, 0, 1));
        end;

        local Unit = v67.Unit;
        local Unit2 = v66:Cross(Unit).Unit;
        v62 = v64 + jag(p60, (v64 - v62).Magnitude, Unit, Unit2);
        v61[i + 1] = v62;
        local _ = i;
    end;

    v61[count + 1] = Curve:At(1);

    return v61;
end;

local function blended(p68, p69) -- Line: 143
    local fly = p68.fly;
    local v70 = (fly.distance - (1 - p69) * fly.length) / math.max(1e-6, fly.buffer);
    local math_clamp_ret = math.clamp(v70, 0, 1);
    local v71 = fly.distance / math.max(1e-6, fly.length);
    local v72 = math.min(v71, 1) * fly.span;

    return p68.path.Curve:At((math.min(1, fly.from + p69 * fly.span + v72))):Lerp(fly.tail:Lerp(fly.head, p69), math_clamp_ret);
end;

local function inFlight(p73, p74) -- Line: 152
    -- upvalues: jag (copy), blended (copy)
    local fly = p73.fly;
    local count = p73.count;
    local direction = fly.direction;
    local v75 = direction:Cross(Vector3.new(0, 1, 0));

    if v75.Magnitude < 0.001 then
        v75 = direction:Cross(Vector3.new(0, 0, 1));
    end;

    local Unit = v75.Unit;
    local Unit2 = direction:Cross(Unit).Unit;
    local v76 = {};

    if fly.distance < fly.length + fly.buffer then
        if p74 or not fly.offsets then
            fly.offsets = {};
            local v77 = (fly.head - fly.tail).Magnitude / count;

            for i = 0, count do
                fly.offsets[i + 1] = i > 0 and i < count and (jag(p73, v77, Unit, Unit2) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
                local _ = i;
            end;
        end;

        for i = 0, count do
            v76[i + 1] = blended(p73, i / count) + fly.offsets[i + 1];
            local _ = i;
        end;

        return v76;
    end;

    local v78 = fly.length / count;

    for i = 0, count do
        local v79 = fly.tail:Lerp(fly.head, i / count);

        if i > 0 and i < count then
            v79 = v79 + jag(p73, v78, Unit, Unit2);
        end;

        v76[i + 1] = v79;
        local _ = i;
    end;

    fly.offsets = nil;

    return v76;
end;

local function hitboxParams(u80, p81) -- Line: 177
    -- upvalues: RayFilter (copy), Get (copy)
    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.MaxParts = 1;
    OverlapParams_new_ret.FilterType = RayFilter.Type(u80, "Hitbox");
    pcall(function() -- Line: 181
        -- upvalues: OverlapParams_new_ret (copy), u80 (copy), Get (ref)
        local v82 = Get(u80, "HitboxCollisionGroup");
        OverlapParams_new_ret.CollisionGroup = v82 == nil and "Default" or v82;
    end);
    local v83 = Get(u80, "HitboxIgnoreCanCollide");

    if v83 == nil then
        v83 = false;
    end;

    OverlapParams_new_ret.RespectCanCollide = not v83;
    local Points = u80:FindFirstChild("Points");

    if Points then
        Points = Points:FindFirstAncestorOfClass("Part");
    end;

    OverlapParams_new_ret.FilterDescendantsInstances = RayFilter.List(u80, "Hitbox", {
        workspace.Terrain,
        workspace:FindFirstChild("Thrown") or workspace.Terrain,
        workspace:FindFirstChild("Live") or workspace.Terrain,
        p81,
        Points
    });

    return OverlapParams_new_ret;
end;

local function rayParams(u84, p85) -- Line: 189
    -- upvalues: RayFilter (copy), Get (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = RayFilter.Type(u84, "Hitbox");
    local v86 = { u84, p85, (u84:FindFirstAncestorWhichIsA("BasePart")) };
    RaycastParams_new_ret.FilterDescendantsInstances = RayFilter.List(u84, "Hitbox", v86);
    RaycastParams_new_ret.IgnoreWater = true;
    local v87 = Get(u84, "HitboxIgnoreCanCollide");

    if v87 == nil then
        v87 = false;
    end;

    RaycastParams_new_ret.RespectCanCollide = not v87;
    pcall(function() -- Line: 196
        -- upvalues: RaycastParams_new_ret (copy), u84 (copy), Get (ref)
        local v88 = Get(u84, "HitboxCollisionGroup");
        RaycastParams_new_ret.CollisionGroup = v88 == nil and "Default" or v88;
    end);

    return RaycastParams_new_ret;
end;

local function shift(p89) -- Line: 200
    -- upvalues: Get (copy), EffectMath (copy)
    local v90 = Get(p89.source, "SyncPosition");

    if v90 == nil then
        v90 = false;
    end;

    if v90 == true and (p89.path.Parent and p89.path.Parent.Parent) then
        return EffectMath.Origin(p89.path.Parent) * p89.path.Origin:Inverse();
    end;

    return nil;
end;

local function draw(p91, p92, p93, p94) -- Line: 205
    -- upvalues: shift (copy), Get (copy), EffectMath (copy), PartCache (copy)
    local source = p91.source;
    local points = p91.points;
    local count = p91.count;
    local v95 = shift(p91);
    local v96 = Get(source, "Raycast");

    if v96 == nil then
        v96 = false;
    end;

    local v97 = v96 == true;
    local v98 = false;
    local v99 = nil;
    local v100 = EffectMath.Number(source, "Fade_In_Duration", 0);
    local v101 = v100 > 0 and (math.clamp(p91.age / v100, 0, 1) or 1) or 1;
    local v102 = EffectMath.Number(source, "Fade_Out_Duration", 0);
    local v103 = Get(source, "IndependentSegments");

    if v103 == nil then
        v103 = false;
    end;

    local v104 = v103 == true;
    local rayCache = p91.rayCache;

    if v97 and not rayCache then
        rayCache = {};
        p91.rayCache = rayCache;
    end;

    p91.head = p92;

    for i = 1, count do
        local v105 = p91.segments[i];
        local v106 = p91.states[i];
        local v107 = (i - 1) / count;
        local v108 = i / count;
        local v109;

        if v108 <= p93 or (p92 <= v107 or v98) then
            PartCache.SetTransparency(v105, 1);
            v106.born = nil;
            v109 = i;
        else
            if not v106.born then
                local width = p91.width;
                local transparency = p91.transparency;
                v106.born = true;
                v106.width = width;
                v106.transparency = transparency;
            end;

            PartCache.SetColor(v105, p91.color);
            local v110 = v104 and v106.transparency or p91.transparency;

            if v101 < 1 then
                v110 = EffectMath.Lerp(EffectMath.Number(source, "Fade_In_Start", 1), v110, EffectMath.Curve(source, "Fade_In", v101, EffectMath.OUT_CUBIC));
            elseif p91.phase == "fade" and v102 > 0 then
                v110 = EffectMath.Lerp(v110, EffectMath.Number(source, "Fade_Out_End", 1), EffectMath.Curve(source, "Fade_Out", math.clamp(p91.phaseAge / v102, 0, 1), EffectMath.OUT_CUBIC));
            end;

            local v111 = v104 and v106.width or p91.width;

            if p94 then
                v111 = v111 * (p91.width > 0 and (p94 / p91.width or 0) or 0);
            end;

            local v112 = points[i];
            local v113 = points[i + 1];
            local v114;

            if v112 and v113 then
                local v115;

                if v107 < p93 then
                    v115 = v112:Lerp(v113, (p93 - v107) / (v108 - v107)) or v112;
                else
                    v115 = v112;
                end;

                if p92 < v108 then
                    v113 = v112:Lerp(v113, (p92 - v107) / (v108 - v107)) or v113;
                end;

                if v95 then
                    v115 = v95 * v115;
                    v113 = v95 * v113;
                end;

                if v97 and (v113 - v115).Magnitude > 0.00001 then
                    local v116 = rayCache[i];

                    if v116 and (v116.From == v115 and v116.To == v113) then
                        v114 = v116.Hit;
                    else
                        v114 = workspace:Raycast(v115, v113 - v115, p91.rayParams);
                        rayCache[i] = {
                            From = v115,
                            To = v113,
                            Hit = v114
                        };
                    end;

                    if v114 then
                        v113 = v114.Position;
                        v98 = true;
                    else
                        v114 = v99;
                    end;
                else
                    v114 = v99;
                end;

                local Magnitude = (v113 - v115).Magnitude;

                if Magnitude > 0.001 then
                    PartCache.SetSize(v105, (Vector3.new(v111, v111, Magnitude)));
                    p91.mover:Place(v105, CFrame.lookAt((v115 + v113) / 2, v113));
                end;

                p91.tip = v113;
            else
                v114 = v99;
            end;

            PartCache.SetTransparency(v105, v110);
            v99 = v114;
            v109 = i;
        end;
    end;

    p91.mover:Flush();

    if p91.fill then
        p91.fill.FillColor = EffectMath.ColorAt(Get(source, "Fill_Color"), EffectMath.Ease(Get(source, "Fill_Color_Curve"), p91.fillColorAlpha, source, "Fill_Color"));
        p91.fill.FillTransparency = p91.fillTransparency;
        local fill = p91.fill;
        local v117 = Get(source, "Fill_DepthMode");
        fill.DepthMode = (v117 == nil and "Occluded" or v117) == "AlwaysOnTop" and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded;
    end;

    if p91.headNest then
        local segments = p91.segments;
        local math_ceil_ret = math.ceil(p92 * count);
        local v118 = segments[math.clamp(math_ceil_ret, 1, count)];

        if p91.headNest.segment ~= v118 then
            for _, v in p91.headNest.children do
                if v.Parent then
                    v.Parent = v118;
                end;
            end;

            p91.headNest.segment = v118;
        end;
    end;

    return v99;
end;

local function headHit(p119) -- Line: 280
    if not p119.hitbox then
        return false;
    end;

    local segments = p119.segments;
    local math_ceil_ret = math.ceil((p119.head or 0) * p119.count);
    local v120 = segments[math.clamp(math_ceil_ret, 1, p119.count)];

    if not v120 or v120.Transparency >= 1 then
        return false;
    end;

    local success, result = pcall(workspace.GetPartsInPart, workspace, v120, p119.hitbox);

    if success then
        success = result[1] ~= nil;
    end;

    return success;
end;

local function updateHitVFX(p121, p122, p123) -- Line: 289
    -- upvalues: u1 (copy), Get (copy), LiveSource (copy)
    local Kit = u1.Kit;
    local source = p121.source;

    if not source.Parent then
        return;
    end;

    local HitVFX = source:FindFirstChild("HitVFX");

    if not (HitVFX and HitVFX:IsA("BasePart")) then
        HitVFX = nil;
    end;

    local v124 = Get(source, "HitVFXEnabled");
    local v125 = v124 == nil and true or v124;

    if v125 then
        v125 = Get(source, "Raycast");

        if v125 == nil then
            v125 = false;
        end;

        if not v125 then
            v125 = Get(source, "RaycastTarget");

            if v125 == nil then
                v125 = false;
            end;
        end;
    end;

    if p121.hitVisual and not (v125 and (HitVFX and (HitVFX == p121.hitTemplate and (not p123 or p122)))) then
        Kit.Forget(p121.hitState and p121.hitState.map);
        p121.hitVisual:Destroy();
        p121.hitVisual = nil;
        p121.hitState = nil;
    end;

    if not (v125 and (HitVFX and p122)) then
        return;
    end;

    local CFrame_lookAt_ret = CFrame.lookAt(p122.Position, p122.Position + p122.Normal);

    if p121.hitVisual then
        if p123 then
            for i, v in p121.hitState.map do
                if i.Parent and v.Parent then
                    LiveSource.Copy(i, v);
                end;
            end;

            Kit.Place(p121.hitVisual, CFrame_lookAt_ret);
        end;

        return;
    end;

    local v126, v127 = Kit.Clone(HitVFX, p121.holder);
    Kit.Place(v126, CFrame_lookAt_ret);
    local realAge = p121.realAge;
    p121.hitVisual = v126;
    p121.hitTemplate = HitVFX;
    p121.hitAge = realAge;
    p121.hitState = {
        age = 0,
        continuous = false,
        source = HitVFX,
        map = v127,
        EmitNested = p121.EmitNested,
        copyRoot = HitVFX
    };
    Kit.Children(p121.hitState);
end;

local function nest(u128) -- Line: 313
    -- upvalues: u1 (copy), u3 (copy), Get (copy)
    local Kit = u1.Kit;
    local v129 = Get(u128.source, "NestedEffectMode");

    if typeof(v129) == "EnumItem" then
        v129 = v129.Name;
    end;

    local v130 = u3[v129] and v129 and v129 or "None";
    u128.nests = {};

    if v130 == "None" or not u128.template then
        return;
    end;

    local function attach(p131) -- Line: 318
        -- upvalues: Kit (copy), u128 (copy)
        local v132, v133 = Kit.Clone(u128.template, u128.folder);
        local EmitOnFinish = v132:FindFirstChild("EmitOnFinish");

        if EmitOnFinish then
            EmitOnFinish:Destroy();
        end;

        local Children = v132:GetChildren();

        for _, v in Children do
            v.Parent = p131;
        end;

        v132:Destroy();
        local v134 = {
            age = 0,
            continuous = false,
            source = u128.source,
            map = v133,
            EmitNested = u128.EmitNested,
            copyRoot = u128.template
        };
        Kit.Children(v134);
        local v135 = {
            map = v133,
            children = Children,
            state = v134,
            segment = p131
        };
        table.insert(u128.nests, v135);

        return v135;
    end;

    if v130 == "All" then
        for _, v in u128.segments do
            attach(v);
        end;

        return;
    end;

    if v130 == "Tail" then
        attach(u128.segments[1]);

        return;
    end;

    u128.headNest = attach(u128.segments[1]);
end;

local function dissipate(p136) -- Line: 341
    -- upvalues: u3 (copy), Get (copy), u2 (copy), EffectMath (copy)
    if p136.phase == "fade" or p136.phase == "done" then
        return;
    end;

    local source = p136.source;

    if not p136.stopped then
        p136.stopped = true;
        local v137 = Get(source, "NestedEffectMode");

        if typeof(v137) == "EnumItem" then
            v137 = v137.Name;
        end;

        if (u3[v137] and v137 and v137 or "None") == "None" or ((p136.groupIndex or 1) ~= 1 or not (p136.EmitFinish and p136.template)) then
            p136.finishPlayed = true;
        else
            p136.EmitFinish(p136.template.CFrame, p136.template.Size);
        end;
    end;

    local v138 = Get(source, "Dissipate_Mode");

    if typeof(v138) == "EnumItem" then
        v138 = v138.Name;
    end;

    local v139 = u2[v138] and v138 and v138 or "None";
    local v140 = v139 ~= "None" and EffectMath.Number(source, "Dissipate_Duration", 0.5) or EffectMath.Number(source, "Fade_Out_Duration", 0);
    local math_max_ret = math.max(0, v140);
    p136.fadeMode = v139;
    p136.fadeTime = math_max_ret;
    local v141 = p136.head or 1;
    local math_max_ret2 = math.max(0, (p136.head or 1) - p136.length);
    local width = p136.width;
    p136.fadeHead = v141;
    p136.fadeTail = math_max_ret2;
    p136.fadeWidth = width;
    p136.phase = p136.fadeTime > 0 and "fade" or "done";
    p136.phaseAge = 0;
end;

local function arrived(p142) -- Line: 359
    -- upvalues: EffectMath (copy), dissipate (copy), Get (copy)
    local source = p142.source;

    if not p142.projectile then
        if EffectMath.Number(source, "DestroyDelay", 0) <= 0 then
            dissipate(p142);

            return;
        end;

        p142.phase = "hold";
        p142.phaseAge = 0;

        return;
    end;

    local v143 = p142.velocity.Magnitude > 0.001 and (p142.velocity.Unit or Vector3.new(0, 0, 1)) or Vector3.new(0, 0, 1);
    local End = p142.path.End;
    local v144 = Get(source, "MatchEndDirection");

    if v144 == nil then
        v144 = false;
    end;

    if v144 == true and (End and End:IsA("Attachment")) then
        v143 = End.WorldCFrame.LookVector;
    end;

    local Curve = p142.path.Curve;
    local math_max_ret = math.max(0, 1 - p142.length);
    local v145 = Curve:At(1);
    local v146 = Curve:At(math_max_ret);
    local Magnitude = (v145 - v146).Magnitude;
    local v147 = {
        distance = 0,
        direction = v143,
        start = v145,
        head = v145,
        tail = v146,
        length = Magnitude,
        buffer = Magnitude * 0.3,
        from = math_max_ret,
        span = 1 - math_max_ret,
        offsets = {}
    };

    for i = 0, p142.count do
        v147.offsets[i + 1] = p142.points[i + 1] - Curve:At(math_max_ret + i / p142.count * v147.span);
        local _ = i;
    end;

    p142.fly = v147;
    p142.phase = "fly";
    p142.phaseAge = 0;
end;

local function advanceColour(p148, p149) -- Line: 378
    -- upvalues: EffectMath (copy), Get (copy)
    local source = p148.source;
    p148.colorAlpha = (p148.colorAlpha + p149 / math.max(1e-6, EffectMath.Number(source, "Color_Duration", 1))) % 1;
    p148.fillColorAlpha = (p148.fillColorAlpha + p149 / math.max(1e-6, EffectMath.Number(source, "Fill_Color_Duration", 1))) % 1;
    p148.color = EffectMath.ColorAt(Get(source, "Color"), EffectMath.Ease(Get(source, "Color_Curve"), p148.colorAlpha, source, "Color"));
end;

local function refresh(p150, p151, p152) -- Line: 385
    -- upvalues: EffectMath (copy)
    local v153 = EffectMath.Number(p150.source, "RefreshRate", 15);

    if v153 <= 0 then
        return false;
    end;

    p150.sinceRefresh = p150.sinceRefresh + p151;

    if p150.sinceRefresh < 1 / v153 then
        return false;
    end;

    p150.sinceRefresh = 0;
    p150.points = p152(p150);

    return true;
end;

function u1.Create(p154) -- Line: 396
    -- upvalues: u1 (copy), templateOf (copy), drawDuration (copy), Get (copy), EffectMath (copy), NumberRange_new_ret (copy), rayParams (copy), EffectPath (copy), hitboxParams (copy), NumberRange_new_ret2 (copy), u4 (copy), PartCache (copy), over (copy), onPath (copy), nest (copy)
    local source = p154.source;
    local _ = u1.Kit;
    p154.managed = true;
    p154.template = templateOf(source);
    p154.copyRoot = p154.template;
    p154.random = Random.new(math.floor(p154.seed * 1000000) + 3);
    p154.pathSeed = math.floor(p154.seed * 1000000) + 11;
    p154.motion = drawDuration(source, p154.random);
    local v155 = Get(source, "ProjectileEnabled");

    if v155 == nil then
        v155 = false;
    end;

    p154.projectile = v155 == true;
    p154.lifetime = p154.projectile and (math.max(0, EffectMath.Range(source, "ProjectileLifetime", NumberRange_new_ret, p154.random)) or 0) or 0;
    p154.rayParams = rayParams(source, p154.folder);
    p154.path = EffectPath.New(source, Random.new(p154.pathSeed), true);

    if Get(source, "RaycastTarget") == true then
        EffectPath.RaycastTarget(p154.path, source, Random.new(p154.pathSeed + 1), p154.rayParams);
    end;

    local v156 = Get(source, "HitboxEnabled");

    if v156 == nil then
        v156 = false;
    end;

    local v157;

    if v156 == true then
        v157 = hitboxParams(source, p154.path.Parent) or nil;
    else
        v157 = nil;
    end;

    p154.hitbox = v157;
    local v158 = Get(source, "Jaggedness");
    p154.jag = typeof(v158) == "NumberRange" and v158 and v158 or (typeof(v158) == "number" and NumberRange.new(v158) or NumberRange_new_ret2);
    p154.jagScale = EffectMath.Number(source, "OffsetScale", 1);
    local v159 = EffectMath.Number(source, "Segments", 8);
    local math_floor_ret = math.floor(v159);
    p154.count = math.clamp(math_floor_ret, 2, 1024);
    p154.holder = Instance.new("Model");
    p154.holder.Name = "VoidEmitterLightning";
    p154.holder.Parent = p154.folder;
    local v160 = p154.template and p154.template:IsA("Part") and (u4[p154.template.Shape] or "Block") or "Block";
    local v161 = PartCache.Mover();
    p154.segments = {};
    p154.states = {};
    p154.mover = v161;

    for i = 1, p154.count do
        local v162 = PartCache.Take(v160, p154.holder);

        if p154.template then
            local MaterialVariant = p154.template.MaterialVariant;
            local Reflectance = p154.template.Reflectance;
            local CastShadow = p154.template.CastShadow;
            v162.Material = p154.template.Material;
            v162.MaterialVariant = MaterialVariant;
            v162.Reflectance = Reflectance;
            v162.CastShadow = CastShadow;
        end;

        local states = p154.states;
        p154.segments[i] = v162;
        states[i] = {};
        local _ = i;
    end;

    if EffectMath.Number(source, "Fill_Transparency_Start", 1) < 1 or EffectMath.Number(source, "Fill_Transparency_End", 1) < 1 then
        p154.fill = Instance.new("Highlight");
        p154.fill.Name = "Fill";
        p154.fill.Adornee = p154.holder;
        p154.fill.OutlineTransparency = 1;
        p154.fill.Parent = p154.holder;
    end;

    p154.colorAlpha = 0;
    p154.fillColorAlpha = 0;
    p154.sinceRefresh = 0;
    p154.phase = "grow";
    p154.phaseAge = 0;
    p154.velocity = Vector3.new(0, 0, 0);
    p154.head = 0;
    local v163 = over(source, "Width", 2, 0.2, 0);
    local v164 = over(source, "Transparency", 0, 0, 0);
    local v165 = over(source, "Length", 1, 1, 0);
    p154.width = v163;
    p154.transparency = v164;
    p154.length = v165;
    p154.fillTransparency = 1;
    p154.color = EffectMath.ColorAt(Get(source, "Color"), EffectMath.Ease(Get(source, "Color_Curve"), 0, source, "Color"));
    p154.points = onPath(p154);
    p154.lastHead = p154.path.Curve:At(0);
    nest(p154);
end;

function u1.Update(p166, p167, p168, p169) -- Line: 436
    -- upvalues: u1 (copy), Driven (copy), rayParams (copy), EffectPath (copy), changed (copy), Get (copy), hitboxParams (copy), NumberRange_new_ret2 (copy), EffectMath (copy), onPath (copy), ramping (copy), over (copy), advanceColour (copy), draw (copy), headHit (copy), dissipate (copy), arrived (copy), inFlight (copy), updateHitVFX (copy), playing (copy)
    local source = p166.source;
    local Kit = u1.Kit;
    local v170 = p169 or p167;
    local v171 = Driven.Scaling(source);
    local v172 = p166.moved and not p168;

    if v172 then
        v172 = not (v171 or p166.spinScaled);
    end;

    p166.spinScaled = v171;
    local v173;

    if (p168 or v172) and source.Parent then
        local path = p166.path;
        p166.rayParams = rayParams(source, p166.folder);

        if v172 and path then
            local v174 = EffectPath.New(source, Random.new(p166.pathSeed), true, path.Origin, path.Mirrored);
            EffectPath.Rebase(v174, path);
            local v175 = Get(source, "SharedEnd");

            if v175 == nil then
                v175 = false;
            end;

            v173 = changed(path, v174, v175 == true);

            if v173 then
                p166.path = v174;
            end;
        else
            p166.path = EffectPath.New(source, Random.new(p166.pathSeed), true);

            if Get(source, "RaycastTarget") == true then
                EffectPath.RaycastTarget(p166.path, source, Random.new(p166.pathSeed + 1), p166.rayParams);
                v173 = true;
            else
                v173 = true;
            end;
        end;

        local v176 = Get(source, "HitboxEnabled");

        if v176 == nil then
            v176 = false;
        end;

        local v177;

        if v176 == true then
            v177 = hitboxParams(source, p166.path.Parent) or nil;
        else
            v177 = nil;
        end;

        p166.hitbox = v177;
        local v178 = Get(source, "Jaggedness");
        p166.jag = typeof(v178) == "NumberRange" and v178 and v178 or (typeof(v178) == "number" and NumberRange.new(v178) or NumberRange_new_ret2);
        p166.jagScale = EffectMath.Number(source, "OffsetScale", 1);

        if v173 and not p166.fly then
            p166.points = onPath(p166);
        end;
    else
        v173 = false;
    end;

    local v179 = Get(source, "SharedEnd");

    if v179 == nil then
        v179 = false;
    end;

    if v179 == true then
        EffectPath.FollowEnd(p166.path);
    end;

    p166.childClock = p166.realAge;
    local v180 = ramping(p166, source);
    local v181;

    if (p166.speed or 1) <= 1e-9 then
        v181 = not v180 and not p166.timeScaleRamping;
    else
        v181 = false;
    end;

    local v182 = v181 and v170 and v170 or p167;
    local v183 = p166.age / math.max(1e-6, p166.motion);
    local math_clamp_ret = math.clamp(v183, 0, 1);
    local v184 = over(source, "Width", 2, 0.2, math_clamp_ret);
    local v185 = over(source, "Transparency", 0, 0, math_clamp_ret);
    local v186 = over(source, "Length", 1, 1, math_clamp_ret);
    p166.width = v184;
    p166.transparency = v185;
    p166.length = v186;
    local v187 = EffectMath.Number(source, "Fill_Transparency_Start", 1);
    local v188 = EffectMath.Number(source, "Fill_Transparency_End", 1);
    p166.fillTransparency = v187 == v188 and v187 and v187 or EffectMath.Lerp(v187, v188, EffectMath.Ease(Get(source, "FillTransparency_Curve"), p166.age / math.max(1e-6, EffectMath.Number(source, "Fill_Color_Duration", 1)), nil, nil, EffectMath.OUT_CUBIC));
    local v189 = nil;
    local phase = p166.phase;

    if phase == "grow" then
        advanceColour(p166, p167);
        local v190 = onPath;
        local v191 = EffectMath.Number(p166.source, "RefreshRate", 15);

        if v191 > 0 then
            p166.sinceRefresh = p166.sinceRefresh + p167;

            if p166.sinceRefresh >= 1 / v191 then
                p166.sinceRefresh = 0;
                p166.points = v190(p166);
            end;
        end;

        local v192 = EffectMath.Ease(Get(source, "Easing_Curve"), math_clamp_ret, source, "Easing");
        v189 = draw(p166, v192, (math.max(0, v192 - p166.length)));
        local v193 = p166.path.Curve:At((math.min(v192, 1)));

        if p167 > 0 then
            p166.velocity = (v193 - p166.lastHead) / p167;
        end;

        p166.lastHead = v193;

        if headHit(p166) then
            dissipate(p166);
        elseif v181 then
            arrived(p166);
        elseif p166.projectile and v192 * p166.motion >= p166.lifetime then
            dissipate(p166);
        elseif p166.age >= p166.motion and not v180 then
            arrived(p166);
        end;
    elseif phase == "hold" then
        advanceColour(p166, p167);
        local v194 = onPath;
        local v195 = EffectMath.Number(p166.source, "RefreshRate", 15);

        if v195 > 0 then
            p166.sinceRefresh = p166.sinceRefresh + p167;

            if p166.sinceRefresh >= 1 / v195 then
                p166.sinceRefresh = 0;
                p166.points = v194(p166);
            end;
        end;

        v189 = draw(p166, 1, (math.max(0, 1 - p166.length)));

        if headHit(p166) or p166.phaseAge >= EffectMath.Number(source, "DestroyDelay", 0) then
            dissipate(p166);
        end;

        p166.phaseAge = p166.phaseAge + v182;
    elseif phase == "fly" then
        local fly = p166.fly;
        advanceColour(p166, p167);
        fly.distance = p166.phaseAge * EffectMath.Number(source, "ProjectileSpeed", 30);
        fly.head = fly.start + fly.direction * fly.distance;
        fly.tail = fly.head - fly.direction * fly.length;

        local function _(p196) -- Line: 497
            -- upvalues: inFlight (ref)
            return inFlight(p196, true);
        end;

        local v197 = EffectMath.Number(p166.source, "RefreshRate", 15);
        local v198;

        if v197 <= 0 then
            v198 = false;
        else
            p166.sinceRefresh = p166.sinceRefresh + p167;

            if p166.sinceRefresh < 1 / v197 then
                v198 = false;
            else
                p166.sinceRefresh = 0;
                p166.points = inFlight(p166, true);
                v198 = true;
            end;
        end;

        if not v198 then
            if fly.distance >= fly.length + fly.buffer then
                local v199 = fly.direction * EffectMath.Number(source, "ProjectileSpeed", 30) * v170 * (p166.timeScale or 1);

                for i, v in p166.points do
                    p166.points[i] = v + v199;
                end;
            else
                p166.points = inFlight(p166, false);
            end;
        end;

        v189 = draw(p166, 1, (math.max(0, 1 - p166.length)));

        if headHit(p166) or (p166.phaseAge >= p166.lifetime or v181) then
            dissipate(p166);
        end;

        p166.phaseAge = p166.phaseAge + p167;
    elseif phase == "fade" then
        local v200 = Get(source, "RefreshDuringDissipate");

        if v200 == nil then
            v200 = false;
        end;

        if v200 == true then
            advanceColour(p166, p167);
            local v202 = p166.fly and function(p201) -- Line: 512
                -- upvalues: inFlight (ref)
                return inFlight(p201, true);
            end or onPath;
            local v203 = EffectMath.Number(p166.source, "RefreshRate", 15);

            if v203 > 0 then
                p166.sinceRefresh = p166.sinceRefresh + p167;

                if p166.sinceRefresh >= 1 / v203 then
                    p166.sinceRefresh = 0;
                    p166.points = v202(p166);
                end;
            end;
        end;

        local Curve = EffectMath.Curve;
        local v204 = p166.fadeMode == "None" and "Fade_Out" or "Dissipate";
        local v205 = p166.phaseAge / math.max(1e-6, p166.fadeTime);
        local v206 = Curve(source, v204, math.clamp(v205, 0, 1), EffectMath.OUT_CUBIC);
        local v207 = p166.fadeMode == "Retract" and EffectMath.Lerp(p166.fadeTail, p166.fadeHead, v206) or math.max(0, p166.fadeHead - p166.length);
        local fadeHead = p166.fadeHead;
        local v208;

        if p166.fadeMode == "Scale" then
            v208 = EffectMath.Lerp(p166.fadeWidth, 0, v206) or nil;
        else
            v208 = nil;
        end;

        v189 = draw(p166, fadeHead, v207, v208);

        if p166.phaseAge >= p166.fadeTime then
            p166.phase = "done";
        end;

        p166.phaseAge = p166.phaseAge + v182;
    end;

    if v189 == nil and (p166.path.Hit and (p166.head or 0) >= 0.999) then
        v189 = p166.path.Hit;
    end;

    updateHitVFX(p166, v189, p168 or v173);

    for _, v in p166.nests do
        v.state.age = p166.realAge;
        Kit.UpdateChildren(v.state);
    end;

    if p166.hitState then
        p166.hitState.age = p166.realAge - p166.hitAge;
        Kit.UpdateChildren(p166.hitState);
    end;

    local v209 = Kit.Tail(p166);

    for _, v in p166.nests do
        v209 = math.max(v209, Kit.Tail(v.state));
    end;

    if p166.hitState then
        local hitAge = p166.hitAge;
        local v210 = EffectMath.Number(source, "HitVFXDuration", 0.75);
        local v211 = hitAge + math.max(v210, Kit.Tail(p166.hitState));
        v209 = math.max(v209, v211);
    end;

    local v212;

    if p166.phase == "done" and v209 <= p166.realAge then
        v212 = not playing(p166);
    else
        v212 = false;
    end;

    p166.ready = v212;
end;

function u1.Remove(p213) -- Line: 530
    -- upvalues: u1 (copy), PartCache (copy)
    local Kit = u1.Kit;

    for _, v in p213.nests or {} do
        Kit.Forget(v.map);

        for _, v2 in v.children do
            v2:Destroy();
        end;
    end;

    if p213.hitState then
        Kit.Forget(p213.hitState.map);
    end;

    if p213.segments and #p213.segments > 0 then
        for _, v in p213.segments do
            v.Material = Enum.Material.Neon;
            v.MaterialVariant = "";
            v.Reflectance = 0;
            v.CastShadow = false;
        end;

        PartCache.GiveAll(p213.segments);
        table.clear(p213.segments);
    end;
end;

return u1;