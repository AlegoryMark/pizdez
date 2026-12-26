-- ModuleScript: EnabledEffects
-- Path: ReplicatedStorage/Resources/VoidEmitter/EnabledEffects

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local Players = game:GetService("Players");
local Playback = require(script.Parent.Playback);
local Targets = require(script.Parent.Targets);
local EffectRegistry = require(script.Parent.EffectRegistry);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local Schema = require(script.Parent.Runtime.Schema);
local u1 = {};
u1.__index = u1;
u1.Tag = "ConstantVFX";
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

local function settingsOf(p4) -- Line: 20
    local v5 = p4:FindFirstChild("VFXGodSettings") or p4:FindFirstChild("PartIcleProperties");

    if not (v5 and (v5:IsA("Configuration") and v5)) then
        v5 = nil;
    end;

    return v5;
end;

local function copy(p6) -- Line: 25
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

local function own(p13) -- Line: 56
    -- upvalues: ParticleRuntime (copy), Schema (copy), EffectRegistry (copy), made (copy)
    if ParticleRuntime.IsEmitter(p13) or Schema.IsEffect(p13) then
        return true;
    end;

    if p13:HasTag("AfterImage") or (p13:HasTag("OutlineRim") or (p13:HasTag("Hide") or p13:HasTag("VFXGodScreen"))) then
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

local function inOwn(p14) -- Line: 67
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

local function switchable(p15, p16) -- Line: 77
    -- upvalues: ParticleRuntime (copy), playbackCopy (copy), Schema (copy), EffectRegistry (copy), u2 (copy), made (copy), u3 (copy), own (copy)
    if ParticleRuntime.IsEmitter(p15) then
        local v17 = not p16 and not playbackCopy(p15);

        return v17;
    end;

    local v18 = p15:HasTag("ConstantVFX");

    if not (v18 or not p16 and p15:GetAttribute("Enabled") ~= nil) then
        return false;
    end;

    if Schema.IsEffect(p15) then
        local v19 = not p16;

        if v19 then
            if p15:GetAttribute("Enabled") == nil then
                v19 = false;
            else
                v19 = not playbackCopy(p15);
            end;
        end;

        return v19;
    end;

    local v20 = EffectRegistry.Kind(p15);

    if u2[v20] then
        local v21 = (v18 or not p16 and made(p15)) and not playbackCopy(p15);

        return v21;
    end;

    if p16 or p15:GetAttribute("Enabled") == nil then
        return false;
    end;

    if v20 == nil or (v20 == "Screen" or (v20 == "Spin" or v20 == "Shockwave")) then
        return false;
    end;

    if (u3[v20] or v20 == "Native" and (p15:IsA("Sound") or (p15:IsA("Light") or p15:IsA("Trail")))) and not own(p15) then
        return false;
    end;

    return not playbackCopy(p15);
end;

local function enabledOf(p22) -- Line: 91
    -- upvalues: u2 (copy), EffectRegistry (copy), made (copy)
    if p22:GetAttribute("VoidEmitterBlackList") == true then
        return false;
    end;

    if u2[EffectRegistry.Kind(p22)] == true then
        if p22:HasTag("ConstantVFX") then
            return p22:GetAttribute("Enabled") ~= false;
        end;

        if not made(p22) then
            return false;
        end;
    end;

    if p22:GetAttribute("Enabled") == true then
        return true;
    end;

    local v23 = p22:FindFirstChild("VFXGodSettings") or p22:FindFirstChild("PartIcleProperties");

    if not (v23 and (v23:IsA("Configuration") and v23)) then
        v23 = nil;
    end;

    local v24;

    if v23 == nil then
        v24 = false;
    else
        v24 = v23:GetAttribute("Enabled") == true;
    end;

    return v24;
end;

