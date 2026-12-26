-- ModuleScript: PartCache
-- Path: ReplicatedStorage/Destruction/PartCache

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
local CFrame_new_ret = CFrame.new(0, 10000, 15000);
local CFrame_new_ret2 = CFrame.new(150000, 10000, 0);
local u2 = 0;

local function slot() -- Line: 9
    -- upvalues: u2 (ref), CFrame_new_ret2 (copy)
    u2 = u2 + 1;
    local v3 = u2 % 65536;

    return CFrame_new_ret2 + Vector3.new(v3 % 256 * 64, 0, v3 // 256 * 64 + 16448);
end;

function u1.new(p4, p5, p6) -- Line: 15
    -- upvalues: CFrame_new_ret (copy), u1 (copy)
    p4.CFrame = CFrame_new_ret;
    local v7 = {
        total = 0,
        parts = table.create(p6 or 32),
        template = p4,
        parent = p5
    };
    local v8 = setmetatable(v7, u1);

    if p6 and p6 > 0 then
        v8:ExpandCache(p6);
    end;

    return v8;
end;

function u1.ExpandCache(p9, p10) -- Line: 29
    -- upvalues: u2 (ref), CFrame_new_ret2 (copy)
    for i = 1, p10 do
        local v11 = p9.template:Clone();
        u2 = u2 + 1;
        local v12 = u2 % 65536;
        v11.CFrame = CFrame_new_ret2 + Vector3.new(v12 % 256 * 64, 0, v12 // 256 * 64 + 16448);
        v11.Parent = p9.parent;
        table.insert(p9.parts, v11);
        local _ = i;
    end;

    p9.total = p9.total + p10;
end;

function u1.Get(p13) -- Line: 39
    -- upvalues: u2 (ref), CFrame_new_ret2 (copy)
    local table_remove_ret = table.remove(p13.parts);

    if table_remove_ret and table_remove_ret.Parent then
        return table_remove_ret;
    end;

    local v14 = p13.template:Clone();
    u2 = u2 + 1;
    local v15 = u2 % 65536;
    v14.CFrame = CFrame_new_ret2 + Vector3.new(v15 % 256 * 64, 0, v15 // 256 * 64 + 16448);
    v14.Parent = p13.parent;
    p13.total = p13.total + 1;

    return v14;
end;

function u1.MakeAvailable(p16, p17) -- Line: 51
    table.insert(p16.parts, p17);
end;

return u1;