-- ModuleScript: NativePlayback
-- Path: ReplicatedStorage/Resources/VoidEmitter/NativePlayback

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
local Get = Attributes.Get;
local LiveSource = require(script.Parent.Runtime.LiveSource);
local Driven = require(script.Parent.Runtime.Driven);
local v1 = {};

local function number(p2, p3, p4) -- Line: 23
    -- upvalues: EffectMath (copy)
    return math.max(0, EffectMath.Number(p2, p3, p4));
end;

local function sampled(p5, p6, p7, p8) -- Line: 26
    -- upvalues: EffectMath (copy), Get (copy)
    local Finite = EffectMath.Finite;
    local v9 = EffectMath.Sample(Get(p5, p6), 0, p7, p8);

    return math.max(0, Finite(v9, p7));
end;

local function integer(p10, p11, p12, p13) -- Line: 29
    -- upvalues: EffectMath (copy)
    local math_max_ret = math.max(0, EffectMath.Number(p10, p11, p12));
    local math_floor_ret = math.floor(math_max_ret);

    return math.clamp(math_floor_ret, 0, p13 or 100);
end;

local function completion() -- Line: 32
    return {
        done = false,
        status = "Started",
        callbacks = {},

        finally = function(p14, p15) -- Line: 34, Name: finally
            if p14.done then
                task.defer(p15, p14.status);

                return p14;
            end;

            table.insert(p14.callbacks, p15);

            return p14;
        end,

        finish = function(p16, p17) -- Line: 42, Name: finish
            if p16.done then
                return;
            end;

            p16.done = true;
            p16.status = p17 or "Completed";

            for _, v in p16.callbacks do
                task.defer(v, p16.status);
            end;

            table.clear(p16.callbacks);
        end
    };
end;

local function clean(p18) -- Line: 54
    for _, descendant in p18:GetDescendants() do
        if descendant:IsA("LuaSourceContainer") then
            descendant:Destroy();
        end;
    end;
end;

local function frame(p19) -- Line: 61
    if p19 and p19:IsA("BasePart") then
        return p19.CFrame;
    end;

    if p19 and p19:IsA("Model") then
        return p19:GetPivot();
    end;

    return nil;
end;

local function made(p20) -- Line: 71
    -- upvalues: Get (copy)
    while p20 and p20 ~= game do
        if Get(p20, "VFXGodCreator") ~= nil then
            return true;
        end;

        p20 = p20.Parent;
    end;

    return false;
end;

local function own(p21) -- Line: 82
    -- upvalues: Get (copy)
    return Get(p21, "EffectDuration") ~= nil;
end;

local function upfront(p22) -- Line: 86
    -- upvalues: Get (copy)
    local v23;

    if p22.kind == "Randomizer" then
        local v24 = Get(p22.source, "EffectDuration") ~= nil;
        v23 = not v24;
    else
        v23 = false;
    end;

    return v23;
end;

local function lockable(p25) -- Line: 90
    -- upvalues: Get (copy)
    if p25.forgeScreen then
        return true;
    end;

    local v26;

    if p25.kind == "Tween" then
        v26 = not p25.source:HasTag("AttributeTweener");

        if v26 then
            local v27 = Get(p25.source, "EffectDuration") ~= nil;
            v26 = not v27;
        end;
    else
        v26 = false;
    end;

    return v26;
end;

local u28 = {
    Mesh = true,
    Path = true,
    Lightning = true,
    Charge = true,
    Scatter = true
};
local u29 = {
    Charge = EffectCharge.Defaults,
    Scatter = EffectScatter.Defaults
};
local u30 = {
    Mesh = true,
    Path = true,
    Lightning = true,
    Shockwave = true,
    CameraShake = true,
    Charge = true,
    MeshTrail = true,
    Scatter = true
};
local u31 = {
    Tween = true,
    CameraShake = true,
    Mesh = true,
    Path = true,
    Lightning = true,
    Native = true
};
local u32 = {
    Consume = function() -- Line: 108, Name: Consume
        return false;
    end,

    ConsumeMoved = function() -- Line: 111, Name: ConsumeMoved
        return false;
    end,

    ConsumeDriven = function() -- Line: 114, Name: ConsumeDriven
        return false;
    end,

    Edited = function() -- Line: 117, Name: Edited
        return nil;
    end,

    Destroy = function() -- Line: 120, Name: Destroy
    end
};
local u33 = setmetatable({}, {
    __mode = "k"
});

local function burstsInPlace(p34) -- Line: 125
    local source = p34.source;

    if p34.kind == "Native" and (not p34.continuous and source:IsA("ParticleEmitter")) then
        return source:IsDescendantOf(workspace);
    end;

    return false;
end;

local function placeScale(p35) -- Line: 132
    -- upvalues: u33 (copy), EffectMath (copy)
    local source = p35.source;
    local v36 = u33[source];
    local v37;

    if v36 then
        v37 = v36.base;
    else
        v37 = source.TimeScale;
    end;

    local v38 = EffectMath.Animated(source, "TimeScale", p35.age, 0.1, v37, p35.seed, EffectMath.OUT_CUBIC, v37);

    return math.clamp(v38, 0, 1);
end;

local function settleInPlace(p39) -- Line: 138
    -- upvalues: u33 (copy)
    local source = p39.source;
    local v40 = u33[source];

    if not v40 or v40.record ~= p39 then
        return;
    end;

    if p39.lit then
        source.Enabled = false;
    end;

    if p39.timed and p39.finished then
        return;
    end;

    u33[source] = nil;

    if p39.timed then
        source.TimeScale = v40.base;
    end;
end;

local function borrows(p41) -- Line: 157
    -- upvalues: EffectMath (copy), Get (copy)
    local source = p41.source;
    local parentRecord = p41.parentRecord;

    if p41.kind ~= "Native" or not (source:IsA("Beam") and (parentRecord and parentRecord.visual)) then
        return false;
    end;

    if not source:IsDescendantOf(parentRecord.visual) then
        return false;
    end;

    local v42 = EffectMath.Sample(Get(source, "Length_Scale_Start"), 0, 1, p41.seed);
    local v43 = EffectMath.Sample(Get(source, "Length_Scale_End"), 1, 1, p41.seedEnd);
    local v44;

    if v42 == 1 then
        v44 = v43 == 1;
    else
        v44 = false;
    end;

    return v44;
end;

