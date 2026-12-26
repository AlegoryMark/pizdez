-- ModuleScript: Chess
-- Path: ReplicatedStorage/Emotes/Defs/Chess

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
    Accessory.Name = "ChessProps";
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

    return Accessory;
end;

local function invitation(u32) -- Line: 176
    -- upvalues: CollectionService (copy), own (copy), RunService (copy)
    local char = u32.char;
    local os_clock_ret = os.clock();
    local DoingEmote = char:FindFirstChild("DoingEmote");
    u32.ready = false;

    if DoingEmote then
        CollectionService:RemoveTag(DoingEmote, "interactableEmote");
        CollectionService:RemoveTag(DoingEmote, "BatchPair_Chess");
    end;

    own(u32.cleanup, RunService.Heartbeat:Connect(function() -- Line: 185
        -- upvalues: u32 (copy), os_clock_ret (copy), DoingEmote (copy), CollectionService (ref)
        if u32.ready or (u32.intcheck.interrupted or u32.track.Length <= 0) then
            return;
        end;

        local v33 = u32.track.Length - 0.025;

        if os.clock() - os_clock_ret < v33 then
            return;
        end;

        u32.track.TimePosition = math.min(v33, u32.track.Length - 0.001);
        u32.track:AdjustSpeed(0);
        u32.ready = true;

        if DoingEmote and DoingEmote.Parent then
            CollectionService:AddTag(DoingEmote, "BatchPair_Chess");
            CollectionService:AddTag(DoingEmote, "interactableEmote");
        end;
    end));
end;

