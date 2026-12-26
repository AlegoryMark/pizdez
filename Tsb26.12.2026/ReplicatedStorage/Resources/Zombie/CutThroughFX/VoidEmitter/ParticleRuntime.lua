-- ModuleScript: ParticleRuntime
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/ParticleRuntime

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local LiveSource = require(script.Parent.Runtime.LiveSource);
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

local function flatten(p3) -- Line: 16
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

local function byGraphName(p10, p11) -- Line: 40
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

local function finite(p13, p14) -- Line: 42
    if typeof(p13) == "number" and (p13 == p13 and (math.abs(p13) < (1 / 0) and p13)) then
        p14 = p13;
    end;

    return p14;
end;

local function bounded(p15, p16, p17, p18) -- Line: 45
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

function u1.HighlightWarning(p84, p85) -- Line: 153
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

function u1.Binding(p98, p99) -- Line: 177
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

local function sample(p107, p108, p109, p110) -- Line: 212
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

local function colorAtFlat(p125, p126) -- Line: 264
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

local function colorAt(p130, p131, p132) -- Line: 277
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

local function safePart(p134) -- Line: 284
    p134.Anchored = true;
    p134.CanCollide = false;
    p134.CanTouch = false;
    p134.CanQuery = false;
    p134.CastShadow = false;
    p134.Archivable = false;
    p134.Locked = true;
end;

local function collect(p135) -- Line: 290
    -- upvalues: u1 (copy)
    local u136 = {};
    local u137 = {};

    local function visit(p138) -- Line: 292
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

local function spanNumber(p139, p140, p141) -- Line: 305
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

local function segmentEstimate(p145, p146, p147, p148) -- Line: 316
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

function u1.Prewarm(p156) -- Line: 331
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

function u1.new(p160) -- Line: 345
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
    u163.connection = RunService.Heartbeat:Connect(function(p164) -- Line: 350
        -- upvalues: Rest (ref), u163 (copy)
        local v165 = Rest.Step(u163, p164);

        if v165 then
            u163:_step(v165);
        end;
    end);
    u163.live = {};
    u163.liveAt = 0;
    CameraMotion.Add(u163, function(p166) -- Line: 357
        -- upvalues: u163 (copy)
        return u163:_cameraOffset(p166);
    end);

    return u163;
end;

function u1._folder(p167) -- Line: 361
    if not (p167.folder and p167.folder.Parent) then
        p167.folder = Instance.new("Folder");
        local folder = p167.folder;
        p167.folder.Name = "VoidEmitter_ParticlePreview";
        folder.Archivable = false;
        p167.folder.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
    end;

    return p167.folder;
end;

function u1._warn(p168, p169) -- Line: 370
    local v170 = tostring(p169);

    if not p168.warnings[v170] then
        p168.warnings[v170] = true;
        warn("VoidEmitter particles: " .. v170);
    end;
end;

function u1._parameters(p171, p172) -- Line: 375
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

    for _, child in (workspace:FindFirstChild("Thrown") or workspace.Terrain):GetChildren() do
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

function u1._raycast(p176, p177, p178, p179) -- Line: 400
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

function u1._seek(p185, p186, p187, p188) -- Line: 421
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

function u1._aim(p204, p205, p206, p207) -- Line: 457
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

function u1._cloneTemplate(p210, p211, p212) -- Line: 466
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

function u1._native(p219, p220) -- Line: 503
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

local function curveAt(p226, p227, p228) -- Line: 521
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

local function pick(p231, p232, p233, p234, p235) -- Line: 535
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

function u1._circleHit(p236, p237, p238) -- Line: 540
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

function u1._drawCircle(p251, p252, p253, p254) -- Line: 559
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

function u1._impact(p261, p262, p263) -- Line: 585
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

                run = function() -- Line: 611, Name: run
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

                    run = function() -- Line: 616, Name: run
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

function u1._impactStep(p272, p273) -- Line: 632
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

function u1._nested(u278, u279, u280) -- Line: 677
    -- upvalues: u1 (copy), frame (copy)
    if u279.depth >= u278.maxDepth then
        return;
    end;

    local function u282(p281) -- Line: 679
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

local function sourceFrame(p283) -- Line: 691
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

function u1._pose(p285, p286) -- Line: 704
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

function u1._baseRecord(p308, p309, p310, p311) -- Line: 734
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

function u1._segment(p317, p318) -- Line: 749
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

local function eachSegmentPart(p322, p323) -- Line: 759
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

local function joinStyle(p329, p330) -- Line: 778
    -- upvalues: u327 (copy), LiveSource (copy), u328 (ref)
    local v331 = u327[p330];

    if v331 and v331.model.Parent then
        LiveSource.Copy(p330, v331.highlight);
    else
        if not (u328 and u328.Parent) then
            u328 = Instance.new("Folder");
            u328.Name = "VoidEmitter_LightningPreview";
            u328.Archivable = false;
            u328.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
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

local function releaseStyle(p333) -- Line: 801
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

local function leaveStyle(p334) -- Line: 809
    -- upvalues: releaseStyle (copy)
    local styleShare = p334.styleShare;

    if not styleShare then
        return;
    end;

    p334.styleShare = nil;
    p334.container = nil;
    releaseStyle(styleShare);
end;

function u1._releaseSegments(p335, p336) -- Line: 816
    -- upvalues: eachSegmentPart (copy), PartCache (copy)
    if not p336.segments then
        return;
    end;

    local u337 = {};
    eachSegmentPart(p336, function(p338) -- Line: 819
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

function u1._lightningValues(p339, p340) -- Line: 827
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

local function strikeOffsets(p354, p355) -- Line: 852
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

    local function split(p357, p358, p359, p360) -- Line: 861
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

function u1._lightning(p366, p367) -- Line: 884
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

function u1._spawn(p386, p387, p388, p389) -- Line: 919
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

            if v390.params.FilterType == Enum.RaycastFilterType.Exclude then
                v390.params:AddToFilter(workspace:FindFirstChild("Live") or p386:_folder());
            end;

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

local function burstCount(p408, p409, p410) -- Line: 989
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

function u1._burst(p412, p413, p414, p415) -- Line: 998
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

function u1._schedule(p417, p418, p419, p420, p421, p422) -- Line: 1021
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

local function hideSegment(p434, p435) -- Line: 1038
    -- upvalues: PartCache (copy)
    PartCache.SetTransparency(p434, 1);

    if p435 then
        PartCache.SetTransparency(p435, 1);
    end;
end;

local function segment(p436, p437, p438, p439, p440, p441, p442, p443) -- Line: 1043
    -- upvalues: PartCache (copy)
    local Magnitude = (p440 - p439).Magnitude;

    if Magnitude < 0.0001 or p441 <= 0.0001 then
        PartCache.SetTransparency(p437, 1);

        if p438 then
            PartCache.SetTransparency(p438, 1);
        end;

        return;
    end;

    if p438 then
        local v444 = (p440 - p439) / Magnitude;
        local v445 = math.abs(v444.Y) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0);
        local v446 = v445 - v444 * v444:Dot(v445);
        local v447 = v446.Magnitude > 0.0001 and v446.Unit or Vector3.new(0, 1, 0);
        local SetSize = PartCache.SetSize;
        local math_max_ret = math.max(Magnitude, 0.001);
        local math_max_ret2 = math.max(p441, 0.001);
        local math_max_ret3 = math.max(p441, 0.001);
        SetSize(p437, (Vector3.new(math_max_ret, math_max_ret2, math_max_ret3)));
        p436:Place(p437, CFrame.fromMatrix((p439 + p440) / 2, v444, v447, v444:Cross(v447)));
        PartCache.SetSize(p438, (Vector3.new(p441, p441, p441)));
        p436:Place(p438, CFrame.new(p439));
        PartCache.SetColor(p438, p442);
        PartCache.SetTransparency(p438, p443);
    else
        local SetSize = PartCache.SetSize;
        local math_max_ret = math.max(p441, 0.001);
        local math_max_ret2 = math.max(p441, 0.001);
        local math_max_ret3 = math.max(Magnitude, 0.001);
        SetSize(p437, (Vector3.new(math_max_ret, math_max_ret2, math_max_ret3)));
        p436:Place(p437, CFrame.lookAt((p439 + p440) / 2, p440));
    end;

    PartCache.SetColor(p437, p442);
    PartCache.SetTransparency(p437, p443);
end;

