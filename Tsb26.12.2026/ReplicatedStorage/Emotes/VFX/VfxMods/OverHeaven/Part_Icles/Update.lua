-- ModuleScript: Update
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Update

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local DecalLayers = require(script.Parent.DecalLayers);
local PartConstants = require(script.Parent.PartConstants);
local LinkCF = require(script.Parent.LinkCF);
local UpdateCommon = require(script.Parent.UpdateCommon);
local EventsCollision = require(script.Parent.EventsCollision);
require(script.Parent.Turbulence);
local Colors = require(script.Parent.Container.Colors);
local DirectionVectors = PartConstants.DirectionVectors;
local _posOffsetFrameDelta = UpdateCommon._posOffsetFrameDelta;
local _composeLocalDelta = UpdateCommon._composeLocalDelta;

local function getTargetPosition(p1) -- Line: 21
    if not (p1 and p1.Parent) then
        return nil;
    end;

    if p1:IsA("Bone") then
        return p1.TransformedWorldCFrame.Position;
    end;

    if p1:IsA("BasePart") then
        return p1.Position;
    end;

    if p1:IsA("Attachment") then
        return p1.WorldPosition;
    end;

    if p1:IsA("Camera") then
        return p1.CFrame.Position;
    end;

    if p1:IsA("Model") then
        local success, result = pcall(p1.GetPivot, p1);

        if success and result then
            return result.Position;
        end;
    end;

    return nil;
end;

local function drivenLook(p2, p3, p4) -- Line: 33
    -- upvalues: Colors (copy)
    local _drive = p2._drive;

    if not _drive then
        return p3, p4;
    end;

    if _drive.look then
        p3 = Colors.driven(p2, p3, _drive);
    end;

    return p3, p4 * _drive.brightness;
end;

