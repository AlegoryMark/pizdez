-- ModuleScript: EffectPath
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectPath

-- Decompiled with Potassium's decompiler.

local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local u1 = {};
local u2 = {
    Top = true,
    Bottom = true,
    Left = true,
    Right = true,
    Front = true,
    Back = true
};
local u3 = {
    Box = true,
    Cylinder = true,
    Sphere = true,
    Disc = true
};
local u4 = {
    Volume = true,
    Surface = true
};
local u5 = {
    Outward = true,
    Inward = true,
    InAndOut = true
};

local function choice(p6, p7, p8, p9) -- Line: 13
    -- upvalues: Get (copy)
    local v10 = Get(p6, p7);

    if typeof(v10) == "EnumItem" then
        v10 = v10.Name;
    end;

    if p9[v10] then
        p8 = v10 or p8;
    end;

    return p8;
end;

local function worldOf(p11, p12) -- Line: 20
    if p11:IsA("Attachment") then
        return p11.WorldPosition;
    end;

    if p11:IsA("BasePart") then
        return p11.Position;
    end;

    if p11:IsA("Vector3Value") then
        return p12 * p11.Value;
    end;

    return nil;
end;

local function handle(p13, p14, p15) -- Line: 27
    -- upvalues: Get (copy), EffectMath (copy)
    local v16 = p13:FindFirstChild(p14);

    if not v16 then
        local v17 = Get(p13, p14);

        if typeof(v17) == "Vector3" then
            return EffectMath.Frame(p13) * v17;
        end;

        return nil;
    end;

    if v16:IsA("Attachment") then
        return v16.WorldPosition;
    end;

    if v16:IsA("BasePart") then
        return v16.Position;
    end;

    if v16:IsA("Vector3Value") then
        return p15 * v16.Value;
    end;

    return nil;
end;

local function controls(p18) -- Line: 35
    -- upvalues: EffectMath (copy), Get (copy)
    local Points = p18:FindFirstChild("Points");

    if not Points then
        return nil;
    end;

    local u19 = Points:IsA("Attachment") and Points.WorldCFrame or EffectMath.Frame(Points);
    local v20 = {};

    for _, child in Points:GetChildren() do
        local v21;

        if child:IsA("Attachment") then
            v21 = child.WorldPosition;
        elseif child:IsA("BasePart") then
            v21 = child.Position;
        elseif child:IsA("Vector3Value") then
            v21 = u19 * child.Value;
        else
            v21 = nil;
        end;

        if v21 then
            table.insert(v20, child);
        end;
    end;

    if #v20 < 2 then
        return nil;
    end;

    table.sort(v20, function(p22, p23) -- Line: 44
        local v24 = tonumber(p22.Name) or (1 / 0);
        local v25 = tonumber(p23.Name) or (1 / 0);
        local v26;

        if v24 < v25 then
            v26 = true;
        elseif v24 == v25 then
            v26 = p22.Name < p23.Name;
        else
            v26 = false;
        end;

        return v26;
    end);
    local u27 = {};

    local function add(p28) -- Line: 49
        -- upvalues: u27 (copy), u19 (copy)
        table.insert(u27, u19:PointToObjectSpace(p28));
    end;

    for i, v in v20 do
        local v29;

        if v:IsA("Attachment") then
            v29 = v.WorldPosition;
        elseif v:IsA("BasePart") then
            v29 = v.Position;
        elseif v:IsA("Vector3Value") then
            v29 = u19 * v.Value;
        else
            v29 = nil;
        end;

        if i > 1 then
            local T1 = v:FindFirstChild("T1");
            local v30;

            if T1 then
                if T1:IsA("Attachment") then
                    v30 = T1.WorldPosition;
                elseif T1:IsA("BasePart") then
                    v30 = T1.Position;
                elseif T1:IsA("Vector3Value") then
                    v30 = u19 * T1.Value;
                else
                    v30 = nil;
                end;
            else
                local v31 = Get(v, "T1");

                if typeof(v31) == "Vector3" then
                    v30 = EffectMath.Frame(v) * v31;
                else
                    v30 = nil;
                end;
            end;

            table.insert(u27, u19:PointToObjectSpace(v30 or v29));
        end;

        table.insert(u27, u19:PointToObjectSpace(v29));

        if i < #v20 then
            local T0 = v:FindFirstChild("T0");
            local v32;

            if T0 then
                if T0:IsA("Attachment") then
                    v32 = T0.WorldPosition;
                elseif T0:IsA("BasePart") then
                    v32 = T0.Position;
                elseif T0:IsA("Vector3Value") then
                    v32 = u19 * T0.Value;
                else
                    v32 = nil;
                end;
            else
                local v33 = Get(v, "T0");

                if typeof(v33) == "Vector3" then
                    v32 = EffectMath.Frame(v) * v33;
                else
                    v32 = nil;
                end;
            end;

            table.insert(u27, u19:PointToObjectSpace(v32 or v29));
        end;
    end;

    return u27;
