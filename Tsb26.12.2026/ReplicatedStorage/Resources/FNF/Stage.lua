-- ModuleScript: Stage
-- Path: ReplicatedStorage/Resources/FNF/Stage

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Props = script.Parent:WaitForChild("Props");
local Assets = require(script.Parent:WaitForChild("Assets"));
local u1 = {};
local u2 = {
    bf = { "Mic" },
    pico = { "Mic", "PicoGun" }
};

function u1.attachProps(p3, p4, p5) -- Line: 15
    -- upvalues: Props (copy), CollectionService (copy)
    local v6 = {};

    for _, v in ipairs(p4) do
        local v7 = Props:FindFirstChild(v);
        local v8;

        if v7 then
            v8 = v7:FindFirstChildOfClass("Motor6D");
        else
            v8 = v7;
        end;

        if v8 then
            v8 = p3:FindFirstChild(v8:GetAttribute("Part0"));
        end;

        if v8 then
            local v9 = v7:Clone();
            v9:FindFirstChildOfClass("Motor6D").Part0 = v8;

            if p5 then
                CollectionService:AddTag(v9, p5);
            end;

            v9.Parent = v8;
            table.insert(v6, v9);
        end;
    end;

    return v6;
end;

function u1.attach(p10, p11, p12, p13) -- Line: 34
    -- upvalues: u1 (copy), u2 (copy)
    return u1.attachProps(p10, p13 or (u2[p11] or {}), p12);
end;

local function playOn(p14, p15, p16) -- Line: 38
    if p14 then
        p14 = p14:FindFirstChildOfClass("Humanoid");
    end;

    if not p14 then
        return nil;
    end;

    local v17 = p14:FindFirstChildOfClass("Animator");

    if not v17 then
        v17 = Instance.new("Animator");
        v17.Parent = p14;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p15;
    local v18 = v17:LoadAnimation(Animation);
    v18.Looped = p16;
    v18.Priority = Enum.AnimationPriority.Action4;
    v18:Play(0.15);

    return v18;
end;

local function parkJoinSound() -- Line: 57
    -- upvalues: Assets (copy)
    local v19 = workspace:FindFirstChildOfClass("Terrain");

    if not (v19 and (Assets.Intro.JoinSound and not v19:FindFirstChild("FNFJoinSound"))) then
        return;
    end;

    local Sound = Instance.new("Sound");
    Sound.Name = "FNFJoinSound";
    Sound.SoundId = Assets.Intro.JoinSound;
    Sound.Parent = v19;
end;

function u1.joinSound(p20, p21) -- Line: 68
    -- upvalues: Assets (copy), parkJoinSound (copy), CollectionService (copy)
    if p20 then
        p20 = p20:FindFirstChild("HumanoidRootPart");
    end;

    if p20 and Assets.Intro.JoinSound then
        parkJoinSound();
        local Sound = Instance.new("Sound");
        Sound.Name = "FNFJoinSound";
        Sound.SoundId = Assets.Intro.JoinSound;
        Sound.Volume = 1;
        Sound.RollOffMode = Enum.RollOffMode.InverseTapered;
        Sound.RollOffMinDistance = 20;
        Sound.RollOffMaxDistance = 150;

        if p21 then
            CollectionService:AddTag(Sound, p21);
        end;

        Sound.Parent = p20;
        Sound:Play();
        Sound.Ended:Once(function() -- Line: 86
            -- upvalues: Sound (copy)
            Sound:Destroy();
        end);
        game:GetService("Debris"):AddItem(Sound, 15);

        return Sound;
    end;
end;

function u1.prepHost(p22, p23, p24) -- Line: 93
    -- upvalues: parkJoinSound (copy), u1 (copy)
    parkJoinSound();
    u1.attachProps(p22, p24 or { "Mic", "MicLeft" }, p23);
    game.ReplicatedStorage.Replication:FireAllClients({
        Effect = "FNFPreload"
    });
end;

function u1.holdOut(p25, p26) -- Line: 99
    -- upvalues: u1 (copy), playOn (copy), Assets (copy)
    u1.prepHost(p25, p26);

    return playOn(p25, Assets.Intro.HoldOut, true);
end;

