-- ModuleScript: Builder
-- Path: StarterGui/Panel/BuilderClient/Builder

-- Decompiled with Potassium's decompiler.

local Signal = require(script:WaitForChild("Signal"));
local BoxSelection = require(script:WaitForChild("BoxSelection"));
local LocalPlayer = game.Players.LocalPlayer;

local function _() -- Line: 14
    -- upvalues: LocalPlayer (copy)
    if LocalPlayer.Character then
        return LocalPlayer.Character:FindFirstChild("Communicate");
    end;
end;

local Models = game.ReplicatedStorage:WaitForChild("Prefabs"):WaitForChild("Models");
local u1 = nil;
local u2 = {};

local function u3() -- Line: 27
end;

local function _(p4, p5) -- Line: 29
end;

local v14 = setmetatable({}, {
    __index = function(u6, p7) -- Line: 72, Name: __index
        -- upvalues: u2 (copy), u1 (ref), u3 (ref)
        if typeof(u6) == "table" then
            if p7 == "Add" then
                return function(p8, p9) -- Line: 75
                    -- upvalues: u2 (ref), u1 (ref), u6 (copy)
                    if p9:GetAttribute("Pseudo") then
                        return warn("PSEUDO PART");
                    end;

                    local v10 = p9:Clone();
                    v10:SetAttribute("Pseudo", true);
                    v10.CanCollide = false;
                    v10.CanTouch = false;
                    v10.CanQuery = false;
                    v10.CastShadow = false;
                    local ObjectValue = Instance.new("ObjectValue");
                    ObjectValue.Name = "Pseudo";
                    ObjectValue.Value = p9;
                    ObjectValue.Parent = v10;
                    u2[p9] = v10;
                    local SpecialMesh = Instance.new("SpecialMesh");
                    SpecialMesh.Name = "Invisible";
                    SpecialMesh.Scale = Vector3.new(0, 0, 0);
                    SpecialMesh.Parent = p9;
                    v10:SetAttribute("Serial", p9:GetAttribute("Serial"));
                    v10.Parent = u1;
                    table.insert(u6, v10);
                end;
            end;

            if p7 == "Remove" then
                return function(p11, p12) -- Line: 105
                    -- upvalues: u6 (copy), u3 (ref)
                    u3((table.remove(u6, p12)));
                end;
            end;

            if p7 == "Clear" then
                return function(p13) -- Line: 110
                    -- upvalues: u6 (copy), u3 (ref)
                    for i, v in pairs(u6) do
                        if typeof(v) ~= "function" then
                            u6[i] = nil;
                            u3(v);
                        end;
                    end;
                end;
            end;
        end;

        return rawget(u6, p7);
    end
});
local u15 = {
    gridSize = 4,
    sizeSnap = 0.2,
    moveSnap = 0.2,
    ghostObjectSkyPlaceDist = 60,
    angleSnap = 0.2617993877991494,
    mode = "none",
    targetObject = nil,
    ghostObject = nil,
    base = nil,
    active = false,
    PartChanged = Signal(),
    PartCreated = Signal(),
    PartRemoved = Signal(),
    Snapshots = {},
    lockedTargetObjects = v14,
    mouseHittableObjects = {}
};

u3 = function(p16) -- Line: 167
    -- upvalues: u2 (copy), u15 (copy)
    if not (p16 and p16:IsA("BasePart")) then
        return;
    end;

    local Attribute = p16:GetAttribute("Live");
    local Pseudo = p16:FindFirstChild("Pseudo");
    u2[p16] = nil;

    if Pseudo then
        game:GetService("Debris"):AddItem(p16, 0);
        local v17 = Pseudo.Value or Pseudo;

        if v17 and v17:GetAttribute("Live") then
            game:GetService("Debris"):AddItem(v17, 0);
        else
            for _, child in pairs(v17:GetChildren()) do
                if child.Name == "Invisible" then
                    child:Destroy();
                end;
            end;
        end;
    end;

    if Attribute then
        p16:SetAttribute("Live", nil);
        u15.PartCreated:Fire(p16, Attribute, p16.CFrame);
        game:GetService("Debris"):AddItem(p16, 0);
    end;
