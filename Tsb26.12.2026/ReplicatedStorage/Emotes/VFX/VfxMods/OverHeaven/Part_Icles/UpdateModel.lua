-- ModuleScript: UpdateModel
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/UpdateModel

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local PartConstants = require(script.Parent.PartConstants);
local LinkCF = require(script.Parent.LinkCF);
local EventsCollision = require(script.Parent.EventsCollision);
local Turbulence = require(script.Parent.Turbulence);
local DirectionVectors = PartConstants.DirectionVectors;

local function _posOffsetFrameDelta(p1, p2) -- Line: 17
    -- upvalues: Graph (copy), PartConstants (copy), Turbulence (copy)
    if not (p1.HasPosOffsetGraphs or p1.HasTurbulence) then
        return Vector3.new(0, 0, 0);
    end;

    local v3;

    if p1.HasPosOffsetGraphs then
        local v4 = p1._staticPosOffsetX or (p1.Graphs.PosOffsetX and (Graph.QueryPointsWithTime(p2, p1.Graphs.PosOffsetX, p1.Seeds.PosOffsetX) or 0) or 0);
        local v5 = p1._staticPosOffsetY or (p1.Graphs.PosOffsetY and (Graph.QueryPointsWithTime(p2, p1.Graphs.PosOffsetY, p1.Seeds.PosOffsetY) or 0) or 0);
        local v6 = p1._staticPosOffsetZ or (p1.Graphs.PosOffsetZ and (Graph.QueryPointsWithTime(p2, p1.Graphs.PosOffsetZ, p1.Seeds.PosOffsetZ) or 0) or 0);
        local v7 = PartConstants.resolveDisplacement(Vector3.new(v4, v5, v6), p1.DisplacementMode or "Global", p1.SpawnRotation, p1.SpawnEmitterRotation, p1._displacementMirrorX, p1._displacementMirrorY, p1._displacementMirrorZ);
        v3 = v7 - p1._prevWorldOff;
        p1._prevWorldOff = v7;
    else
        v3 = Vector3.new(0, 0, 0);
    end;

    if p1.HasTurbulence then
        v3 = v3 + Turbulence.frameDelta(p1, p2);
    end;

    return v3;
end;

