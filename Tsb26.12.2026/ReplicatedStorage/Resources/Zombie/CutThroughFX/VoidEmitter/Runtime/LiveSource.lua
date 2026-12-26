-- ModuleScript: LiveSource
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/LiveSource

-- Decompiled with Potassium's decompiler.

local Driven = require(script.Parent.Driven);
local Attributes = require(script.Parent.Attributes);
local u1 = {};
u1.__index = u1;
local u2 = {
    LocalTransparencyModifier = 2,
    AssemblyLinearVelocity = 2,
    AssemblyAngularVelocity = 2,
    Velocity = 2,
    RotVelocity = 2,
    AssemblyCenterOfMass = 2,
    AssemblyMass = 2,
    ReceiveAge = 2
};

for _, v in { "CFrame", "Position", "Orientation", "Rotation", "PivotOffset", "WorldPivot", "Origin" } do
    u2[v] = 1;
end;

local u3 = {};

for _, v in { "WorldCFrame", "WorldPosition", "WorldOrientation", "WorldAxis", "WorldSecondaryAxis", "Transform", "TransformedCFrame", "TransformedWorldCFrame" } do
    u3[v] = 1;
end;

local u4 = {
    TimePosition = 2,
    PlaybackLoudness = 2
};
local u5 = {
    LocalTransparencyModifier = 2
};

function u1.new(p6, p7) -- Line: 16
    -- upvalues: u1 (copy), u2 (copy), u3 (copy), u4 (copy), u5 (copy), Attributes (copy), Driven (copy)
    local u8 = setmetatable({
        dirty = false,
        driven = false,
        moved = false,
        whole = false,
        propertyEdited = false,
        destroyed = false,
        source = p6,
        edited = {},
        objects = {},
        connections = {},
        attributesOnly = p7 == true
    }, u1);

    local function mark() -- Line: 18
        -- upvalues: u8 (copy)
        u8.dirty = true;
        u8.whole = true;
    end;

    function u8.watch(u9, p10) -- Line: 19
        -- upvalues: u2 (ref), u3 (ref), u4 (ref), u5 (ref), Attributes (ref), Driven (ref)
        if u9.objects[p10] or p10:IsA("LuaSourceContainer") then
            return;
        end;

        local u11 = p10;

        while p10 and p10 ~= u9.source do
            if p10.Name == "VoidEmitter_Preview" or p10.Name == "VoidEmitter_ParticlePreview" then
                return;
            end;

            p10 = p10.Parent;
        end;

        local u12;

        if u11:IsA("PVInstance") then
            u12 = u2;
        elseif u11:IsA("Attachment") then
            u12 = u3;
        elseif u11:IsA("Sound") then
            u12 = u4;
        elseif u11:IsA("FaceInstance") then
            u12 = u5;
        else
            u12 = nil;
        end;

        local v14 = { u11.AttributeChanged:Connect(function(p13) -- Line: 28
                -- upvalues: Attributes (ref), u11 (copy), Driven (ref), u9 (copy)
                Attributes.Changed(u11);

                if Driven.Is(u11, "@" .. p13) then
                    u9.driven = true;

                    return;
                end;

                u9.dirty = true;
                u9.edited[u11] = true;
            end) };

        if not u9.attributesOnly then
            table.insert(v14, u11.Changed:Connect(function(p15) -- Line: 34
                -- upvalues: u12 (copy), u9 (copy), Driven (ref), u11 (copy)
                local v16 = u12 and u12[p15];

                if v16 == 2 then
                    return;
                end;

                if v16 == 1 then
                    u9.moved = true;

                    return;
                end;

                if Driven.Is(u11, p15) then
                    u9.driven = true;

                    return;
                end;

                u9.dirty = true;
                u9.edited[u11] = true;
                u9.propertyEdited = true;
            end));
        end;

        u9.objects[u11] = v14;
        Attributes.Watch(u11);
    end;

    function u8.tree(u17, p18) -- Line: 45
        -- upvalues: u8 (copy), Attributes (ref)
        u17:watch(p18);

        for _, descendant in p18:GetDescendants() do
            u17:watch(descendant);
        end;

        table.insert(u17.connections, p18.DescendantAdded:Connect(function(p19) -- Line: 48
            -- upvalues: u17 (copy), u8 (ref)
            u17:watch(p19);
            u8.dirty = true;
            u8.whole = true;
        end));
        table.insert(u17.connections, p18.DescendantRemoving:Connect(function(p20) -- Line: 49
            -- upvalues: u17 (copy), Attributes (ref), u8 (ref)
            local v21 = u17.objects[p20];

            if v21 then
                for _, v in v21 do
                    v:Disconnect();
                end;

                u17.objects[p20] = nil;
                Attributes.Unwatch(p20);
            end;

            u8.dirty = true;
            u8.whole = true;
        end));
    end;

    u8:tree(p6);

    return u8;
