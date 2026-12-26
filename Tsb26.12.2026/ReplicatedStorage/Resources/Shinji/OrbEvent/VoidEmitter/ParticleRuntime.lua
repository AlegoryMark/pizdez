-- ModuleScript: ParticleRuntime
-- Path: ReplicatedStorage/Resources/Shinji/OrbEvent/VoidEmitter/ParticleRuntime

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local LiveSource = require(script.Parent.Runtime.LiveSource);
local Schema = require(script.Parent.Runtime.Schema);
local PartCache = require(script.Parent.Runtime.PartCache);
local RayFilter = require(script.Parent.Runtime.RayFilter);
local Surface = require(script.Parent.Runtime.Surface);
local Rest = require(script.Parent.Runtime.Rest);
local TimeScale = require(script.Parent.Runtime.TimeScale);
local u1 = {};
u1.__index = u1;
local CameraMotion = require(script.Parent.CameraMotion);
local u2 = setmetatable({}, {
    __mode = "k"
});

local function flatten(p3) -- Line: 17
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

local function byGraphName(p10, p11) -- Line: 41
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

local function finite(p13, p14) -- Line: 43
    if typeof(p13) == "number" and (p13 == p13 and (math.abs(p13) < (1 / 0) and p13)) then
        p14 = p13;
    end;

    return p14;
end;

local function bounded(p15, p16, p17, p18) -- Line: 46
    if typeof(p15) == "number" and (p15 == p15 and (math.abs(p15) < (1 / 0) and p15)) then
        p16 = p15;
    end;

    return math.clamp(p16, p17, p18);
end;

local function unit(p19, p20) -- Line: 50
    return p19.Magnitude > 0.0001 and p19.Unit or (p20 or Vector3.new(0, 1, 0));
end;

local function referenced(p21, p22) -- Line: 53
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

local function sourceHighlight(p25) -- Line: 58
    local EmitParent = p25:FindFirstChild("EmitParent");
    local v26 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;

    return v26 and v26:FindFirstChildWhichIsA("Highlight", true) or nil;
end;

local function frame(p27) -- Line: 62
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

local function settings(p28) -- Line: 71
    return p28:FindFirstChild("VFXGodSettings") or p28:FindFirstChild("PartIcleProperties");
end;

function u1.IsEmitter(p29) -- Line: 76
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

