-- ModuleScript: RiderAnims
-- Path: ReplicatedStorage/RaceGame/KartShared/RiderAnims

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local ContentProvider = game:GetService("ContentProvider");
local KartConfig = require(script.Parent:WaitForChild("KartConfig"));
local RiderFacingEvent = script.Parent:WaitForChild("RiderFacingEvent");
local RiderAnimations = RaceGame:WaitForChild("RiderAnimations");
local LocalPlayer = Players.LocalPlayer;
local Karts = workspace:WaitForChild("Karts");
local u1 = {
    Idle2Stand = Enum.AnimationPriority.Movement,
    Falling = Enum.AnimationPriority.Action,
    ThrowBegin = Enum.AnimationPriority.Action2,
    ThrowHold = Enum.AnimationPriority.Action2,
    ThrowRelease = Enum.AnimationPriority.Action2,
    Crush = Enum.AnimationPriority.Action2,
    Eat = Enum.AnimationPriority.Action2,
    BreakFree = Enum.AnimationPriority.Action3,
    LeanLeft = Enum.AnimationPriority.Action,
    LeanRight = Enum.AnimationPriority.Action,
    LeanForward = Enum.AnimationPriority.Action
};
local u2 = {
    Idle2Stand = true,
    Falling = true,
    ThrowHold = true,
    LeanLeft = true,
    LeanRight = true,
    LeanForward = true
};
local u3 = {
    airborne = false,
    flying = false,
    drift = 0,
    forwardLean = 0,
    steer = 0,
    rev = 0,
    revRock = 0,
    facingYaw = nil,
    potionLook = false,
    lookPitch = 0,
    potionDrag = Vector2.zero
};
local u4 = nil;
local u5 = false;
local u6 = false;
local u7 = 0;
local u8 = 0;
local u9 = false;
local u10 = false;
local u11 = nil;
local u12 = false;
local u13 = nil;
local u14 = 0;
local u15 = 0;
local u16 = nil;
local u17 = nil;
local u18 = 0;
local u19 = false;

local function loadTracks(p20) -- Line: 67
    -- upvalues: u4 (ref), RiderAnimations (copy), u1 (copy), u2 (copy), u5 (ref), u6 (ref), u7 (ref), u9 (ref), u10 (ref), u12 (ref), u13 (ref), u14 (ref), u15 (ref), u16 (ref)
    if u4 and u4.animator == p20 then
        return;
    end;

    u4 = {
        animator = p20
    };

    for _, child in RiderAnimations:GetChildren() do
        local v21 = child:IsA("Animation") and u1[child.Name];

        if v21 then
            local v22 = p20:LoadAnimation(child);
            v22.Priority = v21;
            v22.Looped = u2[child.Name] == true;
            u4[child.Name] = v22;
        end;
    end;

    u5 = false;
    u6 = false;
    u7 = 0;
    u9 = false;
    u10 = false;
    u12 = false;
    u13 = nil;
    u14 = 0;
    u15 = 0;
    u16 = nil;
end;

local function play(p23, p24, p25) -- Line: 93
    -- upvalues: u4 (ref), KartConfig (copy)
    local v26 = u4 and u4[p23];

    if v26 then
        v26:Play(p24 or KartConfig.RiderFadeTime, 1, p25 or 1);
    end;

    return v26;
end;

local function stop(p27, p28) -- Line: 101
    -- upvalues: u4 (ref), KartConfig (copy)
    local v29 = u4 and u4[p27];

    if v29 and v29.IsPlaying then
        v29:Stop(p28 or KartConfig.RiderFadeTime);
    end;
end;

local function setForwardLean(p30) -- Line: 108
    -- upvalues: u4 (ref)
    local v31 = u4 and u4.LeanForward;

    if not v31 then
        return;
    end;

    if p30 < 0.01 then
        if v31.IsPlaying then
            v31:Stop(0);
        end;
    else
        if not v31.IsPlaying then
            v31:Play(0, p30);

            return;
        end;

        if math.abs(v31.WeightTarget - p30) > 0.001 then
            v31:AdjustWeight(p30, 0);
        end;
    end;
