-- ModuleScript: Wazaaapp
-- Path: ReplicatedStorage/Emotes/Defs/Wazaaapp

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local Wazaaapp = script.Parent.Parent.VFX.RealAssets.Wazaaapp;
local u1 = {
    Hat = true,
    Hair = true,
    Face = true,
    Neck = true,
    Eyebrow = true,
    Eyelash = true
};
local u2 = {
    HatAttachment = true,
    HairAttachment = true,
    FaceFrontAttachment = true,
    FaceCenterAttachment = true,
    NeckAttachment = true
};

local function stripHead(p3) -- Line: 12
    -- upvalues: u1 (copy), u2 (copy)
    local Head = p3:FindFirstChild("Head");

    if not Head then
        return;
    end;

    local FakeHead = p3:FindFirstChild("FakeHead");

    local function onHead(p4) -- Line: 18
        -- upvalues: Head (copy), FakeHead (copy)
        local Part0 = p4.Part0;
        local Part1 = p4.Part1;
        local v5;

        if Part0 == Head or Part1 == Head then
            v5 = true;
        else
            v5 = FakeHead and (Part0 == FakeHead and true or Part1 == FakeHead);
        end;

        return v5;
    end;

    for _, descendant in p3:GetDescendants() do
        if descendant:IsA("Accessory") and (descendant:FindFirstChild("Handle") and not descendant:GetAttribute("EmoteProperty")) then
            local v6 = u1[descendant.AccessoryType.Name];
            local v7 = descendant;

            for _, descendant2 in descendant:GetDescendants() do
                v6 = descendant2:IsA("Attachment") and u2[descendant2.Name] and true or v6;

                if descendant2:IsA("JointInstance") then
                    local Part0 = descendant2.Part0;
                    local Part1 = descendant2.Part1;
                    local v8;

                    if Part0 == Head or Part1 == Head then
                        v8 = true;
                    elseif FakeHead then
                        v8 = Part0 == FakeHead and true or Part1 == FakeHead;
                    else
                        v8 = FakeHead;
                    end;

                    if v8 then
                        v6 = true;
                    end;
                end;
            end;

            if v6 then
                v7:Destroy();
            end;
        end;
    end;

    for _, descendant in p3:GetDescendants() do
        if descendant:IsA("JointInstance") then
            local Part0 = descendant.Part0;
            local Part1 = descendant.Part1;
            local v9;

            if Part0 == Head or Part1 == Head then
                v9 = true;
            elseif FakeHead then
                v9 = Part0 == FakeHead and true or Part1 == FakeHead;
            else
                v9 = FakeHead;
            end;

            if v9 then
                local v10 = (descendant.Part0 == Head or descendant.Part0 == FakeHead) and descendant.Part1 or descendant.Part0;

                while v10 and v10.Parent ~= p3 do
                    v10 = v10.Parent;
                end;

                if v10 and (v10:IsA("Model") and (v10.Name ~= "WazaaappMask" and not v10:GetAttribute("EmoteProperty"))) then
                    v10:Destroy();
                end;
            end;
        end;
    end;
end;

local function putOnMask(p11) -- Line: 52
    -- upvalues: stripHead (copy), Wazaaapp (copy)
    local Head = p11:FindFirstChild("Head");

    if Head then
        stripHead(p11);
        local v12 = Wazaaapp.Mask:Clone();
        v12.Name = "WazaaappMask";
        local RootPart = v12.RootPart;
        local Attribute = v12:GetAttribute("Offset");
        v12:PivotTo(Head.CFrame * Attribute * RootPart.CFrame:ToObjectSpace(v12:GetPivot()));
        local Weld = Instance.new("Weld");
        Weld.Part0 = Head;
        Weld.Part1 = RootPart;
        Weld.C0 = Attribute;
        Weld.Parent = RootPart;
        v12.Parent = p11;

        return v12;
    end;
end;

local function putOnAura(p13, p14) -- Line: 70
    -- upvalues: Wazaaapp (copy)
    local v15 = Wazaaapp.Aura:Clone();
    local v16 = {};

    for _, child in v15.Limbs:GetChildren() do
        local v17 = p13:FindFirstChild(child.Name);

        for _, v in v17 and child:GetChildren() or {} do
            v.Parent = v17;
            table.insert(v16, v);
        end;
    end;

    local Model = Instance.new("Model");
    Model.Name = "WazaaappAura";

    for _, child in v15.Parts:GetChildren() do
        local Attribute = child:GetAttribute("Offset");
        child.CFrame = p14.CFrame * Attribute;
        local Weld = Instance.new("Weld");
        Weld.Part0 = p14;
        Weld.Part1 = child;
        Weld.C0 = Attribute;
        Weld.Parent = child;
        child.Parent = Model;
    end;

    Model.Parent = p13;
    table.insert(v16, Model);
    v15:Destroy();
    local table_clone_ret = table.clone(v16);
    task.delay(20, function() -- Line: 94
        -- upvalues: table_clone_ret (copy)
        for _, v in table_clone_ret do
            if v and v.Parent then
                v:Destroy();
            end;
        end;
    end);

    return v16;
