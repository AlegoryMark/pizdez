-- ModuleScript: UpdateAttachment
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/UpdateAttachment

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local PartConstants = require(script.Parent.PartConstants);
local EventsCollision = require(script.Parent.EventsCollision);
local LinkCF = require(script.Parent.LinkCF);
local UpdateCommon = require(script.Parent.UpdateCommon);
local DirectionVectors = PartConstants.DirectionVectors;
local _posOffsetFrameDelta = UpdateCommon._posOffsetFrameDelta;
local _composeLocalDelta = UpdateCommon._composeLocalDelta;

return function(p1) -- Line: 16
    -- upvalues: Graph (copy), EventsCollision (copy), PartConstants (copy), LinkCF (copy), _posOffsetFrameDelta (copy), _composeLocalDelta (copy), DirectionVectors (copy)
    function p1.UpdateAttachment(p2, p3, p4, p5) -- Line: 19
        -- upvalues: Graph (ref), EventsCollision (ref), PartConstants (ref), LinkCF (ref), _posOffsetFrameDelta (ref), _composeLocalDelta (ref), DirectionVectors (ref)
        local math_max_ret = math.max((p5 - p3.StartTime) / p3.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v6;

        if p3._tsOverride == nil or p5 >= (p3._tsOverrideUntil or 0) then
            v6 = p3.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, p3.Graphs.Timescale, p3.Seeds.Timescale) or 1) or 1;
        else
            v6 = p3._tsOverride;
        end;

        local v7 = p4 * v6;
        local LifeTime = p3.LifeTime;
        local v8 = p3._effectiveElapsed or 0;
        local v9 = v8 + (p3._timeFrozen and 0 or v7);

        if v7 < 0 and (p3._hitHistory and #p3._hitHistory > 0) then
            EventsCollision.restoreHitsOnReverse(p3, v8, v9);
        end;

        local v10 = v9 < 0 and 0 or v9;

        if LifeTime < v10 then
            v10 = LifeTime;
        end;

        p3._effectiveElapsed = v10;
        local v11 = v10 - v8;
        p3._lastEffectiveDt = v11;
        local v12 = LifeTime <= v10;
        local v13 = v10 <= 0;

        if not (p3.VisualPart and p3.VisualPart.Parent) then
            return true;
        end;

        if p3.TotalKeyFrames <= 0 then
            return true;
        end;

        local v14 = math_min_ret >= 1;

        if p3._collisionStopped then
            if v14 then
                v14 = v12 or v13;
            end;

            return v14;
        end;

        local v15, v16;

        if p3.ParentScale then
            PartConstants.getParentScaleFactor(p3.ParentScale, p5, Graph);
            v15 = PartConstants.getParentScaleFactor(p3.ParentScale, p5, Graph, "motion");
            v16 = PartConstants.getParentScaleFactor(p3.ParentScale, p5, Graph, "rotation");
        else
            v16 = 1;
            v15 = 1;
        end;

        if v14 then
            v14 = v12 or v13;
        end;

        local math_max_ret2 = math.max(v10 / LifeTime, 0);
        local math_min_ret2 = math.min(math_max_ret2, 1);
        p3.AccumulatedDT = p3.AccumulatedDT + v11;
        local math_floor_ret = math.floor(math_min_ret2 * p3.TotalKeyFrames);

        if math_floor_ret ~= p3.CurrentStep then
            local CurrentStep = p3.CurrentStep;
            local v17 = CurrentStep < math_floor_ret and 1 or -1;
            local math_abs_ret = math.abs(math_floor_ret - CurrentStep);
            local v18 = p3.AccumulatedDT / math_abs_ret;
            local AccumulatedDT = p3.AccumulatedDT;
            p3.AccumulatedDT = 0;
            local _spinRate = p3._spinRate;

            if _spinRate and (_spinRate.X ~= 0 or (_spinRate.Y ~= 0 or _spinRate.Z ~= 0)) then
                p3._spinAccumX = (p3._spinAccumX or 0) + _spinRate.X * AccumulatedDT;
                p3._spinAccumY = (p3._spinAccumY or 0) + _spinRate.Y * AccumulatedDT;
                p3._spinAccumZ = (p3._spinAccumZ or 0) + _spinRate.Z * AccumulatedDT;
            end;

            local v19 = p3.SpeedMultiplier or 1;
            local v20, v21 = LinkCF.attachmentParentFrame(p3);

            if p3.InvertMotion then
                p3.CurrentStep = math_floor_ret;
                local v22 = p3.SimLocalCFrames[p3.TotalKeyFrames - math_floor_ret] or p3.SimLocalCFrames[0];
                p3.VisualPart.CFrame = v20 * v22;
                p3.LocalCF = v22;
                p3._localWorldCF = v22;

                return v14;
            end;

            if p3.NeedsFullIteration then
                local HasDrag = p3.HasDrag;
                local HasAccel = p3.HasAccel;
                local v23 = p3._accelVel or Vector3.new(0, 0, 0);
                local v24 = p3._spinAccumX or 0;
                local v25 = p3._spinAccumY or 0;
                local v26 = p3._spinAccumZ or 0;
                local v27 = p3.RotOrder or "Global";

                for i = CurrentStep + v17, math_floor_ret, v17 do
                    local v28 = i / p3.TotalKeyFrames;
                    local v29 = v28 * p3.LifeTime;
                    local v30 = p3._speedOverride or (p3._staticSpeed or Graph.QueryPointsWithTime(v28, p3.Graphs.Speed, p3.Seeds.Speed)) * v19;

                    if HasDrag then
                        v30 = v30 * math.exp(-p3.Drag * v29) or v30;
                    end;

                    local v31;

                    if HasAccel then
                        v23 = v23 + PartConstants.applyContactAccel(p3.Acceleration, p3, v18) * v18;
                        v31 = (p3.BaseDirection * v30 + v23) * v18;
                    else
                        v31 = p3.BaseDirection * (v30 * v18);
                    end;

                    local v32, v33 = _posOffsetFrameDelta(p3, v28, v21);
                    local v34 = _composeLocalDelta(v20, v21, v31, v32, v33, v15);
                    p3.LocalCF = CFrame.new(v34) * p3.LocalCF;
                    local v35 = (p3._settleRotDamp or 1) * v16;
                    local v36 = (p3._staticRotSpeedX or Graph.QueryPointsWithTime(v28, p3.Graphs.RotSpeedX, p3.Seeds.RotSpeedX)) * v35;
                    local v37 = (p3._staticRotSpeedY or Graph.QueryPointsWithTime(v28, p3.Graphs.RotSpeedY, p3.Seeds.RotSpeedY)) * v35;
                    local v38 = (p3._staticRotSpeedZ or Graph.QueryPointsWithTime(v28, p3.Graphs.RotSpeedZ, p3.Seeds.RotSpeedZ)) * v35;
                    local v39;

                    if p3.RotMode == "Speed" then
                        p3.AccRotX = p3.AccRotX + v36 * v18;
                        p3.AccRotY = p3.AccRotY + v37 * v18;
                        p3.AccRotZ = p3.AccRotZ + v38 * v18;
                        v39 = PartConstants.composeRotation(v27, p3.AccRotX + v24, p3.AccRotY + v25, p3.AccRotZ + v26);
                    else
                        v39 = PartConstants.composeRotation(v27, v36 + v24, v37 + v25, v38 + v26);
                    end;

                    p3.VisualPart.CFrame = v20 * p3.LocalCF * v39;
                    p3._localWorldCF = p3.LocalCF * v39;
                    local v40 = DirectionVectors[p3.EmissionDirection] or DirectionVectors[Enum.NormalId.Top];
                    p3.BaseDirection = (p3.VisualPart.CFrame * p3.SpreadRotation)[v40.vector] * v40.multiplier;
                    local _ = i;
                end;

                p3._accelVel = v23;
                p3.CurrentStep = math_floor_ret;

                return v14;
            end;

            if p3.NeedsRotAccum then
                local HasDrag = p3.HasDrag;
                local HasAccel = p3.HasAccel;
                local v41 = p3._accelVel or Vector3.new(0, 0, 0);
                local v42 = Vector3.new(0, 0, 0);
                local v43 = 0;

                for i = CurrentStep + v17, math_floor_ret, v17 do
                    local v44 = i / p3.TotalKeyFrames;
                    local v45 = v44 * p3.LifeTime;
                    local v46 = p3._speedOverride or (p3._staticSpeed or Graph.QueryPointsWithTime(v44, p3.Graphs.Speed, p3.Seeds.Speed)) * v19;

                    if HasDrag then
                        v46 = v46 * math.exp(-p3.Drag * v45);
                    end;

                    v43 = v43 + v46 * v18;

                    if HasAccel then
                        v41 = v41 + PartConstants.applyContactAccel(p3.Acceleration, p3, v18) * v18;
                        v42 = v42 + v41 * v18;
                    end;

                    local v47 = (p3._settleRotDamp or 1) * v16;
                    local v48 = (p3._staticRotSpeedX or Graph.QueryPointsWithTime(v44, p3.Graphs.RotSpeedX, p3.Seeds.RotSpeedX)) * v47;
                    local v49 = (p3._staticRotSpeedY or Graph.QueryPointsWithTime(v44, p3.Graphs.RotSpeedY, p3.Seeds.RotSpeedY)) * v47;
                    local v50 = (p3._staticRotSpeedZ or Graph.QueryPointsWithTime(v44, p3.Graphs.RotSpeedZ, p3.Seeds.RotSpeedZ)) * v47;
                    p3.AccRotX = p3.AccRotX + v48 * v18;
                    p3.AccRotY = p3.AccRotY + v49 * v18;
                    p3.AccRotZ = p3.AccRotZ + v50 * v18;
                    local _ = i;
                end;

                p3._accelVel = v41;
                local v51 = p3.BaseDirection * v43 + v42;
                local v52, v53 = _posOffsetFrameDelta(p3, math_floor_ret / p3.TotalKeyFrames, v21);
                local v54 = _composeLocalDelta(v20, v21, v51, v52, v53, v15);
                p3.LocalCF = CFrame.new(v54) * p3.LocalCF;
                local v55 = PartConstants.composeRotation(p3.RotOrder or "Global", p3.AccRotX + (p3._spinAccumX or 0), p3.AccRotY + (p3._spinAccumY or 0), p3.AccRotZ + (p3._spinAccumZ or 0));
                p3.VisualPart.CFrame = v20 * p3.LocalCF * v55;
                p3._localWorldCF = p3.LocalCF * v55;
                p3.CurrentStep = math_floor_ret;

                return v14;
            end;

            local HasAccel = p3.HasAccel;
            local v56 = 0;
            local v57 = Vector3.new(0, 0, 0);
            local v58 = p3._accelVel or Vector3.new(0, 0, 0);

            if p3.HasDrag then
                for i = CurrentStep + v17, math_floor_ret, v17 do
                    local v59 = i / p3.TotalKeyFrames;
                    local v60 = v59 * p3.LifeTime;
                    v56 = v56 + (p3._speedOverride or (p3._staticSpeed or Graph.QueryPointsWithTime(v59, p3.Graphs.Speed, p3.Seeds.Speed)) * v19) * math.exp(-p3.Drag * v60) * v18;
                    local v61;

                    if HasAccel then
                        v58 = v58 + PartConstants.applyContactAccel(p3.Acceleration, p3, v18) * v18;
                        v57 = v57 + v58 * v18;
                        v61 = i;
                    else
                        v61 = i;
                    end;
                end;
            else
                local v62 = 1 / p3.TotalKeyFrames;
                local v63 = CurrentStep * v62;
                local v64 = math_floor_ret * v62;
                local _speedOverride = p3._speedOverride;

                if _speedOverride then
                    v56 = _speedOverride * (v64 - v63) * p3.LifeTime;
                elseif p3._staticSpeed then
                    v56 = p3._staticSpeed * v19 * (v64 - v63) * p3.LifeTime;
                else
                    v56 = p3.LifeTime * v19 * (Graph.IntegrateUpTo(v64, p3.Graphs.Speed, p3.Seeds.Speed) - Graph.IntegrateUpTo(v63, p3.Graphs.Speed, p3.Seeds.Speed));
                end;

                if HasAccel then
                    local v65 = (v64 - v63) * p3.LifeTime;
                    local v66 = PartConstants.applyContactAccel(p3.Acceleration, p3, v65);
                    v57 = v58 * v65 + v66 * (v65 * v65 * 0.5);
                    v58 = v58 + v66 * v65;
                end;
            end;

            p3._accelVel = v58;
            local v67 = p3.BaseDirection * v56 + v57;
            local v68, v69 = _posOffsetFrameDelta(p3, math_floor_ret / p3.TotalKeyFrames, v21);
            local v70 = _composeLocalDelta(v20, v21, v67, v68, v69, v15);
            p3.LocalCF = CFrame.new(v70) * p3.LocalCF;
            local v71 = math_floor_ret / p3.TotalKeyFrames;
            local v72 = (p3._settleRotDamp or 1) * v16;
            local v73 = (p3._staticRotSpeedX or Graph.QueryPointsWithTime(v71, p3.Graphs.RotSpeedX, p3.Seeds.RotSpeedX)) * v72 + (p3._spinAccumX or 0);
            local v74 = (p3._staticRotSpeedY or Graph.QueryPointsWithTime(v71, p3.Graphs.RotSpeedY, p3.Seeds.RotSpeedY)) * v72 + (p3._spinAccumY or 0);
            local v75 = p3._staticRotSpeedZ or Graph.QueryPointsWithTime(v71, p3.Graphs.RotSpeedZ, p3.Seeds.RotSpeedZ);
            local v76 = PartConstants.composeRotation(p3.RotOrder or "Global", v73, v74, v75 * v72 + (p3._spinAccumZ or 0));
            p3.VisualPart.CFrame = v20 * p3.LocalCF * v76;
            p3._localWorldCF = p3.LocalCF * v76;
            p3.CurrentStep = math_floor_ret;
        end;

        return v14;
    end;
end;