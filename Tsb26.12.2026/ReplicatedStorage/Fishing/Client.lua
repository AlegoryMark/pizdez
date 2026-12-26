-- ModuleScript: Client
-- Path: ReplicatedStorage/Fishing/Client

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local ContentProvider = game:GetService("ContentProvider");
local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local script_Parent = script.Parent;
local Config = require(script_Parent:WaitForChild("Config"));
local Cast = require(script_Parent:WaitForChild("Cast"));
local FishingMinigame = require(script_Parent:WaitForChild("FishingMinigame"));
local CatchPopup = require(script_Parent:WaitForChild("CatchPopup"));
local ScreenFlash = require(script_Parent:WaitForChild("ScreenFlash"));
local Animations = require(script_Parent:WaitForChild("Animations"));
local FishingRemote = script_Parent:WaitForChild("FishingRemote");
local ReelState = script_Parent:WaitForChild("ReelState");
local u1 = {};
local LocalPlayer = Players.LocalPlayer;
local u2 = false;
local u3 = {};
local u4 = false;
local u5 = 0;
local u6 = 0;
local u7 = {};
local u8 = {};
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = 0;
local u13 = nil;
local u14 = (-1 / 0);

local function rodOut() -- Line: 34
    -- upvalues: LocalPlayer (copy), Config (copy), u9 (ref)
    local Character = LocalPlayer.Character;
    local v15;

    if Character then
        v15 = Character:FindFirstChild(Config.StateName);
    else
        v15 = Character;
    end;

    local v16;

    if v15 == nil or v15 == u9 then
        v16 = false;
    else
        v16 = Character:FindFirstChild(Config.ToolName) ~= nil;
    end;

    return v16;
end;

local function canPress() -- Line: 40
    -- upvalues: u3 (copy), Config (copy)
    local os_clock_ret = os.clock();

    while u3[1] and os_clock_ret - u3[1] > 1 do
        table.remove(u3, 1);
    end;

    if #u3 >= (Config.MaxPerSecond or 4) then
        return false;
    end;

    table.insert(u3, os_clock_ret);

    return true;
end;

local function reach() -- Line: 48
    -- upvalues: Config (copy)
    local v17 = Config.Aim or {};
    local v18 = v17.Down or -50;
    local v19 = v17.Up or 0;
    local math_clamp_ret = math.clamp(workspace.CurrentCamera.CFrame.LookVector.Y, -1, 1);
    local math_asin_ret = math.asin(math_clamp_ret);
    local v20 = (math.deg(math_asin_ret) - v18) / math.max(v19 - v18, 0.001);
    local math_clamp_ret2 = math.clamp(v20, 0, 1);

    return Config.MinDistance + (Config.MaxDistance - Config.MinDistance) * math_clamp_ret2;
end;

local function aim() -- Line: 57
    -- upvalues: LocalPlayer (copy), reach (copy), Config (copy), CollectionService (copy)
    local Character = LocalPlayer.Character;
    local u21;

    if Character then
        u21 = Character:FindFirstChild("HumanoidRootPart");
    else
        u21 = Character;
    end;

    if not (u21 and workspace.CurrentCamera) then
        return nil;
    end;

    local v22 = u21.CFrame.LookVector * Vector3.new(1, 0, 1);

    if v22.Magnitude < 0.001 then
        return nil;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = { workspace:FindFirstChild("Live"), workspace:FindFirstChild("Thrown"), Character };
    RaycastParams_new_ret.IgnoreWater = false;
    local u23 = reach();

    local function look(p24) -- Line: 68
        -- upvalues: Config (ref), u23 (copy), u21 (copy), RaycastParams_new_ret (copy)
        local v25 = (1 / 0);
        local v26 = nil;

        for i = Config.MinDistance, Config.MaxDistance, 3 do
            local math_abs_ret = math.abs(i - u23);
            local v27;

            if math_abs_ret < v25 then
                local v28 = workspace:Raycast(u21.Position + p24 * i + Vector3.new(0, 6, 0), Vector3.new(0, -40, 0), RaycastParams_new_ret);

                if v28 and v28.Instance:HasTag(Config.WaterTag) then
                    v26 = v28.Position;
                    v25 = math_abs_ret;
                    v27 = i;
                else
                    v27 = i;
                end;
            else
                v27 = i;
            end;
        end;

        return v26;
    end;

    local v29 = look(v22.Unit);

    if v29 then
        return v29;
    end;

    local v30 = Config.waterNear(u21.Position);
    local v31 = CollectionService:GetTagged(Config.WaterTag)[1];

    if v30 then
        if v31 then
            v31 = (v31.Position - u21.Position) * Vector3.new(1, 0, 1);
        end;
    else
        v31 = v30;
    end;

    if not v31 or v31.Magnitude < 0.001 then
        return nil;
    end;

    local v32 = look(v31.Unit);

    if v32 then
        u21.CFrame = CFrame.lookAt(u21.Position, u21.Position + v31);
    end;

    return v32;
