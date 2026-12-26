-- ModuleScript: BeamLightning
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/BeamLightning

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local u1 = {};
u1.__index = u1;
local script_Bezier = require(script.Bezier);
local script_Tweening = require(script.Tweening);
local script_LoopService = require(script.LoopService);
local script_BeamLightningCache = require(script.BeamLightningCache);
local Beams = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Caches")).Beams;

local function CreateAttachment(p2, p3) -- Line: 13
    -- upvalues: script_BeamLightningCache (copy)
    local Attachment = script_BeamLightningCache.GetAttachment(p2);
    Attachment.Name = p3;
    Attachment.Visible = false;

    return Attachment;
end;

local function AlignAttachments(p4, p5, p6, p7) -- Line: 20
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

local function AlignAttachmentsV2(p10, p11, p12, p13, p14, p15) -- Line: 34
    -- upvalues: script_Tweening (copy)
    for i = 1, #p11 - (p15 and 1 or 0) do
        script_Tweening.TweenProperty(p10[i], p12, p13, p14, {
            WorldPosition = p11[i + (p15 and 1 or 0)]
        }):Play();
        local _ = i;
    end;

    return p10;
end;

local function MakeBeam(p16, p17, p18, p19, p20, p21, p22) -- Line: 41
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
    local v23;

    if p20 == nil then
        v23 = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 0) });
    else
        v23 = p20.Transparency;
    end;

    Beam.Transparency = v23;
    Beam.Brightness = p20 == nil and 3 or p20.Brightness;
    local v24;

    if p20 == nil then
        v24 = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(109, 192, 255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(109, 192, 255)) });
    else
        v24 = p20.Color;
    end;

    Beam.Color = v24;
    Beam.LightEmission = p20 == nil and 0 or p20.LightEmission;
    Beam.LightInfluence = p20 == nil and 0 or p20.LightInfluence;
    Beam.TextureLength = p20 == nil and 1 or p20.TextureLength;
    Beam.TextureSpeed = p20 == nil and 1 or p20.TextureSpeed;
    Beam.Name = "Beam" .. p22 .. "-" .. tostring(p22 + 1);

    return Beam;
end;