function u1._drawLightning(p448, u449, u450, p451, u452, u453, p454) -- Line: 1064
    -- upvalues: PartCache (copy), sample (copy), flatten (copy), strikeOffsets (copy), colorAtFlat (copy), segment (copy)
    if p448.segments >= 512 and (u449.nextDrawAt and p448.time < u449.nextDrawAt) then
        return;
    end;

    u449.nextDrawAt = p448.time + (p448.segments >= 512 and 0.03333333333333333 or 0);
    local u455 = u449.mover or PartCache.Mover();
    u449.mover = u455;
    local data = u449.data;
    local v456 = u449.origin.Rotation * u449.initialRotation;
    local direction = u449.direction;
    local target = u449.target;
    local Attachment1 = u449.source:FindFirstChild("Attachment1");
    local v457 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;

    if v457 and v457:IsA("Attachment") then
        target = v457.WorldPosition;
        u449.target = target;
        u449.hitResult = nil;
    elseif data.TargetMode == "Seek" then
        if data.SeekRetarget and u449.age >= u449.nextSeek then
            local v458, v459, v460 = p448:_seek(u449, u450, direction);
            u449.desiredTarget = v458;
            u449.hitInstance = v459;
            u449.hitResult = v460;
            u449.nextSeek = u449.age + 0.15;
        end;

        local v461 = u449.desiredTarget or u449.target;
        local v462 = sample(u449, "RetargetSpeed", p451, 0);
        local math_max_ret = math.max(0, v462);
        local v463 = v461 - target;

        if math_max_ret <= 0 or v463.Magnitude <= math.max(0.0001, math_max_ret * p454) then
            target = v461;
        elseif p454 > 0 then
            target = target + v463.Unit * math_max_ret * p454;
        end;

        u449.target = target;
    elseif data.Raycast == true then
        if not (u449.hitResult or u449.aimAt and u449.age < u449.aimAt) then
            local v464, v465, v466 = p448:_aim(u449, u450, direction);
            u449.target = v464;
            u449.hitInstance = v465;
            u449.hitResult = v466;
            u449.aimAt = u449.age + 0.05;
        end;

        target = u449.target;
    else
        target = u450 + direction * u449.length;
    end;

    local u467 = target - u450;
    local Magnitude = u467.Magnitude;
    local v468 = u467.Magnitude > 0.0001 and (u467.Unit or (direction or Vector3.new(0, 1, 0))) or (direction or Vector3.new(0, 1, 0));
    local v469 = v468:Cross(math.abs(v468.Y) > 0.95 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0));
    local u470 = v469.Magnitude > 0.0001 and v469.Unit or Vector3.new(1, 0, 0);
    local v471 = u470:Cross(v468);
    local u472 = v471.Magnitude > 0.0001 and v471.Unit or Vector3.new(0, 1, 0);
    local v473 = sample(u449, "GrowthSpeed", p451, 0);
    local math_max_ret = math.max(0, v473);
    local v474;

    if math_max_ret > 0 then
        local v475 = u449.age * math_max_ret / math.max(Magnitude, 0.001);
        v474 = math.clamp(v475, 0, 1) or 1;
    else
        v474 = 1;
    end;

    local animationSpeed = u449.animationSpeed;
    local u476 = animationSpeed > 0 and (math.floor(u449.age * animationSpeed) or 0) or 0;
    local smooth = u449.smooth;

    if smooth then
        u476 = u449.age * animationSpeed;
    end;

    local u477 = (data.ShapeMode == "JitterScroll" or smooth) and (u449.age * u449.scroll or 0) or 0;
    local v478;

    if data.PulseSpeed == nil then
        v478 = nil;
    else
        local v479 = sample(u449, "PulseSpeed", p451, 0);
        v478 = math.max(0, v479) or nil;
    end;

    local u480 = v478 and (v478 > 0 and (u449.age * v478 or 1) or 1) or nil;

    if u480 then
        local math_clamp_ret = math.clamp(u480, 0, 1);
        v474 = math.min(v474, math_clamp_ret);
    end;

    local u481;

    if u480 then
        local v482 = sample(u449, "PulseLength", p451, 1000000);
        u481 = u480 - math.max(0, v482) / math.max(Magnitude, 0.001) or nil;
    else
        u481 = nil;
    end;

    local v483 = sample(u449, "FadeLength", p451, 0.2);
    local math_max_ret2 = math.max(0.001, v483);
    local u484 = sample(u449, "MinTransparency", p451, 0);
    local u485 = sample(u449, "MaxTransparency", p451, 1);
    local u486 = sample(u449, "ContractFrom", p451, 2);
    local u487;

    if data.ColorOffsetSpeed then
        u487 = sample(u449, "ColorOffsetSpeed", p451, 0) or nil;
    else
        u487 = nil;
    end;

    local u488;

    if u487 and typeof(data.Color) == "ColorSequence" then
        u488 = flatten(data.Color) or nil;
    else
        u488 = nil;
    end;

    local v489 = sample(u449, "Brightness", p451, 1);
    local math_max_ret3 = math.max(0, v489);
    local v490 = sample(u449, "MinThicknessMultiplier", p451, 1);
    local math_max_ret4 = math.max(0, v490);
    local v491 = sample(u449, "MaxThicknessMultiplier", p451, 1);
    local math_max_ret5 = math.max(math_max_ret4, v491);
    local u492 = sample(u449, "CurveSize0", p451, 0);
    local u493 = sample(u449, "CurveSize1", p451, 0);
    local u494 = u450 + u449.origin.RightVector * u492;
    local v495;

    if v457 and v457:IsA("Attachment") then
        v495 = v457.WorldCFrame.RightVector or u470;
    else
        v495 = u470;
    end;

    local u496 = target - v495 * u493;

    local function baseline(p497) -- Line: 1124
        -- upvalues: u492 (copy), u493 (copy), u450 (copy), u467 (copy), u494 (copy), u496 (copy), target (ref)
        if u492 == 0 and u493 == 0 then
            return u450 + u467 * p497;
        end;

        local v498 = 1 - p497;

        return u450 * v498 ^ 3 + u494 * (3 * v498 ^ 2 * p497) + u496 * (3 * v498 * p497 ^ 2) + target * p497 ^ 3;
    end;

    local u499 = u476 * 0.37;
    local u500 = u476 * 0.17;
    local u501 = u476 * 0.21;
    local seed = u449.seed;
    local u502 = u449.seed + 71;
    local u503 = u449.seed + 37;
    local u504 = u449.seed + 91;
    local math_min_ret = math.min(u449.amplitude * Magnitude, Magnitude / u449.authoredSegmentCount * 4);
    local u505 = data.DisplacementMode == "Local" and (v456.UpVector or Vector3.new(0, 1, 0)) or Vector3.new(0, 1, 0);
    local sag = u449.sag;
    local sagShape = u449.sagShape;
    local u506 = sag ~= 0;
    local octaveFrequency = u449.octaveFrequency;
    local octaveWeight = u449.octaveWeight;
    local u507;

    if u492 == 0 then
        u507 = u493 == 0;
    else
        u507 = false;
    end;

    local u508 = math_max_ret4 == math_max_ret5;
    local u509 = u449.frequency * 3;
    local u510;

    if data.ShapeMode == "Strike" then
        u510 = strikeOffsets(u449, u476) or nil;
    else
        u510 = nil;
    end;

    local segmentCount = u449.segmentCount;
    local math_clamp_ret = math.clamp(Magnitude / 25, 0.4, 3);

    local function point(p511) -- Line: 1143
        -- upvalues: u510 (copy), segmentCount (copy), math_clamp_ret (copy), u507 (copy), u450 (copy), u467 (copy), u492 (copy), u493 (copy), u494 (copy), u496 (copy), target (ref), u470 (copy), u472 (copy), u506 (copy), u505 (copy), sagShape (copy), sag (copy), Magnitude (copy), math_min_ret (copy), octaveFrequency (copy), u477 (copy), u499 (copy), seed (copy), octaveWeight (copy), u502 (copy), u449 (copy), u500 (copy), u503 (copy)
        if u510 then
            local v512 = math.clamp(p511, 0, 1) * segmentCount;
            local math_floor_ret = math.floor(v512);
            local v513 = v512 - math_floor_ret;

            if segmentCount <= math_floor_ret then
                math_floor_ret = segmentCount - 1;
                v513 = 1;
            end;

            local v514 = u510[math_floor_ret + 1]:Lerp(u510[math_floor_ret + 2], v513) * math_clamp_ret;
            local v515 = u507 and u450 + u467 * p511;

            if not v515 then
                if u492 == 0 and u493 == 0 then
                    v515 = u450 + u467 * p511;
                else
                    local v516 = 1 - p511;
                    v515 = u450 * v516 ^ 3 + u494 * (3 * v516 ^ 2 * p511) + u496 * (3 * v516 * p511 ^ 2) + target * p511 ^ 3;
                end;
            end;

            local v517 = v515 + u470 * v514.X + u472 * v514.Y;

            if u506 then
                return v517 + u505 * (math.max(0, 4 * p511 * (1 - p511)) ^ sagShape * sag * Magnitude);
            end;

            return v517;
        end;

        local math_sin_ret = math.sin(3.141592653589793 * p511);
        local v518 = math_min_ret;
        local v519 = math.noise(p511 * octaveFrequency[1] - u477, u499, seed) * octaveWeight[1] + math.noise(p511 * octaveFrequency[2] - u477, u499, seed) * octaveWeight[2] + math.noise(p511 * octaveFrequency[3] - u477, u499, seed) * octaveWeight[3];
        local v520 = math.noise(p511 * octaveFrequency[1] - u477, u499, u502) * octaveWeight[1] + math.noise(p511 * octaveFrequency[2] - u477, u499, u502) * octaveWeight[2] + math.noise(p511 * octaveFrequency[3] - u477, u499, u502) * octaveWeight[3];

        if u449.maxRadius then
            local minRadius = u449.minRadius;
            local v521 = u449.maxRadius - u449.minRadius;
            local v522 = (math.noise(p511 * u449.frequency, u500, u503) + 1) * 0.5;
            local v523 = minRadius + v521 * math.clamp(v522, 0, 1);
            local math_sqrt_ret = math.sqrt(v519 * v519 + v520 * v520);
            v518 = v523 / math.max(0.001, math_sqrt_ret);
        end;

        local v524 = u507 and u450 + u467 * p511;

        if not v524 then
            if u492 == 0 and u493 == 0 then
                v524 = u450 + u467 * p511;
            else
                local v525 = 1 - p511;
                v524 = u450 * v525 ^ 3 + u494 * (3 * v525 ^ 2 * p511) + u496 * (3 * v525 * p511 ^ 2) + target * p511 ^ 3;
            end;
        end;

        local v526 = v524 + (u470 * v519 + u472 * v520) * v518 * math_sin_ret;

        if u506 then
            return v526 + u505 * (math.max(0, 4 * p511 * (1 - p511)) ^ sagShape * sag * Magnitude);
        end;

        return v526;
    end;

    local v527 = sample(u449, "Thickness", p451, 0.3);
    local math_max_ret6 = math.max(0, v527);

    local function draw(p528, p529, p530, p531, p532, p533) -- Line: 1172
        -- upvalues: u508 (copy), math_max_ret4 (copy), math_max_ret5 (copy), u509 (copy), u501 (copy), u504 (copy), u453 (copy), u480 (copy), math_max_ret2 (copy), u481 (copy), u485 (copy), u484 (copy), u486 (copy), u452 (copy), u488 (copy), colorAtFlat (ref), u449 (copy), u487 (copy), math_max_ret3 (copy), segment (ref), u455 (copy)
        local v534 = u508 and math_max_ret4;

        if not v534 then
            local v535 = (math.noise(p532 * u509, u501, u504) + 1) * 0.5;
            v534 = math_max_ret4 + (math_max_ret5 - math_max_ret4) * math.clamp(v535, 0, 1);
        end;

        local v536 = u453;

        if u480 then
            local math_clamp_ret2 = math.clamp((u480 - p532) / math_max_ret2, 0, 1);
            local math_clamp_ret3 = math.clamp((p532 - u481) / math_max_ret2, 0, 1);
            local v537 = u485 + (u484 - u485) * math.min(math_clamp_ret2, math_clamp_ret3);
            v536 = math.max(u453, v537);
        end;

        if u486 <= 1 and u486 < v536 then
            local v538 = (v536 - u486) / math.max(0.001, 1 - u486);
            local v539 = math.clamp(v538, 0, 1) * 0.8;
            local v540 = (p530 + p531) * 0.5;
            p530 = p530:Lerp(v540, v539);
            p531 = p531:Lerp(v540, v539);
        end;

        local v541 = u452;
        local v542;

        if u488 then
            v542 = colorAtFlat(u488, (p532 - u449.age * u487) % 1);
            v541 = Color3.new(math.clamp(v542.R * math_max_ret3, 0, 1), math.clamp(v542.G * math_max_ret3, 0, 1), (math.clamp(v542.B * math_max_ret3, 0, 1)));
        else
            v542 = nil;
        end;

        segment(u455, p528, p529, p530, p531, p533 * v534, v541, v536);

        return v542;
    end;

    local v543 = point(0);
    local joints = u449.joints;
    local v544 = nil;
    local v545 = nil;

    for i, v in u449.segments do
        local v546 = joints[i];
        local v547 = (i - 1) / u449.segmentCount;
        local v548 = i / u449.segmentCount;

        if v474 <= v547 then
            PartCache.SetTransparency(v, 1);

            if v546 then
                PartCache.SetTransparency(v546, 1);
            end;
        else
            local math_min_ret2 = math.min(v548, v474);
            local v549 = point(math_min_ret2);
            v544 = draw(v, v546, v543, v549, (v547 + math_min_ret2) * 0.5, math_max_ret6);
            v545 = math_min_ret2 == v474 and v549 and v549 or nil;
            v543 = v549;
        end;
    end;

    for _, v in u449.forks do
        local u550 = point(v.start);
        local v551 = u470 * math.cos(v.angle) + u472 * math.sin(v.angle);
        local v552 = v468 * (u510 and 1.1 or 0.35) + v551;
        local u553 = (v552.Magnitude > 0.0001 and v552.Unit or Vector3.new(0, 1, 0)) * Magnitude * v.length;

        local function forkPoint(p554) -- Line: 1211
            -- upvalues: u510 (copy), Magnitude (copy), v (copy), u476 (ref), u449 (copy), u550 (copy), u553 (copy), u470 (copy), u472 (copy)
            if not u510 then
                local v555 = math.noise(p554 * 7, u476, u449.seed + v.angle) * Magnitude * 0.12 * math.sin(3.141592653589793 * p554);

                return u550 + u553 * p554 + u472 * v555;
            end;

            local v556 = Magnitude * v.length * 0.3 * math.sin(3.141592653589793 * p554);
            local v557 = math.noise(p554 * 9, u476, u449.seed + v.angle) * v556;
            local v558 = math.noise(p554 * 9, u476, u449.seed + v.angle + 17) * v556;

            return u550 + u553 * p554 + u470 * v557 + u472 * v558;
        end;

        local v559 = forkPoint(0);
        local v560 = v;

        for i, v2 in v.parts do
            local v561 = v560.joints[i];
            local v562 = (i - 1) / #v560.parts;
            local v563 = i / #v560.parts;

            if v474 <= v560.start then
                PartCache.SetTransparency(v2, 1);

                if v561 then
                    PartCache.SetTransparency(v561, 1);
                end;
            else
                local v564 = math_max_ret6 * 0.5 ^ v560.level * (1 - v562);
                local v565 = forkPoint(v563);
                draw(v2, v561, v559, v565, v560.start + v563 * v560.length, v564);
                v559 = v565;
            end;
        end;
    end;

    if u449.hitResult and (v474 >= 0.999 and (target - u449.hitResult.Position).Magnitude < 0.5) then
        p448:_impact(u449, u449.hitResult);
    end;

    if u449.circleHit then
        p448:_drawCircle(u449, u455, v544 or (u449.unlitColor or u452));
    end;

    u455:Flush();
    u449.holder.CFrame = CFrame.new(v545 or point(v474));