end;

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local UserInputService = game:GetService("UserInputService");
local TweenService = game:GetService("TweenService");
local u18 = nil;
u15.currentGoal = nil;
local LocalPlayer2 = Players.LocalPlayer;
local PlayerGui = LocalPlayer2:WaitForChild("PlayerGui");
local workspace_CurrentCamera = workspace.CurrentCamera;
local Mouse = LocalPlayer2:GetMouse();
local Highlight = Instance.new("Highlight");
Highlight.FillTransparency = 0.9;
Highlight.Parent = PlayerGui:WaitForChild("MobileJunk");
local Highlight2 = Instance.new("Highlight");
Highlight2.FillTransparency = 0.9;
Highlight2.Parent = PlayerGui;
Highlight:GetPropertyChangedSignal("FillColor"):Connect(function() -- Line: 215
    -- upvalues: Highlight2 (copy), Highlight (copy)
    Highlight2.FillColor = Highlight.FillColor;
end);
local Model = Instance.new("Model");
Model.Name = "BuilderStorage";
Model.Parent = workspace.Built;
local Model2 = Instance.new("Model");
Model2.Name = "GroupSelectionGhostHolder";
Model2.Parent = Model;
u1 = Instance.new("Model");
u1.Name = "BuildSelectionHolder";
u1.Parent = Model;
u1.ChildAdded:Connect(function(u19) -- Line: 230
    -- upvalues: u1 (ref)
    if not u19:IsA("BasePart") then
        return;
    end;

    local u20 = u19:Clone();

    for _, v in pairs(game:GetService("CollectionService"):GetTags(u20)) do
        game:GetService("CollectionService"):RemoveTag(u20, v);
    end;

    for i, _ in pairs(u20:GetAttributes()) do
        u20:SetAttribute(i, nil);
    end;

    u20.CanCollide = false;
    u20.CastShadow = false;
    u20.CanQuery = false;
    u20.CanTouch = false;
    u20:ClearAllChildren();
    u20.BrickColor = BrickColor.new("Light blue");
    u20.Parent = workspace.Thrown;
    local u21 = 0;

    local function v23(p22) -- Line: 249
        -- upvalues: u20 (copy), u19 (copy), u21 (ref)
        if p22 == "BrickColor" or (p22 == "Color3uint8" or p22 == "Attributes") then
            return;
        end;

        u20.Size = u19.Size + Vector3.new(0.1, 0.1, 0.1);
        u20.Material = Enum.Material.SmoothPlastic;
        u20.CFrame = u19.CFrame;

        if u19:IsA("Part") and u20:IsA("Part") then
            u20.Shape = u19.Shape;
        end;

        u20.CanCollide = false;

        if p22 ~= "Color" and p22 ~= "Transparency" then
            u21 = 0;
            u20.Transparency = 0.4;

            return;
        end;

        u20.Transparency = 1;
        u21 = tick();
        task.delay(2.5, function() -- Line: 261
            -- upvalues: u21 (ref), u20 (ref)
            if tick() - u21 > 2.5 then
                u20.Transparency = 0.4;
            end;
        end);
    end;

    local u24 = u19.Changed:Connect(v23);
    v23();
    local u25 = nil;
    u25 = u19:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 273
        -- upvalues: u19 (copy), u1 (ref), u25 (ref), u20 (copy), u24 (copy)
        if u19.Parent ~= u1 then
            u25:Disconnect();
            game:GetService("Debris"):AddItem(u20, 0);

            return u24:Disconnect();
        end;
    end);
end);
u15.groupSelectionHolder = u1;
local Humanoid = Instance.new("Humanoid");
Humanoid.EvaluateStateMachine = false;
Humanoid.Parent = Model2;
local Part = Instance.new("Part");
Part.Name = "GroupSelectionHighlight";
Part.Transparency = 0.99;
Part.Material = Enum.Material.SmoothPlastic;
Part.CastShadow = false;
Part.Anchored = true;
Part.CanCollide = false;
Part.CanQuery = false;
Part.Parent = Model2;
local Handles = Instance.new("Handles");
Handles.Faces = Faces.new(Enum.NormalId.Front, Enum.NormalId.Left, Enum.NormalId.Top, Enum.NormalId.Right, Enum.NormalId.Back, Enum.NormalId.Bottom);
Handles.Style = Enum.HandlesStyle.Resize;
Handles.Parent = PlayerGui.MobileJunk;
local ArcHandles = Instance.new("ArcHandles");
ArcHandles.Axes = Axes.new(Enum.Axis.X, Enum.Axis.Y, Enum.Axis.Z);
ArcHandles.Parent = PlayerGui.MobileJunk;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
local u26 = {
    none = Color3.fromRGB(255, 255, 255),
    delete = Color3.fromRGB(255, 0, 0),
    move = Color3.fromRGB(244, 142, 0),
    resize = Color3.fromRGB(0, 115, 255),
    rotate = Color3.fromRGB(0, 232, 27),
    select = Color3.new(1, 1, 1)
};
local u27 = {
    [Enum.KeyCode.R] = CFrame.Angles(0, 1.5707963267948966, 0)
};
local u28 = { "move", "resize", "delete", "place", "rotate", "none", "select" };
local u29 = { "move", "resize", "rotate", "select" };
local u30 = {};
local u31 = {};
shared.mouseHittableInstances = u30;
local u32 = {
    move = Handles,
    resize = Handles,
    rotate = ArcHandles
};

local function applyGridTexture(p33) -- Line: 328
    -- upvalues: u15 (copy)
    local Texture = Instance.new("Texture");
    Texture.Texture = "http://www.roblox.com/asset/?id=17123114275";
    Texture.StudsPerTileU = u15.gridSize;
    Texture.StudsPerTileV = u15.gridSize;
    Texture.Name = "GridTexture";
    Texture.Color3 = Color3.new(1, 1, 1);
    Texture.Face = "Top";
    Texture.Transparency = 0.8;
    Texture.Parent = p33;
end;

local function createBlock(p34) -- Line: 339
    -- upvalues: u15 (copy), Models (copy)
    local Rotation = u15.base.CFrame.Rotation;
    local v35 = 0.4;
    u15.ResetSelection();
    local u36;

    if u15.Default then
        u36 = u15.Default:Clone();
        u36:SetAttribute("Serial", nil);
        local Attribute = u36:GetAttribute("Prefab");

        if Attribute then
            task.spawn(function() -- Line: 361
                -- upvalues: Attribute (ref), Models (ref), u36 (ref), u15 (ref)
                Attribute = Models:FindFirstChild(Attribute);
                Attribute = Attribute:Clone();
                local Center = Attribute:FindFirstChild("Center");

                if Center and not Attribute:GetAttribute("FineCenter") then
                    Center.Parent = script;
                    Center.Size = Attribute:GetModelSize();
                    Center.CFrame = Attribute:GetModelCFrame();
                    Center.Parent = Attribute;
                    Attribute.PrimaryPart = Center;
                end;

                Attribute.Parent = workspace.Thrown;

                repeat
                    game:GetService("RunService").RenderStepped:Wait();
                    Attribute:PivotTo(u36.CFrame);
                until not u36.Parent;

                task.wait();

                if u36:GetAttribute("Created") then
                    for _, descendant in pairs(Attribute:GetDescendants()) do
                        if descendant:IsA("BasePart") and descendant ~= Center then
                            u15.PartCreated:Fire(descendant, nil, descendant.CFrame);
                        end;
                    end;
                end;

                Attribute:Destroy();
            end);
            v35 = 0.9;
        end;
    else
        u36 = Instance.new("Part");
        u36.Size = Vector3.new(4, 4, 4);
        u36.CanCollide = false;
        u36.Anchored = true;
        u36.Material = Enum.Material.SmoothPlastic;
        u36:SetAttribute("Anchored", true);
        u36:SetAttribute("Collision", true);
        u36:SetAttribute("Shadow", true);
    end;

    u36:SetAttribute("GhostTransparency", v35);
    u36.Transparency = v35;
    u36.CFrame = p34 * Rotation or CFrame.identity;

    return u36;