function u1.new(p25) -- Line: 104
    -- upvalues: Playback (copy), u1 (copy), switchable (copy), ParticleRuntime (copy), CollectionService (copy)
    local v26;

    if p25 == nil then
        v26 = false;
    else
        v26 = p25.tagsOnly == true;
    end;

    local v27 = {
        destroyed = false,
        playback = Playback.new({
            maxHandles = p25 and p25.maxHandles or (1 / 0)
        }),
        watched = {},
        playing = {},
        releasing = {},
        connections = {},
        tagsOnly = v26
    };
    local u28 = setmetatable(v27, u1);

    if not v26 then
        for _, descendant in workspace:GetDescendants() do
            if switchable(descendant, false) then
                u28:Track(descendant);
            end;
        end;

        table.insert(u28.connections, workspace.DescendantAdded:Connect(function(p29) -- Line: 112
            -- upvalues: ParticleRuntime (ref), switchable (ref), u28 (copy)
            if p29.Archivable and (p29:GetAttribute("Enabled") ~= nil or (p29:HasTag("ConstantVFX") or ParticleRuntime.IsEmitter(p29))) and switchable(p29, false) then
                u28:Track(p29);
            end;
        end));
    end;

    for _, v in CollectionService:GetTagged("ConstantVFX") do
        u28:Track(v);
    end;

    local connections = u28.connections;
    local InstanceAddedSignal = CollectionService:GetInstanceAddedSignal("ConstantVFX");
    table.insert(connections, InstanceAddedSignal:Connect(function(p30) -- Line: 119
        -- upvalues: u28 (copy)
        if u28.watched[p30] then
            u28:_sync(p30);

            return;
        end;

        u28:Track(p30);
    end));
    local connections2 = u28.connections;
    local InstanceRemovedSignal = CollectionService:GetInstanceRemovedSignal("ConstantVFX");
    table.insert(connections2, InstanceRemovedSignal:Connect(function(p31) -- Line: 122
        -- upvalues: u28 (copy)
        if u28.watched[p31] then
            u28:_sync(p31);
        end;
    end));

    return u28;
end;

function u1.Track(u32, u33) -- Line: 128
    -- upvalues: switchable (copy)
    if u32.destroyed or (u32.watched[u33] or not switchable(u33, u32.tagsOnly)) then
        return;
    end;

    local v34 = {};

    local function sync() -- Line: 131
        -- upvalues: u32 (copy), u33 (copy)
        u32:_sync(u33);
    end;

    local AttributeChangedSignal = u33:GetAttributeChangedSignal("Enabled");
    table.insert(v34, AttributeChangedSignal:Connect(sync));
    local AttributeChangedSignal2 = u33:GetAttributeChangedSignal("VoidEmitterBlackList");
    table.insert(v34, AttributeChangedSignal2:Connect(sync));
    local v35 = u33:FindFirstChild("VFXGodSettings") or u33:FindFirstChild("PartIcleProperties");

    if not (v35 and (v35:IsA("Configuration") and v35)) then
        v35 = nil;
    end;

    if v35 then
        local AttributeChangedSignal3 = v35:GetAttributeChangedSignal("Enabled");
        table.insert(v34, AttributeChangedSignal3:Connect(sync));
    end;

    table.insert(v34, u33.AncestryChanged:Connect(sync));
    u32.watched[u33] = v34;
    u32:_sync(u33);
end;

function u1._unwatch(p36, p37) -- Line: 141
    local v38 = p36.watched[p37];
    p36.watched[p37] = nil;

    for _, v in v38 or {} do
        v:Disconnect();
    end;
end;

function u1._stop(u39, p40, p41) -- Line: 148
    local u42 = u39.playing[p40];
    u39.playing[p40] = nil;

    if not u42 then
        return;
    end;

    if p41 or not pcall(u39.playback.Release, u39.playback, u42) then
        pcall(u42.Clear);

        return;
    end;

    if not u42.Finished._done then
        u39.releasing[u42] = true;
        u42.Finished:finally(function() -- Line: 160
            -- upvalues: u39 (copy), u42 (copy)
            u39.releasing[u42] = nil;
        end);
    end;
end;

function u1.ClearReleased(p43) -- Line: 167
    for i in table.clone(p43.releasing) do
        pcall(i.Clear);
    end;

    table.clear(p43.releasing);
end;

