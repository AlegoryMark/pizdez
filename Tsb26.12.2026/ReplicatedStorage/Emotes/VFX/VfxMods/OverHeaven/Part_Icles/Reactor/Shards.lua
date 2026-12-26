-- ModuleScript: Shards
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor/Shards

-- Decompiled with Potassium's decompiler.

local GeometryService = game:GetService("GeometryService");
local Sites = require(script.Parent.Sites);
local Dice = require(script.Parent.Dice);
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});

function v1.cuttable(p3) -- Line: 62
    if p3:IsA("MeshPart") or p3:IsA("PartOperation") then
        return true;
    end;

    if p3:IsA("Part") or (p3:IsA("WedgePart") or p3:IsA("CornerWedgePart")) then
        return p3:FindFirstChildWhichIsA("DataModelMesh") == nil;
    end;

    return false;
end;

function v1.key(p4, p5, p6, p7, p8, p9) -- Line: 73
    local Size = p4.Size;
    local ClassName = p4.ClassName;

    if p4:IsA("MeshPart") then
        ClassName = ClassName .. p4.MeshId;
    elseif p4:IsA("Part") then
        ClassName = ClassName .. p4.Shape.Name;
    end;

    local v10 = not p7 and "even" or string.format("%d,%d,%d", math.round(p7.X / 0.5), math.round(p7.Y / 0.5), (math.round(p7.Z / 0.5)));

    if p8 then
        v10 = string.format("cracks:%s:%d", v10, (math.round(p8 / 0.5)));
    end;

    return string.format("%s|%.3f,%.3f,%.3f|%d|%d|%s", ClassName, Size.X, Size.Y, Size.Z, p5, p6, p9 and "blocks" or v10);
end;

function v1.get(p11, p12) -- Line: 94
    -- upvalues: u2 (copy)
    local v13 = u2[p11];

    if v13 and v13.key == p12 then
        return v13.shards;
    end;

    return nil;
end;

local function fragment(u14, u15) -- Line: 104
    -- upvalues: GeometryService (copy)
    local success, result = pcall(function() -- Line: 105
        -- upvalues: GeometryService (ref), u14 (copy), u15 (copy)
        return GeometryService:FragmentAsync(u14, u15);
    end);

    if success and type(result) == "table" then
        return result;
    end;

    local success2, result2 = pcall(function() -- Line: 111
        -- upvalues: GeometryService (ref), u14 (copy)
        return GeometryService:UnionAsync(u14, {});
    end);
    local u16;

    if success2 and type(result2) == "table" then
        u16 = result2[1] or nil;
    else
        u16 = nil;
    end;

    if not u16 then
        return nil;
    end;

    local success3, result3 = pcall(function() -- Line: 118
        -- upvalues: GeometryService (ref), u16 (copy), u15 (copy)
        return GeometryService:FragmentAsync(u16, u15);
    end);
    u16:Destroy();

    if success3 and type(result3) == "table" then
        return result3;
    end;

    return nil;
end;

local function shardOf(p17, p18, p19, p20) -- Line: 129
    local ExtentsCFrame = p17.ExtentsCFrame;

    return {
        template = p17,
        box = p18:ToObjectSpace(ExtentsCFrame),
        size = p17.ExtentsSize,
        standOffset = ExtentsCFrame:ToObjectSpace(p17.CFrame),
        fixed = p19,
        siteIndex = p20
    };
end;

