-- ModuleScript: Emit
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Emit

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local Range = require(script.Parent.Range);
local AxisLinks = require(script.Parent.AxisLinks);
local Particles = require(script.Parent.Particles);
local Flipbook = require(script.Parent.Flipbook);
local PartConstants = require(script.Parent.PartConstants);
local Pool = require(script.Parent.Pool);
local NestedEmit = require(script.Parent.NestedEmit);
local StaticPass = require(script.Parent.StaticPass);
local LinkCF = require(script.Parent.LinkCF);
local Turbulence = require(script.Parent.Turbulence);
local DecalLayers = require(script.Parent.DecalLayers);
local MeshFrames = require(script.Parent.MeshFrames);
local Colors = require(script.Parent.Container.Colors);
local Lines = require(script.Parent.Container.Lines);
local DirectionVectors = PartConstants.DirectionVectors;
local shapeFunctions = PartConstants.shapeFunctions;

return function(u1) -- Line: 25
    -- upvalues: Range (copy), LinkCF (copy), DirectionVectors (copy), shapeFunctions (copy), AxisLinks (copy), PartConstants (copy), Graph (copy), Pool (copy), Turbulence (copy), Colors (copy), Particles (copy), StaticPass (copy), DecalLayers (copy), MeshFrames (copy), Flipbook (copy), NestedEmit (copy), Lines (copy)
    function u1.EmitPart(p2, p3, p4, p5) -- Line: 31
        -- upvalues: Range (ref), LinkCF (ref), DirectionVectors (ref), shapeFunctions (ref), AxisLinks (ref), PartConstants (ref), Graph (ref), Pool (ref), Turbulence (ref), Colors (ref), Particles (ref), u1 (copy), StaticPass (ref), DecalLayers (ref), MeshFrames (ref), Flipbook (ref), NestedEmit (ref)
        if not (p3 and p3.Parent) then
            return;
        end;

        local EmitData = p2:GetEmitData(p3, p5);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v6;

        if p5 and p5.IgnoreLink then
            v6 = nil;
        else
            v6 = p4 or EmitData.Link;
        end;

        local v7 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v8 = v7 <= 0 and 0.001 or v7;
        local v9 = LinkCF.spawnAxes(EmitData, p5);
        local v10 = nil;

        if p5 then
            if p5.EventOriginResolver then
                v10 = p5.EventOriginResolver();
            end;

            v10 = v10 or p5.EventOriginCF;
        end;

        if v10 then
            if not (p5 and p5.UseFullOrigin) then
                v10 = CFrame.new(v10.Position) * p3.CFrame.Rotation;
            end;
        elseif v6 then
            local v11;

            if p5 then
                v11 = p5._linkLocal;
            else
                v11 = p5;
            end;

            local v12;

            if p5 then
                v12 = p5._sourceParentCF;
            else
                v12 = p5;
            end;

            v10 = LinkCF.spawnFrame(EmitData.LinkMode, v6, p3, p3.CFrame, v11, v12, v9);
        else
            v10 = p3.CFrame;
        end;

        local v13 = DirectionVectors[EmitData.EmissionDirection] or DirectionVectors[Enum.NormalId.Top];
        local v14 = v10[v13.vector] * v13.multiplier;
        local Vector3_new_ret = Vector3.new();
        local v15 = nil;
        local v16;

        if EmitData.UseShape then
            local v17 = shapeFunctions[EmitData.ParticleData.Shape];

            if v17 then
                local v18;

                if EmitData.ShapePart then
                    v18 = EmitData.ShapePart.CFrame or v10;
                else
                    v18 = v10;
                end;

                local v19, v20, v21 = v17(EmitData.ShapePart or p3, EmitData.ParticleData);
                local ShapeInOut = EmitData.ParticleData.ShapeInOut;

                if ShapeInOut == Enum.ParticleEmitterShapeInOut.Inward then
                    v21 = -v21;
                elseif ShapeInOut == Enum.ParticleEmitterShapeInOut.InAndOut and math.random() < 0.5 then
                    v21 = -v21;
                end;

                v15 = (v18 - v18.Position):VectorToWorldSpace(v21);

                if EmitData.ParticleData.LookAtInitially then
                    local v22, v23, v24 = v10:ToEulerAnglesXYZ();
                    v16 = CFrame.new((v18 * CFrame.new(v19)).Position) * v20 * CFrame.Angles(v22, v23, v24);
                else
                    v16 = CFrame.new((v18 * CFrame.new(v19)).Position) * v10.Rotation;
                end;
            else
                v16 = CFrame.new((v10 * CFrame.new(Vector3_new_ret)).Position) * v10.Rotation;
            end;
        else
            v16 = CFrame.new((v10 * CFrame.new(Vector3_new_ret)).Position) * v10.Rotation;
        end;

        local v25 = EmitData.DirMode or "RigidLocal";
        local v26 = AxisLinks.sampleRangeAxes(EmitData, EmitData.AxisLinks, { "RotX", "RotY", "RotZ" }, Range, p5);
        local v27 = PartConstants.composeRotation(EmitData.RotOrder or "Global", v26.RotX, v26.RotY, v26.RotZ);
        local v28 = 1;
        local v29;

        if p5 then
            v29 = p5.ParentScale;
        else
            v29 = p5;
        end;

        if v29 and v29.ScaleMotion ~= false then
            v28 = PartConstants.getParentScaleFactor(v29, os.clock(), Graph);
        end;

        local v30 = PartConstants.applyPositionOffset(v16 * v27, EmitData, v6, p3, Range, AxisLinks, p5, nil, v28);

        if v25 == "Global" then
            v30 = CFrame.new(v30.Position) * v27;
        end;

        if v15 then
            v14 = v15;
        elseif v25 == "Local" then
            v14 = v30[v13.vector] * v13.multiplier;
        elseif v25 == "Global" then
            v14 = CFrame.new()[v13.vector] * v13.multiplier;
        end;

        local v31;

        if p5 then
            v31 = p5._containerDrive;
        else
            v31 = p5;
        end;

        local X = EmitData.ParticleData.SpreadAngle.X;
        local Y = EmitData.ParticleData.SpreadAngle.Y;

        if v31 then
            X = X + v31.spreadX;
            Y = Y + v31.spreadY;
        end;

        local v32, v33;

        if X > 0 or Y > 0 then
            v32 = (math.random() * 2 - 1) * X;
            v33 = (math.random() * 2 - 1) * Y;
        else
            v32 = 0;
            v33 = 0;
        end;

        local CFrame_Angles_ret = CFrame.Angles(math.rad(v32), math.rad(v33), 0);
        local LookVector = (CFrame.lookAt(Vector3.new(), v14) * CFrame_Angles_ret).LookVector;
        local v34 = {
            SizeX = Graph.GenerateSeed(EmitData.SizeX),
            SizeY = Graph.GenerateSeed(EmitData.SizeY),
            SizeZ = Graph.GenerateSeed(EmitData.SizeZ),
            RotSpeedX = Graph.GenerateSeed(EmitData.RotSpeedX),
            RotSpeedY = Graph.GenerateSeed(EmitData.RotSpeedY),
            RotSpeedZ = Graph.GenerateSeed(EmitData.RotSpeedZ),
            PosOffsetX = Graph.GenerateSeed(EmitData.PosOffsetX),
            PosOffsetY = Graph.GenerateSeed(EmitData.PosOffsetY),
            PosOffsetZ = Graph.GenerateSeed(EmitData.PosOffsetZ),
            Speed = Graph.GenerateSeed(EmitData.Speed),
            Brightness = Graph.GenerateSeed(EmitData.Brightness),
            Transparency = Graph.GenerateSeed(EmitData.Transparency),
            AccelStrength = Graph.GenerateSeed(EmitData.AccelStrength),
            Timescale = Graph.GenerateSeed(EmitData.Timescale)
        };
        AxisLinks.applyGraphAxisAliases(EmitData, v34, EmitData.AxisLinks);
        local InvertMotion = EmitData.InvertMotion;
        local v35, v36;

        if InvertMotion then
            local v37 = v30.Rotation * v27:Inverse();
            local v38;

            if p5 then
                v38 = p5._linkLocal;
            else
                v38 = p5;
            end;

            local v39;

            if v9 then
                v39 = p3.CFrame or nil;
            else
                v39 = nil;
            end;

            v35, v36 = p2:PreSimulateForward(EmitData, v34, v30, LookVector, CFrame_Angles_ret, v6, v8, nil, v37, v38, v39);
        else
            v35 = nil;
            v36 = nil;
        end;

        local v40 = Pool.acquireOrCopyBare(EmitData.RenderTemplate, "Part", EmitData.Pool);
        v40.Archivable = false;
        local v41;

        if p5 then
            v41 = p5._linkLocal;
        else
            v41 = p5;
        end;

        local v42 = LinkCF.emitParentFrame(EmitData.LinkMode, v6, v41, v9, p3.CFrame);

        if InvertMotion and v35 then
            v30 = v35[v36 or EmitData.TotalKeyFrames] or v35[0];
            v40.CFrame = v42 * v30;
        else
            if v6 then
                v30 = v42:ToObjectSpace(v30) or v30;
            end;

            v40.CFrame = v42 * v30;
        end;

        local u43 = {
            Type = "Part",
            VisualPart = v40,
            Link = v6,
            LinkMode = EmitData.LinkMode,
            LinkAxes = EmitData.LinkAxes
        };
        local v44;

        if p5 then
            v44 = p5._linkLocal or nil;
        else
            v44 = nil;
        end;

        u43._linkLocal = v44;
        u43._rigidLocalParentCF = LinkCF.rigidSnapshot(EmitData.LinkMode, v6, v42);
        u43.Events = EmitData.Events;
        u43.SpecialMesh = v40:FindFirstChildOfClass("SpecialMesh");
        u43.Decal = v40:FindFirstChildOfClass("Decal");
        u43.SurfaceAppearance = v40:FindFirstChildOfClass("SurfaceAppearance");
        u43.StartTime = os.clock();
        u43.TotalKeyFrames = InvertMotion and v36 or math.max(1, EmitData.TotalKeyFrames);
        u43.CurrentStep = 0;
        u43.AccumulatedDT = 0;
        u43.LifeTime = v8;
        u43.PartLife = EmitData.PartLife;
        u43.CurrentPosition = v40.Position;
        u43.LocalCF = v30;
        u43.BaseDirection = LookVector;
        u43._accelVel = Vector3.new(0, 0, 0);
        u43.SpeedMultiplier = 1;
        u43._spinRate = Vector3.new(0, 0, 0);
        u43._spinAccumX = 0;
        u43._spinAccumY = 0;
        u43._spinAccumZ = 0;
        u43.EmissionDirection = EmitData.EmissionDirection;
        u43.SpreadRotation = CFrame_Angles_ret;
        u43.Acceleration = EmitData.ParticleData.Acceleration;
        u43.Drag = EmitData.ParticleData.Drag;
        u43.VelocityVectored = EmitData.VelocityVectored;
        u43.InvertMotion = InvertMotion;
        u43.SimLocalCFrames = v35;
        u43.RotMode = EmitData.RotMode or "OverLife";
        u43.RotOrder = EmitData.RotOrder or "Global";
        u43.AccRotX = 0;
        u43.AccRotY = 0;
        u43.AccRotZ = 0;
        u43.Orientation = EmitData.Orientation;
        u43.ZOffset = EmitData.ZOffset;
        u43._localWorldCF = v30;
        u43.SpawnRotation = v30.Rotation;
        u43.SpawnEmitterRotation = v30.Rotation * v27:Inverse();
        u43.DisplacementMode = EmitData.DisplacementMode;
        u43._sleepRadius = v40 and v40:IsA("BasePart") and (v40.Size.Magnitude * 0.5 or 1) or 1;
        u43._prevWorldOff = Vector3.new(0, 0, 0);
        u43.HasPosOffsetGraphs = (EmitData.PosOffsetX ~= nil or EmitData.PosOffsetY ~= nil) and true or EmitData.PosOffsetZ ~= nil;
        local v45;

        if EmitData.AccelerationTowardsInstance == true and (EmitData.AccelTarget ~= nil and EmitData.AccelStrength ~= nil) then
            v45 = not EmitData.InvertMotion;
        else
            v45 = false;
        end;

        u43.HasTargetAccel = v45;
        u43.AccelTarget = EmitData.AccelTarget;
        u43.TargetVel = Vector3.new(0, 0, 0);
        u43.NeedsFullIteration = EmitData.VelocityVectored;
        local v46;

        if EmitData.RotMode == "Speed" then
            v46 = not EmitData.VelocityVectored;
        else
            v46 = false;
        end;

        u43.NeedsRotAccum = v46;
        u43.HasDrag = EmitData.ParticleData.Drag ~= 0;
        u43.HasAccel = EmitData.ParticleData.Acceleration.Magnitude > 0;
        u43.HasDecal = v40:FindFirstChildOfClass("Decal") ~= nil;
        u43.DecalLayersMode = EmitData.DecalLayersMode;
        u43.Graphs = {
            SizeX = EmitData.SizeX,
            SizeY = EmitData.SizeY,
            SizeZ = EmitData.SizeZ,
            RotSpeedX = EmitData.RotSpeedX,
            RotSpeedY = EmitData.RotSpeedY,
            RotSpeedZ = EmitData.RotSpeedZ,
            PosOffsetX = EmitData.PosOffsetX,
            PosOffsetY = EmitData.PosOffsetY,
            PosOffsetZ = EmitData.PosOffsetZ,
            Speed = EmitData.Speed,
            Brightness = EmitData.Brightness,
            Transparency = EmitData.Transparency,
            Color = EmitData.Color,
            AccelStrength = EmitData.AccelStrength,
            Timescale = EmitData.Timescale
        };
        u43.Seeds = v34;
        u43._effectiveElapsed = Graph.InitialEffectiveElapsed(EmitData.Timescale, v34.Timescale, v8);

        if u43.HasPosOffsetGraphs then
            local v47 = u43.Graphs.PosOffsetX and (Graph.QueryPointsWithTime(0, u43.Graphs.PosOffsetX, u43.Seeds.PosOffsetX) or 0) or 0;
            local v48 = u43.Graphs.PosOffsetY and (Graph.QueryPointsWithTime(0, u43.Graphs.PosOffsetY, u43.Seeds.PosOffsetY) or 0) or 0;
            local v49 = u43.Graphs.PosOffsetZ and (Graph.QueryPointsWithTime(0, u43.Graphs.PosOffsetZ, u43.Seeds.PosOffsetZ) or 0) or 0;
            local v50 = PartConstants.resolveDisplacement(Vector3.new(v47, v48, v49), EmitData.DisplacementMode or "Global", u43.SpawnRotation, u43.SpawnEmitterRotation);
            u43._prevWorldOff = v50;

            if v47 ~= 0 or (v48 ~= 0 or v49 ~= 0) then
                u43.LocalCF = u43.LocalCF + v50;
                u43.VisualPart.CFrame = u43.VisualPart.CFrame + v50;
            end;
        end;

        Turbulence.buildInto(u43, EmitData);
        local v51 = Graph.QueryPointsWithTime(0, u43.Graphs.SizeX, u43.Seeds.SizeX);
        local v52 = Graph.QueryPointsWithTime(0, u43.Graphs.SizeY, u43.Seeds.SizeY);
        local Vector3_new_ret2 = Vector3.new(v51, v52, Graph.QueryPointsWithTime(0, u43.Graphs.SizeZ, u43.Seeds.SizeZ));
        local v53 = Graph.QueryPointsWithTime(0, u43.Graphs.Transparency, u43.Seeds.Transparency);
        local u54 = Graph.QueryColorPointWithTime(0, u43.Graphs.Color);
        local u55 = Graph.QueryPointsWithTime(0, u43.Graphs.Brightness, u43.Seeds.Brightness);

        if v31 then
            u43._drive = v31;
            Vector3_new_ret2 = Vector3_new_ret2 * v31.scale;
            u55 = u55 * v31.brightness;

            if v31.look then
                u54 = Colors.driven(u43, u54, v31);
            end;
        end;

        if u43.SpecialMesh then
            u43.SpecialMesh.Scale = Vector3_new_ret2;
        else
            u43.VisualPart.Size = Vector3_new_ret2;
        end;

        if u43.SurfaceAppearance then
            u43.VisualPart.Transparency = v53;
            u43.VisualPart.Color = Color3.fromRGB(u54.R * 255, u54.G * 255, u54.B * 255);
            u43.SurfaceAppearance.Color = Color3.fromRGB(u54.R * 255, u54.G * 255, u54.B * 255);
            pcall(function() -- Line: 329
                -- upvalues: u43 (copy), u54 (ref), u55 (ref)
                u43.SurfaceAppearance.EmissiveTint = Color3.new(u54.R * u55, u54.G * u55, u54.B * u55);
            end);
        elseif u43.Decal and not EmitData.DecalLayersMode then
            u43.Decal.Transparency = v53;
            u43.Decal.Color3 = Color3.fromRGB(u54.R * 255 * u55, u54.G * 255 * u55, u54.B * 255 * u55);
        else
            local v56 = EmitData.DecalLayersMode and u55 or 1;

            if v31 and not EmitData.DecalLayersMode then
                v56 = v31.brightness;
            end;

            u43.VisualPart.Transparency = v53;
            u43.VisualPart.Color = Color3.fromRGB(u54.R * 255 * v56, u54.G * 255 * v56, u54.B * 255 * v56);
        end;

        for _, descendant in v40:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;

        v40.Parent = EmitData.EmitParent or p2:GetFolder();

        for _, descendant in v40:GetDescendants() do
            if descendant:IsA("Trail") and not descendant:GetAttribute("Transformed") then
                local Parent = descendant.Parent;
                local v57 = descendant;
                local v58 = false;

                while Parent and Parent ~= v40 do
                    if Parent:GetAttribute("Transformed") then
                        v58 = true;
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                if not v58 and v57:GetAttribute("EmitDuration") ~= nil then
                    if v57.Enabled ~= true then
                        v57.Enabled = true;
                    end;

                    if v57:GetAttribute("_pooledTrailEnabled") ~= nil then
                        v57:SetAttribute("_pooledTrailEnabled", true);
                    end;
                end;
            end;
        end;

        Pool.restoreTrails(v40, "Part");
        p2:_adoptIntoContainer(u43, p5);
        local v59 = p2:_makeAliveCheck();

        for _, child in v40:GetChildren() do
            if child:IsA("Attachment") then
                Particles.EnableEmitChildrenAndRepeatForAttachments(child, v59);
            end;

            Particles.EnableEmitSingle(child, v59);
        end;

        if p5 and p5.ParentScale then
            u43.ParentScale = p5.ParentScale;
        end;

        u43._sourceItem = p3;
        u1._seedTsOverride(u43, p3);

        if EmitData.Pool ~= false then
            u43._sourceRT = EmitData.RenderTemplate;
            u43._poolKind = "Part";
        end;

        StaticPass.apply(u43);
        p2:_applyEmitVisualPasses(u43);
        u43._nestedAlive = { true };
        p2:_registerEmit(u43, p5);
        DecalLayers.attach(u43, EmitData, v40, v8, false);
        MeshFrames.attach(u43, EmitData, v40, v8, false);

        if EmitData.CachedMeshTextures and #EmitData.CachedMeshTextures > 0 then
            local SurfaceAppearance = u43.SurfaceAppearance;

            if not (SurfaceAppearance or (EmitData.DecalLayersMode or EmitData.MeshFramesTextured)) then
                SurfaceAppearance = u43.Decal;
            end;

            if not (SurfaceAppearance or (not v40:IsA("MeshPart") or u43.Layers)) then
                if not EmitData.MeshFramesTextured then
                    SurfaceAppearance = v40;
                end;
            end;

            if SurfaceAppearance then
                Flipbook.Flip(u43, EmitData.ParticleData, EmitData.CachedMeshTextures, SurfaceAppearance, v8);
            end;
        end;

        NestedEmit.walk(p2, EmitData.RenderTemplate, v40, u43._nestedAlive, p5, u43.ParentScale);
    end;

    function u1.EmitBeam(p60, p61, p62, p63) -- Line: 425
        -- upvalues: Pool (ref), Graph (ref), Range (ref), u1 (copy), Lines (ref), Flipbook (ref)
        if not (p61 and p61.Parent) then
            return;
        end;

        local EmitData = p60:GetEmitData(p61, p63);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v64 = Pool.acquireOrClone(EmitData.RenderTemplate, "Beam", EmitData.Pool);
        v64.Archivable = false;
        v64.Enabled = true;

        if EmitData.FaceCamera ~= nil then
            v64.FaceCamera = EmitData.FaceCamera;
        end;

        if EmitData.ZOffset ~= nil then
            v64.ZOffset = EmitData.ZOffset;
        end;

        if EmitData.TextureMode ~= nil then
            v64.TextureMode = EmitData.TextureMode;
        end;

        local v65;

        if p63 then
            v65 = p63._parentCloneMap;
        else
            v65 = p63;
        end;

        local Attachment0 = EmitData.RenderTemplate.Attachment0;
        local Attachment1 = EmitData.RenderTemplate.Attachment1;
        local v66;

        if v65 then
            if Attachment0 then
                v66 = v65[Attachment0];
            else
                v66 = Attachment0;
            end;
        else
            v66 = v65;
        end;

        if v65 then
            if Attachment1 then
                v65 = v65[Attachment1];
            else
                v65 = Attachment1;
            end;
        end;

        if v66 and v66.Parent then
            Attachment0 = v66 or Attachment0;
        end;

        v64.Attachment0 = Attachment0;

        if v65 and v65.Parent then
            Attachment1 = v65 or Attachment1;
        end;

        v64.Attachment1 = Attachment1;
        local v67 = {};

        for i, v in pairs(EmitData.BeamProps) do
            if v then
                if Graph.IsStatic(v) then
                    v64[i] = Graph.GetStaticValue(v, v64[i]);
                else
                    local v68 = Graph.GenerateSeed(v);
                    v67[i] = {
                        Sequence = v,
                        Seed = v68
                    };

                    if i ~= "TextureSpeed" then
                        local v69 = Graph.QueryPointsWithTime(0, v, v68);

                        if i == "Segments" then
                            local math_round_ret = math.round(v69);
                            v69 = math.max(20, math_round_ret);
                        end;

                        v64[i] = v69;
                    end;
                end;
            end;
        end;

        if v67.TextureSpeed then
            v64.TextureSpeed = 0;
        end;

        local v70, v71 = Graph.CollectGraphStates(EmitData.GraphBlender);
        local v72 = {};

        for i = 1, #v70 - 1 do
            v72[i] = Graph.PrecomputeMergedTimes(v70[i].Graph, v70[i + 1].Graph);
            local _ = i;
        end;

        local v73 = {};

        for i = 1, #v71 - 1 do
            v73[i] = Graph.PrecomputeMergedColorTimes(v71[i].Graph, v71[i + 1].Graph);
            local _ = i;
        end;

        if #v70 > 0 then
            v64.Transparency = v70[1].Graph;
        end;

        if #v71 > 0 then
            v64.Color = v71[1].Graph;
        end;

        v64.Parent = EmitData.EmitParent or p60:GetFolder();
        local v74 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v75 = v74 <= 0 and 0.001 or v74;
        local v76 = Graph.GenerateSeed(EmitData.BeamTimescale);
        local v77 = {
            Type = "Beam",
            CurrentStep = 0,
            VisualPart = v64,
            Link = p62,
            Events = EmitData.Events,
            StartTime = os.clock(),
            TotalKeyFrames = math.max(1, EmitData.TotalKeyFrames),
            LifeTime = v75,
            PartLife = EmitData.PartLife or 0,
            AnimatedProps = v67,
            TransStates = v70,
            ColorStates = v71,
            TransMergedTimes = v72,
            ColorMergedTimes = v73,
            Graphs = {
                Timescale = EmitData.BeamTimescale
            },
            Seeds = {
                Timescale = v76
            },
            _effectiveElapsed = Graph.InitialEffectiveElapsed(EmitData.BeamTimescale, v76, v75)
        };

        if p63 and p63.ParentScale then
            v77.ParentScale = p63.ParentScale;
            v77._baseWidth0 = v64.Width0;
            v77._baseWidth1 = v64.Width1;
            v77._baseCurveSize0 = v64.CurveSize0;
            v77._baseCurveSize1 = v64.CurveSize1;
            v77._baseTextureLength = v64.TextureLength;
            v77._baseSegments = v64.Segments;
        end;

        v77._sourceItem = p61;
        u1._seedTsOverride(v77, p61);

        if EmitData.Pool ~= false then
            v77._sourceRT = EmitData.RenderTemplate;
            v77._poolKind = "Beam";
        end;

        if p63 and p63._containerDrive then
            Lines.carry(v77, "Beam", p63._containerDrive);
        end;

        p60:_registerEmit(v77, p63);

        if EmitData.CachedBeamTextures and (#EmitData.CachedBeamTextures > 0 and EmitData.FlipbookParticle) then
            Flipbook.FlipBeam(v77, EmitData.FlipbookParticle, EmitData.CachedBeamTextures, v64, v75);
        end;
    end;
end;