local function setVisible(p27, p28) -- Line: 104
    for _, v in ipairs(p27) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("BasePart") then
                if p28 then
                    descendant.Transparency = descendant:GetAttribute("FNFShown") or descendant.Transparency;
                else
                    descendant:SetAttribute("FNFShown", descendant.Transparency);
                    descendant.Transparency = 1;
                end;
            end;
        end;
    end;
end;

local u29 = false;

function u1.preload() -- Line: 120
    -- upvalues: u29 (ref), Assets (copy)
    if u29 then
        return;
    end;

    u29 = true;
    local v30 = { Assets.Intro.StepBack, Assets.Intro.Grab };
    local u31 = {};

    for _, v in pairs(Assets.Crowd or {}) do
        table.insert(v30, v.Anim);

        if v.BopLeft then
            table.insert(v30, v.BopLeft);
        end;

        if v.BopRight then
            table.insert(v30, v.BopRight);
        end;
    end;

    local table_clone_ret = table.clone(Assets.Characters);
    local success, result = pcall(require, script.Parent.Songs:FindFirstChild("M.O.M"));

    if success then
        table_clone_ret.mom = result.Cast.pico;
    end;

    for _, v in pairs(table_clone_ret) do
        table.insert(v30, v.Idle);
        local v32 = v;

        for _, v2 in pairs(v.Sing) do
            table.insert(v30, v2);
        end;

        for _, v2 in ipairs({ "Win", "Lose", "Mic" }) do
            if v32[v2] then
                table.insert(v30, v32[v2]);
            end;
        end;
    end;

    for _, v in ipairs(v30) do
        local Animation = Instance.new("Animation");
        local v33;

        if typeof(v) == "number" then
            v33 = "rbxassetid://" .. v or v;
        else
            v33 = v;
        end;

        Animation.AnimationId = v33;
        table.insert(u31, Animation);
    end;

    for _, v in pairs(Assets.Characters) do
        if v.WinSound then
            local Sound = Instance.new("Sound");
            Sound.SoundId = v.WinSound;
            table.insert(u31, Sound);
        end;
    end;

    task.spawn(function() -- Line: 164
        -- upvalues: u31 (copy)
        pcall(function() -- Line: 165
            -- upvalues: u31 (ref)
            game:GetService("ContentProvider"):PreloadAsync(u31);
        end);
    end);
end;

