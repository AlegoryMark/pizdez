-- ModuleScript: Orb
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Orb

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local QuickWeld = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local _ = libraryNew.EditableMeshShader;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local RunService = game:GetService("RunService");
local _ = game.Workspace.Camera;
local ZLib = require(game.ReplicatedStorage.Resources.CosmicUtils.ZLib);
local LightningModule = require(game.ReplicatedStorage.Resources.LightningModule);
local u3 = {
    ChargeTrails = 5,
    ChargeDuration = 0.25,
    ProjectileSpeed = 400,
    SphereRadius = 41.5,
    TrailsPerSecond = 3,
    SphereTrailExpandDuration = 1.5,
    SphereTrailLifetime = 3,
    SphereDuration = 2,
    SphereShrinkDuration = 1.5,
    MeshesPerSecond = 5.5,
    Rocks = 20,
    ChargeTrailsSpawnRadius = NumberRange.new(50, 80)
};
local u19 = {
    lerp = function(p4, p5, p6, p7) -- Line: 66, Name: lerp
        return p5 + (p6 - p5) * p7;
    end,

    QuadraticEaseOut = function(p8, p9) -- Line: 67, Name: QuadraticEaseOut
        return 1 - (1 - p9) * (1 - p9);
    end,

    DisableAllParticles = function(p10, p11) -- Line: 69, Name: DisableAllParticles
        if not p11 then
            return;
        end;

        for _, descendant in ipairs(p11:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = false;
            end;
        end;
    end,

    DisableAllTrails = function(p12, p13) -- Line: 76, Name: DisableAllTrails
        if not p13 then
            return;
        end;

        for _, descendant in ipairs(p13:GetDescendants()) do
            if descendant:IsA("Trail") then
                descendant.Enabled = false;
            end;
        end;
    end,

    ApplyScale = function(p14, p15, p16) -- Line: 83, Name: ApplyScale
        if not p15 or p16 == 1 then
            return;
        end;

        if p15:IsA("BasePart") then
            p15.Size = p15.Size * p16;
        end;

        for _, descendant in ipairs(p15:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.Size = descendant.Size * p16;
            elseif descendant:IsA("SpecialMesh") then
                descendant.Scale = descendant.Scale * p16;
            elseif descendant:IsA("Attachment") then
                descendant.Position = descendant.Position * p16;
            elseif descendant:IsA("ParticleEmitter") then
                local v17 = descendant;
                local v18 = {};

                for _, v in ipairs(descendant.Size.Keypoints) do
                    table.insert(v18, NumberSequenceKeypoint.new(v.Time, v.Value * p16, v.Envelope * p16));
                end;

                v17.Size = NumberSequence.new(v18);
                local Speed = v17.Speed;
                v17.Speed = NumberRange.new(Speed.Min * p16, Speed.Max * p16);
            end;
        end;
    end
};
local u20 = 0;

function u19.RenderStepLoopFor(p21, u22, u23, p24, u25) -- Line: 108
    -- upvalues: u20 (ref), RunService (copy)
    u20 = u20 + 1;
    local u26 = "OrbRSL_" .. u20;
    local u27 = 0;
    RunService:BindToRenderStep(u26, p24 or Enum.RenderPriority.Last.Value, function(p28) -- Line: 112
        -- upvalues: u27 (ref), u22 (copy), u23 (copy), RunService (ref), u26 (copy), u25 (copy)
        u27 = u27 + p28;
        local math_min_ret = math.min(u27 / u22, 1);
        u23(u27, p28, math_min_ret);

        if math_min_ret >= 1 then
            RunService:UnbindFromRenderStep(u26);

            if u25 then
                u25();
            end;
        end;
    end);
end;

function u19.HeartbeatLoopFor(p29, u30, u31, u32) -- Line: 123
    -- upvalues: RunService (copy)
    local u33 = 0;
    local u34 = nil;
    u34 = RunService.Heartbeat:Connect(function(p35) -- Line: 126
        -- upvalues: u33 (ref), u30 (copy), u31 (copy), u34 (ref), u32 (copy)
        u33 = u33 + p35;
        local math_min_ret = math.min(u33 / u30, 1);
        u31(u33, p35, math_min_ret);

        if math_min_ret >= 1 then
            u34:Disconnect();

            if u32 then
                u32();
            end;
        end;
    end);
end;

local VFXDebris = workspace:FindFirstChild("VFXDebris");

if not VFXDebris then
    VFXDebris = Instance.new("Folder");
    VFXDebris.Name = "VFXDebris";
    VFXDebris.Parent = workspace.Thrown;
end;

local Random_new_ret2 = Random.new(os.clock());
local u36 = {};
u36.__index = u36;

function u36.new(p37, p38) -- Line: 149
    -- upvalues: Random_new_ret2 (copy), u36 (copy), VFXDebris (ref)
    local v39 = {
        Radius = 0,
        _t = 0,
        RotationSpeed = Random_new_ret2:NextNumber(p38.RotationSpeed.Min, p38.RotationSpeed.Max),
        Seed = Random_new_ret2:NextNumber(1, 1000000),
        NoiseSeed = Random_new_ret2:NextUnitVector() * Random_new_ret2:NextNumber(1, 1000000),
        InitialCFrame = p38.CFrame,
        CFrame = p38.CFrame,
        NoiseResolution = Random_new_ret2:NextNumber(p38.NoiseResolution.Min, p38.NoiseResolution.Max)
    };
    local v40 = setmetatable(v39, u36);
    local v41 = p37:Clone();
    v41.CFrame = p38.CFrame;
    v41.Parent = VFXDebris;
    v40.Instance = v41;

    return v40;
end;

function u36.Destroy(p42) -- Line: 169
    if p42.Instance then
        p42.Instance:Destroy();
    end;

    setmetatable(p42, nil);
end;

local u43 = {};
u43.__index = u43;

function u43.new(p44, p45, p46) -- Line: 177
    -- upvalues: u43 (copy)
    local v47 = setmetatable({}, u43);
    v47.OriginCFrame = p44;
    v47.SpinAngle = 0;
    v47.CFrame = p44;
    v47.Trove = p45;
    v47.Scale = p46 or 1;
    v47.NoiseResolution = NumberRange.new(10, 20);
    v47.RotationSpeed = NumberRange.new(25, 35);
    v47.SphereRotSpeed = 0;
    v47.SphereRotSpeedFinal = 750;
    v47._running = false;
    v47._shrinking = false;
    v47._cancelled = false;
    v47._trails = {};

    return v47;
end;

function u43._createTrail(u48, p49) -- Line: 198
    -- upvalues: u36 (copy), u19 (copy), u3 (copy), TweenService (copy)
    if u48._cancelled then
        return;
    end;

    local u50 = u36.new(p49, u48);
    u19:ApplyScale(u50.Instance, u48.Scale);
    u48.Trove:Add(u50);
    local _ = #u48._trails + 1;
    table.insert(u48._trails, u50);

    local function lerpRadius(p51, p52, p53) -- Line: 207
        -- upvalues: u48 (copy), u50 (copy), u19 (ref), u3 (ref)
        if not u48._shrinking then
            u50.Radius = u19:lerp(0, u3.SphereRadius * u48.Scale, p53 ^ 0.3333333333333333);
        end;

        local NoiseResolution = u50.NoiseResolution;
        u50.RotationSpeed = u19:lerp(NoiseResolution * 2, NoiseResolution / 1.5, p53 ^ 3);
        local TrailGlow = u50.Instance:FindFirstChild("TrailGlow");

        if TrailGlow then
            TrailGlow = TrailGlow:FindFirstChild("Trail");
        end;

        if TrailGlow then
            TrailGlow.Color = ColorSequence.new(u50.Instance.Color);
        end;
    end;

    local v54 = TweenService:Create(u50.Instance, TweenInfo.new(u3.SphereTrailLifetime), {
        Color = u50.Instance.Color
    });
    u50.Instance.Color = Color3.fromRGB(255, 125, 60);
    v54:Play();
    u19:RenderStepLoopFor(u3.SphereTrailExpandDuration, lerpRadius, Enum.RenderPriority.Last.Value, function() -- Line: 226
    end);
    task.delay(u3.SphereTrailLifetime, function() -- Line: 228
        -- upvalues: u50 (copy), u19 (ref), u48 (copy)
        u19:HeartbeatLoopFor(0.5, function(p55, p56, p57) -- Line: 229, Name: trailSpeed
            -- upvalues: u50 (ref), u19 (ref)
            u50.RotationSpeed = u19:lerp(u50.RotationSpeed, 0, u19:QuadraticEaseOut(p57));
        end, function() -- Line: 233
            -- upvalues: u19 (ref), u50 (ref), u48 (ref)
            u19:DisableAllTrails(u50.Instance);

            for i = #u48._trails, 1, -1 do
                if u48._trails[i] == u50 then
                    table.remove(u48._trails, i);

                    return;
                end;

                local _ = i;
            end;
        end);
    end);
end;

function u43.Run(u58, u59) -- Line: 245
    -- upvalues: u3 (copy), RunService (copy), u19 (copy)
    u58._running = true;
    u58.Trove:Add(task.spawn(function() -- Line: 248
        -- upvalues: u58 (copy), u59 (copy), u3 (ref)
        while u58._running do
            u58:_createTrail(u59);
            task.wait(1 / u3.TrailsPerSecond);
        end;
    end));
    local v62 = RunService.RenderStepped:Connect(function(p60) -- Line: 256
        -- upvalues: u58 (copy)
        if u58._cancelled then
            return;
        end;

        local v61 = u58;
        v61.SpinAngle = v61.SpinAngle + 0.017453292519943295 * p60 * u58.SphereRotSpeed;
        u58.CFrame = u58.OriginCFrame * CFrame.Angles(0, u58.SpinAngle, 0);
    end);
    u58.Trove:Add(v62);
    u19:RenderStepLoopFor(u3.SphereDuration, function(p63, p64, p65) -- Line: 263
        -- upvalues: u58 (copy), u19 (ref)
        u58.SphereRotSpeed = u19:lerp(0, u58.SphereRotSpeedFinal, p65 ^ 3);
    end, Enum.RenderPriority.Last.Value, function() -- Line: 265
    end);
    u58:Render();
end;

function u43.Shrink(u66) -- Line: 270
    -- upvalues: u19 (copy), u3 (copy)
    u66._shrinking = true;
    task.spawn(function() -- Line: 272
        -- upvalues: u66 (copy), u19 (ref), u3 (ref)
        local v67 = {};

        for _, v in ipairs(u66._trails) do
            table.insert(v67, v);
        end;

        for _, v in ipairs(v67) do
            local Radius = v.Radius;
            u19:HeartbeatLoopFor(u3.SphereShrinkDuration / 3, function(p68, p69, p70) -- Line: 280
                -- upvalues: v (copy), u19 (ref), Radius (copy)
                v.Radius = u19:lerp(Radius, 0, p70 ^ 2);
            end, function() -- Line: 282
                -- upvalues: v (copy), u19 (ref), u66 (ref)
                v.RotationSpeed = 0;
                u19:DisableAllTrails(v.Instance);

                if u66._trails then
                    for i = #u66._trails, 1, -1 do
                        if u66._trails[i] == v then
                            table.remove(u66._trails, i);
                            break;
                        end;

                        local _ = i;
                    end;
                end;

                task.delay(0.5, function() -- Line: 293
                    -- upvalues: v (ref)
                    if v.Instance then
                        v.Instance:Destroy();
                    end;
                end);
            end);
            task.wait(0.075);
        end;
    end);
end;

function u43.Render(u71) -- Line: 302
    -- upvalues: RunService (copy)
    local v75 = RunService.RenderStepped:Connect(function(p72) -- Line: 304
        -- upvalues: u71 (copy)
        if u71._cancelled then
            return;
        end;

        for _, v in ipairs(u71._trails) do
            local CFrame2 = u71.CFrame;
            local CFrame_Angles = CFrame.Angles;
            local math_noise_ret = math.noise((v.Seed + v._t) / v.NoiseResolution, v.NoiseSeed.Y / v.NoiseResolution, v.NoiseSeed.Z / v.NoiseResolution);
            local v73 = math.clamp(math_noise_ret, -1, 1) * 3.141592653589793;
            local math_noise_ret2 = math.noise(v.NoiseSeed.X / v.NoiseResolution, (v.Seed + v._t) / v.NoiseResolution, v.NoiseSeed.Z / v.NoiseResolution);
            local v74 = math.clamp(math_noise_ret2, -1, 1) * 3.141592653589793;
            local math_noise_ret3 = math.noise(v.NoiseSeed.X / v.NoiseResolution, v.NoiseSeed.Y / v.NoiseResolution, (v.Seed + v._t) / v.NoiseResolution);
            v.CFrame = CFrame2 * CFrame_Angles(v73, v74, math.clamp(math_noise_ret3, -1, 1) * 3.141592653589793);

            if v.Instance and v.Instance.Parent then
                v.Instance.CFrame = v.CFrame * CFrame.new(0, v.Radius, 0);
            end;

            v._t = v._t + p72 * v.RotationSpeed;
        end;
    end);
    u71.Trove:Add(v75);
    u71._renderConnection = v75;
end;

function u43.UpdateOrigin(p76, p77) -- Line: 334
    p76.OriginCFrame = p77;
end;

function u43.Cancel(p78) -- Line: 341
    -- upvalues: u19 (copy)
    if p78._cancelled then
        return;
    end;

    p78._cancelled = true;
    p78._running = false;

    if p78._trails then
        for _, v in ipairs(p78._trails) do
            if v.Instance then
                u19:DisableAllTrails(v.Instance);
                local Instance2 = v.Instance;
                task.delay(0.3, function() -- Line: 350
                    -- upvalues: Instance2 (copy)
                    if Instance2 then
                        pcall(function() -- Line: 351
                            -- upvalues: Instance2 (ref)
                            Instance2:Destroy();
                        end);
                    end;
                end);
            end;
        end;

        table.clear(p78._trails);
    end;
end;

function u43.Stop(p79) -- Line: 359
    p79._running = false;
end;

function u43.Destroy(p80) -- Line: 360
    p80._running = false;
    p80._trails = nil;
    setmetatable(p80, nil);
end;

local function MakeTrove(u81) -- Line: 369
    return {
        Add = function(p82, u83) -- Line: 371, Name: Add
            -- upvalues: u81 (copy)
            if type(u83) == "thread" then
                u81:give(function() -- Line: 373
                    -- upvalues: u83 (copy)
                    pcall(task.cancel, u83);
                end);

                return u83;
            end;

            u81:give(u83);

            return u83;
        end,

        Clean = function(p84) -- Line: 379, Name: Clean
            -- upvalues: u81 (copy)
            u81:doCleaning();
        end
    };
end;

function v1.FirstEvent(p85) -- Line: 385
    -- upvalues: u2 (copy), Maid (copy), MakeTrove (copy), EFP (copy), u19 (copy), TweenService (copy), u3 (copy), u43 (copy), RunService (copy), script_vfx (copy), Able (copy), Random_new_ret (copy), QuickFX (copy), ZLib (copy), LightningModule (copy), LifeScale (copy), PlayAttachment (copy), QuickWeld (copy)
    local Data = p85.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Bind = Data.Bind;
    local u86 = setmetatable({}, u2);
    u86._maid = Maid.new();
    u86.Trove = MakeTrove(u86._maid);
    local u87 = false;

    local function Clean() -- Line: 400
        -- upvalues: u87 (ref), u86 (copy)
        if not u87 then
            u87 = true;
            u86._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 407
        -- upvalues: u87 (ref), u86 (copy)
        if not u87 then
            u87 = true;
            u86._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 413, Name: FirstEvent
        -- upvalues: u86 (copy), EFP (ref), HumanoidRootPart (copy), Bind (copy), u19 (ref), TweenService (ref), u3 (ref), u43 (ref), RunService (ref), script_vfx (ref), Able (ref), Char (copy), Random_new_ret (ref), QuickFX (ref), ZLib (ref), LightningModule (ref), LifeScale (ref), PlayAttachment (ref), QuickWeld (ref)
        local u88 = u86._maid:give(Instance.new("Part"));
        u88.Size = Vector3.new(0.3, 0.3, 0.3);
        u88.Parent = EFP;
        u88.Anchored = true;
        u88.CanCollide = false;
        u88.Transparency = 1;
        u88.Parent = EFP;
        game.Debris:AddItem(u88, 6);
        local u89 = nil;
        local u90 = nil;
        local u91 = nil;
        task.spawn(function() -- Line: 433, Name: Energy
            -- upvalues: EFP (ref), HumanoidRootPart (ref), Bind (ref), u19 (ref), u86 (ref), TweenService (ref), u3 (ref), u43 (ref), RunService (ref), u90 (ref), script_vfx (ref), Able (ref), u89 (ref), u91 (ref)
            local function Orbs() -- Line: 435
                -- upvalues: EFP (ref), HumanoidRootPart (ref), Bind (ref), u19 (ref), u86 (ref), TweenService (ref), u3 (ref), u43 (ref), RunService (ref)
                task.spawn(function() -- Line: 436
                    -- upvalues: EFP (ref), HumanoidRootPart (ref), Bind (ref), u19 (ref), u86 (ref), TweenService (ref), u3 (ref), u43 (ref), RunService (ref)
                    local script_Assets = script.Assets;
                    local v92 = EFP;
                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                    RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
                    local v93 = game.Workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                    if not v93 then
                        return;
                    end;

                    if not (Bind and Bind.Parent) then
                        return;
                    end;

                    local v94 = CFrame.new(v93.Position, v93.Position + v93.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0);
                    local u95 = script_Assets.HitParticles:Clone();
                    u19:ApplyScale(u95, 0.3);
                    u86.Trove:Add(u95);
                    u95.Parent = v92;
                    u95.CFrame = v94 * CFrame.new(0, 0.045, 0);

                    if not (Bind and Bind.Parent) then
                        return;
                    end;

                    local u96 = script_Assets.SphereParticles:Clone();
                    u19:ApplyScale(u96, 0.3);
                    u86.Trove:Add(u96);
                    u96.Parent = v92;
                    u96.CFrame = v94 * CFrame.new(0, 0.045, 0);

                    if not (Bind and Bind.Parent) then
                        return;
                    end;

                    local u97 = script_Assets.SphereMesh2:Clone();
                    u19:ApplyScale(u97, 0.3);
                    u86.Trove:Add(u97);
                    u97.Parent = v92;
                    u97.CFrame = v94;
                    u97.Transparency = 1;
                    TweenService:Create(u97, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Transparency = 0
                    }):Play();
                    TweenService:Create(u97, TweenInfo.new(u3.SphereDuration + 0.5), {
                        Transparency = 1,
                        CFrame = u97.CFrame * CFrame.Angles(0, 3.12413936106985, 0)
                    }):Play();

                    if not (Bind and Bind.Parent) then
                        return;
                    end;

                    local u98 = u43.new(v94, u86.Trove, 0.3);
                    u86.Trove:Add(u98);
                    u98:Run(script_Assets.SphereTrail);
                    u86._maid:giveTask(Bind.Destroying:Once(function() -- Line: 495
                        -- upvalues: u98 (copy), u19 (ref), u95 (copy), u96 (copy), u97 (copy), TweenService (ref)
                        u98:Cancel();
                        u19:DisableAllParticles(u95);
                        u19:DisableAllParticles(u96);

                        if u97 and u97.Parent then
                            pcall(function() -- Line: 500
                                -- upvalues: TweenService (ref), u97 (ref)
                                TweenService:Create(u97, TweenInfo.new(0.3), {
                                    Transparency = 1
                                }):Play();
                            end);
                        end;
                    end));
                    u86.Trove:Add(RunService.RenderStepped:Connect(function() -- Line: 509
                        -- upvalues: Bind (ref), HumanoidRootPart (ref), RaycastParams_new_ret (copy), u98 (copy)
                        if not (Bind and Bind.Parent) then
                            return;
                        end;

                        if not (HumanoidRootPart and HumanoidRootPart.Parent) then
                            return;
                        end;

                        local v99 = game.Workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                        if v99 then
                            u98:UpdateOrigin(CFrame.new(v99.Position, v99.Position + v99.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0));
                        end;
                    end));
                    local u100 = u3.SphereDuration * 3 / 4 + u3.SphereShrinkDuration - 0.35;
                    u86.Trove:Add(task.spawn(function() -- Line: 520
                        -- upvalues: u3 (ref), u100 (ref), Bind (ref)
                        task.wait(u3.SphereDuration / 4);

                        while u100 >= 0 and (Bind and Bind.Parent) do
                            u100 = u100 - task.wait(1 / u3.MeshesPerSecond);
                        end;
                    end));
                    u19:DisableAllParticles(u96);
                    task.delay(0.35, function() -- Line: 529
                        -- upvalues: Bind (ref), u19 (ref), u96 (copy)
                        task.wait(2);

                        if Bind and Bind.Parent then
                            u19:DisableAllParticles(u96);
                        end;
                    end);
                    task.wait(1.8);

                    if not (Bind and Bind.Parent) then
                        return;
                    end;

                    u98:Stop();
                    u98:Shrink();

                    if not (Bind and Bind.Parent) then
                        return;
                    end;

                    local v101 = script_Assets.ShrinkParticles:Clone();
                    u19:ApplyScale(v101, 0.3);
                    u86.Trove:Add(v101);
                    v101.Parent = v92;
                    v101.CFrame = u96.CFrame;
                    u19:DisableAllParticles(v101);
                end);
            end;

            task.spawn(function() -- Line: 436
                -- upvalues: EFP (ref), HumanoidRootPart (ref), Bind (ref), u19 (ref), u86 (ref), TweenService (ref), u3 (ref), u43 (ref), RunService (ref)
                local script_Assets = script.Assets;
                local v102 = EFP;
                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
                local v103 = game.Workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                if not v103 then
                    return;
                end;

                if not (Bind and Bind.Parent) then
                    return;
                end;

                local v104 = CFrame.new(v103.Position, v103.Position + v103.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0);
                local u105 = script_Assets.HitParticles:Clone();
                u19:ApplyScale(u105, 0.3);
                u86.Trove:Add(u105);
                u105.Parent = v102;
                u105.CFrame = v104 * CFrame.new(0, 0.045, 0);

                if not (Bind and Bind.Parent) then
                    return;
                end;

                local u106 = script_Assets.SphereParticles:Clone();
                u19:ApplyScale(u106, 0.3);
                u86.Trove:Add(u106);
                u106.Parent = v102;
                u106.CFrame = v104 * CFrame.new(0, 0.045, 0);

                if not (Bind and Bind.Parent) then
                    return;
                end;

                local u107 = script_Assets.SphereMesh2:Clone();
                u19:ApplyScale(u107, 0.3);
                u86.Trove:Add(u107);
                u107.Parent = v102;
                u107.CFrame = v104;
                u107.Transparency = 1;
                TweenService:Create(u107, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Transparency = 0
                }):Play();
                TweenService:Create(u107, TweenInfo.new(u3.SphereDuration + 0.5), {
                    Transparency = 1,
                    CFrame = u107.CFrame * CFrame.Angles(0, 3.12413936106985, 0)
                }):Play();

                if not (Bind and Bind.Parent) then
                    return;
                end;

                local u108 = u43.new(v104, u86.Trove, 0.3);
                u86.Trove:Add(u108);
                u108:Run(script_Assets.SphereTrail);
                u86._maid:giveTask(Bind.Destroying:Once(function() -- Line: 495
                    -- upvalues: u108 (copy), u19 (ref), u105 (copy), u106 (copy), u107 (copy), TweenService (ref)
                    u108:Cancel();
                    u19:DisableAllParticles(u105);
                    u19:DisableAllParticles(u106);

                    if u107 and u107.Parent then
                        pcall(function() -- Line: 500
                            -- upvalues: TweenService (ref), u107 (ref)
                            TweenService:Create(u107, TweenInfo.new(0.3), {
                                Transparency = 1
                            }):Play();
                        end);
                    end;
                end));
                u86.Trove:Add(RunService.RenderStepped:Connect(function() -- Line: 509
                    -- upvalues: Bind (ref), HumanoidRootPart (ref), RaycastParams_new_ret (copy), u108 (copy)
                    if not (Bind and Bind.Parent) then
                        return;
                    end;

                    if not (HumanoidRootPart and HumanoidRootPart.Parent) then
                        return;
                    end;

                    local v109 = game.Workspace:Raycast(HumanoidRootPart.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                    if v109 then
                        u108:UpdateOrigin(CFrame.new(v109.Position, v109.Position + v109.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0));
                    end;
                end));
                local u110 = u3.SphereDuration * 3 / 4 + u3.SphereShrinkDuration - 0.35;
                u86.Trove:Add(task.spawn(function() -- Line: 520
                    -- upvalues: u3 (ref), u110 (ref), Bind (ref)
                    task.wait(u3.SphereDuration / 4);

                    while u110 >= 0 and (Bind and Bind.Parent) do
                        u110 = u110 - task.wait(1 / u3.MeshesPerSecond);
                    end;
                end));
                u19:DisableAllParticles(u106);
                task.delay(0.35, function() -- Line: 529
                    -- upvalues: Bind (ref), u19 (ref), u106 (copy)
                    task.wait(2);

                    if Bind and Bind.Parent then
                        u19:DisableAllParticles(u106);
                    end;
                end);
                task.wait(1.8);

                if not (Bind and Bind.Parent) then
                    return;
                end;

                u108:Stop();
                u108:Shrink();

                if not (Bind and Bind.Parent) then
                    return;
                end;

                local v111 = script_Assets.ShrinkParticles:Clone();
                u19:ApplyScale(v111, 0.3);
                u86.Trove:Add(v111);
                v111.Parent = v102;
                v111.CFrame = u106.CFrame;
                u19:DisableAllParticles(v111);
            end);
            u90 = u86._maid:give(script_vfx.EnergyBall:Clone());
            u90.Parent = EFP;
            u86._maid:giveTask(Bind.Destroying:Connect(function() -- Line: 559
                -- upvalues: Able (ref), u90 (ref), u89 (ref), u91 (ref)
                Able({
                    On = false,
                    FX = u90
                });

                if u89 then
                    u89:Destroy();
                end;

                if u91 then
                    Able({
                        On = false,
                        FX = u91
                    });
                end;
            end));
            task.delay(3, function() -- Line: 570
                -- upvalues: Able (ref), u90 (ref), Bind (ref), TweenService (ref)
                Able({
                    On = false,
                    FX = u90
                });

                if not (Bind and Bind.Parent) then
                    return;
                end;

                for _, descendant in pairs(u90:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        TweenService:Create(descendant, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                            TimeScale = 0.1
                        }):Play();
                    end;
                end;
            end);
            task.wait(0.15);

            if not (Bind and Bind.Parent) then
                return;
            end;

            local u112 = u86._maid:give(script_vfx["3"]:Clone());
            local u113 = u86._maid:give(Instance.new("NumberValue"));
            u113.Name = "Vibration";
            u113.Parent = u112;
            u89 = u112;

            for _, descendant in pairs(u112:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") and descendant.Parent.Name ~= "ohyeah" then
                    descendant.Rate = descendant.Rate * 5;
                    local Lifetime = descendant.Lifetime;
                    descendant.Lifetime = NumberRange.new(Lifetime.Min / 5, Lifetime.Max / 5);
                end;
            end;

            local u114 = u86._maid:give(Instance.new("NumberValue"));
            u112:ScaleTo(0.001);
            u114.Value = u112:GetScale();
            task.delay(0.6, function() -- Line: 602
                -- upvalues: Bind (ref), TweenService (ref), u114 (copy), u113 (copy)
                if not (Bind and Bind.Parent) then
                    return;
                end;

                TweenService:Create(u114, TweenInfo.new(2.25, Enum.EasingStyle.Sine), {
                    Value = 1.7
                }):Play();
                TweenService:Create(u113, TweenInfo.new(3.75, Enum.EasingStyle.Sine), {
                    Value = 0.5
                }):Play();
            end);
            u86._maid:giveTask(u114.Changed:Connect(function() -- Line: 611
                -- upvalues: u112 (copy), u114 (copy), u90 (ref)
                u112:ScaleTo(u114.Value);
                u90:ScaleTo(u114.Value * 3);
            end));
            u112.Parent = EFP;
            task.delay(4.3, function() -- Line: 619
                -- upvalues: u89 (ref), u90 (ref)
                u89:Destroy();
                u90:Destroy();
            end);
        end);
        local u115 = nil;
        local u116 = nil;
        local u117 = 0;
        task.spawn(function() -- Line: 638
            -- upvalues: Bind (ref), u117 (ref), u115 (ref), Char (ref), u116 (ref), u88 (copy), HumanoidRootPart (ref), u89 (ref), Random_new_ret (ref), u90 (ref)
            local v118 = tick();

            while tick() - v118 < 6 and Bind.Parent do
                u117 = u117 + 1;
                u115 = Char["Left Arm"].CFrame * CFrame.new(0, -0.5, 0);
                u116 = Char["Right Arm"].CFrame * CFrame.new(0, -0.5, 0);
                local Magnitude = (u116.Position - u115.Position).Magnitude;

                if tick() - v118 > 3 then
                    u88.CFrame = CFrame.new(u115.Position, u116.Position) * CFrame.new(0, 0, Magnitude * 0.5);
                else
                    u88.CFrame = CFrame.new(u115.Position, u116.Position) * CFrame.new(0, 0, -Magnitude * 0.5);
                end;

                local _, v119, _ = HumanoidRootPart.CFrame:ToOrientation();

                if u89 then
                    local v120;

                    if u89:FindFirstChild("Vibration") then
                        v120 = u89.Vibration.Value;
                    else
                        v120 = nil;
                    end;

                    local v121;

                    if v120 then
                        v121 = CFrame.new(u88.Position) * CFrame.new(Random_new_ret:NextNumber(-v120, v120), Random_new_ret:NextNumber(-v120, v120), Random_new_ret:NextNumber(-v120, v120)) * CFrame.Angles(0, v119, 0) * CFrame.new(0, 0, -0.5) * CFrame.Angles(0, math.rad(u117 * 3), 0);
                    else
                        v121 = nil;
                    end;

                    if tick() - v118 > 3 then
                        v121 = u88.CFrame * CFrame.new(-1, 0, -3.5) * CFrame.Angles(0, math.rad(u117 * 3), 0);
                    end;

                    u89:PivotTo(u89:GetPivot():Lerp(v121, 1));

                    if u90 then
                        u90:PivotTo(u89:GetPivot());
                    end;
                end;

                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        task.delay(0.25, function() -- Line: 680
            -- upvalues: u91 (ref), QuickFX (ref), script_vfx (ref), u86 (ref), HumanoidRootPart (ref), Char (ref), Able (ref)
            u91 = QuickFX({
                FX = script_vfx.Enabled,
                Maid = u86._maid,
                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
            });
            u91:ScaleTo(0.7);
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
            RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
            local v122 = game.Workspace:Raycast(Char:GetPivot().Position, Vector3.new(0, -20, 0), RaycastParams_new_ret);

            if v122 then
                for _, descendant in pairs(u91:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and descendant.Name == "Smoke" then
                        descendant.Color = ColorSequence.new(v122.Instance.Color);
                    end;
                end;
            end;

            task.delay(1.5, function() -- Line: 696
                -- upvalues: Able (ref), u91 (ref)
                Able({
                    On = false,
                    FX = u91
                });
            end);
        end);

        local function Other() -- Line: 703
            -- upvalues: u86 (ref), EFP (ref), Bind (ref), HumanoidRootPart (ref), u88 (copy), ZLib (ref), script_vfx (ref), TweenService (ref), LightningModule (ref), u116 (ref), u115 (ref), Random_new_ret (ref), Able (ref), u89 (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), QuickWeld (ref)
            task.spawn(function() -- Line: 704
                -- upvalues: u86 (ref), EFP (ref), Bind (ref), HumanoidRootPart (ref), u88 (ref), ZLib (ref), script_vfx (ref), TweenService (ref), LightningModule (ref), u116 (ref), u115 (ref), Random_new_ret (ref), Able (ref), u89 (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), QuickWeld (ref)
                local u123 = u86._maid:give(Instance.new("Model"));
                local Highlight = Instance.new("Highlight");
                Highlight.OutlineTransparency = 1;
                Highlight.FillTransparency = -4;
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                Highlight.FillColor = Color3.new(1, 1, 1);
                Highlight.Parent = u123;
                u123.Parent = EFP;
                task.wait(0.15);

                if not (Bind and Bind.Parent) then
                    return;
                end;

                task.spawn(function() -- Line: 722
                    -- upvalues: Bind (ref), HumanoidRootPart (ref), u88 (ref), ZLib (ref), script_vfx (ref), TweenService (ref), LightningModule (ref), u116 (ref), u115 (ref), Random_new_ret (ref), u123 (copy), u86 (ref), Highlight (copy)
                    for i = 1, 20 do
                        if not Bind.Parent then
                            break;
                        end;

                        local _, v124, _ = HumanoidRootPart.CFrame:ToOrientation();
                        local v125 = CFrame.new(u88.Position) * CFrame.Angles(0, v124, 0) * CFrame.new(0, 0, -1);

                        if i <= 14 and i > 5 then
                            ZLib.BezierCharge.Create(v125, {
                                Count = 1,
                                SpawnRadius = 33,
                                MinDuration = 0.44000000000000006,
                                MaxDuration = 0.52,
                                ControlPointHeight = 6,
                                RandomControlOffset = 5,
                                Spiral = true,
                                SpiralTime = 1,
                                SpiralRadius = 55,
                                SpiralSpeed = 9.42477796076938,
                                SpiralHeight = 3,
                                SpiralInward = true,
                                SpiralRandomDirection = true,
                                SpiralApproachTime = 0.2,
                                AlignToTangent = true,
                                Noise = 0.8,
                                Drag = 0.4,
                                ParticleTemplate = script_vfx.BezierTrail
                            });
                        end;

                        local PointLight = Instance.new("PointLight");
                        PointLight.Parent = u88;
                        PointLight.Color = Color3.new(0.639216, 0.223529, 1);
                        PointLight.Brightness = 10;
                        TweenService:Create(PointLight, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                        local v126;

                        if i > 2 then
                            local Color3_fromRGB_ret = Color3.fromRGB(96, 218, 255);
                            local Color3_new_ret = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3);
                            v126 = i;

                            for i2 = 1, 2 do
                                local v127 = LightningModule.Cast(u116.Position, u115.Position, {
                                    JitterScale = 1,
                                    Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.3,
                                    Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.01,
                                    Color = Color3_new_ret
                                });
                                local v128;

                                if v127 then
                                    v127.Object.Parent = u123;
                                    v128 = i2;
                                else
                                    v128 = i2;
                                end;
                            end;

                            local v129 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-5, 5), 0, Random_new_ret:NextNumber(-5, 5));
                            local RaycastParams_new_ret = RaycastParams.new();
                            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                            RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };

                            for i2 = 1, 2 do
                                local v130 = game.Workspace:Raycast(v129.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);
                                local v131;

                                if v130 then
                                    local v132 = LightningModule.Cast(v125.Position, v130.Position, {
                                        JitterScale = 3,
                                        Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.1,
                                        Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.1,
                                        Color = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3)
                                    });

                                    if v132 then
                                        local v133 = u86._maid:give(Instance.new("Part"));
                                        v133.Anchored = true;
                                        v133.CanCollide = false;
                                        v133.Shape = Enum.PartType.Cylinder;
                                        v133.CFrame = CFrame.new(v130.Position) * CFrame.Angles(0, 0, 1.5707963267948966);
                                        v133.Transparency = 0;
                                        v133.Material = Enum.Material.Neon;
                                        v133.Size = Vector3.new(0.1, 3, 3);
                                        v133.Color = Color3_fromRGB_ret;
                                        v133.Parent = Highlight;
                                        TweenService:Create(v133, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Size = Vector3.new(0, 0, 0)
                                        }):Play();
                                        local PointLight2 = Instance.new("PointLight");
                                        PointLight2.Parent = v133;
                                        PointLight2.Color = Color3_fromRGB_ret;
                                        PointLight2.Brightness = 10;
                                        TweenService:Create(PointLight2, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                            Brightness = 0
                                        }):Play();
                                        v132.Object.Parent = u123;
                                        v131 = i2;
                                    else
                                        v131 = i2;
                                    end;
                                else
                                    v131 = i2;
                                end;
                            end;

                            task.wait(0.1);
                        else
                            v126 = i;
                        end;
                    end;
                end);
                Able({
                    On = false,
                    FX = u89.PrimaryPart.ohyeah
                });
                task.delay(2.75, function() -- Line: 820
                    -- upvalues: Bind (ref), QuickFX (ref), script_vfx (ref), u86 (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref), Able (ref), u89 (ref), QuickWeld (ref), ZLib (ref), TweenService (ref), u88 (ref), LightningModule (ref), u116 (ref), Random_new_ret (ref), u115 (ref), u123 (copy), Highlight (copy)
                    if not (Bind and Bind.Parent) then
                        return;
                    end;

                    local v134 = QuickFX({
                        FX = script_vfx.Charged,
                        Maid = u86._maid,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                    });
                    v134:ScaleTo(2);
                    LifeScale({
                        Scale = 0.5,
                        FX = v134.Part.Attachment
                    });
                    LifeScale({
                        Scale = 2,
                        FX = v134.Part.f0
                    });
                    PlayAttachment(v134);
                    Able({
                        On = true,
                        FX = u89.PrimaryPart.ohyeah
                    });
                    local v135 = QuickWeld({
                        FX = script_vfx.Maybe,
                        P = u89.PrimaryPart,
                        Maid = u86._maid,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                    });
                    v135:ScaleTo(0.2);
                    LifeScale({
                        Scale = 1.3,
                        FX = v135
                    });
                    PlayAttachment(v135);
                    ZLib.Mesh.EnableAt(5, 0.5, HumanoidRootPart:GetPivot(), script.WindUpMesh.RingSmall);
                    ZLib.Mesh.EmitAt(HumanoidRootPart:GetPivot() * CFrame.new(0, -40, 0), script.Mesh.Wind);
                    TweenService:Create(v134.Part.PointLight, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    }):Play();
                    ZLib.Mesh.EnableAt(18, 0.15, HumanoidRootPart:GetPivot(), script.Mesh.BigSphere);
                    ZLib.Mesh.EnableAt(18, 0.15, HumanoidRootPart:GetPivot(), script.Mesh.BigSphere2);
                    ZLib.Mesh.EnableAt(18, 0.15, HumanoidRootPart:GetPivot(), script.Mesh.BigSphere3);

                    for i = 1, 5 do
                        if not Bind.Parent then
                            break;
                        end;

                        local _, v136, _ = HumanoidRootPart.CFrame:ToOrientation();
                        local v137 = CFrame.new(u88.Position) * CFrame.Angles(0, v136, 0) * CFrame.new(0, 0, -1);
                        local PointLight = Instance.new("PointLight");
                        PointLight.Parent = u88;
                        PointLight.Color = Color3.new(0.639216, 0.223529, 1);
                        PointLight.Brightness = 10;
                        TweenService:Create(PointLight, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                        local v138;

                        if i > 2 then
                            local Color3_fromRGB_ret = Color3.fromRGB(96, 218, 255);
                            local Color3_new_ret = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3);
                            v138 = i;

                            for i2 = 1, 2 do
                                local v139 = LightningModule.Cast(u116 * CFrame.new(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3)).Position, u115 * CFrame.new(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3)).Position, {
                                    JitterScale = 1,
                                    Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.3,
                                    Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.01,
                                    Color = Color3_new_ret
                                });
                                local v140;

                                if v139 then
                                    v139.Object.Parent = u123;
                                    v140 = i2;
                                else
                                    v140 = i2;
                                end;
                            end;

                            local v141 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-15, 15), 0, Random_new_ret:NextNumber(-15, 15));
                            local RaycastParams_new_ret = RaycastParams.new();
                            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                            RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };

                            for i2 = 1, 2 do
                                local v142 = game.Workspace:Raycast(v141.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);
                                local v143;

                                if v142 then
                                    local v144 = LightningModule.Cast(v137.Position, v142.Position, {
                                        JitterScale = 3,
                                        Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.1,
                                        Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.1,
                                        Color = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3)
                                    });

                                    if v144 then
                                        local v145 = u86._maid:give(Instance.new("Part"));
                                        v145.Anchored = true;
                                        v145.CanCollide = false;
                                        v145.Shape = Enum.PartType.Cylinder;
                                        v145.CFrame = CFrame.new(v142.Position) * CFrame.Angles(0, 0, 1.5707963267948966);
                                        v145.Transparency = 0;
                                        v145.Material = Enum.Material.Neon;
                                        v145.Size = Vector3.new(0.1, 3, 3);
                                        v145.Color = Color3_fromRGB_ret;
                                        v145.Parent = Highlight;
                                        TweenService:Create(v145, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Size = Vector3.new(0, 0, 0)
                                        }):Play();
                                        local PointLight2 = Instance.new("PointLight");
                                        PointLight2.Parent = v145;
                                        PointLight2.Color = Color3_fromRGB_ret;
                                        PointLight2.Brightness = 10;
                                        TweenService:Create(PointLight2, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                            Brightness = 0
                                        }):Play();
                                        v144.Object.Parent = u123;
                                        v143 = i2;
                                    else
                                        v143 = i2;
                                    end;
                                else
                                    v143 = i2;
                                end;
                            end;

                            task.wait(0.1);
                        else
                            v138 = i;
                        end;
                    end;
                end);
            end);
        end;

        task.spawn(function() -- Line: 704
            -- upvalues: u86 (ref), EFP (ref), Bind (ref), HumanoidRootPart (ref), u88 (copy), ZLib (ref), script_vfx (ref), TweenService (ref), LightningModule (ref), u116 (ref), u115 (ref), Random_new_ret (ref), Able (ref), u89 (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref), QuickWeld (ref)
            local u146 = u86._maid:give(Instance.new("Model"));
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineTransparency = 1;
            Highlight.FillTransparency = -4;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillColor = Color3.new(1, 1, 1);
            Highlight.Parent = u146;
            u146.Parent = EFP;
            task.wait(0.15);

            if not (Bind and Bind.Parent) then
                return;
            end;

            task.spawn(function() -- Line: 722
                -- upvalues: Bind (ref), HumanoidRootPart (ref), u88 (ref), ZLib (ref), script_vfx (ref), TweenService (ref), LightningModule (ref), u116 (ref), u115 (ref), Random_new_ret (ref), u146 (copy), u86 (ref), Highlight (copy)
                for i = 1, 20 do
                    if not Bind.Parent then
                        break;
                    end;

                    local _, v147, _ = HumanoidRootPart.CFrame:ToOrientation();
                    local v148 = CFrame.new(u88.Position) * CFrame.Angles(0, v147, 0) * CFrame.new(0, 0, -1);

                    if i <= 14 and i > 5 then
                        ZLib.BezierCharge.Create(v148, {
                            Count = 1,
                            SpawnRadius = 33,
                            MinDuration = 0.44000000000000006,
                            MaxDuration = 0.52,
                            ControlPointHeight = 6,
                            RandomControlOffset = 5,
                            Spiral = true,
                            SpiralTime = 1,
                            SpiralRadius = 55,
                            SpiralSpeed = 9.42477796076938,
                            SpiralHeight = 3,
                            SpiralInward = true,
                            SpiralRandomDirection = true,
                            SpiralApproachTime = 0.2,
                            AlignToTangent = true,
                            Noise = 0.8,
                            Drag = 0.4,
                            ParticleTemplate = script_vfx.BezierTrail
                        });
                    end;

                    local PointLight = Instance.new("PointLight");
                    PointLight.Parent = u88;
                    PointLight.Color = Color3.new(0.639216, 0.223529, 1);
                    PointLight.Brightness = 10;
                    TweenService:Create(PointLight, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    }):Play();
                    local v149;

                    if i > 2 then
                        local Color3_fromRGB_ret = Color3.fromRGB(96, 218, 255);
                        local Color3_new_ret = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3);
                        v149 = i;

                        for i2 = 1, 2 do
                            local v150 = LightningModule.Cast(u116.Position, u115.Position, {
                                JitterScale = 1,
                                Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.3,
                                Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.01,
                                Color = Color3_new_ret
                            });
                            local v151;

                            if v150 then
                                v150.Object.Parent = u146;
                                v151 = i2;
                            else
                                v151 = i2;
                            end;
                        end;

                        local v152 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-5, 5), 0, Random_new_ret:NextNumber(-5, 5));
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };

                        for i2 = 1, 2 do
                            local v153 = game.Workspace:Raycast(v152.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);
                            local v154;

                            if v153 then
                                local v155 = LightningModule.Cast(v148.Position, v153.Position, {
                                    JitterScale = 3,
                                    Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.1,
                                    Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.1,
                                    Color = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3)
                                });

                                if v155 then
                                    local v156 = u86._maid:give(Instance.new("Part"));
                                    v156.Anchored = true;
                                    v156.CanCollide = false;
                                    v156.Shape = Enum.PartType.Cylinder;
                                    v156.CFrame = CFrame.new(v153.Position) * CFrame.Angles(0, 0, 1.5707963267948966);
                                    v156.Transparency = 0;
                                    v156.Material = Enum.Material.Neon;
                                    v156.Size = Vector3.new(0.1, 3, 3);
                                    v156.Color = Color3_fromRGB_ret;
                                    v156.Parent = Highlight;
                                    TweenService:Create(v156, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                        Size = Vector3.new(0, 0, 0)
                                    }):Play();
                                    local PointLight2 = Instance.new("PointLight");
                                    PointLight2.Parent = v156;
                                    PointLight2.Color = Color3_fromRGB_ret;
                                    PointLight2.Brightness = 10;
                                    TweenService:Create(PointLight2, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                        Brightness = 0
                                    }):Play();
                                    v155.Object.Parent = u146;
                                    v154 = i2;
                                else
                                    v154 = i2;
                                end;
                            else
                                v154 = i2;
                            end;
                        end;

                        task.wait(0.1);
                    else
                        v149 = i;
                    end;
                end;
            end);
            Able({
                On = false,
                FX = u89.PrimaryPart.ohyeah
            });
            task.delay(2.75, function() -- Line: 820
                -- upvalues: Bind (ref), QuickFX (ref), script_vfx (ref), u86 (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref), Able (ref), u89 (ref), QuickWeld (ref), ZLib (ref), TweenService (ref), u88 (ref), LightningModule (ref), u116 (ref), Random_new_ret (ref), u115 (ref), u146 (copy), Highlight (copy)
                if not (Bind and Bind.Parent) then
                    return;
                end;

                local v157 = QuickFX({
                    FX = script_vfx.Charged,
                    Maid = u86._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                });
                v157:ScaleTo(2);
                LifeScale({
                    Scale = 0.5,
                    FX = v157.Part.Attachment
                });
                LifeScale({
                    Scale = 2,
                    FX = v157.Part.f0
                });
                PlayAttachment(v157);
                Able({
                    On = true,
                    FX = u89.PrimaryPart.ohyeah
                });
                local v158 = QuickWeld({
                    FX = script_vfx.Maybe,
                    P = u89.PrimaryPart,
                    Maid = u86._maid,
                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0)
                });
                v158:ScaleTo(0.2);
                LifeScale({
                    Scale = 1.3,
                    FX = v158
                });
                PlayAttachment(v158);
                ZLib.Mesh.EnableAt(5, 0.5, HumanoidRootPart:GetPivot(), script.WindUpMesh.RingSmall);
                ZLib.Mesh.EmitAt(HumanoidRootPart:GetPivot() * CFrame.new(0, -40, 0), script.Mesh.Wind);
                TweenService:Create(v157.Part.PointLight, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                    Brightness = 0
                }):Play();
                ZLib.Mesh.EnableAt(18, 0.15, HumanoidRootPart:GetPivot(), script.Mesh.BigSphere);
                ZLib.Mesh.EnableAt(18, 0.15, HumanoidRootPart:GetPivot(), script.Mesh.BigSphere2);
                ZLib.Mesh.EnableAt(18, 0.15, HumanoidRootPart:GetPivot(), script.Mesh.BigSphere3);

                for i = 1, 5 do
                    if not Bind.Parent then
                        break;
                    end;

                    local _, v159, _ = HumanoidRootPart.CFrame:ToOrientation();
                    local v160 = CFrame.new(u88.Position) * CFrame.Angles(0, v159, 0) * CFrame.new(0, 0, -1);
                    local PointLight = Instance.new("PointLight");
                    PointLight.Parent = u88;
                    PointLight.Color = Color3.new(0.639216, 0.223529, 1);
                    PointLight.Brightness = 10;
                    TweenService:Create(PointLight, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    }):Play();
                    local v161;

                    if i > 2 then
                        local Color3_fromRGB_ret = Color3.fromRGB(96, 218, 255);
                        local Color3_new_ret = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3);
                        v161 = i;

                        for i2 = 1, 2 do
                            local v162 = LightningModule.Cast(u116 * CFrame.new(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3)).Position, u115 * CFrame.new(Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3), Random_new_ret:NextNumber(-3, 3)).Position, {
                                JitterScale = 1,
                                Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.3,
                                Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.01,
                                Color = Color3_new_ret
                            });
                            local v163;

                            if v162 then
                                v162.Object.Parent = u146;
                                v163 = i2;
                            else
                                v163 = i2;
                            end;
                        end;

                        local v164 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-15, 15), 0, Random_new_ret:NextNumber(-15, 15));
                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };

                        for i2 = 1, 2 do
                            local v165 = game.Workspace:Raycast(v164.Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);
                            local v166;

                            if v165 then
                                local v167 = LightningModule.Cast(v160.Position, v165.Position, {
                                    JitterScale = 3,
                                    Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.1,
                                    Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.1,
                                    Color = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3)
                                });

                                if v167 then
                                    local v168 = u86._maid:give(Instance.new("Part"));
                                    v168.Anchored = true;
                                    v168.CanCollide = false;
                                    v168.Shape = Enum.PartType.Cylinder;
                                    v168.CFrame = CFrame.new(v165.Position) * CFrame.Angles(0, 0, 1.5707963267948966);
                                    v168.Transparency = 0;
                                    v168.Material = Enum.Material.Neon;
                                    v168.Size = Vector3.new(0.1, 3, 3);
                                    v168.Color = Color3_fromRGB_ret;
                                    v168.Parent = Highlight;
                                    TweenService:Create(v168, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                        Size = Vector3.new(0, 0, 0)
                                    }):Play();
                                    local PointLight2 = Instance.new("PointLight");
                                    PointLight2.Parent = v168;
                                    PointLight2.Color = Color3_fromRGB_ret;
                                    PointLight2.Brightness = 10;
                                    TweenService:Create(PointLight2, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                        Brightness = 0
                                    }):Play();
                                    v167.Object.Parent = u146;
                                    v166 = i2;
                                else
                                    v166 = i2;
                                end;
                            else
                                v166 = i2;
                            end;
                        end;

                        task.wait(0.1);
                    else
                        v161 = i;
                    end;
                end;
            end);
        end);
    end);
    wait(10);

    if not u87 then
        u87 = true;
        u86._maid:doCleaning();
    end;
