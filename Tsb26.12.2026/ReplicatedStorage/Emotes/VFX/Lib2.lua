-- ModuleScript: Lib2
-- Path: ReplicatedStorage/Emotes/VFX/Lib2

-- Decompiled with Potassium's decompiler.

local u1 = {};

return function(p2) -- Line: 2
    -- upvalues: u1 (copy)
    for _, child in script:GetChildren() do
        if not u1[child.Name] then
            u1[child.Name] = child:IsA("ModuleScript") and require(child) or nil;
        end;
    end;

    return u1[p2] or u1;
end;