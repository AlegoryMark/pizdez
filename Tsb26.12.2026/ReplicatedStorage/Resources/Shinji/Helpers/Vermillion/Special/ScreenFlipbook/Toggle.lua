-- ModuleScript: Toggle
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Special/ScreenFlipbook/Toggle

-- Decompiled with Potassium's decompiler.

local Emit = require(script.Parent:WaitForChild("Emit"));

return {
    Enable = function(p1, p2) -- Line: 8, Name: Enable
        -- upvalues: Emit (copy)
        local v3 = Emit.ResolveConfig(p1, p2);

        if not v3.Mode then
            v3.Mode = "Loop";
        end;

        local u4 = Emit.Build(v3);

        if not u4 then
            return {
                Destroy = function() -- Line: 13, Name: Destroy
                end,

                IsAlive = function() -- Line: 13, Name: IsAlive
                    return false;
                end
            };
        end;

        local u5 = false;
        local u6 = nil;
        u6 = Emit.Play(u4, v3, 0, function() -- Line: 19, Name: Teardown
            -- upvalues: u5 (ref), u6 (ref), u4 (copy)
            if u5 then
                return;
            end;

            u5 = true;

            if u6 and u6:IsAlive() then
                u6:Cancel();
            end;

            u4.Destroy();
        end);

        return {
            Destroy = function(p7) -- Line: 29, Name: Destroy
                -- upvalues: u5 (ref), u6 (ref), u4 (copy)
                if u5 then
                    return;
                end;

                u5 = true;

                if u6 and u6:IsAlive() then
                    u6:Cancel();
                end;

                u4.Destroy();
            end,

            IsAlive = function(p8) -- Line: 30, Name: IsAlive
                -- upvalues: u5 (ref)
                return not u5;
            end
        };
    end,

    Disable = function(p9) -- Line: 34, Name: Disable
        if p9 and p9.Destroy then
            p9:Destroy();
        end;
    end
};