end;

local function sequenceNumberFlat(p566, p567) -- Line: 1241
    local times = p566.times;
    local values = p566.values;
    local count = p566.count;

    for i = 2, count do
        local v568 = times[i];

        if p567 <= v568 then
            local v569 = times[i - 1];
            local v570 = values[i - 1];

            return v570 + (values[i] - v570) * ((p567 - v569) / math.max(0.00001, v568 - v569));
        end;

        local _ = i;
    end;

    return values[count];
end;

local function sequenceNumber(p571, p572) -- Line: 1254
    -- upvalues: sequenceNumberFlat (copy), flatten (copy)
    return sequenceNumberFlat(flatten(p571), p572);
end;

function u1._beamGraphs(p573, p574, p575) -- Line: 1258
    -- upvalues: u8 (copy), u9 (copy), byGraphName (copy), flatten (copy), sequenceNumberFlat (copy), colorAtFlat (copy)
    local GraphBlender = p574.data.GraphBlender;

    if not (GraphBlender and GraphBlender.Parent) then
        return;
    end;

    local TotalKeyFrames = p574.data.TotalKeyFrames;
    local v576 = (typeof(TotalKeyFrames) ~= "number" or (TotalKeyFrames ~= TotalKeyFrames or (math.abs(TotalKeyFrames) >= (1 / 0) or not TotalKeyFrames))) and 100 or TotalKeyFrames;
    local v577 = p575 * math.max(1, v576);
    local math_floor_ret = math.floor(v577);

    if p574.graphStep == math_floor_ret then
        return;
    end;

    p574.graphStep = math_floor_ret;

    for _, v in u8 do
        local v578 = GraphBlender:FindFirstChild(u9[v]);

        if v578 then
            local Children = v578:GetChildren();
            table.sort(Children, byGraphName);
            local v579 = Children[1];
            local v580 = v;
            local v581 = 0;

            for _, v2 in Children do
                local DurationOfBlend = v2:FindFirstChild("DurationOfBlend");
                local v582;

                if DurationOfBlend then
                    local Value = DurationOfBlend.Value;
                    v582 = p574.life;

                    if typeof(Value) == "number" and (Value == Value and (math.abs(Value) < (1 / 0) and Value)) then
                        v582 = Value;
                    end;

                    if not v582 then
                        v582 = p574.life;
                    end;
                else
                    v582 = p574.life;
                end;

                if p574.age <= v581 + math.max(0.001, v582) then
                    v579 = v2;
                    break;
                end;

                v581 = v581 + math.max(0.001, v582);
                v579 = v2;
            end;

            local v583;

            if v579 then
                v583 = v579:FindFirstChild(v580);
            else
                v583 = v579;
            end;

            if v579 then
                v579 = v579:FindFirstChild("BlendSpeed");
            end;

            if v583 and v579 then
                local v584 = p574.visual[v580];
                local v585 = flatten(v583[v580]);
                local v586 = flatten(v584);
                local v587 = sequenceNumberFlat(flatten(v579.Transparency), p575);
                local math_clamp_ret = math.clamp(v587, 0, 1);
                local v588 = {};
                local v589 = {};

                for _, v2 in { v585, v586 } do
                    local times = v2.times;

                    for i = 1, v2.count do
                        local v590 = times[i];
                        local v591;

                        if v588[v590] then
                            v591 = i;
                        else
                            v588[v590] = true;
                            table.insert(v589, v590);
                            v591 = i;
                        end;
                    end;
                end;

                table.sort(v589);

                if #v589 > 20 then
                    v589 = {};
                    table.insert(v589, 0);
                    table.insert(v589, 0.05263157894736842);
                    table.insert(v589, 0.10526315789473684);
                    table.insert(v589, 0.15789473684210525);
                    table.insert(v589, 0.21052631578947367);
                    table.insert(v589, 0.2631578947368421);
                    table.insert(v589, 0.3157894736842105);
                    table.insert(v589, 0.3684210526315789);
                    table.insert(v589, 0.42105263157894735);
                    table.insert(v589, 0.47368421052631576);
                    table.insert(v589, 0.5263157894736842);
                    table.insert(v589, 0.5789473684210527);
                    table.insert(v589, 0.631578947368421);
                    table.insert(v589, 0.6842105263157895);
                    table.insert(v589, 0.7368421052631579);
                    table.insert(v589, 0.7894736842105263);
                    table.insert(v589, 0.8421052631578947);
                    table.insert(v589, 0.8947368421052632);
                    table.insert(v589, 0.9473684210526315);
                    table.insert(v589, 1);
                end;

                local v592 = {};

                for _, v2 in v589 do
                    if v580 == "Color" then
                        local ColorSequenceKeypoint_new = ColorSequenceKeypoint.new;
                        local v593 = colorAtFlat(v586, v2);
                        local v594 = colorAtFlat(v585, v2);
                        table.insert(v592, ColorSequenceKeypoint_new(v2, v593:Lerp(v594, math_clamp_ret)));
                    else
                        local NumberSequenceKeypoint_new = NumberSequenceKeypoint.new;
                        local v595 = sequenceNumberFlat(v586, v2) * (1 - math_clamp_ret) + sequenceNumberFlat(v585, v2) * math_clamp_ret;
                        local math_clamp_ret2 = math.clamp(v595, 0, 1);
                        table.insert(v592, NumberSequenceKeypoint_new(v2, math_clamp_ret2));
                    end;
                end;

                p574.visual[v580] = v580 == "Color" and ColorSequence.new(v592) or NumberSequence.new(v592);
            end;
        end;
    end;