end;

local function nearEnd(p32, p33) -- Line: 124
    return not p32.IsPlaying or (p32.Length <= 0 and true or p32.TimePosition >= p32.Length - p33);
end;

local function endThrow() -- Line: 128
    -- upvalues: u11 (ref), u3 (copy)
    if not u11 then
        return;
    end;

    u11.cancelled = true;

    if u11.connection then
        u11.connection:Disconnect();
    end;

    u11 = nil;
    u3.facingYaw = nil;
end;

function u3.throwBegin() -- Line: 140
    -- upvalues: LocalPlayer (copy), loadTracks (copy), u11 (ref), u3 (copy), u4 (ref)
    local Character = LocalPlayer.Character;
    local v34;

    if Character then
        v34 = Character:FindFirstChildOfClass("Humanoid");
    else
        v34 = Character;
    end;

    local v35;

    if v34 then
        v35 = v34:FindFirstChildOfClass("Animator");
    else
        v35 = v34;
    end;

    if not (v35 and (v34.SeatPart and not (Character:FindFirstChild("Ragdoll") or Character:GetAttribute("IceFrozen")))) then
        return false;
    end;

    loadTracks(v35);

    if u11 then
        u11.cancelled = true;

        if u11.connection then
            u11.connection:Disconnect();
        end;

        u11 = nil;
        u3.facingYaw = nil;
    end;

    local v36 = u4 and u4.ThrowRelease;

    if v36 and v36.IsPlaying then
        v36:Stop(0.08);
    end;

    local v37 = u4 and u4.ThrowHold;

    if v37 and v37.IsPlaying then
        v37:Stop(0.08);
    end;

    local v38 = u4 and u4.ThrowBegin;

    if v38 then
        v38:Play(0.08, 1, 1);
    end;

    u11 = {
        phase = "begin"
    };

    return true;
end;

function u3.throwRelease(u39) -- Line: 156
    -- upvalues: u11 (ref), u4 (ref), KartConfig (copy)
    if not (u11 and u4) then
        u39();

        return;
    end;

    local u40 = {
        phase = "release",
        thrown = false,
        cancelled = false
    };
    u11 = u40;
    local v41 = u4 and u4.ThrowBegin;

    if v41 and v41.IsPlaying then
        v41:Stop(0.08);
    end;

    local v42 = u4 and u4.ThrowHold;

    if v42 and v42.IsPlaying then
        v42:Stop(0.08);
    end;

    local v43 = u4 and u4.ThrowRelease;

    if v43 then
        v43:Play(0.08, 1, 1);
    end;

    local function fire() -- Line: 166
        -- upvalues: u40 (copy), u39 (copy)
        if u40.thrown or u40.cancelled then
            return;
        end;

        u40.thrown = true;
        u39();
    end;

    if v43 then
        u40.connection = v43:GetMarkerReachedSignal("Throw"):Connect(fire);
    end;

    task.delay(KartConfig.RiderThrowFallback, fire);
end;

function u3.throwPending() -- Line: 179
    -- upvalues: u11 (ref)
    local v44;

    if u11 == nil or u11.phase ~= "release" then
        v44 = false;
    else
        v44 = not u11.thrown;
    end;

    return v44;
end;

function u3.throwCancel() -- Line: 183
    -- upvalues: u11 (ref), u3 (copy), u4 (ref), KartConfig (copy)
    if not u11 then
        return;
    end;

    if u11 then
        u11.cancelled = true;

        if u11.connection then
            u11.connection:Disconnect();
        end;

        u11 = nil;
        u3.facingYaw = nil;
    end;

    local v45 = u4 and u4.ThrowBegin;

    if v45 and v45.IsPlaying then
        v45:Stop(0.08);
    end;

    local v46 = u4 and u4.ThrowHold;

    if v46 and v46.IsPlaying then
        v46:Stop(0.08);
    end;

    local v47 = u4 and u4.ThrowRelease;

    if v47 and v47.IsPlaying then
        v47:Stop(KartConfig.RiderFadeTime);
    end;
