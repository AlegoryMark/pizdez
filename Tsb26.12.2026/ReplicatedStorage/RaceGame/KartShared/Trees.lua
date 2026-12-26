-- ModuleScript: Trees
-- Path: ReplicatedStorage/RaceGame/KartShared/Trees

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local Debris = game:GetService("Debris");
local KartShared = RaceGame:WaitForChild("KartShared");
local KartConfig = require(KartShared:WaitForChild("KartConfig"));
local u1 = {
    Tag = "SmashTree"
};

local function partsOf(p2) -- Line: 19
    local v3 = {};

    if p2:IsA("BasePart") then
        table.insert(v3, p2);
    end;

    for _, descendant in p2:GetDescendants() do
        if descendant:IsA("BasePart") then
            table.insert(v3, descendant);
        end;
    end;

    return v3;
end;

local function middleOf(p4) -- Line: 32
    if p4:IsA("BasePart") then
        return p4.Position, p4.Size;
    end;

    local BoundingBox, v5 = p4:GetBoundingBox();

    return BoundingBox.Position, v5;
end;

local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.RespectCanCollide = true;
local u6 = false;

local function relist() -- Line: 44
    -- upvalues: u6 (ref)
    u6 = false;
end;

CollectionService:GetInstanceAddedSignal(u1.Tag):Connect(relist);
CollectionService:GetInstanceRemovedSignal(u1.Tag):Connect(relist);

local function treeOf(p7) -- Line: 50
    -- upvalues: CollectionService (copy), u1 (copy)
    while p7 and p7 ~= workspace do
        if CollectionService:HasTag(p7, u1.Tag) then
            return p7;
        end;

        p7 = p7.Parent;
    end;

    return nil;
end;

function u1.ahead(p8, p9, p10, p11) -- Line: 61
    -- upvalues: u6 (ref), RaycastParams_new_ret (copy), CollectionService (copy), u1 (copy), treeOf (copy)
    if not u6 then
        u6 = true;
        RaycastParams_new_ret.FilterDescendantsInstances = CollectionService:GetTagged(u1.Tag);
    end;

    local Magnitude = p10.Magnitude;

    if Magnitude < 0.1 then
        return nil;
    end;

    local v12 = p10 / Magnitude;
    local v13 = v12 * (0.5 + Magnitude * p11 + 1.5);
    local v14 = workspace:Blockcast(p9.CFrame - v12 * 0.5, p9.Size, v13, RaycastParams_new_ret);

    if not v14 and p8:GetAttribute("Boulder") then
        local BoulderCollider = p8:FindFirstChild("BoulderCollider");

        if BoulderCollider then
            v14 = workspace:Spherecast(BoulderCollider.Position - v12 * 0.5, BoulderCollider.Size.X / 2, v13, RaycastParams_new_ret);
        end;
    end;

    if v14 then
        v14 = treeOf(v14.Instance);
    end;

    return v14;
end;

function u1.push(p15, p16, p17) -- Line: 82
    -- upvalues: KartConfig (copy)
    local Unit = p17.Unit;
    local v18 = Unit:Cross(Vector3.new(0, 1, 0));
    local v19;

    if p16:IsA("BasePart") then
        v19 = p16.Position;
        local _ = p16.Size;
    else
        local BoundingBox, _ = p16:GetBoundingBox();
        v19 = BoundingBox.Position;
    end;

    local v20 = (v19 - p15.Position):Dot(v18) >= 0 and 1 or -1;
    local TreeSmashAhead = KartConfig.TreeSmashAhead;

    return Unit * math.clamp(p17.Magnitude * TreeSmashAhead.Share, TreeSmashAhead.Min, TreeSmashAhead.Max) + v18 * v20 * KartConfig.TreeSmashSideways;
end;

