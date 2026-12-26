-- ModuleScript: PartCache
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/PartCache

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
u1.named = {};
local CFrame_new_ret = CFrame.new(-49914.388, -68206.557, -30686.899);
local Part = script:WaitForChild("Part");
local Parts = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Caches")).Parts;

function u1.new(p2: number) -- Line: 11
    -- upvalues: u1 (copy)
    local cache = u1.cache;

    if cache then
        return cache;
    end;

    local u3 = game:GetService("RunService"):IsStudio() and 1 or p2;
    local u4 = setmetatable({}, u1);
    u4.Pool = {};
    u4.Active = {};
    u1.cache = u4;
    task.spawn(function() -- Line: 20
        -- upvalues: u3 (ref), u4 (copy)
        for i = 1, u3 do
            local v5 = u4:_createPart();
            table.insert(u4.Pool, v5);
            local v6;

            if i % 25 == 0 then
                task.wait();
                v6 = i;
            else
                v6 = i;
            end;
        end;
    end);

    return u4;
end;

function u1.newIsolated(u7: number, p8: userdata, p9: string?) -- Line: 31
    -- upvalues: u1 (copy)
    if game:GetService("RunService"):IsStudio() then
        u7 = math.min(u7, 1);
    end;

    local u10 = setmetatable({}, u1);
    u10.Pool = {};
    u10.Active = {};
    u10.Parent = p8;

    if p9 then
        u1.named[p9] = u10;
    end;

    task.spawn(function() -- Line: 41
        -- upvalues: u7 (ref), u10 (copy)
        for i = 1, u7 do
            local v11 = u10:_createPart();
            table.insert(u10.Pool, v11);
            local v12;

            if i % 25 == 0 then
                task.wait();
                v12 = i;
            else
                v12 = i;
            end;
        end;
    end);

    return u10;
end;

function u1._createPart(p13) -- Line: 52
    -- upvalues: Part (copy), CFrame_new_ret (copy), Parts (copy)
    local v14 = Part:Clone();
    v14.Anchored = true;
    v14.CFrame = CFrame_new_ret;
    v14.Parent = p13.Parent or Parts;

    return v14;
end;

function u1.GetPart(p15) -- Line: 60
    local Pool = p15.Pool;
    local v16;

    repeat
        v16 = table.remove(Pool);
    until v16 == nil or v16.Parent ~= nil;

    if v16 == nil then
        v16 = p15:_createPart();
    end;

    p15.Active[v16] = true;

    return v16;
end;

function u1.ReturnPart(p17: table, p18: userdata) -- Line: 76
    -- upvalues: CFrame_new_ret (copy)
    local Active = p17.Active;

    if not Active[p18] then
        return;
    end;

    Active[p18] = nil;
    p18.Anchored = true;
    p18.CFrame = CFrame_new_ret;
    local Pool = p17.Pool;
    Pool[#Pool + 1] = p18;
end;

function u1.ReturnParts(p19: table, p20: table) -- Line: 87
    -- upvalues: CFrame_new_ret (copy)
    local Active = p19.Active;
    local Pool = p19.Pool;
    local v21 = {};
    local v22 = {};

    for _, v in p20 do
        if Active[v] then
            Active[v] = nil;

            if not v.Anchored then
                v.Anchored = true;
            end;

            v21[#v21 + 1] = v;
            v22[#v22 + 1] = CFrame_new_ret;
            Pool[#Pool + 1] = v;
        end;
    end;

    if #v21 > 0 then
        workspace:BulkMoveTo(v21, v22, Enum.BulkMoveMode.FireCFrameChanged);
    end;
end;

function u1.Clear(p23) -- Line: 104
    for _, v in p23.Pool do
        v:Destroy();
    end;

    p23.Pool = {};

    for i in p23.Active do
        i:Destroy();
    end;

    p23.Active = {};
end;

function u1._Dump(p24: string?) -- Line: 115
    -- upvalues: u1 (copy)
    local v25;

    if p24 then
        v25 = u1.named[p24];
    else
        v25 = u1.cache;
    end;

    if not v25 then
        if not p24 then
            print("PartCache | no cache initialized");
        end;

        return 0, 0;
    end;

    local v26 = 0;

    for _ in v25.Active do
        v26 = v26 + 1;
    end;

    return #v25.Pool, v26;
end;

return u1;