function u1._sync(u44, u45) -- Line: 174
    -- upvalues: u2 (copy), EffectRegistry (copy), made (copy), enabledOf (copy), Targets (copy)
    if u44.destroyed then
        return;
    end;

    local v46 = u45:IsDescendantOf(workspace);

    if not v46 then
        if u45.Parent == nil then
            v46 = false;
        else
            v46 = u45.Parent:HasTag("AllowEmitting");
        end;
    end;

    if not v46 then
        u44:_stop(u45, true);

        if not (u45:HasTag("ConstantVFX") and u45:IsDescendantOf(game)) then
            u44:_unwatch(u45);
        end;

        return;
    end;

    local v47 = u45:HasTag("ConstantVFX") or u2[EffectRegistry.Kind(u45)] ~= true or not u44.tagsOnly and made(u45);
    local v48;

    if v47 then
        v48 = enabledOf(u45);
    else
        v48 = v47;
    end;

    local v49 = u44.playing[u45];

    if v49 and v49.Finished._done then
        u44.playing[u45] = nil;
        v49 = nil;
    end;

    if v48 and not v49 then
        for i, v in u44.playing do
            if i ~= u45 and i:IsDescendantOf(u45) then
                v.takenOver = true;
            end;
        end;

        local success, result = pcall(function() -- Line: 190
            -- upvalues: u44 (copy), Targets (ref), u45 (copy)
            return u44.playback:Emit(Targets.Resolve({ u45 }), true);
        end);

        if success then
            u44.playing[u45] = result;
        else
            warn("VoidEmitter: " .. u45:GetFullName() .. " is Enabled but can\'t play: " .. tostring(result));
        end;
    elseif not v48 and v49 then
        local v50 = {};

        for _, v in v49.native do
            if v.enabled and (not v.done and v.remaining) then
                for i in v.remaining do
                    v50[i] = true;
                end;
            end;
        end;

        u44:_stop(u45);
        local u51 = {};
        local v52 = {};

        for i in u44.watched do
            if i ~= u45 and i:IsDescendantOf(u45) then
                local v53 = i;
                local v54 = v53;
                local v55 = v53;
                v53 = v54;
                v55 = v54;
                local v56 = 0;

                while v54 and v54 ~= u45 do
                    v56 = v56 + 1;
                    v54 = v54.Parent;
                end;

                u51[v53] = v56;
                table.insert(v52, v53);
            end;
        end;

        table.sort(v52, function(p57, p58) -- Line: 212
            -- upvalues: u51 (copy)
            return u51[p57] < u51[p58];
        end);
        local v59 = {};

        for _, v in v52 do
            local v60 = u44.playing[v];
            local v61 = not v60 or (v60.Finished._done or v60.takenOver == true);
            local v62;

            if v61 then
                v62 = v;
            else
                v62 = v;

                for i in v50 do
                    if v62 == i or v62:IsDescendantOf(i) then
                        v61 = true;
                        break;
                    end;
                end;
            end;

            if not v61 then
                for i in v59 do
                    if v62:IsDescendantOf(i) then
                        v61 = true;
                        break;
                    end;
                end;
            end;

            if v61 then
                u44:_stop(v62);
                u44:_sync(v62);

                if u44.playing[v62] then
                    v59[v62] = true;
                end;
            end;
        end;

        if not v49.takenOver then
            u44:_restartAround(u45);
        end;
    end;

    if not v47 then
        u44:_unwatch(u45);
    end;
end;

function u1._restartAround(p63, p64) -- Line: 231
    -- upvalues: enabledOf (copy)
    for i in table.clone(p63.playing) do
        if i ~= p64 and p64:IsDescendantOf(i) then
            if enabledOf(i) then
                p63:_stop(i);
            end;

            p63:_sync(i);
        end;
    end;
end;

local u65 = {
    Screen = true,
    Tween = true,
    Randomizer = true,
    Spin = true,
    Shockwave = true
};

function u1.CanSwitch(p66) -- Line: 245
    -- upvalues: playbackCopy (copy), ParticleRuntime (copy), Schema (copy), EffectRegistry (copy), u2 (copy), u65 (copy), u3 (copy), own (copy)
    if playbackCopy(p66) then
        return false;
    end;

    if ParticleRuntime.IsEmitter(p66) or Schema.IsEffect(p66) then
        local v67 = p66:IsDescendantOf(workspace);

        if not v67 then
            if p66.Parent == nil then
                v67 = false;
            else
                v67 = p66.Parent:HasTag("AllowEmitting");
            end;
        end;

        return v67;
    end;

    local v68 = EffectRegistry.Kind(p66);

    if u2[v68] then
        return true;
    end;

    if v68 ~= nil and (v68 ~= "Native" and not u65[v68]) then
        local v69 = p66:IsDescendantOf(workspace);

        if not v69 then
            if p66.Parent == nil then
                v69 = false;
            else
                v69 = p66.Parent:HasTag("AllowEmitting");
            end;
        end;

        if v69 then
            return not u3[v68] or own(p66);
        end;
    end;

    return false;
end;

u1.IsOn = enabledOf;

function u1.IsForgeKind(p70) -- Line: 51
    -- upvalues: u2 (copy), EffectRegistry (copy)
    return u2[EffectRegistry.Kind(p70)] == true;
