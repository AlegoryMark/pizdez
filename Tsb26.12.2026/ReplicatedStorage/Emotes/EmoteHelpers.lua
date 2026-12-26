-- ModuleScript: EmoteHelpers
-- Path: ReplicatedStorage/Emotes/EmoteHelpers

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local u1 = {};
local u2 = {};

local function hidePart(u3) -- Line: 7
    -- upvalues: u2 (copy)
    local v4 = u2[u3];

    if v4 then
        v4.count = v4.count + 1;

        return;
    end;

    local u5 = {
        count = 1,
        og = u3.Transparency
    };
    u2[u3] = u5;
    u3.Transparency = 1;
    u5.conn = u3:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 16
        -- upvalues: u3 (copy), u5 (ref)
        if u3.Transparency ~= 1 then
            u5.og = u3.Transparency;
            u3.Transparency = 1;
        end;
    end);
end;

local function releasePart(u6) -- Line: 24
    -- upvalues: u2 (copy)
    local v7 = u2[u6];

    if not v7 then
        return;
    end;

    v7.count = v7.count - 1;

    if v7.count > 0 then
        return;
    end;

    u2[u6] = nil;
    v7.conn:Disconnect();

    if not u6.Parent then
        return;
    end;

    local og = v7.og;
    u6.Transparency = og;

    if og >= 1 then
        return;
    end;

    local u8 = u6:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 35
        -- upvalues: u2 (ref), u6 (copy), og (copy)
        if not u2[u6] and u6.Transparency >= 1 then
            u6.Transparency = og;
        end;
    end);
    task.delay(1.5, function() -- Line: 40
        -- upvalues: u8 (copy)
        u8:Disconnect();
    end);
end;

local function isWeapon(p9, p10) -- Line: 45
    if not p9:IsA("Model") then
        return false;
    end;

    if p9:GetAttribute("ZombieWeapon") then
        return true;
    end;

    local CurrentWeapon = p10:FindFirstChild("CurrentWeapon");
    local v11;

    if CurrentWeapon == nil then
        v11 = false;
    else
        v11 = CurrentWeapon:IsA("StringValue") and p9.Name == CurrentWeapon.Value;
    end;

    return v11;
end;

function u1.hideWeaponsWhile(u12, p13) -- Line: 56
    -- upvalues: hidePart (copy), isWeapon (copy), releasePart (copy)
    local u14 = {};
    local u15 = {};

    local function take(p16) -- Line: 58
        -- upvalues: u14 (copy), hidePart (ref)
        if u14[p16] or not (p16:IsA("BasePart") or p16:IsA("Decal")) then
            return;
        end;

        u14[p16] = true;
        hidePart(p16);
    end;

    local function hideModel(p17) -- Line: 63
        -- upvalues: u14 (copy), hidePart (ref), u15 (copy), take (copy)
        for _, descendant in ipairs(p17:GetDescendants()) do
            if not u14[descendant] then
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    u14[descendant] = true;
                    hidePart(descendant);
                end;
            end;
        end;

        table.insert(u15, p17.DescendantAdded:Connect(take));
    end;

    for _, child in ipairs(u12:GetChildren()) do
        if isWeapon(child, u12) then
            hideModel(child);
        end;
    end;

    table.insert(u15, u12.ChildAdded:Connect(function(p18) -- Line: 74
        -- upvalues: isWeapon (ref), u12 (copy), hideModel (copy)
        if isWeapon(p18, u12) then
            hideModel(p18);
        end;
    end));
    p13.Destroying:Connect(function() -- Line: 79
        -- upvalues: u15 (copy), u14 (copy), releasePart (ref)
        for _, v in ipairs(u15) do
            v:Disconnect();
        end;

        for i in pairs(u14) do
            releasePart(i);
        end;
    end);

    return p13;
end;

function u1.hideWeapons(p19) -- Line: 90
    -- upvalues: u1 (copy)
    local Folder = Instance.new("Folder");
    Folder.Name = "EmoteHiddenWeapon";
    Folder:SetAttribute("EmoteProperty", true);
    Folder.Parent = p19;

    return u1.hideWeaponsWhile(p19, Folder);
