-- ModuleScript: Lightning
-- Path: ReplicatedStorage/RaceGame/Part_Icles/Lightning

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local Fade = require(script.Parent.Container.Fade);
local Range = require(script.Parent.Range);
local Pool = require(script.Parent.Pool);
local PartConstants = require(script.Parent.PartConstants);
local AxisLinks = require(script.Parent.AxisLinks);
local NestedEmit = require(script.Parent.NestedEmit);
local Particles = require(script.Parent.Particles);
local Turbulence = require(script.Parent.Turbulence);
local Events = require(script.Parent.Events);
local script_BoltGen = require(script.BoltGen);
local DirectionVectors = PartConstants.DirectionVectors;
local script_Rig = require(script.Rig);
local buildRig = script_Rig.buildRig;
local acquireBolt = script_Rig.acquireBolt;
local layoutFor = script_Rig.layoutFor;
local flushCFrames = script_Rig.flushCFrames;
local FAR_CFRAME = script_Rig.FAR_CFRAME;
local u1 = -1;
local u2 = 0;
local u3 = false;
local u4 = 0;

return function(u5) -- Line: 46
    -- upvalues: script_BoltGen (copy), FAR_CFRAME (copy), script_Rig (copy), Graph (copy), flushCFrames (copy), Fade (copy), Events (copy), Range (copy), acquireBolt (copy), u2 (ref), Pool (copy), Particles (copy), NestedEmit (copy), buildRig (copy), u1 (ref), u3 (ref), u4 (ref), Turbulence (copy), DirectionVectors (copy), AxisLinks (copy), PartConstants (copy), layoutFor (copy)
    function u5._isLightning(p6) -- Line: 48
        local v7 = p6:IsA("BasePart") and p6:GetAttribute("IsLightning") == true;

        return v7;
    end;

    local script_Endpoints = require(script.Endpoints);
    local script_ImpactDisk = require(script.ImpactDisk);
    local sampleShape = script_Endpoints.sampleShape;
    local resolveEndpoints = script_Endpoints.resolveEndpoints;

    local function writeSizes(p8, p9, p10) -- Line: 57
        -- upvalues: script_BoltGen (ref)
        for i = 1, script_BoltGen.planSizes(p8, p9, p10) do
            local v11 = p8.sizeWriteIdx[i];
            local math_max_ret = math.max(0.05, p9 * p8.widthScale[v11] * p8.taper[v11]);
            p8.parts[v11].Size = Vector3.new(math_max_ret, math_max_ret, p8.segLen[v11]);
            local _ = i;
        end;
    end;

    local function applyRoll(u12, p13) -- Line: 66
        -- upvalues: resolveEndpoints (copy), script_BoltGen (ref), FAR_CFRAME (ref), script_Rig (ref), Graph (ref), writeSizes (copy), flushCFrames (ref), script_ImpactDisk (copy)
        local _rig = u12._rig;
        local u14, u15, v16 = resolveEndpoints(u12);
        u12._totalLen = script_BoltGen.roll(_rig, u12, u15, v16, FAR_CFRAME);

        if u12._shapeMode ~= "Jitter" then
            script_BoltGen.applyScroll(_rig, u12, u12._scrollPhase or 0);
            script_BoltGen.applyScrollForks(_rig, u12, u12._scrollPhase or 0);
        end;

        script_Rig.applyTaper(_rig, u12.Graphs.ThicknessProfile, u12.Seeds.ThicknessProfile, u12._totalLen);
        local v17 = script_BoltGen.diffLive(_rig);
        local Gradient = u12.Graphs.Gradient;

        if not p13 and v17 > 0 then
            local _curShownTrans = u12._curShownTrans;
            local v18;

            if Gradient then
                v18 = nil;
            else
                v18 = u12._curColor or nil;
            end;

            for i = 1, v17 do
                local v19 = _rig.newlyLiveIdx[i];
                local v20 = _rig.parts[v19];

                if _curShownTrans then
                    v20.Transparency = _curShownTrans;
                end;

                if v18 then
                    v20.Color = v18;
                end;

                local v21 = _rig.decals[v19];
                local v22;

                if v21 then
                    if _curShownTrans then
                        v21.Transparency = _curShownTrans;
                    end;

                    if v18 then
                        v21.Color3 = v18;
                        v22 = i;
                    else
                        v22 = i;
                    end;
                else
                    v22 = i;
                end;
            end;
        end;

        if Gradient and not u12.SkipColor then
            local v23 = 1 / math.max(_rig.maxReveal or 0, 0.0001);
            local _curTint = u12._curTint;

            for i = 1, _rig.partCount do
                local v24;

                if _rig.prevLive[i] then
                    local math_clamp_ret = math.clamp((_rig.revealDist[i] + _rig.segLen[i] * 0.5) * v23, 0, 1);
                    local v25 = Graph.QueryColorPointWithTime(math_clamp_ret, Gradient);
                    _rig.gradColor[i] = v25;

                    if p13 then
                        v24 = i;
                    else
                        if _curTint then
                            v25 = Color3.new(math.min(v25.R * _curTint.R, 1), math.min(v25.G * _curTint.G, 1), (math.min(v25.B * _curTint.B, 1))) or v25;
                        end;

                        _rig.parts[i].Color = v25;
                        local v26 = _rig.decals[i];

                        if v26 then
                            v26.Color3 = v25;
                            v24 = i;
                        else
                            v24 = i;
                        end;
                    end;
                else
                    v24 = i;
                end;
            end;
        end;

        writeSizes(_rig, u12._curThick or 0.15, p13);
        pcall(function() -- Line: 112
            -- upvalues: u12 (copy), u15 (copy), u14 (copy)
            u12.VisualPart.WorldPivot = CFrame.new(u15) * u14.Rotation;
        end);
        flushCFrames(u12, p13);

        if u12._impactDisk then
            script_ImpactDisk.place(u12, u15, v16);
        end;
    end;

    local function writeVisuals(p27, p28) -- Line: 117
        -- upvalues: Graph (ref), Fade (ref), writeSizes (copy), script_ImpactDisk (copy)
        local Graphs = p27.Graphs;
        local Seeds = p27.Seeds;
        local v29 = Graphs.Transparency and (Graph.QueryPointsWithTime(p28, Graphs.Transparency, Seeds.Transparency) or 0) or 0;

        if p27.SkipTransparency then
            v29 = p27._curTrans or v29;
        end;

        local v30 = Graphs.Brightness and (Graph.QueryPointsWithTime(p28, Graphs.Brightness, Seeds.Brightness) or 1) or 1;
        local v31;

        if Graphs.Color and not p27.SkipColor then
            local v32 = Graph.QueryColorPointWithTime(p28, Graphs.Color);
            v31 = Color3.new(math.min(v32.R * v30, 1), math.min(v32.G * v30, 1), (math.min(v32.B * v30, 1)));
        else
            v31 = nil;
        end;

        local v33 = Graphs.Thickness and Graph.QueryPointsWithTime(p28, Graphs.Thickness, Seeds.Thickness);
        local _rig = p27._rig;
        local v34;

        if v33 then
            v34 = v33 ~= p27._curThick;
        else
            v34 = v33;
        end;

        if v33 then
            p27._curThick = v33;
        end;

        p27._curTrans = v29;
        local v35 = Fade.number(v29, Fade.of(p27._drive));
        p27._curShownTrans = v35;
        p27._curBright = v30;

        if v31 then
            p27._curColor = v31;
            p27._curTint = v31;
        end;

        local Gradient = Graphs.Gradient;

        for i = 1, _rig.partCount do
            local v36;

            if _rig.prevLive[i] then
                local v37 = _rig.parts[i];
                v37.Transparency = v35;
                local v38 = _rig.decals[i];

                if v38 then
                    v38.Transparency = v35;
                end;

                if v31 then
                    local v39;

                    if Gradient then
                        local v40 = _rig.gradColor[i];

                        if v40 then
                            v39 = Color3.new(math.min(v40.R * v31.R, 1), math.min(v40.G * v31.G, 1), (math.min(v40.B * v31.B, 1)));
                        else
                            v39 = v31;
                        end;
                    else
                        v39 = v31;
                    end;

                    v37.Color = v39;

                    if v38 then
                        v38.Color3 = v39;
                        v36 = i;
                    else
                        v36 = i;
                    end;
                else
                    v36 = i;
                end;
            else
                v36 = i;
            end;
        end;

        if v34 then
            writeSizes(_rig, v33, false);
        end;

        if p27._impactDisk then
            script_ImpactDisk.write(p27, p28);
        end;
    end;

    local script_PDataBuilder = require(script.PDataBuilder);
    local build = script_PDataBuilder.build;

    local function buildSeekParams(u41, p42) -- Line: 168
        -- upvalues: Events (ref)
        if p42._endpointMode ~= "Seek" then
            return;
        end;

        local u43 = Events.makeHitParams(p42);
        u43.RespectCanCollide = true;
        pcall(function() -- Line: 172
            -- upvalues: u43 (copy), u41 (copy)
            u43:AddToFilter(u41:GetFolder());
            u43:AddToFilter(u41:GetPoolFolder());
        end);

        function p42._seekRayFn(p44, p45) -- Line: 176
            -- upvalues: u43 (copy)
            return workspace:Raycast(p44, p45, u43);
        end;
    end;

    local function fireSeekHit(p46, p47) -- Line: 181
        -- upvalues: script_Endpoints (copy), Events (ref)
        if not p47._seekNewHit then
            return;
        end;

        if not script_Endpoints.glideArrived(p47) then
            return;
        end;

        p47._seekNewHit = nil;

        if not (p47.Events and (p47.Events.OnHit and p47._seekHit)) then
            return;
        end;

        local _seekHit = p47._seekHit;
        local v48 = Events.makePayload(p46, p47, "OnHit", nil);
        v48.HitInstance = _seekHit.Instance;
        v48.Other = _seekHit.Instance;
        v48.HitPosition = _seekHit.Position;
        v48.HitNormal = _seekHit.Normal;
        Events.fire(p46, p47, "OnHit", p47.EventChainCtx, v48);
    end;

    function u5.EmitLightning(p49, p50, p51, p52) -- Line: 195
        -- upvalues: Range (ref), acquireBolt (ref), build (copy), u5 (copy), Graph (ref), buildSeekParams (copy), u2 (ref), applyRoll (copy), writeVisuals (copy), script_ImpactDisk (copy), Pool (ref), Particles (ref), NestedEmit (ref), fireSeekHit (copy)
        if not (p50 and p50.Parent) then
            return;
        end;

        local EmitData = p49:GetEmitData(p50, p52);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v53 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v54, v55 = acquireBolt(EmitData);
        local v56 = build(p50, EmitData, v54, v55, v53 <= 0 and 0.001 or v53, p52);
        v56._parentLink = p51;
        p49:_matteCarry(p52, v56, v55.parts, "Spine", v55.mainSegs);

        if p52 then
            local v57;

            if p52.EventOriginResolver then
                v57 = p52.EventOriginResolver();
            else
                v57 = nil;
            end;

            local v58 = v57 or p52.EventOriginCF;

            if v58 then
                v56._startCFOverride = p52.UseFullOrigin and v58 and v58 or CFrame.new(v58.Position) * p50.CFrame.Rotation;
            end;
        end;

        u5._seedTsOverride(v56, p50);

        if EmitData.Pool ~= false then
            v56._sourceRT = EmitData.RenderTemplate;
            v56._poolKind = "Lightning";
        end;

        v56._curThick = EmitData.Thickness and (Graph.QueryPointsWithTime(0, EmitData.Thickness, v56.Seeds.Thickness) or 0.15) or 0.15;
        buildSeekParams(p49, v56);
        u2 = u2 + 1;
        applyRoll(v56, true);
        writeVisuals(v56, 0);
        v54.Parent = EmitData.EmitParent or p49:GetFolder();
        script_ImpactDisk.attach(p49, v56, EmitData);
        Pool.restoreTrails(v54, "Lightning");
        Particles.EnableEmit(v54, p49:_makeAliveCheck());
        p49:_registerEmit(v56, p52);
        NestedEmit.walk(p49, EmitData.RenderTemplate, v54, v56._nestedAlive, p52);
        fireSeekHit(p49, v56);
    end;

    function u5.EmitLightningAnimate(p59, p60, p61, p62) -- Line: 239
        -- upvalues: Range (ref), buildRig (ref), build (copy), u5 (copy), Graph (ref), buildSeekParams (copy), u2 (ref), applyRoll (copy), writeVisuals (copy), script_ImpactDisk (copy), Particles (ref), NestedEmit (ref), fireSeekHit (copy)
        if not (p60 and p60.Parent) then
            return;
        end;

        if p59.ActiveAnimates[p60] then
            return;
        end;

        local EmitData = p59:GetEmitData(p60, p62);

        if not (EmitData and EmitData.RenderTemplate) then
            return;
        end;

        local v63 = Range.RandomValueFromRange(EmitData.Lifetime);
        local v64, v65 = buildRig(EmitData);
        v64:SetAttribute("_PartIcleEmit", true);
        local v66 = build(p60, EmitData, v64, v65, v63 <= 0 and 0.001 or v63, p62);
        v66._parentLink = p61;
        v66.IsAnimate = true;
        v66.AnimateItem = p60;
        u5._seedTsOverride(v66, p60);
        v66._curThick = EmitData.Thickness and (Graph.QueryPointsWithTime(0, EmitData.Thickness, v66.Seeds.Thickness) or 0.15) or 0.15;
        buildSeekParams(p59, v66);
        u2 = u2 + 1;
        applyRoll(v66, true);
        writeVisuals(v66, 0);
        v64.Parent = EmitData.EmitParent or p59:GetFolder();
        script_ImpactDisk.attach(p59, v66, EmitData);
        Particles.EnableEmit(v64, p59:_makeAliveCheck());
        p59.ActiveAnimates[p60] = v66;
        p59:_registerEmit(v66, p62);
        NestedEmit.walk(p59, EmitData.RenderTemplate, v64, v66._nestedAlive, p62);
        fireSeekHit(p59, v66);
    end;

    function u5.UpdateLightning(p67, p68, p69, p70) -- Line: 272
        -- upvalues: Graph (ref), u1 (ref), u2 (ref), u3 (ref), u4 (ref), Turbulence (ref), applyRoll (copy), fireSeekHit (copy), script_Endpoints (copy), flushCFrames (ref), FAR_CFRAME (ref), script_BoltGen (ref), writeSizes (copy), writeVisuals (copy)
        local math_max_ret = math.max((p70 - p68.StartTime) / p68.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v71;

        if p68._tsOverride == nil or p70 >= (p68._tsOverrideUntil or 0) then
            v71 = p68.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p68.Graphs.Timescale, p68.Seeds.Timescale) or 1) or 1;
        else
            v71 = p68._tsOverride;
        end;

        local v72 = p69 * v71;
        local LifeTime = p68.LifeTime;
        local v73 = p68._effectiveElapsed or 0;
        local v74 = v73 + (p68._timeFrozen and 0 or v72);
        local v75 = v74 < 0 and 0 or v74;

        if LifeTime < v75 then
            v75 = LifeTime;
        end;

        p68._effectiveElapsed = v75;
        local VisualPart = p68.VisualPart;

        if not (VisualPart and VisualPart.Parent) then
            return true;
        end;

        if p68.TotalKeyFrames <= 0 then
            return true;
        end;

        local v76;

        if math_min_ret >= 1 then
            v76 = LifeTime <= v75 and true or v75 <= 0;
        else
            v76 = false;
        end;

        local _rig = p68._rig;

        if p70 ~= u1 then
            u1 = p70;
            u2 = 0;

            if p69 > 0.025 then
                u3 = true;
                u4 = 0;
            elseif u3 then
                if p69 < 0.01818181818181818 then
                    u4 = u4 + 1;

                    if u4 >= 2 then
                        u3 = false;
                    end;
                else
                    u4 = 0;
                end;
            end;
        end;

        if not v76 then
            local v77 = v75 - v73;

            if p68._hasMotion and v77 ~= 0 then
                local math_max_ret2 = math.max(v75 / LifeTime, 0);
                local math_min_ret2 = math.min(math_max_ret2, 1);
                local v78 = p68.Graphs.Speed and (Graph.QueryPointsWithTime(math_min_ret2, p68.Graphs.Speed, p68.Seeds.Speed) or 0) or 0;

                if p68._drag ~= 0 then
                    v78 = v78 * math.exp(-p68._drag * v75);
                end;

                p68._motionAccelVel = p68._motionAccelVel + p68._accel * v77;
                p68._motionOffset = p68._motionOffset + (p68._lastDirWorld or Vector3.new(0, 0, 0)) * (v78 * v77) + p68._motionAccelVel * v77;
            end;

            if p68._hasDisp then
                local math_max_ret2 = math.max(v75 / LifeTime, 0);
                local math_min_ret2 = math.min(math_max_ret2, 1);
                local v79 = p68.Graphs.PosOffsetX and (Graph.QueryPointsWithTime(math_min_ret2, p68.Graphs.PosOffsetX, p68.Seeds.PosOffsetX) or 0) or 0;
                local v80 = p68.Graphs.PosOffsetY and (Graph.QueryPointsWithTime(math_min_ret2, p68.Graphs.PosOffsetY, p68.Seeds.PosOffsetY) or 0) or 0;
                local v81 = p68.Graphs.PosOffsetZ and (Graph.QueryPointsWithTime(math_min_ret2, p68.Graphs.PosOffsetZ, p68.Seeds.PosOffsetZ) or 0) or 0;
                p68._dispRaw = Vector3.new(v79, v80, v81);
            end;

            if p68._hasTurb then
                local math_max_ret2 = math.max(v75 / LifeTime, 0);
                local math_min_ret2 = math.min(math_max_ret2, 1);
                p68._turbRaw = Turbulence.sampleRaw(p68.Graphs.Turbulence, p68.Seeds.Turbulence, p68._turbSeed, p68._turbFreq, LifeTime, math_min_ret2);
            end;

            if p68._rollPending and p68._rollPendingStamp ~= p70 then
                p68._rollPending = nil;
                p68._rollPendingStamp = nil;
                p68._jitterAccum = 0;
                u2 = u2 + 1;
                applyRoll(p68, false);
                fireSeekHit(p67, p68);
            end;

            if script_Endpoints.glideStep(p68, (math.abs(v77))) and p68._jitterInterval == (1 / 0) then
                if u3 and u2 >= 8 then
                    p68._rollPending = true;
                    p68._rollPendingStamp = p70;
                else
                    u2 = u2 + 1;
                    applyRoll(p68, false);
                    fireSeekHit(p67, p68);
                end;
            end;

            p68._jitterAccum = p68._jitterAccum + math.abs(v72);

            if p68._jitterAccum >= p68._jitterInterval and not p68._rollPending then
                if u3 and u2 >= 8 then
                    p68._rollPending = true;
                    p68._rollPendingStamp = p70;
                else
                    p68._jitterAccum = 0;
                    u2 = u2 + 1;
                    applyRoll(p68, false);
                    fireSeekHit(p67, p68);
                end;
            end;

            if p68._lSpeed ~= 0 then
                local v82 = math.abs(p68._lSpeed) * v75;

                if v82 ~= p68._tipDist then
                    p68._tipDist = v82;

                    if p68._growReversed then
                        if p68._shapeMode == "Jitter" then
                            flushCFrames(p68, false);
                        end;
                    elseif p68._shapeMode == "Jitter" then
                        local revealOrder = _rig.revealOrder;
                        local revealDist = _rig.revealDist;
                        local writeCFs = _rig.writeCFs;
                        local rollCFs = _rig.rollCFs;
                        local _revealPtr = p68._revealPtr;
                        local v83 = false;

                        while _revealPtr < _rig.partCount and revealDist[revealOrder[_revealPtr + 1]] <= v82 do
                            _revealPtr = _revealPtr + 1;
                            local v84 = revealOrder[_revealPtr];
                            writeCFs[v84] = rollCFs[v84];
                            v83 = true;
                        end;

                        while _revealPtr > 0 and v82 < revealDist[revealOrder[_revealPtr]] do
                            writeCFs[revealOrder[_revealPtr]] = FAR_CFRAME;
                            _revealPtr = _revealPtr - 1;
                            v83 = true;
                        end;

                        p68._revealPtr = _revealPtr;

                        if v83 then
                            workspace:BulkMoveTo(_rig.parts, _rig.writeCFs, Enum.BulkMoveMode.FireCFrameChanged);
                        end;
                    end;
                end;
            end;

            if p68._shapeMode ~= "Jitter" then
                p68._scrollPhase = p68._scrollPhase + p68._scrollSpeed * (p68._timeFrozen and 0 or v72);
                script_BoltGen.applyScroll(_rig, p68, p68._scrollPhase);
                script_BoltGen.applyScrollForks(_rig, p68, p68._scrollPhase);
                writeSizes(_rig, p68._curThick or 0.15, false);
                flushCFrames(p68, false);
            end;
        end;

        local math_max_ret2 = math.max(v75 / LifeTime, 0);
        local v85 = math.min(math_max_ret2, 1) * p68.TotalKeyFrames;
        local math_floor_ret = math.floor(v85);

        if math_floor_ret ~= p68.CurrentStep then
            p68.CurrentStep = math_floor_ret;
            writeVisuals(p68, math_floor_ret / p68.TotalKeyFrames);
        end;

        return v76;
    end;

    function u5._refreshLightningAnimate(p86, p87, p88) -- Line: 419
        -- upvalues: Range (ref), buildSeekParams (copy), DirectionVectors (ref), AxisLinks (ref), PartConstants (ref), script_PDataBuilder (copy), Graph (ref), Turbulence (ref), sampleShape (copy), layoutFor (ref), buildRig (ref), script_ImpactDisk (copy), u2 (ref), applyRoll (copy), writeVisuals (copy), fireSeekHit (copy)
        p87.Link = nil;
        p87._userLink = p88.Link;
        p87._originPivotRot = nil;
        p87._originLinkCF = nil;
        p87._endpointMode = p88.TargetMode == "Seek" and "Seek" or (p88.TargetMode == "Point" and (p88.Target and p88.Target.Parent) and "Point" or "Directional");
        p87._target = p88.Target;
        local v89 = Range.RandomValueFromRange(p88.SeekRadius);
        p87._seekRadius = math.max(v89, 1);
        p87._seekRetarget = p88.SeekRetarget == true;
        p87._seekBias = math.clamp(p88.SeekBias or 0, 0, 1);
        p87._retargetSpeed = math.max(p88.RetargetSpeed or 0, 0);
        p87._seekHit = nil;
        p87._seekFallbackDir = nil;
        p87._seekNewHit = nil;
        p87._seekCurrentPos = nil;
        p87._seekGoalPos = nil;
        buildSeekParams(p86, p87);
        p87._length = math.max(0.1, Range.RandomValueFromRange(p88.Length));
        p87._amplitude = Range.RandomValueFromRange(p88.Amplitude);
        p87._decay = Range.RandomValueFromRange(p88.AmplitudeDecay);
        p87._forkChance = Range.RandomValueFromRange(p88.ForkChance);
        local v90 = Range.RandomValueFromRange(p88.ForkDepth) + 0.5;
        p87._forkDepth = math.floor(v90);
        p87._forkLenScale = Range.RandomValueFromRange(p88.ForkLengthScale);
        p87._sag = Range.RandomValueFromRange(p88.Sag);
        p87._sagShape = Range.RandomValueFromRange(p88.SagShape);
        p87._shapeMode = p88.ShapeMode or "Jitter";
        p87._scrollSpeed = Range.RandomValueFromRange(p88.ScrollSpeed);
        p87._waves = math.max(0.25, Range.RandomValueFromRange(p88.Waves));
        p87._scrollPhase = 0;
        p87._noiseSeedA = math.random() * 1000;
        p87._noiseSeedB = 500 + math.random() * 1000;
        local v91 = Range.RandomValueFromRange(p88.JitterRate);
        p87._jitterInterval = v91 > 0 and 1 / v91 or (1 / 0);
        p87._jitterAccum = 0;
        local v92 = Range.RandomValueFromRange(p88.GrowthSpeed);
        p87._lSpeed = v92;
        p87._growReversed = v92 < 0;
        p87._tipDist = 0;
        p87._revealPtr = 0;
        local v93 = DirectionVectors[p88.EmissionDirection] or DirectionVectors[Enum.NormalId.Top];
        local v94 = CFrame.new()[v93.vector] * v93.multiplier;
        local v95 = p88.SpreadAngle or Vector2.new(0, 0);
        local v96 = AxisLinks.sampleRangeAxes(p88, p88.AxisLinks, { "RotX", "RotY", "RotZ" }, Range, nil);
        local v97 = PartConstants.composeRotation(p88.RotOrder or "Global", v96.RotX or 0, v96.RotY or 0, v96.RotZ or 0);
        local CFrame_lookAt_ret = CFrame.lookAt(Vector3.new(0, 0, 0), v94);

        if p88.DirMode == "Local" then
            CFrame_lookAt_ret = CFrame_lookAt_ret * v97;
        end;

        if v95.X > 0 or v95.Y > 0 then
            local CFrame_Angles = CFrame.Angles;
            local v98 = (math.random() * 2 - 1) * v95.X;
            local math_rad_ret = math.rad(v98);
            local v99 = (math.random() * 2 - 1) * v95.Y;
            CFrame_lookAt_ret = CFrame_lookAt_ret * CFrame_Angles(math_rad_ret, math.rad(v99), 0);
        end;

        p87._dirLocalVec = CFrame_lookAt_ret.LookVector;
        p87._dirGlobal = p88.DirMode == "Global";
        p87._originRot = v97;
        local v100 = AxisLinks.sampleRangeAxes(p88, p88.AxisLinks, { "PosX", "PosY", "PosZ" }, Range, nil);
        local v101 = v100.PosX or 0;
        local v102 = v100.PosY or 0;
        local v103 = v100.PosZ or 0;

        if v101 == 0 and (v102 == 0 and v103 == 0) then
            p87._originOffset = nil;
        else
            p87._originOffset = Vector3.new(v101, v102, v103);
            p87._originOffsetGlobal = p88.PosMode == "Global";
        end;

        p87._accel = p88.Acceleration or Vector3.new(0, 0, 0);
        p87._drag = p88.Drag or 0;
        p87._dispMode = p88.DisplacementMode or "Global";
        p87._motionOffset = Vector3.new(0, 0, 0);
        p87._motionAccelVel = Vector3.new(0, 0, 0);
        p87._dispRaw = nil;
        p87._hasMotion = script_PDataBuilder.liveGraph(p88.Speed) ~= nil and true or p87._accel.Magnitude > 0;
        p87._hasDisp = (script_PDataBuilder.liveGraph(p88.PosOffsetX) ~= nil or script_PDataBuilder.liveGraph(p88.PosOffsetY) ~= nil) and true or script_PDataBuilder.liveGraph(p88.PosOffsetZ) ~= nil;
        p87.Graphs.Gradient = script_PDataBuilder.liveColor(p88.Gradient);
        p87.Graphs.ThicknessProfile = script_PDataBuilder.liveProfile(p88.ThicknessProfile);
        p87.Seeds.ThicknessProfile = Graph.GenerateSeed(p87.Graphs.ThicknessProfile);
        p87.Graphs.Turbulence = Turbulence.isLive(p88.Turbulence);
        p87._hasTurb = p87.Graphs.Turbulence ~= nil;
        p87._turbFreq = p88.TurbulenceFrequency or 1;
        p87._turbSeed = math.random() * 997 + 0.5;
        p87._turbRaw = nil;
        sampleShape(p87, p88, p87.AnimateItem);

        if layoutFor(p88) ~= p87._rig.partCount and p88.RenderTemplate then
            local VisualPart = p87.VisualPart;
            local v104;

            if VisualPart then
                v104 = VisualPart.Parent;
            else
                v104 = VisualPart;
            end;

            local v105, v106 = buildRig(p88);
            v105:SetAttribute("_PartIcleEmit", true);
            p87.VisualPart = v105;
            p87._rig = v106;
            v105.Parent = v104 or p86:GetFolder();

            if VisualPart then
                pcall(function() -- Line: 511
                    -- upvalues: VisualPart (copy)
                    VisualPart:Destroy();
                end);
            end;
        end;

        local v107 = Range.RandomValueFromRange(p88.SegmentCount) + 0.5;
        local math_floor_ret = math.floor(v107);
        p87._segCount = math.clamp(math_floor_ret, 2, p87._rig.mainSegs);
        p87._curThick = p88.Thickness and Graph.QueryPointsWithTime(0, p88.Thickness, p87.Seeds.Thickness) or p87._curThick;
        script_ImpactDisk.refresh(p86, p87, p88);
        p87._rollPending = nil;
        p87._rollPendingStamp = nil;
        u2 = u2 + 1;
        applyRoll(p87, false);
        writeVisuals(p87, 0);
        fireSeekHit(p86, p87);
    end;
end;