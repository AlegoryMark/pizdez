-- ModuleScript: EffectHide
-- Path: ReplicatedStorage/Resources/VoidEmitter/EffectHide

-- Decompiled with Potassium's decompiler.

local Driven = require(script.Parent.Runtime.Driven);
local Attributes = require(script.Parent.Runtime.Attributes);
local Get = Attributes.Get;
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

local function service(p4) -- Line: 27
    return p4 == game and true or (p4 == workspace and true or (p4.Parent == game and true or p4:IsA("Terrain")));
end;

function u1.Within(p5) -- Line: 29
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

function u1.Target(p7) -- Line: 39
    -- upvalues: u1 (copy)
    local Target = p7:FindFirstChild("Target");
    local v8 = Target and (Target:IsA("ObjectValue") and Target.Value) or nil;

    if v8 and not (v8 == game or (v8 == workspace or v8.Parent == game) or v8:IsA("Terrain")) then
        return v8;
    end;

    return u1.Within(p7.Parent);
end;

local u9 = {};

local function mark(p10, p11) -- Line: 48
    -- upvalues: Driven (copy), u9 (ref)
    Driven.Begin(p10, p11);
    table.insert(u9, { p10, p11 });
end;

local function flush() -- Line: 52
    -- upvalues: u9 (ref), Driven (copy)
    if #u9 == 0 then
        return;
    end;

    local u12 = u9;
    u9 = {};
    task.defer(function() -- Line: 56
        -- upvalues: u12 (copy), Driven (ref)
        for _, v in u12 do
            Driven.End(v[1], v[2]);
        end;
    end);
end;

local function set(u13, u14, u15) -- Line: 58
    -- upvalues: Driven (copy), u9 (ref)
    Driven.Begin(u13, u14);
    table.insert(u9, { u13, u14 });
    pcall(function() -- Line: 58
        -- upvalues: u13 (copy), u14 (copy), u15 (copy)
        u13[u14] = u15;
    end);
end;

local function skip(p16) -- Line: 61
    return not p16.Archivable or p16:IsA("Terrain");
end;

local function hideObject(u17) -- Line: 63
    -- upvalues: u2 (copy), Prefix (copy), Get (copy), Driven (copy), u9 (ref), Attributes (copy)
    if not u17.Archivable or u17:IsA("Terrain") then
        return;
    end;

    for _, v in u2 do
        if u17:IsA(v[1]) then
            local u18 = v[2];
            local u19 = v[3];
            local v20 = Prefix .. u18;
            local success, result = pcall(function() -- Line: 69
                -- upvalues: u17 (copy), u18 (copy)
                return u17[u18];
            end);

            if success then
                if Get(u17, v20) == nil then
                    if result ~= u19 then
                        local v21 = "@" .. v20;
                        Driven.Begin(u17, v21);
                        table.insert(u9, { u17, v21 });
                        Attributes.Set(u17, v20, result);

                        if result ~= u19 then
                            Driven.Begin(u17, u18);
                            table.insert(u9, { u17, u18 });
                            pcall(function() -- Line: 58
                                -- upvalues: u17 (copy), u18 (copy), u19 (copy)
                                u17[u18] = u19;
                            end);
                        end;
                    end;
                elseif result ~= u19 then
                    Driven.Begin(u17, u18);
                    table.insert(u9, { u17, u18 });
                    pcall(function() -- Line: 58
                        -- upvalues: u17 (copy), u18 (copy), u19 (copy)
                        u17[u18] = u19;
                    end);
                end;
            end;
        end;
    end;

    if u17:IsA("ParticleEmitter") or u17:IsA("Trail") then
        pcall(u17.Clear, u17);
    end;
end;

