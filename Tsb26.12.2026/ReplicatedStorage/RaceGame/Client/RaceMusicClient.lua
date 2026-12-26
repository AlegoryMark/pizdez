-- LocalScript: RaceMusicClient
-- Path: ReplicatedStorage/RaceGame/Client/RaceMusicClient

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local RaceFinish = require(KartShared:WaitForChild("RaceFinish"));
local RaceTheme = RaceGame:WaitForChild("KartSounds"):WaitForChild("RaceTheme");
local RaceOpening = RaceGame.KartSounds:WaitForChild("RaceOpening");
local RaceEvent = KartShared:WaitForChild("RaceEvent");
local u1 = nil;

local function fadeAway(u2, p3) -- Line: 22
    -- upvalues: TweenService (copy), KartConfig (copy)
    local v4 = TweenService:Create(u2, TweenInfo.new(p3 or KartConfig.RaceMusicFadeOut, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Volume = 0
    });
    v4.Completed:Once(function() -- Line: 24
        -- upvalues: u2 (copy)
        u2:Destroy();
    end);
    v4:Play();
end;

local u5 = nil;

local function playOpening(u6) -- Line: 32
    -- upvalues: u5 (ref), fadeAway (copy), RaceOpening (copy), SoundService (copy), KartConfig (copy), RunService (copy)
    if u5 then
        fadeAway(u5);
        u5 = nil;
    end;

    if typeof(u6) ~= "table" or (typeof(u6.start) ~= "number" or typeof(u6.go) ~= "number") then
        return;
    end;

    local v7 = RaceOpening:Clone();
    v7.Parent = SoundService;
    u5 = v7;
    local v8 = u6.go - KartConfig.RaceMusicLead;

    local function place() -- Line: 44
        -- upvalues: u6 (copy)
        return workspace:GetServerTimeNow() - u6.start;
    end;

    while u5 == v7 and (workspace:GetServerTimeNow() - u6.start < 0 or not v7.IsLoaded) do
        if v8 <= workspace:GetServerTimeNow() then
            u5 = nil;
            v7:Destroy();

            return;
        end;

        RunService.Heartbeat:Wait();
    end;

    if u5 ~= v7 then
        return;
    end;

    if workspace:GetServerTimeNow() - u6.start > 0.03 then
        v7.TimePosition = workspace:GetServerTimeNow() - u6.start + 0.12;
    end;

    v7:Play();

    while u5 == v7 and workspace:GetServerTimeNow() < v8 do
        RunService.Heartbeat:Wait();
    end;

    if u5 == v7 then
        u5 = nil;
        fadeAway(v7, KartConfig.RaceOpeningFadeOut);
    end;
end;

local function playFor(u9) -- Line: 71
    -- upvalues: u1 (ref), fadeAway (copy), RaceTheme (copy), SoundService (copy), KartConfig (copy), RunService (copy), TweenService (copy), RaceFinish (copy)
    if u1 then
        fadeAway(u1);
    end;

    local v10 = RaceTheme:Clone();
    local Volume = v10.Volume;
    v10.Volume = 0;
    v10.Parent = SoundService;
    u1 = v10;

    local function _() -- Line: 81
        -- upvalues: u9 (copy), KartConfig (ref)
        return workspace:GetServerTimeNow() - u9 + KartConfig.RaceMusicAtGo;
    end;

    while u1 == v10 and (workspace:GetServerTimeNow() - u9 + KartConfig.RaceMusicAtGo < 0 or not v10.IsLoaded) do
        RunService.Heartbeat:Wait();
    end;

    if u1 ~= v10 then
        return;
    end;

    if workspace:GetServerTimeNow() - u9 + KartConfig.RaceMusicAtGo > 0.03 then
        v10.TimePosition = (workspace:GetServerTimeNow() - u9 + KartConfig.RaceMusicAtGo + 0.12) % v10.TimeLength;
    end;

    v10:Play();
    local v11 = u9 - KartConfig.RaceMusicLead - workspace:GetServerTimeNow();
    local math_max_ret = math.max(v11, 0);
    TweenService:Create(v10, TweenInfo.new(KartConfig.RaceMusicFadeIn, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, false, math_max_ret), {
        Volume = Volume
    }):Play();
    local PlaybackSpeed = v10.PlaybackSpeed;
    task.wait(0.4);

    while u1 == v10 and workspace:GetServerTimeNow() < u9 do
        local os_clock_ret = os.clock();
        local v12 = 0;
        local v13 = 0;

        while os.clock() - os_clock_ret < 0.4 do
            RunService.Heartbeat:Wait();
            v12 = v12 + (v10.TimePosition - (workspace:GetServerTimeNow() - u9 + KartConfig.RaceMusicAtGo));
            v13 = v13 + 1;
        end;

        local v14 = v12 / v13;
        v10.PlaybackSpeed = PlaybackSpeed * ((math.abs(v14) <= 0.008 and 0 or math.clamp(-v14 / 0.4, -0.006, 0.006)) + 1);
    end;

    v10.PlaybackSpeed = PlaybackSpeed;
    local v15 = false;
    local v16 = 1;

    while u1 == v10 do
        if workspace:GetAttribute("RaceState") == "Racing" then
            v15 = true;
        elseif v15 then
            u1 = nil;
            fadeAway(v10, KartConfig.RaceMusicOverFade);

            return;
        end;

        local v17 = not RaceFinish.done and 1 or KartConfig.RaceMusicAfter;

        if v17 == v16 then
            v17 = v16;
        else
            TweenService:Create(v10, TweenInfo.new(KartConfig.RaceMusicAfterFade, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Volume = Volume * v17
            }):Play();
        end;

        task.wait(0.1);
        v16 = v17;
    end;
end;

local LocalPlayer = game:GetService("Players").LocalPlayer;
workspace:GetAttributeChangedSignal("RaceGoAt"):Connect(function() -- Line: 137, Name: follow
    -- upvalues: LocalPlayer (copy), playFor (copy)
    local Attribute = workspace:GetAttribute("RaceGoAt");

    if typeof(Attribute) == "number" and LocalPlayer:GetAttribute("InRace") then
        task.spawn(playFor, Attribute);
    end;
end);
RaceEvent.OnClientEvent:Connect(function(p18, p19) -- Line: 144
    -- upvalues: playOpening (copy)
    if p18 == "Intro" then
        task.spawn(playOpening, p19);
    end;
end);
LocalPlayer:GetAttributeChangedSignal("InRace"):Connect(function() -- Line: 149
    -- upvalues: u5 (ref), LocalPlayer (copy), fadeAway (copy), u1 (ref), playFor (copy)
    if u5 and not LocalPlayer:GetAttribute("InRace") then
        fadeAway(u5);
        u5 = nil;
    end;

    if LocalPlayer:GetAttribute("InRace") then
        if not u1 then
            local Attribute = workspace:GetAttribute("RaceGoAt");

            if typeof(Attribute) == "number" and LocalPlayer:GetAttribute("InRace") then
                task.spawn(playFor, Attribute);
            end;
        end;
    elseif u1 then
        fadeAway(u1);
        u1 = nil;
    end;
end);
task.spawn(function() -- Line: 163
    -- upvalues: ContentProvider (copy), RaceTheme (copy), RaceOpening (copy)
    ContentProvider:PreloadAsync({ RaceTheme, RaceOpening });
end);