-- ModuleScript: AttachInstance
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/AttachInstance

-- Decompiled with Potassium's decompiler.

local v1 = {};
local RunService = game:GetService("RunService");
local u2 = {};
local u3 = {};
local u4 = nil;
local _ = vector.create;
local _ = CFrame.new;

local function GetUprightCFrame(p5) -- Line: 17
    local Position = p5.Position;
    local LookVector = p5.LookVector;
    local vector_create_ret = vector.create(LookVector.X, 0, LookVector.Z);

    if vector.magnitude(vector_create_ret) <= 0.001 then
        local UpVector = p5.UpVector;
        vector_create_ret = vector.create(UpVector.X, 0, UpVector.Z) * (LookVector.Y < 0 and 1 or -1);
    end;

    if vector.magnitude(vector_create_ret) > 0.001 then
        return CFrame.lookAlong(Position, vector_create_ret);
    end;

    return CFrame.new(Position);
end;

local u6 = {};
local u7 = {};

local function Step() -- Line: 33
    -- upvalues: u2 (copy), GetUprightCFrame (copy), u6 (copy), u7 (copy), u3 (copy), u4 (ref)
    local v8 = 0;

    for i = #u2, 1, -1 do
        local v9 = u2[i];
        local v10;

        if v9.Dead or (v9.Follower.Parent == nil or v9.Target.Parent == nil) then
            v9.Dead = true;

            if u3[v9.Follower] == v9 then
                u3[v9.Follower] = nil;
            end;

            u2[i] = u2[#u2];
            u2[#u2] = nil;
            v10 = i;
        else
            local v11 = not v9.Upright and v9.Target:GetPivot() * v9.Offset or GetUprightCFrame(v9.Target:GetPivot() * v9.Offset);

            if v9.IsPart then
                v8 = v8 + 1;
                u6[v8] = v9.Follower;
                u7[v8] = v11;
                v10 = i;
            else
                v9.Follower:PivotTo(v11);
                v10 = i;
            end;
        end;
    end;

    workspace:BulkMoveTo(u6, u7, Enum.BulkMoveMode.FireCFrameChanged);
    table.clear(u6);
    table.clear(u7);

    if #u2 == 0 and u4 then
        u4:Disconnect();
        u4 = nil;
    end;
end;

function v1.Attach(u12: userdata, p13: userdata, p14, p15: boolean) -- Line: 66
    -- upvalues: u3 (copy), u2 (copy), u4 (ref), RunService (copy), Step (copy)
    local v16 = u3[u12];

    if v16 then
        v16.Dead = true;
    end;

    local u17 = {
        Follower = u12,
        Target = p13,
        Offset = p14 or p13:GetPivot():ToObjectSpace(u12:GetPivot()),
        IsPart = u12:IsA("BasePart"),
        Upright = p15
    };
    u3[u12] = u17;
    table.insert(u2, u17);

    if u4 == nil then
        u4 = RunService.PreRender:Connect(Step);
        Step();
    end;

    return {
        Disconnect = function() -- Line: 83, Name: Disconnect
            -- upvalues: u17 (copy), u3 (ref), u12 (copy)
            u17.Dead = true;

            if u3[u12] == u17 then
                u3[u12] = nil;
            end;
        end
    };
end;

function v1.Unattach(p18: userdata) -- Line: 89
    -- upvalues: u3 (copy)
    local v19 = u3[p18];

    if v19 then
        v19.Dead = true;
        u3[p18] = nil;
    end;
end;

function v1._Dump() -- Line: 96
    -- upvalues: u2 (copy)
    return #u2;
end;

return table.freeze(v1);