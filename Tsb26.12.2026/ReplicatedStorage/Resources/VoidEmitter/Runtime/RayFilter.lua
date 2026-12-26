-- ModuleScript: RayFilter
-- Path: ReplicatedStorage/Resources/VoidEmitter/Runtime/RayFilter

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local u1 = {};

local function attribute(p2, p3, p4) -- Line: 12
    local Attribute = p2:GetAttribute(p3);

    if Attribute == nil then
        return p4;
    end;

    return Attribute;
end;

function u1.Instances(p5) -- Line: 21
    local v6 = {};

    for _, child in p5:GetChildren() do
        if child:IsA("ObjectValue") and (string.sub(child.Name, 1, 6) == "Filter" and child.Value ~= nil) then
            table.insert(v6, child.Value);
        end;
    end;

    return v6;
end;

function u1.Includes(p7, p8, p9) -- Line: 32
    local Attribute = (p9 or p7):GetAttribute((p8 or "") .. "FilterType");

    return (Attribute == nil and "Exclude" or Attribute) == "Include";
end;

function u1.Type(p10, p11, p12) -- Line: 37
    -- upvalues: u1 (copy)
    if u1.Includes(p10, p11, p12) then
        return Enum.RaycastFilterType.Include;
    end;

    return Enum.RaycastFilterType.Exclude;
end;

function u1.List(p13, p14, p15, p16) -- Line: 46
    -- upvalues: CollectionService (copy), u1 (copy)
    local v17 = {};
    local Attribute = (p16 or p13):GetAttribute((p14 or "") .. "FilterTag");
    local v18 = Attribute == nil and "" or Attribute;

    if typeof(v18) == "string" and v18 ~= "" then
        for _, v in CollectionService:GetTagged(v18) do
            table.insert(v17, v);
        end;
    end;

    for _, v in u1.Instances(p13) do
        table.insert(v17, v);
    end;

    if p15 and not u1.Includes(p13, p14, p16) then
        for _, v in p15 do
            if v ~= nil then
                table.insert(v17, v);
            end;
        end;
    end;

    return v17;
end;

function u1.Covers(p19, p20, p21, p22) -- Line: 68
    -- upvalues: u1 (copy)
    local Attribute = (p22 or p19):GetAttribute((p20 or "") .. "FilterTag");
    local v23 = Attribute == nil and "" or Attribute;

    if typeof(v23) == "string" and (v23 ~= "" and p21:HasTag(v23)) then
        return true;
    end;

    for _, v in u1.Instances(p19) do
        if p21 == v or p21:IsDescendantOf(v) then
            return true;
        end;
    end;

    return false;
end;

function u1.Allows(p24, p25, p26, p27) -- Line: 82
    -- upvalues: u1 (copy)
    local v28 = u1.Covers(p24, p25, p26, p27);

    if u1.Includes(p24, p25, p27) then
        return v28;
    end;

    return not v28;
end;

return u1;