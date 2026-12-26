-- ModuleScript: Candy Bowl
-- Path: ReplicatedStorage/Emotes/Defs/Candy Bowl

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = script.Parent.Parent.VFX.RealAssets["Candy Bowl"];
local u2 = {
    Color3.fromRGB(255, 120, 0),
    Color3.fromRGB(110, 255, 40),
    Color3.fromRGB(150, 50, 255),
    Color3.fromRGB(255, 25, 45)
};
local u3 = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" };

local function looks(p4) -- Line: 16
    -- upvalues: u3 (copy)
    local v5 = {};

    for _, v in u3 do
        local v6 = p4:FindFirstChild(v);

        if v6 then
            table.insert(v5, v6);

            for _, child in v6:GetChildren() do
                if child:IsA("Decal") then
                    table.insert(v5, child);
                end;
            end;
        end;
    end;

    for _, descendant in p4:GetDescendants() do
        if descendant:IsA("Accessory") and not descendant:GetAttribute("Cfoldered") then
            for _, descendant2 in descendant:GetDescendants() do
                table.insert(v5, descendant2);
            end;
        end;
    end;

    return v5;
end;

local function headParts(p7) -- Line: 39
    local Head = p7:FindFirstChild("Head");
    local v8 = p7:FindFirstChild("Torso") and p7.Torso:FindFirstChild("Neck");

    if Head and v8 then
        local FakeHead = p7:FindFirstChild("FakeHead");
        local v9 = {};

        for _, descendant in p7:GetDescendants() do
            if descendant:IsA("JointInstance") and (descendant ~= v8 and (descendant.Part0 and descendant.Part1)) then
                table.insert(v9, descendant);
            end;
        end;

        local v10 = {
            [Head] = true
        };
        local v11 = { Head };

        if FakeHead then
            v10[FakeHead] = true;
            table.insert(v11, FakeHead);
        end;

        while #v11 > 0 do
            local table_remove_ret = table.remove(v11);

            for _, v in v9 do
                local v12 = v.Part0 == table_remove_ret and v.Part1;

                if not v12 then
                    if v.Part1 == table_remove_ret then
                        v12 = v.Part0;
                    else
                        v12 = false;
                    end;
                end;

                if v12 and (not v10[v12] and v12.Parent ~= p7) then
                    v10[v12] = true;
                    table.insert(v11, v12);
                end;
            end;
        end;

        local v13 = {};

        for _, v in v9 do
            if v10[v.Part0] and v10[v.Part1] then
                table.insert(v13, v);
            end;
        end;

        return Head, v8, v10, v13;
    end;
end;

local u14 = {
    Hat = true,
    Hair = true,
    Face = true,
    Eyebrow = true,
    Eyelash = true
};
local u15 = {
    HatAttachment = true,
    HairAttachment = true,
    FaceFrontAttachment = true,
    FaceCenterAttachment = true
};

local function headLook(p16) -- Line: 79
    -- upvalues: headParts (copy), u14 (copy), u15 (copy)
    local v17, _, v18 = headParts(p16);

    if not v17 then
        return {};
    end;

    local v19 = {};

    for i in v18 do
        table.insert(v19, i);

        for _, child in i:GetChildren() do
            if child:IsA("Decal") then
                table.insert(v19, child);
            end;
        end;
    end;

    for _, descendant in p16:GetDescendants() do
        if descendant:IsA("Accessory") and not descendant:GetAttribute("Cfoldered") then
            local v20 = u14[descendant.AccessoryType.Name];
            local Handle = descendant:FindFirstChild("Handle");
            local v21 = descendant;

            for _, v in Handle and Handle:GetChildren() or {} do
                v20 = v:IsA("Attachment") and u15[v.Name] and true or v20;

                if v:IsA("WeldConstraint") and (v.Part0 == v17 or v.Part1 == v17) then
                    v20 = true;
                end;
            end;

            if v20 then
                for _, descendant2 in v21:GetDescendants() do
                    table.insert(v19, descendant2);
                end;
            end;
        end;
    end;

    return v19;
end;

