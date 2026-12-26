-- ModuleScript: SmartBone
-- Path: ReplicatedStorage/SmartBone

-- Decompiled with Potassium's decompiler.

local function _(p1) -- Line: 5
end;

local Lighting = game:GetService("Lighting");
local CollectionService = game:GetService("CollectionService");

if not game:GetService("RunService"):IsClient() then
    warn("Attempted to initialize SmartBone on Server.");

    return nil;
end;

local Dependencies = script:WaitForChild("Dependencies");
local Components = script:WaitForChild("Components");
local Config = require(Dependencies.Config);
local UnitConversion = require(Dependencies.UnitConversion);
local DefaultSettings = require(Dependencies.DefaultSettings);
local ParticleTree = require(Components.ParticleTree);
local Particle = require(Components.Particle);
local SettingsMath = require(Dependencies.SettingsMath);
local Utilities = require(Dependencies.Utilities);
local Random_new_ret = Random.new(12098135901304);
local Tagged = CollectionService:GetTagged("SmartBone");
local Debug = Config.Debug;
local u2;

if Debug then
    u2 = Instance.new("Model");
    u2.Name = "SMARTBONE_DEBUGFOLDER";
    u2.Parent = workspace;
    local Highlight = Instance.new("Highlight");
    Highlight.FillColor = Color3.fromRGB(255, 0, 0);
    Highlight.OutlineTransparency = 1;
    Highlight.FillTransparency = 0;
    Highlight.Parent = u2;
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight.Enabled = true;
else
    u2 = nil;
end;

local u3 = {};
local u4 = {};
u4.__index = u4;

function u4.new(p5: userdata, p6: table) -- Line: 151
    -- upvalues: Random_new_ret (copy), UnitConversion (copy), u4 (copy), DefaultSettings (copy)
    local v7 = {
        Time = 0,
        WindPreviousPosition = Vector3.new(0, 0, 0),
        Removed = false,
        InRange = false,
        ID = Random_new_ret:NextInteger(1, 10000000),
        RootPart = p5,
        ParticleTrees = {},
        Connections = {},
        RootList = p6,
        ObjectScale = UnitConversion.Convert(math.abs(p5.Size.X), "Millimeter"),
        RemovedEvent = Instance.new("BindableEvent"),
        Settings = {}
    };
    local v8 = setmetatable(v7, u4);

    for i, v in DefaultSettings do
        v8.Settings[i] = p5:GetAttribute(i) or v;
    end;

    v8.Settings.BlendWeight = 1;
    v8.Settings.UpdateRate = math.floor(v8.Settings.UpdateRate + 0.1);
    v8:Init();
    v8:UpdateParameters(v8.Settings);

    return v8;
end;

