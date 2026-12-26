-- ModuleScript: CleaveModule
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/KingOfCurses/Kit/Sukuna/Utils/CleaveModule

-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local u1 = {};
u1.__index = u1;
local u2 = {
    Enabled = true,
    EmissionRate = 15,
    Lifetime = 1.5,
    StartSizeMin = Vector3.new(0.1, 2, 0.05),
    StartSizeMax = Vector3.new(0.2, 4, 0.08),
    EndSizeMin = Vector3.new(0.05, 1, 0.03),
    EndSizeMax = Vector3.new(0.15, 3, 0.06),
    SpawnRegion = nil,
    SpreadRadius = 5,
    RandomRotation = true,
    RotationSpeedMin = 50,
    RotationSpeedMax = 200,
    StartTransparency = 0,
    EndTransparency = 1,
    MaxCleaves = 50,
    Parent = nil,
    Color = Color3.fromRGB(255, 50, 50),
    Material = Enum.Material.Neon
};
local Random_new_ret = Random.new();

local function mergeConfig(p3: table?) -- Line: 48
    -- upvalues: u2 (copy)
    local table_clone_ret = table.clone(u2);

    if p3 then
        for i, v in pairs(p3) do
            table_clone_ret[i] = v;
        end;
    end;

    return table_clone_ret;
end;

local function getEffectsParent(p4) -- Line: 58
    if p4.Parent then
        return p4.Parent;
    end;

    return workspace:WaitForChild("Thrown");
end;

local function resolveConfig(p5, p6) -- Line: 66
    -- upvalues: u2 (copy)
    local v7 = typeof(p5);

    if v7 == "Instance" then
        local v8 = typeof(p6) == "table" and p6 and p6 or nil;
        local table_clone_ret = table.clone(u2);

        if v8 then
            for i, v in pairs(v8) do
                table_clone_ret[i] = v;
            end;
        end;

        return table_clone_ret, p5;
    end;

    if v7 ~= "table" then
        return table.clone(u2), nil;
    end;

    local table_clone_ret = table.clone(u2);

    if p5 then
        for i, v in pairs(p5) do
            table_clone_ret[i] = v;
        end;
    end;

    return table_clone_ret, nil;
end;

function u1.new(p9, p10) -- Line: 77
    -- upvalues: u1 (copy), u2 (copy)
    local v11 = setmetatable({}, u1);
    local v12 = typeof(p9);
    local v13;

    if v12 == "Instance" then
        local v14 = typeof(p10) == "table" and p10 and p10 or nil;
        v13 = table.clone(u2);

        if v14 then
            for i, v in pairs(v14) do
                v13[i] = v;
            end;
        end;
    elseif v12 == "table" then
        v13 = table.clone(u2);

        if p9 then
            for i, v in pairs(p9) do
                v13[i] = v;
            end;
        end;

        p9 = nil;
    else
        v13 = table.clone(u2);
        p9 = nil;
    end;

    v11.Config = v13;
    v11.CleaveParts = {};

    for _, child in ipairs(script:GetChildren()) do
        if child:IsA("MeshPart") and child.Name == "CleaveParts" then
            table.insert(v11.CleaveParts, child);
        end;
    end;

    if p9 and p9:IsA("Instance") then
        for _, child in ipairs(p9:GetChildren()) do
            if child:IsA("MeshPart") and child.Name == "CleaveParts" then
                table.insert(v11.CleaveParts, child);
            end;
        end;
    end;

    if #v11.CleaveParts == 0 then
        error(
            "CleaveVFX: No MeshParts named \'CleaveParts\' found (either under the ModuleScript or in the provided folder).",
            2
        );
    end;

    v11._active = {
        head = 1,
        count = 0,
        queue = {},
        indexMap = {}
    };
    v11._emitConnection = nil;
    v11._enabled = v11.Config.Enabled;
    v11._lastEmitTime = 0;

    return v11;
end;

function u1._getRandomPositionInPart(p15: table, p16: userdata) -- Line: 117
    -- upvalues: Random_new_ret (copy)
    local Size = p16.Size;
    local CFrame2 = p16.CFrame;
    local v17 = Random_new_ret:NextNumber(-0.5, 0.5) * Size.X;
    local v18 = Random_new_ret:NextNumber(-0.5, 0.5) * Size.Y;
    local v19 = Random_new_ret:NextNumber(-0.5, 0.5) * Size.Z;

    return CFrame2 * CFrame.new(v17, v18, v19);
