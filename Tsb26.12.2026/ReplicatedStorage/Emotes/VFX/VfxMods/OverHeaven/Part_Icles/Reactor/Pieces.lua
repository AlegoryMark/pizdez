-- ModuleScript: Pieces
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Pieces

-- Decompiled with Potassium's decompiler.

local Dice = require(script.Parent.Dice);
local Sites = require(script.Parent.Sites);
local u1 = {};

local function record(p2, p3, p4) -- Line: 55
    return {
        part = p2,
        rest = p3,
        halfExt = p4 / 2,
        size = (p4.X * p4.Y * p4.Z) ^ 0.3333333333333333,
        reach = math.max(p4.X, p4.Y, p4.Z)
    };
end;

function u1.isPlainBlock(p5) -- Line: 66
    if p5.ClassName ~= "Part" or p5.Shape ~= Enum.PartType.Block then
        return false;
    end;

    for _, child in ipairs(p5:GetChildren()) do
        if child:IsA("DataModelMesh") then
            return false;
        end;
    end;

    return true;
end;

function u1.ofBlock(p6, p7, p8) -- Line: 80
    return {
        part = p6,
        rest = p7,
        halfExt = p8 / 2,
        size = (p8.X * p8.Y * p8.Z) ^ 0.3333333333333333,
        reach = math.max(p8.X, p8.Y, p8.Z),
        blockSize = p8
    };
end;

function u1.ofShard(p9, p10, p11) -- Line: 86
    local size = p11.size;

    return {
        part = p9,
        rest = p10,
        halfExt = size / 2,
        size = (size.X * size.Y * size.Z) ^ 0.3333333333333333,
        reach = math.max(size.X, size.Y, size.Z),
        shard = p11.template,
        standOffset = p11.standOffset,
        box = p11.box,
        siteIndex = p11.siteIndex
    };
end;

function u1.touchesSide(p12, p13, p14) -- Line: 98
    -- upvalues: Sites (copy)
    local v15 = p12:VectorToWorldSpace((Vector3.new(p13.X, 0, 0)));
    local v16 = p12:VectorToWorldSpace((Vector3.new(0, p13.Y, 0)));
    local v17 = p12:VectorToWorldSpace((Vector3.new(0, 0, p13.Z)));
    local v18, v19 = Sites.faceAxes(p14.face.axis);

    for _, v in ipairs({ v18, v19 }) do
        local v20 = math.abs(v15[v]) + math.abs(v16[v]) + math.abs(v17[v]);

        if math.abs(p12.Position[v]) + v20 > p14.size[v] / 2 - 0.05 then
            return true;
        end;
    end;

    return false;
end;

