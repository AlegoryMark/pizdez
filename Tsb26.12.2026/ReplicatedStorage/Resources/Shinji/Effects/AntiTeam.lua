-- ModuleScript: AntiTeam
-- Path: ReplicatedStorage/Resources/Shinji/Effects/AntiTeam

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local WorkspaceMap = ClientHooks.WorkspaceMap;
local RockParams = ClientHooks.RockParams;
local GroundLooks = ClientHooks.GroundLooks;
local LocalSettings = ClientHooks.LocalSettings;
local Debris = ClientHooks.Debris;
local PartCache = ClientHooks.PartCache;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local MeshEmit = ClientHooks.MeshEmit;
local workspace_CurrentCamera = workspace.CurrentCamera;
local Random_new_ret = Random.new();
local u1 = nil;
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 22
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);

return {
    ShinjiATH = function(p4) -- Line: 29, Name: ShinjiATH
        -- upvalues: SFXService (copy), u1 (ref), TweenService (copy), LocalSettings (copy), Assets (copy), VFXService (copy), WorkspaceVFX (copy), GroundLooks (copy), Debris (copy), MeshEmit (copy), u2 (ref)
        local U = p4.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v5 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "ShinjiAntiTeam");

        if U == u1 then
            v5.RollOffMinDistance = 10000;
        else
            local v6 = v5:GetAttribute("DefaultVolume") + 2.5;
            v5:SetAttribute("DefaultVolume", v6);
            TweenService:Create(v5, TweenInfo.new(0), {
                Volume = v6 * LocalSettings.VolumeMultiplier
            }):Play();
        end;

        local Startup = Assets.Particles.Shinji.AntiTeam.Startup;
        local Color3_fromRGB_ret = Color3.fromRGB(83, 143, 255);
        VFXService.Highlight({
            Duration = 0.3,
            FadeDirection = "Out",
            InitialFillTransparency = 0,
            Model = U,
            FillColor = Color3_fromRGB_ret,
            OutlineColor = Color3_fromRGB_ret,
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        VFXService.FlashHighlight({
            FlashDuration = 0.35,
            FlashSpeed = 0.12,
            StartTransparency = 0.3,
            Model = U,
            FillColor = Color3_fromRGB_ret,
            OutlineColor = Color3_fromRGB_ret,
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        local HumanoidRootPart = U.HumanoidRootPart;
        VFXService.PointLight({
            Duration = 0.25,
            InitialRange = 20,
            EndRange = 8,
            InitialBrightness = 3,
            Parent = HumanoidRootPart,
            Color = Color3_fromRGB_ret
        });
        task.spawn(function() -- Line: 78
            -- upvalues: HumanoidRootPart (copy), VFXService (ref), Color3_fromRGB_ret (copy)
            for i = 1, 2 do
                if not (HumanoidRootPart and HumanoidRootPart.Parent) then
                    break;
                end;

                VFXService.PointLight({
                    Duration = 0.12,
                    InitialRange = 13,
                    EndRange = 6,
                    InitialBrightness = 5,
                    Parent = HumanoidRootPart,
                    Color = Color3_fromRGB_ret
                });
                VFXService.DTWait(0.12);
                local _ = i;
            end;
        end);
        local UprightCFrame = VFXService.GetUprightCFrame(HumanoidRootPart.CFrame);
        local v7 = Startup.Start:Clone();
        v7.CFrame = UprightCFrame;
        v7.Parent = WorkspaceVFX;
        local v8 = VFXService.FindGroundPosition(UprightCFrame.Position);
        local v9;

        if v8 then
            if GroundLooks[v8.Material] then
                v9 = GroundLooks[v8.Material].Sequence;
            else
                v9 = ColorSequence.new(v8.Instance.Color);
            end;
        else
            v9 = nil;
        end;

        Debris.AddItem(v7, 4);
        VFXService.EmitParticlesInInstance(v7, v9);
        MeshEmit:GroupEmit(Startup.MeshesAct1.AOE:GetChildren(), UprightCFrame);

        if U == u1 or (UprightCFrame.Position - u2.Position).Magnitude <= 20 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.25, 0.25, 0.25);
        end;

        VFXService.Crater.Presets.SpiralImpact({
            Amount = 2,
            Radius = 4,
            SizeMultiplier = 0.8,
            Origin = UprightCFrame
        });
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 3,
            Radius = 6.8,
            RadiusStep = 0.5,
            SizeMultiplier = 0.9,
            Origin = UprightCFrame
        });
        VFXService.Crater.FlyingRocksPhysics({
            Amount = 3,
            SizeMultiplier = 0.85,
            SpeedMultiplierY = 1.25,
            SpeedMultiplierX = 0.65,
            Origin = UprightCFrame.Position
        });
    end,

    ShinjiATAOE = function(p10) -- Line: 139, Name: ShinjiATAOE
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), GroundLooks (copy), Debris (copy), MeshEmit (copy), WorkspaceMap (copy), u1 (ref), u2 (ref)
        local U = p10.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local Startup = Assets.Particles.Shinji.AntiTeam.Startup;
        local v11 = Startup.Burst:Clone();
        v11:PivotTo(UprightCFrame);
        v11.Parent = WorkspaceVFX;
        local v12 = VFXService.FindGroundPosition(UprightCFrame.Position);
        local v13;

        if v12 then
            if GroundLooks[v12.Material] then
                v13 = GroundLooks[v12.Material].Sequence;
            else
                v13 = ColorSequence.new(v12.Instance.Color);
            end;
        else
            v13 = nil;
        end;

        Debris.AddItem(v11, 4);
        VFXService.EmitParticlesInInstance(v11, v13);
        MeshEmit:GroupEmit(Startup.MeshesAct1.Burst:GetChildren(), UprightCFrame);
        VFXService.Sparks.Emit({
            Direction = "all",
            Amount = 8,
            SpeedMin = 15,
            SpeedMax = 100,
            SpreadAngle = 85,
            Lifetime = 4,
            FadeTime = 0.1,
            Drag = 1.5,
            Bounciness = 1,
            Friction = 0.25,
            MaxBounces = 4,
            MinSpeed = 1.5,
            Origin = UprightCFrame,
            Gravity = workspace.Gravity * 0.75
        });
        VFXService.Highlight({
            Duration = 0.7,
            FadeDirection = "Out",
            InitialFillTransparency = 0,
            Model = U,
            FillColor = Color3.fromRGB(83, 143, 255),
            OutlineColor = Color3.fromRGB(0, 0, 0),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        VFXService.PointLight({
            Duration = 0.25,
            InitialRange = 40,
            EndRange = 8,
            InitialBrightness = 3,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v14 = {
            Segments = 14,
            Thickness = 0.18,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 35,
            SearchSamples = 15,
            ArcStrength = 2,
            ArcRandomness = 6,
            ArcDetail = 4,
            Wobble = 3,
            JitterRate = 75,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 0.8,
            DisappearTime = 0.2,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.035,
                Max = 0.05
            },
            RayParams = RaycastParams_new_ret
        };
        local v15 = VFXService.Lightning(v14, U.Torso, U.HumanoidRootPart, 55, 1.2, 0.2);
        local Model = v15.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(96, 133, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0.5;
            Highlight.Parent = Model;
        end;

        v15:Enable();
        local v16 = VFXService.AfterImage.new(U, {
            Rate = 0.08,
            FadeTime = 0.15,
            Transparency = 0.8,
            Jitter = true,
            JitterDuration = 0.3,
            JitterAmplitude = 2,
            JitterFrequency = 500,
            JitterRotation = 6,
            Highlight = true,
            HighlightFillTransparency = 1,
            HighlightOutlineTransparency = 0,
            Color = Color3.fromRGB(83, 143, 255),
            HighlightColor = Color3.fromRGB(83, 143, 255),
            HighlightOutlineColor = Color3.fromRGB(255, 255, 255)
        });
        v16:Burst(8, 0.5);
        v16:Destroy(2);
        local v17 = {
            Segments = 8,
            Thickness = 0.12,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 20,
            SearchSamples = 10,
            ArcStrength = 1.5,
            ArcRandomness = 6,
            ArcDetail = 4,
            Wobble = 2,
            JitterRate = 80,
            PulseSpeed = 50,
            PulseStrength = 3,
            SizePulse = 0.8,
            DisappearTime = 0.2,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.05,
                Max = 0.1
            },
            RayParams = RaycastParams_new_ret
        };
        local v18 = VFXService.Lightning(v17, U.Torso, U.HumanoidRootPart, 35, 1.4, 0.4);
        local Model2 = v18.Model;

        if Model2.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(96, 133, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0.5;
            Highlight.Parent = Model2;
        end;

        v18:Enable();

        if U == u1 or (p10.V or (UprightCFrame.Position - u2.Position).Magnitude <= 25) then
            VFXService.ShakeCamera(0, 0.4, 25, 0.35, 0.35, 0.35);
        end;

        VFXService.Crater.Presets.SpiralImpact({
            Amount = 4,
            Radius = 9,
            SizeMultiplier = 1,
            Origin = UprightCFrame
        });
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 5,
            Radius = 8,
            RadiusStep = 0.5,
            SizeMultiplier = 1.15,
            Origin = UprightCFrame
        });
        VFXService.Crater.FlyingRocksPhysics({
            Amount = 5,
            SizeMultiplier = 0.85,
            SpeedMultiplierY = 1.5,
            SpeedMultiplierX = 0.65,
            Origin = UprightCFrame.Position
        });
        VFXService.DestroyTile(VFXService.GetTile(UprightCFrame.Position));
    end,

    ShinjiATTP = function(p19) -- Line: 343, Name: ShinjiATTP
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), GroundLooks (copy), Debris (copy), MeshEmit (copy), WorkspaceMap (copy), u1 (ref)
        local U = p19.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local C = p19.C;
        local Startup = Assets.Particles.Shinji.AntiTeam.Startup;
        local v20 = Startup.Dash:Clone();
        v20:PivotTo(C * CFrame.new(0, 0, -23.2282162, -1, 0, 8.74227766e-8, 0, 1, 0, -8.74227766e-8, 0, -1));
        v20.Parent = WorkspaceVFX;
        local v21 = VFXService.FindGroundPosition(C.Position);
        local v22;

        if v21 then
            if GroundLooks[v21.Material] then
                v22 = GroundLooks[v21.Material].Sequence;
            else
                v22 = ColorSequence.new(v21.Instance.Color);
            end;
        else
            v22 = nil;
        end;

        local WorldCFrame = v20.Dash.Back.WorldCFrame;
        Debris.AddItem(v20, 4);
        VFXService.EmitParticlesInInstance(v20, v22);
        MeshEmit:GroupEmit(Startup.MeshesAct2.Dash:GetChildren(), C * CFrame.new(0, 0, -7) * CFrame.Angles(0, -1.5707963267948966, 0));
        VFXService.Sparks.Emit({
            Amount = 6,
            SpeedMin = 170,
            SpeedMax = 220,
            SpreadAngle = 45,
            Lifetime = 4,
            FadeTime = 0.1,
            Drag = 1.5,
            Bounciness = 1,
            Friction = 0.25,
            MaxBounces = 4,
            MinSpeed = 1.5,
            Origin = WorldCFrame,
            Direction = WorldCFrame.LookVector,
            Gravity = workspace.Gravity * 0.75
        });
        VFXService.Highlight({
            Duration = 0.3,
            FadeDirection = "Out",
            InitialFillTransparency = 0,
            Model = U,
            FillColor = Color3.fromRGB(83, 143, 255),
            OutlineColor = Color3.fromRGB(83, 143, 255),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        VFXService.FlashHighlight({
            FlashDuration = 0.35,
            FlashSpeed = 0.12,
            StartTransparency = 0.3,
            Model = U,
            FillColor = Color3.fromRGB(83, 143, 255),
            OutlineColor = Color3.fromRGB(83, 143, 255),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        VFXService.PointLight({
            Duration = 0.25,
            InitialRange = 20,
            EndRange = 8,
            InitialBrightness = 3,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = WorkspaceVFX;
        Attachment.WorldCFrame = C * CFrame.new(0, 0, -35);
        Debris.AddItem(Attachment, 1);
        task.spawn(function() -- Line: 423
            -- upvalues: Attachment (copy), VFXService (ref)
            for i = 1, 2 do
                if not (Attachment and Attachment.Parent) then
                    break;
                end;

                VFXService.PointLight({
                    Duration = 0.2,
                    InitialRange = 15,
                    EndRange = 8,
                    InitialBrightness = 3,
                    Parent = Attachment,
                    Color = Color3.fromRGB(83, 143, 255)
                });
                VFXService.DTWait(0.2);
                local _ = i;
            end;
        end);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v23 = {
            Segments = 14,
            Thickness = 0.24,
            DirectionMode = "Backward",
            StrictDirection = false,
            MaxDistance = 55,
            SearchSamples = 15,
            ArcStrength = 2,
            ArcRandomness = 6,
            ArcDetail = 4,
            Wobble = 3,
            JitterRate = 75,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 0.8,
            DisappearTime = 0.2,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.035,
                Max = 0.05
            },
            RayParams = RaycastParams_new_ret
        };
        local v24 = VFXService.Lightning(v23, U.Torso, U.HumanoidRootPart, 55, 1.29, 0.29);
        local Model = v24.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(96, 133, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0.5;
            Highlight.Parent = Model;
        end;

        v24:Enable();
        local v25 = VFXService.AfterImage.new(U, {
            Rate = 0.04,
            FadeTime = 0.2,
            Transparency = 0.8,
            Jitter = true,
            JitterDuration = 0.3,
            JitterAmplitude = 1,
            JitterFrequency = 500,
            JitterRotation = 6,
            Highlight = true,
            HighlightFillTransparency = 1,
            HighlightOutlineTransparency = 0,
            Color = Color3.fromRGB(83, 143, 255),
            HighlightColor = Color3.fromRGB(83, 143, 255),
            HighlightOutlineColor = Color3.fromRGB(255, 255, 255)
        });
        v25:Burst(8, 0.3);
        v25:Destroy(2);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.5, 20, 0.25, 0.25, 0.25);
        end;
    end,

    ShinjiATM = function(p26) -- Line: 511, Name: ShinjiATM
        -- upvalues: u2 (ref), TweenService (copy), Debris (copy)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 130;
        BodyVelocity.Parent = u2;
        task.spawn(function() -- Line: 523
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;
        end);
        TweenService:Create(NumberValue, TweenInfo.new(1.05, 8, 1), {
            Value = 0
        }):Play();
        Debris.AddItem(BodyVelocity, 1.05);
    end,

    ShinjiATR = function(p27) -- Line: 539, Name: ShinjiATR
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Assets (copy), WorkspaceVFX (copy), GroundLooks (copy), MeshEmit (copy)
        local U = p27.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 190;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 556
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.2, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.75);
            VFXService.ShakeCamera(0, 0.4, 18, 0.135, 0.135, 0.135);
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local Startup = Assets.Particles.Shinji.AntiTeam.Startup;
        VFXService.Highlight({
            Duration = 0.3,
            FadeDirection = "Out",
            InitialFillTransparency = 0,
            Model = U,
            FillColor = Color3.fromRGB(255, 255, 255),
            OutlineColor = Color3.fromRGB(255, 255, 255),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        local v28 = Startup.Trip:Clone();
        v28:PivotTo(UprightCFrame);
        v28.Parent = WorkspaceVFX;
        local v29 = VFXService.FindGroundPosition(UprightCFrame.Position, 10);
        local v30;

        if v29 then
            if GroundLooks[v29.Material] then
                v30 = GroundLooks[v29.Material].Sequence;
            else
                v30 = ColorSequence.new(v29.Instance.Color);
            end;
        else
            v30 = nil;
        end;

        VFXService.EmitParticlesInInstance(v28, v30);
        MeshEmit:GroupEmit(Startup.MeshesAct2.Trip:GetChildren(), UprightCFrame * CFrame.new(0, 0, -3));
        Debris.AddItem(v28, 4);
    end,

    ShinjiATL = function(p31) -- Line: 605, Name: ShinjiATL
        -- upvalues: SFXService (copy), TweenService (copy), Debris (copy), u1 (ref), LocalSettings (copy), u2 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), GroundLooks (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p31.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v32 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "ShinjiAntiTeamUser");

        for _, child in U.HumanoidRootPart:GetChildren() do
            if child:IsA("Sound") and child.Name == "ShinjiAntiTeam" then
                TweenService:Create(child, TweenInfo.new(0.15, 1, 1), {
                    Volume = 0
                }):Play();
                Debris.AddItem(child, 0.15);
            end;
        end;

        local T = p31.T;
        local v33;

        if T and T.Parent then
            v33 = SFXService.PlaySoundInInstance(T.HumanoidRootPart, "ShinjiAntiTeamVictim");
        else
            v33 = nil;
        end;

        if U == u1 or T == u1 then
            if v32 and v32.Parent then
                v32.RollOffMinDistance = 10000;
            end;

            if v33 and v33.Parent then
                v33.RollOffMinDistance = 10000;
            end;
        else
            if v32 and v32.Parent then
                local v34 = v32:GetAttribute("DefaultVolume") + 2.25;
                v32:SetAttribute("DefaultVolume", v34);
                TweenService:Create(v32, TweenInfo.new(0), {
                    Volume = v34 * LocalSettings.VolumeMultiplier
                }):Play();
            end;

            if v33 and v33.Parent then
                local v35 = v33:GetAttribute("DefaultVolume") + 2.25;
                v33:SetAttribute("DefaultVolume", v35);
                TweenService:Create(v33, TweenInfo.new(0), {
                    Volume = v35 * LocalSettings.VolumeMultiplier
                }):Play();
            end;
        end;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 155;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 659
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(2.45, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 2.45);
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v36 = UprightCFrame * CFrame.new(0, 0, -8);
        local Grab = Assets.Particles.Shinji.AntiTeam.Grab;
        local v37 = Grab.GrabStart:Clone();
        v37:PivotTo(v36);
        v37.Parent = WorkspaceVFX;
        local v38 = VFXService.FindGroundPosition(UprightCFrame.Position, 10);
        local v39;

        if v38 then
            if GroundLooks[v38.Material] then
                v39 = GroundLooks[v38.Material].Sequence;
            else
                v39 = ColorSequence.new(v38.Instance.Color);
            end;
        else
            v39 = nil;
        end;

        VFXService.EmitParticlesInInstance(v37, v39);
        MeshEmit:GroupEmit(Grab.MeshesAct1.GrabStart:GetChildren(), v36);
        Debris.AddItem(v37, 4.5);

        if T and T.Parent then
            VFXService.Highlight({
                Duration = 0.8,
                FadeDirection = "Out",
                InitialFillTransparency = 0,
                Model = T,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(255, 255, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            });
        end;

        VFXService.DTWait(0.3);

        if U == nil or U.Parent == nil then
            return;
        end;

        local UprightCFrame2 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v40 = Grab.LightningStart:Clone();
        v40.Attach.Part0 = U.HumanoidRootPart;
        v40.Parent = WorkspaceVFX;
        local v41 = VFXService.FindGroundPosition(UprightCFrame2.Position, 10);
        local v42;

        if v41 then
            if GroundLooks[v41.Material] then
                v42 = GroundLooks[v41.Material].Sequence;
            else
                v42 = ColorSequence.new(v41.Instance.Color);
            end;
        else
            v42 = nil;
        end;

        VFXService.EmitParticlesInInstance(v40, v42);
        Debris.AddItem(v40, 3.5);
        VFXService.Highlight({
            Duration = 0.3,
            FadeDirection = "Out",
            InitialFillTransparency = 0,
            Model = U,
            FillColor = Color3.fromRGB(83, 143, 255),
            OutlineColor = Color3.fromRGB(83, 143, 255),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        VFXService.PointLight({
            Duration = 0.25,
            InitialRange = 20,
            EndRange = 8,
            InitialBrightness = 3,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v43 = {
            Segments = 14,
            Thickness = 0.13,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 2,
            SearchSamples = 15,
            ArcStrength = 2,
            ArcRandomness = 6,
            ArcDetail = 4,
            Wobble = 3,
            JitterRate = 75,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 0.8,
            DisappearTime = 0.2,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.035,
                Max = 0.05
            },
            RayParams = RaycastParams_new_ret
        };
        local v44 = VFXService.Lightning(v43, U.Torso, U.HumanoidRootPart, 55, 1.25, 0.25);
        local Model = v44.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(96, 133, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0.5;
            Highlight.Parent = Model;
        end;

        v44:Enable();
        local v45 = VFXService.AfterImage.new(U, {
            Rate = 0.08,
            FadeTime = 0.15,
            Transparency = 0.8,
            Jitter = true,
            JitterDuration = 0.3,
            JitterAmplitude = 2,
            JitterFrequency = 500,
            JitterRotation = 6,
            Highlight = true,
            HighlightFillTransparency = 1,
            HighlightOutlineTransparency = 0,
            Color = Color3.fromRGB(83, 143, 255),
            HighlightColor = Color3.fromRGB(83, 143, 255),
            HighlightOutlineColor = Color3.fromRGB(255, 255, 255)
        });
        v45:Burst(8, 0.5);
        v45:Destroy(2);

        if T == u1 then
            VFXService.ShakeCamera(0, 0.5, 20, 0.25, 0.25, 0.25);
        end;
    end,

    ShinjiATSlam = function(p46) -- Line: 822, Name: ShinjiATSlam
        -- upvalues: u1 (ref), u2 (ref), TweenService (copy), VFXService (copy), Assets (copy), WorkspaceVFX (copy), GroundLooks (copy), MeshEmit (copy), Debris (copy), WorkspaceMap (copy), RockParams (copy), Random_new_ret (copy), PartCache (copy)
        local U = p46.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 130;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 837
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(0.8, 8, 1), {
                Value = 104
            }):Play();
            VFXService.ShakeCamera(0, 0.25, 18, 0.2, 0.2, 0.2);
        elseif p46.S then
            VFXService.ShakeCamera(0, 0.25, 18, 0.2, 0.2, 0.2);
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local Grab = Assets.Particles.Shinji.AntiTeam.Grab;
        local v47 = UprightCFrame * CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.new(-2, 0, 7);
        local v48 = Grab.Slam:Clone();
        v48.CFrame = v47;
        v48.Parent = WorkspaceVFX;
        local v49 = VFXService.FindGroundPosition(v47.Position);
        local v50;

        if v49 then
            if GroundLooks[v49.Material] then
                v50 = GroundLooks[v49.Material].Sequence;
            else
                v50 = ColorSequence.new(v49.Instance.Color);
            end;
        else
            v50 = nil;
        end;

        local v51 = Grab.SlamFlames:Clone();
        v51.CFrame = v47;
        v51.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v48, v50);
        VFXService.EmitParticlesInInstance(v51);
        MeshEmit:GroupEmit(Grab.MeshesAct1.Slam:GetChildren(), v47 * CFrame.new(0, 0.5, 0) * CFrame.Angles(0, 1.5707963267948966, 25));
        Debris.AddList({ v48, v51 }, 4);
        VFXService.Highlight({
            Duration = 0.4,
            FadeDirection = "Out",
            InitialFillTransparency = 0,
            Model = U,
            FillColor = Color3.fromRGB(83, 143, 255),
            OutlineColor = Color3.fromRGB(83, 143, 255),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        local T = p46.T;

        if T and T.Parent then
            VFXService.Highlight({
                Duration = 0.3,
                FadeDirection = "Out",
                InitialFillTransparency = 0,
                Model = T,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(255, 255, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            });
            VFXService.PointLight({
                Duration = 0.25,
                InitialRange = 25,
                EndRange = 8,
                InitialBrightness = 3,
                Parent = T.Torso,
                Color = Color3.fromRGB(83, 143, 255)
            });
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v52 = {
            Segments = 14,
            Thickness = 0.17,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 2,
            SearchSamples = 15,
            ArcStrength = 2,
            ArcRandomness = 7,
            ArcDetail = 4,
            Wobble = 3,
            JitterRate = 75,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 0.8,
            DisappearTime = 0.2,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.035,
                Max = 0.05
            },
            RayParams = RaycastParams_new_ret
        };
        local v53 = VFXService.Lightning(v52, U.Torso, U.HumanoidRootPart, 65, 1.25, 0.25);
        local Model = v53.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(96, 133, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0.5;
            Highlight.Parent = Model;
        end;

        v53:Enable();
        VFXService.Sparks.Emit({
            Direction = "all",
            Amount = 3,
            SpeedMin = 15,
            SpeedMax = 95,
            SpreadAngle = 85,
            Lifetime = 0.9,
            FadeTime = 0.15,
            Drag = 1.5,
            Bounciness = 1,
            Friction = 0.25,
            MaxBounces = 4,
            MinSpeed = 1.5,
            Origin = v47,
            Gravity = workspace.Gravity * 0.75
        });
        task.spawn(function() -- Line: 980
            -- upvalues: U (copy), Grab (copy), VFXService (ref), WorkspaceVFX (ref), GroundLooks (ref), Debris (ref)
            local v54 = CFrame.new(-2, -3, -4) * CFrame.Angles(0, 3.141592653589793, 0);

            for i = 1, 5 do
                if not (U and U.Parent) then
                    break;
                end;

                local v55 = Grab.DragDust:Clone();
                v55.CFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * v54;
                v55.Parent = WorkspaceVFX;
                local v56 = VFXService.FindGroundPosition(v55.Position + Vector3.new(0, 3, 0));
                local v57;

                if v56 then
                    local v58;

                    if GroundLooks[v56.Material] then
                        v58 = GroundLooks[v56.Material].Sequence;
                    else
                        v58 = ColorSequence.new(v56.Instance.Color);
                    end;

                    v57 = i;

                    for _, child in v55:GetChildren() do
                        child.Color = v58;
                        child:Emit(child:GetAttribute("EmitCount"));
                    end;
                else
                    v57 = i;

                    for _, child in v55:GetChildren() do
                        child:Emit(child:GetAttribute("EmitCount"));
                    end;
                end;

                Debris.AddItem(v55, 4.5);
                task.wait(0.14);
            end;
        end);
        task.spawn(function() -- Line: 1013
            -- upvalues: VFXService (ref), U (copy), Grab (copy), WorkspaceVFX (ref), GroundLooks (ref), MeshEmit (ref), Debris (ref), u1 (ref), T (copy)
            VFXService.DTWait(0.6);

            for i = 1, 4 do
                if U == nil or U.Parent == nil then
                    break;
                end;

                local v59 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(0, 0, -4);
                local v60 = Grab.Running:Clone();
                v60:PivotTo(v59);
                v60.Parent = WorkspaceVFX;
                local v61 = VFXService.FindGroundPosition(v59.Position);
                local v62;

                if v61 then
                    if GroundLooks[v61.Material] then
                        v62 = GroundLooks[v61.Material].Sequence;
                    else
                        v62 = ColorSequence.new(v61.Instance.Color);
                    end;
                else
                    v62 = nil;
                end;

                VFXService.EmitParticlesInInstance(v60, v62);
                MeshEmit:GroupEmit(Grab.MeshesAct2:GetChildren(), v59);
                Debris.AddItem(v60, 3.5);

                if U == u1 or T == u1 then
                    VFXService.ShakeCamera(0, 0.25, 18, 0.2, 0.2, 0.2);
                end;

                VFXService.DTWait(0.25);
                local _ = i;
            end;
        end);
        local u63;

        if U == u1 or p46.S then
            u63 = VFXService.ShakeCamera(0, 9, 25, 0.07, 0.07, 0.07);
        else
            u63 = nil;
        end;

        local task_spawn_ret = task.spawn(function() -- Line: 1046
            -- upvalues: U (copy), VFXService (ref), RockParams (ref), Random_new_ret (ref), PartCache (ref), GroundLooks (ref), TweenService (ref)
            local TweenInfo_new_ret = TweenInfo.new(0.15, 8, 1);
            local TweenInfo_new_ret2 = TweenInfo.new(0.35, 8, 0);
            local v64 = os.clock() - 1;

            while task.wait(0.02) and (U ~= nil and U.Parent ~= nil) do
                local UprightCFrame2 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
                local Position = (UprightCFrame2 * CFrame.new(2, 0, -5)).Position;
                local v65 = workspace:Raycast(Position, Vector3.new(0, -3, 0), RockParams);

                if v65 then
                    if os.clock() - v64 >= 0.05 then
                        VFXService.Crater.FlyingRocksPhysics({
                            Amount = 1,
                            SizeMultiplier = 0.7,
                            SpeedMultiplierX = 0.8,
                            SpeedMultiplierY = 1.1,
                            Origin = Position
                        });
                    end;

                    for i = 1, 2 do
                        local v66 = Random_new_ret:NextNumber(0.75, 2.4);
                        local v67 = CFrame.new(v65.Position - vector.create(0, v66 / 4, 0)) * UprightCFrame2.Rotation * CFrame.new(math.random(-3, 3), 0, math.random(-3, 3));
                        local v68 = workspace:Raycast(v67.Position + Vector3.new(0, 2, 0), Vector3.new(0, -3, 0), RockParams);
                        local v69;

                        if v68 then
                            local Part = PartCache:GetPart();

                            if GroundLooks[v68.Material] then
                                Part.Material = GroundLooks[v68.Material].Material;
                                Part.Color = GroundLooks[v68.Material].Color;
                            else
                                Part.Material = v68.Material;
                                Part.Color = v68.Instance.Color;
                            end;

                            Part.Anchored = true;
                            Part.EnableFluidForces = false;
                            Part.CanCollide = true;
                            Part.Massless = true;
                            Part.CanQuery = false;
                            Part.CanTouch = false;
                            Part.CastShadow = true;
                            Part.Transparency = 0;
                            Part.Transparency = 0;
                            Part.Size = Vector3.new(0, 0, 0);
                            Part.CollisionGroup = "Circular Rocks";
                            Part.CFrame = v67;
                            local math_random_ret = math.random(-180, 180);
                            local math_random_ret2 = math.random(-180, 180);
                            Part.Orientation = vector.create(math_random_ret, math_random_ret2, math.random(-180, 180));
                            TweenService:Create(Part, TweenInfo_new_ret, {
                                Size = vector.create(v66, v66, v66)
                            }):Play();
                            local u70 = TweenService:Create(Part, TweenInfo_new_ret2, {
                                Position = Part.Position - Vector3.new(0, 5, 0)
                            });
                            u70.Completed:Once(function() -- Line: 1102
                                -- upvalues: Part (ref), PartCache (ref)
                                Part.CollisionGroup = "Default";
                                PartCache:ReturnPart(Part);
                            end);
                            task.delay(Random_new_ret:NextNumber(3, 5), function() -- Line: 1106
                                -- upvalues: u70 (copy)
                                if u70 ~= nil then
                                    u70:Play();
                                end;
                            end);
                            v69 = i;
                        else
                            v69 = i;
                        end;
                    end;
                end;
            end;
        end);
        VFXService.CreateBind(U, "ShinjiATRocks", function() -- Line: 1113
            -- upvalues: task_spawn_ret (ref), VFXService (ref), u63 (ref)
            pcall(task.cancel, task_spawn_ret);
            task_spawn_ret = nil;
            VFXService.RemoveCameraShake(u63);
        end);
        local v71 = UprightCFrame * CFrame.new(2, 0, -6);
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 3,
            Radius = 2.5,
            SizeMultiplier = 0.8,
            Origin = v71
        });
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 4,
            Radius = 5.4,
            RadiusStep = 0.5,
            SizeMultiplier = 0.9,
            Origin = v71
        });
        VFXService.Crater.FlyingRocksPhysics({
            Amount = 5,
            SizeMultiplier = 0.85,
            SpeedMultiplierY = 1.25,
            SpeedMultiplierX = 0.65,
            Origin = v71.Position
        });
        VFXService.DestroyTile(VFXService.GetTile(v71.Position));
    end,

    ShinjiATFlicker = function(p72) -- Line: 1144, Name: ShinjiATFlicker
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceMap (copy), WorkspaceVFX (copy), GroundLooks (copy), Debris (copy), u1 (ref), u2 (ref)
        local U = p72.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p72.T;
        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v73 = UprightCFrame * CFrame.new(2, -2, 0);
        local Grab = Assets.Particles.Shinji.AntiTeam.Grab;
        VFXService.Highlight({
            Duration = 0.4,
            FadeDirection = "Out",
            InitialFillTransparency = 0,
            Model = U,
            FillColor = Color3.fromRGB(83, 143, 255),
            OutlineColor = Color3.fromRGB(83, 143, 255),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        VFXService.PointLight({
            Duration = 0.25,
            InitialRange = 15,
            EndRange = 8,
            InitialBrightness = 3,
            Parent = U.HumanoidRootPart,
            Color = Color3.fromRGB(83, 143, 255)
        });
        VFXService.Sparks.Emit({
            Direction = "all",
            Amount = 3,
            SpeedMin = 15,
            SpeedMax = 95,
            SpreadAngle = 85,
            Lifetime = 3,
            FadeTime = 0.15,
            Drag = 1.5,
            Bounciness = 1,
            Friction = 0.25,
            MaxBounces = 4,
            MinSpeed = 1.5,
            Origin = v73,
            Gravity = workspace.Gravity * 0.75
        });
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v74 = {
            Segments = 14,
            Thickness = 0.15,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 0.1,
            SearchSamples = 15,
            ArcStrength = 2,
            ArcRandomness = 6,
            ArcDetail = 4,
            Wobble = 3,
            JitterRate = 75,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 0.8,
            DisappearTime = 0.2,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.035,
                Max = 0.05
            },
            RayParams = RaycastParams_new_ret
        };
        local v75 = VFXService.Lightning(v74, U.Torso, U.HumanoidRootPart, 55, 1.25, 0.25);
        local Model = v75.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(96, 133, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0.5;
            Highlight.Parent = Model;
        end;

        v75:Enable();
        local v76 = VFXService.AfterImage.new(U, {
            Rate = 0.08,
            FadeTime = 0.15,
            Transparency = 0.8,
            Jitter = true,
            JitterDuration = 0.3,
            JitterAmplitude = 2,
            JitterFrequency = 500,
            JitterRotation = 6,
            Highlight = true,
            HighlightFillTransparency = 1,
            HighlightOutlineTransparency = 0,
            Color = Color3.fromRGB(83, 143, 255),
            HighlightColor = Color3.fromRGB(83, 143, 255),
            HighlightOutlineColor = Color3.fromRGB(255, 255, 255)
        });
        v76:Burst(3, 0.25);
        v76:Destroy(2);

        if T and T.Parent then
            VFXService.Highlight({
                Duration = 0.3,
                FadeDirection = "Out",
                InitialFillTransparency = 0,
                Model = T,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(255, 255, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            });
        end;

        local v77 = Grab.Shock:Clone();
        v77.Attach.Part0 = U.HumanoidRootPart;
        v77.Parent = WorkspaceVFX;
        local v78 = VFXService.FindGroundPosition(U.HumanoidRootPart.Position);
        local v79;

        if v78 then
            if GroundLooks[v78.Material] then
                v79 = GroundLooks[v78.Material].Sequence;
            else
                v79 = ColorSequence.new(v78.Instance.Color);
            end;
        else
            v79 = nil;
        end;

        local v80 = Grab.Flames:Clone();
        v80.CFrame = v73 * CFrame.new(0, -0.95, 0);
        v80.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v77, v79);
        VFXService.EmitParticlesInInstance(v80);
        Debris.AddItem(v77, 3.5);
        Debris.AddItem(v80, 4);

        if U == u1 or (T == u1 or (UprightCFrame.Position - u2.Position).Magnitude <= 15) then
            VFXService.ShakeCamera(0, 0.25, 18, 0.2, 0.2, 0.2);
        end;
    end,

    ShinjiATStop = function(p81) -- Line: 1304, Name: ShinjiATStop
        -- upvalues: VFXService (copy), u1 (ref), u2 (ref), TweenService (copy), Debris (copy), Assets (copy), WorkspaceVFX (copy), GroundLooks (copy), MeshEmit (copy), WorkspaceMap (copy)
        local U = p81.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "ShinjiATRocks", true);

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 188;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1321
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.5, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 1.5);
            VFXService.ShakeCamera(0, 0.5, 20, 0.25, 0.25, 0.25);
        elseif p81.S then
            VFXService.ShakeCamera(0, 0.5, 20, 0.25, 0.25, 0.25);
        elseif (U.HumanoidRootPart.Position - u2.Position).Magnitude <= 20 then
            VFXService.ShakeCamera(0, 0.4, 15, 0.2, 0.2, 0.2);
        end;

        local Grab = Assets.Particles.Shinji.AntiTeam.Grab;
        local v82 = Grab.Stop:Clone();
        v82.Attach.Part0 = U.HumanoidRootPart;
        v82.Parent = WorkspaceVFX;
        local v83 = VFXService.FindGroundPosition(U.HumanoidRootPart.Position);
        local v84;

        if v83 then
            if GroundLooks[v83.Material] then
                v84 = GroundLooks[v83.Material].Sequence;
            else
                v84 = ColorSequence.new(v83.Instance.Color);
            end;
        else
            v84 = nil;
        end;

        VFXService.EmitParticlesInInstance(v82, v84);
        MeshEmit:GroupEmit(Grab.MeshesAct4.Startup:GetChildren(), VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(0, 0, -1.5));
        Debris.AddItem(v82, 3.5);
        VFXService.Highlight({
            Duration = 0.5,
            FadeDirection = "Out",
            InitialFillTransparency = 0,
            Model = U.HumanoidRootPart,
            FillColor = Color3.fromRGB(255, 255, 255),
            OutlineColor = Color3.fromRGB(255, 255, 255),
            DepthMode = Enum.HighlightDepthMode.Occluded
        });
        task.spawn(function() -- Line: 1374
            -- upvalues: U (copy), VFXService (ref)
            for i = 1, 3 do
                if U == nil or U.Parent == nil then
                    break;
                end;

                VFXService.PointLight({
                    Duration = 0.1,
                    InitialRange = 14,
                    EndRange = 6,
                    InitialBrightness = 4,
                    Parent = U.HumanoidRootPart,
                    Color = Color3.fromRGB(83, 143, 255)
                });
                task.wait(0.1);
                local _ = i;
            end;
        end);
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v85 = {
            Segments = 14,
            Thickness = 0.13,
            DirectionMode = "Random",
            StrictDirection = false,
            MaxDistance = 0.01,
            SearchSamples = 15,
            ArcStrength = 2,
            ArcRandomness = 4,
            ArcDetail = 4,
            Wobble = 3,
            JitterRate = 75,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 0.8,
            DisappearTime = 0.2,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.035,
                Max = 0.05
            },
            RayParams = RaycastParams_new_ret
        };
        local v86 = VFXService.Lightning(v85, U.Torso, U.HumanoidRootPart, 55, 2, 1);
        local Model = v86.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(96, 133, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0.5;
            Highlight.Parent = Model;
        end;

        v86:Enable();
        local v87 = VFXService.AfterImage.new(U, {
            Rate = 0.08,
            FadeTime = 0.3,
            Transparency = 0.8,
            Jitter = true,
            JitterDuration = 0.3,
            JitterAmplitude = 2,
            JitterFrequency = 500,
            JitterRotation = 6,
            Highlight = true,
            HighlightFillTransparency = 1,
            HighlightOutlineTransparency = 0,
            Color = Color3.fromRGB(83, 143, 255),
            HighlightColor = Color3.fromRGB(83, 143, 255),
            HighlightOutlineColor = Color3.fromRGB(255, 255, 255)
        });
        v87:Burst(8, 0.25);
        v87:Destroy(2);
    end,

    ShinjiATThrow = function(p88) -- Line: 1458, Name: ShinjiATThrow
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), GroundLooks (copy), MeshEmit (copy), Debris (copy), WorkspaceMap (copy), u1 (ref), u2 (ref)
        local v89 = p88.C * CFrame.new(0, 0, 5);
        local Grab = Assets.Particles.Shinji.AntiTeam.Grab;
        local v90 = Grab.Throw:Clone();
        v90:PivotTo(v89);
        v90.Parent = WorkspaceVFX;
        local v91 = VFXService.FindGroundPosition(v89.Position);
        local v92;

        if v91 then
            if GroundLooks[v91.Material] then
                v92 = GroundLooks[v91.Material].Sequence;
            else
                v92 = ColorSequence.new(v91.Instance.Color);
            end;
        else
            v92 = nil;
        end;

        VFXService.EmitParticlesInInstance(v90, v92);
        MeshEmit:GroupEmit(Grab.MeshesAct4.Throw:GetChildren(), v89 * CFrame.Angles(0, 1.5707963267948966, 0));
        Debris.AddItem(v90, 4.5);
        VFXService.Sparks.Emit({
            Amount = 5,
            SpeedMin = 15,
            SpeedMax = 95,
            SpreadAngle = 85,
            Lifetime = 3,
            FadeTime = 0.15,
            Drag = 1.5,
            Bounciness = 1,
            Friction = 0.25,
            MaxBounces = 4,
            MinSpeed = 1.5,
            Origin = v89,
            Direction = v89.LookVector,
            Gravity = workspace.Gravity * 0.75
        });
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local v93 = {
            Segments = 14,
            Thickness = 0.24,
            DirectionMode = "Backward",
            StrictDirection = false,
            MaxDistance = 45,
            SearchSamples = 15,
            ArcStrength = 2,
            ArcRandomness = 6,
            ArcDetail = 4,
            Wobble = 3,
            JitterRate = 75,
            PulseSpeed = 50,
            PulseStrength = 2,
            SizePulse = 0.8,
            DisappearTime = 0.2,
            Color = Color3.fromRGB(134, 170, 255),
            SpreadAngle = {
                Min = 0,
                Max = 0
            },
            Life = {
                Min = 0.035,
                Max = 0.05
            },
            RayParams = RaycastParams_new_ret
        };
        local v94 = VFXService.Lightning(v93, v90.Throw.Back, v89.LookVector, 55, 1.5, 0.5);
        local Model = v94.Model;

        if Model.Parent then
            local Highlight = Instance.new("Highlight");
            Highlight.OutlineColor = Color3.fromRGB(96, 133, 255);
            Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
            Highlight.FillTransparency = 1;
            Highlight.OutlineTransparency = 0.5;
            Highlight.Parent = Model;
        end;

        v94:Enable();
        local U = p88.U;
        local T = p88.T;

        if U and U.Parent then
            VFXService.Highlight({
                Duration = 0.4,
                FadeDirection = "Out",
                InitialFillTransparency = 0,
                Model = U,
                FillColor = Color3.fromRGB(83, 143, 255),
                OutlineColor = Color3.fromRGB(83, 143, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            });
            VFXService.PointLight({
                Duration = 0.25,
                InitialRange = 20,
                EndRange = 8,
                InitialBrightness = 3,
                Parent = U.HumanoidRootPart,
                Color = Color3.fromRGB(83, 143, 255)
            });
        end;

        if T and T.Parent then
            VFXService.Highlight({
                Duration = 0.5,
                FadeDirection = "Out",
                InitialFillTransparency = 0,
                Model = T,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(255, 255, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            });
        end;

        if U == u1 or T == u1 then
            VFXService.ShakeCamera(0, 0.5, 25, 0.3, 0.3, 0.3);
        elseif (v89.Position - u2.Position).Magnitude <= 23 then
            VFXService.ShakeCamera(0, 0.35, 21, 0.23, 0.23, 0.23);
        end;

        local v95 = v89 * CFrame.new(0, 0, -7.5);
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 4,
            Radius = 2.1,
            SizeMultiplier = 0.9,
            Origin = v95
        });
        VFXService.Crater.FlyingRocksPhysics({
            Amount = 6,
            SpeedMultiplierY = 0.7,
            SpeedMultiplierX = 0.7,
            SizeMultiplier = 0.85,
            Origin = v95.Position
        });
        VFXService.DestroyTile(VFXService.GetTile(v95.Position));
    end,

    IFH = function(p96) -- Line: 1609, Name: IFH
        local U = p96.U;

        if U == nil or U.Parent == nil then
        end;
    end,

    ATMark = function(p97) -- Line: 1617, Name: ATMark
        -- upvalues: u2 (ref), workspace_CurrentCamera (copy), Assets (copy), TweenService (copy), Debris (copy)
        local U = p97.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local HumanoidRootPart = U:FindFirstChild("HumanoidRootPart");

        if not HumanoidRootPart then
            return;
        end;

        if (HumanoidRootPart.Position - u2.Position).Magnitude <= 80 and not workspace_CurrentCamera:GetAttribute("InCutscene") then
            local TweenInfo_new_ret, _ = TweenInfo.new(0.375, 8, 1);
            local u98 = Assets.Interface.Target:Clone();

            for _, v in u98:QueryDescendants("ImageLabel") do
                local ImageTransparency = v.ImageTransparency;
                v.ImageTransparency = 1;
                TweenService:Create(v, TweenInfo_new_ret, {
                    ImageTransparency = ImageTransparency
                }):Play();
            end;

            u98.Parent = HumanoidRootPart;
            u98.Adornee = HumanoidRootPart;
            task.delay(0.9, function() -- Line: 1638
                -- upvalues: u98 (copy), Debris (ref), TweenService (ref)
                if u98 and u98.Parent then
                    Debris.AddItem(u98, 0.7);
                    local TweenInfo_new_ret2 = TweenInfo.new(0.55, 8, 1);
                    local v99 = {
                        ImageTransparency = 1
                    };

                    for _, v in u98:QueryDescendants("ImageLabel") do
                        TweenService:Create(v, TweenInfo_new_ret2, v99):Play();
                    end;
                end;
            end);
        end;
    end
};