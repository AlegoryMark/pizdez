-- ModuleScript: BoatTween
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Nuclear/Effectv2b2/Modules/BoatTween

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

function v1.Create(p6, u7, p8) -- Line: 327
    -- upvalues: u2 (copy), RunService (copy), u3 (copy), script_Lerps (copy), Wait (copy)
    if not u7 or typeof(u7) ~= "Instance" then
        return warn("Invalid object to tween:", u7);
    end;

    local u9 = type(p8) == "table" and (p8 or {}) or {};
    local u10 = u2[u9.StepType] and RunService[u9.StepType] or RunService.Stepped;
    local u11 = u3[u9.EasingStyle or "Quad"][u9.EasingDirection or "In"];
    local v12 = type(u9.Time) == "number" and (u9.Time or 1) or 1;
    local math_max_ret = math.max(v12, 0.001);
    local v13 = type(u9.Goal) == "table" and (u9.Goal or {}) or {};
    local u14;

    if type(u9.DelayTime) == "number" and u9.DelayTime > 0.027 then
        u14 = u9.DelayTime;
    else
        u14 = false;
    end;

    local u15 = (type(u9.RepeatCount) == "number" and (math.max(u9.RepeatCount, -1) or 0) or 0) + 1;
    local u16 = {};

    for i, v in pairs(v13) do
        u16[i] = script_Lerps[typeof(v)](u7[i], v);
    end;

    local BindableEvent = Instance.new("BindableEvent");
    local BindableEvent2 = Instance.new("BindableEvent");
    local BindableEvent3 = Instance.new("BindableEvent");
    local u17 = nil;
    local os_clock_ret = os.clock();
    local u18 = 0;
    local u19 = {
        Instance = u7,
        PlaybackState = Enum.PlaybackState.Begin,
        Completed = BindableEvent.Event,
        Resumed = BindableEvent3.Event,
        Stopped = BindableEvent2.Event
    };

    function u19.Destroy() -- Line: 365
        -- upvalues: u17 (ref), BindableEvent (copy), BindableEvent2 (copy), BindableEvent3 (copy), u19 (ref)
        if u17 then
            u17:Disconnect();
            u17 = nil;
        end;

        BindableEvent:Destroy();
        BindableEvent2:Destroy();
        BindableEvent3:Destroy();
        u19 = nil;
    end;

    local u20 = false;
    local u21 = 0;

    local function Play(p22, u23) -- Line: 380
        -- upvalues: u17 (ref), u15 (copy), u19 (ref), BindableEvent (copy), u20 (ref), u21 (ref), u14 (copy), Wait (ref), os_clock_ret (ref), u18 (ref), u10 (copy), math_max_ret (copy), u16 (copy), u7 (copy), Play (copy), u9 (ref), u11 (copy)
        if u17 then
            u17:Disconnect();
            u17 = nil;
        end;

        local u24 = p22 or 1;

        if u15 ~= 0 and u15 < u24 then
            u19.PlaybackState = Enum.PlaybackState.Completed;
            BindableEvent:Fire();
            u20 = false;
            u21 = 1;

            return;
        end;

        u21 = u24;

        if u23 then
            u20 = true;
        end;

        if u14 then
            u19.PlaybackState = Enum.PlaybackState.Delayed;
            (u14 < 2 and Wait or wait)(u14);
        end;

        os_clock_ret = os.clock() - u18;
        u17 = u10:Connect(function() -- Line: 409
            -- upvalues: u18 (ref), os_clock_ret (ref), math_max_ret (ref), u23 (copy), u16 (ref), u7 (ref), u17 (ref), Play (ref), u24 (ref), u9 (ref), u11 (ref)
            u18 = os.clock() - os_clock_ret;

            if math_max_ret > u18 then
                local v25 = u11(u23 and 1 - u18 / math_max_ret or u18 / math_max_ret);
                local math_clamp_ret = math.clamp(v25, 0, 1);

                for i, v in pairs(u16) do
                    u7[i] = v(math_clamp_ret);
                end;

                return;
            end;

            if u23 then
                for i, v in pairs(u16) do
                    u7[i] = v(0);
                end;
            else
                for i, v in pairs(u16) do
                    u7[i] = v(1);
                end;
            end;

            u17:Disconnect();
            u17 = nil;

            if u23 then
                u18 = 0;
                Play(u24 + 1, false);

                return;
            end;

            if u9.Reverses then
                u18 = 0;
                Play(u24, true);

                return;
            end;

            u18 = 0;
            Play(u24 + 1, false);
        end);
        u19.PlaybackState = Enum.PlaybackState.Playing;
    end;

    function u19.Play() -- Line: 449
        -- upvalues: u18 (ref), Play (copy)
        u18 = 0;
        Play(1, false);
    end;

    function u19.Stop() -- Line: 454
        -- upvalues: u17 (ref), u19 (ref), BindableEvent2 (copy)
        if u17 then
            u17:Disconnect();
            u17 = nil;
            u19.PlaybackState = Enum.PlaybackState.Cancelled;
            BindableEvent2:Fire();
        end;
    end;

    function u19.Resume() -- Line: 463
        -- upvalues: Play (copy), u21 (ref), u20 (ref), BindableEvent3 (copy)
        Play(u21, u20);
        BindableEvent3:Fire();
    end;

    return u19;
end;

return v1;