end;

local function minigameOptions(p33, p34) -- Line: 90
    -- upvalues: Config (copy)
    local Minigame = Config.Minigame;
    local v35 = {};

    for i, v in pairs(Minigame) do
        if i ~= "Difficulty" and (i ~= "ReelLock" and i ~= "FishColors") then
            v35[i] = v;
        end;
    end;

    for i, v in pairs(Minigame.Difficulty and (Minigame.Difficulty[p33 or "Normal"] or Minigame.Difficulty.Normal) or {}) do
        v35[i] = v;
    end;

    local v36 = Minigame.FishColors and (Minigame.FishColors[p33 or "Normal"] or Minigame.FishColors.Normal);

    if v36 and (p33 and p33 ~= "Normal") then
        local Angle = v36.Angle;
        local Spin = v36.Spin;
        v35.FishColor = v36.Color;
        v35.FishAngle = Angle;
        v35.FishSpin = Spin;
    end;

    local v37 = p34.Character and p34.Character:FindFirstChild("HumanoidRootPart");

    if Minigame.OnScreen then
        v35.Follow = v37;

        return v35;
    end;

    v35.World = v37;

    return v35;
end;

local function soundOf(p38) -- Line: 105
    -- upvalues: u8 (copy), Config (copy), SoundService (copy)
    local v39 = u8[p38];

    if not v39 then
        v39 = Instance.new("Sound");
        v39.Name = "FishingSound";
        v39.SoundId = p38;
        v39.Volume = Config.Sounds and Config.Sounds.Volume or 0.5;
        v39.SoundGroup = SoundService:FindFirstChild("Sounds");
        v39.Parent = SoundService;
        u8[p38] = v39;
    end;

    return v39;
end;

local function playSounds(p40, p41) -- Line: 119
    -- upvalues: u8 (copy), Config (copy), SoundService (copy)
    local v42 = typeof(p40) == "string" and { p40 } or p40;

    for _, v in ipairs(typeof(v42) == "table" and v42 and v42 or {}) do
        local v43 = u8[v];

        if not v43 then
            v43 = Instance.new("Sound");
            v43.Name = "FishingSound";
            v43.SoundId = v;
            v43.Volume = Config.Sounds and Config.Sounds.Volume or 0.5;
            v43.SoundGroup = SoundService:FindFirstChild("Sounds");
            v43.Parent = SoundService;
            u8[v] = v43;
        end;

        v43.Volume = p41 or (Config.Sounds and Config.Sounds.Volume or 0.5);
        v43:Play();
    end;
end;

local function shake(p44) -- Line: 128
    -- upvalues: Config (copy)
    local v45 = Config.Shake and Config.Shake[p44];

    if v45 and shared.addshake then
        shared.addshake(v45);
    end;
end;

local function push(p46) -- Line: 133
    -- upvalues: Config (copy), LocalPlayer (copy), u9 (ref), Animations (copy)
    local v47 = Config.Animations and Config.Animations.Pushes and Config.Animations.Pushes[p46];

    if v47 then
        local Character = LocalPlayer.Character;
        local v48;

        if Character then
            v48 = Character:FindFirstChild(Config.StateName);
        else
            v48 = Character;
        end;

        local v49;

        if v48 == nil or v48 == u9 then
            v49 = false;
        else
            v49 = Character:FindFirstChild(Config.ToolName) ~= nil;
        end;

        if v49 then
            Animations.stumble(v47.Back or 0, v47.Time or 0.4);
        end;
    end;
end;

