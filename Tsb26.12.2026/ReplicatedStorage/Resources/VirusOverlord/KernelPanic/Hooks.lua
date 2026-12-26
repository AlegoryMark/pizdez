-- ModuleScript: Hooks
-- Path: ReplicatedStorage/Resources/VirusOverlord/KernelPanic/Hooks

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local FX = require(ReplicatedStorage:WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("FX"));
local Assets = script.Parent:WaitForChild("Assets");
local Thrown = workspace:WaitForChild("Thrown");
local Vermillion = FX.Vermillion;
local u1 = {
    KernelPanicStartup = { 101791164320725, 6.5 },
    KernelPanicShoot = { 114791852719522, 6.5 },
    KernelPanicBladePullout = { 140029873401374, 4.5 },
    KernelPanicPullLoop = { 94453800729208, 10 },
    KernelPanicPullLoopL2 = { 110337278140032, 10 },
    KernelPanicCutscene = { 120480445205360, 6.5 },
    LaunchWindup = { 71403010763510, 3.25 }
};
local u2 = nil;
local u3 = {};

local function play(p4, p5) -- Line: 34
    -- upvalues: u1 (copy), SoundService (copy)
    local v6 = u1[p4];
    local shared_sfx_ret = shared.sfx({
        SoundId = "rbxassetid://" .. v6[1],
        Volume = v6[2] * (p5 and 1 or 0.5),
        Parent = p5 or SoundService
    });
    shared_sfx_ret.Name = p4;
    shared_sfx_ret:Play();

    return shared_sfx_ret;
end;

local v7 = setmetatable({}, {
    __index = FX
});

function v7.ScreenFlash(p8, p9, p10, p11) -- Line: 78
    -- upvalues: FX (copy)
    return FX.ScreenFlash(p8, math.max(p9 or 0, 0.5), p10, math.max(p11 or 0.35, 0.3), Enum.EasingStyle.Sine);
end;

function v7.EndCutscene() -- Line: 82
    -- upvalues: LocalPlayer (copy), FX (copy)
    if LocalPlayer.Character then
        FX.DestroyBind(LocalPlayer.Character, "CutsceneCameraBind", true);
    end;
end;

local u12 = 0;
local v13 = setmetatable({}, {
    __index = FX.Crater
});
v7.Crater = v13;

function v13.FlyingRocksPhysics() -- Line: 92
end;

function v13.Trail(p14) -- Line: 94
    -- upvalues: u12 (ref), u2 (ref), FX (copy), Thrown (copy), TweenService (copy)
    if u12 >= 24 or not (u2 and u2.getavailablepart) then
        return;
    end;

    local function pick(p15) -- Line: 98
        return p15.Min + math.random() * (p15.Max - p15.Min);
    end;

    local Origin = p14.Origin;
    local CFrame_new = CFrame.new;
    local XOffsetRange = p14.XOffsetRange;
    local v16 = XOffsetRange.Min + math.random() * (XOffsetRange.Max - XOffsetRange.Min);
    local ZOffsetRange = p14.ZOffsetRange;
    local v17 = Origin * CFrame_new(v16, 0, ZOffsetRange.Min + math.random() * (ZOffsetRange.Max - ZOffsetRange.Min));
    local v18 = workspace:Raycast(v17.Position + Vector3.new(0, 1, 0), Vector3.new(0, -9, 0), FX.RockParams);

    if not v18 or v18.Instance.Transparency >= 1 then
        return;
    end;

    u12 = u12 + 1;
    local v19 = 2 + math.random() * 2;
    local v20 = 2 + math.random() * 2;
    local v21 = 2 + math.random() * 2;
    local u22 = Vector3.new(v19, v20, v21) * p14.SizeMultiplier;
    local u23 = u2.getavailablepart() or Instance.new("Part");
    u23.Anchored = true;
    u23.CanCollide = false;
    u23.CanTouch = false;
    u23.CollisionGroup = "nocol";
    u23.Color = v18.Instance:GetAttribute("CraterColor") or v18.Instance.Color;
    u23.Material = v18.Material == Enum.Material.Neon and Enum.Material.Concrete or v18.Material;
    u23.Transparency = v18.Instance.Transparency;
    u23.Size = u22 * 0.1;
    u23.CFrame = CFrame.new(v18.Position) * CFrame.Angles(math.random() * 6.28, math.random() * 6.28, math.random() * 6.28);
    u23.Parent = Thrown;
    TweenService:Create(u23, TweenInfo.new(0.1), {
        Size = u22
    }):Play();
    local LingerTime = p14.LingerTime;
    task.delay(LingerTime.Min + math.random() * (LingerTime.Max - LingerTime.Min), function() -- Line: 120
        -- upvalues: TweenService (ref), u23 (copy), u22 (copy), u12 (ref), u2 (ref)
        TweenService:Create(u23, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = u22 * 0.05
        }):Play();
        task.wait(0.4);
        u12 = u12 - 1;

        if not u2.returnToCache then
            u23:Destroy();

            return;
        end;

        u23.CFrame = CFrame.new(100000000, 100000000, 100000000);
        u2.returnToCache(u23);
    end);
