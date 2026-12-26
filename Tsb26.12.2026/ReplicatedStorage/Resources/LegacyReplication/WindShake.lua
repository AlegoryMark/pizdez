-- ModuleScript: WindShake
-- Path: ReplicatedStorage/Resources/LegacyReplication/WindShake

-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local RunService = game:GetService("RunService");
local script_Settings = require(script.Settings);
local script_VectorMap = require(script.VectorMap);
local FireCFrameChanged = Enum.BulkMoveMode.FireCFrameChanged;
local BindableEvent = Instance.new("BindableEvent");
local BindableEvent2 = Instance.new("BindableEvent");
local BindableEvent3 = Instance.new("BindableEvent");
local BindableEvent4 = Instance.new("BindableEvent");
local BindableEvent5 = Instance.new("BindableEvent");
local u1 = {
    RenderDistance = 150,
    MaxRefreshRate = 0.016666666666666666,
    Handled = 0,
    Active = 0,
    _bulkCount = 0,
    SharedSettings = script_Settings.new(script),
    ObjectMetadata = {},
    VectorMap = script_VectorMap.new(),
    _partList = table.create(500),
    _cframeList = table.create(500),
    ObjectShakeAdded = BindableEvent.Event,
    ObjectShakeRemoved = BindableEvent2.Event,
    ObjectShakeUpdated = BindableEvent3.Event,
    Paused = BindableEvent4.Event,
    Resumed = BindableEvent5.Event
};
local ObjectMetadata = u1.ObjectMetadata;
local _partList = u1._partList;
local _cframeList = u1._cframeList;
local u2 = 0;
local u3 = 0;
local u4 = 0;
local u5 = Vector3.new(0, 0, 0);
local u6 = 150;
local u7 = 0.016666666666666666;
local u8 = 0;
local u9 = 0;
local u10 = Vector3.new(0, 0, 0);
local u11 = 0;
local u12 = 0;

local function updateObject(p13: string, p14: any) -- Line: 94
    -- upvalues: ObjectMetadata (ref), u5 (ref), u6 (ref), u3 (ref), u7 (ref), u2 (ref), u11 (ref), u10 (ref), u8 (ref), u9 (ref), u4 (ref), u12 (ref), _partList (ref), _cframeList (ref)
    local v15 = ObjectMetadata[p14];

    if not v15 then
        return;
    end;

    local v16 = v15.LastUpdate or 0;
    local v17 = p13 == "Bone";
    local v18;

    if v17 then
        v18 = p14.WorldPosition;
    else
        v18 = v15.Origin.Position;
    end;

    local v19 = (u5 - v18).Magnitude / u6;
    local v20 = v19 * v19;
    local v21 = 1 / math.random(60, 120);

    if u3 * v20 + u7 >= u2 - v16 + v21 then
        return;
    end;

    v15.LastUpdate = u2;
    u11 = u11 + 1;
    local v22 = v15.WindDirection or u10;

    if v22.Magnitude < 0.00001 then
        return;
    end;

    local v23 = (v15.WindPower or u8) * 0.2;

    if v23 < 0.00001 then
        return;
    end;

    local v24 = u2 * ((v15.WindSpeed or u9) * 0.08);

    if v24 < 0.00001 then
        return;
    end;

    local Seed = v15.Seed;
    local v25 = (math.noise(v24, 0, Seed) + 0.4) * v23;
    local math_clamp_ret = math.clamp(u4 + v20, 0.1, 0.5);
    local v26 = v23 / 3;
    local PivotOffset = v15.PivotOffset;
    local v27;

    if PivotOffset then
        v27 = v15.Origin * PivotOffset;
    else
        v27 = v15.Origin;
    end;

    local v28 = v27:VectorToObjectSpace(v22);

    if v17 then
        p14.Transform = p14.Transform:Lerp(CFrame.fromAxisAngle(v28:Cross(Vector3.new(0, 1, 0)), -v25) * CFrame.Angles(math.noise(Seed, 0, v24) * v26, math.noise(Seed, v24, 0) * v26, math.noise(v24, Seed, 0) * v26) + v28 * v25 * v23, math_clamp_ret);

        return;
    end;

    local v29 = v27 * CFrame.fromAxisAngle(v28:Cross(Vector3.new(0, 1, 0)), -v25) * CFrame.Angles(math.noise(Seed, 0, v24) * v26, math.noise(Seed, v24, 0) * v26, math.noise(v24, Seed, 0) * v26);
    local PivotOffsetInverse = v15.PivotOffsetInverse;

    if PivotOffsetInverse then
        v29 = v29 * PivotOffsetInverse;
    end;

    u12 = u12 + 1;
    _partList[u12] = p14;
    _cframeList[u12] = p14.CFrame:Lerp(v29 + v22 * v25 * (v23 * 2), math_clamp_ret);
end;

local function onTagAdded(p30: userdata) -- Line: 183
    -- upvalues: u1 (copy)
    u1:AddObjectShake(p30);
end;