end;

local function endOf(p34) -- Line: 59
    local End = p34:FindFirstChild("End");

    if End and End:IsA("ObjectValue") then
        End = End.Value;
    end;

    if End and (End:IsA("Attachment") or End:IsA("BasePart")) then
        return End;
    end;

    return nil;
end;

local u35 = {};
u35.__index = u35;

local function cubic(p36, p37, p38, p39, p40) -- Line: 70
    local v41 = 1 - p40;

    return p36 * (v41 * v41 * v41) + p37 * (3 * v41 * v41 * p40) + p38 * (3 * v41 * p40 * p40) + p39 * (p40 * p40 * p40);
end;

function u35.Raw(p42, p43) -- Line: 75
    local math_clamp_ret = math.clamp(p43, 0, 1);
    local Spans = p42.Spans;
    local v44 = math_clamp_ret * Spans;
    local v45 = math.floor(v44) + 1;
    local math_min_ret = math.min(v45, Spans);
    local v46 = math_clamp_ret >= 1 and 1 or v44 - math.floor(v44);
    local Points = p42.Points;
    local v47 = math_min_ret * 3 - 2;
    local v48 = 1 - v46;

    return Points[v47] * (v48 * v48 * v48) + Points[v47 + 1] * (3 * v48 * v48 * v46) + Points[v47 + 2] * (3 * v48 * v46 * v46) + Points[v47 + 3] * (v46 * v46 * v46);
end;

function u35.Measure(p49) -- Line: 85
    local v50 = p49:Raw(0);
    local v51 = 0;
    local v52 = { 0 };

    for i = 1, 20 do
        local v53 = p49:Raw(i / 20);
        v51 = v51 + (v53 - v50).Magnitude;
        v52[i + 1] = v51;
        v50 = v53;
        local _ = i;
    end;

    for i, v in v52 do
        v52[i] = v51 > 0 and v / v51 or i / 21;
    end;

    p49.Lengths = v52;
    p49.Length = v51;
end;

function u35.Arc(p54, p55) -- Line: 97
    if p54.Length <= 0 then
        return p54.Points[1];
    end;

    local math_clamp_ret = math.clamp(p55, 0, 1);
    local Lengths = p54.Lengths;
    local v56 = 1;
    local v57 = 21;

    while v56 < v57 do
        local v58 = (v56 + v57) // 2;

        if Lengths[v58] < math_clamp_ret then
            v56 = v58 + 1;
        else
            v57 = v58;
        end;
    end;

    if math_clamp_ret < Lengths[v56] and v56 > 1 then
        v56 = v56 - 1;
    end;

    local v59 = Lengths[v56];

    if v59 == math_clamp_ret or v56 > 20 then
        return p54:Raw((v56 - 1) / 20);
    end;

    return p54:Raw((v56 - 1 + (math_clamp_ret - v59) / math.max(1e-6, Lengths[v56 + 1] - v59)) / 20);
end;

function u35.At(p60, p61) -- Line: 113
    if p60.ArcSpace then
        return p60:Arc(p61);
    end;

    return p60:Raw(p61);
end;