local function onBite(p50) -- Line: 138
    -- upvalues: Config (copy), u4 (ref), minigameOptions (copy), LocalPlayer (copy), ScreenFlash (copy), Cast (copy), FishingRemote (copy), u5 (ref), playSounds (copy), u9 (ref), Animations (copy), push (copy), u6 (ref), ReelState (copy), FishingMinigame (copy)
    local Minigame = Config.Minigame;

    if not Minigame or u4 then
        return;
    end;

    local u51 = minigameOptions(p50, LocalPlayer);
    u51.OnTop = true;
    local u52 = true;
    ScreenFlash.vignette(Config.BiteFlash);
    local v53 = Config.Shake and Config.Shake.Reel;

    if v53 and shared.addshake then
        shared.addshake(v53);
    end;

    function u51.StillOn() -- Line: 146
        -- upvalues: Cast (ref), LocalPlayer (ref)
        local v54 = Cast.state(LocalPlayer);
        local v55;

        if v54 == nil then
            v55 = false;
        else
            v55 = v54.phase == "bite";
        end;

        return v55;
    end;

    function u51.OnResult(p56) -- Line: 150
        -- upvalues: Config (ref), u52 (ref), Cast (ref), LocalPlayer (ref), FishingRemote (ref), u5 (ref), Minigame (copy), playSounds (ref), u9 (ref), Animations (ref), push (ref)
        local u57 = Config.Sounds or {};
        local u58 = false;

        if p56 then
            local function land() -- Line: 154
                -- upvalues: u52 (ref), Cast (ref), LocalPlayer (ref), FishingRemote (ref), u5 (ref), Minigame (ref), playSounds (ref), u57 (copy), Config (ref), u58 (ref), u9 (ref), Animations (ref)
                u52 = false;

                if not Cast.state(LocalPlayer) then
                    return;
                end;

                local math_random_ret = math.random(1, 1073741824);
                Cast.land(LocalPlayer, math_random_ret);
                FishingRemote:FireServer("catch", nil, math_random_ret);
                u5 = os.clock() + (Minigame.ReelLock or 0);
                playSounds(u57.Catch, u57.CatchVolume);
                local v59 = Config.Shake and Config.Shake.Catch;

                if v59 and shared.addshake then
                    shared.addshake(v59);
                end;

                if u58 then
                    local v60 = Config.Animations and Config.Animations.Pushes and Config.Animations.Pushes.Catch;

                    if v60 then
                        local Character = LocalPlayer.Character;
                        local v61;

                        if Character then
                            v61 = Character:FindFirstChild(Config.StateName);
                        else
                            v61 = Character;
                        end;

                        local v62;

                        if v61 == nil or v61 == u9 then
                            v62 = false;
                        else
                            v62 = Character:FindFirstChild(Config.ToolName) ~= nil;
                        end;

                        if v62 then
                            Animations.stumble(v60.Back or 0, v60.Time or 0.4);
                        end;
                    end;
                end;
            end;

            if not Animations.play("Catch", "Catch", land) then
                land();
            end;
        else
            Cast.failSound(LocalPlayer);
            FishingRemote:FireServer("fail");
            playSounds(u57.Escape);
            u58 = Animations.play("CatchFail", "Break", function() -- Line: 171, Name: snap
                -- upvalues: u52 (ref), Cast (ref), LocalPlayer (ref), FishingRemote (ref), Config (ref), u58 (ref), u9 (ref), Animations (ref)
                u52 = false;

                if not Cast.state(LocalPlayer) then
                    return;
                end;

                Cast.snap(LocalPlayer);
                FishingRemote:FireServer("snap");
                local v63 = Config.Shake and Config.Shake.Fail;

                if v63 and shared.addshake then
                    shared.addshake(v63);
                end;

                if u58 then
                    local v64 = Config.Animations and Config.Animations.Pushes and Config.Animations.Pushes.FailAfter;

                    if v64 then
                        local Character = LocalPlayer.Character;
                        local v65;

                        if Character then
                            v65 = Character:FindFirstChild(Config.StateName);
                        else
                            v65 = Character;
                        end;

                        local v66;

                        if v65 == nil or v65 == u9 then
                            v66 = false;
                        else
                            v66 = Character:FindFirstChild(Config.ToolName) ~= nil;
                        end;

                        if v66 then
                            Animations.stumble(v64.Back or 0, v64.Time or 0.4);
                        end;
                    end;
                end;
            end);

            if u58 then
                local v67 = Config.Animations.Pushes and Config.Animations.Pushes.FailBefore;

                if v67 then
                    task.delay(v67.Delay or 0, push, "FailBefore");
                end;
            else
                u52 = false;

                if Cast.state(LocalPlayer) then
                    Cast.snap(LocalPlayer);
                    FishingRemote:FireServer("snap");
                    local v68 = Config.Shake and Config.Shake.Fail;

                    if v68 and shared.addshake then
                        shared.addshake(v68);
                    end;

                    if u58 then
                        local v69 = Config.Animations and Config.Animations.Pushes and Config.Animations.Pushes.FailAfter;

                        if v69 then
                            local Character = LocalPlayer.Character;
                            local v70;

                            if Character then
                                v70 = Character:FindFirstChild(Config.StateName);
                            else
                                v70 = Character;
                            end;

                            local v71;

                            if v70 == nil or v70 == u9 then
                                v71 = false;
                            else
                                v71 = Character:FindFirstChild(Config.ToolName) ~= nil;
                            end;

                            if v71 then
                                Animations.stumble(v69.Back or 0, v69.Time or 0.4);
                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;

    local u72 = (-1 / 0);
    local u73 = (-1 / 0);

    function u51.OnStep(p74, p75, p76, p77, p78) -- Line: 189
        -- upvalues: Config (ref), u52 (ref), u73 (ref), u72 (ref), Minigame (copy), u6 (ref), ReelState (ref), u51 (copy)
        local os_clock_ret = os.clock();
        local Shake = Config.Shake;

        if u52 and (Shake and (Shake.Fight and (shared.addshake and os_clock_ret - u73 >= (Shake.Every or 0.03333333333333333)))) then
            u73 = os_clock_ret;
            shared.addshake(Shake.Fight * (p78 and (Shake.Hold or 1) or 1));
        end;

        if os_clock_ret - u72 < 1 / (Minigame.ShareRate or 15) then
            return;
        end;

        u72 = os_clock_ret;
        u6 = u6 + 1;
        ReelState:FireServer(u6, p74, p75, p76, p77, u51.HookSize);
    end;

    u4 = true;
    local v79 = FishingMinigame.new(LocalPlayer:WaitForChild("PlayerGui"), u51);
    local success, result = pcall(v79.Play, v79);

    if not success then
        warn("[Fishing] the minigame broke: " .. tostring(result));
    end;

    u52 = false;
    v79:Destroy();
    u4 = false;
    u5 = os.clock() + (Minigame.ReelLock or 0);