end;

local function castMouseRay() -- Line: 396
    -- upvalues: UserInputService (copy), workspace_CurrentCamera (copy), RaycastParams_new_ret (copy), u30 (copy)
    local MouseLocation = UserInputService:GetMouseLocation();
    local v37 = workspace_CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y);
    local v38 = v37.Origin + v37.Direction * 500;
    RaycastParams_new_ret.FilterDescendantsInstances = u30;

    return workspace:Raycast(v37.Origin, v37.Direction * 500, RaycastParams_new_ret), v38;
end;

local function ghostInstance(p39) -- Line: 406
    -- upvalues: u30 (copy)
    p39.Transparency = p39:GetAttribute("GhostTransparency") or 0.4;
    p39.CanCollide = false;
    p39.CanQuery = false;
    p39.CanTouch = false;
    p39.CastShadow = false;
    shared.sfx({
        SoundId = "rbxassetid://9114378556",
        Volume = 0.2,
        Parent = p39
    }):Play();
    game:GetService("CollectionService"):RemoveTag(p39, "psbuilt2");

    for i = 1, 10 do
        if not table.find(u30, p39) then
            break;
        end;

        table.remove(u30, table.find(u30, p39));
        local _ = i;
    end;
end;

local function realInstance(p40) -- Line: 428
    p40:Destroy();
end;

local u41 = {};

local function tweenMove(u42, p43) -- Line: 447
    -- upvalues: u41 (copy), TweenService (copy)
    if u41[u42] ~= p43 then
        local v44 = TweenService:Create(u42, TweenInfo.new(0.04, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            CFrame = p43
        });
        v44.Completed:Connect(function() -- Line: 454
            -- upvalues: u41 (ref), u42 (copy)
            u41[u42] = nil;
        end);
        v44:Play();
        u41[u42] = p43;

        return v44;
    end;
end;

local UserInputService2 = game:GetService("UserInputService");

function u15.SetGridSize(p45) -- Line: 505
    -- upvalues: u15 (copy)
    local math_clamp_ret = math.clamp(p45, 0.01, 4);
    local _ = u15.gridSize;
    local GridTexture = u15.base:FindFirstChild("GridTexture");

    if GridTexture then
        GridTexture.StudsPerTileU = math_clamp_ret;
        GridTexture.StudsPerTileV = math_clamp_ret;
    end;

    u15.gridSize = math_clamp_ret;
end;

function u15.GetGridSize() -- Line: 521
    -- upvalues: u15 (copy)
    return u15.gridSize;
end;

function u15.SetResizeSnap(p46) -- Line: 523
    -- upvalues: u15 (copy)
    u15.sizeSnap = math.clamp(p46, 0.01, 10);
end;

function u15.GetResizeSnap() -- Line: 526
    -- upvalues: u15 (copy)
    return u15.resizeSnap;
end;

function u15.SetMoveSnap(p47) -- Line: 528
    -- upvalues: u15 (copy)
    u15.moveSnap = math.clamp(p47, 0.01, 10);
end;

function u15.GetMoveSnap() -- Line: 531
    -- upvalues: u15 (copy)
    return u15.moveSnap;
end;

function u15.SetAngleSnap(p48) -- Line: 533
    -- upvalues: u15 (copy)
    u15.angleSnap = math.rad(p48);
end;

function u15.GetAngleSnap() -- Line: 536
    -- upvalues: u15 (copy)
    return math.deg(u15.angleSnap);
end;

local function _(p49) -- Line: 545
end;

function u15.AddSelection(p50) -- Line: 586
    -- upvalues: u15 (copy), u30 (copy)
    if not table.find(u15.lockedTargetObjects, p50) then
        if not table.find(u30, p50) and u15.ghostObject ~= p50 then
            table.insert(u30, p50);
        end;

        u15.lockedTargetObjects:Add(nil or p50);
    end;
end;

function u15.ToggleSelection(p51) -- Line: 596
    -- upvalues: u15 (copy), u2 (copy), Model (copy)
    local v52 = table.find(u15.lockedTargetObjects, p51) or table.find(u15.lockedTargetObjects, u2[p51]);

    if v52 then
        (nil or p51).Parent = Model;
        u15.lockedTargetObjects:Remove(v52);

        if #u15.lockedTargetObjects == 0 then
            u15.ResetSelection();
        end;
    else
        u15.lockedTargetObjects:Add(p51);
    end;
end;

function u15.ResetSelection() -- Line: 615
    -- upvalues: u1 (ref), Model (copy), u31 (copy), Handles (copy), ArcHandles (copy), Highlight (copy), Highlight2 (copy), u15 (copy)
    for _, child in u1:GetChildren() do
        child.Parent = Model;
    end;

    for _, v in pairs(u31) do
        v:Destroy();
    end;

    Handles.Adornee = nil;
    ArcHandles.Adornee = nil;
    Highlight.Adornee = nil;
    Highlight2.Adornee = nil;
    u15.lockedTargetObjects:Clear();