local function ConnectBeams(p25, p26, p27, p28, p29, p30) -- Line: 62
    -- upvalues: MakeBeam (copy), Beams (copy)
    local math_floor_ret = math.floor(#p29 / 2);
    local v31 = (p27 - p26) / math_floor_ret;
    local v32 = (p27 - p28) / (#p29 - math_floor_ret - 1);
    local v33 = {};

    for i = 1, #p29 - 1 do
        local v34, v35;

        if i <= math_floor_ret then
            v34 = p26 + v31 * (i - 1);
            v35 = p26 + v31 * i;
        else
            local v36 = i - math_floor_ret;
            v34 = p27 - v32 * (v36 - 1);
            v35 = p27 - v32 * v36;
        end;

        local v37 = MakeBeam(p29[i], p29[i + 1], v34, v35, p30, Beams, i);
        table.insert(v33, v37);
        local _ = i;
    end;

    return v33;
end;

local function ScramblePoints(p38, p39, p40, p41) -- Line: 91
    local CFrame_lookAt_ret = CFrame.lookAt(p39.Position, p40.Position);
    local v42 = CFrame_lookAt_ret.RightVector * (math.random(-50, 50) * 0.1 * p41) + CFrame_lookAt_ret.UpVector * (math.random(-50, 50) * 0.1 * p41) + CFrame_lookAt_ret.LookVector * (math.random(-20, 20) * 0.1 * p41);

    for i, v in pairs(p38) do
        if i ~= 1 and i ~= #p38 then
            p38[i] = v + v42;
        end;
    end;

    return p38;
end;

function u1.new(p43: userdata, p44: userdata, p45: number, p46: number, p47, p48: number, p49: number, p50: number, p51: number, p52: string, p53: string, p54: number, p55: number, p56: number, p57: any) -- Line: 103
    -- upvalues: u1 (copy), script_Bezier (copy), ScramblePoints (copy), AlignAttachments (copy), AlignAttachmentsV2 (copy), ConnectBeams (copy)
    local v58 = setmetatable({}, u1);
    v58.Attachments = {};
    v58.Part1 = p43;
    v58.Part2 = p44;
    v58.MidPointCF = p47;
    v58.Beams = {};
    v58.BeamFolder = {};
    v58.Curve1Attachments = {};
    v58.Curve2Attachments = {};

    if p43 == nil or (p44 == nil or (typeof(p43) ~= "Instance" or typeof(p44) ~= "Instance")) then
        error("PART1 OR PART2 DO NOT MEET THE REQUIREMENTS OF A PART");
    end;

    v58.Segments = p45 or 5;
    v58.CurveSize = p46 or 5;
    v58.MidPointCF = p47 or CFrame.new(0, 0, 0);
    v58.TweenTime = p51 or 1;
    v58.EasingStyle = p52 or "Quad";
    v58.EasingDirection = p53 or "Out";
    v58.Intensity = p55 or 1;
    local Magnitude = (p43.Position - p44.Position).Magnitude;
    local CFrame_lookAt_ret = CFrame.lookAt(p43.Position, p44.Position);
    v58.MidPoint = (CFrame_lookAt_ret * CFrame.new(0, 0, -Magnitude / 2) * v58.MidPointCF).Position;
    local v59 = p56 or math.random(-180, 180);
    local v60;

    if math.floor(v58.Segments) % 2 == 0 then
        v60 = v58.Segments / 2 - 1;
    else
        v60 = math.floor(v58.Segments / 2);
    end;

    local v61 = {
        CurvePoint1 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(v59))) * CFrame.new(0, v58.CurveSize, -Magnitude / 4),
        CurvePoint2 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(v59))) * CFrame.new(0, -v58.CurveSize, -Magnitude / 2 + -Magnitude / 4)
    };
    local v62 = math.random(11, 22) * 0.1;
    local v63 = math.random(11, 22) * 0.1;
    local v64 = {
        CurvePoint1 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(v59))) * CFrame.new(0, v58.CurveSize * v62, -Magnitude / 4),
        CurvePoint2 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(v59))) * CFrame.new(0, -v58.CurveSize * v63, -Magnitude / 2 + -Magnitude / 4)
    };
    local v65 = { p43.Position, v61.CurvePoint1.Position, v58.MidPoint };
    local v66 = { v58.MidPoint, v61.CurvePoint2.Position, p44.Position };
    local v67 = { p43.Position, v64.CurvePoint1.Position, v58.MidPoint };
    local v68 = { v58.MidPoint, v64.CurvePoint2.Position, p44.Position };
    local v69 = script_Bezier.GenerateBezierPoints(v65, v60);
    local v70 = ScramblePoints(script_Bezier.GenerateBezierPoints(v67, v60), p43, p44, v58.Intensity);
    v58.Curve1Attachments = AlignAttachments(v69, workspace.Terrain);
    AlignAttachmentsV2(v58.Curve1Attachments, v70, v58.TweenTime, v58.EasingStyle, v58.EasingDirection);
    local v71 = script_Bezier.GenerateBezierPoints(v66, v60);
    local v72 = ScramblePoints(script_Bezier.GenerateBezierPoints(v68, v60), p43, p44, v58.Intensity);
    v58.Curve2Attachments = AlignAttachments(v71, workspace.Terrain, v60, true);
    AlignAttachmentsV2(v58.Curve2Attachments, v72, v58.TweenTime, v58.EasingStyle, v58.EasingDirection, true);
    v58:AddAttachments();
    v58.Beams = ConnectBeams(p43, p48 or 0, p49 or 1, p50 or 0, v58.Attachments, p57);

    return v58;
end;

