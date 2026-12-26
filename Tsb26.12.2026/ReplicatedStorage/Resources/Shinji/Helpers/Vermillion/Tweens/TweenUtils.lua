-- ModuleScript: TweenUtils
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Tweens/TweenUtils

-- Decompiled with Potassium's decompiler.

local BoatTween = script.Parent:WaitForChild("BoatTween");
local TweenFunctions = require(BoatTween:WaitForChild("TweenFunctions"));
local Lerps = require(BoatTween:WaitForChild("Lerps"));
local u11 = {
    Presets = table.freeze({
        Quick = table.freeze({
            Duration = 0.15,
            Style = "Quad",
            Direction = "Out"
        }),
        Standard = table.freeze({
            Duration = 0.4,
            Style = "Quad",
            Direction = "Out"
        }),
        Slow = table.freeze({
            Duration = 1,
            Style = "Quad",
            Direction = "InOut"
        }),
        Snappy = table.freeze({
            Duration = 0.2,
            Style = "Quint",
            Direction = "Out"
        }),
        Bouncy = table.freeze({
            Duration = 0.6,
            Style = "Back",
            Direction = "Out"
        }),
        Elastic = table.freeze({
            Duration = 0.8,
            Style = "Elastic",
            Direction = "Out"
        }),
        Wiggle = table.freeze({
            Duration = 0.5,
            Style = "RidiculousWiggle",
            Direction = "Out"
        }),
        Smooth = table.freeze({
            Duration = 0.6,
            Style = "Smooth",
            Direction = "InOut"
        })
    }),

    Lerp = function(p1: any, p2: any, p3: number) -- Line: 24, Name: Lerp
        -- upvalues: Lerps (copy)
        local v4 = typeof(p1);
        local v5 = Lerps[v4];

        if not v5 then
            error(`No lerper for type {v4}`, 2);
        end;

        return v5(p1, p2)(p3);
    end,

    Ease = function(p6: number, p7: string?, p8: string?) -- Line: 33, Name: Ease
        -- upvalues: TweenFunctions (copy)
        local v9 = (p8 or "Out") .. (p7 or "Quad");
        local v10 = TweenFunctions[v9];

        if not v10 then
            error(`Unknown easing function: {v9}`, 2);
        end;

        return v10(p6);
    end
};

function u11.PresetByName(p12: string) -- Line: 42
    -- upvalues: u11 (copy)
    return u11.Presets[p12];
end;

return u11;