end;

local function ease(p24) -- Line: 133
    local v25 = math.clamp(p24, 0, 1) * 3.141592653589793 / 2;

    return math.sin(v25);
end;

function v7.CameraAim(u26, u27, u28) -- Line: 137
    -- upvalues: LocalPlayer (copy), FX (copy), RunService (copy)
    local Character = LocalPlayer.Character;
    local u29;

    if Character then
        u29 = Character:FindFirstChild("HumanoidRootPart");
    else
        u29 = Character;
    end;

    if u29 then
        FX.DestroyBind(Character, "_CameraAim", true);
        local Accessory = Instance.new("Accessory");
        Accessory.Name = "NoRotate";
        Accessory.Parent = Character;
        local os_clock_ret = os.clock();
        local u30 = 0;
        local Rotation = u29.CFrame.Rotation;
        local u31 = nil;
        local u36 = FX.CreateBind(Character, "_CameraAim", function() -- Line: 150
            -- upvalues: u31 (ref), u29 (copy), RunService (ref), u28 (copy), Character (copy), Accessory (copy)
            u31:Disconnect();
            local Rotation2 = u29.CFrame.Rotation;
            local v32 = Rotation2.LookVector * Vector3.new(1, 0, 1);
            local CFrame_lookAlong_ret = CFrame.lookAlong(Vector3.new(0, 0, 0), v32.Magnitude > 0.05 and v32.Unit or Vector3.new(0, 0, 1));
            local os_clock_ret2 = os.clock();
            local u33 = nil;
            u33 = RunService.PreSimulation:Connect(function() -- Line: 157
                -- upvalues: os_clock_ret2 (copy), u28 (ref), u29 (ref), Character (ref), CFrame_lookAlong_ret (copy), u33 (ref), Accessory (ref), Rotation2 (copy)
                local v34 = (os.clock() - os_clock_ret2) / u28.Time;

                if not u29.Parent or (u29.Anchored or (Character:FindFirstChild("Ragdoll") or (Character:FindFirstChild("RootAnchor") or v34 >= 1))) then
                    if u29.Parent and (v34 >= 1 and not u29.Anchored) then
                        u29.CFrame = CFrame_lookAlong_ret + u29.Position;
                        u29.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                    end;

                    u33:Disconnect();
                    Accessory:Destroy();

                    return;
                end;

                local v35 = math.clamp(v34, 0, 1) * 3.141592653589793 / 2;
                u29.CFrame = Rotation2:Lerp(CFrame_lookAlong_ret, (math.sin(v35))) + u29.Position;
            end);
        end);
        u31 = RunService.PreSimulation:Connect(function() -- Line: 171
            -- upvalues: u29 (copy), Character (copy), u36 (ref), Rotation (copy), os_clock_ret (copy), u27 (copy), u30 (ref), u26 (copy), LocalPlayer (ref)
            if not u29.Parent or Character:FindFirstChild("Ragdoll") then
                u36:Destroy();

                return;
            end;

            if u36:GetAttribute("Lock") then
                return;
            end;

            local Rotation2 = workspace.CurrentCamera.CFrame.Rotation;
            local v37 = (os.clock() - os_clock_ret) / u27.Time;
            local v38 = math.clamp(v37, 0, 1) * 3.141592653589793 / 2;
            u29.CFrame = Rotation:Lerp(Rotation2, (math.sin(v38))) + u29.Position;
            u29.AssemblyAngularVelocity = Vector3.new(0, 0, 0);

            if os.clock() - u30 >= 1 / u26 then
                u30 = os.clock();
                local VirusAim = LocalPlayer.PlayerGui:FindFirstChild("VirusAim");

                if VirusAim then
                    VirusAim:FireServer(Rotation2.LookVector);
                end;
            end;
        end);

        return u36;
    end;
end;

local v40 = {
    Time = Vermillion.Time,
    Meshes = Vermillion.Meshes,
    Beams = Vermillion.Beams,
    Lighting = {
        Tween = Vermillion.Lighting.Tween,
        Set = Vermillion.Lighting.Set,

        Flash = function(p39) -- Line: 200, Name: Flash
            -- upvalues: Vermillion (copy)
            p39.InDuration = math.max(p39.InDuration or 0, 0.08);
            p39.Contrast = math.min(p39.Contrast or 0, 0.5);
            p39.Brightness = math.min(p39.Brightness or 0, 0.3);

            return Vermillion.Lighting.Flash(p39);
        end
    }
};
local u41 = 0;

