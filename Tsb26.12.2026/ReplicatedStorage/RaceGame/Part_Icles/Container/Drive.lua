-- ModuleScript: Drive
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Container/Drive

-- Decompiled with Potassium's decompiler.

local Clock = require(script.Parent.Clock);
local Colors = require(script.Parent.Colors);
local Fade = require(script.Parent.Fade);
local Lines = require(script.Parent.Lines);
local Graph = require(script.Parent.Parent.Graph);
local ContainerDriveGraphs = require(script.Parent.Parent.TypeRegistry.TypeData).ContainerDriveGraphs;
local u1 = {};
local u2 = {};
local u3 = {};

local function hasTransformedAncestor(p4, p5) -- Line: 47
    local Parent = p4.Parent;

    while Parent and Parent ~= p5 do
        if Parent:GetAttribute("Transformed") then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

function u3.collect(p6) -- Line: 58
    -- upvalues: hasTransformedAncestor (copy), Clock (copy)
    local v7 = {};

    for _, descendant in ipairs(p6:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") and not hasTransformedAncestor(descendant, p6) then
            local v8 = {
                emitter = descendant
            };
            local v9 = {};
            local v10 = tonumber(descendant:GetAttribute("EmitDelay")) or 0;
            v9.delay = math.max(v10, 0);
            v9.duration = Clock.maxDuration(descendant:GetAttribute("EmitDuration"));
            v9.life = descendant.Lifetime.Max;
            v8.timing = v9;
            v8.base = {
                rate = descendant.Rate,
                size = descendant.Size,
                transparency = descendant.Transparency,
                timeScale = descendant.TimeScale,
                brightness = descendant.Brightness,
                color = descendant.Color,
                spread = descendant.SpreadAngle,
                lightInfluence = descendant.LightInfluence,
                lightEmission = descendant.LightEmission
            };
            table.insert(v7, v8);
        end;
    end;

    return v7;
end;

local function newAsked(p11, p12, p13, p14) -- Line: 86
    -- upvalues: Clock (copy)
    local v15 = {
        rate = 1,
        scale = 1,
        timescale = 1,
        brightness = 1,
        spreadX = 0,
        spreadY = 0,
        lightInfluence = 0,
        lightEmission = 0,
        look = nil,
        colorStamp = 0,
        transparency = 0,
        kind = p11,
        fadeKind = p14
    };
    local v16 = {};
    local v17 = tonumber(p12:GetAttribute("EmitDelay")) or 0;
    v16.delay = math.max(v17, 0);
    v16.duration = Clock.maxDuration(p12:GetAttribute("EmitDuration"));
    v16.life = p13;
    v15.timing = v16;

    return v15;
end;

function u3.collectLines(p18) -- Line: 109
    -- upvalues: Lines (copy), hasTransformedAncestor (copy), newAsked (copy)
    local v19 = {};

    for _, descendant in ipairs(p18:GetDescendants()) do
        local v20 = Lines.kindOf(descendant);

        if v20 and not (descendant:GetAttribute("Transformed") or hasTransformedAncestor(descendant, p18)) then
            local v21 = newAsked(v20, descendant, v20 ~= "Trail" and 0 or descendant.Lifetime, v20);
            v21.line = descendant;
            v21.base = Lines.base(descendant, v20);
            v21.state = {};
            table.insert(v19, v21);
        end;
    end;

    return v19;
end;

local function surfaceKind(p22) -- Line: 128
    return (p22:IsA("BasePart") or p22:IsA("Decal")) and "Part" or ((p22:IsA("Light") or p22:IsA("Highlight")) and "Effect" or nil);
end;

function u3.collectSurfaces(u23, u24) -- Line: 138
    -- upvalues: hasTransformedAncestor (copy)
    local u25 = {};

    local function take(p26) -- Line: 140
        -- upvalues: u24 (copy), hasTransformedAncestor (ref), u23 (copy), u25 (copy)
        local v27 = (p26:IsA("BasePart") or p26:IsA("Decal")) and "Part" or ((p26:IsA("Light") or p26:IsA("Highlight")) and "Effect" or nil);

        if not v27 or u24 and u24[p26] or hasTransformedAncestor(p26, u23) then
            return;
        end;

        local v28 = {};

        if p26:IsA("Light") then
            v28.brightness = p26.Brightness;
        elseif p26:IsA("Highlight") then
            v28.fill = p26.FillTransparency;
            v28.outline = p26.OutlineTransparency;
        else
            v28.transparency = p26.Transparency;
        end;

        table.insert(u25, {
            surface = p26,
            kind = v27,
            base = v28
        });
    end;

    take(u23);

    for _, descendant in ipairs(u23:GetDescendants()) do
        take(descendant);
    end;

    return u25;
end;

local function fadeSurface(p29, p30) -- Line: 163
    -- upvalues: Fade (copy)
    if not Fade.moved(p29.appliedFade or 0, p30) then
        return;
    end;

    p29.appliedFade = p30;
    local surface = p29.surface;
    local base = p29.base;

    if base.brightness then
        surface.Brightness = Fade.light(base.brightness, p30);

        return;
    end;

    if not base.fill then
        surface.Transparency = Fade.number(base.transparency, p30);

        return;
    end;

    surface.FillTransparency = Fade.number(base.fill, p30);
    surface.OutlineTransparency = Fade.number(base.outline, p30);
end;

function u3.collectCarried(p31, u32, u33) -- Line: 180
    -- upvalues: Lines (copy), Fade (copy), newAsked (copy)
    local u34 = {};
    local u35 = {};

    local function visit(p36) -- Line: 183
        -- upvalues: u32 (copy), Lines (ref), u33 (copy), Fade (ref), newAsked (ref), u34 (copy), u35 (copy), visit (copy)
        for _, child in ipairs(p36:GetChildren()) do
            if child:GetAttribute("Transformed") then
                local v37 = u32(child);
                local v38 = typeof(v37) ~= "NumberRange" and 0 or v37.Max;
                local v39 = Lines.kindOf(child) or "Mesh";
                local v40 = child:GetAttribute("IsForce") == true and "Reactor" or v39;
                local v41;

                if u33 then
                    v41 = Fade.KIND_OF_TYPE[u33(child)];
                elseif v40 == "Reactor" then
                    v41 = nil;
                else
                    v41 = v40;
                end;

                local v42 = newAsked(v40, child, v38, v41);
                v42.item = child;

                if child:GetAttribute("IsContainer") == true then
                    v42.isContainer = true;
                    v42.fadeByKind = {};
                    v42.fadeStamp = 0;
                end;

                table.insert(u34, v42);
                u35[child] = v42;
            else
                visit(child);
            end;
        end;
    end;

    visit(p31);

    return u34, u35;
end;

local function isNeutral(p43, p44) -- Line: 219
    for _, v in ipairs(p43.Keypoints) do
        if v.Value ~= p44 or v.Envelope ~= 0 then
            return false;
        end;
    end;

    return true;
end;

function u3.activeGraphs(p45) -- Line: 228
    -- upvalues: ContainerDriveGraphs (copy)
    local v46 = {};

    for i, v in pairs(ContainerDriveGraphs) do
        local v47 = p45[i];
        local v48 = v == "multiply" and 1 or 0;

        if v47 then
            local v49 = i;
            local v50 = true;

            for _, v2 in ipairs(v47.Keypoints) do
                if v2.Value ~= v48 or v2.Envelope ~= 0 then
                    v50 = false;
                    break;
                end;
            end;

            if not v50 then
                v46[v49] = v47;
            end;
        end;
    end;

    return v46;
end;

function u3.lowestTimescale(p51) -- Line: 243
    local v52 = 1;
    local DriveTimescale = p51.DriveTimescale;

    if DriveTimescale then
        for _, v in ipairs(DriveTimescale.Keypoints) do
            local math_max_ret = math.max(v.Value - v.Envelope, 0);
            v52 = math.min(v52, math_max_ret);
        end;
    end;

    return v52;
end;

function u3.slowestTimescale(p53, p54) -- Line: 254
    -- upvalues: u3 (copy)
    local v55 = u3.lowestTimescale(p54);
    local v56 = 1;

    for _, v in ipairs(p53) do
        v56 = math.min(v56, v.base.timeScale * v55);
    end;

    return v56;
end;

function u3.colorGraph(p57, p58) -- Line: 263
    -- upvalues: Colors (copy)
    if typeof(p57) == "ColorSequence" and not Colors.isNeutral(p57, p58) then
        return p57;
    end;

    return nil;
end;

local function colorMoved(p59, p60) -- Line: 270
    return (math.abs(p60.R - p59.R) > 0.0078125 or math.abs(p60.G - p59.G) > 0.0078125) and true or math.abs(p60.B - p59.B) > 0.0078125;
end;

function u3.fadeFor(p61, p62, p63) -- Line: 274
    -- upvalues: Fade (copy)
    local v64 = 0;
    local v65 = p61.Skips and p61.Skips[p62];

    if not (v65 and v65.DriveTransparency) then
        v64 = math.clamp(p63.DriveTransparency or 0, 0, 1);
    end;

    local _outer = p61._outer;
    local v66 = _outer and _outer.fadeByKind and _outer.fadeByKind[p62];

    if v66 then
        return Fade.combine(v64, v66);
    end;

    return v64;
end;

function u3.apply(p67, p68, p69) -- Line: 288
    -- upvalues: u1 (copy), u3 (copy), Fade (copy), Lines (copy), Colors (copy)
    local emitter = p67.emitter;
    local base = p67.base;
    local v70 = u1;

    if p69 and p69.Skips then
        v70 = p69.Skips.Emitter;
    end;

    if p69 then
        local v71 = u3.fadeFor(p69, "Emitter", p68);

        if Fade.moved(p67.appliedFade or 0, v71) then
            p67.appliedFade = v71;
            emitter.Transparency = Fade.sequence(base.transparency, v71);
        end;
    end;

    local DriveRate = p68.DriveRate;

    if DriveRate and not v70.DriveRate then
        emitter.Rate = base.rate * math.max(DriveRate, 0);
    end;

    local DriveScale = p68.DriveScale;

    if DriveScale and not v70.DriveScale then
        local math_max_ret = math.max(DriveScale, 0);
        local appliedScale = p67.appliedScale;

        if appliedScale == nil or math.abs(math_max_ret - appliedScale) > math.max(appliedScale, 0.005) * 0.005 then
            p67.appliedScale = math_max_ret;
            emitter.Size = Lines.scaled(base.size, math_max_ret);
        end;
    end;

    local DriveTimescale = p68.DriveTimescale;

    if DriveTimescale and not v70.DriveTimescale then
        emitter.TimeScale = math.clamp(base.timeScale * DriveTimescale, 0, 1);
    end;

    local DriveBrightness = p68.DriveBrightness;

    if DriveBrightness and not v70.DriveBrightness then
        emitter.Brightness = base.brightness * math.max(DriveBrightness, 0);
    end;

    local v72;

    if p69 then
        v72 = p69._color;
    else
        v72 = p69;
    end;

    if v72 and not v70.DriveColor then
        local appliedColor = p67.appliedColor;

        if appliedColor == nil or (math.abs(v72.R - appliedColor.R) > 0.0078125 or math.abs(v72.G - appliedColor.G) > 0.0078125 or math.abs(v72.B - appliedColor.B) > 0.0078125) then
            p67.appliedColor = v72;
            emitter.Color = Colors.apply(base.color, v72, p69.ColorMode, p69.ColorReference);
        end;
    end;

    local DriveSpreadX = p68.DriveSpreadX;
    local DriveSpreadY = p68.DriveSpreadY;

    if (DriveSpreadX or DriveSpreadY) and not v70.DriveSpreadX then
        emitter.SpreadAngle = Vector2.new(base.spread.X + (DriveSpreadX or 0), base.spread.Y + (DriveSpreadY or 0));
    end;

    local DriveLightInfluence = p68.DriveLightInfluence;

    if DriveLightInfluence and not v70.DriveLightInfluence then
        emitter.LightInfluence = math.clamp(base.lightInfluence + DriveLightInfluence, 0, 1);
    end;

    local DriveLightEmission = p68.DriveLightEmission;

    if DriveLightEmission and not v70.DriveLightEmission then
        emitter.LightEmission = math.clamp(base.lightEmission + DriveLightEmission, 0, 1);
    end;
end;

local function sampleAt(p73, p74) -- Line: 355
    -- upvalues: Graph (copy)
    if p73._sampledPosition == p74 then
        return;
    end;

    p73._sampledPosition = p74;
    local _values = p73._values;

    for i, v in pairs(p73.ActiveGraphs) do
        _values[i] = Graph.QueryPointsWithTime(p74, v, p73.Seeds[i]);
    end;

    if p73.ColorGraph then
        p73._color = Graph.QueryColorPointWithTime(p74, p73.ColorGraph);
    end;
end;

local function ask(p75, p76, p77) -- Line: 369
    -- upvalues: u1 (copy), Colors (copy), u3 (copy), Fade (copy)
    local v78 = u1;

    if p77.Skips then
        v78 = p77.Skips[p75.kind or "Mesh"] or u1;
    end;

    p75.rate = 1;
    p75.scale = 1;
    p75.timescale = 1;
    p75.brightness = 1;
    p75.spreadX = 0;
    p75.spreadY = 0;
    p75.lightInfluence = 0;
    p75.lightEmission = 0;
    local v79;

    if p76.DriveTimescale == nil then
        v79 = false;
    else
        v79 = not v78.DriveTimescale;
    end;

    p75.slowed = v79;

    if not v78.DriveLightInfluence then
        p75.lightInfluence = p76.DriveLightInfluence or 0;
    end;

    if not v78.DriveLightEmission then
        p75.lightEmission = p76.DriveLightEmission or 0;
    end;

    if not v78.DriveRate then
        p75.rate = math.max(p76.DriveRate or 1, 0);
    end;

    if not v78.DriveScale then
        p75.scale = math.max(p76.DriveScale or 1, 0);
    end;

    if not v78.DriveTimescale then
        p75.timescale = p76.DriveTimescale or 1;
    end;

    if not v78.DriveBrightness then
        p75.brightness = math.max(p76.DriveBrightness or 1, 0);
    end;

    if not v78.DriveSpreadX then
        p75.spreadX = p76.DriveSpreadX or 0;
        p75.spreadY = p76.DriveSpreadY or 0;
    end;

    local _color = p77._color;

    if v78.DriveColor then
        _color = nil;
    end;

    if _color then
        if p75.asked == nil then
            p75.asked = _color;
            p75.look = Colors.prepare(p75.look or {}, _color, p77.ColorMode, p77.ColorReference);
            p75.colorStamp = p75.colorStamp + 1;
        else
            local asked = p75.asked;

            if (math.abs(_color.R - asked.R) > 0.0078125 or math.abs(_color.G - asked.G) > 0.0078125) and true or math.abs(_color.B - asked.B) > 0.0078125 then
                p75.asked = _color;
                p75.look = Colors.prepare(p75.look or {}, _color, p77.ColorMode, p77.ColorReference);
                p75.colorStamp = p75.colorStamp + 1;
            end;
        end;
    end;

    p75.transparency = 0;

    if p75.fadeKind then
        p75.transparency = u3.fadeFor(p77, p75.fadeKind, p76);
    end;

    local fadeByKind = p75.fadeByKind;

    if fadeByKind then
        local v80 = false;

        for _, v in ipairs(Fade.KINDS) do
            local v81 = u3.fadeFor(p77, v, p76);

            if fadeByKind[v] ~= v81 then
                fadeByKind[v] = v81;
                v80 = true;
            end;
        end;

        if v80 then
            p75.fadeStamp = p75.fadeStamp + 1;
        end;
    end;
end;

local function driveLine(p82, p83) -- Line: 434
    -- upvalues: ask (copy), Lines (copy)
    p82.play = p83;
    ask(p82, p83._values, p83);
    Lines.write(p82.line, p82.kind, p82.base, p82, p82.state);
end;

local function driveAdopted(p84, p85, p86) -- Line: 440
    -- upvalues: ask (copy), Lines (copy), u3 (copy), fadeSurface (copy)
    local v87 = 1;

    while v87 <= #p84 do
        local v88 = p84[v87];

        if (v88.emitter or (v88.line or v88.surface)).Parent == nil then
            p84[v87] = p84[#p84];
            p84[#p84] = nil;
        else
            if v88.line and (p85 or v88.kind == "Trail") then
                v88.play = p86;
                ask(v88, p86._values, p86);
                Lines.write(v88.line, v88.kind, v88.base, v88, v88.state);
            elseif p85 and v88.emitter then
                u3.apply(v88, p86._values, p86);
            elseif p85 and v88.surface then
                fadeSurface(v88, u3.fadeFor(p86, v88.kind, p86._values));
            end;

            v87 = v87 + 1;
        end;
    end;
end;

function u3.stream(p89, p90, p91) -- Line: 461
    if p89 then
        return p90 * p89.rate, p91 * math.max(p89.timescale, 0);
    end;

    return p90, p91;
end;

function u3.adopt(p92, p93) -- Line: 468
    -- upvalues: u3 (copy), u2 (copy), sampleAt (copy), ask (copy), Lines (copy), fadeSurface (copy)
    local v94;

    if p92 then
        v94 = p92.play;
    else
        v94 = p92;
    end;

    if not (v94 and (not v94._released and v94._drives)) then
        return 0;
    end;

    if p93.IsAnimate or (p93.Type == "Container" or not p93.VisualPart) then
        return 0;
    end;

    local VisualPart = p93.VisualPart;
    local v95 = u3.collect(VisualPart);
    local v96 = u3.collectLines(VisualPart);
    local v97;

    if p93.Type == "Part" then
        v97 = {
            [VisualPart] = true
        };

        for _, child in ipairs(VisualPart:GetChildren()) do
            if child:IsA("Decal") then
                v97[child] = true;
            end;
        end;
    else
        v97 = nil;
    end;

    local v98 = u2;

    if v94._fades then
        v98 = u3.collectSurfaces(VisualPart, v97);
    end;

    if #v95 + #v96 + #v98 == 0 then
        return 0;
    end;

    sampleAt(v94, p92.position or 0);
    p92.emitters = p92.emitters or {};

    for _, v in ipairs(v95) do
        u3.apply(v, v94._values, v94);
        table.insert(p92.emitters, v);
    end;

    p92.lines = p92.lines or {};

    for _, v in ipairs(v96) do
        v.timing = p92.timing;
        v.play = v94;
        ask(v, v94._values, v94);
        Lines.write(v.line, v.kind, v.base, v, v.state);
        table.insert(p92.lines, v);
    end;

    p92.surfaces = p92.surfaces or {};

    for _, v in ipairs(v98) do
        fadeSurface(v, u3.fadeFor(v94, v.kind, v94._values));
        table.insert(p92.surfaces, v);
    end;

    p93._noPool = true;

    return #v95 + #v96 + #v98;
end;

function u3.step(p99, p100) -- Line: 516
    -- upvalues: Clock (copy), sampleAt (copy), u3 (copy), ask (copy), Lines (copy), u2 (copy), fadeSurface (copy), driveAdopted (copy)
    p99._stepAt = p100;
    local _outer = p99._outer;
    local v101;

    if _outer and _outer.fadeStamp ~= p99._outerStamp then
        p99._outerStamp = _outer.fadeStamp;
        v101 = true;
    else
        v101 = false;
    end;

    for _, v in ipairs(p99.Driven) do
        local v102 = Clock.position(p99.Mode, p100, p99.ContainerLife, v.timing);

        if v101 or v102 ~= v.position then
            v.position = v102;
            sampleAt(p99, v102);
            u3.apply(v, p99._values, p99);
        end;
    end;

    for _, v in ipairs(p99.Lines) do
        local v103 = Clock.position(p99.Mode, p100, p99.ContainerLife, v.timing);

        if v101 or (v103 ~= v.position or v.kind == "Trail") then
            v.position = v103;
            sampleAt(p99, v103);
            v.play = p99;
            ask(v, p99._values, p99);
            Lines.write(v.line, v.kind, v.base, v, v.state);
        end;
    end;

    for _, v in ipairs(p99.Surfaces or u2) do
        local v104 = Clock.position(p99.Mode, p100, p99.ContainerLife, p99.SurfaceTiming);

        if v101 or v104 ~= v.position then
            v.position = v104;
            sampleAt(p99, v104);
            fadeSurface(v, u3.fadeFor(p99, v.kind, p99._values));
        end;
    end;

    for _, v in ipairs(p99.Carried) do
        local v105 = Clock.position(p99.Mode, p100, p99.ContainerLife, v.timing);
        local v106 = v101 or v105 ~= v.position;

        if v106 then
            v.position = v105;
            sampleAt(p99, v105);
            ask(v, p99._values, p99);
        end;

        if v.emitters then
            driveAdopted(v.emitters, v106, p99);
        end;

        if v.surfaces then
            if not v106 then
                sampleAt(p99, v105);
            end;

            driveAdopted(v.surfaces, v106, p99);
        end;

        if v.lines then
            if not v106 then
                sampleAt(p99, v105);
            end;

            driveAdopted(v.lines, v106, p99);
        end;
    end;
end;

return u3;