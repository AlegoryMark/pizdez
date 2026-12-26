-- ModuleScript: TweenGroup
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Tweens/TweenGroup

-- Decompiled with Potassium's decompiler.

local TweenInstance = require(script.Parent:WaitForChild("TweenInstance"));
local v1 = {};
local u2 = {};
u2.__index = u2;

function v1.new() -- Line: 23
    -- upvalues: u2 (copy)
    return setmetatable({
        _Destroyed = false,
        _Completed = 0,
        _Tweens = {},
        _OnComplete = {},
        _Conns = {}
    }, u2);
end;

function u2._FireComplete(p3) -- Line: 33
    local _OnComplete = p3._OnComplete;
    p3._OnComplete = {};

    for _, v in _OnComplete do
        local success, result = pcall(v);

        if not success then
            warn((`[Vermillion.TweenGroup] OnCompleted error: {tostring(result)}`));
        end;
    end;
end;

function u2.Add(u4, p5) -- Line: 42
    assert(not u4._Destroyed, "Group is destroyed");
    table.insert(u4._Tweens, p5);
    local u6 = false;

    local function MarkDone() -- Line: 46
        -- upvalues: u6 (ref), u4 (copy)
        if u6 then
            return;
        end;

        u6 = true;

        if u4._Destroyed then
            return;
        end;

        local v7 = u4;
        v7._Completed = v7._Completed + 1;

        if u4._Completed >= #u4._Tweens then
            u4:_FireComplete();
        end;
    end;

    table.insert(u4._Conns, p5:OnCompleted(MarkDone));
    table.insert(u4._Conns, p5:OnStopped(MarkDone));

    return p5;
end;

function u2.Tween(p8: table, p9: userdata, p10: table, p11: any) -- Line: 60
    -- upvalues: TweenInstance (copy)
    local v12 = {
        AutoPlay = false
    };
    local v13;

    if p11 then
        v13 = p11.Duration;
    else
        v13 = p11;
    end;

    v12.Duration = v13;
    local v14;

    if p11 then
        v14 = p11.Style;
    else
        v14 = p11;
    end;

    v12.Style = v14;
    local v15;

    if p11 then
        v15 = p11.Direction;
    else
        v15 = p11;
    end;

    v12.Direction = v15;
    local v16;

    if p11 then
        v16 = p11.Delay;
    else
        v16 = p11;
    end;

    v12.Delay = v16;
    local v17;

    if p11 then
        v17 = p11.RepeatCount;
    else
        v17 = p11;
    end;

    v12.RepeatCount = v17;
    local v18;

    if p11 then
        v18 = p11.Reverses;
    else
        v18 = p11;
    end;

    v12.Reverses = v18;

    if p11 then
        p11 = p11.StepType;
    end;

    v12.StepType = p11;

    return p8:Add((TweenInstance.Tween(p9, p10, v12)));
end;

function u2.Play(p19) -- Line: 75
    if p19._Destroyed then
        return p19;
    end;

    p19._Completed = 0;

    for _, v in p19._Tweens do
        v:Play();
    end;

    return p19;
end;

function u2.Stop(p20) -- Line: 84
    if p20._Destroyed then
        return;
    end;

    for _, v in p20._Tweens do
        v:Stop();
    end;
end;

function u2.Wait(p21) -- Line: 91
    if p21._Destroyed then
        return;
    end;

    if #p21._Tweens == 0 or p21._Completed >= #p21._Tweens then
        return;
    end;

    local u22 = false;
    table.insert(p21._OnComplete, function() -- Line: 95
        -- upvalues: u22 (ref)
        u22 = true;
    end);

    while not (u22 or p21._Destroyed) do
        task.wait();
    end;
end;

function u2.OnCompleted(p23: table, p24: function) -- Line: 101
    if p23._Destroyed then
        return;
    end;

    if #p23._Tweens > 0 and p23._Completed >= #p23._Tweens then
        task.spawn(p24);

        return;
    end;

    table.insert(p23._OnComplete, p24);
end;

function u2.Count(p25) -- Line: 110
    return #p25._Tweens;
end;

function u2.IsDestroyed(p26) -- Line: 114
    return p26._Destroyed;
end;

function u2.Destroy(p27) -- Line: 118
    if p27._Destroyed then
        return;
    end;

    p27._Destroyed = true;

    for _, v in p27._Conns do
        pcall(function() -- Line: 122
            -- upvalues: v (copy)
            v:Disconnect();
        end);
    end;

    for _, v in p27._Tweens do
        pcall(function() -- Line: 125
            -- upvalues: v (copy)
            v:Destroy();
        end);
    end;

    table.clear(p27._Conns);
    table.clear(p27._Tweens);
    table.clear(p27._OnComplete);
end;

return v1;