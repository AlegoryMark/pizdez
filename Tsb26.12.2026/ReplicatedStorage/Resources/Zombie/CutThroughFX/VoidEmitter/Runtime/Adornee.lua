-- ModuleScript: Adornee
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Adornee

-- Decompiled with Potassium's decompiler.

local Attributes = require(script.Parent.Attributes);
local u1 = {
    Name = "Adornee"
};

local function playable(p2) -- Line: 8
    local v3;

    if p2 == nil or (p2 == game or p2.Parent == game) then
        v3 = false;
    else
        v3 = not p2:IsA("Terrain");
    end;

    return v3;
end;

function u1.Of(p4) -- Line: 12
    -- upvalues: Attributes (copy)
    if Attributes.Get(p4, "Adornee") ~= true then
        return nil;
    end;

    local Adornee = p4:FindFirstChild("Adornee");

    if not (Adornee and Adornee:IsA("ObjectValue")) then
        return nil;
    end;

    local Value = Adornee.Value;
    local v5;

    if Value == nil or (Value == game or Value.Parent == game) then
        v5 = false;
    else
        v5 = not Value:IsA("Terrain");
    end;

    if v5 then
        return Value;
    end;

    return nil;
end;

function u1.Holder(p6) -- Line: 27
    local Parent = p6.Parent;

    while Parent and Parent:IsA("Folder") do
        Parent = Parent.Parent;
    end;

    return Parent;
end;

function u1.Pointer(p7) -- Line: 35
    local v8 = p7:FindFirstChildOfClass("ObjectValue");

    if v8 == nil or v8.Name ~= "Adornee" then
        return v8;
    end;

    for _, child in p7:GetChildren() do
        if child:IsA("ObjectValue") and child.Name ~= "Adornee" then
            return child;
        end;
    end;

    return nil;
end;

function u1.Target(p9) -- Line: 48
    -- upvalues: u1 (copy)
    local v10 = u1.Of(p9);

    if v10 then
        return v10;
    end;

    local v11 = u1.Pointer(p9);

    if v11 and v11.Value then
        return v11.Value;
    end;

    return u1.Holder(p9);
end;

function u1.Follows(p12) -- Line: 60
    local v13;

    if p12 == nil then
        v13 = false;
    else
        v13 = p12:IsA("BasePart") or p12:IsA("Attachment");
    end;

    return v13;
end;

function u1.Frame(p14) -- Line: 64
    if p14:IsA("Bone") then
        return p14.TransformedWorldCFrame;
    end;

    if p14:IsA("Attachment") then
        return p14.WorldCFrame;
    end;

    return p14.CFrame;
end;

return u1;