-- ModuleScript: Tweening
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/BeamLightning/Tweening

-- Decompiled with Potassium's decompiler.

local v1 = {};
local TweenService = game:GetService("TweenService");

function v1.TweenProperty(p2: userdata, p3: number, p4: string, p5: string, p6: table, p7: boolean) -- Line: 5
    -- upvalues: TweenService (copy)
    if p2 then
        if p7 == nil then
            p7 = false;
        end;

        return TweenService:Create(p2, TweenInfo.new(p3, Enum.EasingStyle[p4], Enum.EasingDirection[p5], 0, p7), p6);
    end;
end;

function v1.TweenGroup(p8: table, p9: number) -- Line: 18
    if typeof(p8) ~= "table" then
        error("SEQUENCE MUST BE A TABLE!!!");
    end;

    for i = 1, #p8 do
        p8[i]:Play();
        local v10;

        if p9 > 0 then
            task.wait(p9);
            v10 = i;
        else
            v10 = i;
        end;
    end;
end;

function v1.TweenSequence(u11: table) -- Line: 31
    if typeof(u11) ~= "table" then
        error("SEQUENCE MUST BE A TABLE!!!");
    end;

    task.spawn(function() -- Line: 36
        -- upvalues: u11 (copy)
        for i = 1, #u11 do
            local v12 = u11[i];
            v12:Play();
            v12.Completed:Wait();
            local _ = i;
        end;
    end);

    return u11[#u11];
end;

return v1;