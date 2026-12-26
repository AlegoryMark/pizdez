-- ModuleScript: Hotdog Stand
-- Path: ReplicatedStorage/Emotes/Defs/Hotdog Stand

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local Debris = game:GetService("Debris");
local u1 = {
    Ways = 6,
    Settle = 0.2,
    ButtonDelay = 0.5,
    ButtonRange = 25,
    SoundRange = 85,
    ShowFrame = 24,
    HandedFrame = 31,
    HoldFrame = 40,
    RestockFrame = 45,
    TakeEnd = 125,
    GiveLength = 2.5,
    GiveFade = 0.25,
    Reach = 15,
    ReachFade = 0.15,
    EatenFrame = 81,
    WrapperGone = 112,
    EatLength = 2.3,
    EatFade = 0.2,
    EatSlow = 2,
    NpcWait = 1.5,
    DropRest = 2,
    SoundStart = { -0.2, -0.2, 0.1, 0.1, -0.05, -0.2 },
    GrabFrame = { 77, 71, 81, 82, 94, 77 },
    SeenFrame = { 89, 91, 93, 95, 98, 91 }
};
local u2 = nil;
local u3 = nil;
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = setmetatable({}, {
    __mode = "k"
});

local function getTrack(p6, p7, p8, p9) -- Line: 39
    local v10 = require(p6.CharacterHandler.AnimationPlayer).playAnimation(p6:FindFirstChildOfClass("Humanoid"), p7);
    v10.Priority = p8;
    v10.Looped = p9;

    return v10;
end;

local function cancel(p11) -- Line: 46
    shared.cfolder({
        Name = "CancelEmote",
        Parent = p11
    }, 0.1);
end;

local function keep(p12, p13) -- Line: 50
    p13:SetAttribute("EmoteProperty", true);
    table.insert(p12, p13);

    return p13;
end;

local function whenOver(p14, p15, p16) -- Line: 56
    local Accessory = Instance.new("Accessory");
    Accessory:SetAttribute("EmoteProperty", true);
    table.insert(p15, Accessory);
    Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
    Accessory.Destroying:Once(p16);
    Accessory.Parent = p14;

    return Accessory;
end;

