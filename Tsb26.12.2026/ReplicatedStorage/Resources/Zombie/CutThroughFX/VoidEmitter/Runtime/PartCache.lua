-- ModuleScript: PartCache
-- Path: ReplicatedStorage/Resources/Zombie/CutThroughFX/VoidEmitter/Runtime/PartCache

-- Decompiled with Potassium's decompiler.

local u1 = {};
local CFrame_new_ret = CFrame.new(0, 10000000, 0);
local u2 = {
    Block = Enum.PartType.Block,
    Cylinder = Enum.PartType.Cylinder,
    Ball = Enum.PartType.Ball
};
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;
local u3 = {};
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = setmetatable({}, {
    __mode = "k"
});
local u6 = nil;
local u7 = 0;
local u8 = false;

local function home() -- Line: 17
    -- upvalues: u6 (ref)
    if u6 and u6.Parent then
        return u6;
    end;

    u6 = Instance.new("Folder");
    u6.Name = "VoidEmitter_PartCache";
    u6.Archivable = false;
    u6.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;

    return u6;
end;

local function pool(p9) -- Line: 25
    -- upvalues: u3 (copy), u2 (copy)
    local v10 = u3[p9];

    if not v10 then
        local v11 = u2[p9];
        local v12 = "Unknown part shape " .. tostring(p9);
        assert(v11, v12);
        v10 = {
            made = 0,
            free = {}
        };
        u3[p9] = v10;
    end;

    return v10;
end;

local function make(p13, p14) -- Line: 35
    -- upvalues: u2 (copy), CFrame_new_ret (copy), u4 (copy), u5 (copy)
    local Part = Instance.new("Part");
    local v15 = u2[p13];
    local Neon = Enum.Material.Neon;
    Part.Name = "VoidEmitterBoltPart";
    Part.Shape = v15;
    Part.Material = Neon;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanTouch = false;
    Part.CanQuery = false;
    Part.CastShadow = false;
    Part.Archivable = false;
    Part.Locked = true;
    local Smooth = Enum.SurfaceType.Smooth;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Smooth;
    Part.Size = Vector3.new(0.05, 0.05, 0.05);
    Part.Transparency = 1;
    Part.CFrame = CFrame_new_ret;
    Part.Parent = p14;
    u4[Part] = p13;
    u5[Part] = {
        Transparency = 1,
        Size = Part.Size,
        Color = Part.Color,
        CFrame = CFrame_new_ret
    };

    return Part;
end;

local function trim() -- Line: 48
    -- upvalues: u8 (ref), u7 (ref), trim (copy), u3 (copy), u4 (copy), u5 (copy)
    u8 = false;
    local v16 = os.clock() - u7;

    if v16 >= 8 then
        for _, v in u3 do
            local v17 = v;

            while #v17.free > 200 do
                local table_remove_ret = table.remove(v17.free);
                v17.made = v17.made - 1;
                u4[table_remove_ret] = nil;
                u5[table_remove_ret] = nil;
                table_remove_ret:Destroy();
            end;
        end;

        return;
    end;

    u8 = true;
    task.delay(8 - v16 + 0.1, trim);
end;

local function scheduleTrim() -- Line: 66
    -- upvalues: u8 (ref), trim (copy)
    if u8 then
        return;
    end;

    u8 = true;
    task.delay(8.1, trim);
end;

function u1.Take(p18, p19) -- Line: 73
    -- upvalues: pool (copy), u6 (ref), u7 (ref), make (copy)
    local v20 = pool(p18);
    local v21;

    if u6 and u6.Parent then
        v21 = u6;
    else
        u6 = Instance.new("Folder");
        u6.Name = "VoidEmitter_PartCache";
        u6.Archivable = false;
        u6.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
        v21 = u6;
    end;

    u7 = os.clock();
    local v22 = nil;
    local v23;

    while true do
        if #v20.free <= 0 then
            v23 = v22;
            break;
        end;

        v23 = table.remove(v20.free);

        if v23.Parent == v21 then
            break;
        end;

        v20.made = v20.made - 1;
    end;

    if not v23 then
        v23 = make(p18, v21);
        v20.made = v20.made + 1;
    end;

    if p19 and v23.Parent ~= p19 then
        v23.Parent = p19;
    end;

    return v23;
end;

function u1.GiveAll(p24) -- Line: 91
    -- upvalues: u6 (ref), u4 (copy), u5 (copy), pool (copy), CFrame_new_ret (copy), FireCFrameChanged (copy), u8 (ref), trim (copy)
    local u25;

    if u6 and u6.Parent then
        u25 = u6;
    else
        u6 = Instance.new("Folder");
        u6.Name = "VoidEmitter_PartCache";
        u6.Archivable = false;
        u6.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
        u25 = u6;
    end;

    local v26 = {};
    local v27 = {};

    for _, v in p24 do
        local v28 = u4[v];

        if v28 then
            if v.Parent == u25 or pcall(function() -- Line: 97
                -- upvalues: v (copy), u25 (copy)
                v.Parent = u25;
            end) then
                local v29 = u5[v];

                if v29.Transparency ~= 1 then
                    v29.Transparency = 1;
                    v.Transparency = 1;
                end;

                if v29.CFrame ~= CFrame_new_ret then
                    v29.CFrame = CFrame_new_ret;
                    table.insert(v26, v);
                    table.insert(v27, CFrame_new_ret);
                end;

                local free = pool(v28).free;
                table.insert(free, v);
            else
                u4[v] = nil;
                u5[v] = nil;
                local v30 = pool(v28);
                v30.made = v30.made - 1;
            end;
        end;
    end;

    if #v26 > 0 then
        workspace:BulkMoveTo(v26, v27, FireCFrameChanged);
    end;

    if u8 then
        return;
    end;

    u8 = true;
    task.delay(8.1, trim);
