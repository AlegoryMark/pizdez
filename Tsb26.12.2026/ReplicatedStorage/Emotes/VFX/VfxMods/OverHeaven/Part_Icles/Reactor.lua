-- ModuleScript: Reactor
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Reactor

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local TypeRegistry = require(script.Parent.TypeRegistry);
local Registry = require(script.Parent.Force.Registry);
local script_Index = require(script.Index);
local script_Entries = require(script.Entries);
local script_Pieces = require(script.Pieces);
local script_Display = require(script.Display);

return function(u1) -- Line: 55
    -- upvalues: TypeRegistry (copy), CollectionService (copy), script_Index (copy), script_Entries (copy), Registry (copy), script_Pieces (copy), script_Display (copy)
    u1._reactorPlays = {};
    u1._reactorCutting = {};

    function u1._isReactor(p2) -- Line: 63
        local v3 = (p2:IsA("Model") or p2:IsA("BasePart")) and p2:GetAttribute("IsReactor") == true;

        return v3;
    end;

    function u1.TransformReactor(p4, u5, p6) -- Line: 70
        -- upvalues: TypeRegistry (ref), CollectionService (ref), script_Index (ref), u1 (copy)
        if u5:GetAttribute("Transformed") then
            return;
        end;

        TypeRegistry.createConfig(u5, p6);
        u5:SetAttribute("Transformed", true);
        u5:SetAttribute("Qwinkle", true);
        u5:SetAttribute("EmitCount", 1);
        u5:SetAttribute("EmitDuration", 0);
        u5:SetAttribute("EmitDelay", 0);
        u5:SetAttribute("IsEmitter", true);
        u5:SetAttribute("EmissionMode", "Emit");
        u5:SetAttribute("AnimateLoop", false);
        CollectionService:AddTag(u5, script_Index.TAG);
        pcall(function() -- Line: 82
            -- upvalues: u1 (ref), u5 (copy)
            u1.TransformCompleted:Fire(u5);
        end);
    end;

    local function roughBounds(p7) -- Line: 87
        if p7:IsA("Model") then
            local BoundingBox, v8 = p7:GetBoundingBox();

            return BoundingBox.Position, v8.Magnitude / 2;
        end;

        local Position = p7.Position;
        local v9 = p7.Size.Magnitude / 2;

        for _, descendant in ipairs(p7:GetDescendants()) do
            if descendant:IsA("BasePart") then
                v9 = math.max(v9, (descendant.Position - Position).Magnitude + descendant.Size.Magnitude / 2);
            end;
        end;

        return Position, v9;
    end;

    local function couldReach(p10, p11) -- Line: 103
        -- upvalues: TypeRegistry (ref), script_Index (ref), roughBounds (copy)
        local Config = TypeRegistry.getConfig(p11);

        if not (Config and script_Index.groupMatches(p10.group, Config:GetAttribute("Group") or "")) then
            return false;
        end;

        local v12, v13 = roughBounds(p11);

        return script_Index.reaches(p10.field, v12, v13);
    end;

    function u1._reactToForce(p14, p15) -- Line: 116
        -- upvalues: script_Index (ref), couldReach (copy), script_Entries (ref)
        if not p14.Connection then
            return;
        end;

        for _, v in ipairs(script_Index.reactors()) do
            local v16 = p14._reactorPlays[v];

            if v16 then
                if not script_Index.groupMatches(p15.group, v16.group) then
                    v16 = nil;
                end;
            elseif couldReach(p15, v) then
                local v17;
                v16, v17 = script_Entries.entryFor(p14, v, nil, p15);

                if v17 and not table.find(v17.records, p15) then
                    table.insert(v17.records, p15);
                end;
            end;

            if v16 then
                script_Entries.follow(p14, v16, p15);
            end;
        end;
    end;

    function u1.UpdateReactor(p18, p19, p20, p21) -- Line: 137
        -- upvalues: script_Entries (ref), Registry (ref)
        local _entry = p19._entry;
        local reactor = _entry.reactor;

        if not reactor.Parent or p18._reactorPlays[reactor] ~= _entry then
            script_Entries.putBack(_entry);

            if p18._reactorPlays[reactor] == _entry then
                p18._reactorPlays[reactor] = nil;
            end;

            return true;
        end;

        local v22 = Registry.slowest(_entry.play.times);
        local v23;

        if p19._tsOverride == nil or p21 >= (p19._tsOverrideUntil or 0) then
            v23 = nil;
        else
            v23 = p19._tsOverride;
            v22 = v23;
        end;

        local v24 = p19._timeFrozen == true;
        local v25 = v24 and 0 or p20 * math.max(v22, 0);
        local v26 = script_Entries.step(_entry, v25, p20, v23, v24);

        if v26 == "active" then
            return false;
        end;

        if v26 == "done" then
            p18._reactorPlays[reactor] = nil;
        end;

        return true;
    end;

    function u1.EmitReactor(p27, p28, p29, p30) -- Line: 174
        -- upvalues: script_Entries (ref)
        if not (p28 and p28.Parent) then
            return;
        end;

        local v31 = p27._reactorPlays[p28];

        if v31 then
            script_Entries.discard(p27, v31);
        end;

        script_Entries.forget(p27._reactorCutting[p28]);

        if not script_Entries.emitOrigin(p30) then
            return;
        end;

        local v32, v33 = script_Entries.entryFor(p27, p28, p30);

        if v33 then
            v33.place = true;
            v33.emitCtx = p30;
        end;

        if not v32 then
            return;
        end;

        v32.play:place();

        if not script_Entries.resume(p27, v32) then
            script_Entries.discard(p27, v32);
        end;
    end;

    function u1.RestoreReactor(p34, p35) -- Line: 195
        -- upvalues: script_Entries (ref)
        script_Entries.forget(p34._reactorCutting[p35]);
        local v36 = p34._reactorPlays[p35];

        if v36 then
            script_Entries.discard(p34, v36);
        end;
    end;

    function u1.RestoreAllReactors(p37) -- Line: 203
        -- upvalues: script_Entries (ref)
        for _, v in pairs(p37._reactorCutting) do
            script_Entries.forget(v);
        end;

        for _, v in pairs(table.clone(p37._reactorPlays)) do
            script_Entries.discard(p37, v);
        end;
    end;

    function u1.ShowStrandedReactors(p38) -- Line: 216
        -- upvalues: script_Index (ref), script_Pieces (ref), script_Display (ref)
        for _, v in ipairs(script_Index.reactors()) do
            if not p38._reactorPlays[v] then
                for _, v2 in ipairs(script_Pieces.parts(v)) do
                    if v2.LocalTransparencyModifier ~= 0 then
                        script_Display.unhide(v2);
                    end;
                end;
            end;
        end;
    end;

    function u1.PrepareReactor(p39, p40) -- Line: 231
        -- upvalues: script_Entries (ref)
        script_Entries.prepare(p39, p40);
    end;

    function u1.PrepareReactors(p41) -- Line: 236
        -- upvalues: script_Index (ref)
        for _, v in ipairs(script_Index.reactors()) do
            p41:PrepareReactor(v);
        end;
    end;

    Registry.onAdded(function(p42) -- Line: 242
        -- upvalues: u1 (copy)
        u1:_reactToForce(p42);
    end);
end;