-- ModuleScript: EffectColorTint
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/EffectColorTint

-- Decompiled with Potassium's decompiler.

local Driven = require(script.Parent.Runtime.Driven);
local Attributes = require(script.Parent.Runtime.Attributes);
local Adornee = require(script.Parent.Runtime.Adornee);
local Get = Attributes.Get;
local u1 = {
    Defaults = {
        Enabled = true,
        EmitDelay = 0,
        EffectDuration = NumberRange.new(1),
        Color = Color3.new(1, 1, 1)
    },
    Prefix = "VoidEmitterTint_"
};
local Prefix = u1.Prefix;
local Color3_new_ret = Color3.new(1, 1, 1);
local u2 = { { "BasePart", "Color" }, { "FaceInstance", "Color3" }, { "SurfaceAppearance", "Color" }, { "SpecialMesh", "VertexColor" }, { "ParticleEmitter", "Color" }, { "Beam", "Color" }, { "Trail", "Color" }, { "Fire", "Color" }, { "Fire", "SecondaryColor" }, { "Smoke", "Color" }, { "Sparkles", "SparkleColor" }, { "Light", "Color" }, { "Highlight", "FillColor" }, { "Highlight", "OutlineColor" }, { "GuiObject", "BackgroundColor3" }, { "TextLabel", "TextColor3" }, { "TextButton", "TextColor3" }, { "TextBox", "TextColor3" }, { "ImageLabel", "ImageColor3" }, { "ImageButton", "ImageColor3" }, { "UIStroke", "Color" }, { "UIGradient", "Color" } };

local function service(p3) -- Line: 23
    return p3 == game and true or (p3 == workspace and true or (p3.Parent == game and true or p3:IsA("Terrain")));
end;

local function brightness(p4, p5, p6) -- Line: 26
    return p4 * 0.299 + p5 * 0.587 + p6 * 0.114;
end;

local function tinted(p7, p8) -- Line: 29
    local v9 = p7.R * 0.299 + p7.G * 0.587 + p7.B * 0.114;

    return Color3.new(v9 * p8.R, v9 * p8.G, v9 * p8.B);
end;

local function colored(p10, p11) -- Line: 33
    -- upvalues: tinted (copy)
    local v12 = typeof(p10);

    if v12 == "Color3" then
        return tinted(p10, p11);
    end;

    if v12 == "ColorSequence" then
        local v13 = {};

        for _, v in p10.Keypoints do
            table.insert(v13, ColorSequenceKeypoint.new(v.Time, tinted(v.Value, p11)));
        end;

        return ColorSequence.new(v13);
    end;

    if v12 ~= "Vector3" then
        return p10;
    end;

    local v14 = p10.X * 0.299 + p10.Y * 0.587 + p10.Z * 0.114;

    return Vector3.new(v14 * p11.R, v14 * p11.G, v14 * p11.B);
end;

function u1.Color(p15) -- Line: 51
    -- upvalues: Get (copy), Color3_new_ret (copy)
    local v16 = Get(p15, "Color");

    if typeof(v16) == "Color3" then
        return v16;
    end;

    return Color3_new_ret;
end;

function u1.Target(p17) -- Line: 55
    -- upvalues: Adornee (copy)
    local v18 = Adornee.Of(p17);

    if v18 then
        return v18;
    end;

    local Parent = p17.Parent;

    if Parent and not (Parent == game or (Parent == workspace or Parent.Parent == game) or Parent:IsA("Terrain")) then
        return Parent;
    end;

    return nil;
end;

local u19 = {};

local function mark(p20, p21) -- Line: 68
    -- upvalues: Driven (copy), u19 (ref)
    Driven.Begin(p20, p21);
    table.insert(u19, { p20, p21 });
end;

local function flush() -- Line: 72
    -- upvalues: u19 (ref), Driven (copy)
    if #u19 == 0 then
        return;
    end;

    local u22 = u19;
    u19 = {};
    task.defer(function() -- Line: 78
        -- upvalues: u22 (copy), Driven (ref)
        for _, v in u22 do
            Driven.End(v[1], v[2]);
        end;
    end);
end;