end;

local u20 = {};
local NumberSequence_new_ret = NumberSequence.new(1);

local function sequenceHidden(p21) -- Line: 101
    for _, v in ipairs(p21.Keypoints) do
        if v.Value < 1 then
            return false;
        end;
    end;

    return true;
end;

local function hideEffect(u22) -- Line: 110
    -- upvalues: u20 (copy), NumberSequence_new_ret (copy)
    local v23 = u20[u22];

    if v23 then
        v23.count = v23.count + 1;

        return;
    end;

    local u24;

    if u22:IsA("Light") then
        u24 = {
            count = 1,
            light = true,
            og = u22.Enabled
        };
        u22.Enabled = false;
        u24.conn = u22:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 119
            -- upvalues: u22 (copy), u24 (ref)
            if u22.Enabled then
                u24.og = true;
                u22.Enabled = false;
            end;
        end);
    else
        if u22:GetAttribute("Trans") == nil and (u22:GetAttribute("Cosmetic") or u22.Parent and u22.Parent:GetAttribute("Cosmetic")) then
            u22:SetAttribute("Trans", u22.Transparency);
        end;

        u24 = {
            count = 1,
            og = u22.Transparency
        };
        u22.Transparency = NumberSequence_new_ret;
        u24.conn = u22:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 131
            -- upvalues: u22 (copy), u24 (ref), NumberSequence_new_ret (ref)
            local v25 = true;

            for _, v in ipairs(u22.Transparency.Keypoints) do
                if v.Value < 1 then
                    v25 = false;
                    break;
                end;
            end;

            if not v25 then
                u24.og = u22.Transparency;
                u22.Transparency = NumberSequence_new_ret;
            end;
        end);
    end;

    u20[u22] = u24;
end;

local function releaseEffect(p26) -- Line: 141
    -- upvalues: u20 (copy)
    local v27 = u20[p26];

    if not v27 then
        return;
    end;

    v27.count = v27.count - 1;

    if v27.count > 0 then
        return;
    end;

    u20[p26] = nil;
    v27.conn:Disconnect();

    if not p26.Parent then
        return;
    end;

    if v27.light then
        p26.Enabled = v27.og;

        return;
    end;

    p26.Transparency = v27.og;
end;

local function isCosmeticRoot(p28, p29) -- Line: 156
    if p28:GetAttribute("Cosmetic") or (p28.Name == "CosmeticAuras" or p28.Name == "SpiralHolder") then
        return true;
    end;

    local v30 = p28:IsA("Model");

    if v30 then
        if p28.Parent == p29 then
            v30 = p29:GetAttribute("WC_" .. string.gsub(p28.Name, " ", "")) == true;
        else
            v30 = false;
        end;
    end;

    return v30;
end;

local function inCosmetic(p31, p32) -- Line: 163
    -- upvalues: isCosmeticRoot (copy)
    while p31 and p31 ~= p32 do
        if isCosmeticRoot(p31, p32) then
            return true;
        end;

        p31 = p31.Parent;
    end;

    return false;
end;

function u1.stripCosmetics(p33) -- Line: 173
    -- upvalues: isCosmeticRoot (copy)
    for _, descendant in ipairs(p33:GetDescendants()) do
        if descendant.Parent and isCosmeticRoot(descendant, p33) then
            descendant:Destroy();
        end;
    end;
end;