local function legacyData(p32) -- Line: 84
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
        local function property(u34, p35, u36) -- Line: 91
            if u34 then
                u34 = u34:FindFirstChild(p35);
            end;

            if not u34 then
                return nil;
            end;

            local success, result = pcall(function() -- Line: 94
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
            local success, result = pcall(function() -- Line: 94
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
            local success, result = pcall(function() -- Line: 94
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
                local success, result = pcall(function() -- Line: 94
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
                local success, result = pcall(function() -- Line: 94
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
                local success, result = pcall(function() -- Line: 94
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
                local success, result = pcall(function() -- Line: 94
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
                local success, result = pcall(function() -- Line: 94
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
                local success, result = pcall(function() -- Line: 94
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
                local success, result = pcall(function() -- Line: 94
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
                    local success, result = pcall(function() -- Line: 94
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
                local success, result = pcall(function() -- Line: 94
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
                    local success, result = pcall(function() -- Line: 94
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
                    local success, result = pcall(function() -- Line: 94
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
                    local success, result = pcall(function() -- Line: 94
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

local function read(p76) -- Line: 130
    -- upvalues: legacyData (copy), u24 (copy)
    local v77 = p76:FindFirstChild("VFXGodSettings") or p76:FindFirstChild("PartIcleProperties");
    local v78 = v77 and v77:GetAttributes() or legacyData(p76);

    for _, v in { "EmitCount", "EmitDelay", "EmitDuration", "EmissionMode", "AnimateLoop", "SyncPosition" } do
        local Attribute = p76:GetAttribute(v);

        if Attribute ~= nil then
            v78[v] = Attribute;
        end;
    end;

    if v78.SyncPosition == nil then
        v78.SyncPosition = false;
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

local function transparencySpan(p81) -- Line: 146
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

function u1.HighlightWarning(p84, p85) -- Line: 157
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

function u1.Binding(p98, p99) -- Line: 181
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

    if p99 == "EmitCount" or (p99 == "EmitDelay" or (p99 == "EmitDuration" or p99 == "SyncPosition")) then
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

local function sample(p107, p108, p109, p110) -- Line: 216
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

local function colorAtFlat(p125, p126) -- Line: 268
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

local function colorAt(p130, p131, p132) -- Line: 281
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

local function safePart(p134) -- Line: 288
    p134.Anchored = true;
    p134.CanCollide = false;
    p134.CanTouch = false;
    p134.CanQuery = false;
    p134.CastShadow = false;
    p134.Archivable = false;
    p134.Locked = true;
end;

local function collect(p135) -- Line: 294
    -- upvalues: u1 (copy), Schema (copy)
    local u136 = {};
    local u137 = {};

    local function visit(p138) -- Line: 296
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
        if typeof(v) == "Instance" and (v ~= game and (v ~= workspace and not Schema.Skipped(v))) then
            visit(v);
        end;
    end;

    return u136;
end;

local function spanNumber(p139, p140, p141) -- Line: 309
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

local function segmentEstimate(p145, p146, p147, p148) -- Line: 320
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

function u1.Prewarm(p156) -- Line: 335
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

function u1.new(p160) -- Line: 349
    -- upvalues: u1 (copy), RunService (copy), Rest (copy), CameraMotion (copy)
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
    u163.connection = RunService.Heartbeat:Connect(function(p164) -- Line: 354
        -- upvalues: Rest (ref), u163 (copy)
        local v165 = Rest.Step(u163, p164);

        if v165 then
            u163:_step(v165);
        end;
    end);
    u163.live = {};
    u163.liveAt = 0;
    CameraMotion.Add(u163, function(p166) -- Line: 361
        -- upvalues: u163 (copy)
        return u163:_cameraOffset(p166);
    end);

    return u163;
end;

function u1._folder(p167) -- Line: 365
    if not (p167.folder and p167.folder.Parent) then
        p167.folder = Instance.new("Folder");
        local folder = p167.folder;
        p167.folder.Name = "VoidEmitter_ParticlePreview";
        folder.Archivable = false;
        p167.folder.Parent = workspace.Terrain;
    end;

    return p167.folder;
end;

function u1._warn(p168, p169) -- Line: 374
    local v170 = tostring(p169);

    if not p168.warnings[v170] then
        p168.warnings[v170] = true;
        warn("VoidEmitter particles: " .. v170);
    end;
end;

function u1._parameters(p171, p172) -- Line: 379
    -- upvalues: RayFilter (copy)
    local v173 = { p171:_folder() };

    for i in p171.roots do
        if i.Parent then
            table.insert(v173, i);
        end;
    end;

    if p172 then
        local v174 = p172;

        while p172.Parent and p172.Parent:IsA("BasePart") do
            p172 = p172.Parent;
        end;

        table.insert(v173, p172);
        p172 = v174;
    end;

    for _, child in workspace.Terrain:GetChildren() do
        if child.Name:match("^VoidEmitter.*Preview$") or (child.Name:match("^VFXGod.*Preview$") or child.Name == "EmittedPartsUsingPart_icle") then
            table.insert(v173, child);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();

    if p172 then
        local v175 = p172:FindFirstChild("VFXGodSettings") or p172:FindFirstChild("PartIcleProperties") or p172;
        RaycastParams_new_ret.FilterType = RayFilter.Type(p172, nil, v175);
        v173 = RayFilter.List(p172, nil, v173, v175);
    else
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v173;
    RaycastParams_new_ret.IgnoreWater = true;

    return RaycastParams_new_ret, v173;
end;

function u1._raycast(p176, p177, p178, p179) -- Line: 404
    -- upvalues: u1 (copy)
    if p178.Magnitude < 0.001 then
        return nil;
    end;

    local v180 = p179.FilterType == Enum.RaycastFilterType.Include;
    local FilterDescendantsInstances = p179.FilterDescendantsInstances;
    local v181 = p178;

    for i = 1, 16 do
        local v182 = workspace:Raycast(p177, p178, p179);

        if not v182 then
            return nil;
        end;

        if not (v182.Instance:IsA("BasePart") and (v182.Instance.Transparency >= 0.98 or u1.IsEmitter(v182.Instance))) then
            return v182;
        end;

        local v183;

        if v180 then
            local v184 = v182.Position - p177 + p178.Unit * 0.05;
            p177 = p177 + v184;
            p178 = p178 - v184;

            if p178:Dot(v181) <= 0 then
                return nil;
            end;

            v183 = i;
        else
            table.insert(FilterDescendantsInstances, v182.Instance);
            p179.FilterDescendantsInstances = FilterDescendantsInstances;
            v183 = i;
        end;
    end;

    return nil;
end;

function u1._seek(p185, p186, p187, p188) -- Line: 425
    -- upvalues: frame (copy), sample (copy), u1 (copy)
    local Target = p186.source:FindFirstChild("Target");
    local v189 = Target and (Target:IsA("ObjectValue") and Target.Value) or nil;
    local v190 = frame(v189);
    local v191 = sample(p186, "SeekRadius", 0, p186.length);
    local math_clamp_ret = math.clamp(v191, 0.1, 2000);
    local v192, v193 = p185:_parameters(p186.source);

    if v190 then
        local v194 = v189:IsA("BasePart") and v189:GetClosestPointOnSurface(p187) or v190.Position;
        local v195 = p185:_raycast(p187, v194 - p187, v192);

        if v195 then
            v194 = v195.Position or v194;
        end;

        if v195 then
            v189 = v195.Instance or v189;
        end;

        return v194, v189, v195;
    end;

    local v196 = p185:_raycast(p187, p188 * math.min(math_clamp_ret, p186.length), v192);

    if v196 then
        return v196.Position, v196.Instance, v196;
    end;

    local OverlapParams_new_ret = OverlapParams.new();
    OverlapParams_new_ret.FilterType = v192.FilterType;
    OverlapParams_new_ret.FilterDescendantsInstances = v193;
    OverlapParams_new_ret.MaxParts = 100;
    local PartBoundsInRadius = workspace:GetPartBoundsInRadius(p187, math_clamp_ret, OverlapParams_new_ret);
    local v197 = sample(p186, "SeekBias", 0, 0);
    local math_clamp_ret2 = math.clamp(v197, 0, 1);
    local v198 = nil;
    local v199 = nil;

    for _, v in PartBoundsInRadius do
        if v.Transparency < 0.98 and not u1.IsEmitter(v) then
            local ClosestPointOnSurface = v:GetClosestPointOnSurface(p187);
            local v200 = ClosestPointOnSurface - p187;
            local Magnitude = v200.Magnitude;

            if Magnitude > 0.25 and Magnitude <= math_clamp_ret then
                local v201 = Magnitude * (1 + math_clamp_ret2 * (1 - p188:Dot(v200.Unit)));

                if not v198 or v201 < v198 then
                    v199 = ClosestPointOnSurface;
                    v198 = v201;
                end;
            end;
        end;
    end;

    if v199 then
        local v202 = v199 - p187;
        local v203 = p185:_raycast(p187, (v202.Magnitude > 0.0001 and (v202.Unit or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0)) * (v202.Magnitude + 0.05), v192);

        if v203 then
            return v203.Position, v203.Instance, v203;
        end;
    end;

    return p187 + p188 * math.min(p186.length, math_clamp_ret), nil;
end;

function u1._aim(p204, p205, p206, p207) -- Line: 461
    local v208 = p207 * p205.length;

    if p205.data.Raycast ~= true then
        return p206 + v208, nil, nil;
    end;

    if not p205.rayParams then
        p205.rayParams = p204:_parameters(p205.source);
    end;

    local v209 = p204:_raycast(p206, v208, p205.rayParams);

    if v209 then
        return v209.Position, v209.Instance, v209;
    end;

    return p206 + v208, nil, nil;
end;

function u1._cloneTemplate(p210, p211, p212) -- Line: 470
    -- upvalues: LiveSource (copy), u1 (copy), frame (copy)
    local Factors = p211:FindFirstChild("Factors");
    local RenderTemplate = p211:FindFirstChild("RenderTemplate");

    if not RenderTemplate then
        if Factors then
            RenderTemplate = Factors:FindFirstChild("RenderTemplate") or p211;
        else
            RenderTemplate = p211;
        end;
    end;

    local v213 = RenderTemplate:Clone();
    assert(v213, "Template not Archivable: " .. p211.Name);
    local v214 = LiveSource.Map(RenderTemplate, v213);
    v213.Name = p212;

    for _, descendant in v213:GetDescendants() do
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

    local v215, v216;

    if v213:IsA("BasePart") then
        v215 = v213;
        v216 = nil;
    else
        v215 = Instance.new("Part");
        v215.Name = p212;
        v215.Transparency = 1;
        v215.Size = Vector3.new(0.01, 0.01, 0.01);
        v215.CFrame = frame(p211) or CFrame.new();
        v213.Parent = v215;

        if v213:IsA("Beam") then
            v216 = v213;

            for _, v in { "Attachment0", "Attachment1" } do
                local v217 = p211[v] or RenderTemplate[v];

                if v217 then
                    local Attachment = Instance.new("Attachment");
                    local v218 = v215.CFrame:ToObjectSpace(v217.WorldCFrame);
                    Attachment.Name = v;
                    Attachment.CFrame = v218;
                    Attachment.Parent = v215;
                    v213[v] = Attachment;
                end;
            end;
        else
            v216 = v213;
        end;
    end;

    v215.Anchored = true;
    v215.CanCollide = false;
    v215.CanTouch = false;
    v215.CanQuery = false;
    v215.CastShadow = false;
    v215.Archivable = false;
    v215.Locked = true;

    return v215, RenderTemplate, v216, v214;
end;

function u1._native(p219, p220) -- Line: 507
    local PartLife = p220.data.PartLife;
    local v221 = (typeof(PartLife) ~= "number" or (PartLife ~= PartLife or (math.abs(PartLife) >= (1 / 0) or not PartLife))) and 0 or PartLife;
    local math_clamp_ret = math.clamp(v221, 0, 120);
    p220.native = {};
    p220.tail = math_clamp_ret;

    for _, descendant in p220.holder:GetDescendants() do
        if descendant ~= p220.visual then
            if descendant:IsA("ParticleEmitter") then
                local Attribute = descendant:GetAttribute("EmitDelay");
                local v222 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (math.abs(Attribute) >= (1 / 0) or not Attribute))) and 0 or Attribute;
                local math_clamp_ret2 = math.clamp(v222, 0, 600);
                local Attribute2 = descendant:GetAttribute("EmitDuration");
                local v223 = (typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (math.abs(Attribute2) >= (1 / 0) or not Attribute2))) and 0 or Attribute2;
                local math_clamp_ret3 = math.clamp(v223, 0, 600);
                local native = p220.native;
                local v224 = {
                    particle = true,
                    started = false,
                    object = descendant,
                    start = math_clamp_ret2,
                    finish = math_clamp_ret2 + math_clamp_ret3
                };
                local Attribute3 = descendant:GetAttribute("EmitCount");
                local v225 = (typeof(Attribute3) ~= "number" or (Attribute3 ~= Attribute3 or (math.abs(Attribute3) >= (1 / 0) or not Attribute3))) and 1 or Attribute3;
                v224.count = math.clamp(v225, 0, 10000);
                table.insert(native, v224);
                p220.tail = math.max(p220.tail, descendant.Lifetime.Max);
            elseif descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light")) then
                table.insert(p220.native, {
                    start = 0,
                    particle = false,
                    started = false,
                    object = descendant,
                    finish = p220.life
                });
            end;
        end;
    end;
end;

local NumberRange_new_ret = NumberRange.new(3, 4);

local function curveAt(p226, p227, p228) -- Line: 525
    -- upvalues: flatten (copy)
    if typeof(p226) == "number" then
        return p226;
    end;

    if typeof(p226) ~= "NumberSequence" then
        return 0;
    end;

    local v229 = flatten(p226);
    local times = v229.times;
    local values = v229.values;
    local envelopes = v229.envelopes;
    local count = v229.count;

    for i = 2, count do
        if p227 <= times[i] then
            local v230 = (p227 - times[i - 1]) / math.max(0.00001, times[i] - times[i - 1]);

            return values[i - 1] + (values[i] - values[i - 1]) * v230 + p228 * (envelopes[i - 1] + (envelopes[i] - envelopes[i - 1]) * v230);
        end;

        local _ = i;
    end;

    return values[count] + p228 * envelopes[count];
end;

local function pick(p231, p232, p233, p234, p235) -- Line: 539
    if p231 == nil then
        p231 = p232;
    end;

    if typeof(p231) == "NumberRange" then
        p231 = p231.Min + (p231.Max - p231.Min) * p235:NextNumber();
    end;

    if typeof(p231) ~= "number" or (p231 ~= p231 or (math.abs(p231) >= (1 / 0) or not p231)) then
        p231 = p233;
    end;

    return math.clamp(p231, p233, p234);
end;

function u1._circleHit(p236, p237, p238) -- Line: 544
    -- upvalues: NumberRange_new_ret (copy)
    local source = p237.source;

    if source:GetAttribute("HitCircleEnabled") == false or not p238.Instance then
        return;
    end;

    if not p237.circleAt then
        p237.circleAt = p237.age;
        local Attribute = source:GetAttribute("HitCircleWidth");
        local v239 = NumberRange_new_ret;
        local random = p237.random;

        if Attribute ~= nil then
            v239 = Attribute;
        end;

        if typeof(v239) == "NumberRange" then
            v239 = v239.Min + (v239.Max - v239.Min) * random:NextNumber();
        end;

        local v240 = (typeof(v239) ~= "number" or (v239 ~= v239 or (math.abs(v239) >= (1 / 0) or not v239))) and 0 or v239;
        p237.circleSize = math.clamp(v240, 0, 500);
        local Attribute2 = source:GetAttribute("HitCircleHeight");
        local random2 = p237.random;
        local v241 = Attribute2 == nil and 0.05 or Attribute2;

        if typeof(v241) == "NumberRange" then
            v241 = v241.Min + (v241.Max - v241.Min) * random2:NextNumber();
        end;

        local v242 = (typeof(v241) ~= "number" or (v241 ~= v241 or (math.abs(v241) >= (1 / 0) or not v241))) and 0.001 or v241;
        p237.circleHeight = math.clamp(v242, 0.001, 50);
        local Attribute3 = source:GetAttribute("HitCircleGrowTime");
        local random3 = p237.random;
        local v243 = Attribute3 == nil and 0.08 or Attribute3;

        if typeof(v243) == "NumberRange" then
            v243 = v243.Min + (v243.Max - v243.Min) * random3:NextNumber();
        end;

        local v244 = (typeof(v243) ~= "number" or (v243 ~= v243 or (math.abs(v243) >= (1 / 0) or not v243))) and 0 or v243;
        p237.circleGrow = math.clamp(v244, 0, 10);
        local Attribute4 = source:GetAttribute("HitCircleTransparency");
        local v245 = p237.random:NextNumber(-1, 1);
        p237.circleCurve = Attribute4;
        p237.circleSpread = v245;
        local Attribute5 = source:GetAttribute("HitCircleShrinkTime");
        local random4 = p237.random;
        local v246 = Attribute5 == nil and 0.15 or Attribute5;

        if typeof(v246) == "NumberRange" then
            v246 = v246.Min + (v246.Max - v246.Min) * random4:NextNumber();
        end;

        local v247 = (typeof(v246) ~= "number" or (v246 ~= v246 or (math.abs(v246) >= (1 / 0) or not v246))) and 0 or v246;
        p237.circleShrink = math.clamp(v247, 0, 10);
    end;

    if p237.circleHit and p237.circleHit.result == p238 then
        return;
    end;

    local Normal = p238.Normal;
    local v248 = Normal.Magnitude > 0.0001 and Normal.Unit or Vector3.new(0, 1, 0);
    local v249, v250 = v248:Cross(math.abs(v248.Y) < 0.99 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0));
    local CFrame_fromMatrix_ret = CFrame.fromMatrix(p238.Position + v248 * (p237.circleHeight * 0.5 + 0.01), v248, v249.Magnitude > 0.0001 and v249.Unit or (v250 or Vector3.new(0, 1, 0)));
    local Instance2 = p238.Instance;
    p237.circleHit = {
        result = p238,
        frame = CFrame_fromMatrix_ret,
        anchor = Instance2,
        relative = Instance2.CFrame:ToObjectSpace(CFrame_fromMatrix_ret)
    };
end;

function u1._drawCircle(p251, p252, p253, p254) -- Line: 563
    -- upvalues: PartCache (copy), curveAt (copy)
    local circlePart = p252.circlePart;

    if not circlePart then
        if p251.segments + 1 > p251.maxSegments then
            return;
        end;

        circlePart = PartCache.Take("Cylinder", p252.container);
        p252.circlePart = circlePart;
        p251.segments = p251.segments + 1;
        p252.segmentCost = (p252.segmentCost or 0) + 1;
    end;

    local v255 = p252.circleGrow > 0 and (math.clamp((p252.age - p252.circleAt) / p252.circleGrow, 0, 1) or 1) or 1;
    local v256 = p252.circleSize * (0.2 + 0.8 * (1 - (1 - v255) ^ 3));
    local v257 = p252.life - p252.age;

    if v257 < p252.circleShrink then
        local v258 = 1 - math.max(0, v257) / math.max(0.001, p252.circleShrink);
        v256 = v256 * (1 - v258 * v258);
    end;

    local math_max_ret = math.max(0.001, v256);
    PartCache.SetSize(circlePart, (Vector3.new(p252.circleHeight, math_max_ret, math_max_ret)));
    PartCache.SetColor(circlePart, p254);
    local v259 = (p252.age - p252.circleAt) / math.max(0.001, p252.life - p252.circleAt);
    local math_clamp_ret = math.clamp(v259, 0, 1);
    PartCache.SetTransparency(circlePart, (curveAt(p252.circleCurve, math_clamp_ret, p252.circleSpread)));
    local circleHit = p252.circleHit;
    local anchor = circleHit.anchor;
    local v260;

    if anchor.Parent then
        v260 = anchor.CFrame * circleHit.relative;
    else
        v260 = circleHit.frame;
    end;

    p253:Place(circlePart, v260);
end;

function u1._impact(p261, p262, p263) -- Line: 589
    p261:_circleHit(p262, p263);

    if p262.impact or p262.source:GetAttribute("HitVFXEnabled") == false then
        return;
    end;

    local HitVFX = p262.source:FindFirstChild("HitVFX");

    if not (HitVFX and HitVFX:IsA("BasePart")) then
        return;
    end;

    local v264 = HitVFX:Clone();
    assert(v264, "Make HitVFX archivable");
    local CFrame_lookAt_ret = CFrame.lookAt(p263.Position, p263.Position + p263.Normal);
    v264.Name = "VoidEmitterHitVFX";
    v264.CFrame = CFrame_lookAt_ret;
    v264.Anchored = true;
    v264.CanCollide = false;
    v264.CanTouch = false;
    v264.CanQuery = false;
    v264.CastShadow = false;
    v264.Archivable = false;
    v264.Locked = true;
    local Attribute = p262.source:GetAttribute("HitVFXDuration");
    local v265 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (math.abs(Attribute) >= (1 / 0) or not Attribute))) and 0.75 or Attribute;
    local math_clamp_ret = math.clamp(v265, 0.03, 600);

    for _, descendant in v264:GetDescendants() do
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

    local v266 = p261:_folder();
    v264.Archivable = false;
    v264.Parent = v266;
    local math_max_ret = math.max(p262.tail or 0, math_clamp_ret);
    p262.impact = v264;
    p262.tail = math_max_ret;
    p261.impacts[v264] = p262.source;
    local v267 = {};
    local v268 = {};

    for _, descendant in v264:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute2 = descendant:GetAttribute("EmitDelay");
            local v269 = (typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (math.abs(Attribute2) >= (1 / 0) or not Attribute2))) and 0 or Attribute2;
            local math_clamp_ret2 = math.clamp(v269, 0, 600);
            local Attribute3 = descendant:GetAttribute("EmitDuration");
            local v270 = (typeof(Attribute3) ~= "number" or (Attribute3 ~= Attribute3 or (math.abs(Attribute3) >= (1 / 0) or not Attribute3))) and 0 or Attribute3;
            local math_clamp_ret3 = math.clamp(v270, 0, 600);
            local Attribute4 = descendant:GetAttribute("EmitCount");
            local v271 = (typeof(Attribute4) ~= "number" or (Attribute4 ~= Attribute4 or (math.abs(Attribute4) >= (1 / 0) or not Attribute4))) and 1 or Attribute4;
            local math_clamp_ret4 = math.clamp(v271, 0, 10000);
            local math_floor_ret = math.floor(math_clamp_ret4);
            math_clamp_ret = math.max(math_clamp_ret, math_clamp_ret2 + math_clamp_ret3 + descendant.Lifetime.Max);
            table.insert(v267, {
                at = math_clamp_ret2,

                run = function() -- Line: 615, Name: run
                    -- upvalues: descendant (copy), math_floor_ret (copy), math_clamp_ret3 (copy)
                    descendant:Emit(math_floor_ret);

                    if math_clamp_ret3 > 0 then
                        descendant.Enabled = true;
                    end;
                end
            });

            if math_clamp_ret3 > 0 then
                table.insert(v267, {
                    at = math_clamp_ret2 + math_clamp_ret3,

                    run = function() -- Line: 620, Name: run
                        -- upvalues: descendant (copy)
                        descendant.Enabled = false;
                    end
                });
            end;

            table.insert(v268, {
                key = "TimeScale",
                object = descendant
            });
        elseif descendant:IsA("Sound") then
            descendant:Play();
            table.insert(v268, {
                key = "PlaybackSpeed",
                object = descendant
            });
        elseif descendant:IsA("Beam") or (descendant:IsA("Trail") or descendant:IsA("Light")) then
            descendant.Enabled = true;

            if descendant:IsA("Beam") then
                table.insert(v268, {
                    key = "TextureSpeed",
                    object = descendant
                });
            end;
        end;
    end;

    p262.tail = math.max(p262.tail, math_clamp_ret);
    local elapsed = p262.elapsed;
    p262.impactActions = v267;
    p262.impactRates = v268;
    p262.impactAt = elapsed;
    p262.impactEnd = math_clamp_ret;
    p261:_impactStep(p262);
end;

function u1._impactStep(p272, p273) -- Line: 636
    local v274 = p273.elapsed - p273.impactAt;
    local impactActions = p273.impactActions;
    local v275 = 1;

    while v275 <= #impactActions do
        local v276 = impactActions[v275];

        if v276.at <= v274 then
            table.remove(impactActions, v275);
            v276.run();
        else
            v275 = v275 + 1;
        end;
    end;

    local v277 = p273.pace or 1;

    for _, v in p273.impactRates do
        local object = v.object;

        if object.Parent and (v277 ~= 1 or v.paced) then
            v.base = v.base or object[v.key];

            if v.key == "PlaybackSpeed" then
                if v277 > 0 then
                    if v.held then
                        v.held = nil;
                        object:Resume();
                    end;

                    object.PlaybackSpeed = v.base * v277;
                elseif object.Playing then
                    v.held = true;
                    object:Pause();
                end;
            elseif v.key == "TimeScale" then
                object.TimeScale = math.clamp(v.base * v277, 0, 1);
            else
                object[v.key] = v.base * v277;
            end;

            v.paced = v277 ~= 1;
        end;
    end;

    if p273.impactEnd <= v274 then
        p272.impacts[p273.impact] = nil;
        p273.impact:Destroy();
        p273.impactActions = nil;
        p273.impactRates = nil;
    end;
end;

function u1._nested(u278, u279, u280) -- Line: 681
    -- upvalues: u1 (copy), frame (copy)
    if u279.depth >= u278.maxDepth then
        return;
    end;

    local function u282(p281) -- Line: 683
        -- upvalues: u1 (ref), frame (ref), u280 (copy), u279 (copy), u278 (copy), u282 (copy)
        if p281:GetAttribute("VoidEmitterBlackList") == true then
            return;
        end;

        if u1.IsEmitter(p281) then
            u278:_schedule(p281, false, {
                parent = u279,
                relative = (frame(u280) or u279.origin):ToObjectSpace(frame(p281) or u279.origin),
                root = u279.root,
                depth = u279.depth + 1,
                quality = u279.quality
            });

            return;
        end;

        for _, child in p281:GetChildren() do
            u282(child);
        end;
    end;

    for _, child in u280:GetChildren() do
        u282(child);
    end;
end;

local function sourceFrame(p283) -- Line: 695
    -- upvalues: frame (copy)
    if not (p283.context and p283.context.parent) then
        if p283.source:GetAttribute("IsLightning") then
            local Attachment0 = p283.source:FindFirstChild("Attachment0");
            local v284 = Attachment0 and (Attachment0:IsA("ObjectValue") and Attachment0.Value) or nil;

            if v284 and v284:IsA("Attachment") then
                return v284.WorldCFrame;
            end;
        end;

        return frame(p283.source);
    end;

    local parent = p283.context.parent;

    if parent.dead or not parent.holder.Parent then
        return nil;
    end;

    return parent.holder.CFrame * p283.context.relative;
end;

function u1._pose(p285, p286) -- Line: 708
    -- upvalues: sample (copy), u12 (copy)
    local origin = p286.origin;
    local data = p286.data;
    local Random_new_ret = Random.new(p286.poseSeed);
    local v287 = sample(p286, "PosX", 0, 0);
    local v288 = sample(p286, "PosY", 0, 0);
    local v289 = sample(p286, "PosZ", 0, 0);
    p286.position = Vector3.new(v287, v288, v289);

    if data.PosMode ~= "Global" then
        p286.position = origin:VectorToWorldSpace(p286.position);
    end;

    local v290 = sample(p286, "RotX", 0, 0);
    local math_rad_ret = math.rad(v290);
    local v291 = sample(p286, "RotY", 0, 0);
    local math_rad_ret2 = math.rad(v291);
    local v292 = sample(p286, "RotZ", 0, 0);
    local math_rad_ret3 = math.rad(v292);
    p286.initialRotation = CFrame.Angles(math_rad_ret, math_rad_ret2, math_rad_ret3);
    local v293 = u12[data.EmissionDirection] or Vector3.new(0, 1, 0);
    local v294 = typeof(data.SpreadAngle) == "Vector2" and data.SpreadAngle or Vector2.zero;
    local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v293, math.abs(v293.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0));
    local v295 = data.Legacy and 1 or 2;
    local CFrame_Angles = CFrame.Angles;
    local v296 = Random_new_ret:NextNumber(-v294.X, v294.X) / v295;
    local math_rad_ret4 = math.rad(v296);
    local v297 = Random_new_ret:NextNumber(-v294.Y, v294.Y) / v295;
    local LookVector = (CFrame_lookAt_ret * CFrame_Angles(math_rad_ret4, math.rad(v297), 0)).LookVector;

    if data.VelocityVectored or data.DirMode == "Rotated" then
        LookVector = p286.initialRotation:VectorToWorldSpace(LookVector);
    end;

    p286.direction = origin:VectorToWorldSpace(LookVector);

    if data.UseShape then
        local v298, v299, v300, v301, v302, v303, v304, v305, v306, v307;

        if p286.source:GetAttribute("IsLightning") then
            local Attachment0 = p286.source:FindFirstChild("Attachment0");

            if not (Attachment0 and (Attachment0:IsA("ObjectValue") and Attachment0.Value)) then
                v298 = p286.source:FindFirstChild("ShapePart");
                v299 = v298 and (v298:IsA("ObjectValue") and v298.Value) or nil or p286.source;

                if v299:IsA("BasePart") then
                    v300 = Random_new_ret:NextNumber(-0.5, 0.5);
                    v301 = Random_new_ret:NextNumber(-0.5, 0.5);
                    v302 = Vector3.new(v300, v301, Random_new_ret:NextNumber(-0.5, 0.5));

                    if data.Shape == "Sphere" then
                        v302 = (v302.Magnitude > 0.0001 and v302.Unit or Vector3.new(0, 1, 0)) * 0.5;
                    elseif data.Shape == "Cylinder" then
                        v303 = Random_new_ret:NextNumber(0, 6.283185307179586);
                        v304 = math.cos(v303) * 0.5;
                        v305 = v302.Y;
                        v306 = math.sin(v303) * 0.5;
                        v302 = Vector3.new(v304, v305, v306);
                    end;

                    v307 = origin:VectorToWorldSpace(v302 * v299.Size);
                    p286.position = p286.position + v307;

                    if data.ShapeDirection ~= "Emitter" then
                        p286.direction = (v307.Magnitude > 0.0001 and v307.Unit or Vector3.new(0, 1, 0)) * (data.ShapeInOut == "Inward" and -1 or 1);
                    end;
                end;
            end;
        else
            v298 = p286.source:FindFirstChild("ShapePart");
            v299 = v298 and (v298:IsA("ObjectValue") and v298.Value) or nil or p286.source;

            if v299:IsA("BasePart") then
                v300 = Random_new_ret:NextNumber(-0.5, 0.5);
                v301 = Random_new_ret:NextNumber(-0.5, 0.5);
                v302 = Vector3.new(v300, v301, Random_new_ret:NextNumber(-0.5, 0.5));

                if data.Shape == "Sphere" then
                    v302 = (v302.Magnitude > 0.0001 and v302.Unit or Vector3.new(0, 1, 0)) * 0.5;
                elseif data.Shape == "Cylinder" then
                    v303 = Random_new_ret:NextNumber(0, 6.283185307179586);
                    v304 = math.cos(v303) * 0.5;
                    v305 = v302.Y;
                    v306 = math.sin(v303) * 0.5;
                    v302 = Vector3.new(v304, v305, v306);
                end;

                v307 = origin:VectorToWorldSpace(v302 * v299.Size);
                p286.position = p286.position + v307;

                if data.ShapeDirection ~= "Emitter" then
                    p286.direction = (v307.Magnitude > 0.0001 and v307.Unit or Vector3.new(0, 1, 0)) * (data.ShapeInOut == "Inward" and -1 or 1);
                end;
            end;
        end;
    end;
end;

function u1._baseRecord(p308, p309, p310, p311) -- Line: 738
    -- upvalues: sourceFrame (copy), colorAtFlat (copy), flatten (copy), sample (copy)
    local v312 = sourceFrame(p309);

    if not v312 then
        return nil;
    end;

    p308.serial = p308.serial + 1;
    local v313 = p308.random:NextInteger(1, 2147483646);
    local v314 = {
        age = 0,
        elapsed = 0,
        offset = Vector3.new(0, 0, 0),
        velocity = Vector3.new(0, 0, 0),
        rotation = Vector3.new(0, 0, 0),
        source = p309.source,
        root = p309.root,
        rooted = p309.rooted,
        data = p309.data,
        stamp = p309.stamp,
        samples = {},
        ranges = {},
        random = Random.new(v313),
        poseSeed = v313,
        seed = p308.serial * 1.971,
        depth = p309.context and (p309.context.depth or 0) or 0,
        context = p309.context,
        even = p311 > 1 and (p310 - 1) / (p311 - 1) or 0.5,
        origin = v312
    };
    local Color = p309.source.Color;
    local Color3_new_ret = Color3.new(1, 1, 1);
    local v315 = typeof(Color);

    if v315 == "Color3" then
        Color3_new_ret = Color;
    elseif v315 == "ColorSequence" then
        Color3_new_ret = colorAtFlat(flatten(Color), 0);
    end;

    v314.baseColor = Color3_new_ret;
    local v316 = sample(v314, "Lifetime", 0, 1);
    v314.life = math.clamp(v316, 0.03, 120);
    p308:_pose(v314);

    return v314;
end;

function u1._segment(p317, p318) -- Line: 753
    -- upvalues: PartCache (copy)
    local v319 = p318.smooth and 2 or 1;

    if p317.segments + v319 > p317.maxSegments then
        p317.dropped = p317.dropped + 1;

        return nil;
    end;

    local v320 = PartCache.Take(p318.smooth and "Cylinder" or "Block", p318.container);
    local v321;

    if p318.smooth then
        v321 = PartCache.Take("Ball", p318.container) or false;
    else
        v321 = false;
    end;

    p317.segments = p317.segments + v319;
    p318.segmentCost = (p318.segmentCost or 0) + v319;

    return v320, v321;
end;

local function eachSegmentPart(p322, p323) -- Line: 763
    for i, v in p322.segments or {} do
        p323(v);
        local v324 = p322.joints and p322.joints[i];

        if v324 then
            p323(v324);
        end;
    end;

    if p322.circlePart then
        p323(p322.circlePart);
    end;

    for _, v in p322.forks or {} do
        local v325 = v;

        for i, v2 in v.parts do
            p323(v2);
            local v326 = v325.joints and v325.joints[i];

            if v326 then
                p323(v326);
            end;
        end;
    end;
end;

local u327 = {};
local u328 = nil;

local function joinStyle(p329, p330) -- Line: 782
    -- upvalues: u327 (copy), LiveSource (copy), u328 (ref)
    local v331 = u327[p330];

    if v331 and v331.model.Parent then
        LiveSource.Copy(p330, v331.highlight);
    else
        if not (u328 and u328.Parent) then
            u328 = Instance.new("Folder");
            u328.Name = "VoidEmitter_LightningPreview";
            u328.Archivable = false;
            u328.Parent = workspace.Terrain;
        end;

        local Model = Instance.new("Model");
        Model.Name = "VoidEmitterLightning";
        Model.Archivable = false;
        local v332 = p330:Clone();
        v332.Adornee = Model;
        v332.Archivable = false;
        v332.Parent = Model;
        Model.Parent = u328;
        v331 = {
            users = 0,
            model = Model,
            highlight = v332,
            style = p330
        };
        u327[p330] = v331;
    end;

    v331.users = v331.users + 1;
    local model = v331.model;
    p329.styleShare = v331;
    p329.container = model;
end;

local function releaseStyle(p333) -- Line: 805
    -- upvalues: u327 (copy), u328 (ref)
    p333.users = p333.users - 1;

    if p333.users > 0 then
        return;
    end;

    if u327[p333.style] == p333 then
        u327[p333.style] = nil;
    end;

    p333.model:Destroy();

    if next(u327) == nil and u328 then
        u328:Destroy();
        u328 = nil;
    end;
end;

local function leaveStyle(p334) -- Line: 813
    -- upvalues: releaseStyle (copy)
    local styleShare = p334.styleShare;

    if not styleShare then
        return;
    end;

    p334.styleShare = nil;
    p334.container = nil;
    releaseStyle(styleShare);
end;

function u1._releaseSegments(p335, p336) -- Line: 820
    -- upvalues: eachSegmentPart (copy), PartCache (copy)
    if not p336.segments then
        return;
    end;

    local u337 = {};
    eachSegmentPart(p336, function(p338) -- Line: 823
        -- upvalues: u337 (copy)
        table.insert(u337, p338);
    end);

    if #u337 > 0 then
        PartCache.GiveAll(u337);
    end;

    p336.segments = {};
    p336.joints = {};
    p336.forks = {};
    p336.circlePart = nil;
    p335.segments = p335.segments - (p336.segmentCost or 0);
    p336.segmentCost = 0;
end;

function u1._lightningValues(p339, p340) -- Line: 831
    -- upvalues: sample (copy)
    p340.smooth = (p340.data.ShapeMode == "JitterScroll" or p340.data.ShapeMode == "Scroll") and true or p340.data.ShapeMode == "Smooth";
    local v341 = sample(p340, "Length", 0, 30);
    p340.length = math.clamp(v341, 0.1, 3000);
    local v342 = sample(p340, "SegmentCount", 0, 24);
    local math_clamp_ret = math.clamp(v342, 2, 100);
    p340.segmentCount = math.floor(math_clamp_ret);
    p340.authoredSegmentCount = p340.segmentCount;

    if p340.smooth then
        p340.segmentCount = math.min(100, p340.segmentCount * 2);
    end;

    local math_floor_ret = math.floor(p340.segmentCount * (p340.quality or 1) + 0.5);
    p340.segmentCount = math.max(8, math_floor_ret);
    local v343 = sample(p340, "Amplitude", 0, 0.15);
    p340.amplitude = math.clamp(v343, 0, 10);
    local v344 = sample(p340, "AmplitudeDecay", 0, 0.4);
    p340.decay = math.clamp(v344, 0, 1);
    local v345 = sample(p340, "Waves", 0, 3);
    p340.waves = math.clamp(v345, 0.1, 60);
    local v346 = sample(p340, "JitterRate", 0, 12);
    p340.jitter = math.clamp(v346, 0, 120);
    local v347 = sample(p340, "ScrollSpeed", 0, 1);
    p340.scroll = math.clamp(v347, -100, 100);
    local v348 = sample(p340, "Frequency", 0, 1);
    p340.frequency = math.clamp(v348, 0, 100);
    local v349 = sample(p340, "AnimationSpeed", 0, p340.jitter);
    p340.animationSpeed = math.clamp(v349, 0, 120);

    if p340.data.MinRadius == nil and p340.data.MaxRadius == nil then
        p340.minRadius = nil;
        p340.maxRadius = nil;
    else
        local v350 = sample(p340, "MinRadius", 0, 0);
        p340.minRadius = math.clamp(v350, 0, 100);
        local minRadius = p340.minRadius;
        local v351 = sample(p340, "MaxRadius", 0, 2.4);
        local math_clamp_ret2 = math.clamp(v351, 0, 100);
        p340.maxRadius = math.max(minRadius, math_clamp_ret2);
    end;

    local v352 = sample(p340, "Sag", 0, 0);
    local v353 = sample(p340, "SagShape", 0, 1);
    local math_max_ret = math.max(0.1, v353);
    p340.sag = v352;
    p340.sagShape = math_max_ret;
    p340.octaveFrequency = { p340.waves * p340.frequency * 1, p340.waves * p340.frequency * 2, p340.waves * p340.frequency * 4 };
    p340.octaveWeight = { p340.decay ^ 0, p340.decay ^ 1, p340.decay ^ 2 };
    p340.strike = nil;
    p340.strikePhase = nil;
end;

local function strikeOffsets(p354, p355) -- Line: 856
    if p354.strike and p354.strikePhase == p355 then
        return p354.strike;
    end;

    local segmentCount = p354.segmentCount;
    local table_create_ret = table.create(segmentCount + 1, Vector2.zero);
    local v356 = p354.maxRadius or math.clamp(p354.amplitude * 25, 0.1, 100);
    local math_min_ret = math.min(p354.minRadius or v356 * 0.4, v356);
    local math_clamp_ret = math.clamp(0.55 * p354.frequency ^ 0.3, 0.25, 0.85);
    local Random_new_ret = Random.new(p354.poseSeed or 1);
    local Random_new_ret2 = Random.new((p354.poseSeed or 1) + 7919 * (p355 + 1));

    local function split(p357, p358, p359, p360) -- Line: 865
        -- upvalues: Random_new_ret (copy), Random_new_ret2 (copy), table_create_ret (copy), split (copy), math_clamp_ret (copy)
        if p358 - p357 < 2 then
            return;
        end;

        local math_floor_ret = math.floor((p357 + p358) / 2);
        local v361 = p360 == 0 and Random_new_ret or Random_new_ret2;
        table_create_ret[math_floor_ret + 1] = (table_create_ret[p357 + 1] + table_create_ret[p358 + 1]) * 0.5 + Vector2.new(v361:NextNumber(-1, 1), v361:NextNumber(-1, 1)) * p359;
        split(p357, math_floor_ret, p359 * math_clamp_ret, p360 + 1);
        split(math_floor_ret, p358, p359 * math_clamp_ret, p360 + 1);
    end;

    local math_floor_ret = math.floor(p354.waves + 0.5);
    local math_max_ret = math.max(1, math_floor_ret);
    local v362 = 0;

    for i = 1, math_max_ret do
        local v363 = i == math_max_ret and segmentCount and segmentCount or math.floor(segmentCount * i / math_max_ret + 0.5);

        if i < math_max_ret then
            local v364 = Random_new_ret:NextNumber(0, 6.283185307179586);
            local v365 = math_min_ret + (v356 - math_min_ret) * Random_new_ret:NextNumber();
            table_create_ret[v363 + 1] = Vector2.new(math.cos(v364), (math.sin(v364))) * v365;
        end;

        split(v362, v363, v356 * math_clamp_ret, 0);
        v362 = v363;
        local _ = i;
    end;

    p354.strike = table_create_ret;
    p354.strikePhase = p355;

    return table_create_ret;
end;

function u1._lightning(p366, p367) -- Line: 888
    -- upvalues: sample (copy)
    p367.kind = "Lightning";
    p366:_lightningValues(p367);
    p367.segments = {};
    p367.joints = {};
    p367.forks = {};

    for i = 1, p367.segmentCount do
        local v368, v369 = p366:_segment(p367);

        if not v368 then
            break;
        end;

        local joints = p367.joints;
        p367.segments[i] = v368;
        joints[i] = v369;
        local _ = i;
    end;

    local v370 = sample(p367, "ForkChance", 0, 0);
    local math_clamp_ret = math.clamp(v370, 0, 1);
    local v371 = sample(p367, "ForkDepth", 0, 0);
    local math_clamp_ret2 = math.clamp(v371, 0, 3);
    local math_floor_ret = math.floor(math_clamp_ret2);
    local v372 = sample(p367, "ForkLengthScale", 0, 0.3);
    local math_clamp_ret3 = math.clamp(v372, 0, 1);

    for i = 1, math_floor_ret do
        local v373 = i;

        for i2 = 1, 3 do
            local v374;

            if p367.random:NextNumber() <= math_clamp_ret then
                local v375 = {
                    start = p367.random:NextNumber(0.12, 0.8),
                    length = math_clamp_ret3 ^ v373,
                    angle = p367.random:NextNumber(0, 6.283185307179586),
                    parts = {},
                    joints = {},
                    level = v373
                };
                local math_floor_ret2 = math.floor(p367.segmentCount * v375.length);
                local math_max_ret = math.max(3, math_floor_ret2);
                v374 = i2;

                for i3 = 1, math.min(10, math_max_ret) do
                    local v376, v377 = p366:_segment(p367);

                    if not v376 then
                        break;
                    end;

                    local joints = v375.joints;
                    v375.parts[i3] = v376;
                    joints[i3] = v377;
                    local _ = i3;
                end;

                table.insert(p367.forks, v375);
            else
                v374 = i2;
            end;
        end;
    end;

    local v378 = p367.origin.Position + p367.position;
    local Attachment1 = p367.source:FindFirstChild("Attachment1");
    local v379 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;

    if v379 and v379:IsA("Attachment") then
        p367.target = v379.WorldPosition;
        p367.hitInstance = nil;
        p367.hitResult = nil;
    elseif p367.data.TargetMode == "Seek" then
        local v380, v381, v382 = p366:_seek(p367, v378, p367.direction);
        p367.target = v380;
        p367.hitInstance = v381;
        p367.hitResult = v382;
    else
        local v383, v384, v385 = p366:_aim(p367, v378, p367.direction);
        p367.target = v383;
        p367.hitInstance = v384;
        p367.hitResult = v385;
    end;

    p367.nextSeek = 0.15;
end;

function u1._spawn(p386, p387, p388, p389) -- Line: 923
    -- upvalues: u1 (copy), joinStyle (copy), sample (copy), Surface (copy)
    if #p386.active >= p386.maxActive or p386.spawnBudget <= 0 then
        p386.dropped = p386.dropped + 1;

        return;
    end;

    local v390 = p386:_baseRecord(p387, p388, p389);

    if v390 then
        v390.quality = p387.quality;
        p386.spawningRecord = v390;
        p386.spawnBudget = p386.spawnBudget - 1;
        local source = p387.source;
        local data = p387.data;
        local v391, v392, v393, v394 = p386:_cloneTemplate(source, "VFXGod_" .. source.Name);
        v390.holder = v391;
        v390.template = v392;
        v390.visual = v393;
        v390.cloneMap = v394;
        local Transparency = v391.Transparency;
        v390.baseSize = v391.Size;
        v390.baseTransparency = Transparency;
        local v395 = p386.live[source];

        if v395 then
            v390.sizeRatio = v395.sizeRatio;
            v390.baseSize = v395.baseSize or v390.baseSize;
        end;

        v390.specialMesh = v391:FindFirstChildOfClass("SpecialMesh");

        if v390.specialMesh then
            v390.baseMeshScale = v390.specialMesh.Scale;
        end;

        v390.decals = {};

        for _, child in v391:GetChildren() do
            if child:IsA("Decal") or child:IsA("Texture") then
                table.insert(v390.decals, child);
            end;
        end;

        if source:GetAttribute("IsLightning") then
            v391.Transparency = 1;
            local EmitParent = source:FindFirstChild("EmitParent");
            local v396 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;

            if v396 then
                v396 = v396:FindFirstChildOfClass("Highlight");
            end;

            if v396 and v396.Enabled then
                local v397 = u1.HighlightWarning(data, source);

                if v397 then
                    p386:_warn(source:GetFullName() .. ": " .. v397);
                end;

                joinStyle(v390, v396);
            end;

            p386:_lightning(v390);
        elseif source:GetAttribute("IsCameraShake") then
            v390.kind = "CameraShake";
            v391.Transparency = 1;
        elseif source:GetAttribute("IsRocks") then
            v390.kind = "Rock";
            v391.Material = Enum.Material.Slate;
            local v398 = sample(v390, "ChunkScale", 0, 1);
            local math_max_ret = math.max(0.02, v398);
            v390.rockSizeUnit = Vector3.new(1, 1, 1) * v390.random:NextNumber(0.75, 1.25);
            v390.baseSize = v390.rockSizeUnit * math_max_ret;
            v391.Size = v390.baseSize;
            local v399 = (p388 - 1) / math.max(p389, 1) * 3.141592653589793 * 2 + v390.random:NextNumber(-0.15, 0.15);

            if data.BurstMode == "Ring" then
                local origin = v390.origin;
                local math_cos_ret = math.cos(v399);
                local v400 = v390.random:NextNumber(0.6, 1.5);
                local math_sin_ret = math.sin(v399);
                local v401, v402 = origin:VectorToWorldSpace((Vector3.new(math_cos_ret, v400, math_sin_ret)));
                v390.direction = v401.Magnitude > 0.0001 and v401.Unit or (v402 or Vector3.new(0, 1, 0));
            end;

            v390.velocity = v390.direction * sample(v390, "Speed", 0, 35);
            local v403 = v390.random:NextNumber(-1, 1);
            local v404 = v390.random:NextNumber(-1, 1);
            v390.tumbleUnit = Vector3.new(v403, v404, v390.random:NextNumber(-1, 1));
            local tumbleUnit = v390.tumbleUnit;
            local v405 = sample(v390, "TumbleSpeed", 0, 80);
            v390.tumble = tumbleUnit * math.rad(v405);
            local v406 = sample(v390, "Bounciness", 0, 0.4);
            v390.bounce = math.clamp(v406, 0, 1);
            v390.params = p386:_parameters(source);

            if data.InheritFloor then
                local v407 = workspace:Raycast(v390.origin.Position + v390.position, Vector3.new(-0, -1000, -0), v390.params);

                if v407 and Surface.Usable(v407.Instance) then
                    local MaterialVariant = v407.Instance.MaterialVariant;
                    v391.Material = v407.Material;
                    v391.MaterialVariant = MaterialVariant;
                    v390.baseColor = v407.Instance.Color;
                    v390.inheritedColor = true;
                    v390.groundTextures = Surface.Textures(v391, v407.Instance);
                end;
            end;

            v390.coverings = Surface.Coverings(v391);
        elseif source:IsA("Beam") then
            v390.kind = "Beam";
            v393.Enabled = true;
        elseif source:IsA("PointLight") then
            v390.kind = "PointLight";
            v393.Enabled = true;
        else
            v390.kind = "Part";
        end;

        v391.CFrame = v390.origin + v390.position;
        p386:_native(v390);
        table.insert(p386.active, v390);

        if #p386.active >= p386.heavyAt then
            p386.heavyAt = p386.heavyAt * 2;
            p386:_warn(#p386.active .. " particles at once is heavy (newest from " .. source:GetFullName() .. ")");
        end;

        p386:_nested(v390, v392);
        v391.Parent = v390.container or p386:_folder();

        return v390;
    end;
end;

local function burstCount(p408, p409, p410) -- Line: 990
    -- upvalues: sample (copy)
    local math_clamp_ret = math.clamp(p409, 0, 10000);
    local math_floor_ret = math.floor(math_clamp_ret);

    if p408.source:GetAttribute("IsRocks") then
        local v411 = sample({
            even = 0.5,
            data = p408.data,
            samples = {},
            ranges = {},
            random = p410
        }, "ChunkCount", 0, 1);
        local math_clamp_ret2 = math.clamp(v411, 1, 24);
        math_floor_ret = math_floor_ret * math.floor(math_clamp_ret2);
    end;

    return math_floor_ret;
end;

function u1._burst(p412, p413, p414, p415) -- Line: 999
    local v416 = 0;

    for i = 0, math.min(p414 - (p415 or 1) + 1, p412.maxActive - #p412.active, p412.spawnBudget) - 1 do
        p412.spawningRecord = nil;
        local success, result = pcall(p412._spawn, p412, p413, (p415 or 1) + i, p414);

        if not success then
            if p412.spawningRecord then
                p412:_remove(p412.spawningRecord);
                local table_find_ret = table.find(p412.active, p412.spawningRecord);

                if table_find_ret then
                    table.remove(p412.active, table_find_ret);
                end;
            end;

            p412:_warn(result);
        end;

        p412.spawningRecord = nil;
        v416 = v416 + 1;

        if os.clock() >= p412.spawnDeadline then
            p412.spawnBudget = 0;

            return v416;
        end;

        if p412.spawnBudget <= 0 then
            break;
        end;

        local _ = i;
    end;

    return v416;
end;

function u1._schedule(p417, p418, p419, p420, p421, p422) -- Line: 1022
    -- upvalues: read (copy), TimeScale (copy)
    if #p417.jobs >= p417.maxJobs or not p418.Parent then
        p417.dropped = p417.dropped + 1;

        return;
    end;

    for i in p417.suppressed do
        if p418 == i or p418:IsDescendantOf(i) then
            return;
        end;
    end;

    local v423 = p421 or read(p418);
    p417:_watch(p418, v423);
    local time = p417.time;
    local EmitDelay = v423.EmitDelay;
    local v424 = (typeof(EmitDelay) ~= "number" or (EmitDelay ~= EmitDelay or (math.abs(EmitDelay) >= (1 / 0) or not EmitDelay))) and 0 or EmitDelay;
    local v425 = time + math.clamp(v424, 0, 600);
    local v426;

    if p419 then
        v426 = (1 / 0);
    else
        local EmitDuration = v423.EmitDuration;
        local v427 = (typeof(EmitDuration) ~= "number" or (EmitDuration ~= EmitDuration or (math.abs(EmitDuration) >= (1 / 0) or not EmitDuration))) and 0 or EmitDuration;
        v426 = math.clamp(v427, 0, 600);
    end;

    local Rate = v423.Rate;
    local v428 = (typeof(Rate) ~= "number" or (Rate ~= Rate or (math.abs(Rate) >= (1 / 0) or not Rate))) and 10 or Rate;
    local math_clamp_ret = math.clamp(v428, 0, 1000);
    local v429;

    if p420 then
        v429 = p420.root or p418;
    else
        v429 = p418;
    end;

    local v430;

    if p420 and p420.parent then
        v430 = p420.parent.stamp;
    else
        v430 = TimeScale.Stamp();
    end;

    local jobs = p417.jobs;
    local v431 = {
        started = false,
        source = p418,
        root = v429,
        rooted = p418:IsDescendantOf(game),
        data = v423,
        context = p420,
        stamp = v430,
        created = p417.time,
        continuous = p419,
        start = v425,
        finish = v425 + v426,
        next = v425 + (math_clamp_ret > 0 and (1 / math_clamp_ret or (1 / 0)) or (1 / 0))
    };
    local v432;

    if p419 then
        v432 = math_clamp_ret > 0 and 1 or 0;
    else
        local EmitCount = v423.EmitCount;
        local v433 = (typeof(EmitCount) ~= "number" or (EmitCount ~= EmitCount or (math.abs(EmitCount) >= (1 / 0) or not EmitCount))) and 1 or EmitCount;
        v432 = math.clamp(v433, 0, 10000);
    end;

    v431.count = v432;
    v431.rate = math_clamp_ret;
    v431.quality = p422 or (p420 and p420.quality or 1);
    table.insert(jobs, v431);
end;

local function hideSegment(p434, p435) -- Line: 1039
    -- upvalues: PartCache (copy)
    PartCache.SetTransparency(p434, 1);

    if p435 then
        PartCache.SetTransparency(p435, 1);
    end;
end;

local function snapped(p436, p437) -- Line: 1044
    local v438 = math.log(p436, 2) * p437;

    return 2 ^ (math.round(v438) / p437);
end;

local function segment(p439, p440, p441, p442, p443, p444, p445, p446) -- Line: 1048
    -- upvalues: PartCache (copy)
    local Magnitude = (p443 - p442).Magnitude;

    if Magnitude < 0.0001 or p444 <= 0.0001 then
        PartCache.SetTransparency(p440, 1);

        if p441 then
            PartCache.SetTransparency(p441, 1);
        end;

        return;
    end;

    local v447 = (p443 - p442) / Magnitude;
    local v448 = math.log(Magnitude * 1.02, 2) * 16;
    local v449 = 2 ^ (math.round(v448) / 16);
    local v450 = math.log(p444, 2) * 8;
    local v451 = 2 ^ (math.round(v450) / 8);

    if p441 then
        local v452 = math.abs(v447.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0);
        local v453 = v452 - v447 * v447:Dot(v452);
        local v454 = v453.Magnitude > 0.0001 and v453.Unit or Vector3.new(0, 1, 0);
        local SetSize = PartCache.SetSize;
        local math_max_ret = math.max(v449, 0.001);
        local math_max_ret2 = math.max(v451, 0.001);
        local math_max_ret3 = math.max(v451, 0.001);
        SetSize(p440, (Vector3.new(math_max_ret, math_max_ret2, math_max_ret3)));
        p439:Place(p440, CFrame.fromMatrix((p442 + p443) / 2, v447, v454, v447:Cross(v454)));
        PartCache.SetSize(p441, (Vector3.new(v451, v451, v451)));
        p439:Place(p441, CFrame.new(p442));
        PartCache.SetColor(p441, p445);
        PartCache.SetTransparency(p441, p446);
    else
        local SetSize = PartCache.SetSize;
        local math_max_ret = math.max(v451, 0.001);
        local math_max_ret2 = math.max(v451, 0.001);
        local math_max_ret3 = math.max(v449, 0.001);
        SetSize(p440, (Vector3.new(math_max_ret, math_max_ret2, math_max_ret3)));
        p439:Place(p440, CFrame.lookAt((p442 + p443) / 2, p443));
    end;

    PartCache.SetColor(p440, p445);
    PartCache.SetTransparency(p440, p446);
end;

function u1._drawLightning(p455, u456, u457, p458, u459, u460, p461) -- Line: 1070
    -- upvalues: PartCache (copy), sample (copy), flatten (copy), strikeOffsets (copy), colorAtFlat (copy), segment (copy)
    if u456.nextDrawAt and p455.time < u456.nextDrawAt then
        u456.drawCarry = (u456.drawCarry or 0) + p461;

        return;
    end;

    local v462 = p461 + (u456.drawCarry or 0);
    u456.drawCarry = 0;
    u456.nextDrawAt = p455.time + (p455.segments >= 512 and 0.03333333333333333 or 0.013333333333333334);
    local u463 = u456.mover or PartCache.Mover();
    u456.mover = u463;
    local data = u456.data;
    local v464 = u456.origin.Rotation * u456.initialRotation;
    local direction = u456.direction;
    local target = u456.target;
    local Attachment1 = u456.source:FindFirstChild("Attachment1");
    local v465 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;

    if v465 and v465:IsA("Attachment") then
        target = v465.WorldPosition;
        u456.target = target;
        u456.hitResult = nil;
    elseif data.TargetMode == "Seek" then
        if data.SeekRetarget and u456.age >= u456.nextSeek then
            local v466, v467, v468 = p455:_seek(u456, u457, direction);
            u456.desiredTarget = v466;
            u456.hitInstance = v467;
            u456.hitResult = v468;
            u456.nextSeek = u456.age + 0.15;
        end;

        local v469 = u456.desiredTarget or u456.target;
        local v470 = sample(u456, "RetargetSpeed", p458, 0);
        local math_max_ret = math.max(0, v470);
        local v471 = v469 - target;

        if math_max_ret <= 0 or v471.Magnitude <= math.max(0.0001, math_max_ret * v462) then
            target = v469;
        elseif v462 > 0 then
            target = target + v471.Unit * math_max_ret * v462;
        end;

        u456.target = target;
    elseif data.Raycast == true then
        if not (u456.hitResult or u456.aimAt and u456.age < u456.aimAt) then
            local v472, v473, v474 = p455:_aim(u456, u457, direction);
            u456.target = v472;
            u456.hitInstance = v473;
            u456.hitResult = v474;
            u456.aimAt = u456.age + 0.05;
        end;

        target = u456.target;
    else
        target = u457 + direction * u456.length;
    end;

    local u475 = target - u457;
    local Magnitude = u475.Magnitude;
    local v476 = u475.Magnitude > 0.0001 and (u475.Unit or (direction or Vector3.new(0, 1, 0))) or (direction or Vector3.new(0, 1, 0));
    local v477 = v476:Cross(math.abs(v476.Y) > 0.95 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0));
    local u478 = v477.Magnitude > 0.0001 and v477.Unit or Vector3.new(1, 0, 0);
    local v479 = u478:Cross(v476);
    local u480 = v479.Magnitude > 0.0001 and v479.Unit or Vector3.new(0, 1, 0);
    local v481 = sample(u456, "GrowthSpeed", p458, 0);
    local math_max_ret = math.max(0, v481);
    local v482;

    if math_max_ret > 0 then
        local v483 = u456.age * math_max_ret / math.max(Magnitude, 0.001);
        v482 = math.clamp(v483, 0, 1) or 1;
    else
        v482 = 1;
    end;

    local animationSpeed = u456.animationSpeed;
    local u484 = animationSpeed > 0 and (math.floor(u456.age * animationSpeed) or 0) or 0;
    local smooth = u456.smooth;

    if smooth then
        u484 = u456.age * animationSpeed;
    end;

    local u485 = (data.ShapeMode == "JitterScroll" or smooth) and (u456.age * u456.scroll or 0) or 0;
    local v486;

    if data.PulseSpeed == nil then
        v486 = nil;
    else
        local v487 = sample(u456, "PulseSpeed", p458, 0);
        v486 = math.max(0, v487) or nil;
    end;

    local u488 = v486 and (v486 > 0 and (u456.age * v486 or 1) or 1) or nil;

    if u488 then
        local math_clamp_ret = math.clamp(u488, 0, 1);
        v482 = math.min(v482, math_clamp_ret);
    end;

    local u489;

    if u488 then
        local v490 = sample(u456, "PulseLength", p458, 1000000);
        u489 = u488 - math.max(0, v490) / math.max(Magnitude, 0.001) or nil;
    else
        u489 = nil;
    end;

    local v491 = sample(u456, "FadeLength", p458, 0.2);
    local math_max_ret2 = math.max(0.001, v491);
    local u492 = sample(u456, "MinTransparency", p458, 0);
    local u493 = sample(u456, "MaxTransparency", p458, 1);
    local u494 = sample(u456, "ContractFrom", p458, 2);
    local u495;

    if data.ColorOffsetSpeed then
        u495 = sample(u456, "ColorOffsetSpeed", p458, 0) or nil;
    else
        u495 = nil;
    end;

    local u496;

    if u495 and typeof(data.Color) == "ColorSequence" then
        u496 = flatten(data.Color) or nil;
    else
        u496 = nil;
    end;

    local v497 = sample(u456, "Brightness", p458, 1);
    local math_max_ret3 = math.max(0, v497);
    local v498 = sample(u456, "MinThicknessMultiplier", p458, 1);
    local math_max_ret4 = math.max(0, v498);
    local v499 = sample(u456, "MaxThicknessMultiplier", p458, 1);
    local math_max_ret5 = math.max(math_max_ret4, v499);
    local u500 = sample(u456, "CurveSize0", p458, 0);
    local u501 = sample(u456, "CurveSize1", p458, 0);
    local u502 = u457 + u456.origin.RightVector * u500;
    local v503;

    if v465 and v465:IsA("Attachment") then
        v503 = v465.WorldCFrame.RightVector or u478;
    else
        v503 = u478;
    end;

    local u504 = target - v503 * u501;

    local function baseline(p505) -- Line: 1135
        -- upvalues: u500 (copy), u501 (copy), u457 (copy), u475 (copy), u502 (copy), u504 (copy), target (ref)
        if u500 == 0 and u501 == 0 then
            return u457 + u475 * p505;
        end;

        local v506 = 1 - p505;

        return u457 * v506 ^ 3 + u502 * (3 * v506 ^ 2 * p505) + u504 * (3 * v506 * p505 ^ 2) + target * p505 ^ 3;
    end;

    local u507 = u484 * 0.37;
    local u508 = u484 * 0.17;
    local u509 = u484 * 0.21;
    local seed = u456.seed;
    local u510 = u456.seed + 71;
    local u511 = u456.seed + 37;
    local u512 = u456.seed + 91;
    local math_min_ret = math.min(u456.amplitude * Magnitude, Magnitude / u456.authoredSegmentCount * 4);
    local u513 = data.DisplacementMode == "Local" and (v464.UpVector or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
    local sag = u456.sag;
    local sagShape = u456.sagShape;
    local u514 = sag ~= 0;
    local octaveFrequency = u456.octaveFrequency;
    local octaveWeight = u456.octaveWeight;
    local u515;

    if u500 == 0 then
        u515 = u501 == 0;
    else
        u515 = false;
    end;

    local u516 = math_max_ret4 == math_max_ret5;
    local u517 = u456.frequency * 3;
    local u518;

    if data.ShapeMode == "Strike" then
        u518 = strikeOffsets(u456, u484) or nil;
    else
        u518 = nil;
    end;

    local segmentCount = u456.segmentCount;
    local math_clamp_ret = math.clamp(Magnitude / 25, 0.4, 3);

    local function point(p519) -- Line: 1154
        -- upvalues: u518 (copy), segmentCount (copy), math_clamp_ret (copy), u515 (copy), u457 (copy), u475 (copy), u500 (copy), u501 (copy), u502 (copy), u504 (copy), target (ref), u478 (copy), u480 (copy), u514 (copy), u513 (copy), sagShape (copy), sag (copy), Magnitude (copy), math_min_ret (copy), octaveFrequency (copy), u485 (copy), u507 (copy), seed (copy), octaveWeight (copy), u510 (copy), u456 (copy), u508 (copy), u511 (copy)
        if u518 then
            local v520 = math.clamp(p519, 0, 1) * segmentCount;
            local math_floor_ret = math.floor(v520);
            local v521 = v520 - math_floor_ret;

            if segmentCount <= math_floor_ret then
                math_floor_ret = segmentCount - 1;
                v521 = 1;
            end;

            local v522 = u518[math_floor_ret + 1]:Lerp(u518[math_floor_ret + 2], v521) * math_clamp_ret;
            local v523 = u515 and u457 + u475 * p519;

            if not v523 then
                if u500 == 0 and u501 == 0 then
                    v523 = u457 + u475 * p519;
                else
                    local v524 = 1 - p519;
                    v523 = u457 * v524 ^ 3 + u502 * (3 * v524 ^ 2 * p519) + u504 * (3 * v524 * p519 ^ 2) + target * p519 ^ 3;
                end;
            end;

            local v525 = v523 + u478 * v522.X + u480 * v522.Y;

            if u514 then
                return v525 + u513 * (math.max(0, 4 * p519 * (1 - p519)) ^ sagShape * sag * Magnitude);
            end;

            return v525;
        end;

        local math_sin_ret = math.sin(3.141592653589793 * p519);
        local v526 = math_min_ret;
        local v527 = math.noise(p519 * octaveFrequency[1] - u485, u507, seed) * octaveWeight[1] + math.noise(p519 * octaveFrequency[2] - u485, u507, seed) * octaveWeight[2] + math.noise(p519 * octaveFrequency[3] - u485, u507, seed) * octaveWeight[3];
        local v528 = math.noise(p519 * octaveFrequency[1] - u485, u507, u510) * octaveWeight[1] + math.noise(p519 * octaveFrequency[2] - u485, u507, u510) * octaveWeight[2] + math.noise(p519 * octaveFrequency[3] - u485, u507, u510) * octaveWeight[3];

        if u456.maxRadius then
            local minRadius = u456.minRadius;
            local v529 = u456.maxRadius - u456.minRadius;
            local v530 = (math.noise(p519 * u456.frequency, u508, u511) + 1) * 0.5;
            local v531 = minRadius + v529 * math.clamp(v530, 0, 1);
            local math_sqrt_ret = math.sqrt(v527 * v527 + v528 * v528);
            v526 = v531 / math.max(0.001, math_sqrt_ret);
        end;

        local v532 = u515 and u457 + u475 * p519;

        if not v532 then
            if u500 == 0 and u501 == 0 then
                v532 = u457 + u475 * p519;
            else
                local v533 = 1 - p519;
                v532 = u457 * v533 ^ 3 + u502 * (3 * v533 ^ 2 * p519) + u504 * (3 * v533 * p519 ^ 2) + target * p519 ^ 3;
            end;
        end;

        local v534 = v532 + (u478 * v527 + u480 * v528) * v526 * math_sin_ret;

        if u514 then
            return v534 + u513 * (math.max(0, 4 * p519 * (1 - p519)) ^ sagShape * sag * Magnitude);
        end;

        return v534;
    end;

    local v535 = sample(u456, "Thickness", p458, 0.3);
    local math_max_ret6 = math.max(0, v535);

    local function draw(p536, p537, p538, p539, p540, p541) -- Line: 1183
        -- upvalues: u516 (copy), math_max_ret4 (copy), math_max_ret5 (copy), u517 (copy), u509 (copy), u512 (copy), u460 (copy), u488 (copy), math_max_ret2 (copy), u489 (copy), u493 (copy), u492 (copy), u494 (copy), u459 (copy), u496 (copy), colorAtFlat (ref), u456 (copy), u495 (copy), math_max_ret3 (copy), segment (ref), u463 (copy)
        local v542 = u516 and math_max_ret4;

        if not v542 then
            local v543 = (math.noise(p540 * u517, u509, u512) + 1) * 0.5;
            v542 = math_max_ret4 + (math_max_ret5 - math_max_ret4) * math.clamp(v543, 0, 1);
        end;

        local v544 = u460;

        if u488 then
            local math_clamp_ret2 = math.clamp((u488 - p540) / math_max_ret2, 0, 1);
            local math_clamp_ret3 = math.clamp((p540 - u489) / math_max_ret2, 0, 1);
            local v545 = u493 + (u492 - u493) * math.min(math_clamp_ret2, math_clamp_ret3);
            v544 = math.max(u460, v545);
        end;

        if u494 <= 1 and u494 < v544 then
            local v546 = (v544 - u494) / math.max(0.001, 1 - u494);
            local v547 = math.clamp(v546, 0, 1) * 0.8;
            local v548 = (p538 + p539) * 0.5;
            p538 = p538:Lerp(v548, v547);
            p539 = p539:Lerp(v548, v547);
        end;

        local v549 = u459;
        local v550;

        if u496 then
            v550 = colorAtFlat(u496, (p540 - u456.age * u495) % 1);
            v549 = Color3.new(math.clamp(v550.R * math_max_ret3, 0, 1), math.clamp(v550.G * math_max_ret3, 0, 1), (math.clamp(v550.B * math_max_ret3, 0, 1)));
        else
            v550 = nil;
        end;

        segment(u463, p536, p537, p538, p539, p541 * v542, v549, v544);

        return v550;
    end;

    local v551 = point(0);
    local joints = u456.joints;
    local v552 = nil;
    local v553 = nil;

    for i, v in u456.segments do
        local v554 = joints[i];
        local v555 = (i - 1) / u456.segmentCount;
        local v556 = i / u456.segmentCount;

        if v482 <= v555 then
            PartCache.SetTransparency(v, 1);

            if v554 then
                PartCache.SetTransparency(v554, 1);
            end;
        else
            local math_min_ret2 = math.min(v556, v482);
            local v557 = point(math_min_ret2);
            v552 = draw(v, v554, v551, v557, (v555 + math_min_ret2) * 0.5, math_max_ret6);
            v553 = math_min_ret2 == v482 and v557 and v557 or nil;
            v551 = v557;
        end;
    end;

    for _, v in u456.forks do
        local u558 = point(v.start);
        local v559 = u478 * math.cos(v.angle) + u480 * math.sin(v.angle);
        local v560 = v476 * (u518 and 1.1 or 0.35) + v559;
        local u561 = (v560.Magnitude > 0.0001 and v560.Unit or Vector3.new(0, 1, 0)) * Magnitude * v.length;

        local function forkPoint(p562) -- Line: 1222
            -- upvalues: u518 (copy), Magnitude (copy), v (copy), u484 (ref), u456 (copy), u558 (copy), u561 (copy), u478 (copy), u480 (copy)
            if not u518 then
                local v563 = math.noise(p562 * 7, u484, u456.seed + v.angle) * Magnitude * 0.12 * math.sin(3.141592653589793 * p562);

                return u558 + u561 * p562 + u480 * v563;
            end;

            local v564 = Magnitude * v.length * 0.3 * math.sin(3.141592653589793 * p562);
            local v565 = math.noise(p562 * 9, u484, u456.seed + v.angle) * v564;
            local v566 = math.noise(p562 * 9, u484, u456.seed + v.angle + 17) * v564;

            return u558 + u561 * p562 + u478 * v565 + u480 * v566;
        end;

        local v567 = forkPoint(0);
        local v568 = v;

        for i, v2 in v.parts do
            local v569 = v568.joints[i];
            local v570 = (i - 1) / #v568.parts;
            local v571 = i / #v568.parts;

            if v482 <= v568.start then
                PartCache.SetTransparency(v2, 1);

                if v569 then
                    PartCache.SetTransparency(v569, 1);
                end;
            else
                local v572 = math_max_ret6 * 0.5 ^ v568.level * (1 - v570);
                local v573 = forkPoint(v571);
                draw(v2, v569, v567, v573, v568.start + v571 * v568.length, v572);
                v567 = v573;
            end;
        end;
    end;

    if u456.hitResult and (v482 >= 0.999 and (target - u456.hitResult.Position).Magnitude < 0.5) then
        p455:_impact(u456, u456.hitResult);
    end;

    if u456.circleHit then
        p455:_drawCircle(u456, u463, v552 or (u456.unlitColor or u459));
    end;

    u463:Flush();
    u456.holder.CFrame = CFrame.new(v553 or point(v482));
end;

local function sequenceNumberFlat(p574, p575) -- Line: 1252
    local times = p574.times;
    local values = p574.values;
    local count = p574.count;

    for i = 2, count do
        local v576 = times[i];

        if p575 <= v576 then
            local v577 = times[i - 1];
            local v578 = values[i - 1];

            return v578 + (values[i] - v578) * ((p575 - v577) / math.max(0.00001, v576 - v577));
        end;

        local _ = i;
    end;

    return values[count];
end;

local function sequenceNumber(p579, p580) -- Line: 1265
    -- upvalues: sequenceNumberFlat (copy), flatten (copy)
    return sequenceNumberFlat(flatten(p579), p580);
end;

function u1._beamGraphs(p581, p582, p583) -- Line: 1269
    -- upvalues: u8 (copy), u9 (copy), byGraphName (copy), flatten (copy), sequenceNumberFlat (copy), colorAtFlat (copy)
    local GraphBlender = p582.data.GraphBlender;

    if not (GraphBlender and GraphBlender.Parent) then
        return;
    end;

    local TotalKeyFrames = p582.data.TotalKeyFrames;
    local v584 = (typeof(TotalKeyFrames) ~= "number" or (TotalKeyFrames ~= TotalKeyFrames or (math.abs(TotalKeyFrames) >= (1 / 0) or not TotalKeyFrames))) and 100 or TotalKeyFrames;
    local v585 = p583 * math.max(1, v584);
    local math_floor_ret = math.floor(v585);

    if p582.graphStep == math_floor_ret then
        return;
    end;

    p582.graphStep = math_floor_ret;

    for _, v in u8 do
        local v586 = GraphBlender:FindFirstChild(u9[v]);

        if v586 then
            local Children = v586:GetChildren();
            table.sort(Children, byGraphName);
            local v587 = Children[1];
            local v588 = v;
            local v589 = 0;

            for _, v2 in Children do
                local DurationOfBlend = v2:FindFirstChild("DurationOfBlend");
                local v590;

                if DurationOfBlend then
                    local Value = DurationOfBlend.Value;
                    v590 = p582.life;

                    if typeof(Value) == "number" and (Value == Value and (math.abs(Value) < (1 / 0) and Value)) then
                        v590 = Value;
                    end;

                    if not v590 then
                        v590 = p582.life;
                    end;
                else
                    v590 = p582.life;
                end;

                if p582.age <= v589 + math.max(0.001, v590) then
                    v587 = v2;
                    break;
                end;

                v589 = v589 + math.max(0.001, v590);
                v587 = v2;
            end;

            local v591;

            if v587 then
                v591 = v587:FindFirstChild(v588);
            else
                v591 = v587;
            end;

            if v587 then
                v587 = v587:FindFirstChild("BlendSpeed");
            end;

            if v591 and v587 then
                local v592 = p582.visual[v588];
                local v593 = flatten(v591[v588]);
                local v594 = flatten(v592);
                local v595 = sequenceNumberFlat(flatten(v587.Transparency), p583);
                local math_clamp_ret = math.clamp(v595, 0, 1);
                local v596 = {};
                local v597 = {};

                for _, v2 in { v593, v594 } do
                    local times = v2.times;

                    for i = 1, v2.count do
                        local v598 = times[i];
                        local v599;

                        if v596[v598] then
                            v599 = i;
                        else
                            v596[v598] = true;
                            table.insert(v597, v598);
                            v599 = i;
                        end;
                    end;
                end;

                table.sort(v597);

                if #v597 > 20 then
                    v597 = {};
                    table.insert(v597, 0);
                    table.insert(v597, 0.05263157894736842);
                    table.insert(v597, 0.10526315789473684);
                    table.insert(v597, 0.15789473684210525);
                    table.insert(v597, 0.21052631578947367);
                    table.insert(v597, 0.2631578947368421);
                    table.insert(v597, 0.3157894736842105);
                    table.insert(v597, 0.3684210526315789);
                    table.insert(v597, 0.42105263157894735);
                    table.insert(v597, 0.47368421052631576);
                    table.insert(v597, 0.5263157894736842);
                    table.insert(v597, 0.5789473684210527);
                    table.insert(v597, 0.631578947368421);
                    table.insert(v597, 0.6842105263157895);
                    table.insert(v597, 0.7368421052631579);
                    table.insert(v597, 0.7894736842105263);
                    table.insert(v597, 0.8421052631578947);
                    table.insert(v597, 0.8947368421052632);
                    table.insert(v597, 0.9473684210526315);
                    table.insert(v597, 1);
                end;

                local v600 = {};

                for _, v2 in v597 do
                    if v588 == "Color" then
                        local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
                        local v601 = colorAtFlat(v594, v2);
                        local v602 = colorAtFlat(v593, v2);
                        table.insert(v600, ColorSequenceKeypoint_new(v2, v601:Lerp(v602, math_clamp_ret)));
                    else
                        local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                        local v603 = sequenceNumberFlat(v594, v2) * (1 - math_clamp_ret) + sequenceNumberFlat(v593, v2) * math_clamp_ret;
                        local math_clamp_ret2 = math.clamp(v603, 0, 1);
                        table.insert(v600, NumberSequenceKeypoint_new(v2, math_clamp_ret2));
                    end;
                end;

                p582.visual[v588] = v588 == "Color" and ColorSequence.new(v600) or NumberSequence.new(v600);
            end;
        end;
    end;
end;

function u1._render(p604, p605, p606) -- Line: 1314
    -- upvalues: colorAtFlat (copy), flatten (copy), sample (copy), frame (copy), u12 (copy), Surface (copy)
    local data = p605.data;
    local math_clamp_ret = math.clamp(p605.age / p605.life, 0, 1);
    local v607 = p605.inheritedColor and p605.baseColor;

    if not v607 then
        local Color = data.Color;
        v607 = p605.baseColor;
        local v608 = typeof(Color);

        if v608 == "Color3" then
            v607 = Color;
        elseif v608 == "ColorSequence" then
            v607 = colorAtFlat(flatten(Color), math_clamp_ret);
        end;
    end;

    p605.unlitColor = v607;
    local v609 = sample(p605, "Transparency", math_clamp_ret, p605.kind == "Part" and (p605.baseTransparency or 0) or 0);
    local v610 = sample(p605, "Brightness", math_clamp_ret, 1);
    local math_max_ret = math.max(0, v610);
    local Color3_new_ret = Color3.new(math.clamp(v607.R * math_max_ret, 0, 1), math.clamp(v607.G * math_max_ret, 0, 1), (math.clamp(v607.B * math_max_ret, 0, 1)));
    local origin = p605.origin;

    if p605.context and (p605.context.parent and not p605.context.parent.dead) then
        origin = p605.context.parent.holder.CFrame * p605.context.relative;
    elseif p605.kind == "Lightning" then
        local Attachment0 = p605.source:FindFirstChild("Attachment0");
        local v611 = Attachment0 and (Attachment0:IsA("ObjectValue") and Attachment0.Value) or nil;

        if v611 and v611:IsA("Attachment") then
            origin = v611.WorldCFrame;
        elseif data.DirMode == "Follow" or data.LockedToPart then
            origin = frame(p605.source) or origin;
        end;
    elseif data.DirMode == "Follow" or data.LockedToPart then
        origin = frame(p605.source) or origin;
    end;

    if data.SyncPosition == true and not (p605.context and p605.context.parent) then
        local v612 = frame(p605.source);

        if v612 then
            origin = CFrame.new(v612.Position) * origin.Rotation;
        end;
    end;

    if p605.kind == "Lightning" then
        p605.origin = origin;
    end;

    if p605.kind == "Rock" then
        local v613 = sample(p605, "Gravity", math_clamp_ret, 196.2);
        local math_max_ret2 = math.max(0, v613);
        local v614 = p605.velocity * p606 - Vector3.new(0, 1, 0) * (math_max_ret2 * 0.5 * p606 * p606);
        local v615 = origin.Position + p605.position + p605.offset;
        local v616;

        if v614.Magnitude > 0.0001 then
            v616 = workspace:Raycast(v615, v614, p605.params) or nil;
        else
            v616 = nil;
        end;

        p605.velocity = p605.velocity - Vector3.new(0, 1, 0) * math_max_ret2 * p606;

        if v616 then
            p605.offset = v616.Position + v616.Normal * p605.baseSize.Y * 0.5 - origin.Position - p605.position;
            local v617 = p605.velocity:Dot(v616.Normal);

            if v617 < 0 then
                p605.velocity = p605.velocity - (1 + p605.bounce) * v617 * v616.Normal;
            end;

            local velocity = p605.velocity;
            local Friction = data.Friction;
            local v618 = (typeof(Friction) ~= "number" or (Friction ~= Friction or (math.abs(Friction) >= (1 / 0) or not Friction))) and 0.4 or Friction;
            p605.velocity = velocity * (1 - math.clamp(v618, 0, 1));
            local Magnitude = p605.velocity.Magnitude;
            local SettleSpeed = data.SettleSpeed;
            local v619 = (typeof(SettleSpeed) ~= "number" or (SettleSpeed ~= SettleSpeed or (math.abs(SettleSpeed) >= (1 / 0) or not SettleSpeed))) and 3 or SettleSpeed;

            if Magnitude < math.max(0, v619) then
                p605.velocity = Vector3.new(0, 0, 0);
                p605.settled = true;
            end;
        elseif not p605.settled then
            p605.offset = p605.offset + v614;
        end;

        p605.rotation = p605.rotation + p605.tumble * p606 * (p605.settled and 0 or 1);
    else
        local v620 = sample(p605, "Speed", math_clamp_ret, 0);
        local v621 = typeof(data.Acceleration) == "Vector3" and (data.Acceleration or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
        local AccelerationTowardsInstance = data.AccelerationTowardsInstance;

        if AccelerationTowardsInstance then
            local AccelTarget = p605.source:FindFirstChild("AccelTarget");
            AccelerationTowardsInstance = frame(AccelTarget and (AccelTarget:IsA("ObjectValue") and AccelTarget.Value) or nil);
        end;

        if AccelerationTowardsInstance then
            local v622 = AccelerationTowardsInstance.Position - (origin.Position + p605.offset + p605.position);
            v621 = v621 + (v622.Magnitude > 0.0001 and v622.Unit or Vector3.new(0, 1, 0)) * sample(p605, "AccelStrength", math_clamp_ret, 0);
        end;

        if data.Legacy then
            local offset = p605.offset;
            local v623 = p605.direction * v620;
            local Drag = data.Drag;
            local v624 = (typeof(Drag) ~= "number" or (Drag ~= Drag or (math.abs(Drag) >= (1 / 0) or not Drag))) and 0 or Drag;
            local v625 = -math.max(0, v624) * math_clamp_ret;
            p605.offset = offset + (v623 * math.exp(v625) + v621 * math_clamp_ret) * p606 * 10;
        else
            local v626 = p605.velocity + v621 * p606;
            local Drag = data.Drag;
            local v627 = (typeof(Drag) ~= "number" or (Drag ~= Drag or (math.abs(Drag) >= (1 / 0) or not Drag))) and 0 or Drag;
            local v628 = -math.max(0, v627) * p606;
            p605.velocity = v626 * math.exp(v628);
            p605.offset = p605.offset + (p605.direction * v620 + p605.velocity) * p606;
        end;
    end;

    local v629 = sample(p605, "PosOffsetX", math_clamp_ret, 0);
    local v630 = sample(p605, "PosOffsetY", math_clamp_ret, 0);
    local v631 = sample(p605, "PosOffsetZ", math_clamp_ret, 0);
    local Vector3_new_ret = Vector3.new(v629, v630, v631);

    if data.DisplacementMode == "Local" then
        Vector3_new_ret = origin:VectorToWorldSpace(Vector3_new_ret);
    end;

    local v632 = sample(p605, "Turbulence", math_clamp_ret, 0);
    local TurbulenceFrequency = data.TurbulenceFrequency;
    local v633 = (typeof(TurbulenceFrequency) ~= "number" or (TurbulenceFrequency ~= TurbulenceFrequency or (math.abs(TurbulenceFrequency) >= (1 / 0) or not TurbulenceFrequency))) and 1 or TurbulenceFrequency;
    local math_max_ret2 = math.max(0, v633);
    local math_noise_ret = math.noise(p605.age * math_max_ret2, p605.seed);
    local math_noise_ret2 = math.noise(p605.seed, p605.age * math_max_ret2);
    local v634 = Vector3_new_ret + Vector3.new(math_noise_ret, math_noise_ret2, math.noise(p605.seed + 19, p605.age * math_max_ret2)) * v632;
    local v635 = origin.Position + p605.position + p605.offset + v634;

    if p605.kind == "Lightning" then
        p604:_drawLightning(p605, v635, math_clamp_ret, Color3_new_ret, v609, p606);
    elseif p605.kind == "CameraShake" then
        p605.holder.CFrame = CFrame.new(v635);
    elseif p605.kind == "PointLight" then
        p605.holder.CFrame = CFrame.new(v635) * origin.Rotation;
        local visual = p605.visual;
        local v636 = sample(p605, "PLRange", math_clamp_ret, p605.source.Range);
        visual.Range = math.max(0, v636);
        local visual2 = p605.visual;
        local v637 = sample(p605, "PLBrightness", math_clamp_ret, p605.source.Brightness);
        visual2.Brightness = math.max(0, v637);
        local visual3 = p605.visual;
        local PLColor = data.PLColor;
        local Color = p605.source.Color;
        local v638 = typeof(PLColor);

        if v638 == "Color3" then
            Color = PLColor;
        elseif v638 == "ColorSequence" then
            Color = colorAtFlat(flatten(PLColor), math_clamp_ret);
        end;

        visual3.Color = Color;
        p605.visual.Enabled = true;
    elseif p605.kind == "Beam" then
        p605.holder.CFrame = CFrame.new(v635) * origin.Rotation;

        for _, v in { "Brightness", "CurveSize0", "CurveSize1", "Width0", "Width1", "LightEmission", "Segments", "TextureLength", "TextureSpeed" } do
            if data[v] ~= nil then
                local v639 = sample(p605, v, math_clamp_ret, p605.source[v]);

                if v == "Width0" or (v == "Width1" or v == "Brightness") then
                    v639 = math.max(0, v639);
                elseif v == "LightEmission" then
                    v639 = math.clamp(v639, 0, 1);
                elseif v == "Segments" then
                    local math_clamp_ret2 = math.clamp(v639, 1, 100);
                    v639 = math.floor(math_clamp_ret2);
                elseif v == "TextureSpeed" then
                    v639 = v639 * (p605.pace or 1);
                end;

                p605.visual[v] = v639;
            end;
        end;

        p604:_beamGraphs(p605, math_clamp_ret);
        p605.visual.Enabled = true;
    else
        local v640 = sample(p605, "Scale", math_clamp_ret, 1);
        local math_max_ret3 = math.max(0.001, v640);
        local v641 = p605.kind == "Rock" and p605.baseSize * math_max_ret3;

        if not v641 then
            local v642 = sample(p605, "SizeX", math_clamp_ret, p605.baseSize.X);
            local math_abs_ret = math.abs(v642);
            local v643 = sample(p605, "SizeY", math_clamp_ret, p605.baseSize.Y);
            local math_abs_ret2 = math.abs(v643);
            local v644 = sample(p605, "SizeZ", math_clamp_ret, p605.baseSize.Z);
            local math_abs_ret3 = math.abs(v644);
            v641 = Vector3.new(math_abs_ret, math_abs_ret2, math_abs_ret3) * math_max_ret3 * (p605.sizeRatio or Vector3.new(1, 1, 1));
        end;

        local math_clamp_ret2 = math.clamp(v641.X, 0.001, 2048);
        local math_clamp_ret3 = math.clamp(v641.Y, 0.001, 2048);
        local math_clamp_ret4 = math.clamp(v641.Z, 0.001, 2048);
        local Vector3_new_ret2 = Vector3.new(math_clamp_ret2, math_clamp_ret3, math_clamp_ret4);

        if p605.specialMesh then
            p605.specialMesh.Scale = Vector3_new_ret2;
        else
            p605.holder.Size = Vector3_new_ret2;
        end;

        if p605.kind ~= "Rock" then
            local v645 = sample(p605, "RotSpeedX", math_clamp_ret, 0);
            local v646 = sample(p605, "RotSpeedY", math_clamp_ret, 0);
            local v647 = sample(p605, "RotSpeedZ", math_clamp_ret, 0);
            local v648 = Vector3.new(v645, v646, v647) * 0.017453292519943295;

            if data.RotMode == "OverLife" or data.Legacy then
                p605.rotation = v648;
            else
                p605.rotation = p605.rotation + v648 * p606;
            end;
        end;

        local v649 = origin.Rotation * p605.initialRotation * CFrame.Angles(p605.rotation.X, p605.rotation.Y, p605.rotation.Z);

        if data.VelocityVectored then
            p605.direction = v649:VectorToWorldSpace(u12[data.EmissionDirection] or Vector3.new(0, 1, 0));
        end;

        if p605.kind == "Rock" and (data.SinkOut and math_clamp_ret > 0.8) then
            v635 = v635 - Vector3.new(0, 1, 0) * ((math_clamp_ret - 0.8) / 0.2 * p605.baseSize.Y);
            v609 = math.max(v609, (math_clamp_ret - 0.9) / 0.1);
        end;

        p605.holder.CFrame = CFrame.new(v635) * v649;

        if p605.kind == "Rock" then
            local holder = p605.holder;
            p605.holder.Color = Color3_new_ret;
            holder.Transparency = v609;
            Surface.Fade(p605.coverings, v609);
        elseif #p605.decals > 0 then
            for _, v in p605.decals do
                v.Color3 = Color3_new_ret;
                v.Transparency = v609;
            end;

            p605.holder.Transparency = p605.baseTransparency;
        else
            local holder = p605.holder;
            p605.holder.Color = Color3_new_ret;
            holder.Transparency = v609;
        end;
    end;

    local v650 = p605.pace or 1;

    for _, v in p605.native do
        local object = v.object;

        if object.Parent then
            if not v.started and p605.age >= v.start then
                v.started = true;

                if v.particle then
                    object:Emit((math.floor(v.count)));
                end;
            end;

            local v651 = v.started and p605.age < math.min(v.finish, p605.life);
            object.Enabled = v651;

            if v650 ~= 1 or v.paced then
                local v652 = v.particle and "TimeScale" or (object:IsA("Beam") and "TextureSpeed" or nil);

                if v652 then
                    v.base = v.base or object[v652];
                    local v653;

                    if v.particle then
                        v653 = math.clamp(v.base * v650, 0, 1);
                    else
                        v653 = v.base * v650;
                    end;

                    object[v652] = v653;
                end;

                v.paced = v650 ~= 1;
            end;
        end;
    end;
end;

function u1._remove(p654, p655) -- Line: 1434
    -- upvalues: releaseStyle (copy)
    if p655.dead then
        return;
    end;

    p655.dead = true;
    p654:_releaseSegments(p655);
    p654.segments = p654.segments - (p655.segmentCost or 0);

    if p655.impact then
        p654.impacts[p655.impact] = nil;
        p655.impact:Destroy();
    end;

    if p655.holder then
        p655.holder:Destroy();
    end;

    local styleShare = p655.styleShare;

    if not styleShare then
        return;
    end;

    p655.styleShare = nil;
    p655.container = nil;
    releaseStyle(styleShare);
end;

function u1._cameraOffset(p656, p657) -- Line: 1444
    -- upvalues: sample (copy)
    local v658 = Vector3.new(0, 0, 0);
    local v659 = Vector3.new(0, 0, 0);
    local v660 = false;

    for _, v in p656.active do
        if v.kind == "CameraShake" and v.age < v.life then
            local v661 = v.age / v.life;
            local v662 = sample(v, "ShakeFalloff", v661, 500);
            local math_max_ret = math.max(0.01, v662);
            local math_clamp_ret = math.clamp(1 - (p657.Position - v.holder.Position).Magnitude / math_max_ret, 0, 1);
            local v663 = sample(v, "ShakeFrequency", v661, 12);
            local math_max_ret2 = math.max(0, v663);
            local v664 = v.age * math_max_ret2;
            local math_noise_ret = math.noise(v664, v.seed);
            local math_noise_ret2 = math.noise(v.seed, v664);
            local v665 = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(v664, v.seed + 27)) * 2;
            v658 = v658 + v665 * sample(v, "ShakeAmplitude", v661, 0) * math_clamp_ret;
            local v666 = sample(v, "ShakeRotAmplitude", v661, 0);
            v659 = v659 + v665 * math.rad(v666) * math_clamp_ret;
            v660 = v660 or math_clamp_ret > 0;
        end;
    end;

    return v658, v659;
end;

function u1._camera(p667) -- Line: 1462
    -- upvalues: CameraMotion (copy)
    CameraMotion:Update();
end;

local function geometry(p668) -- Line: 1465
    local Factors = p668:FindFirstChild("Factors");
    local RenderTemplate = p668:FindFirstChild("RenderTemplate");

    if RenderTemplate then
        p668 = RenderTemplate;
    elseif Factors then
        p668 = Factors:FindFirstChild("RenderTemplate") or p668;
    end;

    if not p668:IsA("BasePart") then
        return nil, p668;
    end;

    local v669 = p668:FindFirstChildOfClass("SpecialMesh");

    return v669 and v669.Scale or p668.Size, p668;
end;

function u1._watch(p670, p671, p672) -- Line: 1473
    -- upvalues: LiveSource (copy), geometry (copy)
    if p670.live[p671] then
        return;
    end;

    local v673 = LiveSource.new(p671);
    v673.lastData = p672;
    v673.sizeRatio = Vector3.new(1, 1, 1);
    local v674, v675 = geometry(p671);
    v673.geometry = v674;
    v673.template = v675;
    v673.baseSize = v673.geometry;
    local EmitParent = p671:FindFirstChild("EmitParent");
    v673:Reference(EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil);
    v673.dirty = false;
    p670.live[p671] = v673;
end;

function u1._refreshStyle(p676, u677) -- Line: 1484
    -- upvalues: u1 (copy), joinStyle (copy), eachSegmentPart (copy), releaseStyle (copy), LiveSource (copy)
    if u677.kind ~= "Lightning" then
        return;
    end;

    local EmitParent = u677.source:FindFirstChild("EmitParent");
    local v678 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;
    local v679 = v678 and v678:FindFirstChildWhichIsA("Highlight", true) or nil;
    local styleShare = u677.styleShare;

    if not (v679 and (v679.Enabled or styleShare)) then
        if styleShare then
            local u680 = p676:_folder();
            u677.holder.Parent = u680;
            eachSegmentPart(u677, function(p681) -- Line: 1502
                -- upvalues: u680 (copy)
                p681.Parent = u680;
            end);
            local styleShare2 = u677.styleShare;

            if not styleShare2 then
                return;
            end;

            u677.styleShare = nil;
            u677.container = nil;
            releaseStyle(styleShare2);
        end;

        return;
    end;

    if not styleShare or styleShare.style ~= v679 then
        u677.styleShare = nil;
        u677.container = nil;
        local v682 = v679.Enabled and u1.HighlightWarning(u677.data, u677.source);

        if v682 then
            p676:_warn(u677.source:GetFullName() .. ": " .. v682);
        end;

        joinStyle(u677, v679);
        u677.holder.Parent = u677.container;
        eachSegmentPart(u677, function(p683) -- Line: 1495
            -- upvalues: u677 (copy)
            p683.Parent = u677.container;
        end);

        if styleShare then
            releaseStyle(styleShare);
        end;
    end;

    LiveSource.Copy(v679, u677.styleShare.highlight);
end;

local function different(p684, p685, p686) -- Line: 1507
    -- upvalues: LiveSource (copy)
    for _, v in p686 do
        if not LiveSource.Equal(p684[v], p685[v]) then
            return true;
        end;
    end;

    return false;
end;

local u687 = {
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
local u688 = {
    TargetMode = true,
    SeekRadius = true,
    SeekBias = true,
    Length = true,
    Raycast = true
};
local u689 = {
    EmitDelay = true,
    EmitDuration = true,
    EmitCount = true
};

local function touches(p690, p691, p692) -- Line: 1517
    for i in p690 do
        if p691[i] then
            return true;
        end;
    end;

    if p692 then
        for i in p691 do
            if p690[i .. "LinkedTo"] then
                return true;
            end;

            local v693 = p692[i .. "LinkedTo"];

            if typeof(v693) == "string" and p690[v693] then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1._refreshRecord(p694, p695, p696, p697, p698) -- Line: 1529
    -- upvalues: LiveSource (copy), sample (copy), touches (copy), u687 (copy), colorAtFlat (copy), flatten (copy), u689 (copy), u688 (copy), Surface (copy)
    local data = p695.data;
    local v699 = p695.age / p695.life;

    if p698 and data ~= p697.lastData then
        p698 = nil;
    end;

    if p698 then
        for i in p698 do
            local ranges = p695.ranges;
            p695.samples[i] = nil;
            ranges[i] = nil;
        end;
    else
        for i in p695.samples do
            if not LiveSource.Equal(data[i], p696[i]) then
                p695.samples[i] = nil;
            end;
        end;

        for i in p695.ranges do
            if not LiveSource.Equal(data[i], p696[i]) then
                p695.ranges[i] = nil;
            end;
        end;
    end;

    local sizeRatio = p697.sizeRatio;
    p695.data = p696;
    p695.sizeRatio = sizeRatio;
    p695.linkMap = nil;
    p695.nextDrawAt = nil;
    local v700 = sample(p695, "Lifetime", 0, 1);
    p695.life = math.clamp(v700, 0.03, 120);
    p695.age = v699 * p695.life;
    p695.graphStep = nil;
    local v701 = not p698 or touches(p698, u687, p696);

    if v701 then
        p694:_pose(p695);
    end;

    if not p695.inheritedColor then
        local Color = p695.source.Color;
        local baseColor = p695.baseColor;
        local v702 = typeof(Color);

        if v702 == "Color3" then
            baseColor = Color;
        elseif v702 == "ColorSequence" then
            baseColor = colorAtFlat(flatten(Color), 0);
        end;

        p695.baseColor = baseColor;
    end;

    if p698 and next(p698) ~= nil then
        local v703 = u689;
        local v704 = false;

        for i in p698 do
            if v703[i] then
                v704 = true;
                break;
            end;
        end;

        if v704 then
            for i, v in p695.cloneMap do
                if v.Parent and (i.Parent and (p695.kind ~= "Rock" or v ~= p695.holder)) then
                    LiveSource.Copy(i, v);
                end;
            end;
        end;
    else
        for i, v in p695.cloneMap do
            if v.Parent and (i.Parent and (p695.kind ~= "Rock" or v ~= p695.holder)) then
                LiveSource.Copy(i, v);
            end;
        end;
    end;

    if p695.kind == "Lightning" or p695.kind == "CameraShake" then
        p695.holder.Transparency = 1;
    end;

    if p695.template:IsA("BasePart") then
        p695.baseTransparency = p695.template.Transparency;
    end;

    if p695.kind == "Lightning" then
        local v705 = false;

        for _, v in { "SegmentCount", "ShapeMode", "ForkChance", "ForkDepth", "ForkLengthScale" } do
            if not LiveSource.Equal(data[v], p696[v]) then
                v705 = true;
                break;
            end;
        end;

        if v705 then
            p694:_releaseSegments(p695);
            p694:_lightning(p695);
        else
            p694:_lightningValues(p695);
        end;

        local Attachment1 = p695.source:FindFirstChild("Attachment1");
        local v706 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;

        if v706 and v706:IsA("Attachment") then
            p695.target = v706.WorldPosition;
            p695.hitResult = nil;
        elseif p696.TargetMode == "Seek" then
            if v701 or touches(p698, u688, p696) then
                local v707, v708, v709 = p694:_seek(p695, p695.origin.Position + p695.position + p695.offset, p695.direction);
                p695.target = v707;
                p695.hitInstance = v708;
                p695.hitResult = v709;
                p695.desiredTarget = p695.target;
            end;
        elseif p696.Raycast == true then
            p695.aimAt = nil;
            local v710, v711, v712 = p694:_aim(p695, p695.origin.Position + p695.position + p695.offset, p695.direction);
            p695.target = v710;
            p695.hitInstance = v711;
            p695.hitResult = v712;
        else
            p695.hitResult = nil;
        end;
    elseif p695.kind == "Rock" then
        local v713 = sample(p695, "Bounciness", 0, 0.4);
        p695.bounce = math.clamp(v713, 0, 1);
        local rockSizeUnit = p695.rockSizeUnit;
        local v714 = sample(p695, "ChunkScale", 0, 1);
        p695.baseSize = rockSizeUnit * math.max(0.02, v714) * (p695.sizeRatio or Vector3.new(1, 1, 1));
        local tumbleUnit = p695.tumbleUnit;
        local v715 = sample(p695, "TumbleSpeed", 0, 80);
        p695.tumble = tumbleUnit * math.rad(v715);
        local Speed = data.Speed;
        local v716 = (typeof(Speed) ~= "number" or (Speed ~= Speed or (math.abs(Speed) >= (1 / 0) or not Speed))) and 35 or Speed;
        local v717 = sample(p695, "Speed", 0, 35);

        if v716 ~= 0 and v717 ~= v716 then
            p695.velocity = p695.velocity * (v717 / v716);
        end;

        if data.InheritFloor ~= p696.InheritFloor then
            p695.inheritedColor = false;

            for _, v in p695.groundTextures or {} do
                p695.coverings[v] = nil;
                v:Destroy();
            end;

            p695.groundTextures = nil;
            p695.holder.Material = Enum.Material.Slate;
            p695.holder.MaterialVariant = p695.template:IsA("BasePart") and (p695.template.MaterialVariant or "") or "";

            if p696.InheritFloor then
                local v718 = p694:_raycast(p695.origin.Position + p695.position, Vector3.new(-0, -1000, -0), p695.params);

                if v718 and Surface.Usable(v718.Instance) then
                    local holder = p695.holder;
                    local MaterialVariant = v718.Instance.MaterialVariant;
                    p695.holder.Material = v718.Material;
                    holder.MaterialVariant = MaterialVariant;
                    p695.baseColor = v718.Instance.Color;
                    p695.inheritedColor = true;
                    p695.groundTextures = Surface.Textures(p695.holder, v718.Instance);

                    for _, v in p695.groundTextures do
                        p695.coverings[v] = v.Transparency;
                    end;
                end;
            end;
        end;
    end;

    p694:_refreshStyle(p695);
    local PartLife = p696.PartLife;
    local v719 = (typeof(PartLife) ~= "number" or (PartLife ~= PartLife or (math.abs(PartLife) >= (1 / 0) or not PartLife))) and 0 or PartLife;
    p695.tail = math.clamp(v719, 0, 120);

    for _, v in p695.native do
        local object = v.object;

        if v.particle then
            local Attribute = object:GetAttribute("EmitDelay");
            local v720 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (math.abs(Attribute) >= (1 / 0) or not Attribute))) and 0 or Attribute;
            v.start = math.clamp(v720, 0, 600);
            local start = v.start;
            local Attribute2 = object:GetAttribute("EmitDuration");
            local v721 = (typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (math.abs(Attribute2) >= (1 / 0) or not Attribute2))) and 0 or Attribute2;
            v.finish = start + math.clamp(v721, 0, 600);
            local Attribute3 = object:GetAttribute("EmitCount");
            local v722 = (typeof(Attribute3) ~= "number" or (Attribute3 ~= Attribute3 or (math.abs(Attribute3) >= (1 / 0) or not Attribute3))) and 1 or Attribute3;
            v.count = math.clamp(v722, 0, 10000);
            p695.tail = math.max(p695.tail, object.Lifetime.Max);
        else
            v.finish = p695.life;
        end;
    end;

    if p695.age < p695.life then
        p694:_render(p695, 0);
    end;
end;

function u1._softRefresh(p723, p724, p725) -- Line: 1614
    -- upvalues: LiveSource (copy), colorAtFlat (copy), flatten (copy)
    local data = p724.data;

    for i in p724.samples do
        if not LiveSource.Equal(data[i], p725[i]) then
            p724.samples[i] = nil;
        end;
    end;

    for i in p724.ranges do
        if not LiveSource.Equal(data[i], p725[i]) then
            p724.ranges[i] = nil;
        end;
    end;

    p724.data = p725;
    p724.linkMap = nil;

    if p724.template:IsA("BasePart") then
        p724.baseTransparency = p724.template.Transparency;
    end;

    if not p724.inheritedColor then
        local Color = p724.source.Color;
        local baseColor = p724.baseColor;
        local v726 = typeof(Color);

        if v726 == "Color3" then
            baseColor = Color;
        elseif v726 == "ColorSequence" then
            baseColor = colorAtFlat(flatten(Color), 0);
        end;

        p724.baseColor = baseColor;
    end;

    if p724.kind == "Lightning" then
        local smooth = p724.smooth;
        local segmentCount = p724.segmentCount;
        local authoredSegmentCount = p724.authoredSegmentCount;
        p723:_lightningValues(p724);
        p724.smooth = smooth;
        p724.segmentCount = segmentCount;
        p724.authoredSegmentCount = authoredSegmentCount;
    end;

    p723:_refreshStyle(p724);
end;

function u1._refreshLive(u727) -- Line: 1629
    -- upvalues: read (copy), geometry (copy), LiveSource (copy)
    if u727.time < u727.liveAt then
        return;
    end;

    u727.liveAt = u727.time + 0.03333333333333333;
    local v728 = {};

    for _, v in u727.jobs do
        v728[v.source] = true;
    end;

    for _, v in u727.active do
        v728[v.source] = true;
    end;

    for i, v in u727.live do
        if i.Parent and v728[i] then
            local EmitParent = i:FindFirstChild("EmitParent");
            v:Reference(EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil);
            local u729 = v:Consume();

            if u729 or v:ConsumeDriven() then
                local success, result = pcall(function() -- Line: 1641
                    -- upvalues: read (ref), i (copy), u729 (copy), u727 (copy), v (copy), geometry (ref), LiveSource (ref)
                    local v730 = read(i);

                    if not u729 then
                        for _, v2 in u727.jobs do
                            if v2.source == i then
                                v2.data = v730;
                            end;
                        end;

                        for _, v2 in u727.active do
                            if v2.source == i then
                                u727:_softRefresh(v2, v730);
                            end;
                        end;

                        v.lastData = v730;

                        return;
                    end;

                    local v731, v732 = geometry(i);

                    if v731 and (v.geometry and v731 ~= v.geometry) then
                        local lastData = v.lastData;
                        local v733 = false;

                        for _, v2 in { "SizeX", "SizeY", "SizeZ", "Scale", "ChunkScale" } do
                            if not LiveSource.Equal(lastData[v2], v730[v2]) then
                                v733 = true;
                                break;
                            end;
                        end;

                        if not v733 then
                            local geometry2 = v.geometry;
                            local v734 = v;
                            local sizeRatio = v734.sizeRatio;
                            local v735 = v731.X / math.max(0.001, geometry2.X);
                            local v736 = v731.Y / math.max(0.001, geometry2.Y);
                            local v737 = v731.Z / math.max(0.001, geometry2.Z);
                            v734.sizeRatio = sizeRatio * Vector3.new(v735, v736, v737);
                        end;
                    end;

                    v.geometry = v731;
                    v.template = v732;

                    for _, v2 in u727.jobs do
                        if v2.source == i then
                            local v738 = u727.time - (v2.lag or 0);
                            local Rate = v730.Rate;
                            local v739 = (typeof(Rate) ~= "number" or (Rate ~= Rate or (math.abs(Rate) >= (1 / 0) or not Rate))) and 10 or Rate;
                            local math_clamp_ret = math.clamp(v739, 0, 1000);

                            if not v2.started then
                                local created = v2.created;
                                local EmitDelay = v730.EmitDelay;
                                local v740 = (typeof(EmitDelay) ~= "number" or (EmitDelay ~= EmitDelay or (math.abs(EmitDelay) >= (1 / 0) or not EmitDelay))) and 0 or EmitDelay;
                                v2.start = created + math.clamp(v740, 0, 600);
                            end;

                            if math_clamp_ret == v2.rate then
                                if not v2.started then
                                    v2.next = v2.start + (math_clamp_ret > 0 and (1 / math_clamp_ret or (1 / 0)) or (1 / 0));
                                end;
                            else
                                local v741 = v2.rate > 0 and (math.clamp((v2.next - v738) * v2.rate, 0, 1) or 0) or 0;
                                v2.next = math_clamp_ret > 0 and (math.max(v2.start, v738) + v741 / math_clamp_ret or (1 / 0)) or (1 / 0);
                            end;

                            v2.data = v730;
                            v2.rate = math_clamp_ret;
                            local v742;

                            if v2.continuous then
                                v742 = math_clamp_ret > 0 and 1 or 0;
                            else
                                local EmitCount = v730.EmitCount;
                                local v743 = (typeof(EmitCount) ~= "number" or (EmitCount ~= EmitCount or (math.abs(EmitCount) >= (1 / 0) or not EmitCount))) and 1 or EmitCount;
                                v742 = math.clamp(v743, 0, 10000);
                            end;

                            v2.count = v742;
                            local start = v2.start;
                            local v744;

                            if v2.continuous then
                                v744 = (1 / 0);
                            else
                                local EmitDuration = v730.EmitDuration;
                                local v745 = (typeof(EmitDuration) ~= "number" or (EmitDuration ~= EmitDuration or (math.abs(EmitDuration) >= (1 / 0) or not EmitDuration))) and 0 or EmitDuration;
                                v744 = math.clamp(v745, 0, 600);
                            end;

                            v2.finish = start + v744;
                        end;
                    end;

                    local v746;

                    if v.AttributesOnly and (v:AttributesOnly() and v.lastData) then
                        local lastData = v.lastData;
                        v746 = {};

                        for i2, v2 in v730 do
                            if not LiveSource.Equal(lastData[i2], v2) then
                                v746[i2] = true;
                            end;
                        end;

                        for i2 in lastData do
                            if v730[i2] == nil then
                                v746[i2] = true;
                            end;
                        end;
                    else
                        v746 = nil;
                    end;

                    for _, v2 in u727.active do
                        if v2.source == i then
                            u727:_refreshRecord(v2, v730, v, v746);
                        end;
                    end;

                    v.lastData = v730;
                end);

                if not success then
                    u727:_warn("Live update: " .. tostring(result));
                end;
            end;
        else
            v:Destroy();
            u727.live[i] = nil;
        end;
    end;
end;

local u747 = {};
local u748 = {};

local function paceOf(p749, p750) -- Line: 1686
    -- upvalues: TimeScale (copy), u748 (copy), u747 (copy)
    local v751 = TimeScale.Member(p750);
    local v752;

    if v751 then
        v752 = u748;
    else
        v752 = u747;
    end;

    local v753 = v752[p749];

    if v753 == nil then
        v753 = TimeScale.Of(p749, v751);
        v752[p749] = v753;
    end;

    return v753;
end;

local u754 = {};

local function inside(p755) -- Line: 1698
    -- upvalues: u754 (copy)
    local v756 = u754[p755];

    if v756 == nil then
        v756 = p755:IsDescendantOf(game);
        u754[p755] = v756;
    end;

    return v756;
end;

local function gone(p757) -- Line: 1706
    -- upvalues: u754 (copy)
    local v758;

    if p757.rooted == true then
        local source = p757.source;
        local v759 = u754[source];

        if v759 == nil then
            v759 = source:IsDescendantOf(game);
            u754[source] = v759;
        end;

        if v759 then
            local v760 = p757.root or p757.source;
            v759 = u754[v760];

            if v759 == nil then
                v759 = v760:IsDescendantOf(game);
                u754[v760] = v759;
            end;
        end;

        v758 = not v759;
    else
        v758 = false;
    end;

    return v758;
end;

function u1._step(p761, p762) -- Line: 1710
    -- upvalues: u754 (copy), TimeScale (copy), u747 (copy), u748 (copy), burstCount (copy), sample (copy)
    if p761.destroyed then
        return;
    end;

    local v763 = (typeof(p762) ~= "number" or (p762 ~= p762 or (math.abs(p762) >= (1 / 0) or not p762))) and 0 or p762;
    local math_clamp_ret = math.clamp(v763, 0, 0.25);
    p761.time = p761.time + math_clamp_ret;
    table.clear(u754);
    p761.spawnBudget = (1 / 0);
    p761:_refreshLive();
    p761.spawnDeadline = os.clock() + 0.25;
    local v764 = TimeScale.Active();

    if v764 then
        table.clear(u747);
        table.clear(u748);
    end;

    for i = #p761.jobs, 1, -1 do
        local v765 = p761.jobs[i];
        local v766;

        if v764 then
            local v767 = v765.root or v765.source;
            local v768 = TimeScale.Member(v765.stamp);
            local v769;

            if v768 then
                v769 = u748;
            else
                v769 = u747;
            end;

            v766 = v769[v767];

            if v766 == nil then
                v766 = TimeScale.Of(v767, v768);
                v769[v767] = v766;
            end;
        else
            v766 = 1;
        end;

        if v766 ~= 1 then
            v765.lag = (v765.lag or 0) + (1 - v766) * math_clamp_ret;
        end;

        local v770 = p761.time - (v765.lag or 0);
        local v771;

        if v765.source.Parent and not (v765.context and v765.context.parent and (v765.context.parent.dead or v765.context.parent.age >= v765.context.parent.life)) then
            local v772;

            if v765.rooted == true then
                local source = v765.source;
                local v773 = u754[source];

                if v773 == nil then
                    v773 = source:IsDescendantOf(game);
                    u754[source] = v773;
                end;

                if v773 then
                    local v774 = v765.root or v765.source;
                    v773 = u754[v774];

                    if v773 == nil then
                        v773 = v774:IsDescendantOf(game);
                        u754[v774] = v773;
                    end;
                end;

                v772 = not v773;
            else
                v772 = false;
            end;

            if v772 then
                table.remove(p761.jobs, i);
                v771 = i;
            elseif v765.start <= v770 then
                local v775;

                if v765.started then
                    v771 = i;
                    v775 = 256;
                else
                    v765.started = true;
                    v765.pending = {
                        {
                            index = 1,
                            count = burstCount(v765, v765.count, p761.random)
                        }
                    };
                    v771 = i;
                    v775 = 256;
                end;

                while v765.rate > 0 and (v765.next < v765.finish and (v765.next <= v770 and (v775 > 0 and p761.spawnBudget > 0))) do
                    local v776 = burstCount(v765, 1, p761.random);
                    table.insert(v765.pending, {
                        index = 1,
                        count = v776
                    });
                    v765.next = v765.next + 1 / v765.rate;
                    v775 = v775 - 1;
                end;

                while p761.spawnBudget > 0 and #v765.pending > 0 do
                    local v777 = v765.pending[1];

                    if v777.index <= v777.count then
                        v777.index = v777.index + p761:_burst(v765, v777.count, v777.index);

                        if #p761.active >= p761.maxActive then
                            p761.dropped = p761.dropped + (v777.count - v777.index + 1);
                            v777.index = v777.count + 1;
                        end;
                    end;

                    if v777.index <= v777.count then
                        break;
                    end;

                    table.remove(v765.pending, 1);
                end;

                if v765.finish <= v770 and #v765.pending == 0 then
                    table.remove(p761.jobs, v771);
                end;
            else
                v771 = i;
            end;
        else
            table.remove(p761.jobs, i);
            v771 = i;
        end;
    end;

    for i = #p761.active, 1, -1 do
        local v778 = p761.active[i];
        local v779;

        if v764 and v778.kind ~= "CameraShake" then
            local v780 = v778.root or v778.source;
            local v781 = TimeScale.Member(v778.stamp);
            local v782;

            if v781 then
                v782 = u748;
            else
                v782 = u747;
            end;

            v779 = v782[v780];

            if v779 == nil then
                v779 = TimeScale.Of(v780, v781);
                v782[v780] = v779;
            end;
        else
            v779 = 1;
        end;

        local v783 = math_clamp_ret * v779;
        v778.pace = v779;
        v778.elapsed = v778.elapsed + v783;

        if v778.impactActions then
            p761:_impactStep(v778);
        end;

        local v784 = sample(v778, "Timescale", math.clamp(v778.age / v778.life, 0, 1), 1);
        local math_max_ret = math.max(0, v784);
        v778.age = v778.age + v783 * math_max_ret;
        local v785;

        if v778.holder.Parent and v778.source.Parent then
            local v786;

            if v778.rooted == true then
                local source = v778.source;
                local v787 = u754[source];

                if v787 == nil then
                    v787 = source:IsDescendantOf(game);
                    u754[source] = v787;
                end;

                if v787 then
                    local v788 = v778.root or v778.source;
                    v787 = u754[v788];

                    if v787 == nil then
                        v787 = v788:IsDescendantOf(game);
                        u754[v788] = v787;
                    end;
                end;

                v786 = not v787;
            else
                v786 = false;
            end;

            if v786 or (v778.age >= v778.life + v778.tail or v778.elapsed > 180) then
                p761:_remove(v778);
                table.remove(p761.active, i);
                v785 = i;
            elseif v778.age >= v778.life then
                local age = v778.age;
                local life = v778.life;
                local PartLife = v778.data.PartLife;
                local v789 = (typeof(PartLife) ~= "number" or (PartLife ~= PartLife or (math.abs(PartLife) >= (1 / 0) or not PartLife))) and 0 or PartLife;
                local v790 = age < life + math.max(0, v789);

                if v778.nativeEnded and (v790 or v778.hidden) then
                    v785 = i;
                else
                    v785 = i;

                    for _, descendant in v778.holder:GetDescendants() do
                        if descendant:IsA("BasePart") and not v790 then
                            descendant.Transparency = 1;
                        elseif not v778.nativeEnded and (descendant:IsA("ParticleEmitter") or (descendant:IsA("Light") or (descendant:IsA("Beam") or descendant:IsA("Trail")))) then
                            descendant.Enabled = false;
                        end;
                    end;

                    v778.nativeEnded = true;

                    if not v790 then
                        v778.holder.Transparency = 1;
                        v778.hidden = true;

                        if v778.kind == "Lightning" then
                            p761:_releaseSegments(v778);
                        end;
                    end;
                end;
            else
                local success, result = pcall(p761._render, p761, v778, v783 * math_max_ret);

                if success then
                    v785 = i;
                else
                    p761:_warn(result);
                    p761:_remove(v778);
                    table.remove(p761.active, i);
                    v785 = i;
                end;
            end;
        else
            p761:_remove(v778);
            table.remove(p761.active, i);
            v785 = i;
        end;
    end;
end;

function u1.Emit(p791, p792, p793) -- Line: 1790
    -- upvalues: collect (copy), read (copy), segmentEstimate (copy)
    assert(not p791.destroyed, "Particles renderer was destroyed");
    local v794 = collect(typeof(p792) == "Instance" and { p792 } or p792);

    if p793 then
        p793 = p793.continuous == true;
    end;

    local v795 = {};
    local v796 = 0;

    for _, v in v794 do
        local v797 = read(v);
        v795[v] = v797;
        local v798;

        if p793 then
            local Rate = v797.Rate;
            local v799 = (typeof(Rate) ~= "number" or (Rate ~= Rate or (math.abs(Rate) >= (1 / 0) or not Rate))) and 10 or Rate;
            local math_clamp_ret = math.clamp(v799, 0, 1000);
            local Lifetime = v797.Lifetime;
            local v800 = (typeof(Lifetime) ~= "number" or (Lifetime ~= Lifetime or (math.abs(Lifetime) >= (1 / 0) or not Lifetime))) and 1 or Lifetime;
            local math_clamp_ret2 = math.clamp(v800, 0.03, 120);
            local v801 = math_clamp_ret * math.min(math_clamp_ret2, 3);
            local math_max_ret = math.max(1, v801);
            v798 = math.min(160, math_max_ret);
        else
            v798 = nil;
        end;

        v796 = v796 + segmentEstimate(v, v797, v798);
    end;

    local v802;

    if v796 > 0 then
        local v803 = math.max(400, 1200 - p791.segments) / v796;
        v802 = math.clamp(v803, p793 and 0.18 or 0.25, 1) or 1;
    else
        v802 = 1;
    end;

    for _, v in v794 do
        local v804 = v;

        for i in p791.suppressed do
            if i == v804 or (i:IsDescendantOf(v804) or v804:IsDescendantOf(i)) then
                p791.suppressed[i] = nil;
            end;
        end;

        p791.roots[v804] = true;
        p791:_schedule(v804, p793, nil, v795[v804], v802);
    end;

    return #v794;
end;

function u1.DisableSources(p805, u806) -- Line: 1816
    local function matches(p807, p808) -- Line: 1817
        -- upvalues: u806 (copy)
        if u806[p807] or u806[p808] then
            return true;
        end;

        for i in u806 do
            if p807:IsDescendantOf(i) or p808:IsDescendantOf(i) then
                return true;
            end;
        end;

        return false;
    end;

    for i = #p805.jobs, 1, -1 do
        local v809 = p805.jobs[i];
        local v810;

        if matches(v809.source, v809.root) then
            table.remove(p805.jobs, i);
            v810 = i;
        else
            v810 = i;
        end;
    end;
end;

function u1.StopSources(p811, u812) -- Line: 1828
    for i in u812 do
        p811.suppressed[i] = true;
    end;

    local function v815(p813, p814) -- Line: 1830
        -- upvalues: u812 (copy)
        if u812[p813] or u812[p814] then
            return true;
        end;

        for i in u812 do
            if p813:IsDescendantOf(i) or p814:IsDescendantOf(i) then
                return true;
            end;
        end;

        return false;
    end;

    for i = #p811.jobs, 1, -1 do
        local v816 = p811.jobs[i];
        local v817;

        if v815(v816.source, v816.root) then
            table.remove(p811.jobs, i);
            v817 = i;
        else
            v817 = i;
        end;
    end;

    for i = #p811.active, 1, -1 do
        local v818 = p811.active[i];
        local v819;

        if v815(v818.source, v818.root) then
            p811:_remove(v818);
            table.remove(p811.active, i);
            v819 = i;
        else
            v819 = i;
        end;
    end;

    for i, v in p811.impacts do
        if v815(v, v) then
            i:Destroy();
            p811.impacts[i] = nil;
        end;
    end;

    for i, v in p811.live do
        if v815(i, i) then
            v:Destroy();
            p811.live[i] = nil;
        end;
    end;

    p811:_camera();
end;

function u1.Stats(p820) -- Line: 1847
    return #p820.active, #p820.jobs;
end;

function u1.Stop(p821) -- Line: 1849
    table.clear(p821.jobs);

    for _, v in p821.active do
        p821:_remove(v);
    end;

    table.clear(p821.active);
    p821:_camera();

    if p821.folder then
        p821.folder:Destroy();
        p821.folder = nil;
    end;

    table.clear(p821.impacts);
    table.clear(p821.roots);
    table.clear(p821.suppressed);

    for _, v in p821.live do
        v:Destroy();
    end;

    table.clear(p821.live);
end;

function u1.Destroy(p822) -- Line: 1862
    -- upvalues: CameraMotion (copy)
    if p822.destroyed then
        return;
    end;

    p822:Stop();
    p822.destroyed = true;
    p822.connection:Disconnect();
    CameraMotion.Remove(p822);
end;

return u1;