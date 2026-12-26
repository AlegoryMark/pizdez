-- ModuleScript: NativePlayback
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/NativePlayback

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local EffectRegistry = require(script.Parent.EffectRegistry);
local EffectAnimator = require(script.Parent.EffectAnimator);
local EffectCrater = require(script.Parent.EffectCrater);
local EffectFlipbook = require(script.Parent.EffectFlipbook);
local EffectCharge = require(script.Parent.EffectCharge);
local EffectScatter = require(script.Parent.EffectScatter);
local EffectMath = require(script.Parent.EffectMath);
local Attributes = require(script.Parent.Runtime.Attributes);
local Rest = require(script.Parent.Runtime.Rest);
local Ground = require(script.Parent.Runtime.Ground);
local Get = Attributes.Get;
local LiveSource = require(script.Parent.Runtime.LiveSource);
local Driven = require(script.Parent.Runtime.Driven);
local TimeScale = require(script.Parent.Runtime.TimeScale);

local function number(p1, p2, p3) -- Line: 25
    -- upvalues: EffectMath (copy)
    return math.max(0, EffectMath.Number(p1, p2, p3));
end;

local function sampled(p4, p5, p6, p7) -- Line: 28
    -- upvalues: EffectMath (copy), Get (copy)
    local Finite = EffectMath.Finite;
    local v8 = EffectMath.Sample(Get(p4, p5), 0, p6, p7);

    return math.max(0, Finite(v8, p6));
end;

local function integer(p9, p10, p11, p12) -- Line: 31
    -- upvalues: EffectMath (copy)
    local math_max_ret = math.max(0, EffectMath.Number(p9, p10, p11));
    local math_floor_ret = math.floor(math_max_ret);

    return math.clamp(math_floor_ret, 0, p12 or 100);
end;

local function frame(p13) -- Line: 68
    if p13 and p13:IsA("BasePart") then
        return p13.CFrame;
    end;

    if p13 and p13:IsA("Model") then
        return p13:GetPivot();
    end;

    return nil;
end;

local function own(p14) -- Line: 87
    -- upvalues: Get (copy)
    return Get(p14, "EffectDuration") ~= nil;
end;

local function upfront(p15) -- Line: 90
    -- upvalues: Get (copy)
    local v16;

    if p15.kind == "Randomizer" then
        local v17 = Get(p15.source, "EffectDuration") ~= nil;
        v16 = not v17;
    else
        v16 = false;
    end;

    return v16;
end;

local function lockable(p18) -- Line: 93
    -- upvalues: Get (copy)
    if p18.forgeScreen then
        return true;
    end;

    local v19;

    if p18.kind == "Tween" then
        v19 = not p18.source:HasTag("AttributeTweener");

        if v19 then
            local v20 = Get(p18.source, "EffectDuration") ~= nil;
            v19 = not v20;
        end;
    else
        v19 = false;
    end;

    return v19;
end;

local u21 = {
    Charge = EffectCharge.Defaults,
    Scatter = EffectScatter.Defaults
};
local u22 = {
    Mesh = true,
    Path = true,
    Lightning = true,
    Shockwave = true,
    CameraShake = true,
    Charge = true,
    MeshTrail = true,
    Scatter = true
};

local function clean(p23) -- Line: 56
    for _, descendant in p23:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Locked = true;
        end;
    end;

    if p23:IsA("BasePart") then
        p23.Locked = true;
    end;
end;

local u24 = {
    Mesh = true,
    Path = true,
    Lightning = true,
    Charge = true,
    Scatter = true
};

local function completion() -- Line: 34
    return {
        done = false,
        status = "Started",
        callbacks = {},

        finally = function(p25, p26) -- Line: 36, Name: finally
            if p25.done then
                task.defer(p26, p25.status);

                return p25;
            end;

            table.insert(p25.callbacks, p26);

            return p25;
        end,

        finish = function(p27, p28) -- Line: 44, Name: finish
            if p27.done then
                return;
            end;

            p27.done = true;
            p27.status = p28 or "Completed";

            for _, v in p27.callbacks do
                task.defer(v, p27.status);
            end;

            table.clear(p27.callbacks);
        end
    };
end;

local function made(p29) -- Line: 77
    -- upvalues: Get (copy)
    while p29 and p29 ~= game do
        if Get(p29, "VFXGodCreator") ~= nil then
            return true;
        end;

        p29 = p29.Parent;
    end;

    return false;
end;

local u30 = {
    PositionAttach = true,
    CFrameAttach = true
};
local v31 = {};

for i in EffectRegistry.Bursts do
    u22[i] = true;
end;

local u32 = {
    Tween = true,
    CameraShake = true,
    Mesh = true,
    Path = true,
    Lightning = true,
    Native = true
};
local u33 = {
    Consume = function() -- Line: 109, Name: Consume
        return false;
    end,

    ConsumeMoved = function() -- Line: 112, Name: ConsumeMoved
        return false;
    end,

    ConsumeDriven = function() -- Line: 115, Name: ConsumeDriven
        return false;
    end,

    Edited = function() -- Line: 118, Name: Edited
        return nil;
    end,

    Destroy = function() -- Line: 121, Name: Destroy
    end
};
local u34 = setmetatable({}, {
    __mode = "k"
});

local function burstsInPlace(p35) -- Line: 124
    -- upvalues: Ground (copy)
    local source = p35.source;

    if p35.kind ~= "Native" or (p35.continuous or not source:IsA("ParticleEmitter")) then
        return false;
    end;

    if source:IsDescendantOf(workspace) then
        return not Ground.On(source);
    end;

    return false;
end;

local function placeScale(p36, p37) -- Line: 134
    -- upvalues: u34 (copy), EffectMath (copy)
    local source = p36.source;
    local v38 = u34[source];
    local v39 = EffectMath.Finite(EffectMath.Animated(source, "TimeScale", p36.age, EffectMath.TimeScaleLength(source), 1, p36.seed, EffectMath.OUT_CUBIC, 1), 1);
    local v40;

    if v38 then
        v40 = v38.base;
    else
        v40 = source.TimeScale;
    end;

    return math.clamp(v40 * v39 * p37, 0, 1);
end;

local function settleInPlace(p41) -- Line: 140
    -- upvalues: u34 (copy)
    local source = p41.source;
    local v42 = u34[source];

    if not v42 or v42.record ~= p41 then
        return;
    end;

    if p41.lit then
        source.Enabled = false;
    end;

    if p41.timed and p41.finished then
        return;
    end;

    u34[source] = nil;

    if p41.timed then
        source.TimeScale = v42.base;
    end;
end;

local function borrows(p43) -- Line: 157
    -- upvalues: EffectMath (copy), Get (copy)
    local source = p43.source;
    local parentRecord = p43.parentRecord;

    if p43.kind ~= "Native" or not (source:IsA("Beam") and (parentRecord and parentRecord.visual)) then
        return false;
    end;

    if not source:IsDescendantOf(parentRecord.visual) then
        return false;
    end;

    local v44 = EffectMath.Sample(Get(source, "Length_Scale_Start"), 0, 1, p43.seed);
    local v45 = EffectMath.Sample(Get(source, "Length_Scale_End"), 1, 1, p43.seedEnd);
    local v46;

    if v44 == 1 then
        v46 = v45 == 1;
    else
        v46 = false;
    end;

    return v46;
end;

