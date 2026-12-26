-- ModuleScript: VoidEmitter
-- Path: ReplicatedStorage/Resources/VoidEmitter

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local v1 = script:FindFirstChild("Playback") and script or script.Parent;
local Playback = require(v1.Playback);
local Targets = require(v1.Targets);
local SharedNamespace = require(v1.SharedNamespace);
local RuntimeUtilities = require(v1.RuntimeUtilities);
local EnabledEffects = require(v1.EnabledEffects);
local u2 = {
    version = "0.43.0",
    __VFXGod = true,
    Dependencies = { "Playback", "Targets", "EffectRegistry", "NativePlayback", "EffectAnimator", "EffectMath", "CameraMotion", "ParticleRuntime", "Runtime", "SharedNamespace", "EffectPath", "EffectBezier", "EffectLightning", "EffectCrater", "EffectFlipbook", "EffectCharge", "EffectMeshTrail", "EffectScatter", "EffectHide", "EffectAfterImage", "EffectOutlineRim", "RuntimeUtilities", "NativeData", "CurveMath", "Transforms", "UtilityOps", "EnabledEffects" }
};

local function resolve(...) -- Line: 16
    -- upvalues: resolve (copy), Targets (copy)
    if type((...)) == "number" then
        return resolve(select(2, ...));
    end;

    local v3 = select("#", ...) > 0;
    assert(v3, "Pass an effect or group");

    return Targets.Resolve(Targets.Arguments(...));
end;

function u2.new(p4) -- Line: 24
    -- upvalues: RunService (copy), Playback (copy), u2 (copy), resolve (copy), EnabledEffects (copy)
    local v5 = not RunService:IsRunning() or RunService:IsClient();
    assert(v5, "Use a LocalScript");
    local v6 = {};

    if type(p4) == "table" then
        for i, v in p4 do
            v6[i] = v;
        end;
    end;

    if v6.maxHandles == nil then
        v6.maxHandles = (1 / 0);
    end;

    local u7 = Playback.new(v6);
    local u8 = {
        destroyed = false,
        Playback = u7,
        version = u2.version
    };

    local function check() -- Line: 33
        -- upvalues: u8 (copy)
        assert(not u8.destroyed, "Session closed");
    end;

    function u8.Emit(p9, ...) -- Line: 37
        -- upvalues: u8 (copy), u7 (copy), resolve (ref)
        assert(not u8.destroyed, "Session closed");

        return u7:Emit(resolve(...), false);
    end;

    function u8.Enable(p10, ...) -- Line: 43
        -- upvalues: u8 (copy), EnabledEffects (ref), resolve (ref), u7 (copy)
        assert(not u8.destroyed, "Session closed");
        local v11, v12 = EnabledEffects.Split(resolve(...));
        EnabledEffects.Apply(v12, true);

        return EnabledEffects.Handle(v12, v11.Count > 0 and u7:Emit(v11, true) or nil);
    end;

    function u8.Disable(p13, ...) -- Line: 50
        -- upvalues: u8 (copy), resolve (ref), EnabledEffects (ref), u7 (copy)
        assert(not u8.destroyed, "Session closed");
        local v14 = resolve(...);
        local _, v15 = EnabledEffects.Split(v14);
        EnabledEffects.Apply(v15, false);
        u7:Disable(v14);
    end;

    function u8.IsEnabled(p16, ...) -- Line: 58
        -- upvalues: u8 (copy), u7 (copy), resolve (ref)
        assert(not u8.destroyed, "Session closed");

        return u7:IsEnabled(resolve(...));
    end;

    function u8.Stop(p17) -- Line: 63
        -- upvalues: u8 (copy), u7 (copy)
        assert(not u8.destroyed, "Session closed");
        u7:Stop();
    end;

    function u8.Stats(p18) -- Line: 68
        -- upvalues: u8 (copy), u7 (copy)
        assert(not u8.destroyed, "Session closed");

        return u7:Stats();
    end;

    function u8.Destroy(p19) -- Line: 73
        -- upvalues: u7 (copy)
        if p19.destroyed then
            return;
        end;

        p19.destroyed = true;
        u7:Destroy();
    end;

    return u8;
end;

local u20 = nil;
local u21 = nil;
local u22 = nil;

local function current() -- Line: 85
    -- upvalues: u20 (ref), u2 (copy)
    if not u20 then
        u20 = u2.new();
    end;

    return u20;
end;

function u2.init(p23) -- Line: 90
    -- upvalues: u20 (ref), u2 (copy), u21 (ref), SharedNamespace (copy), u22 (ref), RunService (copy), EnabledEffects (copy)
    if not u20 then
        u20 = u2.new(p23);
    end;

    u21 = SharedNamespace.Bind(u2, {
        vfx = u2,
        vfxgod = u2
    });

    if not u22 and (RunService:IsRunning() and RunService:IsClient()) then
        local success, result = pcall(EnabledEffects.new, {
            tagsOnly = true
        });

        if success then
            u22 = result;
        else
            warn("VoidEmitter: ConstantVFX effects are off: " .. tostring(result));
        end;
    end;

    return u2;
end;

function u2.emit(...) -- Line: 101
    -- upvalues: u20 (ref), u2 (copy)
    if not u20 then
        u20 = u2.new();
    end;

    return u20:Emit(...);
end;

function u2.emitWithDepth(p24, ...) -- Line: 103
    -- upvalues: u2 (copy)
    return u2.emit(...);
end;

function u2.enable(...) -- Line: 104
    -- upvalues: u20 (ref), u2 (copy)
    if not u20 then
        u20 = u2.new();
    end;

    return u20:Enable(...);
end;

function u2.disable(...) -- Line: 105
    -- upvalues: u20 (ref), u2 (copy)
    if not u20 then
        u20 = u2.new();
    end;

    return u20:Disable(...);
end;

function u2.isEnabled(...) -- Line: 106
    -- upvalues: u20 (ref), u2 (copy)
    if not u20 then
        u20 = u2.new();
    end;

    return u20:IsEnabled(...);
end;

function u2.stop() -- Line: 108
    -- upvalues: u20 (ref)
    if u20 then
        u20:Stop();
    end;
end;

function u2.destroy() -- Line: 112
    -- upvalues: u21 (ref), u20 (ref), u22 (ref)
    if u21 then
        u21.Release();
        u21 = nil;
    end;

    if u20 then
        u20:Destroy();
        u20 = nil;
    end;

    if u22 then
        u22:Destroy();
        u22 = nil;
    end;
end;

u2.clear = u2.stop;
u2.deinit = u2.destroy;

for i, v in RuntimeUtilities do
    u2[i] = v;
end;

return u2;