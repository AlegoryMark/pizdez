-- ModuleScript: ClientHooks
-- Path: ReplicatedStorage/Resources/Shinji/ClientHooks

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local script_Parent = script.Parent;
local FX = require(script_Parent:WaitForChild("FX"));
local Assets = script_Parent:WaitForChild("Assets");
local Map = workspace:WaitForChild("Map");
local OverlapParams_new_ret = OverlapParams.new();
OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
OverlapParams_new_ret.FilterDescendantsInstances = {};
local OverlapParams_new_ret2 = OverlapParams.new();
OverlapParams_new_ret2.FilterType = Enum.RaycastFilterType.Include;
OverlapParams_new_ret2.FilterDescendantsInstances = { Map };
local ScreenGui = Instance.new("ScreenGui");

local function EmptyFrame(p1, p2) -- Line: 20
    local Frame = Instance.new("Frame");
    Frame.Name = p1;
    Frame.Parent = p2;

    return Frame;
end;

local Frame = Instance.new("Frame");
Frame.Name = "Awakening";
Frame.Parent = ScreenGui;
local Frame2 = Instance.new("Frame");
Frame2.Name = "Container";
Frame2.Parent = ScreenGui;
local Frame3 = Instance.new("Frame");
Frame3.Name = "Buttons";
Frame3.Parent = Frame2;
local v3 = script_Parent:FindFirstChild("FriendAvatars") or Instance.new("Folder");
local u4 = 0;
local u5 = {};
local u6 = {
    States = u5
};

function u6.AddState(u7, p8) -- Line: 36
    -- upvalues: u4 (ref), u5 (copy), u6 (copy)
    u4 = u4 + 1;
    local u9 = u4;
    u5[u7] = u5[u7] or {};
    table.insert(u5[u7], u9);

    if type(p8) == "number" and p8 > 0 then
        task.delay(p8, function() -- Line: 42
            -- upvalues: u6 (ref), u7 (copy), u9 (copy)
            u6.RemoveState(u7, u9);
        end);
    end;

    return u9;
end;

function u6.RemoveState(p10, p11) -- Line: 46
    -- upvalues: u5 (copy)
    local v12 = u5[p10];

    if not v12 then
        return;
    end;

    local table_find_ret = table.find(v12, p11);

    if table_find_ret then
        table.remove(v12, table_find_ret);
    end;

    if #v12 == 0 then
        u5[p10] = nil;
    end;
end;

function u6.CheckState(p13) -- Line: 53
    -- upvalues: u5 (copy)
    local v14 = u5[p13];
    local v15;

    if v14 == nil then
        v15 = false;
    else
        v15 = #v14 > 0;
    end;

    return v15;
end;

local v16 = setmetatable({}, {
    __index = FX
});
local v20 = {
    Assets = Assets,
    Sounds = Assets:WaitForChild("Sounds"),
    Remotes = script_Parent:WaitForChild("Remotes"),
    Characters = workspace:WaitForChild("Live"),
    WorkspaceVFX = workspace:WaitForChild("Thrown"),
    WorkspaceMap = Map,
    WorkspaceBorders = Map:FindFirstChild("Walls") or Map,
    WorkspaceCutscenes = workspace:WaitForChild("Cutscenes"),
    PlayerGui = LocalPlayer:WaitForChild("PlayerGui"),
    FriendAvatars = v3,
    RockParams = FX.RockParams,
    TileOverlapParams = OverlapParams_new_ret,
    WallComboParams = OverlapParams_new_ret2,
    BarsUI = ScreenGui,
    AwakeningBarFrame = Frame,
    SkillsUI = ScreenGui,
    SkillButtonsFolder = Frame3,
    LocalSettings = setmetatable({
        CameraShakeMultiplier = 1,
        FastMode = false,
        PhotosensitiveMode = false,
        MuteAwakeningMusic = false,
        ConsoleSettings = {
            Sensitivity = 1
        }
    }, {
        __index = function(p17, p18) -- Line: 84, Name: __index
            -- upvalues: LocalPlayer (copy)
            if p18 == "VolumeMultiplier" then
                local Attribute = LocalPlayer:GetAttribute("S_SFXVolume");

                return type(Attribute) ~= "number" and 1 or Attribute;
            end;
        end
    }),
    GroundLooks = FX.GroundLooks,
    TargetSubject = Instance.new("ObjectValue"),
    HeadCameraThread = {
        Disconnect = function() -- Line: 92, Name: Disconnect
        end
    },

    ResetHeadCameraThread = function() -- Line: 93, Name: ResetHeadCameraThread
    end,

    ConsoleLockOnHandler = {
        Soften = function() -- Line: 95, Name: Soften
        end,

        EnableFunctionality = function() -- Line: 96, Name: EnableFunctionality
        end,

        DisableFunctionality = function() -- Line: 97, Name: DisableFunctionality
        end
    },
    VoxelShared = {
        IncludeVoxels = function() -- Line: 99, Name: IncludeVoxels
        end
    },
    Debris = FX.Debris,
    PartCache = FX.PartCache,
    UniqueIdGenerator = FX.UniqueIdGenerator,
    ParticleScheduler = FX.ParticleScheduler,

    RenderTimeOf = function() -- Line: 104, Name: RenderTimeOf
        return 0;
    end,

    ClientState = u6,
    SFXService = FX.SFXService,
    VFXService = v16,
    Vermillion = FX.Vermillion,
    MeshEmit = FX.MeshEmit,
    BeamEmit = FX.BeamEmit,
    BeamLightning = FX.BeamLightning,
    BezierChargeEffect = FX.BezierChargeEffect,
    BezierCurve = FX.BezierCurve,
    SpringModule = FX.SpringModule,
    EditableMeshShader = FX.EditableMeshShader,

    OnCharacter = function(p19) -- Line: 118, Name: OnCharacter
        -- upvalues: LocalPlayer (copy)
        LocalPlayer.CharacterAdded:Connect(p19);

        if LocalPlayer.Character then
            task.spawn(p19, LocalPlayer.Character);
        end;
    end
};
local u21 = nil;

