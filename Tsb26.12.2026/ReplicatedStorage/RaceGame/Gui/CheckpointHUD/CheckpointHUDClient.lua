-- LocalScript: CheckpointHUDClient
-- Path: ReplicatedStorage/RaceGame/Gui/CheckpointHUD/CheckpointHUDClient

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local KartShared = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartShared");
local RaceHud = require(KartShared:WaitForChild("RaceHud"));
local HudBanner = require(KartShared:WaitForChild("HudBanner"));
local LocalPlayer = Players.LocalPlayer;
local u1 = HudBanner.new(script.Parent:WaitForChild("Banner"));
local u2 = LocalPlayer:GetAttribute("Checkpoint") or 0;
LocalPlayer:GetAttributeChangedSignal("Checkpoint"):Connect(function() -- Line: 12
    -- upvalues: LocalPlayer (copy), u2 (ref), RaceHud (copy), u1 (copy)
    local v3 = LocalPlayer:GetAttribute("Checkpoint") or 0;
    local v4 = workspace:GetServerTimeNow() - (LocalPlayer:GetAttribute("CheckpointSwappedAt") or (-1 / 0)) < 1;

    if u2 < v3 and (not v4 and RaceHud.shown) then
        u1();
    end;

    u2 = v3;
end);