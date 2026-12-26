-- LocalScript: ArchQuakeClient
-- Path: ReplicatedStorage/RaceGame/Client/ArchQuakeClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local ArchQuake = require(KartShared:WaitForChild("ArchQuake"));
local CameraCue = require(KartShared:WaitForChild("CameraCue"));
local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local Course = require(KartShared:WaitForChild("Course"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local Letterbox = require(KartShared:WaitForChild("Letterbox"));
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local Karts = workspace:WaitForChild("Karts");
local LocalPlayer = Players.LocalPlayer;
local u1 = nil;
local u2 = false;
local u3 = nil;
local u4 = {};
local u5 = nil;

local function ease(p6) -- Line: 29
    local math_clamp_ret = math.clamp(p6, 0, 1);

    return math_clamp_ret * math_clamp_ret * math_clamp_ret * (math_clamp_ret * (math_clamp_ret * 6 - 15) + 10);
end;

local function begin(p7) -- Line: 34
    -- upvalues: u2 (ref), u1 (ref), KartConfig (copy), CameraCue (copy), u4 (ref), CameraShake (copy), u5 (ref), KartSfx (copy), Letterbox (copy), RaceHud (copy)
    u2 = true;
    u1 = os.clock();
    local QuakeLook = KartConfig.QuakeLook;
    local Turn = QuakeLook.Turn;
    local Tilt = QuakeLook.Tilt;
    local Zoom = QuakeLook.Zoom;
    CameraCue.at = p7.lookAt;
    CameraCue.turn = Turn;
    CameraCue.tilt = Tilt;
    CameraCue.zoom = Zoom;
    u4 = { CameraShake.add(KartConfig.QuakeShake), CameraShake.add(KartConfig.QuakeSway) };
    u5 = KartSfx.play("ArchRumble");
    Letterbox.slide(true, KartConfig.QuakeBars.In, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
    RaceHud.stepAside(KartConfig.QuakeHud.Out);
    local u8 = u1;
    task.delay(QuakeLook.In + QuakeLook.Hold, function() -- Line: 44
        -- upvalues: u1 (ref), u8 (copy), Letterbox (ref), KartConfig (ref)
        if u1 == u8 then
            Letterbox.slide(false, KartConfig.QuakeBars.Out, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut);
        end;
    end);
    task.delay(QuakeLook.In + QuakeLook.Hold + KartConfig.QuakeBars.Out * KartConfig.QuakeHud.After, function() -- Line: 49
        -- upvalues: u1 (ref), u8 (copy), RaceHud (ref), KartConfig (ref)
        if u1 == u8 then
            RaceHud.comeBack(KartConfig.QuakeHud.In);
        end;
    end);
end;

local function callOff() -- Line: 56
    -- upvalues: u1 (ref), CameraCue (copy), Letterbox (copy), RaceHud (copy), u4 (ref), CameraShake (copy), u5 (ref)
    if u1 then
        u1 = nil;
        CameraCue.share = 0;
        Letterbox.slide(false, 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        RaceHud.comeBack(0.2);

        for _, v in u4 do
            CameraShake.stop(v, 0.2);
        end;
    end;

    if u5 and u5.Parent then
        u5:Stop();
    end;

    u5 = nil;
end;

RunService:BindToRenderStep("ArchQuakeLook", Enum.RenderPriority.Camera.Value, function() -- Line: 72
    -- upvalues: u1 (ref), KartConfig (copy), CameraCue (copy), RaceHud (copy)
    if not u1 then
        return;
    end;

    local QuakeLook = KartConfig.QuakeLook;
    local v9 = os.clock() - u1;
    local v10 = v9 - QuakeLook.In - QuakeLook.Hold;
    local v11 = QuakeLook.LetGo[1];
    local v12 = QuakeLook.LetGo[2];
    local Magnitude = ((CameraCue.at - workspace.CurrentCamera.CFrame.Position) * Vector3.new(1, 0, 1)).Magnitude;
    local v13;

    if v10 > 0 then
        local math_clamp_ret = math.clamp(v10 / QuakeLook.Out, 0, 1);
        v13 = 1 - math_clamp_ret * math_clamp_ret * math_clamp_ret * (math_clamp_ret * (math_clamp_ret * 6 - 15) + 10);
    else
        local math_clamp_ret = math.clamp(v9 / QuakeLook.In, 0, 1);
        v13 = math_clamp_ret * math_clamp_ret * math_clamp_ret * (math_clamp_ret * (math_clamp_ret * 6 - 15) + 10);
    end;

    local math_clamp_ret = math.clamp((Magnitude - v11) / (v12 - v11), 0, 1);
    CameraCue.share = v13 * (math_clamp_ret * math_clamp_ret * math_clamp_ret * (math_clamp_ret * (math_clamp_ret * 6 - 15) + 10));

    if QuakeLook.Out <= v10 then
        u1 = nil;
        CameraCue.share = 0;
        RaceHud.comeBack(KartConfig.QuakeHud.In);
    end;
end);
local u14 = 0;
RunService.Heartbeat:Connect(function(p15) -- Line: 90
    -- upvalues: u14 (ref), LocalPlayer (copy), callOff (copy), u2 (ref), u3 (ref), Karts (copy), KartConfig (copy), CollectionService (copy), ArchQuake (copy), Course (copy), begin (copy)
    u14 = u14 + p15;

    if u14 < 0.05 then
        return;
    end;

    u14 = 0;

    if workspace:GetAttribute("RaceState") == "Racing" and LocalPlayer:GetAttribute("InRace") == true then
        if u2 then
            return;
        end;

        for _, child in Karts:GetChildren() do
            if child:GetAttribute("OwnerUserId") == LocalPlayer.UserId then
                local PrimaryPart = child.PrimaryPart;

                if not (PrimaryPart and (child:GetAttribute("Lap") == KartConfig.QuakeLap and not (child:GetAttribute("Finished") or (child:GetAttribute("GapFall") or CollectionService:HasTag(child, "SledWrecked"))))) then
                    return;
                end;

                local v16 = ArchQuake.places();

                if not v16 then
                    return;
                end;

                local v17, v18 = Course.locate(PrimaryPart.Position, u3);
                u3 = v18;

                if v17 and (v16.start <= v17 and v17 < v16.start + 300) then
                    begin(v16);
                end;

                return;
            end;
        end;

        return;
    end;

    callOff();
    u2 = false;
    u3 = nil;
end);
task.spawn(function() -- Line: 125
    -- upvalues: ArchQuake (copy)
    for i = 1, 30 do
        local v19 = ArchQuake.places();

        if v19 then
            for _, descendant in v19.model:GetDescendants() do
                if descendant:IsA("BasePart") then
                    descendant.LocalTransparencyModifier = 1;
                end;
            end;

            return;
        end;

        task.wait(1);
        local _ = i;
    end;
end);