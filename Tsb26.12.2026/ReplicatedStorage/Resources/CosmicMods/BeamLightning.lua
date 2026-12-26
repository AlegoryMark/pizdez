-- ModuleScript: BeamLightning
-- Path: ReplicatedStorage/Resources/CosmicMods/BeamLightning

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local u1 = {};
u1.__index = u1;
local script_Bezier = require(script.Bezier);
local script_Tweening = require(script.Tweening);
local script_BeamLightningCache = require(script.BeamLightningCache);
local workspace_Terrain = workspace.Terrain;

local function CreateAttachment(p2, p3) -- Line: 14
    -- upvalues: script_BeamLightningCache (copy)
    local Attachment = script_BeamLightningCache.GetAttachment(p2);
    Attachment.Name = p3;
    Attachment.Visible = false;

    return Attachment;
end;

local function AlignAttachments(p4, p5, p6, p7) -- Line: 22
    -- upvalues: script_BeamLightningCache (copy)
    local v8 = {};

    for i = 1, #p4 - (p7 and 1 or 0) do
        local v9 = "Attachment" .. tostring(i + (p6 or 0) + (p7 and 1 or 0));
        local Attachment = script_BeamLightningCache.GetAttachment(p5);
        Attachment.Name = v9;
        Attachment.Visible = false;

        if i == #p4 then
            Attachment.WorldPosition = p4[i];
        else
            Attachment.WorldPosition = p4[i + (p7 and 1 or 0)];
        end;

        table.insert(v8, Attachment);
        local _ = i;
    end;

    return v8;
end;

local function AlignAttachmentsV2(p10, p11, p12, p13, p14, p15) -- Line: 36
    -- upvalues: script_Tweening (copy)
    for i = 1, #p11 - (p15 and 1 or 0) do
        script_Tweening.TweenProperty(p10[i], p12, p13, p14, {
            WorldPosition = p11[i + (p15 and 1 or 0)]
        }):Play();
        local _ = i;
    end;

    return p10;
end;

local _ = require(game.ReplicatedStorage.library).PlayTween;

local function MakeBeam(p16, p17, p18, p19, p20, p21, p22, p23) -- Line: 45
    -- upvalues: script_BeamLightningCache (copy)
    local Beam = script_BeamLightningCache.GetBeam(p21);
    Beam.Enabled = true;
    Beam.Attachment0 = p16;
    Beam.Attachment1 = p17;
    Beam.Width0 = p18;
    Beam.Width1 = p19;
    Beam.Texture = p20 == nil and "" or p20.Texture;
    Beam.Segments = p20 == nil and 3 or p20.Segments;
    Beam.FaceCamera = p20 == nil and true or p20.FaceCamera;
    local v24;

    if p20 == nil then
        v24 = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0) });
    else
        v24 = p20.Transparency;
    end;

    Beam.Transparency = v24;
    Beam.Brightness = p20 == nil and 3 or p20.Brightness;
    local v25;

    if p20 == nil then
        v25 = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(109, 192, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(109, 192, 255)) });
    else
        v25 = p20.Color;
    end;

    Beam.Color = v25;
    Beam.LightEmission = p20 == nil and 0 or p20.LightEmission;
    Beam.LightInfluence = p20 == nil and 0 or p20.LightInfluence;
    Beam.TextureLength = p20 == nil and 1 or p20.TextureLength;
    Beam.TextureSpeed = p20 == nil and 1 or p20.TextureSpeed;
    Beam.Name = "Beam" .. p22 .. "-" .. tostring(p22 + 1);

    return Beam;
end;

