-- ModuleScript: Nunchucks
-- Path: ReplicatedStorage/Resources/Shinji/Assets/Particles/Shinji/Nunchucks

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Debris = ClientHooks.Debris;
local Nunchucks = ClientHooks.Assets:WaitForChild("Parts"):WaitForChild("Shinji"):WaitForChild("Nunchucks");
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local v1 = {};
local u2 = setmetatable({}, {
    __mode = "k"
});

local function SetTrails(p3, p4) -- Line: 12
    for _, v in { p3.Handle, p3.End } do
        for _, v2 in { v.U.B, v.U.D, v.U.M } do
            v2.Enabled = p4;

            if p4 then
                v2:Clear();
            end;
        end;
    end;
end;

function v1.Add(p5) -- Line: 21
    -- upvalues: Nunchucks (copy), SetTrails (copy), WorkspaceVFX (copy), u2 (copy), RunService (copy)
    local u6 = Nunchucks:Clone();
    SetTrails(u6, false);
    u6.Motor.Part0 = p5["Right Arm"];
    local Folder = Instance.new("Folder");
    Folder.Name = "NunchuckJoints";

    for _, descendant in u6:GetDescendants() do
        if descendant:IsA("Motor6D") then
            descendant.Parent = Folder;
        end;
    end;

    Folder.Parent = p5;
    u6.Parent = WorkspaceVFX;
    Folder.Destroying:Connect(function() -- Line: 35, Name: Drop
        -- upvalues: u6 (copy)
        if u6.Parent then
            u6:Destroy();
        end;
    end);
    Folder.AncestryChanged:Connect(function() -- Line: 41
        -- upvalues: Folder (copy), u6 (copy)
        if not Folder:IsDescendantOf(workspace) and u6.Parent then
            u6:Destroy();
        end;
    end);
    local u7 = {
        Model = u6,
        Joints = Folder
    };
    u2[p5] = u2[p5] or {};
    table.insert(u2[p5], u7);
    local u8 = p5["Right Arm"];
    task.spawn(function() -- Line: 52
        -- upvalues: RunService (ref), u6 (copy), u8 (copy), u7 (copy), SetTrails (ref)
        for i = 1, 30 do
            RunService.PostSimulation:Wait();

            if u6.Parent == nil then
                return;
            end;

            if (u6.Handle.Position - u8.Position).Magnitude < 10 then
                break;
            end;

            local _ = i;
        end;

        u7.Placed = true;

        if u7.Shown and u6.Parent then
            SetTrails(u6, true);
        end;
    end);

    return u7;
end;

function v1.Current(p9) -- Line: 67
    -- upvalues: u2 (copy)
    local v10 = u2[p9];

    if v10 then
        v10 = v10[#v10];
    end;

    if not (v10 and (v10.Model.Parent and (v10.Joints.Parent and v10))) then
        v10 = nil;
    end;

    return v10;
end;

function v1.Show(p11, p12) -- Line: 73
    -- upvalues: SetTrails (copy)
    local Model = p11.Model;

    if Model.Parent == nil then
        return;
    end;

    p11.Shown = true;
    Model.Handle.Transparency = 0;
    Model.End.Transparency = 0;
    Model.CHAIN.Nunchuck1.Transparency = 0;

    if p12 then
        Model.CHAIN.Chain.Transparency = 0;
        Model.CHAIN.Nunchuck2.Transparency = 0;
    end;

    if p11.Placed then
        SetTrails(Model, true);
    end;
end;

function v1.End(p13) -- Line: 89
    -- upvalues: u2 (copy), SetTrails (copy), Debris (copy)
    local v14 = u2[p13];

    if not v14 then
        return;
    end;

    u2[p13] = nil;

    for _, v in v14 do
        local Model = v.Model;
        v.Shown = nil;
        local v15;

        if Model.Parent then
            v15 = v;

            for _, v2 in {
                Model.Handle,
                Model.End,
                Model.CHAIN.Chain,
                Model.CHAIN.Nunchuck1,
                Model.CHAIN.Nunchuck2
            } do
                v2.Transparency = 1;
            end;

            SetTrails(Model, false);
        else
            v15 = v;
        end;

        Debris.AddItem(Model, 0.41);
        Debris.AddItem(v15.Joints, 0.41);
    end;
end;

return v1;