-- ModuleScript: Rope
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Rope

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local Fade = require(script.Parent.Container.Fade);
local Range = require(script.Parent.Range);
local Pool = require(script.Parent.Pool);
local NestedEmit = require(script.Parent.NestedEmit);
local Particles = require(script.Parent.Particles);
local Turbulence = require(script.Parent.Turbulence);
local PartConstants = require(script.Parent.PartConstants);
local script_VerletSim = require(script.VerletSim);
local script_Anchors = require(script.Anchors);
local script_PDataBuilder = require(script.PDataBuilder);
local CFrame_new_ret = CFrame.new(1000000000, 1000000000, 1000000000);
local u1 = setmetatable({}, {
    __mode = "k"
});

return function(u2) -- Line: 36
    -- upvalues: Pool (copy), CFrame_new_ret (copy), u1 (copy), Graph (copy), Fade (copy), Range (copy), script_PDataBuilder (copy), script_Anchors (copy), Particles (copy), NestedEmit (copy), Turbulence (copy), PartConstants (copy), script_VerletSim (copy)
    function u2._isRope(p3) -- Line: 38
        local v4 = p3:IsA("BasePart") and p3:GetAttribute("IsRope") == true;

        return v4;
    end;

    local function buildSegment(p5) -- Line: 42
        -- upvalues: Pool (ref)
        local v6 = Pool.copyBare(p5);
        v6.Anchored = true;
        v6.CanCollide = false;
        v6.CanQuery = false;
        v6.CanTouch = false;
        v6.Massless = true;
        v6.Locked = true;
        v6.Archivable = false;

        return v6, v6:FindFirstChildWhichIsA("Decal") or v6:FindFirstChildWhichIsA("Texture");
    end;

    local function segCapFor(p7) -- Line: 55
        local math_floor_ret = math.floor((p7.SegmentCount and p7.SegmentCount.Max or 12) + 0.5);

        return math.clamp(math_floor_ret, 2, 48);
    end;

    local function buildRig(p8) -- Line: 59
        -- upvalues: Pool (ref), CFrame_new_ret (ref), u1 (ref)
        local math_floor_ret = math.floor((p8.SegmentCount and (p8.SegmentCount.Max or 12) or 12) + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret, 2, 48);
        local Model = Instance.new("Model");
        Model.Name = "Rope";
        Model.Archivable = false;
        Model:SetAttribute("_lightningBolt", true);
        local v9 = {
            segCap = math_clamp_ret,
            partCount = math_clamp_ret,
            parts = table.create(math_clamp_ret),
            decals = table.create(math_clamp_ret),
            segLen = table.create(math_clamp_ret),
            widthScale = table.create(math_clamp_ret),
            writeCFs = table.create(math_clamp_ret),
            posBuf = table.create(math_clamp_ret + 1),
            prevPosBuf = table.create(math_clamp_ret + 1)
        };

        for i = 1, math_clamp_ret do
            local v10 = Pool.copyBare(p8.RenderTemplate);
            v10.Anchored = true;
            v10.CanCollide = false;
            v10.CanQuery = false;
            v10.CanTouch = false;
            v10.Massless = true;
            v10.Locked = true;
            v10.Archivable = false;
            local v11 = v10:FindFirstChildWhichIsA("Decal") or v10:FindFirstChildWhichIsA("Texture");
            v10.Name = "Seg" .. i;
            v10.CFrame = CFrame_new_ret;
            v10.Parent = Model;
            v9.parts[i] = v10;
            v9.decals[i] = v11;
            v9.segLen[i] = 0.05;
            v9.widthScale[i] = 1;
            v9.writeCFs[i] = CFrame_new_ret;
            local _ = i;
        end;

        u1[Model] = v9;

        return Model, v9;
    end;

    local function acquireRope(p12) -- Line: 91
        -- upvalues: Pool (ref), u1 (ref), buildRig (copy)
        local math_floor_ret = math.floor((p12.SegmentCount and (p12.SegmentCount.Max or 12) or 12) + 0.5);
        local math_clamp_ret = math.clamp(math_floor_ret, 2, 48);
        local u13 = p12.Pool == true and Pool.acquire(p12.RenderTemplate, "Rope");

        if u13 then
            local v14 = u1[u13];

            if v14 and (v14.segCap == math_clamp_ret and (v14.parts[1] and v14.parts[1].Parent == u13)) then
                u13:SetAttribute("_PartIcleEmit", true);

                return u13, v14;
            end;

            pcall(function() -- Line: 101
                -- upvalues: u13 (copy)
                u13:Destroy();
            end);
        end;

        local v15, v16 = buildRig(p12);
        v15:SetAttribute("_PartIcleEmit", true);

        return v15, v16;
    end;

    local function writeVisuals(p17, p18) -- Line: 109
        -- upvalues: Graph (ref), Fade (ref)
        local Graphs = p17.Graphs;
        local Seeds = p17.Seeds;
        local v19 = Graphs.Transparency and (Graph.QueryPointsWithTime(p18, Graphs.Transparency, Seeds.Transparency) or 0) or 0;

        if p17.SkipTransparency then
            v19 = p17._curTrans or v19;
        end;

        local v20 = Graphs.Brightness and (Graph.QueryPointsWithTime(p18, Graphs.Brightness, Seeds.Brightness) or 1) or 1;
        local v21;

        if Graphs.Color and not p17.SkipColor then
            local v22 = Graph.QueryColorPointWithTime(p18, Graphs.Color);
            v21 = Color3.new(math.min(v22.R * v20, 1), math.min(v22.G * v20, 1), (math.min(v22.B * v20, 1)));
        else
            v21 = nil;
        end;

        local v23 = Graphs.Thickness and Graph.QueryPointsWithTime(p18, Graphs.Thickness, Seeds.Thickness);
        local _rig = p17._rig;
        local v24;

        if v23 then
            v24 = v23 ~= p17._curThick;
        else
            v24 = v23;
        end;

        if v23 then
            p17._curThick = v23;
        end;

        p17._curTrans = v19;
        local v25 = Fade.number(v19, Fade.of(p17._drive));

        for i = 1, _rig.segCap do
            local v26 = _rig.parts[i];
            v26.Transparency = v25;

            if v21 then
                v26.Color = v21;
            end;

            local v27 = _rig.decals[i];

            if v27 then
                v27.Transparency = v25;

                if v21 then
                    v27.Color3 = v21;
                end;
            end;

            local v28;

            if v24 then
                local math_max_ret = math.max(0.05, v23 * _rig.widthScale[i]);
                v26.Size = Vector3.new(math_max_ret, math_max_ret, _rig.segLen[i]);
                v28 = i;
            else
                v28 = i;
            end;
        end;
    end;

    local function writeSegments(p29, p30) -- Line: 141
        -- upvalues: CFrame_new_ret (ref)
        local _rig = p29._rig;
        local posBuf = _rig.posBuf;
        local _segCount = p29._segCount;
        local v31 = p29._curThick or 0.15;

        for i = 1, _segCount do
            local v32 = posBuf[i];
            local v33 = posBuf[i + 1];
            local Magnitude = (v33 - v32).Magnitude;
            local v34 = (v32 + v33) * 0.5;

            if Magnitude > 0.0001 then
                _rig.writeCFs[i] = CFrame.lookAt(v34, v33);
            else
                _rig.writeCFs[i] = CFrame.new(v34);
            end;

            local v35;

            if math.abs(Magnitude - _rig.segLen[i]) > 0.01 then
                _rig.segLen[i] = math.max(Magnitude, 0.05);
                local math_max_ret = math.max(0.05, v31 * _rig.widthScale[i]);
                _rig.parts[i].Size = Vector3.new(math_max_ret, math_max_ret, _rig.segLen[i]);
                v35 = i;
            else
                v35 = i;
            end;
        end;

        for i = _segCount + 1, _rig.segCap do
            _rig.writeCFs[i] = CFrame_new_ret;
            local _ = i;
        end;

        if p30 then
            for i = 1, _rig.segCap do
                _rig.parts[i].CFrame = _rig.writeCFs[i];
                local _ = i;
            end;

            return;
        end;

        workspace:BulkMoveTo(_rig.parts, _rig.writeCFs, Enum.BulkMoveMode.FireCFrameChanged);
    end;

    function u2.EmitRope(p36, p37, p38, p39) -- Line: 175
        -- upvalues: Range (ref), acquireRope (copy), script_PDataBuilder (ref), u2 (copy), script_Anchors (ref), Graph (ref), writeSegments (copy), writeVisuals (copy), Pool (ref), Particles (ref), NestedEmit (ref)
        if not (p37 and p37.Parent) then
            return;
        end;

        local EmitData = p36:GetEmitData(p37, p39);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v40 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v41, v42 = acquireRope(EmitData);
        local v43 = script_PDataBuilder.build(p37, EmitData, v41, v42, v40 <= 0 and 0.001 or v40, p39, p38);
        u2._seedTsOverride(v43, p37);

        if EmitData.Pool == true then
            v43._sourceRT = EmitData.RenderTemplate;
            v43._poolKind = "Rope";
        end;

        p36:_matteCarry(p39, v43, v42.parts, "Spine");
        script_Anchors.seedPose(v43);
        v43._curThick = EmitData.Thickness and (Graph.QueryPointsWithTime(0, EmitData.Thickness, v43.Seeds.Thickness) or 0.15) or 0.15;
        writeSegments(v43, true);
        writeVisuals(v43, 0);
        v41.Parent = EmitData.EmitParent or p36:GetFolder();
        Pool.restoreTrails(v41, "Rope");
        Particles.EnableEmit(v41, p36:_makeAliveCheck());
        v43._nestedAlive = { true };
        p36:_registerEmit(v43, p39);
        NestedEmit.walk(p36, EmitData.RenderTemplate, v41, v43._nestedAlive, p39);
    end;

    function u2.EmitRopeAnimate(p44, p45, p46, p47) -- Line: 205
        -- upvalues: Range (ref), buildRig (copy), script_PDataBuilder (ref), u2 (copy), script_Anchors (ref), Graph (ref), writeSegments (copy), writeVisuals (copy), Particles (ref), NestedEmit (ref)
        if not (p45 and p45.Parent) then
            return;
        end;

        if p44.ActiveAnimates[p45] then
            return;
        end;

        local EmitData = p44:GetEmitData(p45, p47);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v48 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v49, v50 = buildRig(EmitData);
        v49:SetAttribute("_PartIcleEmit", true);
        local v51 = script_PDataBuilder.build(p45, EmitData, v49, v50, v48 <= 0 and 0.001 or v48, p47, p46);
        v51.IsAnimate = true;
        v51.AnimateItem = p45;
        u2._seedTsOverride(v51, p45);
        script_Anchors.seedPose(v51);
        v51._curThick = EmitData.Thickness and (Graph.QueryPointsWithTime(0, EmitData.Thickness, v51.Seeds.Thickness) or 0.15) or 0.15;
        writeSegments(v51, true);
        writeVisuals(v51, 0);
        v49.Parent = EmitData.EmitParent or p44:GetFolder();
        Particles.EnableEmit(v49, p44:_makeAliveCheck());
        v51._nestedAlive = { true };
        p44.ActiveAnimates[p45] = v51;
        p44:_registerEmit(v51, p47);
        NestedEmit.walk(p44, EmitData.RenderTemplate, v49, v51._nestedAlive, p47);
    end;

    function u2.UpdateRope(p52, p53, p54, p55) -- Line: 234
        -- upvalues: Graph (ref), Turbulence (ref), script_Anchors (ref), PartConstants (ref), script_VerletSim (ref), writeSegments (copy), writeVisuals (copy)
        local math_max_ret = math.max((p55 - p53.StartTime) / p53.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v56;

        if p53._tsOverride == nil or p55 >= (p53._tsOverrideUntil or 0) then
            v56 = p53.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p53.Graphs.Timescale, p53.Seeds.Timescale) or 1) or 1;
        else
            v56 = p53._tsOverride;
        end;

        local v57 = p54 * v56;
        local LifeTime = p53.LifeTime;
        local v58 = p53._effectiveElapsed or 0;
        local v59 = v58 + (p53._timeFrozen and 0 or v57);
        local v60 = v59 < 0 and 0 or v59;

        if LifeTime < v60 then
            v60 = LifeTime;
        end;

        p53._effectiveElapsed = v60;
        local VisualPart = p53.VisualPart;

        if not (VisualPart and VisualPart.Parent) then
            return true;
        end;

        if p53.TotalKeyFrames <= 0 then
            return true;
        end;

        local v61;

        if math_min_ret >= 1 then
            v61 = LifeTime <= v60 and true or v60 <= 0;
        else
            v61 = false;
        end;

        if not v61 then
            local v62;

            if p53._timeFrozen == true then
                v62 = 0;
            else
                local math_abs_ret = math.abs(v57);
                v62 = math.min(math_abs_ret, 0.25);
            end;

            local math_clamp_ret = math.clamp(v60 - v58, -0.25, 0.25);
            local math_max_ret2 = math.max(v60 / LifeTime, 0);
            local math_min_ret2 = math.min(math_max_ret2, 1);
            local v63 = (p53._growIn <= 0 or math_min_ret2 >= p53._growIn) and 1 or math.max(math_min_ret2 / p53._growIn, 0.02);

            if p53._deathMode == "Retract" then
                local v64 = 1 - p53._deathWindow;

                if v64 < math_min_ret2 then
                    v63 = v63 * math.max(1 - (math_min_ret2 - v64) / p53._deathWindow, 0.02);
                end;
            elseif p53._deathMode == "Release" and (not p53._released and 1 - p53._deathWindow < math_min_ret2) then
                p53._released = true;
                p53._pinStart = false;
                p53._pinEnd = false;
            end;

            p53._restLenEff = p53._restLen * v63;

            if p53._hasMotion and math_clamp_ret ~= 0 then
                local v65 = p53.Graphs.Speed and (Graph.QueryPointsWithTime(math_min_ret2, p53.Graphs.Speed, p53.Seeds.Speed) or 0) or 0;

                if p53._drag ~= 0 then
                    v65 = v65 * math.exp(-p53._drag * v60);
                end;

                p53._motionAccelVel = p53._motionAccelVel + p53._accel * math_clamp_ret;
                p53._motionOffset = p53._motionOffset + (p53._speedDir or p53._motionDir) * (v65 * math_clamp_ret) + p53._motionAccelVel * math_clamp_ret;
            end;

            if p53._hasDisp or (p53._hasTurb or p53._hasMotion) then
                local v66;

                if p53._hasDisp then
                    local Graphs = p53.Graphs;
                    local Seeds = p53.Seeds;
                    local v67 = Graphs.PosOffsetX and (Graph.QueryPointsWithTime(math_min_ret2, Graphs.PosOffsetX, Seeds.PosOffsetX) or 0) or 0;
                    local v68 = Graphs.PosOffsetY and (Graph.QueryPointsWithTime(math_min_ret2, Graphs.PosOffsetY, Seeds.PosOffsetY) or 0) or 0;
                    local v69 = Graphs.PosOffsetZ and (Graph.QueryPointsWithTime(math_min_ret2, Graphs.PosOffsetZ, Seeds.PosOffsetZ) or 0) or 0;
                    v66 = Vector3.new(v67, v68, v69);
                else
                    v66 = Vector3.new(0, 0, 0);
                end;

                if p53._hasTurb then
                    v66 = v66 + Turbulence.sampleRaw(p53.Graphs.Turbulence, p53.Seeds.Turbulence, p53._turbSeed, p53._turbFreq, LifeTime, math_min_ret2);
                end;

                if p53._dispMode ~= "Global" then
                    v66 = script_Anchors.resolveStart(p53).Rotation:VectorToWorldSpace(v66);
                end;

                if p53._hasMotion then
                    v66 = v66 + p53._motionOffset;
                end;

                p53._anchorOffWorld = v66;
            else
                p53._anchorOffWorld = nil;
            end;

            if p53._pinMode == "Launch" then
                if p53._launchArrived then
                    if p53._launchT then
                        local _target = p53._target;

                        if _target and _target.Parent then
                            p53._launchPos = PartConstants.resolveLinkCFrame(_target).Position;
                        end;
                    end;
                elseif p53._launchT and p53._launchT <= v60 then
                    p53._launchArrived = true;
                    local _target = p53._target;

                    if _target and _target.Parent then
                        p53._launchPos = PartConstants.resolveLinkCFrame(_target).Position;
                    end;
                else
                    local v70 = p53._launchVel * v60 + p53._gravity * (0.5 * v60 * v60);

                    if not p53._launchT then
                        local v71 = p53._restLen * p53._segCount;

                        if v71 <= v70.Magnitude then
                            v70 = v70.Unit * v71;
                            p53._launchArrived = true;
                        end;
                    end;

                    p53._launchPos = p53._launchOrigin + v70;
                end;
            end;

            if v62 > 1e-6 then
                p53._windPhase = p53._windPhase + p53._windFreq * v62;
                local _rig = p53._rig;
                local math_min_ret3 = math.min(v62, script_VerletSim.SUBSTEP);
                local v72 = p53._accum + v62;
                local v73 = 0;

                while math_min_ret3 <= v72 and v73 < script_VerletSim.MAX_SUBSTEPS do
                    script_Anchors.repin(p53);
                    script_VerletSim.step(_rig.posBuf, _rig.prevPosBuf, p53._segCount, p53, math_min_ret3, p53._windPhase);
                    v72 = v72 - math_min_ret3;
                    v73 = v73 + 1;
                end;

                p53._accum = v73 == script_VerletSim.MAX_SUBSTEPS and 0 or v72;
                script_Anchors.repin(p53);
                writeSegments(p53, false);
            end;
        end;

        local math_max_ret2 = math.max(v60 / LifeTime, 0);
        local v74 = math.min(math_max_ret2, 1) * p53.TotalKeyFrames;
        local math_floor_ret = math.floor(v74);

        if math_floor_ret ~= p53.CurrentStep then
            p53.CurrentStep = math_floor_ret;
            writeVisuals(p53, math_floor_ret / p53.TotalKeyFrames);
        end;

        return v61;
    end;

    function u2._refreshRopeAnimate(p75, u76, p77) -- Line: 363
        -- upvalues: buildRig (copy), script_PDataBuilder (ref), script_Anchors (ref), Graph (ref), writeSegments (copy), writeVisuals (copy)
        u76.Link = nil;
        local _segCount = u76._segCount;
        local _restLen = u76._restLen;
        local math_floor_ret = math.floor((p77.SegmentCount and (p77.SegmentCount.Max or 12) or 12) + 0.5);
        local v78;

        if math.clamp(math_floor_ret, 2, 48) == u76._rig.segCap or not p77.RenderTemplate then
            v78 = false;
        else
            local VisualPart = u76.VisualPart;
            local v79;

            if VisualPart then
                v79 = VisualPart.Parent;
            else
                v79 = VisualPart;
            end;

            local v80, v81 = buildRig(p77);
            v80:SetAttribute("_PartIcleEmit", true);
            u76.VisualPart = v80;
            u76._rig = v81;
            v80.Parent = v79 or p75:GetFolder();

            if VisualPart then
                pcall(function() -- Line: 378
                    -- upvalues: VisualPart (copy)
                    VisualPart:Destroy();
                end);
                v78 = true;
            else
                v78 = true;
            end;
        end;

        script_PDataBuilder.readRopeParams(u76, p77, u76._rig);

        if v78 then
            pcall(function() -- Line: 383
                -- upvalues: u76 (copy), script_Anchors (ref)
                u76.VisualPart.WorldPivot = script_Anchors.resolveStart(u76);
            end);
        end;

        u76._accum = 0;
        u76._released = false;
        u76.SkipColor = nil;

        if v78 or (u76._segCount ~= _segCount or math.abs((u76._restLen or 0) - (_restLen or 0)) > 0.0001) then
            script_Anchors.seedPose(u76);
            u76._launchArrived = false;
            u76._launchPos = nil;
        end;

        u76._curThick = p77.Thickness and Graph.QueryPointsWithTime(0, p77.Thickness, u76.Seeds.Thickness) or u76._curThick;
        writeSegments(u76, false);
        writeVisuals(u76, 0);
    end;
end;