if RunService:IsServer() then
    local u21 = {};

    function u1.bringBack(p22) -- Line: 93
        -- upvalues: u21 (copy)
        local v23 = u21[p22];

        if not v23 then
            return;
        end;

        u21[p22] = nil;

        for i, v in v23 do
            local v24 = v[2];
            i.CanCollide = v[1];
            i.CanQuery = v24;
        end;

        p22:SetAttribute("SmashedAt", nil);
        p22:SetAttribute("SmashedBy", nil);
        p22:SetAttribute("SmashPush", nil);
    end;

    function u1.bringAllBack() -- Line: 107
        -- upvalues: u21 (copy), u1 (copy)
        for i in table.clone(u21) do
            u1.bringBack(i);
        end;
    end;

    local function inTheWay(p25) -- Line: 113
        local v26;

        if p25:IsA("BasePart") then
            v26 = p25.Position;
            local _ = p25.Size;
        else
            local BoundingBox, _ = p25:GetBoundingBox();
            v26 = BoundingBox.Position;
        end;

        local Karts = workspace:FindFirstChild("Karts");

        for _, v in not Karts and {} or Karts:GetChildren() do
            local Root = v:FindFirstChild("Root");

            if Root and ((Root.Position - v26) * Vector3.new(1, 0, 1)).Magnitude < 14 then
                return true;
            end;
        end;

        return false;
    end;

    function u1.smash(u27, p28, p29) -- Line: 125
        -- upvalues: u21 (copy), partsOf (copy), KartConfig (copy), inTheWay (copy), u1 (copy)
        if u21[u27] or not u27:IsDescendantOf(workspace) then
            return false;
        end;

        local u30 = {};

        for _, v in partsOf(u27) do
            u30[v] = { v.CanCollide, v.CanQuery };
            v.CanCollide = false;
            v.CanQuery = false;
        end;

        u21[u27] = u30;
        u27:SetAttribute("SmashedBy", p28);
        u27:SetAttribute("SmashPush", p29);
        u27:SetAttribute("SmashedAt", workspace:GetServerTimeNow());
        task.delay(KartConfig.TreeReturnTime, function() -- Line: 138
            -- upvalues: u21 (ref), u27 (copy), u30 (copy), inTheWay (ref), u1 (ref)
            while u21[u27] == u30 and inTheWay(u27) do
                task.wait(0.5);
            end;

            if u21[u27] == u30 then
                u1.bringBack(u27);
            end;
        end);

        return true;
    end;

    return u1;
end;

local CameraShake = require(KartShared:WaitForChild("CameraShake"));
local KartSfx = require(KartShared:WaitForChild("KartSfx"));
local TreeSmashEvent = KartShared:WaitForChild("TreeSmashEvent");
local LocalPlayer = Players.LocalPlayer;
local u31 = {};
local u32 = {};

local function stateOf(p33) -- Line: 167
    -- upvalues: u31 (copy), partsOf (copy)
    local v34 = u31[p33];

    if not v34 then
        v34 = {
            phase = "up",
            center = Vector3.new(0, 0, 0),
            height = 0,
            tree = p33,
            parts = {},
            rest = {},
            solid = {}
        };
        u31[p33] = v34;
    end;

    if v34.phase == "up" then
        v34.parts = partsOf(p33);
        table.clear(v34.rest);
        table.clear(v34.solid);

        for i, v in v34.parts do
            v34.rest[i] = v.CFrame;
            v34.solid[i] = v.CanCollide;
        end;

        local v35, v36;

        if p33:IsA("BasePart") then
            v35 = p33.Position;
            v36 = p33.Size;
        else
            local v37;
            v37, v36 = p33:GetBoundingBox();
            v35 = v37.Position;
        end;

        local Y = v36.Y;
        v34.center = v35;
        v34.height = Y;
    end;

    return v34;
end;

local function show(p38, p39) -- Line: 187
    for _, v in p38.parts do
        v.LocalTransparencyModifier = p39 and 0 or 1;
    end;
end;

