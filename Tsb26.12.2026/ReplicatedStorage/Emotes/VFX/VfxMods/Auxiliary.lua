-- ModuleScript: Auxiliary
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Auxiliary

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
game:GetService("ReplicatedStorage");
local u1 = {
    Trove = require(script.Trove),
    RaycastParams = {
        Map = function() -- Line: 17, Name: Map
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map };

            return RaycastParams_new_ret;
        end,

        Breakables = function() -- Line: 25, Name: Breakables
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map.FixedMap };

            return RaycastParams_new_ret;
        end,

        Characters = function() -- Line: 33, Name: Characters
            -- upvalues: CollectionService (copy)
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { CollectionService:GetTagged("Character") };

            return RaycastParams_new_ret;
        end
    },
    OverlapParams = {
        Map = function() -- Line: 43, Name: Map
            local OverlapParams_new_ret = OverlapParams.new();
            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Map.FixedMap };

            return OverlapParams_new_ret;
        end,

        Characters = function() -- Line: 51, Name: Characters
            -- upvalues: CollectionService (copy)
            local OverlapParams_new_ret = OverlapParams.new();
            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            OverlapParams_new_ret.FilterDescendantsInstances = { CollectionService:GetTagged("Character") };

            return OverlapParams_new_ret;
        end,

        DestructionParts = function() -- Line: 59, Name: DestructionParts
            local OverlapParams_new_ret = OverlapParams.new();
            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Map.Breakables, workspace.Debris };

            return OverlapParams_new_ret;
        end,

        ReVoxParams = function() -- Line: 67, Name: ReVoxParams
            local OverlapParams_new_ret = OverlapParams.new();
            OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Debris };

            return OverlapParams_new_ret;
        end
    }
};

function u1.RequestRaycastParams(p2) -- Line: 76
    -- upvalues: u1 (copy)
    assert(u1.RaycastParams[p2], "Requested raycast params does not exist - " .. p2);

    return u1.RaycastParams[p2] ~= nil and u1.RaycastParams[p2]() or nil;
end;

function u1.RequestOverlapParams(p3) -- Line: 81
    -- upvalues: u1 (copy)
    assert(u1.OverlapParams[p3], "Requested raycast params does not exist - " .. p3);

    return u1.OverlapParams[p3] ~= nil and u1.OverlapParams[p3]() or nil;
end;

function u1.FlipArray(p4) -- Line: 88
    local v5 = {};

    for i, v in next, p4 do
        v5[v] = i;
    end;

    return v5;
end;

function u1.CombineArrays(p6) -- Line: 97
    local u7 = {};

    local function Convert(p8) -- Line: 100
        -- upvalues: u7 (copy)
        for i, v in next, p8 do
            u7[i] = v;
        end;
    end;

    for _, v in next, p6 do
        for i, v2 in next, v do
            u7[i] = v2;
        end;
    end;

    return u7;
end;

function u1.SetCollisionGroup(p9, p10) -- Line: 113
    if p9:IsA("BasePart") then
        p9.CollisionGroup = p10;
    end;

    for _, v in next, p9:GetDescendants() do
        if v:IsA("BasePart") then
            v.CollisionGroup = p10;
        end;
    end;
end;

u1.DestructionSettings = {
    DebriLifetime = 5,
    PartResetTime = 15,
    MinimumVoxelSize = 2
};

function u1.ObjectMoving(p11) -- Line: 133
    return p11.AssemblyLinearVelocity.Magnitude > 0;
end;

function u1.isTableEmpty(p12) -- Line: 137
    if type(p12) ~= "table" then
        error("Input is not a table");
    end;

    local v13, v14, v15;
    v13, v14, v15 = pairs(p12);
    local v16, v17, v18;

    if type(v13) == "function" then
        v16, v17 = v13(v14, v18);
    else
        v16, v17 = next(v13, v18);
    end;

    v18 = v16;

    return false;
end;

return u1;