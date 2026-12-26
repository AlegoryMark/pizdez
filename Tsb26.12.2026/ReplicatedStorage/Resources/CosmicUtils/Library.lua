-- ModuleScript: Library
-- Path: ReplicatedStorage/Resources/CosmicUtils/Library

-- Decompiled with Potassium's decompiler.

local v1 = {};
local script_Modules = script.Modules;
v1.Lighting = require(script_Modules.Lighting);
v1.Particles = require(script_Modules.Particles);

for _, v in pairs({ v1.Lighting, v1.Particles }) do
    for i, v2 in pairs(v) do
        if type(v2) == "function" then
            v1[i] = v2;
        end;
    end;
end;

return v1;