local function pose(p40, p41, p42) -- Line: 193
    local v43 = CFrame.new(p40.center + p41) * p42 * CFrame.new(-p40.center);
    local table_create_ret = table.create(#p40.parts);

    for i, v in p40.rest do
        table_create_ret[i] = v43 * v;
    end;

    workspace:BulkMoveTo(p40.parts, table_create_ret, Enum.BulkMoveMode.FireCFrameChanged);
end;

local function snowPuff(p44) -- Line: 202
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "SnowPuff";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(7, 0.2, 7);
    Part.CFrame = CFrame.new(p44 + Vector3.new(0, 0.5, 0));
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxasset://textures/particles/smoke_main.dds";
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box;
    ParticleEmitter.EmissionDirection = Enum.NormalId.Top;
    ParticleEmitter.SpreadAngle = Vector2.new(70, 70);
    ParticleEmitter.Speed = NumberRange.new(10, 22);
    ParticleEmitter.Drag = 3;
    ParticleEmitter.Acceleration = Vector3.new(0, -6, 0);
    ParticleEmitter.Lifetime = NumberRange.new(0.6, 1.1);
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2.5), NumberSequenceKeypoint.new(1, 6) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.LightInfluence = 0.6;
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-60, 60);
    ParticleEmitter.Parent = Part;
    Part.Parent = workspace;
    ParticleEmitter:Emit(22);
    Debris:AddItem(Part, 2);
end;