end;

function u15.GetSelection() -- Line: 629
    -- upvalues: u15 (copy)
    return u15.lockedTargetObjects;
end;

function u15.GetSelectable() -- Line: 630
    -- upvalues: u30 (copy)
    return u30;
end;

function u15.SetBase(p53, p54) -- Line: 632
    -- upvalues: u30 (copy), u15 (copy)
    table.insert(u30, p53);
    game:GetService("CollectionService"):AddTag(p53, "gridthing");

    if p54 then
        local Texture = Instance.new("Texture");
        Texture.Texture = "http://www.roblox.com/asset/?id=17123114275";
        Texture.StudsPerTileU = u15.gridSize;
        Texture.StudsPerTileV = u15.gridSize;
        Texture.Name = "GridTexture";
        Texture.Color3 = Color3.new(1, 1, 1);
        Texture.Face = "Top";
        Texture.Transparency = 0.8;
        Texture.Parent = p53;
    end;

    u15.base = p53;
end;

function u15.setObject(p55) -- Line: 642
    -- upvalues: u15 (copy), Models (copy)
    local ghostObject = u15.ghostObject;

    if ghostObject then
        ghostObject:Destroy();
        u15.ghostObject = nil;
    end;

    local v56 = Models:FindFirstChild(p55);

    if p55 == "Block" then
        u15.Default = nil;

        return;
    end;

    if p55 ~= "Spawn Location" then
        if p55 == "Trashcan" then
            u15.Default = game.ReplicatedStorage.Resources.Trashcan:Clone();

            return;
        end;

        if v56 then
            local v57 = v56:Clone();
            local Center = v57:FindFirstChild("Center");

            if Center then
                Center:Destroy();
            end;

            Instance.new("Part");
            local Part2 = Instance.new("Part");
            Part2.Size = v57:GetModelSize();
            Part2.CFrame = v57:GetModelCFrame();
            Part2:SetAttribute("Prefab", v57.Name);
            Part2.Color = Color3.new(1, 1, 1);
            Part2.CanCollide = false;
            Part2.Transparency = 1;
            Part2.Anchored = true;
            Part2.Material = Enum.Material.SmoothPlastic;
            Part2:SetAttribute("Anchored", true);
            Part2:SetAttribute("Collision", true);
            Part2:SetAttribute("Shadow", true);
            u15.Default = Part2;
        end;

        return;
    end;

    local SpawnLocation = Instance.new("SpawnLocation");
    SpawnLocation.CanCollide = false;
    SpawnLocation.Anchored = true;
    SpawnLocation.Size = Vector3.new(5, 1, 5);
    SpawnLocation.Color = Color3.fromRGB(163, 162, 165);
    SpawnLocation.Material = Enum.Material.Plastic;
    SpawnLocation.TopSurface = Enum.SurfaceType.Smooth;
    SpawnLocation.BackSurface = Enum.SurfaceType.Glue;
    SpawnLocation.BottomSurface = Enum.SurfaceType.Glue;
    SpawnLocation.FrontSurface = Enum.SurfaceType.Glue;
    SpawnLocation.LeftSurface = Enum.SurfaceType.Glue;
    SpawnLocation.RightSurface = Enum.SurfaceType.Glue;
    SpawnLocation:SetAttribute("Anchored", true);
    SpawnLocation:SetAttribute("Collision", true);
    SpawnLocation:SetAttribute("Shadow", true);
    local Decal = Instance.new("Decal");
    Decal.Texture = "rbxasset://textures/SpawnLocation.png";
    Decal.Face = Enum.NormalId.Top;
    Decal.Parent = SpawnLocation;
    SpawnLocation:GetPropertyChangedSignal("Transparency"):Connect(function() -- Line: 670
        -- upvalues: Decal (copy), SpawnLocation (copy)
        Decal.Transparency = SpawnLocation.Transparency;
    end);
    u15.Default = SpawnLocation;
end;

function u15.Clone(p58) -- Line: 697
    -- upvalues: u15 (copy), ghostInstance (copy)
    local v59 = p58:Clone();
    v59:SetAttribute("Serial", nil);
    v59.Parent = workspace;
    u15.ghostObject = v59;
    ghostInstance(v59);
end;

function u15.FindGridPosition(p60, p61, p62) -- Line: 707
    -- upvalues: u15 (copy)
    local v63 = p62 or CFrame.identity;
    local v64 = u15.base.Position + Vector3.new(0, u15.base.Size.Y / 2, 0);
    local v65 = v63:Inverse() * (p60 - v64);
    local v66 = math.round(v65.X / u15.gridSize) * u15.gridSize;
    local v67 = p60.Y + (p61 and p61.Y / 2 or u15.gridSize / 2);
    local v68 = math.round(v65.Z / u15.gridSize) * u15.gridSize;

    return v63 * Vector3.new(v66, v67, v68) + v64 * Vector3.new(1, 0, 1);
end;

function u15.Activate(p69) -- Line: 723
    -- upvalues: u15 (copy), u18 (ref)
    local v70 = shared.gridd or Instance.new("Part");
    v70.Anchored = true;
    v70.CanCollide = false;
    v70.CanTouch = false;
    v70.Transparency = 1;
    v70.Parent = workspace.Thrown;
    v70.Size = Vector3.new(2048, 0, 2048);
    v70:SetAttribute("DeletionImmunity", true);
    v70.CFrame = CFrame.new(
        134.81929,
        437.756531,
        33.4901962,
        0.382694274,
        -2.42327269e-10,
        -0.923876107,
        1.22060517e-9,
        1.00000143,
        2.43416565e-10,
        0.923877358,
        -1.22084398e-9,
        0.382692665
    );
    u15.SetBase(v70, true);
    shared.gridd = v70;

    if not shared.BUILDERfirsttime then
        shared.BUILDERfirsttime = true;
    end;

    u15.active = true;
    u18 = p69;
    u15.updateConnection = u18;

    return v70;
