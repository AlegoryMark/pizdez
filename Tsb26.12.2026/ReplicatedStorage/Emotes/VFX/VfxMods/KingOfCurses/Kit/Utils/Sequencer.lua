-- ModuleScript: Sequencer
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Utils/Sequencer

-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 4
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2._sequences = {};
    v2._cancelled = false;
    v2._thread = nil;

    return v2;
end;

function u1.Wait(p3, u4) -- Line: 12
    table.insert(p3._sequences, function() -- Line: 13
        -- upvalues: u4 (copy)
        task.wait(u4);
    end);

    return p3;
end;

function u1.Call(p5, u6, ...) -- Line: 19
    local table_pack_ret = table.pack(...);
    table.insert(p5._sequences, function() -- Line: 21
        -- upvalues: u6 (copy), table_pack_ret (copy)
        u6(table.unpack(table_pack_ret, 1, table_pack_ret.n));
    end);

    return p5;
end;

function u1.Parallel(p7, u8, ...) -- Line: 27
    local table_pack_ret = table.pack(...);
    table.insert(p7._sequences, function() -- Line: 29
        -- upvalues: u8 (copy), table_pack_ret (copy)
        task.spawn(u8, table.unpack(table_pack_ret, 1, table_pack_ret.n));
    end);

    return p7;
end;

function u1.Loop(u9, u10, u11) -- Line: 35
    table.insert(u9._sequences, function() -- Line: 36
        -- upvalues: u10 (copy), u9 (copy), u11 (copy)
        for i = 1, u10 do
            if u9._cancelled then
                break;
            end;

            u11(i);
            local _ = i;
        end;
    end);

    return u9;
end;

function u1.Play(u12) -- Line: 45
    u12._thread = task.spawn(function() -- Line: 46
        -- upvalues: u12 (copy)
        for i = 1, #u12._sequences do
            if u12._cancelled then
                break;
            end;

            local success, result = pcall(u12._sequences[i]);
            local v13;

            if success then
                v13 = i;
            else
                warn("Sequencer error:", result);
                v13 = i;
            end;
        end;
    end);

    return u12;
end;

function u1.Cancel(p14) -- Line: 58
    p14._cancelled = true;
end;

return u1;