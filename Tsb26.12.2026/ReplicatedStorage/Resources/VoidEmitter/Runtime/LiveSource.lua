-- ModuleScript: LiveSource
-- Path: ReplicatedStorage/Resources/VoidEmitter/Runtime/LiveSource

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

function u1.new(p5) -- Line: 16
    -- upvalues: u1 (copy), u2 (copy), u3 (copy), u4 (copy), Driven (copy), Attributes (copy)
    local u6 = setmetatable({
        dirty = false,
        driven = false,
        moved = false,
        whole = false,
        propertyEdited = false,
        destroyed = false,
        source = p5,
        edited = {},
        objects = {},
        connections = {}
    }, u1);

    local function mark() -- Line: 18
        -- upvalues: u6 (copy)
        u6.dirty = true;
        u6.whole = true;
    end;

    function u6.watch(u7, p8) -- Line: 19
        -- upvalues: u2 (ref), u3 (ref), u4 (ref), Driven (ref), Attributes (ref)
        if u7.objects[p8] or p8:IsA("LuaSourceContainer") then
            return;
        end;

        local u9 = p8;

        while p8 and p8 ~= u7.source do
            if p8.Name == "VoidEmitter_Preview" or p8.Name == "VoidEmitter_ParticlePreview" then
                return;
            end;

            p8 = p8.Parent;
        end;

        local u10;

        if u9:IsA("PVInstance") then
            u10 = u2;
        elseif u9:IsA("Attachment") then
            u10 = u3;
        elseif u9:IsA("Sound") then
            u10 = u4;
        else
            u10 = nil;
        end;

        local v14 = { u9.Changed:Connect(function(p11) -- Line: 28
                -- upvalues: u10 (copy), u7 (copy), Driven (ref), u9 (copy)
                local v12 = u10 and u10[p11];

                if v12 == 2 then
                    return;
                end;

                if v12 == 1 then
                    u7.moved = true;

                    return;
                end;

                if Driven.Is(u9, p11) then
                    u7.driven = true;

                    return;
                end;

                u7.dirty = true;
                u7.edited[u9] = true;
                u7.propertyEdited = true;
            end), u9.AttributeChanged:Connect(function(p13) -- Line: 36
                -- upvalues: Attributes (ref), u9 (copy), Driven (ref), u7 (copy)
                Attributes.Changed(u9);

                if Driven.Is(u9, "@" .. p13) then
                    u7.driven = true;

                    return;
                end;

                u7.dirty = true;
                u7.edited[u9] = true;
            end) };
        u7.objects[u9] = v14;
        Attributes.Watch(u9);
    end;

    function u6.tree(u15, p16) -- Line: 44
        -- upvalues: u6 (copy), Attributes (ref)
        u15:watch(p16);

        for _, descendant in p16:GetDescendants() do
            u15:watch(descendant);
        end;

        table.insert(u15.connections, p16.DescendantAdded:Connect(function(p17) -- Line: 47
            -- upvalues: u15 (copy), u6 (ref)
            u15:watch(p17);
            u6.dirty = true;
            u6.whole = true;
        end));
        table.insert(u15.connections, p16.DescendantRemoving:Connect(function(p18) -- Line: 48
            -- upvalues: u15 (copy), Attributes (ref), u6 (ref)
            local v19 = u15.objects[p18];

            if v19 then
                for _, v in v19 do
                    v:Disconnect();
                end;

                u15.objects[p18] = nil;
                Attributes.Unwatch(p18);
            end;

            u6.dirty = true;
            u6.whole = true;
        end));
    end;

    u6:tree(p5);

    return u6;
end;

function u1.Reference(p20, p21) -- Line: 62
    -- upvalues: u1 (copy)
    if p20.reference == p21 then
        return;
    end;

    if p20.referenceWatcher then
        p20.referenceWatcher:Destroy();
        p20.referenceWatcher = nil;
    end;

    p20.reference = p21;

    if p21 and (p21 ~= p20.source and (p21 ~= game and (p21 ~= workspace and (p21 ~= workspace.Terrain and not p21:IsDescendantOf(p20.source))))) then
        p20.referenceWatcher = u1.new(p21);
    end;

    p20.dirty = true;
