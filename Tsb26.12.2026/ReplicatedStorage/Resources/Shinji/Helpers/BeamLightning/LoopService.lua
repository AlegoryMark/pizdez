-- ModuleScript: LoopService
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/BeamLightning/LoopService

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.LoopWithFunctions(u2: number, u3: table, u4: any) -- Line: 4
    -- upvalues: u1 (copy)
    local u5 = nil;
    local u6 = 0;

    for i = 1, #u3 do
        if u5 == nil then
            u5 = u3[i].Iterations;
        end;

        warn(u5);
        local v7;

        if u5 < u3[i].Iterations then
            u5 = u3[i].Iterations;
            v7 = i;
        else
            v7 = i;
        end;
    end;

    local u8 = setmetatable({}, u1);
    u8.LoopDone = false;
    task.spawn(function() -- Line: 25
        -- upvalues: u6 (ref), u3 (copy), u4 (copy), u8 (copy), u5 (ref), u2 (copy)
        while true do
            u6 = u6 + 1;

            for i = 1, #u3 do
                task.spawn(function() -- Line: 30
                    -- upvalues: u3 (ref), i (copy), u6 (ref), u4 (ref), u8 (ref)
                    local _, v9 = math.modf(u6 / u3[i].Iterations);

                    if v9 == 0 then
                        u3[i].Function(u4, u8);
                    end;
                end);
                local _ = i;
            end;

            if u6 == u5 then
                u6 = 0;
            end;

            task.wait(u2);

            if u8.LoopDone then
                return;
            end;
        end;
    end);

    return u8;
end;

function u1.EndLoop(p10) -- Line: 51
    p10.LoopDone = true;
end;

function u1.UpdateFunctions(p11: table, p12: table) -- Line: 55
    -- upvalues: u1 (copy)
    p11:EndLoop();
    u1.LoopWithFunctions(p11.LoopWait, p12, p11.Data);
end;

return u1;