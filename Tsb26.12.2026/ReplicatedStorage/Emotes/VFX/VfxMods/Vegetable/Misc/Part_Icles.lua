-- ModuleScript: Part_Icles
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Vegetable/Misc/Part_Icles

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

local function is_alive(p2) -- Line: 35
    if p2 then
        p2 = p2.Parent ~= nil;
    end;

    return p2;
end;

local Beam = u1.Beam;
local u3 = {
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
local u34 = {
    [Enum.ParticleEmitterShape.Box] = function(p4, p5) -- Line: 51
        local v6 = (math.random() * 2 - 1) * p4.Size.X / 2;
        local v7 = (math.random() * 2 - 1) * p4.Size.Y / 2;
        local v8 = (math.random() * 2 - 1) * p4.Size.Z / 2;

        return Vector3.new(v6, v7, v8);
    end,

    [Enum.ParticleEmitterShape.Sphere] = function(p9, p10) -- Line: 57
        local v11 = p9.Size.X / 2;
        local v12 = v11 * p10.ShapePartial;
        local v13 = (math.random() * (v11 ^ 3 - v12 ^ 3) + v12 ^ 3) ^ 0.3333333333333333;
        local v14 = math.random() * 2 * 3.141592653589793;
        local v15 = math.random() * 2 - 1;
        local math_acos_ret = math.acos(v15);
        local v16 = math.sin(math_acos_ret) * math.cos(v14);
        local v17 = math.sin(math_acos_ret) * math.sin(v14);
        local math_cos_ret = math.cos(math_acos_ret);
        local Vector3_new_ret = Vector3.new(v16, v17, math_cos_ret);

        return Vector3_new_ret * v13, CFrame.lookAt(Vector3.new(), -Vector3_new_ret);
    end,

    [Enum.ParticleEmitterShape.Cylinder] = function(p18, p19) -- Line: 72
        local v20 = p18.Size.X / 2;
        local Y = p18.Size.Y;
        local ShapePartial = p19.ShapePartial;
        local math_random_ret = math.random();
        local v21 = math.sqrt(math_random_ret) * (1 - ShapePartial) + ShapePartial;
        local v22 = math.random() * 2 * 3.141592653589793;
        local v23 = v21 * v20 * math.cos(v22);
        local v24 = (math.random() * 2 - 1) * (Y / 2);
        local v25 = v21 * v20 * math.sin(v22);
        local Vector3_new_ret = Vector3.new(v23, v24, v25);
        local v26;

        if math.abs(v24) > Y / 2 - 0.01 then
            local math_sign_ret = math.sign(v24);
            v26 = Vector3.new(0, math_sign_ret, 0);
        else
            v26 = Vector3.new(v23, 0, v25).Unit;
        end;

        return Vector3_new_ret, CFrame.lookAt(Vector3.new(), -v26);
    end,

    [Enum.ParticleEmitterShape.Disc] = function(p27, p28) -- Line: 91
        local v29 = p27.Size.X / 2;
        local ShapePartial = p28.ShapePartial;
        local math_random_ret = math.random();
        local v30 = math.sqrt(math_random_ret) * (1 - ShapePartial) + ShapePartial;
        local v31 = math.random() * 2 * 3.141592653589793;
        local v32 = v30 * v29 * math.cos(v31);
        local v33 = v30 * v29 * math.sin(v31);
        local Vector3_new_ret = Vector3.new(v32, 0, v33);
        local Unit = Vector3_new_ret.Unit;

        return Vector3_new_ret, CFrame.lookAt(Vector3.new(), -Unit);
    end
};

function u1.GetFolder(p35) -- Line: 105
    if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
        return workspace.Terrain.EmittedPartsUsingPart_icle;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "EmittedPartsUsingPart_icle";
    Folder.Parent = workspace.Terrain;

    return Folder;
end;

function Beam.Emit(p36: table, p37: userdata) -- Line: 117
    -- upvalues: script_Graph (copy), script_Range (copy), RunService (copy)
    if p37:IsA("Beam") and p37:GetAttribute("Transformed") then
        local Factors = p37:FindFirstChild("Factors");

        if not Factors then
            return;
        end;

        local function isStatic(p38) -- Line: 123
            return not p38 or #p38.Keypoints <= 1;
        end;

        local function getStaticValue(p39, p40) -- Line: 128
            if p39 and #p39.Keypoints ~= 0 then
                return p39.Keypoints[1].Value;
            end;

            return p40;
        end;

        local v41;

        if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
            v41 = workspace.Terrain.EmittedPartsUsingPart_icle;
        else
            v41 = Instance.new("Folder");
            v41.Name = "EmittedPartsUsingPart_icle";
            v41.Parent = workspace.Terrain;
        end;

        local Properties = Factors:FindFirstChild("Properties");
        local GraphBlender = Factors:FindFirstChild("GraphBlender");
        local TotalKeyFrames = Factors:FindFirstChild("TotalKeyFrames");
        local LifeTime = Factors:FindFirstChild("LifeTime");
        local u42 = p37:Clone();
        local v43 = {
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
        local u44 = {};

        for i, v in pairs(v43) do
            if v then
                local Size = v.Size;

                if not Size or #Size.Keypoints <= 1 then
                    local v45 = u42[i];

                    if Size and #Size.Keypoints ~= 0 then
                        v45 = Size.Keypoints[1].Value;
                    end;

                    u42[i] = v45;
                else
                    u44[i] = {
                        Sequence = Size,
                        Seed = script_Graph.GenerateSeeds(Size, 20)[math.random(1, 20)]
                    };
                end;
            end;
        end;

        local ColorGraphs = GraphBlender:FindFirstChild("ColorGraphs");
        local TransparencyGraphs = GraphBlender:FindFirstChild("TransparencyGraphs");
        local u46 = script_Range.RandomValueFromRange(LifeTime.Lifetime);
        local u47 = {};
        local u48 = {};

        for _, child in pairs(TransparencyGraphs:GetChildren()) do
            table.insert(u47, child);
        end;

        for _, child in pairs(ColorGraphs:GetChildren()) do
            table.insert(u48, child);
        end;

        table.sort(u47, function(p49, p50) -- Line: 199
            return p49.Name < p50.Name;
        end);
        table.sort(u48, function(p51, p52) -- Line: 200
            return p51.Name < p52.Name;
        end);
        local u53 = 1;
        local u54 = u48[u53];
        local u55 = 1;
        local u56 = u47[u55];
        u42.Enabled = true;
        u42.Parent = v41;
        task.spawn(function() -- Line: 215
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u46 (copy), u42 (ref), u56 (ref), u47 (copy), u55 (ref), u54 (ref), u48 (copy), u53 (ref), script_Graph (ref), u44 (copy)
            local u57 = tick();
            local u58 = 0;
            local u59 = 100;
            local u60 = 0;
            local u61 = 0;

            if TotalKeyFrames and TotalKeyFrames.Value > 0 then
                u59 = TotalKeyFrames.Value;
            end;

            local u62 = nil;
            u62 = RunService.Heartbeat:Connect(function() -- Line: 228
                -- upvalues: u57 (copy), u46 (ref), u42 (ref), u62 (ref), u59 (ref), u58 (ref), u56 (ref), u61 (ref), u47 (ref), u55 (ref), u54 (ref), u60 (ref), u48 (ref), u53 (ref), script_Graph (ref), u44 (ref)
                local v63 = tick() - u57;
                local v64 = v63 / u46;

                if v64 > 1 or not u42.Parent then
                    u62:Disconnect();

                    if u42 and u42.Parent then
                        u42:Destroy();
                    end;

                    return;
                end;

                local math_floor_ret = math.floor(v64 * u59);

                if u58 < math_floor_ret then
                    u58 = math_floor_ret;
                    local v65 = u58 / u59;

                    if u56 and u56.DurationOfBlend then
                        local Value = u56.DurationOfBlend.Value;

                        if u61 + Value < v63 and u47[u55 + 1] then
                            u61 = u61 + Value;
                            u55 = u55 + 1;
                            u56 = u47[u55];
                        end;

                        local Value2 = u54.DurationOfBlend.Value;

                        if u60 + Value2 < v63 and u48[u53 + 1] then
                            u60 = u60 + Value2;
                            u53 = u53 + 1;
                            u54 = u48[u53];
                        end;

                        u42.Transparency = script_Graph.BlendGraphWithTime(u42.Transparency, u56.Transparency.Transparency, u56.BlendSpeed.Transparency, v65);
                        u42.Color = script_Graph.BlendColorGraphWithTime(u42.Color, u54.Color.Color, u54.BlendSpeed.Transparency, v65);
                    end;

                    for i, v in pairs(u44) do
                        u42[i] = script_Graph.QueryPointsWithTime(v65, v.Sequence, v.Seed);
                    end;
                end;
            end);
        end);
    end;
end;

function Beam.EnableEmit(p66: table, u67: userdata) -- Line: 284
    -- upvalues: Beam (copy)
    if u67:IsA("Beam") and u67:GetAttribute("EmitDelay") then
        task.delay(u67:GetAttribute("EmitDelay"), function() -- Line: 287
            -- upvalues: u67 (copy), Beam (ref)
            local v68 = u67;

            if v68 then
                v68 = v68.Parent ~= nil;
            end;

            if v68 then
                Beam:Emit(u67);
            end;
        end);
    end;
end;

function u1.Transform(p69: table, p70: userdata) -- Line: 298
    -- upvalues: Parent (copy)
    if not p70:IsA("Beam") then
        if p70:IsA("Part") or p70:IsA("MeshPart") then
            Parent.Layouts.Part.Factors:Clone().Parent = p70;
            p70:SetAttribute("Transformed", true);
            p70:SetAttribute("EmitCount", 0);
            p70:SetAttribute("EmitDuration", 0);
            p70:SetAttribute("EmitDelay", 0);
            p70:SetAttribute("IsEmitter", true);
        end;

        return;
    end;

    Parent.Layouts.Beam.Factors:Clone().Parent = p70;
    p70:SetAttribute("Transformed", true);
    p70:SetAttribute("EmitCount", 1);
    p70:SetAttribute("EmitDuration", 0);
    p70:SetAttribute("EmitDelay", 0);
    p70:SetAttribute("IsEmitter", true);
end;

function u1.Emit(p71: table, u72: userdata, u73: any) -- Line: 318
    -- upvalues: script_Graph (copy), script_Range (copy), script_Particles (copy), script_Flipbook (copy), u34 (copy), u3 (copy), RunService (copy)
    if u72:FindFirstChild("Factors") then
        local v74 = {
            [Enum.NormalId.Top] = u72.CFrame.UpVector,
            [Enum.NormalId.Bottom] = -u72.CFrame.UpVector,
            [Enum.NormalId.Front] = u72.CFrame.LookVector,
            [Enum.NormalId.Back] = -u72.CFrame.LookVector,
            [Enum.NormalId.Left] = -u72.CFrame.RightVector,
            [Enum.NormalId.Right] = u72.CFrame.RightVector
        };
        local u75 = u72:FindFirstChildOfClass("SpecialMesh");
        local u76 = u72:FindFirstChildOfClass("Decal");
        local Factors = u72:FindFirstChild("Factors");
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
        local u77 = script_Graph.GenerateSeed(Main2.Size);
        local u78 = script_Graph.GenerateSeed(X.Size);
        local u79 = script_Graph.GenerateSeed(Y.Size);
        local u80 = script_Graph.GenerateSeed(Z.Size);
        local u81 = script_Graph.GenerateSeed(X3.Squash);
        local u82 = script_Graph.GenerateSeed(Y3.Squash);
        local u83 = script_Graph.GenerateSeed(Z3.Squash);
        local u84 = script_Graph.GenerateSeed(Main3.Squash);
        local u85 = script_Graph.GenerateSeed(Main.Transparency);
        local u86 = script_Range.RandomValueFromRange(Main.Lifetime);
        local v87 = script_Range.RandomValueFromRange(X2.Rotation);
        local v88 = script_Range.RandomValueFromRange(Y2.Rotation);
        local v89 = script_Range.RandomValueFromRange(Z2.Rotation);
        u72.Locked = true;
        u72:SetAttribute("IsEmitter", false);

        for _, descendant in u72:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        for _, child in u72:GetChildren() do
            if child:IsA("Attachment") then
                script_Particles.EnableEmitChildrenAndRepeatForAttachments(child);
            end;

            script_Particles.EnableEmitSingle(child);
        end;

        if u76 then
            script_Flipbook.Flip(Main, MeshFlipbooks, u76, u86);
        end;

        local v90 = Main.ShapeInOut == Enum.ParticleEmitterShapeInOut.InAndOut and u34[Main.Shape];

        if v90 then
            local v91, v92 = v90(u72, Main);

            if typeof(v92) == "CFrame" and Main.ShapeStyle == Enum.ParticleEmitterShapeStyle.Surface then
                local v93, v94, v95 = u72.CFrame:ToEulerAnglesXYZ();
                u72:PivotTo(CFrame.new((u72.CFrame * CFrame.new(v91)).Position) * v92 * CFrame.Angles(v93, v94, v95));
            else
                u72:PivotTo(CFrame.new((u72.CFrame * CFrame.new(v91)).Position) * u72.CFrame.Rotation);
            end;
        end;

        if u75 then
            u75.Scale = Vector3.new(0, 0, 0);
        else
            u72.Size = Vector3.new(0, 0, 0);
        end;

        u72.CFrame = u72.CFrame * CFrame.Angles(math.rad(v87), math.rad(v88), (math.rad(v89)));
        local Position = u72.Position;
        local EmissionDirection = Main.EmissionDirection;
        local u96;

        if VelocityVectored.Value == false then
            u96 = v74[EmissionDirection];
        else
            local v97 = u3[EmissionDirection] or u3[Enum.NormalId.Top];
            u96 = u72.CFrame[v97.vector] * v97.multiplier;
        end;

        local SpreadAngle = Main.SpreadAngle;
        local v98, v99;

        if SpreadAngle.X > 0 or SpreadAngle.Y > 0 then
            v98 = (math.random() * 2 - 1) * SpreadAngle.X;
            v99 = (math.random() * 2 - 1) * SpreadAngle.Y;
            u96 = (CFrame.lookAt(Vector3.new(), u96) * CFrame.Angles(math.rad(v98), math.rad(v99), 0)).LookVector;
        else
            v99 = 0;
            v98 = 0;
        end;

        local CFrame_Angles_ret = CFrame.Angles(math.rad(v98), math.rad(v99), 0);
        local _ = u96 * script_Graph.QueryPointsWithTime(0.1, Main3.Squash, u84);
        local Acceleration = Main.Acceleration;
        local u100 = u73 and (u73 and u73.CFrame or CFrame.new()):ToObjectSpace(u72.CFrame) or u72.CFrame;
        task.spawn(function() -- Line: 454
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u86 (copy), Factors (copy), u72 (copy), script_Graph (ref), Main2 (copy), u77 (copy), X (copy), u78 (copy), Y (copy), u79 (copy), Z (copy), u80 (copy), X3 (copy), u81 (copy), Y3 (copy), u82 (copy), Z3 (copy), u83 (copy), Main3 (copy), u84 (copy), Main (copy), u85 (copy), Acceleration (copy), Position (ref), u96 (ref), u73 (copy), u100 (ref), u75 (copy), u76 (copy), VelocityVectored (copy), CFrame_Angles_ret (copy), u3 (ref), EmissionDirection (copy)
            local u101 = tick();
            local u102 = 0;
            local u103 = not (TotalKeyFrames and (TotalKeyFrames.Value and TotalKeyFrames.Value > 0)) and 100 or TotalKeyFrames.Value;
            local u104 = nil;
            u104 = RunService.Heartbeat:Connect(function(p105) -- Line: 463
                -- upvalues: u101 (copy), u86 (ref), u102 (ref), u103 (ref), Factors (ref), u72 (ref), u104 (ref), script_Graph (ref), Main2 (ref), u77 (ref), X (ref), u78 (ref), Y (ref), u79 (ref), Z (ref), u80 (ref), X3 (ref), u81 (ref), Y3 (ref), u82 (ref), Z3 (ref), u83 (ref), Main3 (ref), u84 (ref), Main (ref), u85 (ref), Acceleration (ref), Position (ref), u96 (ref), u73 (ref), u100 (ref), u75 (ref), u76 (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u3 (ref), EmissionDirection (ref)
                local v106 = (tick() - u101) / u86;

                if v106 >= 1 or u103 <= u102 then
                    if Factors:FindFirstChild("PartLife") == nil then
                        u72:Destroy();
                    else
                        task.delay(Factors.PartLife.Value or 0, function() -- Line: 470
                            -- upvalues: u72 (ref)
                            if u72 then
                                u72:Destroy();
                            end;
                        end);
                    end;

                    u104:Disconnect();

                    return;
                end;

                local math_floor_ret = math.floor(v106 * u103);

                if u102 < math_floor_ret then
                    u102 = math_floor_ret;
                    local v107 = script_Graph.QueryPointsWithTime(v106, Main2.Size, u77);
                    local v108 = script_Graph.QueryPointsWithTime(v106, X.Size, u78);
                    local v109 = script_Graph.QueryPointsWithTime(v106, Y.Size, u79);
                    local v110 = script_Graph.QueryPointsWithTime(v106, Z.Size, u80);
                    local v111 = script_Graph.QueryPointsWithTime(v106, X3.Squash, u81);
                    local v112 = script_Graph.QueryPointsWithTime(v106, Y3.Squash, u82);
                    local v113 = script_Graph.QueryPointsWithTime(v106, Z3.Squash, u83);
                    local v114 = script_Graph.QueryPointsWithTime(v106, Main3.Squash, u84);
                    local v115 = script_Graph.QueryPointsWithTime(v106, Main.Transparency, u85);
                    local v116 = script_Graph.QueryColorPointWithTime(v106, Main.Color);
                    local v117 = Position + u96 * (v114 * math.exp(-Main.Drag * v106)) * u86 / 10 + Acceleration * v106 * u86 / 10;
                    local CFrame_Angles_ret2 = CFrame.Angles(math.rad(v111), math.rad(v112), (math.rad(v113)));
                    local v118 = u73 and u73.CFrame or CFrame.new();
                    local v119 = v118:VectorToObjectSpace(v117 - Position);
                    u100 = CFrame.new(v119) * u100;
                    u72.CFrame = v118 * u100;
                    u72.CFrame = u72.CFrame * CFrame_Angles_ret2;
                    Position = u72.Position;

                    if u75 then
                        u75.Scale = Vector3.new(v108, v109, v110);
                    else
                        u72.Size = Vector3.new(v108, v109, v110);
                    end;

                    if u76 then
                        u76.Transparency = v115;
                        u76.Color3 = Color3.fromRGB(v116.R * 255 * v107, v116.G * 255 * v107, v116.B * 255 * v107);
                    else
                        u72.Transparency = v115;
                        u72.Color = v116;
                    end;

                    if VelocityVectored.Value == true then
                        local v120 = u3[EmissionDirection] or u3[Enum.NormalId.Top];
                        u96 = (u72.CFrame * CFrame_Angles_ret)[v120.vector] * v120.multiplier;
                    end;
                end;
            end);
        end);
    end;
end;

function u1.Enable(u121: table, u122: userdata, u123: any) -- Line: 564
    -- upvalues: u1 (copy)
    if u122:FindFirstChild("Factors") then
        _G.Part_Icles.EnableAllowed = false;
        local Factors = u122:FindFirstChild("Factors");
        local Main = Factors:FindFirstChild("Main");
        local Enabled = Factors:FindFirstChild("Enabled");
        local EnableWithRespectToEnable = Factors:FindFirstChild("EnableWithRespectToEnable");
        local Folder = u1:GetFolder();

        if u121.EnabledParts[u122] then
            task.cancel(u121.EnabledParts[u122]);
            u121.EnabledParts[u122] = nil;
        end;

        u121.EnabledParts[u122] = task.spawn(function() -- Line: 580
            -- upvalues: u121 (copy), u122 (copy), Enabled (copy), u123 (copy), Folder (copy), Main (copy), EnableWithRespectToEnable (copy)
            local function cleanup() -- Line: 581
                -- upvalues: u121 (ref), u122 (ref)
                _G.Part_Icles.EnableAllowed = true;
                u121.EnabledParts[u122] = nil;
            end;

            local v124 = u122;

            if v124 then
                v124 = v124.Parent ~= nil;
            end;

            if not (v124 and Enabled.Value) then
                _G.Part_Icles.EnableAllowed = true;
                u121.EnabledParts[u122] = nil;

                return;
            end;

            while true do
                local v125 = u122;

                if v125 then
                    v125 = v125.Parent ~= nil;
                end;

                if not v125 or Enabled.Value ~= true then
                    _G.Part_Icles.EnableAllowed = true;
                    u121.EnabledParts[u122] = nil;

                    return;
                end;

                local v126 = u122:Clone();
                u121:Emit(v126, u123);
                v126.Parent = Folder;
                task.wait(1 / Main.Rate);

                if EnableWithRespectToEnable then
                    local _ = EnableWithRespectToEnable.Value == true;
                end;
            end;
        end);
    end;
end;

function u1.EnableEmitChildren(u127, u128) -- Line: 604
    -- upvalues: Beam (copy)
    if not u128 then
        return;
    end;

    for _, child in u128:GetChildren() do
        if child:GetAttribute("Transformed") then
            local Factors = child:FindFirstChild("Factors");

            if Factors then
                if child:IsA("Beam") then
                    Beam:EnableEmit(child);
                else
                    local v129 = child:GetAttribute("EmitCount") or 0;
                    local v130 = child:GetAttribute("EmitDelay") or 0;
                    local u131 = child:GetAttribute("EmitDuration") or 0;
                    local Enabled = Factors:FindFirstChild("Enabled");
                    local Folder = u127:GetFolder();
                    local u132 = child;
                    local u133 = {};

                    for i = 1, v129 do
                        u133[i] = u132:Clone();
                        local _ = i;
                    end;

                    task.delay(v130, function() -- Line: 625
                        -- upvalues: u132 (copy), u133 (copy), u127 (copy), u128 (copy), u132 (copy), Folder (copy), u131 (copy), Enabled (copy)
                        local v134 = u132;

                        if v134 then
                            v134 = v134.Parent ~= nil;
                        end;

                        if not v134 then
                            return;
                        end;

                        for _, v in u133 do
                            u127:Emit(v, u128);
                            u127:EnableEmitChildren(v, u132);
                            v.Parent = Folder;
                        end;

                        if u131 > 0 and Enabled then
                            Enabled.Value = true;
                            u127:Enable(u132, u128);
                            task.wait(u131);
                            local v135 = u132;

                            if v135 then
                                v135 = v135.Parent ~= nil;
                            end;

                            if v135 then
                                Enabled.Value = false;
                            end;
                        end;
                    end);
                end;
            end;
        end;
    end;
end;

function u1.EnableEmit(u136, u137, p138) -- Line: 648
    -- upvalues: Beam (copy)
    local Factors = u137:FindFirstChild("Factors");

    if Factors then
        if u137:IsA("Beam") then
            Beam:EnableEmit(u137);

            return;
        end;

        local v139 = u137:GetAttribute("EmitCount") or 0;
        local v140 = u137:GetAttribute("EmitDelay") or 0;
        local u141 = u137:GetAttribute("EmitDuration") or 0;
        local Enabled = Factors:FindFirstChild("Enabled");
        local Folder = u136:GetFolder();
        local u142 = {};

        for i = 1, v139 do
            u142[i] = u137:Clone();
            local _ = i;
        end;

        task.delay(v140, function() -- Line: 663
            -- upvalues: u137 (copy), u142 (copy), u136 (copy), Folder (copy), u141 (copy), Enabled (copy)
            local v143 = u137;

            if v143 then
                v143 = v143.Parent ~= nil;
            end;

            if not v143 then
                return;
            end;

            for _, v in u142 do
                u136:Emit(v);
                v.Parent = Folder;
                u136:EnableEmitChildren(v);
            end;

            if u141 > 0 and Enabled then
                Enabled.Value = true;
                u136:Enable(u137);
                task.wait(u141);
                local v144 = u137;

                if v144 then
                    v144 = v144.Parent ~= nil;
                end;

                if v144 then
                    Enabled.Value = false;
                end;
            end;
        end);
    end;
end;

function u1._emitAny(p145: table, p146: userdata) -- Line: 685
    -- upvalues: script_Particles (copy)
    local v147;

    if p146 then
        v147 = p146.Parent ~= nil;
    else
        v147 = p146;
    end;

    if not (v147 and p146:GetAttribute("Transformed")) then
        return;
    end;

    p145:EnableEmit(p146, true);

    for _, child in p146:GetChildren() do
        if child:GetAttribute("Transformed") then
            p145:EnableEmit(child, true);
        elseif child:IsA("BasePart") then
            script_Particles.EnableEmit(child);
        end;
    end;
end;

function u1._RecurCheck(p148: table, p149: userdata) -- Line: 706
    local v150;

    if p149 then
        v150 = p149.Parent ~= nil;
    else
        v150 = p149;
    end;

    if not v150 then
        return;
    end;

    for _, child in p149:GetChildren() do
        if child:GetAttribute("Transformed") then
            p148:EnableEmit(child, true);
        else
            p148:_RecurCheck(child);
        end;
    end;
end;

function u1.AbsoluteEmit(p151: table, p152: userdata) -- Line: 719
    local v153;

    if p152 then
        v153 = p152.Parent ~= nil;
    else
        v153 = p152;
    end;

    if not v153 then
        return;
    end;

    if p152:GetAttribute("Transformed") then
        p151:_emitAny(p152);

        return;
    end;

    p151:_RecurCheck(p152);
end;

return u1;