end;

function u15.Deactivate() -- Line: 771
    -- upvalues: u15 (copy), u18 (ref)
    local shared_gridd = shared.gridd;

    if shared_gridd then
        shared_gridd:Destroy();
        shared.gridd = nil;
    end;

    u15.active = false;
    u15.SetMode("none");

    if u18 then
        u18();
    end;
end;

local function u73(p71) -- Line: 782
    -- upvalues: u15 (copy), Handles (copy), u26 (copy), u18 (ref)
    local v72 = p71 or u15.targetObject;

    if not p71 then
        local _ = u15.mode == "select";
    end;

    if v72 and not u15.ghostObject then
        if u15.mode ~= "select" then
            Handles.Color3 = u26[u15.mode];
            Handles.Adornee = v72;
        end;

        u15.lockedTargetObject = v72;

        if u18 then
            u18();
        end;

        if not p71 then
            shared.sfx({
                SoundId = "rbxassetid://15675059323",
                Volume = 0.2,
                Parent = v72
            }):Play();
        end;
    else
        Handles.Adornee = nil;
        u15.lockedTargetObject = nil;

        if u18 then
            u18();
        end;
    end;
end;

function u15.SetMode(p74, p75) -- Line: 810
    -- upvalues: u15 (copy), u28 (copy), u29 (copy), BoxSelection (copy), u26 (copy), u18 (ref), Handles (copy), ArcHandles (copy), Highlight (copy), u73 (copy)
    local mode = u15.mode;
    local lockedTargetObject = u15.lockedTargetObject;
    local v76 = p74:lower();

    if not table.find(u28, v76) then
        warn("Invalid builder state: " .. v76);
    end;

    u15.mode = v76;
    local v77 = table.find(u29, v76) or v76 == "delete";
    BoxSelection.active = v77;

    if v77 then
        BoxSelection.SetColor(u26[v76]);
    end;

    if u18 then
        u18();
    end;

    if table.find(u29, mode) and table.find(u29, v76) then
        Handles.Color3 = u26[u15.mode];

        if v76 ~= "select" then
            if v76 == "rotate" then
                ArcHandles.Adornee = Handles.Adornee;
                Handles.Adornee = nil;
            else
                Handles.Adornee = Handles.Adornee or (ArcHandles.Adornee or u15.lockedTargetObject);
                ArcHandles.Adornee = nil;
            end;
        end;
    else
        u15.lockedTargetObject = nil;
        Handles.Adornee = nil;
        ArcHandles.Adornee = nil;
        Highlight.Adornee = nil;
    end;

    if u15.ghostObject and not p75 then
        local ghostObject = u15.ghostObject;
        ghostObject:GetAttribute("BaseCF");
        ghostObject:Destroy();
        u15.ghostObject = nil;
    end;

    if mode == "select" and (v76 == "rotate" or (v76 == "resize" or v76 == "move")) then
        u73(lockedTargetObject);
    elseif (mode == "rotate" or (mode == "resize" or mode == "move")) and v76 == "select" then
        u73(lockedTargetObject);
    end;

    if u18 then
        u18();
    end;
end;

function u15.GetMode() -- Line: 869
    -- upvalues: u15 (copy)
    return u15.mode;
end;

