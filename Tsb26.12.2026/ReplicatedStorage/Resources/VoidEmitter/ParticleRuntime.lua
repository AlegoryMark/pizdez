-- ModuleScript: ParticleRuntime
-- Path: ReplicatedStorage/Resources/VoidEmitter/ParticleRuntime

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local LiveSource = require(script.Parent.Runtime.LiveSource);
local PartCache = require(script.Parent.Runtime.PartCache);
local RayFilter = require(script.Parent.Runtime.RayFilter);
local Surface = require(script.Parent.Runtime.Surface);
local u1 = {};
u1.__index = u1;
local CameraMotion = require(script.Parent.CameraMotion);
local u2 = setmetatable({}, {
    __mode = "k"
});

local function flatten(p3) -- Line: 15
    -- upvalues: u2 (copy)
    local v4 = u2[p3];

    if not v4 then
        local Keypoints = p3.Keypoints;
        local v5 = #Keypoints;
        local table_create_ret = table.create(v5);
        local table_create_ret2 = table.create(v5);
        local v6 = nil;

        for i = 1, v5 do
            local v7 = Keypoints[i];
            local Value = v7.Value;
            table_create_ret[i] = v7.Time;
            table_create_ret2[i] = Value;
            local _ = i;
        end;

        if typeof(p3) == "NumberSequence" then
            v6 = table.create(v5);

            for i = 1, v5 do
                v6[i] = Keypoints[i].Envelope;
                local _ = i;
            end;
        end;

        v4 = {
            count = v5,
            times = table_create_ret,
            values = table_create_ret2,
            envelopes = v6
        };
        u2[p3] = v4;
    end;

    return v4;
end;

local u8 = { "Color", "Transparency" };
local u9 = {
    Color = "ColorGraphs",
    Transparency = "TransparencyGraphs"
};

local function byGraphName(p10, p11) -- Line: 39
    return (tonumber(p10.Name) or 0) < (tonumber(p11.Name) or 0);
end;

local u12 = {
    Top = Vector3.new(0, 1, 0),
    Bottom = Vector3.new(-0, -1, -0),
    Front = Vector3.new(-0, -0, -1),
    Back = Vector3.new(0, 0, 1),
    Left = Vector3.new(-1, -0, -0),
    Right = Vector3.new(1, 0, 0)
};

local function finite(p13, p14) -- Line: 41
    if typeof(p13) == "number" and (p13 == p13 and (math.abs(p13) < (1 / 0) and p13)) then
        p14 = p13;
    end;

    return p14;
end;

local function bounded(p15, p16, p17, p18) -- Line: 44
    if typeof(p15) == "number" and (p15 == p15 and (math.abs(p15) < (1 / 0) and p15)) then
        p16 = p15;
    end;

    return math.clamp(p16, p17, p18);
end;

local function unit(p19, p20) -- Line: 49
    return p19.Magnitude > 0.0001 and p19.Unit or (p20 or Vector3.new(0, 1, 0));
end;

local function referenced(p21, p22) -- Line: 52
    local v23 = p21:FindFirstChild(p22);

    return v23 and (v23:IsA("ObjectValue") and v23.Value) or nil;
end;

local u24 = {
    HighlightEnabled = "Enabled",
    HighlightFillColor = "FillColor",
    HighlightOutlineColor = "OutlineColor",
    HighlightFillTransparency = "FillTransparency",
    HighlightOutlineTransparency = "OutlineTransparency",
    HighlightDepthMode = "DepthMode"
};

local function sourceHighlight(p25) -- Line: 57
    local EmitParent = p25:FindFirstChild("EmitParent");
    local v26 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;

    return v26 and v26:FindFirstChildWhichIsA("Highlight", true) or nil;
end;

local function frame(p27) -- Line: 61
    -- upvalues: frame (copy)
    if not p27 then
        return nil;
    end;

    if p27:IsA("Attachment") then
        return p27.WorldCFrame;
    end;

    if p27:IsA("BasePart") then
        return p27.CFrame;
    end;

    if p27:IsA("Model") then
        return p27:GetPivot();
    end;

    if p27:IsA("Beam") or p27:IsA("Light") then
        return frame(p27.Parent);
    end;

    return nil;
end;

local function settings(p28) -- Line: 70
    return p28:FindFirstChild("VFXGodSettings") or p28:FindFirstChild("PartIcleProperties");
end;

function u1.IsEmitter(p29) -- Line: 75
    if typeof(p29) ~= "Instance" or not (p29:IsA("BasePart") or (p29:IsA("Beam") or p29:IsA("PointLight"))) then
        return false;
    end;

    local v30 = p29:FindFirstChild("VFXGodSettings") or p29:FindFirstChild("PartIcleProperties");

    if v30 and v30:IsA("Configuration") then
        return p29:GetAttribute("IsEmitter") == true and true or p29:GetAttribute("Qwinkle") == true;
    end;

    local v31;

    if (p29:FindFirstChild("Factors") or p29:FindFirstChild("BakedFactors")) == nil then
        v31 = false;
    else
        v31 = p29:GetAttribute("IsEmitter") == true and true or p29:GetAttribute("Transformed") == true;
    end;

    return v31;
end;

local function legacyData(p32) -- Line: 83
    local BakedFactors = p32:FindFirstChild("BakedFactors");
    local Factors = p32:FindFirstChild("Factors");
    local v33 = BakedFactors and (BakedFactors:GetAttributes() or {}) or {};
    v33.Legacy = true;

    if BakedFactors then
        if p32:IsA("Beam") then
            local BeamBrightness = v33.BeamBrightness;
            v33.Lifetime = v33.BeamLifetime;
            v33.Brightness = BeamBrightness;
            v33.BeamLifetime = nil;
            v33.BeamBrightness = nil;
        end;
    else
        local function property(u34, p35, u36) -- Line: 90
            if u34 then
                u34 = u34:FindFirstChild(p35);
            end;

            if not u34 then
                return nil;
            end;

            local success, result = pcall(function() -- Line: 93
                -- upvalues: u34 (copy), u36 (copy)
                return u34[u36];
            end);

            return success and result and result or nil;
        end;

        local u37;

        if Factors then
            u37 = Factors:FindFirstChild("TotalKeyFrames");
        else
            u37 = Factors;
        end;

        local v38;

        if u37 then
            local u39 = "Value";
            local success, result = pcall(function() -- Line: 93
                -- upvalues: u37 (copy), u39 (copy)
                return u37[u39];
            end);
            v38 = success and result and result or nil;
        else
            v38 = nil;
        end;

        v33.TotalKeyFrames = v38;
        local u40;

        if Factors then
            u40 = Factors:FindFirstChild("PartLife");
        else
            u40 = Factors;
        end;

        local v41;

        if u40 then
            local u42 = "Value";
            local success, result = pcall(function() -- Line: 93
                -- upvalues: u40 (copy), u42 (copy)
                return u40[u42];
            end);
            v41 = success and result and result or nil;
        else
            v41 = nil;
        end;

        v33.PartLife = v41;

        if p32:IsA("PointLight") then
            local u43;

            if Factors then
                u43 = Factors:FindFirstChild("Lifetime");
            else
                u43 = Factors;
            end;

            local v44;

            if u43 then
                local u45 = "Lifetime";
                local success, result = pcall(function() -- Line: 93
                    -- upvalues: u43 (copy), u45 (copy)
                    return u43[u45];
                end);
                v44 = success and result and result or nil;
            else
                v44 = nil;
            end;

            local u46;

            if Factors then
                u46 = Factors:FindFirstChild("Lifetime");
            else
                u46 = Factors;
            end;

            local v47;

            if u46 then
                local u48 = "Rate";
                local success, result = pcall(function() -- Line: 93
                    -- upvalues: u46 (copy), u48 (copy)
                    return u46[u48];
                end);
                v47 = success and result and result or nil;
            else
                v47 = nil;
            end;

            v33.Lifetime = v44;
            v33.Rate = v47;
            local u49;

            if Factors then
                u49 = Factors:FindFirstChild("Range");
            else
                u49 = Factors;
            end;

            local v50;

            if u49 then
                local u51 = "Size";
                local success, result = pcall(function() -- Line: 93
                    -- upvalues: u49 (copy), u51 (copy)
                    return u49[u51];
                end);
                v50 = success and result and result or nil;
            else
                v50 = nil;
            end;

            local u52;

            if Factors then
                u52 = Factors:FindFirstChild("Brightness");
            else
                u52 = Factors;
            end;

            local v53;

            if u52 then
                local u54 = "Size";
                local success, result = pcall(function() -- Line: 93
                    -- upvalues: u52 (copy), u54 (copy)
                    return u52[u54];
                end);
                v53 = success and result and result or nil;
            else
                v53 = nil;
            end;

            local u55;

            if Factors then
                u55 = Factors:FindFirstChild("Color");
            else
                u55 = Factors;
            end;

            local v56;

            if u55 then
                local u57 = "Color";
                local success, result = pcall(function() -- Line: 93
                    -- upvalues: u55 (copy), u57 (copy)
                    return u55[u57];
                end);
                v56 = success and result and result or nil;
            else
                v56 = nil;
            end;

            v33.PLRange = v50;
            v33.PLBrightness = v53;
            v33.PLColor = v56;
        elseif p32:IsA("Beam") then
            local u58;

            if Factors then
                u58 = Factors:FindFirstChild("LifeTime");
            else
                u58 = Factors;
            end;

            local v59;

            if u58 then
                local u60 = "Lifetime";
                local success, result = pcall(function() -- Line: 93
                    -- upvalues: u58 (copy), u60 (copy)
                    return u58[u60];
                end);
                v59 = success and result and result or nil;
            else
                v59 = nil;
            end;

            local u61;

            if Factors then
                u61 = Factors:FindFirstChild("LifeTime");
            else
                u61 = Factors;
            end;

            local v62;

            if u61 then
                local u63 = "Rate";
                local success, result = pcall(function() -- Line: 93
                    -- upvalues: u61 (copy), u63 (copy)
                    return u61[u63];
                end);
                v62 = success and result and result or nil;
            else
                v62 = nil;
            end;

            v33.Lifetime = v59;
            v33.Rate = v62;
            local Properties = Factors:FindFirstChild("Properties");

            for _, v in { "Brightness", "CurveSize0", "CurveSize1", "Width0", "Width1", "LightEmission", "Segments", "TextureLength", "TextureSpeed" } do
                local u64;

                if Properties then
                    u64 = Properties:FindFirstChild(v);
                else
                    u64 = Properties;
                end;

                local v65;

                if u64 then
                    local u66 = "Size";
                    local success, result = pcall(function() -- Line: 93
                        -- upvalues: u64 (copy), u66 (copy)
                        return u64[u66];
                    end);
                    v65 = success and result and result or nil;
                else
                    v65 = nil;
                end;

                v33[v] = v65;
            end;
        else
            local Main = Factors:FindFirstChild("Main");

            if Main and Main:IsA("ParticleEmitter") then
                for _, v in { "Lifetime", "Rate", "SpreadAngle", "Acceleration", "Drag", "Transparency", "Color", "ShapePartial" } do
                    v33[v] = Main[v];
                end;

                for _, v in { "Shape", "ShapeInOut", "ShapeStyle", "EmissionDirection" } do
                    v33[v] = Main[v].Name;
                end;

                local Size = Main.Size;
                v33.Speed = Main.Squash;
                v33.Brightness = Size;
            end;

            local u67;

            if Factors then
                u67 = Factors:FindFirstChild("VelocityVectored");
            else
                u67 = Factors;
            end;

            local v68;

            if u67 then
                local u69 = "Value";
                local success, result = pcall(function() -- Line: 93
                    -- upvalues: u67 (copy), u69 (copy)
                    return u67[u69];
                end);
                v68 = success and result and result or nil;
            else
                v68 = nil;
            end;

            v33.VelocityVectored = v68;

            for _, v in { "X", "Y", "Z" } do
                local Size = Factors:FindFirstChild("Size");

                if Size then
                    Size = Size:FindFirstChild(v);
                end;

                local v70;

                if Size then
                    local u71 = "Size";
                    local success, result = pcall(function() -- Line: 93
                        -- upvalues: Size (copy), u71 (copy)
                        return Size[u71];
                    end);
                    v70 = success and result and result or nil;
                else
                    v70 = nil;
                end;

                v33["Size" .. v] = v70;
                local Rotation = Factors:FindFirstChild("Rotation");

                if Rotation then
                    Rotation = Rotation:FindFirstChild(v);
                end;

                local v72;

                if Rotation then
                    local u73 = "Rotation";
                    local success, result = pcall(function() -- Line: 93
                        -- upvalues: Rotation (copy), u73 (copy)
                        return Rotation[u73];
                    end);
                    v72 = success and result and result or nil;
                else
                    v72 = nil;
                end;

                v33["Rot" .. v] = v72;
                local RotationSpeed = Factors:FindFirstChild("RotationSpeed");

                if RotationSpeed then
                    RotationSpeed = RotationSpeed:FindFirstChild(v);
                end;

                local v74;

                if RotationSpeed then
                    local u75 = "Squash";
                    local success, result = pcall(function() -- Line: 93
                        -- upvalues: RotationSpeed (copy), u75 (copy)
                        return RotationSpeed[u75];
                    end);
                    v74 = success and result and result or nil;
                else
                    v74 = nil;
                end;

                v33["RotSpeed" .. v] = v74;
            end;
        end;
    end;

    if p32:IsA("BasePart") then
        v33.UseShape = v33.ShapeInOut == "InAndOut";
        v33.RotMode = "OverLife";
    end;

    local GraphBlender = (Factors or p32):FindFirstChild("GraphBlender");

    if GraphBlender then
        v33.GraphBlender = GraphBlender;
    end;

    return v33;
end;

local function read(p76) -- Line: 129
    -- upvalues: legacyData (copy), u24 (copy)
    local v77 = p76:FindFirstChild("VFXGodSettings") or p76:FindFirstChild("PartIcleProperties");
    local v78 = v77 and v77:GetAttributes() or legacyData(p76);

    for _, v in { "EmitCount", "EmitDelay", "EmitDuration", "EmissionMode", "AnimateLoop" } do
        local Attribute = p76:GetAttribute(v);

        if Attribute ~= nil then
            v78[v] = Attribute;
        end;
    end;

    local EmitParent = p76:FindFirstChild("EmitParent");
    local v79 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;
    local v80 = v79 and v79:FindFirstChildWhichIsA("Highlight", true) or nil;

    if v80 then
        for i, v in u24 do
            v78[i] = v80[v];
        end;
    end;

    return v78;
end;

u1.Read = read;

local function transparencySpan(p81) -- Line: 142
    if typeof(p81) == "number" then
        return p81, p81;
    end;

    if typeof(p81) == "NumberRange" then
        return p81.Min, p81.Max;
    end;

    if typeof(p81) ~= "NumberSequence" then
        return nil;
    end;

    local v82 = (1 / 0);
    local v83 = (-1 / 0);

    for _, v in p81.Keypoints do
        v82 = math.min(v82, v.Value - v.Envelope);
        v83 = math.max(v83, v.Value + v.Envelope);
    end;

    return v82, v83;
end;

function u1.HighlightWarning(p84, p85) -- Line: 154
    -- upvalues: transparencySpan (copy)
    if not p84 or p84.HighlightEnabled ~= true then
        return nil;
    end;

    local v86 = {};
    local v87, v88 = transparencySpan(p84.Transparency);

    if v87 and v88 - v87 > 0.001 then
        table.insert(v86, "Transparency varies");
    end;

    if p84.PulseSpeed ~= nil then
        local v89 = typeof(p84.MinTransparency) == "number" and (p84.MinTransparency or 0) or 0;
        local v90 = typeof(p84.MaxTransparency) == "number" and (p84.MaxTransparency or 1) or 1;

        if math.abs(v90 - v89) > 0.001 then
            table.insert(v86, "pulse peak ≠ rest");
        end;
    end;

    local v91;

    if p85 then
        local Attachment1 = p85:FindFirstChild("Attachment1");
        v91 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;
    else
        v91 = p85;
    end;

    if p85 and (p84.TargetMode == "Seek" or p84.Raycast == true) and (not (v91 and v91:IsA("Attachment")) and p85:GetAttribute("HitCircleEnabled") ~= false) then
        local v92, v93 = transparencySpan(p85:GetAttribute("HitCircleTransparency"));
        local v94 = v92 or 0;
        local v95 = v93 or 0;
        local v96, v97 = transparencySpan(p84.Transparency);

        if v95 - v94 > 0.001 or (math.abs(v94 - (v96 or 0)) > 0.001 or math.abs(v95 - (v97 or 0)) > 0.001) then
            table.insert(v86, "circle ≠ bolt transparency");
        end;
    end;

    if #v86 == 0 then
        return nil;
    end;

    return "Outline may not show: " .. table.concat(v86, ", ");
end;