end;

function u1._render(p596, p597, p598) -- Line: 1303
    -- upvalues: colorAtFlat (copy), flatten (copy), sample (copy), frame (copy), u12 (copy), Surface (copy)
    local data = p597.data;
    local math_clamp_ret = math.clamp(p597.age / p597.life, 0, 1);
    local v599 = p597.inheritedColor and p597.baseColor;

    if not v599 then
        local Color = data.Color;
        v599 = p597.baseColor;
        local v600 = typeof(Color);

        if v600 == "Color3" then
            v599 = Color;
        elseif v600 == "ColorSequence" then
            v599 = colorAtFlat(flatten(Color), math_clamp_ret);
        end;
    end;

    p597.unlitColor = v599;
    local v601 = sample(p597, "Transparency", math_clamp_ret, p597.kind == "Part" and (p597.baseTransparency or 0) or 0);
    local v602 = sample(p597, "Brightness", math_clamp_ret, 1);
    local math_max_ret = math.max(0, v602);
    local Color3_new_ret = Color3.new(math.clamp(v599.R * math_max_ret, 0, 1), math.clamp(v599.G * math_max_ret, 0, 1), (math.clamp(v599.B * math_max_ret, 0, 1)));
    local origin = p597.origin;

    if p597.context and (p597.context.parent and not p597.context.parent.dead) then
        origin = p597.context.parent.holder.CFrame * p597.context.relative;
    elseif p597.kind == "Lightning" then
        local Attachment0 = p597.source:FindFirstChild("Attachment0");
        local v603 = Attachment0 and (Attachment0:IsA("ObjectValue") and Attachment0.Value) or nil;

        if v603 and v603:IsA("Attachment") then
            origin = v603.WorldCFrame;
        elseif data.DirMode == "Follow" or data.LockedToPart then
            origin = frame(p597.source) or origin;
        end;
    elseif data.DirMode == "Follow" or data.LockedToPart then
        origin = frame(p597.source) or origin;
    end;

    if p597.kind == "Lightning" then
        p597.origin = origin;
    end;

    if p597.kind == "Rock" then
        local v604 = sample(p597, "Gravity", math_clamp_ret, 196.2);
        local math_max_ret2 = math.max(0, v604);
        local v605 = p597.velocity * p598 - Vector3.new(0, 1, 0) * (math_max_ret2 * 0.5 * p598 * p598);
        local v606 = origin.Position + p597.position + p597.offset;
        local v607;

        if v605.Magnitude > 0.0001 then
            v607 = workspace:Raycast(v606, v605, p597.params) or nil;
        else
            v607 = nil;
        end;

        p597.velocity = p597.velocity - Vector3.new(0, 1, 0) * math_max_ret2 * p598;

        if v607 then
            p597.offset = v607.Position + v607.Normal * p597.baseSize.Y * 0.5 - origin.Position - p597.position;
            local v608 = p597.velocity:Dot(v607.Normal);

            if v608 < 0 then
                p597.velocity = p597.velocity - (1 + p597.bounce) * v608 * v607.Normal;
            end;

            local velocity = p597.velocity;
            local Friction = data.Friction;
            local v609 = (typeof(Friction) ~= "number" or (Friction ~= Friction or (math.abs(Friction) >= (1 / 0) or not Friction))) and 0.4 or Friction;
            p597.velocity = velocity * (1 - math.clamp(v609, 0, 1));
            local Magnitude = p597.velocity.Magnitude;
            local SettleSpeed = data.SettleSpeed;
            local v610 = (typeof(SettleSpeed) ~= "number" or (SettleSpeed ~= SettleSpeed or (math.abs(SettleSpeed) >= (1 / 0) or not SettleSpeed))) and 3 or SettleSpeed;

            if Magnitude < math.max(0, v610) then
                p597.velocity = Vector3.new(0, 0, 0);
                p597.settled = true;
            end;
        elseif not p597.settled then
            p597.offset = p597.offset + v605;
        end;

        p597.rotation = p597.rotation + p597.tumble * p598 * (p597.settled and 0 or 1);
    else
        local v611 = sample(p597, "Speed", math_clamp_ret, 0);
        local v612 = typeof(data.Acceleration) == "Vector3" and (data.Acceleration or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);
        local AccelerationTowardsInstance = data.AccelerationTowardsInstance;

        if AccelerationTowardsInstance then
            local AccelTarget = p597.source:FindFirstChild("AccelTarget");
            AccelerationTowardsInstance = frame(AccelTarget and (AccelTarget:IsA("ObjectValue") and AccelTarget.Value) or nil);
        end;

        if AccelerationTowardsInstance then
            local v613 = AccelerationTowardsInstance.Position - (origin.Position + p597.offset + p597.position);
            v612 = v612 + (v613.Magnitude > 0.0001 and v613.Unit or Vector3.new(0, 1, 0)) * sample(p597, "AccelStrength", math_clamp_ret, 0);
        end;

        if data.Legacy then
            local offset = p597.offset;
            local v614 = p597.direction * v611;
            local Drag = data.Drag;
            local v615 = (typeof(Drag) ~= "number" or (Drag ~= Drag or (math.abs(Drag) >= (1 / 0) or not Drag))) and 0 or Drag;
            local v616 = -math.max(0, v615) * math_clamp_ret;
            p597.offset = offset + (v614 * math.exp(v616) + v612 * math_clamp_ret) * p598 * 10;
        else
            local v617 = p597.velocity + v612 * p598;
            local Drag = data.Drag;
            local v618 = (typeof(Drag) ~= "number" or (Drag ~= Drag or (math.abs(Drag) >= (1 / 0) or not Drag))) and 0 or Drag;
            local v619 = -math.max(0, v618) * p598;
            p597.velocity = v617 * math.exp(v619);
            p597.offset = p597.offset + (p597.direction * v611 + p597.velocity) * p598;
        end;
    end;

    local v620 = sample(p597, "PosOffsetX", math_clamp_ret, 0);
    local v621 = sample(p597, "PosOffsetY", math_clamp_ret, 0);
    local v622 = sample(p597, "PosOffsetZ", math_clamp_ret, 0);
    local Vector3_new_ret = Vector3.new(v620, v621, v622);

    if data.DisplacementMode == "Local" then
        Vector3_new_ret = origin:VectorToWorldSpace(Vector3_new_ret);
    end;

    local v623 = sample(p597, "Turbulence", math_clamp_ret, 0);
    local TurbulenceFrequency = data.TurbulenceFrequency;
    local v624 = (typeof(TurbulenceFrequency) ~= "number" or (TurbulenceFrequency ~= TurbulenceFrequency or (math.abs(TurbulenceFrequency) >= (1 / 0) or not TurbulenceFrequency))) and 1 or TurbulenceFrequency;
    local math_max_ret2 = math.max(0, v624);
    local math_noise_ret = math.noise(p597.age * math_max_ret2, p597.seed);
    local math_noise_ret2 = math.noise(p597.seed, p597.age * math_max_ret2);
    local v625 = Vector3_new_ret + Vector3.new(math_noise_ret, math_noise_ret2, math.noise(p597.seed + 19, p597.age * math_max_ret2)) * v623;
    local v626 = origin.Position + p597.position + p597.offset + v625;

    if p597.kind == "Lightning" then
        p596:_drawLightning(p597, v626, math_clamp_ret, Color3_new_ret, v601, p598);
    elseif p597.kind == "CameraShake" then
        p597.holder.CFrame = CFrame.new(v626);
    elseif p597.kind == "PointLight" then
        p597.holder.CFrame = CFrame.new(v626) * origin.Rotation;
        local visual = p597.visual;
        local v627 = sample(p597, "PLRange", math_clamp_ret, p597.source.Range);
        visual.Range = math.max(0, v627);
        local visual2 = p597.visual;
        local v628 = sample(p597, "PLBrightness", math_clamp_ret, p597.source.Brightness);
        visual2.Brightness = math.max(0, v628);
        local visual3 = p597.visual;
        local PLColor = data.PLColor;
        local Color = p597.source.Color;
        local v629 = typeof(PLColor);

        if v629 == "Color3" then
            Color = PLColor;
        elseif v629 == "ColorSequence" then
            Color = colorAtFlat(flatten(PLColor), math_clamp_ret);
        end;

        visual3.Color = Color;
        p597.visual.Enabled = true;
    elseif p597.kind == "Beam" then
        p597.holder.CFrame = CFrame.new(v626) * origin.Rotation;

        for _, v in { "Brightness", "CurveSize0", "CurveSize1", "Width0", "Width1", "LightEmission", "Segments", "TextureLength", "TextureSpeed" } do
            if data[v] ~= nil then
                local v630 = sample(p597, v, math_clamp_ret, p597.source[v]);

                if v == "Width0" or (v == "Width1" or v == "Brightness") then
                    v630 = math.max(0, v630);
                elseif v == "LightEmission" then
                    v630 = math.clamp(v630, 0, 1);
                elseif v == "Segments" then
                    local math_clamp_ret2 = math.clamp(v630, 1, 100);
                    v630 = math.floor(math_clamp_ret2);
                elseif v == "TextureSpeed" then
                    v630 = v630 * (p597.pace or 1);
                end;

                p597.visual[v] = v630;
            end;
        end;

        p596:_beamGraphs(p597, math_clamp_ret);
        p597.visual.Enabled = true;
    else
        local v631 = sample(p597, "Scale", math_clamp_ret, 1);
        local math_max_ret3 = math.max(0.001, v631);
        local v632 = p597.kind == "Rock" and p597.baseSize * math_max_ret3;

        if not v632 then
            local v633 = sample(p597, "SizeX", math_clamp_ret, p597.baseSize.X);
            local math_abs_ret = math.abs(v633);
            local v634 = sample(p597, "SizeY", math_clamp_ret, p597.baseSize.Y);
            local math_abs_ret2 = math.abs(v634);
            local v635 = sample(p597, "SizeZ", math_clamp_ret, p597.baseSize.Z);
            local math_abs_ret3 = math.abs(v635);
            v632 = Vector3.new(math_abs_ret, math_abs_ret2, math_abs_ret3) * math_max_ret3 * (p597.sizeRatio or Vector3.new(1, 1, 1));
        end;

        local math_clamp_ret2 = math.clamp(v632.X, 0.001, 2048);
        local math_clamp_ret3 = math.clamp(v632.Y, 0.001, 2048);
        local math_clamp_ret4 = math.clamp(v632.Z, 0.001, 2048);
        local Vector3_new_ret2 = Vector3.new(math_clamp_ret2, math_clamp_ret3, math_clamp_ret4);

        if p597.specialMesh then
            p597.specialMesh.Scale = Vector3_new_ret2;
        else
            p597.holder.Size = Vector3_new_ret2;
        end;

        if p597.kind ~= "Rock" then
            local v636 = sample(p597, "RotSpeedX", math_clamp_ret, 0);
            local v637 = sample(p597, "RotSpeedY", math_clamp_ret, 0);
            local v638 = sample(p597, "RotSpeedZ", math_clamp_ret, 0);
            local v639 = Vector3.new(v636, v637, v638) * 0.017453292519943295;

            if data.RotMode == "OverLife" or data.Legacy then
                p597.rotation = v639;
            else
                p597.rotation = p597.rotation + v639 * p598;
            end;
        end;

        local v640 = origin.Rotation * p597.initialRotation * CFrame.Angles(p597.rotation.X, p597.rotation.Y, p597.rotation.Z);

        if data.VelocityVectored then
            p597.direction = v640:VectorToWorldSpace(u12[data.EmissionDirection] or Vector3.new(0, 1, 0));
        end;

        if p597.kind == "Rock" and (data.SinkOut and math_clamp_ret > 0.8) then
            v626 = v626 - Vector3.new(0, 1, 0) * ((math_clamp_ret - 0.8) / 0.2 * p597.baseSize.Y);
            v601 = math.max(v601, (math_clamp_ret - 0.9) / 0.1);
        end;

        p597.holder.CFrame = CFrame.new(v626) * v640;

        if p597.kind == "Rock" then
            local holder = p597.holder;
            p597.holder.Color = Color3_new_ret;
            holder.Transparency = v601;
            Surface.Fade(p597.coverings, v601);
        elseif #p597.decals > 0 then
            for _, v in p597.decals do
                v.Color3 = Color3_new_ret;
                v.Transparency = v601;
            end;

            p597.holder.Transparency = p597.baseTransparency;
        else
            local holder = p597.holder;
            p597.holder.Color = Color3_new_ret;
            holder.Transparency = v601;
        end;
    end;

    local v641 = p597.pace or 1;

    for _, v in p597.native do
        local object = v.object;

        if object.Parent then
            if not v.started and p597.age >= v.start then
                v.started = true;

                if v.particle then
                    object:Emit((math.floor(v.count)));
                end;
            end;

            local v642 = v.started and p597.age < math.min(v.finish, p597.life);
            object.Enabled = v642;

            if v641 ~= 1 or v.paced then
                local v643 = v.particle and "TimeScale" or (object:IsA("Beam") and "TextureSpeed" or nil);

                if v643 then
                    v.base = v.base or object[v643];
                    local v644;

                    if v.particle then
                        v644 = math.clamp(v.base * v641, 0, 1);
                    else
                        v644 = v.base * v641;
                    end;

                    object[v643] = v644;
                end;

                v.paced = v641 ~= 1;
            end;
        end;
    end;