function u4.Init(u9) -- Line: 182
    -- upvalues: u3 (copy), Lighting (copy)
    local RootPart = u9.RootPart;
    u3[u9.ID] = u9;
    u9.Connections.AttributeChanged = RootPart.AttributeChanged:ConnectParallel(function(p10: string) -- Line: 189
        -- upvalues: u9 (copy), RootPart (copy)
        if not u9.Settings[p10] then
            return;
        end;

        u9:UpdateParameters(p10, RootPart:GetAttribute(p10));
    end);
    u9.Connections.LightingAttributeChanged = Lighting.AttributeChanged:ConnectParallel(function(p11: string) -- Line: 194
        -- upvalues: u9 (copy), Lighting (ref)
        if not u9.Settings[p11] then
            return;
        end;

        u9:UpdateParameters(p11, Lighting:GetAttribute(p11));
    end);

    for _, descendant in RootPart:GetDescendants() do
        if descendant:IsA("Bone") and (descendant.Parent:IsA("Bone") and #descendant:GetChildren() == 0) then
            local v12 = descendant.WorldCFrame + descendant.WorldCFrame.UpVector.Unit * (descendant.WorldPosition - descendant.Parent.WorldPosition).Magnitude;
            local Bone = Instance.new("Bone");
            Bone.Parent = descendant;
            Bone.Name = descendant.Name .. "_Tail";
            Bone.WorldCFrame = v12;
        end;
    end;

    for _, v in u9.RootList do
        u9:AppendParticleTree(v);
    end;

    for _, v in u9.ParticleTrees do
        u9:AppendParticles(v, v.Root, 0, 0);
    end;
end;

function u4.AppendParticleTree(p13: table, p14: userdata) -- Line: 219
    -- upvalues: ParticleTree (copy)
    table.insert(p13.ParticleTrees, ParticleTree.new(p14, p13.RootPart, p13.Settings.Gravity));
end;

function u4.AppendParticles(p15: table, p16: table, p17: userdata, p18: number, p19: number) -- Line: 223
    -- upvalues: Particle (copy), Debug (copy), u2 (ref), Utilities (copy)
    local Settings = p15.Settings;
    local v20 = Particle.new(p17, p16.Root, p15.RootPart, Settings);
    local WorldPosition = p17.WorldPosition;
    v20.Position = p17.WorldPosition;
    v20.LastPosition = WorldPosition;
    v20.ParentIndex = p18;
    v20.BoneLength = p19;
    v20.HeirarchyLength = 0;

    if Debug == true then
        v20.DebugPart = Instance.new("Part");
        v20.DebugPart.Size = Vector3.new(0.1, 0.1, 0.1);
        v20.DebugPart.Anchored = true;
        v20.DebugPart.CanCollide = false;
        v20.DebugPart.CastShadow = false;
        v20.DebugPart.CanTouch = false;
        v20.DebugPart.CanQuery = false;
        v20.DebugPart.Color = Color3.fromRGB(255, 0, 0);
        v20.DebugPart.Parent = u2;
    end;

    if p18 >= 1 then
        p19 = (p16.Particles[p18].Bone.WorldPosition - v20.Position).Magnitude;
        v20.BoneLength = p19;
        v20.Weight = p19 * 0.7;
        v20.HeirarchyLength = Utilities.GetHierarchyLength(p17, p16.Root);
    end;

    if v20.HeirarchyLength <= Settings.AnchorDepth then
        v20.Anchored = true;
    end;

    table.insert(p16.Particles, v20);
    local v21 = #p16.Particles;
    local Children = p17:GetChildren();

    for i = 1, #Children do
        local v22 = Children[i];
        local v23;

        if v22:IsA("Bone") then
            p15:AppendParticles(p16, v22, v21, p19);
            v23 = i;
        else
            v23 = i;
        end;
    end;
end;

function u4.UpdateParameters(p24, p25, p26) -- Line: 268
    -- upvalues: SettingsMath (copy)
    if not p24.Settings[p25] then
        return;
    end;

    local Settings = p24.Settings;

    if SettingsMath[p25] then
        p26 = SettingsMath[p25](p26);
    end;

    Settings[p25] = p26;
end;

function u4.PreUpdate(p27: table, p28: table) -- Line: 273
    local RootPart = p28.RootPart;
    local Root = p28.Root;
    p28.ObjectMove = RootPart.Position - p28.ObjectPreviousPosition;
    p28.ObjectPreviousPosition = RootPart.Position;
    p28.RestGravity = Root.CFrame:PointToWorldSpace(p28.LocalGravity);

    for _, v in p28.Particles do
        v.LastTransformOffset = v.TransformOffset;

        if v.Bone == v.Root then
            v.TransformOffset = RootPart.CFrame * v.RootTransform;
        else
            v.TransformOffset = Root.WorldCFrame * v.Transform;
        end;

        v.LocalTransformOffset = Root.CFrame * v.LocalTransform;
    end;
end;

function u4.UpdateParticles(p29: table, p30: table, p31: number, p32: number) -- Line: 294
    local Settings = p29.Settings;
    local Damping = Settings.Damping;
    local Gravity = Settings.Gravity;
    local Unit = Settings.Gravity.Unit;
    local v33 = p30.RestGravity:Dot(Unit);
    local v34 = (Gravity - Unit * math.max(v33, 0) + Settings.Force) * (p29.ObjectScale * p31);
    local v35 = p32 == 0 and (p30.ObjectMove or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

    for i, v in p30.Particles do
        if v.ParentIndex >= 1 and v.Anchored == false then
            local v36;

            if Settings.WindInfluence > 0 then
                local v37 = p30.WindOffset + (os.clock() - v.HeirarchyLength / 5) + (v.TransformOffset.Position - p30.Root.WorldPosition).Magnitude / 5 * Settings.WindInfluence;
                local v38 = Settings.WindDirection.X + Settings.WindDirection.X * math.sin(v37 * Settings.WindSpeed);
                local v39 = Settings.WindDirection.Y + math.sin(v37 * Settings.WindSpeed) * 0.05;
                local v40 = Settings.WindDirection.Z + Settings.WindDirection.X * math.sin(v37 * Settings.WindSpeed);
                v36 = Vector3.new(v38, v39, v40) / v.BoneLength * Settings.WindInfluence * (Settings.WindStrength / 100 * (math.clamp(v.HeirarchyLength, 1, 10) / 10)) * v.Weight;
                p29.WindPreviousPosition = v36;
            else
                v36 = Vector3.new(0, 0, 0);
            end;

            local v41 = v.Position - v.LastPosition;
            local v42 = v35 * Settings.Inertia;

            if i == 2 then
                local _ = v.Bone;
                v.Veloc = v41.magnitude;
            end;

            v.LastPosition = v.Position + v42;
            v.Position = v.Position + (v41 * (1 - Damping) + v34 + v42 + v36);
        else
            v.LastPosition = v.TransformOffset.Position;
            v.Position = v.TransformOffset.Position;
        end;
    end;
end;

function u4.CorrectParticles(p43: table, p44: table, p45: number) -- Line: 365
    local Settings = p43.Settings;
    local Stiffness = Settings.Stiffness;

    for _, v in p44.Particles do
        local v46 = p44.Particles[v.ParentIndex];

        if v46 and (v.ParentIndex >= 1 and v.Anchored == false) then
            local Magnitude = (v46.TransformOffset.Position - v.TransformOffset.Position).Magnitude;

            if Stiffness > 0 or Settings.Elasticity > 0 then
                local Position = (CFrame.new(v46.Position) * v46.TransformOffset.Rotation * CFrame.new(v.LocalTransformOffset.Position)).Position;
                v.Position = v.Position + (Position - v.Position) * (Settings.Elasticity * p45);

                if Stiffness > 0 then
                    local v47 = Position - v.Position;
                    local Magnitude2 = v47.Magnitude;
                    local v48 = Magnitude * (1 - Stiffness) * 2;

                    if v48 < Magnitude2 then
                        v.Position = v.Position + v47 * ((Magnitude2 - v48) / Magnitude2);
                    end;
                end;
            end;

            local v49 = v46.Position - v.Position;
            local Magnitude2 = v49.Magnitude;

            if Magnitude2 > 0 then
                v.Position = v.Position + v49 * ((Magnitude2 - Magnitude) / Magnitude2);
            end;
        end;
    end;
end;

function u4.SkipUpdateParticles(p50: table, p51: table) -- Line: 405
    for _, v in p51.Particles do
        if v.ParentIndex >= 1 and not v.Anchored then
            v.LastPosition = v.LastPosition + p51.ObjectMove;
            v.Position = v.Position + p51.ObjectMove;
            local v52 = p51.Particles[v.ParentIndex];
            local Magnitude = (v52.TransformOffset.Position - v.TransformOffset.Position).Magnitude;
            local Stiffness = p50.Settings.Stiffness;

            if Stiffness > 0 then
                local v53 = v52.Position + CFrame.lookAt(v52.Position, v.Position).LookVector.Unit * (v52.Position - v.Position).Magnitude - v.Position;
                local Magnitude2 = v53.Magnitude;
                local v54 = Magnitude * (1 - Stiffness) * 2;

                if v54 < Magnitude2 then
                    v.Position = v.Position + v53 * ((Magnitude2 - v54) / Magnitude2);
                end;
            end;

            local v55 = v52.Position - v.Position;
            local Magnitude2 = v55.Magnitude;

            if Magnitude < Magnitude2 then
                v.Position = v.Position + v55 * ((Magnitude2 - Magnitude) / Magnitude2);
            end;
        else
            v.LastPosition = v.TransformOffset.Position;
            v.Position = v.TransformOffset.Position;
        end;
    end;
end;

function u4.CalculateTransforms(p56: table, p57: table, p58: number) -- Line: 443
    -- upvalues: Utilities (copy)
    if p56.InRange then
        for _, v in p57.Particles do
            if v.ParentIndex >= 1 and v.Anchored == false then
                local v59 = p57.Particles[v.ParentIndex];
                local Bone = v59.Bone;

                if v59 and (Bone and (Bone:IsA("Bone") and Bone ~= p57.Root)) then
                    local TransformOffset = v59.TransformOffset;
                    local v60 = TransformOffset:PointToObjectSpace(v59.LocalTransformOffset.Position);
                    local v61 = Utilities.GetRotationBetween(TransformOffset.UpVector, v.Position - v59.Position, v60).Rotation * TransformOffset.Rotation;
                    v59.CalculatedWorldCFrame = Bone.WorldCFrame:Lerp(CFrame.new(v59.Position) * v61, 1 - 0.00001 ^ p58);
                end;
            end;
        end;
    end;
end;

function u4.TransformBones(p62: table, p63: table) -- Line: 471
    if p62.InRange then
        for _, v in p63.Particles do
            if v.ParentIndex >= 1 and v.Anchored == false then
                local v64 = p63.Particles[v.ParentIndex];
                local Bone = v64.Bone;
                local _ = v.Bone;

                if v64 and (Bone and (Bone:IsA("Bone") and Bone ~= p63.Root)) then
                    if v64.Anchored and p62.Settings.AnchorsRotate == false then
                        Bone.WorldCFrame = v64.TransformOffset;
                    else
                        Bone.WorldCFrame = v64.CalculatedWorldCFrame;
                    end;
                end;
            end;
        end;
    end;
end;

function u4.DEBUG(p65: table, p66: table) -- Line: 540
    for _, v in p66.Particles do
        if v then
            v.DebugPart.CFrame = CFrame.new(v.Position);
        end;
    end;
end;

function u4.RunLoop(p67: table, p68: table, p69: number, p70: number) -- Line: 548
    local v71 = p69 * 10;
    local v72;

    if p70 > 0 then
        p67.Time = p67.Time + p69;

        if 1 / p70 <= p67.Time then
            p67.Time = 0;
            v72 = true;
        else
            v72 = false;
        end;
    else
        v72 = true;
    end;

    if not v72 then
        p67:SkipUpdateParticles(p68);

        return;
    end;

    p67:UpdateParticles(p68, v71, 0);
    p67:CorrectParticles(p68, v71);
end;

function u4.ResetParticles(p73: table, p74: table) -- Line: 571
    for _, v in p74.Particles do
        v.LastPosition = v.TransformOffset.Position;
        v.Position = v.TransformOffset.Position;
    end;
end;

function u4.ResetTransforms(p75: table, p76: table) -- Line: 578
    for _, v in p76.Particles do
        local v77;

        if v.Bone == v.Root then
            v77 = p76.RootPart.CFrame * v.RootTransform;
        else
            v77 = p76.Root.WorldCFrame * v.Transform;
        end;

        v.Bone.WorldCFrame = v77;
    end;
end;

function u4.UpdateBones(p78: table, p79: number, p80: number) -- Line: 592
    for _, v in p78.ParticleTrees do
        p78:PreUpdate(v, p79);
        p78:RunLoop(v, p79, p80);
        p78:CalculateTransforms(v, p79);
    end;
end;

function u4.Start() -- Line: 600
    -- upvalues: Debug (copy), Utilities (copy), u3 (copy), CollectionService (copy), Tagged (copy)
    local LocalPlayer = game.Players.LocalPlayer;
    local Folder = Instance.new("Folder");
    Folder.Name = "Actors";
    Folder.Parent = LocalPlayer:WaitForChild("PlayerScripts");

    local function DebugPrint(p81: string) -- Line: 607
        -- upvalues: Debug (ref)
        if Debug then
            warn(p81);
        end;
    end;

    local u82 = {};
    local u83 = {};
    local u84 = {};

    local function registerSmartBoneObject(p85: userdata) -- Line: 617
        -- upvalues: Utilities (ref), Folder (copy), u84 (copy), u82 (copy), u83 (copy), Debug (ref)
        if p85:IsA("BasePart") and (Utilities.WaitForChildOfClass(p85, "Bone", 3) and game.Workspace:IsAncestorOf(p85)) then
            local Attribute = p85:GetAttribute("BoneCount");

            if typeof(Attribute) == "number" then
                local os_clock_ret = os.clock();

                while true do
                    local v86 = 0;

                    for _, descendant in p85:GetDescendants() do
                        if descendant:IsA("Bone") then
                            v86 = v86 + 1;
                        end;
                    end;

                    if Attribute <= v86 then
                        break;
                    end;

                    task.wait();

                    if os.clock() - os_clock_ret > 5 or not game.Workspace:IsAncestorOf(p85) then
                        break;
                    end;
                end;

                if not game.Workspace:IsAncestorOf(p85) then
                    return;
                end;
            end;

            local v87 = {};

            if p85:GetAttribute("Roots") and (p85:GetAttribute("Roots") ~= nil and typeof(p85:GetAttribute("Roots")) == "string") then
                local string_split_ret = string.split(p85:GetAttribute("Roots"), ",");

                for _, v in ipairs(string_split_ret) do
                    local v88 = p85:FindFirstChild(v, true);

                    if v88 and v88:IsA("Bone") then
                        table.insert(v87, v88);
                    end;
                end;
            end;

            if #v87 > 0 then
                local Actor = Instance.new("Actor");
                local BindableFunction = Instance.new("BindableFunction");
                BindableFunction.Name = "Event";
                BindableFunction.Parent = Actor;
                local v89 = script.Dependencies.ActorScript:Clone();
                v89.Name = "Runtime";
                v89.Parent = Actor;
                Actor.Parent = Folder;
                u84[p85] = Actor;
                v89.Enabled = true;
                u82[p85] = Actor.Event:Invoke(p85, v87);
                Actor.Name = p85.Name .. u82[p85].ID;
                u82[p85].RemovedEvent.Event:Once(function() -- Line: 679
                    -- upvalues: Actor (copy)
                    Actor.Runtime.Enabled = false;
                    Actor:Destroy();
                end);
                table.insert(u83, p85);
                local v90 = "Created new SmartBone Object with ID: " .. u82[p85].ID;

                if Debug then
                    warn(v90);
                end;
            else
                table.insert(u83, p85);
                local v91 = "Failed to create SmartBone Object for " .. p85:GetFullName() .. "! Make sure you have defined the Root Bone(s) for this object!";

                if Debug then
                    warn(v91);
                end;
            end;
        end;
    end;

    local function removeSmartBoneObject(u92: userdata) -- Line: 697
        -- upvalues: u83 (copy), u84 (copy), u82 (copy), Debug (ref), u3 (ref)
        local table_find_ret = table.find(u83, u92);

        if table_find_ret then
            table.remove(u83, table_find_ret);
        end;

        if u84[u92] then
            u84[u92]:Destroy();
            u84[u92] = nil;
        end;

        if u82[u92] then
            local v93 = "Removing SmartBone Object with ID: " .. u82[u92].ID;

            if Debug then
                warn(v93);
            end;

            task.spawn(function() -- Line: 708
                -- upvalues: u82 (ref), u92 (copy), u3 (ref)
                for _, v in pairs(u82[u92].Connections) do
                    v:Disconnect();
                end;

                u82[u92].SimulationConnection:Disconnect();
                task.wait();
                u82[u92].RemovedEvent:Destroy();

                for _, v in ipairs(u82[u92].ParticleTrees) do
                    for _, v2 in v.Particles do
                        for _, v3 in v2.RecyclingBin do
                            v3:Destroy();
                        end;
                    end;
                end;

                task.wait();

                if u3[u82[u92].ID] then
                    u3[u82[u92].ID] = nil;
                end;

                u82[u92].Removed = true;
                u82[u92].RemovedEvent:Fire();
                u82[u92] = nil;
            end);
        end;
    end;

    CollectionService:GetInstanceAddedSignal("SmartBone"):Connect(registerSmartBoneObject);
    CollectionService:GetInstanceRemovedSignal("SmartBone"):Connect(removeSmartBoneObject);

    for _, v in pairs(Tagged) do
        if not (u82[v] or table.find(u83, v)) then
            task.spawn(function() -- Line: 746
                -- upvalues: registerSmartBoneObject (copy), v (copy)
                registerSmartBoneObject(v);
            end);
        end;
    end;
end;

return u4;