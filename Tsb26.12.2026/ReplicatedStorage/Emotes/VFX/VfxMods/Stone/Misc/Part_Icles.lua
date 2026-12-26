-- ModuleScript: Part_Icles
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Stone/Misc/Part_Icles

-- Decompiled with Potassium's decompiler.

local script_Graph = require(script.Graph);
local script_Range = require(script.Range);
local script_Particles = require(script.Particles);
local script_Flipbook = require(script.Flipbook);
local Parent = script.Parent.Parent;
local RunService = game:GetService("RunService");
local u1 = {
    Beam = {},
    EnabledParts = {}
};
_G.Part_Icles = _G.Part_Icles or {};
_G.Part_Icles.EnableAllowed = _G.Part_Icles.EnableAllowed or true;
local Beam = u1.Beam;

local function keypoints(p2) -- Line: 36
    local v3 = {};
    local v4 = {};

    for i, v in p2.Keypoints do
        v3[i] = v.Time;
        v4[i] = v.Value;
    end;

    return {
        times = v3,
        values = v4,
        count = #v3
    };
end;

local function query(p5, p6, p7) -- Line: 45
    local times = p6.times;
    local values = p6.values;
    local count = p6.count;

    if count == 1 then
        return values[1] + (p7[1] or 0);
    end;

    for i = 1, count - 1 do
        local v8 = times[i];
        local v9 = times[i + 1];

        if v8 <= p5 and p5 <= v9 then
            local v10 = values[i] + (p7[i] or 0);

            return v10 + (values[i + 1] + (p7[i + 1] or 0) - v10) * ((p5 - v8) / (v9 - v8));
        end;

        local _ = i;
    end;

    return values[count] + (p7[count] or 0);
end;

local function querycolor(p11, p12) -- Line: 61
    local times = p12.times;
    local values = p12.values;
    local count = p12.count;

    if count == 1 or p11 <= times[1] then
        return values[1];
    end;

    for i = 1, count - 1 do
        local v13 = times[i];
        local v14 = times[i + 1];

        if v13 <= p11 and p11 <= v14 then
            return values[i]:Lerp(values[i + 1], (p11 - v13) / (v14 - v13));
        end;

        local _ = i;
    end;

    return values[count];
end;

local u15 = setmetatable({}, {
    __mode = "k"
});

local function prepare(p16) -- Line: 76
    -- upvalues: u15 (copy), keypoints (copy)
    local v17 = u15[p16];

    if v17 then
        return v17;
    end;

    local Main = p16.Main;
    local Size = p16.Size;
    local RotationSpeed = p16.RotationSpeed;
    local v18 = {
        Brightness = { Main.Size },
        SizeX = { Size.X.Size },
        SizeY = { Size.Y.Size },
        SizeZ = { Size.Z.Size },
        SpinX = { RotationSpeed.X.Squash },
        SpinY = { RotationSpeed.Y.Squash },
        SpinZ = { RotationSpeed.Z.Squash },
        Speed = { Main.Squash },
        Transparency = { Main.Transparency },
        Color = { Main.Color }
    };

    for _, v in v18 do
        v[2] = keypoints(v[1]);
    end;

    u15[p16] = v18;

    return v18;
end;

local function cloneempty(p19, p20) -- Line: 92
    p20.Archivable = false;
    local v21 = p19:Clone();
    p20.Archivable = true;

    return v21;
end;