RunService.Stepped:Connect(function(p78) -- Line: 871
    -- upvalues: u15 (copy), UserInputService (copy), workspace_CurrentCamera (copy), RaycastParams_new_ret (copy), u30 (copy), Part (copy), u1 (ref), createBlock (copy), Mouse (copy), ghostInstance (copy), LocalPlayer2 (copy), Highlight (copy), u26 (copy), Highlight2 (copy), u32 (copy)
    if not (u15.active and (u15.mode ~= "none" and u15.base)) then
        return;
    end;

    local MouseLocation = UserInputService:GetMouseLocation();
    local v79 = workspace_CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y);
    local v80 = v79.Origin + v79.Direction * 500;
    RaycastParams_new_ret.FilterDescendantsInstances = u30;
    local v81 = workspace:Raycast(v79.Origin, v79.Direction * 500, RaycastParams_new_ret);
    Part.Size = u1:GetExtentsSize();
    Part.CFrame = u1:GetPivot();

    if u15.mode == "place" and not u15.ghostObject then
        local v82 = createBlock(CFrame.new(Mouse.Hit.p));
        ghostInstance(v82);
        v82.Parent = workspace;
        u15.ghostObject = v82;
    end;

    if u15.ghostObject then
        local table_find_ret = table.find(u30, u15.ghostObject);

        if table_find_ret then
            table.remove(u30, table_find_ret);
        end;

        local ghostObject = u15.ghostObject;
        local Invisible = ghostObject:FindFirstChild("Invisible");

        if Invisible then
            Invisible:Destroy();
        end;

        if v81 then
            local Vector3_new_ret = Vector3.new();
            local Instance2 = v81.Instance;

            if Instance2 == u15.base and v81.Normal ~= Vector3.new(0, 1, 0) then
                return;
            end;

            local v83 = v81.Normal == Vector3.new(0, 1, 0);
            local v84 = v81.Normal == Vector3.new(-0, -1, -0);

            if Instance2 ~= u15.base and not v83 then
                if Instance2.Size.Y == u15.gridSize then
                    if v84 then
                        Vector3_new_ret = Vector3.new(0, -u15.gridSize, 0);
                    else
                        Vector3_new_ret = Vector3.new(0, Instance2.Position.Y - v81.Position.Y - u15.gridSize / 2, 0);
                    end;
                elseif v84 then
                    if v84 then
                        Vector3_new_ret = Vector3.new(0, -u15.gridSize, 0);
                    end;
                else
                    local Instance3 = v81.Instance;
                    local v85 = Instance3.Size / 2;
                    local Position = Instance3.Position;
                    local v86 = Position.Y + v85.Y;
                    local v87 = Position.Y - v85.Y;
                    local v88 = v81.Position.Y - u15.gridSize;

                    if v86 < v81.Position.Y + u15.gridSize then
                        Vector3_new_ret = Vector3.new(0, v86 - v81.Position.Y - u15.gridSize, 0);
                    elseif v88 < v87 then
                        Vector3_new_ret = Vector3.new(0, v87 - v81.Position.Y, 0);
                    end;
                end;
            end;

            if not (v83 or v84) then
                Vector3_new_ret = Vector3_new_ret + v81.Normal * 0.01;
            end;

            local Rotation = u15.base.CFrame.Rotation;
            local v89 = u15.FindGridPosition(v81.Position + Vector3_new_ret, ghostObject.Size, Rotation);
            local v90 = CFrame.new(v89) * Rotation * (ghostObject:GetAttribute("Rotation") or CFrame.identity);
            u15.currentGoal = v90;
            ghostObject.CFrame = ghostObject.CFrame:lerp(v90, 1 - 0.95 ^ p78);
        else
            local Character = LocalPlayer2.Character;

            if Character then
                local Position = Character:GetPivot().Position;
                local v91 = Position + (v80 - Position).Unit * u15.ghostObjectSkyPlaceDist;
                local X = v91.X;
                local v92 = math.round(v91.Y / u15.gridSize) * u15.gridSize;
                local Vector3_new_ret = Vector3.new(X, v92, v91.Z);
                local Rotation = u15.base.CFrame.Rotation;
                local v93 = u15.FindGridPosition(Vector3_new_ret, ghostObject.Size, Rotation);
                local v94 = CFrame.new(v93) * Rotation * (ghostObject:GetAttribute("Rotation") or CFrame.identity);
                u15.currentGoal = v94;
                ghostObject.CFrame = ghostObject.CFrame:lerp(v94, 1 - 0.95 ^ p78);
            end;
        end;
    end;

    if u15.mode == "delete" or (u15.mode == "select" or (u15.mode == "move" or (u15.mode == "resize" or u15.mode == "rotate"))) then
        local v95;

        if #u15.lockedTargetObjects > 0 then
            v95 = Part;
        else
            v95 = false;
        end;

        if v81 and (v81.Instance ~= u15.base and not u15.ghostObject) then
            Highlight.FillColor = u26[u15.mode];
            u15.targetObject = v81.Instance;
            Highlight2.Adornee = v81.Instance;

            if v95 then
                Highlight.Adornee = v95.Parent;
            end;

            local v96 = u32[u15.mode];

            if v95 and (v96 and not table.find(u15.lockedTargetObjects, u15.ghostObject)) then
                v96.Adornee = v95;
                v96.Color3 = u26[u15.mode];
            end;
        elseif v95 then
            Highlight.FillColor = u26[u15.mode];
            u15.targetObject = nil;
            Highlight2.Adornee = nil;
            Highlight.Adornee = v95;
            local v97 = u32[u15.mode];

            if v97 and not table.find(u15.lockedTargetObjects, u15.ghostObject) then
                v97.Adornee = v95;
                v97.Color3 = u26[u15.mode];
            end;
        else
            u15.targetObject = nil;
            Highlight2.Adornee = nil;
            Highlight.Adornee = nil;
        end;
    end;
end);
game:GetService("CollectionService"):GetInstanceAddedSignal("PSBuilt"):Connect(function(p98) -- Line: 1000
    -- upvalues: u30 (copy), LocalPlayer (copy)
    if not table.find(u30, p98) then
        if p98:GetAttribute("Pseudo") then
            return;
        end;

        table.insert(u30, p98);
    end;

    if (p98:GetAttribute("loaded") or not p98:GetAttribute(LocalPlayer.Name)) and shared.BUILDERfirsttime then
        return;
    end;

    if shared.BUILDERfirsttime then
    end;
end);
game:GetService("CollectionService"):GetInstanceAddedSignal("psbuilt2"):Connect(function(p99) -- Line: 1015
    -- upvalues: u30 (copy)
    if not (table.find(u30, p99) or p99:GetAttribute("Pseudo")) then
        table.insert(u30, p99);
    end;

    task.wait();
    local Attribute = p99:GetAttribute("Serial");

    if not _G.builtblocks then
        _G.builtblocks = {};
    end;

    if Attribute then
        _G.builtblocks[Attribute] = p99;
    end;
end);

local function resizeFrom(p100, p101, p102) -- Line: 464
    -- upvalues: UserInputService2 (copy), u15 (copy)
    local v103 = Vector3.new(0, 0, 0);
    local v104;

    if UserInputService2:IsKeyDown(Enum.KeyCode.LeftControl) then
        p102 = p102 * 2;
        v104 = false;
    else
        v104 = true;
    end;

    if p101 == Enum.NormalId.Top or p101 == Enum.NormalId.Bottom then
        v103 = Vector3.new(0, 1, 0) * p102;
    elseif p101 == Enum.NormalId.Left or p101 == Enum.NormalId.Right then
        v103 = Vector3.new(1, 0, 0) * p102;
    elseif p101 == Enum.NormalId.Front or p101 == Enum.NormalId.Back then
        v103 = Vector3.new(0, 0, 1) * p102;
    end;

    local v105 = math.round(v103.X / u15.sizeSnap) * u15.sizeSnap;
    local v106 = math.round(v103.Y / u15.sizeSnap) * u15.sizeSnap;
    local v107 = math.round(v103.Z / u15.sizeSnap) * u15.sizeSnap;
    local Vector3_new_ret = Vector3.new(v105, v106, v107);
    local v108 = Vector3.new(1, 1, 1) * u15.sizeSnap;

    if (p100.Size + Vector3_new_ret):Min(v108) - v108 ~= Vector3.new(0, 0, 0) then
        return;
    end;

    p100.Size = p100.Size + Vector3_new_ret;
    local CFrame_new_ret = CFrame.new(Vector3_new_ret * 0.5);

    if p101 == Enum.NormalId.Bottom or (p101 == Enum.NormalId.Left or p101 == Enum.NormalId.Front) then
        CFrame_new_ret = CFrame_new_ret:Inverse();
    end;

    if v104 then
        p100.CFrame = p100.CFrame * CFrame_new_ret;
    end;