return function(p8) -- Line: 37
    -- upvalues: Graph (copy), EventsCollision (copy), LinkCF (copy), PartConstants (copy), _posOffsetFrameDelta (copy), DirectionVectors (copy)
    function p8.UpdateModel(p9, p10, p11, p12) -- Line: 42
        -- upvalues: Graph (ref), EventsCollision (ref), LinkCF (ref), PartConstants (ref), _posOffsetFrameDelta (ref), DirectionVectors (ref)
        local math_max_ret = math.max((p12 - p10.StartTime) / p10.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v13;

        if p10._tsOverride == nil or p12 >= (p10._tsOverrideUntil or 0) then
            v13 = p10.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p10.Graphs.Timescale, p10.Seeds.Timescale) or 1) or 1;
        else
            v13 = p10._tsOverride;
        end;

        local v14 = p11 * v13;
        local LifeTime = p10.LifeTime;
        local v15 = p10._effectiveElapsed or 0;
        local v16 = v15 + (p10._timeFrozen and 0 or v14);

        if v14 < 0 and (p10._hitHistory and #p10._hitHistory > 0) then
            EventsCollision.restoreHitsOnReverse(p10, v15, v16);
        end;

        local v17 = v16 < 0 and 0 or v16;

        if LifeTime < v17 then
            v17 = LifeTime;
        end;

        p10._effectiveElapsed = v17;
        local v18 = v17 - v15;
        p10._lastEffectiveDt = v18;
        local v19 = LifeTime <= v17;
        local v20 = v17 <= 0;

        if not (p10.VisualPart and p10.VisualPart.Parent) then
            return true;
        end;

        if p10.TotalKeyFrames <= 0 then
            return true;
        end;

        local v21 = math_min_ret >= 1;

        if p10._collisionStopped then
            if v21 then
                v21 = v19 or v20;
            end;

            return v21;
        end;

        if v21 then
            v21 = v19 or v20;
        end;

        local math_max_ret2 = math.max(v17 / LifeTime, 0);
        local math_min_ret2 = math.min(math_max_ret2, 1);
        p10.AccumulatedDT = p10.AccumulatedDT + v18;
        local math_floor_ret = math.floor(math_min_ret2 * p10.TotalKeyFrames);

        if math_floor_ret ~= p10.CurrentStep then
            local CurrentStep = p10.CurrentStep;
            local v22 = CurrentStep < math_floor_ret and 1 or -1;
            local math_abs_ret = math.abs(math_floor_ret - CurrentStep);
            local AccumulatedDT = p10.AccumulatedDT;
            local v23 = AccumulatedDT / math_abs_ret;
            p10.AccumulatedDT = 0;
            local _spinRate = p10._spinRate;

            if _spinRate and (_spinRate.X ~= 0 or (_spinRate.Y ~= 0 or _spinRate.Z ~= 0)) then
                p10._spinAccumX = (p10._spinAccumX or 0) + _spinRate.X * AccumulatedDT;
                p10._spinAccumY = (p10._spinAccumY or 0) + _spinRate.Y * AccumulatedDT;
                p10._spinAccumZ = (p10._spinAccumZ or 0) + _spinRate.Z * AccumulatedDT;
            end;

            local v24 = p10.SpeedMultiplier or 1;
            local v25 = p10._spinAccumX or 0;
            local v26 = p10._spinAccumY or 0;
            local v27 = p10._spinAccumZ or 0;
            local v28 = p10.RotOrder or "Global";

            if p10.InvertMotion then
                p10.CurrentStep = math_floor_ret;
                local v29 = p10.SimLocalCFrames[p10.TotalKeyFrames - math_floor_ret] or p10.SimLocalCFrames[0];
                local v30 = LinkCF.parentFrame(p10);
                p10.VisualPart:PivotTo(v30 * v29);
                p10._localWorldCF = v29;
                p10.CurrentPosition = p10.VisualPart:GetPivot().Position;
            elseif p10.NeedsFullIteration then
                local HasDrag = p10.HasDrag;
                local HasAccel = p10.HasAccel;
                local v31 = p10._accelVel or Vector3.new(0, 0, 0);

                for i = CurrentStep + v22, math_floor_ret, v22 do
                    local v32 = i / p10.TotalKeyFrames;
                    local v33 = v32 * p10.LifeTime;
                    local v34 = p10._speedOverride or (p10._staticSpeed or Graph.QueryPointsWithTime(v32, p10.Graphs.Speed, p10.Seeds.Speed)) * v24;

                    if HasDrag then
                        v34 = v34 * math.exp(-p10.Drag * v33) or v34;
                    end;

                    local v35;

                    if HasAccel then
                        v31 = v31 + PartConstants.applyContactAccel(p10.Acceleration, p10, v23) * v23;
                        v35 = (p10.BaseDirection * v34 + v31) * v23;
                    else
                        v35 = p10.BaseDirection * (v34 * v23);
                    end;

                    local v36 = v35 + _posOffsetFrameDelta(p10, v32);
                    local v37, v38 = LinkCF.parentFrame(p10);

                    if v38 then
                        v36 = v37:VectorToObjectSpace(v36) or v36;
                    end;

                    p10.LocalCF = CFrame.new(v36) * p10.LocalCF;
                    local v39 = p10._settleRotDamp or 1;
                    local v40 = (p10._staticRotSpeedX or Graph.QueryPointsWithTime(v32, p10.Graphs.RotSpeedX, p10.Seeds.RotSpeedX)) * v39;
                    local v41 = (p10._staticRotSpeedY or Graph.QueryPointsWithTime(v32, p10.Graphs.RotSpeedY, p10.Seeds.RotSpeedY)) * v39;
                    local v42 = (p10._staticRotSpeedZ or Graph.QueryPointsWithTime(v32, p10.Graphs.RotSpeedZ, p10.Seeds.RotSpeedZ)) * v39;
                    local v43;

                    if p10.RotMode == "Speed" then
                        p10.AccRotX = p10.AccRotX + v40 * v23;
                        p10.AccRotY = p10.AccRotY + v41 * v23;
                        p10.AccRotZ = p10.AccRotZ + v42 * v23;
                        v43 = PartConstants.composeRotation(v28, p10.AccRotX + v25, p10.AccRotY + v26, p10.AccRotZ + v27);
                    else
                        v43 = PartConstants.composeRotation(v28, v40 + v25, v41 + v26, v42 + v27);
                    end;

                    p10.VisualPart:PivotTo(v37 * p10.LocalCF * v43);
                    p10._localWorldCF = p10.LocalCF * v43;
                    p10.CurrentPosition = p10.VisualPart:GetPivot().Position;
                    local v44 = p10.VisualPart:GetPivot() * p10.SpreadRotation;
                    local v45 = DirectionVectors[p10.EmissionDirection] or DirectionVectors[Enum.NormalId.Top];
                    p10.BaseDirection = v44[v45.vector] * v45.multiplier;
                    local _ = i;
                end;

                p10._accelVel = v31;
                p10.CurrentStep = math_floor_ret;
            elseif p10.NeedsRotAccum then
                local HasDrag = p10.HasDrag;
                local HasAccel = p10.HasAccel;
                local v46 = p10._accelVel or Vector3.new(0, 0, 0);
                local v47 = Vector3.new(0, 0, 0);
                local v48 = 0;

                for i = CurrentStep + v22, math_floor_ret, v22 do
                    local v49 = i / p10.TotalKeyFrames;
                    local v50 = v49 * p10.LifeTime;
                    local v51 = p10._speedOverride or (p10._staticSpeed or Graph.QueryPointsWithTime(v49, p10.Graphs.Speed, p10.Seeds.Speed)) * v24;

                    if HasDrag then
                        v51 = v51 * math.exp(-p10.Drag * v50);
                    end;

                    v48 = v48 + v51 * v23;

                    if HasAccel then
                        v46 = v46 + PartConstants.applyContactAccel(p10.Acceleration, p10, v23) * v23;
                        v47 = v47 + v46 * v23;
                    end;

                    local v52 = p10._settleRotDamp or 1;
                    local v53 = (p10._staticRotSpeedX or Graph.QueryPointsWithTime(v49, p10.Graphs.RotSpeedX, p10.Seeds.RotSpeedX)) * v52;
                    local v54 = (p10._staticRotSpeedY or Graph.QueryPointsWithTime(v49, p10.Graphs.RotSpeedY, p10.Seeds.RotSpeedY)) * v52;
                    local v55 = (p10._staticRotSpeedZ or Graph.QueryPointsWithTime(v49, p10.Graphs.RotSpeedZ, p10.Seeds.RotSpeedZ)) * v52;
                    p10.AccRotX = p10.AccRotX + v53 * v23;
                    p10.AccRotY = p10.AccRotY + v54 * v23;
                    p10.AccRotZ = p10.AccRotZ + v55 * v23;
                    local _ = i;
                end;

                p10._accelVel = v46;
                local v56 = p10.BaseDirection * v48 + v47 + _posOffsetFrameDelta(p10, math_floor_ret / p10.TotalKeyFrames);
                local v57, v58 = LinkCF.parentFrame(p10);

                if v58 then
                    v56 = v57:VectorToObjectSpace(v56) or v56;
                end;

                p10.LocalCF = CFrame.new(v56) * p10.LocalCF;
                local v59 = PartConstants.composeRotation(v28, p10.AccRotX + v25, p10.AccRotY + v26, p10.AccRotZ + v27);
                p10.VisualPart:PivotTo(v57 * p10.LocalCF * v59);
                p10._localWorldCF = p10.LocalCF * v59;
                p10.CurrentPosition = p10.VisualPart:GetPivot().Position;
                p10.CurrentStep = math_floor_ret;
            else
                local HasDrag = p10.HasDrag;
                local HasAccel = p10.HasAccel;
                local v60 = p10._accelVel or Vector3.new(0, 0, 0);
                local v61 = Vector3.new(0, 0, 0);
                local v62 = 0;

                for i = CurrentStep + v22, math_floor_ret, v22 do
                    local v63 = i / p10.TotalKeyFrames;
                    local v64 = v63 * p10.LifeTime;
                    local v65 = p10._speedOverride or (p10._staticSpeed or Graph.QueryPointsWithTime(v63, p10.Graphs.Speed, p10.Seeds.Speed)) * v24;

                    if HasDrag then
                        v65 = v65 * math.exp(-p10.Drag * v64);
                    end;

                    v62 = v62 + v65 * v23;
                    local v66;

                    if HasAccel then
                        v60 = v60 + PartConstants.applyContactAccel(p10.Acceleration, p10, v23) * v23;
                        v61 = v61 + v60 * v23;
                        v66 = i;
                    else
                        v66 = i;
                    end;
                end;

                p10._accelVel = v60;
                local v67 = p10.BaseDirection * v62 + v61 + _posOffsetFrameDelta(p10, math_floor_ret / p10.TotalKeyFrames);
                local v68, v69 = LinkCF.parentFrame(p10);

                if v69 then
                    v67 = v68:VectorToObjectSpace(v67) or v67;
                end;

                p10.LocalCF = CFrame.new(v67) * p10.LocalCF;
                local v70 = math_floor_ret / p10.TotalKeyFrames;
                local v71 = p10._settleRotDamp or 1;
                local v72 = (p10._staticRotSpeedX or Graph.QueryPointsWithTime(v70, p10.Graphs.RotSpeedX, p10.Seeds.RotSpeedX)) * v71;
                local v73 = (p10._staticRotSpeedY or Graph.QueryPointsWithTime(v70, p10.Graphs.RotSpeedY, p10.Seeds.RotSpeedY)) * v71;
                local v74 = p10._staticRotSpeedZ or Graph.QueryPointsWithTime(v70, p10.Graphs.RotSpeedZ, p10.Seeds.RotSpeedZ);
                local v75 = PartConstants.composeRotation(v28, v72 + v25, v73 + v26, v74 * v71 + v27);
                p10.VisualPart:PivotTo(v68 * p10.LocalCF * v75);
                p10._localWorldCF = p10.LocalCF * v75;
                p10.CurrentPosition = p10.VisualPart:GetPivot().Position;
                p10.CurrentStep = math_floor_ret;
            end;

            local v76 = p10._staticScale or Graph.QueryPointsWithTime(math_floor_ret / p10.TotalKeyFrames, p10.Graphs.Scale, p10.Seeds.Scale);
            local math_max_ret3 = math.max(0.001, v76);
            p10._ownScale = math_max_ret3;
            local v77 = math_max_ret3 * PartConstants.getParentScaleFactor(p10.ParentScale, p12, Graph);
            p10.VisualPart:ScaleTo(v77);

            if p10._visualBeams then
                for _, v in ipairs(p10._visualBeams) do
                    if v.Parent and v.Segments < 20 then
                        v.Segments = 20;
                    end;
                end;
            end;
        end;

        return v21;
    end;
end;