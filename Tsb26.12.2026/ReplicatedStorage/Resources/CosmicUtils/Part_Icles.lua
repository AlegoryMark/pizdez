-- ModuleScript: Part_Icles
-- Path: ReplicatedStorage/Resources/CosmicUtils/Part_Icles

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

local function is_alive(p2) -- Line: 36
    local v3 = p2 and p2.Parent and p2:IsDescendantOf(game);

    return v3;
end;

local u4 = {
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
local u35 = {
    [Enum.ParticleEmitterShape.Box] = function(p5, p6) -- Line: 50
        local v7 = (math.random() * 2 - 1) * p5.Size.X / 2;
        local v8 = (math.random() * 2 - 1) * p5.Size.Y / 2;
        local v9 = (math.random() * 2 - 1) * p5.Size.Z / 2;

        return Vector3.new(v7, v8, v9);
    end,

    [Enum.ParticleEmitterShape.Sphere] = function(p10, p11) -- Line: 56
        local v12 = p10.Size.X / 2;
        local v13 = v12 * p11.ShapePartial;
        local v14 = (math.random() * (v12 ^ 3 - v13 ^ 3) + v13 ^ 3) ^ 0.3333333333333333;
        local v15 = math.random() * 2 * 3.141592653589793;
        local v16 = math.random() * 2 - 1;
        local math_acos_ret = math.acos(v16);
        local v17 = math.sin(math_acos_ret) * math.cos(v15);
        local v18 = math.sin(math_acos_ret) * math.sin(v15);
        local math_cos_ret = math.cos(math_acos_ret);
        local Vector3_new_ret = Vector3.new(v17, v18, math_cos_ret);

        return Vector3_new_ret * v14, CFrame.lookAt(Vector3.new(), -Vector3_new_ret);
    end,

    [Enum.ParticleEmitterShape.Cylinder] = function(p19, p20) -- Line: 71
        local v21 = p19.Size.X / 2;
        local Y = p19.Size.Y;
        local ShapePartial = p20.ShapePartial;
        local math_random_ret = math.random();
        local v22 = math.sqrt(math_random_ret) * (1 - ShapePartial) + ShapePartial;
        local v23 = math.random() * 2 * 3.141592653589793;
        local v24 = v22 * v21 * math.cos(v23);
        local v25 = (math.random() * 2 - 1) * (Y / 2);
        local v26 = v22 * v21 * math.sin(v23);
        local Vector3_new_ret = Vector3.new(v24, v25, v26);
        local v27;

        if math.abs(v25) > Y / 2 - 0.01 then
            local math_sign_ret = math.sign(v25);
            v27 = Vector3.new(0, math_sign_ret, 0);
        else
            v27 = Vector3.new(v24, 0, v26).Unit;
        end;

        return Vector3_new_ret, CFrame.lookAt(Vector3.new(), -v27);
    end,

    [Enum.ParticleEmitterShape.Disc] = function(p28, p29) -- Line: 90
        local v30 = p28.Size.X / 2;
        local ShapePartial = p29.ShapePartial;
        local math_random_ret = math.random();
        local v31 = math.sqrt(math_random_ret) * (1 - ShapePartial) + ShapePartial;
        local v32 = math.random() * 2 * 3.141592653589793;
        local v33 = v31 * v30 * math.cos(v32);
        local v34 = v31 * v30 * math.sin(v32);
        local Vector3_new_ret = Vector3.new(v33, 0, v34);
        local Unit = Vector3_new_ret.Unit;

        return Vector3_new_ret, CFrame.lookAt(Vector3.new(), -Unit);
    end
};

function u1.GetFolder(p36) -- Line: 104
    if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
        return workspace.Terrain.EmittedPartsUsingPart_icle;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "EmittedPartsUsingPart_icle";
    Folder.Parent = workspace.Terrain;

    return Folder;
end;

function Beam.Emit(p37: table, p38: userdata) -- Line: 116
    -- upvalues: script_Graph (copy), script_Range (copy), RunService (copy)
    if p38:IsA("Beam") and p38:GetAttribute("Transformed") then
        local Factors = p38:FindFirstChild("Factors");

        if not Factors then
            return;
        end;

        local function isStatic(p39) -- Line: 122
            return not p39 or #p39.Keypoints <= 1;
        end;

        local function getStaticValue(p40, p41) -- Line: 127
            if p40 and #p40.Keypoints ~= 0 then
                return p40.Keypoints[1].Value;
            end;

            return p41;
        end;

        local v42;

        if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
            v42 = workspace.Terrain.EmittedPartsUsingPart_icle;
        else
            v42 = Instance.new("Folder");
            v42.Name = "EmittedPartsUsingPart_icle";
            v42.Parent = workspace.Terrain;
        end;

        local Properties = Factors:FindFirstChild("Properties");
        local GraphBlender = Factors:FindFirstChild("GraphBlender");
        local TotalKeyFrames = Factors:FindFirstChild("TotalKeyFrames");
        local LifeTime = Factors:FindFirstChild("LifeTime");
        local u43 = p38:Clone();
        local v44 = {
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
        local u45 = {};

        for i, v in pairs(v44) do
            if v then
                local Size = v.Size;

                if not Size or #Size.Keypoints <= 1 then
                    local v46 = u43[i];

                    if Size and #Size.Keypoints ~= 0 then
                        v46 = Size.Keypoints[1].Value;
                    end;

                    u43[i] = v46;
                else
                    u45[i] = {
                        Sequence = Size,
                        Seed = script_Graph.GenerateSeeds(Size, 20)[math.random(1, 20)]
                    };
                end;
            end;
        end;

        local ColorGraphs = GraphBlender:FindFirstChild("ColorGraphs");
        local TransparencyGraphs = GraphBlender:FindFirstChild("TransparencyGraphs");
        local u47 = script_Range.RandomValueFromRange(LifeTime.Lifetime);
        local u48 = {};
        local u49 = {};

        for _, child in pairs(TransparencyGraphs:GetChildren()) do
            table.insert(u48, child);
        end;

        for _, child in pairs(ColorGraphs:GetChildren()) do
            table.insert(u49, child);
        end;

        table.sort(u48, function(p50, p51) -- Line: 198
            return p50.Name < p51.Name;
        end);
        table.sort(u49, function(p52, p53) -- Line: 199
            return p52.Name < p53.Name;
        end);
        local u54 = 1;
        local u55 = u49[u54];
        local u56 = 1;
        local u57 = u48[u56];
        u43.Enabled = true;
        u43.Parent = v42;
        task.spawn(function() -- Line: 214
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u47 (copy), u43 (ref), u57 (ref), u55 (ref), u48 (copy), u56 (ref), u49 (copy), u54 (ref), script_Graph (ref), u45 (copy)
            local u58 = tick();
            local u59 = 0;
            local u60 = 100;
            local u61 = 0;
            local u62 = 0;

            if TotalKeyFrames and TotalKeyFrames.Value > 0 then
                u60 = TotalKeyFrames.Value;
            end;

            local u63 = nil;
            u63 = RunService.Heartbeat:Connect(function() -- Line: 227
                -- upvalues: u58 (copy), u47 (ref), u43 (ref), u63 (ref), u60 (ref), u59 (ref), u57 (ref), u55 (ref), u62 (ref), u48 (ref), u56 (ref), u61 (ref), u49 (ref), u54 (ref), script_Graph (ref), u45 (ref)
                local v64 = tick() - u58;
                local v65 = v64 / u47;

                if v65 > 1 or not (u43.Parent and u43:IsDescendantOf(workspace)) then
                    u63:Disconnect();

                    if u43 and u43.Parent then
                        u43:Destroy();
                    end;

                    return;
                end;

                local math_floor_ret = math.floor(v65 * u60);

                if u59 < math_floor_ret then
                    u59 = math_floor_ret;
                    local v66 = u59 / u60;
                    local v67 = u57 and u57:FindFirstChild("DurationOfBlend");
                    local v68 = u55 and u55:FindFirstChild("DurationOfBlend");

                    if v67 and v68 then
                        local Value = v67.Value;

                        if u62 + Value < v64 and u48[u56 + 1] then
                            u62 = u62 + Value;
                            u56 = u56 + 1;
                            u57 = u48[u56];
                        end;

                        local Value2 = v68.Value;

                        if u61 + Value2 < v64 and u49[u54 + 1] then
                            u61 = u61 + Value2;
                            u54 = u54 + 1;
                            u55 = u49[u54];
                        end;

                        local Transparency = u57:FindFirstChild("Transparency");
                        local BlendSpeed = u57:FindFirstChild("BlendSpeed");
                        local Color = u55:FindFirstChild("Color");
                        local BlendSpeed2 = u55:FindFirstChild("BlendSpeed");

                        if Transparency and BlendSpeed then
                            u43.Transparency = script_Graph.BlendGraphWithTime(u43.Transparency, Transparency.Transparency, BlendSpeed.Transparency, v66);
                        end;

                        if Color and BlendSpeed2 then
                            u43.Color = script_Graph.BlendColorGraphWithTime(u43.Color, Color.Color, BlendSpeed2.Transparency, v66);
                        end;
                    end;

                    for i, v in pairs(u45) do
                        u43[i] = script_Graph.QueryPointsWithTime(v66, v.Sequence, v.Seed);
                    end;
                end;
            end);
        end);
    end;
end;

function Beam.EnableEmit(p69: table, u70: userdata) -- Line: 294
    -- upvalues: Beam (copy)
    if u70:IsA("Beam") and u70:GetAttribute("EmitDelay") then
        task.delay(u70:GetAttribute("EmitDelay"), function() -- Line: 297
            -- upvalues: Beam (ref), u70 (copy)
            Beam:Emit(u70);
        end);
    end;
end;

function u1.Transform(p71: table, p72: userdata) -- Line: 306
    -- upvalues: Parent (copy)
    if not p72:IsA("Beam") then
        if p72:IsA("Part") or p72:IsA("MeshPart") then
            Parent.Layouts.Part.Factors:Clone().Parent = p72;
            p72:SetAttribute("Transformed", true);
            p72:SetAttribute("EmitCount", 0);
            p72:SetAttribute("EmitDuration", 0);
            p72:SetAttribute("EmitDelay", 0);
            p72:SetAttribute("IsEmitter", true);
        end;

        return;
    end;

    Parent.Layouts.Beam.Factors:Clone().Parent = p72;
    p72:SetAttribute("Transformed", true);
    p72:SetAttribute("EmitCount", 1);
    p72:SetAttribute("EmitDuration", 0);
    p72:SetAttribute("EmitDelay", 0);
    p72:SetAttribute("IsEmitter", true);
end;

function u1.Emit(p73: table, u74: userdata, u75: any) -- Line: 326
    -- upvalues: script_Graph (copy), script_Range (copy), script_Particles (copy), script_Flipbook (copy), u35 (copy), u4 (copy), RunService (copy)
    if u74:FindFirstChild("Factors") then
        local v76 = {
            [Enum.NormalId.Top] = u74.CFrame.UpVector,
            [Enum.NormalId.Bottom] = -u74.CFrame.UpVector,
            [Enum.NormalId.Front] = u74.CFrame.LookVector,
            [Enum.NormalId.Back] = -u74.CFrame.LookVector,
            [Enum.NormalId.Left] = -u74.CFrame.RightVector,
            [Enum.NormalId.Right] = u74.CFrame.RightVector
        };
        local u77 = u74:FindFirstChildOfClass("SpecialMesh");
        local u78 = u74:FindFirstChildOfClass("Decal");
        local Factors = u74:FindFirstChild("Factors");
        local TotalKeyFrames = Factors:FindFirstChild("TotalKeyFrames");
        local MeshFlipbooks = Factors:FindFirstChild("MeshFlipbooks");
        local Main = Factors:FindFirstChild("Main");
        local VelocityVectored = Factors:FindFirstChild("VelocityVectored");
        local Main2 = Factors:FindFirstChild("Main");
        local Size = Factors:FindFirstChild("Size");
        local X = Size:FindFirstChild("X");
        local Y = Size:FindFirstChild("Y");
        local Z = Size:FindFirstChild("Z");
        local Rotation = Factors:FindFirstChild("Rotation");
        local X2 = Rotation:FindFirstChild("X");
        local Y2 = Rotation:FindFirstChild("Y");
        local Z2 = Rotation:FindFirstChild("Z");
        local RotationSpeed = Factors:FindFirstChild("RotationSpeed");
        local X3 = RotationSpeed:FindFirstChild("X");
        local Y3 = RotationSpeed:FindFirstChild("Y");
        local Z3 = RotationSpeed:FindFirstChild("Z");
        local Main3 = Factors:FindFirstChild("Main");
        local v79 = script_Graph.GenerateSeeds(Main2.Size, 20);
        local v80 = script_Graph.GenerateSeeds(X.Size, 20);
        local v81 = script_Graph.GenerateSeeds(Y.Size, 20);
        local v82 = script_Graph.GenerateSeeds(Z.Size, 20);
        local v83 = script_Graph.GenerateSeeds(X3.Squash, 20);
        local v84 = script_Graph.GenerateSeeds(Y3.Squash, 20);
        local v85 = script_Graph.GenerateSeeds(Z3.Squash, 20);
        local v86 = script_Graph.GenerateSeeds(Main3.Squash, 20);
        local v87 = script_Graph.GenerateSeeds(Main.Transparency, 20);
        local math_random_ret = math.random(1, 20);
        local u88 = v79[math_random_ret];
        local u89 = v80[math_random_ret];
        local u90 = v81[math_random_ret];
        local u91 = v82[math_random_ret];
        local u92 = v83[math_random_ret];
        local u93 = v84[math_random_ret];
        local u94 = v85[math_random_ret];
        local u95 = v86[math_random_ret];
        local u96 = v87[math_random_ret];
        local u97 = script_Range.RandomValueFromRange(Main.Lifetime);
        local v98 = script_Range.RandomValueFromRange(X2.Rotation);
        local v99 = script_Range.RandomValueFromRange(Y2.Rotation);
        local v100 = script_Range.RandomValueFromRange(Z2.Rotation);
        u74.Locked = true;
        u74:SetAttribute("IsEmitter", false);

        for _, descendant in u74:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        for _, child in u74:GetChildren() do
            if child:IsA("Attachment") then
                script_Particles.EnableEmitChildrenAndRepeatForAttachments(child);
            end;

            script_Particles.EnableEmitSingle(child);
        end;

        if u78 then
            script_Flipbook.Flip(Main, MeshFlipbooks, u78, u97);
        end;

        local v101 = Main.ShapeInOut == Enum.ParticleEmitterShapeInOut.InAndOut and u35[Main.Shape];

        if v101 then
            local v102, v103 = v101(u74, Main);

            if typeof(v103) == "CFrame" and Main.ShapeStyle == Enum.ParticleEmitterShapeStyle.Surface then
                local v104, v105, v106 = u74.CFrame:ToEulerAnglesXYZ();
                u74:PivotTo(CFrame.new((u74.CFrame * CFrame.new(v102)).Position) * v103 * CFrame.Angles(v104, v105, v106));
            else
                u74:PivotTo(CFrame.new((u74.CFrame * CFrame.new(v102)).Position) * u74.CFrame.Rotation);
            end;
        end;

        if u77 then
            u77.Scale = Vector3.new(0, 0, 0);
        else
            u74.Size = Vector3.new(0, 0, 0);
        end;

        u74.CFrame = u74.CFrame * CFrame.Angles(math.rad(v98), math.rad(v99), (math.rad(v100)));
        local Position = u74.Position;
        local EmissionDirection = Main.EmissionDirection;
        local u107;

        if VelocityVectored.Value == false then
            u107 = v76[EmissionDirection];
        else
            local v108 = u4[EmissionDirection] or u4[Enum.NormalId.Top];
            u107 = u74.CFrame[v108.vector] * v108.multiplier;
        end;

        local SpreadAngle = Main.SpreadAngle;
        local v109, v110;

        if SpreadAngle.X > 0 or SpreadAngle.Y > 0 then
            v109 = (math.random() * 2 - 1) * SpreadAngle.X;
            v110 = (math.random() * 2 - 1) * SpreadAngle.Y;
            u107 = (CFrame.lookAt(Vector3.new(), u107) * CFrame.Angles(math.rad(v109), math.rad(v110), 0)).LookVector;
        else
            v109 = 0;
            v110 = 0;
        end;

        local CFrame_Angles_ret = CFrame.Angles(math.rad(v109), math.rad(v110), 0);
        local _ = u107 * script_Graph.QueryPointsWithTime(0.1, Main3.Squash, u95);
        local Acceleration = Main.Acceleration;
        local u111 = u75 and (u75 and u75.CFrame or CFrame.new()):ToObjectSpace(u74.CFrame) or u74.CFrame;
        task.spawn(function() -- Line: 478
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u97 (copy), u74 (copy), Factors (copy), script_Graph (ref), Main2 (copy), u88 (copy), X (copy), u89 (copy), Y (copy), u90 (copy), Z (copy), u91 (copy), X3 (copy), u92 (copy), Y3 (copy), u93 (copy), Z3 (copy), u94 (copy), Main3 (copy), u95 (copy), Main (copy), u96 (copy), Acceleration (copy), Position (ref), u107 (ref), u75 (copy), u111 (ref), u77 (copy), u78 (copy), VelocityVectored (copy), CFrame_Angles_ret (copy), u4 (ref), EmissionDirection (copy)
            local u112 = tick();
            local u113 = 0;
            local u114 = not (TotalKeyFrames and (TotalKeyFrames.Value and TotalKeyFrames.Value > 0)) and 100 or TotalKeyFrames.Value;
            local u115 = nil;
            u115 = RunService.Heartbeat:Connect(function(p116) -- Line: 487
                -- upvalues: u112 (copy), u97 (ref), u74 (ref), u115 (ref), u113 (ref), u114 (ref), Factors (ref), script_Graph (ref), Main2 (ref), u88 (ref), X (ref), u89 (ref), Y (ref), u90 (ref), Z (ref), u91 (ref), X3 (ref), u92 (ref), Y3 (ref), u93 (ref), Z3 (ref), u94 (ref), Main3 (ref), u95 (ref), Main (ref), u96 (ref), Acceleration (ref), Position (ref), u107 (ref), u75 (ref), u111 (ref), u77 (ref), u78 (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u4 (ref), EmissionDirection (ref)
                local v117 = (tick() - u112) / u97;

                if not (u74.Parent and u74:IsDescendantOf(workspace)) then
                    u115:Disconnect();

                    return;
                end;

                if v117 < 1 and u114 > u113 then
                    local math_floor_ret = math.floor(v117 * u114);

                    if u113 < math_floor_ret then
                        u113 = math_floor_ret;
                        local v118 = script_Graph.QueryPointsWithTime(v117, Main2.Size, u88);
                        local v119 = script_Graph.QueryPointsWithTime(v117, X.Size, u89);
                        local v120 = script_Graph.QueryPointsWithTime(v117, Y.Size, u90);
                        local v121 = script_Graph.QueryPointsWithTime(v117, Z.Size, u91);
                        local v122 = script_Graph.QueryPointsWithTime(v117, X3.Squash, u92);
                        local v123 = script_Graph.QueryPointsWithTime(v117, Y3.Squash, u93);
                        local v124 = script_Graph.QueryPointsWithTime(v117, Z3.Squash, u94);
                        local v125 = script_Graph.QueryPointsWithTime(v117, Main3.Squash, u95);
                        local v126 = script_Graph.QueryPointsWithTime(v117, Main.Transparency, u96);
                        local v127 = script_Graph.QueryColorPointWithTime(v117, Main.Color);
                        local v128 = Position + u107 * (v125 * math.exp(-Main.Drag * v117)) * u97 / 10 + Acceleration * v117 * u97 / 10;
                        local CFrame_Angles_ret2 = CFrame.Angles(math.rad(v122), math.rad(v123), (math.rad(v124)));
                        local v129 = u75 and u75.CFrame or CFrame.new();
                        local v130 = v129:VectorToObjectSpace(v128 - Position);
                        u111 = CFrame.new(v130) * u111;
                        u74.CFrame = v129 * u111;
                        u74.CFrame = u74.CFrame * CFrame_Angles_ret2;
                        Position = u74.Position;

                        if u77 then
                            u77.Scale = Vector3.new(v119, v120, v121);
                        else
                            u74.Size = Vector3.new(v119, v120, v121);
                        end;

                        if u78 then
                            u78.Transparency = v126;
                            u78.Color3 = Color3.fromRGB(v127.R * 255 * v118, v127.G * 255 * v118, v127.B * 255 * v118);
                        else
                            u74.Transparency = v126;
                            u74.Color = v127;
                        end;

                        if VelocityVectored.Value == true then
                            local v131 = u4[EmissionDirection] or u4[Enum.NormalId.Top];
                            u107 = (u74.CFrame * CFrame_Angles_ret)[v131.vector] * v131.multiplier;
                        end;
                    end;

                    return;
                end;

                local PartLife = Factors:FindFirstChild("PartLife");

                if PartLife == nil then
                    u74:Destroy();
                else
                    task.delay(PartLife.Value or 0, function() -- Line: 501
                        -- upvalues: u74 (ref)
                        if u74 and u74.Parent then
                            u74:Destroy();
                        end;
                    end);
                end;

                u115:Disconnect();
            end);
        end);
    end;
end;

function u1.Enable(u132: table, u133: userdata, u134: any) -- Line: 593
    -- upvalues: u1 (copy)
    if not u133:FindFirstChild("Factors") then
        warn(u133.Name .. "- is not Transformed");

        return;
    end;

    _G.Part_Icles.EnableAllowed = false;
    local Factors = u133:FindFirstChild("Factors");
    local u135;

    if Factors then
        u135 = Factors:FindFirstChild("Main");
    else
        u135 = Factors;
    end;

    if Factors then
        Factors = Factors:FindFirstChild("Enabled");
    end;

    if not (u135 and Factors) then
        _G.Part_Icles.EnableAllowed = true;

        return;
    end;

    local Folder = u1:GetFolder();

    if u132.EnabledParts[u133] then
        task.cancel(u132.EnabledParts[u133]);
        u132.EnabledParts[u133] = nil;
    end;

    u132.EnabledParts[u133] = task.spawn(function() -- Line: 609
        -- upvalues: u132 (copy), u133 (copy), Factors (copy), u134 (copy), Folder (copy), u135 (copy)
        local function cleanup() -- Line: 610
            -- upvalues: u132 (ref), u133 (ref)
            _G.Part_Icles.EnableAllowed = true;
            u132.EnabledParts[u133] = nil;
        end;

        while Factors.Value == true do
            local v136 = u133;
            local v137 = v136 and v136.Parent and v136:IsDescendantOf(game);

            if not v137 then
                break;
            end;

            local v138 = u133:Clone();
            u132:Emit(v138, u134);
            v138.Parent = Folder;
            task.wait(1 / math.max(u135.Rate, 0.001));
        end;

        _G.Part_Icles.EnableAllowed = true;
        u132.EnabledParts[u133] = nil;
    end);
end;

function u1.EnableEmitChildren(u139, u140) -- Line: 626
    -- upvalues: Beam (copy)
    if not u140 then
        return;
    end;

    task.spawn(function() -- Line: 630
        -- upvalues: u140 (copy), Beam (ref), u139 (copy)
        if not u140 then
            return;
        end;

        for _, child in u140:GetChildren() do
            if child:GetAttribute("Transformed") then
                local Factors = child:FindFirstChild("Factors");

                if Factors then
                    if child:IsA("Beam") then
                        Beam:EnableEmit(child);
                    else
                        local v141 = child:GetAttribute("EmitCount") or 0;
                        local v142 = child:GetAttribute("EmitDelay") or 0;
                        local u143 = child:GetAttribute("EmitDuration") or 0;
                        local Enabled = Factors:FindFirstChild("Enabled");
                        local Folder = u139:GetFolder();
                        local u144 = child;
                        local u145 = {};

                        for i = 1, v141 do
                            u145[i] = u144:Clone();
                            local _ = i;
                        end;

                        task.delay(v142, function() -- Line: 651
                            -- upvalues: u144 (copy), u145 (copy), u139 (ref), u140 (ref), u144 (copy), Folder (copy), u143 (copy), Enabled (copy)
                            local v146 = u144;
                            local v147 = v146 and v146.Parent and v146:IsDescendantOf(game);

                            if not v147 then
                                for _, v in u145 do
                                    v:Destroy();
                                end;

                                return;
                            end;

                            for _, v in u145 do
                                u139:Emit(v, u140);
                                u139:EnableEmitChildren(v, u144);
                                v.Parent = Folder;
                            end;

                            if u143 > 0 and Enabled then
                                Enabled.Value = true;
                                u139:Enable(u144, u140);
                                task.wait(u143);

                                if Enabled.Parent then
                                    Enabled.Value = false;
                                end;
                            end;
                        end);
                    end;
                end;
            end;
        end;
    end);
end;

function u1.EnableEmit(u148, u149, p150) -- Line: 678
    -- upvalues: Beam (copy)
    local Factors = u149:FindFirstChild("Factors");

    if Factors then
        if u149:IsA("Beam") then
            Beam:EnableEmit(u149);

            return;
        end;

        local v151 = u149:GetAttribute("EmitCount") or 0;
        local v152 = u149:GetAttribute("EmitDelay") or 0;
        local u153 = u149:GetAttribute("EmitDuration") or 0;
        local Enabled = Factors:FindFirstChild("Enabled");
        local Folder = u148:GetFolder();
        local u154 = {};

        for i = 1, v151 do
            u154[i] = u149:Clone();
            local _ = i;
        end;

        task.delay(v152, function() -- Line: 694
            -- upvalues: u149 (copy), u154 (copy), u148 (copy), Folder (copy), u153 (copy), Enabled (copy)
            local v155 = u149;
            local v156 = v155 and v155.Parent and v155:IsDescendantOf(game);

            if not v156 then
                for _, v in u154 do
                    v:Destroy();
                end;

                return;
            end;

            for _, v in u154 do
                u148:Emit(v);
                v.Parent = Folder;
                u148:EnableEmitChildren(v);
            end;

            if u153 > 0 and Enabled then
                Enabled.Value = true;
                u148:Enable(u149);
                task.wait(u153);

                if Enabled.Parent then
                    Enabled.Value = false;
                end;
            end;
        end);
    end;
end;

function u1._emitAny(p157: table, p158: userdata) -- Line: 718
    -- upvalues: script_Particles (copy)
    if not p158:GetAttribute("Transformed") then
        return;
    end;

    p157:EnableEmit(p158, true);

    for _, child in p158:GetChildren() do
        if child:GetAttribute("Transformed") then
            p157:EnableEmit(child, true);
        elseif child:IsA("BasePart") then
            script_Particles.EnableEmit(child);
        end;
    end;
end;

function u1._RecurCheck(p159: table, p160: userdata) -- Line: 739
    for _, child in p160:GetChildren() do
        if child:GetAttribute("Transformed") then
            p159:EnableEmit(child, true);
        else
            p159:_RecurCheck(child);
        end;
    end;
end;

function u1.AbsoluteEmit(p161: table, p162: userdata) -- Line: 749
    if p162:GetAttribute("Transformed") then
        p161:_emitAny(p162);

        return;
    end;

    p161:_RecurCheck(p162);
end;

return u1;