local function onTagRemoved(p31: userdata) -- Line: 187
    -- upvalues: u1 (copy)
    u1:RemoveObjectShake(p31);
end;

local u32 = 0;

local function onHeartbeat(p33: number) -- Line: 193
    -- upvalues: u32 (ref), u1 (copy)
    u32 = u32 + p33;

    if u32 < u1.MaxRefreshRate * 0.9 then
        return;
    end;

    local v34 = u32;
    u32 = 0;
    u1:Update(v34);
end;

local function onGlobalWindChanged() -- Line: 203
    -- upvalues: u1 (copy)
    u1:MatchWorkspaceWind();
end;

function u1.Connect(u35: table, p36: string, p37: userdata) -- Line: 209
    local u38 = u35[p36];
    local v39 = typeof(u38) == "function";
    assert(v39, "Unknown function: " .. p36);

    return p37:Connect(function(...) -- Line: 213
        -- upvalues: u38 (copy), u35 (copy)
        return u38(u35, ...);
    end);
end;

function u1.AddObjectShake(p40: table, p41: userdata, p42: table?) -- Line: 218
    -- upvalues: script_Settings (copy), BindableEvent (copy)
    if typeof(p41) ~= "Instance" then
        return;
    end;

    local v43 = p41:IsA("Bone");

    if not (v43 or p41:IsA("BasePart")) then
        return;
    end;

    local ObjectMetadata2 = p40.ObjectMetadata;

    if ObjectMetadata2[p41] then
        return;
    end;

    p40.Handled = p40.Handled + 1;
    local v44 = {
        _attributeConnection = false,
        _pivotConnection = false
    };
    local v45;

    if v43 then
        v45 = p41.WorldPosition;
    else
        v45 = p41.Position;
    end;

    v44.ChunkKey = p40.VectorMap:AddObject(v45, p41);
    v44.Seed = math.random(5000) * 0.32;
    local v46;

    if v43 then
        v46 = p41.WorldCFrame;
    else
        v46 = p41.CFrame;
    end;

    v44.Origin = v46;
    v44.LastUpdate = os.clock();
    script_Settings.bind(v44, p41);
    ObjectMetadata2[p41] = v44;

    if p42 then
        p40:UpdateObjectSettings(p41, p42);
    end;

    BindableEvent:Fire(p41);
end;

function u1.RemoveObjectShake(p47: table, p48: userdata) -- Line: 260
    -- upvalues: script_Settings (copy), BindableEvent2 (copy)
    if typeof(p48) ~= "Instance" then
        return;
    end;

    local ObjectMetadata2 = p47.ObjectMetadata;
    local v49 = ObjectMetadata2[p48];

    if v49 then
        p47.Handled = p47.Handled - 1;
        ObjectMetadata2[p48] = nil;
        script_Settings.unbind(v49);
        p47.VectorMap:RemoveObject(v49.ChunkKey, p48);

        if p48:IsA("BasePart") then
            p48.CFrame = v49.Origin;
        elseif p48:IsA("Bone") then
            p48.WorldCFrame = v49.Origin;
        end;
    end;

    BindableEvent2:Fire(p48);
end;

function u1.Update(p50: table, p51: number) -- Line: 284
    -- upvalues: u2 (ref), u3 (ref), u4 (ref), u5 (ref), u6 (ref), u7 (ref), u8 (ref), u9 (ref), u10 (ref), ObjectMetadata (ref), _partList (ref), _cframeList (ref), u11 (ref), u12 (ref), updateObject (copy), FireCFrameChanged (copy)
    debug.profilebegin("WindShake");
    debug.profilebegin("Update");
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local SharedSettings = p50.SharedSettings;
    u2 = os.clock();
    u3 = p51 * 3;
    u4 = math.min(1, p51 * 5);
    u5 = workspace_CurrentCamera.CFrame.Position;
    u6 = p50.RenderDistance;
    u7 = p50.MaxRefreshRate;
    u8 = SharedSettings.WindPower;
    u9 = SharedSettings.WindSpeed;
    u10 = SharedSettings.WindDirection;
    ObjectMetadata = p50.ObjectMetadata;
    _partList = p50._partList;
    _cframeList = p50._cframeList;
    u11 = 0;
    u12 = 0;
    p50.VectorMap:ForEachObjectInView(workspace_CurrentCamera, u6, updateObject);
    local v52 = u12;

    for i = v52 + 1, p50._bulkCount do
        _partList[i] = nil;
        _cframeList[i] = nil;
        local _ = i;
    end;

    p50._bulkCount = v52;
    p50.Active = u11;
    debug.profileend();

    if v52 > 0 then
        workspace:BulkMoveTo(_partList, _cframeList, FireCFrameChanged);
    end;

    debug.profileend();
end;

function u1.Pause(p53) -- Line: 330
    -- upvalues: BindableEvent4 (copy)
    if p53.UpdateConnection then
        p53.UpdateConnection:Disconnect();
        p53.UpdateConnection = nil;
    end;

    p53.Active = 0;
    p53.Running = false;
    BindableEvent4:Fire();
