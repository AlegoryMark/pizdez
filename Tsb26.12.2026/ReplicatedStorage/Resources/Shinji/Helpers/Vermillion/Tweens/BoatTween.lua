-- ModuleScript: BoatTween
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/Vermillion/Tweens/BoatTween

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local script_TweenFunctions = require(script.TweenFunctions);
local script_Lerps = require(script.Lerps);
local Heartbeat = RunService.Heartbeat;
local v1 = {};
local u2 = {
    Heartbeat = true,
    Stepped = true,
    RenderStepped = true
};

if not RunService:IsClient() then
    u2.RenderStepped = nil;
end;

local u3 = {
    FabricAccelerate = {
        In = script_TweenFunctions.InFabricAccelerate,
        Out = script_TweenFunctions.OutFabricAccelerate,
        InOut = script_TweenFunctions.InOutFabricAccelerate,
        OutIn = script_TweenFunctions.OutInFabricAccelerate
    },
    UWPAccelerate = {
        In = script_TweenFunctions.InUWPAccelerate,
        Out = script_TweenFunctions.OutUWPAccelerate,
        InOut = script_TweenFunctions.InOutUWPAccelerate,
        OutIn = script_TweenFunctions.OutInUWPAccelerate
    },
    Circ = {
        In = script_TweenFunctions.InCirc,
        Out = script_TweenFunctions.OutCirc,
        InOut = script_TweenFunctions.InOutCirc,
        OutIn = script_TweenFunctions.OutInCirc
    },
    RevBack = {
        In = script_TweenFunctions.InRevBack,
        Out = script_TweenFunctions.OutRevBack,
        InOut = script_TweenFunctions.InOutRevBack,
        OutIn = script_TweenFunctions.OutInRevBack
    },
    Spring = {
        In = script_TweenFunctions.InSpring,
        Out = script_TweenFunctions.OutSpring,
        InOut = script_TweenFunctions.InOutSpring,
        OutIn = script_TweenFunctions.OutInSpring
    },
    Standard = {
        In = script_TweenFunctions.InStandard,
        Out = script_TweenFunctions.OutStandard,
        InOut = script_TweenFunctions.InOutStandard,
        OutIn = script_TweenFunctions.OutInStandard
    },
    StandardExpressive = {
        In = script_TweenFunctions.InStandardExpressive,
        Out = script_TweenFunctions.OutStandardExpressive,
        InOut = script_TweenFunctions.InOutStandardExpressive,
        OutIn = script_TweenFunctions.OutInStandardExpressive
    },
    Linear = {
        In = script_TweenFunctions.InLinear,
        Out = script_TweenFunctions.OutLinear,
        InOut = script_TweenFunctions.InOutLinear,
        OutIn = script_TweenFunctions.OutInLinear
    },
    ExitProductive = {
        In = script_TweenFunctions.InExitProductive,
        Out = script_TweenFunctions.OutExitProductive,
        InOut = script_TweenFunctions.InOutExitProductive,
        OutIn = script_TweenFunctions.OutInExitProductive
    },
    Deceleration = {
        In = script_TweenFunctions.InDeceleration,
        Out = script_TweenFunctions.OutDeceleration,
        InOut = script_TweenFunctions.InOutDeceleration,
        OutIn = script_TweenFunctions.OutInDeceleration
    },
    Smoother = {
        In = script_TweenFunctions.InSmoother,
        Out = script_TweenFunctions.OutSmoother,
        InOut = script_TweenFunctions.InOutSmoother,
        OutIn = script_TweenFunctions.OutInSmoother
    },
    FabricStandard = {
        In = script_TweenFunctions.InFabricStandard,
        Out = script_TweenFunctions.OutFabricStandard,
        InOut = script_TweenFunctions.InOutFabricStandard,
        OutIn = script_TweenFunctions.OutInFabricStandard
    },
    RidiculousWiggle = {
        In = script_TweenFunctions.InRidiculousWiggle,
        Out = script_TweenFunctions.OutRidiculousWiggle,
        InOut = script_TweenFunctions.InOutRidiculousWiggle,
        OutIn = script_TweenFunctions.OutInRidiculousWiggle
    },
    MozillaCurve = {
        In = script_TweenFunctions.InMozillaCurve,
        Out = script_TweenFunctions.OutMozillaCurve,
        InOut = script_TweenFunctions.InOutMozillaCurve,
        OutIn = script_TweenFunctions.OutInMozillaCurve
    },
    Expo = {
        In = script_TweenFunctions.InExpo,
        Out = script_TweenFunctions.OutExpo,
        InOut = script_TweenFunctions.InOutExpo,
        OutIn = script_TweenFunctions.OutInExpo
    },
    Sine = {
        In = script_TweenFunctions.InSine,
        Out = script_TweenFunctions.OutSine,
        InOut = script_TweenFunctions.InOutSine,
        OutIn = script_TweenFunctions.OutInSine
    },
    Cubic = {
        In = script_TweenFunctions.InCubic,
        Out = script_TweenFunctions.OutCubic,
        InOut = script_TweenFunctions.InOutCubic,
        OutIn = script_TweenFunctions.OutInCubic
    },
    EntranceExpressive = {
        In = script_TweenFunctions.InEntranceExpressive,
        Out = script_TweenFunctions.OutEntranceExpressive,
        InOut = script_TweenFunctions.InOutEntranceExpressive,
        OutIn = script_TweenFunctions.OutInEntranceExpressive
    },
    Elastic = {
        In = script_TweenFunctions.InElastic,
        Out = script_TweenFunctions.OutElastic,
        InOut = script_TweenFunctions.InOutElastic,
        OutIn = script_TweenFunctions.OutInElastic
    },
    Quint = {
        In = script_TweenFunctions.InQuint,
        Out = script_TweenFunctions.OutQuint,
        InOut = script_TweenFunctions.InOutQuint,
        OutIn = script_TweenFunctions.OutInQuint
    },
    EntranceProductive = {
        In = script_TweenFunctions.InEntranceProductive,
        Out = script_TweenFunctions.OutEntranceProductive,
        InOut = script_TweenFunctions.InOutEntranceProductive,
        OutIn = script_TweenFunctions.OutInEntranceProductive
    },
    Bounce = {
        In = script_TweenFunctions.InBounce,
        Out = script_TweenFunctions.OutBounce,
        InOut = script_TweenFunctions.InOutBounce,
        OutIn = script_TweenFunctions.OutInBounce
    },
    Smooth = {
        In = script_TweenFunctions.InSmooth,
        Out = script_TweenFunctions.OutSmooth,
        InOut = script_TweenFunctions.InOutSmooth,
        OutIn = script_TweenFunctions.OutInSmooth
    },
    Back = {
        In = script_TweenFunctions.InBack,
        Out = script_TweenFunctions.OutBack,
        InOut = script_TweenFunctions.InOutBack,
        OutIn = script_TweenFunctions.OutInBack
    },
    Quart = {
        In = script_TweenFunctions.InQuart,
        Out = script_TweenFunctions.OutQuart,
        InOut = script_TweenFunctions.InOutQuart,
        OutIn = script_TweenFunctions.OutInQuart
    },
    StandardProductive = {
        In = script_TweenFunctions.InStandardProductive,
        Out = script_TweenFunctions.OutStandardProductive,
        InOut = script_TweenFunctions.InOutStandardProductive,
        OutIn = script_TweenFunctions.OutInStandardProductive
    },
    Quad = {
        In = script_TweenFunctions.InQuad,
        Out = script_TweenFunctions.OutQuad,
        InOut = script_TweenFunctions.InOutQuad,
        OutIn = script_TweenFunctions.OutInQuad
    },
    FabricDecelerate = {
        In = script_TweenFunctions.InFabricDecelerate,
        Out = script_TweenFunctions.OutFabricDecelerate,
        InOut = script_TweenFunctions.InOutFabricDecelerate,
        OutIn = script_TweenFunctions.OutInFabricDecelerate
    },
    Acceleration = {
        In = script_TweenFunctions.InAcceleration,
        Out = script_TweenFunctions.OutAcceleration,
        InOut = script_TweenFunctions.InOutAcceleration,
        OutIn = script_TweenFunctions.OutInAcceleration
    },
    SoftSpring = {
        In = script_TweenFunctions.InSoftSpring,
        Out = script_TweenFunctions.OutSoftSpring,
        InOut = script_TweenFunctions.InOutSoftSpring,
        OutIn = script_TweenFunctions.OutInSoftSpring
    },
    ExitExpressive = {
        In = script_TweenFunctions.InExitExpressive,
        Out = script_TweenFunctions.OutExitExpressive,
        InOut = script_TweenFunctions.InOutExitExpressive,
        OutIn = script_TweenFunctions.OutInExitExpressive
    },
    Sharp = {
        In = script_TweenFunctions.InSharp,
        Out = script_TweenFunctions.OutSharp,
        InOut = script_TweenFunctions.InOutSharp,
        OutIn = script_TweenFunctions.OutInSharp
    }
};

