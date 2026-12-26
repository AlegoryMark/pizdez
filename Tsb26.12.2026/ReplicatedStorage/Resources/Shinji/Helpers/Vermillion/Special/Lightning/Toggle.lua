-- ModuleScript: Toggle
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Special/Lightning/Toggle

-- Decompiled with Potassium's decompiler.

local TimeUtils = require(script.Parent.Parent.Parent:WaitForChild("Shared")).TimeUtils;
local Emit = require(script.Parent:WaitForChild("Emit"));

return {
    Enable = function(u1: any, u2: any, p3: number?, p4: number?) -- Line: 12, Name: Enable
        -- upvalues: Emit (copy), TimeUtils (copy)
        local math_max_ret = math.max(1, p3 or 10);
        local u5 = not p4 and (1 / 0) or math.max(0.01, p4);
        local u6 = 1 / math_max_ret;
        local u7 = 0;
        local u8 = 0;
        local u9 = false;
        local u10 = Emit.AcquireGroup(u2);

        local function EndSession() -- Line: 22
            -- upvalues: u10 (ref), Emit (ref)
            if u10 then
                Emit.ReleaseGroup(u10);
                u10 = nil;
            end;
        end;

        local u12 = TimeUtils.Schedule(function(p11) -- Line: 29
            -- upvalues: u9 (ref), u7 (ref), u8 (ref), u6 (copy), Emit (ref), u1 (copy), u2 (copy), u10 (ref), u5 (copy)
            if u9 then
                return false;
            end;

            u7 = u7 + p11;

            while u8 <= u7 do
                u8 = u8 + u6;
                Emit.Emit(u1, u2, u10);
            end;

            if u5 > u7 then
                return nil;
            end;

            u9 = true;

            if u10 then
                Emit.ReleaseGroup(u10);
                u10 = nil;
            end;

            return false;
        end);

        return {
            Destroy = function(p13) -- Line: 45, Name: Destroy
                -- upvalues: u9 (ref), u12 (copy), u10 (ref), Emit (ref)
                if u9 then
                    return;
                end;

                u9 = true;
                pcall(function() -- Line: 48
                    -- upvalues: u12 (ref)
                    u12:Cancel();
                end);

                if u10 then
                    Emit.ReleaseGroup(u10);
                    u10 = nil;
                end;
            end,

            IsAlive = function(p14) -- Line: 51, Name: IsAlive
                -- upvalues: u9 (ref)
                return not u9;
            end
        };
    end,

    Disable = function(p15) -- Line: 55, Name: Disable
        if p15 and p15.Destroy then
            p15:Destroy();
        end;
    end
};