end;

local u18 = setmetatable({}, {
    __mode = "k"
});

local function transform(p19) -- Line: 106
    -- upvalues: u18 (copy), putOnAura (copy), putOnMask (copy)
    local HumanoidRootPart = p19:FindFirstChild("HumanoidRootPart");
    local v20 = p19:FindFirstChildOfClass("Humanoid");

    if not (HumanoidRootPart and (v20 and not u18[p19])) then
        return;
    end;

    u18[p19] = true;
    local u21 = putOnAura(p19, HumanoidRootPart);
    table.insert(u21, putOnMask(p19));
    v20.Died:Once(function() -- Line: 115
        -- upvalues: u21 (copy)
        for _, v in u21 do
            v:Destroy();
        end;
    end);
end;

return function(p22, u23, p24, p25, p26, p27, p28) -- Line: 122
    -- upvalues: Wazaaapp (copy), transform (copy), TweenService (copy), Debris (copy)
    return {
        Animation = 129838948969365,
        Looped = false,
        HideWeapon = true,
        Stun = "Freeze",
        NoRotate = true,

        Startup = function(p29, u30) -- Line: 130, Name: Startup
            -- upvalues: u23 (copy), Wazaaapp (ref), transform (ref), TweenService (ref), Debris (ref)
            local HumanoidRootPart = u23:FindFirstChild("HumanoidRootPart");

            if not HumanoidRootPart then
                return;
            end;

            local u31 = Wazaaapp.Phone:Clone();
            u31:SetAttribute("EmoteProperty", true);
            local RootPart = u31.RootPart;
            RootPart.Anchored = false;
            local Attribute = u31:GetAttribute("Offset");
            u31:PivotTo(HumanoidRootPart.CFrame * Attribute * RootPart.CFrame:ToObjectSpace(u31:GetPivot()));
            local Weld = Instance.new("Weld");
            Weld.Part0 = HumanoidRootPart;
            Weld.Part1 = RootPart;
            Weld.C0 = Attribute;
            Weld.Parent = RootPart;
            u31.Parent = u23;
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
            Accessory:SetAttribute("EmoteProperty", true);
            table.insert(p29, Accessory);
            Accessory.Parent = u23;
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://72785366567526";
            local u32 = u31.AnimationController.Animator:LoadAnimation(Animation);
            u32.Looped = false;
            u32.Priority = Enum.AnimationPriority.Action4;
            u32:Play(0);
            local u33 = false;
            task.spawn(function() -- Line: 161
                -- upvalues: u32 (copy), Accessory (copy), u30 (copy), transform (ref), u23 (ref), u33 (ref)
                while u32.Length == 0 and Accessory.Parent do
                    task.wait();
                end;

                if not Accessory.Parent then
                    return;
                end;

                u32.TimePosition = u30.TimePosition;
                task.wait(6.28 - u30.TimePosition);

                if not Accessory.Parent then
                    return;
                end;

                transform(u23);
                task.wait(u32.Length - u30.TimePosition - 0.03);

                if Accessory.Parent then
                    u32:AdjustSpeed(0);
                    u33 = true;
                end;
            end);
            Accessory.Destroying:Once(function() -- Line: 181
                -- upvalues: u33 (ref), u31 (copy), TweenService (ref), Debris (ref)
                task.delay(u33 and 0.7 or 0, function() -- Line: 182
                    -- upvalues: u31 (ref), TweenService (ref), Debris (ref)
                    local TweenInfo_new_ret = TweenInfo.new(0.25);

                    for _, descendant in u31:GetDescendants() do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            TweenService:Create(descendant, TweenInfo_new_ret, {
                                Transparency = 1
                            }):Play();
                        end;
                    end;

                    Debris:AddItem(u31, 0.35);
                end);
            end);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Wazaaapp",
                AnimSent = 129838948969365,
                Character = u23,
                RealBind = Accessory
            });
        end
    };
end;