function v31.new(p47) -- Line: 171
    -- upvalues: EffectAnimator (copy), TimeScale (copy), u34 (copy), Driven (copy), completion (copy), Get (copy), CollectionService (copy), EffectMath (copy), LiveSource (copy), placeScale (copy), clean (copy), Ground (copy), borrows (copy), u33 (copy), EffectCrater (copy), EffectRegistry (copy), u21 (copy), u24 (copy), made (copy), Attributes (copy), RunService (copy), EffectFlipbook (copy), u32 (copy), u30 (copy), u22 (copy), Rest (copy)
    local u48 = p47 or {};
    local u49 = {};
    local u50 = {};
    local u51 = {};
    local u52 = nil;
    local u53 = u48.seed and Random.new(u48.seed) or Random.new();
    local u54 = false;
    local u55 = setmetatable({}, {
        __mode = "k"
    });
    local u56 = 600;
    local u57 = false;
    local u58 = 0;
    local u59 = {};
    local u60 = nil;
    local u61 = {};
    local u62 = nil;
    local u63 = nil;

    local function clock() -- Line: 181
        -- upvalues: u48 (ref)
        return u48.clock and u48.clock() or os.clock();
    end;

    local function remove(p64) -- Line: 184
        -- upvalues: EffectAnimator (ref), TimeScale (ref), u49 (copy), u34 (ref), u55 (copy), Driven (ref)
        if p64.dead then
            return;
        end;

        EffectAnimator.Remove(p64);
        p64.dead = true;

        if p64.direct and TimeScale.Held(p64.source) then
            local v65 = false;

            for _, v in u49 do
                if v ~= p64 and (v.direct and (not v.dead and v.source == p64.source)) then
                    v65 = true;
                    break;
                end;
            end;

            if not v65 then
                TimeScale.Release(p64.source);
            end;
        end;

        if p64.direct and (not p64.finished and p64.source.Parent) then
            p64.source:Clear();
        end;

        if p64.direct then
            local source = p64.source;
            local v66 = u34[source];

            if v66 and v66.record == p64 then
                if p64.lit then
                    source.Enabled = false;
                end;

                if not (p64.timed and p64.finished) then
                    u34[source] = nil;

                    if p64.timed then
                        source.TimeScale = v66.base;
                    end;
                end;
            end;
        end;

        if p64.borrowed and (p64.visual and p64.visual.Parent) then
            p64.visual.Enabled = false;
        end;

        if p64.locked then
            p64.locked = nil;
            local v67 = (u55[p64.source] or 1) - 1;
            u55[p64.source] = v67 > 0 and v67 and v67 or nil;
        end;

        if p64.mirrorOf and p64.visual then
            Driven.Unmirror(p64.mirrorOf, p64.visual);
        end;

        if p64.watcher then
            p64.watcher:Destroy();
        end;

        if p64.poolWatcher then
            p64.poolWatcher:Destroy();
        end;
    end;

    local function release(p68) -- Line: 226
        -- upvalues: remove (copy)
        if p68.dead or not p68.continuous then
            return;
        end;

        if not p68.spawned then
            remove(p68);

            return;
        end;

        p68.continuous = false;
        p68.stopEmission = true;

        if p68.kind ~= "AfterImage" then
            p68.age = math.min(p68.age, p68.duration or p68.age);
        end;

        if p68.visual then
            if p68.source:IsA("Sound") then
                p68.visual.Looped = false;

                return;
            end;

            if p68.source:IsA("ParticleEmitter") then
                p68.visual.Enabled = false;
            end;
        end;
    end;

    local function report(p69, p70) -- Line: 247
        local env = p69.env;
        local v71 = tostring(p70);
        env.Warnings = env.Warnings or {};

        if not env.Warnings[v71] then
            env.Warnings[v71] = true;
            warn(("VoidEmitter: %s: %s"):format(p69.source:GetFullName(), v71));
        end;
    end;

    local function fail(p72, p73) -- Line: 256
        -- upvalues: report (copy), remove (copy)
        report(p72, p73);
        remove(p72);
    end;

    local function getFolder() -- Line: 260
        -- upvalues: u52 (ref)
        if not u52 then
            u52 = Instance.new("Folder");
            u52.Name = "VoidEmitter_NativePreview";
            u52.Archivable = false;
            u52.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
        end;

        return u52;
    end;

    local function cleanup(p74) -- Line: 269
        for _, v in p74.containers do
            v:Destroy();
        end;

        table.clear(p74.containers);
    end;

    local function environment() -- Line: 275
        -- upvalues: completion (ref), remove (copy), release (copy), u50 (copy)
        local u75 = {
            Finished = completion(),
            records = {},
            schedules = {},
            containers = {}
        };

        function u75.Clear() -- Line: 277
            -- upvalues: u75 (copy), remove (ref)
            for _, v in u75.records do
                remove(v);
            end;

            for _, v in u75.schedules do
                v.dead = true;
            end;

            local v76 = u75;

            for _, v in v76.containers do
                v:Destroy();
            end;

            table.clear(v76.containers);
            u75.Finished:finish("Cancelled");
        end;

        function u75.Release() -- Line: 287
            -- upvalues: u75 (copy), release (ref)
            for _, v in u75.schedules do
                if v.continuous then
                    v.dead = true;
                end;
            end;

            for _, v in u75.records do
                release(v);
            end;
        end;

        u50[u75] = true;

        return u75;
    end;

    local function chooseSound(p77) -- Line: 300
        -- upvalues: Get (ref), CollectionService (ref), EffectMath (ref), u53 (copy)
        local v78 = Get(p77, "SoundPoolTag");

        if Get(p77, "SoundPoolIsSource") == true or (typeof(v78) ~= "string" or v78 == "") then
            return p77;
        end;

        local v79 = 0;
        local v80 = {};

        for _, v in CollectionService:GetTagged(v78) do
            local Parent = v.Parent;
            local v81 = v;
            local v82 = false;

            while Parent and Parent ~= game do
                if not (Parent.Archivable or Parent.Name ~= "VoidEmitter_NativePreview" and Parent.Name ~= "VoidEmitter_Preview") then
                    v82 = true;
                    break;
                end;

                Parent = Parent.Parent;
            end;

            if v81:IsA("Sound") and (v81.Parent and not v82) then
                local math_max_ret = math.max(0, EffectMath.Number(v81, "SoundPoolWeight", 1));
                v79 = v79 + math_max_ret;
                table.insert(v80, {
                    sound = v81,
                    limit = v79,
                    weight = math_max_ret
                });
            end;
        end;

        if #v80 == 0 then
            return p77;
        end;

        if v79 <= 0 then
            return v80[u53:NextInteger(1, #v80)].sound;
        end;

        local v83 = u53:NextNumber() * v79;

        for _, v in v80 do
            if v.weight > 0 and v83 < v.limit then
                return v.sound;
            end;
        end;

        for i = #v80, 1, -1 do
            if v80[i].weight > 0 then
                return v80[i].sound;
            end;

            local _ = i;
        end;

        return p77;
    end;

    local function soundPlan(p84) -- Line: 341
        -- upvalues: Get (ref), chooseSound (copy)
        local v85;

        if Get(p84, "SoundPoolInheritAttributes") == true then
            v85 = chooseSound(p84) or nil;
        else
            v85 = nil;
        end;

        return {
            settings = v85 or p84,
            choice = v85
        };
    end;

    local function duration(p86) -- Line: 346
        -- upvalues: EffectAnimator (ref), EffectMath (ref), Get (ref)
        local source = p86.source;

        if p86.kind ~= "Native" then
            return EffectAnimator.Duration(source, p86.kind, p86.seed);
        end;

        local v87 = p86.settings or source;
        local math_max_ret = math.max(0, EffectMath.Number(v87, "EmitDuration", 0));

        if not source:IsA("ParticleEmitter") then
            math_max_ret = math_max_ret > 0 and math_max_ret and math_max_ret or EffectMath.Sample(Get(v87, "EffectDuration"), 0, EffectMath.Sample(Get(v87, "Duration"), 0, (math.max(0, EffectMath.Number(v87, "EmitLifetime", 1)))), p86.seedDuration or p86.seed);
        end;

        local v88 = EffectMath.Finite(math_max_ret, 1);

        return math.clamp(v88, 0, 600);
    end;

    local u89 = nil;
    local u90 = 0;

    local function nest(p91, p92, p93) -- Line: 366
        -- upvalues: u89 (ref), u62 (ref), report (copy)
        if p91.depth >= 8 then
            p91.env.NestedLimitReached = true;

            return nil;
        end;

        local v94 = u89;
        u89 = p91.deferred;
        local success, result = pcall(u62, p92, p93 == true, p91.env, p91.depth + 1, p91.ownerSource, p91);
        u89 = v94;

        if success then
            return result;
        end;

        report(p91, result);

        return nil;
    end;

    local function spawn(u95) -- Line: 381
        -- upvalues: LiveSource (ref), u89 (ref), u62 (ref), report (copy), u63 (ref), EffectAnimator (ref), u52 (ref), u34 (ref), TimeScale (ref), EffectMath (ref), Get (ref), placeScale (ref), clean (ref), Driven (ref), Ground (ref)
        local source = u95.source;
        u95.watcher = u95.watcher or LiveSource.Shared(source, u95.kind == "Spin");

        if u95.kind ~= "Native" then
            function u95.EmitNested(p96) -- Line: 385
                -- upvalues: u95 (copy), u89 (ref), u62 (ref), report (ref)
                local v97 = u95;

                if v97.depth >= 8 then
                    v97.env.NestedLimitReached = true;

                    return nil;
                end;

                local v98 = u89;
                u89 = v97.deferred;
                local success, result = pcall(u62, p96, false, v97.env, v97.depth + 1, v97.ownerSource, v97);
                u89 = v98;

                if success then
                    return result;
                end;

                report(v97, result);

                return nil;
            end;

            function u95.EmitFinish(p99, p100, p101) -- Line: 388
                -- upvalues: u95 (copy), u63 (ref)
                if u95.finishPlayed then
                    return nil;
                end;

                u95.finishPlayed = true;

                return u63(u95, nil, p99, p100, p101);
            end;

            function u95.PlayFolder(p102, p103, p104, p105) -- Line: 395
                -- upvalues: u63 (ref), u95 (copy)
                return u63(u95, p102, p103, p104, p105);
            end;

            local Create = EffectAnimator.Create;

            if not u52 then
                u52 = Instance.new("Folder");
                u52.Name = "VoidEmitter_NativePreview";
                u52.Archivable = false;
                u52.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
            end;

            Create(u95, u52);
            u95.spawned = true;

            return;
        end;

        if u95.direct then
            local v106 = u34[source];

            if not v106 then
                v106 = {
                    base = TimeScale.Base(source)
                };
                u34[source] = v106;
            end;

            v106.record = u95;
            u95.timed = EffectMath.HasTimeScale(source);
            u95.lit = u95.duration > 0;

            if u95.timed then
                u95.span = EffectMath.Finite(Get(source, "TimeScale_Duration"), EffectMath.TimeScaleLength(source));
                u95.timeScaleSet = placeScale(u95, u95.pace or 1);
                source.TimeScale = u95.timeScaleSet;
            end;

            if u95.lit then
                source.Enabled = true;
            end;

            source:Emit(u95.count);
            u95.spawned = true;

            return;
        end;

        if u95.borrowed then
            u95.visual = source;
            source.Enabled = true;
            local v107 = {};

            for _, child in source:GetChildren() do
                if child.Name ~= "EmitOnFinish" or not child:IsA("Folder") then
                    table.insert(v107, child);
                end;
            end;

            if #v107 > 0 then
                local continuous = u95.continuous;

                if u95.depth >= 8 then
                    u95.env.NestedLimitReached = true;
                else
                    local v108 = u89;
                    u89 = u95.deferred;
                    local success, result = pcall(u62, v107, continuous == true, u95.env, u95.depth + 1, u95.ownerSource, u95);
                    u89 = v108;

                    if not success then
                        report(u95, result);
                    end;
                end;
            end;

            u95.spawned = true;

            return;
        end;

        local Part = Instance.new("Part");
        Part.Name = source.Name;
        Part.Anchored = true;
        Part.Transparency = 1;
        Part.Size = Vector3.new(1, 1, 1);
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Archivable = false;
        Part.Locked = true;
        Part.CFrame = EffectMath.Frame(source.Parent);
        u95.holder = Part;

        if not u52 then
            u52 = Instance.new("Folder");
            u52.Name = "VoidEmitter_NativePreview";
            u52.Archivable = false;
            u52.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
        end;

        Part.Parent = u52;
        local v109;

        if source:IsA("Sound") then
            v109 = u95.soundTemplate or source;
            u95.soundTemplate = v109;
            u95.settings = u95.settings or source;

            if v109 ~= source then
                u95.poolWatcher = LiveSource.Shared(v109);
            end;
        else
            v109 = source;
        end;

        local v110 = v109:Clone();
        assert(v110, "Effect must be Archivable");
        u95.visual = v110;
        clean(v110);
        Driven.Mirror(v109, v110);
        u95.mirrorOf = v109;

        if source:IsA("Sound") then
            for _, v in v110:GetTags() do
                v110:RemoveTag(v);
            end;
        end;

        local v111 = source.Parent and (source.Parent:IsA("BasePart") and source.Parent or source:FindFirstAncestorWhichIsA("BasePart"));
        u95.parentPart = v111;

        if v111 then
            Part.Size = v111.Size;
        end;

        if not source:IsA("Sound") then
            u95.sourceEnabled = source.Enabled;
        end;

        if source:IsA("Beam") or source:IsA("Trail") then
            u95.attachments = {};

            for _, v in { "Attachment0", "Attachment1" } do
                local v112 = source[v];
                assert(v112, "Set both beam/trail attachments");
                local Attachment = Instance.new("Attachment");
                Attachment.Parent = Part;
                Attachment.WorldCFrame = v112.WorldCFrame;
                v110[v] = Attachment;
                u95.attachments[v] = Attachment;
            end;
        end;

        if source:IsA("ParticleEmitter") and source.Parent:IsA("Attachment") then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = source.Parent.Name;
            Attachment.Parent = Part;
            u95.emitterAttachment = Attachment;
        end;

        if source:IsA("ParticleEmitter") then
            v110.Enabled = u95.continuous or u95.duration > 0;
        elseif not source:IsA("Sound") then
            v110.Enabled = true;
        end;

        v110.Parent = u95.emitterAttachment or Part;

        if source:IsA("ParticleEmitter") and Ground.On(source) then
            local State = Ground.State;
            local v113 = {};

            if not u52 then
                u52 = Instance.new("Folder");
                u52.Name = "VoidEmitter_NativePreview";
                u52.Archivable = false;
                u52.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
            end;

            v113[1] = u52;
            u95.ground = State(source, nil, v113);
            Ground.Step(u95.ground, source, v110, 0, false, true);
        end;

        if source:IsA("ParticleEmitter") and not u95.continuous then
            v110:Emit(u95.count);
        end;

        if source:IsA("Sound") then
            local v114 = u95.continuous or v109.Looped and math.max(0, EffectMath.Number(u95.settings or source, "EmitDuration", 0)) > 0;
            v110.Looped = v114;
            v110:Play();
        end;

        if source:IsA("Beam") then
            local EmitOnFinish = v110:FindFirstChild("EmitOnFinish");

            if EmitOnFinish and EmitOnFinish:IsA("Folder") then
                EmitOnFinish:Destroy();
            end;

            local Children = v110:GetChildren();

            if #Children > 0 then
                local continuous = u95.continuous;

                if u95.depth >= 8 then
                    u95.env.NestedLimitReached = true;
                else
                    local v115 = u89;
                    u89 = u95.deferred;
                    local success, result = pcall(u62, Children, continuous == true, u95.env, u95.depth + 1, u95.ownerSource, u95);
                    u89 = v115;

                    if not success then
                        report(u95, result);
                    end;
                end;
            end;
        end;

        u95.holderFollows = not source:IsA("Beam") or #v110:GetChildren() > 0;
        u95.spawned = true;
    end;

    local function rootedOf(p116, p117) -- Line: 525
        if p117 then
            return p117.rooted;
        end;

        return p116:IsDescendantOf(game);
    end;

    local function addRecord(p118, p119, p120, p121, p122, p123, p124, p125, p126) -- Line: 531
        -- upvalues: u49 (copy), u56 (ref), u53 (copy), EffectMath (ref), u58 (ref), u60 (ref), u89 (ref), u90 (ref), Get (ref), duration (copy), Ground (ref), borrows (ref), u33 (ref), u55 (copy), EffectAnimator (ref), EffectCrater (ref)
        local source = p119.source;

        if u56 <= #u49 then
            u56 = u56 * 2;
            warn(("VoidEmitter: %d effects playing at once is heavy (newest from %s)"):format(#u49, source:GetFullName()));
        end;

        local v127 = {
            age = 0,
            elapsed = 0,
            source = source,
            ownerSource = p119.ownerSource or source,
            kind = p119.kind,
            start = p120,
            continuous = p121,
            seed = u53:NextNumber(),
            seedEnd = u53:NextNumber(),
            seedDuration = u53:NextNumber()
        };
        local math_max_ret = math.max(0, EffectMath.Number(source, "EmitCount", 1));
        local math_floor_ret = math.floor(math_max_ret);
        v127.count = math.clamp(math_floor_ret, 0, 10000);
        v127.depth = p122 or 0;
        v127.env = p118;
        v127.parentRecord = p126;
        v127.lag = u58;
        v127.stamp = u60;
        v127.deferred = u89;
        v127.born = u90;

        if p126 then
            p126.offspring = true;
        end;

        local forgeScreen = p119.forgeScreen;
        local finishInline = p119.finishInline;
        local v128 = source.Parent == nil;
        v127.root = p119.root;
        v127.forgeScreen = forgeScreen;
        v127.finishInline = finishInline;
        v127.parentless = v128;
        local v129;

        if p126 then
            v129 = p126.rooted;
        else
            v129 = source:IsDescendantOf(game);
        end;

        v127.rooted = v129;
        v127.soundTemplate = p123;
        v127.settings = p124;

        if p119.kind == "Native" and source:IsA("Trail") then
            local v130;

            if Get(source, "EmitDuration") == nil and (Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil) then
                v130 = Get(source, "EmitLifetime") == nil;
            else
                v130 = false;
            end;

            v127.untimed = v130;
        end;

        if p125 then
            table.insert(p125, v127);
            v127.group = p125;
            v127.groupIndex = #p125;
        end;

        v127.duration = duration(v127);
        local source2 = v127.source;
        local v131;

        if v127.kind == "Native" and (not v127.continuous and source2:IsA("ParticleEmitter")) and source2:IsDescendantOf(workspace) then
            v131 = not Ground.On(source2);
        else
            v131 = false;
        end;

        v127.direct = v131;
        local v132 = not v127.direct and borrows(v127);
        v127.borrowed = v132;
        local v133;

        if v127.direct or v127.borrowed then
            v133 = u33;
        else
            v133 = nil;
        end;

        v127.watcher = v133;
        table.insert(u49, v127);
        table.insert(p118.records, v127);

        if not p121 then
            local v134;

            if p119.forgeScreen then
                v134 = true;
            elseif p119.kind == "Tween" then
                v134 = not p119.source:HasTag("AttributeTweener");

                if v134 then
                    local v135 = Get(p119.source, "EffectDuration") ~= nil;
                    v134 = not v135;
                end;
            else
                v134 = false;
            end;

            if v134 then
                u55[source] = (u55[source] or 0) + 1;
                v127.locked = true;
            end;
        end;

        if v127.kind == "Spin" then
            EffectAnimator.ReserveSpin(v127);
        end;

        if v127.kind == "Shockwave" and EffectCrater.Prepare then
            EffectCrater.Prepare(v127);
        end;

        return v127;
    end;

    local function scheduleSound(p136, p137, p138, p139, p140, p141, p142) -- Line: 593
        -- upvalues: Get (ref), chooseSound (copy), EffectMath (ref), u53 (copy), addRecord (copy), u60 (ref), u51 (copy)
        local source = p137.source;

        if not p141 then
            local v143;

            if Get(source, "SoundPoolInheritAttributes") == true then
                v143 = chooseSound(source) or nil;
            else
                v143 = nil;
            end;

            p141 = {
                settings = v143 or source,
                choice = v143
            };
        end;

        local settings = p141.settings;
        local math_max_ret = math.max(0, EffectMath.Number(settings, "EmitCount", 1));
        local math_floor_ret = math.floor(math_max_ret);
        local math_clamp_ret = math.clamp(math_floor_ret, 0, 10000);
        local math_max_ret2 = math.max(0, EffectMath.Number(settings, "RepeatCount", 1));
        local math_floor_ret2 = math.floor(math_max_ret2);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 10000);

        if math_clamp_ret == 0 or math_clamp_ret2 == 0 then
            return;
        end;

        local v144 = u53:NextNumber();
        local Finite = EffectMath.Finite;
        local v145 = EffectMath.Sample(Get(settings, "EmitInterval"), 0, 0, v144);
        local math_max_ret3 = math.max(0, Finite(v145, 0));
        local v146 = u53:NextNumber();
        local Finite2 = EffectMath.Finite;
        local v147 = EffectMath.Sample(Get(settings, "RepeatInterval"), 0, 0, v146);
        local math_max_ret4 = math.max(0, Finite2(v147, 0));

        if p139 and (math_clamp_ret == 1 and (math_clamp_ret2 == 1 and (math_max_ret3 == 0 and math_max_ret4 == 0))) then
            addRecord(p136, p137, p138, true, p140, p141.choice or chooseSound(source), settings, nil, p142);

            return;
        end;

        local v148 = p138;
        local v149 = false;

        for i = 1, math_clamp_ret do
            local v150 = p141.choice or chooseSound(source);

            for i2 = 1, math_clamp_ret2 do
                if not addRecord(p136, p137, v148, false, p140, v150, settings, nil, p142) then
                    v149 = true;
                    break;
                end;

                local v151;

                if i2 < math_clamp_ret2 then
                    local v152 = u53:NextNumber();
                    local Finite3 = EffectMath.Finite;
                    local v153 = EffectMath.Sample(Get(settings, "RepeatInterval"), 0, 0, v152);
                    v148 = v148 + math.max(0, Finite3(v153, 0));
                    v151 = i2;
                else
                    v151 = i2;
                end;
            end;

            if v149 then
                break;
            end;

            if i < math_clamp_ret then
                local v154 = u53:NextNumber();
                local Finite3 = EffectMath.Finite;
                local v155 = EffectMath.Sample(Get(settings, "EmitInterval"), 0, 0, v154);
                v148 = v148 + math.max(0, Finite3(v155, 0));
            end;
        end;

        if p139 then
            local v156 = {
                kind = "sound",
                continuous = true,
                source = source
            };
            local v157;

            if p142 then
                v157 = p142.rooted;
            else
                v157 = source:IsDescendantOf(game);
            end;

            v156.rooted = v157;
            v156.entry = p137;
            v156.start = p138;
            v156.next = v148 + math.max(0.01, math_max_ret3, math_max_ret4);
            v156.env = p136;
            v156.depth = p140;
            v156.parentRecord = p142;
            v156.stamp = u60;

            if p142 then
                p142.offspring = true;
            end;

            table.insert(u51, v156);
            table.insert(p136.schedules, v156);
        end;
    end;

    local function copies(p158) -- Line: 647
        -- upvalues: EffectRegistry (ref), u21 (ref), EffectMath (ref), Get (ref)
        local kind = p158.kind;

        if kind == "Native" or (kind == "Shockwave" or kind == "Spin") then
            return 1;
        end;

        if kind == "AfterImage" or (kind == "OutlineRim" or (kind == "Hide" or (kind == "ColorTint" or (kind == "MeshTrail" or EffectRegistry.Bursts[kind])))) then
            return 1;
        end;

        local v159 = u21[kind];

        if v159 then
            local math_max_ret = math.max(0, EffectMath.Number(p158.source, "EmitCount", v159.EmitCount));
            local math_floor_ret = math.floor(math_max_ret);

            return math.clamp(math_floor_ret, 0, 10000);
        end;

        if p158.forgeScreen or (kind == "Tween" or (kind == "Randomizer" or kind == "CameraShake")) and Get(p158.source, "EffectDuration") == nil then
            return 1;
        end;

        local math_max_ret = math.max(0, EffectMath.Number(p158.source, "EmitCount", 1));
        local math_floor_ret = math.floor(math_max_ret);

        return math.clamp(math_floor_ret, 0, 10000);
    end;

    local u160 = setmetatable({}, {
        __mode = "k"
    });

    local function tweenSwitched(p161) -- Line: 665
        -- upvalues: EffectAnimator (ref)
        local v162 = {};

        for _, v in p161 do
            local source = v.source;

            if v.kind == "Tween" and (source.Name == "Enabled" and not source:HasTag("AttributeTweener")) then
                local v163 = EffectAnimator.Target(source);

                if v163 and v163:IsA("Light") then
                    v162[v163] = true;
                end;
            end;
        end;

        return v162;
    end;

    u62 = function(p164, p165, p166, p167, p168, p169) -- Line: 678
        -- upvalues: u54 (ref), u60 (ref), TimeScale (ref), EffectRegistry (ref), tweenSwitched (copy), u55 (copy), u24 (ref), Get (ref), environment (copy), u48 (ref), addRecord (copy), spawn (copy), EffectAnimator (ref), report (copy), remove (copy), made (ref), Attributes (ref), RunService (ref), chooseSound (copy), EffectMath (ref), scheduleSound (copy), copies (copy), u21 (ref), u160 (copy), u51 (copy)
        assert(not u54, "VoidEmitter playback is closed");
        local v170 = u60;
        local v171;

        if p169 then
            v171 = p169.stamp;
        else
            v171 = TimeScale.Stamp();
        end;

        u60 = v171;
        local v172 = EffectRegistry.List(p164);
        local v173 = tweenSwitched(v172);
        local v174 = {};

        for _, v in v172 do
            if v.forgeScreen and u55[v.source] then
                table.insert(v174, v.source);
            end;
        end;

        local v175 = {};

        if p165 then
            for _, v in v172 do
                if u24[v.kind] or v.kind == "Shockwave" then
                    v175[v.source] = true;
                end;
            end;
        end;

        for i = #v172, 1, -1 do
            local v176 = v172[i];
            local source = v176.source;
            local v177 = v173[source];

            if not v177 then
                if v176.kind == "Randomizer" then
                    local v178 = Get(v176.source, "EffectDuration") ~= nil;
                    v177 = not v178;
                else
                    v177 = false;
                end;

                if v177 then
                    if source.Parent == nil then
                        v177 = false;
                    else
                        v177 = v175[source.Parent] == true;
                    end;
                end;
            end;

            local v179;

            if v177 then
                v179 = i;
            else
                v179 = i;

                for _, v in v174 do
                    if source == v or source:IsDescendantOf(v) then
                        v177 = true;
                        break;
                    end;
                end;
            end;

            if v177 then
                table.remove(v172, v179);
            end;
        end;

        for _, v in v172 do
            v.ownerSource = p168 or v.source;
        end;

        local v180 = p166 or environment();
        local v181 = u48.clock and u48.clock() or os.clock();

        for _, v in v172 do
            local v182;

            if v.kind == "Randomizer" then
                local v183 = Get(v.source, "EffectDuration") ~= nil;
                v182 = not v183;
            else
                v182 = false;
            end;

            if v182 then
                local u184 = addRecord(v180, v, v181, false, p167, nil, nil, nil, p169);

                if u184 then
                    local success, result = pcall(function() -- Line: 723
                        -- upvalues: spawn (ref), u184 (copy), EffectAnimator (ref)
                        spawn(u184);
                        EffectAnimator.Update(u184, 0, false, 0);
                        EffectAnimator.FlushMoves();
                    end);

                    if not success then
                        report(u184, result);
                        remove(u184);
                    end;
                end;
            end;
        end;

        for _, v in v172 do
            local source = v.source;
            local kind = v.kind;
            local v185;

            if v.kind == "Randomizer" then
                local v186 = Get(v.source, "EffectDuration") ~= nil;
                v185 = not v186;
            else
                v185 = false;
            end;

            if not (v185 or p165 and kind == "Shockwave") then
                local v187, v188, v189, v190, v191, v192, v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204, v205, v206;
                local v207 = 0;

                while true do
                    if v207 == 0 then
                        v207 = -1;
                        v187 = u24[kind] == true;

                        if v187 and not (p165 or (not Get(source, "Enabled") or made(source))) then
                            Attributes.Set(source, "Enabled", false);
                        end;

                        if p165 or kind ~= "Tween" then
                            v207 = 5;
                            continue;
                        end;

                        local v208;

                        if v.forgeScreen then
                            v208 = true;
                        elseif v.kind == "Tween" then
                            v208 = not v.source:HasTag("AttributeTweener");

                            if v208 then
                                local v209 = Get(v.source, "EffectDuration") ~= nil;
                                v208 = not v209;
                            end;
                        else
                            v208 = false;
                        end;

                        if not (v208 and u55[source]) then
                            v207 = 1;
                            continue;
                        end;

                        v207 = 4;
                        continue;
                    elseif v207 == 1 then
                        v207 = -1;

                        if kind == "Native" then
                            v207 = 3;
                            continue;
                        end;

                        v207 = 2;
                        continue;
                    elseif v207 == 2 then
                        v207 = -1;

                        if source:IsA("Sound") then
                            if Get(source, "SoundPoolInheritAttributes") == true then
                                v188 = chooseSound(source) or nil;
                            else
                                v188 = nil;
                            end;

                            v191 = {
                                settings = v188 or source,
                                choice = v188
                            } or nil;
                        else
                            v191 = nil;
                        end;

                        v195 = u48.clock and u48.clock() or os.clock();

                        if v191 then
                            v203 = v191.settings or source;
                        else
                            v203 = source;
                        end;

                        v204 = v195 + math.max(0, EffectMath.Number(v203, "EmitDelay", 0));

                        if v191 then
                            scheduleSound(v180, v, v204, p165, p167, v191, p169);
                        else
                            v193 = copies(v);
                            v201 = u21[kind];

                            if math.max(0, EffectMath.Number(source, "EmitDuration", 0)) > 0 then
                                v196 = v201 ~= nil and true or (source:HasTag("ConstantVFX") or made(source));
                            else
                                v196 = false;
                            end;

                            if v187 and not (p165 or (v196 or (kind == "Mesh" or math.max(0, EffectMath.Number(source, "EmitDuration", 0)) <= 0))) then
                                if not u160[source] then
                                    u160[source] = true;
                                    warn(("VoidEmitter: %s needs a ConstantVFX tag (or EmitDuration 0)"):format(source:GetFullName()));
                                end;
                            else
                                v199 = not p165 and kind ~= "Scatter" and {} or nil;

                                if v187 and (p165 or v196) then
                                    v202 = {
                                        source = source,
                                        entry = v
                                    };

                                    if p169 then
                                        v192 = p169.rooted;
                                    else
                                        v192 = source:IsDescendantOf(game);
                                    end;

                                    v202.rooted = v192;
                                    v202.start = v204;
                                    v202.continuous = p165;
                                    v202.env = v180;
                                    v202.depth = p167;
                                    v202.parentRecord = p169;
                                    v202.stamp = u60;

                                    if p169 then
                                        p169.offspring = true;
                                    end;

                                    if v201 then
                                        v202.copyStream = v201;
                                        v202.rate = math.max(0, EffectMath.Number(source, "Rate", v201.Rate));

                                        if v202.rate <= 0 then
                                            v202.next = (1 / 0);
                                        elseif p165 then
                                            v202.next = v204;
                                        else
                                            v202.next = v204 + 1 / v202.rate;
                                        end;

                                        if not p165 then
                                            v197 = v;

                                            for v198 = 1, v193 do
                                                addRecord(v180, v197, v204, false, p167, nil, nil, v199, p169).stream = v202;
                                                v205 = v198;
                                            end;
                                        end;
                                    end;

                                    table.insert(u51, v202);
                                    table.insert(v180.schedules, v202);
                                else
                                    v189 = v;

                                    for v200 = 1, v193 do
                                        v194 = addRecord;

                                        if p165 then
                                            v190 = not v187;
                                        else
                                            v190 = p165;
                                        end;

                                        v194(v180, v189, v204, v190, p167, nil, nil, v199, p169);
                                        v206 = v200;
                                    end;
                                end;
                            end;
                        end;

                        v207 = 4;
                        continue;
                    elseif v207 == 3 then
                        v207 = -1;

                        if not (source:IsA("Trail") and source.Enabled) then
                            if not source:IsA("ParticleEmitter") or p165 then
                                v207 = 2;
                                continue;
                            end;

                            if not RunService:IsRunning() or Get(source, "EmitCount") ~= nil then
                                if source.Enabled then
                                    source.Enabled = false;
                                end;

                                if source:IsA("Sound") then
                                    if Get(source, "SoundPoolInheritAttributes") == true then
                                        v188 = chooseSound(source) or nil;
                                    else
                                        v188 = nil;
                                    end;

                                    v191 = {
                                        settings = v188 or source,
                                        choice = v188
                                    } or nil;
                                else
                                    v191 = nil;
                                end;

                                v195 = u48.clock and u48.clock() or os.clock();

                                if v191 then
                                    v203 = v191.settings or source;
                                else
                                    v203 = source;
                                end;

                                v204 = v195 + math.max(0, EffectMath.Number(v203, "EmitDelay", 0));

                                if v191 then
                                    scheduleSound(v180, v, v204, p165, p167, v191, p169);
                                else
                                    v193 = copies(v);
                                    v201 = u21[kind];

                                    if math.max(0, EffectMath.Number(source, "EmitDuration", 0)) > 0 then
                                        v196 = v201 ~= nil and true or (source:HasTag("ConstantVFX") or made(source));
                                    else
                                        v196 = false;
                                    end;

                                    if v187 and not (p165 or (v196 or (kind == "Mesh" or math.max(0, EffectMath.Number(source, "EmitDuration", 0)) <= 0))) then
                                        if not u160[source] then
                                            u160[source] = true;
                                            warn(("VoidEmitter: %s needs a ConstantVFX tag (or EmitDuration 0)"):format(source:GetFullName()));
                                        end;
                                    else
                                        v199 = not p165 and kind ~= "Scatter" and {} or nil;

                                        if v187 and (p165 or v196) then
                                            v202 = {
                                                source = source,
                                                entry = v
                                            };

                                            if p169 then
                                                v192 = p169.rooted;
                                            else
                                                v192 = source:IsDescendantOf(game);
                                            end;

                                            v202.rooted = v192;
                                            v202.start = v204;
                                            v202.continuous = p165;
                                            v202.env = v180;
                                            v202.depth = p167;
                                            v202.parentRecord = p169;
                                            v202.stamp = u60;

                                            if p169 then
                                                p169.offspring = true;
                                            end;

                                            if v201 then
                                                v202.copyStream = v201;
                                                v202.rate = math.max(0, EffectMath.Number(source, "Rate", v201.Rate));

                                                if v202.rate <= 0 then
                                                    v202.next = (1 / 0);
                                                elseif p165 then
                                                    v202.next = v204;
                                                else
                                                    v202.next = v204 + 1 / v202.rate;
                                                end;

                                                if not p165 then
                                                    v197 = v;

                                                    for v198 = 1, v193 do
                                                        addRecord(v180, v197, v204, false, p167, nil, nil, v199, p169).stream = v202;
                                                        v205 = v198;
                                                    end;
                                                end;
                                            end;

                                            table.insert(u51, v202);
                                            table.insert(v180.schedules, v202);
                                        else
                                            v189 = v;

                                            for v200 = 1, v193 do
                                                v194 = addRecord;

                                                if p165 then
                                                    v190 = not v187;
                                                else
                                                    v190 = p165;
                                                end;

                                                v194(v180, v189, v204, v190, p167, nil, nil, v199, p169);
                                                v206 = v200;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        v207 = 4;
                        continue;
                    elseif v207 == 4 then
                        v207 = -1;
                        v207 = 6;
                        continue;
                    elseif v207 == 5 then
                        v207 = -1;

                        if kind ~= "Native" then
                            v207 = 2;
                            continue;
                        end;

                        if not (source:IsA("Trail") and source.Enabled) then
                            if not source:IsA("ParticleEmitter") or p165 then
                                v207 = 2;
                                continue;
                            end;

                            if not RunService:IsRunning() or Get(source, "EmitCount") ~= nil then
                                if source.Enabled then
                                    source.Enabled = false;
                                end;

                                if source:IsA("Sound") then
                                    if Get(source, "SoundPoolInheritAttributes") == true then
                                        v188 = chooseSound(source) or nil;
                                    else
                                        v188 = nil;
                                    end;

                                    v191 = {
                                        settings = v188 or source,
                                        choice = v188
                                    } or nil;
                                else
                                    v191 = nil;
                                end;

                                v195 = u48.clock and u48.clock() or os.clock();

                                if v191 then
                                    v203 = v191.settings or source;
                                else
                                    v203 = source;
                                end;

                                v204 = v195 + math.max(0, EffectMath.Number(v203, "EmitDelay", 0));

                                if v191 then
                                    scheduleSound(v180, v, v204, p165, p167, v191, p169);
                                else
                                    v193 = copies(v);
                                    v201 = u21[kind];

                                    if math.max(0, EffectMath.Number(source, "EmitDuration", 0)) > 0 then
                                        v196 = v201 ~= nil and true or (source:HasTag("ConstantVFX") or made(source));
                                    else
                                        v196 = false;
                                    end;

                                    if v187 and not (p165 or (v196 or (kind == "Mesh" or math.max(0, EffectMath.Number(source, "EmitDuration", 0)) <= 0))) then
                                        if not u160[source] then
                                            u160[source] = true;
                                            warn(("VoidEmitter: %s needs a ConstantVFX tag (or EmitDuration 0)"):format(source:GetFullName()));
                                        end;
                                    else
                                        v199 = not p165 and kind ~= "Scatter" and {} or nil;

                                        if v187 and (p165 or v196) then
                                            v202 = {
                                                source = source,
                                                entry = v
                                            };

                                            if p169 then
                                                v192 = p169.rooted;
                                            else
                                                v192 = source:IsDescendantOf(game);
                                            end;

                                            v202.rooted = v192;
                                            v202.start = v204;
                                            v202.continuous = p165;
                                            v202.env = v180;
                                            v202.depth = p167;
                                            v202.parentRecord = p169;
                                            v202.stamp = u60;

                                            if p169 then
                                                p169.offspring = true;
                                            end;

                                            if v201 then
                                                v202.copyStream = v201;
                                                v202.rate = math.max(0, EffectMath.Number(source, "Rate", v201.Rate));

                                                if v202.rate <= 0 then
                                                    v202.next = (1 / 0);
                                                elseif p165 then
                                                    v202.next = v204;
                                                else
                                                    v202.next = v204 + 1 / v202.rate;
                                                end;

                                                if not p165 then
                                                    v197 = v;

                                                    for v198 = 1, v193 do
                                                        addRecord(v180, v197, v204, false, p167, nil, nil, v199, p169).stream = v202;
                                                        v205 = v198;
                                                    end;
                                                end;
                                            end;

                                            table.insert(u51, v202);
                                            table.insert(v180.schedules, v202);
                                        else
                                            v189 = v;

                                            for v200 = 1, v193 do
                                                v194 = addRecord;

                                                if p165 then
                                                    v190 = not v187;
                                                else
                                                    v190 = p165;
                                                end;

                                                v194(v180, v189, v204, v190, p167, nil, nil, v199, p169);
                                                v206 = v200;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        v207 = 6;
                        continue;
                    elseif v207 == 6 then
                        v207 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;
        end;

        u60 = v170;

        return v180;
    end;

    u63 = function(p210, p211, p212, p213, p214) -- Line: 824
        -- upvalues: made (ref), clean (ref), EffectMath (ref), u52 (ref), u89 (ref), u62 (ref), report (copy)
        if p210.depth >= 8 then
            p210.env.NestedLimitReached = true;

            return nil;
        end;

        if not p211 then
            if p210.finishInline then
                return nil;
            end;

            p211 = p210.template or p210.fromPart or (p210.source:IsA("BasePart") and p210.source or p210.source:FindFirstChildWhichIsA("BasePart"));

            if p211 then
                p211 = p211:FindFirstChild("EmitOnFinish");
            end;

            if not (p211 or p210.kind == "Mesh" and not made(p210.source)) then
                p211 = p210.source:FindFirstChild("EmitOnFinish");
            end;
        end;

        if not (p211 and (p211:IsA("Folder") and #p211:GetChildren() ~= 0)) then
            return nil;
        end;

        local v215 = p211:Clone();
        assert(v215, "Make EmitOnFinish Archivable");
        clean(v215);

        if not (p214 and p214.Parent) then
            local v216 = p212 or p210.finishCFrame;

            if not v216 then
                local visual = p210.visual;

                if not visual then
                    if p210.kind == "Spin" then
                        visual = p210.source or nil;
                    else
                        visual = nil;
                    end;
                end;

                if visual and visual:IsA("BasePart") then
                    v216 = visual.CFrame;
                elseif visual and visual:IsA("Model") then
                    v216 = visual:GetPivot();
                else
                    v216 = nil;
                end;
            end;

            local v217 = v216 or (p210.origin or EffectMath.Frame(p210.source));
            p214 = Instance.new("Part");
            p214.Name = "VoidEmitter_FinishOrigin";
            p214.Anchored = true;
            p214.Transparency = 1;
            p214.Size = p213 or Vector3.new(1, 1, 1);
            p214.CanCollide = false;
            p214.CanQuery = false;
            p214.CanTouch = false;
            p214.Archivable = false;
            p214.Locked = true;
            p214.CFrame = v217;

            if not u52 then
                u52 = Instance.new("Folder");
                u52.Name = "VoidEmitter_NativePreview";
                u52.Archivable = false;
                u52.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
            end;

            p214.Parent = u52;
            table.insert(p210.env.containers, p214);
        end;

        local Children = v215:GetChildren();

        for _, v in Children do
            v.Parent = p214;
        end;

        v215:Destroy();

        if p210.depth >= 8 then
            p210.env.NestedLimitReached = true;

            return p214;
        end;

        local v218 = u89;
        u89 = p210.deferred;
        local success, result = pcall(u62, Children, false, p210.env, p210.depth + 1, p210.ownerSource, p210);
        u89 = v218;

        if success then
            return p214;
        end;

        report(p210, result);

        return p214;
    end;

    local function finishChildren(p219) -- Line: 871
        -- upvalues: u63 (ref)
        if p219.finishPlayed then
            return;
        end;

        p219.finishPlayed = true;
        u63(p219);
    end;

    local function u221(p220) -- Line: 878
        -- upvalues: u63 (ref), remove (copy)
        if p220.finished then
            return;
        end;

        p220.finished = true;

        if not p220.finishPlayed then
            p220.finishPlayed = true;
            u63(p220);
        end;

        remove(p220);
    end;

    local function holding(p222) -- Line: 888
        for _, v in p222.env.records do
            if v.parentRecord == p222 and not (v.dead or (v.kind == "Randomizer" or v.kind == "Native" and v.source:IsA("Trail"))) then
                return true;
            end;
        end;

        for _, v in p222.env.schedules do
            if v.parentRecord == p222 and not v.dead then
                return true;
            end;
        end;

        return false;
    end;

    local function company(p223) -- Line: 906
        for _, v in p223.env.records do
            if v ~= p223 and not (v.dead or (v.kind == "Randomizer" or v.untimed)) then
                local parentRecord = p223.parentRecord;

                while parentRecord and parentRecord ~= v do
                    parentRecord = parentRecord.parentRecord;
                end;

                if parentRecord == nil then
                    return true;
                end;
            end;
        end;

        for _, v in p223.env.schedules do
            if not v.dead then
                return true;
            end;
        end;

        return false;
    end;

    local function beamTween(p224, p225, p226, p227, p228) -- Line: 925
        -- upvalues: EffectMath (ref), Get (ref)
        local source = p224.source;
        local v229 = EffectMath.Names(p225);
        local v230 = EffectMath.Sample(Get(source, v229.Start), 0, p226, p224.seed);
        local v231 = EffectMath.Sample(Get(source, v229.End), 1, p227, p224.seedEnd);

        return v230 == v231 and {
            value = v230
        } or {
            from = v230,
            to = v231,
            duration = Get(source, v229.Duration),
            ease = EffectMath.Easer(Get(source, v229.Curve), source, p225, EffectMath.OUT_CUBIC),
            elapsed = p228
        };
    end;

    local function beamValue(p232, p233) -- Line: 941
        -- upvalues: EffectMath (ref)
        if p233.value ~= nil then
            return p233.value;
        end;

        local v234;

        if p233.elapsed then
            v234 = p232.elapsed;
        else
            v234 = p232.age;
        end;

        local v235 = v234 / math.max(0.001, EffectMath.Finite(p233.duration, p232.duration));

        return p233.from + (p233.to - p233.from) * p233.ease(v235);
    end;

    local function beamDriven(p236, p237) -- Line: 949
        -- upvalues: Driven (ref)
        return Driven.Is(p236.source, p237, true) or Driven.Is(p236.visual, p237, true);
    end;

    local function beamSet(p238, p239, p240, p241) -- Line: 952
        -- upvalues: Driven (ref)
        if Driven.Is(p238.source, p239, true) or Driven.Is(p238.visual, p239, true) or not p241 and p238.written[p239] == p240 then
            return;
        end;

        p238.visual[p239] = p240;
        p238.written[p239] = p240;
    end;

    local function beamCurve(p242, p243, p244) -- Line: 959
        -- upvalues: EffectMath (ref), Get (ref), beamTween (copy)
        local v245 = EffectMath.Names(p243);
        local v246 = Get(p242.source, v245.Start);
        local v247 = Get(p242.source, v245.End);

        if v246 == nil then
            v246 = p244[p243];
        end;

        if v247 == nil then
            v247 = p244[p243];
        end;

        return v246 == v247 and {
            value = p244[p243]
        } or beamTween(p242, p243, p244[p243], p244[p243]);
    end;

    local function beamPlan(p248, p249, p250) -- Line: 973
        -- upvalues: EffectMath (ref), beamTween (copy), beamCurve (copy)
        local source = p248.source;
        local v251 = EffectMath.Number(source, "Speed_Start", 1);
        local v252 = EffectMath.Number(source, "Speed_End", 1);

        return {
            Width0 = beamTween(p248, "Width0", EffectMath.Number(source, "StartWidth0", p249.Width0), EffectMath.Number(source, "Width0", p249.Width0)),
            Width1 = beamTween(p248, "Width1", EffectMath.Number(source, "StartWidth1", p249.Width1), EffectMath.Number(source, "Width1", p249.Width1)),
            CurveSize0 = beamCurve(p248, "CurveSize0", p249),
            CurveSize1 = beamCurve(p248, "CurveSize1", p249),
            TextureSpeed = beamTween(p248, "Speed_Texture", p250.TextureSpeed, p250.TextureSpeed, true),
            TextureLength = beamTween(p248, "Length_Texture", p250.TextureLength, p250.TextureLength),
            LengthScale = beamTween(p248, "Length_Scale", 1, 1),
            TransparencyScale = beamTween(p248, "Transparency_Scale", 1, EffectMath.Number(source, "EndTransparencyScale", 1)),
            transparency = p250.Transparency.Keypoints,
            ramp = v251 == v252 and 0 or EffectMath.Number(source, "Speed_Duration", 0.1)
        };
    end;

    local function nativeStep(p253, p254, p255) -- Line: 989
        -- upvalues: u34 (ref), placeScale (ref), TimeScale (ref), EffectMath (ref), LiveSource (ref), Driven (ref), EffectAnimator (ref), beamPlan (copy), beamValue (copy), EffectFlipbook (ref), u63 (ref), holding (copy), company (copy), Ground (ref), u52 (ref)
        local source = p253.source;
        local visual = p253.visual;

        if p253.direct then
            local v256 = p253.pace or 1;
            local v257 = u34[source];
            local v258;

            if v257 == nil then
                v258 = false;
            else
                v258 = v257.record == p253;
            end;

            if p253.timed then
                if v258 and (p253.age <= p253.span + 0.05 or v256 ~= (p253.paceSet or 1)) then
                    local v259 = placeScale(p253, v256);

                    if p253.timeScaleSet ~= v259 then
                        source.TimeScale = v259;
                        p253.timeScaleSet = v259;
                    end;

                    p253.paceSet = v256;
                end;
            else
                TimeScale.Hold(source, v256);
            end;

            if not p253.stopAt then
                if p253.lit and (p253.age < p253.duration and not (p253.stopEmission or p253.closed)) then
                    return false;
                end;

                p253.stopAt = p253.age;

                if p253.lit and v258 then
                    source.Enabled = false;
                end;
            end;

            if not (p253.parentRecord or (v256 ~= 1 or (TimeScale.Held(source) or p253.timed and p253.age <= p253.span + 0.05)) or source:FindFirstChild("EmitOnFinish")) then
                return true;
            end;

            local v260;

            if p253.timed then
                v260 = p253.timeScaleSet or 1;
            else
                v260 = TimeScale.Base(source);
            end;

            return p253.age >= p253.stopAt + source.Lifetime.Max / math.max(0.01, v260);
        end;

        local v261 = p253.settings or source;
        local v262 = p253.soundTemplate or source;
        local holder = p253.holder;

        if holder and p253.holderFollows ~= false then
            local v263 = EffectMath.Frame(source.Parent);

            if holder.CFrame ~= v263 then
                holder.CFrame = v263;
            end;

            if p253.parentPart and p253.parentPart.Parent then
                local Size = p253.parentPart.Size;

                if holder.Size ~= Size then
                    holder.Size = Size;
                end;
            end;
        end;

        if p254 then
            if p253.scaleOnly then
                LiveSource.CopyScale(v262, visual);
            else
                LiveSource.Copy(v262, visual);
            end;

            if not source:IsA("Sound") and source.Enabled ~= p253.sourceEnabled then
                p253.enabledOverride = source.Enabled;
                p253.sourceEnabled = source.Enabled;
            end;

            if source:IsA("Sound") then
                for _, v in { "Volume", "PlaybackSpeed", "RollOffMaxDistance", "RollOffMinDistance", "RollOffMode", "EmitterSize" } do
                    visual[v] = v262[v];
                end;
            end;
        end;

        for i, v in p253.attachments or {} do
            local v264 = source[i];

            if v264 then
                local WorldCFrame = v264.WorldCFrame;

                if v.WorldCFrame ~= WorldCFrame then
                    v.WorldCFrame = WorldCFrame;
                end;
            end;
        end;

        local v265 = p253.age >= p253.duration;
        local v266 = 0;

        if source:IsA("Beam") then
            local v267 = p253.written or {};
            p253.written = v267;
            local own2 = p253.own;

            if not (own2 and (not p254 or (p253.rescaled or Driven.Scaling(source)))) then
                own2 = {
                    Width0 = source.Width0,
                    Width1 = source.Width1,
                    CurveSize0 = source.CurveSize0,
                    CurveSize1 = source.CurveSize1,
                    TextureSpeed = source.TextureSpeed,
                    TextureLength = source.TextureLength,
                    Transparency = source.Transparency,
                    scale = EffectAnimator.ScaleOf(source)
                };
                p253.own = own2;
            end;

            local plan = p253.plan;

            if not plan or p254 then
                local v268;

                if p253.borrowed then
                    v268 = own2;
                else
                    v268 = source;
                end;

                plan = beamPlan(p253, own2, v268);
                p253.plan = plan;
            end;

            local v269 = EffectAnimator.ScaleOf(source) / own2.scale;
            local v270 = beamValue(p253, plan.Width0) * v269;

            if not (Driven.Is(p253.source, "Width0", true) or Driven.Is(p253.visual, "Width0", true) or not p254 and p253.written.Width0 == v270) then
                p253.visual.Width0 = v270;
                p253.written.Width0 = v270;
            end;

            local v271 = beamValue(p253, plan.Width1) * v269;

            if not (Driven.Is(p253.source, "Width1", true) or Driven.Is(p253.visual, "Width1", true) or not p254 and p253.written.Width1 == v271) then
                p253.visual.Width1 = v271;
                p253.written.Width1 = v271;
            end;

            local v272 = beamValue(p253, plan.CurveSize0) * v269;

            if not (Driven.Is(p253.source, "CurveSize0", true) or Driven.Is(p253.visual, "CurveSize0", true) or not p254 and p253.written.CurveSize0 == v272) then
                p253.visual.CurveSize0 = v272;
                p253.written.CurveSize0 = v272;
            end;

            local v273 = beamValue(p253, plan.CurveSize1) * v269;

            if not (Driven.Is(p253.source, "CurveSize1", true) or Driven.Is(p253.visual, "CurveSize1", true) or not p254 and p253.written.CurveSize1 == v273) then
                p253.visual.CurveSize1 = v273;
                p253.written.CurveSize1 = v273;
            end;

            local v274 = beamValue(p253, plan.TextureSpeed) * (p253.speed or 1) * (p253.pace or 1);

            if not (Driven.Is(p253.source, "TextureSpeed", true) or Driven.Is(p253.visual, "TextureSpeed", true) or not p254 and p253.written.TextureSpeed == v274) then
                p253.visual.TextureSpeed = v274;
                p253.written.TextureSpeed = v274;
            end;

            local v275 = beamValue(p253, plan.TextureLength);

            if not (Driven.Is(p253.source, "TextureLength", true) or Driven.Is(p253.visual, "TextureLength", true) or not p254 and p253.written.TextureLength == v275) then
                p253.visual.TextureLength = v275;
                p253.written.TextureLength = v275;
            end;

            local v276 = beamValue(p253, plan.LengthScale);

            if v276 ~= 1 then
                local Attachment0 = visual.Attachment0;
                local Attachment1 = visual.Attachment1;
                local v277 = (Attachment0.WorldPosition + Attachment1.WorldPosition) * 0.5;
                Attachment0.WorldPosition = v277 + (Attachment0.WorldPosition - v277) * v276;
                Attachment1.WorldPosition = v277 + (Attachment1.WorldPosition - v277) * v276;
            end;

            local v278 = beamValue(p253, plan.TransparencyScale);

            if not (Driven.Is(p253.source, "Transparency", true) or Driven.Is(p253.visual, "Transparency", true) or not p254 and v267.scale == v278) then
                v267.scale = v278;
                local v279 = {};

                for _, v in plan.transparency do
                    local Value = v.Value;
                    table.insert(v279, NumberSequenceKeypoint.new(v.Time, v278 > 1 and Value + (1 - Value) * (v278 - 1) or Value * v278, v.Envelope));
                end;

                visual.Transparency = NumberSequence.new(v279);
            end;

            EffectFlipbook.Apply(source, visual, p253.age, p253.duration);
            local math_max_ret = math.max(p253.duration, EffectFlipbook.Length(source, p253.duration));

            if p253.continuous or math_max_ret > p253.age and ((p253.speed or 1) > 0 or p253.elapsed < plan.ramp) then
                v265 = false;
            else
                if not p253.finishPlayed then
                    p253.finishPlayed = true;
                    u63(p253);
                end;

                v265 = not holding(p253);
            end;
        elseif source:IsA("Trail") then
            EffectFlipbook.Apply(source, visual, p253.age, p253.duration);
            v266 = source.Lifetime;

            if p253.untimed and not p253.stopAt then
                if company(p253) then
                    p253.company = true;
                    v265 = false;
                else
                    v265 = p253.company == true and true or p253.age >= p253.duration;
                end;
            end;
        elseif source:IsA("ParticleEmitter") then
            local v280 = p253.pace or 1;
            local v281 = EffectMath.HasTimeScale(source);
            local v282;

            if v281 then
                v282 = EffectMath.EmitterTimeScale(source, p253.age, p253.seed);
            else
                v282 = TimeScale.Base(source);
            end;

            if v281 or (v280 ~= 1 or p253.paced) then
                local math_clamp_ret = math.clamp(v282 * v280, 0, 1);

                if p254 or p253.timeScaleSet ~= math_clamp_ret then
                    visual.TimeScale = math_clamp_ret;
                    p253.timeScaleSet = math_clamp_ret;
                end;

                p253.paced = v280 ~= 1;
            end;

            if p253.ground or Ground.On(source) then
                local ground = p253.ground;

                if not ground then
                    local State = Ground.State;
                    local v283 = {};

                    if not u52 then
                        u52 = Instance.new("Folder");
                        u52.Name = "VoidEmitter_NativePreview";
                        u52.Archivable = false;
                        u52.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
                    end;

                    v283[1] = u52;
                    ground = State(source, nil, v283);
                end;

                p253.ground = ground;
                Ground.Step(p253.ground, source, visual, p253.age, visual.Enabled, p254);
            end;

            if p254 then
                p253.particleTail = nil;
            end;

            if p253.stopAt then
                p253.particleTail = p253.particleTail or EffectMath.EmitterTail(source, p253.stopAt, p253.seed);
                v266 = p253.particleTail;
            else
                v266 = source.Lifetime.Max / math.max(0.01, v282);
            end;
        elseif source:IsA("Sound") then
            local math_max_ret = math.max(0, EffectMath.Number(v261, "EmitDuration", 0));
            local continuous = p253.continuous;

            if not continuous then
                continuous = v262.Looped;

                if continuous then
                    if math_max_ret > 0 then
                        continuous = not p253.stopEmission;
                    else
                        continuous = false;
                    end;
                end;
            end;

            visual.Looped = continuous;
            local v284 = visual.TimeLength > 0 and visual.TimeLength or p253.duration;
            local v285 = EffectMath.Animated(v261, "Speed", p253.age, v284, v262.PlaybackSpeed, p253.seed, EffectMath.OUT_CUBIC, v262.PlaybackSpeed);
            local math_clamp_ret = math.clamp(v285, 0, 20);
            p253.audio = (p253.audio or 0) + (p255 or 0) * math_clamp_ret;
            local v286 = p253.pace or 1;

            if v286 > 0 then
                if p253.soundHeld then
                    p253.soundHeld = nil;
                    visual:Resume();
                end;

                visual.PlaybackSpeed = math_clamp_ret * v286;
            elseif not p253.soundHeld and visual.Playing then
                p253.soundHeld = true;
                visual:Pause();
            end;

            local v287 = EffectMath.Animated(v261, "Volume", p253.audio, v284, v262.Volume, p253.seed, EffectMath.OUT_CUBIC, v262.Volume);
            visual.Volume = math.clamp(v287, 0, 10);
            local v288 = EffectMath.Animated(v261, "RollOff", p253.audio, v284, v262.RollOffMinDistance, p253.seed, EffectMath.OUT_CUBIC, v262.RollOffMinDistance);
            local math_max_ret2 = math.max(0, visual.RollOffMaxDistance);
            visual.RollOffMinDistance = math.clamp(v288, 0, math_max_ret2);

            if math_max_ret > 0 then
                v265 = math_max_ret <= p253.age;
            else
                v265 = EffectMath.Number(v261, "Speed_Start", v262.PlaybackSpeed) == EffectMath.Number(v261, "Speed_End", v262.PlaybackSpeed) and true or p253.age >= EffectMath.Number(v261, "Speed_Duration", v284);

                if v284 <= p253.audio then
                    v265 = true;
                elseif math_clamp_ret > 0 then
                    v265 = false;
                end;
            end;
        end;

        if p253.stopEmission and (source:IsA("ParticleEmitter") and visual.Enabled) then
            visual.Enabled = false;
        end;

        if p253.continuous then
            if p253.enabledOverride ~= nil and (not source:IsA("Sound") and visual.Enabled ~= p253.enabledOverride) then
                visual.Enabled = p253.enabledOverride;
            end;

            return false;
        end;

        if v265 or p253.closed then
            p253.stopAt = p253.stopAt or p253.age;
        end;

        if p253.stopAt then
            if source:IsA("Sound") then
                visual:Stop();
            elseif visual.Enabled then
                visual.Enabled = false;
            end;
        end;

        local v289;

        if p253.stopAt == nil then
            v289 = false;
        else
            v289 = p253.age >= p253.stopAt + v266;
        end;

        return v289;
    end;

    local function steadyOf(p290) -- Line: 1225
        -- upvalues: Attributes (ref), EffectMath (ref), u32 (ref), Get (ref)
        local source = p290.source;
        local v291 = Attributes.Snapshot(source);

        if v291 == nil then
            return nil;
        end;

        local steady = p290.steady;

        if steady == nil or steady.snapshot ~= v291 then
            steady = {
                snapshot = v291,
                speed = EffectMath.Steady(source, "Speed", 1, p290.seed, u32[p290.kind] and 1 or nil)
            };
            local v292;

            if Get(source, "TimeScale") == nil and Get(source, "TimeScale_Start") == nil then
                v292 = Get(source, "TimeScale_End") == nil;
            else
                v292 = false;
            end;

            steady.untimed = v292;
            p290.steady = steady;
        end;

        return steady;
    end;

    local function speedOf(p293) -- Line: 1244
        -- upvalues: EffectMath (ref), steadyOf (copy), u32 (ref), EffectRegistry (ref), EffectAnimator (ref)
        local kind = p293.kind;
        local source = p293.source;
        local v294 = 1;

        if kind == "Spin" then
            local v295 = EffectMath.Number(source, "SpinSpeed_Start", 0);
            local v296 = EffectMath.Number(source, "SpinSpeed_End", 1);
            v294 = v295 == v296 and v295 and v295 or EffectMath.Lerp(v295, v296, EffectMath.Curve(source, "SpinSpeed", p293.elapsed / math.max(1e-6, EffectMath.Number(source, "SpinSpeed_Duration", 0.1)), EffectMath.OUT_CUBIC));
        elseif p293.stream and p293.stream.speed then
            v294 = p293.stream.speed;
        elseif kind ~= "Shockwave" and (kind ~= "Native" or source:IsA("Beam")) then
            local v297;

            if kind == "Screen" then
                v297 = false;
            else
                v297 = kind ~= "Randomizer";
            end;

            if (kind == "Native" or kind == "CameraShake") and EffectMath.Number(source, "Speed_Start", 1) == EffectMath.Number(source, "Speed_End", 1) then
                v294 = 1;
            else
                local v298 = steadyOf(p293);

                if v298 and v298.speed ~= nil then
                    v294 = v298.speed;
                else
                    v294 = EffectMath.Animated(source, "Speed", p293.elapsed, v297 and 0.1 or p293.duration, 1, p293.seed, v297 and EffectMath.OUT_CUBIC or nil, u32[kind] and 1 or nil);
                end;
            end;
        end;

        if EffectRegistry.Paced[kind] then
            local v299 = steadyOf(p293);

            if v299 and v299.untimed then
                p293.timeScale = 1;
                p293.timeScaleRamping = false;
            else
                local v300, v301 = EffectAnimator.TimeScale(source, p293.elapsed, p293.seed, kind);
                p293.timeScale = v300;
                p293.timeScaleRamping = v301;
            end;

            v294 = v294 * p293.timeScale;
        end;

        local math_clamp_ret = math.clamp(v294, -100, 100);

        if p293.managed or (kind == "Spin" or (kind == "Mesh" or kind == "Native")) then
            math_clamp_ret = math.max(0, math_clamp_ret);
        end;

        return math_clamp_ret;
    end;

    local function doze(p302, p303) -- Line: 1299
        local steady = p302.steady;

        if steady and (steady.untimed and (p302.speed == 1 and not (p302.continuous or (p302.poolWatcher or (p302.deferred or p302.pace ~= p302.quietPace))))) then
            local v304 = p302.watcher:Consume();

            if not v304 and (p302.clock or p302.age) + p303 < p302.quiet then
                p302.elapsed = p302.elapsed + p303;
                p302.age = p302.age + p303;
                p302.realAge = p302.realAge + p303;
                p302.pacedAge = p302.pacedAge + p303;

                if p302.clock then
                    p302.clock = p302.clock + p303;
                end;

                return true;
            end;

            p302.woken = v304;
        end;

        p302.quiet = nil;

        return false;
    end;

    local function advanceRecord(p305, p306) -- Line: 1318
        -- upvalues: nativeStep (copy), u221 (ref), spawn (copy), duration (copy), speedOf (copy), Driven (ref), EffectAnimator (ref), company (copy), u63 (ref), u30 (ref)
        if p305.direct and (p305.spawned and not p305.deferred) then
            p305.elapsed = p305.elapsed + p306;
            p305.age = p305.age + p306;

            if nativeStep(p305, false, p306) then
                u221(p305);
            end;

            return;
        end;

        local woken = p305.woken;
        p305.woken = nil;

        if not p305.spawned then
            spawn(p305);
        end;

        if p305.durationStale ~= false then
            p305.duration = duration(p305);
            p305.durationStale = false;
        end;

        local v307 = p305.deferred or 0;
        p305.deferred = nil;
        local v308 = v307;
        local v309 = 0;

        while v307 > 0 do
            local v310;

            if p306 > 0 then
                v310 = math.min(v307, p306);
            else
                v310 = v307;
            end;

            v307 = v307 - v310;
            p305.elapsed = p305.elapsed + v310;
            v309 = v309 + v310 * speedOf(p305);
        end;

        p305.elapsed = p305.elapsed + p306;
        local kind = p305.kind;
        local source = p305.source;
        local v311 = speedOf(p305);
        p305.speed = v311;

        if not p305.clockStarted then
            p305.clockStarted = true;

            if v311 < 0 then
                p305.age = p305.duration;
            end;
        end;

        p305.reverse = v311 < 0;
        p305.age = p305.age + (v309 + p306 * v311);

        if woken == nil then
            woken = p305.watcher:Consume();
        end;

        if woken then
            p305.durationStale = true;
        end;

        local v312;

        if p305.poolWatcher then
            v312 = p305.poolWatcher:Consume() or woken;
        else
            v312 = woken and p305.watcher.Edited and (p305.watcher:Edited() or true) or woken;
        end;

        local v313;

        if p305.watcher.ConsumeMoved == nil then
            v313 = false;
        else
            v313 = p305.watcher:ConsumeMoved();
        end;

        p305.moved = v313;

        if kind == "AfterImage" or kind == "OutlineRim" then
            v312 = p305.watcher:ConsumeDriven() and true or v312;
        end;

        local v314 = kind == "Native" and (Driven.Scaling(source) and p305.watcher:ConsumeDriven()) and true or v312;

        if kind == "Native" and not p305.direct then
            local v315 = EffectAnimator.ScaleOf(source);
            local v316;

            if p305.scaleSeen == nil then
                v316 = false;
            else
                v316 = v315 ~= p305.scaleSeen;
            end;

            p305.rescaled = v316;
            p305.scaleSeen = v315;
            v314 = p305.rescaled and not v314 and true or v314;
        end;

        p305.scaleOnly = v314 and not v312 and true or nil;

        if p305.kind == "Native" then
            if nativeStep(p305, v314, p306 + v308) then
                u221(p305);
            end;
        else
            if kind == "Spin" and p305.still then
                p305.untimed = true;
                local v317;

                if next(p305.trails or {}) == nil then
                    v317 = nil;
                else
                    v317 = company(p305) or nil;
                end;

                p305.company = v317;
            end;

            EffectAnimator.Update(p305, v309 + p306 * v311, v314, p306 + v308);

            if EffectAnimator.Finished(p305) then
                if not p305.continuous then
                    u221(p305);

                    return;
                end;

                if not p305.finishPlayed then
                    p305.finishPlayed = true;
                    u63(p305);
                end;

                EffectAnimator.Remove(p305);
                p305.holder = nil;
                p305.map = nil;
                p305.stack = nil;
                p305.spawned = false;
                p305.age = 0;
                p305.elapsed = 0;
                p305.clockStarted = false;
                p305.ready = nil;
                p305.finishPlayed = nil;
                p305.managed = nil;

                return;
            end;

            if p305.inert and (u30[kind] and (#p305.children == 0 and #p305.nestedTails == 0)) then
                local steady = p305.steady;

                if steady and steady.speed == 1 then
                    local pace = p305.pace;
                    p305.quiet = p305.duration;
                    p305.quietPace = pace;
                end;
            end;
        end;
    end;

    local function streamSpeed(p318, p319) -- Line: 1419
        -- upvalues: EffectMath (ref)
        local source = p318.source;

        if p318.continuous or EffectMath.Number(source, "Speed_Start", 1) == EffectMath.Number(source, "Speed_End", 1) then
            p318.speed = nil;
            p318.ramping = nil;

            return 1;
        end;

        local v320 = p319 - p318.start;
        local math_max_ret = math.max(0, EffectMath.Animated(source, "Speed", v320, 0.1, 1, nil, EffectMath.OUT_CUBIC, 1));
        local v321 = v320 < EffectMath.Number(source, "Speed_Duration", 0.1);
        p318.speed = math_max_ret;
        p318.ramping = v321;

        return math_max_ret;
    end;

    local function sendCopies(p322, p323, p324) -- Line: 1430
        -- upvalues: EffectMath (ref), streamSpeed (copy), addRecord (copy)
        local v325 = math.max(0, EffectMath.Number(p322.source, "Rate", p322.copyStream.Rate)) * streamSpeed(p322, p323);

        if v325 ~= p322.rate then
            local v326 = p322.rate <= 0 and 1 or math.clamp((p322.next - p323) * p322.rate, 0, 1);
            p322.next = v325 <= 0 and (1 / 0) or p323 + v326 / v325;
            p322.rate = v325;
        end;

        local v327 = p324 - 1e-6;
        local v328 = 256;

        while p322.next < v327 and (p322.next <= p323 and v328 > 0) do
            addRecord(p322.env, p322.entry, p323, false, p322.depth, nil, nil, nil, p322.parentRecord).stream = p322;
            p322.next = p322.next + 1 / v325;
            v328 = v328 - 1;
        end;

        local v329;

        if p322.next < v327 then
            v329 = p322.next <= p323;
        else
            v329 = false;
        end;

        return v329;
    end;

    local function paceOf(p330, p331, p332) -- Line: 1447
        -- upvalues: u57 (ref), TimeScale (ref), u61 (copy), u59 (copy)
        if not u57 or p331 == "CameraShake" then
            return 1;
        end;

        local v333 = TimeScale.Member(p332);
        local v334;

        if v333 then
            v334 = u61;
        else
            v334 = u59;
        end;

        local v335 = v334[p330];

        if v335 == nil then
            v335 = TimeScale.Of(p330, v333);
            v334[p330] = v335;
        end;

        return v335;
    end;

    local u336 = {};

    local function gone(p337, p338) -- Line: 1461
        -- upvalues: u336 (copy)
        if not p337 then
            return false;
        end;

        local v339 = u336[p338];

        if v339 == nil then
            v339 = p338:IsDescendantOf(game);
            u336[p338] = v339;
        end;

        return not v339;
    end;

    local function step(u340, p341) -- Line: 1472
        -- upvalues: u54 (ref), u90 (ref), u336 (copy), u48 (ref), u57 (ref), TimeScale (ref), u58 (ref), u59 (copy), u61 (copy), u51 (copy), u60 (ref), EffectMath (ref), sendCopies (copy), scheduleSound (copy), Get (ref), chooseSound (copy), streamSpeed (copy), copies (copy), addRecord (copy), u49 (copy), remove (copy), u30 (ref), EffectAnimator (ref), advanceRecord (copy), report (copy), spawn (copy), doze (copy), u22 (ref), u50 (copy), u56 (ref), u52 (ref)
        if u54 then
            return;
        end;

        u90 = u90 + 1;
        table.clear(u336);
        local v342 = p341 or (u48.clock and u48.clock() or os.clock());
        u57 = TimeScale.Active();
        u58 = 0;
        table.clear(u59);
        table.clear(u61);

        for i = #u51, 1, -1 do
            local v343 = u51[i];
            local v344 = v343.entry.ownerSource or v343.source;
            local stamp = v343.stamp;
            local v345;

            if u57 and v343.entry.kind ~= "CameraShake" then
                local v346 = TimeScale.Member(stamp);
                local v347;

                if v346 then
                    v347 = u61;
                else
                    v347 = u59;
                end;

                v345 = v347[v344];

                if v345 == nil then
                    v345 = TimeScale.Of(v344, v346);
                    v347[v344] = v345;
                end;
            else
                v345 = 1;
            end;

            if v345 ~= 1 then
                v343.lag = (v343.lag or 0) + (1 - v345) * u340;
            end;

            u58 = v343.lag or 0;
            u60 = v343.stamp;
            local v348 = v342 - u58;
            local v349 = v343.continuous and (1 / 0) or v343.start + math.max(0, EffectMath.Number(v343.source, "EmitDuration", 0));
            local v350 = not v343.dead;

            if v350 then
                if v343.source.Parent == nil then
                    v350 = false;
                else
                    local ownerSource = v343.entry.ownerSource;
                    local v351;

                    if v343.rooted then
                        local v352 = u336[ownerSource];

                        if v352 == nil then
                            v352 = ownerSource:IsDescendantOf(game);
                            u336[ownerSource] = v352;
                        end;

                        v351 = not v352;
                    else
                        v351 = false;
                    end;

                    v350 = not v351;
                end;
            end;

            local v353;

            if v350 then
                if v343.copyStream == nil or v343.start > v348 then
                    v353 = false;
                else
                    v353 = sendCopies(v343, v348, v349);
                end;
            else
                v353 = v350;
            end;

            local v354;

            if v350 and (v349 > v348 or v353) then
                if v343.kind == "sound" then
                    if v343.next <= v348 then
                        v343.dead = true;
                        local env = v343.env;
                        local entry = v343.entry;
                        local depth = v343.depth;
                        local source = v343.source;
                        local v355;

                        if Get(source, "SoundPoolInheritAttributes") == true then
                            v355 = chooseSound(source) or nil;
                        else
                            v355 = nil;
                        end;

                        scheduleSound(env, entry, v348, true, depth, {
                            settings = v355 or source,
                            choice = v355
                        }, v343.parentRecord);
                        v354 = i;
                    else
                        v354 = i;
                    end;
                elseif v343.copyStream or v343.start > v348 then
                    v354 = i;
                else
                    local source = v343.source;
                    local v356 = streamSpeed(v343, v348);
                    local math_max_ret = math.max(0, EffectMath.Number(source, "Rate", 5));

                    if math_max_ret > 0 and (v356 > 0 and v348 - (v343.last or (-1 / 0)) > 1 / math_max_ret / v356) then
                        v343.last = v348;
                        local v357 = v343.continuous and v348 and v348 or v348 + math.max(0, EffectMath.Number(source, "EmitDelay", 0));
                        v354 = i;
                        local v358 = {};

                        for i2 = 1, copies(v343.entry) do
                            addRecord(v343.env, v343.entry, v357, false, v343.depth, nil, nil, v358, v343.parentRecord).stream = v343;
                            local _ = i2;
                        end;
                    else
                        v354 = i;
                    end;
                end;
            else
                v343.dead = true;
                table.remove(u51, i);

                if v343.speed then
                    v343.ramping = false;
                    v354 = i;
                else
                    v354 = i;
                end;
            end;
        end;

        u58 = 0;
        local v359 = #u49;
        local v360 = false;
        local v361 = false;
        local v362 = false;

        for i = 1, v359 do
            local v363 = u49[i];

            if not v363.dead then
                local ownerSource = v363.ownerSource;
                local v364;

                if v363.rooted then
                    local v365 = u336[ownerSource];

                    if v365 == nil then
                        v365 = ownerSource:IsDescendantOf(game);
                        u336[ownerSource] = v365;
                    end;

                    v364 = not v365;
                else
                    v364 = false;
                end;

                if v364 then
                    remove(v363);
                end;
            end;

            local kind = v363.kind;

            if kind == "Spin" then
                v360 = true;
            elseif u30[kind] and not v363.quiet then
                v362 = true;
            end;

            v361 = not v363.spawned and true or v361;
            local v366;

            if u57 then
                v366 = i;
            else
                v363.pace = 1;
                v366 = i;
            end;
        end;

        EffectAnimator.DropLostPools();

        for i = 1, (u57 or #u49 ~= v359) and #u49 or 0 do
            local v367 = u49[i];
            local ownerSource = v367.ownerSource;
            local stamp = v367.stamp;
            local v368;

            if u57 and v367.kind ~= "CameraShake" then
                local v369 = TimeScale.Member(stamp);
                local v370;

                if v369 then
                    v370 = u61;
                else
                    v370 = u59;
                end;

                v368 = v370[ownerSource];

                if v368 == nil then
                    v368 = TimeScale.Of(ownerSource, v369);
                    v370[ownerSource] = v368;
                end;
            else
                v368 = 1;
            end;

            if v368 ~= 1 and v367.born ~= u90 then
                v367.lag = v367.lag + (1 - v368) * u340;
            end;

            v367.pace = v368;
            local _ = i;
        end;

        local function advance(p371) -- Line: 1551
            -- upvalues: advanceRecord (ref), u340 (copy), report (ref), remove (ref)
            local success, result = pcall(advanceRecord, p371, u340 * (p371.pace or 1));

            if not success then
                report(p371, result);
                remove(p371);
            end;
        end;

        for i = 1, (v360 or #u49 ~= v359) and #u49 or 0 do
            local v372 = u49[i];
            local v373;

            if v372.kind == "Spin" and not (v372.spawned or (v372.dead or (not v372.source.Parent or v342 - v372.lag < v372.start))) then
                local success, result = pcall(spawn, v372);

                if success then
                    v373 = i;
                else
                    report(v372, result);
                    remove(v372);
                    v373 = i;
                end;
            else
                v373 = i;
            end;
        end;

        local v374 = {};

        for i = 1, (v360 or #u49 ~= v359) and #u49 or 0 do
            local v375 = u49[i];
            local v376;

            if v375.kind == "Spin" and not (v375.dead or (not v375.source.Parent or v342 - v375.lag < v375.start)) then
                v375.pass = v374;
                local success, result = pcall(advanceRecord, v375, u340 * (v375.pace or 1));

                if success then
                    v376 = i;
                else
                    report(v375, result);
                    remove(v375);
                    v376 = i;
                end;
            else
                v376 = i;
            end;
        end;

        local v377 = os.clock() + 0.004;
        local v378 = false;

        for i = 1, (v361 or #u49 ~= v359) and #u49 or 0 do
            local v379 = u49[i];
            local v380;

            if v379.spawned or (v379.dead or (v379.kind == "Spin" or (not v379.source.Parent or v342 - v379.lag < v379.start))) then
                v380 = i;
            elseif v378 and not (v379.direct or (v379.borrowed or v377 >= os.clock())) then
                v379.deferred = (v379.deferred or 0) + u340 * (v379.pace or 1);
                v379.held = true;
                v380 = i;
            else
                local success, result = pcall(spawn, v379);

                if not success then
                    report(v379, result);
                    remove(v379);
                end;

                v380 = i;
                v378 = true;
            end;
        end;

        for i = 1, (v362 or #u49 ~= v359) and #u49 or 0 do
            local v381 = u49[i];
            local v382;

            if u30[v381.kind] and not (v381.quiet or (not v381.spawned or (v381.dead or (not v381.source.Parent or v342 - v381.lag < v381.start)))) then
                v381.pass = v374;
                local success, result = pcall(advanceRecord, v381, u340 * (v381.pace or 1));

                if success then
                    v382 = i;
                else
                    report(v381, result);
                    remove(v381);
                    v382 = i;
                end;
            else
                v382 = i;
            end;
        end;

        for i = #u49, 1, -1 do
            local v383 = u49[i];
            local v384;

            if v383.quiet and (not v383.dead and (v383.source.Parent and doze(v383, u340 * (v383.pace or 1)))) then
                v384 = i;
            else
                local v385 = not v383.source.Parent;
                local v386;

                if v385 then
                    if u22[v383.kind] == true and v383.source == v383.ownerSource then
                        v386 = v383.spawned == true and true or v383.parentless == true;
                    else
                        v386 = false;
                    end;
                else
                    v386 = v385;
                end;

                if v383.dead or v385 and not v386 then
                    remove(v383);
                    table.remove(u49, i);
                    v384 = i;
                elseif v383.held or not v383.spawned and v383.born == u90 then
                    v383.held = nil;
                    v384 = i;
                elseif v342 - v383.lag >= v383.start and v383.pass ~= v374 then
                    local success, result = pcall(advanceRecord, v383, u340 * (v383.pace or 1));

                    if success then
                        v384 = i;
                    else
                        report(v383, result);
                        remove(v383);
                        v384 = i;
                    end;
                else
                    v384 = i;
                end;
            end;
        end;

        EffectAnimator.FlushMoves();

        for i in u50 do
            local v387 = i.records[1];

            if not v387 or (v387.dead or (i.records[2] ~= nil or i.schedules[1] ~= nil)) then
                local v388 = i;

                for i2 = #i.schedules, 1, -1 do
                    local v389;

                    if v388.schedules[i2].dead then
                        table.remove(v388.schedules, i2);
                        v389 = i2;
                    else
                        v389 = i2;
                    end;
                end;

                for i2 = #v388.records, 1, -1 do
                    local v390;

                    if v388.records[i2].dead then
                        table.remove(v388.records, i2);
                        v390 = i2;
                    else
                        v390 = i2;
                    end;
                end;

                local v391 = #v388.records > 0;

                if not v391 then
                    for _, v in v388.schedules do
                        if not v.dead then
                            v391 = true;
                            break;
                        end;
                    end;
                end;

                if not v391 then
                    for _, v in v388.containers do
                        v:Destroy();
                    end;

                    table.clear(v388.containers);
                    v388.Finished:finish();
                    u50[v388] = nil;
                end;
            end;
        end;

        if #u49 == 0 then
            u56 = 600;
        end;

        if #u49 == 0 and u52 then
            u52:Destroy();
            u52 = nil;
        end;
    end;

    local u392 = {};
    local u393;

    if u48.manual then
        u393 = nil;
    else
        u393 = RunService.Heartbeat:Connect(function(p394) -- Line: 1656
            -- upvalues: Rest (ref), u392 (copy), step (copy)
            local v395 = Rest.Step(u392, p394);

            if v395 then
                step(v395);
            end;
        end) or nil;
    end;

    local u403 = {
        Available = function() -- Line: 1663, Name: Available
            -- upvalues: u54 (ref)
            return not u54;
        end,

        Emit = function(p396) -- Line: 1666, Name: Emit
            -- upvalues: u62 (ref)
            return u62(p396, false);
        end,

        Records = u49,
        _Step = step,

        Disable = function(p397, p398) -- Line: 1672, Name: Disable
            -- upvalues: u51 (copy), u49 (copy), release (copy), remove (copy)
            for _, v in u51 do
                local v399 = v;

                for _, v2 in p397 do
                    local v400 = v399.entry.ownerSource or v399.source;

                    if v400 == v2 or v400:IsDescendantOf(v2) then
                        if not p398 or v399.continuous then
                            v399.dead = true;
                        end;

                        break;
                    end;
                end;
            end;

            for _, v in u49 do
                local v401 = v;

                for _, v2 in p397 do
                    local v402 = v401.ownerSource or v401.source;

                    if v402 == v2 or v402:IsDescendantOf(v2) then
                        if p398 then
                            release(v401);
                        else
                            remove(v401);
                        end;

                        break;
                    end;
                end;
            end;
        end
    };

    function u403.Enable(p404) -- Line: 1698
        -- upvalues: u403 (copy), u62 (ref)
        u403.Disable(p404, true);

        return u62(p404, true);
    end;

    function u403.Destroy() -- Line: 1702
        -- upvalues: u54 (ref), u393 (copy), u49 (copy), remove (copy), u50 (copy), u52 (ref), u51 (copy), u55 (copy)
        if u54 then
            return;
        end;

        u54 = true;

        if u393 then
            u393:Disconnect();
        end;

        for _, v in u49 do
            remove(v);
        end;

        for i in u50 do
            local v405 = i;

            for _, v in i.containers do
                v:Destroy();
            end;

            table.clear(v405.containers);
            v405.Finished:finish("Cancelled");
        end;

        if u52 then
            u52:Destroy();
            u52 = nil;
        end;

        table.clear(u49);
        table.clear(u50);
        table.clear(u51);
        table.clear(u55);
    end;

    return u403;
end;

return v31;