-- ModuleScript: RollLock
-- Path: ReplicatedStorage/RaceGame/Part_Icles/RollLock

-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local VisualHost = require(script.Parent.VisualHost);
local InstanceMap = require(script.Parent.InstanceMap);
local PartConstants = require(script.Parent.PartConstants);
local Graph = require(script.Parent.Graph);
local u1 = { "Acceleration", "Brightness", "Color", "Drag", "EmissionDirection", "FlipbookFramerate", "FlipbookLayout", "FlipbookMode", "FlipbookStartRandom", "FlipbookSizeX", "FlipbookSizeY", "Lifetime", "LightEmission", "LightInfluence", "LockedToPart", "Orientation", "RotSpeed", "Shape", "ShapeInOut", "ShapePartial", "ShapeStyle", "Size", "Speed", "Squash", "Texture", "TimeScale", "Transparency", "VelocityInheritance", "WindAffectsDrag", "ZOffset" };
local u2 = {};
local u3 = {};

for _, v in ipairs(u1) do
    u2[v] = true;
end;

local u4 = {};
local u5 = {};
local u6 = {};
local u7 = {};
local u8 = 0;
local u9 = InstanceMap.new();
local u10 = 0;
local u11 = nil;
local u12 = nil;

function u3.engineTop(p13) -- Line: 65
    local v14 = Vector3.new(0, 1, 0) - p13 * p13.Y;

    return v14.Magnitude < 0.0001 and (p13.Y > 0 and Vector3.new(-0, -0, -1) or Vector3.new(0, 0, 1)) or v14.Unit;
end;

function u3.correction(p15, p16) -- Line: 76
    -- upvalues: u3 (copy)
    local v17 = p15:VectorToWorldSpace(p16);
    local v18 = u3.engineTop(v17);
    local v19 = p15:VectorToWorldSpace(u3.engineTop(p16));
    local v20 = v17:Dot(v18:Cross(v19));
    local v21 = v18:Dot(v19);
    local math_atan2_ret = math.atan2(v20, v21);

    return -math.deg(math_atan2_ret);
end;

local function spreadAxes(p22) -- Line: 83
    if math.abs(p22.Y) > 0.5 then
        return Vector3.new(1, 0, 0), Vector3.new(0, 0, 1);
    end;

    if math.abs(p22.Z) > 0.5 then
        return Vector3.new(1, 0, 0), Vector3.new(0, 1, 0);
    end;

    return Vector3.new(0, 0, 1), Vector3.new(0, 1, 0);
end;

function u3.tilt(p23, p24, p25) -- Line: 92
    local v26, v27;

    if math.abs(p23.Y) > 0.5 then
        v26 = Vector3.new(1, 0, 0);
        v27 = Vector3.new(0, 0, 1);
    elseif math.abs(p23.Z) > 0.5 then
        v26 = Vector3.new(1, 0, 0);
        v27 = Vector3.new(0, 1, 0);
    else
        v26 = Vector3.new(0, 0, 1);
        v27 = Vector3.new(0, 1, 0);
    end;

    local CFrame_fromAxisAngle = CFrame.fromAxisAngle;
    local v28 = p25:NextNumber(-p24.X, p24.X);
    local v29 = CFrame_fromAxisAngle(v26, (math.rad(v28)));
    local CFrame_fromAxisAngle2 = CFrame.fromAxisAngle;
    local v30 = p25:NextNumber(-p24.Y, p24.Y);
    local v31 = (v29 * CFrame_fromAxisAngle2(v27, (math.rad(v30)))):VectorToWorldSpace(p23);
    local v32 = p23:Cross(v31);

    if v32.Magnitude < 0.0001 then
        return CFrame.identity;
    end;

    local CFrame_fromAxisAngle3 = CFrame.fromAxisAngle;
    local Unit = v32.Unit;
    local v33 = p23:Dot(v31);
    local math_clamp_ret = math.clamp(v33, -1, 1);

    return CFrame_fromAxisAngle3(Unit, (math.acos(math_clamp_ret)));
