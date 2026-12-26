-- ModuleScript: EnabledEffects
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EnabledEffects

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local Playback = require(script.Parent.Playback);
local Targets = require(script.Parent.Targets);
local EffectRegistry = require(script.Parent.EffectRegistry);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local Schema = require(script.Parent.Runtime.Schema);
local EffectScreen = require(script.Parent.EffectScreen);
local u1 = {};
u1.__index = u1;
u1.Tag = "ConstantVFX";
u1.LiveTag = "VoidEmitterLive";
local u2 = {
    Mesh = true,
    Path = true,
    Lightning = true
};
local u3 = {
    Tween = true,
    Randomizer = true,
    CameraShake = true
};

local function settingsOf(p4) -- Line: 21
    local v5 = p4:FindFirstChild("VFXGodSettings") or p4:FindFirstChild("PartIcleProperties");

    if not (v5 and (v5:IsA("Configuration") and v5)) then
        v5 = nil;
    end;

    return v5;
end;

local function copy(p6) -- Line: 26
    -- upvalues: Players (copy)
    local v7 = not p6.Archivable;

    if v7 then
        local v8 = p6:IsA("Model") and Players:GetPlayerFromCharacter(p6);
        v7 = not v8;
    end;

    return v7;
end;

local function playbackCopy(p9) -- Line: 29
    -- upvalues: Players (copy)
    while p9 and (p9 ~= workspace and p9 ~= game) do
        local v10 = not p9.Archivable;

        if v10 then
            local v11 = p9:IsA("Model") and Players:GetPlayerFromCharacter(p9);
            v10 = not v11;
        end;

        if v10 then
            return true;
        end;

        p9 = p9.Parent;
    end;

    return p9 == nil;
end;

local function made(p12) -- Line: 42
    while p12 and p12 ~= game do
        if p12:GetAttribute("VFXGodCreator") ~= nil then
            return true;
        end;

        p12 = p12.Parent;
    end;

    return false;
end;

local function own(p13) -- Line: 55
    -- upvalues: ParticleRuntime (copy), Schema (copy), EffectRegistry (copy), made (copy)
    if ParticleRuntime.IsEmitter(p13) or Schema.IsEffect(p13) then
        return true;
    end;

    if p13:HasTag("AfterImage") or (p13:HasTag("OutlineRim") or (p13:HasTag("Hide") or (p13:HasTag("ColorTint") or p13:HasTag("VFXGodScreen")))) then
        return true;
    end;

    if p13:IsA("Light") or p13:IsA("Trail") then
        if p13:GetAttribute("EffectDuration") ~= nil or (p13:GetAttribute("EmitDuration") ~= nil or p13:GetAttribute("EmitCount") ~= nil) then
            return true;
        end;
    elseif p13:GetAttribute("EffectDuration") ~= nil and (not p13:IsA("Beam") and EffectRegistry.Kind(p13) ~= "Mesh") then
        return true;
    end;

    return made(p13);
end;

local function inOwn(p14) -- Line: 66
    -- upvalues: ParticleRuntime (copy), Schema (copy)
    local Parent = p14.Parent;

    while Parent and Parent ~= game do
        if ParticleRuntime.IsEmitter(Parent) or Schema.IsEffect(Parent) then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

local function switchable(p15, p16) -- Line: 75
    -- upvalues: ParticleRuntime (copy), playbackCopy (copy), EffectScreen (copy), Schema (copy), EffectRegistry (copy), u2 (copy), made (copy), u3 (copy), own (copy)
    if ParticleRuntime.IsEmitter(p15) then
        local v17 = not p16 and not playbackCopy(p15);

        return v17;
    end;

    if EffectScreen.Lockable(p15) then
        local v18 = (not p16 or p15:HasTag("ConstantVFX")) and not playbackCopy(p15);

        return v18;
    end;

    local v19 = p15:HasTag("ConstantVFX");

    if not (v19 or not p16 and p15:GetAttribute("Enabled") ~= nil) then
        return false;
    end;

    if Schema.IsEffect(p15) then
        local v20 = not p16;

        if v20 then
            if p15:GetAttribute("Enabled") == nil then
                v20 = false;
            else
                v20 = not playbackCopy(p15);
            end;
        end;

        return v20;
    end;

    local v21 = EffectRegistry.Kind(p15);

    if u2[v21] then
        local v22 = (v19 or not p16 and made(p15)) and not playbackCopy(p15);

        return v22;
    end;

    if p16 or p15:GetAttribute("Enabled") == nil then
        return false;
    end;

    if v21 == nil or (v21 == "Screen" or (v21 == "Spin" or v21 == "Shockwave")) then
        return false;
    end;

    if (u3[v21] or v21 == "Native" and (p15:IsA("Sound") or (p15:IsA("Light") or p15:IsA("Trail")))) and not own(p15) then
        return false;
    end;

    return not playbackCopy(p15);
