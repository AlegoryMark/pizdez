-- ModuleScript: RayFilter
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/RayFilter

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local u1 = {
    Folder = "Filters",
    Tag = "VFXGodRuntime"
};
local u2 = nil;

local function attribute(p3, p4, p5) -- Line: 7
    local Attribute = p3:GetAttribute(p4);

    if Attribute == nil then
        return p5;
    end;

    return Attribute;
end;

local function tagged(p6, p7) -- Line: 15
    -- upvalues: CollectionService (copy)
    if typeof(p6) == "string" and p6 ~= "" then
        for _, v in CollectionService:GetTagged(p6) do
            table.insert(p7, v);
        end;
    end;
end;

function u1.Saved() -- Line: 24
    -- upvalues: u2 (ref), u1 (copy), CollectionService (copy)
    if u2 and (u2.Parent and u2:IsDescendantOf(game)) then
        return u2;
    end;

    u2 = nil;
    local v8 = script.Parent.Parent:FindFirstChild(u1.Folder);

    if v8 then
        u2 = v8;

        return v8;
    end;

    for _, v in CollectionService:GetTagged(u1.Tag) do
        local v9 = v:FindFirstChild(u1.Folder);

        if v9 and v9:IsDescendantOf(game) then
            u2 = v9;

            return v9;
        end;
    end;

    return nil;
end;

function u1.Find(p10) -- Line: 44
    -- upvalues: u1 (copy)
    local v11 = u1.Saved();

    if not (v11 and (typeof(p10) == "string" and p10 ~= "")) then
        return nil;
    end;

    local v12 = v11:FindFirstChild(p10);

    if v12 then
        return v12;
    end;

    local string_lower_ret = string.lower(p10);

    for _, child in v11:GetChildren() do
        if string.lower(child.Name) == string_lower_ret then
            return child;
        end;
    end;

    return nil;
end;

function u1.Names() -- Line: 62
    -- upvalues: u1 (copy)
    local v13 = {};
    local v14 = u1.Saved();

    if not v14 then
        return v13;
    end;

    for _, child in v14:GetChildren() do
        table.insert(v13, child.Name);
    end;

    table.sort(v13, function(p15, p16) -- Line: 71
        return string.lower(p15) < string.lower(p16);
    end);

    return v13;
end;

function u1.Covered(p17) -- Line: 77
    -- upvalues: CollectionService (copy)
    local v18 = {};
    local Attribute = p17:GetAttribute("FilterTag");

    if typeof(Attribute) == "string" and Attribute ~= "" then
        for _, v in CollectionService:GetTagged(Attribute) do
            table.insert(v18, v);
        end;
    end;

    for _, child in p17:GetChildren() do
        if child:IsA("ObjectValue") and child.Value ~= nil then
            table.insert(v18, child.Value);
        end;
    end;

    return v18;
end;

local function savedOf(p19, p20, p21) -- Line: 88
    -- upvalues: u1 (copy)
    local Attribute = (p21 or p19):GetAttribute((p20 or "") .. "FilterName");
    local v22 = Attribute == nil and "" or Attribute;

    if typeof(v22) ~= "string" or v22 == "" then
        return nil;
    end;

    local v23 = {};

    for i in string.gmatch(v22, "[^,]+") do
        local v24 = u1.Find(string.match(i, "^%s*(.-)%s*$"));

        if v24 then
            table.insert(v23, v24);
        end;
    end;

    return v23;
end;

function u1.Instances(p25) -- Line: 104
    local v26 = {};

    for _, child in p25:GetChildren() do
        if child:IsA("ObjectValue") and (string.sub(child.Name, 1, 6) == "Filter" and child.Value ~= nil) then
            table.insert(v26, child.Value);
        end;
    end;

    return v26;
end;

function u1.Includes(p27, p28, p29) -- Line: 114
    local Attribute = (p29 or p27):GetAttribute((p28 or "") .. "FilterType");

    return (Attribute == nil and "Exclude" or Attribute) == "Include";
end;

function u1.Type(p30, p31, p32) -- Line: 118
    -- upvalues: u1 (copy)
    if u1.Includes(p30, p31, p32) then
        return Enum.RaycastFilterType.Include;
    end;

    return Enum.RaycastFilterType.Exclude;
end;

function u1.List(p33, p34, p35, p36) -- Line: 125
    -- upvalues: CollectionService (copy), u1 (copy), savedOf (copy)
    local v37 = {};
    local Attribute = (p36 or p33):GetAttribute((p34 or "") .. "FilterTag");
    local v38 = Attribute == nil and "" or Attribute;

    if typeof(v38) == "string" and v38 ~= "" then
        for _, v in CollectionService:GetTagged(v38) do
            table.insert(v37, v);
        end;
    end;

    for _, v in u1.Instances(p33) do
        table.insert(v37, v);
    end;

    for _, v in savedOf(p33, p34, p36) or {} do
        for _, v2 in u1.Covered(v) do
            table.insert(v37, v2);
        end;
    end;

    if p35 and not u1.Includes(p33, p34, p36) then
        for _, v in p35 do
            if v ~= nil then
                table.insert(v37, v);
            end;
        end;
    end;

    return v37;
end;

function u1.Covers(p39, p40, p41, p42) -- Line: 146
    -- upvalues: u1 (copy), savedOf (copy)
    local Attribute = (p42 or p39):GetAttribute((p40 or "") .. "FilterTag");
    local v43 = Attribute == nil and "" or Attribute;

    if typeof(v43) == "string" and (v43 ~= "" and p41:HasTag(v43)) then
        return true;
    end;

    for _, v in u1.Instances(p39) do
        if p41 == v or p41:IsDescendantOf(v) then
            return true;
        end;
    end;

    for _, v in savedOf(p39, p40, p42) or {} do
        for _, v2 in u1.Covered(v) do
            if p41 == v2 or p41:IsDescendantOf(v2) then
                return true;
            end;
        end;
    end;

    return false;
end;

function u1.Allows(p44, p45, p46, p47) -- Line: 166
    -- upvalues: u1 (copy)
    local v48 = u1.Covers(p44, p45, p46, p47);

    if u1.Includes(p44, p45, p47) then
        return v48;
    end;

    return not v48;
end;

return u1;