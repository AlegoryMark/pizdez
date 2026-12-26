-- ModuleScript: Surprise!
-- Path: ReplicatedStorage/Emotes/Defs/Surprise!

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local TweenService = game:GetService("TweenService");
local u1 = setmetatable({}, {
    __mode = "k"
});
local u2 = setmetatable({}, {
    __mode = "k"
});

local function own(p3, u4) -- Line: 8
    -- upvalues: u2 (copy)
    if typeof(u4) ~= "Instance" or not u4:IsA("AnimationTrack") then
        if typeof(u4) == "Instance" then
            u4:SetAttribute("EmoteProperty", true);
        end;

        table.insert(p3, u4);

        return u4;
    end;

    for i = #p3, 1, -1 do
        local v5;

        if p3[i] == u4 then
            table.remove(p3, i);
            v5 = i;
        else
            v5 = i;
        end;
    end;

    local v6 = u2[p3];

    if not v6 then
        v6 = {};
        u2[p3] = v6;
    end;

    if v6[u4] then
        return u4;
    end;

    v6[u4] = true;
    local Accessory = Instance.new("Accessory");
    Accessory.Destroying:Once(function() -- Line: 25
        -- upvalues: u4 (copy)
        u4:AdjustSpeed(0);
        u4:Stop(0.3);
    end);
    table.insert(p3, Accessory);

    return u4;
end;

local function fadeProps(p7, p8, p9) -- Line: 38
    -- upvalues: TweenService (copy)
    if not (p7 and (p7.Parent and not p7:GetAttribute(p8))) then
        return;
    end;

    p7:SetAttribute(p8, workspace:GetServerTimeNow());

    for _, descendant in ipairs(p7:GetDescendants()) do
        if ((p8 ~= "ChessScatterFade" or descendant.Name == "Board") and true or (descendant.Name:match("^White_") or descendant.Name:match("^Black_"))) and (descendant:IsA("BasePart") or (descendant:IsA("Decal") or descendant:IsA("Texture"))) then
            TweenService:Create(descendant, TweenInfo.new(p9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Transparency = 1
            }):Play();
        end;
    end;
end;

local function loadTrack(p10, p11) -- Line: 51
    -- upvalues: own (copy)
    local v12 = p10.play(p11);
    v12.Priority = Enum.AnimationPriority.Action4;
    own(p10.cleanup, v12);

    return v12;
end;

local function sound(p13) -- Line: 58
    -- upvalues: own (copy)
    local v14 = p13.asset.Sound:Clone();
    v14.Name = "BatchEmoteSound";
    v14.Looped = false;
    v14.Parent = p13.char:FindFirstChild("Torso") or p13.char.HumanoidRootPart;
    own(p13.cleanup, v14);

    return v14;
end;

local function softSettle(p15, p16) -- Line: 67
    -- upvalues: TweenService (copy)
    local v17;

    if p15 then
        v17 = p15:FindFirstChild("HumanoidRootPart");
    else
        v17 = p15;
    end;

    local v18;

    if p15 then
        v18 = p15:FindFirstChild("Torso");
    else
        v18 = p15;
    end;

    local v19;

    if p15 then
        v19 = p15:FindFirstChildOfClass("Humanoid");
    else
        v19 = p15;
    end;

    local u20;

    if v17 then
        u20 = v17:FindFirstChild("RootJoint");
    else
        u20 = v17;
    end;

    if not (v17 and (v18 and (v19 and (p15.Parent and (u20 and (u20:IsA("Motor6D") and (u20.Enabled and (u20.Part0 == v17 and u20.Part1 == v18)))))))) then
        return nil;
    end;

    local Attribute = u20:GetAttribute("RestC0");

    if typeof(Attribute) ~= "CFrame" then
        Attribute = u20.C0;
    end;

    local Weld = Instance.new("Weld");
    Weld.Name = "SettleHold";
    Weld.Part0 = v17;
    Weld.Part1 = v18;
    Weld.C1 = u20.C1;
    Weld.C0 = v17.CFrame:ToObjectSpace(v18.CFrame) * u20.C1;
    local MaxVelocity = u20.MaxVelocity;
    u20.MaxVelocity = 1000;
    local Accessory = Instance.new("Accessory");
    Accessory.Name = "RootAnchor";
    Accessory.Parent = p15;
    v17.Anchored = true;
    Weld.Parent = v17;
    u20.Enabled = false;
    u20.C0 = Attribute;
    u20:SetAttribute("RestC0", nil);
    local v21 = v19:FindFirstChildOfClass("Animator");

    if v21 then
        for _, v in ipairs(v21:GetPlayingAnimationTracks()) do
            if v.Priority.Value >= Enum.AnimationPriority.Action.Value then
                v:Stop(p16);
            end;
        end;
    end;

    TweenService:Create(Weld, TweenInfo.new(p16, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        C0 = Attribute
    }):Play();

    return function() -- Line: 103
        -- upvalues: u20 (copy), Weld (copy), Accessory (copy), MaxVelocity (copy)
        if u20.Parent then
            u20.Enabled = true;
        end;

        Weld:Destroy();
        Accessory:Destroy();
        task.delay(0.5, function() -- Line: 109
            -- upvalues: u20 (ref), MaxVelocity (ref)
            if u20.Parent then
                u20.MaxVelocity = MaxVelocity;
            end;
        end);
    end;
