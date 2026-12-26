-- ModuleScript: Lines
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Container/Lines

-- Decompiled with Potassium's decompiler.

local Clock = require(script.Parent.Clock);
local Colors = require(script.Parent.Colors);
local Fade = require(script.Parent.Fade);
local Graph = require(script.Parent.Parent.Graph);
local u8 = {
    kindOf = function(p1) -- Line: 63, Name: kindOf
        return p1:IsA("Beam") and "Beam" or (p1:IsA("Trail") and "Trail" or nil);
    end,

    base = function(p2, p3) -- Line: 73, Name: base
        local v4 = {
            brightness = p2.Brightness,
            lightInfluence = p2.LightInfluence,
            lightEmission = p2.LightEmission,
            color = p2.Color,
            transparency = p2.Transparency
        };

        if p3 ~= "Beam" then
            v4.widthScale = p2.WidthScale;
            v4.lifetime = p2.Lifetime;

            return v4;
        end;

        v4.width0 = p2.Width0;
        v4.width1 = p2.Width1;
        v4.curveSize0 = p2.CurveSize0;
        v4.curveSize1 = p2.CurveSize1;
        v4.textureSpeed = p2.TextureSpeed;

        return v4;
    end,

    scaled = function(p5, p6) -- Line: 94, Name: scaled
        local v7 = {};

        for i, v in ipairs(p5.Keypoints) do
            v7[i] = NumberSequenceKeypoint.new(v.Time, v.Value * p6, v.Envelope * p6);
        end;

        return NumberSequence.new(v7);
    end
};

local function timescaleAt(p9, p10) -- Line: 102
    -- upvalues: Clock (copy), Graph (copy)
    local play = p9.play;
    local v11 = Clock.position(play.Mode, p10, play.ContainerLife, p9.timing);
    local v12 = Graph.QueryPointsWithTime(v11, play.ActiveGraphs.DriveTimescale, play.Seeds.DriveTimescale);

    return math.max(v12, 0);
end;

function u8.lifetimeAhead(p13, p14, p15) -- Line: 108
    -- upvalues: Clock (copy), Graph (copy)
    local v16 = p14.play._stepAt or 0;

    if p13.aheadFor ~= p15 or v16 < p13.nowSlice * 0.03333333333333333 then
        p13.aheadFor = p15;
        p13.nowSlice = math.floor(v16 / 0.03333333333333333);
        p13.nowSum = 0;
        p13.endSlice = p13.nowSlice;
        p13.endSum = 0;
    end;

    while (p13.nowSlice + 1) * 0.03333333333333333 <= v16 do
        local nowSum = p13.nowSum;
        local play = p14.play;
        local v17 = Clock.position(play.Mode, (p13.nowSlice + 0.5) * 0.03333333333333333, play.ContainerLife, p14.timing);
        local v18 = Graph.QueryPointsWithTime(v17, play.ActiveGraphs.DriveTimescale, play.Seeds.DriveTimescale);
        p13.nowSum = nowSum + math.max(v18, 0) * 0.03333333333333333;
        p13.nowSlice = p13.nowSlice + 1;
    end;

    local nowSum = p13.nowSum;
    local v19 = v16 - p13.nowSlice * 0.03333333333333333;
    local play = p14.play;
    local v20 = Clock.position(play.Mode, (p13.nowSlice + 0.5) * 0.03333333333333333, play.ContainerLife, p14.timing);
    local v21 = Graph.QueryPointsWithTime(v20, play.ActiveGraphs.DriveTimescale, play.Seeds.DriveTimescale);
    local v22 = nowSum + v19 * math.max(v21, 0);

    if p13.endSlice < p13.nowSlice then
        p13.endSlice = p13.nowSlice;
        p13.endSum = p13.nowSum;
    end;

    while p13.endSum - v22 < p15 and p13.endSlice * 0.03333333333333333 - v16 < 20 do
        local play2 = p14.play;
        local v23 = Clock.position(play2.Mode, (p13.endSlice + 0.5) * 0.03333333333333333, play2.ContainerLife, p14.timing);
        local v24 = Graph.QueryPointsWithTime(v23, play2.ActiveGraphs.DriveTimescale, play2.Seeds.DriveTimescale);
        local math_max_ret = math.max(v24, 0);
        p13.endSum = p13.endSum + math_max_ret * 0.03333333333333333;
        p13.endSlice = p13.endSlice + 1;
        p13.endLast = math_max_ret;
    end;

    local v25 = p13.endSlice * 0.03333333333333333 - v16;
    local v26 = p13.endSum - v22 - p15;
    local v27 = p13.endLast or 0;

    if v26 > 0 and v27 > 0 then
        v25 = v25 - v26 / v27;
    end;

    return math.clamp(v25, 0.01, 20);
