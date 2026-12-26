-- ModuleScript: Part
-- Path: ReplicatedStorage/Resources/CosmicMods/Part

-- Decompiled with Potassium's decompiler.

local script_Graph = require(script.Graph);
local script_Range = require(script.Range);
local script_Particles = require(script.Particles);
local script_Flipbook = require(script.Flipbook);
local Parent = script.Parent.Parent;
local RunService = game:GetService("RunService");
local u1 = {
    Beam = {}
};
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
local u3 = {
    [Enum.NormalId.Top] = Vector3.new(0, 1, 0),
    [Enum.NormalId.Bottom] = Vector3.new(0, -1, 0),
    [Enum.NormalId.Front] = Vector3.new(0, 0, -1),
    [Enum.NormalId.Back] = Vector3.new(0, 0, 1),
    [Enum.NormalId.Left] = Vector3.new(-1, 0, 0),
    [Enum.NormalId.Right] = Vector3.new(1, 0, 0)
};

function Beam.Emit(p4: table, p5: userdata) -- Line: 31
    -- upvalues: script_Graph (copy), script_Range (copy), RunService (copy)
    if p5:IsA("Beam") and p5:GetAttribute("Transformed") then
        local Factors = p5:FindFirstChild("Factors");

        if not Factors then
            return;
        end;

        local function isStatic(p6) -- Line: 37
            return not p6 or #p6.Keypoints <= 1;
        end;

        local function getStaticValue(p7, p8) -- Line: 42
            if p7 and #p7.Keypoints ~= 0 then
                return p7.Keypoints[1].Value;
            end;

            return p8;
        end;

        local v9;

        if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
            v9 = workspace.Terrain.EmittedPartsUsingPart_icle;
        else
            v9 = Instance.new("Folder");
            v9.Name = "EmittedPartsUsingPart_icle";
            v9.Parent = workspace.Terrain;
        end;

        local Properties = Factors:FindFirstChild("Properties");
        local GraphBlender = Factors:FindFirstChild("GraphBlender");
        local TotalKeyFrames = Factors:FindFirstChild("TotalKeyFrames");
        local LifeTime = Factors:FindFirstChild("LifeTime");
        local u10 = p5:Clone();
        local v11 = {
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
        local u12 = {};

        for i, v in pairs(v11) do
            if v then
                local Size = v.Size;

                if not Size or #Size.Keypoints <= 1 then
                    local v13 = u10[i];

                    if Size and #Size.Keypoints ~= 0 then
                        v13 = Size.Keypoints[1].Value;
                    end;

                    print(i .. " is static. Setting value to: " .. tostring(v13));
                    u10[i] = v13;
                else
                    print(i .. " is a graph. Preparing for animation.");
                    u12[i] = {
                        Sequence = Size,
                        Seed = script_Graph.GenerateSeeds(Size, 20)[math.random(1, 20)]
                    };
                end;
            end;
        end;

        local ColorGraphs = GraphBlender:FindFirstChild("ColorGraphs");
        local TransparencyGraphs = GraphBlender:FindFirstChild("TransparencyGraphs");
        local u14 = script_Range.RandomValueFromRange(LifeTime.Lifetime);
        local u15 = {};
        local u16 = {};

        for _, child in pairs(TransparencyGraphs:GetChildren()) do
            table.insert(u15, child);
        end;

        for _, child in pairs(ColorGraphs:GetChildren()) do
            table.insert(u16, child);
        end;

        table.sort(u15, function(p17, p18) -- Line: 122
            return p17.Name < p18.Name;
        end);
        table.sort(u16, function(p19, p20) -- Line: 123
            return p19.Name < p20.Name;
        end);
        local u21 = 1;
        local u22 = u16[u21];
        local u23 = 1;
        local u24 = u15[u23];
        u10.Enabled = true;
        u10.Parent = v9;
        task.spawn(function() -- Line: 138
            -- upvalues: TotalKeyFrames (copy), RunService (ref), u14 (copy), u10 (ref), u24 (ref), u15 (copy), u23 (ref), u22 (ref), u16 (copy), u21 (ref), script_Graph (ref), u12 (copy)
            local u25 = tick();
            local u26 = 0;
            local u27 = 100;
            local u28 = 0;
            local u29 = 0;

            if TotalKeyFrames and TotalKeyFrames.Value > 0 then
                u27 = TotalKeyFrames.Value;
            end;

            local u30 = nil;
            u30 = RunService.Heartbeat:Connect(function() -- Line: 151
                -- upvalues: u25 (copy), u14 (ref), u10 (ref), u30 (ref), u27 (ref), u26 (ref), u24 (ref), u29 (ref), u15 (ref), u23 (ref), u22 (ref), u28 (ref), u16 (ref), u21 (ref), script_Graph (ref), u12 (ref)
                local v31 = tick() - u25;
                local v32 = v31 / u14;

                if v32 > 1 or not u10.Parent then
                    u30:Disconnect();

                    if u10 and u10.Parent then
                        u10:Destroy();
                    end;

                    return;
                end;

                local math_floor_ret = math.floor(v32 * u27);

                if u26 < math_floor_ret then
                    u26 = math_floor_ret;
                    local v33 = u26 / u27;
                    local Value = u24.DurationOfBlend.Value;

                    if u29 + Value < v31 and u15[u23 + 1] then
                        u29 = u29 + Value;
                        u23 = u23 + 1;
                        u24 = u15[u23];
                    end;

                    local Value2 = u22.DurationOfBlend.Value;

                    if u28 + Value2 < v31 and u16[u21 + 1] then
                        u28 = u28 + Value2;
                        u21 = u21 + 1;
                        u22 = u16[u21];
                    end;

                    u10.Transparency = script_Graph.BlendGraphWithTime(u10.Transparency, u24.Transparency.Transparency, u24.BlendSpeed.Transparency, v33);
                    u10.Color = script_Graph.BlendColorGraphWithTime(u10.Color, u22.Color.Color, u22.BlendSpeed.Transparency, v33);

                    for i, v in pairs(u12) do
                        u10[i] = script_Graph.QueryPointsWithTime(v33, v.Sequence, v.Seed);
                    end;
                end;
            end);
        end);
    end;
end;

function u1.Transform(p34: table, p35: userdata) -- Line: 206
    -- upvalues: Parent (copy)
    if not p35:IsA("Beam") then
        if p35:IsA("Part") or p35:IsA("MeshPart") then
            Parent.Layouts.Part.Factors:Clone().Parent = p35;
            p35:SetAttribute("Transformed", true);
            p35:SetAttribute("EmitCount", 0);
            p35:SetAttribute("EmitDuration", 0);
            p35:SetAttribute("EmitDelay", 0);
            p35:SetAttribute("IsEmitter", true);
        end;

        return;
    end;

    Parent.Layouts.Beam.Factors:Clone().Parent = p35;
    p35:SetAttribute("Transformed", true);
    p35:SetAttribute("EmitCount", 1);
    p35:SetAttribute("EmitDuration", 0);
    p35:SetAttribute("EmitDelay", 0);
    p35:SetAttribute("IsEmitter", true);
end;

function u1.Emit(p36: table, u37: any, p38: boolean) -- Line: 227
    -- upvalues: script_Graph (copy), script_Range (copy), script_Particles (copy), script_Flipbook (copy), u3 (copy), u2 (copy), RunService (copy)
    if u37:FindFirstChild("Factors") then
        if u37:FindFirstChildOfClass("SpecialMesh") and u37:FindFirstChildOfClass("Decal") then
            local v39;

            if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
                v39 = workspace.Terrain.EmittedPartsUsingPart_icle;
            else
                v39 = Instance.new("Folder");
                v39.Name = "EmittedPartsUsingPart_icle";
                v39.Parent = workspace.Terrain;
            end;

            local Factors = u37:FindFirstChild("Factors");
            local TotalKeyFrames = Factors:FindFirstChild("TotalKeyFrames");
            local MeshFlipbooks = Factors:FindFirstChild("MeshFlipbooks");
            local Main = Factors:FindFirstChild("Main");
            local VelocityVectored = Factors:FindFirstChild("VelocityVectored");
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
            local Main2 = Factors:FindFirstChild("Main");
            local v40 = script_Graph.GenerateSeeds(X.Size, 20);
            local v41 = script_Graph.GenerateSeeds(Y.Size, 20);
            local v42 = script_Graph.GenerateSeeds(Z.Size, 20);
            local v43 = script_Graph.GenerateSeeds(X3.Squash, 20);
            local v44 = script_Graph.GenerateSeeds(Y3.Squash, 20);
            local v45 = script_Graph.GenerateSeeds(Z3.Squash, 20);
            local v46 = script_Graph.GenerateSeeds(Main2.Squash, 20);
            local v47 = script_Graph.GenerateSeeds(Main.Transparency, 20);
            local Brightness = Main.Brightness;
            local math_random_ret = math.random(1, 20);
            local u48 = v40[math_random_ret];
            local u49 = v41[math_random_ret];
            local u50 = v42[math_random_ret];
            local u51 = v43[math_random_ret];
            local u52 = v44[math_random_ret];
            local u53 = v45[math_random_ret];
            local u54 = v46[math_random_ret];
            local u55 = v47[math_random_ret];
            local u56 = script_Range.RandomValueFromRange(Main.Lifetime);
            local v57 = script_Range.RandomValueFromRange(X2.Rotation);
            local v58 = script_Range.RandomValueFromRange(Y2.Rotation);
            local v59 = script_Range.RandomValueFromRange(Z2.Rotation);

            if p38 == true then
                u37 = u37:Clone();
                u37.Parent = v39;
            end;

            u37.Locked = true;
            u37:SetAttribute("IsEmitter", false);

            for _, descendant in u37:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            for _, child in u37:GetChildren() do
                if child:IsA("Attachment") then
                    script_Particles.EnableEmitChildrenAndRepeatForAttachments(child);
                end;

                if child:IsA("ParticleEmitter") then
                    script_Particles.EnableEmitSingle(child);
                end;
            end;

            local u60 = u37:FindFirstChildOfClass("Decal");
            script_Flipbook.Flip(Main, MeshFlipbooks, u60, u56);
            local u61 = u37:FindFirstChildOfClass("SpecialMesh");
            u37.Rotation = Vector3.new(v57, v58, v59);
            local Position = u37.Position;
            local EmissionDirection = Main.EmissionDirection;
            local u62;

            if VelocityVectored.Value == false then
                u62 = u3[EmissionDirection];
            else
                local v63 = u2[EmissionDirection] or u2[Enum.NormalId.Top];
                u62 = u37.CFrame[v63.vector] * v63.multiplier;
            end;

            local SpreadAngle = Main.SpreadAngle;
            local v64, v65;

            if SpreadAngle.X > 0 or SpreadAngle.Y > 0 then
                v64 = (math.random() * 2 - 1) * SpreadAngle.X;
                v65 = (math.random() * 2 - 1) * SpreadAngle.Y;
                u62 = (CFrame.lookAt(Vector3.new(), u62) * CFrame.Angles(v64, v65, 0)).LookVector;
            else
                v64 = 0;
                v65 = 0;
            end;

            local CFrame_Angles_ret = CFrame.Angles(math.rad(v64), math.rad(v65), 0);
            local _ = u62 * script_Graph.QueryPointsWithTime(0.1, Main2.Squash, u54);
            local Acceleration = Main.Acceleration;
            task.spawn(function() -- Line: 350
                -- upvalues: TotalKeyFrames (copy), RunService (ref), u56 (copy), Factors (copy), u37 (ref), script_Graph (ref), X (copy), u48 (copy), Y (copy), u49 (copy), Z (copy), u50 (copy), X3 (copy), u51 (copy), Y3 (copy), u52 (copy), Z3 (copy), u53 (copy), Main2 (copy), u54 (copy), Main (copy), u55 (copy), u62 (ref), Acceleration (copy), Position (ref), u61 (copy), u60 (copy), Brightness (copy), VelocityVectored (copy), CFrame_Angles_ret (copy), u2 (ref), EmissionDirection (copy)
                local u66 = tick();
                local u67 = 0;
                local u68 = not (TotalKeyFrames and (TotalKeyFrames.Value and TotalKeyFrames.Value > 0)) and 100 or TotalKeyFrames.Value;
                local u69 = nil;
                u69 = RunService.Heartbeat:Connect(function() -- Line: 360
                    -- upvalues: u66 (copy), u56 (ref), u67 (ref), u68 (ref), u69 (ref), Factors (ref), u37 (ref), script_Graph (ref), X (ref), u48 (ref), Y (ref), u49 (ref), Z (ref), u50 (ref), X3 (ref), u51 (ref), Y3 (ref), u52 (ref), Z3 (ref), u53 (ref), Main2 (ref), u54 (ref), Main (ref), u55 (ref), u62 (ref), Acceleration (ref), Position (ref), u61 (ref), u60 (ref), Brightness (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u2 (ref), EmissionDirection (ref)
                    local u70 = (tick() - u66) / u56;

                    if u70 >= 1 or u68 <= u67 then
                        u69:Disconnect();
                        task.delay(Factors.PartLife.Value or 0, function() -- Line: 366
                            -- upvalues: u37 (ref)
                            u37:Destroy();
                        end);

                        return;
                    end;

                    local math_floor_ret = math.floor(u70 * u68);

                    if u67 < math_floor_ret then
                        u67 = math_floor_ret;
                        task.spawn(function() -- Line: 375
                            -- upvalues: script_Graph (ref), u70 (copy), X (ref), u48 (ref), Y (ref), u49 (ref), Z (ref), u50 (ref), X3 (ref), u51 (ref), Y3 (ref), u52 (ref), Z3 (ref), u53 (ref), Main2 (ref), u54 (ref), Main (ref), u55 (ref), u56 (ref), u68 (ref), u62 (ref), Acceleration (ref), Position (ref), u61 (ref), u37 (ref), u60 (ref), Brightness (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u2 (ref), EmissionDirection (ref)
                            local v71 = script_Graph.QueryPointsWithTime(u70, X.Size, u48);
                            local v72 = script_Graph.QueryPointsWithTime(u70, Y.Size, u49);
                            local v73 = script_Graph.QueryPointsWithTime(u70, Z.Size, u50);
                            local v74 = script_Graph.QueryPointsWithTime(u70, X3.Squash, u51);
                            local v75 = script_Graph.QueryPointsWithTime(u70, Y3.Squash, u52);
                            local v76 = script_Graph.QueryPointsWithTime(u70, Z3.Squash, u53);
                            local v77 = script_Graph.QueryPointsWithTime(u70, Main2.Squash, u54);
                            local v78 = script_Graph.QueryPointsWithTime(u70, Main.Transparency, u55);
                            local v79 = script_Graph.QueryColorPointWithTime(u70, Main.Color);
                            local v80 = u70 * u56;
                            local v81 = u56 / u68;
                            local _ = u62 * v77;
                            local v82 = Position + u62 * (v77 * math.exp(-Main.Drag * v80)) * u56 / 10 + Acceleration * v80 * u56 / 10;
                            u61.Scale = Vector3.new(v71, v72, v73);
                            u37.Position = v82;
                            Position = u37.Position;
                            local CFrame_Angles_ret2 = CFrame.Angles(math.rad(v74 * v81), math.rad(v75 * v81), (math.rad(v76 * v81)));
                            u37.CFrame = u37.CFrame * CFrame_Angles_ret2;
                            u60.Transparency = v78;
                            u60.Color3 = Color3.fromRGB(v79.R * 255 * Brightness, v79.G * 255 * Brightness, v79.B * 255 * Brightness);

                            if VelocityVectored.Value == true then
                                local v83 = u2[EmissionDirection] or u2[Enum.NormalId.Top];
                                u62 = (u37.CFrame * CFrame_Angles_ret)[v83.vector] * v83.multiplier;
                            end;
                        end);
                    end;
                end);
            end);

            if p38 == true then
                return u37;
            end;
        else
            local v84;

            if workspace.Terrain:FindFirstChild("EmittedPartsUsingPart_icle") then
                v84 = workspace.Terrain.EmittedPartsUsingPart_icle;
            else
                v84 = Instance.new("Folder");
                v84.Name = "EmittedPartsUsingPart_icle";
                v84.Parent = workspace.Terrain;
            end;

            local Factors = u37:FindFirstChild("Factors");
            local TotalKeyFrames = Factors:FindFirstChild("TotalKeyFrames");
            local Main = Factors:FindFirstChild("Main");
            u37:FindFirstChildOfClass("Decal");
            u37:FindFirstChildOfClass("SpecialMesh");
            local VelocityVectored = Factors:FindFirstChild("VelocityVectored");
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
            local Main2 = Factors:FindFirstChild("Main");
            local v85 = script_Graph.GenerateSeeds(X.Size, 20);
            local v86 = script_Graph.GenerateSeeds(Y.Size, 20);
            local v87 = script_Graph.GenerateSeeds(Z.Size, 20);
            local v88 = script_Graph.GenerateSeeds(X3.Squash, 20);
            local v89 = script_Graph.GenerateSeeds(Y3.Squash, 20);
            local v90 = script_Graph.GenerateSeeds(Z3.Squash, 20);
            local v91 = script_Graph.GenerateSeeds(Main2.Squash, 20);
            local v92 = script_Graph.GenerateSeeds(Main.Transparency, 20);
            local math_random_ret = math.random(1, 20);
            local u93 = v85[math_random_ret];
            local u94 = v86[math_random_ret];
            local u95 = v87[math_random_ret];
            local u96 = v88[math_random_ret];
            local u97 = v89[math_random_ret];
            local u98 = v90[math_random_ret];
            local u99 = v91[math_random_ret];
            local u100 = v92[math_random_ret];
            local u101 = script_Range.RandomValueFromRange(Main.Lifetime);
            local v102 = script_Range.RandomValueFromRange(X2.Rotation);
            local v103 = script_Range.RandomValueFromRange(Y2.Rotation);
            local v104 = script_Range.RandomValueFromRange(Z2.Rotation);

            if p38 == true then
                u37 = u37:Clone();
                u37.Parent = v84;
            end;

            u37.Locked = true;
            u37:SetAttribute("IsEmitter", false);
            u37.Anchored = true;

            for _, descendant in u37:GetDescendants() do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            for _, child in u37:GetChildren() do
                if child:IsA("Attachment") then
                    script_Particles.EnableEmitChildrenAndRepeatForAttachments(child);
                end;

                if child:IsA("ParticleEmitter") then
                    script_Particles.EnableEmitSingle(child);
                end;
            end;

            u37.Rotation = Vector3.new(v102, v103, v104);
            local Position = u37.Position;
            local EmissionDirection = Main.EmissionDirection;
            local u105;

            if VelocityVectored.Value == false then
                u105 = u3[EmissionDirection];
            else
                local v106 = u2[EmissionDirection] or u2[Enum.NormalId.Top];
                u105 = u37.CFrame[v106.vector] * v106.multiplier;
            end;

            local SpreadAngle = Main.SpreadAngle;
            local v107, v108;

            if SpreadAngle.X > 0 or SpreadAngle.Y > 0 then
                v107 = (math.random() * 2 - 1) * SpreadAngle.X;
                v108 = (math.random() * 2 - 1) * SpreadAngle.Y;
                u105 = (CFrame.lookAt(Vector3.new(), u105) * CFrame.Angles(v107, v108, 0)).LookVector;
            else
                v107 = 0;
                v108 = 0;
            end;

            local CFrame_Angles_ret = CFrame.Angles(math.rad(v107), math.rad(v108), 0);
            local _ = u105 * script_Graph.QueryPointsWithTime(0, Main2.Squash, u99);
            local Acceleration = Main.Acceleration;
            task.spawn(function() -- Line: 541
                -- upvalues: TotalKeyFrames (copy), RunService (ref), u101 (copy), Factors (copy), u37 (ref), script_Graph (ref), X (copy), u93 (copy), Y (copy), u94 (copy), Z (copy), u95 (copy), X3 (copy), u96 (copy), Y3 (copy), u97 (copy), Z3 (copy), u98 (copy), Main2 (copy), u99 (copy), Main (copy), u100 (copy), u105 (ref), Acceleration (copy), Position (ref), VelocityVectored (copy), CFrame_Angles_ret (copy), u2 (ref), EmissionDirection (copy)
                local u109 = tick();
                local u110 = 0;
                local u111 = not (TotalKeyFrames and (TotalKeyFrames.Value and TotalKeyFrames.Value > 0)) and 100 or TotalKeyFrames.Value;
                local u112 = nil;
                u112 = RunService.Heartbeat:Connect(function() -- Line: 551
                    -- upvalues: u109 (copy), u101 (ref), u110 (ref), u111 (ref), u112 (ref), Factors (ref), u37 (ref), script_Graph (ref), X (ref), u93 (ref), Y (ref), u94 (ref), Z (ref), u95 (ref), X3 (ref), u96 (ref), Y3 (ref), u97 (ref), Z3 (ref), u98 (ref), Main2 (ref), u99 (ref), Main (ref), u100 (ref), u105 (ref), Acceleration (ref), Position (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u2 (ref), EmissionDirection (ref)
                    local v113 = (tick() - u109) / u101;

                    if v113 >= 1 or u111 <= u110 then
                        u112:Disconnect();

                        if Factors:FindFirstChild("PartLife") then
                            task.delay(Factors.PartLife.Value or 0, function() -- Line: 558
                                -- upvalues: u37 (ref)
                                u37:Destroy();
                            end);
                        else
                            u37:Destroy();
                        end;

                        return;
                    end;

                    local math_floor_ret = math.floor(v113 * u111);

                    if u110 < math_floor_ret then
                        u110 = math_floor_ret;
                        local u114 = u110 / u111;
                        task.spawn(function() -- Line: 573
                            -- upvalues: script_Graph (ref), u114 (ref), X (ref), u93 (ref), Y (ref), u94 (ref), Z (ref), u95 (ref), X3 (ref), u96 (ref), Y3 (ref), u97 (ref), Z3 (ref), u98 (ref), Main2 (ref), u99 (ref), Main (ref), u100 (ref), u101 (ref), u111 (ref), u105 (ref), Acceleration (ref), Position (ref), u37 (ref), VelocityVectored (ref), CFrame_Angles_ret (ref), u2 (ref), EmissionDirection (ref)
                            local v115 = script_Graph.QueryPointsWithTime(u114, X.Size, u93);
                            local v116 = script_Graph.QueryPointsWithTime(u114, Y.Size, u94);
                            local v117 = script_Graph.QueryPointsWithTime(u114, Z.Size, u95);
                            local v118 = script_Graph.QueryPointsWithTime(u114, X3.Squash, u96);
                            local v119 = script_Graph.QueryPointsWithTime(u114, Y3.Squash, u97);
                            local v120 = script_Graph.QueryPointsWithTime(u114, Z3.Squash, u98);
                            local v121 = script_Graph.QueryPointsWithTime(u114, Main2.Squash, u99);
                            local v122 = script_Graph.QueryPointsWithTime(u114, Main.Transparency, u100);
                            local v123 = script_Graph.QueryColorPointWithTime(u114, Main.Color);
                            local v124 = u114 * u101;
                            local v125 = u101 / u111;
                            local _ = u105 * v121;
                            local v126 = Position + u105 * (v121 * math.exp(-Main.Drag * v124)) * u101 / 10 + Acceleration * v124 * u101 / 10;
                            u37.Size = Vector3.new(v115, v116, v117);
                            u37.Position = v126;
                            Position = u37.Position;
                            local CFrame_Angles_ret2 = CFrame.Angles(math.rad(v118 * v125), math.rad(v119 * v125), (math.rad(v120 * v125)));
                            u37.CFrame = u37.CFrame * CFrame_Angles_ret2;
                            u37.Transparency = v122;
                            u37.Color = v123;

                            if VelocityVectored.Value == true then
                                local v127 = u2[EmissionDirection] or u2[Enum.NormalId.Top];
                                u105 = (u37.CFrame * CFrame_Angles_ret)[v127.vector] * v127.multiplier;
                            end;
                        end);
                    end;
                end);
            end);

            if p38 == true then
                return u37;
            end;
        end;
    end;
end;

function u1.Enable(p128: table, u129: userdata) -- Line: 629
    -- upvalues: u1 (copy)
    if not u129:FindFirstChild("Factors") then
        warn(u129.Name .. "- is not Transformed");

        return;
    end;

    local Factors = u129:FindFirstChild("Factors");
    local Main = Factors:FindFirstChild("Main");
    local Enabled = Factors:FindFirstChild("Enabled");
    task.spawn(function() -- Line: 634
        -- upvalues: Enabled (copy), u129 (copy), u1 (ref), Main (copy)
        while Enabled.Value == true and u129.Parent do
            u1:Emit(u129, true);
            task.wait(1 / Main.Rate);
        end;
    end);
end;

function u1.EnableEmit(p130: table, u131: userdata) -- Line: 645
    -- upvalues: u1 (copy)
    task.spawn(function() -- Line: 646
        -- upvalues: u131 (copy), u1 (ref)
        task.wait(u131:GetAttribute("EmitDelay"));
        local Attribute = u131:GetAttribute("EmitCount");
        task.spawn(function() -- Line: 649
            -- upvalues: Attribute (copy), u1 (ref), u131 (ref)
            for i = 1, Attribute do
                u1:Emit(u131, false);
                local _ = i;
            end;
        end);
        task.spawn(function() -- Line: 654
            -- upvalues: u131 (ref), u1 (ref)
            if u131:GetAttribute("EmitDuration") > 0 then
                local Enabled = u131:FindFirstChild("Factors").Enabled;
                Enabled.Value = true;
                u1:Enable(u131);
                task.wait(u131:GetAttribute("EmitDuration"));
                Enabled.Value = false;
            end;
        end);
    end);
end;

function u1.EnableEmitAll(p132: table, u133: userdata) -- Line: 667
    -- upvalues: u1 (copy), Beam (copy)
    print(u133.Name);
    task.spawn(function() -- Line: 669
        -- upvalues: u133 (copy), u1 (ref), Beam (ref)
        task.wait(u133:GetAttribute("EmitDelay"));

        for i = 1, u133:GetAttribute("EmitCount") do
            local u134 = u1:Emit(u133, true);
            task.spawn(function() -- Line: 674
                -- upvalues: u134 (copy), Beam (ref), u1 (ref)
                for _, descendant in u134:GetDescendants() do
                    if descendant:GetAttribute("Transformed") and descendant:GetAttribute("IsEmitter") == true then
                        if descendant:IsA("Beam") then
                            Beam:Emit(descendant);
                        else
                            u1:EnableEmit(descendant);
                        end;
                    end;
                end;
            end);
            local _ = i;
        end;
    end);
end;

function u1.AbsoluteEmit(p135, u136) -- Line: 691
    -- upvalues: Beam (copy), u1 (copy)
    task.spawn(function() -- Line: 692
        -- upvalues: u136 (copy), Beam (ref), u1 (ref)
        if u136:GetAttribute("Transformed") and u136:GetAttribute("IsEmitter") == true then
            if u136:IsA("Beam") then
                Beam:Emit(u136);

                return;
            end;

            u1:EnableEmitAll(u136);
        end;
    end);
end;

return u1;