local function hide(p22) -- Line: 115
    local u23 = {};
    local u24 = {};

    for _, v in p22 do
        if (v:IsA("BasePart") or v:IsA("Decal")) and u23[v] == nil then
            u23[v] = v.Transparency;
            v:SetAttribute("HiddenTransparency", v.Transparency);
            v.Transparency = 1;
            local PropertyChangedSignal = v:GetPropertyChangedSignal("Transparency");
            table.insert(u24, PropertyChangedSignal:Connect(function() -- Line: 122
                -- upvalues: v (copy), u23 (copy)
                if v.Transparency ~= 1 then
                    u23[v] = v.Transparency;
                    v:SetAttribute("HiddenTransparency", v.Transparency);
                    v.Transparency = 1;
                end;
            end));
        end;
    end;

    return function() -- Line: 131
        -- upvalues: u24 (copy), u23 (copy)
        for _, v in u24 do
            v:Disconnect();
        end;

        for i, v in u23 do
            if i.Parent then
                i.Transparency = v;
                i:SetAttribute("HiddenTransparency", nil);
            end;
        end;
    end;
end;

local function wear(p25, p26, p27) -- Line: 144
    local v28 = p26:Clone();
    v28.Name = p27;

    for _, descendant in v28:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = false;
            descendant.CanCollide = false;
            descendant.CanTouch = false;
            descendant.CanQuery = false;
            descendant.Massless = true;
            local v29 = p25:FindFirstChild(descendant:GetAttribute("Follow") or "");

            if v29 then
                local v30 = descendant:GetAttribute("Offset") or CFrame.identity;
                descendant.CFrame = v29.CFrame * v30;
                local Weld = Instance.new("Weld");
                Weld.Part0 = v29;
                Weld.Part1 = descendant;
                Weld.C0 = v30;
                Weld.Parent = descendant;
            end;
        end;
    end;

    v28.Parent = p25;

    return v28;
end;

local function bigHead(p31, u32) -- Line: 166
    -- upvalues: headParts (copy)
    local v33, u34, v35, v36 = headParts(p31);

    if v33 then
        local u37 = {};

        local function set(u38, u39, p40) -- Line: 173
            -- upvalues: u37 (copy)
            local u41 = u38[u39];
            table.insert(u37, function() -- Line: 175
                -- upvalues: u38 (copy), u39 (copy), u41 (copy)
                if u38.Parent then
                    u38[u39] = u41;
                end;
            end);
            u38[u39] = p40;
        end;

        local function grow(p42) -- Line: 182
            -- upvalues: u32 (copy)
            return CFrame.new(p42.Position * u32) * p42.Rotation;
        end;

        for i in v35 do
            local v43 = i.Size * u32;
            local Size = i.Size;
            local u44 = "Size";
            table.insert(u37, function() -- Line: 175
                -- upvalues: i (copy), u44 (copy), Size (copy)
                if i.Parent then
                    i[u44] = Size;
                end;
            end);
            i.Size = v43;
            local u45 = i:FindFirstChildOfClass("SpecialMesh");

            if u45 and u45.MeshType == Enum.MeshType.FileMesh then
                local v46 = u45.Scale * u32;
                local Scale = u45.Scale;
                local u47 = "Scale";
                table.insert(u37, function() -- Line: 175
                    -- upvalues: u45 (copy), u47 (copy), Scale (copy)
                    if u45.Parent then
                        u45[u47] = Scale;
                    end;
                end);
                u45.Scale = v46;
                local v48 = u45.Offset * u32;
                local Offset = u45.Offset;
                local u49 = "Offset";
                table.insert(u37, function() -- Line: 175
                    -- upvalues: u45 (copy), u49 (copy), Offset (copy)
                    if u45.Parent then
                        u45[u49] = Offset;
                    end;
                end);
                u45.Offset = v48;
            end;

            for _, child in i:GetChildren() do
                if child:IsA("Attachment") then
                    local v50 = child.Position * u32;
                    local Position = child.Position;
                    local u51 = "Position";
                    table.insert(u37, function() -- Line: 175
                        -- upvalues: child (copy), u51 (copy), Position (copy)
                        if child.Parent then
                            child[u51] = Position;
                        end;
                    end);
                    child.Position = v50;
                end;
            end;
        end;

        for _, v in v36 do
            local C0 = v.C0;
            local v52 = CFrame.new(C0.Position * u32) * C0.Rotation;
            local C02 = v.C0;
            local u53 = "C0";
            table.insert(u37, function() -- Line: 175
                -- upvalues: v (copy), u53 (copy), C02 (copy)
                if v.Parent then
                    v[u53] = C02;
                end;
            end);
            v.C0 = v52;
            local C1 = v.C1;
            local v54 = CFrame.new(C1.Position * u32) * C1.Rotation;
            local C12 = v.C1;
            local u55 = "C1";
            table.insert(u37, function() -- Line: 175
                -- upvalues: v (copy), u55 (copy), C12 (copy)
                if v.Parent then
                    v[u55] = C12;
                end;
            end);
            v.C1 = v54;
        end;

        local C1 = u34.C1;
        local v56 = CFrame.new(C1.Position * u32) * C1.Rotation;
        local C12 = u34.C1;
        local u57 = "C1";
        table.insert(u37, function() -- Line: 175
            -- upvalues: u34 (copy), u57 (copy), C12 (copy)
            if u34.Parent then
                u34[u57] = C12;
            end;
        end);
        u34.C1 = v56;

        return function() -- Line: 203
            -- upvalues: u37 (copy)
            for i = #u37, 1, -1 do
                u37[i]();
                local _ = i;
            end;
        end;
    end;
