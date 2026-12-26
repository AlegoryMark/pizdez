-- ModuleScript: TweenInstance
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Tweens/TweenInstance

-- Decompiled with Potassium's decompiler.

local BoatTween = require(script.Parent:WaitForChild("BoatTween"));
local u1 = {};
local u2 = {};
u2.__index = u2;

local function BuildBoatData(p3: table, p4: table?) -- Line: 31
    local v5 = {
        Goal = p3,
        Time = p4 and (p4.Duration or 1) or 1,
        EasingStyle = p4 and (p4.Style or "Quad") or "Quad",
        EasingDirection = p4 and (p4.Direction or "Out") or "Out"
    };
    local v6;

    if p4 then
        v6 = p4.Delay;
    else
        v6 = p4;
    end;

    v5.DelayTime = v6;
    local v7;

    if p4 then
        v7 = p4.RepeatCount;
    else
        v7 = p4;
    end;

    v5.RepeatCount = v7;
    local v8;

    if p4 then
        v8 = p4.Reverses;
    else
        v8 = p4;
    end;

    v5.Reverses = v8;
    v5.StepType = p4 and p4.StepType or "Heartbeat";

    return v5;
end;

function u1.Tween(p9: userdata, p10: table, p11: table?) -- Line: 44
    -- upvalues: BoatTween (copy), BuildBoatData (copy), u2 (copy)
    local v12 = typeof(p9) == "Instance";
    assert(v12, "Tween requires an Instance");
    local v13 = type(p10) == "table";
    assert(v13, "Tween requires a Goal table");
    local v14 = BoatTween.Create(p9, (BuildBoatData(p10, p11)));
    assert(v14, "BoatTween.Create returned nil — invalid Target?");
    local u15 = setmetatable({
        _Destroyed = false,
        _Inner = v14
    }, u2);

    local function AutoClean() -- Line: 53
        -- upvalues: u15 (copy)
        task.defer(function() -- Line: 54
            -- upvalues: u15 (ref)
            if not u15._Destroyed then
                u15:Destroy();
            end;
        end);
    end;

    v14.Completed:Connect(AutoClean);
    v14.Stopped:Connect(AutoClean);

    if not p11 or p11.AutoPlay ~= false then
        v14.Play();
    end;

    return u15;
end;

function u1.Quick(p16: userdata, p17: table, p18: number?) -- Line: 66
    -- upvalues: u1 (copy)
    return u1.Tween(p16, p17, {
        Style = "Quad",
        Direction = "Out",
        Duration = p18 or 0.25
    });
end;

function u1.SetProperty(p19: userdata, p20: string, p21: any, p22: table?) -- Line: 74
    -- upvalues: u1 (copy)
    return u1.Tween(p19, {
        [p20] = p21
    }, p22);
end;

function u2.Play(p23) -- Line: 78
    if p23._Destroyed then
        return p23;
    end;

    p23._Inner.Play();

    return p23;
end;

function u2.Stop(p24) -- Line: 84
    if p24._Destroyed then
        return;
    end;

    p24._Inner.Stop();
end;

function u2.Resume(p25) -- Line: 89
    if p25._Destroyed then
        return p25;
    end;

    p25._Inner.Resume();

    return p25;
end;

function u2.Wait(p26) -- Line: 95
    if p26._Destroyed then
        return;
    end;

    p26._Inner.Completed:Wait();
end;

function u2.OnCompleted(p27: table, p28: function) -- Line: 100
    return p27._Inner.Completed:Connect(p28);
end;

function u2.OnStopped(p29: table, p30: function) -- Line: 104
    return p29._Inner.Stopped:Connect(p30);
end;

function u2.IsPlaying(p31) -- Line: 108
    if p31._Destroyed then
        return false;
    end;

    return p31._Inner.PlaybackState == Enum.PlaybackState.Playing;
end;

function u2.IsDestroyed(p32) -- Line: 113
    return p32._Destroyed;
end;

function u2.Destroy(p33) -- Line: 117
    if p33._Destroyed then
        return;
    end;

    p33._Destroyed = true;
    local _Inner = p33._Inner;
    p33._Inner = nil;

    if _Inner then
        pcall(function() -- Line: 123
            -- upvalues: _Inner (copy)
            _Inner.Stop();
        end);
        pcall(function() -- Line: 124
            -- upvalues: _Inner (copy)
            _Inner.Destroy();
        end);
    end;
end;

return u1;