local u22 = {
    [Enum.NormalId.Top] = {
        vector = "UpVector",
        multiplier = 1
    },
    [Enum.NormalId.Bottom] = {
        vector = "UpVector",
        multiplier = -1
    },
    [Enum.NormalId.Front] = {
        vector = "LookVector",
        multiplier = 1
    },
    [Enum.NormalId.Back] = {
        vector = "LookVector",
        multiplier = -1
    },
    [Enum.NormalId.Left] = {
        vector = "RightVector",
        multiplier = -1
    },
    [Enum.NormalId.Right] = {
        vector = "RightVector",
        multiplier = 1
    }
};
local u53 = {
    [Enum.ParticleEmitterShape.Box] = function(p23, p24) -- Line: 109
        local v25 = (math.random() * 2 - 1) * p23.Size.X / 2;
        local v26 = (math.random() * 2 - 1) * p23.Size.Y / 2;
        local v27 = (math.random() * 2 - 1) * p23.Size.Z / 2;

        return Vector3.new(v25, v26, v27);
    end,

    [Enum.ParticleEmitterShape.Sphere] = function(p28, p29) -- Line: 115
        local v30 = p28.Size.X / 2;
        local v31 = v30 * p29.ShapePartial;
        local v32 = (math.random() * (v30 ^ 3 - v31 ^ 3) + v31 ^ 3) ^ 0.3333333333333333;
        local v33 = math.random() * 2 * 3.141592653589793;
        local v34 = math.random() * 2 - 1;
        local math_acos_ret = math.acos(v34);
        local v35 = math.sin(math_acos_ret) * math.cos(v33);
        local v36 = math.sin(math_acos_ret) * math.sin(v33);
        local math_cos_ret = math.cos(math_acos_ret);
        local Vector3_new_ret = Vector3.new(v35, v36, math_cos_ret);

        return Vector3_new_ret * v32, CFrame.lookAt(Vector3.new(), -Vector3_new_ret);
    end,

    [Enum.ParticleEmitterShape.Cylinder] = function(p37, p38) -- Line: 130
        local v39 = p37.Size.X / 2;
        local Y = p37.Size.Y;
        local ShapePartial = p38.ShapePartial;
        local math_random_ret = math.random();
        local v40 = math.sqrt(math_random_ret) * (1 - ShapePartial) + ShapePartial;
        local v41 = math.random() * 2 * 3.141592653589793;
        local v42 = v40 * v39 * math.cos(v41);
        local v43 = (math.random() * 2 - 1) * (Y / 2);
        local v44 = v40 * v39 * math.sin(v41);
        local Vector3_new_ret = Vector3.new(v42, v43, v44);
        local v45;

        if math.abs(v43) > Y / 2 - 0.01 then
            local math_sign_ret = math.sign(v43);
            v45 = Vector3.new(0, math_sign_ret, 0);
        else
            v45 = Vector3.new(v42, 0, v44).Unit;
        end;

        return Vector3_new_ret, CFrame.lookAt(Vector3.new(), -v45);
    end,

    [Enum.ParticleEmitterShape.Disc] = function(p46, p47) -- Line: 149
        local v48 = p46.Size.X / 2;
        local ShapePartial = p47.ShapePartial;
        local math_random_ret = math.random();
        local v49 = math.sqrt(math_random_ret) * (1 - ShapePartial) + ShapePartial;
        local v50 = math.random() * 2 * 3.141592653589793;
        local v51 = v49 * v48 * math.cos(v50);
        local v52 = v49 * v48 * math.sin(v50);
        local Vector3_new_ret = Vector3.new(v51, 0, v52);
        local Unit = Vector3_new_ret.Unit;

        return Vector3_new_ret, CFrame.lookAt(Vector3.new(), -Unit);
    end
};

function u1.GetFolder(p54) -- Line: 163
    if workspace.Thrown:FindFirstChild("EmittedPartsUsingPart_icle") then
        return workspace.Thrown.EmittedPartsUsingPart_icle;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "EmittedPartsUsingPart_icle";
    Folder.Parent = workspace.Thrown;

    return Folder;
end;

