-- ModuleScript: UniqueIdGenerator
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/UniqueIdGenerator

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = 0;
local u3 = game:GetService("RunService"):IsServer() and -1 or 1;

function v1.GetUniqueId() -- Line: 5
    -- upvalues: u2 (ref), u3 (copy)
    u2 = u2 + u3;

    return u2;
end;

return v1;