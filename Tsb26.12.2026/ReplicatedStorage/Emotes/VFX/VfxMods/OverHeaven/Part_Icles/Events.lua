-- ModuleScript: Events
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Events

-- Decompiled with Potassium's decompiler.

local TypeRegistry = require(script.Parent.TypeRegistry);
local EventsPayload = require(script.Parent.EventsPayload);
local HitFilter = require(script.Parent.HitFilter);
local Log = require(script.Parent.Log);
local u1 = {
    DEFAULT_CHAIN_DEPTH_LIMIT = 4
};
local _ = TypeRegistry.CONFIG_NAME;
local u2 = {};
u1._frameCount = 0;
u1._burstDropped = 0;
u1._burstReportPending = false;
local u3 = false;
local u4 = 0;
local u5 = 0;
local u6 = {};
local u7 = {};
u1._unsupportedOriginWarned = u6;
u1._nilOriginWarned = u7;
local u8 = 0;

local function nextChainId() -- Line: 53
    -- upvalues: u8 (ref)
    u8 = u8 + 1;

    return u8;
end;

function u1.newChainCtx() -- Line: 58
    -- upvalues: u8 (ref)
    local v9 = {
        Depth = 0
    };
    u8 = u8 + 1;
    v9.ChainId = u8;

    return v9;
end;

function u1.withEmitIndex(p10, p11) -- Line: 63
    if not p10 then
        return {
            EmitIndex = p11
        };
    end;

    local v12 = {
        EmitIndex = p11
    };

    for i, v in pairs(p10) do
        if i ~= "EmitIndex" then
            v12[i] = v;
        end;
    end;

    return v12;
end;

function u1.withEmitIndexAndCount(p13, p14, p15) -- Line: 73
    if not p13 then
        return {
            EmitIndex = p14,
            EmitCount = p15
        };
    end;

    local v16 = {
        EmitIndex = p14,
        EmitCount = p15
    };

    for i, v in pairs(p13) do
        if i ~= "EmitIndex" and i ~= "EmitCount" then
            v16[i] = v;
        end;
    end;

    return v16;
end;

function u1.withEvenOffset(p17, p18, p19, p20, p21, p22, p23) -- Line: 87
    local v24 = {
        EmitIndex = p18,
        EmitCount = p19
    };

    if p17 then
        for i, v in pairs(p17) do
            if i ~= "EmitIndex" and (i ~= "EmitCount" and (i ~= "EvenOffsetIdx_Pos" and (i ~= "EvenOffsetN_Pos" and (i ~= "EvenOffsetIdx_Rot" and i ~= "EvenOffsetN_Rot")))) then
                v24[i] = v;
            end;
        end;
    end;

    if p21 and p21 > 0 then
        v24.EvenOffsetIdx_Pos = p20;
        v24.EvenOffsetN_Pos = p21;
    end;

    if p23 and p23 > 0 then
        v24.EvenOffsetIdx_Rot = p22;
        v24.EvenOffsetN_Rot = p23;
    end;

    return v24;
end;

function u1.descendCtx(p25) -- Line: 111
    if p25 then
        return (p25.EventOriginCF ~= nil or (p25.IgnoreLink ~= nil or (p25.UseFullOrigin ~= nil or p25.EventOriginResolver ~= nil))) and {
            ChainCtx = p25.ChainCtx,
            EmitIndex = p25.EmitIndex,
            EmitCount = p25.EmitCount
        } or p25;
    end;

    return nil;
end;

local success = pcall(function() -- Line: 128
    return Instance.new("ModuleScript").Source;
end);
local u26 = nil;
local u27 = false;

function u1.setScriptGate(p28) -- Line: 136
    -- upvalues: u26 (ref)
    u26 = p28;
end;

function u1.scriptAllowed(p29) -- Line: 140
    -- upvalues: success (copy), u26 (ref), u27 (ref), Log (copy)
    if not success then
        return true;
    end;

    if u26 then
        return u26(p29) == true;
    end;

    if not u27 then
        u27 = true;
        Log.warn("[Part-Icles Events] event scripts do not run in Studio edit mode outside the Part-Icles plugin");
    end;

    return false;
end;