end;

local function parentFrame(p34) -- Line: 104
    -- upvalues: PartConstants (copy)
    return PartConstants.resolveLinkCFrame(p34.Parent);
end;

local u35 = {
    RotSpeedX = "_staticRotSpeedX",
    RotSpeedY = "_staticRotSpeedY",
    RotSpeedZ = "_staticRotSpeedZ"
};

function u3.trackSpin(p36) -- Line: 110
    -- upvalues: u35 (copy), u9 (copy)
    local Graphs = p36.Graphs;

    if not (p36.VisualPart and Graphs) then
        return;
    end;

    for i, v in pairs(u35) do
        if Graphs[i] or (p36[v] or 0) ~= 0 then
            u9:set(p36.VisualPart, p36);

            return;
        end;
    end;
end;

function u3.spinOf(u37) -- Line: 123
    -- upvalues: Graph (copy), u35 (copy)
    local Graphs = u37.Graphs;
    local Seeds = u37.Seeds;
    local math_max_ret = math.max(u37.LifeTime or 1, 0.001);
    local math_clamp_ret = math.clamp((u37._effectiveElapsed or 0) / math_max_ret, 0, 1);
    local v38 = 1;

    if u37._tsOverride == nil then
        if Graphs.Timescale then
            v38 = Graph.QueryPointsWithTime(math_clamp_ret, Graphs.Timescale, Seeds.Timescale);
        end;
    else
        v38 = u37._tsOverride;
    end;

    local function rate(p39) -- Line: 133
        -- upvalues: Graphs (copy), u37 (copy), u35 (ref), Graph (ref), math_clamp_ret (copy), Seeds (copy), math_max_ret (copy)
        local v40 = Graphs[p39];

        if not v40 then
            return u37.RotMode == "Speed" and (u37[u35[p39]] or 0) or 0;
        end;

        if u37.RotMode == "Speed" then
            return Graph.QueryPointsWithTime(math_clamp_ret, v40, Seeds[p39]);
        end;

        local math_max_ret2 = math.max(math_clamp_ret - 0.01, 0);
        local math_min_ret = math.min(math_clamp_ret + 0.01, 1);

        return (Graph.QueryPointsWithTime(math_min_ret, v40, Seeds[p39]) - Graph.QueryPointsWithTime(math_max_ret2, v40, Seeds[p39])) / ((math_min_ret - math_max_ret2) * math_max_ret);
    end;

    local v41 = rate("RotSpeedX");
    local v42 = rate("RotSpeedY");

    return Vector3.new(v41, v42, rate("RotSpeedZ")) * v38;
end;

local function spinAbout(p43, p44) -- Line: 152
    -- upvalues: u9 (copy), PartConstants (copy), u3 (copy)
    local Parent = p43.Parent;

    while Parent do
        local v45 = u9:get(Parent);

        if v45 and (not v45._reclaimed and v45.VisualPart == Parent) then
            return PartConstants.resolveLinkCFrame(Parent):VectorToWorldSpace(u3.spinOf(v45)):Dot(p44);
        end;

        Parent = Parent.Parent;
    end;

    return 0;
end;

function u3.applies(p46) -- Line: 165
    if p46:GetAttribute("LockRoll") ~= true then
        return false;
    end;

    if p46.Orientation ~= Enum.ParticleOrientation.VelocityPerpendicular then
        return false;
    end;

    local Parent = p46.Parent;
    local v47;

    if Parent == nil then
        v47 = false;
    else
        v47 = Parent:IsA("Attachment") or Parent:IsA("BasePart");
    end;

    return v47;
end;

local function copyInto(p48, p49) -- Line: 176
    -- upvalues: u1 (copy)
    for _, v in ipairs(u1) do
        p49[v] = p48[v];
    end;
end;

