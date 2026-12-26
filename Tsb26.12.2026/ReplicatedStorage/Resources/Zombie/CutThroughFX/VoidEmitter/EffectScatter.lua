-- ModuleScript: EffectScatter
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectScatter

-- Decompiled with Potassium's decompiler.

local EffectMath = require(script.Parent.EffectMath);
local Get = require(script.Parent.Runtime.Attributes).Get;
local u1 = {
    Defaults = {
        EmitCount = 8,
        EmitDuration = 0,
        Rate = 8,
        DestroyDelay = 3,
        Volume = Vector3.new(0, 0, 0),
        Rotation = Vector3.new(0, 0, 0)
    }
};
local Defaults = u1.Defaults;

function u1.Duration(p2) -- Line: 18
    -- upvalues: EffectMath (copy), Defaults (copy)
    local v3 = EffectMath.Number(p2, "DestroyDelay", Defaults.DestroyDelay);

    return math.clamp(v3, 0.01, 600);
end;

function u1.Template(p4) -- Line: 22
    local v5 = p4:FindFirstChildOfClass("Model");

    if v5 then
        return v5;
    end;

    local v6 = p4:FindFirstChildOfClass("Part");

    if v6 then
        return v6;
    end;

    for _, child in p4:GetChildren() do
        if child:IsA("BasePart") then
            return child;
        end;
    end;

    return nil;
end;

local function vector(p7, p8) -- Line: 39
    -- upvalues: Get (copy), Defaults (copy)
    local v9 = Get(p7, p8);

    if typeof(v9) == "number" then
        return Vector3.new(v9, v9, v9);
    end;

    if typeof(v9) == "Vector3" then
        return v9;
    end;

    return Defaults[p8];
end;

local function box(p10) -- Line: 47
    -- upvalues: Get (copy), Defaults (copy), EffectMath (copy)
    local v11 = Get(p10, "Volume");

    if typeof(v11) == "number" then
        v11 = Vector3.new(v11, v11, v11);
    elseif typeof(v11) ~= "Vector3" then
        v11 = Defaults.Volume;
    end;

    local Parent = p10.Parent;

    if v11 == Vector3.new(0, 0, 0) and (Parent and Parent:IsA("BasePart")) then
        return Parent.CFrame, Parent.Size;
    end;

    return EffectMath.Frame(p10), v11;
end;

local function clean(p12) -- Line: 56
    local Descendants = p12:GetDescendants();
    table.insert(Descendants, p12);

    for _, v in Descendants do
        if v:IsA("LuaSourceContainer") then
            v:Destroy();
        elseif v:IsA("BasePart") then
            v.Anchored = true;
            v.CanCollide = false;
            v.CanTouch = false;
            v.CanQuery = false;
            v.Locked = true;
        elseif v:IsA("ParticleEmitter") or (v:IsA("Beam") or v:IsA("Trail")) then
            v.Enabled = false;
        end;
    end;

    p12.Archivable = false;
    p12.Name = "Copy";
end;

local function place(p13) -- Line: 71
    -- upvalues: Get (copy), Defaults (copy), EffectMath (copy), clean (copy)
    local source = p13.source;
    local template = p13.template;

    if not template.Parent then
        return;
    end;

    local v14 = Get(source, "Volume");

    if typeof(v14) == "number" then
        v14 = Vector3.new(v14, v14, v14);
    elseif typeof(v14) ~= "Vector3" then
        v14 = Defaults.Volume;
    end;

    local Parent = source.Parent;
    local v15;

    if v14 == Vector3.new(0, 0, 0) and (Parent and Parent:IsA("BasePart")) then
        v15 = Parent.CFrame;
        v14 = Parent.Size;
    else
        v15 = EffectMath.Frame(source);
    end;

    local v16 = Get(source, "Rotation");

    if typeof(v16) == "number" then
        v16 = Vector3.new(v16, v16, v16);
    elseif typeof(v16) ~= "Vector3" then
        v16 = Defaults.Rotation;
    end;

    local Random_new_ret = Random.new(math.floor(p13.seed * 1000000) + 29);
    local Archivable = template.Archivable;

    if not Archivable then
        template.Archivable = true;
    end;

    local v17 = template:Clone();

    if not Archivable then
        template.Archivable = false;
    end;

    if not v17 then
        return;
    end;

    clean(v17);
    local v18 = Random_new_ret:NextNumber(-v14.X / 2, v14.X / 2);
    local v19 = Random_new_ret:NextNumber(-v14.Y / 2, v14.Y / 2);
    local Vector3_new_ret = Vector3.new(v18, v19, Random_new_ret:NextNumber(-v14.Z / 2, v14.Z / 2));
    local v20 = v15 * CFrame.new(Vector3_new_ret);

    if v16 ~= Vector3.new(0, 0, 0) then
        local Rotation = EffectMath.Rotation;
        local v21 = Random_new_ret:NextNumber(-v16.X, v16.X);
        local v22 = Random_new_ret:NextNumber(-v16.Y, v16.Y);
        v20 = v20 * Rotation((Vector3.new(v21, v22, Random_new_ret:NextNumber(-v16.Z, v16.Z))));
    end;

    v17:PivotTo(v20);
    v17.Parent = p13.holder;

    if p13.EmitNested then
        p13.EmitNested({ v17 });
    end;
end;

function u1.Create(p23) -- Line: 110
    -- upvalues: u1 (copy), place (copy)
    local v24 = u1.Template(p23.source);
    assert(v24, "Scatter needs a Model or Part to copy");
    p23.template = v24;
    p23.copyRoot = v24;
    local Folder = Instance.new("Folder");
    Folder.Name = "Scatter";
    Folder.Archivable = false;
    Folder.Parent = p23.folder;
    p23.holder = Folder;
    place(p23);
end;

return u1;