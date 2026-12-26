-- ModuleScript: AlignGroup
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/AlignGroup

-- Decompiled with Potassium's decompiler.

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };

return function(p1: userdata, p2, p3: boolean?) -- Line: 5
    -- upvalues: RaycastParams_new_ret (copy)
    if p2 then
        p1:PivotTo(p2);
    end;

    local v4 = {};

    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("BasePart") and descendant:GetAttribute("Ground") then
            local v5 = workspace:Raycast(descendant.Position + Vector3.new(0, 2, 0), Vector3.new(-0, -10, -0), RaycastParams_new_ret);

            if v5 or not p3 then
                if v5 then
                    descendant.CFrame = descendant.CFrame - descendant.Position + v5.Position;
                else
                    v4[descendant] = v5 ~= nil;
                end;
            else
                descendant:Destroy();
            end;
        end;
    end;

    return p1, v4;
end;