local function set(u23, u24, u25) -- Line: 84
    -- upvalues: Driven (copy), u19 (ref)
    Driven.Begin(u23, u24);
    table.insert(u19, { u23, u24 });
    pcall(function() -- Line: 86
        -- upvalues: u23 (copy), u24 (copy), u25 (copy)
        u23[u24] = u25;
    end);
end;

local function skip(p26) -- Line: 90
    return not p26.Archivable or p26:IsA("Terrain");
end;

local function tintObject(u27, p28) -- Line: 93
    -- upvalues: u2 (copy), Prefix (copy), Get (copy), colored (copy), Driven (copy), u19 (ref), Attributes (copy)
    if not u27.Archivable or u27:IsA("Terrain") then
        return;
    end;

    for _, v in u2 do
        if u27:IsA(v[1]) then
            local u29 = v[2];
            local v30 = Prefix .. u29;
            local success, result = pcall(function() -- Line: 103
                -- upvalues: u27 (copy), u29 (copy)
                return u27[u29];
            end);

            if success then
                local v31 = Get(u27, v30);
                local v32;

                if v31 == nil then
                    v32 = result;
                else
                    v32 = v31;
                end;

                local u33 = colored(v32, p28);

                if v31 == nil then
                    if result ~= u33 then
                        local v34 = "@" .. v30;
                        Driven.Begin(u27, v34);
                        table.insert(u19, { u27, v34 });
                        Attributes.Set(u27, v30, result);

                        if result ~= u33 then
                            Driven.Begin(u27, u29);
                            table.insert(u19, { u27, u29 });
                            pcall(function() -- Line: 86
                                -- upvalues: u27 (copy), u29 (copy), u33 (copy)
                                u27[u29] = u33;
                            end);
                        end;
                    end;
                elseif result ~= u33 then
                    Driven.Begin(u27, u29);
                    table.insert(u19, { u27, u29 });
                    pcall(function() -- Line: 86
                        -- upvalues: u27 (copy), u29 (copy), u33 (copy)
                        u27[u29] = u33;
                    end);
                end;
            end;
        end;
    end;
end;