function Beam.Emit(p55: table, p56: userdata) -- Line: 175
    -- upvalues: script_Graph (copy), keypoints (copy), script_Range (copy), RunService (copy), query (copy)
    if p56:IsA("Beam") and p56:GetAttribute("Transformed") then
        local Factors = p56:FindFirstChild("Factors");

        if not Factors then
            return;
        end;

        local function isStatic(p57) -- Line: 181
            return not p57 or #p57.Keypoints <= 1;
        end;

        local function getStaticValue(p58, p59) -- Line: 186
            if p58 and #p58.Keypoints ~= 0 then
                return p58.Keypoints[1].Value;
            end;

            return p59;
        end;

        local v60;

        if workspace.Thrown:FindFirstChild("EmittedPartsUsingPart_icle") then
            v60 = workspace.Thrown.EmittedPartsUsingPart_icle;
        else
            v60 = Instance.new("Folder");
            v60.Name = "EmittedPartsUsingPart_icle";
            v60.Parent = workspace.Thrown;
        end;

        local Properties = Factors:FindFirstChild("Properties");
        local GraphBlender = Factors:FindFirstChild("GraphBlender");
        local TotalKeyFrames = Factors:FindFirstChild("TotalKeyFrames");
        local LifeTime = Factors:FindFirstChild("LifeTime");
        Factors.Archivable = false;
        local v61 = p56:Clone();
        Factors.Archivable = true;
        local u62 = v61;
        local v63 = {
            Brightness = Properties:FindFirstChild("Brightness"),
            CurveSize0 = Properties:FindFirstChild("CurveSize0"),
            CurveSize1 = Properties:FindFirstChild("CurveSize1"),
            Width0 = Properties:FindFirstChild("Width0"),
            Width1 = Properties:FindFirstChild("Width1"),
            LightEmission = Properties:FindFirstChild("LightEmission"),
            Segments = Properties:FindFirstChild("Segments"),
            TextureLength = Properties:FindFirstChild("TextureLength"),
            TextureSpeed = Properties:FindFirstChild("TextureSpeed")
        };
        local u64 = {};

        for i, v in pairs(v63) do
            if v then
                local Size = v.Size;

                if not Size or #Size.Keypoints <= 1 then
                    local v65 = u62[i];

                    if Size and #Size.Keypoints ~= 0 then
                        v65 = Size.Keypoints[1].Value;
                    end;

                    u62[i] = v65;
                else
                    local v66 = script_Graph.GenerateSeeds(Size, 20);
                    u64[i] = {
                        Points = keypoints(Size),
                        Seed = v66[math.random(1, 20)]
                    };
                end;
            end;
        end;

        local ColorGraphs = GraphBlender:FindFirstChild("ColorGraphs");
        local TransparencyGraphs = GraphBlender:FindFirstChild("TransparencyGraphs");
        local u67 = script_Range.RandomValueFromRange(LifeTime.Lifetime);
        local u68 = {};
        local u69 = {};

        for _, child in pairs(TransparencyGraphs:GetChildren()) do
            table.insert(u68, child);
        end;

        for _, child in pairs(ColorGraphs:GetChildren()) do
            table.insert(u69, child);
        end;

        table.sort(u68, function(p70, p71) -- Line: 257
            return p70.Name < p71.Name;
        end);
        table.sort(u69, function(p72, p73) -- Line: 258
            return p72.Name < p73.Name;
        end);
        local u74 = 1;
        local u75 = u69[u74];
        local u76 = 1;
        local u77 = u68[u76];
        u62.Enabled = true;
        u62.Parent = v60;
        task.spawn(function() -- Line: 273
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u67 (copy), u62 (ref), u77 (ref), u68 (copy), u76 (ref), u75 (ref), u69 (copy), u74 (ref), script_Graph (ref), u64 (copy), query (ref)
            local u78 = tick();
            local u79 = 0;
            local u80 = 100;
            local u81 = 0;
            local u82 = 0;

            if TotalKeyFrames and TotalKeyFrames.Value > 0 then
                u80 = TotalKeyFrames.Value;
            end;

            local u83 = nil;
            u83 = RunService.Heartbeat:Connect(function() -- Line: 286
                -- upvalues: u78 (copy), u67 (ref), u62 (ref), u83 (ref), u80 (ref), u79 (ref), u77 (ref), u82 (ref), u68 (ref), u76 (ref), u75 (ref), u81 (ref), u69 (ref), u74 (ref), script_Graph (ref), u64 (ref), query (ref)
                local v84 = tick() - u78;
                local v85 = v84 / u67;

                if v85 > 1 or not u62.Parent then
                    u83:Disconnect();

                    if u62 and u62.Parent then
                        u62:Destroy();
                    end;

                    return;
                end;

                local math_floor_ret = math.floor(v85 * u80);

                if u79 < math_floor_ret then
                    u79 = math_floor_ret;
                    local v86 = u79 / u80;

                    if u77 and u77.DurationOfBlend then
                        local Value = u77.DurationOfBlend.Value;

                        if u82 + Value < v84 and u68[u76 + 1] then
                            u82 = u82 + Value;
                            u76 = u76 + 1;
                            u77 = u68[u76];
                        end;

                        local Value2 = u75.DurationOfBlend.Value;

                        if u81 + Value2 < v84 and u69[u74 + 1] then
                            u81 = u81 + Value2;
                            u74 = u74 + 1;
                            u75 = u69[u74];
                        end;

                        u62.Transparency = script_Graph.BlendGraphWithTime(u62.Transparency, u77.Transparency.Transparency, u77.BlendSpeed.Transparency, v86);
                        u62.Color = script_Graph.BlendColorGraphWithTime(u62.Color, u75.Color.Color, u75.BlendSpeed.Transparency, v86);
                    end;

                    for i, v in pairs(u64) do
                        u62[i] = query(v86, v.Points, v.Seed);
                    end;
                end;
            end);
        end);
    end;
