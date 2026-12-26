-- ModuleScript: Part_Icles
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Atomic/Misc/Part_Icles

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
local u2 = {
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
local u33 = {
    [Enum.ParticleEmitterShape.Box] = function(p3, p4) -- Line: 46
        local v5 = (math.random() * 2 - 1) * p3.Size.X / 2;
        local v6 = (math.random() * 2 - 1) * p3.Size.Y / 2;
        local v7 = (math.random() * 2 - 1) * p3.Size.Z / 2;

        return Vector3.new(v5, v6, v7);
    end,

    [Enum.ParticleEmitterShape.Sphere] = function(p8, p9) -- Line: 52
        local v10 = p8.Size.X / 2;
        local v11 = v10 * p9.ShapePartial;
        local v12 = (math.random() * (v10 ^ 3 - v11 ^ 3) + v11 ^ 3) ^ 0.3333333333333333;
        local v13 = math.random() * 2 * 3.141592653589793;
        local v14 = math.random() * 2 - 1;
        local math_acos_ret = math.acos(v14);
        local v15 = math.sin(math_acos_ret) * math.cos(v13);
        local v16 = math.sin(math_acos_ret) * math.sin(v13);
        local math_cos_ret = math.cos(math_acos_ret);
        local Vector3_new_ret = Vector3.new(v15, v16, math_cos_ret);

        return Vector3_new_ret * v12, CFrame.lookAt(Vector3.new(), -Vector3_new_ret);
    end,

    [Enum.ParticleEmitterShape.Cylinder] = function(p17, p18) -- Line: 67
        local v19 = p17.Size.X / 2;
        local Y = p17.Size.Y;
        local ShapePartial = p18.ShapePartial;
        local math_random_ret = math.random();
        local v20 = math.sqrt(math_random_ret) * (1 - ShapePartial) + ShapePartial;
        local v21 = math.random() * 2 * 3.141592653589793;
        local v22 = v20 * v19 * math.cos(v21);
        local v23 = (math.random() * 2 - 1) * (Y / 2);
        local v24 = v20 * v19 * math.sin(v21);
        local Vector3_new_ret = Vector3.new(v22, v23, v24);
        local v25;

        if math.abs(v23) > Y / 2 - 0.01 then
            local math_sign_ret = math.sign(v23);
            v25 = Vector3.new(0, math_sign_ret, 0);
        else
            v25 = Vector3.new(v22, 0, v24).Unit;
        end;

        return Vector3_new_ret, CFrame.lookAt(Vector3.new(), -v25);
    end,

    [Enum.ParticleEmitterShape.Disc] = function(p26, p27) -- Line: 86
        local v28 = p26.Size.X / 2;
        local ShapePartial = p27.ShapePartial;
        local math_random_ret = math.random();
        local v29 = math.sqrt(math_random_ret) * (1 - ShapePartial) + ShapePartial;
        local v30 = math.random() * 2 * 3.141592653589793;
        local v31 = v29 * v28 * math.cos(v30);
        local v32 = v29 * v28 * math.sin(v30);
        local Vector3_new_ret = Vector3.new(v31, 0, v32);
        local Unit = Vector3_new_ret.Unit;

        return Vector3_new_ret, CFrame.lookAt(Vector3.new(), -Unit);
    end
};

function u1.GetFolder(p34) -- Line: 100
    if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
        return workspace.Terrain.EmittedPartsUsingPart_icle;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "EmittedPartsUsingPart_icle";
    Folder.Parent = workspace.Terrain;

    return Folder;
end;

function Beam.Emit(p35: table, p36: userdata) -- Line: 112
    -- upvalues: script_Graph (copy), script_Range (copy), RunService (copy)
    if p36:IsA("Beam") and p36:GetAttribute("Transformed") then
        local Factors = p36:FindFirstChild("Factors");

        if not Factors then
            return;
        end;

        local function isStatic(p37) -- Line: 118
            return not p37 or #p37.Keypoints <= 1;
        end;

        local function getStaticValue(p38, p39) -- Line: 123
            if p38 and #p38.Keypoints ~= 0 then
                return p38.Keypoints[1].Value;
            end;

            return p39;
        end;

        local v40;

        if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
            v40 = workspace.Terrain.EmittedPartsUsingPart_icle;
        else
            v40 = Instance.new("Folder");
            v40.Name = "EmittedPartsUsingPart_icle";
            v40.Parent = workspace.Terrain;
        end;

        local Properties = Factors:FindFirstChild("Properties");
        local GraphBlender = Factors:FindFirstChild("GraphBlender");
        local TotalKeyFrames = Factors:FindFirstChild("TotalKeyFrames");
        local LifeTime = Factors:FindFirstChild("LifeTime");
        local u41 = p36:Clone();
        local v42 = {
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
        local u43 = {};

        for i, v in pairs(v42) do
            if v then
                local Size = v.Size;

                if not Size or #Size.Keypoints <= 1 then
                    local v44 = u41[i];

                    if Size and #Size.Keypoints ~= 0 then
                        v44 = Size.Keypoints[1].Value;
                    end;

                    u41[i] = v44;
                else
                    u43[i] = {
                        Sequence = Size,
                        Seed = script_Graph.GenerateSeeds(Size, 20)[math.random(1, 20)]
                    };
                end;
            end;
        end;

        local ColorGraphs = GraphBlender:FindFirstChild("ColorGraphs");
        local TransparencyGraphs = GraphBlender:FindFirstChild("TransparencyGraphs");
        local u45 = script_Range.RandomValueFromRange(LifeTime.Lifetime);
        local u46 = {};
        local u47 = {};

        for _, child in pairs(TransparencyGraphs:GetChildren()) do
            table.insert(u46, child);
        end;

        for _, child in pairs(ColorGraphs:GetChildren()) do
            table.insert(u47, child);
        end;

        table.sort(u46, function(p48, p49) -- Line: 194
            return p48.Name < p49.Name;
        end);
        table.sort(u47, function(p50, p51) -- Line: 195
            return p50.Name < p51.Name;
        end);
        local u52 = 1;
        local u53 = u47[u52];
        local u54 = 1;
        local u55 = u46[u54];
        u41.Enabled = true;
        u41.Parent = v40;
        task.spawn(function() -- Line: 210
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u45 (copy), u41 (ref), u55 (ref), u46 (copy), u54 (ref), u53 (ref), u47 (copy), u52 (ref), script_Graph (ref), u43 (copy)
            local u56 = tick();
            local u57 = 0;
            local u58 = 100;
            local u59 = 0;
            local u60 = 0;

            if TotalKeyFrames and TotalKeyFrames.Value > 0 then
                u58 = TotalKeyFrames.Value;
            end;

            local u61 = nil;
            u61 = RunService.Heartbeat:Connect(function() -- Line: 223
                -- upvalues: u56 (copy), u45 (ref), u41 (ref), u61 (ref), u58 (ref), u57 (ref), u55 (ref), u60 (ref), u46 (ref), u54 (ref), u53 (ref), u59 (ref), u47 (ref), u52 (ref), script_Graph (ref), u43 (ref)
                local v62 = tick() - u56;
                local v63 = v62 / u45;

                if v63 > 1 or not u41.Parent then
                    u61:Disconnect();

                    if u41 and u41.Parent then
                        u41:Destroy();
                    end;

                    return;
                end;

                local math_floor_ret = math.floor(v63 * u58);

                if u57 < math_floor_ret then
                    u57 = math_floor_ret;
                    local v64 = u57 / u58;

                    if u55 and u55.DurationOfBlend then
                        local Value = u55.DurationOfBlend.Value;

                        if u60 + Value < v62 and u46[u54 + 1] then
                            u60 = u60 + Value;
                            u54 = u54 + 1;
                            u55 = u46[u54];
                        end;

                        local Value2 = u53.DurationOfBlend.Value;

                        if u59 + Value2 < v62 and u47[u52 + 1] then
                            u59 = u59 + Value2;
                            u52 = u52 + 1;
                            u53 = u47[u52];
                        end;

                        u41.Transparency = script_Graph.BlendGraphWithTime(u41.Transparency, u55.Transparency.Transparency, u55.BlendSpeed.Transparency, v64);
                        u41.Color = script_Graph.BlendColorGraphWithTime(u41.Color, u53.Color.Color, u53.BlendSpeed.Transparency, v64);
                    end;

                    for i, v in pairs(u43) do
                        u41[i] = script_Graph.QueryPointsWithTime(v64, v.Sequence, v.Seed);
                    end;
                end;
            end);
        end);
    end;
end;

function Beam.EnableEmit(p65: table, u66: userdata) -- Line: 279
    -- upvalues: Beam (copy)
    if u66:IsA("Beam") and u66:GetAttribute("EmitDelay") then
        task.delay(u66:GetAttribute("EmitDelay"), function() -- Line: 282
            -- upvalues: Beam (ref), u66 (copy)
            Beam:Emit(u66);
        end);
    end;
end;

function u1.Transform(p67: table, p68: userdata) -- Line: 291
    -- upvalues: Parent (copy)
    if not p68:IsA("Beam") then
        if p68:IsA("Part") or p68:IsA("MeshPart") then
            Parent.Layouts.Part.Factors:Clone().Parent = p68;
            p68:SetAttribute("Transformed", true);
            p68:SetAttribute("EmitCount", 0);
            p68:SetAttribute("EmitDuration", 0);
            p68:SetAttribute("EmitDelay", 0);
            p68:SetAttribute("IsEmitter", true);
        end;

        return;
    end;

    Parent.Layouts.Beam.Factors:Clone().Parent = p68;
    p68:SetAttribute("Transformed", true);
    p68:SetAttribute("EmitCount", 1);
    p68:SetAttribute("EmitDuration", 0);
    p68:SetAttribute("EmitDelay", 0);
    p68:SetAttribute("IsEmitter", true);
end;

function u1.Emit(p69: table, u70: userdata, u71: any) -- Line: 311
    -- upvalues: script_Graph (copy), script_Range (copy), script_Particles (copy), script_Flipbook (copy), u33 (copy), u2 (copy), RunService (copy)
    if u70:FindFirstChild("Factors") then
        local v72 = {
            [Enum.NormalId.Top] = u70.CFrame.UpVector,
            [Enum.NormalId.Bottom] = -u70.CFrame.UpVector,
            [Enum.NormalId.Front] = u70.CFrame.LookVector,
            [Enum.NormalId.Back] = -u70.CFrame.LookVector,
            [Enum.NormalId.Left] = -u70.CFrame.RightVector,
            [Enum.NormalId.Right] = u70.CFrame.RightVector
        };
        local u73 = u70:FindFirstChildOfClass("SpecialMesh");
        local u74 = u70:FindFirstChildOfClass("Decal");
        local Factors = u70:FindFirstChild("Factors");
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
        local v75 = script_Graph.GenerateSeeds(Main2.Size, 20);
        local v76 = script_Graph.GenerateSeeds(X.Size, 20);
        local v77 = script_Graph.GenerateSeeds(Y.Size, 20);
        local v78 = script_Graph.GenerateSeeds(Z.Size, 20);
        local v79 = script_Graph.GenerateSeeds(X3.Squash, 20);
        local v80 = script_Graph.GenerateSeeds(Y3.Squash, 20);
        local v81 = script_Graph.GenerateSeeds(Z3.Squash, 20);
        local v82 = script_Graph.GenerateSeeds(Main3.Squash, 20);
        local v83 = script_Graph.GenerateSeeds(Main.Transparency, 20);
        local math_random_ret = math.random(1, 20);
        local u84 = v75[math_random_ret];
        local u85 = v76[math_random_ret];
        local u86 = v77[math_random_ret];
        local u87 = v78[math_random_ret];
        local u88 = v79[math_random_ret];
        local u89 = v80[math_random_ret];
        local u90 = v81[math_random_ret];
        local u91 = v82[math_random_ret];
        local u92 = v83[math_random_ret];
        local u93 = script_Range.RandomValueFromRange(Main.Lifetime);
        local v94 = script_Range.RandomValueFromRange(X2.Rotation);
        local v95 = script_Range.RandomValueFromRange(Y2.Rotation);
        local v96 = script_Range.RandomValueFromRange(Z2.Rotation);
        u70.Locked = true;
        u70:SetAttribute("IsEmitter", false);

        for _, descendant in u70:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        for _, child in u70:GetChildren() do
            if child:IsA("Attachment") then
                script_Particles.EnableEmitChildrenAndRepeatForAttachments(child);
            end;

            script_Particles.EnableEmitSingle(child);
        end;

        if u74 then
            script_Flipbook.Flip(Main, MeshFlipbooks, u74, u93);
        end;

        local v97 = Main.ShapeInOut == Enum.ParticleEmitterShapeInOut.InAndOut and u33[Main.Shape];

        if v97 then
            local v98, v99 = v97(u70, Main);

            if typeof(v99) == "CFrame" and Main.ShapeStyle == Enum.ParticleEmitterShapeStyle.Surface then
                local v100, v101, v102 = u70.CFrame:ToEulerAnglesXYZ();
                u70:PivotTo(CFrame.new((u70.CFrame * CFrame.new(v98)).Position) * v99 * CFrame.Angles(v100, v101, v102));
            else
                u70:PivotTo(CFrame.new((u70.CFrame * CFrame.new(v98)).Position) * u70.CFrame.Rotation);
            end;
        end;

        if u73 then
            u73.Scale = Vector3.new(0, 0, 0);
        else
            u70.Size = Vector3.new(0, 0, 0);
        end;

        u70.CFrame = u70.CFrame * CFrame.Angles(math.rad(v94), math.rad(v95), (math.rad(v96)));
        local Position = u70.Position;
        local EmissionDirection = Main.EmissionDirection;
        local u103;

        if VelocityVectored.Value == false then
            u103 = v72[EmissionDirection];
        else
            local v104 = u2[EmissionDirection] or u2[Enum.NormalId.Top];
            u103 = u70.CFrame[v104.vector] * v104.multiplier;
        end;

        local SpreadAngle = Main.SpreadAngle;
        local v105, v106;

        if SpreadAngle.X > 0 or SpreadAngle.Y > 0 then
            v105 = (math.random() * 2 - 1) * SpreadAngle.X;
            v106 = (math.random() * 2 - 1) * SpreadAngle.Y;
            u103 = (CFrame.lookAt(Vector3.new(), u103) * CFrame.Angles(math.rad(v105), math.rad(v106), 0)).LookVector;
        else
            v105 = 0;
            v106 = 0;
        end;

        local CFrame_Angles_ret = CFrame.Angles(math.rad(v105), math.rad(v106), 0);
        local _ = u103 * script_Graph.QueryPointsWithTime(0.1, Main3.Squash, u91);
        local Acceleration = Main.Acceleration;
        local u107 = u71 and (u71 and u71.CFrame or CFrame.new()):ToObjectSpace(u70.CFrame) or u70.CFrame;
        task.spawn(function() -- Line: 463
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u93 (copy), Factors (copy), u70 (copy), script_Graph (ref), Main2 (copy), u84 (copy), X (copy), u85 (copy), Y (copy), u86 (copy), Z (copy), u87 (copy), X3 (copy), u88 (copy), Y3 (copy), u89 (copy), Z3 (copy), u90 (copy), Main3 (copy), u91 (copy), Main (copy), u92 (copy), Acceleration (copy), Position (ref), u103 (ref), u71 (copy), u107 (ref), u73 (copy), u74 (copy), VelocityVectored (copy), CFrame_Angles_ret (copy), u2 (ref), EmissionDirection (copy)
            local u108 = tick();
            local u109 = 0;
            local u110 = not (TotalKeyFrames and (TotalKeyFrames.Value and TotalKeyFrames.Value > 0)) and 100 or TotalKeyFrames.Value;
            local u111 = nil;
            u111 = RunService.Heartbeat:Connect(function(p112) -- Line: 472
                -- upvalues: u108 (copy), u93 (ref), u109 (ref), u110 (ref), Factors (ref), u70 (ref), u111 (ref), script_Graph (ref), Main2 (ref), u84 (ref), X (ref), u85 (ref), Y (ref), u86 (ref), Z (ref), u87 (ref), X3 (ref), u88 (ref), Y3 (ref), u89 (ref), Z3 (ref), u90 (ref), Main3 (ref), u91 (ref), Main (ref), u92 (ref), Acceleration (ref), Position (ref), u103 (ref), u71 (ref), u107 (ref), u73 (ref), u74 (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u2 (ref), EmissionDirection (ref)
                local u113 = (tick() - u108) / u93;

                if u113 >= 1 or u110 <= u109 then
                    if Factors:FindFirstChild("PartLife") == nil then
                        u70:Destroy();
                    else
                        task.delay(Factors.PartLife.Value or 0, function() -- Line: 479
                            -- upvalues: u70 (ref)
                            u70:Destroy();
                        end);
                    end;

                    u111:Disconnect();

                    return;
                end;

                local math_floor_ret = math.floor(u113 * u110);

                if u109 < math_floor_ret then
                    u109 = math_floor_ret;
                    task.spawn(function() -- Line: 492
                        -- upvalues: script_Graph (ref), u113 (copy), Main2 (ref), u84 (ref), X (ref), u85 (ref), Y (ref), u86 (ref), Z (ref), u87 (ref), X3 (ref), u88 (ref), Y3 (ref), u89 (ref), Z3 (ref), u90 (ref), Main3 (ref), u91 (ref), Main (ref), u92 (ref), Acceleration (ref), Position (ref), u103 (ref), u93 (ref), u71 (ref), u107 (ref), u70 (ref), u73 (ref), u74 (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u2 (ref), EmissionDirection (ref)
                        local v114 = script_Graph.QueryPointsWithTime(u113, Main2.Size, u84);
                        local v115 = script_Graph.QueryPointsWithTime(u113, X.Size, u85);
                        local v116 = script_Graph.QueryPointsWithTime(u113, Y.Size, u86);
                        local v117 = script_Graph.QueryPointsWithTime(u113, Z.Size, u87);
                        local v118 = script_Graph.QueryPointsWithTime(u113, X3.Squash, u88);
                        local v119 = script_Graph.QueryPointsWithTime(u113, Y3.Squash, u89);
                        local v120 = script_Graph.QueryPointsWithTime(u113, Z3.Squash, u90);
                        local v121 = script_Graph.QueryPointsWithTime(u113, Main3.Squash, u91);
                        local v122 = script_Graph.QueryPointsWithTime(u113, Main.Transparency, u92);
                        local v123 = script_Graph.QueryColorPointWithTime(u113, Main.Color);
                        local v124 = u113;
                        local v125 = Position + u103 * (v121 * math.exp(-Main.Drag * v124)) * u93 / 10 + Acceleration * v124 * u93 / 10;
                        local CFrame_Angles_ret2 = CFrame.Angles(math.rad(v118), math.rad(v119), (math.rad(v120)));
                        local v126 = u71 and u71.CFrame or CFrame.new();
                        local v127 = v126:VectorToObjectSpace(v125 - Position);
                        u107 = CFrame.new(v127) * u107;
                        u70.CFrame = v126 * u107;
                        u70.CFrame = u70.CFrame * CFrame_Angles_ret2;
                        Position = u70.Position;

                        if u73 then
                            u73.Scale = Vector3.new(v115, v116, v117);
                        else
                            u70.Size = Vector3.new(v115, v116, v117);
                        end;

                        if u74 then
                            u74.Transparency = v122;
                            u74.Color3 = Color3.fromRGB(v123.R * 255 * v114, v123.G * 255 * v114, v123.B * 255 * v114);
                        else
                            u70.Transparency = v122;
                            u70.Color = v123;
                        end;

                        if VelocityVectored.Value == true then
                            local v128 = u2[EmissionDirection] or u2[Enum.NormalId.Top];
                            u103 = (u70.CFrame * CFrame_Angles_ret)[v128.vector] * v128.multiplier;
                        end;
                    end);
                end;
            end);
        end);
    end;
end;

function u1.Enable(u129: table, u130: userdata, u131: any) -- Line: 571
    -- upvalues: u1 (copy)
    if u130:FindFirstChild("Factors") then
        _G.Part_Icles.EnableAllowed = false;
        local Factors = u130:FindFirstChild("Factors");
        local Main = Factors:FindFirstChild("Main");
        local Enabled = Factors:FindFirstChild("Enabled");
        local EnableWithRespectToEnable = Factors:FindFirstChild("EnableWithRespectToEnable");
        local Folder = u1:GetFolder();

        if u129.EnabledParts[u130] then
            task.cancel(u129.EnabledParts[u130]);
            u129.EnabledParts[u130] = nil;
        end;

        u129.EnabledParts[u130] = task.spawn(function() -- Line: 587
            -- upvalues: u129 (copy), u130 (ref), Enabled (copy), EnableWithRespectToEnable (copy), u131 (copy), Folder (copy), Main (copy)
            local function cleanup() -- Line: 589
                -- upvalues: u129 (ref), u130 (ref)
                _G.Part_Icles.EnableAllowed = true;
                u129.EnabledParts[u130] = nil;
            end;

            if not Enabled.Value then
                _G.Part_Icles.EnableAllowed = true;
                u129.EnabledParts[u130] = nil;

                return;
            end;

            if EnableWithRespectToEnable and EnableWithRespectToEnable.Value == true then
                while Enabled.Value == true do
                    u130 = u130:Clone();
                    u129:Emit(u130, u131);
                    u130.Parent = Folder;
                    task.wait(1 / Main.Rate);
                end;

                _G.Part_Icles.EnableAllowed = true;
            else
                while Enabled.Value == true do
                    local v132 = u130:Clone();
                    u129:Emit(v132, u131);
                    v132.Parent = Folder;
                    task.wait(1 / Main.Rate);
                end;

                _G.Part_Icles.EnableAllowed = true;
            end;

            _G.Part_Icles.EnableAllowed = true;
            u129.EnabledParts[u130] = nil;
        end);
    end;
end;

function u1.EnableEmitChildren(u133, u134) -- Line: 622
    -- upvalues: Beam (copy)
    for _, child in u134:GetChildren() do
        if child:GetAttribute("Transformed") then
            local Factors = child:FindFirstChild("Factors");

            if Factors then
                if child:IsA("Beam") then
                    Beam:EnableEmit(child);
                else
                    local v135 = child:GetAttribute("EmitCount") or 0;
                    local v136 = child:GetAttribute("EmitDelay") or 0;
                    local u137 = child:GetAttribute("EmitDuration") or 0;
                    local Enabled = Factors:FindFirstChild("Enabled");
                    local Folder = u133:GetFolder();
                    local u138 = child;
                    local u139 = {};

                    for i = 1, v135 do
                        u139[i] = u138:Clone();
                        local _ = i;
                    end;

                    task.delay(v136, function() -- Line: 641
                        -- upvalues: u139 (copy), u133 (copy), u134 (copy), u138 (copy), Folder (copy), u137 (copy), Enabled (copy), u138 (copy)
                        for _, v in u139 do
                            u133:Emit(v, u134);
                            u133:EnableEmitChildren(v, u138);
                            v.Parent = Folder;
                        end;

                        if u137 > 0 then
                            Enabled.Value = true;
                            u133:Enable(u138, u134);
                            task.wait(u137);
                            Enabled.Value = false;
                        end;
                    end);
                end;
            end;
        end;
    end;
end;

function u1.EnableEmit(u140, u141, p142) -- Line: 659
    -- upvalues: Beam (copy)
    local Factors = u141:FindFirstChild("Factors");

    if Factors then
        if u141:IsA("Beam") then
            Beam:EnableEmit(u141);

            return;
        end;

        local v143 = u141:GetAttribute("EmitCount") or 0;
        local v144 = u141:GetAttribute("EmitDelay") or 0;
        local u145 = u141:GetAttribute("EmitDuration") or 0;
        local Enabled = Factors:FindFirstChild("Enabled");
        local Folder = u140:GetFolder();
        local u146 = {};

        for i = 1, v143 do
            u146[i] = u141:Clone();
            local _ = i;
        end;

        task.delay(v144, function() -- Line: 675
            -- upvalues: u146 (copy), u140 (copy), Folder (copy), u145 (copy), Enabled (copy), u141 (copy)
            for _, v in u146 do
                u140:Emit(v);
                v.Parent = Folder;
                u140:EnableEmitChildren(v);
            end;

            if u145 > 0 then
                Enabled.Value = true;
                u140:Enable(u141);
                task.wait(u145);
                Enabled.Value = false;
            end;
        end);
    end;
end;

function u1._emitAny(p147: table, p148: userdata) -- Line: 692
    -- upvalues: script_Particles (copy)
    if not p148:GetAttribute("Transformed") then
        return;
    end;

    p147:EnableEmit(p148, true);

    for _, child in p148:GetChildren() do
        if child:GetAttribute("Transformed") then
            p147:EnableEmit(child, true);
        elseif child:IsA("BasePart") then
            script_Particles.EnableEmit(child);
        end;
    end;
end;

function u1._RecurCheck(p149: table, p150: userdata) -- Line: 713
    for _, child in p150:GetChildren() do
        if child:GetAttribute("Transformed") then
            p149:EnableEmit(child, true);
        else
            p149:_RecurCheck(child);
        end;
    end;
end;

function u1.AbsoluteEmit(p151: table, p152: userdata) -- Line: 723
    if p152:GetAttribute("Transformed") then
        p151:_emitAny(p152);

        return;
    end;

    p151:_RecurCheck(p152);
end;

return u1;