function u1.Binding(p98, p99) -- Line: 179
    -- upvalues: u24 (copy)
    if u24[p99] then
        local EmitParent = p98:FindFirstChild("EmitParent");
        local v100 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;
        local v101 = v100 and v100:FindFirstChildWhichIsA("Highlight", true) or nil;

        return v101 and {
            Object = v101,
            Property = u24[p99]
        } or nil;
    end;

    if p99 == "EmitCount" or (p99 == "EmitDelay" or p99 == "EmitDuration") then
        return {
            Object = p98,
            Attribute = p99
        };
    end;

    local v102 = p98:FindFirstChild("VFXGodSettings") or p98:FindFirstChild("PartIcleProperties") or p98:FindFirstChild("BakedFactors");

    if v102 then
        if p98:IsA("Beam") and v102.Name == "BakedFactors" then
            p99 = p99 == "Lifetime" and "BeamLifetime" or (p99 == "Brightness" and "BeamBrightness" or p99);
        end;

        return {
            Object = v102,
            Attribute = p99
        };
    end;

    local Factors = p98:FindFirstChild("Factors");

    if not Factors then
        return nil;
    end;

    local v103 = nil;
    local v104 = nil;

    if p99 == "TotalKeyFrames" or (p99 == "PartLife" or (p99 == "VelocityVectored" or p99 == "Enabled")) then
        v103 = Factors:FindFirstChild(p99);
        p99 = "Value";
    elseif p98:IsA("PointLight") then
        if p99 == "Lifetime" or p99 == "Rate" then
            v103 = Factors:FindFirstChild("Lifetime");
        elseif p99 == "PLRange" then
            v103 = Factors:FindFirstChild("Range");
            p99 = "Size";
        elseif p99 == "PLBrightness" then
            v103 = Factors:FindFirstChild("Brightness");
            p99 = "Size";
        elseif p99 == "PLColor" then
            v103 = Factors:FindFirstChild("Color");
            p99 = "Color";
        else
            p99 = v104;
        end;
    elseif p98:IsA("Beam") then
        if p99 == "Lifetime" or p99 == "Rate" then
            v103 = Factors:FindFirstChild("LifeTime");
        else
            v103 = Factors:FindFirstChild("Properties");

            if v103 then
                v103 = v103:FindFirstChild(p99);
            end;

            p99 = "Size";
        end;
    else
        local v105 = p99:match("([XYZ])$");
        local v106 = p99:match("^(Size)[XYZ]$") and "Size" or (p99:match("^(RotSpeed)[XYZ]$") and "RotationSpeed" or p99:match("^(Rot)[XYZ]$") and "Rotation");

        if v106 then
            v103 = Factors:FindFirstChild(v106);

            if v103 then
                v103 = v103:FindFirstChild(v105);
            end;

            p99 = v106 == "Size" and "Size" or (v106 == "Rotation" and "Rotation" or "Squash");
        else
            v103 = Factors:FindFirstChild("Main");
            p99 = p99 == "Speed" and "Squash" or (p99 == "Brightness" and "Size" or p99);
        end;
    end;

    return v103 and {
        Object = v103,
        Property = p99
    } or nil;
end;

local function sample(p107, p108, p109, p110) -- Line: 215
    -- upvalues: flatten (copy)
    local data = p107.data;
    local v111 = p107.data[p108];
    local linkMap = p107.linkMap;

    if not linkMap then
        linkMap = {};
        p107.linkMap = linkMap;
    end;

    local v112 = linkMap[p108];

    if v112 == nil then
        v112 = data[p108 .. "LinkedTo"];

        if typeof(v112) ~= "string" or v112 == "" then
            v112 = false;
        end;

        linkMap[p108] = v112;
    end;

    if v112 and data[v112] ~= nil then
        v111 = data[v112];
    else
        v112 = p108;
    end;

    local v113 = typeof(v111);

    if v113 ~= "NumberSequence" then
        if v113 ~= "NumberRange" then
            if typeof(v111) == "number" and (v111 == v111 and (math.abs(v111) < (1 / 0) and v111)) then
                p110 = v111;
            end;

            return p110;
        end;

        if p107.ranges[v112] == nil then
            p107.rangeFactors = p107.rangeFactors or {};

            if p107.rangeFactors[v112] == nil then
                p107.rangeFactors[v112] = p107.random:NextNumber();
            end;

            local v114 = p107.rangeFactors[v112];

            if data[v112 .. "Even"] then
                v114 = p107.even;
            end;

            p107.ranges[v112] = v111.Min + (v111.Max - v111.Min) * v114;
        end;

        local v115 = p107.ranges[v112];

        if typeof(v115) == "number" and (v115 == v115 and (math.abs(v115) < (1 / 0) and v115)) then
            p110 = v115;
        end;

        return p110;
    end;

    local v116 = flatten(v111);
    local v117 = p107.samples[v112];

    if not v117 then
        p107.sampleFactors = p107.sampleFactors or {};

        if p107.sampleFactors[v112] == nil then
            p107.sampleFactors[v112] = p107.random:NextNumber(-1, 1);
        end;

        local v118 = p107.sampleFactors[v112];
        v117 = table.create(v116.count);
        local values = v116.values;
        local envelopes = v116.envelopes;

        for i = 1, v116.count do
            v117[i] = values[i] + v118 * envelopes[i];
            local _ = i;
        end;

        p107.samples[v112] = v117;
    end;

    local count = v116.count;
    local times = v116.times;
    local math_clamp_ret = math.clamp(p109, 0, 1);

    for i = 2, count do
        local v119 = times[i];

        if math_clamp_ret <= v119 then
            local v120 = times[i - 1];
            local v121 = v119 - v120;
            local v122 = v117[i - 1];
            local v123 = v122 + (v117[i] - v122) * (v121 > 0 and (math_clamp_ret - v120) / v121 or 0);

            if typeof(v123) ~= "number" or (v123 ~= v123 or (math.abs(v123) >= (1 / 0) or not v123)) then
                v123 = p110;
            end;

            return v123;
        end;

        local _ = i;
    end;

    local v124 = v117[count];

    if typeof(v124) == "number" and (v124 == v124 and (math.abs(v124) < (1 / 0) and v124)) then
        p110 = v124;
    end;

    return p110;
end;

local function colorAtFlat(p125, p126) -- Line: 267
    local times = p125.times;
    local values = p125.values;
    local count = p125.count;

    for i = 2, count do
        local v127 = times[i];

        if p126 <= v127 then
            local v128 = times[i - 1];
            local v129 = v127 - v128;

            return values[i - 1]:Lerp(values[i], v129 > 0 and (p126 - v128) / v129 or 0);
        end;

        local _ = i;
    end;

    return values[count];
end;

local function colorAt(p130, p131, p132) -- Line: 280
    -- upvalues: colorAtFlat (copy), flatten (copy)
    local v133 = typeof(p130);

    if v133 == "Color3" then
        return p130;
    end;

    if v133 == "ColorSequence" then
        return colorAtFlat(flatten(p130), p131);
    end;

    return p132;
end;

local function safePart(p134) -- Line: 287
    p134.Anchored = true;
    p134.CanCollide = false;
    p134.CanTouch = false;
    p134.CanQuery = false;
    p134.CastShadow = false;
    p134.Archivable = false;
    p134.Locked = true;
end;

local function collect(p135) -- Line: 293
    -- upvalues: u1 (copy)
    local u136 = {};
    local u137 = {};

    local function visit(p138) -- Line: 295
        -- upvalues: u1 (ref), u137 (copy), u136 (copy), visit (copy)
        if p138:GetAttribute("VoidEmitterBlackList") == true then
            return;
        end;

        if u1.IsEmitter(p138) then
            if not u137[p138] then
                u137[p138] = true;
                table.insert(u136, p138);
            end;

            return;
        end;

        if p138:IsA("LuaSourceContainer") or (p138.Name == "RenderTemplate" or (p138.Name == "VFXGodSettings" or (p138.Name == "PartIcleProperties" or (p138.Name == "Factors" or p138.Name == "BakedFactors")))) then
            return;
        end;

        for _, child in p138:GetChildren() do
            visit(child);
        end;
    end;

    for _, v in p135 do
        if typeof(v) == "Instance" and (v ~= game and v ~= workspace) then
            visit(v);
        end;
    end;

    return u136;
end;

local function spanNumber(p139, p140, p141) -- Line: 308
    local v142 = typeof(p139);

    if v142 == "NumberRange" then
        return p141 and p139.Max or (p139.Min + p139.Max) / 2;
    end;

    if v142 ~= "NumberSequence" then
        if typeof(p139) == "number" and (p139 == p139 and (math.abs(p139) < (1 / 0) and p139)) then
            p140 = p139;
        end;

        return p140;
    end;

    local v143 = (1 / 0);
    local v144 = (-1 / 0);

    for _, v in p139.Keypoints do
        v143 = math.min(v143, v.Value - v.Envelope);
        v144 = math.max(v144, v.Value + v.Envelope);
    end;

    return p141 and v144 and v144 or (v143 + v144) / 2;
end;

local function segmentEstimate(p145, p146, p147, p148) -- Line: 319
    -- upvalues: spanNumber (copy)
    if not p145:GetAttribute("IsLightning") then
        return 0;
    end;

    if not p147 then
        local EmitCount = p146.EmitCount;
        local v149 = (typeof(EmitCount) ~= "number" or (EmitCount ~= EmitCount or (math.abs(EmitCount) >= (1 / 0) or not EmitCount))) and 1 or EmitCount;
        p147 = math.clamp(v149, 0, 10000);
    end;

    local math_clamp_ret = math.clamp(p147, 0, 10000);
    local math_floor_ret = math.floor(math_clamp_ret);
    local v150 = spanNumber(p146.SegmentCount, 24, p148);
    local math_clamp_ret2 = math.clamp(v150, 2, 100);
    local math_floor_ret2 = math.floor(math_clamp_ret2);

    if p146.ShapeMode == "JitterScroll" or (p146.ShapeMode == "Scroll" or p146.ShapeMode == "Smooth") then
        math_floor_ret2 = math.min(100, math_floor_ret2 * 2);
    end;

    local v151 = spanNumber(p146.ForkChance, 0, p148);
    local math_clamp_ret3 = math.clamp(v151, 0, 1);
    local v152 = spanNumber(p146.ForkLengthScale, 0.3, p148);
    local math_clamp_ret4 = math.clamp(v152, 0, 1);
    local v153 = p148 and math.ceil(math_clamp_ret3) * 3 or math_clamp_ret3 * 3;
    local v154 = spanNumber(p146.ForkDepth, 0, p148);
    local math_clamp_ret5 = math.clamp(v154, 0, 3);
    local v155 = math_floor_ret2;

    for i = 1, math.floor(math_clamp_ret5) do
        local math_floor_ret3 = math.floor(math_floor_ret2 * math_clamp_ret4 ^ i);
        local math_max_ret = math.max(3, math_floor_ret3);
        v155 = v155 + v153 * math.min(10, math_max_ret);
        local _ = i;
    end;

    return math.ceil(v155 * math_floor_ret);
end;

function u1.Prewarm(p156) -- Line: 334
    -- upvalues: collect (copy), read (copy), segmentEstimate (copy), PartCache (copy)
    for _, v in collect(typeof(p156) == "Instance" and { p156 } or p156) do
        if v:GetAttribute("IsLightning") then
            local v157 = read(v);
            local v158 = segmentEstimate(v, v157, nil, true);
            local v159 = (v157.ShapeMode == "JitterScroll" or v157.ShapeMode == "Scroll") and true or v157.ShapeMode == "Smooth";
            PartCache.Prewarm(v159 and "Cylinder" or "Block", v158);

            if v159 then
                PartCache.Prewarm("Ball", v158);
            end;
        end;
    end;
end;

function u1.new(p160) -- Line: 348
    -- upvalues: u1 (copy), RunService (copy), CameraMotion (copy)
    local v161 = p160 or {};
    local v162 = {
        time = 0,
        serial = 0,
        segments = 0,
        destroyed = false,
        heavyAt = 1000,
        maxJobs = (1 / 0),
        maxDepth = 4,
        dropped = 0,
        active = {},
        jobs = {},
        impacts = {},
        maxActive = v161.maxActive or (1 / 0),
        maxSegments = v161.maxSegments or (1 / 0),
        random = v161.seed and Random.new(v161.seed) or Random.new(),
        warnings = {},
        roots = {},
        suppressed = {}
    };
    local u163 = setmetatable(v162, u1);
    u163.connection = RunService.Heartbeat:Connect(function(p164) -- Line: 353
        -- upvalues: u163 (copy)
        u163:_step(p164);
    end);
    u163.live = {};
    u163.liveAt = 0;
    CameraMotion.Add(u163, function(p165) -- Line: 355
        -- upvalues: u163 (copy)
        return u163:_cameraOffset(p165);
    end);

    return u163;
end;

function u1._folder(p166) -- Line: 359
    if not (p166.folder and p166.folder.Parent) then
        p166.folder = Instance.new("Folder");
        local folder = p166.folder;
        p166.folder.Name = "VoidEmitter_ParticlePreview";
        folder.Archivable = false;
        p166.folder.Parent = workspace.Terrain;
    end;

    return p166.folder;
end;

function u1._warn(p167, p168) -- Line: 368
    local v169 = tostring(p168);

    if not p167.warnings[v169] then
        p167.warnings[v169] = true;
        warn("VoidEmitter particles: " .. v169);
    end;
end;

function u1._parameters(p170, p171) -- Line: 375
    -- upvalues: RayFilter (copy)
    local v172 = { p170:_folder() };

    for i in p170.roots do
        if i.Parent then
            table.insert(v172, i);
        end;
    end;

    if p171 then
        local v173 = p171;

        while p171.Parent and p171.Parent:IsA("BasePart") do
            p171 = p171.Parent;
        end;

        table.insert(v172, p171);
        p171 = v173;
    end;

    for _, child in workspace.Terrain:GetChildren() do
        if child.Name:match("^VoidEmitter.*Preview$") or (child.Name:match("^VFXGod.*Preview$") or child.Name == "EmittedPartsUsingPart_icle") then
            table.insert(v172, child);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();

    if p171 then
        local v174 = p171:FindFirstChild("VFXGodSettings") or p171:FindFirstChild("PartIcleProperties") or p171;
        RaycastParams_new_ret.FilterType = RayFilter.Type(p171, nil, v174);
        v172 = RayFilter.List(p171, nil, v172, v174);
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v172;
    RaycastParams_new_ret.IgnoreWater = true;

    return RaycastParams_new_ret, v172;
end;

function u1._raycast(p175, p176, p177, p178) -- Line: 402
    -- upvalues: u1 (copy)
    if p177.Magnitude < 0.001 then
        return nil;
    end;

    local v179 = p178.FilterType == Enum.RaycastFilterType.Include;
    local FilterDescendantsInstances = p178.FilterDescendantsInstances;
    local v180 = p177;

    for i = 1, 16 do
        local v181 = workspace:Raycast(p176, p177, p178);

        if not v181 then
            return nil;
        end;

        if not (v181.Instance:IsA("BasePart") and (v181.Instance.Transparency >= 0.98 or u1.IsEmitter(v181.Instance))) then
            return v181;
        end;

        local v182;

        if v179 then
            local v183 = v181.Position - p176 + p177.Unit * 0.05;
            p176 = p176 + v183;
            p177 = p177 - v183;

            if p177:Dot(v180) <= 0 then
                return nil;
            end;

            v182 = i;
        else
            table.insert(FilterDescendantsInstances, v181.Instance);
            p178.FilterDescendantsInstances = FilterDescendantsInstances;
            v182 = i;
        end;
    end;

    return nil;
end;

function u1._seek(p184, p185, p186, p187) -- Line: 423
    -- upvalues: frame (copy), sample (copy), u1 (copy)
    local Target = p185.source:FindFirstChild("Target");
    local v188 = Target and (Target:IsA("ObjectValue") and Target.Value) or nil;
    local v189 = frame(v188);
    local v190 = sample(p185, "SeekRadius", 0, p185.length);
    local math_clamp_ret = math.clamp(v190, 0.1, 2000);
    local v191, v192 = p184:_parameters(p185.source);

    if v189 then
        local v193 = v188:IsA("BasePart") and v188:GetClosestPointOnSurface(p186) or v189.Position;
        local v194 = p184:_raycast(p186, v193 - p186, v191);

        if v194 then
            v193 = v194.Position or v193;
        end;

        if v194 then
            v188 = v194.Instance or v188;
        end;

        return v193, v188, v194;
    end;

    local v195 = p184:_raycast(p186, p187 * math.min(math_clamp_ret, p185.length), v191);

    if v195 then
        return v195.Position, v195.Instance, v195;
    end;

    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = v191.FilterType;
    OverlapParams_new_ret.FilterDescendantsInstances = v192;
    OverlapParams_new_ret.MaxParts = 100;
    local PartBoundsInRadius = workspace:GetPartBoundsInRadius(p186, math_clamp_ret, OverlapParams_new_ret);
    local v196 = sample(p185, "SeekBias", 0, 0);
    local math_clamp_ret2 = math.clamp(v196, 0, 1);
    local v197 = nil;
    local v198 = nil;

    for _, v in PartBoundsInRadius do
        if v.Transparency < 0.98 and not u1.IsEmitter(v) then
            local ClosestPointOnSurface = v:GetClosestPointOnSurface(p186);
            local v199 = ClosestPointOnSurface - p186;
            local Magnitude = v199.Magnitude;

            if Magnitude > 0.25 and Magnitude <= math_clamp_ret then
                local v200 = Magnitude * (1 + math_clamp_ret2 * (1 - p187:Dot(v199.Unit)));

                if not v197 or v200 < v197 then
                    v198 = ClosestPointOnSurface;
                    v197 = v200;
                end;
            end;
        end;
    end;

    if v198 then
        local v201 = v198 - p186;
        local v202 = p184:_raycast(p186, (v201.Magnitude > 0.0001 and (v201.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0)) * (v201.Magnitude + 0.05), v191);

        if v202 then
            return v202.Position, v202.Instance, v202;
        end;
    end;

    return p186 + p187 * math.min(p185.length, math_clamp_ret), nil;
end;

function u1._aim(p203, p204, p205, p206) -- Line: 460
    local v207 = p206 * p204.length;

    if p204.data.Raycast ~= true then
        return p205 + v207, nil, nil;
    end;

    if not p204.rayParams then
        p204.rayParams = p203:_parameters(p204.source);
    end;

    local v208 = p203:_raycast(p205, v207, p204.rayParams);

    if v208 then
        return v208.Position, v208.Instance, v208;
    end;

    return p205 + v207, nil, nil;
end;