function u1._compile(p30) -- Line: 150
    -- upvalues: success (copy)
    if not success then
        local success2, result = pcall(require, p30);

        if not success2 then
            return nil, result;
        end;

        if type(result) == "function" then
            return result, nil, nil;
        end;

        return nil, "module must return function(payload)";
    end;

    local v31 = p30:Clone();
    v31.Name = "_CompiledEventModule";
    v31.Archivable = false;
    v31.Parent = p30.Parent;
    local success2, result = pcall(require, v31);

    if not success2 then
        v31:Destroy();

        return nil, result;
    end;

    if type(result) == "function" then
        return result, nil, v31;
    end;

    v31:Destroy();

    return nil, "module must return function(payload)";
end;

function u1._isCacheValid(p32, p33) -- Line: 172
    if not (p32 and (p33 and p33:IsA("ModuleScript"))) then
        return false;
    end;

    if p33.Name ~= "Module" then
        return false;
    end;

    local expectedEventCfg = p32.expectedEventCfg;

    if not (expectedEventCfg and expectedEventCfg.Parent) then
        return false;
    end;

    if expectedEventCfg.Name ~= p32.expectedEventName then
        return false;
    end;

    if expectedEventCfg.Parent and expectedEventCfg.Parent.Name == "Events" then
        return p33.Parent == expectedEventCfg;
    end;

    return false;
end;

function u1._invalidate(p34) -- Line: 183
    -- upvalues: u2 (copy)
    local u35 = u2[p34];

    if not u35 then
        return;
    end;

    if u35.sourceConn then
        u35.sourceConn:Disconnect();
        u35.sourceConn = nil;
    end;

    if u35.ancestryConn then
        u35.ancestryConn:Disconnect();
        u35.ancestryConn = nil;
    end;

    if u35.nameConn then
        u35.nameConn:Disconnect();
        u35.nameConn = nil;
    end;

    if u35.compiledClone then
        pcall(function() -- Line: 190
            -- upvalues: u35 (copy)
            u35.compiledClone:Destroy();
        end);
        u35.compiledClone = nil;
    end;

    u2[p34] = nil;
end;

function u1.compile(u36) -- Line: 197
    -- upvalues: u1 (copy), u2 (copy), success (copy)
    if not (u36 and u36:IsA("ModuleScript")) then
        return nil;
    end;

    if not u1.scriptAllowed(u36) then
        return nil;
    end;

    local v37 = u2[u36];

    if v37 and (not v37.dirty and u1._isCacheValid(v37, u36)) then
        return v37.fn;
    end;

    if v37 then
        u1._invalidate(u36);
    end;

    local v38, v39, v40 = u1._compile(u36);

    if not v38 then
        u1.reportScriptError(u36, v39);

        return nil;
    end;

    local Parent = u36.Parent;

    if not (Parent and Parent:IsA("Configuration")) then
        v40:Destroy();

        return nil;
    end;

    local v41 = {
        dirty = false,
        fn = v38,
        expectedEventCfg = Parent,
        expectedEventName = Parent.Name,
        compiledClone = v40
    };

    if success then
        v41.sourceConn = u36:GetPropertyChangedSignal("Source"):Connect(function() -- Line: 229
            -- upvalues: u2 (ref), u36 (copy)
            if u2[u36] then
                u2[u36].dirty = true;
            end;
        end);
    end;

    v41.ancestryConn = u36.AncestryChanged:Connect(function() -- Line: 234
        -- upvalues: u1 (ref), u2 (ref), u36 (copy)
        if not u1._isCacheValid(u2[u36], u36) then
            u1._invalidate(u36);
        end;
    end);
    v41.nameConn = u36:GetPropertyChangedSignal("Name"):Connect(function() -- Line: 241
        -- upvalues: u36 (copy)
        if u36.Name ~= "Module" then
            pcall(function() -- Line: 243
                -- upvalues: u36 (ref)
                u36.Name = "Module";
            end);
        end;
    end);
    u2[u36] = v41;

    return v38;
end;

