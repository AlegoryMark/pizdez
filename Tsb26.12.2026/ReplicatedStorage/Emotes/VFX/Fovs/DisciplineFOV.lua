-- ModuleScript: DisciplineFOV
-- Path: ReplicatedStorage/Emotes/VFX/Fovs/DisciplineFOV

-- Decompiled with Potassium's decompiler.

local v1 = {
    [0] = 25,
    [1] = 26.736,
    [2] = 28.42,
    [3] = 30,
    [4] = 31.428,
    [5] = 32.66,
    [6] = 33.66,
    [7] = 34.397,
    [8] = 34.848,
    [507] = 37,
    [508] = 36.653,
    [509] = 36.316,
    [510] = 36,
    [511] = 35.714,
    [512] = 35.468,
    [513] = 35.268,
    [514] = 35.121,
    [515] = 35.03,
    [588] = 36.481,
    [589] = 43.519,
    [590] = 45
};
local v2 = {};

for i = 0, 623 do
    v2[i] = v1[i] or 35;
    local _ = i;
end;

return v2;