function u1.hideCosmeticsWhile(u34, p35) -- Line: 181
    -- upvalues: u2 (copy), releasePart (copy), hidePart (copy), u20 (copy), releaseEffect (copy), hideEffect (copy), isCosmeticRoot (copy)
    local u36 = {};

    local function u39(p37) -- Line: 183
        -- upvalues: u36 (copy), u2 (ref), releasePart (ref), hidePart (ref), u20 (ref), releaseEffect (ref), hideEffect (ref)
        if u36[p37] then
            return;
        end;

        if p37:IsA("BasePart") or (p37:IsA("Decal") or p37:IsA("Texture")) then
            if p37.Transparency < 1 or u2[p37] then
                u36[p37] = releasePart;
                hidePart(p37);
            end;
        elseif p37:IsA("ParticleEmitter") or (p37:IsA("Beam") or p37:IsA("Trail")) then
            if u20[p37] then
                u36[p37] = releaseEffect;
                hideEffect(p37);

                return;
            end;

            local v38 = true;

            for _, v in ipairs(p37.Transparency.Keypoints) do
                if v.Value < 1 then
                    v38 = false;
                    break;
                end;
            end;

            if not v38 then
                u36[p37] = releaseEffect;
                hideEffect(p37);
            end;
        elseif p37:IsA("Light") and (u20[p37] or p37.Enabled) then
            u36[p37] = releaseEffect;
            hideEffect(p37);
        end;
    end;

    local u40 = {};

    for _, descendant in ipairs(u34:GetDescendants()) do
        local v41 = descendant;
        local v42 = v41;
        local v43 = v41;
        v41 = v42;
        v43 = v42;
        local v44;

        while true do
            if not v42 or v42 == u34 then
                v44 = false;
                break;
            end;

            if isCosmeticRoot(v42, u34) then
                v44 = true;
                break;
            end;

            v42 = v42.Parent;
        end;

        if v44 then
            u39(v41);
        end;
    end;

    table.insert(u40, u34.DescendantAdded:Connect(function(p45) -- Line: 205
        -- upvalues: u34 (copy), isCosmeticRoot (ref), u39 (copy)
        local v46 = u34;
        local v47 = p45;
        local v48;

        while true do
            if not p45 or p45 == v46 then
                v48 = false;
                break;
            end;

            if isCosmeticRoot(p45, v46) then
                v48 = true;
                break;
            end;

            p45 = p45.Parent;
        end;

        if v48 then
            u39(v47);
        end;
    end));
    p35.Destroying:Connect(function() -- Line: 210
        -- upvalues: u40 (copy), u36 (copy)
        for _, v in ipairs(u40) do
            v:Disconnect();
        end;

        for i, v in pairs(u36) do
            v(i);
        end;
    end);

    return p35;
end;

function u1.hideCosmetics(p49) -- Line: 221
    -- upvalues: u1 (copy)
    local Folder = Instance.new("Folder");
    Folder.Name = "EmoteHiddenCosmetics";
    Folder:SetAttribute("EmoteProperty", true);
    Folder.Parent = p49;

    return u1.hideCosmeticsWhile(p49, Folder);
end;

local function holdRootJoint(p50) -- Line: 229
    local RootJoint = p50:FindFirstChild("RootJoint");

    if not (RootJoint and (RootJoint:IsA("Motor6D") and (RootJoint.Enabled and (RootJoint.Part0 and RootJoint.Part1)))) then
        return;
    end;

    local Weld = Instance.new("Weld");
    Weld.Name = "SettleHold";
    local Part1 = RootJoint.Part1;
    Weld.Part0 = RootJoint.Part0;
    Weld.Part1 = Part1;
    local C1 = RootJoint.C1;
    Weld.C0 = RootJoint.C0;
    Weld.C1 = C1;
    local MaxVelocity = RootJoint.MaxVelocity;
    RootJoint.MaxVelocity = 1000;
    Weld.Parent = p50;
    RootJoint.Enabled = false;
    task.delay(0.5, function() -- Line: 240
        -- upvalues: RootJoint (copy), Weld (copy), MaxVelocity (copy)
        if RootJoint.Parent then
            RootJoint.Enabled = true;
        end;

        Weld:Destroy();
        task.wait(0.5);

        if RootJoint.Parent then
            RootJoint.MaxVelocity = MaxVelocity;
        end;
    end);
end;