end;

function u1._getSpawnCFrame(p20: table, p21) -- Line: 126
    -- upvalues: Random_new_ret (copy)
    local SpawnRegion = p20.Config.SpawnRegion;

    if SpawnRegion and SpawnRegion:IsA("BasePart") then
        return p20:_getRandomPositionInPart(SpawnRegion);
    end;

    local SpreadRadius = p20.Config.SpreadRadius;
    local v22 = Random_new_ret:NextNumber(-SpreadRadius, SpreadRadius);
    local v23 = Random_new_ret:NextNumber(-SpreadRadius, SpreadRadius);
    local v24 = Random_new_ret:NextNumber(-SpreadRadius, SpreadRadius);

    return p21 * CFrame.new(v22, v23, v24);
end;

function u1._getRandomSize(p25: table, p26: vector, p27: vector) -- Line: 139
    -- upvalues: Random_new_ret (copy)
    local v28 = p26.X + Random_new_ret:NextNumber() * (p27.X - p26.X);
    local v29 = p26.Y + Random_new_ret:NextNumber() * (p27.Y - p26.Y);
    local v30 = p26.Z + Random_new_ret:NextNumber() * (p27.Z - p26.Z);

    return Vector3.new(v28, v29, v30);
end;

function u1._getRandomRotation(p31) -- Line: 147
    -- upvalues: Random_new_ret (copy)
    local CFrame_Angles = CFrame.Angles;
    local v32 = Random_new_ret:NextInteger(0, 360);
    local math_rad_ret = math.rad(v32);
    local v33 = Random_new_ret:NextInteger(0, 360);
    local math_rad_ret2 = math.rad(v33);
    local v34 = Random_new_ret:NextInteger(0, 360);

    return CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v34)));
end;

function u1._activeAdd(p35: table, p36: userdata) -- Line: 155
    local _active = p35._active;
    _active.count = _active.count + 1;
    local v37 = #_active.queue + 1;
    _active.queue[v37] = p36;
    _active.indexMap[p36] = v37;

    while p35.Config.MaxCleaves < _active.count do
        local head = _active.head;
        local v38 = _active.queue[head];

        if v38 then
            v38:Destroy();
            p35:_activeRemove(v38);
        else
            _active.head = head + 1;

            if _active.head > #_active.queue then
                break;
            end;
        end;
    end;
end;

function u1._activeRemove(p39: table, p40: userdata) -- Line: 178
    local _active = p39._active;
    local v41 = _active.indexMap[p40];

    if not v41 then
        return;
    end;

    _active.indexMap[p40] = nil;

    if _active.queue[v41] == p40 then
        _active.queue[v41] = nil;
    end;

    _active.count = _active.count - 1;

    while _active.queue[_active.head] == nil and _active.head <= #_active.queue do
        _active.head = _active.head + 1;
    end;
end;

