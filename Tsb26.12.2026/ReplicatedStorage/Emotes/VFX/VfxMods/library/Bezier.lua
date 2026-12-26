-- ModuleScript: Bezier
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/library/Bezier

-- Decompiled with Potassium's decompiler.

local v1 = {};

function Lerp(p2, p3, p4)
    return p2 + (p3 - p2) * p4;
end;

function v1.Quad(p5, p6, p7, p8) -- Line: 7
    local v9 = Lerp(p5, p6, p8);
    local v10 = Lerp(p6, p7, p8);

    return Lerp(v9, v10, p8);
end;

return v1;