end;

u1.Made = made;

function u1.InScope(p71) -- Line: 38
    local v72 = p71:IsDescendantOf(workspace);

    if not v72 then
        if p71.Parent == nil then
            v72 = false;
        else
            v72 = p71.Parent:HasTag("AllowEmitting");
        end;
    end;

    return v72;
end;

function u1.Set(p73, p74) -- Line: 257
    p73:SetAttribute("Enabled", p74);
    local v75 = p73:FindFirstChild("VFXGodSettings") or p73:FindFirstChild("PartIcleProperties");

    if not (v75 and (v75:IsA("Configuration") and v75)) then
        v75 = nil;
    end;

    if v75 and v75:GetAttribute("Enabled") ~= nil then
        v75:SetAttribute("Enabled", p74);
    end;
end;

function u1.Release(p76, p77, p78) -- Line: 264
    -- upvalues: enabledOf (copy)
    if not p76.playing[p77] or p76.destroyed then
        return;
    end;

    p76:_stop(p77, p78);
    local v79 = {};

    for i in p76.watched do
        if i ~= p77 and (i:IsDescendantOf(p77) and enabledOf(i)) then
            table.insert(v79, i);
        end;
    end;

    for _, v in v79 do
        p76:_stop(v);
        p76:_sync(v);
    end;

    p76:_restartAround(p77);
end;

local function noTargets() -- Line: 281
    return {
        Count = 0,
        Owned = {},
        Native = {},
        Particles = {},
        Roots = {}
    };
end;

function u1.Split(p80) -- Line: 284
    -- upvalues: own (copy), inOwn (copy), EffectRegistry (copy), Targets (copy), noTargets (copy)
    local v81 = {};
    local v82 = {};

    for _, v in p80.Owned do
        table.insert(v81, v);
    end;

    for _, v in p80.Particles or {} do
        table.insert(v81, v);
    end;

    for _, v in p80.Native do
        if own(v) or inOwn(v) then
            table.insert(v81, v);
        else
            for _, v2 in EffectRegistry.List({ v }) do
                if own(v2.source) then
                    table.insert(v81, v2.source);
                end;
            end;
        end;
    end;

    for _, v in p80.Roots do
        if not own(v) then
            table.insert(v82, v);
        end;
    end;

    return #v81 > 0 and Targets.Resolve(v81) or noTargets(), v82;
end;

function u1.Apply(p83, u84) -- Line: 301
    -- upvalues: Players (copy), own (copy)
    local u85 = {};

    local function visit(p86) -- Line: 303
        -- upvalues: Players (ref), own (ref), u84 (copy), u85 (copy), visit (copy)
        local v87 = not p86.Archivable;

        if v87 then
            local v88 = p86:IsA("Model") and Players:GetPlayerFromCharacter(p86);
            v87 = not v88;
        end;

        if v87 or own(p86) then
            return;
        end;

        if p86:IsA("ParticleEmitter") or p86:IsA("Beam") then
            p86.Enabled = u84;
        else
            p86:SetAttribute("Enabled", u84);
        end;

        table.insert(u85, p86);

        for _, child in p86:GetChildren() do
            visit(child);
        end;
    end;

    for _, v in p83 do
        visit(v);
    end;

    return u85;
end;

function u1.Handle(u89, p90) -- Line: 313
    -- upvalues: Playback (copy), u1 (copy)
    if not p90 then
        local u91 = Playback.Completion();
        p90 = {
            Finished = u91,
            Count = #u89,

            Clear = function() -- Line: 317
                -- upvalues: u91 (copy)
                u91:_finish("Cancelled");
            end
        };
    end;

    if #u89 > 0 then
        local Clear = p90.Clear;

        function p90.Clear() -- Line: 321
            -- upvalues: u1 (ref), u89 (copy), Clear (copy)
            pcall(u1.Apply, u89, false);
            Clear();
        end;
    end;

    p90.Finished._cancel = p90.Clear;

    return p90;
end;

function u1.Destroy(p92) -- Line: 327
    if p92.destroyed then
        return;
    end;

    p92.destroyed = true;

    for _, v in p92.connections do
        v:Disconnect();
    end;

    table.clear(p92.connections);

    for _, v in p92.watched do
        for _, v2 in v do
            v2:Disconnect();
        end;
    end;

    table.clear(p92.watched);
    table.clear(p92.playing);
    p92.playback:Destroy();
end;

return u1;