local function pick(p17, p18) -- Line: 64
    local v19;

    repeat
        v19 = p17[math.random(#p17)];
    until v19 ~= p18;

    return v19;
end;

local function pickWay(p20) -- Line: 72
    -- upvalues: u1 (copy)
    local v21 = {};

    for i = 1, u1.Ways do
        v21[i] = i;
        local _ = i;
    end;

    local v22;

    repeat
        v22 = v21[math.random(#v21)];
    until v22 ~= p20;

    return v22;
end;

local function pickHotdog(p23) -- Line: 80
    -- upvalues: u3 (ref)
    local v24 = {};

    for _, child in u3.Hotdogs:GetChildren() do
        table.insert(v24, child.Name);
    end;

    local v25;

    repeat
        v25 = v24[math.random(#v24)];
    until v25 ~= p23;

    return v25;
end;

local function timeline(u26) -- Line: 88
    -- upvalues: RunService (copy)
    table.sort(u26, function(p27, p28) -- Line: 89
        return p27[1] < p28[1];
    end);
    local os_clock_ret = os.clock();
    local u29 = 1;
    local u30 = nil;
    u30 = RunService.Heartbeat:Connect(function() -- Line: 94
        -- upvalues: u30 (ref), u26 (copy), u29 (ref), os_clock_ret (copy)
        while u30.Connected and (u26[u29] and os.clock() - os_clock_ret >= u26[u29][1]) do
            u29 = u29 + 1;
            u26[u29 - 1][2]();
        end;

        if not u26[u29] then
            u30:Disconnect();
        end;
    end);

    return function() -- Line: 103
        -- upvalues: u30 (ref)
        u30:Disconnect();
    end;
end;

local function show(p31, p32, p33, p34) -- Line: 108
    for _, descendant in p31:GetDescendants() do
        if descendant:IsA("MeshPart") and (not p33 or descendant.Name == p33 ~= (p34 == true)) then
            descendant.Transparency = p32 and 0 or 1;
        end;
    end;
end;

local function holdHotdog(p35, p36) -- Line: 116
    -- upvalues: u3 (ref)
    local v37 = p35["Right Arm"];
    local v38 = u3.Hotdogs[p36]:Clone();
    v38:SetAttribute("EmoteProperty", true);

    for _, descendant in v38:GetDescendants() do
        if descendant:IsA("MeshPart") then
            descendant.Transparency = 1;
        end;
    end;

    local Motor6D = Instance.new("Motor6D");
    Motor6D.Name = "Handle";
    Motor6D.C0 = CFrame.new(0, -1, 0);
    local PrimaryPart = v38.PrimaryPart;
    Motor6D.Part0 = v37;
    Motor6D.Part1 = PrimaryPart;
    v38:PivotTo(v37.CFrame * Motor6D.C0);
    v38.PrimaryPart.Destroying:Once(function() -- Line: 126
        -- upvalues: Motor6D (copy)
        Motor6D:Destroy();
    end);
    v38.Parent = p35;
    Motor6D.Parent = v37;

    return v38, Motor6D;
end;

local function newSound(p39, p40) -- Line: 134
    -- upvalues: u1 (copy)
    return shared.sfx({
        Volume = 1,
        SoundId = "rbxassetid://" .. p39,
        Parent = p40,
        RollOffMaxDistance = u1.SoundRange
    });
end;

local function link(p41, p42, p43) -- Line: 143
    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Name = p42;
    ObjectValue.Value = p43;
    ObjectValue.Parent = p41;
end;

local function join(p44, p45) -- Line: 150
    -- upvalues: u1 (copy), u2 (ref)
    local Character = p45.Character;
    local v46;

    if Character then
        v46 = Character.PrimaryPart;
    else
        v46 = Character;
    end;

    if not (p44.open and (v46 and (p44.root.Parent and not Character:GetAttribute("InMech")))) then
        return;
    end;

    if not (Character:FindFirstChild("DoingEmote") or require(game.ReplicatedStorage.ActionCheck):Check(Character, { "Emote" })) then
        return;
    end;

    if tick() - (Character:GetAttribute("LastDamage") or 0) < 1 then
        return;
    end;

    if (v46.Position - p44.root.Position).Magnitude > u1.ButtonRange then
        return;
    end;

    u2:Play(Character, "Hotdog Stand", nil, p44.char);
end;

local function addButton(u47, u48) -- Line: 168
    -- upvalues: join (copy), CollectionService (copy)
    local v49 = game.ServerStorage.FROMRELPICATEDSTORAGE.Emotes.Sync:Clone();
    v49:SetAttribute("EmoteProperty", true);
    v49.Adornee = u47.char["Left Arm"];
    v49.Frame.Button.MouseButton1Click:Connect(function() -- Line: 172
        -- upvalues: join (ref), u47 (copy), u48 (copy)
        join(u47, u48);
    end);
    CollectionService:AddTag(v49, u47.char.Name .. "syncui");
    CollectionService:AddTag(v49, "EmoteSync");
    v49.Parent = u48.PlayerGui;
    u47.buttons[u48] = v49;
end;

local function stopOffering(p50) -- Line: 181
    -- upvalues: CollectionService (copy)
    p50.open = false;
    CollectionService:RemoveTag(p50.marker, p50.dat.Tag);

    if p50.offering then
        task.cancel(p50.offering);
    end;

    p50.offering = nil;

    for _, v in p50.buttons do
        v:Destroy();
    end;

    table.clear(p50.buttons);
end;

local function offer(u51) -- Line: 194
    -- upvalues: CollectionService (copy), u1 (copy), Players (copy), addButton (copy)
    u51.open = true;
    CollectionService:AddTag(u51.marker, u51.dat.Tag);
    u51.sound = shared.sfx({
        Volume = 1,
        SoundId = "rbxassetid://" .. u51.dat["Give" .. u51.way .. "Sound"],
        Parent = u51.stand.PrimaryPart,
        RollOffMaxDistance = u1.SoundRange
    });
    u51.offering = task.delay(u1.ButtonDelay, function() -- Line: 198
        -- upvalues: Players (ref), u51 (copy), addButton (ref)
        while true do
            for _, v in Players:GetPlayers() do
                local v52 = u51.buttons[v];

                if v.Character and (v.Character ~= u51.char and not (v52 and v52.Parent)) then
                    addButton(u51, v);
                end;
            end;

            task.wait(1);
        end;
    end);
end;

local function letGo(p53) -- Line: 211
    for _, v in p53.holds do
        v:Destroy();
    end;
end;

local function stopSale(p54) -- Line: 217
    p54.buyer = nil;

    if p54.stopTimeline then
        p54.stopTimeline();
    end;

    if p54.give then
        p54.give:Stop(0.2);
    end;

    p54.give = nil;

    if p54.sound then
        p54.sound:Destroy();
    end;
end;

local function close(p55) -- Line: 231
    -- upvalues: u4 (copy), stopOffering (copy)
    if u4[p55.char] == p55 then
        u4[p55.char] = nil;
    end;

    stopOffering(p55);
    p55.stopFetching();
    p55.fetching:Stop(0.2);

    if p55.idle then
        p55.idle:Stop(0.2);
    end;

    p55.hotdog:Destroy();
    local buyer = p55.buyer;
    p55.buyer = nil;

    if p55.stopTimeline then
        p55.stopTimeline();
    end;

    if p55.give then
        p55.give:Stop(0.2);
    end;

    p55.give = nil;

    if p55.sound then
        p55.sound:Destroy();
    end;

    if not buyer then
        return;
    end;

    if buyer.handed then
        for _, v in buyer.holds do
            v:Destroy();
        end;

        return;
    end;

    shared.cfolder({
        Name = "CancelEmote",
        Parent = buyer.char
    }, 0.1);
end;

local function giveTrack(p56) -- Line: 254
    local char = p56.char;
    local v57 = p56.dat["Give" .. p56.way .. "Animation"];
    local Action2 = Enum.AnimationPriority.Action2;
    local v58 = require(char.CharacterHandler.AnimationPlayer).playAnimation(char:FindFirstChildOfClass("Humanoid"), v57);
    v58.Priority = Action2;
    v58.Looped = false;

    return v58;
end;

local function fetch(u59) -- Line: 258
    -- upvalues: u1 (copy), timeline (copy)
    local hotdog = u59.hotdog;
    local char = u59.char;
    local v60 = u59.dat["Give" .. u59.way .. "Animation"];
    local Action2 = Enum.AnimationPriority.Action2;
    local u61 = require(char.CharacterHandler.AnimationPlayer).playAnimation(char:FindFirstChildOfClass("Humanoid"), v60);
    u61.Priority = Action2;
    u61.Looped = false;
    local v62 = (u1.GrabFrame[u59.way] - u1.Reach) / 60;
    local v63 = u1.GiveLength - u1.GiveFade - v62;
    u61:Play(u1.ReachFade);
    u61.TimePosition = v62;
    u59.fetching = u61;
    u59.ready = os.clock() + v63 + 0.05;
    u59.stopFetching = timeline({
        { u1.SeenFrame[u59.way] / 60 - v62 - 0.1, function() -- Line: 268
                -- upvalues: hotdog (copy)
                for _, descendant in hotdog:GetDescendants() do
                    if descendant:IsA("MeshPart") then
                        descendant.Transparency = 0;
                    end;
                end;
            end },
        { v63, function() -- Line: 271
                -- upvalues: u59 (copy), u61 (copy), u1 (ref)
                local char2 = u59.char;
                local v64 = u59.dat["Idle" .. u59.way .. "Animation"];
                local Action = Enum.AnimationPriority.Action;
                local v65 = require(char2.CharacterHandler.AnimationPlayer).playAnimation(char2:FindFirstChildOfClass("Humanoid"), v64);
                v65.Priority = Action;
                v65.Looped = true;
                u59.idle = v65;
                u59.idle:Play(0);
                u61:Stop(u1.GiveFade);
            end }
    });
end;

local function open(p66, p67, p68, p69) -- Line: 279
    -- upvalues: u3 (ref), u1 (copy), pickHotdog (copy), holdHotdog (copy), fetch (copy), u4 (copy), close (copy), offer (copy)
    local HumanoidRootPart = p66.HumanoidRootPart;
    p67:AdjustWeight(0.001, 0);
    local shared_cfolder_ret = shared.cfolder({
        Name = "NoRotate",
        Parent = p66
    });
    shared_cfolder_ret:SetAttribute("EmoteProperty", true);
    table.insert(p68, shared_cfolder_ret);
    local v70 = u3.Stand:Clone();
    v70:SetAttribute("EmoteProperty", true);
    table.insert(p68, v70);
    local Weld = Instance.new("Weld");
    Weld:SetAttribute("EmoteProperty", true);
    table.insert(p68, Weld);
    v70.Name = "Hotdog Stand";
    Weld.Name = "Hotdog Stand";
    Weld.C0 = v70:GetAttribute("Offset");
    local PrimaryPart = v70.PrimaryPart;
    Weld.Part0 = HumanoidRootPart;
    Weld.Part1 = PrimaryPart;
    v70:PivotTo(HumanoidRootPart.CFrame * Weld.C0);
    v70.Parent = p66;
    Weld.Parent = HumanoidRootPart;
    local u71 = {
        char = p66,
        root = HumanoidRootPart,
        dat = p69,
        stand = v70,
        marker = p66:FindFirstChild("DoingEmote"),
        buttons = {}
    };
    local v72 = {};

    for i = 1, u1.Ways do
        v72[i] = i;
        local _ = i;
    end;

    local v73;

    repeat
        v73 = v72[math.random(#v72)];
    until v73 ~= nil;

    u71.way = v73;
    u71.kind = pickHotdog();
    u71.hotdog = holdHotdog(p66, u71.kind);
    fetch(u71);
    u4[p66] = u71;

    local function v74() -- Line: 298
        -- upvalues: close (ref), u71 (copy)
        close(u71);
    end;

    local Accessory = Instance.new("Accessory");
    Accessory:SetAttribute("EmoteProperty", true);
    table.insert(p68, Accessory);
    Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
    Accessory.Destroying:Once(v74);
    Accessory.Parent = p66;
    offer(u71);
    local v75 = {};

    for i = 1, u1.Ways do
        v75[i] = p69["Give" .. i .. "Animation"];
        local _ = i;
    end;

    Accessory:SetAttribute("HotdogMode", "Seller");
    Accessory:SetAttribute("GiveAnimations", table.concat(v75, ","));
    game.ReplicatedStorage.Replication:FireAllClients({
        Type = "ReplicateEmoteVfx",
        vfxName = "Hotdog Stand",
        Character = p66,
        AnimSent = p69.Animation,
        RealBind = Accessory
    });
end;

local function unlink(p76) -- Line: 317
    for i = p76.mark, #p76.cleanup do
        local v77 = p76.cleanup[i];
        local v78;

        if typeof(v77) == "RBXScriptConnection" then
            v77:Disconnect();
            v78 = i;
        elseif typeof(v77) == "Instance" and v77.Name == "NoRotate" then
            table.insert(p76.holds, v77);
            v78 = i;
        else
            v78 = i;
        end;
    end;

    p76.mark = #p76.cleanup + 1;
end;

local function serve(u79, u80) -- Line: 329
    -- upvalues: u4 (copy), u5 (copy), unlink (copy), stopOffering (copy), holdHotdog (copy), u1 (copy), timeline (copy), pickHotdog (copy), fetch (copy), Players (copy), offer (copy)
    local u81 = u4[u79];
    local u82 = u5[u80];

    if not (u81 and u82) then
        return;
    end;

    unlink(u82);

    if u82.seller then
        return;
    end;

    u82.seller = u81;
    u81.buyer = u82;
    local sound = u81.sound;
    stopOffering(u81);
    local track = u82.track;
    local char = u81.char;
    local v83 = u81.dat["Give" .. u81.way .. "Animation"];
    local Action2 = Enum.AnimationPriority.Action2;
    local u84 = require(char.CharacterHandler.AnimationPlayer).playAnimation(char:FindFirstChildOfClass("Humanoid"), v83);
    u84.Priority = Action2;
    u84.Looped = false;
    task.defer(function() -- Line: 343
        -- upvalues: track (copy)
        track:AdjustSpeed(0);
        track.TimePosition = 0;
    end);
    local v85, v86 = holdHotdog(u80, u81.kind);
    u82.hotdog = v85;
    u82.hotdog:SetAttribute("HotdogMode", "Pass");
    u82.hotdog:SetAttribute("GiveAnimation", u81.dat["Give" .. u81.way .. "Animation"]);
    local hotdog = u82.hotdog;
    local ObjectValue = Instance.new("ObjectValue");
    ObjectValue.Name = "HotdogJoint";
    ObjectValue.Value = v86;
    ObjectValue.Parent = hotdog;
    local hotdog2 = u82.hotdog;
    local ObjectValue2 = Instance.new("ObjectValue");
    ObjectValue2.Name = "HotdogSeller";
    ObjectValue2.Value = u79;
    ObjectValue2.Parent = hotdog2;
    local hotdog3 = u82.hotdog;
    local hotdog4 = u81.hotdog;
    local ObjectValue3 = Instance.new("ObjectValue");
    ObjectValue3.Name = "HotdogSellerHotdog";
    ObjectValue3.Value = hotdog4;
    ObjectValue3.Parent = hotdog3;
    game.ReplicatedStorage.Replication:FireAllClients({
        Type = "ReplicateEmoteVfx",
        vfxName = "Hotdog Stand",
        Character = u80,
        AnimSent = u82.dat.Animation,
        RealBind = u82.hotdog
    });
    local u87 = u82.wait + u1.Settle;

    local function at(p88) -- Line: 363
        -- upvalues: u87 (copy)
        return u87 + p88 / 60;
    end;

    u81.stopTimeline = timeline({
        { u82.wait, function() -- Line: 367
                -- upvalues: u81 (copy), u84 (copy), u1 (ref)
                u81.give = u84;
                u84:Play(u1.Settle, 1, 0);
            end },
        { u87 + u1.SoundStart[u81.way], function() -- Line: 371
                -- upvalues: sound (copy)
                sound:Play();
            end },
        { u87, function() -- Line: 374
                -- upvalues: u84 (copy), track (copy)
                u84:AdjustSpeed(1);
                track:AdjustSpeed(1);
            end },
        { u87 + u1.ShowFrame / 60, function() -- Line: 378
                -- upvalues: u82 (copy)
                for _, descendant in u82.hotdog:GetDescendants() do
                    if descendant:IsA("MeshPart") then
                        descendant.Transparency = 0;
                    end;
                end;
            end },
        { u87 + u1.HandedFrame / 60, function() -- Line: 381
                -- upvalues: u82 (copy)
                u82.handed = true;
            end },
        { u87 + u1.RestockFrame / 60, function() -- Line: 384
                -- upvalues: u81 (copy), pickHotdog (ref), holdHotdog (ref), u79 (copy)
                u81.hotdog:Destroy();
                u81.kind = pickHotdog(u81.kind);
                u81.hotdog = holdHotdog(u79, u81.kind);
            end },
        { u87 + u1.HoldFrame / 60, function() -- Line: 389
                -- upvalues: u5 (ref), u80 (copy), u82 (copy)
                if u5[u80] ~= u82 then
                    return;
                end;

                local v89 = u80;
                local IdleTwo = u82.dat.IdleTwo;
                local Action = Enum.AnimationPriority.Action;
                local v90 = require(v89.CharacterHandler.AnimationPlayer).playAnimation(v89:FindFirstChildOfClass("Humanoid"), IdleTwo);
                v90.Priority = Action;
                v90.Looped = true;
                u82.hold = v90;
                u82.hold:Play(0);
            end },
        { u87 + (u1.GrabFrame[u81.way] - u1.Reach) / 60, function() -- Line: 396
                -- upvalues: u81 (copy), u84 (copy), u1 (ref), fetch (ref)
                u81.give = nil;
                u84:Stop(u1.ReachFade);
                u81.idle:Stop(0);
                local way = u81.way;
                local v91 = {};

                for i = 1, u1.Ways do
                    v91[i] = i;
                    local _ = i;
                end;

                local v92;

                repeat
                    v92 = v91[math.random(#v91)];
                until v92 ~= way;

                u81.way = v92;
                fetch(u81);
            end },
        { u87 + u1.TakeEnd / 60, function() -- Line: 403
                -- upvalues: u5 (ref), u80 (copy), u82 (copy), Players (ref), u81 (copy)
                if u5[u80] == u82 and not Players:GetPlayerFromCharacter(u80) then
                    u80:PivotTo(u81.root.CFrame * u82.dat.Dual.Dist);
                end;
            end },
        { u87 + u1.GiveLength - u1.GiveFade, function() -- Line: 408
                -- upvalues: u81 (copy), offer (ref)
                u81.buyer = nil;
                offer(u81);
            end }
    });
end;

local function eat(p93) -- Line: 415
    -- upvalues: u1 (copy), timeline (copy), show (copy)
    local char = p93.char;
    local hotdog = p93.hotdog;
    local v94 = char:FindFirstChildOfClass("Humanoid");

    if not (v94 and (v94.Health > 0 and hotdog:IsDescendantOf(workspace))) then
        hotdog:Destroy();

        return;
    end;

    local IdleTwo = p93.dat.IdleTwo;
    local Action = Enum.AnimationPriority.Action;
    local u95 = require(char.CharacterHandler.AnimationPlayer).playAnimation(char:FindFirstChildOfClass("Humanoid"), IdleTwo);
    u95.Priority = Action;
    u95.Looped = true;
    local EatAnimation = p93.dat.EatAnimation;
    local Action2 = Enum.AnimationPriority.Action2;
    local u96 = require(char.CharacterHandler.AnimationPlayer).playAnimation(char:FindFirstChildOfClass("Humanoid"), EatAnimation);
    u96.Priority = Action2;
    u96.Looped = false;
    u95:Play(0);
    u96:Play(0.12);
    local u97 = p93.sound or shared.sfx({
        Volume = 1,
        SoundId = "rbxassetid://" .. p93.dat.EatSound,
        Parent = char.Torso,
        RollOffMaxDistance = u1.SoundRange
    });
    u97:Play();
    local u98 = { shared.cfolder({
            Name = "DoingEmote",
            Parent = char
        }), shared.cfolder({
            Name = "Slowed",
            Parent = char,
            Attributes = {
                DontInterrupt = true,
                Div = u1.EatSlow
            }
        }) };
    local u99 = {};
    local u100 = nil;

    local function finish(p101) -- Line: 434
        -- upvalues: u100 (ref), u99 (copy), u98 (copy), u95 (copy), u96 (copy), u1 (ref), hotdog (copy), u97 (copy)
        if not u100 then
            return;
        end;

        u100();
        u100 = nil;

        for _, v in u99 do
            v:Disconnect();
        end;

        for _, v in u98 do
            v:Destroy();
        end;

        u95:Stop(0);
        u96:Stop(u1.EatFade);
        hotdog:Destroy();

        if p101 then
            u97:Destroy();
        end;
    end;

    u100 = timeline({
        { 1, function() -- Line: 454
                -- upvalues: u95 (copy)
                u95:Stop(0);
            end },
        { u1.EatenFrame / 60, function() -- Line: 457
                -- upvalues: show (ref), hotdog (copy)
                show(hotdog, false, "Packaging", true);
            end },
        { u1.WrapperGone / 60, function() -- Line: 460
                -- upvalues: hotdog (copy)
                for _, descendant in hotdog:GetDescendants() do
                    if descendant:IsA("MeshPart") then
                        descendant.Transparency = 1;
                    end;
                end;
            end },
        { u1.EatLength - u1.EatFade, finish }
    });
    table.insert(u99, char.ChildAdded:Connect(function(p102) -- Line: 465
        -- upvalues: finish (copy)
        local Name = p102.Name;

        if Name == "CancelEmote2" or Name == "Ragdoll" or not (Name ~= "Freeze" and Name ~= "Slowed" or p102:GetAttribute("DontInterrupt")) then
            finish(true);
        end;
    end));
    table.insert(u99, v94.Died:Connect(function() -- Line: 471
        -- upvalues: finish (copy)
        finish(true);
    end));
    table.insert(u99, hotdog.Destroying:Connect(function() -- Line: 474
        -- upvalues: finish (copy)
        finish(true);
    end));
    hotdog:SetAttribute("HotdogMode", "Eat");
    game.ReplicatedStorage.Replication:FireAllClients({
        Type = "ReplicateEmoteVfx",
        vfxName = "Hotdog Stand",
        Character = char,
        AnimSent = p93.dat.EatAnimation,
        RealBind = hotdog
    });
end;

local function drop(p103) -- Line: 487
    -- upvalues: Debris (copy), u1 (copy)
    p103.PrimaryPart:Destroy();

    for _, descendant in p103:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CollisionGroup = "untouchable";
            local v104 = descendant.Name == "Packaging";
            descendant.Massless = false;
            descendant.CanCollide = v104;
        end;
    end;

    p103.Parent = workspace.Thrown;
    Debris:AddItem(p103, u1.DropRest);
end;

local function stopCarrying(p105) -- Line: 499
    -- upvalues: u5 (copy), offer (copy), eat (copy), drop (copy)
    if u5[p105.char] == p105 then
        u5[p105.char] = nil;
    end;

    if p105.hold then
        p105.hold:Stop(0.1);
    end;

    local seller = p105.seller;

    if seller and seller.buyer == p105 then
        if p105.handed then
            seller.buyer = nil;
        else
            seller.buyer = nil;

            if seller.stopTimeline then
                seller.stopTimeline();
            end;

            if seller.give then
                seller.give:Stop(0.2);
            end;

            seller.give = nil;

            if seller.sound then
                seller.sound:Destroy();
            end;

            offer(seller);
        end;
    end;

    if not p105.hotdog then
        return;
    end;

    local interrupted = p105.intcheck.interrupted;

    if p105.eating and interrupted == "CancelEmote" then
        task.defer(eat, p105);

        return;
    end;

    if p105.sound then
        p105.sound:Destroy();
    end;

    if p105.handed and (interrupted and interrupted ~= "CancelEmote2") then
        drop(p105.hotdog);

        return;
    end;

    p105.hotdog:Destroy();
end;

local function startEating(p106) -- Line: 533
    -- upvalues: u5 (copy)
    if u5[p106.char] ~= p106 then
        return;
    end;

    p106.eating = true;
    shared.cfolder({
        Name = "CancelEmote",
        Parent = p106.char
    }, 0.1);
end;

local function joinSale(u107, p108, p109, p110, p111, p112, p113) -- Line: 541
    -- upvalues: u4 (copy), cancel (copy), u3 (ref), u5 (copy), stopCarrying (copy)
    local v114 = u4[p108];

    if not (v114 and v114.open) then
        p111.Dual = nil;
        task.defer(cancel, u107);

        return;
    end;

    p109.Priority = Enum.AnimationPriority.Action2;
    p109.Looped = false;
    p111.Looped = false;
    p111.Dual.Dist = u3:GetAttribute("Customer" .. v114.way);
    local u115 = {
        char = u107,
        dat = p111,
        track = p109,
        cleanup = p110,
        intcheck = p112,
        stun = p113,
        holds = {}
    };
    local v116 = v114.ready - os.clock();
    u115.wait = math.max(v116, 0);
    local Dual = p111.Dual;
    Dual.NoRotate = Dual.NoRotate + u115.wait;
    u5[u107] = u115;

    local function v117() -- Line: 555
        -- upvalues: stopCarrying (ref), u115 (copy)
        stopCarrying(u115);
    end;

    local Accessory = Instance.new("Accessory");
    Accessory:SetAttribute("EmoteProperty", true);
    table.insert(p110, Accessory);
    Accessory.Name = "#EmoteHolder_" .. math.random(1, 100000);
    Accessory.Destroying:Once(v117);
    Accessory.Parent = u107;
    u115.bind = Accessory;
    u115.mark = #p110 + 1;
    task.defer(function() -- Line: 559
        -- upvalues: u115 (copy), u5 (ref), u107 (copy)
        if not u115.seller and u5[u107] == u115 then
            shared.cfolder({
                Name = "CancelEmote",
                Parent = u107
            }, 0.1);
        end;
    end);
end;

local function carry(p118) -- Line: 566
    -- upvalues: u5 (copy), cancel (copy), u1 (copy), Players (copy), startEating (copy)
    local u119 = u5[p118];

    if not (u119 and u119.handed) then
        return cancel(p118);
    end;

    for _, v in u119.holds do
        v:Destroy();
    end;

    u119.stun:Destroy();
    u119.sound = shared.sfx({
        Volume = 1,
        SoundId = "rbxassetid://" .. u119.dat.EatSound,
        Parent = p118.Torso,
        RollOffMaxDistance = u1.SoundRange
    });
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p118);

    if not PlayerFromCharacter then
        task.delay(u1.NpcWait, startEating, u119);

        return;
    end;

    local RemoteEvent = Instance.new("RemoteEvent");
    RemoteEvent.Name = "Eat";
    RemoteEvent.OnServerEvent:Connect(function(p120) -- Line: 581
        -- upvalues: PlayerFromCharacter (copy), u119 (copy), u5 (ref)
        if p120 == PlayerFromCharacter then
            local v121 = u119;

            if u5[v121.char] ~= v121 then
                return;
            end;

            v121.eating = true;
            shared.cfolder({
                Name = "CancelEmote",
                Parent = v121.char
            }, 0.1);
        end;
    end);
    RemoteEvent.Parent = u119.bind;
    u119.bind:SetAttribute("HotdogMode", "Button");
    game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter, {
        Type = "ReplicateEmoteVfx",
        vfxName = "Hotdog Stand",
        Character = p118,
        AnimSent = u119.dat.IdleTwo,
        RealBind = u119.bind
    });
end;

return function(p122, u123, p124, u125, p126, p127, p128) -- Line: 597
    -- upvalues: u2 (ref), u3 (ref), joinSale (copy), open (copy), carry (copy), serve (copy)
    u2 = p122.emotes;
    u3 = p122.script.VFX.RealAssets["Hotdog Stand"];

    return {
        Animation = 127491311986354,
        AnimationTwo = 122439220841093,
        IdleTwo = 87082258085666,
        CarryAnimation = 87082258085666,
        EatAnimation = 135583970979327,
        EatSound = 121769010338578,
        Idle1Animation = 77904453684035,
        Give1Animation = 83209245088977,
        Give1Sound = 128190317497628,
        Idle2Animation = 72482156179197,
        Give2Animation = 112296387350139,
        Give2Sound = 84421279594676,
        Idle3Animation = 100789845448389,
        Give3Animation = 109437123513059,
        Give3Sound = 119326364875708,
        Idle4Animation = 85593956684917,
        Give4Animation = 71720939570173,
        Give4Sound = 129564482752570,
        Idle5Animation = 119246778972187,
        Give5Animation = 110651121680984,
        Give5Sound = 97178404043058,
        Idle6Animation = 117600678433586,
        Give6Animation = 72814779665955,
        Give6Sound = 128190317497628,
        Looped = true,
        IdleLooped = true,
        IdleEase = 0,
        HideWeapon = true,
        Stun = "Freeze",
        Tag = "HotdogStand",

        Startup = function(p129, p130, p131, p132, p133, p134) -- Line: 632, Name: Startup
            -- upvalues: u125 (copy), joinSale (ref), u123 (copy), open (ref)
            if u125 then
                joinSale(u123, u125, p130, p129, p132, p133, p134);

                return;
            end;

            open(u123, p130, p129, p132);
        end,

        IdleStarted = function() -- Line: 639, Name: IdleStarted
            -- upvalues: carry (ref), u123 (copy)
            carry(u123);
        end,

        Dual = {
            Freeze = true,
            DoBoth = false,
            AllowDead = false,
            IntroToLoop = true,
            NoLook = true,
            NoRotate = 2.3,

            Callback = function(p135, p136) -- Line: 649, Name: Callback
                -- upvalues: serve (ref)
                serve(p136, p135);
            end
        }
    };
end;