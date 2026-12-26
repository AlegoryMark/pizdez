-- ModuleScript: VoidEmitter
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local v1 = script:FindFirstChild("Playback") and script or script.Parent;
local Playback = require(v1.Playback);
local Targets = require(v1.Targets);
local SharedNamespace = require(v1.SharedNamespace);
local RuntimeUtilities = require(v1.RuntimeUtilities);
local EnabledEffects = require(v1.EnabledEffects);
local TimeScale = require(v1.Runtime.TimeScale);
local Templates = require(v1.Runtime.Templates);
local u2 = {
    version = "0.51.0",
    __VFXGod = true,
    Dependencies = { "Playback", "Targets", "EffectRegistry", "NativePlayback", "EffectAnimator", "EffectMath", "CameraMotion", "ParticleRuntime", "Runtime", "SharedNamespace", "EffectPath", "EffectBezier", "EffectLightning", "EffectCrater", "EffectFlipbook", "EffectCharge", "EffectMeshTrail", "EffectScatter", "EffectHide", "EffectColorTint", "EffectScreen", "EffectAfterImage", "EffectOutlineRim", "RuntimeUtilities", "NativeData", "CurveMath", "Transforms", "UtilityOps", "EnabledEffects" }
};
table.insert(u2.Dependencies, "EffectBurst");
table.insert(u2.Dependencies, "EffectRocks");

local function resolve(...) -- Line: 21
    -- upvalues: resolve (copy), Targets (copy)
    if type((...)) == "number" then
        return resolve(select(2, ...));
    end;

    local v3 = select("#", ...) > 0;
    assert(v3, "Pass an effect or group");

    return Targets.Resolve(Targets.Arguments(...));
end;

local function prepare(...) -- Line: 28
    -- upvalues: Templates (copy)
    for i = 1, select("#", ...) do
        local v4 = select(i, ...);
        local v5;

        if typeof(v4) == "Instance" then
            Templates.Around(v4);
            v5 = i;
        elseif type(v4) == "table" then
            v5 = i;

            for _, v in v4 do
                if typeof(v) == "Instance" then
                    Templates.Around(v);
                end;
            end;
        else
            v5 = i;
        end;
    end;
end;

function u2.new(p6) -- Line: 42
    -- upvalues: RunService (copy), Playback (copy), Templates (copy), u2 (copy), prepare (copy), resolve (copy), EnabledEffects (copy)
    local v7 = not RunService:IsRunning() or RunService:IsClient();
    assert(v7, "Use a LocalScript");
    local v8 = {};

    if type(p6) == "table" then
        for i, v in p6 do
            v8[i] = v;
        end;
    end;

    if v8.maxHandles == nil then
        v8.maxHandles = (1 / 0);
    end;

    local u9 = Playback.new(v8);
    Templates.Watch();
    local u10 = {
        destroyed = false,
        Playback = u9,
        version = u2.version
    };

    local function check() -- Line: 51
        -- upvalues: u10 (copy)
        assert(not u10.destroyed, "Session closed");
    end;

    function u10.Emit(p11, ...) -- Line: 55
        -- upvalues: u10 (copy), prepare (ref), u9 (copy), resolve (ref)
        assert(not u10.destroyed, "Session closed");
        prepare(...);

        return u9:Emit(resolve(...), false);
    end;

    function u10.Enable(p12, ...) -- Line: 61
        -- upvalues: u10 (copy), prepare (ref), EnabledEffects (ref), resolve (ref), u9 (copy)
        assert(not u10.destroyed, "Session closed");
        prepare(...);
        local v13, v14 = EnabledEffects.Split(resolve(...));
        EnabledEffects.Apply(v14, true);

        return EnabledEffects.Handle(v14, v13.Count > 0 and u9:Emit(v13, true) or nil);
    end;

    function u10.Disable(p15, ...) -- Line: 69
        -- upvalues: u10 (copy), resolve (ref), EnabledEffects (ref), u9 (copy)
        assert(not u10.destroyed, "Session closed");
        local v16 = resolve(...);
        local _, v17 = EnabledEffects.Split(v16);
        EnabledEffects.Apply(v17, false);
        u9:Disable(v16);
    end;

    function u10.IsEnabled(p18, ...) -- Line: 77
        -- upvalues: u10 (copy), u9 (copy), resolve (ref)
        assert(not u10.destroyed, "Session closed");

        return u9:IsEnabled(resolve(...));
    end;

    function u10.Stop(p19) -- Line: 82
        -- upvalues: u10 (copy), u9 (copy)
        assert(not u10.destroyed, "Session closed");
        u9:Stop();
    end;

    function u10.Stats(p20) -- Line: 87
        -- upvalues: u10 (copy), u9 (copy)
        assert(not u10.destroyed, "Session closed");

        return u9:Stats();
    end;

    function u10.Destroy(p21) -- Line: 92
        -- upvalues: u9 (copy)
        if p21.destroyed then
            return;
        end;

        p21.destroyed = true;
        u9:Destroy();
    end;

    return u10;