function u1.settle(p51) -- Line: 252
    -- upvalues: holdRootJoint (copy)
    local v52;

    if p51 then
        v52 = p51:FindFirstChild("HumanoidRootPart");
    else
        v52 = p51;
    end;

    local v53;

    if p51 then
        v53 = p51:FindFirstChild("Torso");
    else
        v53 = p51;
    end;

    local v54;

    if p51 then
        v54 = p51:FindFirstChildOfClass("Humanoid");
    else
        v54 = p51;
    end;

    if not (v52 and (v53 and (v54 and p51.Parent))) then
        return false;
    end;

    local v55 = v52.CFrame:ToObjectSpace(v53.CFrame);
    local v56 = v53.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v57 = v52.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v58;

    if v56.Magnitude > 0.3 and v57.Magnitude > 0.3 then
        v58 = v56.Unit:Dot(v57.Unit) < 0.9;
    else
        v58 = false;
    end;

    if Vector3.new(v55.X, 0, v55.Z).Magnitude < 0.75 and not v58 then
        return false;
    end;

    local Vector3_new_ret = Vector3.new(v53.Position.X, v52.Position.Y, v53.Position.Z);
    local v59 = v56.Magnitude > 0.3 and v56.Unit or (v57.Magnitude > 0.01 and v57.Unit or Vector3.new(0, 0, -1));
    holdRootJoint(v52);
    v52.CFrame = CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v59);
    local v60 = v54:FindFirstChildOfClass("Animator");

    if v60 then
        for _, v in ipairs(v60:GetPlayingAnimationTracks()) do
            if v.Priority.Value >= Enum.AnimationPriority.Action.Value then
                v:Stop(0);
            end;
        end;
    end;

    return true;
end;

function u1.settlePair(p61) -- Line: 277
    -- upvalues: u1 (copy)
    local v62 = false;

    for _, v in ipairs(p61) do
        local success, result = pcall(u1.settle, v);

        if success and result then
            v62 = true;
        end;
    end;

    if v62 then
        task.wait(0.15);
    end;

    return v62;
end;

function u1.softSettle(p63, p64) -- Line: 289
    -- upvalues: TweenService (copy)
    local v65;

    if p63 then
        v65 = p63:FindFirstChild("HumanoidRootPart");
    else
        v65 = p63;
    end;

    local v66;

    if p63 then
        v66 = p63:FindFirstChild("Torso");
    else
        v66 = p63;
    end;

    local v67;

    if p63 then
        v67 = p63:FindFirstChildOfClass("Humanoid");
    else
        v67 = p63;
    end;

    local u68;

    if v65 then
        u68 = v65:FindFirstChild("RootJoint");
    else
        u68 = v65;
    end;

    if not (v65 and (v66 and (v67 and (p63.Parent and (u68 and (u68:IsA("Motor6D") and (u68.Enabled and (u68.Part0 == v65 and u68.Part1 == v66)))))))) then
        return nil;
    end;

    local Attribute = u68:GetAttribute("RestC0");

    if typeof(Attribute) ~= "CFrame" then
        Attribute = u68.C0;
    end;

    local Weld = Instance.new("Weld");
    Weld.Name = "SettleHold";
    Weld.Part0 = v65;
    Weld.Part1 = v66;
    Weld.C1 = u68.C1;
    Weld.C0 = v65.CFrame:ToObjectSpace(v66.CFrame) * u68.C1;
    local MaxVelocity = u68.MaxVelocity;
    u68.MaxVelocity = 1000;
    local Accessory = Instance.new("Accessory");
    Accessory.Name = "RootAnchor";
    Accessory.Parent = p63;
    v65.Anchored = true;
    Weld.Parent = v65;
    u68.Enabled = false;
    u68.C0 = Attribute;
    u68:SetAttribute("RestC0", nil);
    local v69 = v67:FindFirstChildOfClass("Animator");

    if v69 then
        for _, v in ipairs(v69:GetPlayingAnimationTracks()) do
            if v.Priority.Value >= Enum.AnimationPriority.Action.Value then
                v:Stop(p64);
            end;
        end;
    end;

    TweenService:Create(Weld, TweenInfo.new(p64, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        C0 = Attribute
    }):Play();

    return function() -- Line: 321
        -- upvalues: u68 (copy), Weld (copy), Accessory (copy), MaxVelocity (copy)
        if u68.Parent then
            u68.Enabled = true;
        end;

        Weld:Destroy();
        Accessory:Destroy();
        task.delay(0.5, function() -- Line: 327
            -- upvalues: u68 (ref), MaxVelocity (ref)
            if u68.Parent then
                u68.MaxVelocity = MaxVelocity;
            end;
        end);
    end;
