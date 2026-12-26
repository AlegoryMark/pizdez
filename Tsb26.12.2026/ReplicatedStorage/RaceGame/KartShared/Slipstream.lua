-- ModuleScript: Slipstream
-- Path: ReplicatedStorage/RaceGame/KartShared/Slipstream

-- Decompiled with Potassium's decompiler.

local KartConfig = require(script.Parent:WaitForChild("KartConfig"));

return {
    PaceTag = "PaceSled",

    inWake = function(p1, p2, p3, p4) -- Line: 10, Name: inWake
        -- upvalues: KartConfig (copy)
        local v5 = p3 - p1;

        if math.abs(v5.Y) > 10 then
            return false;
        end;

        local v6 = p4 * Vector3.new(1, 0, 1);
        local Magnitude = v6.Magnitude;

        if Magnitude < KartConfig.SlipstreamTargetSpeed then
            return false;
        end;

        local v7 = v6 / Magnitude;
        local v8 = v7:Dot(p2);
        local math_rad_ret = math.rad(KartConfig.SlipstreamFacing);

        if v8 < math.cos(math_rad_ret) then
            return false;
        end;

        local v9 = v5:Dot(v7);
        local SlipstreamRange = KartConfig.SlipstreamRange;

        if v9 < SlipstreamRange[1] or SlipstreamRange[2] < v9 then
            return false;
        end;

        return (v5 * Vector3.new(1, 0, 1) - v7 * v9).Magnitude <= KartConfig.SlipstreamWidth + KartConfig.SlipstreamWiden * v9;
    end,

    pull = function(p10) -- Line: 33, Name: pull
        -- upvalues: KartConfig (copy)
        return KartConfig.SlipstreamSpeedBonus * p10 * p10 * (3 - 2 * p10);
    end
};