end;

function u1._remove(p645, p646) -- Line: 1417
    -- upvalues: releaseStyle (copy)
    if p646.dead then
        return;
    end;

    p646.dead = true;
    p645:_releaseSegments(p646);
    p645.segments = p645.segments - (p646.segmentCost or 0);

    if p646.impact then
        p645.impacts[p646.impact] = nil;
        p646.impact:Destroy();
    end;

    if p646.holder then
        p646.holder:Destroy();
    end;

    local styleShare = p646.styleShare;

    if not styleShare then
        return;
    end;

    p646.styleShare = nil;
    p646.container = nil;
    releaseStyle(styleShare);
end;

function u1._cameraOffset(p647, p648) -- Line: 1427
    -- upvalues: sample (copy)
    local v649 = Vector3.new(0, 0, 0);
    local v650 = Vector3.new(0, 0, 0);
    local v651 = false;

    for _, v in p647.active do
        if v.kind == "CameraShake" and v.age < v.life then
            local v652 = v.age / v.life;
            local v653 = sample(v, "ShakeFalloff", v652, 500);
            local math_max_ret = math.max(0.01, v653);
            local math_clamp_ret = math.clamp(1 - (p648.Position - v.holder.Position).Magnitude / math_max_ret, 0, 1);
            local v654 = sample(v, "ShakeFrequency", v652, 12);
            local math_max_ret2 = math.max(0, v654);
            local v655 = v.age * math_max_ret2;
            local math_noise_ret = math.noise(v655, v.seed);
            local math_noise_ret2 = math.noise(v.seed, v655);
            local v656 = Vector3.new(math_noise_ret, math_noise_ret2, math.noise(v655, v.seed + 27)) * 2;
            v649 = v649 + v656 * sample(v, "ShakeAmplitude", v652, 0) * math_clamp_ret;
            local v657 = sample(v, "ShakeRotAmplitude", v652, 0);
            v650 = v650 + v656 * math.rad(v657) * math_clamp_ret;
            v651 = v651 or math_clamp_ret > 0;
        end;
    end;

    return v649, v650;
end;

function u1._camera(p658) -- Line: 1445
    -- upvalues: CameraMotion (copy)
    CameraMotion:Update();
end;

local function geometry(p659) -- Line: 1448
    local Factors = p659:FindFirstChild("Factors");
    local RenderTemplate = p659:FindFirstChild("RenderTemplate");

    if RenderTemplate then
        p659 = RenderTemplate;
    elseif Factors then
        p659 = Factors:FindFirstChild("RenderTemplate") or p659;
    end;

    if not p659:IsA("BasePart") then
        return nil, p659;
    end;

    local v660 = p659:FindFirstChildOfClass("SpecialMesh");

    return v660 and v660.Scale or p659.Size, p659;
end;

function u1._watch(p661, p662, p663) -- Line: 1456
    -- upvalues: LiveSource (copy), geometry (copy)
    if p661.live[p662] then
        return;
    end;

    local v664 = LiveSource.new(p662);
    v664.lastData = p663;
    v664.sizeRatio = Vector3.new(1, 1, 1);
    local v665, v666 = geometry(p662);
    v664.geometry = v665;
    v664.template = v666;
    v664.baseSize = v664.geometry;
    local EmitParent = p662:FindFirstChild("EmitParent");
    v664:Reference(EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil);
    v664.dirty = false;
    p661.live[p662] = v664;
end;

function u1._refreshStyle(p667, u668) -- Line: 1467
    -- upvalues: u1 (copy), joinStyle (copy), eachSegmentPart (copy), releaseStyle (copy), LiveSource (copy)
    if u668.kind ~= "Lightning" then
        return;
    end;

    local EmitParent = u668.source:FindFirstChild("EmitParent");
    local v669 = EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil;
    local v670 = v669 and v669:FindFirstChildWhichIsA("Highlight", true) or nil;
    local styleShare = u668.styleShare;

    if not (v670 and (v670.Enabled or styleShare)) then
        if styleShare then
            local u671 = p667:_folder();
            u668.holder.Parent = u671;
            eachSegmentPart(u668, function(p672) -- Line: 1485
                -- upvalues: u671 (copy)
                p672.Parent = u671;
            end);
            local styleShare2 = u668.styleShare;

            if not styleShare2 then
                return;
            end;

            u668.styleShare = nil;
            u668.container = nil;
            releaseStyle(styleShare2);
        end;

        return;
    end;

    if not styleShare or styleShare.style ~= v670 then
        u668.styleShare = nil;
        u668.container = nil;
        local v673 = v670.Enabled and u1.HighlightWarning(u668.data, u668.source);

        if v673 then
            p667:_warn(u668.source:GetFullName() .. ": " .. v673);
        end;

        joinStyle(u668, v670);
        u668.holder.Parent = u668.container;
        eachSegmentPart(u668, function(p674) -- Line: 1478
            -- upvalues: u668 (copy)
            p674.Parent = u668.container;
        end);

        if styleShare then
            releaseStyle(styleShare);
        end;
    end;

    LiveSource.Copy(v670, u668.styleShare.highlight);