function v20.ResetBar(u22, u23) -- Line: 126
    -- upvalues: u21 (ref), LocalPlayer (copy), Assets (copy), RunService (copy), TweenService (copy)
    if u21 then
        u21();
    end;

    local Character = LocalPlayer.Character;
    local Hotbar = LocalPlayer.PlayerGui:FindFirstChild("Hotbar");

    if Hotbar then
        Hotbar = Hotbar:FindFirstChild("Backpack");
    end;

    if Hotbar then
        Hotbar = Hotbar:FindFirstChild("Hotbar");
    end;

    if not (Character and Hotbar) then
        return;
    end;

    local u24 = Assets.Interface.SkillButtonPlaceholder.Bar:Clone();
    local Bar = u24.Bar;
    u24.Name = "ResetBar";
    u24.ZIndex = 4;
    Bar.ZIndex = 5;
    Bar.BackgroundColor3 = Color3.fromRGB(23, 222, 255);
    Bar.Size = UDim2.fromScale(0, 1);
    u24.Visible = true;

    local function Holds(p25) -- Line: 143
        -- upvalues: u22 (copy)
        return p25.Visible and p25.Base.ToolName.Text == u22;
    end;

    local function FindSlot() -- Line: 146
        -- upvalues: Hotbar (copy), u22 (copy)
        for _, child in Hotbar:GetChildren() do
            if child:IsA("GuiObject") and child:FindFirstChild("Base") then
                if child.Visible and child.Base.ToolName.Text == u22 then
                    return child;
                end;
            end;
        end;

        return nil;
    end;

    local os_clock_ret = os.clock();
    local u26 = nil;
    local u27 = nil;

    local function Stop() -- Line: 157
        -- upvalues: u21 (ref), Stop (copy), u27 (ref), u24 (copy)
        if u21 == Stop then
            u21 = nil;
        end;

        u27:Disconnect();
        u24:Destroy();
    end;

    u27 = RunService.Heartbeat:Connect(function() -- Line: 162
        -- upvalues: LocalPlayer (ref), Character (copy), Hotbar (copy), u21 (ref), Stop (copy), u27 (ref), u24 (copy), u26 (ref), u22 (copy), FindSlot (copy), os_clock_ret (copy), u23 (copy), Bar (copy), TweenService (ref)
        if LocalPlayer.Character ~= Character or not Hotbar:IsDescendantOf(LocalPlayer) then
            if u21 == Stop then
                u21 = nil;
            end;

            u27:Disconnect();
            u24:Destroy();

            return;
        end;

        if u26 then
            local v28 = u26;

            if not (v28.Visible and v28.Base.ToolName.Text == u22) then
                u26 = FindSlot();
                u24.Parent = u26 and u26.Base or nil;
            end;
        else
            u26 = FindSlot();
            u24.Parent = u26 and u26.Base or nil;
        end;

        local v29 = (os.clock() - os_clock_ret) / u23;
        local math_min_ret = math.min(v29, 1);
        Bar.Size = UDim2.fromScale(math_min_ret, 1);

        if math_min_ret == 1 then
            u27:Disconnect();
            local TweenInfo_new_ret = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
            TweenService:Create(u24, TweenInfo_new_ret, {
                BackgroundTransparency = 1
            }):Play();
            TweenService:Create(Bar, TweenInfo_new_ret, {
                BackgroundTransparency = 1
            }):Play();
            task.delay(0.25, Stop);
        end;
    end);
    u21 = Stop;
end;

return v20;