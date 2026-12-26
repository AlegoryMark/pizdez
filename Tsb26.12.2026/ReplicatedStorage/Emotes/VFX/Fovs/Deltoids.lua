-- ModuleScript: Deltoids
-- Path: ReplicatedStorage/Emotes/VFX/Fovs/Deltoids

-- Decompiled with Potassium's decompiler.

local v1 = { { 0, 50 }, { 27, 35 }, { 398, 35 }, { 405, 100 }, { 416, 40 }, { 438, 35 }, { 445, 70 }, { 453, 40 }, { 476, 35 }, { 483, 70 }, { 494, 40 }, { 524, 28 }, { 535, 70 }, { 557, 40 }, { 573, 35 }, { 579, 70 }, { 609, 40 }, { 623, 70 }, { 634, 40 }, { 660, 35 }, { 667, 70 }, { 675, 40 }, { 698, 35 }, { 705, 70 }, { 716, 40 }, { 737, 40 }, { 751, 70 } };
local v2 = {};

for i = 1, #v1 - 1 do
    local v3 = v1[i];
    local v4 = v1[i + 1];
    local _ = i;

    for i2 = v3[1], v4[1] do
        v2[i2] = v3[2] + (v4[2] - v3[2]) * (i2 - v3[1]) / (v4[1] - v3[1]);
        local _ = i2;
    end;
end;

return v2;