end;

function u1.Consume(p22) -- Line: 72
    local dirty = p22.dirty;
    local referenceWatcher = p22.referenceWatcher;

    if referenceWatcher and referenceWatcher:Consume() then
        dirty = true;
        local v23 = referenceWatcher.lastWhole or not referenceWatcher.last;

        if not v23 then
            for i in referenceWatcher.last do
                if i ~= p22.source and not i:IsDescendantOf(p22.source) then
                    v23 = true;
                    break;
                end;
            end;
        end;

        if v23 then
            p22.whole = true;
        end;
    end;

    p22.dirty = false;

    if dirty then
        local v24 = not (p22.propertyEdited or p22.whole) and next(p22.edited) ~= nil;
        p22.lastAttributesOnly = v24;
        p22.propertyEdited = false;
        local v25 = p22.last or {};
        table.clear(v25);
        p22.last = p22.edited;
        p22.edited = v25;
        p22.lastWhole = p22.whole;
        p22.whole = false;
    end;

    return dirty;
end;

function u1.AttributesOnly(p26) -- Line: 98
    return p26.lastAttributesOnly == true;
end;

function u1.Edited(p27) -- Line: 100
    local last = p27.last;

    if p27.lastWhole or (not last or next(last) == nil) then
        return nil;
    end;

    return last;
end;

function u1.ConsumeDriven(p28) -- Line: 106
    local driven = p28.driven;
    local v29 = p28.referenceWatcher and p28.referenceWatcher:ConsumeDriven() and true or driven;
    p28.driven = false;

    return v29;
end;

function u1.ConsumeMoved(p30) -- Line: 113
    local v31 = p30.moved == true;
    p30.moved = false;

    return v31;
end;

function u1.Destroy(p32) -- Line: 119
    -- upvalues: Attributes (copy)
    if p32.destroyed then
        return;
    end;

    p32.destroyed = true;

    for i, v in p32.objects do
        for _, v2 in v do
            v2:Disconnect();
        end;

        Attributes.Unwatch(i);
    end;

    for _, v in p32.connections do
        v:Disconnect();
    end;

    if p32.referenceWatcher then
        p32.referenceWatcher:Destroy();
    end;

    table.clear(p32.objects);
    table.clear(p32.connections);
end;

local u33 = {};
local u34 = {};
u34.__index = u34;

function u34.Consume(p35) -- Line: 137
    local entry = p35.entry;

    if entry.watcher:Consume() then
        entry.edits = entry.edits + 1;
        local v36;

        if entry.watcher.Edited then
            v36 = entry.watcher:Edited();
        else
            v36 = nil;
        end;

        entry.edited = v36;
    end;

    local v37 = entry.edits - p35.edits;
    p35.edits = entry.edits;
    local v38;

    if v37 == 1 then
        v38 = entry.edited;
    else
        v38 = nil;
    end;

    p35.edited = v38;

    return v37 > 0;
end;

function u34.Edited(p39) -- Line: 150
    return p39.edited;
end;

function u34.ConsumeDriven(p40) -- Line: 152
    local entry = p40.entry;

    if entry.watcher:ConsumeDriven() then
        entry.drivens = entry.drivens + 1;
    end;

    local v41 = p40.drivens ~= entry.drivens;
    p40.drivens = entry.drivens;

    return v41;
end;

function u34.ConsumeMoved(p42) -- Line: 160
    local entry = p42.entry;

    if entry.watcher.ConsumeMoved and entry.watcher:ConsumeMoved() then
        entry.moves = entry.moves + 1;
    end;

    local v43 = p42.moves ~= entry.moves;
    p42.moves = entry.moves;

    return v43;
end;

