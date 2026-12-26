-- ModuleScript: IceFlight
-- Path: ReplicatedStorage/RaceGame/KartShared/IceFlight

-- Decompiled with Potassium's decompiler.

local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local u7 = {
    at = function(p1, p2, p3, p4) -- Line: 8, Name: at
        -- upvalues: KartConfig (copy)
        local Vector3_new_ret = Vector3.new(0, -workspace.Gravity * (KartConfig.IceCubeGravity or 1), 0);
        local v5 = p1.Position + p2 * p4 + Vector3_new_ret * (0.5 * p4 * p4);
        local v6;

        if p3.Magnitude > 0.0001 then
            v6 = CFrame.fromAxisAngle(p3.Unit, p3.Magnitude * p4);
        else
            v6 = CFrame.identity;
        end;

        return CFrame.new(v5) * v6 * p1.Rotation, p2 + Vector3_new_ret * p4;
    end
};

function u7.findLanding(p8, p9, p10, p11, p12, p13, p14) -- Line: 15
    -- upvalues: u7 (copy)
    local v15 = p11 * 0.9;
    local v16 = p8;
    local v17 = 0;

    while v17 < p13 do
        local math_min_ret = math.min(v17 + 0.016666666666666666, p13);
        local v18 = u7.at(p8, p9, p10, math_min_ret);
        local v19 = v18.Position - v16.Position;

        if p14 < math_min_ret and v19.Magnitude > 0.0001 then
            local v20 = workspace:Blockcast(v16, v15, v19, p12);

            if v20 then
                return v17 + (math_min_ret - v17) * math.clamp(v20.Distance / v19.Magnitude, 0, 1), v20;
            end;

            v16 = v18;
            v17 = math_min_ret;
        else
            v16 = v18;
            v17 = math_min_ret;
        end;
    end;

    return p13, nil;
end;

return u7;