end;

local function fadeLine(p28, p29, p30, p31) -- Line: 143
    -- upvalues: Fade (copy)
    if p30 == 0 then
        if p31.faded then
            p31.faded = false;
            p31.fadeFrom = nil;
            p28.Transparency = p29;
        end;

        return;
    end;

    if p31.fadeFrom ~= p29 or Fade.moved(p31.fade, p30) then
        p31.fadeFrom = p29;
        p31.fade = p30;
        p31.fadedSequence = Fade.sequence(p29, p30);
    end;

    p31.faded = true;
    p28.Transparency = p31.fadedSequence;
end;

local function trailLife(p32, p33, p34) -- Line: 161
    -- upvalues: u8 (copy)
    if not p33.slowed then
        return p32.lifetime;
    end;

    local v35 = u8.lifetimeAhead(p34, p33, p32.lifetime);
    local lifetime = p34.lifetime;

    if lifetime and v35 < lifetime then
        if p33.timescale >= 0.25 then
            lifetime = v35;
        end;
    else
        lifetime = v35;
    end;

    p34.lifetime = lifetime;

    return lifetime;
end;

function u8.write(p36, p37, p38, p39, p40) -- Line: 174
    -- upvalues: u8 (copy), Colors (copy), fadeLine (copy)
    local scale = p39.scale;

    if p37 == "Beam" then
        p36.Width0 = p38.width0 * scale;
        p36.Width1 = p38.width1 * scale;

        if p38.curveSize0 then
            p36.CurveSize0 = p38.curveSize0 * scale;
            p36.CurveSize1 = p38.curveSize1 * scale;
        end;

        if p38.textureSpeed then
            p36.TextureSpeed = p38.textureSpeed * p39.timescale;
        end;
    else
        local scale2 = p40.scale;

        if p40.widthFrom ~= p38.widthScale or (scale2 == nil or math.abs(scale - scale2) > math.max(scale2, 0.005) * 0.005) then
            p40.widthFrom = p38.widthScale;
            p40.scale = scale;
            p40.width = u8.scaled(p38.widthScale, scale);
        end;

        p36.WidthScale = p40.width;
        local v41;

        if p39.slowed then
            local v42 = u8.lifetimeAhead(p40, p39, p38.lifetime);
            v41 = p40.lifetime;

            if v41 and v42 < v41 then
                if p39.timescale >= 0.25 then
                    v41 = v42;
                end;
            else
                v41 = v42;
            end;

            p40.lifetime = v41;
        else
            v41 = p38.lifetime;
        end;

        p36.Lifetime = v41;
    end;

    p36.Brightness = p38.brightness * p39.brightness;
    p36.LightInfluence = math.clamp(p38.lightInfluence + p39.lightInfluence, 0, 1);
    p36.LightEmission = math.clamp(p38.lightEmission + p39.lightEmission, 0, 1);
    local look = p39.look;

    if look and p38.color then
        if p40.colorFrom ~= p38.color or p40.colorStamp ~= p39.colorStamp then
            p40.colorFrom = p38.color;
            p40.colorStamp = p39.colorStamp;
            p40.color = Colors.sequence(p38.color, look);
        end;

        p36.Color = p40.color;
    end;

    if p38.transparency then
        fadeLine(p36, p38.transparency, p39.transparency or 0, p40);
    end;
end;

local function hasStates(p43) -- Line: 215
    local v44;

    if p43 == nil then
        v44 = false;
    else
        v44 = #p43 >= 1;
    end;

    return v44;
end;

