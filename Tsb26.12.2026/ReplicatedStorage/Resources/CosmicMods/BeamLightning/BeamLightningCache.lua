-- ModuleScript: BeamLightningCache
-- Path: ReplicatedStorage/Resources/CosmicMods/BeamLightning/BeamLightningCache

-- Decompiled with Potassium's decompiler.

local v1 = {};
local Beam = Instance.new("Beam");
Beam.LightInfluence = 0;
Beam.TextureMode = Enum.TextureMode.Stretch;
local Attachment = Instance.new("Attachment");

function v1.GetBeam(p2) -- Line: 11
    -- upvalues: Beam (copy)
    local v3 = Beam:Clone();
    v3.Parent = p2;

    return v3;
end;

function v1.ReturnBeam(p4) -- Line: 17
    if p4 then
        p4:Destroy();
    end;
end;

function v1.GetAttachment(p5) -- Line: 23
    -- upvalues: Attachment (copy)
    local v6 = Attachment:Clone();
    v6.Parent = p5;

    return v6;
end;

function v1.ReturnAttachment(p7) -- Line: 29
    if p7 then
        p7:Destroy();
    end;
end;

function v1.Clear() -- Line: 36
end;

return v1;