local function SliceGradient(p26: userdata, p27: number, p28: number) -- Line: 70
    local v29 = {};
    local Keypoints = p26.Keypoints;

    local function sampleAt(p30) -- Line: 74
        -- upvalues: Keypoints (copy)
        for _, v in ipairs(Keypoints) do
            if math.abs(v.Time - p30) < 0.001 then
                return v.Value;
            end;
        end;

        for i = 1, #Keypoints - 1 do
            local v31 = Keypoints[i];
            local v32 = Keypoints[i + 1];

            if v31.Time <= p30 and p30 <= v32.Time then
                return v31.Value:Lerp(v32.Value, (p30 - v31.Time) / (v32.Time - v31.Time));
            end;

            local _ = i;
        end;

        return Keypoints[#Keypoints].Value;
    end;

    table.insert(v29, ColorSequenceKeypoint.new(0, sampleAt(p27)));

    for _, v in ipairs(Keypoints) do
        if p27 < v.Time and v.Time < p28 then
            table.insert(v29, ColorSequenceKeypoint.new((v.Time - p27) / (p28 - p27), v.Value));
        end;
    end;

    table.insert(v29, ColorSequenceKeypoint.new(1, sampleAt(p28)));

    return ColorSequence.new(v29);
end;

local function ConnectBeams(p33, p34, p35, p36, p37, p38) -- Line: 109
    -- upvalues: MakeBeam (copy), workspace_Terrain (copy), SliceGradient (copy)
    local v39 = #p37 - 1;
    local math_floor_ret = math.floor(#p37 / 2);
    local v40 = (p35 - p34) / math_floor_ret;
    local v41 = (p35 - p36) / (v39 - math_floor_ret);
    local v42 = {};

    for i = 1, v39 do
        local v43, v44;

        if i <= math_floor_ret then
            v43 = p34 + v40 * (i - 1);
            v44 = p34 + v40 * i;
        else
            local v45 = i - math_floor_ret;
            v43 = p35 - v41 * (v45 - 1);
            v44 = p35 - v41 * v45;
        end;

        local v46 = MakeBeam(p37[i], p37[i + 1], v43, v44, p38, workspace_Terrain, i);

        if p38 and (p38.Color and typeof(p38.Color) == "ColorSequence") then
            v46.Color = SliceGradient(p38.Color, (i - 1) / v39, i / v39);
        end;

        table.insert(v42, v46);
        local _ = i;
    end;

    return v42;
end;

local function ScramblePoints(p47, p48, p49, p50) -- Line: 149
    local CFrame_lookAt_ret = CFrame.lookAt(p48.Position, p49.Position);
    local v51 = CFrame_lookAt_ret.RightVector * (math.random(-50, 50) * 0.1 * p50) + CFrame_lookAt_ret.UpVector * (math.random(-50, 50) * 0.1 * p50) + CFrame_lookAt_ret.LookVector * (math.random(-20, 20) * 0.1 * p50);

    for i, v in pairs(p47) do
        if i ~= 1 and i ~= #p47 then
            p47[i] = v + v51;
        end;
    end;

    return p47;
end;

function u1.new(p52: userdata, p53: userdata, p54: number, p55: number, p56, p57: number, p58: number, p59: number, p60: number, p61: string, p62: string, p63: number, p64: number, p65: number, p66: any) -- Line: 161
    -- upvalues: u1 (copy), script_Bezier (copy), ScramblePoints (copy), AlignAttachments (copy), AlignAttachmentsV2 (copy), ConnectBeams (copy)
    local v67 = setmetatable({}, u1);
    v67.Attachments = {};
    v67.Part1 = p52;
    v67.Part2 = p53;
    v67.MidPointCF = p56;
    v67.Beams = {};
    v67.BeamFolder = {};
    v67.Curve1Attachments = {};
    v67.Curve2Attachments = {};

    if p52 == nil or (p53 == nil or (typeof(p52) ~= "Instance" or typeof(p53) ~= "Instance")) then
        error("PART1 OR PART2 DO NOT MEET THE REQUIREMENTS OF A PART");
    end;

    v67.Segments = p54 or 5;
    v67.CurveSize = p55 or 5;
    v67.MidPointCF = p56 or CFrame.new(0, 0, 0);
    v67.TweenTime = p60 or 1;
    v67.EasingStyle = p61 or "Quad";
    v67.EasingDirection = p62 or "Out";
    v67.Intensity = p64 or 1;
    local Magnitude = (p52.Position - p53.Position).Magnitude;
    local CFrame_lookAt_ret = CFrame.lookAt(p52.Position, p53.Position);
    v67.MidPoint = (CFrame_lookAt_ret * CFrame.new(0, 0, -Magnitude / 2) * v67.MidPointCF).Position;
    local v68 = p65 or math.random(-180, 180);
    local v69;

    if math.floor(v67.Segments) % 2 == 0 then
        v69 = v67.Segments / 2 - 1;
    else
        v69 = math.floor(v67.Segments / 2);
    end;

    local v70 = {
        CurvePoint1 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(v68))) * CFrame.new(0, v67.CurveSize, -Magnitude / 4),
        CurvePoint2 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(v68))) * CFrame.new(0, -v67.CurveSize, -Magnitude / 2 + -Magnitude / 4)
    };
    local v71 = math.random(11, 22) * 0.1;
    local v72 = math.random(11, 22) * 0.1;
    local v73 = {
        CurvePoint1 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(v68))) * CFrame.new(0, v67.CurveSize * v71, -Magnitude / 4),
        CurvePoint2 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(v68))) * CFrame.new(0, -v67.CurveSize * v72, -Magnitude / 2 + -Magnitude / 4)
    };
    local v74 = { p52.Position, v70.CurvePoint1.Position, v67.MidPoint };
    local v75 = { v67.MidPoint, v70.CurvePoint2.Position, p53.Position };
    local v76 = { p52.Position, v73.CurvePoint1.Position, v67.MidPoint };
    local v77 = { v67.MidPoint, v73.CurvePoint2.Position, p53.Position };
    local v78 = script_Bezier.GenerateBezierPoints(v74, v69);
    local v79 = ScramblePoints(script_Bezier.GenerateBezierPoints(v76, v69), p52, p53, v67.Intensity);
    v67.Curve1Attachments = AlignAttachments(v78, workspace.Terrain);
    AlignAttachmentsV2(v67.Curve1Attachments, v79, v67.TweenTime, v67.EasingStyle, v67.EasingDirection);
    local v80 = script_Bezier.GenerateBezierPoints(v75, v69);
    local v81 = ScramblePoints(script_Bezier.GenerateBezierPoints(v77, v69), p52, p53, v67.Intensity);
    v67.Curve2Attachments = AlignAttachments(v80, workspace.Terrain, v69, true);
    AlignAttachmentsV2(v67.Curve2Attachments, v81, v67.TweenTime, v67.EasingStyle, v67.EasingDirection, true);
    v67:AddAttachments();
    v67.Beams = ConnectBeams(p52, p57 or 0, p58 or 1, p59 or 0, v67.Attachments, p66);

    return v67;
