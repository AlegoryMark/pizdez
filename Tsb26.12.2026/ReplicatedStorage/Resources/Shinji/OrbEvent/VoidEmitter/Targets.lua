-- ModuleScript: Targets
-- Path: ReplicatedStorage/Resources/Shinji/OrbEvent/VoidEmitter/Targets

-- Decompiled with Potassium's decompiler.

local Schema = require(script.Parent.Runtime.Schema);
local EffectRegistry = require(script.Parent.EffectRegistry);
local ParticleRuntime = require(script.Parent.ParticleRuntime);
local v6 = {
    Arguments = function(...) -- Line: 7, Name: Arguments
        local v1 = select("#", ...);

        if v1 == 0 then
            return game:GetService("Selection"):Get();
        end;

        local v2 = type((...)) == "number" and 1 or 0;
        local v3 = select(v2 + 1, ...);
        local v4 = v1 - v2 == 1 and type(v3) == "table" and table.clone(v3) or { select(v2 + 1, ...) };

        for _, v in v4 do
            local v5 = typeof(v) == "Instance";
            assert(v5, "Pass Instances, a list, or nothing (selection)");
        end;

        return v4;
    end
};

local function nestedTweens(p7, p8) -- Line: 18
    -- upvalues: EffectRegistry (copy)
    for _, descendant in p7:GetDescendants() do
        if descendant:IsA("RayValue") and not (descendant:HasTag("__forge_excludeFromEmit") or (descendant:GetAttribute("VFXGodExclude") == true or descendant:GetAttribute("VoidEmitterBlackList") == true)) then
            local v9 = EffectRegistry.Kind(descendant);

            if v9 == "Tween" or (v9 == "Randomizer" or (v9 == "AfterImage" or (v9 == "OutlineRim" or (v9 == "Hide" or (v9 == "ColorTint" or (v9 == "PositionAttach" or v9 == "CFrameAttach")))))) then
                local Parent = descendant.Parent;
                local v10 = descendant;
                local v11 = false;

                while Parent and Parent ~= p7 do
                    if Parent.Name == "EmitOnFinish" then
                        v11 = true;
                        break;
                    end;

                    Parent = Parent.Parent;
                end;

                if not v11 then
                    table.insert(p8, v10);
                end;
            end;
        end;
    end;
end;

local function screenOnlyAsRoot(p12) -- Line: 35
    -- upvalues: EffectRegistry (copy)
    local v13 = p12:IsA("BasePart");

    if v13 then
        if EffectRegistry.Kind(p12, false) == "Screen" then
            v13 = EffectRegistry.Kind(p12, true) ~= "Screen";
        else
            v13 = false;
        end;
    end;

    return v13;
end;

function v6.Resolve(p14) -- Line: 39
    -- upvalues: Schema (copy), ParticleRuntime (copy), nestedTweens (copy), EffectRegistry (copy)
    local v15 = {};
    local v16 = {};

    for _, v in p14 do
        local v17 = typeof(v) == "Instance";
        assert(v17, "Effect targets must be Instances");

        if v ~= game and (v ~= workspace and not (v:IsA("LuaSourceContainer") or v15[v])) then
            v15[v] = true;
            table.insert(v16, v);
        end;
    end;

    local v18 = {};

    for _, v in v16 do
        local Parent = v.Parent;
        local v19 = v;
        local v20 = false;

        while Parent do
            if v15[Parent] then
                v20 = true;
                break;
            end;

            Parent = Parent.Parent;
        end;

        if not v20 then
            table.insert(v18, v19);
        end;
    end;

    local u21 = {};
    local u22 = {};
    local u23 = {};
    local u24 = {};

    local function containsOwned(p25) -- Line: 59
        -- upvalues: u24 (copy), Schema (ref), ParticleRuntime (ref), containsOwned (copy)
        local v26 = u24[p25];

        if v26 ~= nil then
            return v26;
        end;

        local v27 = false;

        if not p25:IsA("LuaSourceContainer") then
            if Schema.IsEffect(p25) or ParticleRuntime.IsEmitter(p25) then
                v27 = true;
            else
                for _, child in p25:GetChildren() do
                    if containsOwned(child) then
                        v27 = true;
                        break;
                    end;
                end;
            end;
        end;

        u24[p25] = v27;

        return v27;
    end;

    local function visit(p28, p29) -- Line: 70
        -- upvalues: Schema (ref), u21 (copy), visit (copy), ParticleRuntime (ref), u23 (copy), nestedTweens (ref), u22 (copy), containsOwned (copy), EffectRegistry (ref)
        if p28:IsA("LuaSourceContainer") or (p28:GetAttribute("VoidEmitterBlackList") == true or not p29 and Schema.Skipped(p28)) then
            return;
        end;

        if Schema.IsEffect(p28) then
            table.insert(u21, p28);

            for _, child in p28:GetChildren() do
                if child.Name ~= "Origin" and (child.Name ~= "Template" and child.Name ~= "Settings") then
                    visit(child, true);
                end;
            end;

            return;
        end;

        if ParticleRuntime.IsEmitter(p28) then
            table.insert(u23, p28);
            nestedTweens(p28, u22);

            return;
        end;

        if containsOwned(p28) then
            for _, child in p28:GetChildren() do
                if not child:IsA("LuaSourceContainer") then
                    visit(child, true);
                end;
            end;

            return;
        end;

        if p29 then
            local v30 = p28:IsA("BasePart");

            if v30 then
                if EffectRegistry.Kind(p28, false) == "Screen" then
                    v30 = EffectRegistry.Kind(p28, true) ~= "Screen";
                else
                    v30 = false;
                end;
            end;

            if v30 then
                if p28:HasTag("__forge_excludeFromEmit") or (p28:GetAttribute("VFXGodExclude") == true or (p28:GetAttribute("VoidEmitterBlackList") == true or (p28:FindFirstChild("VFXGodSettings") or p28:FindFirstChild("PartIcleProperties")))) then
                    return;
                end;

                for _, child in p28:GetChildren() do
                    visit(child, true);
                end;

                return;
            end;
        end;

        for _, v in EffectRegistry.Collect({ p28 }) do
            table.insert(u22, v);
        end;
    end;

    for _, v in v18 do
        visit(v, false);
    end;

    return {
        Owned = u21,
        Native = u22,
        Particles = u23,
        Roots = v18,
        Count = #u21 + #u22 + #u23
    };
end;

return v6;