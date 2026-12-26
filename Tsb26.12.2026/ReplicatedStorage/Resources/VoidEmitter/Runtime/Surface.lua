-- ModuleScript: Surface
-- Path: ReplicatedStorage/Resources/VoidEmitter/Runtime/Surface

-- Decompiled with Potassium's decompiler.

local u2 = {
    Textured = function(p1) -- Line: 8, Name: Textured
        return p1:IsA("MeshPart") and p1.TextureID ~= "" and true or p1:FindFirstChildOfClass("SurfaceAppearance") ~= nil;
    end
};

function u2.Usable(p3) -- Line: 16
    -- upvalues: u2 (copy)
    local v4;

    if p3 == nil then
        v4 = false;
    else
        v4 = p3:IsA("BasePart") and not u2.Textured(p3);
    end;

    return v4;
end;

function u2.Apply(p5, p6, p7) -- Line: 21
    p5.Material = p7 or p6.Material;
    p5.MaterialVariant = p6.MaterialVariant;
    p5.Color = p6.Color;
end;

return u2;