end;

function u1.softSettlePair(p70, p71) -- Line: 335
    -- upvalues: u1 (copy)
    local v72 = {};

    for _, v in ipairs(p70) do
        local success, result = pcall(u1.softSettle, v, p71);

        if success and result then
            v72[#v72 + 1] = result;
        end;
    end;

    if #v72 > 0 then
        task.wait((math.max(p71, 0.5)));
    end;

    for _, v in ipairs(v72) do
        pcall(v);
    end;

    return #v72 > 0;
end;

function u1.armFinish(p73) -- Line: 352
    local v74;

    if p73 then
        v74 = p73.Parent;
    else
        v74 = p73;
    end;

    if v74 then
        v74 = v74:FindFirstChild(p73.Name .. string.sub(p73.Name, 1, 1));
    end;

    if not v74 then
        return nil;
    end;

    for _, v in ipairs({ "FistBase", "ArmBase" }) do
        local v75 = v74:FindFirstChild(v);

        if v75 and (v75:IsA("BasePart") and v75.Transparency < 1) then
            return v75;
        end;
    end;

    return nil;
end;

function u1.paintLikeArm(p76, p77) -- Line: 367
    -- upvalues: u1 (copy)
    local v78 = u1.armFinish(p77);

    if not v78 then
        p76.Color = p77.Color;

        return false;
    end;

    p76.Color = v78.Color;
    p76.Material = v78.Material;
    p76.MaterialVariant = v78.MaterialVariant;
    p76.Reflectance = v78.Reflectance;

    return true;
end;

function u1.pickFriends(p79, u80, p81) -- Line: 380
    local u82 = {};

    if u80 then
        u82 = p79.getFriends(u80) or u82;

        if #u82 == 0 then
            pcall(function() -- Line: 388
                -- upvalues: u80 (copy), u82 (ref)
                local FriendsAsync = game:GetService("Players"):GetFriendsAsync(u80.UserId);

                while true do
                    for _, v in ipairs(FriendsAsync:GetCurrentPage()) do
                        table.insert(u82, v.Id);
                    end;

                    if FriendsAsync.IsFinished then
                        return;
                    end;

                    FriendsAsync:AdvanceToNextPageAsync();
                end;
            end);

            if #u82 > 0 and u80.Parent then
                p79.friendslistCache[u80] = table.clone(u82);
            end;
        end;
    end;

    local v83 = {};

    for i = 1, p81 do
        local v84;

        if #u82 > 0 then
            table.insert(v83, table.remove(u82, math.random(#u82)));
            v84 = i;
        else
            table.insert(v83, u80 and (u80.UserId or 0) or 0);
            v84 = i;
        end;
    end;

    return v83;
end;

function u1.callFriends(u85, u86, u87, p88, u89, u90, u91, u92) -- Line: 416
    -- upvalues: u1 (copy)
    local Accessory = Instance.new("Accessory");
    Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
    Accessory:SetAttribute("EmoteProperty", true);
    Accessory:SetAttribute("FriendAnimations", table.concat(u92, ","));
    table.insert(p88, Accessory);
    local u93 = false;
    Accessory.Destroying:Once(function() -- Line: 423
        -- upvalues: u93 (ref)
        u93 = true;
    end);
    task.spawn(function() -- Line: 426
        -- upvalues: u1 (ref), u85 (copy), u87 (copy), u92 (copy), u93 (ref), u89 (copy), u86 (copy), Accessory (copy), u90 (copy), u91 (copy)
        local v94 = u1.pickFriends(u85, u87, #u92);

        if u93 or (u89.interrupted or not u86.Parent) then
            return;
        end;

        Accessory:SetAttribute("Friends", table.concat(v94, ","));
        Accessory.Parent = u86;
        game.ReplicatedStorage.Replication:FireAllClients({
            Type = "ReplicateEmoteVfx",
            Character = u86,
            vfxName = u90,
            AnimSent = u91,
            RealBind = Accessory
        });
    end);

    return Accessory;
end;

return u1;