end;

function u1.Reference(p22, p23) -- Line: 63
    -- upvalues: u1 (copy)
    if p22.reference == p23 then
        return;
    end;

    if p22.referenceWatcher then
        p22.referenceWatcher:Destroy();
        p22.referenceWatcher = nil;
    end;

    p22.reference = p23;

    if p23 and (p23 ~= p22.source and (p23 ~= game and (p23 ~= workspace and (p23 ~= workspace.Terrain and not p23:IsDescendantOf(p22.source))))) then
        p22.referenceWatcher = u1.new(p23);
    end;

    p22.dirty = true;
end;

function u1.Consume(p24) -- Line: 73
    local dirty = p24.dirty;
    local referenceWatcher = p24.referenceWatcher;

    if referenceWatcher and referenceWatcher:Consume() then
        dirty = true;
        local v25 = referenceWatcher.lastWhole or not referenceWatcher.last;

        if not v25 then
            for i in referenceWatcher.last do
                if i ~= p24.source and not i:IsDescendantOf(p24.source) then
                    v25 = true;
                    break;
                end;
            end;
        end;

        if v25 then
            p24.whole = true;
        end;
    end;

    p24.dirty = false;

    if dirty then
        local v26 = not (p24.propertyEdited or p24.whole) and next(p24.edited) ~= nil;
        p24.lastAttributesOnly = v26;
        p24.propertyEdited = false;
        local v27 = p24.last or {};
        table.clear(v27);
        p24.last = p24.edited;
        p24.edited = v27;
        p24.lastWhole = p24.whole;
        p24.whole = false;
    end;

    return dirty;
end;

function u1.AttributesOnly(p28) -- Line: 98
    return p28.lastAttributesOnly == true;
end;

function u1.Edited(p29) -- Line: 100
    local last = p29.last;

    if p29.lastWhole or (not last or next(last) == nil) then
        return nil;
    end;

    return last;
end;

function u1.ConsumeDriven(p30) -- Line: 106
    local driven = p30.driven;
    local v31 = p30.referenceWatcher and p30.referenceWatcher:ConsumeDriven() and true or driven;
    p30.driven = false;

    return v31;
end;

function u1.ConsumeMoved(p32) -- Line: 113
    local v33 = p32.moved == true;
    p32.moved = false;

    return v33;
end;

function u1.Destroy(p34) -- Line: 119
    -- upvalues: Attributes (copy)
    if p34.destroyed then
        return;
    end;

    p34.destroyed = true;

    for i, v in p34.objects do
        for _, v2 in v do
            v2:Disconnect();
        end;

        Attributes.Unwatch(i);
    end;

    for _, v in p34.connections do
        v:Disconnect();
    end;

    if p34.referenceWatcher then
        p34.referenceWatcher:Destroy();
    end;

    table.clear(p34.objects);
    table.clear(p34.connections);
end;

local u35 = {};
local u36 = {};
local u37 = {};
u37.__index = u37;