local function Wait(p4) -- Line: 316
    -- upvalues: Heartbeat (copy)
    local math_max_ret = math.max(p4 or 0.03, 0);
    local v5 = math_max_ret;

    while math_max_ret > 0 do
        math_max_ret = math_max_ret - Heartbeat:Wait();
    end;

    return v5 - math_max_ret;
end;

local u6 = {};

local function RunStepper(p7) -- Line: 329
    local List = p7.List;

    for i = #List, 1, -1 do
        local v8 = List[i];

        if v8.Alive then
            local success, result = pcall(v8.Fn);

            if not success then
                v8.Alive = false;
                task.spawn(error, result, 0);
            end;
        end;

        local v9;

        if v8.Alive then
            v9 = i;
        else
            local v10 = #List;
            List[i] = List[v10];
            List[v10] = nil;
            v9 = i;
        end;
    end;

    if #List == 0 and p7.Connection then
        p7.Connection:Disconnect();
        p7.Connection = nil;
    end;
end;

local function Attach(p11: userdata, p12: function) -- Line: 352
    -- upvalues: u6 (copy), RunStepper (copy)
    local u13 = u6[p11];

    if not u13 then
        u13 = {
            Connection = nil,
            List = {}
        };
        u6[p11] = u13;
    end;

    local v14 = {
        Alive = true,
        Fn = p12
    };
    table.insert(u13.List, v14);

    if not u13.Connection then
        u13.Connection = p11:Connect(function() -- Line: 361
            -- upvalues: RunStepper (ref), u13 (ref)
            RunStepper(u13);
        end);
    end;

    return v14;
