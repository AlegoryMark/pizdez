-- ModuleScript: BoatTween
-- Path: ReplicatedStorage/Resources/Shinji/Helpers/BoatTween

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

function v1.Create(p16, u17, p18) -- Line: 374
    -- upvalues: u2 (copy), RunService (copy), u3 (copy), script_Lerps (copy), u15 (copy), Wait (copy), Attach (copy)
    if not u17 or typeof(u17) ~= "Instance" then
        return warn("Invalid object to tween:", u17);
    end;

    local u19 = type(p18) == "table" and (p18 or {}) or {};
    local u20 = u2[u19.StepType] and RunService[u19.StepType] or RunService.Stepped;
    local u21 = u3[u19.EasingStyle or "Quad"][u19.EasingDirection or "In"];
    local v22 = type(u19.Time) == "number" and (u19.Time or 1) or 1;
    local math_max_ret = math.max(v22, 0.001);
    local v23 = type(u19.Goal) == "table" and (u19.Goal or {}) or {};
    local u24;

    if type(u19.DelayTime) == "number" and u19.DelayTime > 0.027 then
        u24 = u19.DelayTime;
    else
        u24 = false;
    end;

    local u25 = (type(u19.RepeatCount) == "number" and (math.max(u19.RepeatCount, -1) or 0) or 0) + 1;
    local u26 = {};

    for i, v in pairs(v23) do
        u26[i] = script_Lerps[typeof(v)](u17[i], v);
    end;

    local u27 = {};
    local u28 = nil;
    local os_clock_ret = os.clock();
    local u29 = 0;
    local u32 = setmetatable({
        Instance = u17,
        PlaybackState = Enum.PlaybackState.Begin
    }, {
        __index = function(p30, p31) -- Line: 402, Name: __index
            -- upvalues: u15 (ref), u27 (copy)
            if not u15[p31] then
                return nil;
            end;

            local BindableEvent = Instance.new("BindableEvent");
            u27[p31] = BindableEvent;
            rawset(p30, p31, BindableEvent.Event);

            return BindableEvent.Event;
        end
    });

    local function FireSignal(p33) -- Line: 411
        -- upvalues: u27 (copy)
        local v34 = u27[p33];

        if v34 then
            v34:Fire();
        end;
    end;

    function u32.Destroy() -- Line: 418
        -- upvalues: u28 (ref), u27 (copy), u32 (ref)
        if u28 then
            u28.Alive = false;
            u28 = nil;
        end;

        for _, v in u27 do
            v:Destroy();
        end;

        table.clear(u27);
        u32 = nil;
    end;

    local u35 = false;
    local u36 = 0;
    local u37 = nil;

    local function Continue(p38, p39) -- Line: 435
        -- upvalues: u24 (copy), u37 (ref)
        if u24 then
            task.spawn(u37, p38, p39);

            return;
        end;

        u37(p38, p39);
    end;

    u37 = function(p40, u41) -- Line: 443, Name: Play
        -- upvalues: u28 (ref), u25 (copy), u32 (ref), u27 (copy), u35 (ref), u36 (ref), u24 (copy), Wait (ref), os_clock_ret (ref), u29 (ref), Attach (ref), u20 (copy), math_max_ret (copy), u26 (copy), u17 (copy), u37 (ref), u19 (ref), u21 (copy)
        if u28 then
            u28.Alive = false;
            u28 = nil;
        end;

        local u42 = p40 or 1;

        if u25 ~= 0 and u25 < u42 then
            u32.PlaybackState = Enum.PlaybackState.Completed;
            local Completed = u27.Completed;

            if Completed then
                Completed:Fire();
            end;

            u35 = false;
            u36 = 1;

            return;
        end;

        u36 = u42;

        if u41 then
            u35 = true;
        end;

        if u24 then
            u32.PlaybackState = Enum.PlaybackState.Delayed;
            (u24 < 2 and Wait or wait)(u24);
        end;

        os_clock_ret = os.clock() - u29;
        u28 = Attach(u20, function() -- Line: 472
            -- upvalues: u29 (ref), os_clock_ret (ref), math_max_ret (ref), u41 (copy), u26 (ref), u17 (ref), u28 (ref), u42 (ref), u24 (ref), u37 (ref), u19 (ref), u21 (ref)
            u29 = os.clock() - os_clock_ret;

            if math_max_ret > u29 then
                local v43 = u21(u41 and 1 - u29 / math_max_ret or u29 / math_max_ret);
                local math_clamp_ret = math.clamp(v43, 0, 1);

                for i, v in pairs(u26) do
                    u17[i] = v(math_clamp_ret);
                end;

                return;
            end;

            if u41 then
                for i, v in pairs(u26) do
                    u17[i] = v(0);
                end;
            else
                for i, v in pairs(u26) do
                    u17[i] = v(1);
                end;
            end;

            u28.Alive = false;
            u28 = nil;

            if u41 then
                u29 = 0;
                local v44 = u42 + 1;

                if u24 then
                    task.spawn(u37, v44, false);

                    return;
                end;

                u37(v44, false);

                return;
            end;

            if u19.Reverses then
                u29 = 0;
                local v45 = u42;

                if u24 then
                    task.spawn(u37, v45, true);

                    return;
                end;

                u37(v45, true);

                return;
            end;

            u29 = 0;
            local v46 = u42 + 1;

            if u24 then
                task.spawn(u37, v46, false);

                return;
            end;

            u37(v46, false);
        end);
        u32.PlaybackState = Enum.PlaybackState.Playing;
    end;

    function u32.Play() -- Line: 512
        -- upvalues: u29 (ref), u37 (ref)
        u29 = 0;
        u37(1, false);
    end;

    function u32.Stop() -- Line: 517
        -- upvalues: u28 (ref), u32 (ref), u27 (copy)
        if u28 then
            u28.Alive = false;
            u28 = nil;
            u32.PlaybackState = Enum.PlaybackState.Cancelled;
            local Stopped = u27.Stopped;

            if Stopped then
                Stopped:Fire();
            end;
        end;
    end;

    function u32.Resume() -- Line: 526
        -- upvalues: u37 (ref), u36 (ref), u35 (ref), u27 (copy)
        u37(u36, u35);
        local Resumed = u27.Resumed;

        if Resumed then
            Resumed:Fire();
        end;
    end;

    return u32;
end;

return v1;