-- LocalScript: BombClient
-- Path: ReplicatedStorage/RaceGame/Client/BombClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local ContentProvider = game:GetService("ContentProvider");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local KartContact = require(KartShared:WaitForChild("KartContact"));
local ItemUse = require(KartShared:WaitForChild("ItemUse"));
local EffectBudget = require(KartShared:WaitForChild("EffectBudget"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local BombBlast = require(KartShared:WaitForChild("BombBlast"));
local BombEvent = KartShared:WaitForChild("BombEvent");
local BombHopEvent = KartShared:WaitForChild("BombHopEvent");
local Bomb = RaceGame:WaitForChild("BombAssets"):WaitForChild("Bomb");
local BombTick = RaceGame:WaitForChild("KartSounds"):WaitForChild("BombTick");
task.spawn(function() -- Line: 19
    -- upvalues: ContentProvider (copy), Bomb (copy)
    pcall(ContentProvider.PreloadAsync, ContentProvider, { Bomb });
end);
local LocalPlayer = Players.LocalPlayer;
local CFrame_Angles_ret = CFrame.Angles(-1.5707963267948966, 0, 0);
local BombGrowTime = KartConfig.BombGrowTime;
local u1 = BombGrowTime + KartConfig.BombBobTime;
local u2 = u1 + KartConfig.BombHoverTime;
local u3 = u2 + KartConfig.BombShrinkTime;
local u4 = u3 + KartConfig.BombRegrowTime;
local u5 = u4 + KartConfig.BombTickTime;
local u6 = Bomb.Size.Y / 2;
local Folder = Instance.new("Folder");
Folder.Name = "BombEffects";
Folder.Parent = workspace;
local u7 = {};

local function outCubic(p8) -- Line: 49
    return 1 - (1 - p8) ^ 3;
end;

local function outBack(p9) -- Line: 53
    return 1 + 2.70158 * (p9 - 1) ^ 3 + 1.70158 * (p9 - 1) ^ 2;
end;

local function inBack(p10) -- Line: 58
    return 2.70158 * p10 ^ 3 - 1.70158 * p10 ^ 2;
end;

local function smooth(p11) -- Line: 63
    return p11 * p11 * (3 - 2 * p11);
end;

local function overHead(p12) -- Line: 67
    -- upvalues: Targeting (copy), KartConfig (copy), u6 (copy)
    if not (p12 and p12.Parent) then
        return nil;
    end;

    local v13 = Targeting.rootOf(p12);
    local v14 = Targeting.headOf(p12);
    local v15;

    if v14 then
        v15 = v14.Position + Vector3.new(0, v14.Size.Y / 2, 0);
    else
        if not v13 then
            return nil;
        end;

        v15 = v13.Position + Vector3.new(0, 4, 0);
    end;

    local v16 = not v13 and Vector3.new(0, 0, 1) or v13.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(v16.X, 0, v16.Z);
    local v17 = Vector3_new_ret.Magnitude <= 0.01 and Vector3.new(0, 0, 1) or Vector3_new_ret.Unit;

    return {
        at = v15 + Vector3.new(0, KartConfig.BombGap + u6 * KartConfig.BombScale, 0),
        look = v17
    };
end;

local function middleOf(p18) -- Line: 87
    -- upvalues: Targeting (copy)
    if not p18 then
        return nil;
    end;

    local v19 = p18.Parent and Targeting.riderOf(p18);

    if v19 then
        v19 = v19:FindFirstChild("HumanoidRootPart");
    end;

    if v19 then
        return v19.Position;
    end;

    local v20 = p18.Parent and Targeting.rootOf(p18);

    if v20 then
        v20 = v20.Position;
    end;

    return v20;
end;

local function spotFrom(p21) -- Line: 100
    -- upvalues: KartConfig (copy), u6 (copy)
    return typeof(p21) == "Vector3" and {
        look = Vector3.new(0, 0, 1),
        at = p21 + Vector3.new(0, 4 + KartConfig.BombGap + u6 * KartConfig.BombScale, 0)
    } or nil;
end;

local Karts = workspace:WaitForChild("Karts");

local function present(p22, p23) -- Line: 108
    -- upvalues: Karts (copy)
    if p22 and p22.Parent or not p23 then
        return p22;
    end;

    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == p23 then
            return child;
        end;
    end;

    return p22;
end;

local function pose(p24, p25, p26, p27, p28, p29) -- Line: 120
    -- upvalues: CFrame_Angles_ret (copy), KartConfig (copy)
    p24.part.CFrame = CFrame.lookAt(p25, p25 + p26) * CFrame.new(p28) * p29 * CFrame_Angles_ret;
    p24.mesh.Scale = p24.baseScale * (math.max(p27, 0) * KartConfig.BombScale);

    if p24.fuse then
        p24.fuse.Position = p24.fuseAt * (math.max(p27, 0) * KartConfig.BombScale);
        local v30 = p27 >= 0.6;

        if v30 ~= p24.lit then
            p24.lit = v30;

            for _, child in p24.fuse:GetChildren() do
                child.Enabled = v30;
            end;
        end;
    end;
end;

local function drift(p31) -- Line: 135
    -- upvalues: KartConfig (copy)
    local v32 = p31 * 3.141592653589793 * 2 / KartConfig.BombFloatTime;
    local v33 = math.sin(v32) * KartConfig.BombFloat;
    local v34 = math.sin(v32 * 0.63 + 1.3) * KartConfig.BombFloat * 0.5;
    local v35 = math.sin(v32 * 0.81 + 0.4) * KartConfig.BombFloatTilt;
    local v36 = math.sin(v32 * 0.57 + 2.2) * KartConfig.BombFloatTilt * 0.7;

    return Vector3.new(v34, v33, 0), CFrame.Angles(math.rad(v36), 0, (math.rad(v35)));
end;

local function tickTimes() -- Line: 144
    -- upvalues: KartConfig (copy)
    local BombTickTime = KartConfig.BombTickTime;
    local v37 = 0;
    local v38 = {};

    while v37 < BombTickTime do
        table.insert(v38, v37);
        v37 = v37 + (KartConfig.BombTickGapStart + (KartConfig.BombTickGapEnd - KartConfig.BombTickGapStart) * (v37 / BombTickTime));
    end;

    return v38;
end;

local function stopAmbience(p39, p40) -- Line: 155
    if p39.ambience then
        p39.ambience.stop(p40);
        p39.ambience = nil;
    end;
end;

local function setFlash(p41, p42) -- Line: 162
    -- upvalues: KartConfig (copy)
    local highlight = p41.highlight;
    highlight.Enabled = p42 > 0;
    highlight.FillTransparency = 1 - p42 * (1 - KartConfig.BombTickFill);
    highlight.OutlineTransparency = 1 - p42 * (1 - KartConfig.BombTickOutline);
end;

local function update(p43, p44) -- Line: 169
    -- upvalues: u5 (copy), u3 (copy), drift (copy), present (copy), overHead (copy), BombGrowTime (copy), Targeting (copy), pose (copy), u1 (copy), KartConfig (copy), u2 (copy), u4 (copy), KartSfx (copy), BombTick (copy)
    local v45;

    if p43.going then
        v45 = u5;
    else
        v45 = u3;
    end;

    if v45 <= p44 then
        return false;
    end;

    local v46, v47 = drift(p44);
    p43.from = present(p43.from, p43.fromId);
    p43.victim = present(p43.victim, p43.victimId);
    local victimSeen = p43.victimSeen;

    if not victimSeen then
        if p43.victim == nil then
            victimSeen = false;
        else
            victimSeen = p43.victim.Parent ~= nil;
        end;
    end;

    p43.victimSeen = victimSeen;

    if p44 < u3 then
        p43.fromSpot = overHead(p43.from) or p43.fromSpot;
        local fromSpot = p43.fromSpot;

        if not fromSpot then
            return false;
        end;

        if p44 < BombGrowTime then
            local math_clamp_ret = math.clamp(p44 / BombGrowTime, 0, 1);
            local from = p43.from;
            local v48;

            if from then
                local v49 = from.Parent and Targeting.riderOf(from);

                if v49 then
                    v49 = v49:FindFirstChild("HumanoidRootPart");
                end;

                if v49 then
                    v48 = v49.Position;
                else
                    v48 = from.Parent and Targeting.rootOf(from);

                    if v48 then
                        v48 = v48.Position;
                    end;
                end;
            else
                v48 = nil;
            end;

            pose(p43, (v48 or fromSpot.at):Lerp(fromSpot.at, 1 - (1 - math_clamp_ret) ^ 3), fromSpot.look, 1 + 2.70158 * (math_clamp_ret - 1) ^ 3 + 1.70158 * (math_clamp_ret - 1) ^ 2, v46, v47);
        elseif p44 < u1 then
            local v50 = (p44 - BombGrowTime) / KartConfig.BombBobTime;
            local v51 = v50 * 3.141592653589793 * 2 * KartConfig.BombBobs;
            local math_sin_ret = math.sin(v50 * 3.141592653589793);
            local v52 = math.sin(v51) * KartConfig.BombBobHeight * math_sin_ret;
            local v53 = -math.cos(v51) * KartConfig.BombBobTilt * math_sin_ret;
            local v54 = math.sin(v51 / 2) * KartConfig.BombBobTilt * math_sin_ret;
            local v55 = v47 * CFrame.Angles(0, math.rad(v54), (math.rad(v53)));
            pose(p43, fromSpot.at, fromSpot.look, 1, v46 + Vector3.new(0, v52, 0), v55);
        elseif p44 < u2 then
            pose(p43, fromSpot.at, fromSpot.look, 1, v46, v47);
        else
            local math_clamp_ret = math.clamp((p44 - u2) / KartConfig.BombShrinkTime, 0, 1);
            pose(p43, fromSpot.at, fromSpot.look, 1 - (2.70158 * math_clamp_ret ^ 3 - 1.70158 * math_clamp_ret ^ 2), v46, v47);

            if not p43.going then
                local BombShrinkTime = KartConfig.BombShrinkTime;

                if p43.ambience then
                    p43.ambience.stop(BombShrinkTime);
                    p43.ambience = nil;
                end;
            end;
        end;

        local highlight = p43.highlight;
        highlight.Enabled = false;
        highlight.FillTransparency = 1 - 0 * (1 - KartConfig.BombTickFill);
        highlight.OutlineTransparency = 1 - 0 * (1 - KartConfig.BombTickOutline);

        return true;
    end;

    p43.victimSpot = overHead(p43.victim) or p43.victimSpot;
    local victimSpot = p43.victimSpot;

    if not victimSpot then
        return false;
    end;

    local at = victimSpot.at;
    local hop = p43.hop;

    if hop then
        local v56 = (p44 - hop.t) / KartConfig.BombHopTime;

        if v56 < 1 then
            hop.spot = overHead(hop.from) or hop.spot;
            local v57;

            if hop.spot then
                v57 = hop.spot.at;
            else
                v57 = at;
            end;

            local math_clamp_ret = math.clamp(v56, 0, 1);
            local v58 = v57:Lerp(at, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
            local v59 = math.sin(math_clamp_ret * 3.141592653589793) * KartConfig.BombHopHeight;
            at = v58 + Vector3.new(0, v59, 0);
        else
            p43.hop = nil;
        end;
    end;

    if not p43.arrived then
        p43.arrived = true;

        if p44 < u4 then
            KartSfx.play("BombAppear", p43.part, {
                volume = KartConfig.BombAppearOtherVolume,
                skip = p44 - u3
            });
        end;
    end;

    if p44 < u4 then
        local math_clamp_ret = math.clamp((p44 - u3) / KartConfig.BombRegrowTime, 0, 1);
        pose(p43, at, victimSpot.look, 1 + 2.70158 * (math_clamp_ret - 1) ^ 3 + 1.70158 * (math_clamp_ret - 1) ^ 2, v46, v47);
        local highlight = p43.highlight;
        highlight.Enabled = false;
        highlight.FillTransparency = 1 - 0 * (1 - KartConfig.BombTickFill);
        highlight.OutlineTransparency = 1 - 0 * (1 - KartConfig.BombTickOutline);

        return true;
    end;

    local v60 = p44 - u4;
    local v61 = 0;
    local v62 = nil;

    for i, v in p43.ticks do
        if v60 < v then
            break;
        end;

        v62 = v;
        v61 = i;
    end;

    if (p43.tickIndex or 0) < v61 then
        p43.tickIndex = v61;

        if v60 - v62 < 0.15 then
            local v63 = 1 + KartConfig.BombTickPitchRise * math.clamp(v62 / KartConfig.BombTickTime, 0, 1);
            KartSfx.play("BombTick", p43.part, {
                speed = BombTick.PlaybackSpeed * v63
            });
        end;
    end;

    local v64 = not v62 and 0 or 1 - math.clamp((v60 - v62) / KartConfig.BombTickFlash, 0, 1);
    local v65 = v64 * v64;
    pose(p43, at, victimSpot.look, 1 + (KartConfig.BombTickPulse - 1) * v65, v46, v47);
    local highlight = p43.highlight;
    highlight.Enabled = v65 > 0;
    highlight.FillTransparency = 1 - v65 * (1 - KartConfig.BombTickFill);
    highlight.OutlineTransparency = 1 - v65 * (1 - KartConfig.BombTickOutline);

    return true;
end;

local u66 = {};

local function myKart() -- Line: 270
    -- upvalues: Targeting (copy), LocalPlayer (copy)
    for _, v in Targeting.all() do
        if Targeting.userIdOf(v) == LocalPlayer.UserId then
            return v;
        end;
    end;

    return nil;
end;

local function report(p67) -- Line: 279
    -- upvalues: u66 (copy), BombHopEvent (copy)
    local os_clock_ret = os.clock();

    if os_clock_ret - (u66[p67] or (-1 / 0)) >= 0.3 then
        u66[p67] = os_clock_ret;
        BombHopEvent:FireServer(p67);
    end;
end;

local function checkTouches(p68) -- Line: 287
    -- upvalues: u7 (copy), u3 (copy), u5 (copy), KartConfig (copy), myKart (copy), Targeting (copy), KartContact (copy), u66 (copy), BombHopEvent (copy)
    local v69 = nil;
    local v70 = nil;

    for _, v in u7 do
        local v71 = p68 - v.start;

        if v.victim and (v71 >= u3 and u5 - KartConfig.BombHopTime >= v71) then
            if not v69 then
                v69 = myKart();

                if v69 then
                    v70 = Targeting.rootOf(v69);
                else
                    v70 = v69;
                end;

                if not v70 then
                    return;
                end;
            end;

            if v.victim == v69 then
                for _, v2 in Targeting.all() do
                    local v72;

                    if v2 == v69 then
                        v72 = false;
                    else
                        v72 = Targeting.rootOf(v2);
                    end;

                    if v72 and KartContact.touch(v70, v72, KartConfig.KartHitMargin) then
                        local os_clock_ret = os.clock();

                        if os_clock_ret - (u66[v2] or (-1 / 0)) >= 0.3 then
                            u66[v2] = os_clock_ret;
                            BombHopEvent:FireServer(v2);
                        end;
                    end;
                end;
            else
                local v73 = v.victim.Parent and Targeting.rootOf(v.victim);

                if v73 and KartContact.touch(v70, v73, KartConfig.KartHitMargin) then
                    local victim = v.victim;
                    local os_clock_ret = os.clock();

                    if os_clock_ret - (u66[victim] or (-1 / 0)) >= 0.3 then
                        u66[victim] = os_clock_ret;
                        BombHopEvent:FireServer(victim);
                    end;
                end;
            end;
        end;
    end;
end;

local function goOff(p74) -- Line: 317
    -- upvalues: Targeting (copy), Folder (copy), BombBlast (copy), Players (copy)
    if not p74.victimSeen then
        return;
    end;

    local victim = p74.victim;
    local v75 = victim.Parent and Targeting.groundCFrame(victim);
    local v76;

    if v75 then
        v76 = v75.Position;
    else
        v76 = p74.part.Position;
    end;

    local v77 = { Folder, BombBlast.folder() };

    for _, v in { "Karts", "IceEffects", "NoiseExplosionFx", "Effects" } do
        local v78 = workspace:FindFirstChild(v);

        if v78 then
            table.insert(v77, v78);
        end;
    end;

    for _, v in Targeting.all() do
        table.insert(v77, v);
    end;

    for _, v in Players:GetPlayers() do
        if v.Character then
            table.insert(v77, v.Character);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    RaycastParams_new_ret.FilterDescendantsInstances = v77;
    RaycastParams_new_ret.RespectCanCollide = true;
    RaycastParams_new_ret.IgnoreWater = true;
    local v79 = workspace:Raycast(v76 + Vector3.new(0, 3, 0), Vector3.new(-0, -17, -0), RaycastParams_new_ret);

    if v79 then
        BombBlast.explode(v79.Position, v79.Normal, true, v77);

        return;
    end;

    BombBlast.explode(p74.part.Position, Vector3.new(0, 1, 0), false, v77);
end;

RunService.RenderStepped:Connect(function() -- Line: 353
    -- upvalues: u7 (copy), checkTouches (copy), update (copy), u5 (copy), goOff (copy)
    if #u7 == 0 then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    checkTouches(ServerTimeNow);

    for i = #u7, 1, -1 do
        local v80 = u7[i];
        local v81 = ServerTimeNow - v80.start;
        local v82;

        if update(v80, v81) then
            v82 = i;
        else
            if v80.going and (u5 <= v81 and v81 < u5 + 1) then
                local success, result = pcall(goOff, v80);

                if not success then
                    warn("[BombClient] the explosion didn\'t play: " .. tostring(result));
                end;
            end;

            if v80.ambience then
                v80.ambience.stop(nil);
                v80.ambience = nil;
            end;

            v80.part:Destroy();
            table.remove(u7, i);
            v82 = i;
        end;
    end;
end);
BombEvent.OnClientEvent:Connect(function(p83, p84, p85, p86, p87, p88) -- Line: 376
    -- upvalues: u7 (copy), Bomb (copy), EffectBudget (copy), KartConfig (copy), Folder (copy), u6 (copy), tickTimes (copy), BombGrowTime (copy), KartSfx (copy)
    if p83 == "Clear" then
        for _, v in u7 do
            if v.ambience then
                v.ambience.stop(nil);
                v.ambience = nil;
            end;

            v.part:Destroy();
        end;

        table.clear(u7);

        return;
    end;

    if typeof(p86) ~= "number" then
        return;
    end;

    local v89 = typeof(p88) ~= "table" and {} or p88;
    local v90 = Bomb:Clone();
    v90.Anchored = true;
    v90.CanCollide = false;
    v90.CanQuery = false;
    v90.CanTouch = false;
    local v91 = v90:FindFirstChildOfClass("SpecialMesh");

    if not v91 then
        v90:Destroy();

        return;
    end;

    local Scale = v91.Scale;
    v91.Scale = Vector3.new(0, 0, 0);
    local Fuse = v90:FindFirstChild("Fuse");

    for _, v in not Fuse and {} or Fuse:GetChildren() do
        v.Rate = v.Rate * EffectBudget.share();
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Name = "TickFlash";
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.FillColor = KartConfig.BombTickColor;
    Highlight.OutlineColor = KartConfig.BombTickColor;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Enabled = false;
    Highlight.Adornee = v90;
    Highlight.Parent = v90;
    v90.Parent = Folder;
    local v92 = {
        lit = false,
        victimSeen = false,
        id = p87,
        part = v90,
        mesh = v91,
        baseScale = Scale,
        highlight = Highlight,
        fuse = Fuse
    };

    if Fuse then
        Fuse = Fuse.Position;
    end;

    v92.fuseAt = Fuse;

    if typeof(p84) ~= "Instance" then
        p84 = nil;
    end;

    v92.from = p84;
    v92.fromId = v89.fromId;
    local fromAt = v89.fromAt;
    v92.fromSpot = typeof(fromAt) == "Vector3" and {
        look = Vector3.new(0, 0, 1),
        at = fromAt + Vector3.new(0, 4 + KartConfig.BombGap + u6 * KartConfig.BombScale, 0)
    } or nil;
    local v93;

    if typeof(p85) == "Instance" then
        v93 = p85;
    else
        v93 = nil;
    end;

    v92.victim = v93;
    v92.victimId = v89.victimId;
    local victimAt = v89.victimAt;
    v92.victimSpot = typeof(victimAt) == "Vector3" and {
        look = Vector3.new(0, 0, 1),
        at = victimAt + Vector3.new(0, 4 + KartConfig.BombGap + u6 * KartConfig.BombScale, 0)
    } or nil;
    v92.going = typeof(p85) == "Instance" and true or v89.victimAt ~= nil;
    v92.start = p86;
    v92.ticks = tickTimes();
    table.insert(u7, v92);
    local v94 = workspace:GetServerTimeNow() - p86;
    local math_max_ret = math.max(v94, 0);

    if math_max_ret < BombGrowTime then
        KartSfx.play("BombAppear", v90, {
            skip = math_max_ret
        });
    end;

    v92.ambience = KartSfx.loop("BombAmbience", v90, 0.3, {
        start = "random"
    });
end);
BombHopEvent.OnClientEvent:Connect(function(p95, p96, p97, p98, p99) -- Line: 445
    -- upvalues: u7 (copy), overHead (copy), KartConfig (copy), u6 (copy), KartSfx (copy)
    if typeof(p97) ~= "number" then
        return;
    end;

    for _, v in u7 do
        if v.id == p95 and v.going then
            v.hop = {
                from = v.victim,
                spot = v.victimSpot,
                t = p97 - v.start
            };

            if typeof(p96) ~= "Instance" then
                p96 = nil;
            end;

            v.victim = p96;
            v.victimId = p98;
            v.victimSeen = false;
            v.victimSpot = overHead(v.victim) or (typeof(p99) == "Vector3" and {
                look = Vector3.new(0, 0, 1),
                at = p99 + Vector3.new(0, 4 + KartConfig.BombGap + u6 * KartConfig.BombScale, 0)
            } or nil or v.victimSpot);

            if workspace:GetServerTimeNow() - p97 < 0.15 then
                KartSfx.play("BombAppear", v.part, {
                    volume = KartConfig.BombAppearOtherVolume
                });
            end;

            return;
        end;
    end;
end);

function ItemUse.handlers.Bomb(p100) -- Line: 464
    -- upvalues: BombEvent (copy)
    BombEvent:FireServer();

    return true;
end;

local u101 = {};

local function hook(u102) -- Line: 470
    -- upvalues: u101 (copy), BombEvent (copy)
    if u102:IsA("Tool") and (u102:GetAttribute("Bomb") and not u101[u102]) then
        u101[u102] = true;
        u102.Activated:Connect(function() -- Line: 473
            -- upvalues: BombEvent (ref)
            BombEvent:FireServer();
        end);
        u102.Destroying:Connect(function() -- Line: 476
            -- upvalues: u101 (ref), u102 (copy)
            u101[u102] = nil;
        end);
    end;
end;

LocalPlayer.CharacterAdded:Connect(function(p103) -- Line: 481, Name: watchCharacter
    -- upvalues: hook (copy)
    p103.ChildAdded:Connect(hook);

    for _, child in p103:GetChildren() do
        hook(child);
    end;
end);

if LocalPlayer.Character then
    local Character = LocalPlayer.Character;
    Character.ChildAdded:Connect(hook);

    for _, child in Character:GetChildren() do
        hook(child);
    end;
end;