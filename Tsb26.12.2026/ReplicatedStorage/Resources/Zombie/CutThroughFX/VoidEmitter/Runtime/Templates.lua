-- ModuleScript: Templates
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/Templates

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
local u2 = { "EmitCount", "EmitDelay", "EmitDuration", "EffectDuration", "Enabled" };
local u3 = setmetatable({}, {
    __mode = "k"
});
local u4 = nil;

local function running() -- Line: 16
    -- upvalues: RunService (copy)
    local v5 = RunService:IsRunning() and RunService:IsClient();

    return v5;
end;

local function authored(p6) -- Line: 21
    while p6 and p6 ~= workspace do
        if not p6.Archivable then
            return false;
        end;

        p6 = p6.Parent;
    end;

    return p6 == workspace;
end;

local function isTemplate(p7) -- Line: 32
    -- upvalues: u2 (copy)
    if not p7:IsA("BasePart") then
        return false;
    end;

    local Parent = p7.Parent;

    if not (Parent and Parent:IsA("Model")) then
        return false;
    end;

    local Start = Parent:FindFirstChild("Start");
    local End = Parent:FindFirstChild("End");

    if not (Start and (End and (Start:IsA("BasePart") and End:IsA("BasePart")))) then
        return false;
    end;

    for _, v in u2 do
        if Parent:GetAttribute(v) ~= nil then
            while Parent and Parent ~= workspace do
                if not Parent.Archivable then
                    return false;
                end;

                Parent = Parent.Parent;
            end;

            return Parent == workspace;
        end;
    end;

    return false;
end;

local function conceal(p8) -- Line: 52
    if p8:IsA("BasePart") or p8:IsA("FaceInstance") then
        p8.LocalTransparencyModifier = 1;
    end;
end;

local function hideTemplate(p9) -- Line: 58
    if p9:IsA("BasePart") or p9:IsA("FaceInstance") then
        p9.LocalTransparencyModifier = 1;
    end;

    for _, descendant in p9:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("FaceInstance") then
            descendant.LocalTransparencyModifier = 1;
        end;
    end;
end;

function u1.Check(p10) -- Line: 66
    -- upvalues: isTemplate (copy)
    local Name = p10.Name;

    if Name == "Start" or Name == "End" then
        if isTemplate(p10) then
            if p10:IsA("BasePart") or p10:IsA("FaceInstance") then
                p10.LocalTransparencyModifier = 1;
            end;

            for _, descendant in p10:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("FaceInstance") then
                    descendant.LocalTransparencyModifier = 1;
                end;
            end;
        end;
    elseif p10:IsA("FaceInstance") then
        local Parent = p10.Parent;

        if Parent and (Parent.Name == "Start" or Parent.Name == "End") and (isTemplate(Parent) and (p10:IsA("BasePart") or p10:IsA("FaceInstance"))) then
            p10.LocalTransparencyModifier = 1;
        end;
    end;
end;

function u1.Scan(p11) -- Line: 81
    -- upvalues: u3 (copy), isTemplate (copy)
    if u3[p11] then
        return;
    end;

    u3[p11] = true;

    for _, descendant in p11:GetDescendants() do
        local Name = descendant.Name;

        if (Name == "Start" or Name == "End") and isTemplate(descendant) then
            if descendant:IsA("BasePart") or descendant:IsA("FaceInstance") then
                descendant.LocalTransparencyModifier = 1;
            end;

            for _, descendant2 in descendant:GetDescendants() do
                if descendant2:IsA("BasePart") or descendant2:IsA("FaceInstance") then
                    descendant2.LocalTransparencyModifier = 1;
                end;
            end;
        end;
    end;
end;

function u1.Around(p12) -- Line: 96
    -- upvalues: RunService (copy), u1 (copy)
    if typeof(p12) == "Instance" then
        local v13 = RunService:IsRunning() and RunService:IsClient();

        if v13 and p12:IsDescendantOf(workspace) then
            while p12.Parent and p12.Parent:IsA("Model") do
                p12 = p12.Parent;
            end;

            u1.Scan(p12);
        end;
    end;
end;

function u1.Watch() -- Line: 108
    -- upvalues: u4 (ref), RunService (copy), u1 (copy)
    if not u4 then
        local v14 = RunService:IsRunning() and RunService:IsClient();

        if v14 then
            u4 = workspace.DescendantAdded:Connect(u1.Check);
        end;
    end;
end;

return u1;