function v1.new(p45) -- Line: 171
    -- upvalues: EffectAnimator (copy), u33 (copy), Driven (copy), completion (copy), Get (copy), CollectionService (copy), EffectMath (copy), LiveSource (copy), clean (copy), borrows (copy), u32 (copy), EffectCrater (copy), u29 (copy), EffectRegistry (copy), u28 (copy), made (copy), Attributes (copy), RunService (copy), EffectFlipbook (copy), u31 (copy), u30 (copy)
    local u46 = p45 or {};
    local u47 = {};
    local u48 = {};
    local u49 = {};
    local u50 = nil;
    local u51 = u46.seed and Random.new(u46.seed) or Random.new();
    local u52 = false;
    local u53 = setmetatable({}, {
        __mode = "k"
    });
    local u54 = 600;
    local u55 = nil;
    local u56 = nil;

    local function clock() -- Line: 179
        -- upvalues: u46 (ref)
        return u46.clock and u46.clock() or os.clock();
    end;

    local function remove(p57) -- Line: 182
        -- upvalues: EffectAnimator (ref), u33 (ref), u53 (copy), Driven (ref)
        if p57.dead then
            return;
        end;

        EffectAnimator.Remove(p57);
        p57.dead = true;

        if p57.direct and (not p57.finished and p57.source.Parent) then
            p57.source:Clear();
        end;

        if p57.direct then
            local source = p57.source;
            local v58 = u33[source];

            if v58 and v58.record == p57 then
                if p57.lit then
                    source.Enabled = false;
                end;

                if not (p57.timed and p57.finished) then
                    u33[source] = nil;

                    if p57.timed then
                        source.TimeScale = v58.base;
                    end;
                end;
            end;
        end;

        if p57.borrowed and (p57.visual and p57.visual.Parent) then
            p57.visual.Enabled = false;
        end;

        if p57.locked then
            p57.locked = nil;
            local v59 = (u53[p57.source] or 1) - 1;
            u53[p57.source] = v59 > 0 and v59 and v59 or nil;
        end;

        if p57.mirrorOf and p57.visual then
            Driven.Unmirror(p57.mirrorOf, p57.visual);
        end;

        if p57.watcher then
            p57.watcher:Destroy();
        end;

        if p57.poolWatcher then
            p57.poolWatcher:Destroy();
        end;
    end;

    local function release(p60) -- Line: 216
        -- upvalues: remove (copy)
        if p60.dead or not p60.continuous then
            return;
        end;

        if not p60.spawned then
            remove(p60);

            return;
        end;

        p60.continuous = false;
        p60.stopEmission = true;
        p60.age = math.min(p60.age, p60.duration or p60.age);

        if p60.visual then
            if p60.source:IsA("Sound") then
                p60.visual.Looped = false;

                return;
            end;

            if p60.source:IsA("ParticleEmitter") then
                p60.visual.Enabled = false;
            end;
        end;
    end;

    local function report(p61, p62) -- Line: 235
        local env = p61.env;
        local v63 = tostring(p62);
        env.Warnings = env.Warnings or {};

        if not env.Warnings[v63] then
            env.Warnings[v63] = true;
            warn(("VoidEmitter: %s: %s"):format(p61.source:GetFullName(), v63));
        end;
    end;

    local function fail(p64, p65) -- Line: 244
        -- upvalues: report (copy), remove (copy)
        report(p64, p65);
        remove(p64);
    end;

    local function getFolder() -- Line: 248
        -- upvalues: u50 (ref)
        if not u50 then
            u50 = Instance.new("Folder");
            u50.Name = "VoidEmitter_NativePreview";
            u50.Archivable = false;
            u50.Parent = workspace.Terrain;
        end;

        return u50;
    end;

    local function cleanup(p66) -- Line: 257
        for _, v in p66.containers do
            v:Destroy();
        end;

        table.clear(p66.containers);
    end;

    local function environment() -- Line: 263
        -- upvalues: completion (ref), remove (copy), release (copy), u48 (copy)
        local u67 = {
            Finished = completion(),
            records = {},
            schedules = {},
            containers = {}
        };

        function u67.Clear() -- Line: 265
            -- upvalues: u67 (copy), remove (ref)
            for _, v in u67.records do
                remove(v);
            end;

            for _, v in u67.schedules do
                v.dead = true;
            end;

            local v68 = u67;

            for _, v in v68.containers do
                v:Destroy();
            end;

            table.clear(v68.containers);
            u67.Finished:finish("Cancelled");
        end;

        function u67.Release() -- Line: 276
            -- upvalues: u67 (copy), release (ref)
            for _, v in u67.schedules do
                if v.continuous then
                    v.dead = true;
                end;
            end;

            for _, v in u67.records do
                release(v);
            end;
        end;

        u48[u67] = true;

        return u67;
    end;

    local function chooseSound(p69) -- Line: 289
        -- upvalues: Get (ref), CollectionService (ref), EffectMath (ref), u51 (copy)
        local v70 = Get(p69, "SoundPoolTag");

        if Get(p69, "SoundPoolIsSource") == true or (typeof(v70) ~= "string" or v70 == "") then
            return p69;
        end;

        local v71 = 0;
        local v72 = {};

        for _, v in CollectionService:GetTagged(v70) do
            local Parent = v.Parent;
            local v73 = v;
            local v74 = false;

            while Parent and Parent ~= game do
                if not (Parent.Archivable or Parent.Name ~= "VoidEmitter_NativePreview" and Parent.Name ~= "VoidEmitter_Preview") then
                    v74 = true;
                    break;
                end;

                Parent = Parent.Parent;
            end;

            if v73:IsA("Sound") and (v73.Parent and not v74) then
                local math_max_ret = math.max(0, EffectMath.Number(v73, "SoundPoolWeight", 1));
                v71 = v71 + math_max_ret;
                table.insert(v72, {
                    sound = v73,
                    limit = v71,
                    weight = math_max_ret
                });
            end;
        end;

        if #v72 == 0 then
            return p69;
        end;

        if v71 <= 0 then
            return v72[u51:NextInteger(1, #v72)].sound;
        end;

        local v75 = u51:NextNumber() * v71;

        for _, v in v72 do
            if v.weight > 0 and v75 < v.limit then
                return v.sound;
            end;
        end;

        for i = #v72, 1, -1 do
            if v72[i].weight > 0 then
                return v72[i].sound;
            end;

            local _ = i;
        end;

        return p69;
    end;

    local function soundPlan(p76) -- Line: 330
        -- upvalues: Get (ref), chooseSound (copy)
        local v77;

        if Get(p76, "SoundPoolInheritAttributes") == true then
            v77 = chooseSound(p76) or nil;
        else
            v77 = nil;
        end;

        return {
            settings = v77 or p76,
            choice = v77
        };
    end;

    local function duration(p78) -- Line: 335
        -- upvalues: EffectAnimator (ref), EffectMath (ref), Get (ref)
        local source = p78.source;

        if p78.kind ~= "Native" then
            return EffectAnimator.Duration(source, p78.kind, p78.seed);
        end;

        local v79 = p78.settings or source;
        local math_max_ret = math.max(0, EffectMath.Number(v79, "EmitDuration", 0));

        if not source:IsA("ParticleEmitter") then
            math_max_ret = math_max_ret > 0 and math_max_ret and math_max_ret or EffectMath.Sample(Get(v79, "EffectDuration"), 0, EffectMath.Sample(Get(v79, "Duration"), 0, (math.max(0, EffectMath.Number(v79, "EmitLifetime", 1)))), p78.seedDuration or p78.seed);
        end;

        local v80 = EffectMath.Finite(math_max_ret, 1);

        return math.clamp(v80, 0, 600);
    end;

    local function nest(p81, p82, p83) -- Line: 354
        -- upvalues: u55 (ref), report (copy)
        if p81.depth >= 8 then
            p81.env.NestedLimitReached = true;

            return nil;
        end;

        local success, result = pcall(u55, p82, p83 == true, p81.env, p81.depth + 1, p81.ownerSource, p81);

        if success then
            return result;
        end;

        report(p81, result);

        return nil;
    end;

    local function spawn(u84) -- Line: 366
        -- upvalues: u55 (ref), report (copy), u56 (ref), EffectAnimator (ref), u50 (ref), u33 (ref), Get (ref), EffectMath (ref), LiveSource (ref), clean (ref), Driven (ref)
        local source = u84.source;

        if u84.kind ~= "Native" then
            function u84.EmitNested(p85) -- Line: 369
                -- upvalues: u84 (copy), u55 (ref), report (ref)
                local v86 = u84;

                if v86.depth >= 8 then
                    v86.env.NestedLimitReached = true;

                    return nil;
                end;

                local success, result = pcall(u55, p85, false, v86.env, v86.depth + 1, v86.ownerSource, v86);

                if success then
                    return result;
                end;

                report(v86, result);

                return nil;
            end;

            function u84.EmitFinish(p87, p88, p89) -- Line: 372
                -- upvalues: u84 (copy), u56 (ref)
                if u84.finishPlayed then
                    return nil;
                end;

                u84.finishPlayed = true;

                return u56(u84, nil, p87, p88, p89);
            end;

            function u84.PlayFolder(p90, p91, p92, p93) -- Line: 379
                -- upvalues: u56 (ref), u84 (copy)
                return u56(u84, p90, p91, p92, p93);
            end;

            local Create = EffectAnimator.Create;

            if not u50 then
                u50 = Instance.new("Folder");
                u50.Name = "VoidEmitter_NativePreview";
                u50.Archivable = false;
                u50.Parent = workspace.Terrain;
            end;

            Create(u84, u50);
            u84.spawned = true;

            return;
        end;

        if u84.direct then
            local v94 = u33[source];

            if not v94 then
                v94 = {
                    base = source.TimeScale
                };
                u33[source] = v94;
            end;

            v94.record = u84;
            u84.timed = (Get(source, "TimeScale_Start") ~= nil or Get(source, "TimeScale_End") ~= nil) and true or Get(source, "TimeScale") ~= nil;
            u84.lit = u84.duration > 0;

            if u84.timed then
                local v95 = EffectMath.Number(source, "TimeScale_Duration", 0.1);
                u84.span = math.max(v95, 0.1);
                local source2 = u84.source;
                local v96 = u33[source2];
                local v97;

                if v96 then
                    v97 = v96.base;
                else
                    v97 = source2.TimeScale;
                end;

                local v98 = EffectMath.Animated(source2, "TimeScale", u84.age, 0.1, v97, u84.seed, EffectMath.OUT_CUBIC, v97);
                u84.timeScaleSet = math.clamp(v98, 0, 1);
                source.TimeScale = u84.timeScaleSet;
            end;

            if u84.lit then
                source.Enabled = true;
            end;

            source:Emit(u84.count);
            u84.spawned = true;

            return;
        end;

        if u84.borrowed then
            u84.visual = source;
            source.Enabled = true;
            local v99 = {};

            for _, child in source:GetChildren() do
                if child.Name ~= "EmitOnFinish" or not child:IsA("Folder") then
                    table.insert(v99, child);
                end;
            end;

            if #v99 > 0 then
                local continuous = u84.continuous;

                if u84.depth >= 8 then
                    u84.env.NestedLimitReached = true;
                else
                    local success, result = pcall(u55, v99, continuous == true, u84.env, u84.depth + 1, u84.ownerSource, u84);

                    if not success then
                        report(u84, result);
                    end;
                end;
            end;

            u84.spawned = true;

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
        Part.CFrame = EffectMath.Frame(source.Parent);
        u84.holder = Part;

        if not u50 then
            u50 = Instance.new("Folder");
            u50.Name = "VoidEmitter_NativePreview";
            u50.Archivable = false;
            u50.Parent = workspace.Terrain;
        end;

        Part.Parent = u50;
        local v100;

        if source:IsA("Sound") then
            v100 = u84.soundTemplate or source;
            u84.soundTemplate = v100;
            u84.settings = u84.settings or source;

            if v100 ~= source then
                u84.poolWatcher = LiveSource.Shared(v100);
            end;
        else
            v100 = source;
        end;

        local v101 = v100:Clone();
        assert(v101, "Effect must be Archivable");
        u84.visual = v101;
        clean(v101);
        Driven.Mirror(v100, v101);
        u84.mirrorOf = v100;

        if source:IsA("Sound") then
            for _, v in v101:GetTags() do
                v101:RemoveTag(v);
            end;
        end;

        local v102 = source.Parent and (source.Parent:IsA("BasePart") and source.Parent or source:FindFirstAncestorWhichIsA("BasePart"));
        u84.parentPart = v102;

        if v102 then
            Part.Size = v102.Size;
        end;

        if not source:IsA("Sound") then
            u84.sourceEnabled = source.Enabled;
        end;

        if source:IsA("Beam") or source:IsA("Trail") then
            u84.attachments = {};

            for _, v in { "Attachment0", "Attachment1" } do
                local v103 = source[v];
                assert(v103, "Set both beam/trail attachments");
                local Attachment = Instance.new("Attachment");
                Attachment.Parent = Part;
                Attachment.WorldCFrame = v103.WorldCFrame;
                v101[v] = Attachment;
                u84.attachments[v] = Attachment;
            end;
        end;

        if source:IsA("ParticleEmitter") and source.Parent:IsA("Attachment") then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = source.Parent.Name;
            Attachment.Parent = Part;
            u84.emitterAttachment = Attachment;
        end;

        if source:IsA("ParticleEmitter") then
            v101.Enabled = u84.continuous or u84.duration > 0;
        elseif not source:IsA("Sound") then
            v101.Enabled = true;
        end;

        v101.Parent = u84.emitterAttachment or Part;

        if source:IsA("ParticleEmitter") and not u84.continuous then
            v101:Emit(u84.count);
        end;

        if source:IsA("Sound") then
            local v104 = u84.continuous or v100.Looped and math.max(0, EffectMath.Number(u84.settings or source, "EmitDuration", 0)) > 0;
            v101.Looped = v104;
            v101:Play();
        end;

        if source:IsA("Beam") then
            local EmitOnFinish = v101:FindFirstChild("EmitOnFinish");

            if EmitOnFinish and EmitOnFinish:IsA("Folder") then
                EmitOnFinish:Destroy();
            end;

            local Children = v101:GetChildren();

            if #Children > 0 then
                local continuous = u84.continuous;

                if u84.depth >= 8 then
                    u84.env.NestedLimitReached = true;
                else
                    local success, result = pcall(u55, Children, continuous == true, u84.env, u84.depth + 1, u84.ownerSource, u84);

                    if not success then
                        report(u84, result);
                    end;
                end;
            end;
        end;

        u84.holderFollows = not source:IsA("Beam") or #v101:GetChildren() > 0;
        u84.spawned = true;
    end;

    local function addRecord(p105, p106, p107, p108, p109, p110, p111, p112, p113) -- Line: 506
        -- upvalues: u47 (copy), u54 (ref), u51 (copy), EffectMath (ref), Get (ref), duration (copy), borrows (ref), u32 (ref), LiveSource (ref), u53 (copy), EffectAnimator (ref), EffectCrater (ref)
        local source = p106.source;

        if u54 <= #u47 then
            u54 = u54 * 2;
            warn(("VoidEmitter: %d effects playing at once · heavy (newest from %s) · nothing is skipped, so this lag is what it costs"):format(#u47, source:GetFullName()));
        end;

        local v114 = {
            age = 0,
            elapsed = 0,
            source = source,
            ownerSource = p106.ownerSource or source,
            kind = p106.kind,
            start = p107,
            continuous = p108,
            seed = u51:NextNumber(),
            seedEnd = u51:NextNumber(),
            seedDuration = u51:NextNumber()
        };
        local math_max_ret = math.max(0, EffectMath.Number(source, "EmitCount", 1));
        local math_floor_ret = math.floor(math_max_ret);
        v114.count = math.clamp(math_floor_ret, 0, 10000);
        v114.depth = p109 or 0;
        v114.env = p105;
        v114.parentRecord = p113;

        if p113 then
            p113.offspring = true;
        end;

        local forgeScreen = p106.forgeScreen;
        local finishInline = p106.finishInline;
        local v115 = source.Parent == nil;
        v114.root = p106.root;
        v114.forgeScreen = forgeScreen;
        v114.finishInline = finishInline;
        v114.parentless = v115;
        v114.soundTemplate = p110;
        v114.settings = p111;

        if p106.kind == "Native" and source:IsA("Trail") then
            local v116;

            if Get(source, "EmitDuration") == nil and (Get(source, "EffectDuration") == nil and Get(source, "Duration") == nil) then
                v116 = Get(source, "EmitLifetime") == nil;
            else
                v116 = false;
            end;

            v114.untimed = v116;
        end;

        if p112 then
            table.insert(p112, v114);
            v114.group = p112;
            v114.groupIndex = #p112;
        end;

        v114.duration = duration(v114);
        local source2 = v114.source;
        local v117;

        if v114.kind == "Native" and (not v114.continuous and source2:IsA("ParticleEmitter")) then
            v117 = source2:IsDescendantOf(workspace);
        else
            v117 = false;
        end;

        v114.direct = v117;
        local v118 = not v114.direct and borrows(v114);
        v114.borrowed = v118;
        local v119;

        if v114.direct or v114.borrowed then
            v119 = u32;
        else
            v119 = LiveSource.Shared(source);
        end;

        v114.watcher = v119;
        table.insert(u47, v114);
        table.insert(p105.records, v114);

        if not p108 then
            local v120;

            if p106.forgeScreen then
                v120 = true;
            elseif p106.kind == "Tween" then
                v120 = not p106.source:HasTag("AttributeTweener");

                if v120 then
                    local v121 = Get(p106.source, "EffectDuration") ~= nil;
                    v120 = not v121;
                end;
            else
                v120 = false;
            end;

            if v120 then
                u53[source] = (u53[source] or 0) + 1;
                v114.locked = true;
            end;
        end;

        if v114.kind == "Spin" then
            EffectAnimator.ReserveSpin(v114);
        end;

        if v114.kind == "Shockwave" and EffectCrater.Prepare then
            EffectCrater.Prepare(v114);
        end;

        return v114;
    end;

    local function scheduleSound(p122, p123, p124, p125, p126, p127, p128) -- Line: 567
        -- upvalues: Get (ref), chooseSound (copy), EffectMath (ref), u51 (copy), addRecord (copy), u49 (copy)
        local source = p123.source;

        if not p127 then
            local v129;

            if Get(source, "SoundPoolInheritAttributes") == true then
                v129 = chooseSound(source) or nil;
            else
                v129 = nil;
            end;

            p127 = {
                settings = v129 or source,
                choice = v129
            };
        end;

        local settings = p127.settings;
        local math_max_ret = math.max(0, EffectMath.Number(settings, "EmitCount", 1));
        local math_floor_ret = math.floor(math_max_ret);
        local math_clamp_ret = math.clamp(math_floor_ret, 0, 10000);
        local math_max_ret2 = math.max(0, EffectMath.Number(settings, "RepeatCount", 1));
        local math_floor_ret2 = math.floor(math_max_ret2);
        local math_clamp_ret2 = math.clamp(math_floor_ret2, 0, 10000);

        if math_clamp_ret == 0 or math_clamp_ret2 == 0 then
            return;
        end;

        local v130 = u51:NextNumber();
        local Finite = EffectMath.Finite;
        local v131 = EffectMath.Sample(Get(settings, "EmitInterval"), 0, 0, v130);
        local math_max_ret3 = math.max(0, Finite(v131, 0));
        local v132 = u51:NextNumber();
        local Finite2 = EffectMath.Finite;
        local v133 = EffectMath.Sample(Get(settings, "RepeatInterval"), 0, 0, v132);
        local math_max_ret4 = math.max(0, Finite2(v133, 0));

        if p125 and (math_clamp_ret == 1 and (math_clamp_ret2 == 1 and (math_max_ret3 == 0 and math_max_ret4 == 0))) then
            addRecord(p122, p123, p124, true, p126, p127.choice or chooseSound(source), settings, nil, p128);

            return;
        end;

        local v134 = p124;
        local v135 = false;

        for i = 1, math_clamp_ret do
            local v136 = p127.choice or chooseSound(source);

            for i2 = 1, math_clamp_ret2 do
                if not addRecord(p122, p123, v134, false, p126, v136, settings, nil, p128) then
                    v135 = true;
                    break;
                end;

                local v137;

                if i2 < math_clamp_ret2 then
                    local v138 = u51:NextNumber();
                    local Finite3 = EffectMath.Finite;
                    local v139 = EffectMath.Sample(Get(settings, "RepeatInterval"), 0, 0, v138);
                    v134 = v134 + math.max(0, Finite3(v139, 0));
                    v137 = i2;
                else
                    v137 = i2;
                end;
            end;

            if v135 then
                break;
            end;

            if i < math_clamp_ret then
                local v140 = u51:NextNumber();
                local Finite3 = EffectMath.Finite;
                local v141 = EffectMath.Sample(Get(settings, "EmitInterval"), 0, 0, v140);
                v134 = v134 + math.max(0, Finite3(v141, 0));
            end;
        end;

        if p125 then
            local v142 = {
                kind = "sound",
                continuous = true,
                source = source,
                entry = p123,
                start = p124,
                next = v134 + math.max(0.01, math_max_ret3, math_max_ret4),
                env = p122,
                depth = p126,
                parentRecord = p128
            };

            if p128 then
                p128.offspring = true;
            end;

            table.insert(u49, v142);
            table.insert(p122.schedules, v142);
        end;
    end;

    local function copies(p143) -- Line: 620
        -- upvalues: u29 (ref), EffectMath (ref), Get (ref)
        local kind = p143.kind;

        if kind == "Native" or (kind == "Shockwave" or kind == "Spin") then
            return 1;
        end;

        if kind == "AfterImage" or (kind == "OutlineRim" or (kind == "Hide" or kind == "MeshTrail")) then
            return 1;
        end;

        local v144 = u29[kind];

        if v144 then
            local math_max_ret = math.max(0, EffectMath.Number(p143.source, "EmitCount", v144.EmitCount));
            local math_floor_ret = math.floor(math_max_ret);

            return math.clamp(math_floor_ret, 0, 10000);
        end;

        if p143.forgeScreen or (kind == "Tween" or (kind == "Randomizer" or kind == "CameraShake")) and Get(p143.source, "EffectDuration") == nil then
            return 1;
        end;

        local math_max_ret = math.max(0, EffectMath.Number(p143.source, "EmitCount", 1));
        local math_floor_ret = math.floor(math_max_ret);

        return math.clamp(math_floor_ret, 0, 10000);
    end;

    local u145 = setmetatable({}, {
        __mode = "k"
    });

    local function tweenSwitched(p146) -- Line: 641
        -- upvalues: EffectAnimator (ref)
        local v147 = {};

        for _, v in p146 do
            local source = v.source;

            if v.kind == "Tween" and (source.Name == "Enabled" and not source:HasTag("AttributeTweener")) then
                local v148 = EffectAnimator.Target(source);

                if v148 and v148:IsA("Light") then
                    v147[v148] = true;
                end;
            end;
        end;

        return v147;
    end;

    u55 = function(p149, p150, p151, p152, p153, p154) -- Line: 654
        -- upvalues: u52 (ref), EffectRegistry (ref), tweenSwitched (copy), u53 (copy), u28 (ref), Get (ref), environment (copy), u46 (ref), addRecord (copy), spawn (copy), EffectAnimator (ref), report (copy), remove (copy), made (ref), Attributes (ref), RunService (ref), chooseSound (copy), EffectMath (ref), scheduleSound (copy), copies (copy), u29 (ref), u145 (copy), u49 (copy)
        assert(not u52, "VoidEmitter playback is closed");
        local v155 = EffectRegistry.List(p149);
        local v156 = tweenSwitched(v155);
        local v157 = {};

        for _, v in v155 do
            if v.forgeScreen and u53[v.source] then
                table.insert(v157, v.source);
            end;
        end;

        local v158 = {};

        if p150 then
            for _, v in v155 do
                if u28[v.kind] or v.kind == "Shockwave" then
                    v158[v.source] = true;
                end;
            end;
        end;

        for i = #v155, 1, -1 do
            local v159 = v155[i];
            local source = v159.source;
            local v160 = v156[source];

            if not v160 then
                if v159.kind == "Randomizer" then
                    local v161 = Get(v159.source, "EffectDuration") ~= nil;
                    v160 = not v161;
                else
                    v160 = false;
                end;

                if v160 then
                    if source.Parent == nil then
                        v160 = false;
                    else
                        v160 = v158[source.Parent] == true;
                    end;
                end;
            end;

            local v162;

            if v160 then
                v162 = i;
            else
                v162 = i;

                for _, v in v157 do
                    if source == v or source:IsDescendantOf(v) then
                        v160 = true;
                        break;
                    end;
                end;
            end;

            if v160 then
                table.remove(v155, v162);
            end;
        end;

        for _, v in v155 do
            v.ownerSource = p153 or v.source;
        end;

        local v163 = p151 or environment();
        local v164 = u46.clock and u46.clock() or os.clock();

        for _, v in v155 do
            local v165;

            if v.kind == "Randomizer" then
                local v166 = Get(v.source, "EffectDuration") ~= nil;
                v165 = not v166;
            else
                v165 = false;
            end;

            if v165 then
                local u167 = addRecord(v163, v, v164, false, p152, nil, nil, nil, p154);

                if u167 then
                    local success, result = pcall(function() -- Line: 699
                        -- upvalues: spawn (ref), u167 (copy), EffectAnimator (ref)
                        spawn(u167);
                        EffectAnimator.Update(u167, 0, false, 0);
                    end);

                    if not success then
                        report(u167, result);
                        remove(u167);
                    end;
                end;
            end;
        end;

        for _, v in v155 do
            local source = v.source;
            local kind = v.kind;
            local v168;

            if v.kind == "Randomizer" then
                local v169 = Get(v.source, "EffectDuration") ~= nil;
                v168 = not v169;
            else
                v168 = false;
            end;

            if not (v168 or p150 and kind == "Shockwave") then
                local v170, v171, v172, v173, v174, v175, v176, v177, v178, v179, v180, v181, v182, v183, v184, v185, v186, v187, v188;
                local v189 = 0;

                while true do
                    if v189 == 0 then
                        v189 = -1;
                        v170 = u28[kind] == true;

                        if v170 and not (p150 or (not Get(source, "Enabled") or made(source))) then
                            Attributes.Set(source, "Enabled", false);
                        end;

                        if p150 or kind ~= "Tween" then
                            v189 = 5;
                            continue;
                        end;

                        local v190;

                        if v.forgeScreen then
                            v190 = true;
                        elseif v.kind == "Tween" then
                            v190 = not v.source:HasTag("AttributeTweener");

                            if v190 then
                                local v191 = Get(v.source, "EffectDuration") ~= nil;
                                v190 = not v191;
                            end;
                        else
                            v190 = false;
                        end;

                        if not (v190 and u53[source]) then
                            v189 = 1;
                            continue;
                        end;

                        v189 = 4;
                        continue;
                    elseif v189 == 1 then
                        v189 = -1;

                        if kind == "Native" then
                            v189 = 3;
                            continue;
                        end;

                        v189 = 2;
                        continue;
                    elseif v189 == 2 then
                        v189 = -1;

                        if source:IsA("Sound") then
                            if Get(source, "SoundPoolInheritAttributes") == true then
                                v178 = chooseSound(source) or nil;
                            else
                                v178 = nil;
                            end;

                            v174 = {
                                settings = v178 or source,
                                choice = v178
                            } or nil;
                        else
                            v174 = nil;
                        end;

                        v175 = u46.clock and u46.clock() or os.clock();

                        if v174 then
                            v173 = v174.settings or source;
                        else
                            v173 = source;
                        end;

                        v182 = v175 + math.max(0, EffectMath.Number(v173, "EmitDelay", 0));

                        if v174 then
                            scheduleSound(v163, v, v182, p150, p152, v174, p154);
                        else
                            v185 = copies(v);
                            v176 = u29[kind];

                            if math.max(0, EffectMath.Number(source, "EmitDuration", 0)) > 0 then
                                v183 = v176 ~= nil and true or (source:HasTag("ConstantVFX") or made(source));
                            else
                                v183 = false;
                            end;

                            if v170 and not (p150 or (v183 or (kind == "Mesh" or math.max(0, EffectMath.Number(source, "EmitDuration", 0)) <= 0))) then
                                if not u145[source] then
                                    u145[source] = true;
                                    warn(("VoidEmitter: %s needs a ConstantVFX tag (or EmitDuration 0)"):format(source:GetFullName()));
                                end;
                            else
                                v180 = not p150 and kind ~= "Scatter" and {} or nil;

                                if v170 and (p150 or v183) then
                                    v184 = {
                                        source = source,
                                        entry = v,
                                        start = v182,
                                        continuous = p150,
                                        env = v163,
                                        depth = p152,
                                        parentRecord = p154
                                    };

                                    if p154 then
                                        p154.offspring = true;
                                    end;

                                    if v176 then
                                        v184.copyStream = v176;
                                        v184.rate = math.max(0, EffectMath.Number(source, "Rate", v176.Rate));

                                        if v184.rate <= 0 then
                                            v184.next = (1 / 0);
                                        elseif p150 then
                                            v184.next = v182;
                                        else
                                            v184.next = v182 + 1 / v184.rate;
                                        end;

                                        if not p150 then
                                            v179 = v;

                                            for v186 = 1, v185 do
                                                addRecord(v163, v179, v182, false, p152, nil, nil, v180, p154).stream = v184;
                                                v188 = v186;
                                            end;
                                        end;
                                    end;

                                    table.insert(u49, v184);
                                    table.insert(v163.schedules, v184);
                                else
                                    v181 = v;

                                    for v177 = 1, v185 do
                                        v171 = addRecord;

                                        if p150 then
                                            v172 = not v170;
                                        else
                                            v172 = p150;
                                        end;

                                        v171(v163, v181, v182, v172, p152, nil, nil, v180, p154);
                                        v187 = v177;
                                    end;
                                end;
                            end;
                        end;

                        v189 = 4;
                        continue;
                    elseif v189 == 3 then
                        v189 = -1;

                        if not (source:IsA("Trail") and source.Enabled) then
                            if not source:IsA("ParticleEmitter") or p150 then
                                v189 = 2;
                                continue;
                            end;

                            if not RunService:IsRunning() or Get(source, "EmitCount") ~= nil then
                                if source.Enabled then
                                    source.Enabled = false;
                                end;

                                if source:IsA("Sound") then
                                    if Get(source, "SoundPoolInheritAttributes") == true then
                                        v178 = chooseSound(source) or nil;
                                    else
                                        v178 = nil;
                                    end;

                                    v174 = {
                                        settings = v178 or source,
                                        choice = v178
                                    } or nil;
                                else
                                    v174 = nil;
                                end;

                                v175 = u46.clock and u46.clock() or os.clock();

                                if v174 then
                                    v173 = v174.settings or source;
                                else
                                    v173 = source;
                                end;

                                v182 = v175 + math.max(0, EffectMath.Number(v173, "EmitDelay", 0));

                                if v174 then
                                    scheduleSound(v163, v, v182, p150, p152, v174, p154);
                                else
                                    v185 = copies(v);
                                    v176 = u29[kind];

                                    if math.max(0, EffectMath.Number(source, "EmitDuration", 0)) > 0 then
                                        v183 = v176 ~= nil and true or (source:HasTag("ConstantVFX") or made(source));
                                    else
                                        v183 = false;
                                    end;

                                    if v170 and not (p150 or (v183 or (kind == "Mesh" or math.max(0, EffectMath.Number(source, "EmitDuration", 0)) <= 0))) then
                                        if not u145[source] then
                                            u145[source] = true;
                                            warn(("VoidEmitter: %s needs a ConstantVFX tag (or EmitDuration 0)"):format(source:GetFullName()));
                                        end;
                                    else
                                        v180 = not p150 and kind ~= "Scatter" and {} or nil;

                                        if v170 and (p150 or v183) then
                                            v184 = {
                                                source = source,
                                                entry = v,
                                                start = v182,
                                                continuous = p150,
                                                env = v163,
                                                depth = p152,
                                                parentRecord = p154
                                            };

                                            if p154 then
                                                p154.offspring = true;
                                            end;

                                            if v176 then
                                                v184.copyStream = v176;
                                                v184.rate = math.max(0, EffectMath.Number(source, "Rate", v176.Rate));

                                                if v184.rate <= 0 then
                                                    v184.next = (1 / 0);
                                                elseif p150 then
                                                    v184.next = v182;
                                                else
                                                    v184.next = v182 + 1 / v184.rate;
                                                end;

                                                if not p150 then
                                                    v179 = v;

                                                    for v186 = 1, v185 do
                                                        addRecord(v163, v179, v182, false, p152, nil, nil, v180, p154).stream = v184;
                                                        v188 = v186;
                                                    end;
                                                end;
                                            end;

                                            table.insert(u49, v184);
                                            table.insert(v163.schedules, v184);
                                        else
                                            v181 = v;

                                            for v177 = 1, v185 do
                                                v171 = addRecord;

                                                if p150 then
                                                    v172 = not v170;
                                                else
                                                    v172 = p150;
                                                end;

                                                v171(v163, v181, v182, v172, p152, nil, nil, v180, p154);
                                                v187 = v177;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        v189 = 4;
                        continue;
                    elseif v189 == 4 then
                        v189 = -1;
                        v189 = 6;
                        continue;
                    elseif v189 == 5 then
                        v189 = -1;

                        if kind ~= "Native" then
                            v189 = 2;
                            continue;
                        end;

                        if not (source:IsA("Trail") and source.Enabled) then
                            if not source:IsA("ParticleEmitter") or p150 then
                                v189 = 2;
                                continue;
                            end;

                            if not RunService:IsRunning() or Get(source, "EmitCount") ~= nil then
                                if source.Enabled then
                                    source.Enabled = false;
                                end;

                                if source:IsA("Sound") then
                                    if Get(source, "SoundPoolInheritAttributes") == true then
                                        v178 = chooseSound(source) or nil;
                                    else
                                        v178 = nil;
                                    end;

                                    v174 = {
                                        settings = v178 or source,
                                        choice = v178
                                    } or nil;
                                else
                                    v174 = nil;
                                end;

                                v175 = u46.clock and u46.clock() or os.clock();

                                if v174 then
                                    v173 = v174.settings or source;
                                else
                                    v173 = source;
                                end;

                                v182 = v175 + math.max(0, EffectMath.Number(v173, "EmitDelay", 0));

                                if v174 then
                                    scheduleSound(v163, v, v182, p150, p152, v174, p154);
                                else
                                    v185 = copies(v);
                                    v176 = u29[kind];

                                    if math.max(0, EffectMath.Number(source, "EmitDuration", 0)) > 0 then
                                        v183 = v176 ~= nil and true or (source:HasTag("ConstantVFX") or made(source));
                                    else
                                        v183 = false;
                                    end;

                                    if v170 and not (p150 or (v183 or (kind == "Mesh" or math.max(0, EffectMath.Number(source, "EmitDuration", 0)) <= 0))) then
                                        if not u145[source] then
                                            u145[source] = true;
                                            warn(("VoidEmitter: %s needs a ConstantVFX tag (or EmitDuration 0)"):format(source:GetFullName()));
                                        end;
                                    else
                                        v180 = not p150 and kind ~= "Scatter" and {} or nil;

                                        if v170 and (p150 or v183) then
                                            v184 = {
                                                source = source,
                                                entry = v,
                                                start = v182,
                                                continuous = p150,
                                                env = v163,
                                                depth = p152,
                                                parentRecord = p154
                                            };

                                            if p154 then
                                                p154.offspring = true;
                                            end;

                                            if v176 then
                                                v184.copyStream = v176;
                                                v184.rate = math.max(0, EffectMath.Number(source, "Rate", v176.Rate));

                                                if v184.rate <= 0 then
                                                    v184.next = (1 / 0);
                                                elseif p150 then
                                                    v184.next = v182;
                                                else
                                                    v184.next = v182 + 1 / v184.rate;
                                                end;

                                                if not p150 then
                                                    v179 = v;

                                                    for v186 = 1, v185 do
                                                        addRecord(v163, v179, v182, false, p152, nil, nil, v180, p154).stream = v184;
                                                        v188 = v186;
                                                    end;
                                                end;
                                            end;

                                            table.insert(u49, v184);
                                            table.insert(v163.schedules, v184);
                                        else
                                            v181 = v;

                                            for v177 = 1, v185 do
                                                v171 = addRecord;

                                                if p150 then
                                                    v172 = not v170;
                                                else
                                                    v172 = p150;
                                                end;

                                                v171(v163, v181, v182, v172, p152, nil, nil, v180, p154);
                                                v187 = v177;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        v189 = 6;
                        continue;
                    elseif v189 == 6 then
                        v189 = -1;
                        break;
                    else
                        break;
                    end;
                end;
            end;
        end;

        return v163;
    end;

    u56 = function(p192, p193, p194, p195, p196) -- Line: 796
        -- upvalues: made (ref), clean (ref), EffectMath (ref), u50 (ref), u55 (ref), report (copy)
        if p192.depth >= 8 then
            p192.env.NestedLimitReached = true;

            return nil;
        end;

        if not p193 then
            if p192.finishInline then
                return nil;
            end;

            p193 = p192.template or p192.fromPart or (p192.source:IsA("BasePart") and p192.source or p192.source:FindFirstChildWhichIsA("BasePart"));

            if p193 then
                p193 = p193:FindFirstChild("EmitOnFinish");
            end;

            if not (p193 or p192.kind == "Mesh" and not made(p192.source)) then
                p193 = p192.source:FindFirstChild("EmitOnFinish");
            end;
        end;

        if not (p193 and (p193:IsA("Folder") and #p193:GetChildren() ~= 0)) then
            return nil;
        end;

        local v197 = p193:Clone();
        assert(v197, "Make EmitOnFinish Archivable");
        clean(v197);

        if not (p196 and p196.Parent) then
            local v198 = p194 or p192.finishCFrame;

            if not v198 then
                local visual = p192.visual;

                if not visual then
                    if p192.kind == "Spin" then
                        visual = p192.source or nil;
                    else
                        visual = nil;
                    end;
                end;

                if visual and visual:IsA("BasePart") then
                    v198 = visual.CFrame;
                elseif visual and visual:IsA("Model") then
                    v198 = visual:GetPivot();
                else
                    v198 = nil;
                end;
            end;

            local v199 = v198 or (p192.origin or EffectMath.Frame(p192.source));
            p196 = Instance.new("Part");
            p196.Name = "VoidEmitter_FinishOrigin";
            p196.Anchored = true;
            p196.Transparency = 1;
            p196.Size = p195 or Vector3.new(1, 1, 1);
            p196.CanCollide = false;
            p196.CanQuery = false;
            p196.CanTouch = false;
            p196.Archivable = false;
            p196.CFrame = v199;

            if not u50 then
                u50 = Instance.new("Folder");
                u50.Name = "VoidEmitter_NativePreview";
                u50.Archivable = false;
                u50.Parent = workspace.Terrain;
            end;

            p196.Parent = u50;
            table.insert(p192.env.containers, p196);
        end;

        local Children = v197:GetChildren();

        for _, v in Children do
            v.Parent = p196;
        end;

        v197:Destroy();

        if p192.depth >= 8 then
            p192.env.NestedLimitReached = true;

            return p196;
        end;

        local success, result = pcall(u55, Children, false, p192.env, p192.depth + 1, p192.ownerSource, p192);

        if success then
            return p196;
        end;

        report(p192, result);

        return p196;
    end;

    local function finishChildren(p200) -- Line: 843
        -- upvalues: u56 (ref)
        if p200.finishPlayed then
            return;
        end;

        p200.finishPlayed = true;
        u56(p200);
    end;

    local function u202(p201) -- Line: 850
        -- upvalues: u56 (ref), remove (copy)
        if p201.finished then
            return;
        end;

        p201.finished = true;

        if not p201.finishPlayed then
            p201.finishPlayed = true;
            u56(p201);
        end;

        remove(p201);
    end;

    local function holding(p203) -- Line: 861
        for _, v in p203.env.records do
            if v.parentRecord == p203 and not (v.dead or (v.kind == "Randomizer" or v.kind == "Native" and v.source:IsA("Trail"))) then
                return true;
            end;
        end;

        for _, v in p203.env.schedules do
            if v.parentRecord == p203 and not v.dead then
                return true;
            end;
        end;

        return false;
    end;

    local function company(p204) -- Line: 879
        for _, v in p204.env.records do
            if v ~= p204 and not (v.dead or (v.kind == "Randomizer" or v.untimed)) then
                local parentRecord = p204.parentRecord;

                while parentRecord and parentRecord ~= v do
                    parentRecord = parentRecord.parentRecord;
                end;

                if parentRecord == nil then
                    return true;
                end;
            end;
        end;

        for _, v in p204.env.schedules do
            if not v.dead then
                return true;
            end;
        end;

        return false;
    end;

    local function beamTween(p205, p206, p207, p208, p209) -- Line: 900
        -- upvalues: EffectMath (ref), Get (ref)
        local source = p205.source;
        local v210 = EffectMath.Names(p206);
        local v211 = EffectMath.Sample(Get(source, v210.Start), 0, p207, p205.seed);
        local v212 = EffectMath.Sample(Get(source, v210.End), 1, p208, p205.seedEnd);

        return v211 == v212 and {
            value = v211
        } or {
            from = v211,
            to = v212,
            duration = Get(source, v210.Duration),
            ease = EffectMath.Easer(Get(source, v210.Curve), source, p206, EffectMath.OUT_CUBIC),
            elapsed = p209
        };
    end;

    local function beamValue(p213, p214) -- Line: 916
        -- upvalues: EffectMath (ref)
        if p214.value ~= nil then
            return p214.value;
        end;

        local v215;

        if p214.elapsed then
            v215 = p213.elapsed;
        else
            v215 = p213.age;
        end;

        local v216 = v215 / math.max(0.001, EffectMath.Finite(p214.duration, p213.duration));

        return p214.from + (p214.to - p214.from) * p214.ease(v216);
    end;

    local function beamDriven(p217, p218) -- Line: 924
        -- upvalues: Driven (ref)
        return Driven.Is(p217.source, p218, true) or Driven.Is(p217.visual, p218, true);
    end;

    local function beamSet(p219, p220, p221, p222) -- Line: 928
        -- upvalues: Driven (ref)
        if Driven.Is(p219.source, p220, true) or Driven.Is(p219.visual, p220, true) or not p222 and p219.written[p220] == p221 then
            return;
        end;

        p219.visual[p220] = p221;
        p219.written[p220] = p221;
    end;

    local function beamCurve(p223, p224, p225) -- Line: 936
        -- upvalues: EffectMath (ref), Get (ref), beamTween (copy)
        local v226 = EffectMath.Names(p224);
        local v227 = Get(p223.source, v226.Start);
        local v228 = Get(p223.source, v226.End);

        if v227 == nil then
            v227 = p225[p224];
        end;

        if v228 == nil then
            v228 = p225[p224];
        end;

        return v227 == v228 and {
            value = p225[p224]
        } or beamTween(p223, p224, p225[p224], p225[p224]);
    end;

    local function beamPlan(p229, p230, p231) -- Line: 951
        -- upvalues: EffectMath (ref), beamTween (copy), beamCurve (copy)
        local source = p229.source;
        local v232 = EffectMath.Number(source, "Speed_Start", 1);
        local v233 = EffectMath.Number(source, "Speed_End", 1);

        return {
            Width0 = beamTween(p229, "Width0", EffectMath.Number(source, "StartWidth0", p230.Width0), EffectMath.Number(source, "Width0", p230.Width0)),
            Width1 = beamTween(p229, "Width1", EffectMath.Number(source, "StartWidth1", p230.Width1), EffectMath.Number(source, "Width1", p230.Width1)),
            CurveSize0 = beamCurve(p229, "CurveSize0", p230),
            CurveSize1 = beamCurve(p229, "CurveSize1", p230),
            TextureSpeed = beamTween(p229, "Speed_Texture", p231.TextureSpeed, p231.TextureSpeed, true),
            TextureLength = beamTween(p229, "Length_Texture", p231.TextureLength, p231.TextureLength),
            LengthScale = beamTween(p229, "Length_Scale", 1, 1),
            TransparencyScale = beamTween(p229, "Transparency_Scale", 1, EffectMath.Number(source, "EndTransparencyScale", 1)),
            transparency = p231.Transparency.Keypoints,
            ramp = v232 == v233 and 0 or EffectMath.Number(source, "Speed_Duration", 0.1)
        };
    end;

    local function nativeStep(p234, p235, p236) -- Line: 967
        -- upvalues: u33 (ref), EffectMath (ref), LiveSource (ref), Driven (ref), EffectAnimator (ref), beamPlan (copy), beamValue (copy), EffectFlipbook (ref), u56 (ref), holding (copy), company (copy)
        local source = p234.source;
        local visual = p234.visual;

        if p234.direct then
            local v237 = u33[source];
            local v238;

            if v237 == nil then
                v238 = false;
            else
                v238 = v237.record == p234;
            end;

            if p234.timed and (v238 and p234.age <= p234.span + 0.05) then
                local source2 = p234.source;
                local v239 = u33[source2];
                local v240;

                if v239 then
                    v240 = v239.base;
                else
                    v240 = source2.TimeScale;
                end;

                local v241 = EffectMath.Animated(source2, "TimeScale", p234.age, 0.1, v240, p234.seed, EffectMath.OUT_CUBIC, v240);
                local math_clamp_ret = math.clamp(v241, 0, 1);

                if p234.timeScaleSet ~= math_clamp_ret then
                    source.TimeScale = math_clamp_ret;
                    p234.timeScaleSet = math_clamp_ret;
                end;
            end;

            if not p234.stopAt then
                if p234.lit and (p234.age < p234.duration and not (p234.stopEmission or p234.closed)) then
                    return false;
                end;

                p234.stopAt = p234.age;

                if p234.lit and v238 then
                    source.Enabled = false;
                end;
            end;

            return not (p234.parentRecord or p234.timed and p234.age <= p234.span + 0.05 or source:FindFirstChild("EmitOnFinish")) and true or p234.age >= p234.stopAt + source.Lifetime.Max / math.max(0.01, source.TimeScale);
        end;

        local v242 = p234.settings or source;
        local v243 = p234.soundTemplate or source;
        local holder = p234.holder;

        if holder and p234.holderFollows ~= false then
            holder.CFrame = EffectMath.Frame(source.Parent);

            if p234.parentPart and p234.parentPart.Parent then
                holder.Size = p234.parentPart.Size;
            end;
        end;

        if p235 then
            LiveSource.Copy(v243, visual);

            if not source:IsA("Sound") and source.Enabled ~= p234.sourceEnabled then
                p234.enabledOverride = source.Enabled;
                p234.sourceEnabled = source.Enabled;
            end;

            if source:IsA("Sound") then
                for _, v in { "Volume", "PlaybackSpeed", "RollOffMaxDistance", "RollOffMinDistance", "RollOffMode", "EmitterSize" } do
                    visual[v] = v243[v];
                end;
            end;
        end;

        for i, v in p234.attachments or {} do
            local v244 = source[i];

            if v244 then
                v.WorldCFrame = v244.WorldCFrame;
            end;
        end;

        local v245 = p234.age >= p234.duration;
        local v246 = 0;

        if source:IsA("Beam") then
            local v247 = p234.written or {};
            p234.written = v247;
            local own2 = p234.own;

            if not (own2 and (not p235 or (p234.rescaled or Driven.Scaling(source)))) then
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
                p234.own = own2;
            end;

            local plan = p234.plan;

            if not plan or p235 then
                local v248;

                if p234.borrowed then
                    v248 = own2;
                else
                    v248 = source;
                end;

                plan = beamPlan(p234, own2, v248);
                p234.plan = plan;
            end;

            local v249 = EffectAnimator.ScaleOf(source) / own2.scale;
            local v250 = beamValue(p234, plan.Width0) * v249;

            if not (Driven.Is(p234.source, "Width0", true) or Driven.Is(p234.visual, "Width0", true) or not p235 and p234.written.Width0 == v250) then
                p234.visual.Width0 = v250;
                p234.written.Width0 = v250;
            end;

            local v251 = beamValue(p234, plan.Width1) * v249;

            if not (Driven.Is(p234.source, "Width1", true) or Driven.Is(p234.visual, "Width1", true) or not p235 and p234.written.Width1 == v251) then
                p234.visual.Width1 = v251;
                p234.written.Width1 = v251;
            end;

            local v252 = beamValue(p234, plan.CurveSize0) * v249;

            if not (Driven.Is(p234.source, "CurveSize0", true) or Driven.Is(p234.visual, "CurveSize0", true) or not p235 and p234.written.CurveSize0 == v252) then
                p234.visual.CurveSize0 = v252;
                p234.written.CurveSize0 = v252;
            end;

            local v253 = beamValue(p234, plan.CurveSize1) * v249;

            if not (Driven.Is(p234.source, "CurveSize1", true) or Driven.Is(p234.visual, "CurveSize1", true) or not p235 and p234.written.CurveSize1 == v253) then
                p234.visual.CurveSize1 = v253;
                p234.written.CurveSize1 = v253;
            end;

            local v254 = beamValue(p234, plan.TextureSpeed) * (p234.speed or 1);

            if not (Driven.Is(p234.source, "TextureSpeed", true) or Driven.Is(p234.visual, "TextureSpeed", true) or not p235 and p234.written.TextureSpeed == v254) then
                p234.visual.TextureSpeed = v254;
                p234.written.TextureSpeed = v254;
            end;

            local v255 = beamValue(p234, plan.TextureLength);

            if not (Driven.Is(p234.source, "TextureLength", true) or Driven.Is(p234.visual, "TextureLength", true) or not p235 and p234.written.TextureLength == v255) then
                p234.visual.TextureLength = v255;
                p234.written.TextureLength = v255;
            end;

            local v256 = beamValue(p234, plan.LengthScale);

            if v256 ~= 1 then
                local Attachment0 = visual.Attachment0;
                local Attachment1 = visual.Attachment1;
                local v257 = (Attachment0.WorldPosition + Attachment1.WorldPosition) * 0.5;
                Attachment0.WorldPosition = v257 + (Attachment0.WorldPosition - v257) * v256;
                Attachment1.WorldPosition = v257 + (Attachment1.WorldPosition - v257) * v256;
            end;

            local v258 = beamValue(p234, plan.TransparencyScale);

            if not (Driven.Is(p234.source, "Transparency", true) or Driven.Is(p234.visual, "Transparency", true) or not p235 and v247.scale == v258) then
                v247.scale = v258;
                local v259 = {};

                for _, v in plan.transparency do
                    local Value = v.Value;
                    table.insert(v259, NumberSequenceKeypoint.new(v.Time, v258 > 1 and Value + (1 - Value) * (v258 - 1) or Value * v258, v.Envelope));
                end;

                visual.Transparency = NumberSequence.new(v259);
            end;

            EffectFlipbook.Apply(source, visual, p234.age, p234.duration);
            local math_max_ret = math.max(p234.duration, EffectFlipbook.Length(source, p234.duration));

            if p234.continuous or math_max_ret > p234.age and ((p234.speed or 1) > 0 or p234.elapsed < plan.ramp) then
                v245 = false;
            else
                if not p234.finishPlayed then
                    p234.finishPlayed = true;
                    u56(p234);
                end;

                v245 = not holding(p234);
            end;
        elseif source:IsA("Trail") then
            EffectFlipbook.Apply(source, visual, p234.age, p234.duration);
            v246 = source.Lifetime;

            if p234.untimed and not p234.stopAt then
                if company(p234) then
                    p234.company = true;
                    v245 = false;
                else
                    v245 = p234.company == true and true or p234.age >= p234.duration;
                end;
            end;
        elseif source:IsA("ParticleEmitter") then
            local v260 = EffectMath.Animated(source, "TimeScale", p234.age, 0.1, source.TimeScale, p234.seed, EffectMath.OUT_CUBIC, source.TimeScale);
            visual.TimeScale = math.clamp(v260, 0, 1);
            v246 = source.Lifetime.Max / math.max(0.01, visual.TimeScale);
        elseif source:IsA("Sound") then
            local math_max_ret = math.max(0, EffectMath.Number(v242, "EmitDuration", 0));
            local continuous = p234.continuous;

            if not continuous then
                continuous = v243.Looped;

                if continuous then
                    if math_max_ret > 0 then
                        continuous = not p234.stopEmission;
                    else
                        continuous = false;
                    end;
                end;
            end;

            visual.Looped = continuous;
            local v261 = visual.TimeLength > 0 and visual.TimeLength or p234.duration;
            local v262 = EffectMath.Animated(v242, "Speed", p234.age, v261, v243.PlaybackSpeed, p234.seed, EffectMath.OUT_CUBIC, v243.PlaybackSpeed);
            local math_clamp_ret = math.clamp(v262, 0, 20);
            p234.audio = (p234.audio or 0) + (p236 or 0) * math_clamp_ret;
            visual.PlaybackSpeed = math_clamp_ret;
            local v263 = EffectMath.Animated(v242, "Volume", p234.audio, v261, v243.Volume, p234.seed, EffectMath.OUT_CUBIC, v243.Volume);
            visual.Volume = math.clamp(v263, 0, 10);
            local v264 = EffectMath.Animated(v242, "RollOff", p234.audio, v261, v243.RollOffMinDistance, p234.seed, EffectMath.OUT_CUBIC, v243.RollOffMinDistance);
            local math_max_ret2 = math.max(0, visual.RollOffMaxDistance);
            visual.RollOffMinDistance = math.clamp(v264, 0, math_max_ret2);

            if math_max_ret > 0 then
                v245 = math_max_ret <= p234.age;
            else
                v245 = EffectMath.Number(v242, "Speed_Start", v243.PlaybackSpeed) == EffectMath.Number(v242, "Speed_End", v243.PlaybackSpeed) and true or p234.age >= EffectMath.Number(v242, "Speed_Duration", v261);

                if v261 <= p234.audio then
                    v245 = true;
                elseif math_clamp_ret > 0 then
                    v245 = false;
                end;
            end;
        end;

        if p234.stopEmission and source:IsA("ParticleEmitter") then
            visual.Enabled = false;
        end;

        if p234.continuous then
            if p234.enabledOverride ~= nil and not source:IsA("Sound") then
                visual.Enabled = p234.enabledOverride;
            end;

            return false;
        end;

        if v245 or p234.closed then
            p234.stopAt = p234.stopAt or p234.age;
        end;

        if p234.stopAt then
            if source:IsA("Sound") then
                visual:Stop();
            else
                visual.Enabled = false;
            end;
        end;

        local v265;

        if p234.stopAt == nil then
            v265 = false;
        else
            v265 = p234.age >= p234.stopAt + v246;
        end;

        return v265;
    end;

    local function advanceRecord(p266, p267) -- Line: 1162
        -- upvalues: spawn (copy), duration (copy), EffectMath (ref), u31 (ref), EffectAnimator (ref), Driven (ref), nativeStep (copy), u202 (ref), company (copy), u56 (ref)
        if not p266.spawned then
            spawn(p266);
        end;

        p266.elapsed = p266.elapsed + p267;

        if p266.durationStale ~= false then
            p266.duration = duration(p266);
            p266.durationStale = false;
        end;

        local kind = p266.kind;
        local source = p266.source;
        local v268 = 1;

        if kind == "Spin" then
            local v269 = EffectMath.Number(source, "SpinSpeed_Start", 0);
            local v270 = EffectMath.Number(source, "SpinSpeed_End", 1);
            v268 = v269 == v270 and v269 and v269 or EffectMath.Lerp(v269, v270, EffectMath.Curve(source, "SpinSpeed", p266.elapsed / math.max(1e-6, EffectMath.Number(source, "SpinSpeed_Duration", 0.1)), EffectMath.OUT_CUBIC));
        elseif p266.stream and p266.stream.speed then
            v268 = p266.stream.speed;
        elseif kind ~= "Shockwave" and (kind ~= "Native" or source:IsA("Beam")) then
            local v271;

            if kind == "Screen" then
                v271 = false;
            else
                v271 = kind ~= "Randomizer";
            end;

            v268 = (kind == "Native" or kind == "CameraShake") and EffectMath.Number(source, "Speed_Start", 1) == EffectMath.Number(source, "Speed_End", 1) and 1 or EffectMath.Animated(source, "Speed", p266.elapsed, v271 and 0.1 or p266.duration, 1, p266.seed, v271 and EffectMath.OUT_CUBIC or nil, u31[kind] and 1 or nil);
        end;

        if kind == "Mesh" then
            p266.timeScale = EffectAnimator.TimeScale(source, p266.elapsed, p266.seed);
            v268 = v268 * p266.timeScale;
        end;

        local math_clamp_ret = math.clamp(v268, -100, 100);

        if p266.managed or (kind == "Spin" or (kind == "Mesh" or kind == "Native")) then
            math_clamp_ret = math.max(0, math_clamp_ret);
        end;

        p266.speed = math_clamp_ret;

        if not p266.clockStarted then
            p266.clockStarted = true;

            if math_clamp_ret < 0 then
                p266.age = p266.duration;
            end;
        end;

        p266.reverse = math_clamp_ret < 0;
        p266.age = p266.age + p267 * math_clamp_ret;
        local v272 = p266.watcher:Consume();

        if v272 then
            p266.durationStale = true;
        end;

        local v273;

        if p266.poolWatcher then
            v273 = p266.poolWatcher:Consume() or v272;
        else
            v273 = v272 and p266.watcher.Edited and (p266.watcher:Edited() or true) or v272;
        end;

        local v274;

        if p266.watcher.ConsumeMoved == nil then
            v274 = false;
        else
            v274 = p266.watcher:ConsumeMoved();
        end;

        p266.moved = v274;

        if kind == "AfterImage" or kind == "OutlineRim" then
            v273 = p266.watcher:ConsumeDriven() and true or v273;
        end;

        local v275 = kind == "Native" and (Driven.Scaling(source) and p266.watcher:ConsumeDriven()) and true or v273;

        if kind == "Native" and not p266.direct then
            local v276 = EffectAnimator.ScaleOf(source);
            local v277;

            if p266.scaleSeen == nil then
                v277 = false;
            else
                v277 = v276 ~= p266.scaleSeen;
            end;

            p266.rescaled = v277;
            p266.scaleSeen = v276;
            v275 = p266.rescaled and not v275 and true or v275;
        end;

        if p266.kind == "Native" then
            if nativeStep(p266, v275, p267) then
                u202(p266);
            end;
        else
            if kind == "Spin" and p266.still then
                p266.untimed = true;
                local v278;

                if next(p266.trails or {}) == nil then
                    v278 = nil;
                else
                    v278 = company(p266) or nil;
                end;

                p266.company = v278;
            end;

            EffectAnimator.Update(p266, p267 * math_clamp_ret, v275, p267);

            if EffectAnimator.Finished(p266) then
                if p266.continuous then
                    if not p266.finishPlayed then
                        p266.finishPlayed = true;
                        u56(p266);
                    end;

                    EffectAnimator.Remove(p266);
                    p266.holder = nil;
                    p266.map = nil;
                    p266.stack = nil;
                    p266.spawned = false;
                    p266.age = 0;
                    p266.elapsed = 0;
                    p266.clockStarted = false;
                    p266.ready = nil;
                    p266.finishPlayed = nil;
                    p266.managed = nil;

                    return;
                end;

                u202(p266);
            end;
        end;
    end;

    local function streamSpeed(p279, p280) -- Line: 1280
        -- upvalues: EffectMath (ref)
        local source = p279.source;

        if p279.continuous or EffectMath.Number(source, "Speed_Start", 1) == EffectMath.Number(source, "Speed_End", 1) then
            p279.speed = nil;
            p279.ramping = nil;

            return 1;
        end;

        local v281 = p280 - p279.start;
        local math_max_ret = math.max(0, EffectMath.Animated(source, "Speed", v281, 0.1, 1, nil, EffectMath.OUT_CUBIC, 1));
        local v282 = v281 < EffectMath.Number(source, "Speed_Duration", 0.1);
        p279.speed = math_max_ret;
        p279.ramping = v282;

        return math_max_ret;
    end;

    local function sendCopies(p283, p284, p285) -- Line: 1294
        -- upvalues: EffectMath (ref), streamSpeed (copy), addRecord (copy)
        local v286 = math.max(0, EffectMath.Number(p283.source, "Rate", p283.copyStream.Rate)) * streamSpeed(p283, p284);

        if v286 ~= p283.rate then
            local v287 = p283.rate <= 0 and 1 or math.clamp((p283.next - p284) * p283.rate, 0, 1);
            p283.next = v286 <= 0 and (1 / 0) or p284 + v287 / v286;
            p283.rate = v286;
        end;

        local v288 = p285 - 1e-6;
        local v289 = 256;

        while p283.next < v288 and (p283.next <= p284 and v289 > 0) do
            addRecord(p283.env, p283.entry, p284, false, p283.depth, nil, nil, nil, p283.parentRecord).stream = p283;
            p283.next = p283.next + 1 / v286;
            v289 = v289 - 1;
        end;

        local v290;

        if p283.next < v288 then
            v290 = p283.next <= p284;
        else
            v290 = false;
        end;

        return v290;
    end;

    local function step(u291, p292) -- Line: 1312
        -- upvalues: u52 (ref), u46 (ref), u49 (copy), EffectMath (ref), sendCopies (copy), scheduleSound (copy), Get (ref), chooseSound (copy), streamSpeed (copy), copies (copy), addRecord (copy), advanceRecord (copy), report (copy), remove (copy), u47 (copy), spawn (copy), u30 (ref), u48 (copy), u54 (ref), u50 (ref)
        if u52 then
            return;
        end;

        local v293 = p292 or (u46.clock and u46.clock() or os.clock());

        for i = #u49, 1, -1 do
            local v294 = u49[i];
            local v295 = v294.continuous and (1 / 0) or v294.start + math.max(0, EffectMath.Number(v294.source, "EmitDuration", 0));
            local v296 = not v294.dead and v294.source.Parent ~= nil;
            local v297;

            if v296 then
                if v294.copyStream == nil or v294.start > v293 then
                    v297 = false;
                else
                    v297 = sendCopies(v294, v293, v295);
                end;
            else
                v297 = v296;
            end;

            local v298;

            if v296 and (v295 > v293 or v297) then
                if v294.kind == "sound" then
                    if v294.next <= v293 then
                        v294.dead = true;
                        local env = v294.env;
                        local entry = v294.entry;
                        local depth = v294.depth;
                        local source = v294.source;
                        local v299;

                        if Get(source, "SoundPoolInheritAttributes") == true then
                            v299 = chooseSound(source) or nil;
                        else
                            v299 = nil;
                        end;

                        scheduleSound(env, entry, v293, true, depth, {
                            settings = v299 or source,
                            choice = v299
                        }, v294.parentRecord);
                        v298 = i;
                    else
                        v298 = i;
                    end;
                elseif v294.copyStream or v294.start > v293 then
                    v298 = i;
                else
                    local source = v294.source;
                    local v300 = streamSpeed(v294, v293);
                    local math_max_ret = math.max(0, EffectMath.Number(source, "Rate", 5));

                    if math_max_ret > 0 and (v300 > 0 and v293 - (v294.last or (-1 / 0)) > 1 / math_max_ret / v300) then
                        v294.last = v293;
                        local v301 = v294.continuous and v293 and v293 or v293 + math.max(0, EffectMath.Number(source, "EmitDelay", 0));
                        v298 = i;
                        local v302 = {};

                        for i2 = 1, copies(v294.entry) do
                            addRecord(v294.env, v294.entry, v301, false, v294.depth, nil, nil, v302, v294.parentRecord).stream = v294;
                            local _ = i2;
                        end;
                    else
                        v298 = i;
                    end;
                end;
            else
                v294.dead = true;
                table.remove(u49, i);

                if v294.speed then
                    v294.ramping = false;
                    v298 = i;
                else
                    v298 = i;
                end;
            end;
        end;

        local function advance(p303) -- Line: 1351
            -- upvalues: advanceRecord (ref), u291 (copy), report (ref), remove (ref)
            local success, result = pcall(advanceRecord, p303, u291);

            if not success then
                report(p303, result);
                remove(p303);
            end;
        end;

        for i = 1, #u47 do
            local v304 = u47[i];
            local v305;

            if v304.kind == "Spin" and not (v304.spawned or (v304.dead or (not v304.source.Parent or v304.start > v293))) then
                local success, result = pcall(spawn, v304);

                if success then
                    v305 = i;
                else
                    report(v304, result);
                    remove(v304);
                    v305 = i;
                end;
            else
                v305 = i;
            end;
        end;

        local v306 = {};

        for i = 1, #u47 do
            local v307 = u47[i];
            local v308;

            if v307.kind == "Spin" and not (v307.dead or (not v307.source.Parent or v307.start > v293)) then
                v307.pass = v306;
                local success, result = pcall(advanceRecord, v307, u291);

                if success then
                    v308 = i;
                else
                    report(v307, result);
                    remove(v307);
                    v308 = i;
                end;
            else
                v308 = i;
            end;
        end;

        for i = #u47, 1, -1 do
            local v309 = u47[i];
            local v310 = not v309.source.Parent;
            local v311;

            if v310 then
                if u30[v309.kind] == true and v309.source == v309.ownerSource then
                    v311 = v309.spawned == true and true or v309.parentless == true;
                else
                    v311 = false;
                end;
            else
                v311 = v310;
            end;

            local v312;

            if v309.dead or v310 and not v311 then
                remove(v309);
                table.remove(u47, i);
                v312 = i;
            elseif v309.start <= v293 and v309.pass ~= v306 then
                local success, result = pcall(advanceRecord, v309, u291);

                if success then
                    v312 = i;
                else
                    report(v309, result);
                    remove(v309);
                    v312 = i;
                end;
            else
                v312 = i;
            end;
        end;

        for i in u48 do
            local v313 = i;

            for i2 = #i.schedules, 1, -1 do
                local v314;

                if v313.schedules[i2].dead then
                    table.remove(v313.schedules, i2);
                    v314 = i2;
                else
                    v314 = i2;
                end;
            end;

            for i2 = #v313.records, 1, -1 do
                local v315;

                if v313.records[i2].dead then
                    table.remove(v313.records, i2);
                    v315 = i2;
                else
                    v315 = i2;
                end;
            end;

            local v316 = #v313.records > 0;

            if not v316 then
                for _, v in v313.schedules do
                    if not v.dead then
                        v316 = true;
                        break;
                    end;
                end;
            end;

            if not v316 then
                for _, v in v313.containers do
                    v:Destroy();
                end;

                table.clear(v313.containers);
                v313.Finished:finish();
                u48[v313] = nil;
            end;
        end;

        if #u47 == 0 then
            u54 = 600;
        end;

        if #u47 == 0 and u50 then
            u50:Destroy();
            u50 = nil;
        end;
    end;

    local u317;

    if u46.manual then
        u317 = nil;
    else
        u317 = RunService.Heartbeat:Connect(step) or nil;
    end;

    local u325 = {
        Available = function() -- Line: 1425, Name: Available
            -- upvalues: u52 (ref)
            return not u52;
        end,

        Emit = function(p318) -- Line: 1428, Name: Emit
            -- upvalues: u55 (ref)
            return u55(p318, false);
        end,

        Records = u47,
        _Step = step,

        Disable = function(p319, p320) -- Line: 1434, Name: Disable
            -- upvalues: u49 (copy), u47 (copy), release (copy), remove (copy)
            for _, v in u49 do
                local v321 = v;

                for _, v2 in p319 do
                    local v322 = v321.entry.ownerSource or v321.source;

                    if v322 == v2 or v322:IsDescendantOf(v2) then
                        if not p320 or v321.continuous then
                            v321.dead = true;
                        end;

                        break;
                    end;
                end;
            end;

            for _, v in u47 do
                local v323 = v;

                for _, v2 in p319 do
                    local v324 = v323.ownerSource or v323.source;

                    if v324 == v2 or v324:IsDescendantOf(v2) then
                        if p320 then
                            release(v323);
                        else
                            remove(v323);
                        end;

                        break;
                    end;
                end;
            end;
        end
    };

    function u325.Enable(p326) -- Line: 1460
        -- upvalues: u325 (copy), u55 (ref)
        u325.Disable(p326, true);

        return u55(p326, true);
    end;

    function u325.Destroy() -- Line: 1464
        -- upvalues: u52 (ref), u317 (copy), u47 (copy), remove (copy), u48 (copy), u50 (ref), u49 (copy), u53 (copy)
        if u52 then
            return;
        end;

        u52 = true;

        if u317 then
            u317:Disconnect();
        end;

        for _, v in u47 do
            remove(v);
        end;

        for i in u48 do
            local v327 = i;

            for _, v in i.containers do
                v:Destroy();
            end;

            table.clear(v327.containers);
            v327.Finished:finish("Cancelled");
        end;

        if u50 then
            u50:Destroy();
            u50 = nil;
        end;

        table.clear(u47);
        table.clear(u48);
        table.clear(u49);
        table.clear(u53);
    end;

    return u325;
end;

return v1;