end;

local u80 = {
    BigHead = function(p58) -- Line: 211, Name: BigHead
        -- upvalues: bigHead (copy)
        return bigHead(p58, 2);
    end,

    SpinHead = function() -- Line: 214, Name: SpinHead
    end,

    Ghost = function() -- Line: 215, Name: Ghost
    end,

    Rainbow = function(p59, p60) -- Line: 216, Name: Rainbow
        task.delay(20, p60);
    end,

    Glass = function(u61, u62) -- Line: 219, Name: Glass
        -- upvalues: u1 (copy), hide (copy), RunService (copy)
        local u63 = u61:FindFirstChildOfClass("Humanoid");
        local HumanoidRootPart = u61:FindFirstChild("HumanoidRootPart");

        if u63 and HumanoidRootPart then
            local v64 = { u61 };

            for _, v in { "Live", "Thrown" } do
                if workspace:FindFirstChild(v) then
                    table.insert(v64, workspace[v]);
                end;
            end;

            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
            RaycastParams_new_ret.FilterDescendantsInstances = v64;
            local v65 = workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -8, 0), RaycastParams_new_ret);
            local v66 = v65 and v65.Position.Y or HumanoidRootPart.Position.Y - 3;
            local v67 = {};

            for _, descendant in u61:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    table.insert(v67, descendant);
                end;
            end;

            local u68 = u1.GlassPane:Clone();
            u68.Name = "GlassPane";
            u68.Anchored = false;
            u68.CanCollide = false;
            u68.CanTouch = false;
            u68.CanQuery = false;
            u68.Massless = true;
            local CFrame_new_ret = CFrame.new(0, v66 + u68.Size.Y / 2 - HumanoidRootPart.Position.Y, 0);
            u68.CFrame = HumanoidRootPart.CFrame * CFrame_new_ret;
            local Weld = Instance.new("Weld");
            Weld.Part0 = HumanoidRootPart;
            Weld.Part1 = u68;
            Weld.C0 = CFrame_new_ret;
            Weld.Parent = u68;
            local Model = Instance.new("Model");
            Model.Name = "CandyGlass";
            u68.Parent = Model;
            Model.Parent = u61;
            local u69 = hide(v67);
            local u70 = os.clock() + 0.5;
            local u71 = RunService.Heartbeat:Connect(function() -- Line: 261
                -- upvalues: u70 (copy), u63 (copy), HumanoidRootPart (copy), u61 (copy), u62 (copy)
                if os.clock() < u70 then
                    return;
                end;

                if u63.MoveDirection.Magnitude > 0.1 or (HumanoidRootPart.AssemblyLinearVelocity.Magnitude > 3 or (u63.Health <= 0 or not u61:IsDescendantOf(workspace))) then
                    u62();
                end;
            end);

            return function() -- Line: 269
                -- upvalues: u71 (copy), u68 (copy), u61 (copy), Model (copy), u69 (copy)
                u71:Disconnect();

                if u68.Parent then
                    u61:SetAttribute("CandyGlassBreak", u68.CFrame);
                end;

                Model:Destroy();
                u69();
            end;
        end;
    end,

    SkeletonCandy = function(p72) -- Line: 278, Name: SkeletonCandy
        -- upvalues: looks (copy), wear (copy), u1 (copy), hide (copy)
        local v73 = looks(p72);
        local u74 = wear(p72, u1.Skeleton, "CandySkeleton");
        local u75 = hide(v73);

        return function() -- Line: 282
            -- upvalues: u75 (copy), u74 (copy)
            u75();
            u74:Destroy();
        end;
    end,

    EpicHead = function(p76) -- Line: 287, Name: EpicHead
        -- upvalues: headLook (copy), wear (copy), u1 (copy), hide (copy)
        local v77 = headLook(p76);
        local u78 = wear(p76, u1.Epic, "CandyEpicHead");
        local u79 = hide(v77);

        return function() -- Line: 291
            -- upvalues: u79 (copy), u78 (copy)
            u79();
            u78:Destroy();
        end;
    end
};
local u81 = setmetatable({}, {
    __mode = "k"
});
local u82 = {
    SkeletonCandy = true
};

