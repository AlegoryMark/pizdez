-- ModuleScript: Disrespect
-- Path: ReplicatedStorage/Emotes/Defs/Disrespect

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

local function loadTrack(p7, p8) -- Line: 38
    -- upvalues: own (copy)
    local v9 = p7.play(p8);
    v9.Priority = Enum.AnimationPriority.Action4;
    own(p7.cleanup, v9);

    return v9;
end;

local function sound(p10) -- Line: 45
    -- upvalues: own (copy)
    local v11 = p10.asset.Sound:Clone();
    v11.Name = "BatchEmoteSound";
    v11.Looped = false;
    v11.Parent = p10.char:FindFirstChild("Torso") or p10.char.HumanoidRootPart;
    own(p10.cleanup, v11);

    return v11;
end;

local function softSettle(p12, p13) -- Line: 54
    -- upvalues: TweenService (copy)
    local v14;

    if p12 then
        v14 = p12:FindFirstChild("HumanoidRootPart");
    else
        v14 = p12;
    end;

    local v15;

    if p12 then
        v15 = p12:FindFirstChild("Torso");
    else
        v15 = p12;
    end;

    local v16;

    if p12 then
        v16 = p12:FindFirstChildOfClass("Humanoid");
    else
        v16 = p12;
    end;

    local u17;

    if v14 then
        u17 = v14:FindFirstChild("RootJoint");
    else
        u17 = v14;
    end;

    if not (v14 and (v15 and (v16 and (p12.Parent and (u17 and (u17:IsA("Motor6D") and (u17.Enabled and (u17.Part0 == v14 and u17.Part1 == v15)))))))) then
        return nil;
    end;

    local Attribute = u17:GetAttribute("RestC0");

    if typeof(Attribute) ~= "CFrame" then
        Attribute = u17.C0;
    end;

    local Weld = Instance.new("Weld");
    Weld.Name = "SettleHold";
    Weld.Part0 = v14;
    Weld.Part1 = v15;
    Weld.C1 = u17.C1;
    Weld.C0 = v14.CFrame:ToObjectSpace(v15.CFrame) * u17.C1;
    local MaxVelocity = u17.MaxVelocity;
    u17.MaxVelocity = 1000;
    local Accessory = Instance.new("Accessory");
    Accessory.Name = "RootAnchor";
    Accessory.Parent = p12;
    v14.Anchored = true;
    Weld.Parent = v14;
    u17.Enabled = false;
    u17.C0 = Attribute;
    u17:SetAttribute("RestC0", nil);
    local v18 = v16:FindFirstChildOfClass("Animator");

    if v18 then
        for _, v in ipairs(v18:GetPlayingAnimationTracks()) do
            if v.Priority.Value >= Enum.AnimationPriority.Action.Value then
                v:Stop(p13);
            end;
        end;
    end;

    TweenService:Create(Weld, TweenInfo.new(p13, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        C0 = Attribute
    }):Play();

    return function() -- Line: 90
        -- upvalues: u17 (copy), Weld (copy), Accessory (copy), MaxVelocity (copy)
        if u17.Parent then
            u17.Enabled = true;
        end;

        Weld:Destroy();
        Accessory:Destroy();
        task.delay(0.5, function() -- Line: 96
            -- upvalues: u17 (ref), MaxVelocity (ref)
            if u17.Parent then
                u17.MaxVelocity = MaxVelocity;
            end;
        end);
    end;
end;