function u1._cloneTemplate(p209, p210, p211) -- Line: 469
    -- upvalues: LiveSource (copy), u1 (copy), frame (copy)
    local Factors = p210:FindFirstChild("Factors");
    local RenderTemplate = p210:FindFirstChild("RenderTemplate");

    if not RenderTemplate then
        if Factors then
            RenderTemplate = Factors:FindFirstChild("RenderTemplate") or p210;
        else
            RenderTemplate = p210;
        end;
    end;

    local v212 = RenderTemplate:Clone();
    assert(v212, "Template not Archivable: " .. p210.Name);
    local v213 = LiveSource.Map(RenderTemplate, v212);
    v212.Name = p211;

    for _, descendant in v212:GetDescendants() do
        if descendant.Parent then
            if u1.IsEmitter(descendant) or (descendant:IsA("LuaSourceContainer") or (descendant:IsA("Configuration") or (descendant:IsA("ObjectValue") or (descendant.Name == "MeshFlipbooks" or (descendant.Name == "BeamFlipbooks" or (descendant.Name == "GraphBlender" or (descendant.Name == "Factors" or descendant.Name == "BakedFactors"))))))) then
                descendant:Destroy();
            elseif descendant:IsA("BasePart") then
                descendant.Anchored = true;
                descendant.CanCollide = false;
                descendant.CanTouch = false;
                descendant.CanQuery = false;
                descendant.CastShadow = false;
                descendant.Archivable = false;
                descendant.Locked = true;
            elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light"))) then
                descendant.Enabled = false;
            end;
        end;
    end;

    local v214, v215;

    if v212:IsA("BasePart") then
        v214 = v212;
        v215 = nil;
    else
        v214 = Instance.new("Part");
        v214.Name = p211;
        v214.Transparency = 1;
        v214.Size = Vector3.new(0.01, 0.01, 0.01);
        v214.CFrame = frame(p210) or CFrame.new();
        v212.Parent = v214;

        if v212:IsA("Beam") then
            v215 = v212;

            for _, v in { "Attachment0", "Attachment1" } do
                local v216 = p210[v] or RenderTemplate[v];

                if v216 then
                    local Attachment = Instance.new("Attachment");
                    local v217 = v214.CFrame:ToObjectSpace(v216.WorldCFrame);
                    Attachment.Name = v;
                    Attachment.CFrame = v217;
                    Attachment.Parent = v214;
                    v212[v] = Attachment;
                end;
            end;
        else
            v215 = v212;
        end;
    end;

    v214.Anchored = true;
    v214.CanCollide = false;
    v214.CanTouch = false;
    v214.CanQuery = false;
    v214.CastShadow = false;
    v214.Archivable = false;
    v214.Locked = true;

    return v214, RenderTemplate, v215, v213;
end;

function u1._native(p218, p219) -- Line: 506
    local PartLife = p219.data.PartLife;
    local v220 = (typeof(PartLife) ~= "number" or (PartLife ~= PartLife or (math.abs(PartLife) >= (1 / 0) or not PartLife))) and 0 or PartLife;
    local math_clamp_ret = math.clamp(v220, 0, 120);
    p219.native = {};
    p219.tail = math_clamp_ret;

    for _, descendant in p219.holder:GetDescendants() do
        if descendant ~= p219.visual then
            if descendant:IsA("ParticleEmitter") then
                local Attribute = descendant:GetAttribute("EmitDelay");
                local v221 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (math.abs(Attribute) >= (1 / 0) or not Attribute))) and 0 or Attribute;
                local math_clamp_ret2 = math.clamp(v221, 0, 600);
                local Attribute2 = descendant:GetAttribute("EmitDuration");
                local v222 = (typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (math.abs(Attribute2) >= (1 / 0) or not Attribute2))) and 0 or Attribute2;
                local math_clamp_ret3 = math.clamp(v222, 0, 600);
                local native = p219.native;
                local v223 = {
                    particle = true,
                    started = false,
                    object = descendant,
                    start = math_clamp_ret2,
                    finish = math_clamp_ret2 + math_clamp_ret3
                };
                local Attribute3 = descendant:GetAttribute("EmitCount");
                local v224 = (typeof(Attribute3) ~= "number" or (Attribute3 ~= Attribute3 or (math.abs(Attribute3) >= (1 / 0) or not Attribute3))) and 1 or Attribute3;
                v223.count = math.clamp(v224, 0, 10000);
                table.insert(native, v223);
                p219.tail = math.max(p219.tail, descendant.Lifetime.Max);
            elseif descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light")) then
                table.insert(p219.native, {
                    start = 0,
                    particle = false,
                    started = false,
                    object = descendant,
                    finish = p219.life
                });
            end;
        end;
    end;
end;

local NumberRange_new_ret = NumberRange.new(3, 4);

local function curveAt(p225, p226, p227) -- Line: 524
    -- upvalues: flatten (copy)
    if typeof(p225) == "number" then
        return p225;
    end;

    if typeof(p225) ~= "NumberSequence" then
        return 0;
    end;

    local v228 = flatten(p225);
    local times = v228.times;
    local values = v228.values;
    local envelopes = v228.envelopes;
    local count = v228.count;

    for i = 2, count do
        if p226 <= times[i] then
            local v229 = (p226 - times[i - 1]) / math.max(0.00001, times[i] - times[i - 1]);

            return values[i - 1] + (values[i] - values[i - 1]) * v229 + p227 * (envelopes[i - 1] + (envelopes[i] - envelopes[i - 1]) * v229);
        end;

        local _ = i;
    end;

    return values[count] + p227 * envelopes[count];
end;

local function pick(p230, p231, p232, p233, p234) -- Line: 538
    if p230 == nil then
        p230 = p231;
    end;

    if typeof(p230) == "NumberRange" then
        p230 = p230.Min + (p230.Max - p230.Min) * p234:NextNumber();
    end;

    if typeof(p230) ~= "number" or (p230 ~= p230 or (math.abs(p230) >= (1 / 0) or not p230)) then
        p230 = p232;
    end;

    return math.clamp(p230, p232, p233);
end;

function u1._circleHit(p235, p236, p237) -- Line: 543
    -- upvalues: NumberRange_new_ret (copy)
    local source = p236.source;

    if source:GetAttribute("HitCircleEnabled") == false or not p237.Instance then
        return;
    end;

    if not p236.circleAt then
        p236.circleAt = p236.age;
        local Attribute = source:GetAttribute("HitCircleWidth");
        local v238 = NumberRange_new_ret;
        local random = p236.random;

        if Attribute ~= nil then
            v238 = Attribute;
        end;

        if typeof(v238) == "NumberRange" then
            v238 = v238.Min + (v238.Max - v238.Min) * random:NextNumber();
        end;

        local v239 = (typeof(v238) ~= "number" or (v238 ~= v238 or (math.abs(v238) >= (1 / 0) or not v238))) and 0 or v238;
        p236.circleSize = math.clamp(v239, 0, 500);
        local Attribute2 = source:GetAttribute("HitCircleHeight");
        local random2 = p236.random;
        local v240 = Attribute2 == nil and 0.05 or Attribute2;

        if typeof(v240) == "NumberRange" then
            v240 = v240.Min + (v240.Max - v240.Min) * random2:NextNumber();
        end;

        local v241 = (typeof(v240) ~= "number" or (v240 ~= v240 or (math.abs(v240) >= (1 / 0) or not v240))) and 0.001 or v240;
        p236.circleHeight = math.clamp(v241, 0.001, 50);
        local Attribute3 = source:GetAttribute("HitCircleGrowTime");
        local random3 = p236.random;
        local v242 = Attribute3 == nil and 0.08 or Attribute3;

        if typeof(v242) == "NumberRange" then
            v242 = v242.Min + (v242.Max - v242.Min) * random3:NextNumber();
        end;

        local v243 = (typeof(v242) ~= "number" or (v242 ~= v242 or (math.abs(v242) >= (1 / 0) or not v242))) and 0 or v242;
        p236.circleGrow = math.clamp(v243, 0, 10);
        local Attribute4 = source:GetAttribute("HitCircleTransparency");
        local v244 = p236.random:NextNumber(-1, 1);
        p236.circleCurve = Attribute4;
        p236.circleSpread = v244;
        local Attribute5 = source:GetAttribute("HitCircleShrinkTime");
        local random4 = p236.random;
        local v245 = Attribute5 == nil and 0.15 or Attribute5;

        if typeof(v245) == "NumberRange" then
            v245 = v245.Min + (v245.Max - v245.Min) * random4:NextNumber();
        end;

        local v246 = (typeof(v245) ~= "number" or (v245 ~= v245 or (math.abs(v245) >= (1 / 0) or not v245))) and 0 or v245;
        p236.circleShrink = math.clamp(v246, 0, 10);
    end;

    if p236.circleHit and p236.circleHit.result == p237 then
        return;
    end;

    local Normal = p237.Normal;
    local v247 = Normal.Magnitude > 0.0001 and Normal.Unit or Vector3.new(0, 1, 0);
    local v248, v249 = v247:Cross(math.abs(v247.Y) < 0.99 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0));
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(p237.Position + v247 * (p236.circleHeight * 0.5 + 0.01), v247, v248.Magnitude > 0.0001 and v248.Unit or (v249 or Vector3.new(0, 1, 0)));
    local Instance2 = p237.Instance;
    p236.circleHit = {
        result = p237,
        frame = CFrame_fromMatrix_ret,
        anchor = Instance2,
        relative = Instance2.CFrame:ToObjectSpace(CFrame_fromMatrix_ret)
    };
end;

function u1._drawCircle(p250, p251, p252, p253) -- Line: 563
    -- upvalues: PartCache (copy), curveAt (copy)
    local circlePart = p251.circlePart;

    if not circlePart then
        if p250.segments + 1 > p250.maxSegments then
            return;
        end;

        circlePart = PartCache.Take("Cylinder", p251.container);
        p251.circlePart = circlePart;
        p250.segments = p250.segments + 1;
        p251.segmentCost = (p251.segmentCost or 0) + 1;
    end;

    local v254 = p251.circleGrow > 0 and (math.clamp((p251.age - p251.circleAt) / p251.circleGrow, 0, 1) or 1) or 1;
    local v255 = p251.circleSize * (0.2 + 0.8 * (1 - (1 - v254) ^ 3));
    local v256 = p251.life - p251.age;

    if v256 < p251.circleShrink then
        local v257 = 1 - math.max(0, v256) / math.max(0.001, p251.circleShrink);
        v255 = v255 * (1 - v257 * v257);
    end;

    local math_max_ret = math.max(0.001, v255);
    PartCache.SetSize(circlePart, (Vector3.new(p251.circleHeight, math_max_ret, math_max_ret)));
    PartCache.SetColor(circlePart, p253);
    local v258 = (p251.age - p251.circleAt) / math.max(0.001, p251.life - p251.circleAt);
    local math_clamp_ret = math.clamp(v258, 0, 1);
    PartCache.SetTransparency(circlePart, (curveAt(p251.circleCurve, math_clamp_ret, p251.circleSpread)));
    local circleHit = p251.circleHit;
    local anchor = circleHit.anchor;
    local v259;

    if anchor.Parent then
        v259 = anchor.CFrame * circleHit.relative;
    else
        v259 = circleHit.frame;
    end;

    p252:Place(circlePart, v259);
end;

function u1._impact(u260, p261, p262) -- Line: 589
    u260:_circleHit(p261, p262);

    if p261.impact or p261.source:GetAttribute("HitVFXEnabled") == false then
        return;
    end;

    local HitVFX = p261.source:FindFirstChild("HitVFX");

    if not (HitVFX and HitVFX:IsA("BasePart")) then
        return;
    end;

    local u263 = HitVFX:Clone();
    assert(u263, "Make HitVFX archivable");
    local CFrame_lookAt_ret = CFrame.lookAt(p262.Position, p262.Position + p262.Normal);
    u263.Name = "VoidEmitterHitVFX";
    u263.CFrame = CFrame_lookAt_ret;
    u263.Anchored = true;
    u263.CanCollide = false;
    u263.CanTouch = false;
    u263.CanQuery = false;
    u263.CastShadow = false;
    u263.Archivable = false;
    u263.Locked = true;
    local Attribute = p261.source:GetAttribute("HitVFXDuration");
    local v264 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (math.abs(Attribute) >= (1 / 0) or not Attribute))) and 0.75 or Attribute;
    local math_clamp_ret = math.clamp(v264, 0.03, 600);

    for _, descendant in u263:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanTouch = false;
            descendant.CanQuery = false;
            descendant.CastShadow = false;
            descendant.Archivable = false;
            descendant.Locked = true;
        elseif descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light"))) then
            descendant.Enabled = false;
        end;
    end;

    local v265 = u260:_folder();
    u263.Archivable = false;
    u263.Parent = v265;
    local math_max_ret = math.max(p261.tail or 0, math_clamp_ret);
    p261.impact = u263;
    p261.tail = math_max_ret;
    u260.impacts[u263] = p261.source;

    for _, descendant in u263:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute2 = descendant:GetAttribute("EmitDelay");
            local v266 = (typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (math.abs(Attribute2) >= (1 / 0) or not Attribute2))) and 0 or Attribute2;
            local math_clamp_ret2 = math.clamp(v266, 0, 600);
            local Attribute3 = descendant:GetAttribute("EmitDuration");
            local v267 = (typeof(Attribute3) ~= "number" or (Attribute3 ~= Attribute3 or (math.abs(Attribute3) >= (1 / 0) or not Attribute3))) and 0 or Attribute3;
            local math_clamp_ret3 = math.clamp(v267, 0, 600);
            local Attribute4 = descendant:GetAttribute("EmitCount");
            local v268 = (typeof(Attribute4) ~= "number" or (Attribute4 ~= Attribute4 or (math.abs(Attribute4) >= (1 / 0) or not Attribute4))) and 1 or Attribute4;
            local math_clamp_ret4 = math.clamp(v268, 0, 10000);
            local math_floor_ret = math.floor(math_clamp_ret4);
            math_clamp_ret = math.max(math_clamp_ret, math_clamp_ret2 + math_clamp_ret3 + descendant.Lifetime.Max);

            local function emit() -- Line: 614
                -- upvalues: u263 (copy), descendant (copy), math_floor_ret (copy), math_clamp_ret3 (copy)
                if not (u263.Parent and descendant.Parent) then
                    return;
                end;

                descendant:Emit(math_floor_ret);

                if math_clamp_ret3 > 0 then
                    descendant.Enabled = true;
                    task.delay(math_clamp_ret3, function() -- Line: 619
                        -- upvalues: descendant (ref)
                        if descendant.Parent then
                            descendant.Enabled = false;
                        end;
                    end);
                end;
            end;

            if math_clamp_ret2 > 0 then
                task.delay(math_clamp_ret2, emit);
            else
                emit();
            end;
        elseif descendant:IsA("Sound") then
            descendant:Play();
        elseif descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light")) then
            descendant.Enabled = true;
        end;
    end;

    p261.tail = math.max(p261.tail, math_clamp_ret);
    task.delay(math_clamp_ret, function() -- Line: 627
        -- upvalues: u260 (copy), u263 (copy)
        u260.impacts[u263] = nil;

        if u263.Parent then
            u263:Destroy();
        end;
    end);
end;

function u1._nested(u269, u270, u271) -- Line: 634
    -- upvalues: u1 (copy), frame (copy)
    if u270.depth >= u269.maxDepth then
        return;
    end;

    local function u273(p272) -- Line: 636
        -- upvalues: u1 (ref), frame (ref), u271 (copy), u270 (copy), u269 (copy), u273 (copy)
        if p272:GetAttribute("VoidEmitterBlackList") == true then
            return;
        end;

        if u1.IsEmitter(p272) then
            u269:_schedule(p272, false, {
                parent = u270,
                relative = (frame(u271) or u270.origin):ToObjectSpace(frame(p272) or u270.origin),
                root = u270.root,
                depth = u270.depth + 1,
                quality = u270.quality
            });

            return;
        end;

        for _, child in p272:GetChildren() do
            u273(child);
        end;
    end;

    for _, child in u271:GetChildren() do
        u273(child);
    end;
end;

local function sourceFrame(p274) -- Line: 648
    -- upvalues: frame (copy)
    if not (p274.context and p274.context.parent) then
        if p274.source:GetAttribute("IsLightning") then
            local Attachment0 = p274.source:FindFirstChild("Attachment0");
            local v275 = Attachment0 and (Attachment0:IsA("ObjectValue") and Attachment0.Value) or nil;

            if v275 and v275:IsA("Attachment") then
                return v275.WorldCFrame;
            end;
        end;

        return frame(p274.source);
    end;

    local parent = p274.context.parent;

    if parent.dead or not parent.holder.Parent then
        return nil;
    end;

    return parent.holder.CFrame * p274.context.relative;
end;

