-- ModuleScript: Toggle
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Special/AfterImage/Toggle

-- Decompiled with Potassium's decompiler.

local Emit = require(script.Parent:WaitForChild("Emit"));
local TimeUtils = require(script.Parent.Parent.Parent:WaitForChild("Shared")).TimeUtils;

return {
    Enable = function(p1, p2) -- Line: 14, Name: Enable
        -- upvalues: Emit (copy), TimeUtils (copy)
        local u3 = Emit.ResolveConfig(p1, p2);

        if not u3.Model then
            return {
                Destroy = function() -- Line: 17, Name: Destroy
                end,

                IsAlive = function() -- Line: 17, Name: IsAlive
                    return false;
                end
            };
        end;

        local u4 = (not u3.Interval or u3.Interval <= 0) and 0.05 or u3.Interval;
        local Duration = u3.Duration;
        local u5 = false;
        local u6 = nil;

        local function Teardown() -- Line: 25
            -- upvalues: u5 (ref), u6 (ref)
            if u5 then
                return;
            end;

            u5 = true;

            if u6 and u6:IsAlive() then
                u6:Cancel();
            end;
        end;

        local u7 = u4;
        local u8 = 0;
        u6 = TimeUtils.ScheduleHot(function(p9: number) -- Line: 33
            -- upvalues: u5 (ref), u8 (ref), u7 (ref), u4 (copy), Emit (ref), u3 (copy), Duration (copy), u6 (ref)
            if u5 then
                return false;
            end;

            u8 = u8 + p9;
            u7 = u7 + p9;

            if u4 <= u7 then
                u7 = u7 - u4;
                Emit.Emit(u3);
            end;

            if not Duration or Duration > u8 then
                return nil;
            end;

            if not u5 then
                u5 = true;

                if u6 and u6:IsAlive() then
                    u6:Cancel();
                end;
            end;

            return false;
        end);

        return {
            Destroy = function(p10) -- Line: 49, Name: Destroy
                -- upvalues: u5 (ref), u6 (ref)
                if u5 then
                    return;
                end;

                u5 = true;

                if u6 and u6:IsAlive() then
                    u6:Cancel();
                end;
            end,

            IsAlive = function(p11) -- Line: 50, Name: IsAlive
                -- upvalues: u5 (ref)
                return not u5;
            end
        };
    end,

    Disable = function(p12) -- Line: 54, Name: Disable
        if p12 and p12.Destroy then
            p12:Destroy();
        end;
    end
};