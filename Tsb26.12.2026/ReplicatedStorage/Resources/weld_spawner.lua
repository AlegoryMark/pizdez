-- ModuleScript: weld_spawner
-- Path: ReplicatedStorage/Resources/weld_spawner

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};

function u1.createWeld(p3: userdata, p4: userdata, p5: string?, p6: number?) -- Line: 16
    -- upvalues: u2 (copy), u1 (copy)
    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = p3;
    WeldConstraint.Part1 = p4;
    WeldConstraint.Name = p5 or "VFXWeld";
    WeldConstraint.Parent = p3;
    table.insert(u2, WeldConstraint);

    if p6 and p6 > 0 then
        task.delay(p6, function() -- Line: 27
            -- upvalues: u1 (ref), WeldConstraint (copy)
            u1.destroyWeld(WeldConstraint);
        end);
    end;

    return WeldConstraint;
end;

function u1.createAdvancedWeld(p7: userdata, p8: userdata, p9, p10: string?, p11: number?) -- Line: 45
    -- upvalues: u2 (copy), u1 (copy)
    if p9 then
        p8.CFrame = p7.CFrame * p9;
    end;

    local WeldConstraint = Instance.new("WeldConstraint");
    WeldConstraint.Part0 = p7;
    WeldConstraint.Part1 = p8;
    WeldConstraint.Name = p10 or "AdvancedVFXWeld";
    WeldConstraint.Parent = p7;
    table.insert(u2, WeldConstraint);

    if p11 and p11 > 0 then
        task.delay(p11, function() -- Line: 69
            -- upvalues: u1 (ref), WeldConstraint (copy)
            u1.destroyWeld(WeldConstraint);
        end);
    end;

    return WeldConstraint;
end;

function u1.destroyWeld(p12: userdata) -- Line: 79
    -- upvalues: u2 (copy)
    local table_find_ret = table.find(u2, p12);

    if table_find_ret then
        table.remove(u2, table_find_ret);
    end;

    if p12 and (p12:IsA("WeldConstraint") and p12.Parent) then
        p12:Destroy();
    end;
end;

function u1.destroyAllVFXWelds() -- Line: 90
    -- upvalues: u2 (copy), u1 (copy)
    for i = #u2, 1, -1 do
        local v13 = u2[i];
        local v14;

        if v13 and (v13:IsA("WeldConstraint") and v13.Parent) then
            u1.destroyWeld(v13);
            v14 = i;
        else
            v14 = i;
        end;
    end;

    table.clear(u2);
end;

return u1;