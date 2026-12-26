-- ModuleScript: EffectHide
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectHide

-- Decompiled with Potassium's decompiler.

local Driven = require(script.Parent.Runtime.Driven);
local Attributes = require(script.Parent.Runtime.Attributes);
local Get = Attributes.Get;
local Adornee = require(script.Parent.Runtime.Adornee);
local u1 = {
    Defaults = {
        Enabled = true,
        EmitDelay = 0,
        EffectDuration = NumberRange.new(1)
    },
    Prefix = "VoidEmitterHide_"
};
local Prefix = u1.Prefix;
local u2 = { { "BasePart", "Transparency", 1 }, { "FaceInstance", "Transparency", 1 }, { "ParticleEmitter", "Enabled", false }, { "Beam", "Enabled", false }, { "Trail", "Enabled", false }, { "Fire", "Enabled", false }, { "Smoke", "Enabled", false }, { "Sparkles", "Enabled", false }, { "Light", "Enabled", false }, { "Highlight", "Enabled", false }, { "LayerCollector", "Enabled", false }, { "GuiBase3d", "Visible", false }, { "Humanoid", "NameDisplayDistance", 0 }, { "Humanoid", "HealthDisplayDistance", 0 } };
local u3 = { "Model", "Tool", "Accoutrement", "Folder" };

local function service(p4) -- Line: 22
    return p4 == game and true or (p4 == workspace and true or (p4.Parent == game and true or p4:IsA("Terrain")));
end;

function u1.Within(p5) -- Line: 23
    -- upvalues: u3 (copy)
    if not p5 or (p5 == game or (p5 == workspace or p5.Parent == game) or p5:IsA("Terrain")) then
        return nil;
    end;

    local v6 = p5;

    while p5 and not (p5 == game or (p5 == workspace or p5.Parent == game) or p5:IsA("Terrain")) do
        for _, v in u3 do
            if p5:IsA(v) then
                return p5;
            end;
        end;

        p5 = p5.Parent;
    end;

    return v6;
end;

function u1.Target(p7) -- Line: 32
    -- upvalues: Adornee (copy), u1 (copy)
    local v8 = Adornee.Of(p7);

    if v8 then
        return v8;
    end;

    local Target = p7:FindFirstChild("Target");
    local v9 = Target and (Target:IsA("ObjectValue") and Target.Value) or nil;

    if v9 and not (v9 == game or (v9 == workspace or v9.Parent == game) or v9:IsA("Terrain")) then
        return v9;
    end;

    return u1.Within(p7.Parent);
end;

local u10 = {};

local function mark(p11, p12) -- Line: 44
    -- upvalues: Driven (copy), u10 (ref)
    Driven.Begin(p11, p12);
    table.insert(u10, { p11, p12 });
end;

local function flush() -- Line: 48
    -- upvalues: u10 (ref), Driven (copy)
    if #u10 == 0 then
        return;
    end;

    local u13 = u10;
    u10 = {};
    task.defer(function() -- Line: 52
        -- upvalues: u13 (copy), Driven (ref)
        for _, v in u13 do
            Driven.End(v[1], v[2]);
        end;
    end);
end;

local function set(u14, u15, u16) -- Line: 54
    -- upvalues: Driven (copy), u10 (ref)
    Driven.Begin(u14, u15);
    table.insert(u10, { u14, u15 });
    pcall(function() -- Line: 54
        -- upvalues: u14 (copy), u15 (copy), u16 (copy)
        u14[u15] = u16;
    end);
end;

local function skip(p17) -- Line: 56
    return not p17.Archivable or p17:IsA("Terrain");
end;

local function hideObject(u18) -- Line: 58
    -- upvalues: u2 (copy), Prefix (copy), Get (copy), Driven (copy), u10 (ref), Attributes (copy)
    if not u18.Archivable or u18:IsA("Terrain") then
        return;
    end;

    for _, v in u2 do
        if u18:IsA(v[1]) then
            local u19 = v[2];
            local u20 = v[3];
            local v21 = Prefix .. u19;
            local success, result = pcall(function() -- Line: 64
                -- upvalues: u18 (copy), u19 (copy)
                return u18[u19];
            end);

            if success then
                if Get(u18, v21) == nil then
                    if result ~= u20 then
                        local v22 = "@" .. v21;
                        Driven.Begin(u18, v22);
                        table.insert(u10, { u18, v22 });
                        Attributes.Set(u18, v21, result);

                        if result ~= u20 then
                            Driven.Begin(u18, u19);
                            table.insert(u10, { u18, u19 });
                            pcall(function() -- Line: 54
                                -- upvalues: u18 (copy), u19 (copy), u20 (copy)
                                u18[u19] = u20;
                            end);
                        end;
                    end;
                elseif result ~= u20 then
                    Driven.Begin(u18, u19);
                    table.insert(u10, { u18, u19 });
                    pcall(function() -- Line: 54
                        -- upvalues: u18 (copy), u19 (copy), u20 (copy)
                        u18[u19] = u20;
                    end);
                end;
            end;
        end;
    end;

    if u18:IsA("ParticleEmitter") or u18:IsA("Trail") then
        pcall(u18.Clear, u18);
    end;