end;

function Beam.EnableEmit(p87: table, u88: userdata) -- Line: 342
    -- upvalues: Beam (copy)
    if u88:IsA("Beam") and u88:GetAttribute("EmitDelay") then
        task.delay(u88:GetAttribute("EmitDelay"), function() -- Line: 345
            -- upvalues: Beam (ref), u88 (copy)
            Beam:Emit(u88);
        end);
    end;
end;

function u1.Transform(p89: table, p90: userdata) -- Line: 354
    -- upvalues: Parent (copy)
    if not p90:IsA("Beam") then
        if p90:IsA("Part") or p90:IsA("MeshPart") then
            Parent.Layouts.Part.Factors:Clone().Parent = p90;
            p90:SetAttribute("Transformed", true);
            p90:SetAttribute("EmitCount", 0);
            p90:SetAttribute("EmitDuration", 0);
            p90:SetAttribute("EmitDelay", 0);
            p90:SetAttribute("IsEmitter", true);
        end;

        return;
    end;

    Parent.Layouts.Beam.Factors:Clone().Parent = p90;
    p90:SetAttribute("Transformed", true);
    p90:SetAttribute("EmitCount", 1);
    p90:SetAttribute("EmitDuration", 0);
    p90:SetAttribute("EmitDelay", 0);
    p90:SetAttribute("IsEmitter", true);
end;

