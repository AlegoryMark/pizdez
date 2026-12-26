-- ModuleScript: UpdateCommon
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/UpdateCommon

-- Decompiled with Potassium's decompiler.

local Graph = require(script.Parent.Graph);
local PartConstants = require(script.Parent.PartConstants);
local Turbulence = require(script.Parent.Turbulence);

return {
    _posOffsetFrameDelta = function(p1, p2, p3) -- Line: 22, Name: _posOffsetFrameDelta
        -- upvalues: Graph (copy), PartConstants (copy), Turbulence (copy)
        if not (p1.HasPosOffsetGraphs or p1.HasTurbulence) then
            return Vector3.new(0, 0, 0), false;
        end;

        local v4;

        if p1.HasPosOffsetGraphs then
            local v5 = p1._staticPosOffsetX or (p1.Graphs.PosOffsetX and (Graph.QueryPointsWithTime(p2, p1.Graphs.PosOffsetX, p1.Seeds.PosOffsetX) or 0) or 0);
            local v6 = p1._staticPosOffsetY or (p1.Graphs.PosOffsetY and (Graph.QueryPointsWithTime(p2, p1.Graphs.PosOffsetY, p1.Seeds.PosOffsetY) or 0) or 0);
            local v7 = p1._staticPosOffsetZ or (p1.Graphs.PosOffsetZ and (Graph.QueryPointsWithTime(p2, p1.Graphs.PosOffsetZ, p1.Seeds.PosOffsetZ) or 0) or 0);
            local v8 = PartConstants.resolveDisplacement(Vector3.new(v5, v6, v7), p1.DisplacementMode or "Global", p1.SpawnRotation, p1.SpawnEmitterRotation, p1._displacementMirrorX, p1._displacementMirrorY, p1._displacementMirrorZ);
            v4 = v8 - p1._prevWorldOff;
            p1._prevWorldOff = v8;
        else
            v4 = Vector3.new(0, 0, 0);
        end;

        if p1.HasTurbulence then
            v4 = v4 + Turbulence.frameDelta(p1, p2);
        end;

        if p3 then
            p3 = (p1.DisplacementMode or "Global") == "Local";
        end;

        return v4, p3;
    end,

    _composeLocalDelta = function(p9, p10, p11, p12, p13, p14) -- Line: 51, Name: _composeLocalDelta
        if p10 then
            return (p9:VectorToObjectSpace(p11) + (p13 and p12 and p12 or p9:VectorToObjectSpace(p12))) * p14;
        end;

        return (p11 + p12) * p14;
    end
};