end;

function u1.Resume(p54) -- Line: 342
    -- upvalues: RunService (copy), onHeartbeat (copy), BindableEvent5 (copy)
    if p54.Running then
        return;
    end;

    p54.Running = true;
    p54.UpdateConnection = RunService.Heartbeat:Connect(onHeartbeat);
    BindableEvent5:Fire();
end;

function u1.Init(p55: table, p56: table?) -- Line: 355
    -- upvalues: CollectionService (copy), onTagAdded (copy), onTagRemoved (copy), onGlobalWindChanged (copy)
    if p55.Initialized then
        return;
    end;

    local Attribute = script:GetAttribute("WindPower");
    local Attribute2 = script:GetAttribute("WindSpeed");
    local Attribute3 = script:GetAttribute("WindDirection");

    if typeof(Attribute) ~= "number" then
        script:SetAttribute("WindPower", 0.5);
    end;

    if typeof(Attribute2) ~= "number" then
        script:SetAttribute("WindSpeed", 20);
    end;

    if typeof(Attribute3) ~= "Vector3" then
        script:SetAttribute("WindDirection", Vector3.new(0.5, 0, 0.5));
    end;

    p55.Initialized = true;
    p55.AddedConnection = CollectionService:GetInstanceAddedSignal("WindShake"):Connect(onTagAdded);
    p55.RemovedConnection = CollectionService:GetInstanceRemovedSignal("WindShake"):Connect(onTagRemoved);

    for _, v in CollectionService:GetTagged("WindShake") do
        p55:AddObjectShake(v);
    end;

    if p56 and p56.MatchWorkspaceWind then
        p55:MatchWorkspaceWind();
        p55.WorkspaceWindConnection = workspace:GetPropertyChangedSignal("GlobalWind"):Connect(onGlobalWindChanged);
    end;

    p55:Resume();
end;

function u1.Cleanup(p57) -- Line: 398
    -- upvalues: script_Settings (copy)
    if not p57.Initialized then
        return;
    end;

    p57:Pause();

    if p57.AddedConnection then
        p57.AddedConnection:Disconnect();
        p57.AddedConnection = nil;
    end;

    if p57.RemovedConnection then
        p57.RemovedConnection:Disconnect();
        p57.RemovedConnection = nil;
    end;

    if p57.WorkspaceWindConnection then
        p57.WorkspaceWindConnection:Disconnect();
        p57.WorkspaceWindConnection = nil;
    end;

    for _, v in p57.ObjectMetadata do
        script_Settings.unbind(v);
    end;

    table.clear(p57.ObjectMetadata);
    p57.VectorMap:ClearAll();
    table.clear(p57._partList);
    table.clear(p57._cframeList);
    p57._bulkCount = 0;
    p57.Handled = 0;
    p57.Active = 0;
    p57.Initialized = false;
end;

function u1.UpdateObjectSettings(p58: table, p59: userdata, p60: table) -- Line: 437
    -- upvalues: BindableEvent3 (copy)
    if typeof(p59) ~= "Instance" then
        return;
    end;

    if typeof(p60) ~= "table" then
        return;
    end;

    if not p58.ObjectMetadata[p59] and p59 ~= script then
        return;
    end;

    for i, v in p60 do
        p59:SetAttribute(i, v);
    end;

    p58:RefreshObject(p59);
    BindableEvent3:Fire(p59);
end;

function u1.RefreshObject(p61: table, p62: userdata) -- Line: 460
    -- upvalues: script_Settings (copy)
    local v63 = p61.ObjectMetadata[p62];

    if v63 and not v63._attributeConnection then
        script_Settings.refresh(v63, p62);
    end;
end;

function u1.UpdateAllObjectSettings(p64: table, p65: table) -- Line: 467
    -- upvalues: BindableEvent3 (copy)
    if typeof(p65) ~= "table" then
        return;
    end;

    for i, _ in p64.ObjectMetadata do
        local v66 = i;

        for i2, v in p65 do
            v66:SetAttribute(i2, v);
        end;

        p64:RefreshObject(v66);
        BindableEvent3:Fire(v66);
    end;
end;

function u1.SetDefaultSettings(p67: table, p68: table) -- Line: 481
    p67:UpdateObjectSettings(script, p68);
end;

function u1.MatchWorkspaceWind(p69) -- Line: 485
    local workspace_GlobalWind = workspace.GlobalWind;
    local Unit = workspace_GlobalWind.Unit;
    local Magnitude = workspace_GlobalWind.Magnitude;
    local v70, v71;

    if Magnitude > 0 then
        v70 = Magnitude <= 1 and 0.3 or math.log10(Magnitude) + 0.2;

        if Magnitude < 100 then
            v71 = Magnitude * 1.2 + 5;
        else
            v71 = 125;
        end;
    else
        v71 = 0;
        v70 = 0;
    end;

    p69:SetDefaultSettings({
        WindDirection = Unit,
        WindSpeed = v71,
        WindPower = v70
    });
end;

return u1;