end;

local function enabledOf(p23) -- Line: 91
    -- upvalues: u2 (copy), EffectRegistry (copy), made (copy)
    if p23:GetAttribute("VoidEmitterBlackList") == true then
        return false;
    end;

    if u2[EffectRegistry.Kind(p23)] == true then
        if p23:HasTag("ConstantVFX") then
            return p23:GetAttribute("Enabled") ~= false;
        end;

        if not made(p23) then
            return false;
        end;
    end;

    if p23:GetAttribute("Enabled") == true then
        return true;
    end;

    local v24 = p23:FindFirstChild("VFXGodSettings") or p23:FindFirstChild("PartIcleProperties");

    if not (v24 and (v24:IsA("Configuration") and v24)) then
        v24 = nil;
    end;

    local v25;

    if v24 == nil then
        v25 = false;
    else
        v25 = v24:GetAttribute("Enabled") == true;
    end;

    return v25;
end;

function u1.new(p26) -- Line: 103
    -- upvalues: Playback (copy), u1 (copy), switchable (copy), ParticleRuntime (copy), CollectionService (copy)
    local v27;

    if p26 == nil then
        v27 = false;
    else
        v27 = p26.tagsOnly == true;
    end;

    local v28;

    if p26 == nil then
        v28 = false;
    else
        v28 = p26.manual == true;
    end;

    local v29 = {
        destroyed = false,
        playback = Playback.new({
            maxHandles = p26 and (p26.maxHandles or (1 / 0)) or (1 / 0)
        }),
        watched = {},
        playing = {},
        releasing = {},
        connections = {},
        locks = {},
        tagsOnly = v27
    };

    if p26 then
        p26 = p26.skip;
    end;

    v29.skip = p26;
    local u30 = setmetatable(v29, u1);

    if v28 then
        return u30;
    end;

    if not v27 then
        for _, descendant in workspace:GetDescendants() do
            if switchable(descendant, false) then
                u30:Track(descendant);
            end;
        end;

        table.insert(u30.connections, workspace.DescendantAdded:Connect(function(p31) -- Line: 116
            -- upvalues: ParticleRuntime (ref), switchable (ref), u30 (copy)
            if p31.Archivable and (p31:GetAttribute("Enabled") ~= nil or (p31:HasTag("ConstantVFX") or ParticleRuntime.IsEmitter(p31))) and switchable(p31, false) then
                u30:Track(p31);
            end;
        end));
    end;

    for _, v in CollectionService:GetTagged("ConstantVFX") do
        u30:Track(v);
    end;

    local connections = u30.connections;
    local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal("ConstantVFX");
    table.insert(connections, InstanceAddedSignal:Connect(function(p32) -- Line: 123
        -- upvalues: u30 (copy)
        if u30.watched[p32] then
            u30:_sync(p32);

            return;
        end;

        u30:Track(p32);
    end));
    local connections2 = u30.connections;
    local InstanceRemovedSignal = CollectionService:GetInstanceRemovedSignal("ConstantVFX");
    table.insert(connections2, InstanceRemovedSignal:Connect(function(p33) -- Line: 126
        -- upvalues: u30 (copy)
        if u30.watched[p33] then
            u30:_sync(p33);
        end;
    end));

    return u30;
end;

function u1.Track(u34, u35) -- Line: 132
    -- upvalues: switchable (copy), EffectScreen (copy)
    if u34.destroyed or (u34.watched[u35] or (not switchable(u35, u34.tagsOnly) or u34.skip and u34.skip(u35))) then
        return;
    end;

    local v36 = {};

    local function sync() -- Line: 135
        -- upvalues: u34 (copy), u35 (copy)
        u34:_sync(u35);
    end;

    local AttributeChangedSignal = u35:GetAttributeChangedSignal("Enabled");
    table.insert(v36, AttributeChangedSignal:Connect(sync));
    local AttributeChangedSignal2 = u35:GetAttributeChangedSignal("VoidEmitterBlackList");
    table.insert(v36, AttributeChangedSignal2:Connect(sync));

    if EffectScreen.Lockable(u35) then
        local AttributeChangedSignal3 = u35:GetAttributeChangedSignal("LockToScreen");
        table.insert(v36, AttributeChangedSignal3:Connect(sync));
    end;

    local v37 = u35:FindFirstChild("VFXGodSettings") or u35:FindFirstChild("PartIcleProperties");

    if not (v37 and (v37:IsA("Configuration") and v37)) then
        v37 = nil;
    end;

    if v37 then
        local AttributeChangedSignal3 = v37:GetAttributeChangedSignal("Enabled");
        table.insert(v36, AttributeChangedSignal3:Connect(sync));
    end;

    table.insert(v36, u35.AncestryChanged:Connect(sync));
    u34.watched[u35] = v36;
    u34:_sync(u35);
