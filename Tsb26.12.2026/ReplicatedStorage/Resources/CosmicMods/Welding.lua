-- ModuleScript: Welding
-- Path: ReplicatedStorage/Resources/CosmicMods/Welding

-- Decompiled with Potassium's decompiler.

local Debris = game:GetService("Debris");
local v1 = {};
local u2 = { "Weld", "WeldConstraint", "Motor6D" };

local function CreateWeld(p3, p4, p5, p6, p7, p8) -- Line: 10
    -- upvalues: u2 (copy), Debris (copy)
    if table.find(u2, p3) == nil then
        error("WELD TYPE", p3, "IS NOT FOUND");
    end;

    local Instance_new_ret = Instance.new(p3);
    Instance_new_ret.Parent = p4;
    Instance_new_ret.Part0 = p4;
    Instance_new_ret.Part1 = p5;
    Instance_new_ret.Name = p7;

    if p3 ~= "WeldConstraint" and p6 ~= nil then
        Instance_new_ret.C0 = p6;
    end;

    if p8 ~= nil then
        Debris:AddItem(Instance_new_ret, p8);
    end;

    return Instance_new_ret;
end;

function v1.NormalWeld(p9: userdata, p10: userdata, p11, p12: string, p13: number) -- Line: 30
    -- upvalues: CreateWeld (copy)
    return CreateWeld("Weld", p9, p10, p11, p12, p13);
end;

function v1.WeldConstraint(p14: userdata, p15: userdata, p16: string, p17: number) -- Line: 35
    -- upvalues: CreateWeld (copy)
    return CreateWeld("WeldConstraint", p14, p15, nil, p16, p17);
end;

function v1.Motor6D(p18: userdata, p19: userdata, p20, p21: string, p22: number) -- Line: 40
    -- upvalues: CreateWeld (copy)
    return CreateWeld("Motor6D", p18, p19, p20, p21, p22);
end;

return v1;