-- LocalScript: GetUpFlashClient
-- Path: ReplicatedStorage/RaceGame/Client/GetUpFlashClient

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local KartShared = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame"):WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local Targeting = require(KartShared:WaitForChild("Targeting"));
local Folder = Instance.new("Folder");
Folder.Name = "GetUpFlashes";
Folder.Parent = workspace;
local u1 = {};
local u2 = 0;

local function flashTimes(p3) -- Line: 16
    -- upvalues: KartConfig (copy)
    local v4 = 0;
    local v5 = {};

    while v4 < p3 do
        local v6 = KartConfig.GetUpBlinkGapStart + (KartConfig.GetUpBlinkGapEnd - KartConfig.GetUpBlinkGapStart) * (v4 / p3);
        table.insert(v5, {
            at = v4,
            hold = v6 * KartConfig.GetUpBlinkShare
        });
        v4 = v4 + v6;
    end;

    return v5;
end;

local function makeHighlight(p7) -- Line: 27
    -- upvalues: KartConfig (copy), Folder (copy)
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "GetUpFlash";
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.FillColor = KartConfig.GetUpBlinkColor;
    Highlight.OutlineColor = KartConfig.GetUpBlinkColor;
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.Enabled = false;
    Highlight.Adornee = p7;
    Highlight.Parent = Folder;

    return Highlight;
end;

local function riderApart(p8) -- Line: 41
    -- upvalues: Targeting (copy)
    local v9 = Targeting.riderOf(p8);

    if v9 and not v9:IsDescendantOf(p8) then
        return v9;
    end;

    return nil;
end;

local function stop(p10) -- Line: 49
    -- upvalues: u1 (copy)
    local v11 = u1[p10];
    u1[p10] = nil;
    v11.kart:Destroy();

    if v11.rider then
        v11.rider:Destroy();
    end;
end;

local function show(p12, p13) -- Line: 58
    -- upvalues: KartConfig (copy)
    p12.Enabled = p13 > 0;
    p12.FillTransparency = 1 - p13 * (1 - KartConfig.GetUpBlinkFill);
    p12.OutlineTransparency = 1 - p13 * (1 - KartConfig.GetUpBlinkOutline);
end;

RunService.RenderStepped:Connect(function() -- Line: 64
    -- upvalues: u2 (ref), u1 (copy), Targeting (copy), flashTimes (copy), KartConfig (copy), Folder (copy)
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v14 = u2 <= os.clock();

    if v14 then
        u2 = os.clock() + 0.1;
    elseif not next(u1) then
        return;
    end;

    for _, v in not v14 and {} or Targeting.all() do
        local Attribute = v:GetAttribute("ProtectStart");
        local Attribute2 = v:GetAttribute("ProtectEnd");

        if Attribute and (Attribute2 and (Attribute <= ServerTimeNow and ServerTimeNow < Attribute2)) then
            local v15 = u1[v];

            if v15 and v15.start ~= Attribute then
                local v16 = u1[v];
                u1[v] = nil;
                v16.kart:Destroy();

                if v16.rider then
                    v16.rider:Destroy();
                    v15 = nil;
                else
                    v15 = nil;
                end;
            end;

            if not v15 then
                local v17 = {
                    index = 0,
                    start = Attribute,
                    finish = Attribute2,
                    flashes = flashTimes(Attribute2 - Attribute)
                };
                local Highlight = Instance.new("Highlight");
                Highlight.Name = "GetUpFlash";
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = KartConfig.GetUpBlinkColor;
                Highlight.OutlineColor = KartConfig.GetUpBlinkColor;
                Highlight.FillTransparency = 1;
                Highlight.OutlineTransparency = 1;
                Highlight.Enabled = false;
                Highlight.Adornee = v;
                Highlight.Parent = Folder;
                v17.kart = Highlight;
                u1[v] = v17;
            end;
        end;
    end;

    for i, v in u1 do
        if i.Parent and (v.finish > ServerTimeNow and i:GetAttribute("ProtectStart") == v.start) then
            local v18 = Targeting.riderOf(i);

            if not v18 or v18:IsDescendantOf(i) then
                v18 = nil;
            end;

            if v18 and not v.rider then
                local Highlight = Instance.new("Highlight");
                Highlight.Name = "GetUpFlash";
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = KartConfig.GetUpBlinkColor;
                Highlight.OutlineColor = KartConfig.GetUpBlinkColor;
                Highlight.FillTransparency = 1;
                Highlight.OutlineTransparency = 1;
                Highlight.Enabled = false;
                Highlight.Adornee = v18;
                Highlight.Parent = Folder;
                v.rider = Highlight;
            elseif v18 then
                v.rider.Adornee = v18;
            elseif v.rider then
                v.rider:Destroy();
                v.rider = nil;
            end;

            local v19 = ServerTimeNow - v.start;
            local flashes = v.flashes;
            local v20 = v;

            while flashes[v20.index + 1] and flashes[v20.index + 1].at <= v19 do
                v20.index = v20.index + 1;
            end;

            local v21 = flashes[v20.index];
            local v22 = not v21 and 0 or (1 - math.clamp((v19 - v21.at - v21.hold) / KartConfig.GetUpBlinkFlash, 0, 1)) * (1 - (1 - KartConfig.GetUpBlinkFade) * (v21.at / (v20.finish - v20.start)));
            local kart = v20.kart;
            kart.Enabled = v22 > 0;
            kart.FillTransparency = 1 - v22 * (1 - KartConfig.GetUpBlinkFill);
            kart.OutlineTransparency = 1 - v22 * (1 - KartConfig.GetUpBlinkOutline);

            if v20.rider then
                local rider = v20.rider;
                rider.Enabled = v22 > 0;
                rider.FillTransparency = 1 - v22 * (1 - KartConfig.GetUpBlinkFill);
                rider.OutlineTransparency = 1 - v22 * (1 - KartConfig.GetUpBlinkOutline);
            end;
        else
            local v23 = u1[i];
            u1[i] = nil;
            v23.kart:Destroy();

            if v23.rider then
                v23.rider:Destroy();
            end;
        end;
    end;
end);