-- ModuleScript: MoveBatch
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Shared/MoveBatch

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local u3 = {};
local u4 = 0;

function v1.Push(p5: userdata, p6) -- Line: 7
    -- upvalues: u4 (ref), u2 (copy), u3 (copy)
    u4 = u4 + 1;
    u2[u4] = p5;
    u3[u4] = p6;
end;

function v1.Flush() -- Line: 13
    -- upvalues: u4 (ref), u2 (copy), u3 (copy)
    if u4 == 0 then
        return;
    end;

    workspace:BulkMoveTo(u2, u3, Enum.BulkMoveMode.FireCFrameChanged);
    table.clear(u2);
    table.clear(u3);
    u4 = 0;
end;

return v1;