end;

local function different(p675, p676, p677) -- Line: 1490
    -- upvalues: LiveSource (copy)
    for _, v in p677 do
        if not LiveSource.Equal(p675[v], p676[v]) then
            return true;
        end;
    end;

    return false;
end;

local u678 = {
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
local u679 = {
    TargetMode = true,
    SeekRadius = true,
    SeekBias = true,
    Length = true,
    Raycast = true
};
local u680 = {
    EmitDelay = true,
    EmitDuration = true,
    EmitCount = true
};

local function touches(p681, p682, p683) -- Line: 1500
    for i in p681 do
        if p682[i] then
            return true;
        end;
    end;

    if p683 then
        for i in p682 do
            if p681[i .. "LinkedTo"] then
                return true;
            end;

            local v684 = p683[i .. "LinkedTo"];

            if typeof(v684) == "string" and p681[v684] then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1._refreshRecord(p685, p686, p687, p688, p689) -- Line: 1512
    -- upvalues: LiveSource (copy), sample (copy), touches (copy), u678 (copy), colorAtFlat (copy), flatten (copy), u680 (copy), u679 (copy), Surface (copy)
    local data = p686.data;
    local v690 = p686.age / p686.life;

    if p689 and data ~= p688.lastData then
        p689 = nil;
    end;

    if p689 then
        for i in p689 do
            local ranges = p686.ranges;
            p686.samples[i] = nil;
            ranges[i] = nil;
        end;
    else
        for i in p686.samples do
            if not LiveSource.Equal(data[i], p687[i]) then
                p686.samples[i] = nil;
            end;
        end;

        for i in p686.ranges do
            if not LiveSource.Equal(data[i], p687[i]) then
                p686.ranges[i] = nil;
            end;
        end;
    end;

    local sizeRatio = p688.sizeRatio;
    p686.data = p687;
    p686.sizeRatio = sizeRatio;
    p686.linkMap = nil;
    p686.nextDrawAt = nil;
    local v691 = sample(p686, "Lifetime", 0, 1);
    p686.life = math.clamp(v691, 0.03, 120);
    p686.age = v690 * p686.life;
    p686.graphStep = nil;
    local v692 = not p689 or touches(p689, u678, p687);

    if v692 then
        p685:_pose(p686);
    end;

    if not p686.inheritedColor then
        local Color = p686.source.Color;
        local baseColor = p686.baseColor;
        local v693 = typeof(Color);

        if v693 == "Color3" then
            baseColor = Color;
        elseif v693 == "ColorSequence" then
            baseColor = colorAtFlat(flatten(Color), 0);
        end;

        p686.baseColor = baseColor;
    end;

    if p689 and next(p689) ~= nil then
        local v694 = u680;
        local v695 = false;

        for i in p689 do
            if v694[i] then
                v695 = true;
                break;
            end;
        end;

        if v695 then
            for i, v in p686.cloneMap do
                if v.Parent and (i.Parent and (p686.kind ~= "Rock" or v ~= p686.holder)) then
                    LiveSource.Copy(i, v);
                end;
            end;
        end;
    else
        for i, v in p686.cloneMap do
            if v.Parent and (i.Parent and (p686.kind ~= "Rock" or v ~= p686.holder)) then
                LiveSource.Copy(i, v);
            end;
        end;
    end;

    if p686.kind == "Lightning" or p686.kind == "CameraShake" then
        p686.holder.Transparency = 1;
    end;

    if p686.template:IsA("BasePart") then
        p686.baseTransparency = p686.template.Transparency;
    end;

    if p686.kind == "Lightning" then
        local v696 = false;

        for _, v in { "SegmentCount", "ShapeMode", "ForkChance", "ForkDepth", "ForkLengthScale" } do
            if not LiveSource.Equal(data[v], p687[v]) then
                v696 = true;
                break;
            end;
        end;

        if v696 then
            p685:_releaseSegments(p686);
            p685:_lightning(p686);
        else
            p685:_lightningValues(p686);
        end;

        local Attachment1 = p686.source:FindFirstChild("Attachment1");
        local v697 = Attachment1 and (Attachment1:IsA("ObjectValue") and Attachment1.Value) or nil;

        if v697 and v697:IsA("Attachment") then
            p686.target = v697.WorldPosition;
            p686.hitResult = nil;
        elseif p687.TargetMode == "Seek" then
            if v692 or touches(p689, u679, p687) then
                local v698, v699, v700 = p685:_seek(p686, p686.origin.Position + p686.position + p686.offset, p686.direction);
                p686.target = v698;
                p686.hitInstance = v699;
                p686.hitResult = v700;
                p686.desiredTarget = p686.target;
            end;
        elseif p687.Raycast == true then
            p686.aimAt = nil;
            local v701, v702, v703 = p685:_aim(p686, p686.origin.Position + p686.position + p686.offset, p686.direction);
            p686.target = v701;
            p686.hitInstance = v702;
            p686.hitResult = v703;
        else
            p686.hitResult = nil;
        end;
    elseif p686.kind == "Rock" then
        local v704 = sample(p686, "Bounciness", 0, 0.4);
        p686.bounce = math.clamp(v704, 0, 1);
        local rockSizeUnit = p686.rockSizeUnit;
        local v705 = sample(p686, "ChunkScale", 0, 1);
        p686.baseSize = rockSizeUnit * math.max(0.02, v705) * (p686.sizeRatio or Vector3.new(1, 1, 1));
        local tumbleUnit = p686.tumbleUnit;
        local v706 = sample(p686, "TumbleSpeed", 0, 80);
        p686.tumble = tumbleUnit * math.rad(v706);
        local Speed = data.Speed;
        local v707 = (typeof(Speed) ~= "number" or (Speed ~= Speed or (math.abs(Speed) >= (1 / 0) or not Speed))) and 35 or Speed;
        local v708 = sample(p686, "Speed", 0, 35);

        if v707 ~= 0 and v708 ~= v707 then
            p686.velocity = p686.velocity * (v708 / v707);
        end;

        if data.InheritFloor ~= p687.InheritFloor then
            p686.inheritedColor = false;

            for _, v in p686.groundTextures or {} do
                p686.coverings[v] = nil;
                v:Destroy();
            end;

            p686.groundTextures = nil;
            p686.holder.Material = Enum.Material.Slate;
            p686.holder.MaterialVariant = p686.template:IsA("BasePart") and (p686.template.MaterialVariant or "") or "";

            if p687.InheritFloor then
                local v709 = p685:_raycast(p686.origin.Position + p686.position, Vector3.new(-0, -1000, -0), p686.params);

                if v709 and Surface.Usable(v709.Instance) then
                    local holder = p686.holder;
                    local MaterialVariant = v709.Instance.MaterialVariant;
                    p686.holder.Material = v709.Material;
                    holder.MaterialVariant = MaterialVariant;
                    p686.baseColor = v709.Instance.Color;
                    p686.inheritedColor = true;
                    p686.groundTextures = Surface.Textures(p686.holder, v709.Instance);

                    for _, v in p686.groundTextures do
                        p686.coverings[v] = v.Transparency;
                    end;
                end;
            end;
        end;
    end;

    p685:_refreshStyle(p686);
    local PartLife = p687.PartLife;
    local v710 = (typeof(PartLife) ~= "number" or (PartLife ~= PartLife or (math.abs(PartLife) >= (1 / 0) or not PartLife))) and 0 or PartLife;
    p686.tail = math.clamp(v710, 0, 120);

    for _, v in p686.native do
        local object = v.object;

        if v.particle then
            local Attribute = object:GetAttribute("EmitDelay");
            local v711 = (typeof(Attribute) ~= "number" or (Attribute ~= Attribute or (math.abs(Attribute) >= (1 / 0) or not Attribute))) and 0 or Attribute;
            v.start = math.clamp(v711, 0, 600);
            local start = v.start;
            local Attribute2 = object:GetAttribute("EmitDuration");
            local v712 = (typeof(Attribute2) ~= "number" or (Attribute2 ~= Attribute2 or (math.abs(Attribute2) >= (1 / 0) or not Attribute2))) and 0 or Attribute2;
            v.finish = start + math.clamp(v712, 0, 600);
            local Attribute3 = object:GetAttribute("EmitCount");
            local v713 = (typeof(Attribute3) ~= "number" or (Attribute3 ~= Attribute3 or (math.abs(Attribute3) >= (1 / 0) or not Attribute3))) and 1 or Attribute3;
            v.count = math.clamp(v713, 0, 10000);
            p686.tail = math.max(p686.tail, object.Lifetime.Max);
        else
            v.finish = p686.life;
        end;
    end;

    if p686.age < p686.life then
        p685:_render(p686, 0);
    end;
end;

function u1._softRefresh(p714, p715, p716) -- Line: 1597
    -- upvalues: LiveSource (copy), colorAtFlat (copy), flatten (copy)
    local data = p715.data;

    for i in p715.samples do
        if not LiveSource.Equal(data[i], p716[i]) then
            p715.samples[i] = nil;
        end;
    end;

    for i in p715.ranges do
        if not LiveSource.Equal(data[i], p716[i]) then
            p715.ranges[i] = nil;
        end;
    end;

    p715.data = p716;
    p715.linkMap = nil;

    if p715.template:IsA("BasePart") then
        p715.baseTransparency = p715.template.Transparency;
    end;

    if not p715.inheritedColor then
        local Color = p715.source.Color;
        local baseColor = p715.baseColor;
        local v717 = typeof(Color);

        if v717 == "Color3" then
            baseColor = Color;
        elseif v717 == "ColorSequence" then
            baseColor = colorAtFlat(flatten(Color), 0);
        end;

        p715.baseColor = baseColor;
    end;

    if p715.kind == "Lightning" then
        local smooth = p715.smooth;
        local segmentCount = p715.segmentCount;
        local authoredSegmentCount = p715.authoredSegmentCount;
        p714:_lightningValues(p715);
        p715.smooth = smooth;
        p715.segmentCount = segmentCount;
        p715.authoredSegmentCount = authoredSegmentCount;
    end;

    p714:_refreshStyle(p715);
end;

function u1._refreshLive(u718) -- Line: 1612
    -- upvalues: read (copy), geometry (copy), LiveSource (copy)
    if u718.time < u718.liveAt then
        return;
    end;

    u718.liveAt = u718.time + 0.03333333333333333;
    local v719 = {};

    for _, v in u718.jobs do
        v719[v.source] = true;
    end;

    for _, v in u718.active do
        v719[v.source] = true;
    end;

    for i, v in u718.live do
        if i.Parent and v719[i] then
            local EmitParent = i:FindFirstChild("EmitParent");
            v:Reference(EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) or nil);
            local u720 = v:Consume();

            if u720 or v:ConsumeDriven() then
                local success, result = pcall(function() -- Line: 1624
                    -- upvalues: read (ref), i (copy), u720 (copy), u718 (copy), v (copy), geometry (ref), LiveSource (ref)
                    local v721 = read(i);

                    if not u720 then
                        for _, v2 in u718.jobs do
                            if v2.source == i then
                                v2.data = v721;
                            end;
                        end;

                        for _, v2 in u718.active do
                            if v2.source == i then
                                u718:_softRefresh(v2, v721);
                            end;
                        end;

                        v.lastData = v721;

                        return;
                    end;

                    local v722, v723 = geometry(i);

                    if v722 and (v.geometry and v722 ~= v.geometry) then
                        local lastData = v.lastData;
                        local v724 = false;

                        for _, v2 in { "SizeX", "SizeY", "SizeZ", "Scale", "ChunkScale" } do
                            if not LiveSource.Equal(lastData[v2], v721[v2]) then
                                v724 = true;
                                break;
                            end;
                        end;

                        if not v724 then
                            local geometry2 = v.geometry;
                            local v725 = v;
                            local sizeRatio = v725.sizeRatio;
                            local v726 = v722.X / math.max(0.001, geometry2.X);
                            local v727 = v722.Y / math.max(0.001, geometry2.Y);
                            local v728 = v722.Z / math.max(0.001, geometry2.Z);
                            v725.sizeRatio = sizeRatio * Vector3.new(v726, v727, v728);
                        end;
                    end;

                    v.geometry = v722;
                    v.template = v723;

                    for _, v2 in u718.jobs do
                        if v2.source == i then
                            local v729 = u718.time - (v2.lag or 0);
                            local Rate = v721.Rate;
                            local v730 = (typeof(Rate) ~= "number" or (Rate ~= Rate or (math.abs(Rate) >= (1 / 0) or not Rate))) and 10 or Rate;
                            local math_clamp_ret = math.clamp(v730, 0, 1000);

                            if not v2.started then
                                local created = v2.created;
                                local EmitDelay = v721.EmitDelay;
                                local v731 = (typeof(EmitDelay) ~= "number" or (EmitDelay ~= EmitDelay or (math.abs(EmitDelay) >= (1 / 0) or not EmitDelay))) and 0 or EmitDelay;
                                v2.start = created + math.clamp(v731, 0, 600);
                            end;

                            if math_clamp_ret == v2.rate then
                                if not v2.started then
                                    v2.next = v2.start + (math_clamp_ret > 0 and (1 / math_clamp_ret or (1 / 0)) or (1 / 0));
                                end;
                            else
                                local v732 = v2.rate > 0 and (math.clamp((v2.next - v729) * v2.rate, 0, 1) or 0) or 0;
                                v2.next = math_clamp_ret > 0 and (math.max(v2.start, v729) + v732 / math_clamp_ret or (1 / 0)) or (1 / 0);
                            end;

                            v2.data = v721;
                            v2.rate = math_clamp_ret;
                            local v733;

                            if v2.continuous then
                                v733 = math_clamp_ret > 0 and 1 or 0;
                            else
                                local EmitCount = v721.EmitCount;
                                local v734 = (typeof(EmitCount) ~= "number" or (EmitCount ~= EmitCount or (math.abs(EmitCount) >= (1 / 0) or not EmitCount))) and 1 or EmitCount;
                                v733 = math.clamp(v734, 0, 10000);
                            end;

                            v2.count = v733;
                            local start = v2.start;
                            local v735;

                            if v2.continuous then
                                v735 = (1 / 0);
                            else
                                local EmitDuration = v721.EmitDuration;
                                local v736 = (typeof(EmitDuration) ~= "number" or (EmitDuration ~= EmitDuration or (math.abs(EmitDuration) >= (1 / 0) or not EmitDuration))) and 0 or EmitDuration;
                                v735 = math.clamp(v736, 0, 600);
                            end;

                            v2.finish = start + v735;
                        end;
                    end;

                    local v737;

                    if v.AttributesOnly and (v:AttributesOnly() and v.lastData) then
                        local lastData = v.lastData;
                        v737 = {};

                        for i2, v2 in v721 do
                            if not LiveSource.Equal(lastData[i2], v2) then
                                v737[i2] = true;
                            end;
                        end;

                        for i2 in lastData do
                            if v721[i2] == nil then
                                v737[i2] = true;
                            end;
                        end;
                    else
                        v737 = nil;
                    end;

                    for _, v2 in u718.active do
                        if v2.source == i then
                            u718:_refreshRecord(v2, v721, v, v737);
                        end;
                    end;

                    v.lastData = v721;
                end);

                if not success then
                    u718:_warn("Live update: " .. tostring(result));
                end;
            end;
        else
            v:Destroy();
            u718.live[i] = nil;
        end;
    end;