local function giveEffect(u83) -- Line: 302
    -- upvalues: u81 (copy), u80 (copy), u82 (copy)
    local v84 = u83:FindFirstChildOfClass("Humanoid");

    if not v84 or v84.Health <= 0 then
        return;
    end;

    local v85 = u81[u83];
    local v86 = {};

    for i in u80 do
        if not (u82[i] or v85 and v85.Name == i) then
            table.insert(v86, i);
        end;
    end;

    if #v86 ~= 0 then
        local u87 = v86[math.random(1, #v86)];

        if v85 then
            u81[u83] = nil;
            u83:SetAttribute("Candy" .. v85.Name, nil);

            if v85.Undo then
                v85.Undo();
            end;
        end;

        local u88 = {
            Name = u87
        };
        u81[u83] = u88;
        u88.Undo = u80[u87](u83, function() -- Line: 327, Name: finish
            -- upvalues: u81 (ref), u83 (copy), u88 (copy), u87 (copy)
            if u81[u83] ~= u88 then
                return;
            end;

            u81[u83] = nil;
            u83:SetAttribute("Candy" .. u87, nil);

            if u88.Undo then
                u88.Undo();
            end;
        end);
        u83:SetAttribute("Candy" .. u87, true);

        return u87;
    end;
end;

return function(p89, u90, p91, p92, p93, p94, p95) -- Line: 342
    -- upvalues: u1 (copy), giveEffect (copy), u2 (copy)
    local u96 = nil;
    u96 = {
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        Animation = math.random(1, 2) == 1 and 76122647507041 or 80376871997973,

        Startup = function(p97, p98) -- Line: 349, Name: Startup
            -- upvalues: u90 (copy), u1 (ref), giveEffect (ref), u2 (ref), u96 (ref)
            local v99 = u90:FindFirstChild("Left Arm");

            if not v99 then
                return;
            end;

            local v100 = u1.Bowl:Clone();
            v100.Name = "CandyBowl";
            v100:SetAttribute("EmoteProperty", true);
            table.insert(p97, v100);
            local v101 = nil;
            local v102 = nil;

            for _, child in v100:GetChildren() do
                if child:IsA("BasePart") and child.Name == "Handle" then
                    v102 = child;
                elseif child:IsA("Motor6D") then
                    v101 = child;
                end;
            end;

            v101:SetAttribute("EmoteProperty", true);
            table.insert(p97, v101);
            v101.Part0 = v99;
            v101.Part1 = v102;
            v101.Parent = v99;
            v100.Parent = u90;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p97, Accessory);
            Accessory.Parent = u90;
            local u103 = nil;

            for _, descendant in v100:GetDescendants() do
                if descendant:IsA("BasePart") and descendant.Name == "CANDY" then
                    u103 = descendant;
                end;
            end;

            local MarkerReachedSignal = p98:GetMarkerReachedSignal("Eat");
            table.insert(p97, MarkerReachedSignal:Connect(function() -- Line: 386
                -- upvalues: u103 (ref), giveEffect (ref), u90 (ref), Accessory (copy), u2 (ref)
                if u103 then
                    u103.Transparency = 1;
                end;

                giveEffect(u90);
                Accessory:SetAttribute("EatColor", u2[math.random(1, #u2)]);
                Accessory:SetAttribute("Eats", (Accessory:GetAttribute("Eats") or 0) + 1);
            end));
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Candy Bowl",
                Character = u90,
                AnimSent = u96.Animation,
                RealBind = Accessory
            });
        end
    };

    return u96;
end;