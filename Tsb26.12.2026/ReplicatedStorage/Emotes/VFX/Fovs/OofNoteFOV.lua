-- ModuleScript: OofNoteFOV
-- Path: ReplicatedStorage/Emotes/VFX/Fovs/OofNoteFOV

-- Decompiled with Potassium's decompiler.

local v1 = 1;
local v2 = { { 0, 15 }, { 121, 15 }, { 122, 80 }, { 190, 15 }, { 191, 30 }, { 220, 40 }, { 231, 14 }, { 240, 30 }, { 250, 29.5 }, { 262, 29 }, { 263, 15 }, { 300, 47.57692337036133 }, { 305, 29 }, { 315, 25 }, { 330, 27 }, { 386, 27 }, { 388, 30 }, { 390, 50 }, { 392, 30 }, { 397, 24 }, { 405, 22 }, { 421, 22.000001907348633 }, { 455, 90 }, { 500, 100 }, { 510, 100 }, { 511, 70 }, { 544, 30 }, { 545, 15 }, { 560, 100 }, { 598, 100 }, { 600, 70 } };
local v3 = {};

for i = 0, 660 do
    local v4 = i;

    while v2[v1 + 1] and v2[v1 + 1][1] <= v4 do
        v1 = v1 + 1;
    end;

    local v5 = v2[v1];
    local v6 = v2[v1 + 1];
    v3[v4] = v6 and v5[2] + (v6[2] - v5[2]) * (v4 - v5[1]) / (v6[1] - v5[1]) or v5[2];
end;

return v3;