function u1.cleanup() -- Line: 250
    -- upvalues: u2 (copy), u1 (copy), u5 (ref), u4 (ref), u3 (ref), u6 (copy), u7 (copy)
    local v42 = {};

    for i in pairs(u2) do
        table.insert(v42, i);
    end;

    for _, v in ipairs(v42) do
        u1._invalidate(v);
    end;

    u5 = u5 + 1;
    u1._frameCount = 0;
    u1._burstDropped = 0;
    u1._burstReportPending = false;
    u4 = 0;
    u3 = false;
    table.clear(u6);
    table.clear(u7);
end;

function u1._reportBurst() -- Line: 269
    -- upvalues: u1 (copy), u5 (ref), Log (copy)
    local v43 = u1;
    v43._burstDropped = v43._burstDropped + 1;

    if not u1._burstReportPending then
        u1._burstReportPending = true;
        local u44 = u5;
        task.delay(1, function() -- Line: 274
            -- upvalues: u44 (copy), u5 (ref), u1 (ref), Log (ref)
            if u44 ~= u5 then
                return;
            end;

            if u1._burstDropped > 0 then
                Log.warn(("[Part-Icles Events] dropped %d event fires this second."):format(u1._burstDropped));
            end;

            u1._burstDropped = 0;
            u1._burstReportPending = false;
        end);
    end;
end;

function u1.reserveFrameFire() -- Line: 285
    -- upvalues: u1 (copy)
    if u1._frameCount >= 256 then
        u1._reportBurst();

        return false;
    end;

    local v45 = u1;
    v45._frameCount = v45._frameCount + 1;

    return true;
end;

function u1.tickFrame() -- Line: 295
    -- upvalues: u1 (copy)
    u1._frameCount = 0;
end;

function u1.dropDepth(u46) -- Line: 299
    -- upvalues: u4 (ref), u3 (ref), u5 (ref), Log (copy)
    u4 = u4 + 1;

    if not u3 then
        u3 = true;
        local u47 = u5;
        task.delay(1, function() -- Line: 304
            -- upvalues: u47 (copy), u5 (ref), u4 (ref), Log (ref), u46 (copy), u3 (ref)
            if u47 ~= u5 then
                return;
            end;

            if u4 > 0 then
                Log.warn(("[Part-Icles Events] dropped %d event fire(s) this second (chain depth limit reached%s)."):format(u4, u46 and " on " .. u46 or ""));
            end;

            u4 = 0;
            u3 = false;
        end);
    end;
end;

function u1.reportScriptError(p48, p49) -- Line: 316
    -- upvalues: Log (copy)
    local v50 = p48 and p48:GetFullName() or "<destroyed>";
    Log.warn(("[Part-Icles Events] %s\n  %s"):format(v50, (tostring(p49))));
end;

function u1.getWorldCF(p51) -- Line: 322
    -- upvalues: u1 (copy)
    if p51.Type == "Distortion" then
        if p51._lastOriginPos then
            return CFrame.new(p51._lastOriginPos);
        end;

        return u1.getSourceWorldCF(p51._sourceItem);
    end;

    if p51.Type == "CameraShake" then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        return workspace_CurrentCamera and workspace_CurrentCamera.CFrame or nil;
    end;

    local VisualPart = p51.VisualPart;

    if not (VisualPart and VisualPart.Parent) then
        return nil;
    end;

    if VisualPart:IsA("BasePart") then
        return VisualPart.CFrame;
    end;

    if VisualPart:IsA("Attachment") then
        return VisualPart.WorldCFrame;
    end;

    if VisualPart:IsA("Model") then
        return VisualPart:GetPivot();
    end;

    if VisualPart:IsA("Light") or VisualPart:IsA("Sound") then
        local Parent = VisualPart.Parent;

        if Parent and Parent:IsA("BasePart") then
            return Parent.CFrame;
        end;

        if Parent and Parent:IsA("Attachment") then
            return Parent.WorldCFrame;
        end;

        return nil;
    end;

    if not VisualPart:IsA("Beam") then
        return nil;
    end;

    local Attachment0 = VisualPart.Attachment0;

    if not Attachment0 then
        return nil;
    end;

    local Attachment1 = VisualPart.Attachment1;

    if Attachment1 then
        return CFrame.new((Attachment0.WorldPosition + Attachment1.WorldPosition) * 0.5);
    end;

    return CFrame.new(Attachment0.WorldPosition);