end;

function u1._unwatch(p38, p39) -- Line: 148
    local v40 = p38.watched[p39];
    p38.watched[p39] = nil;

    for _, v in v40 or {} do
        v:Disconnect();
    end;
end;

function u1._stop(u41, p42, p43) -- Line: 154
    local u44 = u41.playing[p42];
    u41.playing[p42] = nil;

    if not u44 then
        return;
    end;

    if p43 or not pcall(u41.playback.Release, u41.playback, u44) then
        pcall(u44.Clear);

        return;
    end;

    if not u44.Finished._done then
        u41.releasing[u44] = true;
        u44.Finished:finally(function() -- Line: 166
            -- upvalues: u41 (copy), u44 (copy)
            u41.releasing[u44] = nil;
        end);
    end;
end;

function u1.ClearReleased(p45) -- Line: 172
    for i in table.clone(p45.releasing) do
        pcall(i.Clear);
    end;

    table.clear(p45.releasing);
end;

function u1._sync(u46, u47) -- Line: 179
    -- upvalues: EffectScreen (copy), u2 (copy), EffectRegistry (copy), made (copy), enabledOf (copy), Targets (copy)
    if u46.destroyed then
        return;
    end;

    if EffectScreen.Lockable(u47) then
        u46:_lockScreen(u47);

        return;
    end;

    local v48 = u47:IsDescendantOf(workspace);

    if not v48 then
        if u47.Parent == nil then
            v48 = false;
        else
            v48 = u47.Parent:HasTag("AllowEmitting");
        end;
    end;

    if not v48 then
        u46:_stop(u47, true);

        if not (u47:HasTag("ConstantVFX") and u47:IsDescendantOf(game)) then
            u46:_unwatch(u47);
        end;

        return;
    end;

    local v49 = u47:HasTag("ConstantVFX") or u2[EffectRegistry.Kind(u47)] ~= true or not u46.tagsOnly and made(u47);
    local v50 = v49 and enabledOf(u47);

    if v50 then
        local v51 = u46.skip and u46.skip(u47);
        v50 = not v51;
    end;

    local v52 = u46.playing[u47];

    if v52 and v52.Finished._done then
        u46.playing[u47] = nil;
        v52 = nil;
    end;

    if v50 and not v52 then
        for i, v in u46.playing do
            if i ~= u47 and i:IsDescendantOf(u47) then
                v.takenOver = true;
            end;
        end;

        local success, result = pcall(function() -- Line: 197
            -- upvalues: u46 (copy), Targets (ref), u47 (copy)
            return u46.playback:Emit(Targets.Resolve({ u47 }), true);
        end);

        if success then
            u46.playing[u47] = result;
        else
            warn("VoidEmitter: " .. u47:GetFullName() .. " is Enabled but can\'t play: " .. tostring(result));
        end;
    elseif not v50 and v52 then
        local v53 = {};

        for _, v in v52.native do
            if v.enabled and (not v.done and v.remaining) then
                for i in v.remaining do
                    v53[i] = true;
                end;
            end;
        end;

        u46:_stop(u47);
        local u54 = {};
        local v55 = {};

        for i in u46.watched do
            if i ~= u47 and i:IsDescendantOf(u47) then
                local v56 = i;
                local v57 = v56;
                local v58 = v56;
                v56 = v57;
                v58 = v57;
                local v59 = 0;

                while v57 and v57 ~= u47 do
                    v59 = v59 + 1;
                    v57 = v57.Parent;
                end;

                u54[v56] = v59;
                table.insert(v55, v56);
            end;
        end;

        table.sort(v55, function(p60, p61) -- Line: 217
            -- upvalues: u54 (copy)
            return u54[p60] < u54[p61];
        end);
        local v62 = {};

        for _, v in v55 do
            local v63 = u46.playing[v];
            local v64 = not v63 or (v63.Finished._done or v63.takenOver == true);
            local v65;

            if v64 then
                v65 = v;
            else
                v65 = v;

                for i in v53 do
                    if v65 == i or v65:IsDescendantOf(i) then
                        v64 = true;
                        break;
                    end;
                end;
            end;

            if not v64 then
                for i in v62 do
                    if v65:IsDescendantOf(i) then
                        v64 = true;
                        break;
                    end;
                end;
            end;

            if v64 then
                u46:_stop(v65);
                u46:_sync(v65);

                if u46.playing[v65] then
                    v62[v65] = true;
                end;
            end;
        end;

        if not v52.takenOver then
            u46:_restartAround(u47);
        end;
    end;

    if not v49 then
        u46:_unwatch(u47);
    end;