end;

function v1.SpinEvent(p169) -- Line: 930
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), LightningModule (copy), Random_new_ret (copy), dtwait (copy), QuickFX (copy), script_vfx (copy), Able (copy), RunService (copy)
    local Data = p169.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local _ = Data.Bind;
    local u170 = setmetatable({}, u2);
    u170._maid = Maid.new();
    local u171 = false;

    local function _() -- Line: 944
        -- upvalues: u171 (ref), u170 (copy)
        if not u171 then
            u171 = true;
            u170._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 951
        -- upvalues: u171 (ref), u170 (copy)
        if not u171 then
            u171 = true;
            u170._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 956, Name: SpinEvent
        -- upvalues: u170 (copy), EFP (ref), Char (copy), LightningModule (ref), Random_new_ret (ref), dtwait (ref), QuickFX (ref), script_vfx (ref), HumanoidRootPart (copy), Able (ref), RunService (ref)
        task.spawn(function() -- Line: 957
            -- upvalues: u170 (ref), EFP (ref), Char (ref), LightningModule (ref), Random_new_ret (ref), dtwait (ref)
            local v172 = tick();
            local v173 = u170._maid:give(Instance.new("Model"));
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineTransparency = 1;
            Highlight.FillTransparency = -4;
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillColor = Color3.new(0.756863, 0.580392, 1);
            Highlight.Parent = v173;
            v173.Parent = EFP;
            local Part = Instance.new("Part");
            Part.Size = Vector3.new(0.3, 0.3, 0.3);
            Part.Parent = EFP;
            Part.Anchored = true;
            Part.Transparency = 0;
            Part.Parent = EFP;
            game.Debris:AddItem(Part, 6);

            while tick() - v172 < 1 do
                local v174 = Char["Left Arm"].CFrame * CFrame.new(0, -0.5, 0);
                local v175 = Char["Right Arm"].CFrame * CFrame.new(0, -0.5, 0);
                local Magnitude = (v175.Position - v174.Position).Magnitude;
                local Color3_fromRGB_ret = Color3.fromRGB(128, 78, 255);
                local v176 = LightningModule.Cast(v174.Position, v175.Position, {
                    JitterScale = 3,
                    Duration = Random_new_ret:NextNumber(0.3, 0.6) * 0.1,
                    Thickness = Random_new_ret:NextNumber(5, 11.05) * 0.1,
                    Color = Color3.new(Color3_fromRGB_ret.R * 1.3, Color3_fromRGB_ret.G * 1.3, Color3_fromRGB_ret.B * 1.3)
                });

                if v176 then
                    v176.Object.Parent = v173;
                end;

                Part.CFrame = CFrame.new(v174.Position, v175.Position) * CFrame.new(0, 0, -Magnitude * 0.5);
                dtwait(0.1);
            end;
        end);
        local u177 = QuickFX({
            FX = script_vfx.Spin,
            Maid = u170._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -1, 0) * CFrame.Angles(0, 0, 0)
        });
        Able({
            On = true,
            FX = u177
        });
        local u178 = u170._maid:give(Instance.new("NumberValue"));
        u178.Value = 1;
        u177:ScaleTo(0.3);
        u170._maid:giveTask(u178.Changed:Connect(function() -- Line: 1000
            -- upvalues: u177 (copy), u178 (copy)
            u177:ScaleTo(u178.Value);
        end));

        for _, descendant in pairs(u177:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                local _ = descendant.RotSpeed;
                local _ = descendant.SpreadAngle;
                descendant.RotSpeed = NumberRange.new(1000, 1000);
                descendant.SpreadAngle = Vector2.new(12, 12);
            end;
        end;

        task.delay(1, function() -- Line: 1015
            -- upvalues: u170 (ref), RunService (ref), u177 (copy)
            u170._maid:giveTask(RunService.Heartbeat:Connect(function(p179) -- Line: 1017
                -- upvalues: u177 (ref)
                u177:PivotTo(u177:GetPivot() * CFrame.Angles(0, 25.132741228718345 * p179, 0));
            end));
        end);
        task.wait(0.5);
        Able({
            On = false,
            FX = u177
        });
    end);
    wait(10);

    if not u171 then
        u171 = true;
        u170._maid:doCleaning();
    end;