return function(p5) -- Line: 44
    -- upvalues: Graph (copy), EventsCollision (copy), PartConstants (copy), LinkCF (copy), DirectionVectors (copy), getTargetPosition (copy), _posOffsetFrameDelta (copy), _composeLocalDelta (copy), Colors (copy), DecalLayers (copy)
    function p5.UpdatePart(p6, u7, p8, p9) -- Line: 49
        -- upvalues: Graph (ref), EventsCollision (ref), PartConstants (ref), LinkCF (ref), DirectionVectors (ref), getTargetPosition (ref), _posOffsetFrameDelta (ref), _composeLocalDelta (ref), Colors (ref), DecalLayers (ref)
        local math_max_ret = math.max((p9 - u7.StartTime) / u7.LifeTime, 0);
        local math_min_ret = math.min(math_max_ret, 1);
        local v10;

        if u7._tsOverride == nil or p9 >= (u7._tsOverrideUntil or 0) then
            v10 = u7.Graphs.Timescale and (Graph.QueryPointsWithTime(math_min_ret, u7.Graphs.Timescale, u7.Seeds.Timescale) or 1) or 1;
        else
            v10 = u7._tsOverride;
        end;

        local _drive = u7._drive;

        if _drive then
            v10 = v10 * _drive.timescale;
        end;

        local v11 = p8 * v10;
        local LifeTime = u7.LifeTime;
        local v12 = u7._effectiveElapsed or 0;
        local v13 = v12 + (u7._timeFrozen and 0 or v11);

        if v11 < 0 and (u7._hitHistory and #u7._hitHistory > 0) then
            EventsCollision.restoreHitsOnReverse(u7, v12, v13);
        end;

        local v14 = v13 < 0 and 0 or v13;

        if LifeTime < v14 then
            v14 = LifeTime;
        end;

        u7._effectiveElapsed = v14;
        local v15 = v14 - v12;
        u7._lastEffectiveDt = v15;
        local v16 = LifeTime <= v14;
        local v17 = v14 <= 0;

        if not (u7.VisualPart and u7.VisualPart.Parent) then
            return true;
        end;

        if u7.TotalKeyFrames <= 0 then
            return true;
        end;

        local v18 = math_min_ret >= 1;

        if u7._collisionStopped then
            if v18 then
                v18 = v16 or v17;
            end;

            return v18;
        end;

        local v19, v20, v21;

        if u7.ParentScale then
            v19 = PartConstants.getParentScaleFactor(u7.ParentScale, p9, Graph);
            v20 = PartConstants.getParentScaleFactor(u7.ParentScale, p9, Graph, "motion");
            v21 = PartConstants.getParentScaleFactor(u7.ParentScale, p9, Graph, "rotation");
        else
            v19 = 1;
            v20 = 1;
            v21 = 1;
        end;

        if _drive then
            v19 = v19 * _drive.scale;
        end;

        if v18 then
            v18 = v16 or v17;
        end;

        local math_max_ret2 = math.max(v14 / LifeTime, 0);
        local math_min_ret2 = math.min(math_max_ret2, 1);
        u7.AccumulatedDT = u7.AccumulatedDT + v15;
        local math_floor_ret = math.floor(math_min_ret2 * u7.TotalKeyFrames);

        if math_floor_ret ~= u7.CurrentStep then
            local CurrentStep = u7.CurrentStep;
            local v22 = CurrentStep < math_floor_ret and 1 or -1;
            local math_abs_ret = math.abs(math_floor_ret - CurrentStep);
            local v23 = u7.AccumulatedDT / math_abs_ret;
            local AccumulatedDT = u7.AccumulatedDT;
            u7.AccumulatedDT = 0;
            local _spinRate = u7._spinRate;

            if _spinRate and (_spinRate.X ~= 0 or (_spinRate.Y ~= 0 or _spinRate.Z ~= 0)) then
                u7._spinAccumX = (u7._spinAccumX or 0) + _spinRate.X * AccumulatedDT;
                u7._spinAccumY = (u7._spinAccumY or 0) + _spinRate.Y * AccumulatedDT;
                u7._spinAccumZ = (u7._spinAccumZ or 0) + _spinRate.Z * AccumulatedDT;
            end;

            local v24 = u7.SpeedMultiplier or 1;

            if u7.InvertMotion then
                u7.CurrentStep = math_floor_ret;
                local v25 = u7.SimLocalCFrames[u7.TotalKeyFrames - math_floor_ret] or u7.SimLocalCFrames[0];
                local v26 = LinkCF.parentFrame(u7);
                u7.VisualPart.CFrame = v26 * v25;
                u7._localWorldCF = v25;
                u7.CurrentPosition = u7.VisualPart.Position;
            elseif u7.NeedsFullIteration then
                local HasDrag = u7.HasDrag;
                local HasAccel = u7.HasAccel;
                local v27, v28 = LinkCF.parentFrame(u7);
                local v29 = DirectionVectors[u7.EmissionDirection] or DirectionVectors[Enum.NormalId.Top];
                local LocalCF = u7.LocalCF;
                local AccRotX = u7.AccRotX;
                local AccRotY = u7.AccRotY;
                local AccRotZ = u7.AccRotZ;
                local BaseDirection = u7.BaseDirection;
                local v30 = u7._accelVel or Vector3.new(0, 0, 0);
                local TargetVel = u7.TargetVel;
                local Position = u7.VisualPart.Position;
                local RotMode = u7.RotMode;
                local v31 = u7.RotOrder or "Global";
                local v32 = nil;
                local v33 = nil;

                for i = CurrentStep + v22, math_floor_ret, v22 do
                    local v34 = i / u7.TotalKeyFrames;
                    local v35 = v34 * u7.LifeTime;
                    local v36 = u7._speedOverride or (u7._staticSpeed or Graph.QueryPointsWithTime(v34, u7.Graphs.Speed, u7.Seeds.Speed)) * v24;

                    if HasDrag then
                        v36 = v36 * math.exp(-u7.Drag * v35) or v36;
                    end;

                    local v37;

                    if HasAccel then
                        v30 = v30 + PartConstants.applyContactAccel(u7.Acceleration, u7, v23) * v23;
                        v37 = (BaseDirection * v36 + v30) * v23;
                    else
                        v37 = BaseDirection * (v36 * v23);
                    end;

                    if u7.HasTargetAccel then
                        local v38 = getTargetPosition(u7.AccelTarget);

                        if v38 then
                            local v39 = v38 - Position;
                            local Magnitude = v39.Magnitude;

                            if Magnitude > 0.0001 then
                                local v40 = u7._staticAccelStrength or Graph.QueryPointsWithTime(v34, u7.Graphs.AccelStrength, u7.Seeds.AccelStrength);

                                if v40 and v40 ~= 0 then
                                    TargetVel = TargetVel + v39 * (v40 * v23 / Magnitude);
                                    v37 = v37 + TargetVel * v23;
                                end;
                            end;
                        end;
                    end;

                    local v41, v42 = _posOffsetFrameDelta(u7, v34, v28);
                    local v43 = _composeLocalDelta(v27, v28, v37, v41, v42, v20);
                    LocalCF = CFrame.new(v43) * LocalCF;
                    local v44 = (u7._settleRotDamp or 1) * v21;
                    local v45 = (u7._staticRotSpeedX or Graph.QueryPointsWithTime(v34, u7.Graphs.RotSpeedX, u7.Seeds.RotSpeedX)) * v44;
                    local v46 = (u7._staticRotSpeedY or Graph.QueryPointsWithTime(v34, u7.Graphs.RotSpeedY, u7.Seeds.RotSpeedY)) * v44;
                    local v47 = (u7._staticRotSpeedZ or Graph.QueryPointsWithTime(v34, u7.Graphs.RotSpeedZ, u7.Seeds.RotSpeedZ)) * v44;
                    local v48 = u7._spinAccumX or 0;
                    local v49 = u7._spinAccumY or 0;
                    local v50 = u7._spinAccumZ or 0;
                    local v51;

                    if RotMode == "Speed" then
                        AccRotX = AccRotX + v45 * v23;
                        AccRotY = AccRotY + v46 * v23;
                        AccRotZ = AccRotZ + v47 * v23;
                        v51 = PartConstants.composeRotation(v31, AccRotX + v48, AccRotY + v49, AccRotZ + v50);
                    else
                        v51 = PartConstants.composeRotation(v31, v45 + v48, v46 + v49, v47 + v50);
                    end;

                    v32 = v27 * LocalCF * v51;
                    v33 = LocalCF * v51;
                    Position = v32.Position;
                    BaseDirection = (v32 * u7.SpreadRotation)[v29.vector] * v29.multiplier;
                    local _ = i;
                end;

                u7.LocalCF = LocalCF;
                u7.AccRotX = AccRotX;
                u7.AccRotY = AccRotY;
                u7.AccRotZ = AccRotZ;
                u7.BaseDirection = BaseDirection;
                u7._accelVel = v30;
                u7.TargetVel = TargetVel;
                u7.CurrentPosition = Position;
                u7.CurrentStep = math_floor_ret;

                if v32 then
                    u7.VisualPart.CFrame = v32;
                    u7._localWorldCF = v33;
                end;
            elseif u7.NeedsRotAccum then
                local HasDrag = u7.HasDrag;
                local HasAccel = u7.HasAccel;
                local v52 = u7._accelVel or Vector3.new(0, 0, 0);
                local v53 = Vector3.new(0, 0, 0);
                local v54 = 0;

                for i = CurrentStep + v22, math_floor_ret, v22 do
                    local v55 = i / u7.TotalKeyFrames;
                    local v56 = v55 * u7.LifeTime;
                    local v57 = u7._speedOverride or (u7._staticSpeed or Graph.QueryPointsWithTime(v55, u7.Graphs.Speed, u7.Seeds.Speed)) * v24;

                    if HasDrag then
                        v57 = v57 * math.exp(-u7.Drag * v56);
                    end;

                    v54 = v54 + v57 * v23;

                    if HasAccel then
                        v52 = v52 + PartConstants.applyContactAccel(u7.Acceleration, u7, v23) * v23;
                        v53 = v53 + v52 * v23;
                    end;

                    local v58 = (u7._settleRotDamp or 1) * v21;
                    local v59 = (u7._staticRotSpeedX or Graph.QueryPointsWithTime(v55, u7.Graphs.RotSpeedX, u7.Seeds.RotSpeedX)) * v58;
                    local v60 = (u7._staticRotSpeedY or Graph.QueryPointsWithTime(v55, u7.Graphs.RotSpeedY, u7.Seeds.RotSpeedY)) * v58;
                    local v61 = (u7._staticRotSpeedZ or Graph.QueryPointsWithTime(v55, u7.Graphs.RotSpeedZ, u7.Seeds.RotSpeedZ)) * v58;
                    u7.AccRotX = u7.AccRotX + v59 * v23;
                    u7.AccRotY = u7.AccRotY + v60 * v23;
                    u7.AccRotZ = u7.AccRotZ + v61 * v23;
                    local _ = i;
                end;

                u7._accelVel = v52;
                local v62 = u7.BaseDirection * v54 + v53;

                if u7.HasTargetAccel then
                    local v63 = getTargetPosition(u7.AccelTarget);

                    if v63 then
                        local v64 = v63 - u7.VisualPart.Position;
                        local Magnitude = v64.Magnitude;

                        if Magnitude > 0.0001 then
                            local v65 = v23 * (math_floor_ret - CurrentStep);
                            local v66 = u7._staticAccelStrength or Graph.QueryPointsWithTime((CurrentStep + 1 + math_floor_ret) * 0.5 / u7.TotalKeyFrames, u7.Graphs.AccelStrength, u7.Seeds.AccelStrength);

                            if v66 and v66 ~= 0 then
                                u7.TargetVel = u7.TargetVel + v64 * (v66 * v65 / Magnitude);
                                v62 = v62 + u7.TargetVel * v65;
                            end;
                        end;
                    end;
                end;

                local v67, v68 = LinkCF.parentFrame(u7);
                local v69, v70 = _posOffsetFrameDelta(u7, math_floor_ret / u7.TotalKeyFrames, v68);
                local v71 = _composeLocalDelta(v67, v68, v62, v69, v70, v20);
                u7.LocalCF = CFrame.new(v71) * u7.LocalCF;
                local v72 = PartConstants.composeRotation(u7.RotOrder or "Global", u7.AccRotX + (u7._spinAccumX or 0), u7.AccRotY + (u7._spinAccumY or 0), u7.AccRotZ + (u7._spinAccumZ or 0));
                u7.VisualPart.CFrame = v67 * u7.LocalCF * v72;
                u7._localWorldCF = u7.LocalCF * v72;
                u7.CurrentPosition = u7.VisualPart.Position;
                u7.CurrentStep = math_floor_ret;
            else
                local HasAccel = u7.HasAccel;
                local v73 = 0;
                local v74 = Vector3.new(0, 0, 0);
                local v75 = u7._accelVel or Vector3.new(0, 0, 0);

                if u7.HasDrag then
                    for i = CurrentStep + v22, math_floor_ret, v22 do
                        local v76 = i / u7.TotalKeyFrames;
                        local v77 = v76 * u7.LifeTime;
                        v73 = v73 + (u7._speedOverride or (u7._staticSpeed or Graph.QueryPointsWithTime(v76, u7.Graphs.Speed, u7.Seeds.Speed)) * v24) * math.exp(-u7.Drag * v77) * v23;
                        local v78;

                        if HasAccel then
                            v75 = v75 + PartConstants.applyContactAccel(u7.Acceleration, u7, v23) * v23;
                            v74 = v74 + v75 * v23;
                            v78 = i;
                        else
                            v78 = i;
                        end;
                    end;
                else
                    local v79 = 1 / u7.TotalKeyFrames;
                    local v80 = CurrentStep * v79;
                    local v81 = math_floor_ret * v79;
                    local _speedOverride = u7._speedOverride;

                    if _speedOverride then
                        v73 = _speedOverride * (v81 - v80) * u7.LifeTime;
                    elseif u7._staticSpeed then
                        v73 = u7._staticSpeed * v24 * (v81 - v80) * u7.LifeTime;
                    else
                        v73 = u7.LifeTime * v24 * (Graph.IntegrateUpTo(v81, u7.Graphs.Speed, u7.Seeds.Speed) - Graph.IntegrateUpTo(v80, u7.Graphs.Speed, u7.Seeds.Speed));
                    end;

                    if HasAccel then
                        local v82 = (v81 - v80) * u7.LifeTime;
                        local v83 = PartConstants.applyContactAccel(u7.Acceleration, u7, v82);
                        v74 = v75 * v82 + v83 * (v82 * v82 * 0.5);
                        v75 = v75 + v83 * v82;
                    end;
                end;

                u7._accelVel = v75;
                local v84 = u7.BaseDirection * v73 + v74;

                if u7.HasTargetAccel then
                    local v85 = getTargetPosition(u7.AccelTarget);

                    if v85 then
                        local v86 = v85 - u7.VisualPart.Position;
                        local Magnitude = v86.Magnitude;

                        if Magnitude > 0.0001 then
                            local v87 = v23 * (math_floor_ret - CurrentStep);
                            local v88 = u7._staticAccelStrength or Graph.QueryPointsWithTime((CurrentStep + 1 + math_floor_ret) * 0.5 / u7.TotalKeyFrames, u7.Graphs.AccelStrength, u7.Seeds.AccelStrength);

                            if v88 and v88 ~= 0 then
                                u7.TargetVel = u7.TargetVel + v86 * (v88 * v87 / Magnitude);
                                v84 = v84 + u7.TargetVel * v87;
                            end;
                        end;
                    end;
                end;

                local v89, v90 = LinkCF.parentFrame(u7);
                local v91, v92 = _posOffsetFrameDelta(u7, math_floor_ret / u7.TotalKeyFrames, v90);
                local v93 = _composeLocalDelta(v89, v90, v84, v91, v92, v20);
                u7.LocalCF = CFrame.new(v93) * u7.LocalCF;
                local v94 = math_floor_ret / u7.TotalKeyFrames;
                local v95 = (u7._settleRotDamp or 1) * v21;
                local v96 = (u7._staticRotSpeedX or Graph.QueryPointsWithTime(v94, u7.Graphs.RotSpeedX, u7.Seeds.RotSpeedX)) * v95 + (u7._spinAccumX or 0);
                local v97 = (u7._staticRotSpeedY or Graph.QueryPointsWithTime(v94, u7.Graphs.RotSpeedY, u7.Seeds.RotSpeedY)) * v95 + (u7._spinAccumY or 0);
                local v98 = u7._staticRotSpeedZ or Graph.QueryPointsWithTime(v94, u7.Graphs.RotSpeedZ, u7.Seeds.RotSpeedZ);
                local v99 = PartConstants.composeRotation(u7.RotOrder or "Global", v96, v97, v98 * v95 + (u7._spinAccumZ or 0));
                u7.VisualPart.CFrame = v89 * u7.LocalCF * v99;
                u7._localWorldCF = u7.LocalCF * v99;
                u7.CurrentPosition = u7.VisualPart.Position;
                u7.CurrentStep = math_floor_ret;
            end;

            local v100 = math_floor_ret / u7.TotalKeyFrames;

            if not u7.SkipSize then
                local v101 = u7._staticSizeX or Graph.QueryPointsWithTime(v100, u7.Graphs.SizeX, u7.Seeds.SizeX);
                local v102 = u7._staticSizeY or Graph.QueryPointsWithTime(v100, u7.Graphs.SizeY, u7.Seeds.SizeY);
                local v103 = u7._staticSizeZ or Graph.QueryPointsWithTime(v100, u7.Graphs.SizeZ, u7.Seeds.SizeZ);

                if v19 ~= 1 then
                    v101 = v101 * v19;
                    v102 = v102 * v19;
                    v103 = v103 * v19;
                end;

                if u7.SpecialMesh then
                    u7.SpecialMesh.Scale = Vector3.new(v101, v102, v103);
                else
                    u7.VisualPart.Size = Vector3.new(v101, v102, v103);
                end;
            end;

            local v104 = u7._staticTransparency or Graph.QueryPointsWithTime(v100, u7.Graphs.Transparency, u7.Seeds.Transparency);

            if u7.SurfaceAppearance then
                local v105 = u7._staticBrightness or Graph.QueryPointsWithTime(v100, u7.Graphs.Brightness, u7.Seeds.Brightness);
                local v106 = Graph.QueryColorPointWithTime(v100, u7.Graphs.Color);
                local v107 = v105;
                local _drive2 = u7._drive;

                if _drive2 then
                    if _drive2.look then
                        v106 = Colors.driven(u7, v106, _drive2);
                    end;

                    v107 = v107 * _drive2.brightness;
                end;

                local u108 = v106;
                local u109 = v107;

                if not u7.SkipTransparency then
                    u7.VisualPart.Transparency = v104;
                end;

                if not u7.SkipColor then
                    u7.VisualPart.Color = Color3.fromRGB(u108.R * 255, u108.G * 255, u108.B * 255);
                    u7.SurfaceAppearance.Color = Color3.fromRGB(u108.R * 255, u108.G * 255, u108.B * 255);
                    pcall(function() -- Line: 413
                        -- upvalues: u7 (copy), u108 (ref), u109 (ref)
                        u7.SurfaceAppearance.EmissiveTint = Color3.new(u108.R * u109, u108.G * u109, u108.B * u109);
                    end);
                end;

                return v18;
            end;

            if u7.HasDecal and not u7.DecalLayersMode then
                local v110 = u7._staticBrightness or Graph.QueryPointsWithTime(v100, u7.Graphs.Brightness, u7.Seeds.Brightness);
                local v111 = Graph.QueryColorPointWithTime(v100, u7.Graphs.Color);
                local _drive2 = u7._drive;

                if _drive2 then
                    if _drive2.look then
                        v111 = Colors.driven(u7, v111, _drive2);
                    end;

                    v110 = v110 * _drive2.brightness;
                end;

                if not u7.SkipTransparency then
                    u7.Decal.Transparency = v104;
                end;

                if not u7.SkipColor then
                    u7.Decal.Color3 = Color3.fromRGB(v111.R * 255 * v110, v111.G * 255 * v110, v111.B * 255 * v110);

                    return v18;
                end;
            else
                local v112 = Graph.QueryColorPointWithTime(v100, u7.Graphs.Color);
                local v113 = not u7.DecalLayersMode and 1 or (u7._staticBrightness or Graph.QueryPointsWithTime(v100, u7.Graphs.Brightness, u7.Seeds.Brightness));
                local v114 = v112;
                local _drive2 = u7._drive;

                if _drive2 then
                    if _drive2.look then
                        v114 = Colors.driven(u7, v114, _drive2);
                    end;

                    v113 = v113 * _drive2.brightness;
                end;

                if not u7.SkipTransparency then
                    u7.VisualPart.Transparency = v104;
                end;

                if not u7.SkipColor then
                    u7.VisualPart.Color = Color3.fromRGB(v114.R * 255 * v113, v114.G * 255 * v113, v114.B * 255 * v113);
                end;

                if u7.Layers then
                    DecalLayers.write(u7, v100);
                end;
            end;
        end;

        return v18;
    end;
end;