end;

local function watchState(u80, p81, p82, p83, p84, p85, p86) -- Line: 211
    -- upvalues: Config (copy), LocalPlayer (copy), u7 (copy), Cast (copy), minigameOptions (copy), FishingMinigame (copy)
    local Minigame = Config.Minigame;

    if typeof(u80) ~= "Instance" or (u80 == LocalPlayer or (not Minigame or Minigame.OnScreen)) then
        return;
    end;

    local v87 = u7[u80];

    if v87 then
        if v87.seq < p81 then
            v87.seq = p81;
            v87.minigame:SetState(p82, p83, p84, p85);
        end;

        return;
    end;

    local v88 = Cast.state(u80);

    if not v88 or v88.phase ~= "bite" then
        return;
    end;

    local v89 = minigameOptions(v88.rarityName, u80);

    if not v89.World then
        return;
    end;

    v89.HookSize = p86;
    local u90 = FishingMinigame.new(LocalPlayer:WaitForChild("PlayerGui"), v89);
    local u91 = {
        minigame = u90,
        seq = p81
    };
    u7[u80] = u91;
    u90:SetState(p82, p83, p84, p85);
    task.spawn(function() -- Line: 231
        -- upvalues: u90 (copy), u7 (ref), u80 (copy), u91 (ref)
        local success, result = pcall(u90.Mirror, u90);

        if not success then
            warn("[Fishing] a shared minigame broke: " .. tostring(result));
        end;

        u90:Destroy();

        if u7[u80] == u91 then
            u7[u80] = nil;
        end;
    end);
end;

local function stopWatching(p92, p93) -- Line: 239
    -- upvalues: u7 (copy)
    local v94 = u7[p92];

    if v94 then
        v94.minigame:End(p93);
    end;