function u1._createCleave(u42: table, p43) -- Line: 196
    -- upvalues: Random_new_ret (copy), TweenService (copy)
    local CleaveParts = u42.CleaveParts;
    local u44 = CleaveParts[Random_new_ret:NextInteger(1, #CleaveParts)]:Clone();
    u44.CanCollide = false;
    u44.Anchored = true;
    u44.Material = u42.Config.Material;
    u44.Color = u42.Config.Color;
    u44.Transparency = u42.Config.StartTransparency;
    u44.Size = u42:_getRandomSize(u42.Config.StartSizeMin, u42.Config.StartSizeMax);
    local v45 = u42:_getSpawnCFrame(p43);

    if u42.Config.RandomRotation then
        v45 = v45 * u42:_getRandomRotation();
    end;

    u44.CFrame = v45;
    local Config = u42.Config;
    local v46;

    if Config.Parent then
        v46 = Config.Parent;
    else
        v46 = workspace:WaitForChild("Thrown");
    end;

    u44.Parent = v46;
    local v47 = u42:_getRandomSize(u42.Config.EndSizeMin, u42.Config.EndSizeMax);
    local Lifetime = u42.Config.Lifetime;
    TweenService:Create(u44, TweenInfo.new(Lifetime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = v47
    }):Play();
    TweenService:Create(u44, TweenInfo.new(Lifetime, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Transparency = u42.Config.EndTransparency
    }):Play();

    if u42.Config.RandomRotation then
        local v48 = Random_new_ret:NextInteger(u42.Config.RotationSpeedMin, u42.Config.RotationSpeedMax) * Lifetime;
        local math_rad_ret = math.rad(v48);
        local v49 = Random_new_ret:NextNumber(-1, 1);
        local v50 = Random_new_ret:NextNumber(-1, 1);
        local Vector3_new_ret = Vector3.new(v49, v50, Random_new_ret:NextNumber(-1, 1));
        local v51 = Vector3_new_ret.Magnitude < 0.0001 and Vector3.new(0, 1, 0) or Vector3_new_ret.Unit;
        TweenService:Create(u44, TweenInfo.new(Lifetime, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
            CFrame = v45 * CFrame.fromAxisAngle(v51, math_rad_ret)
        }):Play();
    end;

    u42:_activeAdd(u44);
    task.delay(Lifetime, function() -- Line: 257
        -- upvalues: u44 (copy), u42 (copy)
        if u44.Parent then
            u44:Destroy();
        end;

        u42:_activeRemove(u44);
    end);

    return u44;
end;

function u1.Emit(p52, p53) -- Line: 267
    if not p52._enabled then
        return;
    end;

    local v54 = nil;
    local v55 = typeof(p53);

    if v55 == "CFrame" then
        v54 = p53;
    elseif v55 == "Vector3" then
        v54 = CFrame.new(p53);
    elseif v55 == "Instance" then
        if p53:IsA("Attachment") then
            v54 = p53.WorldCFrame;
        elseif p53:IsA("BasePart") then
            v54 = p53.CFrame;
        end;
    end;

    if v54 then
        p52:_createCleave(v54);

        return;
    end;

    warn("CleaveVFX:Emit - Invalid position");
end;

function u1.EmitBurst(u56: table, u57: any, p58: number?) -- Line: 296
    -- upvalues: Random_new_ret (copy)
    for i = 1, p58 or 10 do
        task.delay(Random_new_ret:NextNumber(0, 0.05), function() -- Line: 299
            -- upvalues: u56 (copy), u57 (copy)
            u56:Emit(u57);
        end);
        local _ = i;
    end;
end;

function u1.StartEmission(u59, u60) -- Line: 305
    -- upvalues: RunService (copy)
    u59:StopEmission();
    u59._enabled = true;
    u59._lastEmitTime = os.clock();
    u59._emitConnection = RunService.Heartbeat:Connect(function() -- Line: 310
        -- upvalues: u59 (copy), u60 (copy)
        if not u59._enabled then
            return;
        end;

        local EmissionRate = u59.Config.EmissionRate;

        if EmissionRate <= 0 then
            return;
        end;

        local os_clock_ret = os.clock();

        if 1 / EmissionRate <= os_clock_ret - u59._lastEmitTime then
            u59:Emit(u60);
            u59._lastEmitTime = os_clock_ret;
        end;
    end);
end;

function u1.StopEmission(p61) -- Line: 329
    local _emitConnection = p61._emitConnection;

    if _emitConnection then
        _emitConnection:Disconnect();
        p61._emitConnection = nil;
    end;
end;

function u1.SetEnabled(p62: table, p63: boolean) -- Line: 337
    p62._enabled = p63;

    if not p63 then
        p62:StopEmission();
    end;
end;

function u1.IsEnabled(p64) -- Line: 344
    return p64._enabled;
end;

function u1.ClearAll(p65) -- Line: 348
    local _active = p65._active;

    for i in pairs(_active.indexMap) do
        if i.Parent then
            i:Destroy();
        end;
    end;

    _active.queue = {};
    _active.indexMap = {};
    _active.head = 1;
    _active.count = 0;
end;

function u1.UpdateConfig(p66: table, p67: table) -- Line: 361
    for i, v in pairs(p67) do
        p66.Config[i] = v;
    end;
end;

function u1.Destroy(p68) -- Line: 367
    p68:StopEmission();
    p68:ClearAll();
end;

return u1;