local function startPair(u34, u35) -- Line: 203
    -- upvalues: u1 (copy), startPair (copy), own (copy), softSettlePair (copy), RunService (copy), fadeProps (copy)
    local u36 = u1[u34];
    local u37 = u1[u35];

    if not (u36 and (u37 and not (u36.pair or u37.pair))) then
        return;
    end;

    if not u36.ready then
        if u36.pending then
            return;
        end;

        u36.pending = u35;
        u37.track:AdjustSpeed(0);
        u37.track.TimePosition = 0;
        task.spawn(function() -- Line: 215
            -- upvalues: u36 (copy), u37 (copy), u1 (ref), u34 (copy), u35 (copy), startPair (ref)
            repeat
                task.wait();
            until u36.ready or (u36.intcheck.interrupted or (u37.intcheck.interrupted or (u1[u34] ~= u36 or u1[u35] ~= u37)));

            u36.pending = nil;

            if u36.ready and not (u36.intcheck.interrupted or (u37.intcheck.interrupted or (u1[u34] ~= u36 or u1[u35] ~= u37))) then
                startPair(u34, u35);

                return;
            end;

            if not u37.intcheck.interrupted then
                u37.intcheck();
            end;
        end);

        return;
    end;

    local u38 = {
        finished = false,
        connections = {},
        saved = {},
        partnerStart = u35.HumanoidRootPart.CFrame
    };
    u36.pair = u38;
    u37.pair = u38;

    local function syncPartner() -- Line: 230
        -- upvalues: u34 (copy), u35 (copy), u38 (copy)
        local HumanoidRootPart = u34:FindFirstChild("HumanoidRootPart");
        local HumanoidRootPart2 = u35:FindFirstChild("HumanoidRootPart");

        if u38.offset and (HumanoidRootPart and HumanoidRootPart2) then
            HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u38.offset;
        end;
    end;

    local function holdPartner() -- Line: 236
        -- upvalues: u38 (copy), own (ref), u37 (copy), u35 (copy)
        if not u38.glide then
            return;
        end;

        u38.glide = false;
        local v39 = own(u37.cleanup, Instance.new("Accessory"));
        v39.Name = "RootAnchor";
        v39.Parent = u35;
        local anchor = u38.anchor;
        u38.anchor = v39;

        if anchor then
            anchor:Destroy();
        end;
    end;

    local function finish() -- Line: 250
        -- upvalues: u38 (copy), u34 (copy), u35 (copy), own (ref), u37 (copy), softSettlePair (ref), u36 (copy)
        if u38.finished then
            return;
        end;

        u38.finished = true;

        if u38.offset then
            local HumanoidRootPart = u34:FindFirstChild("HumanoidRootPart");
            local HumanoidRootPart2 = u35:FindFirstChild("HumanoidRootPart");

            if u38.offset and (HumanoidRootPart and HumanoidRootPart2) then
                HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u38.offset;
            end;

            if u38.glide then
                u38.glide = false;
                local v40 = own(u37.cleanup, Instance.new("Accessory"));
                v40.Name = "RootAnchor";
                v40.Parent = u35;
                local anchor = u38.anchor;
                u38.anchor = v40;

                if anchor then
                    anchor:Destroy();
                end;
            end;
        end;

        softSettlePair({ u34, u35 }, 0.35);

        if u38.offset and u38.anchor then
            u38.anchor:Destroy();
        end;

        for _, v in ipairs(u38.connections) do
            v:Disconnect();
        end;

        for _, v in ipairs({ u36, u37 }) do
            v.intcheck();
        end;

        for i, v in pairs(u38.saved) do
            if i.Parent then
                i.CollisionGroup = v.group;

                if v.anchored ~= nil then
                    i.Anchored = v.anchored;
                end;
            end;
        end;
    end;

    for _, v in ipairs({ u36, u37 }) do
        local char = v.char;
        local HumanoidRootPart = char.HumanoidRootPart;
        local v41 = v;

        for _, descendant in ipairs(char:GetDescendants()) do
            if descendant:IsA("BasePart") then
                u38.saved[descendant] = {
                    group = descendant.CollisionGroup
                };
                descendant.CollisionGroup = "nocol";
            end;
        end;

        u38.saved[HumanoidRootPart].anchored = HumanoidRootPart.Anchored;
        HumanoidRootPart.Anchored = true;
        local v42 = own(v41.cleanup, Instance.new("Accessory"));
        v42.Name = "RootAnchor";
        v42.Parent = char;

        if v41 == u37 then
            u38.anchor = v42;
        end;

        local DoingEmote = char:FindFirstChild("DoingEmote");

        if not DoingEmote then
            finish();

            return;
        end;

        table.insert(u38.connections, DoingEmote.Destroying:Connect(finish));
        table.insert(u38.connections, char.Humanoid.Died:Connect(finish));
        table.insert(u38.connections, char.AncestryChanged:Connect(function() -- Line: 302
            -- upvalues: char (copy), finish (copy)
            if not char:IsDescendantOf(workspace) then
                finish();
            end;
        end));
    end;

    u38.offset = u36.asset:GetAttribute("PartnerOffset");
    u38.glide = true;
    game.ReplicatedStorage.Replication:FireAllClients({
        Effect = "Smooth Grab",
        CanBypass = true,
        NoLook = true,
        Hit = u35,
        StartOffset = u35.HumanoidRootPart.CFrame,
        From = u34.HumanoidRootPart,
        Offset = u38.offset,
        Anchor = u38.anchor
    });
    task.delay(2, function() -- Line: 311
        -- upvalues: u38 (copy), u34 (copy), u35 (copy), own (ref), u37 (copy)
        if not u38.finished then
            local HumanoidRootPart = u34:FindFirstChild("HumanoidRootPart");
            local HumanoidRootPart2 = u35:FindFirstChild("HumanoidRootPart");

            if u38.offset and (HumanoidRootPart and HumanoidRootPart2) then
                HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u38.offset;
            end;

            if not u38.glide then
                return;
            end;

            u38.glide = false;
            local v43 = own(u37.cleanup, Instance.new("Accessory"));
            v43.Name = "RootAnchor";
            v43.Parent = u35;
            local anchor = u38.anchor;
            u38.anchor = v43;

            if anchor then
                anchor:Destroy();
            end;
        end;
    end);
    local v44 = u36.play(139951007438463);
    v44.Priority = Enum.AnimationPriority.Action4;
    own(u36.cleanup, v44);
    u36.action = v44;
    u36.action.Looped = true;
    u36.action:Play(0.16);

    if u36.track ~= u36.action then
        u36.track.TimePosition = math.max(0, u36.track.Length - 0.025);
        u36.track:AdjustSpeed(0);
        u36.track:AdjustWeight(0.001, 0.16);
    end;

    u37.track.Looped = true;
    u37.track.TimePosition = 0;
    u37.track:AdjustSpeed(1);
    u37.track:AdjustWeight(1, 0.16);
    u36.action.TimePosition = 0;
    local track = u37.track;
    u36.action.TimePosition = 0;
    track.TimePosition = 0;
    local u45 = u36.asset.Sound:Clone();
    u45.Name = "BatchEmoteSound";
    u45.Looped = false;
    u45.Parent = u36.char:FindFirstChild("Torso") or u36.char.HumanoidRootPart;
    own(u36.cleanup, u45);
    u45.TimePosition = 0.8;
    u45:Play();
    local u46 = false;
    local os_clock_ret = os.clock();
    task.delay(0.19, function() -- Line: 336
        -- upvalues: u38 (copy), u36 (copy)
        if not u38.finished and u36.track ~= u36.action then
            u36.track:AdjustSpeed(0);
            u36.track:AdjustWeight(0.001, 0);
        end;
    end);
    table.insert(u38.connections, RunService.PreAnimation:Connect(function(p47) -- Line: 342
        -- upvalues: u38 (copy), u36 (copy), u46 (ref), os_clock_ret (ref), u37 (copy), own (ref), u45 (ref), fadeProps (ref), finish (copy)
        if u38.finished or u36.action.Length <= 0 then
            return;
        end;

        if u46 then
            if u36.loop.Length > 0 and u37.loop.Length > 0 then
                local v48 = os.clock() - os_clock_ret;

                if v48 >= 8 then
                    fadeProps(u36.holder, "ChessScatterFade", 0.28);
                end;

                if v48 >= 8.38 then
                    fadeProps(u36.holder, "PairExitFade", 0.3);
                end;

                if u36.loop.Length - math.max(p47, 0.08) <= v48 then
                    u36.loop.TimePosition = u36.loop.Length - 0.001;
                    u36.loop:AdjustSpeed(0);
                    u37.loop.TimePosition = u37.loop.Length - 0.001;
                    u37.loop:AdjustSpeed(0);
                    finish();

                    return;
                end;

                local math_min_ret = math.min(v48, u36.loop.Length - 0.001);

                if math.abs(u36.loop.TimePosition - math_min_ret) > 0.12 then
                    u36.loop.TimePosition = math_min_ret;
                end;

                if u37.loop.Length - 0.08 <= math_min_ret then
                    u37.loop:AdjustSpeed(0);

                    if not u38.partnerHeld then
                        u38.partnerHeld = true;
                        u37.loop.TimePosition = u37.loop.Length - 0.001;

                        return;
                    end;
                else
                    u38.partnerHeld = false;
                    u37.loop:AdjustSpeed(1);

                    if math.abs(u37.loop.TimePosition - math_min_ret) > 0.12 then
                        u37.loop.TimePosition = math_min_ret;
                    end;
                end;
            end;

            return;
        end;

        local v49 = os.clock() - os_clock_ret;
        local math_min_ret = math.min(v49, u36.action.Length - 0.001);

        if math.abs(u36.action.TimePosition - math_min_ret) > 0.12 then
            u36.action.TimePosition = math_min_ret;
        end;

        local math_max_ret = math.max(0, u37.track.Length - 0.001);
        local math_min_ret2 = math.min(math_min_ret, math_max_ret);

        if math.abs(u37.track.TimePosition - math_min_ret2) > 0.12 then
            u37.track.TimePosition = math_min_ret2;
        end;

        if os.clock() - os_clock_ret < u36.action.Length - math.max(p47, 0.08) then
            return;
        end;

        u36.action.TimePosition = u36.action.Length - 0.001;
        u37.track.TimePosition = math.max(0, u37.track.Length - 0.001);
        u36.action:AdjustSpeed(0);
        u37.track:AdjustSpeed(0);
        u46 = true;
        u36.action:AdjustSpeed(0);
        u36.action:AdjustWeight(0.001, 0.16);
        u37.track:AdjustSpeed(0);
        u37.track:AdjustWeight(0.001, 0.16);
        local v50 = u36;
        local v51 = v50.play(125307855047831);
        v51.Priority = Enum.AnimationPriority.Action4;
        own(v50.cleanup, v51);
        u36.loop = v51;
        local v52 = u37;
        local v53 = v52.play(123285459964664);
        v53.Priority = Enum.AnimationPriority.Action4;
        own(v52.cleanup, v53);
        u37.loop = v53;
        local loop = u37.loop;
        u36.loop.Looped = true;
        loop.Looped = true;
        u36.loop:Play(0.16);
        u37.loop:Play(0.16);
        local loop2 = u37.loop;
        u36.loop.TimePosition = 0;
        loop2.TimePosition = 0;
        os_clock_ret = os.clock();
        u45:Stop();
        local v54 = u36;
        local v55 = v54.asset.Sound:Clone();
        v55.Name = "BatchEmoteSound";
        v55.Looped = false;
        v55.Parent = v54.char:FindFirstChild("Torso") or v54.char.HumanoidRootPart;
        own(v54.cleanup, v55);
        u45 = v55;
        u45.TimePosition = 0.8;
        u45:Play();
        task.delay(0.19, function() -- Line: 378
            -- upvalues: u38 (ref), u36 (ref), u37 (ref)
            if not u38.finished then
                u36.action:AdjustWeight(0.001, 0);
                u37.track:AdjustWeight(0.001, 0);
            end;
        end);
    end));