end;

function u1.Destroy(u82, p83, p84, p85, p86) -- Line: 241
    -- upvalues: script_Tweening (copy), script_BeamLightningCache (copy)
    local v87 = p85 or "Quad";
    local v88 = p86 or "Out";

    if u82.LightningLoop then
        u82.LightningLoop:EndLoop();
    end;

    for _, v in pairs(u82.Beams) do
        script_Tweening.TweenProperty(v, p83 or 1, v87, v88, {
            Width0 = 0,
            Width1 = 0
        }):Play();
        task.delay(p83 or 1, function() -- Line: 249
            -- upvalues: v (copy)
            v.Enabled = false;
        end);
        task.delay(p84 or 1, function() -- Line: 253
            -- upvalues: script_BeamLightningCache (ref), v (copy)
            script_BeamLightningCache.ReturnBeam(v);
        end);
    end;

    u82.Beams = nil;
    u82.Curve1Attachments = nil;
    u82.Curve2Attachments = nil;
    task.delay(p84 or 1, function() -- Line: 262
        -- upvalues: u82 (ref), script_BeamLightningCache (ref)
        for _, v in pairs(u82.Attachments) do
            script_BeamLightningCache.ReturnAttachment(v);
        end;

        u82.Attachments = nil;
        table.clear(u82);
        u82 = nil;
    end);
end;

function u1.AddAttachments(p89) -- Line: 272
    for _, v in pairs(p89.Curve1Attachments) do
        table.insert(p89.Attachments, v);
    end;

    for _, v in pairs(p89.Curve2Attachments) do
        table.insert(p89.Attachments, v);
    end;
end;

return u1;