end;

local function softSettlePair(p22, p23) -- Line: 117
    -- upvalues: softSettle (copy)
    local v24 = {};

    for _, v in ipairs(p22) do
        local success, result = pcall(softSettle, v, p23);

        if success and result then
            v24[#v24 + 1] = result;
        end;
    end;

    if #v24 > 0 then
        task.wait((math.max(p23, 0.5)));
    end;

    for _, v in ipairs(v24) do
        pcall(v);
    end;
end;

local function attach(p25) -- Line: 133
    -- upvalues: own (copy), fadeProps (copy)
    local char = p25.char;
    local u26 = {};

    local function register(p27) -- Line: 136
        -- upvalues: u26 (copy)
        p27:SetAttribute("EmoteProperty", true);
        table.insert(u26, p27);

        return p27;
    end;

    local Accessory = Instance.new("Accessory");
    Accessory:SetAttribute("EmoteProperty", true);
    table.insert(u26, Accessory);
    own(p25.cleanup, Instance.new("Accessory")).Destroying:Once(function() -- Line: 143
        -- upvalues: fadeProps (ref), Accessory (copy), u26 (copy)
        fadeProps(Accessory, "PairExitFade", 0.3);
        task.delay(0.4, function() -- Line: 145
            -- upvalues: u26 (ref)
            for _, v in ipairs(u26) do
                v:Destroy();
            end;
        end);
    end);
    Accessory.Name = "Surprise!Props";
    local v28 = p25.asset.Props:Clone();
    local v29 = char.HumanoidRootPart.CFrame * p25.asset:GetAttribute("SourceRoot"):Inverse();
    local v30 = {};

    for _, descendant in ipairs(v28:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.CFrame = v29 * descendant.CFrame;
            descendant.Anchored = false;
            descendant.Massless = true;
            descendant.CanCollide = false;
            descendant.CanTouch = false;
            descendant.CanQuery = false;
            v30[descendant:GetAttribute("ImportLinkId")] = descendant;
        end;
    end;

    v28.Parent = Accessory;

    for _, child in ipairs(p25.asset.Joints:GetChildren()) do
        local v31 = child:Clone();
        v31.Part0 = char[v31:GetAttribute("LimbName")];
        v31.Part1 = v30[v31:GetAttribute("LinkId")];
        v31.Parent = v31.Part0;
        v31:SetAttribute("EmoteProperty", true);
        table.insert(u26, v31);
    end;

    Accessory.Parent = char;
    p25.holder = Accessory;
    p25.prop = v28;

    for _, descendant in ipairs(v28:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.Transparency = 1;
        end;
    end;

    p25.reveal = v28:FindFirstChild("Coin", true);

    return Accessory;
end;

local function invitation(u32) -- Line: 183
    -- upvalues: CollectionService (copy), own (copy), RunService (copy)
    local char = u32.char;
    local os_clock_ret = os.clock();
    local DoingEmote = char:FindFirstChild("DoingEmote");
    u32.ready = false;

    if DoingEmote then
        CollectionService:RemoveTag(DoingEmote, "interactableEmote");
        CollectionService:RemoveTag(DoingEmote, "BatchPair_Surprise!");
    end;

    own(u32.cleanup, RunService.Heartbeat:Connect(function() -- Line: 192
        -- upvalues: u32 (copy), os_clock_ret (copy), DoingEmote (copy), CollectionService (ref)
        if u32.ready or (u32.intcheck.interrupted or u32.track.Length <= 0) then
            return;
        end;

        if os.clock() - os_clock_ret < 1.0333333333333334 then
            return;
        end;

        u32.track.TimePosition = math.min(1.0333333333333334, u32.track.Length - 0.001);
        u32.track:AdjustSpeed(0);
        u32.ready = true;

        if DoingEmote and DoingEmote.Parent then
            CollectionService:AddTag(DoingEmote, "BatchPair_Surprise!");
            CollectionService:AddTag(DoingEmote, "interactableEmote");
        end;
    end));
end;

local CFrame_new_ret = CFrame.new(
    0,
    -3.2165513038635254,
    0,
    -0.9998931884765625,
    -0.014615166001021862,
    8.741344004192797e-8,
    0.014615166001021862,
    -0.9998931884765625,
    -1.277698391533022e-9,
    8.742277657347586e-8,
    0,
    1
);

local function startPair(u33, u34) -- Line: 212
    -- upvalues: u1 (copy), startPair (copy), own (copy), softSettlePair (copy), CFrame_new_ret (copy), RunService (copy)
    local u35 = u1[u33];
    local u36 = u1[u34];

    if not (u35 and (u36 and not (u35.pair or u36.pair))) then
        return;
    end;

    if not u35.ready then
        if u35.pending then
            return;
        end;

        u35.pending = u34;
        u36.track:AdjustSpeed(0);
        u36.track.TimePosition = 0;
        task.spawn(function() -- Line: 224
            -- upvalues: u35 (copy), u36 (copy), u1 (ref), u33 (copy), u34 (copy), startPair (ref)
            repeat
                task.wait();
            until u35.ready or (u35.intcheck.interrupted or (u36.intcheck.interrupted or (u1[u33] ~= u35 or u1[u34] ~= u36)));

            u35.pending = nil;

            if u35.ready and not (u35.intcheck.interrupted or (u36.intcheck.interrupted or (u1[u33] ~= u35 or u1[u34] ~= u36))) then
                startPair(u33, u34);

                return;
            end;

            if not u36.intcheck.interrupted then
                u36.intcheck();
            end;
        end);

        return;
    end;

    local u37 = {
        finished = false,
        connections = {},
        saved = {},
        partnerStart = u34.HumanoidRootPart.CFrame
    };
    u35.pair = u37;
    u36.pair = u37;

    local function syncPartner() -- Line: 239
        -- upvalues: u33 (copy), u34 (copy), u37 (copy)
        local HumanoidRootPart = u33:FindFirstChild("HumanoidRootPart");
        local HumanoidRootPart2 = u34:FindFirstChild("HumanoidRootPart");

        if u37.offset and (HumanoidRootPart and HumanoidRootPart2) then
            HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u37.offset;
        end;
    end;

    local function holdPartner() -- Line: 245
        -- upvalues: u37 (copy), own (ref), u36 (copy), u34 (copy)
        if not u37.glide then
            return;
        end;

        u37.glide = false;
        local v38 = own(u36.cleanup, Instance.new("Accessory"));
        v38.Name = "RootAnchor";
        v38.Parent = u34;
        local anchor = u37.anchor;
        u37.anchor = v38;

        if anchor then
            anchor:Destroy();
        end;
    end;

    local function finish() -- Line: 259
        -- upvalues: u37 (copy), u33 (copy), u34 (copy), own (ref), u36 (copy), softSettlePair (ref), u35 (copy)
        if u37.finished then
            return;
        end;

        u37.finished = true;

        if u37.offset then
            local HumanoidRootPart = u33:FindFirstChild("HumanoidRootPart");
            local HumanoidRootPart2 = u34:FindFirstChild("HumanoidRootPart");

            if u37.offset and (HumanoidRootPart and HumanoidRootPart2) then
                HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u37.offset;
            end;

            if u37.glide then
                u37.glide = false;
                local v39 = own(u36.cleanup, Instance.new("Accessory"));
                v39.Name = "RootAnchor";
                v39.Parent = u34;
                local anchor = u37.anchor;
                u37.anchor = v39;

                if anchor then
                    anchor:Destroy();
                end;
            end;
        end;

        softSettlePair({ u33, u34 }, 0.35);

        if u37.offset and u37.anchor then
            u37.anchor:Destroy();
        end;

        for _, v in ipairs(u37.connections) do
            v:Disconnect();
        end;

        for _, v in ipairs({ u35, u36 }) do
            v.intcheck();
        end;

        for i, v in pairs(u37.saved) do
            if i.Parent then
                i.CollisionGroup = v.group;

                if v.anchored ~= nil then
                    i.Anchored = v.anchored;
                end;
            end;
        end;
    end;

    for _, v in ipairs({ u35, u36 }) do
        local char = v.char;
        local HumanoidRootPart = char.HumanoidRootPart;
        local v40 = v;

        for _, descendant in ipairs(char:GetDescendants()) do
            if descendant:IsA("BasePart") then
                u37.saved[descendant] = {
                    group = descendant.CollisionGroup
                };
                descendant.CollisionGroup = "nocol";
            end;
        end;

        u37.saved[HumanoidRootPart].anchored = HumanoidRootPart.Anchored;
        HumanoidRootPart.Anchored = true;
        local v41 = own(v40.cleanup, Instance.new("Accessory"));
        v41.Name = "RootAnchor";
        v41.Parent = char;

        if v40 == u36 then
            u37.anchor = v41;
        end;

        local DoingEmote = char:FindFirstChild("DoingEmote");

        if not DoingEmote then
            finish();

            return;
        end;

        table.insert(u37.connections, DoingEmote.Destroying:Connect(finish));
        table.insert(u37.connections, char.Humanoid.Died:Connect(finish));
        table.insert(u37.connections, char.AncestryChanged:Connect(function() -- Line: 311
            -- upvalues: char (copy), finish (copy)
            if not char:IsDescendantOf(workspace) then
                finish();
            end;
        end));
    end;

    u37.offset = u35.asset:GetAttribute("PartnerOffset");
    local RootJoint = u34.HumanoidRootPart:FindFirstChild("RootJoint");

    if RootJoint then
        local Attribute = RootJoint:GetAttribute("RestC0");

        if typeof(Attribute) ~= "CFrame" then
            Attribute = RootJoint.C0;
        end;

        RootJoint:SetAttribute("RestC0", Attribute);
        u37.offset = u37.offset * Attribute * CFrame_new_ret * Attribute:Inverse();
        RootJoint.C0 = Attribute * CFrame_new_ret:Inverse();
    end;

    u37.glide = true;
    game.ReplicatedStorage.Replication:FireAllClients({
        Effect = "Smooth Grab",
        CanBypass = true,
        NoLook = true,
        Hit = u34,
        StartOffset = u34.HumanoidRootPart.CFrame,
        From = u33.HumanoidRootPart,
        Offset = u37.offset,
        Anchor = u37.anchor
    });
    task.delay(2, function() -- Line: 330
        -- upvalues: u37 (copy), u33 (copy), u34 (copy), own (ref), u36 (copy)
        if not u37.finished then
            local HumanoidRootPart = u33:FindFirstChild("HumanoidRootPart");
            local HumanoidRootPart2 = u34:FindFirstChild("HumanoidRootPart");

            if u37.offset and (HumanoidRootPart and HumanoidRootPart2) then
                HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u37.offset;
            end;

            if not u37.glide then
                return;
            end;

            u37.glide = false;
            local v42 = own(u36.cleanup, Instance.new("Accessory"));
            v42.Name = "RootAnchor";
            v42.Parent = u34;
            local anchor = u37.anchor;
            u37.anchor = v42;

            if anchor then
                anchor:Destroy();
            end;
        end;
    end);
    local v43 = u35.play(131183346035063);
    v43.Priority = Enum.AnimationPriority.Action4;
    own(u35.cleanup, v43);
    u35.action = v43;
    u35.action.Looped = true;
    u35.action:Play(0.16);

    if u35.track ~= u35.action then
        u35.track.TimePosition = math.max(0, u35.track.Length - 0.025);
        u35.track:AdjustSpeed(0);
        u35.track:AdjustWeight(0.001, 0.16);
    end;

    u36.track.Looped = true;
    u36.track.TimePosition = 0;
    u36.track:AdjustSpeed(1);
    u36.track:AdjustWeight(1, 0.16);
    u35.action.TimePosition = 0;
    local track = u36.track;
    u35.action.TimePosition = 1.0333333333333334;
    track.TimePosition = 1.0333333333333334;
    local v44 = u35.asset.Sound:Clone();
    v44.Name = "BatchEmoteSound";
    v44.Looped = false;
    v44.Parent = u35.char:FindFirstChild("Torso") or u35.char.HumanoidRootPart;
    own(u35.cleanup, v44);
    v44.TimePosition = 1.0333333333333334;
    v44:Play();
    local u45 = os.clock() - 1.0333333333333334;
    task.delay(0.19, function() -- Line: 355
        -- upvalues: u37 (copy), u35 (copy)
        if not u37.finished and u35.track ~= u35.action then
            u35.track:AdjustSpeed(0);
            u35.track:AdjustWeight(0.001, 0);
        end;
    end);
    table.insert(u37.connections, RunService.PreAnimation:Connect(function(p46) -- Line: 361
        -- upvalues: u37 (copy), u35 (copy), u45 (copy), u36 (copy), finish (copy)
        if u37.finished or u35.action.Length <= 0 then
            return;
        end;

        local v47 = os.clock() - u45;
        local math_min_ret = math.min(v47, u35.action.Length - 0.001);

        if math.abs(u35.action.TimePosition - math_min_ret) > 0.12 then
            u35.action.TimePosition = math_min_ret;
        end;

        if u35.reveal then
            u35.reveal.Transparency = math_min_ret >= 2.5833333 and math_min_ret < 5.6833333 and 0 or 1;
        end;

        local math_max_ret = math.max(0, u36.track.Length - 0.001);
        local math_min_ret2 = math.min(math_min_ret, math_max_ret);

        if math.abs(u36.track.TimePosition - math_min_ret2) > 0.12 then
            u36.track.TimePosition = math_min_ret2;
        end;

        if os.clock() - u45 < u35.action.Length - math.max(p46, 0.08) then
            return;
        end;

        u35.action.TimePosition = u35.action.Length - 0.001;
        u36.track.TimePosition = math.max(0, u36.track.Length - 0.001);
        u35.action:AdjustSpeed(0);
        u36.track:AdjustSpeed(0);
        finish();
    end));
end;

return function(p48, u49, p50, u51, p52, p53, u54) -- Line: 387
    -- upvalues: startPair (copy), u1 (copy), own (copy), attach (copy), invitation (copy)
    local props = p48.props;

    return {
        Animation = 131183346035063,
        AnimationTwo = 108025697005754,
        Looped = true,
        Stun = "Freeze",
        NoRotate = true,
        HideWeapon = true,
        Infinite = true,
        Tag = "BatchPair_Surprise!",
        Dual = {
            Freeze = false,
            DoBoth = false,
            AllowDead = false,
            IntroToLoop = true,
            NoRotate = (1 / 0),
            SyncWhenTagged = true,

            Callback = function(p55, p56) -- Line: 406, Name: Callback
                -- upvalues: startPair (ref)
                startPair(p56, p55);
            end
        },

        Startup = function(p57, p58, p59, p60, p61) -- Line: 410, Name: Startup
            -- upvalues: u49 (copy), props (copy), u54 (copy), u1 (ref), own (ref), u51 (copy), attach (ref), invitation (ref)
            local u62 = {
                name = "Surprise!",
                char = u49,
                track = p58,
                cleanup = p57,
                intcheck = p61,
                asset = props["Surprise!"],
                play = u54
            };
            u1[u49] = u62;
            p58.Priority = Enum.AnimationPriority.Action4;
            own(p57, p58);
            own(p57, Instance.new("Accessory")).Destroying:Once(function() -- Line: 416
                -- upvalues: u1 (ref), u49 (ref), u62 (copy)
                if u1[u49] == u62 then
                    u1[u49] = nil;
                end;
            end);
            p58.Looped = true;

            if u51 then
                p58:AdjustSpeed(0);

                return;
            end;

            local v63 = attach(u62);
            invitation(u62);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Surprise!",
                AnimSent = 131183346035063,
                Character = u49,
                RealBind = v63
            });
        end
    };
end;