function u1._pose(p276, p277) -- Line: 661
    -- upvalues: sample (copy), u12 (copy)
    local origin = p277.origin;
    local data = p277.data;
    local Random_new_ret = Random.new(p277.poseSeed);
    local v278 = sample(p277, "PosX", 0, 0);
    local v279 = sample(p277, "PosY", 0, 0);
    local v280 = sample(p277, "PosZ", 0, 0);
    p277.position = Vector3.new(v278, v279, v280);

    if data.PosMode ~= "Global" then
        p277.position = origin:VectorToWorldSpace(p277.position);
    end;

    local v281 = sample(p277, "RotX", 0, 0);
    local math_rad_ret = math.rad(v281);
    local v282 = sample(p277, "RotY", 0, 0);
    local math_rad_ret2 = math.rad(v282);
    local v283 = sample(p277, "RotZ", 0, 0);
    local math_rad_ret3 = math.rad(v283);
    p277.initialRotation = CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
    local v284 = u12[data.EmissionDirection] or Vector3.new(0, 1, 0);
    local v285 = typeof(data.SpreadAngle) == "Vector2" and data.SpreadAngle or Vector2.zero;
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v284, math.abs(v284.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0));
    local v286 = data.Legacy and 1 or 2;
    local CFrame_Angles = CFrame.Angles;
    local v287 = Random_new_ret:NextNumber(-v285.X, v285.X) / v286;
    local math_rad_ret4 = math.rad(v287);
    local v288 = Random_new_ret:NextNumber(-v285.Y, v285.Y) / v286;
    local LookVector = (CFrame_lookAt_ret * CFrame_Angles(math_rad_ret4, math.rad(v288), 0)).LookVector;

    if data.VelocityVectored or data.DirMode == "Rotated" then
        LookVector = p277.initialRotation:VectorToWorldSpace(LookVector);
    end;

    p277.direction = origin:VectorToWorldSpace(LookVector);

    if data.UseShape then
        local v289, v290, v291, v292, v293, v294, v295, v296, v297, v298;

        if p277.source:GetAttribute("IsLightning") then
            local Attachment0 = p277.source:FindFirstChild("Attachment0");

            if not (Attachment0 and (Attachment0:IsA("ObjectValue") and Attachment0.Value)) then
                v289 = p277.source:FindFirstChild("ShapePart");
                v290 = v289 and (v289:IsA("ObjectValue") and v289.Value) or nil or p277.source;

                if v290:IsA("BasePart") then
                    v291 = Random_new_ret:NextNumber(-0.5, 0.5);
                    v292 = Random_new_ret:NextNumber(-0.5, 0.5);
                    v293 = Vector3.new(v291, v292, Random_new_ret:NextNumber(-0.5, 0.5));

                    if data.Shape == "Sphere" then
                        v293 = (v293.Magnitude > 0.0001 and v293.Unit or Vector3.new(0, 1, 0)) * 0.5;
                    elseif data.Shape == "Cylinder" then
                        v294 = Random_new_ret:NextNumber(0, 6.283185307179586);
                        v295 = math.cos(v294) * 0.5;
                        v296 = v293.Y;
                        v297 = math.sin(v294) * 0.5;
                        v293 = Vector3.new(v295, v296, v297);
                    end;

                    v298 = origin:VectorToWorldSpace(v293 * v290.Size);
                    p277.position = p277.position + v298;

                    if data.ShapeDirection ~= "Emitter" then
                        p277.direction = (v298.Magnitude > 0.0001 and v298.Unit or Vector3.new(0, 1, 0)) * (data.ShapeInOut == "Inward" and -1 or 1);
                    end;
                end;
            end;
        else
            v289 = p277.source:FindFirstChild("ShapePart");
            v290 = v289 and (v289:IsA("ObjectValue") and v289.Value) or nil or p277.source;

            if v290:IsA("BasePart") then
                v291 = Random_new_ret:NextNumber(-0.5, 0.5);
                v292 = Random_new_ret:NextNumber(-0.5, 0.5);
                v293 = Vector3.new(v291, v292, Random_new_ret:NextNumber(-0.5, 0.5));

                if data.Shape == "Sphere" then
                    v293 = (v293.Magnitude > 0.0001 and v293.Unit or Vector3.new(0, 1, 0)) * 0.5;
                elseif data.Shape == "Cylinder" then
                    v294 = Random_new_ret:NextNumber(0, 6.283185307179586);
                    v295 = math.cos(v294) * 0.5;
                    v296 = v293.Y;
                    v297 = math.sin(v294) * 0.5;
                    v293 = Vector3.new(v295, v296, v297);
                end;

                v298 = origin:VectorToWorldSpace(v293 * v290.Size);
                p277.position = p277.position + v298;

                if data.ShapeDirection ~= "Emitter" then
                    p277.direction = (v298.Magnitude > 0.0001 and v298.Unit or Vector3.new(0, 1, 0)) * (data.ShapeInOut == "Inward" and -1 or 1);
                end;
            end;
        end;
    end;
end;

function u1._baseRecord(p299, p300, p301, p302) -- Line: 691
    -- upvalues: sourceFrame (copy), colorAtFlat (copy), flatten (copy), sample (copy)
    local v303 = sourceFrame(p300);

    if not v303 then
        return nil;
    end;

    p299.serial = p299.serial + 1;
    local v304 = p299.random:NextInteger(1, 2147483646);
    local v305 = {
        age = 0,
        elapsed = 0,
        offset = Vector3.new(0, 0, 0),
        velocity = Vector3.new(0, 0, 0),
        rotation = Vector3.new(0, 0, 0),
        source = p300.source,
        root = p300.root,
        data = p300.data,
        samples = {},
        ranges = {},
        random = Random.new(v304),
        poseSeed = v304,
        seed = p299.serial * 1.971,
        depth = p300.context and (p300.context.depth or 0) or 0,
        context = p300.context,
        even = p302 > 1 and (p301 - 1) / (p302 - 1) or 0.5,
        origin = v303
    };
    local Color = p300.source.Color;
    local Color3_new_ret = Color3.new(1, 1, 1);
    local v306 = typeof(Color);

    if v306 == "Color3" then
        Color3_new_ret = Color;
    elseif v306 == "ColorSequence" then
        Color3_new_ret = colorAtFlat(flatten(Color), 0);
    end;

    v305.baseColor = Color3_new_ret;
    local v307 = sample(v305, "Lifetime", 0, 1);
    v305.life = math.clamp(v307, 0.03, 120);
    p299:_pose(v305);

    return v305;
end;

function u1._segment(p308, p309) -- Line: 706
    -- upvalues: PartCache (copy)
    local v310 = p309.smooth and 2 or 1;

    if p308.segments + v310 > p308.maxSegments then
        p308.dropped = p308.dropped + 1;

        return nil;
    end;

    local v311 = PartCache.Take(p309.smooth and "Cylinder" or "Block", p309.container);
    local v312;

    if p309.smooth then
        v312 = PartCache.Take("Ball", p309.container) or false;
    else
        v312 = false;
    end;

    p308.segments = p308.segments + v310;
    p309.segmentCost = (p309.segmentCost or 0) + v310;

    return v311, v312;
end;

local function eachSegmentPart(p313, p314) -- Line: 716
    for i, v in p313.segments or {} do
        p314(v);
        local v315 = p313.joints and p313.joints[i];

        if v315 then
            p314(v315);
        end;
    end;

    if p313.circlePart then
        p314(p313.circlePart);
    end;

    for _, v in p313.forks or {} do
        local v316 = v;

        for i, v2 in v.parts do
            p314(v2);
            local v317 = v316.joints and v316.joints[i];

            if v317 then
                p314(v317);
            end;
        end;
    end;
end;

local u318 = {};
local u319 = nil;

local function joinStyle(p320, p321) -- Line: 736
    -- upvalues: u318 (copy), LiveSource (copy), u319 (ref)
    local v322 = u318[p321];

    if v322 and v322.model.Parent then
        LiveSource.Copy(p321, v322.highlight);
    else
        if not (u319 and u319.Parent) then
            u319 = Instance.new("Folder");
            u319.Name = "VoidEmitter_LightningPreview";
            u319.Archivable = false;
            u319.Parent = workspace.Terrain;
        end;

        local Model = Instance.new("Model");
        Model.Name = "VoidEmitterLightning";
        Model.Archivable = false;
        local v323 = p321:Clone();
        v323.Adornee = Model;
        v323.Archivable = false;
        v323.Parent = Model;
        Model.Parent = u319;
        v322 = {
            users = 0,
            model = Model,
            highlight = v323,
            style = p321
        };
        u318[p321] = v322;
    end;

    v322.users = v322.users + 1;
    local model = v322.model;
    p320.styleShare = v322;
    p320.container = model;
end;

local function releaseStyle(p324) -- Line: 759
    -- upvalues: u318 (copy), u319 (ref)
    p324.users = p324.users - 1;

    if p324.users > 0 then
        return;
    end;

    if u318[p324.style] == p324 then
        u318[p324.style] = nil;
    end;

    p324.model:Destroy();

    if next(u318) == nil and u319 then
        u319:Destroy();
        u319 = nil;
    end;
end;

local function leaveStyle(p325) -- Line: 767
    -- upvalues: releaseStyle (copy)
    local styleShare = p325.styleShare;

    if not styleShare then
        return;
    end;

    p325.styleShare = nil;
    p325.container = nil;
    releaseStyle(styleShare);
end;

function u1._releaseSegments(p326, p327) -- Line: 774
    -- upvalues: eachSegmentPart (copy), PartCache (copy)
    if not p327.segments then
        return;
    end;

    local u328 = {};
    eachSegmentPart(p327, function(p329) -- Line: 777
        -- upvalues: u328 (copy)
        table.insert(u328, p329);
    end);

    if #u328 > 0 then
        PartCache.GiveAll(u328);
    end;

    p327.segments = {};
    p327.joints = {};
    p327.forks = {};
    p327.circlePart = nil;
    p326.segments = p326.segments - (p327.segmentCost or 0);
    p327.segmentCost = 0;
end;

function u1._lightningValues(p330, p331) -- Line: 785
    -- upvalues: sample (copy)
    p331.smooth = (p331.data.ShapeMode == "JitterScroll" or p331.data.ShapeMode == "Scroll") and true or p331.data.ShapeMode == "Smooth";
    local v332 = sample(p331, "Length", 0, 30);
    p331.length = math.clamp(v332, 0.1, 3000);
    local v333 = sample(p331, "SegmentCount", 0, 24);
    local math_clamp_ret = math.clamp(v333, 2, 100);
    p331.segmentCount = math.floor(math_clamp_ret);
    p331.authoredSegmentCount = p331.segmentCount;

    if p331.smooth then
        p331.segmentCount = math.min(100, p331.segmentCount * 2);
    end;

    local math_floor_ret = math.floor(p331.segmentCount * (p331.quality or 1) + 0.5);
    p331.segmentCount = math.max(8, math_floor_ret);
    local v334 = sample(p331, "Amplitude", 0, 0.15);
    p331.amplitude = math.clamp(v334, 0, 10);
    local v335 = sample(p331, "AmplitudeDecay", 0, 0.4);
    p331.decay = math.clamp(v335, 0, 1);
    local v336 = sample(p331, "Waves", 0, 3);
    p331.waves = math.clamp(v336, 0.1, 60);
    local v337 = sample(p331, "JitterRate", 0, 12);
    p331.jitter = math.clamp(v337, 0, 120);
    local v338 = sample(p331, "ScrollSpeed", 0, 1);
    p331.scroll = math.clamp(v338, -100, 100);
    local v339 = sample(p331, "Frequency", 0, 1);
    p331.frequency = math.clamp(v339, 0, 100);
    local v340 = sample(p331, "AnimationSpeed", 0, p331.jitter);
    p331.animationSpeed = math.clamp(v340, 0, 120);

    if p331.data.MinRadius == nil and p331.data.MaxRadius == nil then
        p331.minRadius = nil;
        p331.maxRadius = nil;
    else
        local v341 = sample(p331, "MinRadius", 0, 0);
        p331.minRadius = math.clamp(v341, 0, 100);
        local minRadius = p331.minRadius;
        local v342 = sample(p331, "MaxRadius", 0, 2.4);
        local math_clamp_ret2 = math.clamp(v342, 0, 100);
        p331.maxRadius = math.max(minRadius, math_clamp_ret2);
    end;

    local v343 = sample(p331, "Sag", 0, 0);
    local v344 = sample(p331, "SagShape", 0, 1);
    local math_max_ret = math.max(0.1, v344);
    p331.sag = v343;
    p331.sagShape = math_max_ret;
    p331.octaveFrequency = { p331.waves * p331.frequency * 1, p331.waves * p331.frequency * 2, p331.waves * p331.frequency * 4 };
    p331.octaveWeight = { p331.decay ^ 0, p331.decay ^ 1, p331.decay ^ 2 };
    p331.strike = nil;
    p331.strikePhase = nil;
end;

local function strikeOffsets(p345, p346) -- Line: 811
    if p345.strike and p345.strikePhase == p346 then
        return p345.strike;
    end;

    local segmentCount = p345.segmentCount;
    local table_create_ret = table.create(segmentCount + 1, Vector2.zero);
    local v347 = p345.maxRadius or math.clamp(p345.amplitude * 25, 0.1, 100);
    local math_min_ret = math.min(p345.minRadius or v347 * 0.4, v347);
    local math_clamp_ret = math.clamp(0.55 * p345.frequency ^ 0.3, 0.25, 0.85);
    local Random_new_ret = Random.new(p345.poseSeed or 1);
    local Random_new_ret2 = Random.new((p345.poseSeed or 1) + 7919 * (p346 + 1));

    local function split(p348, p349, p350, p351) -- Line: 820
        -- upvalues: Random_new_ret (copy), Random_new_ret2 (copy), table_create_ret (copy), split (copy), math_clamp_ret (copy)
        if p349 - p348 < 2 then
            return;
        end;

        local math_floor_ret = math.floor((p348 + p349) / 2);
        local v352 = p351 == 0 and Random_new_ret or Random_new_ret2;
        table_create_ret[math_floor_ret + 1] = (table_create_ret[p348 + 1] + table_create_ret[p349 + 1]) * 0.5 + Vector2.new(v352:NextNumber(-1, 1), v352:NextNumber(-1, 1)) * p350;
        split(p348, math_floor_ret, p350 * math_clamp_ret, p351 + 1);
        split(math_floor_ret, p349, p350 * math_clamp_ret, p351 + 1);
    end;

    local math_floor_ret = math.floor(p345.waves + 0.5);
    local math_max_ret = math.max(1, math_floor_ret);
    local v353 = 0;

    for i = 1, math_max_ret do
        local v354 = i == math_max_ret and segmentCount and segmentCount or math.floor(segmentCount * i / math_max_ret + 0.5);

        if i < math_max_ret then
            local v355 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v356 = math_min_ret + (v347 - math_min_ret) * Random_new_ret:NextNumber();
            table_create_ret[v354 + 1] = Vector2.new(math.cos(v355), (math.sin(v355))) * v356;
        end;

        split(v353, v354, v347 * math_clamp_ret, 0);
        v353 = v354;
        local _ = i;
    end;

    p345.strike = table_create_ret;
    p345.strikePhase = p346;

    return table_create_ret;
end;

function u1._lightning(p357, p358) -- Line: 843
    -- upvalues: sample (copy)
    p358.kind = "Lightning";
    p357:_lightningValues(p358);
    p358.segments = {};
    p358.joints = {};
    p358.forks = {};

    for i = 1, p358.segmentCount do
        local v359, v360 = p357:_segment(p358);

        if not v359 then
            break;
        end;

        local joints = p358.joints;
        p358.segments[i] = v359;
        joints[i] = v360;
        local _ = i;
    end;

    local v361 = sample(p358, "ForkChance", 0, 0);
    local math_clamp_ret = math.clamp(v361, 0, 1);
    local v362 = sample(p358, "ForkDepth", 0, 0);
    local math_clamp_ret2 = math.clamp(v362, 0, 3);
    local math_floor_ret = math.floor(math_clamp_ret2);
    local v363 = sample(p358, "ForkLengthScale", 0, 0.3);
    local math_clamp_ret3 = math.clamp(v363, 0, 1);

    for i = 1, math_floor_ret do
        local v364 = i;

        for i2 = 1, 3 do
            local v365;

            if p358.random:NextNumber() <= math_clamp_ret then
                local v366 = {
                    start = p358.random:NextNumber(0.12, 0.8),
                    length = math_clamp_ret3 ^ v364,
                    angle = p358.random:NextNumber(0, 6.283185307179586),
                    parts = {},
                    joints = {},
                    level = v364
                };
                local math_floor_ret2 = math.floor(p358.segmentCount * v366.length);
                local math_max_ret = math.max(3, math_floor_ret2);
                v365 = i2;

                for i3 = 1, math.min(10, math_max_ret) do
                    local v367, v368 = p357:_segment(p358);

                    if not v367 then
                        break;
                    end;

                    local joints = v366.joints;
                    v366.parts[i3] = v367;
                    joints[i3] = v368;
                    local _ = i3;
                end;

                table.insert(p358.forks, v366);
            else
                v365 = i2;
            end;
        end;
    end;

    local v369 = p358.origin.Position + p358.position;
    local Attachment1 = p358.source:FindFirstChild("Attachment1");
    local v370 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;

    if v370 and v370:IsA("Attachment") then
        p358.target = v370.WorldPosition;
        p358.hitInstance = nil;
        p358.hitResult = nil;
    elseif p358.data.TargetMode == "Seek" then
        local v371, v372, v373 = p357:_seek(p358, v369, p358.direction);
        p358.target = v371;
        p358.hitInstance = v372;
        p358.hitResult = v373;
    else
        local v374, v375, v376 = p357:_aim(p358, v369, p358.direction);
        p358.target = v374;
        p358.hitInstance = v375;
        p358.hitResult = v376;
    end;

    p358.nextSeek = 0.15;
end;

