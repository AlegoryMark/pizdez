-- ModuleScript: HitFilter
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/HitFilter

-- Decompiled with Potassium's decompiler.

local TypeRegistry = require(script.Parent.TypeRegistry);
local u1 = {};

local function getConfig(p2) -- Line: 15
    -- upvalues: TypeRegistry (copy)
    if not p2 then
        return nil;
    end;

    local TypeFor = TypeRegistry.getTypeFor(p2);

    if TypeFor and not TypeFor.directAccess then
        return TypeRegistry.getConfig(p2);
    end;

    return nil;
end;

local function readExcludes(p3, p4) -- Line: 22
    if not p3 then
        return p4;
    end;

    for _, child in ipairs(p3:GetChildren()) do
        if child:IsA("ObjectValue") and child.Value then
            table.insert(p4, child.Value);
        end;
    end;

    return p4;
end;

local function legacyEventCfg(p5) -- Line: 31
    local Events = p5:FindFirstChild("Events");

    if Events then
        Events = Events:FindFirstChild("OnHit");
    end;

    if Events and Events:IsA("Configuration") then
        return Events;
    end;

    return nil;
end;

function u1.read(p6) -- Line: 40
    -- upvalues: TypeRegistry (copy), readExcludes (copy)
    local v7;

    if p6 then
        local TypeFor = TypeRegistry.getTypeFor(p6);

        if TypeFor and not TypeFor.directAccess then
            v7 = TypeRegistry.getConfig(p6);
        else
            v7 = nil;
        end;
    else
        v7 = nil;
    end;

    if not v7 then
        return "", {};
    end;

    local Attribute = v7:GetAttribute("HitFilterGroup");
    local v8 = type(Attribute) ~= "string" and "" or Attribute;
    local v9 = readExcludes(v7:FindFirstChild("HitFilterExclude"), {});
    local v10;

    if v8 == "" and #v9 == 0 then
        local Events = v7:FindFirstChild("Events");

        if Events then
            Events = Events:FindFirstChild("OnHit");
        end;

        if not (Events and Events:IsA("Configuration")) then
            Events = nil;
        end;

        if Events then
            v10 = Events:GetAttribute("CollisionGroup");

            if type(v10) ~= "string" then
                v10 = v8;
            end;

            readExcludes(Events:FindFirstChild("ExcludeList"), v9);
        else
            v10 = v8;
        end;
    else
        v10 = v8;
    end;

    return v10, v9;
end;

function u1.setGroup(p11, p12) -- Line: 58
    -- upvalues: TypeRegistry (copy)
    local v13;

    if p11 then
        local TypeFor = TypeRegistry.getTypeFor(p11);

        if TypeFor and not TypeFor.directAccess then
            v13 = TypeRegistry.getConfig(p11);
        else
            v13 = nil;
        end;
    else
        v13 = nil;
    end;

    if not v13 then
        return false;
    end;

    if type(p12) ~= "string" or p12 == "" then
        p12 = nil;
    end;

    v13:SetAttribute("HitFilterGroup", p12);

    return true;
end;

local function excludeFolder(p14, p15) -- Line: 66
    local HitFilterExclude = p14:FindFirstChild("HitFilterExclude");

    if HitFilterExclude or not p15 then
        return HitFilterExclude;
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "HitFilterExclude";
    Folder.Parent = p14;

    return Folder;
end;

function u1.addExclude(p16, p17) -- Line: 75
    -- upvalues: TypeRegistry (copy)
    local v18;

    if p16 then
        local TypeFor = TypeRegistry.getTypeFor(p16);

        if TypeFor and not TypeFor.directAccess then
            v18 = TypeRegistry.getConfig(p16);
        else
            v18 = nil;
        end;
    else
        v18 = nil;
    end;

    if not (v18 and p17) then
        return false;
    end;

    local HitFilterExclude = v18:FindFirstChild("HitFilterExclude");

    if not HitFilterExclude then
        HitFilterExclude = Instance.new("Folder");
        HitFilterExclude.Name = "HitFilterExclude";
        HitFilterExclude.Parent = v18;
    end;

    for _, child in ipairs(HitFilterExclude:GetChildren()) do
        if child:IsA("ObjectValue") and child.Value == p17 then
            return false;
        end;
    end;

    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Name = "Exclude";
    ObjectValue.Value = p17;
    ObjectValue.Parent = HitFilterExclude;

    return true;
end;

function u1.removeExclude(p19, p20) -- Line: 89
    -- upvalues: TypeRegistry (copy)
    local v21;

    if p19 then
        local TypeFor = TypeRegistry.getTypeFor(p19);

        if TypeFor and not TypeFor.directAccess then
            v21 = TypeRegistry.getConfig(p19);
        else
            v21 = nil;
        end;
    else
        v21 = nil;
    end;

    if v21 then
        v21 = v21:FindFirstChild("HitFilterExclude");
    end;

    if not v21 then
        return false;
    end;

    local v22 = false;

    for _, child in ipairs(v21:GetChildren()) do
        if child:IsA("ObjectValue") and child.Value == p20 then
            child:Destroy();
            v22 = true;
        end;
    end;

    if #v21:GetChildren() == 0 then
        v21:Destroy();
    end;

    return v22;
end;

function u1.migrateFromEvent(p23, p24) -- Line: 107
    -- upvalues: TypeRegistry (copy), readExcludes (copy), u1 (copy)
    local v25;

    if p23 then
        local TypeFor = TypeRegistry.getTypeFor(p23);

        if TypeFor and not TypeFor.directAccess then
            v25 = TypeRegistry.getConfig(p23);
        else
            v25 = nil;
        end;
    else
        v25 = nil;
    end;

    if not v25 then
        return false;
    end;

    if not p24 then
        p24 = v25:FindFirstChild("Events");

        if p24 then
            p24 = p24:FindFirstChild("OnHit");
        end;

        if not (p24 and p24:IsA("Configuration")) then
            p24 = nil;
        end;
    end;

    if not p24 then
        return false;
    end;

    local Attribute = p24:GetAttribute("CollisionGroup");
    local v26;

    if Attribute == nil then
        v26 = false;
    else
        if type(Attribute) == "string" and (Attribute ~= "" and v25:GetAttribute("HitFilterGroup") == nil) then
            v25:SetAttribute("HitFilterGroup", Attribute);
        end;

        p24:SetAttribute("CollisionGroup", nil);
        v26 = true;
    end;

    local ExcludeList = p24:FindFirstChild("ExcludeList");

    if ExcludeList then
        for _, v in ipairs((readExcludes(ExcludeList, {}))) do
            u1.addExclude(p23, v);
        end;

        ExcludeList:Destroy();
        v26 = true;
    end;

    return v26;
end;

return u1;