end;

local u738 = {};
local u739 = {};

local function paceOf(p740, p741) -- Line: 1669
    -- upvalues: TimeScale (copy), u739 (copy), u738 (copy)
    local v742 = TimeScale.Member(p741);
    local v743;

    if v742 then
        v743 = u739;
    else
        v743 = u738;
    end;

    local v744 = v743[p740];

    if v744 == nil then
        v744 = TimeScale.Of(p740, v742);
        v743[p740] = v744;
    end;

    return v744;
end;

local u745 = {};

local function inside(p746) -- Line: 1681
    -- upvalues: u745 (copy)
    local v747 = u745[p746];

    if v747 == nil then
        v747 = p746:IsDescendantOf(game);
        u745[p746] = v747;
    end;

    return v747;
end;

local function gone(p748) -- Line: 1689
    -- upvalues: u745 (copy)
    local v749;

    if p748.rooted == true then
        local source = p748.source;
        local v750 = u745[source];

        if v750 == nil then
            v750 = source:IsDescendantOf(game);
            u745[source] = v750;
        end;

        if v750 then
            local v751 = p748.root or p748.source;
            v750 = u745[v751];

            if v750 == nil then
                v750 = v751:IsDescendantOf(game);
                u745[v751] = v750;
            end;
        end;

        v749 = not v750;
    else
        v749 = false;
    end;

    return v749;
end;

