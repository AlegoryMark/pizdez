-- ModuleScript: Surfaces
-- Path: ReplicatedStorage/RaceGame/KartShared/Surfaces

-- Decompiled with Potassium's decompiler.

local v1 = {
    Attribute = "Surface",
    DeepSnow = "DeepSnow",
    Ice = "Ice"
};
local u2 = {
    DeepSnow = true,
    Ice = true
};

function v1.of(p3) -- Line: 10
    -- upvalues: u2 (copy)
    for i = 1, 6 do
        if not p3 or p3 == workspace then
            return nil;
        end;

        local Attribute = p3:GetAttribute("Surface");

        if Attribute ~= nil then
            if u2[Attribute] then
                return Attribute;
            end;

            return nil;
        end;

        p3 = p3.Parent;
        local _ = i;
    end;

    return nil;
end;

return v1;