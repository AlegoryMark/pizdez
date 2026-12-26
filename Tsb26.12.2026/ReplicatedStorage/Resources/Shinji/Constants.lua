-- ModuleScript: Constants
-- Path: ReplicatedStorage/Resources/Shinji/Constants

-- Decompiled with Potassium's decompiler.

local u1 = {
    MAX_M1_BACKDATE = 0.11,
    MAX_FD_BACKDATE = 0.11,
    MAX_M1_GATE_WINDOW = 0.25,
    M1_HITBOX = {
        Offset = CFrame.new(0, 1, -3.5),
        Default = {
            Size = Vector3.new(8.25, 10.5, 8.25),
            Shift = Vector3.new(0, 0, 0)
        },
        [5] = {
            Size = Vector3.new(8.25, 14, 8.25),
            Shift = Vector3.new(0, -1, 0)
        },
        [6] = {
            Size = Vector3.new(8.25, 10.75, 8.75),
            Shift = Vector3.new(0, -5, 0)
        }
    }
};

function u1.GetM1Hitbox(p2: string, p3: number) -- Line: 20
    -- upvalues: u1 (copy)
    local v4 = u1.M1_HITBOX[p3] or u1.M1_HITBOX.Default;

    return v4.Size, v4.Shift, u1.M1_HITBOX.Offset;
end;

return table.freeze(u1);