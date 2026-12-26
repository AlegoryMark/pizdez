-- ModuleScript: PreSimulate
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/PreSimulate

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local PartConstants = require(script.Parent.PartConstants);
local LinkCF = require(script.Parent.LinkCF);
local Turbulence = require(script.Parent.Turbulence);
local DirectionVectors = PartConstants.DirectionVectors;

return function(p1) -- Line: 15
    -- upvalues: LinkCF (copy), Turbulence (copy), Graph (copy), PartConstants (copy), DirectionVectors (copy)
    function p1.PreSimulateForward(p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) -- Line: 21
        -- upvalues: LinkCF (ref), Turbulence (ref), Graph (ref), PartConstants (ref), DirectionVectors (ref)
        local v14 = p3.LinkMode or "Follow";
        local v15;

        if p13 then
            v15 = p3.LinkAxes or nil;
        else
            v15 = nil;
        end;

        local v16 = LinkCF.emitParentFrame(v14, p8, p12, v15, p13);
        local v17 = LinkCF.usesLinkSpace(v14, p8);
        local math_max_ret = math.max(1, p3.TotalKeyFrames);

        if not p10 or p10 >= math_max_ret then
            p10 = p3.InvertMotion and math_max_ret > 500 and 500 or math_max_ret;
        end;

        local v18 = p9 / p10;
        local Position = p5.Position;
        local v19 = v16:ToObjectSpace(p5);
        local EmissionDirection = p3.EmissionDirection;
        local v20 = p3.RotMode or "OverLife";
        local v21 = 0;
        local v22 = 0;
        local v23 = 0;
        local v24;

        if p3.AccelerationTowardsInstance == true and (p3.AccelTarget ~= nil and p3.AccelStrength ~= nil) then
            v24 = not p3.InvertMotion;
        else
            v24 = false;
        end;

        local v25 = nil;

        if v24 then
            local AccelTarget = p3.AccelTarget;

            if AccelTarget:IsA("Bone") then
                v25 = AccelTarget.TransformedWorldCFrame.Position;
            elseif AccelTarget:IsA("BasePart") then
                v25 = AccelTarget.Position;
            elseif AccelTarget:IsA("Attachment") then
                v25 = AccelTarget.WorldPosition;
            elseif AccelTarget:IsA("Model") then
                local success, result = pcall(AccelTarget.GetPivot, AccelTarget);

                if success and result then
                    v25 = result.Position;
                end;
            end;

            if not v25 then
                v24 = false;
            end;
        end;

        local v26 = Vector3.new(0, 0, 0);
        local v27 = p4.AccelStrength or {};
        local v28 = (p3.PosOffsetX ~= nil or p3.PosOffsetY ~= nil) and true or p3.PosOffsetZ ~= nil;
        local v29 = v17 and v16:ToObjectSpace(p5).Rotation or p5.Rotation;
        local v30 = Vector3.new(0, 0, 0);
        local v31 = Turbulence.isLive(p3.Turbulence);
        local v32;

        if v31 then
            p4.Turbulence = p4.Turbulence or Graph.GenerateSeed(v31);
            p4._turbSeed = p4._turbSeed or math.random() * 997 + 0.5;
            v32 = PartConstants.resolveDisplacement(Turbulence.sampleRaw(v31, p4.Turbulence, p4._turbSeed, p3.TurbulenceFrequency or 1, p9, 0), p3.DisplacementMode or "Global", v29, p11 or v29);
        else
            v32 = Vector3.new(0, 0, 0);
        end;

        local v33 = { v16:ToObjectSpace(p5) };

        for i = 1, p10 do
            local v34 = i / p10;
            local v35 = v34 * p9;
            local v36 = (p6 * (Graph.QueryPointsWithTime(v34, p3.Speed, p4.Speed) * math.exp(-p3.ParticleData.Drag * v35)) + p3.ParticleData.Acceleration * v35) * v18;

            if v24 then
                local v37 = v25 - Position;
                local Magnitude = v37.Magnitude;

                if Magnitude > 0.0001 then
                    local v38 = Graph.QueryPointsWithTime(v34, p3.AccelStrength, v27);

                    if v38 and v38 ~= 0 then
                        v26 = v26 + v37 * (v38 * v18 / Magnitude);
                        v36 = v36 + v26 * v18;
                    end;
                end;
            end;

            local v39, v40;

            if v28 then
                local v41 = p3.PosOffsetX and (Graph.QueryPointsWithTime(v34, p3.PosOffsetX, p4.PosOffsetX) or 0) or 0;
                local v42 = p3.PosOffsetY and (Graph.QueryPointsWithTime(v34, p3.PosOffsetY, p4.PosOffsetY) or 0) or 0;
                local v43 = p3.PosOffsetZ and (Graph.QueryPointsWithTime(v34, p3.PosOffsetZ, p4.PosOffsetZ) or 0) or 0;
                v39 = PartConstants.resolveDisplacement(Vector3.new(v41, v42, v43), p3.DisplacementMode or "Global", v29, p11 or v29);
                v40 = v39 - v30;
            else
                v39 = v30;
                v40 = Vector3.new(0, 0, 0);
            end;

            local v44;

            if v31 then
                v44 = PartConstants.resolveDisplacement(Turbulence.sampleRaw(v31, p4.Turbulence, p4._turbSeed, p3.TurbulenceFrequency or 1, p9, v34), p3.DisplacementMode or "Global", v29, p11 or v29);
                v40 = v40 + (v44 - v32);
            else
                v44 = v32;
            end;

            local v45;

            if v17 then
                v45 = (p3.DisplacementMode or "Global") == "Local";
            else
                v45 = v17;
            end;

            if v17 then
                v36 = v16:VectorToObjectSpace(v36) or v36;
            end;

            if v17 and not v45 then
                v40 = v16:VectorToObjectSpace(v40) or v40;
            end;

            v19 = CFrame.new(v36 + v40) * v19;
            local v46 = Graph.QueryPointsWithTime(v34, p3.RotSpeedX, p4.RotSpeedX);
            local v47 = Graph.QueryPointsWithTime(v34, p3.RotSpeedY, p4.RotSpeedY);
            local v48 = Graph.QueryPointsWithTime(v34, p3.RotSpeedZ, p4.RotSpeedZ);
            local v49 = p3.RotOrder or "Global";
            local v50;

            if v20 == "Speed" then
                v21 = v21 + v46 * v18;
                v22 = v22 + v47 * v18;
                v23 = v23 + v48 * v18;
                v50 = PartConstants.composeRotation(v49, v21, v22, v23);
            else
                v50 = PartConstants.composeRotation(v49, v46, v47, v48);
            end;

            local v51 = v16 * v19 * v50;
            Position = v51.Position;

            if p3.VelocityVectored then
                local v52 = DirectionVectors[EmissionDirection] or DirectionVectors[Enum.NormalId.Top];
                p6 = (v51 * p7)[v52.vector] * v52.multiplier;
            end;

            v33[i] = v16:ToObjectSpace(v51);
            v32 = v44;
            v30 = v39;
            local _ = i;
        end;

        return v33, p10;
    end;

    function p1.PreSimulateAttachmentForward(p53, p54, p55, p56, p57, p58, p59, p60, p61) -- Line: 167
        -- upvalues: Turbulence (ref), Graph (ref), PartConstants (ref), DirectionVectors (ref)
        local math_max_ret = math.max(1, p54.TotalKeyFrames);

        if not p60 or p60 >= math_max_ret then
            p60 = p54.InvertMotion and math_max_ret > 500 and 500 or math_max_ret;
        end;

        local v62 = p59 / p60;
        local EmissionDirection = p54.EmissionDirection;
        local v63 = p54.RotMode or "OverLife";
        local v64 = 0;
        local v65 = 0;
        local v66 = 0;
        local v67 = (p54.PosOffsetX ~= nil or p54.PosOffsetY ~= nil) and true or p54.PosOffsetZ ~= nil;
        local Rotation = p56.Rotation;
        local v68 = Vector3.new(0, 0, 0);
        local v69 = Turbulence.isLive(p54.Turbulence);
        local v70;

        if v69 then
            p55.Turbulence = p55.Turbulence or Graph.GenerateSeed(v69);
            p55._turbSeed = p55._turbSeed or math.random() * 997 + 0.5;
            v70 = PartConstants.resolveDisplacement(Turbulence.sampleRaw(v69, p55.Turbulence, p55._turbSeed, p54.TurbulenceFrequency or 1, p59, 0), p54.DisplacementMode or "Global", Rotation, p61 or Rotation);
        else
            v70 = Vector3.new(0, 0, 0);
        end;

        local v71 = { p56 };

        for i = 1, p60 do
            local v72 = i / p60;
            local v73 = v72 * p59;
            local v74 = (p57 * (Graph.QueryPointsWithTime(v72, p54.Speed, p55.Speed) * math.exp(-p54.ParticleData.Drag * v73)) + p54.ParticleData.Acceleration * v73) * v62;
            local v75;

            if v67 then
                local v76 = p54.PosOffsetX and (Graph.QueryPointsWithTime(v72, p54.PosOffsetX, p55.PosOffsetX) or 0) or 0;
                local v77 = p54.PosOffsetY and (Graph.QueryPointsWithTime(v72, p54.PosOffsetY, p55.PosOffsetY) or 0) or 0;
                local v78 = p54.PosOffsetZ and (Graph.QueryPointsWithTime(v72, p54.PosOffsetZ, p55.PosOffsetZ) or 0) or 0;
                v75 = PartConstants.resolveDisplacement(Vector3.new(v76, v77, v78), p54.DisplacementMode or "Global", Rotation, p61 or Rotation);
                v74 = v74 + (v75 - v68);
            else
                v75 = v68;
            end;

            local v79;

            if v69 then
                v79 = PartConstants.resolveDisplacement(Turbulence.sampleRaw(v69, p55.Turbulence, p55._turbSeed, p54.TurbulenceFrequency or 1, p59, v72), p54.DisplacementMode or "Global", Rotation, p61 or Rotation);
                v74 = v74 + (v79 - v70);
            else
                v79 = v70;
            end;

            p56 = CFrame.new(v74) * p56;
            local v80 = Graph.QueryPointsWithTime(v72, p54.RotSpeedX, p55.RotSpeedX);
            local v81 = Graph.QueryPointsWithTime(v72, p54.RotSpeedY, p55.RotSpeedY);
            local v82 = Graph.QueryPointsWithTime(v72, p54.RotSpeedZ, p55.RotSpeedZ);
            local v83 = p54.RotOrder or "Global";
            local v84;

            if v63 == "Speed" then
                v64 = v64 + v80 * v62;
                v65 = v65 + v81 * v62;
                v66 = v66 + v82 * v62;
                v84 = PartConstants.composeRotation(v83, v64, v65, v66);
            else
                v84 = PartConstants.composeRotation(v83, v80, v81, v82);
            end;

            local v85 = p56 * v84;

            if p54.VelocityVectored then
                local v86 = DirectionVectors[EmissionDirection] or DirectionVectors[Enum.NormalId.Top];
                p57 = (v85 * p58)[v86.vector] * v86.multiplier;
            end;

            v71[i] = v85;
            v68 = v75;
            local _ = i;
            v70 = v79;
        end;

        return v71, p60;
    end;
end;