function u37.Consume(p38) -- Line: 136
    local entry = p38.entry;

    if entry.watcher:Consume() then
        entry.edits = entry.edits + 1;
        local v39;

        if entry.watcher.Edited then
            v39 = entry.watcher:Edited();
        else
            v39 = nil;
        end;

        entry.edited = v39;
    end;

    local v40 = entry.edits - p38.edits;
    p38.edits = entry.edits;
    local v41;

    if v40 == 1 then
        v41 = entry.edited;
    else
        v41 = nil;
    end;

    p38.edited = v41;

    return v40 > 0;
end;

function u37.Edited(p42) -- Line: 148
    return p42.edited;
end;

function u37.ConsumeDriven(p43) -- Line: 150
    local entry = p43.entry;

    if entry.watcher:ConsumeDriven() then
        entry.drivens = entry.drivens + 1;
    end;

    local v44 = p43.drivens ~= entry.drivens;
    p43.drivens = entry.drivens;

    return v44;
end;

function u37.ConsumeMoved(p45) -- Line: 158
    local entry = p45.entry;

    if entry.watcher.ConsumeMoved and entry.watcher:ConsumeMoved() then
        entry.moves = entry.moves + 1;
    end;

    local v46 = p45.moves ~= entry.moves;
    p45.moves = entry.moves;

    return v46;
end;

function u37.Destroy(p47) -- Line: 166
    if p47.destroyed then
        return;
    end;

    p47.destroyed = true;
    local entry = p47.entry;
    entry.users = entry.users - 1;

    if entry.users > 0 then
        return;
    end;

    entry.watcher:Destroy();

    if entry.pool[entry.source] == entry then
        entry.pool[entry.source] = nil;
    end;
end;

function u1.Shared(p48, p49) -- Line: 176
    -- upvalues: u36 (copy), u35 (copy), u1 (copy), u37 (copy)
    local v50;

    if p49 then
        v50 = u36;
    else
        v50 = u35;
    end;

    local v51 = v50[p48];

    if not v51 then
        v51 = {
            users = 0,
            edits = 0,
            moves = 0,
            drivens = 0,
            source = p48,
            watcher = u1.new(p48, p49),
            pool = v50
        };
        v50[p48] = v51;
    end;

    v51.users = v51.users + 1;

    return setmetatable({
        entry = v51,
        edits = v51.edits,
        moves = v51.moves,
        drivens = v51.drivens
    }, u37);
end;

local u52 = {
    BasePart = { "Size", "Color", "Transparency", "Material", "MaterialVariant", "Reflectance" },
    Part = { "Shape" },
    MeshPart = { "TextureID", "DoubleSided" },
    SpecialMesh = { "Scale", "Offset", "MeshId", "TextureId", "MeshType", "VertexColor" },
    Decal = { "Texture", "Color3", "Transparency", "Face", "ZIndex" },
    Texture = { "StudsPerTileU", "StudsPerTileV", "OffsetStudsU", "OffsetStudsV" },
    Attachment = { "CFrame" },
    ParticleEmitter = { "Acceleration", "Brightness", "Color", "Drag", "EmissionDirection", "FlipbookFramerate", "FlipbookLayout", "FlipbookMode", "FlipbookStartRandom", "Lifetime", "LightEmission", "LightInfluence", "LockedToPart", "Orientation", "Rate", "Rotation", "RotSpeed", "Shape", "ShapeInOut", "ShapePartial", "ShapeStyle", "Size", "Speed", "SpreadAngle", "Squash", "Texture", "TimeScale", "Transparency", "VelocityInheritance", "WindAffectsDrag", "ZOffset" },
    Beam = { "Brightness", "Color", "CurveSize0", "CurveSize1", "FaceCamera", "LightEmission", "LightInfluence", "Segments", "Texture", "TextureLength", "TextureMode", "TextureSpeed", "Transparency", "Width0", "Width1", "ZOffset" },
    Trail = { "Brightness", "Color", "FaceCamera", "Lifetime", "LightEmission", "LightInfluence", "MaxLength", "MinLength", "Texture", "TextureLength", "TextureMode", "Transparency", "WidthScale" },
    Light = { "Brightness", "Color", "Shadows" },
    PointLight = { "Range" },
    SpotLight = { "Range", "Angle", "Face" },
    SurfaceLight = { "Range", "Angle", "Face" },
    Highlight = { "DepthMode", "Enabled", "FillColor", "FillTransparency", "OutlineColor", "OutlineTransparency" }
};
local u53 = {};
local u54 = { "EmitDelay", "EmitDuration", "EmitCount" };

