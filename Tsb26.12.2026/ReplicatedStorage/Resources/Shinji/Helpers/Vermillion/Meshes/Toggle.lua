-- ModuleScript: Toggle
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Meshes/Toggle

-- Decompiled with Potassium's decompiler.

local u1 = {};
local FlattenInstances = require(script.Parent.Parent:WaitForChild("Shared"):WaitForChild("InstanceUtils")).FlattenInstances;

local function HandleDescendant(p2: userdata, p3: boolean) -- Line: 6
    if p2:IsA("Beam") then
        p2.Enabled = p3;

        return;
    end;

    if p2:IsA("Decal") then
        p2.Transparency = p3 and 0 or 1;
    end;
end;

function u1.Enable(u4: any, p5: number?) -- Line: 14
    -- upvalues: FlattenInstances (copy), u1 (copy)
    for _, v in FlattenInstances(u4) do
        if v:IsA("Beam") then
            v.Enabled = true;
        elseif v:IsA("Decal") then
            v.Transparency = 0;
        end;

        for _, descendant in v:GetDescendants() do
            if descendant:IsA("Beam") then
                descendant.Enabled = true;
            elseif descendant:IsA("Decal") then
                descendant.Transparency = 0;
            end;
        end;
    end;

    if p5 and p5 > 0 then
        task.delay(p5, function() -- Line: 22
            -- upvalues: u1 (ref), u4 (copy)
            u1.Disable(u4);
        end);
    end;
end;

function u1.Disable(p6) -- Line: 28
    -- upvalues: FlattenInstances (copy)
    for _, v in FlattenInstances(p6) do
        if v:IsA("Beam") then
            v.Enabled = false;
        elseif v:IsA("Decal") then
            v.Transparency = 1;
        end;

        for _, descendant in v:GetDescendants() do
            if descendant:IsA("Beam") then
                descendant.Enabled = false;
            elseif descendant:IsA("Decal") then
                descendant.Transparency = 1;
            end;
        end;
    end;
end;

return u1;