end;

local function nestedEffect(p66) -- Line: 235
    -- upvalues: EffectRegistry (copy)
    local Parent = p66.Parent;

    while Parent and (Parent ~= workspace and Parent ~= game) do
        if Parent.Name == "EmitOnFinish" or Parent.Name == "EmitOnImpact" then
            return true;
        end;

        local v67 = EffectRegistry.Kind(Parent, true);

        if v67 ~= nil and v67 ~= "Native" then
            return true;
        end;

        Parent = Parent.Parent;
    end;

    return false;
end;

function u1._lockScreen(p68, p69) -- Line: 250
    -- upvalues: enabledOf (copy), EffectScreen (copy), playbackCopy (copy), nestedEffect (copy)
    local v70 = p68.locks[p69];
    local v71 = enabledOf(p69) and EffectScreen.Follows(p69);
    local v72;

    if v71 then
        local v73 = p69:IsDescendantOf(workspace);

        if not v73 then
            if p69.Parent == nil then
                v73 = false;
            else
                v73 = p69.Parent:HasTag("AllowEmitting");
            end;
        end;

        v72 = v73 and not (playbackCopy(p69) or nestedEffect(p69));

        if v72 then
            local v74 = p68.skip and p68.skip(p69);
            v72 = not v74;
        end;
    else
        v72 = v71;
    end;

    if v72 and not v70 then
        p68.locks[p69] = EffectScreen.Lock(p69);
    elseif not v72 and v70 then
        p68.locks[p69] = nil;
        v70();
    end;

    if not v71 then
        EffectScreen.RestoreStale(p69);
    end;

    local v75 = p69:IsDescendantOf(workspace);

    if not v75 then
        if p69.Parent == nil then
            v75 = false;
        else
            v75 = p69.Parent:HasTag("AllowEmitting");
        end;
    end;

    if not (v75 or p69:HasTag("ConstantVFX") and p69:IsDescendantOf(game)) then
        p68:_unwatch(p69);
    end;
end;

function u1._restartAround(p76, p77) -- Line: 268
    -- upvalues: enabledOf (copy)
    for i in table.clone(p76.playing) do
        if i ~= p77 and p77:IsDescendantOf(i) then
            if enabledOf(i) then
                p76:_stop(i);
            end;

            p76:_sync(i);
        end;
    end;
end;

function u1.Resync(p78) -- Line: 277
    for i in table.clone(p78.watched) do
        p78:_sync(i);
    end;
end;

local u79 = {
    Screen = true,
    Tween = true,
    Randomizer = true,
    Spin = true,
    Shockwave = true
};

function u1.CanSwitch(p80) -- Line: 286
    -- upvalues: playbackCopy (copy), ParticleRuntime (copy), Schema (copy), EffectRegistry (copy), u2 (copy), u79 (copy), u3 (copy), own (copy)
    if playbackCopy(p80) then
        return false;
    end;

    if ParticleRuntime.IsEmitter(p80) or Schema.IsEffect(p80) then
        local v81 = p80:IsDescendantOf(workspace);

        if not v81 then
            if p80.Parent == nil then
                v81 = false;
            else
                v81 = p80.Parent:HasTag("AllowEmitting");
            end;
        end;

        return v81;
    end;

    local v82 = EffectRegistry.Kind(p80);

    if u2[v82] then
        return true;
    end;

    if v82 ~= nil and (v82 ~= "Native" and not u79[v82]) then
        local v83 = p80:IsDescendantOf(workspace);

        if not v83 then
            if p80.Parent == nil then
                v83 = false;
            else
                v83 = p80.Parent:HasTag("AllowEmitting");
            end;
        end;

        if v83 then
            return not u3[v82] or own(p80);
        end;
    end;

    return false;
end;

u1.IsOn = enabledOf;

function u1.IsForgeKind(p84) -- Line: 51
    -- upvalues: u2 (copy), EffectRegistry (copy)
    return u2[EffectRegistry.Kind(p84)] == true;