function u34.Destroy(p44) -- Line: 168
    -- upvalues: u33 (copy)
    if p44.destroyed then
        return;
    end;

    p44.destroyed = true;
    local entry = p44.entry;
    entry.users = entry.users - 1;

    if entry.users > 0 then
        return;
    end;

    entry.watcher:Destroy();

    if u33[entry.source] == entry then
        u33[entry.source] = nil;
    end;
end;

function u1.Shared(p45) -- Line: 178
    -- upvalues: u33 (copy), u1 (copy), u34 (copy)
    local v46 = u33[p45];

    if not v46 then
        v46 = {
            users = 0,
            edits = 0,
            moves = 0,
            drivens = 0,
            source = p45,
            watcher = u1.new(p45)
        };
        u33[p45] = v46;
    end;

    v46.users = v46.users + 1;

    return setmetatable({
        entry = v46,
        edits = v46.edits,
        moves = v46.moves,
        drivens = v46.drivens
    }, u34);
end;

local u47 = {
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
local u48 = {};
local u49 = { "EmitDelay", "EmitDuration", "EmitCount" };

local function assign(p50, p51, p52) -- Line: 208
    p50[p51] = p52[p51];
end;

local function keysFor(p53) -- Line: 212
    -- upvalues: u48 (copy), u47 (copy)
    local v54 = u48[p53.ClassName];

    if not v54 then
        v54 = {};

        for i, v in u47 do
            if p53:IsA(i) then
                table.move(v, 1, #v, #v54 + 1, v54);
            end;
        end;

        u48[p53.ClassName] = v54;
    end;

    return v54;
end;

local function assignAll(p55, p56, p57) -- Line: 225
    for _, v in p57 do
        p55[v] = p56[v];
    end;
end;

function u1.CopyProperties(p58, p59) -- Line: 230
    -- upvalues: keysFor (copy), assignAll (copy), assign (copy), u48 (copy), u47 (copy)
    if p58.ClassName == p59.ClassName then
        local v60 = keysFor(p58);

        if not pcall(assignAll, p59, p58, v60) then
            local v61 = {};

            for _, v in v60 do
                if pcall(assign, p59, v, p58) then
                    table.insert(v61, v);
                end;
            end;

            u48[p58.ClassName] = v61;
        end;
    else
        for i, v in u47 do
            if p58:IsA(i) and p59:IsA(i) then
                for _, v2 in v do
                    pcall(assign, p59, v2, p58);
                end;
            end;
        end;
    end;
end;

function u1.Copy(p62, p63) -- Line: 247
    -- upvalues: u1 (copy), u49 (copy)
    u1.CopyProperties(p62, p63);

    for _, v in u49 do
        p63:SetAttribute(v, p62:GetAttribute(v));
    end;
end;

function u1.Equal(p64, p65) -- Line: 252
    if typeof(p64) ~= typeof(p65) then
        return false;
    end;

    if typeof(p64) ~= "NumberSequence" and typeof(p64) ~= "ColorSequence" then
        return p64 == p65;
    end;

    local Keypoints = p64.Keypoints;
    local Keypoints2 = p65.Keypoints;

    if #Keypoints ~= #Keypoints2 then
        return false;
    end;

    for i, v in Keypoints do
        local v66 = Keypoints2[i];

        if v.Time ~= v66.Time or v.Value ~= v66.Value then
            return false;
        end;

        if typeof(p64) == "NumberSequence" and v.Envelope ~= v66.Envelope then
            return false;
        end;
    end;

    return true;
end;

function u1.Map(p67, p68, p69) -- Line: 267
    -- upvalues: u1 (copy)
    local v70 = p69 or {};
    v70[p67] = p68;
    local Children = p68:GetChildren();
    local v71 = 0;

    for i, child in p67:GetChildren() do
        local v72 = Children[i - v71];

        if child.Archivable then
            if v72 and v72.ClassName == child.ClassName then
                u1.Map(child, v72, v70);
            end;
        else
            v71 = v71 + 1;
        end;
    end;

    return v70;
end;

return u1;