end;

local function showObject(u23) -- Line: 74
    -- upvalues: Prefix (copy), Driven (copy), u10 (ref), Attributes (copy)
    for i, v in u23:GetAttributes() do
        if string.sub(i, 1, #Prefix) == Prefix then
            local string_sub_ret = string.sub(i, #Prefix + 1);
            Driven.Begin(u23, string_sub_ret);
            table.insert(u10, { u23, string_sub_ret });
            pcall(function() -- Line: 54
                -- upvalues: u23 (copy), string_sub_ret (copy), v (copy)
                u23[string_sub_ret] = v;
            end);
            local v24 = "@" .. i;
            Driven.Begin(u23, v24);
            table.insert(u10, { u23, v24 });
            Attributes.Set(u23, i, nil);
        end;
    end;
end;

local function each(p25, p26) -- Line: 81
    -- upvalues: flush (copy)
    p26(p25);

    for _, descendant in p25:GetDescendants() do
        p26(descendant);
    end;

    flush();
end;

local u27 = setmetatable({}, {
    __mode = "k"
});

local function grab(u28) -- Line: 89
    -- upvalues: u27 (copy), hideObject (copy), flush (copy)
    local v29 = u27[u28];

    if v29 then
        v29.count = v29.count + 1;

        return;
    end;

    local u30 = {
        count = 1
    };
    u27[u28] = u30;
    local v31 = hideObject;
    v31(u28);

    for _, descendant in u28:GetDescendants() do
        v31(descendant);
    end;

    flush();
    u30.connection = u28.DescendantAdded:Connect(function(p32) -- Line: 95
        -- upvalues: u27 (ref), u28 (copy), u30 (ref), hideObject (ref), flush (ref)
        if u27[u28] ~= u30 then
            return;
        end;

        hideObject(p32);
        flush();
    end);
end;

local function drop(p33, p34) -- Line: 100
    -- upvalues: u27 (copy), showObject (copy), flush (copy)
    local v35 = u27[p33];

    if not v35 then
        return;
    end;

    v35.count = v35.count - 1;

    if v35.count > 0 then
        return;
    end;

    u27[p33] = nil;

    if v35.connection then
        v35.connection:Disconnect();
    end;

    if not p34 then
        local v36 = showObject;
        v36(p33);

        for _, descendant in p33:GetDescendants() do
            v36(descendant);
        end;

        flush();
    end;
end;

local function kept(p37) -- Line: 109
    -- upvalues: Get (copy)
    local v38;

    if p37.Parent == nil or Get(p37, "Enabled") ~= true then
        v38 = false;
    else
        v38 = Get(p37, "VoidEmitterBlackList") ~= true;
    end;

    return v38;
end;

function u1.Apply(p39, p40) -- Line: 114
    -- upvalues: showObject (copy), hideObject (copy), flush (copy)
    if not p39 or (p39 == game or (p39 == workspace or p39.Parent == game) or p39:IsA("Terrain")) then
        return;
    end;

    local v41 = p40 == false and showObject or hideObject;
    v41(p39);

    for _, descendant in p39:GetDescendants() do
        v41(descendant);
    end;

    flush();
end;

function u1.Create(p42) -- Line: 120
    -- upvalues: u1 (copy), grab (copy)
    local v43 = u1.Target(p42.source);
    p42.hideTarget = v43;

    if v43 then
        grab(v43);
    end;
end;

function u1.Update(p44) -- Line: 125
    -- upvalues: u1 (copy), u27 (copy), showObject (copy), flush (copy), grab (copy)
    local v45 = u1.Target(p44.source);

    if v45 == p44.hideTarget then
        return;
    end;

    if p44.hideTarget then
        local hideTarget = p44.hideTarget;
        local v46 = u27[hideTarget];

        if v46 then
            v46.count = v46.count - 1;

            if v46.count <= 0 then
                u27[hideTarget] = nil;

                if v46.connection then
                    v46.connection:Disconnect();
                end;

                local v47 = showObject;
                v47(hideTarget);

                for _, descendant in hideTarget:GetDescendants() do
                    v47(descendant);
                end;

                flush();
            end;
        end;
    end;

    p44.hideTarget = v45;

    if v45 then
        grab(v45);
    end;
end;

function u1.Remove(p48) -- Line: 132
    -- upvalues: Get (copy), u27 (copy), showObject (copy), flush (copy)
    local hideTarget = p48.hideTarget;
    p48.hideTarget = nil;

    if hideTarget then
        local source = p48.source;
        local v49;

        if source.Parent == nil or Get(source, "Enabled") ~= true then
            v49 = false;
        else
            v49 = Get(source, "VoidEmitterBlackList") ~= true;
        end;

        local v50 = u27[hideTarget];

        if not v50 then
            return;
        end;

        v50.count = v50.count - 1;

        if v50.count > 0 then
            return;
        end;

        u27[hideTarget] = nil;

        if v50.connection then
            v50.connection:Disconnect();
        end;

        if not v49 then
            local v51 = showObject;
            v51(hideTarget);

            for _, descendant in hideTarget:GetDescendants() do
                v51(descendant);
            end;

            flush();
        end;
    end;
end;

return u1;