-- ModuleScript: Hot Tub
-- Path: ReplicatedStorage/Emotes/Defs/Hot Tub

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = setmetatable({}, {
    __mode = "k"
});

local function own(p2, u3) -- Line: 4
    if typeof(u3) == "Instance" and u3:IsA("AnimationTrack") then
        local Accessory = Instance.new("Accessory");
        Accessory.Destroying:Once(function() -- Line: 7
            -- upvalues: u3 (copy)
            u3:Stop(0.15);
        end);
        table.insert(p2, Accessory);
    elseif typeof(u3) == "Instance" then
        u3:SetAttribute("EmoteProperty", true);
    end;

    table.insert(p2, u3);

    return u3;
end;

local function loadTrack(p4, p5) -- Line: 18
    -- upvalues: own (copy)
    local v6 = p4.play((tonumber(p5.AnimationId:match("%d+"))));
    v6.Priority = Enum.AnimationPriority.Action4;
    own(p4.cleanup, v6);

    return v6;
end;

local function sound(p7, p8, p9) -- Line: 25
    -- upvalues: own (copy)
    local u10 = p7.asset[p8]:Clone();
    u10.Name = "October_" .. p8;
    u10.Looped = p9 or false;
    u10.SoundGroup = game.SoundService:FindFirstChild("Sounds");
    u10.Parent = p7.char:FindFirstChild("Torso") or p7.char.HumanoidRootPart;
    own(p7.cleanup, u10);

    if not p9 then
        u10.Ended:Once(function() -- Line: 33
            -- upvalues: u10 (copy)
            u10:Destroy();
        end);
    end;

    return u10;
end;