function u1.ofSet(p21, p22, p23, p24, p25, p26) -- Line: 112
    -- upvalues: u1 (copy)
    local v27 = p24.strike and {
        origin = p23:PointToWorldSpace(p24.strike.origin),
        normal = p23:VectorToWorldSpace(p24.strike.normal),
        reach = p24.strike.reach,
        crust = p24.strike.crust
    } or nil;
    local v28 = p25 or table.create(#p24);

    for _, v in ipairs(p24) do
        local v29 = u1.ofShard(p22, p23 * v.box, v);
        v29.siblings = v28;
        v29.cut = p26;

        if v.fixed then
            v29.fixed = true;
        else
            v29.strike = v27;
            v29.sites = p24.sites;

            if p26 and u1.touchesSide(v.box, v29.halfExt, p26) then
                v29.atEdge = true;
            end;
        end;

        table.insert(p21, v29);
        table.insert(v28, #p21);
    end;

    return v28;
end;

local function addShards(p30, p31, p32) -- Line: 143
    -- upvalues: u1 (copy)
    local v33;

    if p32 then
        v33 = p32(p31) or nil;
    else
        v33 = nil;
    end;

    if not v33 or #v33 < 2 then
        return false;
    end;

    u1.ofSet(p30, p31, p31.CFrame, v33);

    return true;
end;

local function add(p34, p35, p36, p37, p38) -- Line: 152
    -- upvalues: u1 (copy), Dice (copy), Sites (copy)
    local v39;

    if p36 == "Blocks" then
        v39 = u1.isPlainBlock(p35);
    else
        v39 = false;
    end;

    local v40;

    if p36 == "Shards" then
        v40 = true;
    elseif p36 == "Blocks" then
        v40 = not v39;
    else
        v40 = false;
    end;

    if v40 then
        local v41;

        if p38 then
            v41 = p38(p35) or nil;
        else
            v41 = nil;
        end;

        local v42;

        if v41 and #v41 >= 2 then
            u1.ofSet(p34, p35, p35.CFrame, v41);
            v42 = true;
        else
            v42 = false;
        end;

        if v42 then
            return;
        end;
    end;

    if not v39 then
        local Size = p35.Size;
        local v43 = {
            part = p35,
            rest = p35.CFrame,
            halfExt = Size / 2,
            size = (Size.X * Size.Y * Size.Z) ^ 0.3333333333333333,
            reach = math.max(Size.X, Size.Y, Size.Z)
        };
        table.insert(p34, v43);

        return;
    end;

    local v44 = Dice.cut(p35.Size, Sites.count(p35.Size, p37), Sites.sequence(#p34 * 7919 + 13));

    if #v44 ~= 1 then
        local table_create_ret = table.create(#v44);

        for _, v in ipairs(v44) do
            local v45 = p35.CFrame * CFrame.new(v.offset.X, v.offset.Y, v.offset.Z);
            local size = v.size;
            local v46 = {
                part = p35,
                rest = v45,
                halfExt = size / 2,
                size = (size.X * size.Y * size.Z) ^ 0.3333333333333333,
                reach = math.max(size.X, size.Y, size.Z),
                blockSize = v.size,
                siblings = table_create_ret
            };
            table.insert(p34, v46);
            table.insert(table_create_ret, #p34);
        end;

        return;
    end;

    local Size = p35.Size;
    local v47 = {
        part = p35,
        rest = p35.CFrame,
        halfExt = Size / 2,
        size = (Size.X * Size.Y * Size.Z) ^ 0.3333333333333333,
        reach = math.max(Size.X, Size.Y, Size.Z)
    };
    table.insert(p34, v47);
end;

local function visit(p48, p49) -- Line: 178
    -- upvalues: visit (copy)
    for _, child in ipairs(p48:GetChildren()) do
        if not child:GetAttribute("Transformed") then
            if child:IsA("BasePart") and not child:IsA("Terrain") then
                table.insert(p49, child);
            end;

            visit(child, p49);
        end;
    end;
end;

function u1.parts(p50) -- Line: 189
    -- upvalues: visit (copy)
    local v51 = {};

    if p50:IsA("BasePart") then
        table.insert(v51, p50);
    end;

    visit(p50, v51);

    return v51;
end;

function u1.carry(p52, p53, p54, p55) -- Line: 201
    local v56 = {};

    for _, v in ipairs(p52) do
        if v.strike then
            v56[v.strike] = true;
        end;
    end;

    if p55 then
        for _, v in ipairs(p52) do
            v.rest = p54 * p53:ToObjectSpace(v.rest);
        end;

        for i in pairs(v56) do
            i.origin = p54:PointToWorldSpace(p53:PointToObjectSpace(i.origin));
            i.normal = p54:VectorToWorldSpace(p53:VectorToObjectSpace(i.normal));
        end;

        return;
    end;

    local v57 = p54.Position - p53.Position;

    for _, v in ipairs(p52) do
        v.rest = v.rest + v57;
    end;

    for i in pairs(v56) do
        i.origin = i.origin + v57;
    end;
end;

function u1.collect(p58, p59, p60, p61, p62) -- Line: 230
    -- upvalues: u1 (copy), add (copy)
    local v63 = {};

    for _, v in ipairs(u1.parts(p58)) do
        if not (p62 and p62(v)) then
            add(v63, v, p59, p60 or 50, p61);
        end;
    end;

    return v63;
end;

return u1;