-- ModuleScript: Attributes
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Attributes

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local u3 = {};

function v1.Watch(p4) -- Line: 7
    -- upvalues: u3 (copy)
    u3[p4] = (u3[p4] or 0) + 1;
end;

function v1.Unwatch(p5) -- Line: 11
    -- upvalues: u3 (copy), u2 (copy)
    local v6 = (u3[p5] or 1) - 1;

    if v6 > 0 then
        u3[p5] = v6;

        return;
    end;

    u3[p5] = nil;
    u2[p5] = nil;
end;

function v1.Changed(p7) -- Line: 21
    -- upvalues: u2 (copy)
    u2[p7] = nil;
end;

function v1.Get(p8, p9) -- Line: 26
    -- upvalues: u2 (copy), u3 (copy)
    local v10 = u2[p8];

    if v10 then
        return v10[p9];
    end;

    if not u3[p8] then
        return p8:GetAttribute(p9);
    end;

    local Attributes = p8:GetAttributes();
    u2[p8] = Attributes;

    return Attributes[p9];
end;

function v1.Snapshot(p11) -- Line: 39
    -- upvalues: u2 (copy), u3 (copy)
    local v12 = u2[p11];

    if v12 then
        return v12;
    end;

    if not u3[p11] then
        return nil;
    end;

    local Attributes = p11:GetAttributes();
    u2[p11] = Attributes;

    return Attributes;
end;

function v1.Set(p13, p14, p15) -- Line: 52
    -- upvalues: u2 (copy)
    p13:SetAttribute(p14, p15);
    local v16 = u2[p13];

    if v16 then
        local table_clone_ret = table.clone(v16);
        table_clone_ret[p14] = p13:GetAttribute(p14);
        u2[p13] = table_clone_ret;
    end;
end;

return v1;