end;

local function activated() -- Line: 244
    -- upvalues: u4 (ref), u2 (ref), LocalPlayer (copy), Config (copy), u9 (ref), Cast (copy), canPress (copy), aim (copy), FishingRemote (copy), Animations (copy)
    if not (u4 or u2) then
        local Character = LocalPlayer.Character;
        local v95;

        if Character then
            v95 = Character:FindFirstChild(Config.StateName);
        else
            v95 = Character;
        end;

        local v96;

        if v95 == nil or v95 == u9 then
            v96 = false;
        else
            v96 = Character:FindFirstChild(Config.ToolName) ~= nil;
        end;

        if v96 then
            if Cast.state(LocalPlayer) or not canPress() then
                return;
            end;

            local u97 = aim();

            if not u97 then
                return;
            end;

            local math_random_ret = math.random(1, 1073741824);
            u2 = true;
            Cast.castSound(LocalPlayer);
            FishingRemote:FireServer("windup");

            local function release() -- Line: 253
                -- upvalues: u2 (ref), LocalPlayer (ref), Config (ref), u9 (ref), Cast (ref), u97 (copy), math_random_ret (copy), FishingRemote (ref)
                u2 = false;
                local Character2 = LocalPlayer.Character;
                local v98;

                if Character2 then
                    v98 = Character2:FindFirstChild(Config.StateName);
                else
                    v98 = Character2;
                end;

                local v99;

                if v98 == nil or v98 == u9 then
                    v99 = false;
                else
                    v99 = Character2:FindFirstChild(Config.ToolName) ~= nil;
                end;

                if v99 then
                    local v100 = Config.Shake and Config.Shake.Cast;

                    if v100 and shared.addshake then
                        shared.addshake(v100);
                    end;

                    Cast.cast(LocalPlayer, u97, math_random_ret);
                    FishingRemote:FireServer("cast", u97, math_random_ret);
                end;
            end;

            if not Animations.play("Cast", "Cast", release) then
                task.delay(Config.CastDelay, release);
            end;
        end;
    end;
end;

function u1.cancel() -- Line: 266
    -- upvalues: LocalPlayer (copy), u9 (ref), Config (copy), Cast (copy)
    local Character = LocalPlayer.Character;
    local v101;

    if Character then
        v101 = Character:FindFirstChild(Config.StateName);
    else
        v101 = Character;
    end;

    u9 = v101;
    Cast.cancel(LocalPlayer);

    if Character then
        Character:SetAttribute("FishingLine", nil);
    end;
end;

function u1.click(p102, p103) -- Line: 273
    -- upvalues: FishingMinigame (copy), LocalPlayer (copy), Config (copy), u9 (ref), u4 (ref), u5 (ref), Cast (copy), FishingRemote (copy), u1 (copy)
    FishingMinigame.Pressed = p102;

    if p102 then
        local Character = LocalPlayer.Character;
        local v104;

        if Character then
            v104 = Character:FindFirstChild(Config.StateName);
        else
            v104 = Character;
        end;

        local v105;

        if v104 == nil or v104 == u9 then
            v105 = false;
        else
            v105 = Character:FindFirstChild(Config.ToolName) ~= nil;
        end;

        if v105 then
            if u4 or os.clock() < u5 then
                return true;
            end;

            local v106 = Cast.state(LocalPlayer);

            if v106 and v106.phase == "nibble" then
                FishingRemote:FireServer("hook");
                Cast.hook(LocalPlayer);

                return true;
            end;

            if v106 and (v106.missedAt and os.clock() - v106.missedAt < (Config.Bite.LateClick or 0)) then
                return true;
            end;

            if LocalPlayer:GetAttribute("Mobile") and not p103 then
                return true;
            end;

            local Character2 = LocalPlayer.Character;

            if Character2:FindFirstChild("DoingEmote") and Character2:FindFirstChild("Communicate") then
                Character2.Communicate:FireServer({
                    Goal = "CancelEmote"
                });

                return true;
            end;

            u1.cancel();

            return false;
        end;
    end;

    return false;
end;