end;

function u3.face(p48, p49) -- Line: 193
    -- upvalues: u3 (copy)
    local v50 = p48.CFrame:VectorToObjectSpace(p49);

    if v50.X * v50.X + v50.Z * v50.Z > 1e-6 then
        u3.facingYaw = math.atan2(-v50.X, -v50.Z);
    end;
end;

local function endCrush() -- Line: 200
    -- upvalues: u16 (ref)
    if u16 and u16.connection then
        u16.connection:Disconnect();
    end;

    u16 = nil;
end;

local function useUp(p51, p52, u53) -- Line: 207
    -- upvalues: u16 (ref), u4 (ref)
    if u16 and u16.connection then
        u16.connection:Disconnect();
    end;

    u16 = nil;

    if not u4 then
        return;
    end;

    local v54 = u4 and u4[p51];

    if v54 then
        v54:Play(0.08, 1, 1);
    end;

    if not v54 then
        return;
    end;

    local u55 = {
        name = p51
    };
    u16 = u55;

    if u53 then
        u55.connection = v54:GetMarkerReachedSignal(p52):Connect(function() -- Line: 219
            -- upvalues: u55 (copy), u53 (copy)
            u55.connection:Disconnect();
            u55.connection = nil;
            u53();
        end);
    end;
end;

function u3.crush(p56) -- Line: 227
    -- upvalues: useUp (copy)
    useUp("Crush", "Used", p56);
end;

function u3.eat(p57) -- Line: 231
    -- upvalues: useUp (copy)
    useUp("Eat", "Eat", p57);
end;

function u3.breakFree() -- Line: 235
    -- upvalues: u4 (ref), u12 (ref), u6 (ref)
    if not u4 then
        return;
    end;

    u12 = true;
    local v58 = u4 and u4.Falling;

    if v58 and v58.IsPlaying then
        v58:Stop(0.1);
    end;

    u6 = false;
    local v59 = u4 and u4.BreakFree;

    if v59 then
        v59:Play(0.1, 1, 1);
    end;
end;

function u3.landed() -- Line: 245
    -- upvalues: u12 (ref), KartConfig (copy), u4 (ref)
    if u12 then
        local RiderLandFade = KartConfig.RiderLandFade;
        local v60 = u4 and u4.BreakFree;

        if v60 and v60.IsPlaying then
            v60:Stop(RiderLandFade or KartConfig.RiderFadeTime);
        end;

        u12 = false;
    end;
end;

local function stopAll() -- Line: 252
    -- upvalues: u11 (ref), u3 (copy), u16 (ref), u13 (ref), u14 (ref), u15 (ref), u4 (ref), u1 (copy), KartConfig (copy), u5 (ref), u6 (ref), u7 (ref), u9 (ref), u10 (ref), u12 (ref), u8 (ref)
    if u11 then
        u11.cancelled = true;

        if u11.connection then
            u11.connection:Disconnect();
        end;

        u11 = nil;
        u3.facingYaw = nil;
    end;

    if u16 and u16.connection then
        u16.connection:Disconnect();
    end;

    u16 = nil;
    u13 = nil;
    u14 = 0;
    u15 = 0;

    if u4 then
        for i in u1 do
            local v61 = u4 and u4[i];

            if v61 and v61.IsPlaying then
                v61:Stop(KartConfig.RiderFadeTime);
            end;
        end;
    end;

    u5 = false;
    u6 = false;
    u7 = 0;
    u9 = false;
    u10 = false;
    u12 = false;
    u8 = 0;
end;

