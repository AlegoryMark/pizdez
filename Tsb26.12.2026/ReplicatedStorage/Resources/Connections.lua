-- ModuleScript: Connections
-- Path: ReplicatedStorage/Resources/Connections

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};
local u3 = {};

function u1.Connect(p4, p5, p6, p7) -- Line: 23
    -- upvalues: u2 (copy), u3 (copy)
    assert(p5 ~= nil, "ConnectionsManager: Key cannot be nil");
    local v8 = typeof(p6) == "RBXScriptSignal";
    assert(v8, "ConnectionsManager: Expected RBXScriptSignal");
    local v9 = type(p7) == "function";
    assert(v9, "ConnectionsManager: Callback must be a function");

    if not u2[p5] then
        u2[p5] = {};
    end;

    local v10 = p6:Connect(p7);
    u2[p5][v10] = true;
    u3[v10] = p5;

    return v10;
end;

function u1.Once(p11, u12, p13, u14) -- Line: 40
    -- upvalues: u3 (copy), u1 (copy), u2 (copy)
    assert(u12 ~= nil, "ConnectionsManager: Key cannot be nil");

    local function u15(...) -- Line: 44
        -- upvalues: u3 (ref), u15 (ref), u1 (ref), u14 (copy)
        if u3[u15] then
            u1:DisconnectConnection(u15);
        end;

        u14(...);
    end;

    if not u2[u12] then
        u2[u12] = {};
    end;

    local u16 = nil;
    u16 = p13:Once(function(...) -- Line: 56
        -- upvalues: u3 (ref), u16 (ref), u2 (ref), u12 (copy), u14 (copy)
        if u3[u16] then
            u2[u12][u16] = nil;
            u3[u16] = nil;

            if next(u2[u12]) == nil then
                u2[u12] = nil;
            end;
        end;

        u14(...);
    end);
    u2[u12][u16] = true;
    u3[u16] = u12;

    return u16;
end;

function u1.Add(p17, p18, p19) -- Line: 71
    -- upvalues: u2 (copy), u3 (copy)
    assert(p18 ~= nil, "ConnectionsManager: Key cannot be nil");
    local v20 = typeof(p19) == "RBXScriptConnection";
    assert(v20, "ConnectionsManager: Expected RBXScriptConnection");

    if not u2[p18] then
        u2[p18] = {};
    end;

    if u3[p19] then
        local v21 = u3[p19];

        if u2[v21] then
            u2[v21][p19] = nil;

            if next(u2[v21]) == nil then
                u2[v21] = nil;
            end;
        end;
    end;

    u2[p18][p19] = true;
    u3[p19] = p18;
end;

function u1.DisconnectKey(p22, p23) -- Line: 91
    -- upvalues: u2 (copy), u3 (copy)
    local v24 = u2[p23];

    if v24 then
        for i in pairs(v24) do
            if i.Connected then
                i:Disconnect();
            end;

            u3[i] = nil;
        end;

        u2[p23] = nil;
    end;
end;

function u1.DisconnectConnection(p25, p26) -- Line: 104
    -- upvalues: u3 (copy), u2 (copy)
    if typeof(p26) ~= "RBXScriptConnection" then
        return;
    end;

    if p26.Connected then
        p26:Disconnect();
    end;

    local v27 = u3[p26];

    if v27 and u2[v27] then
        u2[v27][p26] = nil;
        u3[p26] = nil;

        if next(u2[v27]) == nil then
            u2[v27] = nil;
        end;
    end;
end;

function u1.DisconnectAll(p28) -- Line: 122
    -- upvalues: u2 (copy), u3 (copy)
    for i, v in pairs(u2) do
        for i2 in pairs(v) do
            if i2.Connected then
                i2:Disconnect();
            end;

            u3[i2] = nil;
        end;

        u2[i] = nil;
    end;
end;

function u1.Count(p29, p30) -- Line: 134
    -- upvalues: u2 (copy)
    local v31 = 0;

    if u2[p30] then
        for _ in pairs(u2[p30]) do
            v31 = v31 + 1;
        end;
    end;

    return v31;
end;

return u1;