function u8.driveBeam(p45) -- Line: 219
    -- upvalues: u8 (copy)
    local VisualPart = p45.VisualPart;
    local _driveBase = p45._driveBase;
    local AnimatedProps = p45.AnimatedProps;
    local _driveAuthored = p45._driveAuthored;
    local v46 = p45.ParentScale ~= nil;
    _driveAuthored.width0 = (AnimatedProps.Width0 or v46) and VisualPart.Width0 or _driveBase.width0;
    _driveAuthored.width1 = (AnimatedProps.Width1 or v46) and VisualPart.Width1 or _driveBase.width1;
    _driveAuthored.curveSize0 = (AnimatedProps.CurveSize0 or v46) and VisualPart.CurveSize0 or _driveBase.curveSize0;
    _driveAuthored.curveSize1 = (AnimatedProps.CurveSize1 or v46) and VisualPart.CurveSize1 or _driveBase.curveSize1;
    _driveAuthored.brightness = AnimatedProps.Brightness and VisualPart.Brightness or _driveBase.brightness;
    _driveAuthored.lightInfluence = AnimatedProps.LightInfluence and VisualPart.LightInfluence or _driveBase.lightInfluence;
    _driveAuthored.lightEmission = AnimatedProps.LightEmission and VisualPart.LightEmission or _driveBase.lightEmission;
    _driveAuthored.textureSpeed = nil;

    if not AnimatedProps.TextureSpeed then
        _driveAuthored.textureSpeed = _driveBase.textureSpeed;
    end;

    _driveAuthored.color = _driveBase.color;

    if p45.SkipColor then
        _driveAuthored.color = nil;
    else
        local ColorStates = p45.ColorStates;
        local v47;

        if ColorStates == nil then
            v47 = false;
        else
            v47 = #ColorStates >= 1;
        end;

        if v47 then
            _driveAuthored.color = VisualPart.Color;
        end;
    end;

    _driveAuthored.transparency = _driveBase.transparency;

    if p45.SkipTransparency then
        _driveAuthored.transparency = nil;
    else
        local TransStates = p45.TransStates;
        local v48;

        if TransStates == nil then
            v48 = false;
        else
            v48 = #TransStates >= 1;
        end;

        if v48 then
            _driveAuthored.transparency = VisualPart.Transparency;
        end;
    end;

    u8.write(VisualPart, "Beam", _driveAuthored, p45._drive, p45._driveState);
end;

function u8.driveTrail(p49) -- Line: 251
    -- upvalues: Graph (copy), u8 (copy)
    local VisualPart = p49.VisualPart;
    local _driveBase = p49._driveBase;
    local _driveAuthored = p49._driveAuthored;
    local v50 = not p49.SkipColor;
    _driveAuthored.widthScale = _driveBase.widthScale;

    if v50 then
        local WidthStates = p49.WidthStates;
        local v51;

        if WidthStates == nil then
            v51 = false;
        else
            v51 = #WidthStates >= 1;
        end;

        if v51 then
            _driveAuthored.widthScale = VisualPart.WidthScale;
        end;
    end;

    _driveAuthored.color = _driveBase.color;

    if v50 then
        local ColorStates = p49.ColorStates;
        local v52;

        if ColorStates == nil then
            v52 = false;
        else
            v52 = #ColorStates >= 1;
        end;

        if v52 then
            _driveAuthored.color = VisualPart.Color;
        end;
    else
        _driveAuthored.color = nil;
    end;

    _driveAuthored.transparency = _driveBase.transparency;

    if p49.SkipTransparency then
        _driveAuthored.transparency = nil;
    else
        local TransStates = p49.TransStates;
        local v53;

        if TransStates == nil then
            v53 = false;
        else
            v53 = #TransStates >= 1;
        end;

        if v53 then
            _driveAuthored.transparency = VisualPart.Transparency;
        end;
    end;

    _driveAuthored.lifetime = _driveBase.lifetime;
    local Graphs = p49.Graphs;
    local Seeds = p49.Seeds;
    local v54 = p49.CurrentStep / math.max(p49.TotalKeyFrames, 1);
    _driveAuthored.brightness = _driveBase.brightness;

    if Graphs.Brightness then
        _driveAuthored.brightness = Graph.QueryPointsWithTime(v54, Graphs.Brightness, Seeds.Brightness);
    end;

    _driveAuthored.lightInfluence = _driveBase.lightInfluence;

    if Graphs.LightInfluence then
        _driveAuthored.lightInfluence = Graph.QueryPointsWithTime(v54, Graphs.LightInfluence, Seeds.LightInfluence);
    end;

    _driveAuthored.lightEmission = _driveBase.lightEmission;

    if Graphs.LightEmission then
        _driveAuthored.lightEmission = Graph.QueryPointsWithTime(v54, Graphs.LightEmission, Seeds.LightEmission);
    end;

    u8.write(VisualPart, "Trail", _driveAuthored, p49._drive, p49._driveState);
end;

function u8.carry(p55, p56, p57) -- Line: 292
    -- upvalues: u8 (copy)
    p55._drive = p57;
    p55._driveBase = u8.base(p55.VisualPart, p56);
    p55._driveAuthored = {};
    p55._driveState = {};
    p55._noPool = true;

    if p56 == "Beam" then
        u8.driveBeam(p55);

        return;
    end;

    u8.driveTrail(p55);
end;

return u8;