local function holdRootJoint(p11) -- Line: 40
    local RootJoint = p11:FindFirstChild("RootJoint");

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
    Weld.Parent = p11;
    RootJoint.Enabled = false;
    task.delay(0.5, function() -- Line: 53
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

local function settle(p12) -- Line: 65
    -- upvalues: holdRootJoint (copy)
    local v13;

    if p12 then
        v13 = p12:FindFirstChild("HumanoidRootPart");
    else
        v13 = p12;
    end;

    local v14;

    if p12 then
        v14 = p12:FindFirstChild("Torso");
    else
        v14 = p12;
    end;

    local v15;

    if p12 then
        v15 = p12:FindFirstChildOfClass("Humanoid");
    else
        v15 = p12;
    end;

    if not (v13 and (v14 and (v15 and p12.Parent))) then
        return false;
    end;

    local v16 = v13.CFrame:ToObjectSpace(v14.CFrame);
    local v17 = v14.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v18 = v13.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v19;

    if v17.Magnitude > 0.3 and v18.Magnitude > 0.3 then
        v19 = v17.Unit:Dot(v18.Unit) < 0.9;
    else
        v19 = false;
    end;

    if Vector3.new(v16.X, 0, v16.Z).Magnitude < 0.75 and not v19 then
        return false;
    end;

    local Vector3_new_ret = Vector3.new(v14.Position.X, v13.Position.Y, v14.Position.Z);
    local v20 = v17.Magnitude > 0.3 and v17.Unit or (v18.Magnitude > 0.01 and v18.Unit or Vector3.new(0, 0, -1));
    holdRootJoint(v13);
    v13.CFrame = CFrame.lookAt(Vector3_new_ret, Vector3_new_ret + v20);
    local v21 = v15:FindFirstChildOfClass("Animator");

    if v21 then
        for _, v in ipairs(v21:GetPlayingAnimationTracks()) do
            if v.Priority.Value >= Enum.AnimationPriority.Action.Value then
                v:Stop(0);
            end;
        end;
    end;

    return true;
end;

local function settlePair(p22) -- Line: 94
    -- upvalues: settle (copy)
    local v23 = false;

    for _, v in ipairs(p22) do
        local success, result = pcall(settle, v);

        if success and result then
            v23 = true;
        end;
    end;

    if v23 then
        task.wait(0.15);
    end;
end;

local function pairUp(u24, u25) -- Line: 107
    -- upvalues: u1 (copy), settlePair (copy)
    local u26 = u1[u24];
    local u27 = u1[u25];

    if u26 and (u27 and not (u26.paired or u27.paired)) then
        u26.paired = true;
        u27.paired = true;
        local u28 = {};
        local u29 = {};
        local u30 = {};
        local u31 = {
            finished = false
        };

        local function finish() -- Line: 115
            -- upvalues: u31 (copy), settlePair (ref), u24 (copy), u25 (copy), u28 (copy), u26 (copy), u27 (copy), u1 (ref), u29 (copy), u30 (copy)
            if u31.finished then
                return;
            end;

            u31.finished = true;
            settlePair({ u24, u25 });

            for _, v in ipairs(u28) do
                v:Disconnect();
            end;

            for _, v in ipairs({ u26, u27 }) do
                u1[v.char] = nil;
                v.intcheck();
            end;

            for _, v in ipairs(u29) do
                v:Destroy();
            end;

            for i, v in pairs(u30) do
                if i.Parent then
                    i.CollisionGroup = v.group;

                    if v.anchored ~= nil then
                        i.Anchored = v.anchored;
                    end;
                end;
            end;
        end;

        u31.finish = finish;
        u31.connections = u28;

        for _, v in ipairs({ u26, u27 }) do
            local char = v.char;
            local HumanoidRootPart = char.HumanoidRootPart;
            local DoingEmote = char:FindFirstChild("DoingEmote");

            if not DoingEmote then
                finish();

                return;
            end;

            for _, descendant in ipairs(char:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    local v32 = {
                        group = descendant.CollisionGroup
                    };
                    local v33;

                    if descendant == HumanoidRootPart then
                        v33 = descendant.Anchored or nil;
                    else
                        v33 = nil;
                    end;

                    v32.anchored = v33;
                    u30[descendant] = v32;
                    descendant.CollisionGroup = "nocol";
                end;
            end;

            u30[HumanoidRootPart].anchored = HumanoidRootPart.Anchored;
            HumanoidRootPart.Anchored = true;
            table.insert(u29, shared.cfolder({
                Name = "RootAnchor",
                Parent = char
            }));
            table.insert(u28, DoingEmote.Destroying:Connect(finish));
            table.insert(u28, char.Humanoid.Died:Connect(finish));
            table.insert(u28, char.AncestryChanged:Connect(function() -- Line: 161
                -- upvalues: char (copy), finish (copy)
                if not char:IsDescendantOf(workspace) then
                    finish();
                end;
            end));
        end;

        u25.HumanoidRootPart.CFrame = u24.HumanoidRootPart.CFrame * u26.asset:GetAttribute("PartnerOffset");

        return u26, u27, u31;
    end;
end;

local function attach(p34, p35) -- Line: 171
    -- upvalues: own (copy)
    local char = p34.char;
    local asset = p34.asset;
    local v36 = own(p34.cleanup, Instance.new("Accessory"));
    v36.Name = p34.name .. "Props";
    local v37 = asset.Prop:Clone();
    v37.Name = p35;
    local v38 = asset.Joints:GetChildren()[1];
    local Attribute = v38:GetAttribute("SourceLimb");
    local v39 = char[v38:GetAttribute("LimbName")].CFrame * Attribute:Inverse();
    local Descendants = v37:GetDescendants();

    if v37:IsA("BasePart") then
        table.insert(Descendants, v37);
    end;

    local v40;

    if p34.name == "Run ones" then
        v40 = v37:FindFirstChild("Television");
    else
        v40 = false;
    end;

    if v40 then
        p34.hiddenTV = {};
    end;

    for _, v in ipairs(Descendants) do
        if v:IsA("BasePart") then
            v.CFrame = v39 * v.CFrame;
            v.Anchored = false;
            v.Massless = true;
            v.CanCollide = false;
            v.CanQuery = false;
            v.CanTouch = false;

            if v40 and v:IsDescendantOf(v40) then
                p34.hiddenTV[v] = v.Transparency;
                v.Transparency = 1;
            end;
        end;
    end;

    v37.Parent = v36;

    for _, child in ipairs(asset.Joints:GetChildren()) do
        local v41 = child:Clone();
        v41.Part0 = char[v41:GetAttribute("LimbName")];
        v41.Part1 = v37:FindFirstChild(v41:GetAttribute("PartName"), true);

        if v37:IsA("BasePart") and v37.Name == v41:GetAttribute("PartName") then
            v41.Part1 = v37;
        end;

        own(p34.cleanup, v41);
        v41.Parent = v41.Part0;
        p34.joints = p34.joints or {};
        table.insert(p34.joints, v41);
    end;

    v36.Parent = char;
    p34.holder = v36;
    p34.prop = v37;

    return v36, v37;
end;

local function startPair(p42, p43) -- Line: 218
    -- upvalues: pairUp (copy), own (copy), sound (copy), RunService (copy)
    local u44, u45, u46 = pairUp(p42, p43);

    if not u44 then
        return;
    end;

    local function start() -- Line: 223
        -- upvalues: u46 (copy), u44 (copy), u45 (copy), own (ref), sound (ref), RunService (ref)
        if u46.finished or (u44.intcheck.interrupted or u45.intcheck.interrupted) then
            return;
        end;

        if u44.waiting then
            u44.waiting:Stop(0.05);
        end;

        if u44.startSound and u44.startSound.Parent then
            u44.startSound:Stop();
        end;

        u44.track.Priority = Enum.AnimationPriority.Action3;
        u44.track:AdjustSpeed(0);
        u44.track:AdjustWeight(0.001, 0.05);
        local v47 = u44;
        local v48 = v47.play((tonumber(u44.asset.Accepted.AnimationId:match("%d+"))));
        v48.Priority = Enum.AnimationPriority.Action4;
        own(v47.cleanup, v48);
        u44.accepted = v48;
        local track = u45.track;
        u44.accepted.Looped = true;
        track.Looped = true;
        u44.accepted:Play(0.05);
        u45.track:AdjustWeight(1, 0.05);
        u45.track.TimePosition = 0;
        u45.track:AdjustSpeed(1);
        u44.bind:SetAttribute("Phase", "Accepted");
        u44.bind:SetAttribute("PhaseStarted", workspace:GetServerTimeNow());
        sound(u45, "PartnerSound"):Play();
        local u49 = 0;
        own(u44.cleanup, RunService.Heartbeat:Connect(function(p50) -- Line: 246
            -- upvalues: u46 (ref), u44 (ref), u45 (ref), u49 (ref), own (ref)
            if u46.finished or (u44.bind:GetAttribute("Phase") == "Idle" or u44.accepted.Length <= 0) then
                return;
            end;

            local track2 = u45.track;
            local TimePosition = track2.TimePosition;
            local v51 = TimePosition < u49;
            u49 = TimePosition;

            if track2.Length <= 0 or not v51 and TimePosition + p50 * 1.5 < track2.Length - 0.025 then
                return;
            end;

            if v51 then
                track2.TimePosition = track2.Length - 0.001;
            end;

            u45.track:AdjustSpeed(0);
            u45.track:AdjustWeight(0.001, 0.05);
            local v52 = u45;
            local v53 = v52.play((tonumber(u45.asset.PartnerIdle.AnimationId:match("%d+"))));
            v53.Priority = Enum.AnimationPriority.Action4;
            own(v52.cleanup, v53);
            u45.loop = v53;
            u45.loop.Looped = true;
            u45.loop:Play(0.05);
            u44.bind:SetAttribute("Phase", "Idle");
        end));
    end;

    u45.track:AdjustSpeed(0);
    u45.track.TimePosition = 0;

    if u44.ready then
        start();

        return;
    end;

    own(u44.cleanup, task.spawn(function() -- Line: 273
        -- upvalues: u46 (copy), u44 (copy), RunService (ref), start (copy)
        while not (u46.finished or u44.ready) do
            RunService.Heartbeat:Wait();
        end;

        start();
    end));
end;

return function(p54, u55, p56, u57, p58, p59, u60) -- Line: 282
    -- upvalues: startPair (copy), u1 (copy), own (copy), attach (copy), sound (copy), RunService (copy)
    local script = p54.script;
    local cs = p54.cs;

    return {
        Animation = 80453384493222,
        AnimationTwo = 85953358025556,
        Looped = true,
        Stun = "Freeze",
        NoRotate = true,
        HideWeapon = true,
        Infinite = true,
        Tag = "HotTubPair",
        Dual = {
            Freeze = false,
            DoBoth = false,
            AllowDead = false,
            IntroToLoop = true,
            NoRotate = (1 / 0),

            Callback = function(p61, p62) -- Line: 300, Name: Callback
                -- upvalues: startPair (ref)
                startPair(p62, p61);
            end
        },

        Startup = function(p63, u64, p65, p66, u67) -- Line: 304, Name: Startup
            -- upvalues: u55 (copy), script (copy), u60 (copy), u1 (ref), own (ref), u57 (copy), attach (ref), sound (ref), RunService (ref), cs (copy)
            local u68 = {
                name = "Hot Tub",
                char = u55,
                asset = script.VFX.RealAssets.OctoberEmotes["Hot Tub"],
                track = u64,
                cleanup = p63,
                intcheck = u67,
                play = u60
            };
            u1[u55] = u68;
            u64.Priority = Enum.AnimationPriority.Action4;
            own(p63, u64);
            own(p63, u55.Humanoid.Died:Once(function() -- Line: 309
                -- upvalues: u67 (copy)
                u67();
            end));
            u64.Looped = true;
            u68.started = os.clock();
            u68.ready = false;

            if u57 then
                return;
            end;

            attach(u68, "HotTub");
            local u69 = own(p63, Instance.new("Accessory"));
            u69.Name = "OctoberPairVisuals";
            u69.Parent = u55;
            u68.bind = u69;
            u69:SetAttribute("Phase", "Startup");
            u68.startSound = sound(u68, "StartSound");
            u68.startSound:Play();
            local u70 = 0;
            own(p63, RunService.Heartbeat:Connect(function(p71) -- Line: 327
                -- upvalues: u68 (copy), u67 (copy), u64 (copy), u70 (ref), own (ref), u69 (copy), u55 (ref), cs (ref)
                if u68.ready or (u67.interrupted or u64.Length <= 0) then
                    return;
                end;

                local TimePosition = u64.TimePosition;
                local v72 = TimePosition < u70;
                u70 = TimePosition;

                if not v72 and TimePosition + p71 * 1.5 < u64.Length - 0.015 then
                    return;
                end;

                u64.TimePosition = u64.Length - 0.001;
                u64:AdjustSpeed(0);
                u64:AdjustWeight(0.001, 0.05);
                local v73 = u68;
                local v74 = v73.play((tonumber(u68.asset.WaitingIdle.AnimationId:match("%d+"))));
                v74.Priority = Enum.AnimationPriority.Action4;
                own(v73.cleanup, v74);
                u68.waiting = v74;
                u68.waiting.Looped = true;
                u68.waiting:Play(0.05);
                u69:SetAttribute("Phase", "Waiting");
                u68.ready = true;
                local DoingEmote = u55:FindFirstChild("DoingEmote");

                if DoingEmote then
                    cs:AddTag(DoingEmote, "HotTubPair");
                    cs:AddTag(DoingEmote, "interactableEmote");
                end;

                local v75 = u68;
                local v76 = v75.asset.LoopSound:Clone();
                v76.Name = "October_LoopSound";
                v76.Looped = true;
                v76.SoundGroup = game.SoundService:FindFirstChild("Sounds");
                v76.Parent = v75.char:FindFirstChild("Torso") or v75.char.HumanoidRootPart;
                own(v75.cleanup, v76);
                u68.idleSound = v76;
                u68.idleSound:Play();
            end));
        end
    };
end;