local function faceBait(p107, p108, p109) -- Line: 294
    -- upvalues: Config (copy)
    local HumanoidRootPart = p107:FindFirstChild("HumanoidRootPart");
    local v110;

    if HumanoidRootPart then
        v110 = (p108.target - HumanoidRootPart.Position) * Vector3.new(1, 0, 1);
    else
        v110 = HumanoidRootPart;
    end;

    local v111;

    if HumanoidRootPart then
        v111 = HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1);
    else
        v111 = HumanoidRootPart;
    end;

    if not (v110 and (v110.Magnitude >= 0.5 and v111.Magnitude >= 0.001)) then
        return;
    end;

    local Y = v111.Unit:Cross(v110.Unit).Y;
    local v112 = v111.Unit:Dot(v110.Unit);
    local math_atan2_ret = math.atan2(Y, v112);

    if math.abs(math_atan2_ret) < 0.02 then
        return;
    end;

    HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position) * CFrame.Angles(0, math_atan2_ret * (1 - math.exp(-(Config.BiteTurn or 16) * p109)), 0) * HumanoidRootPart.CFrame.Rotation;
end;

local function fishingStep(p113) -- Line: 304
    -- upvalues: LocalPlayer (copy), Config (copy), u9 (ref), u14 (ref), u1 (copy), Cast (copy), u10 (ref), u2 (ref), faceBait (copy), FishingRemote (copy), u11 (ref), u12 (ref), activated (copy), Animations (copy)
    local Character = LocalPlayer.Character;

    if not Character then
        return;
    end;

    local Character2 = LocalPlayer.Character;
    local v114;

    if Character2 then
        v114 = Character2:FindFirstChild(Config.StateName);
    else
        v114 = Character2;
    end;

    local v115;

    if v114 == nil or v114 == u9 then
        v115 = false;
    else
        v115 = Character2:FindFirstChild(Config.ToolName) ~= nil;
    end;

    local v116 = Character:FindFirstChild("DoingEmote") ~= nil;

    if v116 then
        u14 = os.clock();
    end;

    local v117;

    if os.clock() - u14 > 0.6 then
        v117 = Character:FindFirstChild("Freeze") or Character:FindFirstChild("Slowed");
    else
        v117 = false;
    end;

    if v115 and (v117 or Character:FindFirstChild("Ragdoll")) then
        u1.cancel();
        v115 = false;
    end;

    local v118 = Cast.state(LocalPlayer);
    local v119;

    if v118 then
        v119 = v118.phase;
    else
        v119 = v118;
    end;

    if v119 == "bite" then
        u10 = v118;
    end;

    if u10 ~= v118 then
        u10 = nil;
    end;

    local v120;

    if Config.LockMovement == false or not v115 then
        v120 = nil;
    else
        v120 = u10 ~= nil and true or (u2 or nil);
    end;

    if Character:GetAttribute("FishingLine") ~= v120 then
        Character:SetAttribute("FishingLine", v120);
    end;

    if v115 and v119 == "bite" then
        faceBait(Character, v118, p113);
    end;

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");

    if v115 and (HumanoidRootPart and (v119 == "fly" or (v119 == "wait" or v119 == "nibble"))) and (v118.target - HumanoidRootPart.Position).Magnitude > (Config.LineLimit or 60) then
        Cast.reel(LocalPlayer);
        FishingRemote:FireServer("reel");
        v119 = nil;
    end;

    local v121 = Character:FindFirstChildOfClass("Humanoid");
    local v122;

    if v121 == nil then
        v122 = false;
    else
        v122 = not v120 and (v121.MoveDirection.Magnitude > 0.05 and true or v121.FloorMaterial == Enum.Material.Air);
    end;

    local v123 = v115 and Character:FindFirstChild(Config.StateName) or nil;

    if v123 == u11 then
        if v123 and (u12 > 0 and u12 <= os.clock()) then
            u12 = 0;
            activated();
        end;
    else
        u11 = v123;
        u12 = v123 and os.clock() + (Config.AutoCast or 0.35) or 0;
    end;

    if not Config.Animations then
        return;
    end;

    if not v115 then
        Animations.loop(nil);

        return;
    end;

    if v119 == "bite" then
        Animations.loop("StrugglingIdle");

        return;
    end;

    if v116 and not u2 then
        Animations.loop(nil);
        Animations.fade("Cast", 0.15);

        return;
    end;

    if v122 and (v119 == "fly" or (v119 == "wait" or v119 == "nibble")) then
        Animations.fade("Cast", 0.15);
    end;

    Animations.loop("HoldIdle");
