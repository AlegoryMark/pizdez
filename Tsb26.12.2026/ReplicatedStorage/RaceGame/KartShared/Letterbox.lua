-- ModuleScript: Letterbox
-- Path: ReplicatedStorage/RaceGame/KartShared/Letterbox

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local Letterbox = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Letterbox");
local Top = Letterbox:WaitForChild("Top");
local Bottom = Letterbox:WaitForChild("Bottom");
local u1 = {};
local u2 = {};

return {
    slide = function(p3, p4, p5, p6, p7) -- Line: 12, Name: slide
        -- upvalues: u2 (copy), u1 (copy), KartConfig (copy), Letterbox (copy), TweenService (copy), Top (copy), Bottom (copy)
        u2[p7 or "Shot"] = p3 and true or nil;

        if not p3 and next(u2) then
            return;
        end;

        for _, v in u1 do
            v:Cancel();
        end;

        table.clear(u1);
        local v8 = not p3 and 0 or KartConfig.QuakeBars.Height;
        local TweenInfo_new_ret = TweenInfo.new(p4, p5, p6);
        Letterbox.Enabled = true;
        local v9 = {
            Position = UDim2.fromScale(0, v8)
        };
        table.insert(u1, TweenService:Create(Top, TweenInfo_new_ret, v9));
        local v10 = {
            Position = UDim2.fromScale(0, 1 - v8)
        };
        table.insert(u1, TweenService:Create(Bottom, TweenInfo_new_ret, v10));

        for _, v in u1 do
            v:Play();
        end;

        if not p3 then
            u1[1].Completed:Once(function(p11) -- Line: 30
                -- upvalues: Letterbox (ref)
                if p11 == Enum.PlaybackState.Completed then
                    Letterbox.Enabled = false;
                end;
            end);
        end;
    end
};