local function cut(p21) -- Line: 142
    -- upvalues: Sites (copy), Dice (copy), fragment (copy), shardOf (copy)
    local part = p21.part;

    if not (part.Parent or p21.loose) then
        return false;
    end;

    local CFrame = part.CFrame;
    local v22 = Sites.sequence(p21.seed);
    local v23 = nil;
    local v24 = nil;
    local v25;

    if p21.grid then
        v25 = Dice.centres(part.Size, p21.count);
    elseif p21.reach then
        v25, v23, v24 = Sites.cracks(part.Size, p21.count, p21.hit, p21.reach, v22, p21.face, p21.loose == true);
    elseif p21.hit then
        v25 = Sites.aroundHit(part.Size, p21.count, p21.hit, v22);
    else
        v25 = Sites.even(part.Size, p21.count, v22);
    end;

    local table_create_ret = table.create(#v25);

    for i, v in ipairs(v25) do
        table_create_ret[i] = CFrame:PointToWorldSpace(v);
    end;

    local v26 = nil;
    local v27 = nil;

    if v24 then
        local v28 = fragment(part, { CFrame:PointToWorldSpace(v24.inCrust), CFrame:PointToWorldSpace(v24.inBase) });

        if v28 and #v28 == 2 then
            for _, v in ipairs(v28) do
                if v.Index == 1 then
                    v26 = v.Instance;
                else
                    v27 = v.Instance;
                end;
            end;
        end;

        if v26 and v27 then
            part = v26;
        else
            v27 = nil;
        end;
    end;

    local v29 = fragment(part, table_create_ret);

    if v26 then
        v26:Destroy();
    end;

    if not v29 or #v29 < 2 then
        if v27 then
            v27:Destroy();
        end;

        return false;
    end;

    local table_create_ret2 = table.create(#v29 + 1);

    for _, v in ipairs(v29) do
        local v30 = shardOf(v.Instance, CFrame, false, v.Index);
        table.insert(table_create_ret2, v30);
    end;

    if v27 then
        local v31 = shardOf(v27, CFrame, true, nil);
        table.insert(table_create_ret2, v31);
    end;

    table_create_ret2.sites = v25;
    table_create_ret2.strike = v23;

    return table_create_ret2;
end;

local function cutAgain(p32) -- Line: 212
    -- upvalues: fragment (copy), shardOf (copy)
    local template = p32.template;
    local CFrame = template.CFrame;
    local table_create_ret = table.create(#p32.points);

    for i, v in ipairs(p32.points) do
        table_create_ret[i] = CFrame:PointToWorldSpace(v);
    end;

    local v33 = fragment(template, table_create_ret);

    if not v33 or #v33 < 2 then
        return false;
    end;

    local table_create_ret2 = table.create(#v33);

    for _, v in ipairs(v33) do
        local v34 = shardOf(v.Instance, CFrame, false, v.Index);
        table.insert(table_create_ret2, v34);
    end;

    return table_create_ret2;
end;

function v1.prepare(u35, u36) -- Line: 230
    -- upvalues: cut (copy), u2 (copy)
    local u37 = #u35;

    if u37 == 0 then
        u36();

        return;
    end;

    local u38 = 0;
    local u39 = 0;

    local function work() -- Line: 238
        -- upvalues: u38 (ref), u37 (copy), u35 (copy), cut (ref), u2 (ref), u39 (ref), u36 (ref)
        while u38 < u37 do
            u38 = u38 + 1;
            local v40 = u35[u38];
            local success, result = pcall(cut, v40);
            u2[v40.part] = {
                key = v40.key,
                shards = success and result and result or false
            };
            u39 = u39 + 1;
        end;

        if u39 == u37 and u36 then
            local v41 = u36;
            u36 = nil;
            v41();
        end;
    end;

    for i = 1, math.min(4, u37) do
        task.spawn(work);
        local _ = i;
    end;
end;

function v1.recut(u42, u43) -- Line: 257
    -- upvalues: cutAgain (copy)
    local u44 = #u42;
    local table_create_ret = table.create(u44, false);

    if u44 == 0 then
        u43(table_create_ret);

        return;
    end;

    local u45 = 0;
    local u46 = 0;

    local function v49() -- Line: 266
        -- upvalues: u45 (ref), u44 (copy), cutAgain (ref), u42 (copy), table_create_ret (copy), u46 (ref), u43 (ref)
        while u45 < u44 do
            u45 = u45 + 1;
            local v47 = u45;
            local success, result = pcall(cutAgain, u42[v47]);
            table_create_ret[v47] = success and result and result or false;
            u46 = u46 + 1;
        end;

        if u46 == u44 and u43 then
            local v48 = u43;
            u43 = nil;
            v48(table_create_ret);
        end;
    end;

    for i = 1, math.min(4, u44) do
        task.spawn(v49);
        local _ = i;
    end;
end;

return v1;