function u1._spawn(p377, p378, p379, p380) -- Line: 878
    -- upvalues: u1 (copy), joinStyle (copy), sample (copy), Surface (copy)
    if #p377.active >= p377.maxActive or p377.spawnBudget <= 0 then
        p377.dropped = p377.dropped + 1;

        return;
    end;

    local v381 = p377:_baseRecord(p378, p379, p380);

    if v381 then
        v381.quality = p378.quality;
        p377.spawningRecord = v381;
        p377.spawnBudget = p377.spawnBudget - 1;
        local source = p378.source;
        local data = p378.data;
        local v382, v383, v384, v385 = p377:_cloneTemplate(source, "VFXGod_" .. source.Name);
        v381.holder = v382;
        v381.template = v383;
        v381.visual = v384;
        v381.cloneMap = v385;
        local Transparency = v382.Transparency;
        v381.baseSize = v382.Size;
        v381.baseTransparency = Transparency;
        local v386 = p377.live[source];

        if v386 then
            v381.sizeRatio = v386.sizeRatio;
            v381.baseSize = v386.baseSize or v381.baseSize;
        end;

        v381.specialMesh = v382:FindFirstChildOfClass("SpecialMesh");

        if v381.specialMesh then
            v381.baseMeshScale = v381.specialMesh.Scale;
        end;

        v381.decals = {};

        for _, child in v382:GetChildren() do
            if child:IsA("Decal") or child:IsA("Texture") then
                table.insert(v381.decals, child);
            end;
        end;

        if source:GetAttribute("IsLightning") then
            v382.Transparency = 1;
            local EmitParent = source:FindFirstChild("EmitParent");
            local v387 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;

            if v387 then
                v387 = v387:FindFirstChildOfClass("Highlight");
            end;

            if v387 and v387.Enabled then
                local v388 = u1.HighlightWarning(data, source);

                if v388 then
                    p377:_warn(source:GetFullName() .. " · " .. v388);
                end;

                joinStyle(v381, v387);
            end;

            p377:_lightning(v381);
        elseif source:GetAttribute("IsCameraShake") then
            v381.kind = "CameraShake";
            v382.Transparency = 1;
        elseif source:GetAttribute("IsRocks") then
            v381.kind = "Rock";
            v382.Material = Enum.Material.Slate;
            local v389 = sample(v381, "ChunkScale", 0, 1);
            local math_max_ret = math.max(0.02, v389);
            v381.rockSizeUnit = Vector3.new(1, 1, 1) * v381.random:NextNumber(0.75, 1.25);
            v381.baseSize = v381.rockSizeUnit * math_max_ret;
            v382.Size = v381.baseSize;
            local v390 = (p379 - 1) / math.max(p380, 1) * 3.141592653589793 * 2 + v381.random:NextNumber(-0.15, 0.15);

            if data.BurstMode == "Ring" then
                local origin = v381.origin;
                local math_cos_ret = math.cos(v390);
                local v391 = v381.random:NextNumber(0.6, 1.5);
                local math_sin_ret = math.sin(v390);
                local v392, v393 = origin:VectorToWorldSpace((Vector3.new(math_cos_ret, v391, math_sin_ret)));
                v381.direction = v392.Magnitude > 0.0001 and v392.Unit or (v393 or Vector3.new(0, 1, 0));
            end;

            v381.velocity = v381.direction * sample(v381, "Speed", 0, 35);
            local v394 = v381.random:NextNumber(-1, 1);
            local v395 = v381.random:NextNumber(-1, 1);
            v381.tumbleUnit = Vector3.new(v394, v395, v381.random:NextNumber(-1, 1));
            local tumbleUnit = v381.tumbleUnit;
            local v396 = sample(v381, "TumbleSpeed", 0, 80);
            v381.tumble = tumbleUnit * math.rad(v396);
            local v397 = sample(v381, "Bounciness", 0, 0.4);
            v381.bounce = math.clamp(v397, 0, 1);
            v381.params = p377:_parameters(source);

            if v381.params.FilterType == Enum.RaycastFilterType.Exclude then
                v381.params:AddToFilter(workspace:FindFirstChild("Live") or p377:_folder());
            end;

            if data.InheritFloor then
                local v398 = workspace:Raycast(v381.origin.Position + v381.position, Vector3.new(-0, -1000, -0), v381.params);

                if v398 and Surface.Usable(v398.Instance) then
                    local MaterialVariant = v398.Instance.MaterialVariant;
                    v382.Material = v398.Material;
                    v382.MaterialVariant = MaterialVariant;
                    v381.baseColor = v398.Instance.Color;
                    v381.inheritedColor = true;
                end;
            end;
        elseif source:IsA("Beam") then
            v381.kind = "Beam";
            v384.Enabled = true;
        elseif source:IsA("PointLight") then
            v381.kind = "PointLight";
            v384.Enabled = true;
        else
            v381.kind = "Part";
        end;

        v382.CFrame = v381.origin + v381.position;
        p377:_native(v381);
        table.insert(p377.active, v381);

        if #p377.active >= p377.heavyAt then
            p377.heavyAt = p377.heavyAt * 2;
            p377:_warn(#p377.active .. " particles at once · heavy (newest from " .. source:GetFullName() .. ") · nothing is skipped");
        end;

        p377:_nested(v381, v383);
        v382.Parent = v381.container or p377:_folder();

        return v381;
    end;
end;

local function burstCount(p399, p400, p401) -- Line: 947
    -- upvalues: sample (copy)
    local math_clamp_ret = math.clamp(p400, 0, 10000);
    local math_floor_ret = math.floor(math_clamp_ret);

    if p399.source:GetAttribute("IsRocks") then
        local v402 = sample({
            even = 0.5,
            data = p399.data,
            samples = {},
            ranges = {},
            random = p401
        }, "ChunkCount", 0, 1);
        local math_clamp_ret2 = math.clamp(v402, 1, 24);
        math_floor_ret = math_floor_ret * math.floor(math_clamp_ret2);
    end;

    return math_floor_ret;
end;

function u1._burst(p403, p404, p405, p406) -- Line: 956
    local v407 = 0;

    for i = 0, math.min(p405 - (p406 or 1) + 1, p403.maxActive - #p403.active, p403.spawnBudget) - 1 do
        p403.spawningRecord = nil;
        local success, result = pcall(p403._spawn, p403, p404, (p406 or 1) + i, p405);

        if not success then
            if p403.spawningRecord then
                p403:_remove(p403.spawningRecord);
                local table_find_ret = table.find(p403.active, p403.spawningRecord);

                if table_find_ret then
                    table.remove(p403.active, table_find_ret);
                end;
            end;

            p403:_warn(result);
        end;

        p403.spawningRecord = nil;
        v407 = v407 + 1;

        if os.clock() >= p403.spawnDeadline then
            p403.spawnBudget = 0;

            return v407;
        end;

        if p403.spawnBudget <= 0 then
            break;
        end;

        local _ = i;
    end;

    return v407;
end;

function u1._schedule(p408, p409, p410, p411, p412, p413) -- Line: 979
    -- upvalues: read (copy)
    if #p408.jobs >= p408.maxJobs or not p409.Parent then
        p408.dropped = p408.dropped + 1;

        return;
    end;

    for i in p408.suppressed do
        if p409 == i or p409:IsDescendantOf(i) then
            return;
        end;
    end;

    local v414 = p412 or read(p409);
    p408:_watch(p409, v414);
    local time = p408.time;
    local EmitDelay = v414.EmitDelay;
    local v415 = (typeof(EmitDelay) ~= "number" or (EmitDelay ~= EmitDelay or (math.abs(EmitDelay) >= (1 / 0) or not EmitDelay))) and 0 or EmitDelay;
    local v416 = time + math.clamp(v415, 0, 600);
    local v417;

    if p410 then
        v417 = (1 / 0);
    else
        local EmitDuration = v414.EmitDuration;
        local v418 = (typeof(EmitDuration) ~= "number" or (EmitDuration ~= EmitDuration or (math.abs(EmitDuration) >= (1 / 0) or not EmitDuration))) and 0 or EmitDuration;
        v417 = math.clamp(v418, 0, 600);
    end;

    local Rate = v414.Rate;
    local v419 = (typeof(Rate) ~= "number" or (Rate ~= Rate or (math.abs(Rate) >= (1 / 0) or not Rate))) and 10 or Rate;
    local math_clamp_ret = math.clamp(v419, 0, 1000);
    local v420;

    if p411 then
        v420 = p411.root or p409;
    else
        v420 = p409;
    end;

    local jobs = p408.jobs;
    local v421 = {
        started = false,
        source = p409,
        root = v420,
        data = v414,
        context = p411,
        created = p408.time,
        continuous = p410,
        start = v416,
        finish = v416 + v417,
        next = v416 + (math_clamp_ret > 0 and (1 / math_clamp_ret or (1 / 0)) or (1 / 0))
    };
    local v422;

    if p410 then
        v422 = math_clamp_ret > 0 and 1 or 0;
    else
        local EmitCount = v414.EmitCount;
        local v423 = (typeof(EmitCount) ~= "number" or (EmitCount ~= EmitCount or (math.abs(EmitCount) >= (1 / 0) or not EmitCount))) and 1 or EmitCount;
        v422 = math.clamp(v423, 0, 10000);
    end;

    v421.count = v422;
    v421.rate = math_clamp_ret;
    v421.quality = p413 or (p411 and p411.quality or 1);
    table.insert(jobs, v421);
end;

local function hideSegment(p424, p425) -- Line: 995
    -- upvalues: PartCache (copy)
    PartCache.SetTransparency(p424, 1);

    if p425 then
        PartCache.SetTransparency(p425, 1);
    end;
end;

local function segment(p426, p427, p428, p429, p430, p431, p432, p433) -- Line: 1000
    -- upvalues: PartCache (copy)
    local Magnitude = (p430 - p429).Magnitude;

    if Magnitude < 0.0001 or p431 <= 0.0001 then
        PartCache.SetTransparency(p427, 1);

        if p428 then
            PartCache.SetTransparency(p428, 1);
        end;

        return;
    end;

    if p428 then
        local v434 = (p430 - p429) / Magnitude;
        local v435 = math.abs(v434.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0);
        local v436 = v435 - v434 * v434:Dot(v435);
        local v437 = v436.Magnitude > 0.0001 and v436.Unit or Vector3.new(0, 1, 0);
        local SetSize = PartCache.SetSize;
        local math_max_ret = math.max(Magnitude, 0.001);
        local math_max_ret2 = math.max(p431, 0.001);
        local math_max_ret3 = math.max(p431, 0.001);
        SetSize(p427, (Vector3.new(math_max_ret, math_max_ret2, math_max_ret3)));
        p426:Place(p427, CFrame.fromMatrix((p429 + p430) / 2, v434, v437, v434:Cross(v437)));
        PartCache.SetSize(p428, (Vector3.new(p431, p431, p431)));
        p426:Place(p428, CFrame.new(p429));
        PartCache.SetColor(p428, p432);
        PartCache.SetTransparency(p428, p433);
    else
        local SetSize = PartCache.SetSize;
        local math_max_ret = math.max(p431, 0.001);
        local math_max_ret2 = math.max(p431, 0.001);
        local math_max_ret3 = math.max(Magnitude, 0.001);
        SetSize(p427, (Vector3.new(math_max_ret, math_max_ret2, math_max_ret3)));
        p426:Place(p427, CFrame.lookAt((p429 + p430) / 2, p430));
    end;

    PartCache.SetColor(p427, p432);
    PartCache.SetTransparency(p427, p433);
end;

function u1._drawLightning(p438, u439, u440, p441, u442, u443, p444) -- Line: 1021
    -- upvalues: PartCache (copy), sample (copy), flatten (copy), strikeOffsets (copy), colorAtFlat (copy), segment (copy)
    if p438.segments >= 512 and (u439.nextDrawAt and p438.time < u439.nextDrawAt) then
        return;
    end;

    u439.nextDrawAt = p438.time + (p438.segments >= 512 and 0.03333333333333333 or 0);
    local u445 = u439.mover or PartCache.Mover();
    u439.mover = u445;
    local data = u439.data;
    local v446 = u439.origin.Rotation * u439.initialRotation;
    local direction = u439.direction;
    local target = u439.target;
    local Attachment1 = u439.source:FindFirstChild("Attachment1");
    local v447 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;

    if v447 and v447:IsA("Attachment") then
        target = v447.WorldPosition;
        u439.target = target;
        u439.hitResult = nil;
    elseif data.TargetMode == "Seek" then
        if data.SeekRetarget and u439.age >= u439.nextSeek then
            local v448, v449, v450 = p438:_seek(u439, u440, direction);
            u439.desiredTarget = v448;
            u439.hitInstance = v449;
            u439.hitResult = v450;
            u439.nextSeek = u439.age + 0.15;
        end;

        local v451 = u439.desiredTarget or u439.target;
        local v452 = sample(u439, "RetargetSpeed", p441, 0);
        local math_max_ret = math.max(0, v452);
        local v453 = v451 - target;

        if math_max_ret <= 0 or v453.Magnitude <= math.max(0.0001, math_max_ret * p444) then
            target = v451;
        elseif p444 > 0 then
            target = target + v453.Unit * math_max_ret * p444;
        end;

        u439.target = target;
    elseif data.Raycast == true then
        if not (u439.hitResult or u439.aimAt and u439.age < u439.aimAt) then
            local v454, v455, v456 = p438:_aim(u439, u440, direction);
            u439.target = v454;
            u439.hitInstance = v455;
            u439.hitResult = v456;
            u439.aimAt = u439.age + 0.05;
        end;

        target = u439.target;
    else
        target = u440 + direction * u439.length;
    end;

    local u457 = target - u440;
    local Magnitude = u457.Magnitude;
    local v458 = u457.Magnitude > 0.0001 and (u457.Unit or (direction or Vector3.new(0, 1, 0))) or (direction or Vector3.new(0, 1, 0));
    local v459 = v458:Cross(math.abs(v458.Y) > 0.95 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0));
    local u460 = v459.Magnitude > 0.0001 and v459.Unit or Vector3.new(1, 0, 0);
    local v461 = u460:Cross(v458);
    local u462 = v461.Magnitude > 0.0001 and v461.Unit or Vector3.new(0, 1, 0);
    local v463 = sample(u439, "GrowthSpeed", p441, 0);
    local math_max_ret = math.max(0, v463);
    local v464;

    if math_max_ret > 0 then
        local v465 = u439.age * math_max_ret / math.max(Magnitude, 0.001);
        v464 = math.clamp(v465, 0, 1) or 1;
    else
        v464 = 1;
    end;

    local animationSpeed = u439.animationSpeed;
    local u466 = animationSpeed > 0 and (math.floor(u439.age * animationSpeed) or 0) or 0;
    local smooth = u439.smooth;

    if smooth then
        u466 = u439.age * animationSpeed;
    end;

    local u467 = (data.ShapeMode == "JitterScroll" or smooth) and (u439.age * u439.scroll or 0) or 0;
    local v468;

    if data.PulseSpeed == nil then
        v468 = nil;
    else
        local v469 = sample(u439, "PulseSpeed", p441, 0);
        v468 = math.max(0, v469) or nil;
    end;

    local u470 = v468 and (v468 > 0 and (u439.age * v468 or 1) or 1) or nil;

    if u470 then
        local math_clamp_ret = math.clamp(u470, 0, 1);
        v464 = math.min(v464, math_clamp_ret);
    end;

    local u471;

    if u470 then
        local v472 = sample(u439, "PulseLength", p441, 1000000);
        u471 = u470 - math.max(0, v472) / math.max(Magnitude, 0.001) or nil;
    else
        u471 = nil;
    end;

    local v473 = sample(u439, "FadeLength", p441, 0.2);
    local math_max_ret2 = math.max(0.001, v473);
    local u474 = sample(u439, "MinTransparency", p441, 0);
    local u475 = sample(u439, "MaxTransparency", p441, 1);
    local u476 = sample(u439, "ContractFrom", p441, 2);
    local u477;

    if data.ColorOffsetSpeed then
        u477 = sample(u439, "ColorOffsetSpeed", p441, 0) or nil;
    else
        u477 = nil;
    end;

    local u478;

    if u477 and typeof(data.Color) == "ColorSequence" then
        u478 = flatten(data.Color) or nil;
    else
        u478 = nil;
    end;

    local v479 = sample(u439, "Brightness", p441, 1);
    local math_max_ret3 = math.max(0, v479);
    local v480 = sample(u439, "MinThicknessMultiplier", p441, 1);
    local math_max_ret4 = math.max(0, v480);
    local v481 = sample(u439, "MaxThicknessMultiplier", p441, 1);
    local math_max_ret5 = math.max(math_max_ret4, v481);
    local u482 = sample(u439, "CurveSize0", p441, 0);
    local u483 = sample(u439, "CurveSize1", p441, 0);
    local u484 = u440 + u439.origin.RightVector * u482;
    local v485;

    if v447 and v447:IsA("Attachment") then
        v485 = v447.WorldCFrame.RightVector or u460;
    else
        v485 = u460;
    end;

    local u486 = target - v485 * u483;

    local function baseline(p487) -- Line: 1083
        -- upvalues: u482 (copy), u483 (copy), u440 (copy), u457 (copy), u484 (copy), u486 (copy), target (ref)
        if u482 == 0 and u483 == 0 then
            return u440 + u457 * p487;
        end;

        local v488 = 1 - p487;

        return u440 * v488 ^ 3 + u484 * (3 * v488 ^ 2 * p487) + u486 * (3 * v488 * p487 ^ 2) + target * p487 ^ 3;
    end;

    local u489 = u466 * 0.37;
    local u490 = u466 * 0.17;
    local u491 = u466 * 0.21;
    local seed = u439.seed;
    local u492 = u439.seed + 71;
    local u493 = u439.seed + 37;
    local u494 = u439.seed + 91;
    local math_min_ret = math.min(u439.amplitude * Magnitude, Magnitude / u439.authoredSegmentCount * 4);
    local u495 = data.DisplacementMode == "Local" and (v446.UpVector or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
    local sag = u439.sag;
    local sagShape = u439.sagShape;
    local u496 = sag ~= 0;
    local octaveFrequency = u439.octaveFrequency;
    local octaveWeight = u439.octaveWeight;
    local u497;

    if u482 == 0 then
        u497 = u483 == 0;
    else
        u497 = false;
    end;

    local u498 = math_max_ret4 == math_max_ret5;
    local u499 = u439.frequency * 3;
    local u500;

    if data.ShapeMode == "Strike" then
        u500 = strikeOffsets(u439, u466) or nil;
    else
        u500 = nil;
    end;

    local segmentCount = u439.segmentCount;
    local math_clamp_ret = math.clamp(Magnitude / 25, 0.4, 3);

    local function point(p501) -- Line: 1102
        -- upvalues: u500 (copy), segmentCount (copy), math_clamp_ret (copy), u497 (copy), u440 (copy), u457 (copy), u482 (copy), u483 (copy), u484 (copy), u486 (copy), target (ref), u460 (copy), u462 (copy), u496 (copy), u495 (copy), sagShape (copy), sag (copy), Magnitude (copy), math_min_ret (copy), octaveFrequency (copy), u467 (copy), u489 (copy), seed (copy), octaveWeight (copy), u492 (copy), u439 (copy), u490 (copy), u493 (copy)
        if u500 then
            local v502 = math.clamp(p501, 0, 1) * segmentCount;
            local math_floor_ret = math.floor(v502);
            local v503 = v502 - math_floor_ret;

            if segmentCount <= math_floor_ret then
                math_floor_ret = segmentCount - 1;
                v503 = 1;
            end;

            local v504 = u500[math_floor_ret + 1]:Lerp(u500[math_floor_ret + 2], v503) * math_clamp_ret;
            local v505 = u497 and u440 + u457 * p501;

            if not v505 then
                if u482 == 0 and u483 == 0 then
                    v505 = u440 + u457 * p501;
                else
                    local v506 = 1 - p501;
                    v505 = u440 * v506 ^ 3 + u484 * (3 * v506 ^ 2 * p501) + u486 * (3 * v506 * p501 ^ 2) + target * p501 ^ 3;
                end;
            end;

            local v507 = v505 + u460 * v504.X + u462 * v504.Y;

            if u496 then
                return v507 + u495 * (math.max(0, 4 * p501 * (1 - p501)) ^ sagShape * sag * Magnitude);
            end;

            return v507;
        end;

        local math_sin_ret = math.sin(3.141592653589793 * p501);
        local v508 = math_min_ret;
        local v509 = math.noise(p501 * octaveFrequency[1] - u467, u489, seed) * octaveWeight[1] + math.noise(p501 * octaveFrequency[2] - u467, u489, seed) * octaveWeight[2] + math.noise(p501 * octaveFrequency[3] - u467, u489, seed) * octaveWeight[3];
        local v510 = math.noise(p501 * octaveFrequency[1] - u467, u489, u492) * octaveWeight[1] + math.noise(p501 * octaveFrequency[2] - u467, u489, u492) * octaveWeight[2] + math.noise(p501 * octaveFrequency[3] - u467, u489, u492) * octaveWeight[3];

        if u439.maxRadius then
            local minRadius = u439.minRadius;
            local v511 = u439.maxRadius - u439.minRadius;
            local v512 = (math.noise(p501 * u439.frequency, u490, u493) + 1) * 0.5;
            local v513 = minRadius + v511 * math.clamp(v512, 0, 1);
            local math_sqrt_ret = math.sqrt(v509 * v509 + v510 * v510);
            v508 = v513 / math.max(0.001, math_sqrt_ret);
        end;

        local v514 = u497 and u440 + u457 * p501;

        if not v514 then
            if u482 == 0 and u483 == 0 then
                v514 = u440 + u457 * p501;
            else
                local v515 = 1 - p501;
                v514 = u440 * v515 ^ 3 + u484 * (3 * v515 ^ 2 * p501) + u486 * (3 * v515 * p501 ^ 2) + target * p501 ^ 3;
            end;
        end;

        local v516 = v514 + (u460 * v509 + u462 * v510) * v508 * math_sin_ret;

        if u496 then
            return v516 + u495 * (math.max(0, 4 * p501 * (1 - p501)) ^ sagShape * sag * Magnitude);
        end;

        return v516;
    end;

    local v517 = sample(u439, "Thickness", p441, 0.3);
    local math_max_ret6 = math.max(0, v517);

    local function draw(p518, p519, p520, p521, p522, p523) -- Line: 1131
        -- upvalues: u498 (copy), math_max_ret4 (copy), math_max_ret5 (copy), u499 (copy), u491 (copy), u494 (copy), u443 (copy), u470 (copy), math_max_ret2 (copy), u471 (copy), u475 (copy), u474 (copy), u476 (copy), u442 (copy), u478 (copy), colorAtFlat (ref), u439 (copy), u477 (copy), math_max_ret3 (copy), segment (ref), u445 (copy)
        local v524 = u498 and math_max_ret4;

        if not v524 then
            local v525 = (math.noise(p522 * u499, u491, u494) + 1) * 0.5;
            v524 = math_max_ret4 + (math_max_ret5 - math_max_ret4) * math.clamp(v525, 0, 1);
        end;

        local v526 = u443;

        if u470 then
            local math_clamp_ret2 = math.clamp((u470 - p522) / math_max_ret2, 0, 1);
            local math_clamp_ret3 = math.clamp((p522 - u471) / math_max_ret2, 0, 1);
            local v527 = u475 + (u474 - u475) * math.min(math_clamp_ret2, math_clamp_ret3);
            v526 = math.max(u443, v527);
        end;

        if u476 <= 1 and u476 < v526 then
            local v528 = (v526 - u476) / math.max(0.001, 1 - u476);
            local v529 = math.clamp(v528, 0, 1) * 0.8;
            local v530 = (p520 + p521) * 0.5;
            p520 = p520:Lerp(v530, v529);
            p521 = p521:Lerp(v530, v529);
        end;

        local v531 = u442;
        local v532;

        if u478 then
            v532 = colorAtFlat(u478, (p522 - u439.age * u477) % 1);
            v531 = Color3.new(math.clamp(v532.R * math_max_ret3, 0, 1), math.clamp(v532.G * math_max_ret3, 0, 1), (math.clamp(v532.B * math_max_ret3, 0, 1)));
        else
            v532 = nil;
        end;

        segment(u445, p518, p519, p520, p521, p523 * v524, v531, v526);

        return v532;
    end;

    local v533 = point(0);
    local joints = u439.joints;
    local v534 = nil;
    local v535 = nil;

    for i, v in u439.segments do
        local v536 = joints[i];
        local v537 = (i - 1) / u439.segmentCount;
        local v538 = i / u439.segmentCount;

        if v464 <= v537 then
            PartCache.SetTransparency(v, 1);

            if v536 then
                PartCache.SetTransparency(v536, 1);
            end;
        else
            local math_min_ret2 = math.min(v538, v464);
            local v539 = point(math_min_ret2);
            v534 = draw(v, v536, v533, v539, (v537 + math_min_ret2) * 0.5, math_max_ret6);
            v535 = math_min_ret2 == v464 and v539 and v539 or nil;
            v533 = v539;
        end;
    end;

    for _, v in u439.forks do
        local u540 = point(v.start);
        local v541 = u460 * math.cos(v.angle) + u462 * math.sin(v.angle);
        local v542 = v458 * (u500 and 1.1 or 0.35) + v541;
        local u543 = (v542.Magnitude > 0.0001 and v542.Unit or Vector3.new(0, 1, 0)) * Magnitude * v.length;

        local function forkPoint(p544) -- Line: 1170
            -- upvalues: u500 (copy), Magnitude (copy), v (copy), u466 (ref), u439 (copy), u540 (copy), u543 (copy), u460 (copy), u462 (copy)
            if not u500 then
                local v545 = math.noise(p544 * 7, u466, u439.seed + v.angle) * Magnitude * 0.12 * math.sin(3.141592653589793 * p544);

                return u540 + u543 * p544 + u462 * v545;
            end;

            local v546 = Magnitude * v.length * 0.3 * math.sin(3.141592653589793 * p544);
            local v547 = math.noise(p544 * 9, u466, u439.seed + v.angle) * v546;
            local v548 = math.noise(p544 * 9, u466, u439.seed + v.angle + 17) * v546;

            return u540 + u543 * p544 + u460 * v547 + u462 * v548;
        end;

        local v549 = forkPoint(0);
        local v550 = v;

        for i, v2 in v.parts do
            local v551 = v550.joints[i];
            local v552 = (i - 1) / #v550.parts;
            local v553 = i / #v550.parts;

            if v464 <= v550.start then
                PartCache.SetTransparency(v2, 1);

                if v551 then
                    PartCache.SetTransparency(v551, 1);
                end;
            else
                local v554 = math_max_ret6 * 0.5 ^ v550.level * (1 - v552);
                local v555 = forkPoint(v553);
                draw(v2, v551, v549, v555, v550.start + v553 * v550.length, v554);
                v549 = v555;
            end;
        end;
    end;

    if u439.hitResult and (v464 >= 0.999 and (target - u439.hitResult.Position).Magnitude < 0.5) then
        p438:_impact(u439, u439.hitResult);
    end;

    if u439.circleHit then
        p438:_drawCircle(u439, u445, v534 or (u439.unlitColor or u442));
    end;

    u445:Flush();
    u439.holder.CFrame = CFrame.new(v535 or point(v464));
end;

local function sequenceNumberFlat(p556, p557) -- Line: 1202
    local times = p556.times;
    local values = p556.values;
    local count = p556.count;

    for i = 2, count do
        local v558 = times[i];

        if p557 <= v558 then
            local v559 = times[i - 1];
            local v560 = values[i - 1];

            return v560 + (values[i] - v560) * ((p557 - v559) / math.max(0.00001, v558 - v559));
        end;

        local _ = i;
    end;

    return values[count];
end;

local function sequenceNumber(p561, p562) -- Line: 1215
    -- upvalues: sequenceNumberFlat (copy), flatten (copy)
    return sequenceNumberFlat(flatten(p561), p562);
end;

function u1._beamGraphs(p563, p564, p565) -- Line: 1219
    -- upvalues: u8 (copy), u9 (copy), byGraphName (copy), flatten (copy), sequenceNumberFlat (copy), colorAtFlat (copy)
    local GraphBlender = p564.data.GraphBlender;

    if not (GraphBlender and GraphBlender.Parent) then
        return;
    end;

    local TotalKeyFrames = p564.data.TotalKeyFrames;
    local v566 = (typeof(TotalKeyFrames) ~= "number" or (TotalKeyFrames ~= TotalKeyFrames or (math.abs(TotalKeyFrames) >= (1 / 0) or not TotalKeyFrames))) and 100 or TotalKeyFrames;
    local v567 = p565 * math.max(1, v566);
    local math_floor_ret = math.floor(v567);

    if p564.graphStep == math_floor_ret then
        return;
    end;

    p564.graphStep = math_floor_ret;

    for _, v in u8 do
        local v568 = GraphBlender:FindFirstChild(u9[v]);

        if v568 then
            local Children = v568:GetChildren();
            table.sort(Children, byGraphName);
            local v569 = Children[1];
            local v570 = v;
            local v571 = 0;

            for _, v2 in Children do
                local DurationOfBlend = v2:FindFirstChild("DurationOfBlend");
                local v572;

                if DurationOfBlend then
                    local Value = DurationOfBlend.Value;
                    v572 = p564.life;

                    if typeof(Value) == "number" and (Value == Value and (math.abs(Value) < (1 / 0) and Value)) then
                        v572 = Value;
                    end;

                    if not v572 then
                        v572 = p564.life;
                    end;
                else
                    v572 = p564.life;
                end;

                if p564.age <= v571 + math.max(0.001, v572) then
                    v569 = v2;
                    break;
                end;

                v571 = v571 + math.max(0.001, v572);
                v569 = v2;
            end;

            local v573;

            if v569 then
                v573 = v569:FindFirstChild(v570);
            else
                v573 = v569;
            end;

            if v569 then
                v569 = v569:FindFirstChild("BlendSpeed");
            end;

            if v573 and v569 then
                local v574 = p564.visual[v570];
                local v575 = flatten(v573[v570]);
                local v576 = flatten(v574);
                local v577 = sequenceNumberFlat(flatten(v569.Transparency), p565);
                local math_clamp_ret = math.clamp(v577, 0, 1);
                local v578 = {};
                local v579 = {};

                for _, v2 in { v575, v576 } do
                    local times = v2.times;

                    for i = 1, v2.count do
                        local v580 = times[i];
                        local v581;

                        if v578[v580] then
                            v581 = i;
                        else
                            v578[v580] = true;
                            table.insert(v579, v580);
                            v581 = i;
                        end;
                    end;
                end;

                table.sort(v579);

                if #v579 > 20 then
                    v579 = {};
                    table.insert(v579, 0);
                    table.insert(v579, 0.05263157894736842);
                    table.insert(v579, 0.10526315789473684);
                    table.insert(v579, 0.15789473684210525);
                    table.insert(v579, 0.21052631578947367);
                    table.insert(v579, 0.2631578947368421);
                    table.insert(v579, 0.3157894736842105);
                    table.insert(v579, 0.3684210526315789);
                    table.insert(v579, 0.42105263157894735);
                    table.insert(v579, 0.47368421052631576);
                    table.insert(v579, 0.5263157894736842);
                    table.insert(v579, 0.5789473684210527);
                    table.insert(v579, 0.631578947368421);
                    table.insert(v579, 0.6842105263157895);
                    table.insert(v579, 0.7368421052631579);
                    table.insert(v579, 0.7894736842105263);
                    table.insert(v579, 0.8421052631578947);
                    table.insert(v579, 0.8947368421052632);
                    table.insert(v579, 0.9473684210526315);
                    table.insert(v579, 1);
                end;

                local v582 = {};

                for _, v2 in v579 do
                    if v570 == "Color" then
                        local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
                        local v583 = colorAtFlat(v576, v2);
                        local v584 = colorAtFlat(v575, v2);
                        table.insert(v582, ColorSequenceKeypoint_new(v2, v583:Lerp(v584, math_clamp_ret)));
                    else
                        local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                        local v585 = sequenceNumberFlat(v576, v2) * (1 - math_clamp_ret) + sequenceNumberFlat(v575, v2) * math_clamp_ret;
                        local math_clamp_ret2 = math.clamp(v585, 0, 1);
                        table.insert(v582, NumberSequenceKeypoint_new(v2, math_clamp_ret2));
                    end;
                end;

                p564.visual[v570] = v570 == "Color" and ColorSequence.new(v582) or NumberSequence.new(v582);
            end;
        end;
    end;
end;

function u1._render(p586, p587, p588) -- Line: 1264
    -- upvalues: colorAtFlat (copy), flatten (copy), sample (copy), frame (copy), u12 (copy)
    local data = p587.data;
    local math_clamp_ret = math.clamp(p587.age / p587.life, 0, 1);
    local v589 = p587.inheritedColor and p587.baseColor;

    if not v589 then
        local Color = data.Color;
        v589 = p587.baseColor;
        local v590 = typeof(Color);

        if v590 == "Color3" then
            v589 = Color;
        elseif v590 == "ColorSequence" then
            v589 = colorAtFlat(flatten(Color), math_clamp_ret);
        end;
    end;

    p587.unlitColor = v589;
    local v591 = sample(p587, "Transparency", math_clamp_ret, p587.kind == "Part" and (p587.baseTransparency or 0) or 0);
    local v592 = sample(p587, "Brightness", math_clamp_ret, 1);
    local math_max_ret = math.max(0, v592);
    local Color3_new_ret = Color3.new(math.clamp(v589.R * math_max_ret, 0, 1), math.clamp(v589.G * math_max_ret, 0, 1), (math.clamp(v589.B * math_max_ret, 0, 1)));
    local origin = p587.origin;

    if p587.context and (p587.context.parent and not p587.context.parent.dead) then
        origin = p587.context.parent.holder.CFrame * p587.context.relative;
    elseif p587.kind == "Lightning" then
        local Attachment0 = p587.source:FindFirstChild("Attachment0");
        local v593 = Attachment0 and (Attachment0:IsA("ObjectValue") and Attachment0.Value) or nil;

        if v593 and v593:IsA("Attachment") then
            origin = v593.WorldCFrame;
        elseif data.DirMode == "Follow" or data.LockedToPart then
            origin = frame(p587.source) or origin;
        end;
    elseif data.DirMode == "Follow" or data.LockedToPart then
        origin = frame(p587.source) or origin;
    end;

    if p587.kind == "Lightning" then
        p587.origin = origin;
    end;

    if p587.kind == "Rock" then
        local v594 = sample(p587, "Gravity", math_clamp_ret, 196.2);
        local math_max_ret2 = math.max(0, v594);
        local v595 = p587.velocity * p588 - Vector3.new(0, 1, 0) * (math_max_ret2 * 0.5 * p588 * p588);
        local v596 = origin.Position + p587.position + p587.offset;
        local v597;

        if v595.Magnitude > 0.0001 then
            v597 = workspace:Raycast(v596, v595, p587.params) or nil;
        else
            v597 = nil;
        end;

        p587.velocity = p587.velocity - Vector3.new(0, 1, 0) * math_max_ret2 * p588;

        if v597 then
            p587.offset = v597.Position + v597.Normal * p587.baseSize.Y * 0.5 - origin.Position - p587.position;
            local v598 = p587.velocity:Dot(v597.Normal);

            if v598 < 0 then
                p587.velocity = p587.velocity - (1 + p587.bounce) * v598 * v597.Normal;
            end;

            local velocity = p587.velocity;
            local Friction = data.Friction;
            local v599 = (typeof(Friction) ~= "number" or (Friction ~= Friction or (math.abs(Friction) >= (1 / 0) or not Friction))) and 0.4 or Friction;
            p587.velocity = velocity * (1 - math.clamp(v599, 0, 1));
            local Magnitude = p587.velocity.Magnitude;
            local SettleSpeed = data.SettleSpeed;
            local v600 = (typeof(SettleSpeed) ~= "number" or (SettleSpeed ~= SettleSpeed or (math.abs(SettleSpeed) >= (1 / 0) or not SettleSpeed))) and 3 or SettleSpeed;

            if Magnitude < math.max(0, v600) then
                p587.velocity = Vector3.new(0, 0, 0);
                p587.settled = true;
            end;
        elseif not p587.settled then
            p587.offset = p587.offset + v595;
        end;

        p587.rotation = p587.rotation + p587.tumble * p588 * (p587.settled and 0 or 1);
    else
        local v601 = sample(p587, "Speed", math_clamp_ret, 0);
        local v602 = typeof(data.Acceleration) == "Vector3" and (data.Acceleration or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
        local AccelerationTowardsInstance = data.AccelerationTowardsInstance;

        if AccelerationTowardsInstance then
            local AccelTarget = p587.source:FindFirstChild("AccelTarget");
            AccelerationTowardsInstance = frame(AccelTarget and (AccelTarget:IsA("ObjectValue") and AccelTarget.Value) or nil);
        end;

        if AccelerationTowardsInstance then
            local v603 = AccelerationTowardsInstance.Position - (origin.Position + p587.offset + p587.position);
            v602 = v602 + (v603.Magnitude > 0.0001 and v603.Unit or Vector3.new(0, 1, 0)) * sample(p587, "AccelStrength", math_clamp_ret, 0);
        end;

        if data.Legacy then
            local offset = p587.offset;
            local v604 = p587.direction * v601;
            local Drag = data.Drag;
            local v605 = (typeof(Drag) ~= "number" or (Drag ~= Drag or (math.abs(Drag) >= (1 / 0) or not Drag))) and 0 or Drag;
            local v606 = -math.max(0, v605) * math_clamp_ret;
            p587.offset = offset + (v604 * math.exp(v606) + v602 * math_clamp_ret) * p588 * 10;
        else
            local v607 = p587.velocity + v602 * p588;
            local Drag = data.Drag;
            local v608 = (typeof(Drag) ~= "number" or (Drag ~= Drag or (math.abs(Drag) >= (1 / 0) or not Drag))) and 0 or Drag;
            local v609 = -math.max(0, v608) * p588;
            p587.velocity = v607 * math.exp(v609);
            p587.offset = p587.offset + (p587.direction * v601 + p587.velocity) * p588;
        end;
    end;

    local v610 = sample(p587, "PosOffsetX", math_clamp_ret, 0);
    local v611 = sample(p587, "PosOffsetY", math_clamp_ret, 0);
    local v612 = sample(p587, "PosOffsetZ", math_clamp_ret, 0);
    local Vector3_new_ret = Vector3.new(v610, v611, v612);

    if data.DisplacementMode == "Local" then
        Vector3_new_ret = origin:VectorToWorldSpace(Vector3_new_ret);
    end;

    local v613 = sample(p587, "Turbulence", math_clamp_ret, 0);
    local TurbulenceFrequency = data.TurbulenceFrequency;
    local v614 = (typeof(TurbulenceFrequency) ~= "number" or (TurbulenceFrequency ~= TurbulenceFrequency or (math.abs(TurbulenceFrequency) >= (1 / 0) or not TurbulenceFrequency))) and 1 or TurbulenceFrequency;
    local math_max_ret2 = math.max(0, v614);
    local math_noise_ret = math.noise(p587.age * math_max_ret2, p587.seed);
    local math_noise_ret2 = math.noise(p587.seed, p587.age * math_max_ret2);
    local v615 = Vector3_new_ret + Vector3.new(math_noise_ret, math_noise_ret2, math.noise(p587.seed + 19, p587.age * math_max_ret2)) * v613;
    local v616 = origin.Position + p587.position + p587.offset + v615;

    if p587.kind == "Lightning" then
        p586:_drawLightning(p587, v616, math_clamp_ret, Color3_new_ret, v591, p588);
    elseif p587.kind == "CameraShake" then
        p587.holder.CFrame = CFrame.new(v616);
    elseif p587.kind == "PointLight" then
        p587.holder.CFrame = CFrame.new(v616) * origin.Rotation;
        local visual = p587.visual;
        local v617 = sample(p587, "PLRange", math_clamp_ret, p587.source.Range);
        visual.Range = math.max(0, v617);
        local visual2 = p587.visual;
        local v618 = sample(p587, "PLBrightness", math_clamp_ret, p587.source.Brightness);
        visual2.Brightness = math.max(0, v618);
        local visual3 = p587.visual;
        local PLColor = data.PLColor;
        local Color = p587.source.Color;
        local v619 = typeof(PLColor);

        if v619 == "Color3" then
            Color = PLColor;
        elseif v619 == "ColorSequence" then
            Color = colorAtFlat(flatten(PLColor), math_clamp_ret);
        end;

        visual3.Color = Color;
        p587.visual.Enabled = true;
    elseif p587.kind == "Beam" then
        p587.holder.CFrame = CFrame.new(v616) * origin.Rotation;

        for _, v in { "Brightness", "CurveSize0", "CurveSize1", "Width0", "Width1", "LightEmission", "Segments", "TextureLength", "TextureSpeed" } do
            if data[v] ~= nil then
                local v620 = sample(p587, v, math_clamp_ret, p587.source[v]);

                if v == "Width0" or (v == "Width1" or v == "Brightness") then
                    v620 = math.max(0, v620);
                elseif v == "LightEmission" then
                    v620 = math.clamp(v620, 0, 1);
                elseif v == "Segments" then
                    local math_clamp_ret2 = math.clamp(v620, 1, 100);
                    v620 = math.floor(math_clamp_ret2);
                end;

                p587.visual[v] = v620;
            end;
        end;

        p586:_beamGraphs(p587, math_clamp_ret);
        p587.visual.Enabled = true;
    else
        local v621 = sample(p587, "Scale", math_clamp_ret, 1);
        local math_max_ret3 = math.max(0.001, v621);
        local v622 = p587.kind == "Rock" and p587.baseSize * math_max_ret3;

        if not v622 then
            local v623 = sample(p587, "SizeX", math_clamp_ret, p587.baseSize.X);
            local math_abs_ret = math.abs(v623);
            local v624 = sample(p587, "SizeY", math_clamp_ret, p587.baseSize.Y);
            local math_abs_ret2 = math.abs(v624);
            local v625 = sample(p587, "SizeZ", math_clamp_ret, p587.baseSize.Z);
            local math_abs_ret3 = math.abs(v625);
            v622 = Vector3.new(math_abs_ret, math_abs_ret2, math_abs_ret3) * math_max_ret3 * (p587.sizeRatio or Vector3.new(1, 1, 1));
        end;

        local math_clamp_ret2 = math.clamp(v622.X, 0.001, 2048);
        local math_clamp_ret3 = math.clamp(v622.Y, 0.001, 2048);
        local math_clamp_ret4 = math.clamp(v622.Z, 0.001, 2048);
        local Vector3_new_ret2 = Vector3.new(math_clamp_ret2, math_clamp_ret3, math_clamp_ret4);

        if p587.specialMesh then
            p587.specialMesh.Scale = Vector3_new_ret2;
        else
            p587.holder.Size = Vector3_new_ret2;
        end;

        if p587.kind ~= "Rock" then
            local v626 = sample(p587, "RotSpeedX", math_clamp_ret, 0);
            local v627 = sample(p587, "RotSpeedY", math_clamp_ret, 0);
            local v628 = sample(p587, "RotSpeedZ", math_clamp_ret, 0);
            local v629 = Vector3.new(v626, v627, v628) * 0.017453292519943295;

            if data.RotMode == "OverLife" or data.Legacy then
                p587.rotation = v629;
            else
                p587.rotation = p587.rotation + v629 * p588;
            end;
        end;

        local v630 = origin.Rotation * p587.initialRotation * CFrame.Angles(p587.rotation.X, p587.rotation.Y, p587.rotation.Z);

        if data.VelocityVectored then
            p587.direction = v630:VectorToWorldSpace(u12[data.EmissionDirection] or Vector3.new(0, 1, 0));
        end;

        if p587.kind == "Rock" and (data.SinkOut and math_clamp_ret > 0.8) then
            v616 = v616 - Vector3.new(0, 1, 0) * ((math_clamp_ret - 0.8) / 0.2 * p587.baseSize.Y);
            v591 = math.max(v591, (math_clamp_ret - 0.9) / 0.1);
        end;

        p587.holder.CFrame = CFrame.new(v616) * v630;

        if #p587.decals > 0 then
            for _, v in p587.decals do
                v.Color3 = Color3_new_ret;
                v.Transparency = v591;
            end;

            p587.holder.Transparency = p587.baseTransparency;
        else
            local holder = p587.holder;
            p587.holder.Color = Color3_new_ret;
            holder.Transparency = v591;
        end;
    end;

    for _, v in p587.native do
        local object = v.object;

        if object.Parent then
            if not v.started and p587.age >= v.start then
                v.started = true;

                if v.particle then
                    object:Emit((math.floor(v.count)));
                end;
            end;

            local v631 = v.started and p587.age < math.min(v.finish, p587.life);
            object.Enabled = v631;
        end;
    end;
end;

function u1._remove(p632, p633) -- Line: 1367
    -- upvalues: releaseStyle (copy)
    if p633.dead then
        return;
    end;

    p633.dead = true;
    p632:_releaseSegments(p633);
    p632.segments = p632.segments - (p633.segmentCost or 0);

    if p633.impact then
        p632.impacts[p633.impact] = nil;
        p633.impact:Destroy();
    end;

    if p633.holder then
        p633.holder:Destroy();
    end;

    local styleShare = p633.styleShare;

    if not styleShare then
        return;
    end;

    p633.styleShare = nil;
    p633.container = nil;
    releaseStyle(styleShare);
end;

function u1._cameraOffset(p634, p635) -- Line: 1377
    -- upvalues: sample (copy)
    local v636 = Vector3.new(0, 0, 0);
    local v637 = Vector3.new(0, 0, 0);
    local v638 = false;

    for _, v in p634.active do
        if v.kind == "CameraShake" and v.age < v.life then
            local v639 = v.age / v.life;
            local v640 = sample(v, "ShakeFalloff", v639, 500);
            local math_max_ret = math.max(0.01, v640);
            local math_clamp_ret = math.clamp(1 - (p635.Position - v.holder.Position).Magnitude / math_max_ret, 0, 1);
            local v641 = sample(v, "ShakeFrequency", v639, 12);
            local math_max_ret2 = math.max(0, v641);
            local v642 = v.age * math_max_ret2;
            local math_noise_ret = math.noise(v642, v.seed);
            local math_noise_ret2 = math.noise(v.seed, v642);
            local v643 = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(v642, v.seed + 27)) * 2;
            v636 = v636 + v643 * sample(v, "ShakeAmplitude", v639, 0) * math_clamp_ret;
            local v644 = sample(v, "ShakeRotAmplitude", v639, 0);
            v637 = v637 + v643 * math.rad(v644) * math_clamp_ret;
            v638 = v638 or math_clamp_ret > 0;
        end;
    end;

    return v636, v637;
end;

function u1._camera(p645) -- Line: 1395
    -- upvalues: CameraMotion (copy)
    CameraMotion:Update();
end;

local function geometry(p646) -- Line: 1398
    local Factors = p646:FindFirstChild("Factors");
    local RenderTemplate = p646:FindFirstChild("RenderTemplate");

    if RenderTemplate then
        p646 = RenderTemplate;
    elseif Factors then
        p646 = Factors:FindFirstChild("RenderTemplate") or p646;
    end;

    if not p646:IsA("BasePart") then
        return nil, p646;
    end;

    local v647 = p646:FindFirstChildOfClass("SpecialMesh");

    return v647 and v647.Scale or p646.Size, p646;
end;

function u1._watch(p648, p649, p650) -- Line: 1406
    -- upvalues: LiveSource (copy), geometry (copy)
    if p648.live[p649] then
        return;
    end;

    local v651 = LiveSource.new(p649);
    v651.lastData = p650;
    v651.sizeRatio = Vector3.new(1, 1, 1);
    local v652, v653 = geometry(p649);
    v651.geometry = v652;
    v651.template = v653;
    v651.baseSize = v651.geometry;
    local EmitParent = p649:FindFirstChild("EmitParent");
    v651:Reference(EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil);
    v651.dirty = false;
    p648.live[p649] = v651;
end;

function u1._refreshStyle(p654, u655) -- Line: 1417
    -- upvalues: u1 (copy), joinStyle (copy), eachSegmentPart (copy), releaseStyle (copy), LiveSource (copy)
    if u655.kind ~= "Lightning" then
        return;
    end;

    local EmitParent = u655.source:FindFirstChild("EmitParent");
    local v656 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;
    local v657 = v656 and v656:FindFirstChildWhichIsA("Highlight", true) or nil;
    local styleShare = u655.styleShare;

    if not (v657 and (v657.Enabled or styleShare)) then
        if styleShare then
            local u658 = p654:_folder();
            u655.holder.Parent = u658;
            eachSegmentPart(u655, function(p659) -- Line: 1436
                -- upvalues: u658 (copy)
                p659.Parent = u658;
            end);
            local styleShare2 = u655.styleShare;

            if not styleShare2 then
                return;
            end;

            u655.styleShare = nil;
            u655.container = nil;
            releaseStyle(styleShare2);
        end;

        return;
    end;

    if not styleShare or styleShare.style ~= v657 then
        u655.styleShare = nil;
        u655.container = nil;
        local v660 = v657.Enabled and u1.HighlightWarning(u655.data, u655.source);

        if v660 then
            p654:_warn(u655.source:GetFullName() .. " · " .. v660);
        end;

        joinStyle(u655, v657);
        u655.holder.Parent = u655.container;
        eachSegmentPart(u655, function(p661) -- Line: 1429
            -- upvalues: u655 (copy)
            p661.Parent = u655.container;
        end);

        if styleShare then
            releaseStyle(styleShare);
        end;
    end;

    LiveSource.Copy(v657, u655.styleShare.highlight);
end;

local function different(p662, p663, p664) -- Line: 1441
    -- upvalues: LiveSource (copy)
    for _, v in p664 do
        if not LiveSource.Equal(p662[v], p663[v]) then
            return true;
        end;
    end;

    return false;
end;

local u665 = {
    PosX = true,
    PosY = true,
    PosZ = true,
    PosMode = true,
    RotX = true,
    RotY = true,
    RotZ = true,
    EmissionDirection = true,
    SpreadAngle = true,
    Legacy = true,
    VelocityVectored = true,
    DirMode = true,
    UseShape = true,
    Shape = true,
    ShapeDirection = true,
    ShapeInOut = true,
    IsLightning = true
};
local u666 = {
    TargetMode = true,
    SeekRadius = true,
    SeekBias = true,
    Length = true,
    Raycast = true
};
local u667 = {
    EmitDelay = true,
    EmitDuration = true,
    EmitCount = true
};

local function touches(p668, p669, p670) -- Line: 1453
    for i in p668 do
        if p669[i] then
            return true;
        end;
    end;

    if p670 then
        for i in p669 do
            if p668[i .. "LinkedTo"] then
                return true;
            end;

            local v671 = p670[i .. "LinkedTo"];

            if typeof(v671) == "string" and p668[v671] then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1._refreshRecord(p672, p673, p674, p675, p676) -- Line: 1465
    -- upvalues: LiveSource (copy), sample (copy), touches (copy), u665 (copy), colorAtFlat (copy), flatten (copy), u667 (copy), u666 (copy), Surface (copy)
    local data = p673.data;
    local v677 = p673.age / p673.life;

    if p676 and data ~= p675.lastData then
        p676 = nil;
    end;

    if p676 then
        for i in p676 do
            local ranges = p673.ranges;
            p673.samples[i] = nil;
            ranges[i] = nil;
        end;
    else
        for i in p673.samples do
            if not LiveSource.Equal(data[i], p674[i]) then
                p673.samples[i] = nil;
            end;
        end;

        for i in p673.ranges do
            if not LiveSource.Equal(data[i], p674[i]) then
                p673.ranges[i] = nil;
            end;
        end;
    end;

    local sizeRatio = p675.sizeRatio;
    p673.data = p674;
    p673.sizeRatio = sizeRatio;
    p673.linkMap = nil;
    p673.nextDrawAt = nil;
    local v678 = sample(p673, "Lifetime", 0, 1);
    p673.life = math.clamp(v678, 0.03, 120);
    p673.age = v677 * p673.life;
    p673.graphStep = nil;
    local v679 = not p676 or touches(p676, u665, p674);

    if v679 then
        p672:_pose(p673);
    end;

    if not p673.inheritedColor then
        local Color = p673.source.Color;
        local baseColor = p673.baseColor;
        local v680 = typeof(Color);

        if v680 == "Color3" then
            baseColor = Color;
        elseif v680 == "ColorSequence" then
            baseColor = colorAtFlat(flatten(Color), 0);
        end;

        p673.baseColor = baseColor;
    end;

    if p676 and next(p676) ~= nil then
        local v681 = u667;
        local v682 = false;

        for i in p676 do
            if v681[i] then
                v682 = true;
                break;
            end;
        end;

        if v682 then
            for i, v in p673.cloneMap do
                if v.Parent and (i.Parent and (p673.kind ~= "Rock" or v ~= p673.holder)) then
                    LiveSource.Copy(i, v);
                end;
            end;
        end;
    else
        for i, v in p673.cloneMap do
            if v.Parent and (i.Parent and (p673.kind ~= "Rock" or v ~= p673.holder)) then
                LiveSource.Copy(i, v);
            end;
        end;
    end;

    if p673.kind == "Lightning" or p673.kind == "CameraShake" then
        p673.holder.Transparency = 1;
    end;

    if p673.template:IsA("BasePart") then
        p673.baseTransparency = p673.template.Transparency;
    end;

    if p673.kind == "Lightning" then
        local v683 = false;

        for _, v in { "SegmentCount", "ShapeMode", "ForkChance", "ForkDepth", "ForkLengthScale" } do
            if not LiveSource.Equal(data[v], p674[v]) then
                v683 = true;
                break;
            end;
        end;

        if v683 then
            p672:_releaseSegments(p673);
            p672:_lightning(p673);
        else
            p672:_lightningValues(p673);
        end;

        local Attachment1 = p673.source:FindFirstChild("Attachment1");
        local v684 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;

        if v684 and v684:IsA("Attachment") then
            p673.target = v684.WorldPosition;
            p673.hitResult = nil;
        elseif p674.TargetMode == "Seek" then
            if v679 or touches(p676, u666, p674) then
                local v685, v686, v687 = p672:_seek(p673, p673.origin.Position + p673.position + p673.offset, p673.direction);
                p673.target = v685;
                p673.hitInstance = v686;
                p673.hitResult = v687;
                p673.desiredTarget = p673.target;
            end;
        elseif p674.Raycast == true then
            p673.aimAt = nil;
            local v688, v689, v690 = p672:_aim(p673, p673.origin.Position + p673.position + p673.offset, p673.direction);
            p673.target = v688;
            p673.hitInstance = v689;
            p673.hitResult = v690;
        else
            p673.hitResult = nil;
        end;
    elseif p673.kind == "Rock" then
        local v691 = sample(p673, "Bounciness", 0, 0.4);
        p673.bounce = math.clamp(v691, 0, 1);
        local rockSizeUnit = p673.rockSizeUnit;
        local v692 = sample(p673, "ChunkScale", 0, 1);
        p673.baseSize = rockSizeUnit * math.max(0.02, v692) * (p673.sizeRatio or Vector3.new(1, 1, 1));
        local tumbleUnit = p673.tumbleUnit;
        local v693 = sample(p673, "TumbleSpeed", 0, 80);
        p673.tumble = tumbleUnit * math.rad(v693);
        local Speed = data.Speed;
        local v694 = (typeof(Speed) ~= "number" or (Speed ~= Speed or (math.abs(Speed) >= (1 / 0) or not Speed))) and 35 or Speed;
        local v695 = sample(p673, "Speed", 0, 35);

        if v694 ~= 0 and v695 ~= v694 then
            p673.velocity = p673.velocity * (v695 / v694);
        end;

        if data.InheritFloor ~= p674.InheritFloor then
            p673.inheritedColor = false;
            p673.holder.Material = Enum.Material.Slate;
            p673.holder.MaterialVariant = p673.template:IsA("BasePart") and (p673.template.MaterialVariant or "") or "";

            if p674.InheritFloor then
                local v696 = p672:_raycast(p673.origin.Position + p673.position, Vector3.new(-0, -1000, -0), p673.params);

                if v696 and Surface.Usable(v696.Instance) then
                    local holder = p673.holder;
                    local MaterialVariant = v696.Instance.MaterialVariant;
                    p673.holder.Material = v696.Material;
                    holder.MaterialVariant = MaterialVariant;
                    p673.baseColor = v696.Instance.Color;
                    p673.inheritedColor = true;
                end;
            end;
        end;
    end;

    p672:_refreshStyle(p673);
    local PartLife = p674.PartLife;
    local v697 = (typeof(PartLife) ~= "number" or (PartLife ~= PartLife or (math.abs(PartLife) >= (1 / 0) or not PartLife))) and 0 or PartLife;
    p673.tail = math.clamp(v697, 0, 120);

    for _, v in p673.native do
        local object = v.object;

        if v.particle then
            local Attribute = object:GetAttribute("EmitDelay");
            local v698 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (math.abs(Attribute) >= (1 / 0) or not Attribute))) and 0 or Attribute;
            v.start = math.clamp(v698, 0, 600);
            local start = v.start;
            local Attribute2 = object:GetAttribute("EmitDuration");
            local v699 = (typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (math.abs(Attribute2) >= (1 / 0) or not Attribute2))) and 0 or Attribute2;
            v.finish = start + math.clamp(v699, 0, 600);
            local Attribute3 = object:GetAttribute("EmitCount");
            local v700 = (typeof(Attribute3) ~= "number" or (Attribute3 ~= Attribute3 or (math.abs(Attribute3) >= (1 / 0) or not Attribute3))) and 1 or Attribute3;
            v.count = math.clamp(v700, 0, 10000);
            p673.tail = math.max(p673.tail, object.Lifetime.Max);
        else
            v.finish = p673.life;
        end;
    end;

    if p673.age < p673.life then
        p672:_render(p673, 0);
    end;
