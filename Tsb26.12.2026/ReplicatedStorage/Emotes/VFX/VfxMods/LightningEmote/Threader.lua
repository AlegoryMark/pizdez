-- ModuleScript: Threader
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/LightningEmote/Threader

-- Decompiled with Potassium's decompiler.

return function() -- Line: 6
    local u1 = nil;

    local function functionPasser(p2, ...) -- Line: 9
        -- upvalues: u1 (ref)
        local v3 = u1;
        u1 = nil;
        p2(...);
        u1 = v3;
    end;

    local function yielder() -- Line: 16
        -- upvalues: functionPasser (copy)
        while true do
            functionPasser(coroutine.yield());
        end;
    end;

    return {
        Thread = u1,

        RunFunction = function(p4, ...) -- Line: 22, Name: runner
            -- upvalues: u1 (ref), yielder (copy)
            if not u1 then
                u1 = coroutine.create(yielder);
                coroutine.resume(u1);
            end;

            task.spawn(u1, p4, ...);
        end
    };
end;