-- ModuleScript: ZLib
-- Path: ReplicatedStorage/Resources/CosmicUtils/ZLib

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({ "MeshEmit", "BeamEmit", "Crater", "BezierCharge", "Mesh" }) do
    local v2 = script:FindFirstChild(v);

    if v2 then
        v1[v] = require(v2);
    else
        warn("[ZLib] Module missing:", v);
    end;
end;

return v1;