end;

function u1._softRefresh(p701, p702, p703) -- Line: 1542
    -- upvalues: LiveSource (copy), colorAtFlat (copy), flatten (copy)
    local data = p702.data;

    for i in p702.samples do
        if not LiveSource.Equal(data[i], p703[i]) then
            p702.samples[i] = nil;
        end;
    end;

    for i in p702.ranges do
        if not LiveSource.Equal(data[i], p703[i]) then
            p702.ranges[i] = nil;
        end;
    end;

    p702.data = p703;
    p702.linkMap = nil;

    if p702.template:IsA("BasePart") then
        p702.baseTransparency = p702.template.Transparency;
    end;

    if not p702.inheritedColor then
        local Color = p702.source.Color;
        local baseColor = p702.baseColor;
        local v704 = typeof(Color);

        if v704 == "Color3" then
            baseColor = Color;
        elseif v704 == "ColorSequence" then
            baseColor = colorAtFlat(flatten(Color), 0);
        end;

        p702.baseColor = baseColor;
    end;

    if p702.kind == "Lightning" then
        local smooth = p702.smooth;
        local segmentCount = p702.segmentCount;
        local authoredSegmentCount = p702.authoredSegmentCount;
        p701:_lightningValues(p702);
        p702.smooth = smooth;
        p702.segmentCount = segmentCount;
        p702.authoredSegmentCount = authoredSegmentCount;
    end;

    p701:_refreshStyle(p702);