local function newCurve(p62, p63) -- Line: 115
    -- upvalues: u35 (copy)
    local v64 = {
        Points = p62,
        Spans = math.max(1, (#p62 - 1) // 3),
        ArcSpace = p63
    };
    local v65 = setmetatable(v64, u35);
    v65:Measure();

    return v65;
end;

local function surfaceFrame(p66, p67, p68) -- Line: 122
    local v69 = p67:Dot(Vector3.new(0, 1, 0));
    local v70 = math.abs(v69) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0);

    return p66 * CFrame.new(p68) * CFrame.lookAt(Vector3.new(0, 0, 0), p67, v70);
end;

local function shapeFrame(p71, p72, p73, p74, p75) -- Line: 127
    -- upvalues: u3 (copy), Get (copy), u4 (copy), EffectMath (copy)
    local v76 = Get(p71, "Shape");

    if typeof(v76) == "EnumItem" then
        v76 = v76.Name;
    end;

    local v77 = u3[v76] and v76 and v76 or "Box";
    local v78 = Get(p71, "ShapeStyle");

    if typeof(v78) == "EnumItem" then
        v78 = v78.Name;
    end;

    local v79 = u4[v78] and v78 and v78 or "Volume";
    local v80 = EffectMath.Number(p71, "ShapePartial", 1);
    local Vector3_FromNormalId_ret = Vector3.FromNormalId(p75);
    local v81 = p74 / 2;
    local v82 = v79 == "Surface" and 1 or 0;
    local v83 = p75 == Enum.NormalId.Left and true or p75 == Enum.NormalId.Right;
    local v84 = p75 == Enum.NormalId.Top and true or p75 == Enum.NormalId.Bottom;

    if v77 == "Box" then
        local v85 = p72:NextNumber(-1, 1);
        local v86 = p72:NextNumber(-1, 1);
        local v87 = Vector3.new(v85, v86, p72:NextNumber(-1, 1)) * v81;

        if v82 == 1 then
            local math_abs_ret = math.abs(Vector3_FromNormalId_ret.X);
            local math_abs_ret2 = math.abs(Vector3_FromNormalId_ret.Y);
            local math_abs_ret3 = math.abs(Vector3_FromNormalId_ret.Z);
            v87 = v87 * (Vector3.new(1, 1, 1) - Vector3.new(math_abs_ret, math_abs_ret2, math_abs_ret3)) + Vector3_FromNormalId_ret * v81;
        end;

        local v88 = Vector3_FromNormalId_ret:Dot(Vector3.new(0, 1, 0));
        local v89 = math.abs(v88) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0);

        return p73 * CFrame.new(v87) * CFrame.lookAt(Vector3.new(0, 0, 0), Vector3_FromNormalId_ret, v89);
    end;

    if v77 == "Cylinder" then
        local v90 = p72:NextNumber(v82, 1);
        local math_sqrt_ret = math.sqrt(v90);
        local v91 = p72:NextNumber(0, 6.283185307179586);

        if v83 then
            p73 = p73 * CFrame.fromOrientation(0, 1.5707963267948966 * (p75 == Enum.NormalId.Right and -1 or 1), 0);
            p74 = Vector3.new(p74.Z, p74.Y, p74.X);
        elseif not v84 then
            p73 = p73 * CFrame.fromOrientation(0, 3.141592653589793, 0);
        end;

        local v92 = p72:NextNumber();
        local Lerp = EffectMath.Lerp;
        local math_max_ret = math.max(0, v80);
        local v93 = 1 - v92 ^ Lerp(0.5, 1, (math.sqrt(math_max_ret)));
        local v94 = EffectMath.Lerp(1, v80, v93);
        local v95 = math.sin(v91) * v94;
        local v96 = math.cos(v91) * v94;
        local v97 = Vector3.new(v93 * 2 - 1, math_sqrt_ret * v95, math_sqrt_ret * v96) * p74 / 2;
        local v98 = Vector3.new(0, v95, v96) * p74 / 2;
        local v99 = Vector3.new(0, v96, -v95) * p74 / 2;

        return p73 * CFrame.new(v97) * CFrame.lookAt(Vector3.new(0, 0, 0), v98, v99.Magnitude > 0.001 and v99.Unit or p73.UpVector);
    end;

    if v77 == "Sphere" then
        local v100 = p72:NextNumber() * 2 * 3.141592653589793;
        local v101 = 2 * p72:NextNumber() - 1;
        local v102 = math.acos(v101) * v80;
        local v103 = p72:NextNumber(v82, 1) ^ 0.3333333333333333;

        if v83 then
            p74 = Vector3.new(p74.Z, p74.Y, p74.X);
        elseif v84 then
            p74 = Vector3.new(p74.X, p74.Z, p74.Y);
        end;

        local v104 = p74 / 2;
        local v105 = v103 * math.sin(v102) * math.cos(v100);
        local v106 = v103 * math.sin(v102) * math.sin(v100);
        local v107 = v103 * math.cos(v102);
        local v108 = Vector3.new(v105, v106, v107) * v104;
        local v109 = -math.sin(v102) * math.sin(v100);
        local v110 = math.sin(v102) * math.cos(v100);
        local v111 = Vector3.new(v109, v110, 0) * v104;
        local v112 = Vector3_FromNormalId_ret:Dot(Vector3.new(0, 1, 0));
        local v113 = math.abs(v112) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0);

        return p73 * CFrame.new(Vector3.new(0, 0, 0)) * CFrame.lookAt(Vector3.new(0, 0, 0), Vector3_FromNormalId_ret, v113) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.new(v108) * CFrame.lookAt(Vector3.new(0, 0, 0), v108, v111.Magnitude > 0.001 and v111.Unit or Vector3.new(1, 0, 0));
    end;

    local math_abs_ret = math.abs(Vector3_FromNormalId_ret.X);
    local math_abs_ret2 = math.abs(Vector3_FromNormalId_ret.Y);
    local math_abs_ret3 = math.abs(Vector3_FromNormalId_ret.Z);
    local v114 = Vector3.new(1, 1, 1) - Vector3.new(math_abs_ret, math_abs_ret2, math_abs_ret3) * v82;
    local v115 = p72:NextNumber(v82, 1);
    local v116 = p72:NextNumber(1 - v80, 1) ^ EffectMath.Lerp(1, 0.5, math.max(0, v80) ^ 4);
    local v117 = p72:NextNumber(0, 6.283185307179586);
    local v118 = v116 * math.sin(v117);
    local v119 = v116 * math.cos(v117);
    local Vector3_new_ret = Vector3.new(v115 * 2 - 1, v118, v119);

    if v84 then
        Vector3_new_ret = Vector3.new(Vector3_new_ret.Z, Vector3_new_ret.X, Vector3_new_ret.Y);
    elseif not v83 then
        Vector3_new_ret = Vector3.new(Vector3_new_ret.Y, Vector3_new_ret.Z, Vector3_new_ret.X);
    end;

    local v120 = Vector3_FromNormalId_ret:Dot(Vector3.new(0, 1, 0));
    local v121 = math.abs(v120) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0);

    return p73 * CFrame.new(Vector3_new_ret * v81 * v114 + Vector3_FromNormalId_ret * v82 * v81) * CFrame.lookAt(Vector3.new(0, 0, 0), Vector3_FromNormalId_ret, v121);