local function assign(p55, p56, p57) -- Line: 207
    local v58 = p57[p56];

    if p55[p56] ~= v58 then
        p55[p56] = v58;
    end;
end;

local function keysFor(p59) -- Line: 214
    -- upvalues: u53 (copy), u52 (copy)
    local v60 = u53[p59.ClassName];

    if not v60 then
        v60 = {};

        for i, v in u52 do
            if p59:IsA(i) then
                table.move(v, 1, #v, #v60 + 1, v60);
            end;
        end;

        u53[p59.ClassName] = v60;
    end;

    return v60;
end;

local function assignAll(p61, p62, p63) -- Line: 226
    for _, v in p63 do
        local v64 = p62[v];

        if p61[v] ~= v64 then
            p61[v] = v64;
        end;
    end;
end;

function u1.CopyProperties(p65, p66) -- Line: 235
    -- upvalues: keysFor (copy), assignAll (copy), assign (copy), u53 (copy), u52 (copy)
    if p65.ClassName == p66.ClassName then
        local v67 = keysFor(p65);

        if not pcall(assignAll, p66, p65, v67) then
            local v68 = {};

            for _, v in v67 do
                if pcall(assign, p66, v, p65) then
                    table.insert(v68, v);
                end;
            end;

            u53[p65.ClassName] = v68;
        end;
    else
        for i, v in u52 do
            if p65:IsA(i) and p66:IsA(i) then
                for _, v2 in v do
                    pcall(assign, p66, v2, p65);
                end;
            end;
        end;
    end;
end;

function u1.Copy(p69, p70) -- Line: 252
    -- upvalues: u1 (copy), u54 (copy)
    u1.CopyProperties(p69, p70);

    for _, v in u54 do
        p70:SetAttribute(v, p69:GetAttribute(v));
    end;
end;

local u71 = {
    ParticleEmitter = { "Size", "Speed", "Acceleration" },
    Beam = { "Width0", "Width1", "CurveSize0", "CurveSize1" },
    Trail = { "MinLength", "MaxLength" },
    Fire = { "Size", "Heat" },
    Smoke = { "Size", "RiseVelocity" }
};

function u1.CopyScale(p72, p73) -- Line: 264
    -- upvalues: u71 (copy), assignAll (copy)
    local v74 = u71[p72.ClassName];

    if v74 and p72.ClassName == p73.ClassName then
        pcall(assignAll, p73, p72, v74);
    end;
end;

function u1.Equal(p75, p76) -- Line: 271
    if typeof(p75) ~= typeof(p76) then
        return false;
    end;

    if typeof(p75) ~= "NumberSequence" and typeof(p75) ~= "ColorSequence" then
        return p75 == p76;
    end;

    local Keypoints = p75.Keypoints;
    local Keypoints2 = p76.Keypoints;

    if #Keypoints ~= #Keypoints2 then
        return false;
    end;

    for i, v in Keypoints do
        local v77 = Keypoints2[i];

        if v.Time ~= v77.Time or v.Value ~= v77.Value then
            return false;
        end;

        if typeof(p75) == "NumberSequence" and v.Envelope ~= v77.Envelope then
            return false;
        end;
    end;

    return true;
end;

function u1.Map(p78, p79, p80) -- Line: 286
    -- upvalues: u1 (copy)
    local v81 = p80 or {};
    v81[p78] = p79;
    local Children = p79:GetChildren();
    local v82 = 0;

    for i, child in p78:GetChildren() do
        local v83 = Children[i - v82];

        if child.Archivable then
            if v83 and v83.ClassName == child.ClassName then
                u1.Map(child, v83, v81);
            end;
        else
            v82 = v82 + 1;
        end;
    end;

    return v81;
end;

return u1;