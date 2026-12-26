-- ModuleScript: HighQualityAccessories
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/HighQualityAccessories

-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = {};

local function CloneHighQuality(p3: userdata) -- Line: 6
    local v4 = p3:FindFirstChildOfClass("Part");

    if not v4 then
        return nil;
    end;

    local AccessoryWeld = v4:FindFirstChild("AccessoryWeld");

    if not (AccessoryWeld and (AccessoryWeld:IsA("Weld") and AccessoryWeld.Part1)) then
        return nil;
    end;

    local v5 = p3:Clone();
    local Handle = v5:FindFirstChild("Handle");

    if not Handle then
        v5:Destroy();

        return nil;
    end;

    v5.Name = "HighQuality_" .. p3.Name;
    Handle.CanCollide = false;
    Handle.CollisionGroup = "nocol";
    Handle.CanTouch = false;
    Handle.CanQuery = false;
    Handle.Massless = true;
    local AccessoryWeld2 = Handle:FindFirstChild("AccessoryWeld");

    if AccessoryWeld2 then
        AccessoryWeld2:Destroy();
    end;

    local Weld = Instance.new("Weld");
    Weld.Name = "AccessoryWeld";
    Weld.Part0 = Handle;
    Weld.C0 = AccessoryWeld.C0;
    Weld.C1 = AccessoryWeld.C1;
    Weld.Part1 = AccessoryWeld.Part1;
    Weld.Parent = v5;

    return v5;
end;

local function GetFakeHead(p6: userdata) -- Line: 35
    local FakeHead = p6:FindFirstChild("FakeHead");

    if FakeHead and FakeHead:IsA("BasePart") then
        return FakeHead;
    end;

    local Head = p6:FindFirstChild("Head");

    if not (Head and Head:IsA("BasePart")) then
        return nil;
    end;

    local v7 = Head:Clone();
    v7.Name = "FakeHead";

    for _, child in v7:GetChildren() do
        child:Destroy();
    end;

    v7.Transparency = 1;
    v7.EnableFluidForces = false;
    v7.Material = Enum.Material.SmoothPlastic;
    v7.CastShadow = false;
    v7.CanCollide = false;
    v7.CanTouch = false;
    v7.CanQuery = false;
    v7.Massless = true;
    v7.CollisionGroup = "nocol";
    local Weld = Instance.new("Weld");
    Weld.Name = "HeadClone";
    Weld.Part0 = Head;
    Weld.Part1 = v7;
    Weld.Parent = v7;
    v7.Parent = p6;

    return v7;
end;

function v1.Build(p8: userdata) -- Line: 63
    -- upvalues: GetFakeHead (copy), u2 (copy), CloneHighQuality (copy)
    if p8 == nil or p8.Parent == nil then
        return;
    end;

    local v9 = GetFakeHead(p8);

    if not v9 then
        return;
    end;

    local v10 = {};

    for _, child in v9:GetChildren() do
        local v11 = u2[child];

        if v11 then
            if v11[1].Parent == p8 then
                v10[v11[1]] = true;
            else
                child:Destroy();
            end;
        end;
    end;

    for _, child in p8:GetChildren() do
        if child:IsA("Accessory") and not v10[child] then
            local Handle = child:FindFirstChild("Handle");

            if Handle and Handle:IsA("BasePart") then
                local u12 = CloneHighQuality(child);

                if u12 then
                    local Handle2 = u12.Handle;
                    u2[u12] = {
                        child,
                        { Handle:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 85
                                -- upvalues: Handle (copy), Handle2 (copy)
                                if Handle:GetAttribute("IE") ~= nil then
                                    return;
                                end;

                                Handle2.Transparency = Handle.Transparency;
                            end), Handle:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function() -- Line: 89
                                -- upvalues: Handle (copy)
                                if Handle.LocalTransparencyModifier ~= 1 then
                                    Handle.LocalTransparencyModifier = 1;
                                end;
                            end) }
                    };
                    u12.Destroying:Once(function() -- Line: 95, Name: Release
                        -- upvalues: u2 (ref), u12 (copy)
                        local v13 = u2[u12];

                        if not v13 then
                            return;
                        end;

                        u2[u12] = nil;

                        for _, v in v13[2] do
                            v:Disconnect();
                        end;
                    end);
                    Handle.LocalTransparencyModifier = 1;

                    for _, descendant in child:GetDescendants() do
                        if descendant:IsA("Sparkles") or (descendant:IsA("Fire") or descendant:IsA("ParticleEmitter")) then
                            descendant:Destroy();
                        end;
                    end;

                    u12.Parent = v9;
                    u12.AncestryChanged:Connect(function() -- Line: 109
                        -- upvalues: u12 (copy), u2 (ref)
                        if u12:IsDescendantOf(game) then
                            return;
                        end;

                        local v14 = u2[u12];

                        if v14 then
                            u2[u12] = nil;

                            for _, v in v14[2] do
                                v:Disconnect();
                            end;
                        end;

                        u12:Destroy();
                    end);
                end;
            end;
        end;
    end;
end;

function v1.Get(p15: userdata) -- Line: 117
    local FakeHead = p15:FindFirstChild("FakeHead");

    return not FakeHead and {} or FakeHead:GetChildren();
end;

function v1.Snapshot(p16: userdata) -- Line: 123
    -- upvalues: CloneHighQuality (copy)
    local Head = p16:FindFirstChild("Head");

    if not (Head and Head:IsA("BasePart")) then
        return nil;
    end;

    local v17 = Head:Clone();
    v17.Name = "FakeHead";
    v17:ClearAllChildren();
    v17.Transparency = 1;
    v17.Anchored = false;
    v17.CastShadow = false;
    v17.CanCollide = false;
    v17.CanTouch = false;
    v17.CanQuery = false;
    v17.Massless = true;
    local Weld = Instance.new("Weld");
    Weld.Name = "HeadClone";
    Weld.Part1 = v17;
    Weld.Parent = v17;

    for _, child in p16:GetChildren() do
        if child:IsA("Accessory") then
            local v18 = CloneHighQuality(child);

            if v18 then
                if v18.AccessoryWeld.Part1 == Head then
                    local Attribute = child.Handle:GetAttribute("IE");

                    if type(Attribute) == "number" then
                        v18.Handle.Transparency = Attribute;
                    end;

                    v18.Handle.LocalTransparencyModifier = 0;

                    for _, descendant in v18:GetDescendants() do
                        if descendant:IsA("Sparkles") or (descendant:IsA("Fire") or (descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")))) then
                            descendant:Destroy();
                        end;
                    end;

                    v18.Parent = v17;
                else
                    v18:Destroy();
                end;
            end;
        end;
    end;

    return v17;
end;

return v1;