function v40.ScreenParticles(p42) -- Line: 211
    -- upvalues: u41 (ref), RunService (copy), FX (copy), u3 (copy)
    local u43 = p42:Clone();
    local u44 = u43:GetAttribute("Offset") or CFrame.new(0, 0, -1);
    u41 = u41 + 1;
    local u45 = "KernelPanicScreen" .. u41;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    local function follow() -- Line: 217
        -- upvalues: u43 (copy), RunService (ref), u45 (copy), workspace_CurrentCamera (copy), u44 (copy)
        if not u43.Parent then
            RunService:UnbindFromRenderStep(u45);

            return;
        end;

        local v46 = math.rad(workspace_CurrentCamera.FieldOfView) / 2;
        local v47 = 0.7002 / math.tan(v46);
        u43.WorldCFrame = workspace_CurrentCamera.CFrame * (CFrame.new(u44.X, u44.Y, u44.Z * v47) * u44.Rotation);
    end;

    u43.Parent = workspace.Terrain;
    follow();
    RunService:BindToRenderStep(u45, Enum.RenderPriority.Camera.Value + 4, follow);
    FX.EmitParticlesInInstance(u43);
    FX.Debris.AddItem(u43, u43:GetAttribute("Lifetime") or 2);
    u3.Screens[u43] = true;
end;

u3.Screens = setmetatable({}, {
    __mode = "k"
});

function u3.ClearScreens() -- Line: 235
    -- upvalues: u3 (copy)
    for i in u3.Screens do
        i:Destroy();
    end;

    table.clear(u3.Screens);
end;

local u48 = nil;
local u49 = nil;
local u50 = Vector3.new(0, 0, 0);

function u3.CutsceneCamera(p51) -- Line: 245
    -- upvalues: u49 (ref), u50 (ref), u48 (ref), LocalPlayer (copy)
    if not p51 or u49 then
        if not p51 and u49 then
            u49 = nil;
            LocalPlayer:SetAttribute("cameramode", u48);
        end;

        return;
    end;

    u49 = true;
    u50 = Vector3.new(0, 0, 0);
    u48 = LocalPlayer:GetAttribute("cameramode");
    LocalPlayer:SetAttribute("cameramode", true);
end;

function u3.Jig(p52) -- Line: 257
    -- upvalues: u50 (ref)
    local v53 = shared.shakes or { 0, 0, 0 };
    u50 = u50:Lerp(Vector3.new(v53[1] or 0, v53[2] or 0, v53[3] or 0), 1 - 0.89 ^ (p52 * 60));

    return CFrame.new(u50 * 0.3);
end;

function u3.SetCore(p54) -- Line: 263
    -- upvalues: u2 (ref), FX (copy)
    u2 = u2 or p54;
    FX.SetCore(p54);
end;

function u3.OnCharacter(p55) -- Line: 268
    -- upvalues: LocalPlayer (copy)
    LocalPlayer.CharacterAdded:Connect(p55);

    if LocalPlayer.Character then
        p55(LocalPlayer.Character);
    end;
end;

u3.FX = FX;
u3.Kit = Assets;
u3.WorkspaceVFX = Thrown;
u3.PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
u3.PartCache = FX.PartCache;
u3.Debris = FX.Debris;
u3.SFXService = {
    PlaySound = function(p56) -- Line: 48, Name: PlaySound
        -- upvalues: u1 (copy), SoundService (copy)
        local v57 = u1[p56];
        local shared_sfx_ret = shared.sfx({
            SoundId = "rbxassetid://" .. v57[1],
            Volume = v57[2] * 0.5,
            Parent = SoundService
        });
        shared_sfx_ret.Name = p56;
        shared_sfx_ret:Play();

        return shared_sfx_ret;
    end,

    PlaySoundInInstance = function(p58, p59) -- Line: 52, Name: PlaySoundInInstance
        -- upvalues: play (copy)
        return play(p59, p58);
    end
};
u3.VFXService = v7;
u3.Vermillion = v40;
u3.Virablades = {
    Get = function(p60) -- Line: 58, Name: Get
        if p60 then
            p60 = p60:FindFirstChild("#VIRABLADES");
        end;

        local v61;

        if p60 then
            v61 = p60:FindFirstChild("Right");
        else
            v61 = p60;
        end;

        if p60 then
            p60 = p60:FindFirstChild("Left");
        end;

        return v61 and (p60 and (v61:FindFirstChild("Blade1") and (v61:FindFirstChild("Blade2") and (p60:FindFirstChild("Blade1") and p60:FindFirstChild("Blade2"))))) and { v61, p60 } or {};
    end,

    Show = function(p62) -- Line: 67, Name: Show
        for _, v in { "Blade1", "Blade2" } do
            local v63 = p62:FindFirstChild(v);

            if v63 then
                v63.Transparency = v63:GetAttribute("OG") or 0;
            end;
        end;
    end
};

function u3.FieldOfView() -- Line: 30
    -- upvalues: LocalPlayer (copy)
    return LocalPlayer:GetAttribute("S_FOV") or 70;
end;

u3.LocalSettings = {
    PhotosensitiveMode = false
};
u3.ActiveLaunchSims = {};

return u3;