function u1.PulseLoop(u73, u74) -- Line: 177
    -- upvalues: script_LoopService (copy), script_Bezier (copy), ScramblePoints (copy), AlignAttachmentsV2 (copy), script_Tweening (copy)
    u73.LightningLoop = script_LoopService.LoopWithFunctions(u74, {
        {
            Iterations = 1,

            Function = function() -- Line: 179, Name: Function
                -- upvalues: u73 (copy), script_Bezier (ref), ScramblePoints (ref), AlignAttachmentsV2 (ref), u74 (copy)
                local CFrame_lookAt_ret = CFrame.lookAt(u73.Part1.Position, u73.Part2.Position);
                local Magnitude = (u73.Part1.Position - u73.Part2.Position).Magnitude;
                local math_random_ret = math.random(-180, 180);
                local v75;

                if math.floor(u73.Segments) % 2 == 0 then
                    v75 = u73.Segments / 2 - 1;
                else
                    v75 = math.floor(u73.Segments / 2);
                end;

                local v76 = math.random(11, 22) * 0.1;
                local v77 = math.random(11, 22) * 0.1;
                local v78 = u73;
                v78.MidPoint = v78.MidPoint + (CFrame_lookAt_ret.RightVector * (math.random(-50, 50) * 0.1) + CFrame_lookAt_ret.UpVector * (math.random(-50, 50) * 0.1) + CFrame_lookAt_ret.LookVector * (math.random(-20, 20) * 0.1));
                local v79 = {
                    CurvePoint1 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(math_random_ret))) * CFrame.new(0, u73.CurveSize * v76, -Magnitude / 4),
                    CurvePoint2 = CFrame_lookAt_ret * CFrame.Angles(0, 0, (math.rad(math_random_ret))) * CFrame.new(0, -u73.CurveSize * v77, -Magnitude / 2 + -Magnitude / 4)
                };
                local v80 = { u73.Part1.Position, v79.CurvePoint1.Position, u73.MidPoint };
                local v81 = { u73.MidPoint, v79.CurvePoint2.Position, u73.Part2.Position };
                local v82 = ScramblePoints(script_Bezier.GenerateBezierPoints(v80, v75), u73.Part1, u73.Part2, u73.Intensity);
                AlignAttachmentsV2(u73.Curve1Attachments, v82, u74 * 1.5, "Linear", "In");
                local v83 = ScramblePoints(script_Bezier.GenerateBezierPoints(v81, v75), u73.Part1, u73.Part2, u73.Intensity);
                AlignAttachmentsV2(u73.Curve2Attachments, v83, u74 * 1.5, "Linear", "In", true);
            end
        }
    });
    u73.BeamLoop = script_LoopService.LoopWithFunctions(0.1, {
        {
            Iterations = 1,

            Function = function() -- Line: 212, Name: Function
                -- upvalues: u73 (copy), script_Tweening (ref)
                for _, v in pairs(u73.Beams) do
                    local Width0 = v.Width0;
                    local Width1 = v.Width1;
                    script_Tweening.TweenProperty(v, 0.05, "Quad", "Out", {
                        Width0 = v.Width0 / 4,
                        Width1 = v.Width0 / 4
                    }):Play();
                    task.delay(0.05, function() -- Line: 216
                        -- upvalues: script_Tweening (ref), v (copy), Width0 (copy), Width1 (copy)
                        script_Tweening.TweenProperty(v, 0.05, "Quad", "Out", {
                            Width0 = Width0,
                            Width1 = Width1
                        }):Play();
                    end);
                end;
            end
        }
    });
end;

function u1.Destroy(u84, p85, p86, p87, p88) -- Line: 224
    -- upvalues: script_Tweening (copy), script_BeamLightningCache (copy)
    local v89 = p87 or "Quad";
    local v90 = p88 or "Out";

    if u84.LightningLoop then
        u84.LightningLoop:EndLoop();
    end;

    for _, v in pairs(u84.Beams) do
        script_Tweening.TweenProperty(v, p85 or 1, v89, v90, {
            Width0 = 0,
            Width1 = 0
        }):Play();
        task.delay(p85 or 1, function() -- Line: 232
            -- upvalues: v (copy)
            v.Enabled = false;
        end);
        task.delay(p86 or 1, function() -- Line: 236
            -- upvalues: script_BeamLightningCache (ref), v (copy)
            script_BeamLightningCache.ReturnBeam(v);
        end);
    end;

    u84.Beams = nil;
    u84.Curve1Attachments = nil;
    u84.Curve2Attachments = nil;
    task.delay(p86 or 1, function() -- Line: 245
        -- upvalues: u84 (ref), script_BeamLightningCache (ref)
        for _, v in pairs(u84.Attachments) do
            script_BeamLightningCache.ReturnAttachment(v);
        end;

        u84.Attachments = nil;
        table.clear(u84);
        u84 = nil;
    end);
end;

function u1.AddAttachments(p91) -- Line: 255
    for _, v in pairs(p91.Curve1Attachments) do
        table.insert(p91.Attachments, v);
    end;

    for _, v in pairs(p91.Curve2Attachments) do
        table.insert(p91.Attachments, v);
    end;
end;

return u1;