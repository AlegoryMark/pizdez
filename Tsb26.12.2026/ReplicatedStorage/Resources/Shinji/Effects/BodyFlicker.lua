-- ModuleScript: BodyFlicker
-- Path: ReplicatedStorage/Resources/Shinji/Effects/BodyFlicker

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local _ = ClientHooks.RockParams;
local _ = ClientHooks.GroundLooks;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local Vermillion = ClientHooks.Vermillion;
local ParticleScheduler = ClientHooks.ParticleScheduler;
local Random_new_ret = Random.new();
local u1 = nil;
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 19
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);

return {
    BFFC = function(p4) -- Line: 26, Name: BFFC
        -- upvalues: u1 (ref), VFXService (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local U = p4.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        if U == u1 then
            VFXService.ShakeCamera(0, 0.5, 24, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0.1,
                OutDuration = 0.2,
                Brightness = 0,
                Saturation = 0.05,
                Contrast = 0.25,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        local T = p4.T;

        if T and T.Parent then
            Vermillion.Lighting.HighlightSequence({
                Model = T,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(114, 170, 255)
                    },
                    {
                        Time = 0.4,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 255, 255)
                    }
                }
            });

            if T == u1 then
                VFXService.ShakeCamera(0, 0.5, 24, 0.25, 0.25, 0.25);
                Vermillion.Lighting.Flash({
                    InDuration = 0.1,
                    OutDuration = 0.2,
                    Brightness = 0,
                    Saturation = 0.05,
                    Contrast = 0.25,
                    Color = Color3.fromRGB(255, 255, 255)
                });
            end;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v5 = Assets.Particles.Shinji.BodyFlickerFinisher.LastHit.Hit:Clone();
        v5.CFrame = UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1);
        v5.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v5, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        Debris.AddItem(v5, 3.5);
        VFXService.EmitParticlesInInstance(v5, VFXService.GetGroundColor(UprightCFrame.Position));
        Vermillion.Particles.Slow(v5, 0.15, 0, 0.2, 0.05);
        Vermillion.Lighting.PointLight({
            Duration = 0.5,
            InitialRange = 13,
            EndRange = 4,
            InitialBrightness = 3,
            Parent = v5,
            Color = Color3.fromRGB(88, 163, 255)
        });
        Vermillion.Special.Lightning.Enable(v5.Attachment, {
            DirectionMode = "Random",
            Thickness = 0.45,
            Segments = 11,
            Arc = 1,
            ArcVariance = 2,
            ArcDetail = 3,
            Chaos = 1.5,
            FlickerRate = 25,
            FadeTime = 0.5,
            PulseSpeed = 15,
            PulseStrength = 1,
            SizePulse = 0.5,
            Distance = {
                Min = 13,
                Max = 18.5
            },
            Spread = {
                Min = 0,
                Max = 25
            },
            Color = Color3.fromRGB(65, 138, 255),
            Life = {
                Min = 0.032,
                Max = 0.13
            },
            Branches = {
                Count = 1,
                Length = 0.03,
                ThicknessScale = 1,
                Spread = 100
            },
            Highlight = {
                FillTransparency = 0,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(96, 133, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 25, 0.25);
    end,

    BFFL = function(p6) -- Line: 120, Name: BFFL
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), Vermillion (copy), SFXService (copy), u1 (ref)
        local C = p6.C;
        local LastHit = Assets.Particles.Shinji.BodyFlickerFinisher.LastHit;
        local v7 = LastHit.Last:Clone();
        v7:PivotTo(C * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v7.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v7, VFXService.GetGroundColor(C.Position));
        Debris.AddItem(v7, 4);
        Vermillion.Meshes.GroupEmit(LastHit.Mesh:GetChildren(), C);
        Vermillion.Lighting.PointLight({
            Duration = 0.34,
            InitialRange = 13,
            EndRange = 4,
            InitialBrightness = 6,
            Parent = v7.PrimaryPart,
            Color = Color3.fromRGB(88, 163, 255)
        });
        local _ = p6.U;
        local T = p6.T;
        SFXService.PlaySoundAtCFrame(C, "BodyFlickerFinisherFinalHit");

        if T and (T.Parent and T == u1) then
            VFXService.ShakeCamera(0, 0.55, 33, 0.4, 0.4, 0.37);
            Vermillion.Lighting.Flash({
                InDuration = 0.1,
                OutDuration = 0.5,
                Brightness = 0,
                Saturation = 0.1,
                Contrast = 0.5,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        if p6.M then
            VFXService.ShakeCamera(0, 0.55, 33, 0.4, 0.4, 0.37);
            Vermillion.Lighting.Flash({
                InDuration = 0.1,
                OutDuration = 0.5,
                Brightness = 0,
                Saturation = 0.1,
                Contrast = 0.5,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;
    end,

    BFFI = function(p8) -- Line: 175, Name: BFFI
        -- upvalues: VFXService (copy), Assets (copy), SFXService (copy), WorkspaceVFX (copy), Vermillion (copy), u1 (ref), Debris (copy)
        local U = p8.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local Elbow = Assets.Particles.Shinji.BodyFlickerFinisher.Elbow;
        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "BodyFlickerFinisherUser");
        VFXService.DestroyBind(U, "BodyFlickerSound", true);
        local u9 = Elbow.Hit:Clone();
        u9:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        u9.Parent = WorkspaceVFX;
        VFXService.AttachInstance(u9, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        VFXService.EmitParticlesInInstance(u9, VFXService.GetGroundColor(UprightCFrame.Position));
        Vermillion.Meshes.GroupEmit(Elbow.Mesh:GetChildren(), U.HumanoidRootPart);
        Vermillion.Lighting.PointLight({
            Duration = 0.2,
            InitialRange = 11,
            EndRange = 3,
            InitialBrightness = 8,
            Parent = u9.Main,
            Color = Color3.fromRGB(88, 163, 255)
        });

        if U == u1 or p8.V then
            Vermillion.Lighting.Flash({
                InDuration = 0.4,
                OutDuration = 0.2,
                Brightness = -0.05,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(255, 255, 255)
            });
            VFXService.ShakeCamera(0, 0.3, 17, 0.2, 0.2, 0.2);
        end;

        task.delay(0.15, function() -- Line: 215
            -- upvalues: Vermillion (ref), u9 (copy)
            Vermillion.Lighting.PointLight({
                Duration = 0.2,
                InitialRange = 11,
                EndRange = 3,
                InitialBrightness = 8,
                Parent = u9.Main,
                Color = Color3.fromRGB(88, 163, 255)
            });
        end);
        Vermillion.Special.Lightning.Enable(u9.Main.Attachment, {
            DirectionMode = "Random",
            Thickness = 0.45,
            Segments = 11,
            Arc = 1,
            ArcVariance = 2,
            ArcDetail = 3,
            Chaos = 1.5,
            FlickerRate = 25,
            FadeTime = 0.5,
            PulseSpeed = 15,
            PulseStrength = 1,
            SizePulse = 0.5,
            Distance = {
                Min = 8,
                Max = 13
            },
            Spread = {
                Min = 0,
                Max = 25
            },
            Color = Color3.fromRGB(65, 138, 255),
            Life = {
                Min = 0.032,
                Max = 0.13
            },
            Branches = {
                Count = 1,
                Length = 0.03,
                ThicknessScale = 1,
                Spread = 100
            },
            Highlight = {
                FillTransparency = 0,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(96, 133, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 25, 0.25);
        Debris.AddItem(u9, 3);
    end,

    BFFBE = function(p10) -- Line: 262, Name: BFFBE
        -- upvalues: VFXService (copy), u1 (ref), u2 (ref), TweenService (copy), Debris (copy)
        local U = p10.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Configuration = Instance.new("Configuration");
        Configuration.Name = "EndBFFBarrage";
        Configuration.Parent = U;
        Configuration:Destroy();
        VFXService.DestroyBind(U, { "BFFB1", "BFFB2" }, true);

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 80;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 283
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.95);
            VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
        end;
    end,

    BFFBS = function(p11) -- Line: 296, Name: BFFBS
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), Vermillion (copy), u1 (ref), u2 (ref), TweenService (copy), Debris (copy), ParticleScheduler (copy)
        local U = p11.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p11.T;
        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local u12 = nil;
        local Barrage = Assets.Particles.Shinji.BodyFlickerFinisher.Barrage;
        local u13 = Barrage.Barrage1:Clone();
        u13.CFrame = UprightCFrame * CFrame.new(0, 0.322756529, -2.52954102, -1, 0, 0, 0, 1, 0, 0, 0, -1);
        u13.Parent = WorkspaceVFX;
        VFXService.AttachInstance(u13, U.HumanoidRootPart, CFrame.new(0, 0.322756529, -2.52954102, -1, 0, 0, 0, 1, 0, 0, 0, -1));
        local u14 = nil;

        local function Highlight() -- Line: 315
            -- upvalues: T (copy), Vermillion (ref), u14 (ref), u13 (copy), u12 (ref), U (copy), u1 (ref)
            if T and T.Parent then
                Vermillion.Lighting.HighlightSequence({
                    Model = T,
                    Keyframes = {
                        {
                            Time = 0,
                            FillTransparency = 0,
                            OutlineTransparency = 0,
                            FillColor = Color3.fromRGB(255, 255, 255),
                            OutlineColor = Color3.fromRGB(114, 170, 255)
                        },
                        {
                            Time = 0.1,
                            FillTransparency = 1,
                            OutlineTransparency = 1,
                            FillColor = Color3.fromRGB(255, 255, 255),
                            OutlineColor = Color3.fromRGB(255, 255, 255)
                        }
                    }
                });
                local v15 = not u14 and T:FindFirstChild("Torso");

                if v15 then
                    Vermillion.Special.Lightning.Enable(v15, {
                        DirectionMode = "Random",
                        Thickness = 0.35,
                        Segments = 11,
                        Arc = 1,
                        ArcVariance = 2,
                        ArcDetail = 3,
                        Chaos = 1.5,
                        FlickerRate = 25,
                        FadeTime = 0.5,
                        PulseSpeed = 15,
                        PulseStrength = 1,
                        SizePulse = 0.5,
                        Distance = {
                            Min = 8,
                            Max = 12
                        },
                        Spread = {
                            Min = 0,
                            Max = 25
                        },
                        Color = Color3.fromRGB(65, 138, 255),
                        Life = {
                            Min = 0.032,
                            Max = 0.067
                        },
                        Branches = {
                            Count = 1,
                            Length = 0.03,
                            ThicknessScale = 1,
                            Spread = 100
                        },
                        Highlight = {
                            FillTransparency = 0,
                            OutlineTransparency = 0.2,
                            FillColor = Color3.fromRGB(255, 255, 255),
                            OutlineColor = Color3.fromRGB(96, 133, 255),
                            DepthMode = Enum.HighlightDepthMode.Occluded
                        }
                    }, 35, 0.76);
                end;
            end;

            if u14 then
                Vermillion.Lighting.PointLight({
                    Duration = 0.2,
                    InitialRange = 11,
                    EndRange = 11,
                    InitialBrightness = 7,
                    Parent = u12,
                    Color = Color3.fromRGB(58, 143, 255)
                });
            else
                Vermillion.Lighting.PointLight({
                    Duration = 0.2,
                    InitialRange = 11,
                    EndRange = 11,
                    InitialBrightness = 7,
                    Parent = u13,
                    Color = Color3.fromRGB(58, 143, 255)
                });
            end;

            if U == u1 or T == u1 then
                Vermillion.Lighting.Flash({
                    InDuration = 0,
                    OutDuration = 0.25,
                    Brightness = 0,
                    Saturation = 0.0275,
                    Contrast = 0.065,
                    Color = Color3.fromRGB(243, 245, 255)
                });
            end;
        end;

        local u16 = nil;

        if U == u1 then
            u16 = VFXService.ShakeCamera(0, 14, 26, 0.05, 0.05, 0.05);

            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 140;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 403
                -- upvalues: BodyVelocity (copy), u14 (ref), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    if u14 then
                        BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * 60;
                    else
                        BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    end;

                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 42
            }):Play();
            Debris.AddItem(BodyVelocity, 2);
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
        elseif T == u1 then
            u16 = VFXService.ShakeCamera(0, 14, 26, 0.05, 0.05, 0.05);
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
        end;

        VFXService.EmitParticlesInInstance(u13, VFXService.GetGroundColor(UprightCFrame.Position));
        local u17 = Vermillion.Meshes.GroupEmit(Barrage.Mesh.Barrage:GetChildren(), u13);
        local u18 = nil;
        local u19 = nil;
        local u21 = VFXService.CreateBind(U, "BFFB1", function() -- Line: 427
            -- upvalues: u13 (copy), VFXService (ref), ParticleScheduler (ref), Debris (ref), u17 (copy), U (copy), u18 (ref), UprightCFrame (ref), u12 (ref), Barrage (copy), WorkspaceVFX (ref), u14 (ref), Vermillion (ref), u19 (ref), u16 (ref), u1 (ref), T (copy), Highlight (copy)
            if u13.Parent then
                VFXService.UnattachInstance(u13);

                for _, v in u13:QueryDescendants("ParticleEmitter") do
                    ParticleScheduler.Remove(v);
                end;

                Debris.AddItem(u13, 2);
            end;

            for _, v in u17 do
                v:Destroy();
            end;

            if U and (U.Parent and u18) then
                if u18 ~= nil then
                    u18:Disconnect();
                end;

                u18 = nil;
                UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
                u12 = Barrage.Barrage2:Clone();
                u12.CFrame = UprightCFrame * CFrame.new(0, 0.322756529, -4.03955078, -1, 0, 0, 0, 1, 0, 0, 0, -1);
                u12.Parent = WorkspaceVFX;
                VFXService.AttachInstance(u12, U.HumanoidRootPart, CFrame.new(0, 0.322756529, -4.03955078, -1, 0, 0, 0, 1, 0, 0, 0, -1));
                u14 = true;
                VFXService.EmitParticlesInInstance(u12, VFXService.GetGroundColor(UprightCFrame.Position));
                local u20 = Vermillion.Meshes.GroupEmit(Barrage.Mesh.Barrage:GetChildren(), u12);
                u19 = VFXService.CreateBind(U, "BFFB2", function() -- Line: 450
                    -- upvalues: u12 (ref), VFXService (ref), ParticleScheduler (ref), Debris (ref), u20 (copy), u16 (ref)
                    if u12.Parent then
                        VFXService.UnattachInstance(u12);

                        for _, v in u12:QueryDescendants("ParticleEmitter") do
                            ParticleScheduler.Remove(v);
                        end;

                        Debris.AddItem(u12, 2);
                    end;

                    for _, v in u20 do
                        v:Destroy();
                    end;

                    VFXService.RemoveCameraShake(u16);
                end);

                if U == u1 or T == u1 then
                    VFXService.RemoveCameraShake(u16);
                    task.defer(function() -- Line: 464
                        -- upvalues: u19 (ref), u16 (ref), VFXService (ref)
                        if u19.Parent then
                            u16 = VFXService.ShakeCamera(0, 14, 31, 0.08, 0.08, 0.08);
                        end;
                    end);
                end;

                task.spawn(function() -- Line: 471
                    -- upvalues: U (ref), u19 (ref), Highlight (ref)
                    for i = 1, 8 do
                        if not (U.Parent and u19.Parent) then
                            break;
                        end;

                        Highlight();
                        task.wait(0.08);
                        local _ = i;
                    end;
                end);
            end;

            VFXService.RemoveCameraShake(u16);
        end);
        Debris.AddItem(u21, 0.25);
        u18 = U.ChildAdded:Connect(function(p22) -- Line: 485
            -- upvalues: u18 (ref), u21 (copy), u19 (ref)
            if p22:IsA("Configuration") and p22.Name == "EndBFFBarrage" then
                if u18 ~= nil then
                    u18:Disconnect();
                end;

                u18 = nil;

                if u21 and u21.Parent then
                    u21:Destroy();
                end;

                if u19 and u19.Parent then
                    u19:Destroy();
                end;
            end;
        end);
        task.spawn(function() -- Line: 496
            -- upvalues: U (copy), u21 (copy), Highlight (copy)
            for i = 1, 5 do
                if not (U.Parent and u21.Parent) then
                    break;
                end;

                Highlight();
                task.wait(0.08);
                local _ = i;
            end;
        end);
    end,

    BFFTP1 = function(p23) -- Line: 506, Name: BFFTP1
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), Vermillion (copy)
        local U = p23.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v24 = Assets.Particles.Shinji.BodyFlickerFinisher.Speedblitz.Flashstep:Clone();
        v24.CFrame = UprightCFrame * CFrame.new(-6.55499268, 4.73799992, -9.16000366, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1);
        v24.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v24);
        Debris.AddItem(v24, 2);
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = -1.5,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                },
                {
                    Time = 0.15,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                }
            }
        });
    end,

    BFFTP2 = function(p25) -- Line: 529, Name: BFFTP2
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), Vermillion (copy)
        local U = p25.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p25.T;

        if T == nil or T.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v26 = Assets.Particles.Shinji.BodyFlickerFinisher.Speedblitz.Flashstep:Clone();
        v26.CFrame = UprightCFrame * CFrame.new(4.73300171, -0.453999996, -13.4129944, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1);
        v26.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v26);
        Debris.AddItem(v26, 2);
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = -1.5,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                },
                {
                    Time = 0.15,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                }
            }
        });
    end,

    BFFTP3 = function(p27) -- Line: 557, Name: BFFTP3
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), Vermillion (copy)
        local U = p27.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p27.T;

        if T == nil or T.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v28 = Assets.Particles.Shinji.BodyFlickerFinisher.Speedblitz.Flashstep:Clone();
        v28.CFrame = UprightCFrame * CFrame.new(0.413009644, 1.95300007, -10.6759949, -1, 0, -1.50995803e-7, 0, 1, 0, 1.50995803e-7, 0, -1);
        v28.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v28);
        Debris.AddItem(v28, 2);
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                },
                {
                    Time = 0.3,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                }
            }
        });
    end,

    BFFTP4 = function(p29) -- Line: 585, Name: BFFTP4
        -- upvalues: VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), Vermillion (copy)
        local U = p29.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p29.T;

        if T == nil or T.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local FastHits = Assets.Particles.Shinji.BodyFlickerFinisher.FastHits;
        local v30 = Assets.Particles.Shinji.BodyFlickerFinisher.Speedblitz.Flashstep:Clone();
        v30.CFrame = UprightCFrame * CFrame.new(-5.5586853, -1.12317443, -5.69799805, -1, 0, 0, 0, 1, 0, 0, 0, -1);
        v30.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v30);
        Debris.AddItem(v30, 2);
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(0, 0, 0),
                    OutlineColor = Color3.fromRGB(0, 0, 0)
                },
                {
                    Time = 0.1,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(0, 0, 0),
                    OutlineColor = Color3.fromRGB(0, 0, 0)
                }
            }
        });
        local v31 = FastHits.Beam:Clone();
        v31.CFrame = UprightCFrame * CFrame.new(2.89189148, -2.93304968, -4.17819214, -1, 0, 0, 0, 1, 0, 0, 0, -1);
        local v32 = FastHits.Spin:Clone();
        v32.CFrame = UprightCFrame * CFrame.new(
            -1.25506592,
            -0.0964591503,
            -1.37121582,
            -0.984807789,
            -0.172987431,
            -0.0151344342,
            -0.173648208,
            0.981060326,
            0.0858316272,
            0,
            0.0871557295,
            -0.99619472
        );
        v31.Parent = WorkspaceVFX;
        v32.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v31, U.HumanoidRootPart, CFrame.new(2.89189148, -2.93304968, -4.17819214, -1, 0, 0, 0, 1, 0, 0, 0, -1));
        VFXService.AttachInstance(v32, U.HumanoidRootPart, CFrame.new(
            -1.25506592,
            -0.0964591503,
            -1.37121582,
            -0.984807789,
            -0.172987431,
            -0.0151344342,
            -0.173648208,
            0.981060326,
            0.0858316272,
            0,
            0.0871557295,
            -0.99619472
        ));
        Vermillion.Beams.Sequence(v31, { {
                Time = 0,
                Transparency = 0.1,
                Width1 = 2,
                Width0 = 7,
                TextureSpeed = 6
            }, {
                Time = 0.34,
                Transparency = 0.34,
                Width1 = 2,
                Width0 = 5,
                TextureSpeed = 2
            }, {
                Time = 0.6,
                Transparency = 1,
                Width1 = 2,
                Width0 = 3,
                TextureSpeed = 0.6
            } });
        Vermillion.Beams.Sequence(v32, { {
                Time = 0,
                Transparency = 0.1,
                Width1 = 2,
                Width0 = 7,
                TextureSpeed = 7
            }, {
                Time = 0.2,
                Transparency = 0.34,
                Width1 = 2,
                Width0 = 5,
                TextureSpeed = 4
            }, {
                Time = 0.4,
                Transparency = 1,
                Width1 = 2,
                Width0 = 3,
                TextureSpeed = 3
            } });
        Debris.AddItem(v31, 3);
        Debris.AddItem(v32, 3);
        local v33 = U:FindFirstChild("Left Leg");

        if v33 then
            local v34 = FastHits.Glint:Clone();
            v34.Parent = v33;
            VFXService.EmitParticlesInInstance(v34);
            Debris.AddItem(v34, 2);
        end;
    end,

    BFF1 = function(p35) -- Line: 645, Name: BFF1
        -- upvalues: VFXService (copy), Assets (copy), u1 (ref), u2 (ref), TweenService (copy), Debris (copy), Vermillion (copy), WorkspaceVFX (copy)
        local U = p35.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local Elbow = Assets.Particles.Shinji.BodyFlickerFinisher.Elbow;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 100;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 663
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.95);
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.25,
                Brightness = 0.01,
                Saturation = 0.1,
                Contrast = 0.3,
                Color = Color3.fromRGB(189, 221, 255)
            });
        elseif p35.V then
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.25,
                Brightness = 0.01,
                Saturation = 0.1,
                Contrast = 0.3,
                Color = Color3.fromRGB(189, 221, 255)
            });
        end;

        local v36 = Elbow.Release:Clone();
        v36:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v36.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v36, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        local Wind = v36.Wind;
        Vermillion.Tweens.Quick(Wind, {
            CFrame = Wind.CFrame * CFrame.new(0, 0, -1) * CFrame.Angles(0, 0, 0)
        }, 0.45);
        Vermillion.Beams.Sequence(Wind, { {
                Time = 0,
                Transparency = 0.1,
                Width1 = 4,
                Width0 = 18,
                TextureSpeed = 6
            }, {
                Time = 0.2,
                Transparency = 0.34,
                Width1 = 3,
                Width0 = 15,
                TextureSpeed = 4
            }, {
                Time = 0.4,
                Transparency = 1,
                Width1 = 3,
                Width0 = 12,
                TextureSpeed = 0.43
            } });
        Vermillion.Lighting.PointLight({
            Duration = 0.25,
            InitialRange = 11,
            EndRange = 3,
            InitialBrightness = 11,
            Parent = v36.Main,
            Color = Color3.fromRGB(88, 163, 255)
        });
        Debris.AddItem(v36, 4);
    end,

    BFF2 = function(p37) -- Line: 720, Name: BFF2
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p37.U;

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
            NumberValue.Value = 80;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 735
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.95);
            VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.8,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(255, 255, 255)
            });
        elseif p37.V then
            VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.8,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v38 = Assets.Particles.Shinji.BodyFlickerFinisher.Speedblitz.Hit:Clone();
        v38:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v38.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v38, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        VFXService.EmitParticlesInInstance(v38);
        Vermillion.Lighting.PointLight({
            Duration = 0.6,
            InitialRange = 7,
            EndRange = 4,
            InitialBrightness = 10,
            Parent = v38.Main,
            Color = Color3.fromRGB(88, 163, 255)
        });
        Debris.AddItem(v38, 2.5);
    end,

    BFF3 = function(p39) -- Line: 784, Name: BFF3
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p39.U;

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
            NumberValue.Value = 80;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 799
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.95);
            VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.8,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(255, 255, 255)
            });
        elseif p39.V then
            VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.8,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v40 = Assets.Particles.Shinji.BodyFlickerFinisher.Speedblitz2.Hit:Clone();
        v40:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v40.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v40, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        VFXService.EmitParticlesInInstance(v40);
        Vermillion.Lighting.PointLight({
            Duration = 0.6,
            InitialRange = 7,
            EndRange = 4,
            InitialBrightness = 6,
            Parent = v40.Main,
            Color = Color3.fromRGB(88, 163, 255)
        });
        Debris.AddItem(v40, 2.5);
    end,

    BFF4 = function(p41) -- Line: 848, Name: BFF4
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p41.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p41.T;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 100;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 865
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.95);
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.8,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(255, 255, 255)
            });
        elseif T == u1 then
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.8,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);

        if T and T.Parent then
            Vermillion.Lighting.HighlightSequence({
                Model = T,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(114, 170, 255)
                    },
                    {
                        Time = 0.4,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 255, 255)
                    }
                }
            });
        end;

        local Strike = Assets.Particles.Shinji.BodyFlickerFinisher.Strike;
        local v42 = Strike.Hit:Clone();
        v42:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v42.Parent = WorkspaceVFX;
        Debris.AddItem(v42, 2.5);
        VFXService.AttachInstance(v42, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        VFXService.EmitParticlesInInstance(v42);
        Vermillion.Particles.Slow(v42, 0.15, 0.02, 0.1, 0.05);
        Vermillion.Meshes.GroupEmit(Strike.Mesh:GetChildren(), U.HumanoidRootPart);
        Vermillion.Lighting.PointLight({
            Duration = 0.5,
            InitialRange = 13,
            EndRange = 4,
            InitialBrightness = 12,
            Parent = v42.Main,
            Color = Color3.fromRGB(88, 163, 255)
        });
        Vermillion.Special.Lightning.Enable(v42.Main.Attachment, {
            DirectionMode = "Random",
            Thickness = 0.45,
            Segments = 11,
            Arc = 1,
            ArcVariance = 2,
            ArcDetail = 3,
            Chaos = 1.5,
            FlickerRate = 25,
            FadeTime = 0.5,
            PulseSpeed = 15,
            PulseStrength = 1,
            SizePulse = 0.5,
            Distance = {
                Min = 13,
                Max = 19
            },
            Spread = {
                Min = 0,
                Max = 25
            },
            Color = Color3.fromRGB(65, 138, 255),
            Life = {
                Min = 0.032,
                Max = 0.13
            },
            Branches = {
                Count = 1,
                Length = 0.03,
                ThicknessScale = 1,
                Spread = 100
            },
            Highlight = {
                FillTransparency = 0,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(96, 133, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 25, 0.25);
        local v43 = U:FindFirstChild("Right Arm");

        if v43 then
            local v44 = Strike.Glint:Clone();
            v44.Parent = v43;
            VFXService.EmitParticlesInInstance(v44);
            Debris.AddItem(v44, 2);
        end;
    end,

    BFF5 = function(p45) -- Line: 967, Name: BFF5
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p45.U;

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
            NumberValue.Value = 100;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 982
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.65, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 1.65);
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v46 = Assets.Particles.Shinji.BodyFlickerFinisher.Strike.HitAfter:Clone();
        v46:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v46.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v46, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        VFXService.EmitParticlesInInstance(v46, VFXService.GetGroundColor(UprightCFrame.Position));
        Debris.AddItem(v46, 3);
    end,

    BFF6 = function(p47) -- Line: 1003, Name: BFF6
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p47.U;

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
            NumberValue.Value = 80;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1018
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.95);
            VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.6,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(243, 245, 255)
            });
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local FastHits = Assets.Particles.Shinji.BodyFlickerFinisher.FastHits;
        local v48 = FastHits.Hit1:Clone();
        v48:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v48.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v48, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        Debris.AddItem(v48, 2.5);
        VFXService.EmitParticlesInInstance(v48, VFXService.GetGroundColor(UprightCFrame.Position));
        Vermillion.Special.Lightning.Enable(v48.Attachment, {
            DirectionMode = "Random",
            Thickness = 0.45,
            Segments = 11,
            Arc = 1,
            ArcVariance = 2,
            ArcDetail = 3,
            Chaos = 1.5,
            FlickerRate = 25,
            FadeTime = 0.5,
            PulseSpeed = 15,
            PulseStrength = 1,
            SizePulse = 0.5,
            Distance = {
                Min = 8,
                Max = 13
            },
            Spread = {
                Min = 0,
                Max = 25
            },
            Color = Color3.fromRGB(65, 138, 255),
            Life = {
                Min = 0.032,
                Max = 0.067
            },
            Branches = {
                Count = 1,
                Length = 0.03,
                ThicknessScale = 1,
                Spread = 100
            },
            Highlight = {
                FillTransparency = 0,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(96, 133, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 35, 0.26);
        local T = p47.T;

        if T and T.Parent then
            Vermillion.Lighting.HighlightSequence({
                Model = T,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(114, 170, 255)
                    },
                    {
                        Time = 0.1,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 255, 255)
                    }
                }
            });
            Vermillion.Meshes.GroupEmit(FastHits.Mesh:GetChildren(), T.HumanoidRootPart);

            if T == u1 then
                Vermillion.Lighting.Flash({
                    InDuration = 0,
                    OutDuration = 0.6,
                    Brightness = 0,
                    Saturation = 0.065,
                    Contrast = 0.3,
                    Color = Color3.fromRGB(243, 245, 255)
                });
                VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            end;
        end;

        Vermillion.Lighting.PointLight({
            Duration = 0.2,
            InitialRange = 9,
            EndRange = 6,
            InitialBrightness = 9,
            Parent = v48.Attachment,
            Color = Color3.fromRGB(58, 143, 255)
        });
    end,

    BFF7 = function(p49) -- Line: 1112, Name: BFF7
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p49.U;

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
            NumberValue.Value = 80;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1127
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.95);
            VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.6,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(243, 245, 255)
            });
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v50 = Assets.Particles.Shinji.BodyFlickerFinisher.FastHits.Hit2:Clone();
        v50:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v50.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v50, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        Debris.AddItem(v50, 2.5);
        VFXService.EmitParticlesInInstance(v50, VFXService.GetGroundColor(UprightCFrame.Position));
        local T = p49.T;

        if T and T.Parent then
            Vermillion.Lighting.HighlightSequence({
                Model = T,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(114, 170, 255)
                    },
                    {
                        Time = 0.1,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 255, 255)
                    }
                }
            });

            if T == u1 then
                Vermillion.Lighting.Flash({
                    InDuration = 0,
                    OutDuration = 0.6,
                    Brightness = 0,
                    Saturation = 0.065,
                    Contrast = 0.3,
                    Color = Color3.fromRGB(243, 245, 255)
                });
                VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            end;
        end;

        Vermillion.Lighting.PointLight({
            Duration = 0.2,
            InitialRange = 9,
            EndRange = 6,
            InitialBrightness = 9,
            Parent = v50.Attachment,
            Color = Color3.fromRGB(58, 143, 255)
        });
    end,

    BFF8 = function(p51) -- Line: 1187, Name: BFF8
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p51.U;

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
            NumberValue.Value = 80;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1202
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 0.95);
            VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.6,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(243, 245, 255)
            });
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v52 = Assets.Particles.Shinji.BodyFlickerFinisher.FastHits.Hit3:Clone();
        v52:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v52.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v52, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        Debris.AddItem(v52, 2.5);
        VFXService.EmitParticlesInInstance(v52, VFXService.GetGroundColor(UprightCFrame.Position));
        local T = p51.T;

        if T and T.Parent then
            Vermillion.Lighting.HighlightSequence({
                Model = T,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(114, 170, 255)
                    },
                    {
                        Time = 0.1,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 255, 255)
                    }
                }
            });

            if T == u1 then
                Vermillion.Lighting.Flash({
                    InDuration = 0,
                    OutDuration = 0.6,
                    Brightness = 0,
                    Saturation = 0.065,
                    Contrast = 0.3,
                    Color = Color3.fromRGB(243, 245, 255)
                });
                VFXService.ShakeCamera(0, 0.3, 14, 0.25, 0.25, 0.25);
            end;
        end;

        Vermillion.Lighting.PointLight({
            Duration = 0.2,
            InitialRange = 9,
            EndRange = 6,
            InitialBrightness = 9,
            Parent = v52.Attachment,
            Color = Color3.fromRGB(58, 143, 255)
        });
    end,

    BFF9 = function(p53) -- Line: 1262, Name: BFF9
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p53.U;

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
            NumberValue.Value = 155;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1277
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.65, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 1.65);
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.6,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(243, 245, 255)
            });
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v54 = Assets.Particles.Shinji.BodyFlickerFinisher.FastHits.Hit4:Clone();
        v54:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v54.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v54, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        Debris.AddItem(v54, 2.5);
        VFXService.EmitParticlesInInstance(v54, VFXService.GetGroundColor(UprightCFrame.Position));
        local T = p53.T;

        if T and T.Parent then
            Vermillion.Lighting.HighlightSequence({
                Model = T,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(114, 170, 255)
                    },
                    {
                        Time = 0.1,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 255, 255)
                    }
                }
            });

            if T == u1 then
                Vermillion.Lighting.Flash({
                    InDuration = 0,
                    OutDuration = 0.6,
                    Brightness = 0,
                    Saturation = 0.065,
                    Contrast = 0.3,
                    Color = Color3.fromRGB(243, 245, 255)
                });
                VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
            end;
        end;

        Vermillion.Lighting.PointLight({
            Duration = 0.2,
            InitialRange = 9,
            EndRange = 6,
            InitialBrightness = 9,
            Parent = v54.Attachment,
            Color = Color3.fromRGB(58, 143, 255)
        });
    end,

    BFF10 = function(p55) -- Line: 1337, Name: BFF10
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy)
        local U = p55.U;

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
            NumberValue.Value = 145;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 1352
                -- upvalues: BodyVelocity (copy), VFXService (ref), u2 (ref), NumberValue (copy)
                while BodyVelocity and BodyVelocity.Parent do
                    BodyVelocity.Velocity = VFXService.GetUprightCFrame(u2.CFrame).LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.25, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 1.25);
            VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.8,
                Brightness = 0,
                Saturation = 0.065,
                Contrast = 0.3,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local v56 = Assets.Particles.Shinji.BodyFlickerFinisher.Kick:Clone();
        v56:PivotTo(UprightCFrame * CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        v56.Parent = WorkspaceVFX;
        VFXService.AttachInstance(v56, U.HumanoidRootPart, CFrame.new(0, 0, 0, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1));
        Debris.AddItem(v56, 3);
        VFXService.EmitParticlesInInstance(v56, VFXService.GetGroundColor(UprightCFrame.Position));
        Vermillion.Particles.Slow(v56, 0.15, 0.02, 0.1, 0.05);
        local T = p55.T;

        if T and T.Parent then
            Vermillion.Lighting.HighlightSequence({
                Model = T,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(114, 170, 255)
                    },
                    {
                        Time = 0.4,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 255, 255)
                    }
                }
            });

            if T == u1 then
                Vermillion.Lighting.Flash({
                    InDuration = 0,
                    OutDuration = 0.8,
                    Brightness = 0,
                    Saturation = 0.065,
                    Contrast = 0.3,
                    Color = Color3.fromRGB(255, 255, 255)
                });
                VFXService.ShakeCamera(0, 0.3, 18, 0.25, 0.25, 0.25);
            end;
        end;

        Vermillion.Special.Lightning.Enable(v56.Attachment, {
            DirectionMode = "Random",
            Thickness = 0.45,
            Segments = 11,
            Arc = 1,
            ArcVariance = 2,
            ArcDetail = 3,
            Chaos = 1.5,
            FlickerRate = 25,
            FadeTime = 0.5,
            PulseSpeed = 15,
            PulseStrength = 1,
            SizePulse = 0.5,
            Distance = {
                Min = 13,
                Max = 17.5
            },
            Spread = {
                Min = 0,
                Max = 25
            },
            Color = Color3.fromRGB(65, 138, 255),
            Life = {
                Min = 0.032,
                Max = 0.13
            },
            Branches = {
                Count = 1,
                Length = 0.03,
                ThicknessScale = 1,
                Spread = 100
            },
            Highlight = {
                FillTransparency = 0,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(96, 133, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 25, 0.25);
        Vermillion.Lighting.PointLight({
            Duration = 0.7,
            InitialRange = 13,
            EndRange = 4,
            InitialBrightness = 12,
            Parent = v56,
            Color = Color3.fromRGB(88, 163, 255)
        });
    end,

    BFM1 = function(p57) -- Line: 1445, Name: BFM1
        -- upvalues: u1 (ref)
        local u58 = 3 .. os.clock();
        u1:SetAttribute("ForcedCombo", u58);
        task.delay(1.9, function() -- Line: 1452
            -- upvalues: u1 (ref), u58 (copy)
            if u1:GetAttribute("ForcedCombo") == u58 then
                u1:SetAttribute("ForcedCombo", nil);
            end;
        end);
    end,

    BFS = function(p59) -- Line: 1460, Name: BFS
        -- upvalues: SFXService (copy), TweenService (copy), VFXService (copy)
        local U = p59.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u60 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "BodyFlicker");
        local u61 = TweenService:Create(u60, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Volume = 0
        });
        u61.Completed:Once(function() -- Line: 1470
            -- upvalues: u60 (copy)
            if u60 ~= nil and u60.Parent ~= nil then
                u60:Destroy();
            end;
        end);
        local u62 = VFXService.CreateBind(U, "BodyFlickerSound", function() -- Line: 1476
            -- upvalues: u60 (copy), u61 (copy)
            if u60 ~= nil and u60.Parent ~= nil then
                u60:SetAttribute("DefaultVolume", nil);
                u61:Play();
            end;
        end);
        u60.Ended:Once(function() -- Line: 1483
            -- upvalues: u62 (copy)
            if u62 ~= nil and u62.Parent ~= nil then
                u62:Destroy();
            end;
        end);
    end,

    EBFS = function(p63) -- Line: 1491, Name: EBFS
        -- upvalues: VFXService (copy)
        local U = p63.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "BodyFlickerSound", true);
    end,

    BFH = function(p64) -- Line: 1501, Name: BFH
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), Debris (copy)
        local V = p64.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local Position = V.HumanoidRootPart.Position;
        local v65 = Assets.Particles.Shinji.BodyFlicker.Hit:Clone();
        v65.Position = Position;
        v65.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v65);

        if V == u1 then
            VFXService.ShakeCamera(0, 0.33, 26, 0.225, 0.225, 0.2);
        end;

        Debris.AddItem(v65, 4);
    end,

    BFE = function(p66) -- Line: 1522, Name: BFE
        -- upvalues: Assets (copy), WorkspaceVFX (copy), SFXService (copy), VFXService (copy), u1 (ref), Debris (copy)
        local V = p66.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local Position = V.HumanoidRootPart.Position;
        local v67 = Assets.Particles.Shinji.BodyFlicker.End:Clone();
        v67.Position = Position;
        v67.Parent = WorkspaceVFX;
        SFXService.PlaySoundInInstance(V.Torso, "BodyFlickerBarrageEnd");
        VFXService.EmitParticlesInInstance(v67);

        if V == u1 then
            VFXService.ShakeCamera(0, 0.33, 26, 0.225, 0.225, 0.2);
        end;

        Debris.AddItem(v67, 4);
    end,

    BFES = function(p68) -- Line: 1544, Name: BFES
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.33, 26, 0.225, 0.225, 0.2);
    end,

    BFBE = function(p69) -- Line: 1550, Name: BFBE
        -- upvalues: Assets (copy), WorkspaceVFX (copy), SFXService (copy), TweenService (copy), VFXService (copy), Debris (copy), Random_new_ret (copy)
        local V = p69.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local u70 = Assets.Particles.Shinji.BodyFlicker.Barrage:Clone();
        u70.Motor.Part0 = V.HumanoidRootPart;
        u70.Parent = WorkspaceVFX;
        local u71 = SFXService.PlaySoundInInstance(V.Torso, "BodyFlickerBarrage");
        local u72 = TweenService:Create(u71, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Volume = 0
        });
        u72.Completed:Once(function() -- Line: 1562
            -- upvalues: u71 (copy)
            if u71 ~= nil and u71.Parent ~= nil then
                u71:Destroy();
            end;
        end);
        local u73 = nil;
        local u74 = VFXService.CreateBind(V, "BodyFlickerBarrage", function() -- Line: 1569
            -- upvalues: u70 (copy), u73 (ref), Debris (ref), u71 (copy), u72 (copy)
            if u70 ~= nil and u70.Parent ~= nil then
                pcall(function() -- Line: 1571
                    -- upvalues: u73 (ref)
                    task.cancel(u73);
                end);
                u70.Motor:Destroy();
                u70.Anchored = true;

                for _, v in u70:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u70, 3.5);
            end;

            if u71 ~= nil and u71.Parent ~= nil then
                u71:SetAttribute("DefaultVolume", nil);
                u72:Play();
            end;
        end);
        local u75 = { "rbxassetid://118732307151738", "rbxassetid://114035057746894", "rbxassetid://106717354409278", "rbxassetid://81199216780261", "rbxassetid://104476442544598", "rbxassetid://70544940294292", "rbxassetid://112556412201115", "rbxassetid://115568724978659", "rbxassetid://119869359296731", "rbxassetid://82027411543852", "rbxassetid://138272338101918", "rbxassetid://113931752975960", "rbxassetid://139049414760924", "rbxassetid://109409212174645", "rbxassetid://137361232696165", "rbxassetid://140082944371169", "rbxassetid://130476731732678", "rbxassetid://104357469293344", "rbxassetid://110185360006550", "rbxassetid://73588216196745", "rbxassetid://132932505422870", "rbxassetid://99145391194660", "rbxassetid://89332408324061", "rbxassetid://115680339578677", "rbxassetid://96195681741140" };
        u73 = task.spawn(function() -- Line: 1615
            -- upvalues: Assets (ref), u74 (copy), V (copy), Random_new_ret (ref), TweenService (ref), WorkspaceVFX (ref), u75 (copy)
            local MeshV1 = Assets.Particles.Shinji.BodyFlicker.MeshV1;
            local MeshV3 = Assets.Particles.Shinji.BodyFlicker.MeshV3;
            local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.7, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret3 = TweenInfo.new(0.8, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
            local CFrame_Angles_ret2 = CFrame.Angles(0, 3.141592653589793, 0);

            while task.wait(0.1) and (u74 ~= nil and (u74.Parent ~= nil and (V ~= nil and V.Parent ~= nil))) do
                local CFrame2 = V.HumanoidRootPart.CFrame;

                for i = 1, 2 do
                    local u76 = MeshV1:Clone();
                    u76.CFrame = CFrame2 * CFrame.Angles(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793));
                    local v77 = TweenService:Create(u76, TweenInfo_new_ret, {
                        Transparency = 1,
                        Size = Vector3.new(26.647501, 6.02625, 26.647501),
                        CFrame = u76.CFrame * CFrame_Angles_ret
                    });
                    v77.Completed:Once(function() -- Line: 1632
                        -- upvalues: u76 (copy)
                        if u76 ~= nil and u76.Parent ~= nil then
                            u76:Destroy();
                        end;
                    end);
                    u76.Parent = WorkspaceVFX;
                    v77:Play();
                    local _ = i;
                end;

                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 1;
                local u78 = MeshV3:Clone();
                u78.CFrame = CFrame2 * CFrame.Angles(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793));
                local v79 = TweenService:Create(u78, TweenInfo_new_ret2, {
                    Transparency = 1,
                    Size = Vector3.new(7.28875, 3.1321015, 7.2881055),
                    CFrame = u78.CFrame * CFrame_Angles_ret2
                });
                v79.Completed:Once(function() -- Line: 1644
                    -- upvalues: u78 (copy)
                    if u78 ~= nil and u78.Parent ~= nil then
                        u78:Destroy();
                    end;
                end);
                u78.Parent = WorkspaceVFX;
                v79:Play();
                NumberValue.Changed:Connect(function() -- Line: 1651
                    -- upvalues: NumberValue (copy), u75 (ref), u78 (copy)
                    local v80 = u75[math.round(NumberValue.Value)];

                    if typeof(v80) == "string" and (u78 ~= nil and u78.Parent ~= nil) then
                        u78.Decal.Texture = v80;
                    end;
                end);
                local v81 = TweenService:Create(NumberValue, TweenInfo_new_ret3, {
                    Value = #u75
                });
                v81.Completed:Once(function() -- Line: 1659
                    -- upvalues: NumberValue (copy)
                    NumberValue:Destroy();
                end);
                v81:Play();
            end;
        end);
        VFXService.EmitParticlesInInstance(u70);
    end,

    EBFBE = function(p82) -- Line: 1673, Name: EBFBE
        -- upvalues: VFXService (copy)
        local V = p82.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(V, "BodyFlickerBarrage", true);
    end,

    BFTP = function(p83) -- Line: 1683, Name: BFTP
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local A = p83.A;
        local v84 = Assets.Particles.Shinji.BodyFlicker.TP:Clone();
        v84.CFrame = A;
        v84.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v84);
        Debris.AddItem(v84, 4);
    end,

    BFA = function(p85) -- Line: 1695, Name: BFA
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), u1 (ref), Debris (copy)
        local U = p85.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v86 = Assets.Particles.Shinji.BodyFlicker.Flick:Clone();
        v86.Motor.Part0 = U["Left Arm"];
        v86.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v86);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.28, 19, 0.175, 0.175, 0.135);
        end;

        Debris.AddItem(v86, 1);
    end,

    EndBFMove = function(p87) -- Line: 1712, Name: EndBFMove
        -- upvalues: u2 (ref)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") and child.Name == "BodyFlicker" then
                child:Destroy();
            end;
        end;
    end,

    BFAShake = function(p88) -- Line: 1722, Name: BFAShake
        -- upvalues: VFXService (copy)
        VFXService.ShakeCamera(0, 0.28, 19, 0.175, 0.175, 0.135);
    end,

    BFMove = function(p89) -- Line: 1728, Name: BFMove
        -- upvalues: u2 (ref), TweenService (copy), VFXService (copy)
        for _, child in u2:GetChildren() do
            if child:IsA("BodyVelocity") then
                child:Destroy();
            end;
        end;

        local BodyVelocity = Instance.new("BodyVelocity");
        BodyVelocity.Name = "BodyFlicker";
        BodyVelocity.MaxForce = Vector3.new(125000, 0, 125000);
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = 175;
        local v90 = TweenService:Create(NumberValue, TweenInfo.new(0.85, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
            Value = 0
        });
        BodyVelocity.Parent = u2;
        NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 1746
            -- upvalues: NumberValue (copy), BodyVelocity (copy)
            if NumberValue.Value <= 3 and (BodyVelocity ~= nil and BodyVelocity.Parent ~= nil) then
                BodyVelocity:Destroy();
            end;
        end);
        v90.Completed:Once(function() -- Line: 1755
            -- upvalues: NumberValue (copy), BodyVelocity (copy)
            NumberValue:Destroy();

            if BodyVelocity ~= nil and BodyVelocity.Parent ~= nil then
                BodyVelocity:Destroy();
            end;
        end);
        v90:Play();
        task.spawn(function() -- Line: 1764
            -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
            while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                task.wait();
            end;
        end);
        VFXService.ShakeCamera(0, 0.33, 26, 0.225, 0.225, 0.2);
    end
};