end;

local function watchPrompt() -- Line: 352
    -- upvalues: CollectionService (copy), Config (copy), LocalPlayer (copy), u9 (ref), activated (copy), RunService (copy), u2 (ref), u4 (ref), u12 (ref), Cast (copy)
    local u124 = CollectionService:GetTagged(Config.PromptTag)[1] or CollectionService:GetInstanceAddedSignal(Config.PromptTag):Wait();
    local Parent = u124.Parent;
    u124.Enabled = false;
    local u125 = 0;
    u124.Triggered:Connect(function(p126) -- Line: 357
        -- upvalues: LocalPlayer (ref), Config (ref), u9 (ref), activated (ref)
        if p126 == LocalPlayer then
            local Character = LocalPlayer.Character;
            local v127;

            if Character then
                v127 = Character:FindFirstChild(Config.StateName);
            else
                v127 = Character;
            end;

            local v128;

            if v127 == nil or v127 == u9 then
                v128 = false;
            else
                v128 = Character:FindFirstChild(Config.ToolName) ~= nil;
            end;

            if v128 then
                activated();
            end;
        end;
    end);
    RunService.Heartbeat:Connect(function() -- Line: 360
        -- upvalues: u125 (ref), u124 (copy), LocalPlayer (ref), Config (ref), u2 (ref), u4 (ref), u12 (ref), Cast (ref), Parent (copy), u9 (ref)
        local os_clock_ret = os.clock();

        if os_clock_ret - u125 < 0.1 or not u124.Parent then
            return;
        end;

        u125 = os_clock_ret;
        local Character = LocalPlayer.Character;
        local v129;

        if Character then
            v129 = Character:FindFirstChild("HumanoidRootPart");
        else
            v129 = Character;
        end;

        local v130;

        if Character then
            v130 = Character:FindFirstChildOfClass("Humanoid");
        else
            v130 = Character;
        end;

        local v131;

        if v129 and (v130 and (v130.Health > 0 and not (Character:FindFirstChild("HoldingPresent") or (Config.inLake(v129.Position) or (u2 or (u4 or (u12 ~= 0 or Cast.state(LocalPlayer)))))))) then
            v131 = Config.waterNear(v129.Position);

            if v131 then
                v131 = Config.waterNear(v129.Position + v129.CFrame.LookVector * Vector3.new(5, 0, 5)) or v131;
            end;
        else
            v131 = nil;
        end;

        if v131 and (Parent.WorldPosition - v131).Magnitude > 7 then
            Parent.WorldPosition = v131 + Vector3.new(0, 1.5, 0);
        end;

        local Character2 = LocalPlayer.Character;
        local v132;

        if Character2 then
            v132 = Character2:FindFirstChild(Config.StateName);
        else
            v132 = Character2;
        end;

        local v133;

        if v132 == nil or v132 == u9 then
            v133 = false;
        else
            v133 = Character2:FindFirstChild(Config.ToolName) ~= nil;
        end;

        local v134 = v133 and "Cast" or "Fish";

        if u124.ActionText ~= v134 then
            u124.ActionText = v134;
        end;

        if u124.Enabled ~= (v131 ~= nil) then
            u124.Enabled = v131 ~= nil;
        end;
    end);
end;