end;

function u1._refreshLive(u705) -- Line: 1558
    -- upvalues: read (copy), geometry (copy), LiveSource (copy)
    if u705.time < u705.liveAt then
        return;
    end;

    u705.liveAt = u705.time + 0.03333333333333333;
    local v706 = {};

    for _, v in u705.jobs do
        v706[v.source] = true;
    end;

    for _, v in u705.active do
        v706[v.source] = true;
    end;

    for i, v in u705.live do
        if i.Parent and v706[i] then
            local EmitParent = i:FindFirstChild("EmitParent");
            v:Reference(EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil);
            local u707 = v:Consume();

            if u707 or v:ConsumeDriven() then
                local success, result = pcall(function() -- Line: 1570
                    -- upvalues: read (ref), i (copy), u707 (copy), u705 (copy), v (copy), geometry (ref), LiveSource (ref)
                    local v708 = read(i);

                    if not u707 then
                        for _, v2 in u705.jobs do
                            if v2.source == i then
                                v2.data = v708;
                            end;
                        end;

                        for _, v2 in u705.active do
                            if v2.source == i then
                                u705:_softRefresh(v2, v708);
                            end;
                        end;

                        v.lastData = v708;

                        return;
                    end;

                    local v709, v710 = geometry(i);

                    if v709 and (v.geometry and v709 ~= v.geometry) then
                        local lastData = v.lastData;
                        local v711 = false;

                        for _, v2 in { "SizeX", "SizeY", "SizeZ", "Scale", "ChunkScale" } do
                            if not LiveSource.Equal(lastData[v2], v708[v2]) then
                                v711 = true;
                                break;
                            end;
                        end;

                        if not v711 then
                            local geometry2 = v.geometry;
                            local v712 = v;
                            local sizeRatio = v712.sizeRatio;
                            local v713 = v709.X / math.max(0.001, geometry2.X);
                            local v714 = v709.Y / math.max(0.001, geometry2.Y);
                            local v715 = v709.Z / math.max(0.001, geometry2.Z);
                            v712.sizeRatio = sizeRatio * Vector3.new(v713, v714, v715);
                        end;
                    end;

                    v.geometry = v709;
                    v.template = v710;

                    for _, v2 in u705.jobs do
                        if v2.source == i then
                            local Rate = v708.Rate;
                            local v716 = (typeof(Rate) ~= "number" or (Rate ~= Rate or (math.abs(Rate) >= (1 / 0) or not Rate))) and 10 or Rate;
                            local math_clamp_ret = math.clamp(v716, 0, 1000);

                            if not v2.started then
                                local created = v2.created;
                                local EmitDelay = v708.EmitDelay;
                                local v717 = (typeof(EmitDelay) ~= "number" or (EmitDelay ~= EmitDelay or (math.abs(EmitDelay) >= (1 / 0) or not EmitDelay))) and 0 or EmitDelay;
                                v2.start = created + math.clamp(v717, 0, 600);
                            end;

                            if math_clamp_ret == v2.rate then
                                if not v2.started then
                                    v2.next = v2.start + (math_clamp_ret > 0 and (1 / math_clamp_ret or (1 / 0)) or (1 / 0));
                                end;
                            else
                                local v718 = v2.rate > 0 and (math.clamp((v2.next - u705.time) * v2.rate, 0, 1) or 0) or 0;
                                v2.next = math_clamp_ret > 0 and (math.max(v2.start, u705.time) + v718 / math_clamp_ret or (1 / 0)) or (1 / 0);
                            end;

                            v2.data = v708;
                            v2.rate = math_clamp_ret;
                            local v719;

                            if v2.continuous then
                                v719 = math_clamp_ret > 0 and 1 or 0;
                            else
                                local EmitCount = v708.EmitCount;
                                local v720 = (typeof(EmitCount) ~= "number" or (EmitCount ~= EmitCount or (math.abs(EmitCount) >= (1 / 0) or not EmitCount))) and 1 or EmitCount;
                                v719 = math.clamp(v720, 0, 10000);
                            end;

                            v2.count = v719;
                            local start = v2.start;
                            local v721;

                            if v2.continuous then
                                v721 = (1 / 0);
                            else
                                local EmitDuration = v708.EmitDuration;
                                local v722 = (typeof(EmitDuration) ~= "number" or (EmitDuration ~= EmitDuration or (math.abs(EmitDuration) >= (1 / 0) or not EmitDuration))) and 0 or EmitDuration;
                                v721 = math.clamp(v722, 0, 600);
                            end;

                            v2.finish = start + v721;
                        end;
                    end;

                    local v723;

                    if v.AttributesOnly and (v:AttributesOnly() and v.lastData) then
                        local lastData = v.lastData;
                        v723 = {};

                        for i2, v2 in v708 do
                            if not LiveSource.Equal(lastData[i2], v2) then
                                v723[i2] = true;
                            end;
                        end;

                        for i2 in lastData do
                            if v708[i2] == nil then
                                v723[i2] = true;
                            end;
                        end;
                    else
                        v723 = nil;
                    end;

                    for _, v2 in u705.active do
                        if v2.source == i then
                            u705:_refreshRecord(v2, v708, v, v723);
                        end;
                    end;

                    v.lastData = v708;
                end);

                if not success then
                    u705:_warn("Live update: " .. tostring(result));
                end;
            end;
        else
            v:Destroy();
            u705.live[i] = nil;
        end;
    end;
