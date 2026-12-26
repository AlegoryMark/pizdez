-- ModuleScript: BufferManager
-- Path: ReplicatedStorage/Resources/CosmicMods/GroundCrack/BufferManager

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new(p2) -- Line: 4
    -- upvalues: u1 (copy)
    local v3 = setmetatable({
        pool = {},
        createFunc = p2
    }, u1);

    if not script:FindFirstChild("Cache") then
        local Folder = Instance.new("Folder");
        Folder.Name = "Cache";
        Folder.Parent = script;
    end;

    return v3;
end;

function u1.get(p4) -- Line: 19
    if #p4.pool > 0 then
        return table.remove(p4.pool);
    end;

    return p4.createFunc();
end;

function u1.release(p5, p6) -- Line: 27
    table.insert(p5.pool, p6);
    p6.Parent = script.Cache;
end;

return u1;