end;

function u1.Parent(p122) -- Line: 174
    local Parent = p122.Parent;

    if Parent then
        if Parent:IsA("BasePart") then
            p122 = Parent;
        elseif Parent:IsA("Attachment") then
            p122 = Parent;
        end;
    end;

    return p122;
end;

function u1.Emission(p123, p124, p125, p126, p127) -- Line: 180
    -- upvalues: u1 (copy), EffectMath (copy), u2 (copy), Get (copy), shapeFrame (copy), u5 (copy)
    local v128 = u1.Parent(p123);
    local v129, v130 = EffectMath.Origin(v128);
    local Enum_NormalId = Enum.NormalId;
    local v131 = Get(p123, "EmissionDirection");

    if typeof(v131) == "EnumItem" then
        v131 = v131.Name;
    end;

    local v132 = Enum_NormalId[u2[v131] and v131 and v131 or "Top"];
    local Vector3_FromNormalId_ret = Vector3.FromNormalId(v132);
    local v133;

    if v128:IsA("BasePart") then
        if p124 then
            v133 = shapeFrame(p123, p124, v129, v130, v132);
        else
            local v134 = Vector3_FromNormalId_ret:Dot(Vector3.new(0, 1, 0));
            local v135 = math.abs(v134) > 0.99 and Vector3.new(0, 0, 1) or Vector3.new(0, 1, 0);
            v133 = v129 * CFrame.new(Vector3.new(0, 0, 0)) * CFrame.lookAt(Vector3.new(0, 0, 0), Vector3_FromNormalId_ret, v135);
        end;
    else
        v133 = v129 * CFrame.new(Vector3.new(0, 0, 0), Vector3_FromNormalId_ret).Rotation;
    end;

    if p124 then
        local v136 = EffectMath.Vector(p123, "SpreadAngle");
        local v137 = p126 or v129;
        local v138 = Vector3_FromNormalId_ret:Cross(v137.LookVector);

        if v138.Magnitude < 0.001 then
            v138 = Vector3_FromNormalId_ret:Cross(v137.UpVector);
        end;

        local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
        local v139 = p124:NextNumber(-v136.X, v136.X);
        local v140 = CFrame_fromAxisAngle(Vector3_FromNormalId_ret, (math.rad(v139)));
        local CFrame_fromAxisAngle2 = CFrame.fromAxisAngle;
        local v141 = p124:NextNumber(-v136.Y, v136.Y);
        v133 = v133 * (v140 * CFrame_fromAxisAngle2(v138, (math.rad(v141))));
        local v142 = Get(p123, "ShapeFace");

        if typeof(v142) == "EnumItem" then
            v142 = v142.Name;
        end;

        local v143 = u5[v142] and v142 and v142 or "Outward";

        if v143 == "Inward" or v143 == "InAndOut" and p124:NextInteger(0, 1) == 1 then
            v133 = v133 * CFrame.fromOrientation(0, 3.141592653589793, 0);
        end;
    end;

    if p127 == nil then
        if p125 and Get(p123, "MirrorPaths") ~= false then
            local v144 = v133.Position - (p125:IsA("Attachment") and p125.WorldPosition or p125.Position);

            if v144.Magnitude > 1e-6 then
                p127 = v144.Unit:Dot(v133.RightVector) >= 0;
            else
                p127 = false;
            end;
        else
            p127 = false;
        end;
    end;

    if p127 then
        v133 = v133 * EffectMath.Rotation(EffectMath.Vector(p123, "MirrorRotation", Vector3.new(0, 0, 180)));
    end;

    return v133, v128, v129, p127;