local function takeKept(p50, p51) -- Line: 182
    while #p50 > 0 do
        local table_remove_ret = table.remove(p50);

        if table_remove_ret[p51].Parent ~= nil then
            return table_remove_ret;
        end;
    end;

    return nil;
end;

local function claimHolder(p52) -- Line: 192
    -- upvalues: u5 (copy), PartConstants (copy), takeKept (copy), u6 (copy), VisualHost (copy)
    local v53 = u5[p52];

    if v53 and v53.part.Parent == nil then
        u5[p52] = nil;
        v53 = nil;
    end;

    if not v53 then
        local v54 = PartConstants.resolveLinkCFrame(p52);
        v53 = takeKept(u6, "part");

        if v53 then
            v53.part.CFrame = v54;
        else
            v53 = {
                users = 0,
                followed = -1,
                part = VisualHost.newCarrier("RollLock", Vector3.new(0.05, 0.05, 0.05), v54, VisualHost.getFolder()),
                spare = {}
            };
        end;

        v53.parent = p52;
        u5[p52] = v53;
    end;

    v53.users = v53.users + 1;

    return v53;
end;

local function releaseHolder(p55) -- Line: 214
    -- upvalues: u5 (copy), u8 (ref), u6 (copy)
    p55.users = p55.users - 1;

    if p55.users > 0 then
        return;
    end;

    if u5[p55.parent] == p55 then
        u5[p55.parent] = nil;
    end;

    p55.parent = nil;

    if p55.part.Parent ~= nil then
        p55.keptAt = u8;
        table.insert(u6, p55);
    end;
end;

local function giveBack(p56, p57) -- Line: 229
    -- upvalues: u8 (ref)
    p56.emitter:Clear();
    p56.lifeLeft = 0;
    p56.usedFrame = -1;
    p56.spun = false;
    p56.keptAt = u8;

    if p56.host.Parent ~= nil then
        table.insert(p57, p56);
    end;
end;

local function releasePool(p58, p59) -- Line: 240
    -- upvalues: u7 (copy), u8 (ref), u5 (copy), u6 (copy), u4 (copy)
    for _, v in ipairs(p59.connections) do
        v:Disconnect();
    end;

    local v60 = p59.holder and p59.holder.spare or u7;

    for _, v in ipairs(p59.helpers) do
        v.emitter:Clear();
        v.lifeLeft = 0;
        v.usedFrame = -1;
        v.spun = false;
        v.keptAt = u8;

        if v.host.Parent ~= nil then
            table.insert(v60, v);
        end;
    end;

    if p59.holder then
        local holder = p59.holder;
        holder.users = holder.users - 1;

        if holder.users <= 0 then
            if u5[holder.parent] == holder then
                u5[holder.parent] = nil;
            end;

            holder.parent = nil;

            if holder.part.Parent ~= nil then
                holder.keptAt = u8;
                table.insert(u6, holder);
            end;
        end;
    end;

    u4[p58] = nil;
end;

local function moveTo(p61, p62) -- Line: 254
    -- upvalues: claimHolder (copy), u5 (copy), u8 (ref), u6 (copy)
    local v63 = claimHolder(p62);

    for _, v in ipairs(p61.helpers) do
        v.host.Parent = v63.part;
    end;

    local holder = p61.holder;
    holder.users = holder.users - 1;

    if holder.users <= 0 then
        if u5[holder.parent] == holder then
            u5[holder.parent] = nil;
        end;

        holder.parent = nil;

        if holder.part.Parent ~= nil then
            holder.keptAt = u8;
            table.insert(u6, holder);
        end;
    end;

    p61.holder = v63;
    p61.parent = p62;
end;

