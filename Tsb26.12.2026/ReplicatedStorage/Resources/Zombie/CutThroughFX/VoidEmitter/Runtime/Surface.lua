-- ModuleScript: Surface
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Surface

-- Decompiled with Potassium's decompiler.

local u1 = {};
local EnumItems = Enum.NormalId:GetEnumItems();

function u1.Usable(p2) -- Line: 5
    local v3;

    if p2 == nil then
        v3 = false;
    else
        v3 = p2:IsA("BasePart");
    end;

    return v3;
end;

local function lookOf(p4) -- Line: 9
    return table.concat({
        p4.Texture,
        tostring(p4.Color3),
        tostring(p4.Transparency),
        tostring(p4.StudsPerTileU),
        tostring(p4.StudsPerTileV),
        tostring(p4.OffsetStudsU),
        tostring(p4.OffsetStudsV),
        (tostring(p4.ZIndex))
    }, "|");
end;

local function place(p5, p6, p7, p8) -- Line: 22
    local v9 = p6:Clone();

    if not v9 then
        return;
    end;

    for _, v in v9:GetTags() do
        v9:RemoveTag(v);
    end;

    v9.Archivable = false;

    if p7 then
        v9.Face = p7;
    end;

    v9.Parent = p5;
    table.insert(p8, v9);
end;

function u1.Textures(p10, p11) -- Line: 38
    -- upvalues: lookOf (copy), EnumItems (copy), place (copy)
    local v12 = {};
    local v13 = {};
    local v14 = 0;

    for _, child in p11:GetChildren() do
        if child:IsA("Texture") then
            table.insert(v12, child);
            local v15 = lookOf(child);

            if not v13[v15] then
                v13[v15] = true;
                v14 = v14 + 1;
            end;
        end;
    end;

    local v16 = {};

    if v14 == 1 then
        for _, v in EnumItems do
            place(p10, v12[1], v, v16);
        end;

        return v16;
    end;

    for _, v in v12 do
        place(p10, v, nil, v16);
    end;

    return v16;
end;

function u1.Apply(p17, p18, p19) -- Line: 65
    -- upvalues: u1 (copy)
    p17.Material = p19 or p18.Material;
    p17.MaterialVariant = p18.MaterialVariant;
    p17.Color = p18.Color;

    return u1.Textures(p17, p18);
end;

function u1.Coverings(p20) -- Line: 72
    local v21 = {};

    for _, child in p20:GetChildren() do
        if child:IsA("Decal") then
            v21[child] = child.Transparency;
        end;
    end;

    return v21;
end;

function u1.Fade(p22, p23) -- Line: 82
    local v24 = 1 - math.clamp(p23, 0, 1);

    for i, v in p22 do
        i.Transparency = 1 - (1 - v) * v24;
    end;
end;

return u1;