function u1.step(p34, u35, u36) -- Line: 171
    -- upvalues: RunService (copy), TweenService (copy)
    local u37;

    if p34 then
        u37 = p34:FindFirstChild("HumanoidRootPart");
    else
        u37 = p34;
    end;

    if not (u37 and (type(u35) == "table" and #u35 ~= 0)) then
        return;
    end;

    local u38 = p34:FindFirstChildOfClass("Humanoid");

    if u38 then
        u38 = u38:FindFirstChildOfClass("Animator");
    end;

    local os_clock_ret = os.clock();
    local u39 = false;
    local u40 = 1;
    local u41 = nil;
    local u42 = nil;
    local u43 = nil;
    u42 = RunService.Heartbeat:Connect(function() -- Line: 184
        -- upvalues: u37 (copy), u42 (ref), os_clock_ret (copy), u36 (copy), u38 (copy), u43 (ref), u39 (ref), u35 (copy), u40 (ref), u41 (ref), TweenService (ref)
        if not u37.Parent then
            u42:Disconnect();

            return;
        end;

        local v44 = os.clock() - os_clock_ret;

        if u36 and u38 then
            if not u43 then
                for _, v in ipairs(u38:GetPlayingAnimationTracks()) do
                    if v.Animation and v.Animation.AnimationId == u36 then
                        u43 = v;
                        break;
                    end;
                end;
            end;

            if u43 and u43.IsPlaying then
                u39 = true;
                v44 = u43.TimePosition;
            elseif u43 or u39 then
                v44 = (1 / 0);
            else
                if v44 < 1.5 then
                    return;
                end;

                v44 = v44 - 1.5;
            end;
        end;

        local v45 = u35[u40];

        if v44 < v45[1] then
            return;
        end;

        u41 = u41 or u37.CFrame;
        local v46 = v45[2] - v45[1];
        local v47 = v46 > 0 and (math.min((v44 - v45[1]) / v46, 1) or 1) or 1;
        u37.CFrame = u41:Lerp(v45[3], TweenService:GetValue(v47, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut));
        u37.AssemblyLinearVelocity = Vector3.new(0, 0, 0);

        if v47 >= 1 then
            u40 = u40 + 1;
            u41 = nil;

            if u40 > #u35 then
                u42:Disconnect();
            end;
        end;
    end);
end;

function u1.handoff(u48, p49, p50, p51, p52) -- Line: 230
    -- upvalues: Assets (copy), u1 (copy), setVisible (copy), playOn (copy), Players (copy)
    local Intro = Assets.Intro;
    local u53 = p52 and p52.bf and p52.bf.Mic;
    local u54 = p52 and p52.pico and p52.pico.Mic;
    u1.joinSound(u48, p51);
    local u55 = u1.attach(p49, "pico", p51, p52 and p52.pico and p52.pico.Props);
    setVisible(u55, false);

    if p50 then
        p50:Stop(0.15);
    end;

    local v56;

    if u53 and p52.bf.IntroIdle ~= u53 then
        v56 = p52.bf.IntroIdle or nil;
    else
        v56 = nil;
    end;

    local v57;

    if u54 and p52.pico.IntroIdle ~= u54 then
        v57 = p52.pico.IntroIdle or nil;
    else
        v57 = nil;
    end;

    local u58 = {};
    local v59;

    if u53 == nil then
        v59 = false;
    else
        v59 = not v56;
    end;

    local v60 = playOn(u48, u53 or Intro.StepBack, v59);
    local v61;

    if u54 == nil then
        v61 = false;
    else
        v61 = not v57;
    end;

    u58[1], u58[2] = v60, playOn(p49, u54 or Intro.Grab, v61);
    local u62 = {};

    for i, v in ipairs({
        { u48, v56 },
        { p49, v57 }
    }) do
        if v[2] then
            local v63 = playOn(v[1], v[2], true);

            if v63 then
                v63.Priority = Enum.AnimationPriority.Action3;
                u62[i] = v63;
            end;
        end;
    end;

    if u53 or u54 then
        task.delay(Intro.Length, function() -- Line: 254
            -- upvalues: u58 (copy), u53 (copy), u54 (copy), u62 (copy)
            for i, v in pairs(u58) do
                if i == 1 and u53 or i == 2 and u54 then
                    v:Stop(0.2);
                end;
            end;

            for _, v in pairs(u62) do
                v:Stop(0.2);
            end;
        end);
    end;

    task.delay(Intro.Handoff - 0.02, function() -- Line: 265
        -- upvalues: setVisible (ref), u55 (copy)
        setVisible(u55, true);
    end);
    task.delay(Intro.Handoff, function() -- Line: 268
        -- upvalues: u48 (copy)
        for _, child in ipairs(u48:GetChildren()) do
            local MicLeft = child:FindFirstChild("MicLeft");

            if MicLeft then
                MicLeft:Destroy();
            end;
        end;
    end);
    local HumanoidRootPart = u48:FindFirstChild("HumanoidRootPart");
    local HumanoidRootPart2 = p49:FindFirstChild("HumanoidRootPart");
    local u64;

    if HumanoidRootPart and HumanoidRootPart2 then
        local v65 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);

        if v65.Magnitude < 0.01 then
            v65 = (HumanoidRootPart2.Position - HumanoidRootPart.Position) * Vector3.new(1, 0, 1);
        end;

        local Unit = v65.Unit;
        local u66 = Vector3.new(HumanoidRootPart.Position.X, HumanoidRootPart.Position.Y, HumanoidRootPart.Position.Z) + Unit * Intro.Reach / 2;
        u64 = CFrame.fromMatrix(u66, Unit, Vector3.new(0, 1, 0));

        local function spot(p67) -- Line: 287
            -- upvalues: u64 (ref), u66 (copy)
            return CFrame.lookAt(u64 * Vector3.new(p67, 0, 0), u66);
        end;

        local v68 = {
            { 0, Intro.Approach, spot(Intro.Reach / 2) }
        };
        local v69 = {};

        for _, v in ipairs(Intro.BfSteps) do
            local v70 = { v[1], v[1], spot(-(Intro.Reach / 2 + v[2])) };
            table.insert(v69, v70);
        end;

        for _, v in ipairs(p52 and p52.pico and p52.pico.Steps or Intro.PicoSteps) do
            local v71 = { v[1], v[1], spot(Intro.Reach / 2 + v[2]) };
            table.insert(v68, v71);
        end;

        local v72 = {};
        local v73 = {};
        local v74;

        if u53 then
            v74 = nil;
        else
            v74 = Intro.StepBack or nil;
        end;

        v73[1], v73[2], v73[3] = u48, v74, v69;
        v72[1], v72[2] = v73, { p49, not u54 and Intro.Grab or (p52.pico.Steps and u54 and u54 or nil), v68 };

        for _, v in ipairs(v72) do
            local v75 = v[1];
            local u76 = v[3];
            local HumanoidRootPart3 = v75.HumanoidRootPart;
            local v77 = {
                Effect = "FNFStep",
                Hit = v75,
                Keys = u76,
                Anim = v[2]
            };
            local PlayerFromCharacter = Players:GetPlayerFromCharacter(v75);

            if PlayerFromCharacter then
                game.ReplicatedStorage.Replication:FireClient(PlayerFromCharacter, v77);
            else
                HumanoidRootPart3.Anchored = true;
                game.ReplicatedStorage.Replication:FireAllClients(v77);
                task.delay(Intro.Length + 0.3, function() -- Line: 311
                    -- upvalues: HumanoidRootPart3 (copy), u76 (copy)
                    if HumanoidRootPart3.Parent then
                        HumanoidRootPart3.CFrame = u76[#u76][3];
                    end;
                end);
            end;
        end;
    else
        u64 = nil;
    end;

    return u58, u64;
end;

function u1.frame(p78, p79) -- Line: 322
    local v80 = (p79 - p78) * Vector3.new(1, 0, 1);

    return CFrame.fromMatrix((p78 + p79) / 2, (v80.Magnitude < 0.01 and Vector3.new(1, 0, 0) or v80).Unit, Vector3.new(0, 1, 0));
end;

function u1.speakers(p81, p82, p83) -- Line: 331
    -- upvalues: Props (copy), CollectionService (copy)
    local v84 = {};

    for _, child in ipairs(Props.Speakers:GetChildren()) do
        local v85 = child:Clone();
        v85:PivotTo(p81 * child:GetAttribute("StageOffset"));

        if p83 then
            CollectionService:AddTag(v85, p83);
        end;

        v85.Parent = p82;
        table.insert(v84, v85);
    end;

    return v84;
end;

local u86 = {
    Ninja = true,
    Blade = true,
    Flash = true,
    Pirate = true
};

local function tagged(p87, p88, p89) -- Line: 347
    -- upvalues: CollectionService (copy)
    local Folder = Instance.new("Folder");
    Folder.Name = p87;

    if p89 then
        CollectionService:AddTag(Folder, p89);
    end;

    Folder.Parent = p88;

    return Folder;
end;

local function isWeapon(p90, p91) -- Line: 357
    if not p90:IsA("Model") then
        return false;
    end;

    if p90:GetAttribute("ZombieWeapon") then
        return true;
    end;

    local CurrentWeapon = p91:FindFirstChild("CurrentWeapon");
    local v92;

    if CurrentWeapon == nil then
        v92 = false;
    else
        v92 = CurrentWeapon:IsA("StringValue") and p90.Name == CurrentWeapon.Value;
    end;

    return v92;
end;

local function hideModels(p93, p94) -- Line: 368
    -- upvalues: CollectionService (copy)
    local Folder = Instance.new("Folder");
    Folder.Name = "FNFHiddenWeapon";

    if p94 then
        CollectionService:AddTag(Folder, p94);
    end;

    Folder.Parent = p93;
    require(game.ReplicatedStorage.Emotes.EmoteHelpers).hideWeaponsWhile(p93, Folder);

    return Folder;
end;

function u1.stowWeapon(p95, p96) -- Line: 374
    -- upvalues: Players (copy), u86 (copy), CollectionService (copy)
    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p95);

    if PlayerFromCharacter then
        PlayerFromCharacter = PlayerFromCharacter:GetAttribute("Character");
    end;

    if PlayerFromCharacter and u86[PlayerFromCharacter] then
        for _, child in ipairs(p95:GetChildren()) do
            if child.Name == "GrabWeapon" then
                child:Destroy();
            end;
        end;

        return "sheathed";
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "HideWeapon";

    if p96 then
        CollectionService:AddTag(Folder, p96);
    end;

    Folder.Parent = p95;

    if p95:GetAttribute("WeaponHolding") then
        local Folder2 = Instance.new("Folder");
        Folder2.Name = "GrabWeapon";

        if p96 then
            CollectionService:AddTag(Folder2, p96);
        end;

        Folder2.Parent = p95;
        Folder2:SetAttribute("inf", true);
    end;

    local Folder2 = Instance.new("Folder");
    Folder2.Name = "FNFHiddenWeapon";

    if p96 then
        CollectionService:AddTag(Folder2, p96);
    end;

    Folder2.Parent = p95;
    require(game.ReplicatedStorage.Emotes.EmoteHelpers).hideWeaponsWhile(p95, Folder2);

    return "hidden";
end;

function u1.hideWeapon(p97, p98) -- Line: 393
    -- upvalues: CollectionService (copy)
    local v99 = {};
    local Folder = Instance.new("Folder");
    Folder.Name = "HideWeapon";

    if p98 then
        CollectionService:AddTag(Folder, p98);
    end;

    Folder.Parent = p97;
    local Folder2 = Instance.new("Folder");
    Folder2.Name = "FNFHiddenWeapon";

    if p98 then
        CollectionService:AddTag(Folder2, p98);
    end;

    Folder2.Parent = p97;
    require(game.ReplicatedStorage.Emotes.EmoteHelpers).hideWeaponsWhile(p97, Folder2);
    v99[1], v99[2] = Folder, Folder2;

    for _, v in ipairs(v99) do
        v:SetAttribute("EmoteProperty", true);
    end;

    return v99;
end;

function u1.lock(p100, p101, p102) -- Line: 401
    -- upvalues: CollectionService (copy)
    local HumanoidRootPart = p100:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart and p101 then
        p100:PivotTo(CFrame.lookAt(HumanoidRootPart.Position, (Vector3.new(p101.X, HumanoidRootPart.Position.Y, p101.Z))));
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "NoRotate";

    if p102 then
        CollectionService:AddTag(Folder, p102);
    end;

    Folder.Parent = p100;
end;

function u1.clear(p103) -- Line: 409
    -- upvalues: CollectionService (copy)
    for _, v in ipairs(CollectionService:GetTagged(p103)) do
        pcall(v.Destroy, v);
    end;
end;

function u1.gfBops(u104, p105, u106) -- Line: 415
    if not (u104 and (p105 and (p105.BopLeft and p105.BopRight))) then
        return nil;
    end;

    local function load(p107) -- Line: 419
        -- upvalues: u104 (copy), u106 (copy)
        local Animation = Instance.new("Animation");
        Animation.AnimationId = p107;
        local v108 = u104:LoadAnimation(Animation);
        v108.Looped = false;
        v108.Priority = u106 or Enum.AnimationPriority.Action2;

        return v108;
    end;

    local v109 = {};
    local BopLeft = p105.BopLeft;
    local Animation = Instance.new("Animation");
    Animation.AnimationId = BopLeft;
    local v110 = u104:LoadAnimation(Animation);
    v110.Looped = false;
    v110.Priority = u106 or Enum.AnimationPriority.Action2;
    v109.left = v110;
    local BopRight = p105.BopRight;
    local Animation2 = Instance.new("Animation");
    Animation2.AnimationId = BopRight;
    local v111 = u104:LoadAnimation(Animation2);
    v111.Looped = false;
    v111.Priority = u106 or Enum.AnimationPriority.Action2;
    v109.right = v111;

    return v109;
end;

function u1.gfBopStep(p112, p113, p114) -- Line: 430
    if not (p112 and (p114 and p114 > 0)) then
        return;
    end;

    local math_floor_ret = math.floor(p113 / p114);
    local v115 = math_floor_ret % 2 == 0 and p112.left or p112.right;
    local v116 = v115 == p112.left and p112.right or p112.left;

    if v115.Length <= 0 or p112.k == math_floor_ret then
        return;
    end;

    p112.k = math_floor_ret;

    if v116.IsPlaying then
        v116:Stop(0.06);
    end;

    v115:Play(0.06, 1, v115.Length / (p114 * 1.04));
    v115.TimePosition = math.min((p113 - math_floor_ret * p114) / (p114 * 1.04) * v115.Length, v115.Length * 0.9);
end;

function u1.gfBopsStop(p117, p118) -- Line: 448
    if not p117 then
        return;
    end;

    for _, v in ipairs({ p117.left, p117.right }) do
        if v.IsPlaying then
            v:Stop(p118 or 0.1);
        end;
    end;
end;

return u1;