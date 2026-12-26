-- ModuleScript: EffectBudget
-- Path: ReplicatedStorage/RaceGame/KartShared/EffectBudget

-- Decompiled with Potassium's decompiler.

local UserInputService = game:GetService("UserInputService");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local u1 = {};
local u2 = nil;
pcall(function() -- Line: 8
    -- upvalues: u2 (ref)
    u2 = UserSettings():GetService("UserGameSettings");
end);

function u1.low() -- Line: 12
    -- upvalues: u2 (ref), KartConfig (copy), UserInputService (copy)
    local v3;

    if u2 then
        local success, result = pcall(function() -- Line: 15
            -- upvalues: u2 (ref)
            return u2.SavedQualityLevel.Value;
        end);
        v3 = not success and 0 or result;
    else
        v3 = 0;
    end;

    if v3 > 0 then
        return v3 <= KartConfig.EffectLowQuality;
    end;

    return UserInputService.PreferredInput == Enum.PreferredInput.Touch;
end;

function u1.distance(p4) -- Line: 26
    local workspace_CurrentCamera = workspace.CurrentCamera;

    return not workspace_CurrentCamera and 0 or (workspace_CurrentCamera.CFrame.Position - p4).Magnitude;
end;

function u1.near(p5, p6) -- Line: 31
    -- upvalues: u1 (copy), KartConfig (copy)
    return u1.distance(p5) <= p6 * (not u1.low() and 1 or KartConfig.EffectLowRange);
end;

function u1.share() -- Line: 35
    -- upvalues: u1 (copy), KartConfig (copy)
    return not u1.low() and 1 or KartConfig.EffectLowShare;
end;

local u7 = {};

function u1.claim(p8, p9, p10) -- Line: 40
    -- upvalues: u7 (copy)
    local os_clock_ret = os.clock();
    local v11 = u7[p8] or {};
    u7[p8] = v11;

    for i = #v11, 1, -1 do
        local v12;

        if p10 < os_clock_ret - v11[i] then
            table.remove(v11, i);
            v12 = i;
        else
            v12 = i;
        end;
    end;

    if p9 <= #v11 then
        return false;
    end;

    table.insert(v11, os_clock_ret);

    return true;
end;

return u1;