function u1.Emit(p91: table, u92: userdata, u93: any, p94: any) -- Line: 374
    -- upvalues: prepare (copy), script_Graph (copy), query (copy), script_Range (copy), script_Particles (copy), script_Flipbook (copy), u53 (copy), u22 (copy), RunService (copy), querycolor (copy)
    local v95 = p94 or u92:FindFirstChild("Factors");

    if v95 then
        local v96 = {
            [Enum.NormalId.Top] = u92.CFrame.UpVector,
            [Enum.NormalId.Bottom] = -u92.CFrame.UpVector,
            [Enum.NormalId.Front] = u92.CFrame.LookVector,
            [Enum.NormalId.Back] = -u92.CFrame.LookVector,
            [Enum.NormalId.Left] = -u92.CFrame.RightVector,
            [Enum.NormalId.Right] = u92.CFrame.RightVector
        };
        local u97 = u92:FindFirstChildOfClass("SpecialMesh");
        local u98 = u92:FindFirstChildOfClass("Decal");
        local PartLife = v95:FindFirstChild("PartLife");
        local TotalKeyFrames = v95:FindFirstChild("TotalKeyFrames");
        local MeshFlipbooks = v95:FindFirstChild("MeshFlipbooks");
        local Main = v95:FindFirstChild("Main");
        local VelocityVectored = v95:FindFirstChild("VelocityVectored");
        local Rotation = v95:FindFirstChild("Rotation");
        local X = Rotation:FindFirstChild("X");
        local Y = Rotation:FindFirstChild("Y");
        local Z = Rotation:FindFirstChild("Z");
        local u99 = prepare(v95);
        local u100 = {};

        for i, v in u99 do
            if i ~= "Color" then
                u100[i] = script_Graph.GenerateSeed(v[1]);
            end;
        end;

        local function graph(p101, p102) -- Line: 407
            -- upvalues: query (ref), u99 (copy), u100 (copy)
            return query(p102, u99[p101][2], u100[p101]);
        end;

        local u103 = script_Range.RandomValueFromRange(Main.Lifetime);
        local v104 = script_Range.RandomValueFromRange(X.Rotation);
        local v105 = script_Range.RandomValueFromRange(Y.Rotation);
        local v106 = script_Range.RandomValueFromRange(Z.Rotation);
        u92.Locked = true;
        u92:SetAttribute("IsEmitter", false);

        for _, descendant in u92:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        for _, child in u92:GetChildren() do
            if child:IsA("Attachment") then
                script_Particles.EnableEmitChildrenAndRepeatForAttachments(child);
            end;

            script_Particles.EnableEmitSingle(child);
        end;

        if u98 then
            script_Flipbook.Flip(Main, MeshFlipbooks, u98, u103);
        end;

        local v107 = Main.ShapeInOut == Enum.ParticleEmitterShapeInOut.InAndOut and u53[Main.Shape];

        if v107 then
            local v108, v109 = v107(u92, Main);

            if typeof(v109) == "CFrame" and Main.ShapeStyle == Enum.ParticleEmitterShapeStyle.Surface then
                local v110, v111, v112 = u92.CFrame:ToEulerAnglesXYZ();
                u92:PivotTo(CFrame.new((u92.CFrame * CFrame.new(v108)).Position) * v109 * CFrame.Angles(v110, v111, v112));
            else
                u92:PivotTo(CFrame.new((u92.CFrame * CFrame.new(v108)).Position) * u92.CFrame.Rotation);
            end;
        end;

        if u97 then
            u97.Scale = Vector3.new(0, 0, 0);
        else
            u92.Size = Vector3.new(0, 0, 0);
        end;

        u92.CFrame = u92.CFrame * CFrame.Angles(math.rad(v104), math.rad(v105), (math.rad(v106)));
        local EmissionDirection = Main.EmissionDirection;
        local u113;

        if VelocityVectored.Value == false then
            u113 = v96[EmissionDirection];
        else
            local v114 = u22[EmissionDirection] or u22[Enum.NormalId.Top];
            u113 = u92.CFrame[v114.vector] * v114.multiplier;
        end;

        local SpreadAngle = Main.SpreadAngle;
        local v115, v116;

        if SpreadAngle.X > 0 or SpreadAngle.Y > 0 then
            v115 = (math.random() * 2 - 1) * SpreadAngle.X;
            v116 = (math.random() * 2 - 1) * SpreadAngle.Y;
            u113 = (CFrame.lookAt(Vector3.new(), u113) * CFrame.Angles(math.rad(v115), math.rad(v116), 0)).LookVector;
        else
            v115 = 0;
            v116 = 0;
        end;

        local CFrame_Angles_ret = CFrame.Angles(math.rad(v115), math.rad(v116), 0);
        local Acceleration = Main.Acceleration;
        local u117 = u93 and (u93 and u93.CFrame or CFrame.new()):ToObjectSpace(u92.CFrame) or u92.CFrame;
        task.spawn(function() -- Line: 488
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u103 (copy), PartLife (copy), u92 (copy), query (ref), u99 (copy), u100 (copy), querycolor (ref), Main (copy), u113 (ref), Acceleration (copy), u93 (copy), u117 (ref), u97 (copy), u98 (copy), VelocityVectored (copy), CFrame_Angles_ret (copy), u22 (ref), EmissionDirection (copy)
            local u118 = tick();
            local u119 = 0;
            local u120 = not (TotalKeyFrames and (TotalKeyFrames.Value and TotalKeyFrames.Value > 0)) and 100 or TotalKeyFrames.Value;
            local u121 = nil;
            local u122 = nil;
            local u123 = nil;
            local u124 = nil;
            local u125 = nil;
            local u126 = nil;
            local u127 = nil;
            u127 = RunService.Heartbeat:Connect(function(p128) -- Line: 498
                -- upvalues: u118 (copy), u103 (ref), u119 (ref), u120 (ref), PartLife (ref), u92 (ref), u127 (ref), query (ref), u99 (ref), u100 (ref), querycolor (ref), Main (ref), u113 (ref), Acceleration (ref), u93 (ref), u117 (ref), u121 (ref), u122 (ref), u97 (ref), u123 (ref), u98 (ref), u124 (ref), u125 (ref), u126 (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u22 (ref), EmissionDirection (ref)
                local v129 = (tick() - u118) / u103;

                if v129 >= 1 or u120 <= u119 then
                    if PartLife == nil then
                        u92:Destroy();
                    else
                        task.delay(PartLife.Value or 0, function() -- Line: 504
                            -- upvalues: u92 (ref)
                            u92:Destroy();
                        end);
                    end;

                    u127:Disconnect();

                    return;
                end;

                local math_floor_ret = math.floor(v129 * u120);

                if u119 < math_floor_ret then
                    u119 = math_floor_ret;
                    local v130 = query(v129, u99.Brightness[2], u100.Brightness);
                    local v131 = query(v129, u99.Transparency[2], u100.Transparency);
                    local v132 = querycolor(v129, u99.Color[2]);
                    local v133 = u113 * (query(v129, u99.Speed[2], u100.Speed) * math.exp(-Main.Drag * v129)) * u103 / 10 + Acceleration * v129 * u103 / 10;
                    local CFrame_Angles = CFrame.Angles;
                    local v134 = query(v129, u99.SpinX[2], u100.SpinX);
                    local math_rad_ret = math.rad(v134);
                    local v135 = query(v129, u99.SpinY[2], u100.SpinY);
                    local math_rad_ret2 = math.rad(v135);
                    local v136 = query(v129, u99.SpinZ[2], u100.SpinZ);
                    local v137 = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v136)));
                    local v138 = u93 and u93.CFrame or CFrame.new();
                    u117 = CFrame.new(v138:VectorToObjectSpace(v133)) * u117;
                    local v139 = v138 * u117 * v137;

                    if v139 ~= u121 then
                        u121 = v139;
                        u92.CFrame = v139;
                    end;

                    local v140 = query(v129, u99.SizeX[2], u100.SizeX);
                    local v141 = query(v129, u99.SizeY[2], u100.SizeY);
                    local v142 = query(v129, u99.SizeZ[2], u100.SizeZ);
                    local Vector3_new_ret = Vector3.new(v140, v141, v142);

                    if Vector3_new_ret ~= u122 then
                        u122 = Vector3_new_ret;

                        if u97 then
                            u97.Scale = Vector3_new_ret;
                        else
                            u92.Size = Vector3_new_ret;
                        end;
                    end;

                    if v131 ~= u123 then
                        u123 = v131;

                        if u98 then
                            u98.Transparency = v131;
                        else
                            u92.Transparency = v131;
                        end;
                    end;

                    if u98 then
                        local v143 = v132.R * 255 * v130;
                        local v144 = v132.G * 255 * v130;
                        local v145 = v132.B * 255 * v130;

                        if v143 ~= u124 or (v144 ~= u125 or v145 ~= u126) then
                            u124 = v143;
                            u125 = v144;
                            u126 = v145;
                            u98.Color3 = Color3.fromRGB(v143, v144, v145);
                        end;
                    else
                        u92.Color = v132;
                    end;

                    if VelocityVectored.Value == true then
                        local v146 = u22[EmissionDirection] or u22[Enum.NormalId.Top];
                        u113 = (v139 * CFrame_Angles_ret)[v146.vector] * v146.multiplier;
                    end;
                end;
            end);
        end);
    end;
