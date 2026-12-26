-- ModuleScript: BeamLightningCache
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/BeamLightning/BeamLightningCache

-- Decompiled with Potassium's decompiler.

game:GetService("TweenService");
local Beams = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Helpers"):WaitForChild("Caches")).Beams;
local v1 = {};
local u2 = {};
local u3 = {};
local Beam = Instance.new("Beam");
Beam.LightInfluence = 0;
Beam.TextureMode = Enum.TextureMode.Stretch;
local u4 = game:GetService("RunService"):IsStudio() and 1 or 100;
local Attachment = Instance.new("Attachment");
Attachment:SetAttribute("ExemptAtt", true);
task.spawn(function() -- Line: 22
    -- upvalues: u4 (ref), Attachment (copy), u3 (copy), Beam (copy), Beams (copy), u2 (copy)
    for i = 1, u4 do
        local v5 = Attachment:Clone();
        v5.WorldPosition = Vector3.new(50000, 50000, 50000);
        v5.Parent = workspace.Terrain;
        table.insert(u3, v5);

        if i % 20 == 0 then
            task.wait();
        end;

        local v6 = Beam:Clone();
        v6.Parent = Beams;
        table.insert(u2, v6);
        local v7;

        if i % 20 == 0 then
            task.wait();
            v7 = i;
        else
            v7 = i;
        end;
    end;
end);

function v1.GetBeam(p8) -- Line: 35
    -- upvalues: u2 (copy), Beam (copy)
    local v9;

    if #u2 > 0 then
        v9 = table.remove(u2);
    else
        v9 = Beam:Clone();
    end;

    v9.Parent = p8;

    return v9;
end;

function v1.ReturnBeam(p10) -- Line: 46
    -- upvalues: u2 (copy)
    p10.Attachment0 = nil;
    p10.Attachment1 = nil;
    table.insert(u2, p10);
end;

function v1.GetAttachment(p11) -- Line: 52
    -- upvalues: u3 (copy), Attachment (copy)
    local v12;

    if #u3 > 0 then
        v12 = table.remove(u3);
    else
        v12 = Attachment:Clone();
    end;

    v12.Parent = p11;

    return v12;
end;

function v1.ReturnAttachment(p13) -- Line: 63
    -- upvalues: u3 (copy)
    p13.WorldPosition = Vector3.new(50000, 50000, 50000);
    table.insert(u3, p13);
end;

function v1.Clear() -- Line: 68
    -- upvalues: u2 (copy), u3 (copy)
    table.clear(u2);
    table.clear(u3);
end;

return v1;