local function showObject(u22) -- Line: 82
    -- upvalues: Prefix (copy), Driven (copy), u9 (ref), Attributes (copy)
    for i, v in u22:GetAttributes() do
        if string.sub(i, 1, #Prefix) == Prefix then
            local string_sub_ret = string.sub(i, #Prefix + 1);
            Driven.Begin(u22, string_sub_ret);
            table.insert(u9, { u22, string_sub_ret });
            pcall(function() -- Line: 58
                -- upvalues: u22 (copy), string_sub_ret (copy), v (copy)
                u22[string_sub_ret] = v;
            end);
            local v23 = "@" .. i;
            Driven.Begin(u22, v23);
            table.insert(u9, { u22, v23 });
            Attributes.Set(u22, i, nil);
        end;
    end;
end;

local function each(p24, p25) -- Line: 89
    -- upvalues: flush (copy)
    p25(p24);

    for _, descendant in p24:GetDescendants() do
        p25(descendant);
    end;

    flush();
end;

local u26 = setmetatable({}, {
    __mode = "k"
});

local function grab(u27) -- Line: 98
    -- upvalues: u26 (copy), hideObject (copy), flush (copy)
    local v28 = u26[u27];

    if v28 then
        v28.count = v28.count + 1;

        return;
    end;

    local u29 = {
        count = 1
    };
    u26[u27] = u29;
    local v30 = hideObject;
    v30(u27);

    for _, descendant in u27:GetDescendants() do
        v30(descendant);
    end;

    flush();
    u29.connection = u27.DescendantAdded:Connect(function(p31) -- Line: 105
        -- upvalues: u26 (ref), u27 (copy), u29 (ref), hideObject (ref), flush (ref)
        if u26[u27] ~= u29 then
            return;
        end;

        hideObject(p31);
        flush();
    end);
end;

local function drop(p32, p33) -- Line: 110
    -- upvalues: u26 (copy), showObject (copy), flush (copy)
    local v34 = u26[p32];

    if not v34 then
        return;
    end;

    v34.count = v34.count - 1;

    if v34.count > 0 then
        return;
    end;

    u26[p32] = nil;

    if v34.connection then
        v34.connection:Disconnect();
    end;

    if not p33 then
        local v35 = showObject;
        v35(p32);

        for _, descendant in p32:GetDescendants() do
            v35(descendant);
        end;

        flush();
    end;
end;

local function kept(p36) -- Line: 120
    -- upvalues: Get (copy)
    local v37;

    if p36.Parent == nil or Get(p36, "Enabled") ~= true then
        v37 = false;
    else
        v37 = Get(p36, "VoidEmitterBlackList") ~= true;
    end;

    return v37;
end;

function u1.Apply(p38, p39) -- Line: 126
    -- upvalues: showObject (copy), hideObject (copy), flush (copy)
    if not p38 or (p38 == game or (p38 == workspace or p38.Parent == game) or p38:IsA("Terrain")) then
        return;
    end;

    local v40 = p39 == false and showObject or hideObject;
    v40(p38);

    for _, descendant in p38:GetDescendants() do
        v40(descendant);
    end;

    flush();
end;

function u1.Create(p41) -- Line: 132
    -- upvalues: u1 (copy), grab (copy)
    local v42 = u1.Target(p41.source);
    p41.hideTarget = v42;

    if v42 then
        grab(v42);
    end;
end;

function u1.Update(p43) -- Line: 138
    -- upvalues: u1 (copy), u26 (copy), showObject (copy), flush (copy), grab (copy)
    local v44 = u1.Target(p43.source);

    if v44 == p43.hideTarget then
        return;
    end;

    if p43.hideTarget then
        local hideTarget = p43.hideTarget;
        local v45 = u26[hideTarget];

        if v45 then
            v45.count = v45.count - 1;

            if v45.count <= 0 then
                u26[hideTarget] = nil;

                if v45.connection then
                    v45.connection:Disconnect();
                end;

                local v46 = showObject;
                v46(hideTarget);

                for _, descendant in hideTarget:GetDescendants() do
                    v46(descendant);
                end;

                flush();
            end;
        end;
    end;

    p43.hideTarget = v44;

    if v44 then
        grab(v44);
    end;
end;

function u1.Remove(p47) -- Line: 145
    -- upvalues: Get (copy), u26 (copy), showObject (copy), flush (copy)
    local hideTarget = p47.hideTarget;
    p47.hideTarget = nil;

    if hideTarget then
        local source = p47.source;
        local v48;

        if source.Parent == nil or Get(source, "Enabled") ~= true then
            v48 = false;
        else
            v48 = Get(source, "VoidEmitterBlackList") ~= true;
        end;

        local v49 = u26[hideTarget];

        if not v49 then
            return;
        end;

        v49.count = v49.count - 1;

        if v49.count > 0 then
            return;
        end;

        u26[hideTarget] = nil;

        if v49.connection then
            v49.connection:Disconnect();
        end;

        if not v48 then
            local v50 = showObject;
            v50(hideTarget);

            for _, descendant in hideTarget:GetDescendants() do
                v50(descendant);
            end;

            flush();
        end;
    end;
end;

return u1;