function u1.start() -- Line: 381
    -- upvalues: FishingRemote (copy), LocalPlayer (copy), Cast (copy), u13 (ref), u7 (copy), onBite (copy), Config (copy), CatchPopup (copy), ScreenFlash (copy), RunService (copy), fishingStep (copy), ReelState (copy), watchState (copy), Players (copy), watchPrompt (copy), Animations (copy), u8 (copy), SoundService (copy), script_Parent (copy), FishingMinigame (copy), ContentProvider (copy)
    FishingRemote.OnClientEvent:Connect(function(p135, p136, p137, p138, p139) -- Line: 382
        -- upvalues: LocalPlayer (ref), Cast (ref), u13 (ref), u7 (ref)
        if p135 == LocalPlayer and p136 == "fish" then
            Cast.fish(LocalPlayer, p138, p139);

            return;
        end;

        if p135 == LocalPlayer and p136 == "prize" then
            u13 = {
                Name = p137
            };

            return;
        end;

        if typeof(p135) ~= "Instance" or p135 == LocalPlayer then
            return;
        end;

        if p136 == "windup" then
            Cast.castSound(p135);

            return;
        end;

        if p136 == "cast" then
            Cast.cast(p135, p137, p138, p139);

            return;
        end;

        if p136 == "hook" then
            Cast.hook(p135);

            return;
        end;

        if p136 == "reel" then
            local v140 = u7[p135];

            if v140 then
                v140.minigame:End(false);
            end;

            Cast.reel(p135);

            return;
        end;

        if p136 == "fail" then
            local v141 = u7[p135];

            if v141 then
                v141.minigame:End(false);
            end;

            Cast.failSound(p135);

            return;
        end;

        if p136 == "snap" then
            local v142 = u7[p135];

            if v142 then
                v142.minigame:End(false);
            end;

            Cast.snap(p135);

            return;
        end;

        if p136 ~= "catch" then
            if p136 == "stop" then
                local v143 = u7[p135];

                if v143 then
                    v143.minigame:End(nil);
                end;

                Cast.cancel(p135);
            end;

            return;
        end;

        local v144 = u7[p135];

        if v144 then
            v144.minigame:End(true);
        end;

        Cast.land(p135, p138);
    end);
    Cast.onBite = onBite;

    function Cast.onReveal(p145) -- Line: 416
        -- upvalues: Config (ref), CatchPopup (ref), u13 (ref)
        local v146 = Config.Prizes and Config.Prizes[p145 or "Normal"];
        CatchPopup.show(p145, v146 and u13 or nil);

        if v146 then
            u13 = nil;
        end;
    end;

    local Attribute = LocalPlayer:GetAttribute("Gingerbread");
    LocalPlayer:GetAttributeChangedSignal("Gingerbread"):Connect(function() -- Line: 422
        -- upvalues: LocalPlayer (ref), Config (ref), Attribute (ref), ScreenFlash (ref)
        local Attribute2 = LocalPlayer:GetAttribute("Gingerbread");
        local Gingerbread = Config.Gingerbread;

        if Gingerbread and (Attribute and (Attribute2 and Attribute < Attribute2)) then
            ScreenFlash.vignette(Gingerbread.Flash);
        end;

        Attribute = Attribute2;
    end);
    RunService.Heartbeat:Connect(fishingStep);
    ReelState.OnClientEvent:Connect(watchState);
    Players.PlayerRemoving:Connect(function(p147) -- Line: 430
        -- upvalues: u7 (ref), Cast (ref)
        local v148 = u7[p147];

        if v148 then
            v148.minigame:End(nil);
        end;

        Cast.cancel(p147);
    end);
    task.spawn(watchPrompt);
    task.spawn(function() -- Line: 435
        -- upvalues: Config (ref), Animations (ref), u8 (ref), SoundService (ref), script_Parent (ref), FishingMinigame (ref), ContentProvider (ref)
        if Config.Animations then
            Animations.preload();
        end;

        local u149 = {};

        local function add(p150) -- Line: 438
            -- upvalues: u149 (copy), u8 (ref), Config (ref), SoundService (ref), add (copy)
            if typeof(p150) ~= "string" then
                if typeof(p150) == "table" then
                    for _, v in pairs(p150) do
                        add(v);
                    end;
                end;

                return;
            end;

            local v151 = u8[p150];

            if not v151 then
                v151 = Instance.new("Sound");
                v151.Name = "FishingSound";
                v151.SoundId = p150;
                v151.Volume = Config.Sounds and Config.Sounds.Volume or 0.5;
                v151.SoundGroup = SoundService:FindFirstChild("Sounds");
                v151.Parent = SoundService;
                u8[p150] = v151;
            end;

            table.insert(u149, v151);
        end;

        for _, v in pairs(Config.Sounds or {}) do
            add(v);
        end;

        add(Config.Alert and Config.Alert.Sound);
        add(Config.HookAlert and Config.HookAlert.Sound);
        local Assets = script_Parent:WaitForChild("Assets");
        table.insert(u149, Assets:WaitForChild("ReelBar"));
        table.insert(u149, FishingMinigame.FishTint);

        for _, v in pairs(Config.Catch.Models or {}) do
            table.insert(u149, script_Parent.Assets:WaitForChild(v));
        end;

        ContentProvider:PreloadAsync(u149);
    end);
end;

return u1;