end;

u1.Made = made;

function u1.InScope(p85) -- Line: 38
    local v86 = p85:IsDescendantOf(workspace);

    if not v86 then
        if p85.Parent == nil then
            v86 = false;
        else
            v86 = p85.Parent:HasTag("AllowEmitting");
        end;
    end;

    return v86;
end;

function u1.Set(p87, p88) -- Line: 298
    p87:SetAttribute("Enabled", p88);
    local v89 = p87:FindFirstChild("VFXGodSettings") or p87:FindFirstChild("PartIcleProperties");

    if not (v89 and (v89:IsA("Configuration") and v89)) then
        v89 = nil;
    end;

    if v89 and v89:GetAttribute("Enabled") ~= nil then
        v89:SetAttribute("Enabled", p88);
    end;
end;

function u1.Release(p90, p91, p92) -- Line: 304
    -- upvalues: enabledOf (copy)
    if not p90.playing[p91] or p90.destroyed then
        return;
    end;

    p90:_stop(p91, p92);
    local v93 = {};

    for i in p90.watched do
        if i ~= p91 and (i:IsDescendantOf(p91) and enabledOf(i)) then
            table.insert(v93, i);
        end;
    end;

    for _, v in v93 do
        p90:_stop(v);
        p90:_sync(v);
    end;

    p90:_restartAround(p91);
end;

local function noTargets() -- Line: 321
    return {
        Count = 0,
        Owned = {},
        Native = {},
        Particles = {},
        Roots = {}
    };
end;

function u1.Split(p94) -- Line: 323
    -- upvalues: own (copy), inOwn (copy), EffectRegistry (copy), Targets (copy), noTargets (copy)
    local v95 = {};
    local v96 = {};

    for _, v in p94.Owned do
        table.insert(v95, v);
    end;

    for _, v in p94.Particles or {} do
        table.insert(v95, v);
    end;

    for _, v in p94.Native do
        if own(v) or inOwn(v) then
            table.insert(v95, v);
        else
            for _, v2 in EffectRegistry.List({ v }) do
                if own(v2.source) then
                    table.insert(v95, v2.source);
                end;
            end;
        end;
    end;

    for _, v in p94.Roots do
        if not own(v) then
            table.insert(v96, v);
        end;
    end;

    return #v95 > 0 and Targets.Resolve(v95) or noTargets(), v96;
end;

function u1.Apply(p97, u98) -- Line: 339
    -- upvalues: Players (copy), own (copy)
    local u99 = {};

    local function visit(p100) -- Line: 341
        -- upvalues: Players (ref), own (ref), u98 (copy), u99 (copy), visit (copy)
        local v101 = not p100.Archivable;

        if v101 then
            local v102 = p100:IsA("Model") and Players:GetPlayerFromCharacter(p100);
            v101 = not v102;
        end;

        if v101 or own(p100) then
            return;
        end;

        if p100:IsA("ParticleEmitter") or p100:IsA("Beam") then
            p100.Enabled = u98;
        else
            p100:SetAttribute("Enabled", u98);
        end;

        table.insert(u99, p100);

        for _, child in p100:GetChildren() do
            visit(child);
        end;
    end;

    for _, v in p97 do
        visit(v);
    end;

    return u99;
end;

function u1.Handle(u103, p104) -- Line: 351
    -- upvalues: Playback (copy), u1 (copy)
    if not p104 then
        local u105 = Playback.Completion();
        p104 = {
            Finished = u105,
            Count = #u103,

            Clear = function() -- Line: 355
                -- upvalues: u105 (copy)
                u105:_finish("Cancelled");
            end
        };
    end;

    if #u103 > 0 then
        local Clear = p104.Clear;

        function p104.Clear() -- Line: 359
            -- upvalues: u1 (ref), u103 (copy), Clear (copy)
            pcall(u1.Apply, u103, false);
            Clear();
        end;
    end;

    p104.Finished._cancel = p104.Clear;

    return p104;
end;

function u1.Destroy(p106) -- Line: 365
    if p106.destroyed then
        return;
    end;

    p106.destroyed = true;

    for _, v in p106.connections do
        v:Disconnect();
    end;

    table.clear(p106.connections);

    for _, v in p106.watched do
        for _, v2 in v do
            v2:Disconnect();
        end;
    end;

    table.clear(p106.watched);
    table.clear(p106.playing);

    for _, v in p106.locks do
        v();
    end;

    table.clear(p106.locks);
    p106.playback:Destroy();
end;

return u1;