end;

for _, v in pairs(game:GetService("CollectionService"):GetTagged("psbuilt2")) do
    local Attribute = v:GetAttribute("Serial");

    if not _G.builtblocks then
        _G.builtblocks = {};
    end;

    if Attribute then
        _G.builtblocks[Attribute] = v;
    end;
end;

local v109 = {};

for _, v in pairs(u30) do
    v109[v] = true;
end;

for _, v in pairs(game:GetService("CollectionService"):GetTagged("PSBuilt")) do
    if not (v109[v] or v:GetAttribute("Pseudo")) then
        v109[v] = true;
        table.insert(u30, v);
    end;

    local Attribute = v:GetAttribute("Serial");

    if not _G.builtblocks then
        _G.builtblocks = {};
    end;

    if Attribute then
        _G.builtblocks[Attribute] = v;
    end;
end;

local GetSerial = require(game.ReplicatedStorage.Info).GetSerial;

local function _(p110) -- Line: 1062
    -- upvalues: GetSerial (copy)
    local v111 = GetSerial(p110);

    if _G.builtblocks[v111] then
        repeat
            v111 = GetSerial(p110);
        until not _G.builtblocks[v111];
    end;

    return v111;
end;

local function _(p112) -- Line: 1072
    -- upvalues: u15 (copy), u30 (copy)
    if u15.ghostObject then
        local ghostObject = u15.ghostObject;
        u15.ghostObject = nil;
        ghostObject.CFrame = u15.currentGoal;
        ghostObject.Parent = workspace.Built;
        ghostObject:Destroy();
        u15.PartCreated:Fire(ghostObject);
        table.insert(u30, ghostObject);
    end;
end;

UserInputService.InputEnded:Connect(function(p113, p114) -- Line: 1100
    -- upvalues: u15 (copy), LocalPlayer (copy), u30 (copy)
    if p114 or (not u15.active or u15.mode == "none") then
        return;
    end;

    local v115;

    if LocalPlayer.Character then
        v115 = LocalPlayer.Character:FindFirstChild("Communicate");
    else
        v115 = nil;
    end;

    if p113.UserInputType == Enum.UserInputType.Touch and (v115 and u15.ghostObject) then
        local ghostObject = u15.ghostObject;
        u15.ghostObject = nil;
        ghostObject.CFrame = u15.currentGoal;
        ghostObject.Parent = workspace.Built;
        ghostObject:Destroy();
        u15.PartCreated:Fire(ghostObject);
        table.insert(u30, ghostObject);
    end;
end);
local TouchEnabled = game:GetService("UserInputService").TouchEnabled;
UserInputService.InputBegan:Connect(function(p116, p117) -- Line: 1109
    -- upvalues: u15 (copy), UserInputService (copy), TouchEnabled (copy), u30 (copy), workspace_CurrentCamera (copy), RaycastParams_new_ret (copy), u18 (ref), u27 (copy)
    if p117 or (not u15.active or u15.mode == "none") then
        return;
    end;

    local v118 = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl);

    if TouchEnabled and #u15.lockedTargetObjects > 0 then
        v118 = false;
    end;

    if p116.UserInputType == Enum.UserInputType.MouseButton1 or p116.UserInputType == Enum.UserInputType.Touch then
        if u15.mode == "place" and (p116.UserInputType ~= Enum.UserInputType.Touch and u15.ghostObject) then
            local ghostObject = u15.ghostObject;
            u15.ghostObject = nil;
            ghostObject.Parent = workspace.Built;
            ghostObject.CFrame = u15.currentGoal;
            ghostObject:Destroy();
            u15.PartCreated:Fire(ghostObject);
            table.insert(u30, ghostObject);
        end;

        if u15.mode == "delete" and u15.targetObject then
            local v119 = false;

            for _, v in u15.lockedTargetObjects do
                u15.PartRemoved:Fire(v);
                v119 = true;
            end;

            if not v119 then
                u15.PartRemoved:Fire(u15.targetObject);
            end;

            u15.ResetSelection();
        end;

        if u15.mode == "move" or (u15.mode == "resize" or u15.mode == "select") then
            local targetObject = u15.targetObject;

            if TouchEnabled then
                local MouseLocation = UserInputService:GetMouseLocation();
                local v120 = workspace_CurrentCamera:ViewportPointToRay(MouseLocation.X, MouseLocation.Y);
                local _ = v120.Origin + v120.Direction * 500;
                RaycastParams_new_ret.FilterDescendantsInstances = u30;
                local v121 = workspace:Raycast(v120.Origin, v120.Direction * 500, RaycastParams_new_ret);

                if v121 and (v121.Instance and v121.Instance ~= u15.base) then
                    targetObject = v121.Instance;
                end;
            end;

            if targetObject and not u15.ghostObject then
                if v118 then
                    u15.ToggleSelection(targetObject);
                else
                    u15.ResetSelection();
                    u15.AddSelection(targetObject);
                end;
            elseif not (targetObject or TouchEnabled) then
                u15.ResetSelection();
            end;

            if u18 then
                u18();
            end;
        end;

        if u15.mode == "rotate" then
            if u15.targetObject then
                if v118 then
                    u15.ToggleSelection(u15.targetObject);
                else
                    u15.ResetSelection();
                    u15.AddSelection(u15.targetObject);
                end;
            elseif not TouchEnabled then
                u15.ResetSelection();
            end;
        end;

        local _ = u15.mode == "move";
    end;

    if p116.UserInputType == Enum.UserInputType.Keyboard and u27[p116.KeyCode] then
        local v122 = u27[p116.KeyCode];

        if u15.ghostObject then
            local v123 = u15.ghostObject:GetAttribute("Rotation") or CFrame.identity;
            u15.ghostObject:SetAttribute("Rotation", v123 * v122);
        end;
    end;