end;

function u1.getWorldPosition(p52) -- Line: 356
    -- upvalues: u1 (copy)
    local WorldCF = u1.getWorldCF(p52);

    return WorldCF and WorldCF.Position or nil;
end;

function u1.getSourceWorldCF(p53) -- Line: 361
    if not (p53 and p53.Parent) then
        return nil;
    end;

    if p53:IsA("BasePart") then
        return p53.CFrame;
    end;

    if p53:IsA("Attachment") then
        return p53.WorldCFrame;
    end;

    if p53:IsA("Model") then
        return p53:GetPivot();
    end;

    if p53:IsA("Beam") then
        local Attachment0 = p53.Attachment0;

        if not Attachment0 then
            return nil;
        end;

        local Attachment1 = p53.Attachment1;

        if Attachment1 then
            return CFrame.new((Attachment0.WorldPosition + Attachment1.WorldPosition) * 0.5);
        end;

        return CFrame.new(Attachment0.WorldPosition);
    end;

    if not (p53:IsA("Light") or p53:IsA("Sound")) then
        return nil;
    end;

    local Parent = p53.Parent;

    if Parent and Parent:IsA("BasePart") then
        return Parent.CFrame;
    end;

    if Parent and Parent:IsA("Attachment") then
        return Parent.WorldCFrame;
    end;

    return nil;
end;

function u1.makeHitParams(p54) -- Line: 390
    -- upvalues: HitFilter (copy)
    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
    local v55 = {};

    if p54.VisualPart then
        table.insert(v55, p54.VisualPart);
    end;

    if p54._sourceItem then
        table.insert(v55, p54._sourceItem);
    end;

    if p54._sourceItem then
        local RenderTemplate = p54._sourceItem:FindFirstChild("RenderTemplate");

        if RenderTemplate then
            table.insert(v55, RenderTemplate);
        end;

        local EmitParent = p54._sourceItem:FindFirstChild("EmitParent");

        if EmitParent and (EmitParent:IsA("ObjectValue") and EmitParent.Value) then
            table.insert(v55, EmitParent.Value);
        end;
    end;

    if p54.VisualPart and (p54.VisualPart:IsA("Attachment") and p54.VisualPart.Parent) then
        table.insert(v55, p54.VisualPart.Parent);
    end;

    if p54._sourceItem then
        local u56, v57 = HitFilter.read(p54._sourceItem);

        if u56 ~= "" then
            pcall(function() -- Line: 416
                -- upvalues: RaycastParams_new_ret (copy), u56 (copy)
                RaycastParams_new_ret.CollisionGroup = u56;
            end);
        end;

        for _, v in ipairs(v57) do
            table.insert(v55, v);
        end;
    end;

    RaycastParams_new_ret.FilterDescendantsInstances = v55;
    RaycastParams_new_ret.IgnoreWater = true;

    return RaycastParams_new_ret;
end;

function u1.makePayload(p58, p59, p60, p61) -- Line: 426
    -- upvalues: EventsPayload (copy), u1 (copy)
    return EventsPayload.build(p59, p60, p61, u1.getWorldCF(p59));
end;

function u1.resolveEmitModeCF(p62, p63, p64) -- Line: 439
    -- upvalues: u1 (copy)
    if p62 == "AtPosition" then
        if p63 and p63._eventName == "OnEmit" then
            local WorldCF = u1.getWorldCF(p64);

            if WorldCF then
                return WorldCF;
            end;

            if p64.CurrentPosition then
                return CFrame.new(p64.CurrentPosition);
            end;
        end;

        local v65 = p63.HitPosition or (p63.DeathPosition or p63.EmitPosition);

        if v65 and (p63._eventName == "OnHit" and p63.HitNormal) then
            v65 = v65 + p63.HitNormal * 0.1;
        end;

        return v65 and CFrame.new(v65) or nil;
    end;

    if p62 == "AtSource" then
        return u1.getSourceWorldCF(p64._sourceItem);
    end;

    if p62 ~= "AtCFrame" then
        return nil;
    end;

    local v66 = p63 and p63._eventName == "OnEmit" and u1.getWorldCF(p64);

    if v66 then
        return v66;
    end;

    local v67;

    if p63 then
        v67 = p63.WorldCFrame;
    else
        v67 = p63;
    end;

    if v67 and (p63._eventName == "OnHit" and p63.HitNormal) then
        v67 = v67 + p63.HitNormal * 0.1;
    end;

    return v67 or nil;
