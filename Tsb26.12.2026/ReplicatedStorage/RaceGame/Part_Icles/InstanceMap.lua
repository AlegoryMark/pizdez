-- ModuleScript: InstanceMap
-- Path: ReplicatedStorage/RaceGame/Part_Icles/InstanceMap

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 25
    -- upvalues: u1 (copy)
    return setmetatable({
        values = {},
        watches = {}
    }, u1);
end;

function u1.get(p2, p3) -- Line: 29
    return p2.values[p3];
end;

function u1.set(u4, u5, p6) -- Line: 33
    if p6 ~= nil then
        u4.values[u5] = p6;

        if not u4.watches[u5] then
            u4.watches[u5] = u5.Destroying:Connect(function() -- Line: 45
                -- upvalues: u4 (copy), u5 (copy)
                u4:set(u5, nil);
            end);
        end;

        return;
    end;

    local v7 = u4.watches[u5];

    if v7 then
        v7:Disconnect();
    end;

    u4.values[u5] = nil;
    u4.watches[u5] = nil;
end;

function u1.clear(p8) -- Line: 51
    for _, v in pairs(p8.watches) do
        v:Disconnect();
    end;

    table.clear(p8.values);
    table.clear(p8.watches);
end;

return u1;