end;

return function(p56, u57, p58, u59, p60, p61, u62) -- Line: 421
    -- upvalues: startPair (copy), u1 (copy), own (copy), attach (copy), invitation (copy)
    local props = p56.props;

    return {
        Animation = 135754435081750,
        AnimationTwo = 139680616346308,
        Looped = true,
        Stun = "Freeze",
        NoRotate = true,
        HideWeapon = true,
        Infinite = true,
        Tag = "BatchPair_Chess",
        Dual = {
            Freeze = false,
            DoBoth = false,
            AllowDead = false,
            IntroToLoop = true,
            NoRotate = (1 / 0),
            SyncWhenTagged = true,

            Callback = function(p63, p64) -- Line: 440, Name: Callback
                -- upvalues: startPair (ref)
                startPair(p64, p63);
            end
        },

        Startup = function(p65, p66, p67, p68, p69) -- Line: 444, Name: Startup
            -- upvalues: u57 (copy), props (copy), u62 (copy), u1 (ref), own (ref), u59 (copy), attach (ref), invitation (ref)
            local u70 = {
                name = "Chess",
                char = u57,
                track = p66,
                cleanup = p65,
                intcheck = p69,
                asset = props.Chess,
                play = u62
            };
            u1[u57] = u70;
            p66.Priority = Enum.AnimationPriority.Action4;
            own(p65, p66);
            own(p65, Instance.new("Accessory")).Destroying:Once(function() -- Line: 450
                -- upvalues: u1 (ref), u57 (ref), u70 (copy)
                if u1[u57] == u70 then
                    u1[u57] = nil;
                end;
            end);
            p66.Looped = true;

            if u59 then
                p66:AdjustSpeed(0);

                return;
            end;

            local v71 = attach(u70);
            invitation(u70);
            game.ReplicatedStorage.Replication:FireAllClients({
                Type = "ReplicateEmoteVfx",
                vfxName = "Chess",
                AnimSent = 135754435081750,
                Character = u57,
                RealBind = v71
            });
        end
    };
end;