end;

function u1.fire(u68, u69, p70, p71, p72) -- Line: 470
    -- upvalues: u1 (copy), EventsPayload (copy), Log (copy)
    local u73 = p71 or u1.newChainCtx();
    local u74 = u69.Events and u69.Events[p70];

    if not (u74 and u74.Enabled) then
        return;
    end;

    local v75 = tonumber(u74.ChainDepthLimit) or 4;
    local math_floor_ret = math.floor(v75);
    local math_clamp_ret = math.clamp(math_floor_ret, 1, 32);

    if math_clamp_ret <= u73.Depth then
        u1.dropDepth(p70);

        return;
    end;

    if not (u74.EmitTarget or u74.Module) then
        return;
    end;

    local u76 = p72 or u1.makePayload(u68, u69, p70, nil);
    u76._eventName = u76._eventName or p70;

    if not u1.reserveFrameFire() then
        return;
    end;

    u76.Source = u76.Source or u69._sourceItem;
    u76.Particle = u76.Particle or u69.VisualPart;
    u76.RenderTemplate = u76.RenderTemplate or u76.Particle;

    if u74.Module then
        function u76.Emit(p77, p78) -- Line: 501
            -- upvalues: u1 (ref), u68 (copy), u74 (copy), u76 (ref), u69 (copy), u73 (ref), math_clamp_ret (copy)
            u1.emitTargetInstance(u68, p77, p78 or u74.EmitMode, u76, u69, u73, math_clamp_ret);
        end;

        function u76.Kill() -- Line: 504
            -- upvalues: u68 (copy), u69 (copy)
            if u68._killParticle then
                u68:_killParticle(u69, {
                    fireOnDeath = false
                });
            end;
        end;

        EventsPayload.attachSkipSetters(u76, u69);

        function u76.SetColor(p79) -- Line: 511
            -- upvalues: EventsPayload (ref), u69 (copy)
            EventsPayload.applyColor(u69, p79);
        end;

        function u76.SetTransparency(p80) -- Line: 512
            -- upvalues: EventsPayload (ref), u69 (copy)
            EventsPayload.applyTransparency(u69, p80);
        end;

        function u76.Teleport(p81) -- Line: 513
            -- upvalues: EventsPayload (ref), u69 (copy)
            EventsPayload.applyTeleport(u69, p81);
        end;

        EventsPayload.attachAdvancedSetters(u76, u69);

        function u76.SetSpeedMultiplier(p82) -- Line: 515
            -- upvalues: u69 (copy)
            if type(p82) == "number" then
                u69.SpeedMultiplier = p82;
            end;
        end;

        function u76.SetLifetime(p83) -- Line: 520
            -- upvalues: u69 (copy)
            if type(p83) == "number" then
                u69.LifeTime = math.max(0.001, p83);
            end;
        end;
    end;

    local v84 = #u68.ActiveEmits + (u68._lingerVisualCount or 0) >= (u68.MAX_ACTIVE_PARTICLES or 1000);

    if v84 and (u74.EmitTarget and not u1._capSkipWarned) then
        u1._capSkipWarned = true;
        Log.warn("[Part-Icles Events] active-particle cap reached; event EmitTargets are being skipped");
    end;

    if u74.EmitTarget and not v84 then
        u1.emitTargetInstance(u68, u74.EmitTarget, u74.EmitMode, u76, u69, u73, math_clamp_ret);
    end;

    local u85 = u74.Module and u1.compile(u74.Module);

    if u85 then
        task.spawn(function() -- Line: 539
            -- upvalues: u85 (copy), u76 (ref), u1 (ref), u74 (copy)
            local v86, v87 = xpcall(u85, debug.traceback, u76);

            if not v86 then
                u1.reportScriptError(u74.Module, v87);
            end;
        end);
    end;
end;

require(script.EmitTarget)(u1);
require(script.Hit)(u1);

return u1;