end;

local u15 = {
    Completed = true,
    Resumed = true,
    Stopped = true
};

function v1.Create(u16, p17) -- Line: 374
    -- upvalues: u2 (copy), RunService (copy), u3 (copy), script_Lerps (copy), u15 (copy), Wait (copy), Attach (copy)
    if not u16 or typeof(u16) ~= "Instance" then
        return warn("Invalid object to tween:", u16);
    end;

    local u18 = type(p17) == "table" and (p17 or {}) or {};
    local u19 = u2[u18.StepType] and RunService[u18.StepType] or RunService.Stepped;
    local u20 = u3[u18.EasingStyle or "Quad"][u18.EasingDirection or "In"];
    local v21 = type(u18.Time) == "number" and (u18.Time or 1) or 1;
    local math_max_ret = math.max(v21, 0.001);
    local v22 = type(u18.Goal) == "table" and (u18.Goal or {}) or {};
    local u23;

    if type(u18.DelayTime) == "number" and u18.DelayTime > 0.027 then
        u23 = u18.DelayTime;
    else
        u23 = false;
    end;

    local u24 = (type(u18.RepeatCount) == "number" and (math.max(u18.RepeatCount, -1) or 0) or 0) + 1;
    local u25 = {};

    for i, v in pairs(v22) do
        u25[i] = script_Lerps[typeof(v)](u16[i], v);
    end;

    local u26 = {};
    local u27 = nil;
    local os_clock_ret = os.clock();
    local u28 = 0;
    local u31 = setmetatable({
        Instance = u16,
        PlaybackState = Enum.PlaybackState.Begin
    }, {
        __index = function(p29, p30) -- Line: 402, Name: __index
            -- upvalues: u15 (ref), u26 (copy)
            if not u15[p30] then
                return nil;
            end;

            local BindableEvent = Instance.new("BindableEvent");
            u26[p30] = BindableEvent;
            rawset(p29, p30, BindableEvent.Event);

            return BindableEvent.Event;
        end
    });

    local function FireSignal(p32) -- Line: 411
        -- upvalues: u26 (copy)
        local v33 = u26[p32];

        if v33 then
            v33:Fire();
        end;
    end;

    function u31.Destroy() -- Line: 418
        -- upvalues: u27 (ref), u26 (copy), u31 (ref)
        if u27 then
            u27.Alive = false;
            u27 = nil;
        end;

        for _, v in u26 do
            v:Destroy();
        end;

        table.clear(u26);
        u31 = nil;
    end;

    local u34 = false;
    local u35 = 0;
    local u36 = nil;

    local function Continue(p37, p38) -- Line: 435
        -- upvalues: u23 (copy), u36 (ref)
        if u23 then
            task.spawn(u36, p37, p38);

            return;
        end;

        u36(p37, p38);
    end;

    u36 = function(p39, u40) -- Line: 443, Name: Play
        -- upvalues: u27 (ref), u24 (copy), u31 (ref), u26 (copy), u34 (ref), u35 (ref), u23 (copy), Wait (ref), os_clock_ret (ref), u28 (ref), Attach (ref), u19 (copy), math_max_ret (copy), u25 (copy), u16 (copy), u36 (ref), u18 (ref), u20 (copy)
        if u27 then
            u27.Alive = false;
            u27 = nil;
        end;

        local u41 = p39 or 1;

        if u24 ~= 0 and u24 < u41 then
            u31.PlaybackState = Enum.PlaybackState.Completed;
            local Completed = u26.Completed;

            if Completed then
                Completed:Fire();
            end;

            u34 = false;
            u35 = 1;

            return;
        end;

        u35 = u41;

        if u40 then
            u34 = true;
        end;

        if u23 then
            u31.PlaybackState = Enum.PlaybackState.Delayed;
            (u23 < 2 and Wait or wait)(u23);
        end;

        os_clock_ret = os.clock() - u28;
        u27 = Attach(u19, function() -- Line: 472
            -- upvalues: u28 (ref), os_clock_ret (ref), math_max_ret (ref), u40 (copy), u25 (ref), u16 (ref), u27 (ref), u41 (ref), u23 (ref), u36 (ref), u18 (ref), u20 (ref)
            u28 = os.clock() - os_clock_ret;

            if math_max_ret > u28 then
                local v42 = u20(u40 and 1 - u28 / math_max_ret or u28 / math_max_ret);
                local math_clamp_ret = math.clamp(v42, 0, 1);

                for i, v in pairs(u25) do
                    u16[i] = v(math_clamp_ret);
                end;

                return;
            end;

            if u40 then
                for i, v in pairs(u25) do
                    u16[i] = v(0);
                end;
            else
                for i, v in pairs(u25) do
                    u16[i] = v(1);
                end;
            end;

            u27.Alive = false;
            u27 = nil;

            if u40 then
                u28 = 0;
                local v43 = u41 + 1;

                if u23 then
                    task.spawn(u36, v43, false);

                    return;
                end;

                u36(v43, false);

                return;
            end;

            if u18.Reverses then
                u28 = 0;
                local v44 = u41;

                if u23 then
                    task.spawn(u36, v44, true);

                    return;
                end;

                u36(v44, true);

                return;
            end;

            u28 = 0;
            local v45 = u41 + 1;

            if u23 then
                task.spawn(u36, v45, false);

                return;
            end;

            u36(v45, false);
        end);
        u31.PlaybackState = Enum.PlaybackState.Playing;
    end;

    function u31.Play() -- Line: 512
        -- upvalues: u28 (ref), u36 (ref)
        u28 = 0;
        u36(1, false);
    end;

    function u31.Stop() -- Line: 517
        -- upvalues: u27 (ref), u31 (ref), u26 (copy)
        if u27 then
            u27.Alive = false;
            u27 = nil;
            u31.PlaybackState = Enum.PlaybackState.Cancelled;
            local Stopped = u26.Stopped;

            if Stopped then
                Stopped:Fire();
            end;
        end;
    end;

    function u31.Resume() -- Line: 526
        -- upvalues: u36 (ref), u35 (ref), u34 (ref), u26 (copy)
        u36(u35, u34);
        local Resumed = u26.Resumed;

        if Resumed then
            Resumed:Fire();
        end;
    end;

    return u31;
end;

return v1;