local function softSettlePair(p19, p20) -- Line: 104
    -- upvalues: softSettle (copy)
    local v21 = {};

    for _, v in ipairs(p19) do
        local success, result = pcall(softSettle, v, p20);

        if success and result then
            v21[#v21 + 1] = result;
        end;
    end;

    if #v21 > 0 then
        task.wait((math.max(p20, 0.5)));
    end;

    for _, v in ipairs(v21) do
        pcall(v);
    end;
end;

local function invitation(u22) -- Line: 120
    -- upvalues: CollectionService (copy), own (copy), RunService (copy)
    local char = u22.char;
    local os_clock_ret = os.clock();
    local DoingEmote = char:FindFirstChild("DoingEmote");
    u22.ready = false;

    if DoingEmote then
        CollectionService:RemoveTag(DoingEmote, "interactableEmote");
        CollectionService:RemoveTag(DoingEmote, "BatchPair_Disrespect");
    end;

    own(u22.cleanup, RunService.Heartbeat:Connect(function() -- Line: 129
        -- upvalues: u22 (copy), os_clock_ret (copy), DoingEmote (copy), CollectionService (ref)
        if u22.ready or (u22.intcheck.interrupted or u22.track.Length <= 0) then
            return;
        end;

        local v23 = u22.track.Length - 0.025;

        if os.clock() - os_clock_ret < v23 then
            return;
        end;

        u22.track.TimePosition = math.min(v23, u22.track.Length - 0.001);
        u22.track:AdjustSpeed(0);
        u22.ready = true;

        if DoingEmote and DoingEmote.Parent then
            CollectionService:AddTag(DoingEmote, "BatchPair_Disrespect");
            CollectionService:AddTag(DoingEmote, "interactableEmote");
        end;
    end));
end;

local function startPair(u24, u25) -- Line: 147
    -- upvalues: u1 (copy), startPair (copy), own (copy), softSettlePair (copy), RunService (copy)
    local u26 = u1[u24];
    local u27 = u1[u25];

    if not (u26 and (u27 and not (u26.pair or u27.pair))) then
        return;
    end;

    if not u26.ready then
        if u26.pending then
            return;
        end;

        u26.pending = u25;
        u27.track:AdjustSpeed(0);
        u27.track.TimePosition = 0;
        task.spawn(function() -- Line: 159
            -- upvalues: u26 (copy), u27 (copy), u1 (ref), u24 (copy), u25 (copy), startPair (ref)
            repeat
                task.wait();
            until u26.ready or (u26.intcheck.interrupted or (u27.intcheck.interrupted or (u1[u24] ~= u26 or u1[u25] ~= u27)));

            u26.pending = nil;

            if u26.ready and not (u26.intcheck.interrupted or (u27.intcheck.interrupted or (u1[u24] ~= u26 or u1[u25] ~= u27))) then
                startPair(u24, u25);

                return;
            end;

            if not u27.intcheck.interrupted then
                u27.intcheck();
            end;
        end);

        return;
    end;

    local u28 = {
        finished = false,
        connections = {},
        saved = {},
        partnerStart = u25.HumanoidRootPart.CFrame
    };
    u26.pair = u28;
    u27.pair = u28;

    local function syncPartner() -- Line: 174
        -- upvalues: u24 (copy), u25 (copy), u28 (copy)
        local HumanoidRootPart = u24:FindFirstChild("HumanoidRootPart");
        local HumanoidRootPart2 = u25:FindFirstChild("HumanoidRootPart");

        if u28.offset and (HumanoidRootPart and HumanoidRootPart2) then
            HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u28.offset;
        end;
    end;

    local function holdPartner() -- Line: 180
        -- upvalues: u28 (copy), own (ref), u27 (copy), u25 (copy)
        if not u28.glide then
            return;
        end;

        u28.glide = false;
        local v29 = own(u27.cleanup, Instance.new("Accessory"));
        v29.Name = "RootAnchor";
        v29.Parent = u25;
        local anchor = u28.anchor;
        u28.anchor = v29;

        if anchor then
            anchor:Destroy();
        end;
    end;

    local function finish() -- Line: 194
        -- upvalues: u28 (copy), u24 (copy), u25 (copy), own (ref), u27 (copy), softSettlePair (ref), u26 (copy)
        if u28.finished then
            return;
        end;

        u28.finished = true;

        if u28.offset then
            local HumanoidRootPart = u24:FindFirstChild("HumanoidRootPart");
            local HumanoidRootPart2 = u25:FindFirstChild("HumanoidRootPart");

            if u28.offset and (HumanoidRootPart and HumanoidRootPart2) then
                HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u28.offset;
            end;

            if u28.glide then
                u28.glide = false;
                local v30 = own(u27.cleanup, Instance.new("Accessory"));
                v30.Name = "RootAnchor";
                v30.Parent = u25;
                local anchor = u28.anchor;
                u28.anchor = v30;

                if anchor then
                    anchor:Destroy();
                end;
            end;
        end;

        softSettlePair({ u24, u25 }, 0.35);

        if u28.offset and u28.anchor then
            u28.anchor:Destroy();
        end;

        for _, v in ipairs(u28.connections) do
            v:Disconnect();
        end;

        for _, v in ipairs({ u26, u27 }) do
            v.intcheck();
        end;

        for i, v in pairs(u28.saved) do
            if i.Parent then
                i.CollisionGroup = v.group;

                if v.anchored ~= nil then
                    i.Anchored = v.anchored;
                end;
            end;
        end;
    end;

    for _, v in ipairs({ u26, u27 }) do
        local char = v.char;
        local HumanoidRootPart = char.HumanoidRootPart;
        local v31 = v;

        for _, descendant in ipairs(char:GetDescendants()) do
            if descendant:IsA("BasePart") then
                u28.saved[descendant] = {
                    group = descendant.CollisionGroup
                };
                descendant.CollisionGroup = "nocol";
            end;
        end;

        u28.saved[HumanoidRootPart].anchored = HumanoidRootPart.Anchored;
        HumanoidRootPart.Anchored = true;
        local v32 = own(v31.cleanup, Instance.new("Accessory"));
        v32.Name = "RootAnchor";
        v32.Parent = char;

        if v31 == u27 then
            u28.anchor = v32;
        end;

        local DoingEmote = char:FindFirstChild("DoingEmote");

        if not DoingEmote then
            finish();

            return;
        end;

        table.insert(u28.connections, DoingEmote.Destroying:Connect(finish));
        table.insert(u28.connections, char.Humanoid.Died:Connect(finish));
        table.insert(u28.connections, char.AncestryChanged:Connect(function() -- Line: 246
            -- upvalues: char (copy), finish (copy)
            if not char:IsDescendantOf(workspace) then
                finish();
            end;
        end));
    end;

    u28.offset = u26.asset:GetAttribute("PartnerOffset");
    u28.glide = true;
    game.ReplicatedStorage.Replication:FireAllClients({
        Effect = "Smooth Grab",
        CanBypass = true,
        NoLook = true,
        Hit = u25,
        StartOffset = u25.HumanoidRootPart.CFrame,
        From = u24.HumanoidRootPart,
        Offset = u28.offset,
        Anchor = u28.anchor
    });
    task.delay(2, function() -- Line: 255
        -- upvalues: u28 (copy), u24 (copy), u25 (copy), own (ref), u27 (copy)
        if not u28.finished then
            local HumanoidRootPart = u24:FindFirstChild("HumanoidRootPart");
            local HumanoidRootPart2 = u25:FindFirstChild("HumanoidRootPart");

            if u28.offset and (HumanoidRootPart and HumanoidRootPart2) then
                HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u28.offset;
            end;

            if not u28.glide then
                return;
            end;

            u28.glide = false;
            local v33 = own(u27.cleanup, Instance.new("Accessory"));
            v33.Name = "RootAnchor";
            v33.Parent = u25;
            local anchor = u28.anchor;
            u28.anchor = v33;

            if anchor then
                anchor:Destroy();
            end;
        end;
    end);
    local v34 = u26.play(89265556316943);
    v34.Priority = Enum.AnimationPriority.Action4;
    own(u26.cleanup, v34);
    u26.action = v34;
    u26.action.Looped = true;
    u26.action:Play(0.16);

    if u26.track ~= u26.action then
        u26.track.TimePosition = math.max(0, u26.track.Length - 0.025);
        u26.track:AdjustSpeed(0);
        u26.track:AdjustWeight(0.001, 0.16);
    end;

    u27.track.Looped = true;
    u27.track.TimePosition = 0;
    u27.track:AdjustSpeed(1);
    u27.track:AdjustWeight(1, 0.16);
    u26.action.TimePosition = 0;
    local track = u27.track;
    u26.action.TimePosition = 0;
    track.TimePosition = 0;
    local v35 = u26.asset.Sound:Clone();
    v35.Name = "BatchEmoteSound";
    v35.Looped = false;
    v35.Parent = u26.char:FindFirstChild("Torso") or u26.char.HumanoidRootPart;
    own(u26.cleanup, v35);
    v35.TimePosition = 0;
    v35:Play();
    local u36 = false;
    local os_clock_ret = os.clock();
    task.delay(0.19, function() -- Line: 280
        -- upvalues: u28 (copy), u26 (copy)
        if not u28.finished and u26.track ~= u26.action then
            u26.track:AdjustSpeed(0);
            u26.track:AdjustWeight(0.001, 0);
        end;
    end);
    table.insert(u28.connections, RunService.PreAnimation:Connect(function(p37) -- Line: 286
        -- upvalues: u28 (copy), u26 (copy), u36 (ref), os_clock_ret (ref), u27 (copy), own (ref)
        if u28.finished or u26.action.Length <= 0 then
            return;
        end;

        if u36 then
            if u26.loop.Length > 0 and u27.loop.Length > 0 then
                local v38 = (os.clock() - os_clock_ret) % u26.loop.Length;

                if math.abs(u26.loop.TimePosition - v38) > 0.12 then
                    u26.loop.TimePosition = v38;
                end;

                if u27.loop.Length - 0.08 <= v38 then
                    u27.loop:AdjustSpeed(0);

                    if not u28.partnerHeld then
                        u28.partnerHeld = true;
                        u27.loop.TimePosition = u27.loop.Length - 0.001;

                        return;
                    end;
                else
                    u28.partnerHeld = false;
                    u27.loop:AdjustSpeed(1);

                    if math.abs(u27.loop.TimePosition - v38) > 0.12 then
                        u27.loop.TimePosition = v38;
                    end;
                end;
            end;

            return;
        end;

        local v39 = os.clock() - os_clock_ret;
        local math_min_ret = math.min(v39, u26.action.Length - 0.001);

        if math.abs(u26.action.TimePosition - math_min_ret) > 0.12 then
            u26.action.TimePosition = math_min_ret;
        end;

        local math_max_ret = math.max(0, u27.track.Length - 0.001);
        local math_min_ret2 = math.min(math_min_ret, math_max_ret);

        if math.abs(u27.track.TimePosition - math_min_ret2) > 0.12 then
            u27.track.TimePosition = math_min_ret2;
        end;

        if os.clock() - os_clock_ret < u26.action.Length - math.max(p37, 0.08) then
            return;
        end;

        u26.action.TimePosition = u26.action.Length - 0.001;
        u27.track.TimePosition = math.max(0, u27.track.Length - 0.001);
        u26.action:AdjustSpeed(0);
        u27.track:AdjustSpeed(0);
        u36 = true;
        u26.action:AdjustSpeed(0);
        u26.action:AdjustWeight(0.001, 0.16);
        u27.track:AdjustSpeed(0);
        u27.track:AdjustWeight(0.001, 0.16);
        local v40 = u26;
        local v41 = v40.play(126020667461813);
        v41.Priority = Enum.AnimationPriority.Action4;
        own(v40.cleanup, v41);
        u26.loop = v41;
        local v42 = u27;
        local v43 = v42.play(106434847110237);
        v43.Priority = Enum.AnimationPriority.Action4;
        own(v42.cleanup, v43);
        u27.loop = v43;
        local loop = u27.loop;
        u26.loop.Looped = true;
        loop.Looped = true;
        u26.loop:Play(0.16);
        u27.loop:Play(0.16);
        local loop2 = u27.loop;
        u26.loop.TimePosition = 0;
        loop2.TimePosition = 0;
        os_clock_ret = os.clock();
        task.delay(0.19, function() -- Line: 318
            -- upvalues: u28 (ref), u26 (ref), u27 (ref)
            if not u28.finished then
                u26.action:AdjustWeight(0.001, 0);
                u27.track:AdjustWeight(0.001, 0);
            end;
        end);
    end));
end;

return function(p44, u45, p46, u47, p48, p49, u50) -- Line: 347
    -- upvalues: startPair (copy), u1 (copy), own (copy), invitation (copy)
    local props = p44.props;

    return {
        Animation = 88460073019323,
        AnimationTwo = 137069903418296,
        Looped = true,
        Stun = "Freeze",
        NoRotate = true,
        HideWeapon = true,
        Infinite = true,
        Tag = "BatchPair_Disrespect",
        Dual = {
            Freeze = false,
            DoBoth = false,
            AllowDead = false,
            IntroToLoop = true,
            NoRotate = (1 / 0),
            SyncWhenTagged = true,

            Callback = function(p51, p52) -- Line: 366, Name: Callback
                -- upvalues: startPair (ref)
                startPair(p52, p51);
            end
        },

        Startup = function(p53, p54, p55, p56, p57) -- Line: 370, Name: Startup
            -- upvalues: u45 (copy), props (copy), u50 (copy), u1 (ref), own (ref), u47 (copy), invitation (ref)
            local u58 = {
                name = "Disrespect",
                char = u45,
                track = p54,
                cleanup = p53,
                intcheck = p57,
                asset = props.Disrespect,
                play = u50
            };
            u1[u45] = u58;
            p54.Priority = Enum.AnimationPriority.Action4;
            own(p53, p54);
            own(p53, Instance.new("Accessory")).Destroying:Once(function() -- Line: 376
                -- upvalues: u1 (ref), u45 (ref), u58 (copy)
                if u1[u45] == u58 then
                    u1[u45] = nil;
                end;
            end);
            p54.Looped = true;

            if u47 then
                p54:AdjustSpeed(0);

                return;
            end;

            invitation(u58);
        end
    };
end;