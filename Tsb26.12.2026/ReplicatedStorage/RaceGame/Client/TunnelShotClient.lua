-- LocalScript: TunnelShotClient
-- Path: ReplicatedStorage/RaceGame/Client/TunnelShotClient

-- Decompiled with Potassium's decompiler.

local v1 = workspace:FindFirstChild("RaceWorld") or (game:GetService("ReplicatedStorage"):FindFirstChild("RaceWorld") or workspace:WaitForChild("RaceWorld"));
local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local CameraCue = require(KartShared:WaitForChild("CameraCue"));
local Course = require(KartShared:WaitForChild("Course"));
local Letterbox = require(KartShared:WaitForChild("Letterbox"));
local RaceFinish = require(KartShared:WaitForChild("RaceFinish"));
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local Karts = workspace:WaitForChild("Karts");
local PositionTracker = v1:WaitForChild("PositionTracker");
local TunnelShot = KartConfig.TunnelShot;
local LocalPlayer = Players.LocalPlayer;
local u2 = false;
local u3 = 0;
local u4 = 1;
local u5 = 0;

local function ease(p6) -- Line: 29
    local math_clamp_ret = math.clamp(p6, 0, 1);

    return math_clamp_ret * math_clamp_ret * math_clamp_ret * (math_clamp_ret * (math_clamp_ret * 6 - 15) + 10);
end;

local function mySled() -- Line: 34
    -- upvalues: Karts (copy), LocalPlayer (copy)
    for _, child in Karts:GetChildren() do
        if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
            return child, child.PrimaryPart;
        end;
    end;

    return nil, nil;
end;

local function begin(p7, p8) -- Line: 43
    -- upvalues: u2 (ref), u5 (ref), u3 (ref), u4 (ref), Letterbox (copy), KartConfig (copy), RaceHud (copy)
    u2 = true;
    u5 = p7;

    if u3 == 0 then
        u4 = p8 > 0 and -1 or 1;
    end;

    Letterbox.slide(true, KartConfig.QuakeBars.In, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    RaceHud.stepAside(KartConfig.QuakeHud.Out);
end;

local function finish() -- Line: 53
    -- upvalues: u2 (ref), Letterbox (copy), KartConfig (copy), RaceHud (copy)
    u2 = false;
    Letterbox.slide(false, KartConfig.QuakeBars.Out, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut);
    RaceHud.comeBack(KartConfig.QuakeHud.In);
end;

RunService:BindToRenderStep("TunnelShot", Enum.RenderPriority.Camera.Value, function(p9) -- Line: 59
    -- upvalues: RaceFinish (copy), u2 (ref), Letterbox (copy), KartConfig (copy), RaceHud (copy), u3 (ref), TunnelShot (copy), CameraCue (copy), mySled (copy), PositionTracker (copy), Course (copy), CollectionService (copy), u5 (ref), u4 (ref)
    if RaceFinish.mode ~= "lap" then
        if u2 then
            u2 = false;
            Letterbox.slide(false, KartConfig.QuakeBars.Out, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut);
            RaceHud.comeBack(KartConfig.QuakeHud.In);
        end;

        if u3 > 0 then
            u3 = not RaceFinish.mode and 0 or math.max(u3 - p9 / TunnelShot.Out, 0);
            local math_clamp_ret = math.clamp(u3, 0, 1);
            CameraCue.ride = math_clamp_ret * math_clamp_ret * math_clamp_ret * (math_clamp_ret * (math_clamp_ret * 6 - 15) + 10);
        end;

        return;
    end;

    local v10, v11 = mySled();
    local LapOut = PositionTracker:FindFirstChild("LapOut");

    if not (v11 and (LapOut and Course.lapEnds())) then
        return;
    end;

    local Unit = (LapOut.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;
    local v12 = (LapOut.Position - v11.Position):Dot(Unit);
    local v13 = not (CollectionService:HasTag(v10, "SledWrecked") or v10:GetAttribute("GapFall"));

    if u2 and not v13 then
        u2 = false;
        Letterbox.slide(false, KartConfig.QuakeBars.Out, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut);
        RaceHud.comeBack(KartConfig.QuakeHud.In);
    elseif not (u2 or (not v13 or TunnelShot.Late >= v12)) then
        local v14 = (v11.Position - LapOut.Position):Dot(Unit:Cross(Vector3.new(0, 1, 0)));
        u2 = true;
        u5 = v12;

        if u3 == 0 then
            u4 = v14 > 0 and -1 or 1;
        end;

        Letterbox.slide(true, KartConfig.QuakeBars.In, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
        RaceHud.stepAside(KartConfig.QuakeHud.Out);
    end;

    local v15;

    if u2 then
        v15 = p9 / TunnelShot.In;
    else
        v15 = -p9 / TunnelShot.Out;
    end;

    u3 = math.clamp(u3 + v15, 0, 1);
    local math_clamp_ret = math.clamp(u3, 0, 1);
    CameraCue.ride = math_clamp_ret * math_clamp_ret * math_clamp_ret * (math_clamp_ret * (math_clamp_ret * 6 - 15) + 10);

    if u3 > 0 then
        local v16 = 1 - v12 / math.max(u5, 1);
        local math_clamp_ret2 = math.clamp(v16, 0, 1);
        local v17 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
        local v18 = TunnelShot.From:Lerp(TunnelShot.To, v17);
        CameraCue.way = Unit;
        CameraCue.place = Vector3.new(v18.X * u4, v18.Y, v18.Z);
        CameraCue.sight = LapOut.Position + Unit * 58 + Vector3.new(0, 34, 0);
        CameraCue.lead = TunnelShot.Lead[1] + (TunnelShot.Lead[2] - TunnelShot.Lead[1]) * v17;
        CameraCue.fov = TunnelShot.Fov[1] + (TunnelShot.Fov[2] - TunnelShot.Fov[1]) * v17;
    end;
end);