function u1._step(p752, p753) -- Line: 1693
    -- upvalues: u745 (copy), TimeScale (copy), u738 (copy), u739 (copy), burstCount (copy), sample (copy)
    if p752.destroyed then
        return;
    end;

    local v754 = (typeof(p753) ~= "number" or (p753 ~= p753 or (math.abs(p753) >= (1 / 0) or not p753))) and 0 or p753;
    local math_clamp_ret = math.clamp(v754, 0, 0.25);
    p752.time = p752.time + math_clamp_ret;
    table.clear(u745);
    p752.spawnBudget = (1 / 0);
    p752:_refreshLive();
    p752.spawnDeadline = os.clock() + 0.25;
    local v755 = TimeScale.Active();

    if v755 then
        table.clear(u738);
        table.clear(u739);
    end;

    for i = #p752.jobs, 1, -1 do
        local v756 = p752.jobs[i];
        local v757;

        if v755 then
            local v758 = v756.root or v756.source;
            local v759 = TimeScale.Member(v756.stamp);
            local v760;

            if v759 then
                v760 = u739;
            else
                v760 = u738;
            end;

            v757 = v760[v758];

            if v757 == nil then
                v757 = TimeScale.Of(v758, v759);
                v760[v758] = v757;
            end;
        else
            v757 = 1;
        end;

        if v757 ~= 1 then
            v756.lag = (v756.lag or 0) + (1 - v757) * math_clamp_ret;
        end;

        local v761 = p752.time - (v756.lag or 0);
        local v762;

        if v756.source.Parent and not (v756.context and v756.context.parent and (v756.context.parent.dead or v756.context.parent.age >= v756.context.parent.life)) then
            local v763;

            if v756.rooted == true then
                local source = v756.source;
                local v764 = u745[source];

                if v764 == nil then
                    v764 = source:IsDescendantOf(game);
                    u745[source] = v764;
                end;

                if v764 then
                    local v765 = v756.root or v756.source;
                    v764 = u745[v765];

                    if v764 == nil then
                        v764 = v765:IsDescendantOf(game);
                        u745[v765] = v764;
                    end;
                end;

                v763 = not v764;
            else
                v763 = false;
            end;

            if v763 then
                table.remove(p752.jobs, i);
                v762 = i;
            elseif v756.start <= v761 then
                local v766;

                if v756.started then
                    v762 = i;
                    v766 = 256;
                else
                    v756.started = true;
                    v756.pending = {
                        {
                            index = 1,
                            count = burstCount(v756, v756.count, p752.random)
                        }
                    };
                    v762 = i;
                    v766 = 256;
                end;

                while v756.rate > 0 and (v756.next < v756.finish and (v756.next <= v761 and (v766 > 0 and p752.spawnBudget > 0))) do
                    local v767 = burstCount(v756, 1, p752.random);
                    table.insert(v756.pending, {
                        index = 1,
                        count = v767
                    });
                    v756.next = v756.next + 1 / v756.rate;
                    v766 = v766 - 1;
                end;

                while p752.spawnBudget > 0 and #v756.pending > 0 do
                    local v768 = v756.pending[1];

                    if v768.index <= v768.count then
                        v768.index = v768.index + p752:_burst(v756, v768.count, v768.index);

                        if #p752.active >= p752.maxActive then
                            p752.dropped = p752.dropped + (v768.count - v768.index + 1);
                            v768.index = v768.count + 1;
                        end;
                    end;

                    if v768.index <= v768.count then
                        break;
                    end;

                    table.remove(v756.pending, 1);
                end;

                if v756.finish <= v761 and #v756.pending == 0 then
                    table.remove(p752.jobs, v762);
                end;
            else
                v762 = i;
            end;
        else
            table.remove(p752.jobs, i);
            v762 = i;
        end;
    end;

    for i = #p752.active, 1, -1 do
        local v769 = p752.active[i];
        local v770;

        if v755 and v769.kind ~= "CameraShake" then
            local v771 = v769.root or v769.source;
            local v772 = TimeScale.Member(v769.stamp);
            local v773;

            if v772 then
                v773 = u739;
            else
                v773 = u738;
            end;

            v770 = v773[v771];

            if v770 == nil then
                v770 = TimeScale.Of(v771, v772);
                v773[v771] = v770;
            end;
        else
            v770 = 1;
        end;

        local v774 = math_clamp_ret * v770;
        v769.pace = v770;
        v769.elapsed = v769.elapsed + v774;

        if v769.impactActions then
            p752:_impactStep(v769);
        end;

        local v775 = sample(v769, "Timescale", math.clamp(v769.age / v769.life, 0, 1), 1);
        local math_max_ret = math.max(0, v775);
        v769.age = v769.age + v774 * math_max_ret;
        local v776;

        if v769.holder.Parent and v769.source.Parent then
            local v777;

            if v769.rooted == true then
                local source = v769.source;
                local v778 = u745[source];

                if v778 == nil then
                    v778 = source:IsDescendantOf(game);
                    u745[source] = v778;
                end;

                if v778 then
                    local v779 = v769.root or v769.source;
                    v778 = u745[v779];

                    if v778 == nil then
                        v778 = v779:IsDescendantOf(game);
                        u745[v779] = v778;
                    end;
                end;

                v777 = not v778;
            else
                v777 = false;
            end;

            if v777 or (v769.age >= v769.life + v769.tail or v769.elapsed > 180) then
                p752:_remove(v769);
                table.remove(p752.active, i);
                v776 = i;
            elseif v769.age >= v769.life then
                local age = v769.age;
                local life = v769.life;
                local PartLife = v769.data.PartLife;
                local v780 = (typeof(PartLife) ~= "number" or (PartLife ~= PartLife or (math.abs(PartLife) >= (1 / 0) or not PartLife))) and 0 or PartLife;
                local v781 = age < life + math.max(0, v780);

                if v769.nativeEnded and (v781 or v769.hidden) then
                    v776 = i;
                else
                    v776 = i;

                    for _, descendant in v769.holder:GetDescendants() do
                        if descendant:IsA("BasePart") and not v781 then
                            descendant.Transparency = 1;
                        elseif not v769.nativeEnded and (descendant:IsA("ParticleEmitter") or (descendant:IsA("Light") or (descendant:IsA("Beam") or descendant:IsA("Trail")))) then
                            descendant.Enabled = false;
                        end;
                    end;

                    v769.nativeEnded = true;

                    if not v781 then
                        v769.holder.Transparency = 1;
                        v769.hidden = true;

                        if v769.kind == "Lightning" then
                            p752:_releaseSegments(v769);
                        end;
                    end;
                end;
            else
                local success, result = pcall(p752._render, p752, v769, v774 * math_max_ret);

                if success then
                    v776 = i;
                else
                    p752:_warn(result);
                    p752:_remove(v769);
                    table.remove(p752.active, i);
                    v776 = i;
                end;
            end;
        else
            p752:_remove(v769);
            table.remove(p752.active, i);
            v776 = i;
        end;
    end;
end;

function u1.Emit(p782, p783, p784) -- Line: 1773
    -- upvalues: collect (copy), read (copy), segmentEstimate (copy)
    assert(not p782.destroyed, "Particles renderer was destroyed");
    local v785 = collect(typeof(p783) == "Instance" and { p783 } or p783);

    if p784 then
        p784 = p784.continuous == true;
    end;

    local v786 = {};
    local v787 = 0;

    for _, v in v785 do
        local v788 = read(v);
        v786[v] = v788;
        local v789;

        if p784 then
            local Rate = v788.Rate;
            local v790 = (typeof(Rate) ~= "number" or (Rate ~= Rate or (math.abs(Rate) >= (1 / 0) or not Rate))) and 10 or Rate;
            local math_clamp_ret = math.clamp(v790, 0, 1000);
            local Lifetime = v788.Lifetime;
            local v791 = (typeof(Lifetime) ~= "number" or (Lifetime ~= Lifetime or (math.abs(Lifetime) >= (1 / 0) or not Lifetime))) and 1 or Lifetime;
            local math_clamp_ret2 = math.clamp(v791, 0.03, 120);
            local v792 = math_clamp_ret * math.min(math_clamp_ret2, 3);
            local math_max_ret = math.max(1, v792);
            v789 = math.min(160, math_max_ret);
        else
            v789 = nil;
        end;

        v787 = v787 + segmentEstimate(v, v788, v789);
    end;

    local v793;

    if v787 > 0 then
        local v794 = math.max(400, 1200 - p782.segments) / v787;
        v793 = math.clamp(v794, p784 and 0.18 or 0.25, 1) or 1;
    else
        v793 = 1;
    end;

    for _, v in v785 do
        local v795 = v;

        for i in p782.suppressed do
            if i == v795 or (i:IsDescendantOf(v795) or v795:IsDescendantOf(i)) then
                p782.suppressed[i] = nil;
            end;
        end;

        p782.roots[v795] = true;
        p782:_schedule(v795, p784, nil, v786[v795], v793);
    end;

    return #v785;
end;

function u1.DisableSources(p796, u797) -- Line: 1799
    local function matches(p798, p799) -- Line: 1800
        -- upvalues: u797 (copy)
        if u797[p798] or u797[p799] then
            return true;
        end;

        for i in u797 do
            if p798:IsDescendantOf(i) or p799:IsDescendantOf(i) then
                return true;
            end;
        end;

        return false;
    end;

    for i = #p796.jobs, 1, -1 do
        local v800 = p796.jobs[i];
        local v801;

        if matches(v800.source, v800.root) then
            table.remove(p796.jobs, i);
            v801 = i;
        else
            v801 = i;
        end;
    end;
end;

function u1.StopSources(p802, u803) -- Line: 1811
    for i in u803 do
        p802.suppressed[i] = true;
    end;

    local function v806(p804, p805) -- Line: 1813
        -- upvalues: u803 (copy)
        if u803[p804] or u803[p805] then
            return true;
        end;

        for i in u803 do
            if p804:IsDescendantOf(i) or p805:IsDescendantOf(i) then
                return true;
            end;
        end;

        return false;
    end;

    for i = #p802.jobs, 1, -1 do
        local v807 = p802.jobs[i];
        local v808;

        if v806(v807.source, v807.root) then
            table.remove(p802.jobs, i);
            v808 = i;
        else
            v808 = i;
        end;
    end;

    for i = #p802.active, 1, -1 do
        local v809 = p802.active[i];
        local v810;

        if v806(v809.source, v809.root) then
            p802:_remove(v809);
            table.remove(p802.active, i);
            v810 = i;
        else
            v810 = i;
        end;
    end;

    for i, v in p802.impacts do
        if v806(v, v) then
            i:Destroy();
            p802.impacts[i] = nil;
        end;
    end;

    for i, v in p802.live do
        if v806(i, i) then
            v:Destroy();
            p802.live[i] = nil;
        end;
    end;

    p802:_camera();
end;

function u1.Stats(p811) -- Line: 1830
    return #p811.active, #p811.jobs;
end;

function u1.Stop(p812) -- Line: 1832
    table.clear(p812.jobs);

    for _, v in p812.active do
        p812:_remove(v);
    end;

    table.clear(p812.active);
    p812:_camera();

    if p812.folder then
        p812.folder:Destroy();
        p812.folder = nil;
    end;

    table.clear(p812.impacts);
    table.clear(p812.roots);
    table.clear(p812.suppressed);

    for _, v in p812.live do
        v:Destroy();
    end;

    table.clear(p812.live);
end;

function u1.Destroy(p813) -- Line: 1845
    -- upvalues: CameraMotion (copy)
    if p813.destroyed then
        return;
    end;

    p813:Stop();
    p813.destroyed = true;
    p813.connection:Disconnect();
    CameraMotion.Remove(p813);
end;

return u1;