end;

function u1.Enable(u147: table, u148: userdata, u149: any) -- Line: 577
    -- upvalues: u1 (copy)
    if u148:FindFirstChild("Factors") then
        _G.Part_Icles.EnableAllowed = false;
        local Factors = u148:FindFirstChild("Factors");
        local Main = Factors:FindFirstChild("Main");
        local Enabled = Factors:FindFirstChild("Enabled");
        local EnableWithRespectToEnable = Factors:FindFirstChild("EnableWithRespectToEnable");
        local Folder = u1:GetFolder();

        if u147.EnabledParts[u148] then
            task.cancel(u147.EnabledParts[u148]);
            u147.EnabledParts[u148] = nil;
        end;

        u147.EnabledParts[u148] = task.spawn(function() -- Line: 593
            -- upvalues: u147 (copy), u148 (ref), Enabled (copy), EnableWithRespectToEnable (copy), u149 (copy), Folder (copy), Main (copy), Factors (copy)
            local function cleanup() -- Line: 595
                -- upvalues: u147 (ref), u148 (ref)
                _G.Part_Icles.EnableAllowed = true;
                u147.EnabledParts[u148] = nil;
            end;

            if not Enabled.Value then
                _G.Part_Icles.EnableAllowed = true;
                u147.EnabledParts[u148] = nil;

                return;
            end;

            if EnableWithRespectToEnable and EnableWithRespectToEnable.Value == true then
                while Enabled.Value == true do
                    u148 = u148:Clone();
                    u147:Emit(u148, u149);
                    u148.Parent = Folder;
                    task.wait(1 / Main.Rate);
                end;

                _G.Part_Icles.EnableAllowed = true;
            else
                while Enabled.Value == true do
                    local v150 = Factors;
                    v150.Archivable = false;
                    local v151 = u148:Clone();
                    v150.Archivable = true;
                    u147:Emit(v151, u149, Factors);
                    v151.Parent = Folder;
                    task.wait(1 / Main.Rate);
                end;

                _G.Part_Icles.EnableAllowed = true;
            end;

            _G.Part_Icles.EnableAllowed = true;
            u147.EnabledParts[u148] = nil;
        end);
    end;
