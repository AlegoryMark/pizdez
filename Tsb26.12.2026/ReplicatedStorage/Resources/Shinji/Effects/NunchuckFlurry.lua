-- ModuleScript: NunchuckFlurry
-- Path: ReplicatedStorage/Resources/Shinji/Effects/NunchuckFlurry

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local Sounds = ClientHooks.Sounds;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local TileOverlapParams = ClientHooks.TileOverlapParams;
local GroundLooks = ClientHooks.GroundLooks;
local LocalSettings = ClientHooks.LocalSettings;
local Debris = ClientHooks.Debris;
local PartCache = ClientHooks.PartCache;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local Vermillion = ClientHooks.Vermillion;
local ParticleScheduler = ClientHooks.ParticleScheduler;
local u1 = nil;
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 21
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);
local v55 = {
    ENCB = function(p4) -- Line: 28, Name: ENCB
        -- upvalues: u2 (ref)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyPosition") and child.Name == "NCB" or child:GetAttribute("ShinjiHold") then
                child:Destroy();
            end;
        end;
    end,

    NCBH13 = function(p5) -- Line: 38, Name: NCBH13
        -- upvalues: u1 (ref), u2 (ref), Debris (copy), VFXService (copy), TweenService (copy), Assets (copy), WorkspaceVFX (copy), SFXService (copy), Vermillion (copy)
        local U = p5.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyPosition") and child.Name == "NCB" or child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            if p5.F then
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity:SetAttribute("ShinjiHold", true);
                BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
                BodyVelocity.Parent = u2;
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 110;
                local NumberValue2 = Instance.new("NumberValue");
                NumberValue2.Value = 67;
                local TweenInfo_new_ret = TweenInfo.new(2, 8, 1);
                local v6 = {
                    Value = 0
                };
                task.spawn(function() -- Line: 69
                    -- upvalues: BodyVelocity (copy), NumberValue (copy), VFXService (ref), u2 (ref), NumberValue2 (copy)
                    while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                        local Value = NumberValue.Value;

                        if Value == 0 then
                            break;
                        end;

                        BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * Value + vector.create(0, NumberValue2.Value, 0);
                        task.wait();
                    end;
                end);
                TweenService:Create(NumberValue, TweenInfo_new_ret, v6):Play();
                TweenService:Create(NumberValue2, TweenInfo_new_ret, v6):Play();
            else
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.MaxForce = Vector3.new(0, 120000, 0);
                BodyVelocity.Velocity = Vector3.new(0, 55, 0);
                BodyVelocity.Parent = u2;
                Debris.AddItem(BodyVelocity, 0.2);
            end;

            VFXService.ShakeCamera(0, 0.37, 33, 0.3, 0.3, 0.27);
        end;

        local NunchuckFlurry = Assets.Particles.Shinji.NunchuckFlurry;
        local H = p5.H;
        local v7 = NunchuckFlurry.Miss.S:Clone();
        local v8 = NunchuckFlurry.SP13:Clone();
        v8.Motor.Part0 = U.HumanoidRootPart;
        v7.Parent = U.HumanoidRootPart;
        v8.Parent = WorkspaceVFX;
        local v9;

        if H then
            v9 = NunchuckFlurry.Final:Clone();
            local CFrame2 = U.HumanoidRootPart.CFrame;
            local v10;

            if CFrame2.LookVector.X == 0 and CFrame2.LookVector.Z == 0 then
                v10 = CFrame.new(CFrame2.Position);
            else
                v10 = CFrame.new(CFrame2.Position, CFrame2.Position + vector.create(CFrame2.LookVector.X, 0, CFrame2.LookVector.Z));
            end;

            v9.CFrame = v10 + v10.LookVector * 2.5;
            v9.Parent = WorkspaceVFX;
            SFXService.PlaySoundInInstance(v9, "NunchuckFlurryFinal");
            VFXService.EmitParticlesInInstance(v9);
        else
            v9 = nil;
        end;

        VFXService.EmitParticlesInInstance(v7);
        TweenService:Create(v8.R, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Orientation = Vector3.new(-164.239, 0, 90)
        }):Play();

        for _, v in v8:QueryDescendants("Beam") do
            TweenService:Create(v, TweenInfo.new(0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Width0 = 0,
                Width1 = 0
            }):Play();
        end;

        for _, child in U.Torso:GetChildren() do
            if child:GetAttribute("NCBSpin") then
                for _, child2 in child:GetChildren() do
                    child2.Enabled = false;
                end;

                Debris.AddItem(child, 1.5);
            end;
        end;

        Debris.AddItem(v7, 2.5);
        Debris.AddItem(v8, 1);
        Debris.AddItem(v9, 4);

        if p5.F then
            local HumanoidRootPart = U:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart == nil or HumanoidRootPart.Parent == nil then
                return;
            end;

            local Torso = U:FindFirstChild("Torso");

            if Torso == nil or Torso.Parent == nil then
                return;
            end;

            if U == u1 or p5.V then
                SFXService.PlaySound("NunchuckFlurryFinisher"):AddTag("SFXFadeOnRespawn");
            else
                SFXService.PlaySoundInInstance(HumanoidRootPart, "NunchuckFlurryFinisher");
            end;

            local UprightCFrame = VFXService.GetUprightCFrame(HumanoidRootPart.CFrame);
            local Start = Assets.Particles.Shinji.NunchuckFlurryFinisher.Start;
            local v11 = Start.Start:Clone();
            v11.CFrame = UprightCFrame;
            v11.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v11);
            Vermillion.Meshes.GroupEmit(Start.Meshes:GetChildren(), HumanoidRootPart);
            Debris.AddItem(v11, 3);
            Vermillion.Lighting.PointLight({
                Duration = 0.65,
                InitialRange = 7,
                EndRange = 8,
                InitialBrightness = 14,
                Parent = HumanoidRootPart,
                Color = Color3.fromRGB(71, 120, 255)
            });
            Vermillion.Lighting.HighlightSequence({
                Model = U,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(93, 144, 255)
                    },
                    {
                        Time = 0.13,
                        FillTransparency = 1,
                        OutlineTransparency = 0,
                        OutlineColor = Color3.fromRGB(73, 122, 255)
                    },
                    {
                        Time = 0.23,
                        FillTransparency = 1,
                        OutlineTransparency = 0,
                        OutlineColor = Color3.fromRGB(35, 60, 98)
                    },
                    {
                        Time = 0.3,
                        FillTransparency = 1,
                        OutlineTransparency = 0,
                        OutlineColor = Color3.fromRGB(101, 147, 255)
                    },
                    {
                        Time = 0.6,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        OutlineColor = Color3.fromRGB(97, 158, 255)
                    }
                }
            });
            Vermillion.Special.Lightning.Enable(Torso, {
                DirectionMode = "Random",
                Thickness = 0.45,
                Segments = 8,
                Arc = 1,
                ArcVariance = 5,
                ArcDetail = 9,
                Chaos = 1.5,
                FlickerRate = 25,
                FadeTime = 0.5,
                PulseSpeed = 15,
                PulseStrength = 1,
                SizePulse = 0.5,
                Distance = {
                    Min = 3,
                    Max = 8
                },
                Spread = {
                    Min = 0,
                    Max = 360
                },
                Color = Color3.fromRGB(53, 134, 255),
                Life = {
                    Min = 0.032,
                    Max = 0.15
                },
                Branches = {
                    Count = 1,
                    Length = 0,
                    ThicknessScale = 1,
                    Spread = 100
                },
                Highlight = {
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(155, 200, 255),
                    DepthMode = Enum.HighlightDepthMode.Occluded
                }
            }, 13, 0.5);
        end;
    end,

    NCBF1 = function(p12) -- Line: 206, Name: NCBF1
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), ParticleScheduler (copy)
        local U = p12.U;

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
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 280;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 226
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                local os_clock_ret = os.clock();

                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value + Vector3.new(0, 25, 0);
                    local v13 = os.clock() - os_clock_ret;

                    if v13 >= 2.4 then
                        BodyVelocity:Destroy();

                        return;
                    end;

                    if v13 >= 0.125 then
                        BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
                    end;

                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(2.5, 8, 1), {
                Value = 0
            }):Play();
            VFXService.ShakeCamera(0, 0.45, 25, 0.3, 0.3, 0.3);
            Vermillion.Lighting.Flash({
                InDuration = 0.05,
                OutDuration = 0.3,
                Duration = 0.1,
                Brightness = 0.016,
                Contrast = 0.75,
                Saturation = 0.2,
                Color = Color3.fromRGB(255, 255, 255)
            });
        elseif p12.S then
            VFXService.ShakeCamera(0, 0.45, 25, 0.3, 0.3, 0.3);
            Vermillion.Lighting.Flash({
                InDuration = 0.05,
                OutDuration = 0.3,
                Duration = 0.1,
                Brightness = 0.016,
                Contrast = 0.75,
                Saturation = 0.2,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        require(Assets.Particles.Shinji.Nunchucks).End(U);
        local HumanoidRootPart = U:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart == nil or HumanoidRootPart.Parent == nil then
            return;
        end;

        local Torso = U:FindFirstChild("Torso");

        if Torso == nil or Torso.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(HumanoidRootPart.CFrame);
        local Forward = Assets.Particles.Shinji.NunchuckFlurryFinisher.Forward;
        local v14 = Forward.Grab:Clone();
        v14.CFrame = UprightCFrame;
        v14.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v14);
        Vermillion.Meshes.GroupEmit(Forward.Meshes:GetChildren(), HumanoidRootPart);
        Debris.AddItem(v14, 3);
        Vermillion.Lighting.PointLight({
            Duration = 0.34,
            InitialRange = 22,
            EndRange = 8,
            InitialBrightness = 13,
            Parent = Torso,
            Color = Color3.fromRGB(64, 137, 255)
        });
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(93, 144, 255)
                },
                {
                    Time = 0.1,
                    FillTransparency = 1,
                    OutlineTransparency = 0,
                    OutlineColor = Color3.fromRGB(73, 122, 255)
                },
                {
                    Time = 0.2,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                },
                {
                    Time = 0.3,
                    FillTransparency = 1,
                    OutlineTransparency = 0,
                    OutlineColor = Color3.fromRGB(101, 147, 255)
                },
                {
                    Time = 0.4,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    OutlineColor = Color3.fromRGB(97, 158, 255)
                }
            }
        });
        Vermillion.Special.Lightning.Enable(Torso, {
            DirectionMode = "Random",
            Thickness = 0.45,
            Segments = 8,
            Arc = 1,
            ArcVariance = 5,
            ArcDetail = 9,
            Chaos = 1.5,
            FlickerRate = 25,
            FadeTime = 0.5,
            PulseSpeed = 15,
            PulseStrength = 1,
            SizePulse = 0.5,
            Distance = {
                Min = 8,
                Max = 19
            },
            Spread = {
                Min = 0,
                Max = 360
            },
            Color = Color3.fromRGB(53, 134, 255),
            Life = {
                Min = 0.032,
                Max = 0.15
            },
            Branches = {
                Count = 1,
                Length = 0,
                ThicknessScale = 1,
                Spread = 100
            },
            Highlight = {
                FillTransparency = 0,
                OutlineTransparency = 0,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(155, 200, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 28, 1);
        local u15 = Forward.Aura:Clone();
        u15.Attach.Part0 = HumanoidRootPart;
        u15.Parent = WorkspaceVFX;
        local BezierFollow = u15.BezierFollow;
        local u16 = Forward.Speedlines:Clone();
        u16.Attach.Part0 = HumanoidRootPart;
        u16.Parent = WorkspaceVFX;
        local u17 = {};
        local v18 = TweenService:Create(u15.BezierWeld, TweenInfo.new(2, 8, 1), {
            C0 = u15.BezierWeld.C0 * CFrame.Angles(-1.0471975511965976, 0, 0)
        });
        u17[1] = v18;
        local task_defer_ret = task.defer(function() -- Line: 358
            -- upvalues: Vermillion (ref), BezierFollow (copy), Forward (copy)
            for i = 1, 6 do
                Vermillion.Beziers.ChargeSpiralBezier.Enable({
                    StartHeight = 2,
                    Direction = "random",
                    LockToPart = false,
                    StartScale = 0.7,
                    EndScale = 0,
                    Spin = 60,
                    StartAngle = { 0, 360 },
                    Origin = BezierFollow.CFrame,
                    Target = BezierFollow,
                    Part = Forward.Trail,
                    Amount = { 2, 4 },
                    Distance = { 6, 15 },
                    EndRadius = { 1, 1 },
                    Height = { 20, 27 },
                    Turns = { 0.4, 0.7 },
                    Duration = { 0.15, 0.25 }
                }, 6, 0.3);
                task.wait(0.183333333);
                local _ = i;
            end;
        end);
        v18:Play();
        Debris.AddItem(VFXService.CreateBind(U, "NCBFSpeedlines", function() -- Line: 384
            -- upvalues: u15 (copy), task_defer_ret (ref), ParticleScheduler (ref), Debris (ref), u16 (copy), u17 (copy)
            if u15.Parent then
                u15.Attach:Destroy();
                u15.Anchored = true;
                pcall(task.cancel, task_defer_ret);
                task_defer_ret = nil;

                for _, v in u15:QueryDescendants("ParticleEmitter") do
                    ParticleScheduler.Remove(v);
                end;

                Debris.AddItem(u15, 2);
            end;

            if u16.Parent then
                u16.Attach:Destroy();
                u16.Anchored = true;

                for _, v in u16:QueryDescendants("ParticleEmitter") do
                    ParticleScheduler.Remove(v);
                end;

                for _, v in u17 do
                    if v then
                        v:Cancel();
                    end;
                end;

                Debris.AddItem(u16, 1.5);
            end;
        end), 1.5);
        VFXService.EmitParticlesInInstance(u15);
        VFXService.EmitParticlesInInstance(u16);
        Debris.AddItem(VFXService.AttachLimbTrails(U), 1.5);
        local TweenInfo_new_ret = TweenInfo.new(1, 8, 1);

        for _, v in u16:QueryDescendants("ParticleEmitter") do
            local v19 = TweenService:Create(v, TweenInfo_new_ret, {
                Rate = v.Rate + 10
            });
            table.insert(u17, v19);
            v19:Play();
        end;
    end,

    NCBF2 = function(p20) -- Line: 422, Name: NCBF2
        -- upvalues: u1 (ref), WorkspaceVFX (copy), Debris (copy), Assets (copy), VFXService (copy), Vermillion (copy), u2 (ref), PartCache (copy), TileOverlapParams (copy)
        local U = p20.U;
        local CFrame_new_ret = CFrame.new(p20.P);
        local v21 = CFrame_new_ret * CFrame.new(0, -2.148, 0);

        if U ~= u1 and not p20.S then
            local v22 = nil;

            for _, child in U.HumanoidRootPart:GetChildren() do
                if child:IsA("Sound") and child.Name == "NunchuckFlurryFinisher" then
                    v22 = child;
                    break;
                end;
            end;

            if v22 and v22.Parent then
                local Attachment = Instance.new("Attachment");
                Attachment.WorldCFrame = v21;
                Attachment.Parent = WorkspaceVFX;
                v22.Parent = Attachment;
                Debris.AddItem(Attachment, 6);
            end;
        end;

        local Slam = Assets.Particles.Shinji.NunchuckFlurryFinisher.Slam;
        local v23 = Slam.Slam:Clone();
        v23:PivotTo(v21);
        v23.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v23, VFXService.GetGroundColor(CFrame_new_ret.Position));
        Vermillion.Meshes.GroupEmit(Slam.Meshes:GetChildren(), v21);
        Debris.AddItem(v23, 5.5);

        if p20.S or U == u1 then
            VFXService.ShakeCamera(0, 0.8, 37, 0.6, 0.6, 0.6);

            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;
        elseif (CFrame_new_ret.Position - u2.Position).Magnitude <= 35 then
            VFXService.ShakeCamera(0, 0.6, 25, 0.4, 0.4, 0.4);
        end;

        VFXService.Crater.Presets.SpiralImpact({
            Amount = 4,
            Radius = 2.1,
            Origin = CFrame_new_ret,
            Linger = NumberRange.new(4, 6)
        });
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 9,
            Radius = 10.5,
            RadiusStep = 0.5,
            SizeMultiplier = 1.2,
            Origin = CFrame_new_ret,
            Linger = NumberRange.new(4, 6)
        });
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 9,
            Radius = 18.8,
            RadiusStep = 0.5,
            SizeMultiplier = 1.85,
            Origin = CFrame_new_ret,
            Linger = NumberRange.new(4, 6)
        });
        VFXService.Crater.FlyingRocksPhysics({
            Amount = 14,
            SpeedMultiplierY = 1.35,
            SpeedMultiplierX = 1.1,
            Origin = CFrame_new_ret.Position
        });
        local Part = PartCache:GetPart();
        Part.Anchored = true;
        Part.Transparency = 1;
        Part.Size = Vector3.new(22, 10, 22);
        Part.Massless = true;
        Part.EnableFluidForces = false;
        Part.CastShadow = false;
        Part.CanCollide = false;
        Part.CanQuery = true;
        Part.CFrame = CFrame_new_ret;
        local v24 = { 45, 70 };

        for _, v in workspace:GetPartsInPart(Part, TileOverlapParams) do
            VFXService.DestroyTile(v, v24, nil, nil, nil, false);
        end;

        Part.CanQuery = false;
        PartCache:ReturnPart(Part);

        if U == u1 then
            Vermillion.Lighting.Flash({
                InDuration = 0.05,
                OutDuration = 0.3,
                Duration = 0.1,
                Brightness = 0.016,
                Contrast = 0.75,
                Saturation = 0.2,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        if U and U.Parent then
            local Torso = U:FindFirstChild("Torso");

            if Torso == nil or Torso.Parent == nil then
                return;
            end;

            Vermillion.Lighting.PointLight({
                Duration = 0.76,
                InitialRange = 32,
                EndRange = 22,
                InitialBrightness = 6,
                Parent = Torso,
                Color = Color3.fromRGB(64, 137, 255)
            });
            Vermillion.Special.Lightning.Enable(Torso, {
                DirectionMode = "Up",
                Thickness = 0.8,
                Segments = 8,
                Arc = 2,
                ArcVariance = 2,
                ArcDetail = 3,
                Chaos = 1.5,
                FlickerRate = 25,
                FadeTime = 0.5,
                PulseSpeed = 15,
                PulseStrength = 1,
                SizePulse = 0.5,
                Distance = {
                    Min = 15,
                    Max = 32
                },
                Spread = {
                    Min = 0,
                    Max = 22
                },
                Color = Color3.fromRGB(65, 138, 255),
                Life = {
                    Min = 0.032,
                    Max = 0.23
                },
                Branches = {
                    Count = 1,
                    Length = 0.1,
                    ThicknessScale = 1,
                    Spread = 100
                },
                Highlight = {
                    FillTransparency = 0.15,
                    OutlineTransparency = 0.2,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(155, 200, 255),
                    DepthMode = Enum.HighlightDepthMode.Occluded
                }
            }, 25, 0.4);
        end;
    end,

    Char = function(p25) -- Line: 576, Name: Char
        local T = p25.T;

        if T == nil or T.Parent == nil then
            return;
        end;

        local Color3_fromRGB_ret = Color3.fromRGB();

        for _, descendant in T:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Color = Color3_fromRGB_ret;
            elseif descendant:IsA("Shirt") or (descendant:IsA("Pants") or descendant:IsA("Decal")) then
                descendant:Destroy();
            elseif descendant:IsA("SpecialMesh") then
                descendant.TextureId = "";
            end;
        end;
    end,

    ENCBSpin = function(p26) -- Line: 595, Name: ENCBSpin
        -- upvalues: Debris (copy)
        local U = p26.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        for _, child in U.Torso:GetChildren() do
            if child:GetAttribute("NCBSpin") then
                for _, child2 in child:GetChildren() do
                    child2.Enabled = false;
                end;

                Debris.AddItem(child, 1.5);
            end;
        end;
    end,

    NCBS = function(p27) -- Line: 612, Name: NCBS
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.29, 22, 0.195, 0.195, 0.155);
    end,

    NCB2S = function(p28) -- Line: 618, Name: NCB2S
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.33, 26, 0.2, 0.2, 0.165);
    end,

    NCBVS = function(p29) -- Line: 624, Name: NCBVS
        -- upvalues: SFXService (copy), TweenService (copy), WorkspaceVFX (copy), Sounds (copy), VFXService (copy), Debris (copy), LocalSettings (copy), Assets (copy)
        local U = p29.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u30 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "NunchuckFlurryUser");
        local u31 = TweenService:Create(u30, TweenInfo.new(0.175, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Volume = 0
        });
        u31.Completed:Once(function() -- Line: 633
            -- upvalues: u30 (copy)
            if u30 ~= nil and u30.Parent ~= nil then
                u30:Destroy();
            end;
        end);
        local Part = Instance.new("Part");
        Part.Transparency = 1;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Size = Vector3.new(0, 0, 0);
        local Motor6D = Instance.new("Motor6D");
        Motor6D.Parent = Part;
        Motor6D.C0 = CFrame.new(0, 0, -4);
        Motor6D.Part1 = Part;
        Motor6D.Part0 = U.HumanoidRootPart;
        Part.Parent = WorkspaceVFX;
        local NunchuckFlurryVictim = Sounds.NunchuckFlurryVictim;
        local Sound = Instance.new("Sound");
        local Volume = NunchuckFlurryVictim.Volume;
        Sound:SetAttribute("DefaultVolume", Volume);
        Sound.SoundId = NunchuckFlurryVictim.SoundId;
        Sound.Volume = 0;
        local u32 = TweenService:Create(Sound, TweenInfo.new(0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Volume = 0
        });
        Sound.Parent = Part;
        local u33 = nil;
        local u34 = VFXService.CreateBind(U, "NCBUserSFX", function() -- Line: 649
            -- upvalues: u31 (copy), u32 (copy), Debris (ref), Part (copy), u33 (ref)
            if u31 ~= nil then
                u31:Play();
            end;

            if u32 ~= nil then
                u32:Play();
            end;

            Debris.AddItem(Part, 0.05);

            if u33 ~= nil then
                u33:Disconnect();
            end;

            u33 = nil;
        end);
        u30.Ended:Once(function() -- Line: 658
            -- upvalues: u34 (copy)
            if u34 ~= nil and u34.Parent ~= nil then
                u34:Destroy();
            end;
        end);
        u33 = U.HumanoidRootPart.ChildAdded:Connect(function(p35) -- Line: 664
            -- upvalues: Sound (copy), TweenService (ref), Volume (copy), LocalSettings (ref), u32 (copy)
            if p35:IsA("Configuration") then
                local Name = p35.Name;

                if Name == "NCBUnm" then
                    if Sound ~= nil and Sound.Parent ~= nil then
                        Sound:AddTag("NormalSFX");
                        TweenService:Create(Sound, TweenInfo.new(0), {
                            Volume = Volume * LocalSettings.VolumeMultiplier
                        }):Play();
                    end;
                elseif Name == "NCBNone" and (Sound ~= nil and Sound.Parent ~= nil) then
                    Sound:RemoveTag("NormalSFX");
                    u32:Play();
                end;
            end;
        end);
        Sound:Play();
        u30:Play();
        local Nunchucks = require(Assets.Particles.Shinji.Nunchucks);
        local v36 = Nunchucks.Add(U);
        task.wait(0.1);
        Nunchucks.Show(v36, true);
    end,

    ENCBUS = function(p37) -- Line: 691, Name: ENCBUS
        -- upvalues: VFXService (copy)
        local U = p37.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "NCBUserSFX", true);
    end,

    NCBH = function(p38) -- Line: 701, Name: NCBH
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), TweenService (copy), Debris (copy)
        local Request = p38.Request;
        local U = p38.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            local v39 = Request == "NCBH2" and true or Request == "NCBH10";
            local v40, v41;

            if Request == "NCBH" then
                v40 = 4.25;
                v41 = 1.75;
            else
                v40 = 5;
                v41 = 4;
            end;

            if v39 then
                v40 = 10;
                v41 = 4.75;
            end;

            if Request == "NCBH11" and true or Request == "NCBH12" then
                v40 = 3;
                v41 = 6;
            end;

            local u42 = nil;

            for _, child in u2:GetChildren() do
                if child:IsA("BodyPosition") and child.Name == "NCB" then
                    u42 = child;
                    break;
                end;
            end;

            if u42 == nil or u42.Parent == nil then
                u42 = Instance.new("BodyPosition");
                u42.Name = "NCB";
                u42.D = 22;
                u42.P = 160;
                u42.MaxForce = Vector3.new(100000, 100000, 100000);
                u42.Position = u2.Position;
                u42.Parent = u2;
            end;

            local os_clock_ret = os.clock();
            u42:SetAttribute("Stamp", os_clock_ret);
            task.delay(1.5, function() -- Line: 738
                -- upvalues: u42 (ref), os_clock_ret (copy)
                if u42.Parent and u42:GetAttribute("Stamp") == os_clock_ret then
                    u42:Destroy();
                end;
            end);

            if v39 then
                u42.P = 75;
            else
                u42.P = 160;
            end;

            u42.Position = u2.Position + u2.CFrame.LookVector * v40 + vector.create(0, v41, 0);

            if v39 then
                VFXService.ShakeCamera(0, 0.33, 26, 0.2, 0.2, 0.165);
            else
                VFXService.ShakeCamera(0, 0.29, 22, 0.195, 0.195, 0.155);
            end;
        end;

        local NunchuckFlurry = Assets.Particles.Shinji.NunchuckFlurry;
        local H = p38.H;
        local Configuration = Instance.new("Configuration");

        if H then
            Configuration.Name = "NCBUnm";
        else
            Configuration.Name = "NCBNone";
        end;

        Configuration.Parent = U.HumanoidRootPart;
        Configuration:Destroy();

        if Request == "NCBH9" then
            if H then
                local v43 = NunchuckFlurry.Hit.Impact:Clone();
                v43.Parent = U.HumanoidRootPart;
                VFXService.EmitParticlesInInstance(v43);
                Debris.AddItem(v43, 2);
            end;

            return;
        end;

        local v44 = nil;
        local v45 = nil;
        local v46 = nil;
        local v47 = nil;

        if Request == "NCBH" then
            v44 = NunchuckFlurry.Miss.S:Clone();
            v44.Orientation = Vector3.new(0, 0, -130);
            v46 = NunchuckFlurry.SP:Clone();
            local v48 = NunchuckFlurry.Miss.Spinning:Clone();
            v48.Parent = U.Torso;

            for _, child in v48:GetChildren() do
                child:Emit(2);
            end;

            if H then
                v45 = NunchuckFlurry.Hit.NormalHit1:Clone();
                v45.Orientation = Vector3.new(0, 180, -45);
                v45.Parent = U.HumanoidRootPart;
            end;
        elseif Request == "NCBH2" then
            v44 = NunchuckFlurry.Miss.S:Clone();
            v44.Orientation = Vector3.new(0, 180, 180);
            v46 = NunchuckFlurry.SP2:Clone();

            if H then
                v45 = NunchuckFlurry.Hit.NormalHit1:Clone();
                v45.Parent = U.HumanoidRootPart;
            end;
        elseif Request == "NCBH3" then
            v44 = NunchuckFlurry.Miss.S:Clone();
            v44.Orientation = Vector3.new(0, 180, 90);
            v46 = NunchuckFlurry.SP3:Clone();

            if H then
                v45 = NunchuckFlurry.Hit.NormalHit1:Clone();
                v45.Orientation = Vector3.new(0, 180, 90);
                v45.Parent = U.HumanoidRootPart;
            end;
        elseif Request == "NCBH4" then
            v44 = NunchuckFlurry.Miss.S:Clone();
            v44.Orientation = Vector3.new(0, 0, 90);
            v46 = NunchuckFlurry.SP3:Clone();

            if H then
                v45 = NunchuckFlurry.Hit.NormalHit1:Clone();
                v45.Orientation = Vector3.new(0, 180, 90);
                v45.Parent = U.HumanoidRootPart;
            end;
        elseif Request == "NCBH5" then
            v44 = NunchuckFlurry.Miss.S:Clone();
            v44.Orientation = Vector3.new(0, 0, 55);
            v46 = NunchuckFlurry.SP5:Clone();

            if H then
                v45 = NunchuckFlurry.Hit.NormalHit1:Clone();
                v45.Orientation = Vector3.new(0, 180, -55);
                v45.Parent = U.HumanoidRootPart;
            end;
        elseif Request == "NCBH6" then
            v44 = NunchuckFlurry.Miss.S:Clone();
            v44.Orientation = Vector3.new(0, 0, -90);
            v46 = NunchuckFlurry.SP6:Clone();

            if H then
                v45 = NunchuckFlurry.Hit.NormalHit1:Clone();
                v45.Orientation = Vector3.new(0, 180, 90);
                v45.Parent = U.HumanoidRootPart;
            end;
        elseif Request == "NCBH7" or (Request == "NCBH8" or Request == "NCBH10") then
            v44 = NunchuckFlurry.Miss.S2:Clone();

            if Request == "NCBH10" then
                v46 = NunchuckFlurry.SP10:Clone();
                v47 = Vector3.new(140, 0, 90);

                if H then
                    v45 = NunchuckFlurry.Hit.NormalHit2:Clone();
                    v45.Parent = U.HumanoidRootPart;
                end;
            else
                v46 = NunchuckFlurry.SP7:Clone();
                v47 = Vector3.new(40, 0, 90);

                if H then
                    v45 = NunchuckFlurry.Hit.NormalHit1:Clone();
                    v45.Parent = U.HumanoidRootPart;
                end;
            end;
        elseif Request == "NCBH11" or Request == "NCBH12" then
            v44 = NunchuckFlurry.Miss.S:Clone();

            if Request == "NCBH11" then
                v46 = NunchuckFlurry.SP11:Clone();
            else
                v46 = NunchuckFlurry.SP12:Clone();
            end;

            v47 = Vector3.new(-164.239, 0, 90);

            if H then
                v45 = NunchuckFlurry.Hit.NormalHit1:Clone();
                v45.Position = Vector3.new(0, 0, -5);
                v45.Parent = U.HumanoidRootPart;
            end;
        end;

        v44.Parent = U.HumanoidRootPart;
        v46.Motor.Part0 = U.HumanoidRootPart;
        v46.Parent = WorkspaceVFX;

        if v45 ~= nil and v45.Parent ~= nil then
            VFXService.EmitParticlesInInstance(v45);
        end;

        VFXService.EmitParticlesInInstance(v44);
        TweenService:Create(v46.R, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Orientation = v47 or v46.R.Orientation + Vector3.new(140, 0, 0)
        }):Play();

        for _, v in v46:QueryDescendants("Beam") do
            TweenService:Create(v, TweenInfo.new(0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Width0 = 0,
                Width1 = 0
            }):Play();
        end;

        Debris.AddItem(v44, 3);
        Debris.AddItem(v45, 3);
        Debris.AddItem(v46, 3);
    end,

    NCBCrater = function(p49) -- Line: 884, Name: NCBCrater
        -- upvalues: u1 (ref), VFXService (copy), u2 (ref), Debris (copy), SFXService (copy), Assets (copy), WorkspaceVFX (copy), GroundLooks (copy), TweenService (copy)
        local U = p49.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local S = p49.S;
        VFXService.BindImpact(U, {
            Direction = Vector3.new(0, -1, 0),
            RayLength = U == u1 and 5.4 or 6.85
        }, function(p50) -- Line: 902
            -- upvalues: VFXService (ref), S (copy), U (copy), u1 (ref), u2 (ref), Debris (ref), SFXService (ref), Assets (ref), WorkspaceVFX (ref), GroundLooks (ref), TweenService (ref)
            local Position = p50.Position;
            VFXService.GetTile(Position + Vector3.new(0, 0.5, 0));

            if S == true then
                if U == u1 then
                    local BodyVelocity = Instance.new("BodyVelocity");
                    BodyVelocity.MaxForce = Vector3.new(360000, 360000, 360000);
                    BodyVelocity.Velocity = Vector3.new(0, 60.7, 0);
                    BodyVelocity.Parent = u2;
                    Debris.AddItem(BodyVelocity, 0.2);
                end;

                VFXService.ShakeCamera(0, 0.6, 25, 0.4, 0.4, 0.4);
                SFXService.PlaySoundAtCFrame(CFrame.new(Position), "NunchuckFlurryCrater");
            else
                SFXService.PlaySoundAtCFrame(CFrame.new(Position), "NunchuckFlurryCrater");
            end;

            local v51 = CFrame.new(Position, Position + p50.Normal) * CFrame.Angles(-1.5707963267948966, 0, 0);
            local v52 = -p50.Normal * 10;
            local v53 = Assets.Particles.Core.SmokeImpact.Big:Clone();
            v53:PivotTo(v51);
            v53.Parent = WorkspaceVFX;
            local v54 = Assets.Particles.Core.Impact.Medium:Clone();
            v54.Parent = WorkspaceVFX;
            v54.WorldCFrame = v51;
            VFXService.EmitParticlesInInstance(v53, not GroundLooks[p50.Material] and ColorSequence.new(p50.Instance.Color) or GroundLooks[p50.Material].Sequence);
            VFXService.EmitParticlesInInstance(v54);
            Debris.AddItem(v53, 4.8);
            Debris.AddItem(v54, 3);

            if U and U.Parent then
                local Highlight = Instance.new("Highlight");
                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                local Color3_fromRGB_ret = Color3.fromRGB();
                Highlight.FillColor = Color3_fromRGB_ret;
                Highlight.OutlineColor = Color3_fromRGB_ret;
                Highlight.OutlineTransparency = 0;
                Highlight.FillTransparency = 0;
                Highlight.Parent = U;
                task.delay(0.15, function() -- Line: 946
                    -- upvalues: Highlight (copy), TweenService (ref), Debris (ref)
                    if Highlight and Highlight.Parent then
                        TweenService:Create(Highlight, TweenInfo.new(0.2, 1, 1), {
                            FillTransparency = 1,
                            OutlineTransparency = 1
                        }):Play();
                        TweenService:Create(Highlight, TweenInfo.new(0.3, 1, 1), {
                            OutlineTransparency = 1
                        }):Play();
                        Debris.AddItem(Highlight, 0.32);
                    end;
                end);
            end;

            VFXService.Crater.Presets.SpiralImpact({
                Amount = 4,
                Radius = 2.1,
                Origin = v51,
                Linger = NumberRange.new(4, 6),
                Direction = v52
            });
            VFXService.Crater.Presets.SpiralImpact({
                Amount = 9,
                Radius = 10.5,
                RadiusStep = 0.5,
                SizeMultiplier = 1.2,
                Origin = v51,
                Linger = NumberRange.new(4, 6),
                Direction = v52
            });
            VFXService.Crater.FlyingRocksPhysics({
                Amount = 14,
                SpeedMultiplierY = 1.3,
                SpeedMultiplierX = 0.8,
                Origin = v51.Position,
                Direction = v52
            });
        end);
    end
};
v55["NCBH" .. 2] = v55.NCBH;
v55["NCBH" .. 3] = v55.NCBH;
v55["NCBH" .. 4] = v55.NCBH;
v55["NCBH" .. 5] = v55.NCBH;
v55["NCBH" .. 6] = v55.NCBH;
v55["NCBH" .. 7] = v55.NCBH;
v55["NCBH" .. 8] = v55.NCBH;
v55["NCBH" .. 9] = v55.NCBH;
v55["NCBH" .. 10] = v55.NCBH;
v55["NCBH" .. 11] = v55.NCBH;
v55["NCBH" .. 12] = v55.NCBH;

return v55;