local function retire(p64, p65) -- Line: 264
    -- upvalues: u8 (ref)
    for i = #p64, 1, -1 do
        local v66;

        if u8 - p64[i].keptAt > 5 then
            p64[i][p65]:Destroy();
            p64[i] = p64[#p64];
            p64[#p64] = nil;
            v66 = i;
        else
            v66 = i;
        end;
    end;
end;

local function stopWhenEmpty() -- Line: 274
    -- upvalues: u4 (copy), u6 (copy), u7 (copy), u11 (ref)
    if next(u4) == nil and (#u6 == 0 and (#u7 == 0 and u11)) then
        u11:Disconnect();
        u11 = nil;
    end;
end;

local function follow(p67, p68) -- Line: 281
    -- upvalues: PartConstants (copy), claimHolder (copy), u5 (copy), u8 (ref), u6 (copy), u10 (ref)
    local v69 = PartConstants.resolveLinkCFrame(p67.Parent);
    local holder = p68.holder;

    if holder then
        if p68.parent ~= p67.Parent then
            local Parent = p67.Parent;
            local v70 = claimHolder(Parent);

            for _, v in ipairs(p68.helpers) do
                v.host.Parent = v70.part;
            end;

            local holder2 = p68.holder;
            holder2.users = holder2.users - 1;

            if holder2.users <= 0 then
                if u5[holder2.parent] == holder2 then
                    u5[holder2.parent] = nil;
                end;

                holder2.parent = nil;

                if holder2.part.Parent ~= nil then
                    holder2.keptAt = u8;
                    table.insert(u6, holder2);
                end;
            end;

            p68.holder = v70;
            p68.parent = Parent;
            holder = p68.holder;
        end;

        if holder.followed ~= u10 then
            holder.followed = u10;
            holder.part.CFrame = v69;
        end;

        return;
    end;

    local Size = p67.Parent.Size;

    for _, v in ipairs(p68.helpers) do
        if v.lifeLeft > 0 then
            v.host.CFrame = v69 * v.tilt;
            v.host.Size = Size;
        end;
    end;
end;

function u3.step(p71) -- Line: 304
    -- upvalues: u10 (ref), u8 (ref), u4 (copy), u3 (copy), follow (copy), releasePool (copy), retire (copy), u6 (copy), u7 (copy), u11 (ref)
    u10 = u10 + 1;
    u8 = u8 + p71;

    for i, v in pairs(u4) do
        local v72 = p71 * math.max(i.TimeScale, 0);
        local v73 = i;
        local v74 = v;
        local v75 = false;

        for _, v2 in ipairs(v.helpers) do
            v2.lifeLeft = math.max(0, v2.lifeLeft - v72);

            if v2.lifeLeft > 0 then
                v75 = true;
            end;
        end;

        if v75 then
            v74.idle = 0;

            if v73.LockedToPart and (u3.applies(v73) and v74.onPart == v73.Parent:IsA("BasePart")) then
                follow(v73, v74);
            end;
        else
            v74.idle = v74.idle + p71;

            if v74.idle > 5 then
                releasePool(v73, v74);
            end;
        end;
    end;

    retire(u6, "part");
    retire(u7, "host");

    if next(u4) == nil and (#u6 == 0 and (#u7 == 0 and u11)) then
        u11:Disconnect();
        u11 = nil;
    end;
end;

function u3.reset() -- Line: 333
    -- upvalues: u4 (copy), releasePool (copy), u6 (copy), u7 (copy), u9 (copy), u11 (ref)
    for i, v in pairs(u4) do
        releasePool(i, v);
    end;

    for _, v in ipairs(u6) do
        v.part:Destroy();
    end;

    for _, v in ipairs(u7) do
        v.host:Destroy();
    end;

    table.clear(u6);
    table.clear(u7);
    u9:clear();

    if next(u4) == nil and (#u6 == 0 and (#u7 == 0 and u11)) then
        u11:Disconnect();
        u11 = nil;
    end;
end;

local function newPool(u76) -- Line: 349
    -- upvalues: claimHolder (copy), u2 (copy), u4 (copy), releasePool (copy), u6 (copy), u7 (copy), u11 (ref), RunService (copy), u3 (copy)
    local Parent = u76.Parent;
    local v77 = Parent:IsA("BasePart");
    local u78 = {
        idle = 0,
        turn = 0,
        emitter = u76,
        onPart = v77,
        parent = Parent,
        helpers = {},
        connections = {}
    };

    if not v77 then
        u78.holder = claimHolder(Parent);
    end;

    table.insert(u78.connections, u76.Changed:Connect(function(p79) -- Line: 356
        -- upvalues: u2 (ref), u76 (copy), u78 (copy)
        if not u2[p79] then
            return;
        end;

        if p79 == "RotSpeed" and u76:GetAttribute("FollowSpin") == true then
            return;
        end;

        local v80 = u76[p79];

        for _, v in ipairs(u78.helpers) do
            v.emitter[p79] = v80;
        end;
    end));
    table.insert(u78.connections, u76.AncestryChanged:Connect(function() -- Line: 368
        -- upvalues: u4 (ref), u76 (copy), u78 (copy), releasePool (ref), u6 (ref), u7 (ref), u11 (ref)
        if u4[u76] == u78 and not u76:IsDescendantOf(game) then
            releasePool(u76, u78);

            if next(u4) == nil and (#u6 == 0 and (#u7 == 0 and u11)) then
                u11:Disconnect();
                u11 = nil;
            end;
        end;
    end));
    u4[u76] = u78;

    if not u11 then
        u11 = RunService.Heartbeat:Connect(u3.step);
    end;

    return u78;
end;

local function poolOf(p81) -- Line: 381
    -- upvalues: u4 (copy), claimHolder (copy), u5 (copy), u8 (ref), u6 (copy), releasePool (copy), newPool (copy)
    local v82 = u4[p81];
    local Parent = p81.Parent;

    if not (v82 and (v82.onPart == Parent:IsA("BasePart") and (not v82.holder or v82.holder.part.Parent ~= nil))) then
        if v82 then
            releasePool(p81, v82);
        end;

        return newPool(p81);
    end;

    if v82.holder and v82.parent ~= Parent then
        local v83 = claimHolder(Parent);

        for _, v in ipairs(v82.helpers) do
            v.host.Parent = v83.part;
        end;

        local holder = v82.holder;
        holder.users = holder.users - 1;

        if holder.users <= 0 then
            if u5[holder.parent] == holder then
                u5[holder.parent] = nil;
            end;

            holder.parent = nil;

            if holder.part.Parent ~= nil then
                holder.keptAt = u8;
                table.insert(u6, holder);
            end;
        end;

        v82.holder = v83;
        v82.parent = Parent;
    end;

    v82.parent = Parent;

    return v82;
end;

local function newHelper(p84) -- Line: 397
    -- upvalues: takeKept (copy), u7 (copy), VisualHost (copy), u1 (copy)
    local emitter = p84.emitter;
    local v85;

    if p84.onPart then
        local Parent = emitter.Parent;
        v85 = takeKept(u7, "host");

        if v85 then
            v85.host.Size = Parent.Size;
            v85.host.CFrame = Parent.CFrame;
        else
            v85 = {
                host = VisualHost.newCarrier("RollLock", Parent.Size, Parent.CFrame, VisualHost.getFolder())
            };
        end;

        local host = v85.host;
        local v86;

        if Parent:IsA("Part") then
            v86 = Parent.Shape;
        else
            v86 = Enum.PartType.Block;
        end;

        host.Shape = v86;
    else
        v85 = takeKept(p84.holder.spare, "host");

        if not v85 then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "RollLock";
            Attachment.Parent = p84.holder.part;
            v85 = {
                host = Attachment
            };
        end;
    end;

    if not v85.emitter then
        local ParticleEmitter = Instance.new("ParticleEmitter");
        ParticleEmitter.Enabled = false;
        ParticleEmitter.Rate = 0;
        ParticleEmitter.SpreadAngle = Vector2.zero;
        ParticleEmitter.Parent = v85.host;
        v85.emitter = ParticleEmitter;
        v85.usedFrame = -1;
        v85.lifeLeft = 0;
    end;

    v85.tilt = CFrame.identity;
    local emitter2 = v85.emitter;

    for _, v in ipairs(u1) do
        emitter2[v] = emitter[v];
    end;

    table.insert(p84.helpers, v85);

    return v85;
end;

local function takeHelper(p87) -- Line: 436
    -- upvalues: u10 (ref), newHelper (copy)
    local helpers = p87.helpers;

    for i = #helpers, 1, -1 do
        local v88;

        if helpers[i].host.Parent == nil then
            table.remove(helpers, i);
            v88 = i;
        else
            v88 = i;
        end;
    end;

    local LockedToPart = p87.emitter.LockedToPart;

    for _, v in ipairs(helpers) do
        if v.usedFrame ~= u10 and (not LockedToPart or v.lifeLeft <= 0) then
            return v, true;
        end;
    end;

    if #helpers < 24 then
        return newHelper(p87), true;
    end;

    p87.turn = p87.turn % #helpers + 1;

    return helpers[p87.turn], false;
end;

function u3.emit(p89, p90) -- Line: 456
    -- upvalues: u3 (copy), poolOf (copy), PartConstants (copy), spinAbout (copy), u12 (ref), takeHelper (copy), u10 (ref)
    if p90 <= 0 then
        return;
    end;

    if not (u3.applies(p89) and p89:IsDescendantOf(workspace)) then
        p89:Emit(p90);

        return;
    end;

    local v91 = poolOf(p89);
    local v92 = PartConstants.resolveLinkCFrame(p89.Parent);

    if v91.holder then
        v91.holder.part.CFrame = v92;
    end;

    local Vector3_FromNormalId_ret = Vector3.FromNormalId(p89.EmissionDirection);
    local SpreadAngle = p89.SpreadAngle;
    local v93 = SpreadAngle.X ~= 0 and true or SpreadAngle.Y ~= 0;
    local v94 = v93 and (math.min(p90, 12) or 1) or 1;
    local Rotation = p89.Rotation;
    local RotSpeed = p89.RotSpeed;
    local v95 = p89:GetAttribute("FollowSpin") == true;
    local v96 = not v95 and 0 or 1 * spinAbout(p89, v92:VectorToWorldSpace(Vector3_FromNormalId_ret));
    local Max = p89.Lifetime.Max;

    if v93 and not u12 then
        u12 = Random.new();
    end;

    for i = 1, v94 do
        local v97, v98 = takeHelper(v91);

        if v98 then
            v97.tilt = v93 and u3.tilt(Vector3_FromNormalId_ret, SpreadAngle, u12) or CFrame.identity;

            if v91.onPart then
                v97.host.CFrame = v92 * v97.tilt;
                v97.host.Size = p89.Parent.Size;
            else
                v97.host.CFrame = v97.tilt;
            end;

            local v99 = u3.correction(v92 * v97.tilt, Vector3_FromNormalId_ret);
            v97.emitter.Rotation = NumberRange.new(Rotation.Min + v99, Rotation.Max + v99);
        end;

        if v95 or v97.spun then
            v97.spun = v95;
            v97.emitter.RotSpeed = NumberRange.new(RotSpeed.Min + v96, RotSpeed.Max + v96);
        end;

        v97.usedFrame = u10;
        v97.lifeLeft = math.max(v97.lifeLeft, Max);
        local v100 = p90 // v94;

        if i <= p90 % v94 then
            v100 = v100 + 1;
        end;

        v97.emitter:Emit(v100);
        local _ = i;
    end;

    v91.idle = 0;
end;

function u3.pools() -- Line: 512
    -- upvalues: u4 (copy), u6 (copy), u7 (copy)
    return u4, u6, u7;
end;

return u3;