local function restoreObject(u35) -- Line: 123
    -- upvalues: Prefix (copy), Driven (copy), u19 (ref), Attributes (copy)
    for i, v in u35:GetAttributes() do
        if string.sub(i, 1, #Prefix) == Prefix then
            local string_sub_ret = string.sub(i, #Prefix + 1);
            Driven.Begin(u35, string_sub_ret);
            table.insert(u19, { u35, string_sub_ret });
            pcall(function() -- Line: 86
                -- upvalues: u35 (copy), string_sub_ret (copy), v (copy)
                u35[string_sub_ret] = v;
            end);
            local v36 = "@" .. i;
            Driven.Begin(u35, v36);
            table.insert(u19, { u35, v36 });
            Attributes.Set(u35, i, nil);
        end;
    end;
end;

local function each(p37, p38, p39) -- Line: 133
    -- upvalues: flush (copy)
    p38(p37, p39);

    for _, descendant in p37:GetDescendants() do
        p38(descendant, p39);
    end;

    flush();
end;

local u40 = setmetatable({}, {
    __mode = "k"
});

local function refresh(p41, p42) -- Line: 143
    -- upvalues: each (copy), tintObject (copy)
    local tint = p42.entries[#p42.entries].tint;

    if tint ~= p42.tint then
        p42.tint = tint;
        each(p41, tintObject, tint);
    end;
end;

local function grab(u43, p44, p45) -- Line: 150
    -- upvalues: u40 (copy), each (copy), tintObject (copy), flush (copy)
    local v46 = u40[u43];

    if v46 then
        table.insert(v46.entries, {
            owner = p44,
            tint = p45
        });
        local v47 = v46;
        local tint = v47.entries[#v47.entries].tint;

        if tint ~= v47.tint then
            v47.tint = tint;
            each(u43, tintObject, tint);
        end;

        return;
    end;

    local u48 = {
        entries = {
            {
                owner = p44,
                tint = p45
            }
        },
        tint = p45
    };
    u40[u43] = u48;
    each(u43, tintObject, p45);
    u48.connection = u43.DescendantAdded:Connect(function(p49) -- Line: 160
        -- upvalues: u40 (ref), u43 (copy), u48 (ref), tintObject (ref), flush (ref)
        if u40[u43] ~= u48 then
            return;
        end;

        tintObject(p49, u48.tint);
        flush();
    end);
end;

local function retint(p50, p51, p52) -- Line: 168
    -- upvalues: u40 (copy), each (copy), tintObject (copy)
    local v53 = u40[p50];

    if not v53 then
        return;
    end;

    for _, v in v53.entries do
        if v.owner == p51 then
            v.tint = p52;
        end;
    end;

    local tint = v53.entries[#v53.entries].tint;

    if tint ~= v53.tint then
        v53.tint = tint;
        each(p50, tintObject, tint);
    end;
end;

local function drop(p54, p55, p56) -- Line: 180
    -- upvalues: u40 (copy), each (copy), tintObject (copy), restoreObject (copy)
    local v57 = u40[p54];

    if not v57 then
        return;
    end;

    for i, v in v57.entries do
        if v.owner == p55 then
            table.remove(v57.entries, i);
            break;
        end;
    end;

    if #v57.entries > 0 then
        local tint = v57.entries[#v57.entries].tint;

        if tint ~= v57.tint then
            v57.tint = tint;
            each(p54, tintObject, tint);
        end;

        return;
    end;

    u40[p54] = nil;

    if v57.connection then
        v57.connection:Disconnect();
    end;

    if not p56 then
        each(p54, restoreObject);
    end;
end;

local function kept(p58) -- Line: 203
    -- upvalues: Get (copy)
    local v59;

    if p58.Parent == nil or Get(p58, "Enabled") ~= true then
        v59 = false;
    else
        v59 = Get(p58, "VoidEmitterBlackList") ~= true;
    end;

    return v59;
end;

function u1.Apply(p60, p61, p62) -- Line: 208
    -- upvalues: each (copy), restoreObject (copy), tintObject (copy), Color3_new_ret (copy)
    if not p60 or (p60 == game or (p60 == workspace or p60.Parent == game) or p60:IsA("Terrain")) then
        return;
    end;

    if p61 == false then
        each(p60, restoreObject);

        return;
    end;

    each(p60, tintObject, p62 or Color3_new_ret);
end;

function u1.Create(p63) -- Line: 220
    -- upvalues: u1 (copy), grab (copy)
    local v64 = u1.Target(p63.source);
    p63.tintTarget = v64;
    p63.tintColor = u1.Color(p63.source);

    if v64 then
        grab(v64, p63, p63.tintColor);
    end;
end;

function u1.Update(p65) -- Line: 228
    -- upvalues: u1 (copy), drop (copy), grab (copy), u40 (copy), each (copy), tintObject (copy)
    local v66 = u1.Target(p65.source);
    local v67 = u1.Color(p65.source);

    if v66 == p65.tintTarget then
        if v67 ~= p65.tintColor then
            p65.tintColor = v67;

            if v66 then
                local v68 = u40[v66];

                if not v68 then
                    return;
                end;

                for _, v in v68.entries do
                    if v.owner == p65 then
                        v.tint = v67;
                    end;
                end;

                local tint = v68.entries[#v68.entries].tint;

                if tint ~= v68.tint then
                    v68.tint = tint;
                    each(v66, tintObject, tint);
                end;
            end;
        end;

        return;
    end;

    if p65.tintTarget then
        drop(p65.tintTarget, p65, false);
    end;

    p65.tintTarget = v66;
    p65.tintColor = v67;

    if v66 then
        grab(v66, p65, v67);
    end;
end;

function u1.Remove(p69) -- Line: 249
    -- upvalues: drop (copy), Get (copy)
    local tintTarget = p69.tintTarget;
    p69.tintTarget = nil;

    if tintTarget then
        local source = p69.source;
        local v70;

        if source.Parent == nil or Get(source, "Enabled") ~= true then
            v70 = false;
        else
            v70 = Get(source, "VoidEmitterBlackList") ~= true;
        end;

        drop(tintTarget, p69, v70);
    end;
end;

return u1;