local function goDown(p45, p46, p47) -- Line: 231
    -- upvalues: u32 (copy), snowPuff (copy), KartSfx (copy), CameraShake (copy), KartConfig (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not workspace_CurrentCamera or (workspace_CurrentCamera.CFrame.Position - p45.center).Magnitude > 600 then
        p45.phase = "gone";
        u32[p45] = nil;

        for _, v in p45.parts do
            v.LocalTransparencyModifier = 1;
        end;

        return;
    end;

    p45.phase = "falling";
    p45.started = os.clock();
    p45.push = p46;
    p45.axis = p46.Magnitude <= 0.1 and Vector3.new(1, 0, 0) or (Vector3.new(0, 1, 0)):Cross(p46.Unit).Unit;
    u32[p45] = true;

    for _, v in p45.parts do
        v.LocalTransparencyModifier = 0;
    end;

    local v48 = p45.center - Vector3.new(0, p45.height / 2, 0);
    snowPuff(v48);
    KartSfx.play("TreeSmash", v48, {
        pitch = 0.92 + math.random() * 0.16
    });

    if p47 then
        CameraShake.add(KartConfig.TreeSmashShake);
    end;
end;

local function comeBack(p49) -- Line: 253
    -- upvalues: u32 (copy)
    if p49.phase == "up" or p49.phase == "returning" then
        return;
    end;

    p49.phase = "returning";
    p49.started = os.clock();
    p49.predictedAt = nil;
    u32[p49] = true;
end;

function u1.hit(p50, p51) -- Line: 263
    -- upvalues: stateOf (copy), goDown (copy), u32 (copy), TreeSmashEvent (copy)
    local v52 = stateOf(p50);

    if v52.phase == "up" or v52.phase == "returning" then
        for _, v in v52.parts do
            v.CanCollide = false;
        end;

        v52.predictedAt = os.clock();
        goDown(v52, p51, true);
        u32[v52] = true;
        TreeSmashEvent:FireServer(p50:GetAttribute("RaceId"), p51);
    end;
end;

local function backOut(p53) -- Line: 276
    local v54 = p53 - 1;

    return v54 * v54 * (2.2 * v54 + 1.2) + 1;
end;

RunService.RenderStepped:Connect(function() -- Line: 282
    -- upvalues: u32 (copy), KartConfig (copy), pose (copy)
    local os_clock_ret = os.clock();

    for i in u32 do
        if i.tree:IsDescendantOf(workspace) then
            local v55;

            if i.predictedAt and os_clock_ret - i.predictedAt > 1.5 then
                v55 = i;

                for i2, v in i.parts do
                    v.CanCollide = v55.solid[i2];
                end;

                if v55.phase ~= "up" and v55.phase ~= "returning" then
                    v55.phase = "returning";
                    v55.started = os.clock();
                    v55.predictedAt = nil;
                    u32[v55] = true;
                end;
            else
                v55 = i;
            end;

            local v56 = os_clock_ret - (v55.started or os_clock_ret);

            if v55.phase == "falling" then
                local v57 = KartConfig.TreeSmashUp * v56 - 0.5 * KartConfig.TreeSmashGravity * v56 * v56;

                if v57 < -(v55.height + 6) then
                    v55.phase = "gone";

                    for _, v in v55.parts do
                        v.LocalTransparencyModifier = 1;
                    end;

                    pose(v55, Vector3.new(0, 0, 0), CFrame.identity);
                else
                    local v58 = KartConfig.TreeSmashFlip * v56 * v56 / (v56 + 0.25);
                    pose(v55, v55.push * v56 + Vector3.new(0, v57, 0), CFrame.fromAxisAngle(v55.axis, v58));
                end;
            elseif v55.phase == "returning" then
                local math_clamp_ret = math.clamp(v56 / 0.8, 0, 1);
                local v59 = math_clamp_ret - 1;
                pose(v55, Vector3.new(0, (v59 * v59 * (2.2 * v59 + 1.2) + 1 - 1) * v55.height, 0), CFrame.identity);

                for _, v in v55.parts do
                    v.LocalTransparencyModifier = 0;
                end;

                if math_clamp_ret >= 1 then
                    v55.phase = "up";
                end;
            end;

            if v55.phase == "gone" and not v55.predictedAt or v55.phase == "up" then
                u32[v55] = nil;
            end;
        else
            u32[i] = nil;
        end;
    end;
end);

local function changed(p60) -- Line: 320
    -- upvalues: stateOf (copy), goDown (copy), LocalPlayer (copy), u32 (copy)
    local v61 = stateOf(p60);

    if p60:GetAttribute("SmashedAt") then
        v61.predictedAt = nil;

        if v61.phase == "up" or v61.phase == "returning" then
            local Attribute = p60:GetAttribute("SmashPush");
            goDown(v61, typeof(Attribute) ~= "Vector3" and Vector3.new(0, 0, 0) or Attribute, p60:GetAttribute("SmashedBy") == LocalPlayer.UserId);
        end;
    elseif v61.phase ~= "up" then
        if v61.phase == "returning" then
            return;
        end;

        v61.phase = "returning";
        v61.started = os.clock();
        v61.predictedAt = nil;
        u32[v61] = true;
    end;
end;

local function watch(u62) -- Line: 333
    -- upvalues: changed (copy), stateOf (copy)
    u62:GetAttributeChangedSignal("SmashedAt"):Connect(function() -- Line: 334
        -- upvalues: changed (ref), u62 (copy)
        changed(u62);
    end);

    if u62:GetAttribute("SmashedAt") then
        local v63 = stateOf(u62);
        v63.phase = "gone";

        for _, v in v63.parts do
            v.LocalTransparencyModifier = 1;
        end;
    end;
end;

CollectionService:GetInstanceAddedSignal(u1.Tag):Connect(function(p64) -- Line: 343
    -- upvalues: watch (copy)
    task.defer(watch, p64);
end);
CollectionService:GetInstanceRemovedSignal(u1.Tag):Connect(function(p65) -- Line: 346
    -- upvalues: u31 (copy), u32 (copy)
    local v66 = u31[p65];
    u31[p65] = nil;

    if v66 then
        u32[v66] = nil;
    end;
end);

for _, v in CollectionService:GetTagged(u1.Tag) do
    watch(v);
end;

return u1;