local function stepFall(p62) -- Line: 272
    -- upvalues: u4 (ref), u6 (ref), u3 (copy), KartConfig (copy), u7 (ref), u10 (ref)
    local v63 = u4 and u4.Falling;

    if not v63 then
        return;
    end;

    if u6 then
        local v64;

        if u3.flying then
            v64 = KartConfig.RiderRampFallFadeIn;
        else
            v64 = KartConfig.RiderFallFadeIn;
        end;

        u7 = math.min(u7 + p62 / v64, 1);
    else
        local v65;

        if u10 then
            v65 = KartConfig.RiderRampLandFade;
        else
            v65 = KartConfig.RiderFallFadeOut;
        end;

        u7 = math.max(u7 - p62 / v65, 0);
    end;

    if u7 <= 0 then
        if v63.IsPlaying then
            v63:Stop(0);
        end;

        return;
    end;

    local math_max_ret = math.max(u7 * u7 * (3 - u7 * 2), 0.001);

    if v63.IsPlaying then
        if math.abs(v63.WeightTarget - math_max_ret) > 0.0001 then
            v63:AdjustWeight(math_max_ret, 0);
        end;

        return;
    end;

    v63:Play(0, math_max_ret);
end;

local function sendFacing(p66) -- Line: 298
    -- upvalues: u17 (ref), u18 (ref), RiderFacingEvent (copy)
    if p66 == u17 then
        return;
    end;

    if p66 and (u17 and (math.abs(p66 - u17) < 0.03490658503988659 or os.clock() - u18 < 0.06666666666666667)) then
        return;
    end;

    u17 = p66;
    u18 = os.clock();
    RiderFacingEvent:FireServer(p66 or false);
end;