end;

function v1.ShootEvent(p180) -- Line: 1035
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy)
    local Data = p180.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local LocalPlayer = game:GetService("Players").LocalPlayer;

    if LocalPlayer and (LocalPlayer:GetAttribute("S_FastMode") or LocalPlayer:GetAttribute("S_PotatoMode")) and (shared.cull and not shared.cull.work(HumanoidRootPart.Position, 225)) then
        return;
    end;

    local _ = Char.Humanoid;
    local _ = Data.Bind;
    local u181 = setmetatable({}, u2);
    u181._maid = Maid.new();
    local u182 = false;

    local function _() -- Line: 1051
        -- upvalues: u182 (ref), u181 (copy)
        if not u182 then
            u182 = true;
            u181._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1058
        -- upvalues: u182 (ref), u181 (copy)
        if not u182 then
            u182 = true;
            u181._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1063, Name: ShootEvent
        -- upvalues: QuickFX (ref), script_vfx (ref), u181 (copy), HumanoidRootPart (copy), PlayAttachment (ref)
        PlayAttachment((QuickFX({
            FX = script_vfx.Throw,
            Maid = u181._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 0)
        })));
    end);
    wait(10);

    if not u182 then
        u182 = true;
        u181._maid:doCleaning();
    end;
end;

return v1;