end);
local u124 = 0;
local u125 = 0;
local u126 = {};
local u127;

if TouchEnabled then
    u127 = require(LocalPlayer.PlayerScripts.PlayerModule.CameraModule.CameraInput);
else
    u127 = nil;
end;

Handles.MouseButton1Down:Connect(function(p128) -- Line: 1241
    -- upvalues: u127 (ref), u125 (ref), u124 (ref), u126 (copy), u15 (copy)
    if u127 then
        u127.changePanState(false);
    end;

    u125 = 0;
    u124 = 0;
    table.clear(u126);

    for _, v in u15.lockedTargetObjects do
        if typeof(v) == "Instance" then
            u126[v] = v.CFrame.Rotation;
        end;
    end;
end);
local u129 = nil;
Handles.MouseButton1Up:Connect(function(p130) -- Line: 1257
    -- upvalues: u127 (ref), u129 (ref), u15 (copy), u125 (ref), u124 (ref), u126 (copy)
    if u127 then
        u127.changePanState(true);
    end;

    if u129 then
        for _, v in pairs(u129[2]) do
            v.Parent = u15.groupSelectionHolder;
        end;

        u129[1]:Destroy();
        u129 = nil;
    end;

    u125 = 0;
    u124 = 0;
    table.clear(u126);

    for _, v in u15.lockedTargetObjects do
        if typeof(v) == "Instance" then
            u126[v] = v.CFrame.Rotation;
        end;
    end;

    if #u15.lockedTargetObjects > 0 then
        u15.PartChanged:Fire(u15.lockedTargetObjects, "CFrame", true);
    end;
end);
Handles.MouseDrag:Connect(function(p131: any, p132: number) -- Line: 1283
    -- upvalues: u15 (copy), u125 (ref), resizeFrom (copy), Part (copy), u126 (copy)
    if #u15.lockedTargetObjects > 0 then
        local v133;

        if u15.mode == "resize" then
            v133 = u15.sizeSnap;
        else
            v133 = u15.moveSnap;
        end;

        local math_round_ret = math.round((p132 - u125) / v133);
        local v134 = math_round_ret * v133;

        if math_round_ret ~= 0 then
            if u15.mode == "resize" then
                local lockedTargetObjects = u15.lockedTargetObjects;

                for _, v in lockedTargetObjects do
                    if typeof(v) == "Instance" then
                        resizeFrom(v, p131, v134);
                    end;
                end;

                u15.PartChanged:Fire(lockedTargetObjects, "Size");
            elseif u15.mode == "move" then
                local Vector3_fromNormalId_ret = Vector3.fromNormalId(p131);
                local v135 = Part.CFrame.Rotation * Vector3_fromNormalId_ret * v134;
                local lockedTargetObjects = u15.lockedTargetObjects;

                for _, v in lockedTargetObjects do
                    if typeof(v) == "Instance" then
                        v.CFrame = CFrame.new(v.CFrame.Position + v135) * u126[v];
                    end;
                end;

                u15.PartChanged:Fire(lockedTargetObjects, "CFrame");
            end;

            u125 = p132;
        end;
    end;
end);
local u136 = nil;
local u137 = {};
ArcHandles.MouseButton1Down:Connect(function() -- Line: 1341
    -- upvalues: u127 (ref), u136 (ref), Part (copy), u137 (copy), u15 (copy)
    if u127 then
        u127.changePanState(false);
    end;

    u136 = Part.CFrame;
    table.clear(u137);

    for _, v in u15.lockedTargetObjects do
        if typeof(v) == "Instance" then
            u137[v] = u136:Inverse() * v.CFrame;
        end;
    end;
end);
ArcHandles.MouseButton1Up:Connect(function() -- Line: 1355
    -- upvalues: u127 (ref), u15 (copy)
    if u127 then
        u127.changePanState(true);
    end;

    if #u15.lockedTargetObjects > 0 then
        u15.PartChanged:Fire(u15.lockedTargetObjects, "CFrame", true);
    end;
end);
ArcHandles.MouseDrag:Connect(function(p138, p139) -- Line: 1364
    -- upvalues: u15 (copy), u136 (ref), u137 (copy)
    if u15.mode == "rotate" and #u15.lockedTargetObjects > 0 then
        local angleSnap = u15.angleSnap;
        local v140 = math.round(p139 / angleSnap) * angleSnap;
        local v141 = u136 * CFrame.fromAxisAngle(Vector3.fromAxis(p138), v140);
        local lockedTargetObjects = u15.lockedTargetObjects;

        for _, v in lockedTargetObjects do
            if typeof(v) == "Instance" then
                local v142 = v141 * u137[v];

                if v.CFrame ~= v142 then
                    v.CFrame = v142;
                end;
            end;
        end;

        u15.PartChanged:Fire(lockedTargetObjects, "CFrame");
    end;
end);

return u15;