end;

function u1.FollowEnd(p145) -- Line: 215
    -- upvalues: Get (copy), EffectMath (copy)
    local End = p145.End;

    if not (End and End.Parent) then
        return;
    end;

    local v146 = End:IsA("Attachment") and End.WorldPosition or End.Position;
    local Points = p145.Curve.Points;
    local CFrame_new_ret = CFrame.new();
    local T1 = End:FindFirstChild("T1");
    local v147;

    if T1 then
        if T1:IsA("Attachment") then
            v147 = T1.WorldPosition;
        elseif T1:IsA("BasePart") then
            v147 = T1.Position;
        elseif T1:IsA("Vector3Value") then
            v147 = CFrame_new_ret * T1.Value;
        else
            v147 = nil;
        end;
    else
        local v148 = Get(End, "T1");

        if typeof(v148) == "Vector3" then
            v147 = EffectMath.Frame(End) * v148;
        else
            v147 = nil;
        end;
    end;

    Points[#Points - 1] = v147 or v146;
    Points[#Points] = v146;
    p145.Curve:Measure();
end;

local function nodesOf(p149) -- Line: 225
    local v150 = {};

    for i = 1, #p149, 3 do
        local v151 = p149[i + 1];
        local v152 = p149[i - 1];
        local v153 = {
            Position = p149[i]
        };

        if v151 == p149[i] or not v151 then
            v151 = nil;
        end;

        v153.Out = v151;

        if i <= 1 or (v152 == p149[i] or not v152) then
            v152 = nil;
        end;

        v153.In = v152;
        table.insert(v150, v153);
        local _ = i;
    end;

    return v150;
end;

function u1.New(p154, p155, p156, p157, p158) -- Line: 234
    -- upvalues: controls (copy), endOf (copy), u1 (copy), Get (copy), EffectMath (copy), u35 (copy), nodesOf (copy)
    local v159 = controls(p154);
    local v160 = endOf(p154);
    local v161, v162, v163, v164 = u1.Emission(p154, p155, v160, p157, p158);

    if p156 == nil then
        p156 = Get(p154, "ArcSpace") == true;
    end;

    local v165 = {};

    if v159 then
        for i, v in v159 do
            v165[i] = v161 * (v - v159[1]);
        end;
    else
        local v166 = EffectMath.Number(p154, "Length", 12);
        v165 = {
            v161.Position,
            v161 * Vector3.new(0, 0, -v166 / 3),
            v161 * Vector3.new(0, 0, -v166 * 2 / 3),
            v161 * Vector3.new(0, 0, -v166)
        };
    end;

    local v167 = {
        Frame = v161,
        Parent = v162,
        Origin = v163,
        End = v160,
        Valid = v159 ~= nil,
        Mirrored = v164
    };
    local v168 = {
        Points = v165,
        Spans = math.max(1, (#v165 - 1) // 3),
        ArcSpace = p156
    };
    local v169 = setmetatable(v168, u35);
    v169:Measure();
    v167.Curve = v169;

    if v160 then
        u1.FollowEnd(v167);
        local Points = v167.Curve.Points;
        v167.EndAt = { Points[#Points - 1], Points[#Points] };
    end;

    v167.Nodes = nodesOf(v167.Curve.Points);

    return v167;
end;

function u1.Rebase(p170, p171) -- Line: 257
    -- upvalues: nodesOf (copy)
    local Origin = p171.Origin;
    local v172 = Origin * p170.Origin:Inverse();
    local Points = p170.Curve.Points;
    local v173 = #Points;

    for i, v in Points do
        Points[i] = v172 * v;
    end;

    if p171.EndAt then
        local v174 = p171.EndAt[2];
        Points[v173 - 1] = p171.EndAt[1];
        Points[v173] = v174;
        p170.EndAt = p171.EndAt;
    end;

    p170.Frame = v172 * p170.Frame;
    p170.Origin = Origin;
    p170.Nodes = nodesOf(Points);

    if p171.RayScale then
        local v175 = Points[1];

        for i, v in Points do
            Points[i] = v175 + (v - v175) * p171.RayScale;
        end;

        Points[v173] = p171.RayFinish;
        local RayFinish = p171.RayFinish;
        local Hit = p171.Hit;
        p170.RayScale = p171.RayScale;
        p170.RayFinish = RayFinish;
        p170.Hit = Hit;
    end;

    p170.Curve:Measure();
end;

function u1.RaycastTarget(p176, p177, p178, p179) -- Line: 278
    -- upvalues: EffectMath (copy), Get (copy)
    local Points = p176.Curve.Points;
    local v180 = Points[1];
    local v181 = Points[#Points] - v180;

    if v181.Magnitude <= 0.00001 then
        return;
    end;

    local v182 = EffectMath.Sample(Get(p177, "RayLength"), 0, v181.Magnitude, p178:NextNumber());
    local math_clamp_ret = math.clamp(v182, 0.05, 1024);
    local v183 = workspace:Raycast(v180, v181.Unit * math_clamp_ret, p179);
    local v184 = v183 and v183.Position or v180 + v181.Unit * math_clamp_ret;
    local v185 = (v184 - v180).Magnitude / v181.Magnitude;

    for i, v in Points do
        Points[i] = v180 + (v - v180) * v185;
    end;

    Points[#Points] = v184;
    p176.Curve:Measure();
    p176.RayScale = v185;
    p176.RayFinish = v184;
    p176.Hit = v183;
end;

function u1.At(p186, p187) -- Line: 293
    return p186.Curve:At(p187);
end;

function u1.Direction(p188, p189) -- Line: 294
    -- upvalues: u1 (copy)
    local v190 = u1.At(p188, (math.min(1, p189 + 0.001))) - u1.At(p188, (math.max(0, p189 - 0.001)));

    return v190.Magnitude > 1e-6 and v190.Unit or p188.Frame.LookVector;
end;

function u1.Read(p191) -- Line: 298
    -- upvalues: u1 (copy)
    return u1.New(p191, nil);
end;

return u1;