end;

function u1.EnableEmitChildren(u152, u153) -- Line: 628
    -- upvalues: Beam (copy)
    for _, child in u153:GetChildren() do
        if child:GetAttribute("Transformed") then
            local Factors = child:FindFirstChild("Factors");

            if Factors then
                if child:IsA("Beam") then
                    Beam:EnableEmit(child);
                else
                    local v154 = child:GetAttribute("EmitCount") or 0;
                    local v155 = child:GetAttribute("EmitDelay") or 0;
                    local u156 = child:GetAttribute("EmitDuration") or 0;
                    local Enabled = Factors:FindFirstChild("Enabled");
                    local Folder = u152:GetFolder();
                    local u157 = child;
                    local u158 = {};

                    for i = 1, v154 do
                        Factors.Archivable = false;
                        local v159 = u157:Clone();
                        Factors.Archivable = true;
                        u158[i] = v159;
                        local _ = i;
                    end;

                    task.delay(v155, function() -- Line: 647
                        -- upvalues: u158 (copy), u152 (copy), u153 (copy), Factors (copy), u157 (copy), Folder (copy), u156 (copy), Enabled (copy), u157 (copy)
                        for _, v in u158 do
                            u152:Emit(v, u153, Factors);
                            u152:EnableEmitChildren(v, u157);
                            v.Parent = Folder;
                        end;

                        if u156 > 0 then
                            Enabled.Value = true;
                            u152:Enable(u157, u153);
                            task.wait(u156);
                            Enabled.Value = false;
                        end;
                    end);
                end;
            end;
        end;
    end;
end;

function u1.EnableEmit(u160, u161, p162) -- Line: 665
    -- upvalues: Beam (copy)
    local Factors = u161:FindFirstChild("Factors");

    if Factors then
        if u161:IsA("Beam") then
            Beam:EnableEmit(u161);

            return;
        end;

        local v163 = u161:GetAttribute("EmitCount") or 0;
        local v164 = u161:GetAttribute("EmitDelay") or 0;
        local u165 = u161:GetAttribute("EmitDuration") or 0;
        local Enabled = Factors:FindFirstChild("Enabled");
        local Folder = u160:GetFolder();
        local u166 = {};

        for i = 1, v163 do
            Factors.Archivable = false;
            local v167 = u161:Clone();
            Factors.Archivable = true;
            u166[i] = v167;
            local _ = i;
        end;

        task.delay(v164, function() -- Line: 681
            -- upvalues: u166 (copy), u160 (copy), Factors (copy), Folder (copy), u165 (copy), Enabled (copy), u161 (copy)
            for _, v in u166 do
                u160:Emit(v, nil, Factors);
                v.Parent = Folder;
                u160:EnableEmitChildren(v);
            end;

            if u165 > 0 then
                Enabled.Value = true;
                u160:Enable(u161);
                task.wait(u165);
                Enabled.Value = false;
            end;
        end);
    end;
end;

function u1._emitAny(p168: table, p169: userdata) -- Line: 698
    -- upvalues: script_Particles (copy)
    if not p169:GetAttribute("Transformed") then
        return;
    end;

    p168:EnableEmit(p169, true);

    for _, child in p169:GetChildren() do
        if child:GetAttribute("Transformed") then
            p168:EnableEmit(child, true);
        elseif child:IsA("BasePart") then
            script_Particles.EnableEmit(child);
        end;
    end;
end;

function u1._RecurCheck(p170: table, p171: userdata) -- Line: 719
    for _, child in p171:GetChildren() do
        if child:GetAttribute("Transformed") then
            p170:EnableEmit(child, true);
        else
            p170:_RecurCheck(child);
        end;
    end;
end;

function u1.AbsoluteEmit(p172: table, p173: userdata) -- Line: 729
    if p173:GetAttribute("Transformed") then
        p172:_emitAny(p173);

        return;
    end;

    p172:_RecurCheck(p173);
end;

return u1;