end;

function u1._step(p724, p725) -- Line: 1613
    -- upvalues: burstCount (copy), sample (copy)
    if p724.destroyed then
        return;
    end;

    local v726 = (typeof(p725) ~= "number" or (p725 ~= p725 or (math.abs(p725) >= (1 / 0) or not p725))) and 0 or p725;
    local math_clamp_ret = math.clamp(v726, 0, 0.25);
    p724.time = p724.time + math_clamp_ret;
    p724.spawnBudget = (1 / 0);
    p724:_refreshLive();
    p724.spawnDeadline = os.clock() + 0.25;

    for i = #p724.jobs, 1, -1 do
        local v727 = p724.jobs[i];
        local v728;

        if v727.source.Parent and not (v727.context and v727.context.parent and (v727.context.parent.dead or v727.context.parent.age >= v727.context.parent.life)) then
            if p724.time >= v727.start then
                local v729;

                if v727.started then
                    v728 = i;
                    v729 = 256;
                else
                    v727.started = true;
                    v727.pending = {
                        {
                            index = 1,
                            count = burstCount(v727, v727.count, p724.random)
                        }
                    };
                    v728 = i;
                    v729 = 256;
                end;

                while v727.rate > 0 and (v727.next < v727.finish and (v727.next <= p724.time and (v729 > 0 and p724.spawnBudget > 0))) do
                    local v730 = burstCount(v727, 1, p724.random);
                    table.insert(v727.pending, {
                        index = 1,
                        count = v730
                    });
                    v727.next = v727.next + 1 / v727.rate;
                    v729 = v729 - 1;
                end;

                while p724.spawnBudget > 0 and #v727.pending > 0 do
                    local v731 = v727.pending[1];

                    if v731.index <= v731.count then
                        v731.index = v731.index + p724:_burst(v727, v731.count, v731.index);

                        if #p724.active >= p724.maxActive then
                            p724.dropped = p724.dropped + (v731.count - v731.index + 1);
                            v731.index = v731.count + 1;
                        end;
                    end;

                    if v731.index <= v731.count then
                        break;
                    end;

                    table.remove(v727.pending, 1);
                end;

                if p724.time >= v727.finish and #v727.pending == 0 then
                    table.remove(p724.jobs, v728);
                end;
            else
                v728 = i;
            end;
        else
            table.remove(p724.jobs, i);
            v728 = i;
        end;
    end;

    for i = #p724.active, 1, -1 do
        local v732 = p724.active[i];
        v732.elapsed = v732.elapsed + math_clamp_ret;
        local v733 = sample(v732, "Timescale", math.clamp(v732.age / v732.life, 0, 1), 1);
        local math_max_ret = math.max(0, v733);
        v732.age = v732.age + math_clamp_ret * math_max_ret;
        local v734;

        if v732.holder.Parent and (v732.source.Parent and (v732.age < v732.life + v732.tail and v732.elapsed <= 180)) then
            if v732.age >= v732.life then
                local age = v732.age;
                local life = v732.life;
                local PartLife = v732.data.PartLife;
                local v735 = (typeof(PartLife) ~= "number" or (PartLife ~= PartLife or (math.abs(PartLife) >= (1 / 0) or not PartLife))) and 0 or PartLife;
                local v736 = age < life + math.max(0, v735);

                if v732.nativeEnded and (v736 or v732.hidden) then
                    v734 = i;
                else
                    v734 = i;

                    for _, descendant in v732.holder:GetDescendants() do
                        if descendant:IsA("BasePart") and not v736 then
                            descendant.Transparency = 1;
                        elseif not v732.nativeEnded and (descendant:IsA("ParticleEmitter") or (descendant:IsA("Light") or (descendant:IsA("Beam") or descendant:IsA("Trail")))) then
                            descendant.Enabled = false;
                        end;
                    end;

                    v732.nativeEnded = true;

                    if not v736 then
                        v732.holder.Transparency = 1;
                        v732.hidden = true;

                        if v732.kind == "Lightning" then
                            p724:_releaseSegments(v732);
                        end;
                    end;
                end;
            else
                local success, result = pcall(p724._render, p724, v732, math_clamp_ret * math_max_ret);

                if success then
                    v734 = i;
                else
                    p724:_warn(result);
                    p724:_remove(v732);
                    table.remove(p724.active, i);
                    v734 = i;
                end;
            end;
        else
            p724:_remove(v732);
            table.remove(p724.active, i);
            v734 = i;
        end;
    end;
end;

function u1.Emit(p737, p738, p739) -- Line: 1679
    -- upvalues: collect (copy), read (copy), segmentEstimate (copy)
    assert(not p737.destroyed, "Particles renderer was destroyed");
    local v740 = collect(typeof(p738) == "Instance" and { p738 } or p738);

    if p739 then
        p739 = p739.continuous == true;
    end;

    local v741 = {};
    local v742 = 0;

    for _, v in v740 do
        local v743 = read(v);
        v741[v] = v743;
        local v744;

        if p739 then
            local Rate = v743.Rate;
            local v745 = (typeof(Rate) ~= "number" or (Rate ~= Rate or (math.abs(Rate) >= (1 / 0) or not Rate))) and 10 or Rate;
            local math_clamp_ret = math.clamp(v745, 0, 1000);
            local Lifetime = v743.Lifetime;
            local v746 = (typeof(Lifetime) ~= "number" or (Lifetime ~= Lifetime or (math.abs(Lifetime) >= (1 / 0) or not Lifetime))) and 1 or Lifetime;
            local math_clamp_ret2 = math.clamp(v746, 0.03, 120);
            local v747 = math_clamp_ret * math.min(math_clamp_ret2, 3);
            local math_max_ret = math.max(1, v747);
            v744 = math.min(160, math_max_ret);
        else
            v744 = nil;
        end;

        v742 = v742 + segmentEstimate(v, v743, v744);
    end;

    local v748;

    if v742 > 0 then
        local v749 = math.max(400, 1200 - p737.segments) / v742;
        v748 = math.clamp(v749, p739 and 0.18 or 0.25, 1) or 1;
    else
        v748 = 1;
    end;

    for _, v in v740 do
        local v750 = v;

        for i in p737.suppressed do
            if i == v750 or (i:IsDescendantOf(v750) or v750:IsDescendantOf(i)) then
                p737.suppressed[i] = nil;
            end;
        end;

        p737.roots[v750] = true;
        p737:_schedule(v750, p739, nil, v741[v750], v748);
    end;

    return #v740;
end;

function u1.DisableSources(p751, u752) -- Line: 1705
    local function matches(p753, p754) -- Line: 1706
        -- upvalues: u752 (copy)
        if u752[p753] or u752[p754] then
            return true;
        end;

        for i in u752 do
            if p753:IsDescendantOf(i) or p754:IsDescendantOf(i) then
                return true;
            end;
        end;

        return false;
    end;

    for i = #p751.jobs, 1, -1 do
        local v755 = p751.jobs[i];
        local v756;

        if matches(v755.source, v755.root) then
            table.remove(p751.jobs, i);
            v756 = i;
        else
            v756 = i;
        end;
    end;
end;

function u1.StopSources(p757, u758) -- Line: 1717
    for i in u758 do
        p757.suppressed[i] = true;
    end;

    local function v761(p759, p760) -- Line: 1719
        -- upvalues: u758 (copy)
        if u758[p759] or u758[p760] then
            return true;
        end;

        for i in u758 do
            if p759:IsDescendantOf(i) or p760:IsDescendantOf(i) then
                return true;
            end;
        end;

        return false;
    end;

    for i = #p757.jobs, 1, -1 do
        local v762 = p757.jobs[i];
        local v763;

        if v761(v762.source, v762.root) then
            table.remove(p757.jobs, i);
            v763 = i;
        else
            v763 = i;
        end;
    end;

    for i = #p757.active, 1, -1 do
        local v764 = p757.active[i];
        local v765;

        if v761(v764.source, v764.root) then
            p757:_remove(v764);
            table.remove(p757.active, i);
            v765 = i;
        else
            v765 = i;
        end;
    end;

    for i, v in p757.impacts do
        if v761(v, v) then
            i:Destroy();
            p757.impacts[i] = nil;
        end;
    end;

    for i, v in p757.live do
        if v761(i, i) then
            v:Destroy();
            p757.live[i] = nil;
        end;
    end;

    p757:_camera();
end;

function u1.Stats(p766) -- Line: 1736
    return #p766.active, #p766.jobs;
end;

function u1.Stop(p767) -- Line: 1738
    table.clear(p767.jobs);

    for _, v in p767.active do
        p767:_remove(v);
    end;

    table.clear(p767.active);
    p767:_camera();

    if p767.folder then
        p767.folder:Destroy();
        p767.folder = nil;
    end;

    table.clear(p767.impacts);
    table.clear(p767.roots);
    table.clear(p767.suppressed);

    for _, v in p767.live do
        v:Destroy();
    end;

    table.clear(p767.live);
end;

function u1.Destroy(p768) -- Line: 1751
    -- upvalues: CameraMotion (copy)
    if p768.destroyed then
        return;
    end;

    p768:Stop();
    p768.destroyed = true;
    p768.connection:Disconnect();
    CameraMotion.Remove(p768);
end;

return u1;