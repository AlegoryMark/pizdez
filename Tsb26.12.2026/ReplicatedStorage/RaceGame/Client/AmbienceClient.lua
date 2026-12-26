-- LocalScript: AmbienceClient
-- Path: ReplicatedStorage/RaceGame/Client/AmbienceClient

-- Decompiled with Potassium's decompiler.

local KartShared = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local LocalPlayer = game:GetService("Players").LocalPlayer;
local u1 = nil;

local function check() -- Line: 10
    -- upvalues: LocalPlayer (copy), u1 (ref), KartSfx (copy), KartConfig (copy)
    local v2 = LocalPlayer:GetAttribute("InRace") == true;

    if v2 and not u1 then
        u1 = KartSfx.loop("WinterAmbience", nil, KartConfig.AmbienceFadeIn);

        return;
    end;

    if not v2 and u1 then
        u1.stop(0.5);
        u1 = nil;
    end;
end;

LocalPlayer:GetAttributeChangedSignal("InRace"):Connect(check);
local v3 = LocalPlayer:GetAttribute("InRace") == true;

if v3 and not u1 then
    u1 = KartSfx.loop("WinterAmbience", nil, KartConfig.AmbienceFadeIn);
elseif not v3 and u1 then
    u1.stop(0.5);
    u1 = nil;
end;