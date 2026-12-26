-- ModuleScript: VFXPool
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/VFXPool

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};
local u3 = {};
local CFrame_new_ret = CFrame.new(-49914.387, -68206.555, -30686.898);

local function Release(p4: userdata) -- Line: 8
    -- upvalues: u3 (copy), u2 (copy), CFrame_new_ret (copy)
    local v5 = u3[p4];

    if not v5 then
        if p4.Parent then
            p4:Destroy();
        end;

        return;
    end;

    local v6 = u2[v5];

    if not v6 then
        v6 = {};
        u2[v5] = v6;
    end;

    if table.find(v6, p4) then
        return;
    end;

    if p4:IsA("Model") then
        p4:PivotTo(CFrame_new_ret);
    elseif p4:IsA("BasePart") then
        p4.CFrame = CFrame_new_ret;
    elseif p4:IsA("Attachment") then
        p4:SetAttribute("ExemptAtt", true);

        if p4.Parent ~= workspace.Terrain then
            p4.Parent = workspace.Terrain;
        end;

        p4.WorldCFrame = CFrame_new_ret;
    end;

    table.insert(v6, p4);
end;

function v1.Get(u7: userdata) -- Line: 42
    -- upvalues: u2 (copy), u3 (copy)
    local v8 = u2[u7];

    if v8 then
        local v9 = #v8;

        if v9 > 0 then
            local v10 = v8[v9];
            v8[v9] = nil;

            return v10;
        end;
    end;

    local u11 = u7:Clone();
    u3[u11] = u7;
    u11.Destroying:Once(function() -- Line: 55
        -- upvalues: u3 (ref), u11 (copy), u2 (ref), u7 (copy)
        u3[u11] = nil;
        local v12 = u2[u7];
        local v13 = v12 and table.find(v12, u11);

        if v13 then
            table.remove(v12, v13);
        end;
    end);

    return u11;
end;

function v1.Return(p14: userdata, p15: number?) -- Line: 68
    -- upvalues: Release (copy)
    if p15 and p15 > 0 then
        task.delay(p15, Release, p14);

        return;
    end;

    Release(p14);
end;

return v1;