local function update(p67) -- Line: 312
    -- upvalues: LocalPlayer (copy), Karts (copy), u5 (ref), u11 (ref), stopAll (copy), u17 (ref), u18 (ref), RiderFacingEvent (copy), loadTracks (copy), u4 (ref), KartConfig (copy), u3 (copy), u12 (ref), u16 (ref), u8 (ref), u9 (ref), u6 (ref), u10 (ref), stepFall (copy), u13 (ref), u14 (ref), u15 (ref), setForwardLean (copy), sendFacing (copy)
    local Character = LocalPlayer.Character;
    local v68;

    if Character then
        v68 = Character:FindFirstChildOfClass("Humanoid");
    else
        v68 = Character;
    end;

    local v69;

    if v68 then
        v69 = v68:FindFirstChildOfClass("Animator");
    else
        v69 = v68;
    end;

    local v70;

    if v68 then
        v70 = v68.SeatPart;
    else
        v70 = v68;
    end;

    local v71;

    if v69 == nil or (v68.Health <= 0 or v70 == nil) then
        v71 = false;
    else
        v71 = v70:IsDescendantOf(Karts) and not Character:FindFirstChild("Ragdoll") and not Character:GetAttribute("IceFrozen");
    end;

    if not v71 then
        if u5 or u11 then
            stopAll();
        end;

        if u17 == nil then
            return;
        end;

        u17 = nil;
        u18 = os.clock();
        RiderFacingEvent:FireServer(false);

        return;
    end;

    loadTracks(v69);

    if u11 then
        local v72, v73, v74;

        if u11.phase == "begin" then
            local ThrowBegin = u4.ThrowBegin;

            if not ThrowBegin.IsPlaying or (ThrowBegin.Length <= 0 and true or ThrowBegin.TimePosition >= ThrowBegin.Length - 0.08) then
                local v75 = u4 and u4.ThrowHold;

                if v75 then
                    v75:Play(0.08, 1, 1);
                end;

                local v76 = u4 and u4.ThrowBegin;

                if v76 and v76.IsPlaying then
                    v76:Stop(0.08);
                end;

                u11.phase = "hold";
            elseif u11.phase == "release" then
                v72 = u4.ThrowRelease;

                if not v72.IsPlaying or (v72.Length <= 0 and true or v72.TimePosition >= v72.Length - KartConfig.RiderFadeTime) then
                    v73 = u4 and u4.ThrowRelease;

                    if v73 and v73.IsPlaying then
                        v73:Stop(KartConfig.RiderFadeTime);
                    end;

                    v74 = u11;
                    u11 = nil;

                    if v74.connection then
                        v74.connection:Disconnect();
                    end;

                    u3.facingYaw = nil;
                end;
            end;
        elseif u11.phase == "release" then
            v72 = u4.ThrowRelease;

            if not v72.IsPlaying or (v72.Length <= 0 and true or v72.TimePosition >= v72.Length - KartConfig.RiderFadeTime) then
                v73 = u4 and u4.ThrowRelease;

                if v73 and v73.IsPlaying then
                    v73:Stop(KartConfig.RiderFadeTime);
                end;

                v74 = u11;
                u11 = nil;

                if v74.connection then
                    v74.connection:Disconnect();
                end;

                u3.facingYaw = nil;
            end;
        end;
    end;

    if u12 then
        local BreakFree = u4.BreakFree;

        if not BreakFree.IsPlaying or (BreakFree.Length <= 0 and true or BreakFree.TimePosition >= BreakFree.Length - KartConfig.RiderFadeTime) then
            local v77 = u4 and u4.BreakFree;

            if v77 and v77.IsPlaying then
                v77:Stop(KartConfig.RiderFadeTime);
            end;

            u12 = false;
        end;
    end;

    if u16 and u4[u16.name] then
        local v78 = u4[u16.name];

        if not v78.IsPlaying or (v78.Length <= 0 and true or v78.TimePosition >= v78.Length - KartConfig.RiderFadeTime) then
            local v79 = u4 and u4[u16.name];

            if v79 and v79.IsPlaying then
                v79:Stop(KartConfig.RiderFadeTime);
            end;

            if u16 and u16.connection then
                u16.connection:Disconnect();
            end;

            u16 = nil;
        end;
    end;

    if not u5 then
        local v80 = u4 and u4.Idle2Stand;

        if v80 then
            v80:Play(KartConfig.RiderFadeTime, 1, 1);
        end;

        u5 = true;
    end;

    u8 = not u3.airborne and 0 or u8 + p67;
    local v81 = u9 and not u3.flying and not u3.airborne;
    u9 = u3.flying;
    local v82;

    if u3.flying or u8 >= KartConfig.RiderFallDelay then
        v82 = not u12;
    else
        v82 = false;
    end;

    u6 = v82;

    if u6 then
        u10 = false;
    elseif v81 then
        u10 = true;
    end;

    stepFall(p67);
    local v83 = nil;

    if not (u6 or u12) then
        v83 = u3.drift < 0 and "LeanLeft" or (u3.drift > 0 and "LeanRight" or v83);
    end;

    if v83 ~= u13 then
        if u13 then
            local RiderLeanFade = KartConfig.RiderLeanFade;
            local v84 = u4 and u4[u13];

            if v84 and v84.IsPlaying then
                v84:Stop(RiderLeanFade or KartConfig.RiderFadeTime);
            end;
        end;

        if v83 then
            local RiderLeanFade = KartConfig.RiderLeanFade;
            local v85 = u4 and u4[v83];

            if v85 then
                v85:Play(RiderLeanFade or KartConfig.RiderFadeTime, 1, 1);
            end;
        end;

        u13 = v83;
    end;

    u14 = u14 + (math.clamp(u3.forwardLean, 0, 1) - u14) * (1 - math.exp(-KartConfig.RiderLeanSmoothing * p67));
    local v86 = p67 / KartConfig.RiderLeanFade;

    if v83 or (u6 or u12) then
        u15 = math.max(u15 - v86, 0);
    else
        u15 = math.min(u15 + v86, 1);
    end;

    setForwardLean(u14 * u15);
    sendFacing(u3.facingYaw);
end;

function u3.start() -- Line: 401
    -- upvalues: u19 (ref), RunService (copy), update (copy), ContentProvider (copy), RiderAnimations (copy)
    if u19 then
        return;
    end;

    u19 = true;
    RunService.Heartbeat:Connect(update);
    task.spawn(function() -- Line: 407
        -- upvalues: ContentProvider (ref), RiderAnimations (ref)
        pcall(ContentProvider.PreloadAsync, ContentProvider, RiderAnimations:GetChildren());
    end);
end;

return u3;