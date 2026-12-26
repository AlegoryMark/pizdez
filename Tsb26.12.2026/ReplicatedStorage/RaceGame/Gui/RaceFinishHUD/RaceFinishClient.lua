-- LocalScript: RaceFinishClient
-- Path: ReplicatedStorage/RaceGame/Gui/RaceFinishHUD/RaceFinishClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local CollectionService = game:GetService("CollectionService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Course = require(KartShared:WaitForChild("Course"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local RaceFinish = require(KartShared:WaitForChild("RaceFinish"));
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local ScreenFlash = require(KartShared:WaitForChild("ScreenFlash"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local HudBanner = require(KartShared:WaitForChild("HudBanner"));
local SpectatorCamera = require(KartShared:WaitForChild("SpectatorCamera"));
local Controls = require(KartShared:WaitForChild("Controls"));
local RaceEvent = KartShared:WaitForChild("RaceEvent");
local Karts = workspace:WaitForChild("Karts");
local LocalPlayer = Players.LocalPlayer;
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
local script_Parent = script.Parent;
local Return = script_Parent:WaitForChild("Return");
local Pad = Return:WaitForChild("Pad");
local Cover = PlayerGui:WaitForChild("RaceFinishCover"):WaitForChild("Cover");
local Black = PlayerGui:WaitForChild("SpectatorFade"):WaitForChild("Black");
local u1 = require(PlayerGui:WaitForChild("RacePositionHUD"):WaitForChild("PositionHUD")).start(script_Parent);
local u2 = HudBanner.new(PlayerGui:WaitForChild("LapNotice"):WaitForChild("Banner"));
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local NumberRange_new_ret = NumberRange.new(0.85, 1.2);
local u3 = nil;
local u4 = false;
local u5 = 0;
local u6 = 0;
local u7 = false;
local u8 = nil;

local function inRace() -- Line: 60
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("InRace") == true;
end;

local function myKart() -- Line: 64
    -- upvalues: Karts (copy), LocalPlayer (copy)
    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
            return child, child.PrimaryPart;
        end;
    end;

    return nil, nil;
end;

local u9 = nil;

local function setCover(p10, u11, p12, p13) -- Line: 74
    -- upvalues: u9 (ref), Cover (copy), TweenService (copy)
    if u9 then
        u9:Cancel();
        u9 = nil;
    end;

    Cover.BackgroundColor3 = p10;

    if not p12 or p12 <= 0 then
        Cover.BackgroundTransparency = u11;
        Cover.Visible = u11 < 1;

        return;
    end;

    Cover.Visible = true;
    local u14 = TweenService:Create(Cover, TweenInfo.new(p12, Enum.EasingStyle.Quad, p13 or Enum.EasingDirection.Out), {
        BackgroundTransparency = u11
    });
    u9 = u14;
    u14.Completed:Once(function(p15) -- Line: 88
        -- upvalues: u9 (ref), u14 (copy), Cover (ref), u11 (copy)
        if p15 == Enum.PlaybackState.Completed and u9 == u14 then
            u9 = nil;
            Cover.Visible = u11 < 1;
        end;
    end);
    u14:Play();
end;

local function stopShake(p16) -- Line: 97
    -- upvalues: u8 (ref), CameraShake (copy)
    if u8 then
        CameraShake.stop(u8, p16);
        u8 = nil;
    end;
end;

local u17 = nil;

local function stopWarp(p18) -- Line: 105
    -- upvalues: u17 (ref), TweenService (copy)
    local u19 = u17;
    u17 = nil;

    if u19 and u19.Parent then
        TweenService:Create(u19, TweenInfo.new(p18), {
            Volume = 0
        }):Play();
        task.delay(p18, function() -- Line: 110
            -- upvalues: u19 (copy)
            u19:Stop();
        end);
    end;
end;

local function warpIn(p20) -- Line: 115
    -- upvalues: KartConfig (copy), u17 (ref), KartSfx (copy), stopWarp (copy), NumberRange_new_ret (copy)
    local LapWarpPeak = KartConfig.LapWarpPeak;

    if u17 then
        if LapWarpPeak * 2 < p20 then
            stopWarp(0.3);

            return;
        end;

        if p20 > 0.02 then
            u17.PlaybackSpeed = math.clamp((LapWarpPeak - u17.TimePosition) / p20, NumberRange_new_ret.Min, NumberRange_new_ret.Max);
        end;
    elseif p20 <= LapWarpPeak then
        u17 = KartSfx.play("LapWarp", nil, {
            skip = LapWarpPeak - p20
        });
    end;
end;

local function warpThrough() -- Line: 127
    -- upvalues: u17 (ref), KartConfig (copy)
    if u17 then
        u17.PlaybackSpeed = 1;

        if math.abs(u17.TimePosition - KartConfig.LapWarpPeak) > 0.04 then
            u17.TimePosition = KartConfig.LapWarpPeak;
        end;

        u17 = nil;
    end;
end;

local function rescale() -- Line: 137
    -- upvalues: script_Parent (copy), Return (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        local v21 = workspace_CurrentCamera.ViewportSize.Y / (tonumber(script_Parent:GetAttribute("ReferenceHeight")) or 1080);
        local math_max_ret = math.max(v21, 0.7);
        Return.ScreenScale.Scale = math_max_ret;
        Return:FindFirstChildOfClass("UIStroke").Thickness = 2.3;
    end;
end;

Controls.Changed:Connect(function() -- Line: 147, Name: dressReturn
    -- upvalues: Controls (copy), Pad (copy)
    local v22 = Controls.Icons[Controls.scheme() == "PlayStation" and "PSCircle" or "XboxB"];
    local Offset = v22.Offset;
    local Size = v22.Size;
    Pad.Image = v22.Image;
    Pad.ImageRectOffset = Offset;
    Pad.ImageRectSize = Size;
    Pad.Visible = Controls.onPad();
end);
local v23 = Controls.Icons[Controls.scheme() == "PlayStation" and "PSCircle" or "XboxB"];
local Offset = v23.Offset;
local Size = v23.Size;
Pad.Image = v23.Image;
Pad.ImageRectOffset = Offset;
Pad.ImageRectSize = Size;
Pad.Visible = Controls.onPad();

local function showReturn() -- Line: 155
    -- upvalues: Return (copy), Pad (copy), TweenService (copy)
    local v24 = Return:FindFirstChildOfClass("UIStroke");
    local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    Return.TextTransparency = 1;
    v24.Transparency = 1;
    Pad.ImageTransparency = 1;
    Return.Visible = true;
    TweenService:Create(Return, TweenInfo_new_ret, {
        TextTransparency = 0
    }):Play();
    TweenService:Create(v24, TweenInfo_new_ret, {
        Transparency = 0
    }):Play();
    TweenService:Create(Pad, TweenInfo_new_ret, {
        ImageTransparency = 0
    }):Play();
end;

local function stopWatching() -- Line: 165
    -- upvalues: SpectatorCamera (copy), Return (copy)
    SpectatorCamera.stop();
    Return.Visible = false;
end;

local function reset() -- Line: 170
    -- upvalues: u6 (ref), u3 (ref), RaceFinish (copy), u8 (ref), CameraShake (copy), stopWarp (copy), SpectatorCamera (copy), Return (copy), RaceHud (copy), script_Parent (copy), u4 (ref), setCover (copy), Color3_new_ret (copy), KartConfig (copy)
    u6 = u6 + 1;
    u3 = nil;
    RaceFinish.mode = nil;
    RaceFinish.done = false;
    RaceFinish.busy = false;

    if u8 then
        CameraShake.stop(u8, 0.1);
        u8 = nil;
    end;

    stopWarp(0.2);
    SpectatorCamera.stop();
    Return.Visible = false;
    RaceHud.watch(false);
    script_Parent.HUD.Visible = false;

    if u4 then
        u4 = false;
        setCover(Color3_new_ret, 1, KartConfig.LapWhiteOut);
    end;
end;

local function goHome() -- Line: 187
    -- upvalues: u7 (ref), u3 (ref), LocalPlayer (copy), setCover (copy), Color3_new_ret2 (copy), KartConfig (copy), RaceEvent (copy), reset (copy)
    if u7 or u3 ~= "watch" or LocalPlayer:GetAttribute("InRace") ~= true then
        return;
    end;

    u7 = true;
    setCover(Color3_new_ret2, 0, KartConfig.LeaveFade, Enum.EasingDirection.In);
    task.wait(KartConfig.LeaveFade);

    if u7 then
        RaceEvent:FireServer("Return");
        local os_clock_ret = os.clock();

        while u7 and (LocalPlayer:GetAttribute("InRace") == true and os.clock() - os_clock_ret < 8) do
            task.wait();
        end;
    end;

    if u7 then
        u7 = false;
        reset();
        task.wait(0.2);
        setCover(Color3_new_ret2, 1, KartConfig.LeaveFade);
    end;
end;

require(game:GetService("ReplicatedStorage"):WaitForChild("ChristmasShop"):WaitForChild("Client")).buttonSounds(Return);
Return.Activated:Connect(goHome);
UserInputService.InputBegan:Connect(function(p25, p26) -- Line: 211
    -- upvalues: UserInputService (copy), u3 (ref), Return (copy), goHome (copy)
    if p26 or (UserInputService:GetFocusedTextBox() or (u3 ~= "watch" or not Return.Visible)) then
        return;
    end;

    if p25.KeyCode == Enum.KeyCode.Return or (p25.KeyCode == Enum.KeyCode.KeypadEnter or p25.KeyCode == Enum.KeyCode.ButtonB) then
        goHome();
    end;
end);
LocalPlayer:GetAttributeChangedSignal("InRace"):Connect(function() -- Line: 221
    -- upvalues: LocalPlayer (copy), u3 (ref), u7 (ref), reset (copy), Color3_new_ret2 (copy), u9 (ref), Cover (copy), setCover (copy), KartConfig (copy)
    if LocalPlayer:GetAttribute("InRace") ~= true and (u3 and not u7) then
        reset();

        if u9 then
            u9:Cancel();
            u9 = nil;
        end;

        Cover.BackgroundColor3 = Color3_new_ret2;
        Cover.BackgroundTransparency = 0;
        Cover.Visible = true;
        task.wait(0.2);
        setCover(Color3_new_ret2, 1, KartConfig.LeaveFade);
    end;
end);
RaceEvent.OnClientEvent:Connect(function(p27) -- Line: 230
    -- upvalues: u7 (ref), reset (copy), Color3_new_ret2 (copy), u9 (ref), Cover (copy)
    if p27 == "Intro" then
        u7 = false;
        reset();

        if u9 then
            u9:Cancel();
            u9 = nil;
        end;

        Cover.BackgroundColor3 = Color3_new_ret2;
        Cover.BackgroundTransparency = 1;
        Cover.Visible = false;
    end;
end);

local function placeCame(p28) -- Line: 238
    -- upvalues: u6 (ref), myKart (copy)
    local os_clock_ret = os.clock();

    while u6 == p28 and os.clock() - os_clock_ret < 3 do
        local v29 = myKart();

        if v29 then
            v29 = v29:GetAttribute("Finished");
        end;

        if typeof(v29) == "number" then
            return v29;
        end;

        if workspace:GetAttribute("RaceState") ~= "Racing" then
            return nil;
        end;

        task.wait();
    end;

    return nil;
end;

local function whiteOut(u30, p31) -- Line: 253
    -- upvalues: RaceFinish (copy), setCover (copy), Color3_new_ret (copy), KartConfig (copy), u6 (ref), u8 (ref), CameraShake (copy), u3 (ref), SpectatorCamera (copy), Black (copy), placeCame (copy), RaceHud (copy), u1 (copy), KartSfx (copy), script_Parent (copy), ScreenFlash (copy), showReturn (copy), goHome (copy)
    RaceFinish.done = true;
    RaceFinish.busy = true;
    RaceFinish.cards = "wait";
    setCover(Color3_new_ret, 0, KartConfig.FinishWhiteIn, Enum.EasingDirection.In);
    task.wait(KartConfig.FinishWhiteIn);

    if u6 ~= u30 then
        return;
    end;

    if u8 then
        CameraShake.stop(u8, 0.01);
        u8 = nil;
    end;

    u3 = "watch";
    SpectatorCamera.start(Black);
    local u32;

    if p31 then
        u32 = placeCame(u30);
    else
        u32 = nil;
    end;

    if not u32 and u6 == u30 then
        RaceHud.finish();
    end;

    task.wait(KartConfig.FinishWhiteHold);

    if u6 ~= u30 then
        return;
    end;

    setCover(Color3_new_ret, 1, KartConfig.FinishWhiteOut, Enum.EasingDirection.InOut);
    local v33 = not u32 and 0 or math.max(KartConfig.PlaceRevealHit - u1.hitsIn, 0);
    task.wait(KartConfig.FinishWhiteOut * 0.65 - v33);

    if u6 ~= u30 then
        return;
    end;

    if u32 then
        KartSfx.play("PlaceReveal");
        task.wait(v33);

        if u6 ~= u30 then
            return;
        end;
    end;

    RaceHud.finish();

    if u32 then
        script_Parent:SetAttribute("Position", u32);
        task.delay(u1.enter(), function() -- Line: 289
            -- upvalues: u6 (ref), u30 (copy), CameraShake (ref), KartConfig (ref), u32 (copy), ScreenFlash (ref)
            if u6 == u30 then
                CameraShake.add(KartConfig.FinishStampShake);
                local table_clone_ret = table.clone(KartConfig.FinishStampVignette);
                table_clone_ret.Color = KartConfig.PlaceColors[u32];
                ScreenFlash.flash(table_clone_ret);
            end;
        end);
        task.wait(KartConfig.FinishPlaceTime);

        if u6 ~= u30 then
            return;
        end;

        task.wait(u1.leave());

        if u6 ~= u30 then
            return;
        end;
    end;

    RaceFinish.busy = false;
    showReturn();
    RaceHud.watch(workspace:GetAttribute("RaceState") == "Racing");

    while u6 == u30 and workspace:GetAttribute("RaceState") == "Racing" do
        task.wait(0.1);
    end;

    if u6 == u30 then
        RaceHud.watch(false);
    end;

    local os_clock_ret = os.clock();

    while u6 == u30 and (RaceFinish.cards == "up" or RaceFinish.cards == "wait" and os.clock() - os_clock_ret < 4) do
        task.wait(0.1);
    end;

    if u6 == u30 then
        goHome();
    end;
end;

local u34 = nil;
local u35 = false;

local function toGo() -- Line: 328
    -- upvalues: LocalPlayer (copy), u35 (ref), u34 (ref), myKart (copy), Course (copy), CollectionService (copy)
    if workspace:GetAttribute("RaceState") ~= "Racing" or LocalPlayer:GetAttribute("InRace") ~= true then
        u35 = false;
        u34 = nil;

        return nil;
    end;

    local v36, v37 = myKart();

    if not v37 then
        return nil;
    end;

    local v38, v39 = Course.locate(v37.Position, u34);

    if not v38 then
        return nil, nil, v36;
    end;

    u34 = v39;
    local v40 = Course.length();

    if v38 < v40 / 2 then
        u35 = true;
    end;

    if not u35 then
        return nil, nil, v36;
    end;

    local v41 = (CollectionService:HasTag(v36, "SledWrecked") or v36:GetAttribute("GapFall")) and 0 or (v37.AssemblyLinearVelocity * Vector3.new(1, 0, 1)).Magnitude;

    return v40 - v38, v41, v36;
end;

local u42 = 0;

local function nextLap(p43) -- Line: 355
    -- upvalues: u4 (ref), u42 (ref), KartConfig (copy), setCover (copy), Color3_new_ret (copy), u6 (ref), toGo (copy), Course (copy), RaceFinish (copy), stopWarp (copy), u5 (ref), u17 (ref), RaceEvent (copy), u3 (ref), u35 (ref), u34 (ref), u8 (ref), CameraShake (copy), ScreenFlash (copy), u2 (copy)
    u4 = true;
    u42 = os.clock() + KartConfig.LapWhiteIn;
    setCover(Color3_new_ret, 0, KartConfig.LapWhiteIn, Enum.EasingDirection.In);
    task.wait(KartConfig.LapWhiteIn);

    if u6 ~= p43 then
        return;
    end;

    local v44, _, v45 = toGo();
    local v46 = Course.lapEnds();

    if v44 then
        local v47 = v44 + v46 - Course.length();

        if math.abs(v47) <= 60 and RaceFinish.through() then
            if u17 then
                u17.PlaybackSpeed = 1;

                if math.abs(u17.TimePosition - KartConfig.LapWarpPeak) > 0.04 then
                    u17.TimePosition = KartConfig.LapWarpPeak;
                end;

                u17 = nil;
            end;

            v45:SetAttribute("LapAt", workspace:GetServerTimeNow());
            v45:SetAttribute("Lap", (v45:GetAttribute("Lap") or 1) + 1);
            RaceEvent:FireServer("Lap");
            u3 = nil;
            RaceFinish.mode = nil;
            u35 = false;
            u34 = nil;

            if u8 then
                CameraShake.stop(u8, 0.3);
                u8 = nil;
            end;

            ScreenFlash.flash(KartConfig.LapOutFlash);
            task.wait(KartConfig.LapWhiteHold);

            if u6 ~= p43 then
                return;
            end;

            setCover(Color3_new_ret, 1, KartConfig.LapWhiteOut, Enum.EasingDirection.InOut);
            u4 = false;
            task.wait(KartConfig.LapWhiteOut * KartConfig.LapNoticeAt);

            if u6 == p43 then
                u2("LAP " .. (v45:GetAttribute("Lap") or 2));
            end;

            return;
        end;
    end;

    stopWarp(0.3);
    u4 = false;
    u5 = os.clock() + 0.6;
    setCover(Color3_new_ret, 1, KartConfig.LapWhiteOut);
end;

local function assist(p48) -- Line: 394
    -- upvalues: KartConfig (copy)
    if p48 then
        return KartConfig.LapAssist;
    end;

    return KartConfig.FinishAssist;
end;

local u49 = 0;
local u50 = nil;
RunService.Heartbeat:Connect(function(p51) -- Line: 400
    -- upvalues: u3 (ref), u7 (ref), toGo (copy), u50 (ref), RaceFinish (copy), u4 (ref), u6 (ref), whiteOut (copy), Course (copy), KartConfig (copy), u49 (ref), u8 (ref), CameraShake (copy), warpIn (copy), u42 (ref), reset (copy), u5 (ref), nextLap (copy), RaceEvent (copy)
    if u3 == "watch" or u7 then
        return;
    end;

    local v52, v53, v54 = toGo();

    if v54 or not u3 then
        u50 = nil;
    end;

    if v54 and not (RaceFinish.busy or (u4 or not v54:GetAttribute("Finished"))) then
        u6 = u6 + 1;
        u3 = "finish";
        RaceFinish.mode = "finish";
        task.spawn(whiteOut, u6, true);

        return;
    end;

    if not u3 then
        local v55;

        if v52 then
            v55 = (v54:GetAttribute("Lap") or 1) < Course.laps();
        else
            v55 = v52;
        end;

        if v52 then
            local v56;

            if v55 then
                v56 = KartConfig.LapAssist;
            else
                v56 = KartConfig.FinishAssist;
            end;

            if v52 <= v56 then
                u3 = v55 and "lap" or "finish";
                RaceFinish.mode = u3;
                u49 = 0;
                local v57;

                if u3 == "lap" then
                    v57 = KartConfig.LapShake;
                else
                    v57 = KartConfig.FinishShake;
                end;

                local table_clone_ret = table.clone(v57);
                table_clone_ret.Amplitude = 0;
                table_clone_ret.FadeIn = 0;
                table_clone_ret.Sustain = (1 / 0);
                u8 = CameraShake.add(table_clone_ret);
            end;
        end;

        return;
    end;

    if u4 then
        if u8 then
            u8.Amplitude = KartConfig.LapShake.Amplitude;
        end;

        if u3 == "lap" then
            warpIn(u42 - os.clock());
        end;

        return;
    end;

    if RaceFinish.busy then
        if u8 then
            u8.Amplitude = KartConfig.FinishShake.Amplitude;
        end;

        return;
    end;

    if not v52 then
        if not v54 then
            u50 = u50 or os.clock();

            if os.clock() - u50 > 0.25 then
                u50 = nil;
                reset();
            end;
        end;

        return;
    end;

    local v58 = u3 == "lap";
    local v59;

    if v58 then
        v59 = KartConfig.LapAssist;
    else
        v59 = KartConfig.FinishAssist;
    end;

    if v59 + 150 < v52 then
        reset();

        return;
    end;

    local v60 = not v58 and 0 or Course.lapEnds() - Course.length();
    local v61 = v52 + v60;
    local v62;

    if v58 then
        v62 = KartConfig.LapAssist;
    else
        v62 = KartConfig.FinishAssist;
    end;

    local math_clamp_ret = math.clamp(1 - v61 / (v62 + v60), 0, 1);
    u49 = u49 + (math_clamp_ret * math_clamp_ret * math.clamp(v53 / 60, 0, 1) - u49) * (1 - math.exp(-8 * p51));
    local v63;

    if v58 then
        v63 = KartConfig.LapShake;
    else
        v63 = KartConfig.FinishShake;
    end;

    u8.Amplitude = v63.Amplitude * u49;

    if not v58 then
        if v61 <= 0 or v53 > 30 and v61 / v53 <= KartConfig.FinishWhiteLead then
            u6 = u6 + 1;
            RaceEvent:FireServer("Finish");
            task.spawn(whiteOut, u6, true);
        end;

        return;
    end;

    warpIn((v53 <= 0 or u5 > os.clock()) and (1 / 0) or math.max(v61, 0) / v53);

    if u5 <= os.clock() and (v53 > 0 and (v61 <= 3 or v61 / v53 <= KartConfig.LapWhiteIn)) then
        u6 = u6 + 1;
        task.spawn(nextLap, u6);
    end;
end);
RaceEvent.OnClientEvent:Connect(function(p64, p65) -- Line: 479
    -- upvalues: LocalPlayer (copy), u7 (ref), myKart (copy), u3 (ref), RaceFinish (copy), u35 (ref), reset (copy), setCover (copy), Color3_new_ret (copy), KartConfig (copy), RaceHud (copy)
    if not (p64 == "Lap" and typeof(p65) == "number" and (LocalPlayer:GetAttribute("InRace") == true and not u7)) then
        return;
    end;

    local v66 = myKart();
    local v67;

    if v66 == nil then
        v67 = false;
    else
        v67 = v66:GetAttribute("Lap") ~= p65;
    end;

    local v68 = u3 == "watch" and true or RaceFinish.busy;

    if v67 then
        v66:SetAttribute("Lap", p65);
    end;

    if v67 or v68 then
        u35 = true;
    end;

    if v68 then
        reset();
        setCover(Color3_new_ret, 1, KartConfig.LapWhiteOut);
        RaceHud.notFinished();
    end;
end);
local Attribute = workspace:GetAttribute("RaceState");
workspace:GetAttributeChangedSignal("RaceState"):Connect(function() -- Line: 500
    -- upvalues: Attribute (ref), LocalPlayer (copy), u3 (ref), u7 (ref), RaceFinish (copy), u4 (ref), u6 (ref), whiteOut (copy)
    local v69 = Attribute;
    Attribute = workspace:GetAttribute("RaceState");

    if v69 == "Racing" and Attribute == "Idle" and (LocalPlayer:GetAttribute("InRace") == true and (u3 ~= "watch" and not (u7 or u3 == "finish" and RaceFinish.busy))) then
        u4 = false;
        u3 = "finish";
        RaceFinish.mode = "stop";
        u6 = u6 + 1;
        task.spawn(whiteOut, u6, false);
    end;
end);
local u70 = nil;

local function watchCamera() -- Line: 513
    -- upvalues: u70 (ref), rescale (copy), script_Parent (copy), Return (copy)
    if u70 then
        u70:Disconnect();
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera then
        workspace_CurrentCamera = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
    end;

    u70 = workspace_CurrentCamera;
    local workspace_CurrentCamera2 = workspace.CurrentCamera;

    if workspace_CurrentCamera2 then
        local v71 = workspace_CurrentCamera2.ViewportSize.Y / (tonumber(script_Parent:GetAttribute("ReferenceHeight")) or 1080);
        local math_max_ret = math.max(v71, 0.7);
        Return.ScreenScale.Scale = math_max_ret;
        Return:FindFirstChildOfClass("UIStroke").Thickness = 2.3;
    end;
end;

workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(watchCamera);

if u70 then
    u70:Disconnect();
end;

local workspace_CurrentCamera = workspace.CurrentCamera;

if workspace_CurrentCamera then
    workspace_CurrentCamera = workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale);
end;

u70 = workspace_CurrentCamera;
local workspace_CurrentCamera2 = workspace.CurrentCamera;

if workspace_CurrentCamera2 then
    local v72 = workspace_CurrentCamera2.ViewportSize.Y / (tonumber(script_Parent:GetAttribute("ReferenceHeight")) or 1080);
    local math_max_ret = math.max(v72, 0.7);
    Return.ScreenScale.Scale = math_max_ret;
    Return:FindFirstChildOfClass("UIStroke").Thickness = 2.3;
end;