end;

function u1.Give(p31) -- Line: 114
    -- upvalues: u1 (copy)
    u1.GiveAll({ p31 });
end;

function u1.Prewarm(u32, p33) -- Line: 116
    -- upvalues: pool (copy), u7 (ref), u6 (ref), make (copy), u8 (ref), trim (copy)
    local u34 = pool(u32);
    local v35 = u34.wanted or 0;
    local math_floor_ret = math.floor(p33);
    local math_clamp_ret = math.clamp(math_floor_ret, 0, 2000);
    u34.wanted = math.max(v35, math_clamp_ret);
    u7 = os.clock();

    if u34.warming or #u34.free >= u34.wanted then
        return;
    end;

    u34.warming = true;
    task.spawn(function() -- Line: 122
        -- upvalues: u34 (copy), u6 (ref), make (ref), u32 (copy), u8 (ref), trim (ref)
        while #u34.free < u34.wanted do
            local v36;

            if u6 and u6.Parent then
                v36 = u6;
            else
                u6 = Instance.new("Folder");
                u6.Name = "VoidEmitter_PartCache";
                u6.Archivable = false;
                u6.Parent = workspace:FindFirstChild("Thrown") or workspace.Terrain;
                v36 = u6;
            end;

            for i = 1, math.min(48, u34.wanted - #u34.free) do
                local free = u34.free;
                local v37 = make(u32, v36);
                table.insert(free, v37);
                local v38 = u34;
                v38.made = v38.made + 1;
                local _ = i;
            end;

            task.wait();
        end;

        u34.warming = false;
        u34.wanted = 0;

        if u8 then
            return;
        end;

        u8 = true;
        task.delay(8.1, trim);
    end);
end;

function u1.SetSize(p39, p40) -- Line: 136
    -- upvalues: u5 (copy)
    local v41 = u5[p39];

    if v41 then
        if v41.Size ~= p40 then
            v41.Size = p40;
            p39.Size = p40;
        end;

        return;
    end;

    p39.Size = p40;
end;

function u1.SetColor(p42, p43) -- Line: 141
    -- upvalues: u5 (copy)
    local v44 = u5[p42];

    if v44 then
        if v44.Color ~= p43 then
            v44.Color = p43;
            p42.Color = p43;
        end;

        return;
    end;

    p42.Color = p43;
end;

function u1.SetTransparency(p45, p46) -- Line: 146
    -- upvalues: u5 (copy)
    local v47 = u5[p45];

    if v47 then
        if v47.Transparency ~= p46 then
            v47.Transparency = p46;
            p45.Transparency = p46;
        end;

        return;
    end;

    p45.Transparency = p46;
end;

local u48 = {};
u48.__index = u48;

function u1.Mover() -- Line: 155
    -- upvalues: u48 (copy)
    return setmetatable({
        count = 0,
        parts = {},
        frames = {}
    }, u48);
end;

function u48.Place(p49, p50, p51) -- Line: 159
    -- upvalues: u5 (copy)
    local v52 = u5[p50];

    if v52 then
        if v52.CFrame == p51 then
            return;
        end;

        v52.CFrame = p51;
    end;

    local v53 = p49.count + 1;
    p49.count = v53;
    local frames = p49.frames;
    p49.parts[v53] = p50;
    frames[v53] = p51;
end;

function u48.Flush(p54) -- Line: 170
    -- upvalues: FireCFrameChanged (copy)
    if p54.count == 0 then
        return;
    end;

    if not pcall(workspace.BulkMoveTo, workspace, p54.parts, p54.frames, FireCFrameChanged) then
        for i, v in p54.parts do
            if v.Parent then
                v.CFrame = p54.frames[i];
            end;
        end;
    end;

    table.clear(p54.parts);
    table.clear(p54.frames);
    p54.count = 0;
end;

function u1.Stats() -- Line: 179
    -- upvalues: u3 (copy)
    local v55 = {};

    for i, v in u3 do
        v55[i] = {
            made = v.made,
            free = #v.free
        };
    end;

    return v55;
end;

function u1.Clear() -- Line: 185
    -- upvalues: u3 (copy), u4 (copy), u5 (copy), u6 (ref)
    for _, v in u3 do
        local v56 = v;

        for _, v2 in v.free do
            u4[v2] = nil;
            u5[v2] = nil;
        end;

        v56.made = v56.made - #v56.free;
        table.clear(v56.free);
    end;

    if u6 then
        u6:Destroy();
        u6 = nil;
    end;
end;

return u1;