end;

local u22 = nil;
local u23 = nil;
local u24 = nil;

local function current() -- Line: 104
    -- upvalues: u22 (ref), u2 (copy)
    if not u22 then
        u22 = u2.new();
    end;

    return u22;
end;

function u2.init(p25) -- Line: 109
    -- upvalues: u22 (ref), u2 (copy), SharedNamespace (copy), u23 (ref), RunService (copy), EnabledEffects (copy), u24 (ref)
    if not u22 then
        u22 = u2.new(p25);
    end;

    local v26 = {
        vfxgod = u2,
        [SharedNamespace.Name(script:GetAttribute(SharedNamespace.Attribute))] = u2
    };
    u23 = SharedNamespace.Bind(u2, v26);

    if RunService:IsRunning() then
        script:AddTag(EnabledEffects.LiveTag);
    end;

    if not u24 and (RunService:IsRunning() and RunService:IsClient()) then
        local success, result = pcall(EnabledEffects.new, {
            tagsOnly = true
        });

        if success then
            u24 = result;
        else
            warn("VoidEmitter: ConstantVFX effects are off: " .. tostring(result));
        end;
    end;

    return u2;
end;

function u2.emit(...) -- Line: 124
    -- upvalues: u22 (ref), u2 (copy)
    if not u22 then
        u22 = u2.new();
    end;

    return u22:Emit(...);
end;

function u2.emitWithDepth(p27, ...) -- Line: 125
    -- upvalues: u2 (copy)
    return u2.emit(...);
end;

function u2.enable(...) -- Line: 126
    -- upvalues: u22 (ref), u2 (copy)
    if not u22 then
        u22 = u2.new();
    end;

    return u22:Enable(...);
end;

function u2.disable(...) -- Line: 127
    -- upvalues: u22 (ref), u2 (copy)
    if not u22 then
        u22 = u2.new();
    end;

    return u22:Disable(...);
end;

function u2.isEnabled(...) -- Line: 128
    -- upvalues: u22 (ref), u2 (copy)
    if not u22 then
        u22 = u2.new();
    end;

    return u22:IsEnabled(...);
end;

function u2.stop() -- Line: 130
    -- upvalues: u22 (ref)
    if u22 then
        u22:Stop();
    end;
end;

function u2.destroy() -- Line: 134
    -- upvalues: u23 (ref), u22 (ref), u24 (ref), EnabledEffects (copy), TimeScale (copy)
    if u23 then
        u23.Release();
        u23 = nil;
    end;

    if u22 then
        u22:Destroy();
        u22 = nil;
    end;

    if u24 then
        u24:Destroy();
        u24 = nil;
    end;

    script:RemoveTag(EnabledEffects.LiveTag);
    TimeScale.Reset();
end;

u2.clear = u2.stop;
u2.deinit = u2.destroy;

for i, v in RuntimeUtilities do
    u2[i] = v;
end;

return u2;