-- ModuleScript: FlashstepFury
-- Path: ReplicatedStorage/Resources/Shinji/Effects/FlashstepFury

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Animations = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("Animations"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local WorkspaceMap = ClientHooks.WorkspaceMap;
local _ = ClientHooks.GroundLooks;
local AwakeningBarFrame = ClientHooks.AwakeningBarFrame;
local SkillsUI = ClientHooks.SkillsUI;
local TargetSubject = ClientHooks.TargetSubject;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local Vermillion = ClientHooks.Vermillion;
local _ = Players.LocalPlayer;
local workspace_CurrentCamera = workspace.CurrentCamera;
local Random_new_ret = Random.new();
local u1 = nil;
local u2 = nil;
local u3 = nil;
ClientHooks.OnCharacter(function(p4) -- Line: 26
    -- upvalues: u1 (ref), u2 (ref), u3 (ref)
    u1 = p4;
    u2 = p4:WaitForChild("HumanoidRootPart");
    u3 = p4:WaitForChild("Humanoid");
end);

return {
    FFM1 = function(p5) -- Line: 34, Name: FFM1
        -- upvalues: u1 (ref)
        local v6 = u1:GetAttribute("FFCombo") or 1;
        local v7 = v6 > 4 and 4 or v6;

        if v7 == 1 or v7 == 2 then
            local u8 = "3" .. os.clock();
            u1:SetAttribute("ForcedCombo", u8);
            task.delay(1.4, function() -- Line: 44
                -- upvalues: u1 (ref), u8 (copy)
                if u1:GetAttribute("ForcedCombo") == u8 then
                    u1:SetAttribute("ForcedCombo", nil);
                end;
            end);
        else
            local u9 = v7 .. os.clock();
            u1:SetAttribute("ForcedCombo", u9);
            task.delay(1.4, function() -- Line: 53
                -- upvalues: u1 (ref), u9 (copy)
                if u1:GetAttribute("ForcedCombo") == u9 then
                    u1:SetAttribute("ForcedCombo", nil);
                end;
            end);
        end;

        u1:SetAttribute("FFCombo", nil);
    end,

    FFCM1 = function(p10) -- Line: 64, Name: FFCM1
        -- upvalues: u1 (ref)
        u1:SetAttribute("FFCombo", nil);
    end,

    FFCam = function(p11) -- Line: 70, Name: FFCam
        -- upvalues: Assets (copy), u1 (ref), SFXService (copy), VFXService (copy), Animations (copy), WorkspaceMap (copy), WorkspaceVFX (copy), Vermillion (copy), Debris (copy), workspace_CurrentCamera (copy), TweenService (copy), RunService (copy), u2 (ref), AwakeningBarFrame (copy), SkillsUI (copy)
        local U = p11.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local T = p11.T;
        local DragonFinisher = Assets.Particles.Shinji.DragonFinisher;
        local u12 = nil;
        local u13;

        if U == u1 or T == u1 then
            u13 = SFXService.PlaySound("FlashstepFuryFinisher");
            u12 = VFXService.InitiateCutscene(nil, nil, { Animations.FlashstepFuryFinisherCam, Animations.FlashstepFuryFinisherFOV }, U.HumanoidRootPart, CFrame.new(0, -3, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1), {
                Time = 0.4
            });
            u13:AddTag("SFXFadeOnRespawn");
        else
            u13 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "FlashstepFuryFinisher");
        end;

        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { WorkspaceMap };
        local u14 = {};
        local Wind = require(DragonFinisher.Wind);
        local ImpactFrames = require(DragonFinisher.ImpactFrames);
        local Torso = U:FindFirstChild("Torso");
        local Head = U:FindFirstChild("Head");
        local u44 = {
            ["0"] = function() -- Line: 104
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), Vermillion (ref), Torso (copy), Debris (ref), u12 (ref), workspace_CurrentCamera (ref), u14 (copy), TweenService (ref), Wind (copy), ImpactFrames (copy)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
                local v15 = DragonFinisher["Speedblitz#1"]:Clone();
                v15:PivotTo(UprightCFrame * CFrame.new(0.0702645928, 0.033591032, 2.26333451, 1.00000238, 0, 0, 0, 1, 0, 0, 0, 1.00000238));
                v15.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v15, VFXService.GetGroundColor(UprightCFrame.Position));
                Vermillion.Beziers.ChargeSpiralBezier.Enable({
                    Origin = UprightCFrame,
                    Part = DragonFinisher.Mesh["Speedblitz#1"].BezierTrail,
                    Amount = { 1, 2 },
                    Distance = { 15, 15 },
                    EndRadius = { 15, 20 },
                    Height = { -1, 2 },
                    Turns = { 0.8, 1.5 },
                    Duration = { 0.23, 0.4 }
                }, 10, 0.32);
                Vermillion.Special.AfterImage.Enable(U, {
                    Interval = 0.15,
                    FadeTime = 0.4,
                    Duration = 0.4
                });
                Vermillion.Lighting.HighlightSequence({
                    Model = U,
                    Keyframes = {
                        {
                            Time = 0,
                            FillTransparency = -1,
                            OutlineTransparency = -2,
                            FillColor = Color3.fromRGB(137, 188, 255),
                            OutlineColor = Color3.fromRGB(49, 94, 255)
                        },
                        {
                            Time = 0.2,
                            FillTransparency = 1,
                            OutlineTransparency = -1,
                            OutlineColor = Color3.fromRGB(98, 158, 255)
                        },
                        {
                            Time = 0.3,
                            FillTransparency = 1,
                            OutlineTransparency = -3,
                            OutlineColor = Color3.fromRGB(52, 106, 255)
                        },
                        {
                            Time = 0.4,
                            FillTransparency = 1,
                            OutlineTransparency = -2,
                            OutlineColor = Color3.fromRGB(98, 158, 255)
                        },
                        {
                            Time = 0.5,
                            FillTransparency = 1,
                            OutlineTransparency = -1,
                            OutlineColor = Color3.fromRGB(52, 106, 255)
                        }
                    }
                });

                if Torso and Torso.Parent then
                    local v16 = DragonFinisher["#Torso"]:Clone();
                    v16.Parent = Torso;
                    VFXService.EmitParticlesInInstance(v16);
                    Debris.AddItem(v16, 2);
                    Vermillion.Lighting.PointLight({
                        Duration = 0.8,
                        InitialRange = 11,
                        EndRange = 3,
                        InitialBrightness = 15,
                        Parent = Torso,
                        Color = Color3.fromRGB(90, 134, 255)
                    });
                end;

                if u12 then
                    Vermillion.Lighting.Flash({
                        InDuration = 0.7,
                        OutDuration = 1,
                        Brightness = -0.4,
                        Saturation = -0.1,
                        Contrast = 2,
                        Color = Color3.fromRGB(221, 233, 255)
                    });
                    local DepthOfFieldEffect = Instance.new("DepthOfFieldEffect");
                    DepthOfFieldEffect.FocusDistance = 22.601;
                    DepthOfFieldEffect.InFocusRadius = 10;
                    DepthOfFieldEffect.FarIntensity = 1;
                    DepthOfFieldEffect.NearIntensity = 0.2;
                    DepthOfFieldEffect.Parent = workspace_CurrentCamera;
                    u14.D = DepthOfFieldEffect;
                    TweenService:Create(DepthOfFieldEffect, TweenInfo.new(0.95, 8, 1), {
                        FocusDistance = 35,
                        InFocusRadius = -35
                    }):Play();
                    local v17 = DragonFinisher.C1:Clone();
                    local v18 = DragonFinisher.C2:Clone();
                    local v19 = DragonFinisher.C3:Clone();
                    local v20 = DragonFinisher.C5:Clone();
                    v17.Parent = WorkspaceVFX;
                    v18.Parent = WorkspaceVFX;
                    v19.Parent = WorkspaceVFX;
                    v20.Parent = WorkspaceVFX;
                    u14.C1 = v17;
                    u14.C2 = v18;
                    u14.C3 = v19;
                    u14.C5 = v20;
                    v17.Attach.Part0 = u12.Camera;
                end;

                Debris.AddItem(v15, 4);
                task.spawn(VFXService.PreloadImages, Wind, 3.5, false, true, 0.1);
                task.spawn(VFXService.PreloadImages, ImpactFrames, 4, 0.25);
            end,

            ["9"] = function() -- Line: 205
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), Vermillion (ref), Torso (copy), Debris (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local v21 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(-0.00933837891, 0.65466547, -0.568602085, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                local v22 = DragonFinisher.Land:Clone();
                v22.CFrame = v21;
                v22.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v22, VFXService.GetGroundColor(v22.Smoke.WorldPosition + Vector3.new(0, 2, 0)));
                Vermillion.Meshes.GroupEmit(DragonFinisher.Mesh.Land:GetChildren(), U.HumanoidRootPart);

                if Torso and Torso.Parent then
                    Vermillion.Special.Lightning.Enable(Torso, {
                        DirectionMode = "Random",
                        Thickness = 0.45,
                        Segments = 11,
                        Arc = 4,
                        ArcVariance = 2,
                        ArcDetail = 2,
                        Chaos = 2,
                        FlickerRate = 15,
                        FadeTime = 0.5,
                        PulseSpeed = 15,
                        PulseStrength = 1,
                        SizePulse = 0.5,
                        Distance = {
                            Min = 55,
                            Max = 65
                        },
                        Spread = {
                            Min = 0,
                            Max = 360
                        },
                        Color = Color3.fromRGB(49, 138, 255),
                        Life = {
                            Min = 0.032,
                            Max = 0.06
                        },
                        Branches = {
                            Count = 1,
                            Length = 0.3,
                            ThicknessScale = 0.3,
                            Spread = 100
                        },
                        Highlight = {
                            FillTransparency = -0.15,
                            OutlineTransparency = 0,
                            FillColor = Color3.fromRGB(255, 255, 255),
                            OutlineColor = Color3.fromRGB(73, 143, 255),
                            DepthMode = Enum.HighlightDepthMode.Occluded
                        }
                    }, 25, 0.75);
                end;

                Debris.AddItem(v22, 3);
            end,

            ["27"] = function() -- Line: 259
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), Vermillion (ref), Torso (copy), u12 (ref), u14 (copy), T (copy), Debris (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local v23 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(-0.00933837891, 0.65466547, -0.568602085, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                local v24 = DragonFinisher.DashHit:Clone();
                v24.CFrame = v23;
                v24.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v24, VFXService.GetGroundColor(v24.Smoke.WorldPosition + Vector3.new(0, 2, 0)));
                Vermillion.Meshes.GroupEmit(DragonFinisher.Mesh.DashHit:GetChildren(), U.HumanoidRootPart);

                if Torso and Torso.Parent then
                    Vermillion.Lighting.PointLight({
                        Duration = 1,
                        InitialRange = 23,
                        EndRange = 6,
                        InitialBrightness = 5,
                        Parent = Torso,
                        Color = Color3.fromRGB(70, 141, 255)
                    });
                end;

                if u12 then
                    local C1 = u14.C1;

                    if C1 and C1.Parent then
                        VFXService.EmitParticlesInInstance(C1);
                    end;

                    Vermillion.Lighting.Flash({
                        InDuration = 0.01,
                        OutDuration = 0.5,
                        Brightness = 0.25,
                        Saturation = 0,
                        Contrast = 1.5,
                        Color = Color3.fromRGB(221, 233, 255)
                    });
                    VFXService.ShakeCamera(0, 0.3, 30, 0.2, 0.2, 0.2, true, true);
                end;

                if T and T.Parent then
                    Vermillion.Lighting.HighlightSequence({
                        Model = T,
                        Keyframes = {
                            {
                                Time = 0,
                                FillTransparency = -1,
                                OutlineTransparency = -2,
                                FillColor = Color3.fromRGB(255, 255, 255),
                                OutlineColor = Color3.fromRGB(49, 94, 255)
                            },
                            {
                                Time = 0.2,
                                FillTransparency = 0,
                                OutlineTransparency = -1,
                                FillColor = Color3.fromRGB(0, 0, 0),
                                OutlineColor = Color3.fromRGB(98, 158, 255)
                            },
                            {
                                Time = 0.3,
                                FillTransparency = 0,
                                OutlineTransparency = -3,
                                FillColor = Color3.fromRGB(255, 255, 255),
                                OutlineColor = Color3.fromRGB(52, 106, 255)
                            },
                            {
                                Time = 0.4,
                                FillTransparency = 0,
                                OutlineTransparency = -2,
                                FillColor = Color3.fromRGB(0, 0, 0),
                                OutlineColor = Color3.fromRGB(98, 158, 255)
                            },
                            {
                                Time = 0.5,
                                FillTransparency = 0,
                                OutlineTransparency = -1,
                                FillColor = Color3.fromRGB(255, 255, 255),
                                OutlineColor = Color3.fromRGB(52, 106, 255)
                            }
                        }
                    });
                    local Torso2 = T:FindFirstChild("Torso");

                    if Torso2 then
                        Vermillion.Special.Lightning.Enable(Torso2, {
                            DirectionMode = "Random",
                            Thickness = 0.25,
                            Segments = 11,
                            Arc = 4,
                            ArcVariance = 2,
                            ArcDetail = 2,
                            Chaos = 3,
                            FlickerRate = 25,
                            FadeTime = 0.5,
                            PulseSpeed = 15,
                            PulseStrength = 1,
                            SizePulse = 0.5,
                            Distance = {
                                Min = 55,
                                Max = 65
                            },
                            Spread = {
                                Min = 0,
                                Max = 360
                            },
                            Color = Color3.fromRGB(49, 138, 255),
                            Life = {
                                Min = 0.2,
                                Max = 0.4
                            },
                            Branches = {
                                Count = 1,
                                Length = 0.2,
                                ThicknessScale = 0.3,
                                Spread = 100
                            },
                            Highlight = {
                                FillTransparency = -0.15,
                                OutlineTransparency = 0,
                                FillColor = Color3.fromRGB(255, 255, 255),
                                OutlineColor = Color3.fromRGB(73, 143, 255),
                                DepthMode = Enum.HighlightDepthMode.Occluded
                            }
                        }, 5, 0.8);
                        local v25 = DragonFinisher["#TorsoVictim"]:Clone();
                        v25.Parent = Torso2;
                        VFXService.EmitParticlesInInstance(v25);
                        Debris.AddItem(v25, 2);
                    end;
                end;

                u14.DashHit = v24;
                Debris.AddItem(v24, 4);
            end,

            ["44"] = function() -- Line: 359
                -- upvalues: U (copy), u14 (copy), Vermillion (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local DashHit = u14.DashHit;

                if DashHit and DashHit.Parent then
                    Vermillion.Beams.Sequence(DashHit.Beams.A, { {
                            Time = 0,
                            Transparency = 0,
                            Width1 = 7,
                            TextureSpeed = 3.7
                        }, {
                            Time = 1.3,
                            Transparency = 1,
                            Width0 = 2,
                            Width1 = 23,
                            TextureSpeed = 1,
                            CurveSize0 = 5,
                            CurveSize1 = -21
                        } });
                end;
            end,

            ["54"] = function() -- Line: 371
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), Torso (copy), Vermillion (ref), Head (copy), Debris (ref), u12 (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
                local CFrame_new_ret = CFrame.new(-0.00933837891, 0.65466547, 15.6182861, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                local v26 = DragonFinisher.AuraFarm:Clone();
                v26:PivotTo(UprightCFrame * CFrame_new_ret);
                v26.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v26);
                VFXService.AttachInstance(v26, U.HumanoidRootPart, CFrame_new_ret);

                if Torso and Torso.Parent then
                    Vermillion.Lighting.PointLight({
                        Duration = 1,
                        InitialRange = 6,
                        EndRange = 6,
                        InitialBrightness = 5,
                        Parent = Torso,
                        Color = Color3.fromRGB(70, 141, 255)
                    });
                end;

                if Head and Head.Parent then
                    local v27 = DragonFinisher["#Eye"]:Clone();
                    v27.Parent = Head;
                    VFXService.EmitParticlesInInstance(v27);
                    Debris.AddItem(v27, 2);
                end;

                if u12 then
                    Vermillion.Lighting.Flash({
                        InDuration = 0.5,
                        OutDuration = 0.1,
                        Brightness = -0.35,
                        Saturation = 0,
                        Contrast = 1,
                        Color = Color3.fromRGB(255, 255, 255)
                    });
                end;

                Debris.AddItem(v26, 2);
            end,

            ["57"] = function() -- Line: 416
                -- upvalues: u14 (copy), TweenService (ref)
                local D = u14.D;

                if D and D.Parent then
                    TweenService:Create(D, TweenInfo.new(0.38333333333333336, 0), {
                        FocusDistance = 22.601,
                        InFocusRadius = 10
                    }):Play();
                end;
            end,

            ["91"] = function() -- Line: 423
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), Vermillion (ref), u12 (ref), u14 (copy), Debris (ref), T (copy)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
                local v28 = UprightCFrame * CFrame.new(-0.00933837891, 0.65466547, -0.568602085, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                local v29 = DragonFinisher.Uppercut:Clone();
                v29:PivotTo(v28);
                v29.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v29, VFXService.GetGroundColor(v29.Uppercut.Smoke.WorldPosition + Vector3.new(0, 2, 0)));
                Vermillion.Particles.Slow(v29, 0.1, 0, 0.2, 0.1);

                if u12 then
                    Vermillion.Meshes.GroupEmit(DragonFinisher.Mesh.Hold:GetChildren(), U.HumanoidRootPart);
                    local C5 = u14.C5;

                    if C5 and C5.Parent then
                        VFXService.EmitParticlesInInstance(C5);
                    end;

                    local v30 = {
                        {
                            Time = 0,
                            Width0 = 10,
                            Width1 = 10,
                            TextureSpeed = 1,
                            Transparency = NumberSequence.new(0)
                        },
                        {
                            Time = 0.5,
                            Width0 = 10,
                            Width1 = 10,
                            TextureSpeed = 1.2,
                            Transparency = NumberSequence.new(0)
                        }
                    };
                    Vermillion.Beams.Sequence(C5, v30);
                    Vermillion.Lighting.Flash({
                        InDuration = 0.2,
                        OutDuration = 2,
                        Brightness = -0.15,
                        Saturation = 0.2,
                        Contrast = 0.7,
                        Color = Color3.fromRGB(255, 255, 255)
                    });
                    VFXService.ShakeCamera(0, 0.425, 34.45, 0.1, 0.1, 0.1, true, true);
                    VFXService.ScreenFlash();
                else
                    local v31 = DragonFinisher.ContactInit:Clone();
                    v31:PivotTo(UprightCFrame * CFrame.new(-0.077, 4.152, 4.906) * CFrame.Angles(-0.5283460711637235, 0, 0));
                    v31.Parent = WorkspaceVFX;
                    VFXService.EmitParticlesInInstance(v31);
                    Debris.AddItem(v31, 2);
                end;

                if T and T.Parent then
                    Vermillion.Lighting.HighlightSequence({
                        Model = T,
                        Keyframes = {
                            {
                                Time = 0,
                                FillTransparency = 0.3,
                                OutlineTransparency = -2,
                                FillColor = Color3.fromRGB(105, 163, 255),
                                OutlineColor = Color3.fromRGB(49, 94, 255)
                            },
                            {
                                Time = 0.2,
                                FillTransparency = 1,
                                OutlineTransparency = -1,
                                FillColor = Color3.fromRGB(6, 16, 26),
                                OutlineColor = Color3.fromRGB(98, 158, 255)
                            }
                        }
                    });
                end;

                u14.Uppercut = v29;
                Debris.AddItem(v29, 4);
                local v32 = DragonFinisher.HoldPart:Clone();
                v32:PivotTo(v28);

                if not u12 then
                    v32.HoldPart.Aura.Ink["Paint Splash2"]:Destroy();
                    v32.HoldPart.Aura.Ink.ink:Destroy();
                end;

                v32.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v32);
                Vermillion.Particles.Slow(v32, 0.1, 0, 0.2, 0.1);
                Debris.AddItem(v32, 3);
            end,

            ["97"] = function() -- Line: 492
                -- upvalues: U (copy), u14 (copy), Vermillion (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local Uppercut = u14.Uppercut;

                if Uppercut and Uppercut.Parent then
                    local v33 = {
                        Thickness = 0.28,
                        Segments = 14,
                        Arc = 3,
                        ArcVariance = 2,
                        ArcDetail = 2,
                        Chaos = 3,
                        FlickerRate = 22,
                        FadeTime = 0.35,
                        PulseSpeed = 15,
                        PulseStrength = 1,
                        SizePulse = 0.3,
                        Target = Uppercut.Uppercut.Front,
                        Life = {
                            Min = 0.05,
                            Max = 0.3
                        },
                        Branches = {
                            Count = 0.5,
                            Length = 0.25,
                            ThicknessScale = 0.3,
                            Spread = 90
                        }
                    };
                    local table_clone_ret = table.clone(v33);
                    table_clone_ret.Color = Color3.fromRGB(49, 138, 255);
                    table_clone_ret.Highlight = {
                        FillTransparency = -0.15,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(73, 143, 255),
                        DepthMode = Enum.HighlightDepthMode.Occluded
                    };
                    local table_clone_ret2 = table.clone(v33);
                    table_clone_ret2.Color = Color3.fromRGB(255, 185, 46);
                    table_clone_ret2.Highlight = {
                        FillTransparency = -0.15,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(255, 191, 65),
                        DepthMode = Enum.HighlightDepthMode.Occluded
                    };
                    local Back = Uppercut.Uppercut.Back;
                    Vermillion.Special.Lightning.Enable(Back, table_clone_ret, 5, 0.55);
                    Vermillion.Special.Lightning.Enable(Back, table_clone_ret2, 5, 0.55);
                end;
            end,

            ["103"] = function() -- Line: 552
                -- upvalues: U (copy), VFXService (ref), u14 (copy), Vermillion (ref), DragonFinisher (copy), Torso (copy), u12 (ref), WorkspaceVFX (ref), Debris (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
                local Uppercut = u14.Uppercut;

                if Uppercut and Uppercut.Parent then
                    Vermillion.Meshes.GroupEmit(DragonFinisher.Mesh.Uppercut:GetChildren(), U.HumanoidRootPart);

                    if Torso and Torso.Parent then
                        Vermillion.Special.Lightning.Enable(Torso, {
                            DirectionMode = "Random",
                            Thickness = 0.32,
                            Segments = 11,
                            Arc = 4,
                            ArcVariance = 2,
                            ArcDetail = 2,
                            Chaos = 3,
                            FlickerRate = 15,
                            FadeTime = 0.5,
                            PulseSpeed = 15,
                            PulseStrength = 1,
                            SizePulse = 0.5,
                            Distance = {
                                Min = 55,
                                Max = 65
                            },
                            Spread = {
                                Min = 0,
                                Max = 360
                            },
                            Color = Color3.fromRGB(49, 138, 255),
                            Life = {
                                Min = 0.2,
                                Max = 0.54
                            },
                            Branches = {
                                Count = 1,
                                Length = 0.2,
                                ThicknessScale = 0.3,
                                Spread = 100
                            },
                            Highlight = {
                                FillTransparency = -0.15,
                                OutlineTransparency = 0,
                                FillColor = Color3.fromRGB(255, 255, 255),
                                OutlineColor = Color3.fromRGB(73, 143, 255),
                                DepthMode = Enum.HighlightDepthMode.Occluded
                            }
                        }, 5, 0.23);
                    end;
                end;

                if u12 then
                    local C2 = u14.C2;

                    if C2 and C2.Parent then
                        VFXService.EmitParticlesInInstance(C2);
                    end;

                    VFXService.ShakeCamera(0, 0.575, 38, 0.275, 0.275, 0.275, true, true);
                    VFXService.ScreenFlash(nil, nil, nil, 0.55);

                    return;
                end;

                local v34 = DragonFinisher.NonFreezeUppercut:Clone();
                v34:PivotTo(UprightCFrame * CFrame.new(-0.009, 0.655, -0.569));
                v34.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v34, VFXService.GetGroundColor(v34.Vfx.Smoke.WorldPosition + Vector3.new(0, 0.5, 0)));
                Debris.AddItem(v34, 5);
                Vermillion.Meshes.GroupEmit(DragonFinisher.Mesh.NonFreezeUppercut:GetChildren(), v34.Vfx);
            end,

            ["120"] = function() -- Line: 620
                -- upvalues: u12 (ref), Vermillion (ref), Wind (copy)
                if u12 then
                    Vermillion.Special.ScreenFlipbook(Wind, {
                        Framerate = 25,
                        Duration = 0.6,
                        ImageTransparency = 0.9,
                        ZIndex = 0.9,
                        Size = UDim2.fromScale(1, 1),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        ImageColor = Color3.fromRGB(255, 255, 255)
                    });
                end;
            end,

            ["144"] = function() -- Line: 634
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), u12 (ref), Vermillion (ref), Torso (copy), Debris (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local v35 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(-0.00933837891, 0.65466547, -0.568602085, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                local v36 = DragonFinisher.Land2:Clone();
                v36:PivotTo(v35);
                v36.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v36, VFXService.GetGroundColor(v36.Smoke.WorldPosition + Vector3.new(0, 2, 0)));

                if u12 then
                    Vermillion.Lighting.Flash({
                        InDuration = 1.5,
                        OutDuration = 0.1,
                        Brightness = -0.15,
                        Saturation = 0,
                        Contrast = 0.75,
                        Color = Color3.fromRGB(255, 255, 255)
                    });
                end;

                if Torso and Torso.Parent then
                    Vermillion.Lighting.PointLight({
                        Duration = 0.32,
                        InitialRange = 11,
                        EndRange = 1,
                        InitialBrightness = 6,
                        Parent = Torso,
                        Color = Color3.fromRGB(70, 141, 255)
                    });
                end;

                Debris.AddItem(v36, 3);
            end,

            ["164"] = function() -- Line: 671
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), Debris (ref), u12 (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local v37 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(-0.00933837891, 0.65466547, -0.568602085, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                local v38 = DragonFinisher.QuickDash:Clone();
                v38.CFrame = v37;
                v38.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v38, VFXService.GetGroundColor(v38.Smoke.WorldPosition + Vector3.new(0, 2, 0)));
                Debris.AddItem(v38, 2);

                if u12 then
                    VFXService.ShakeCamera(0, 0.15, 30, 0.1, 0.1, 0.1, true, true);
                end;
            end,

            ["166"] = function() -- Line: 689
                -- upvalues: u14 (copy), TweenService (ref)
                local D = u14.D;

                if D and D.Parent then
                    TweenService:Create(D, TweenInfo.new(0.45, 0), {
                        FocusDistance = 1
                    }):Play();
                    TweenService:Create(D, TweenInfo.new(0.8833333333333333, 0), {
                        InFocusRadius = 35
                    }):Play();
                end;
            end,

            ["174"] = function() -- Line: 697
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), Vermillion (ref), Torso (copy), Debris (ref), u13 (ref), u12 (ref), u14 (copy)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local v39 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(0.0702645928, 0.033591032, 2.26333451, 1.00000238, 0, 0, 0, 1, 0, 0, 0, 1.00000238);
                local v40 = DragonFinisher["Speedblitz#2"]:Clone();
                v40:PivotTo(v39);
                v40.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v40, VFXService.GetGroundColor(v39.Position));
                Vermillion.Meshes.GroupEmit(DragonFinisher.Mesh["Speedblitz#2"]:GetChildren(), v40.Root);
                Vermillion.Lighting.HighlightSequence({
                    Model = U,
                    Keyframes = {
                        {
                            Time = 0,
                            FillTransparency = -1,
                            OutlineTransparency = -2,
                            FillColor = Color3.fromRGB(137, 188, 255),
                            OutlineColor = Color3.fromRGB(49, 94, 255)
                        },
                        {
                            Time = 0.2,
                            FillTransparency = 1,
                            OutlineTransparency = -1,
                            OutlineColor = Color3.fromRGB(98, 158, 255)
                        },
                        {
                            Time = 0.3,
                            FillTransparency = 1,
                            OutlineTransparency = -3,
                            OutlineColor = Color3.fromRGB(52, 106, 255)
                        },
                        {
                            Time = 0.4,
                            FillTransparency = 1,
                            OutlineTransparency = -2,
                            OutlineColor = Color3.fromRGB(98, 158, 255)
                        },
                        {
                            Time = 0.5,
                            FillTransparency = 1,
                            OutlineTransparency = -1,
                            OutlineColor = Color3.fromRGB(52, 106, 255)
                        }
                    }
                });

                if Torso and Torso.Parent then
                    local v41 = DragonFinisher["#Torso2"]:Clone();
                    v41.Parent = Torso;
                    VFXService.EmitParticlesInInstance(v41);
                    Debris.AddItem(v41, 3);
                    Vermillion.Lighting.PointLight({
                        Duration = 0.9,
                        InitialRange = 14,
                        EndRange = 6,
                        InitialBrightness = 11,
                        Parent = Torso,
                        Color = Color3.fromRGB(90, 134, 255)
                    });
                    Vermillion.Special.Lightning.Enable(Torso, {
                        DirectionMode = "Random",
                        Thickness = 0.4,
                        Segments = 11,
                        Arc = 4,
                        ArcVariance = 3,
                        ArcDetail = 3,
                        Chaos = 3,
                        FlickerRate = 15,
                        FadeTime = 0.5,
                        PulseSpeed = 15,
                        PulseStrength = 1,
                        SizePulse = 0.5,
                        Distance = {
                            Min = 55,
                            Max = 65
                        },
                        Spread = {
                            Min = 0,
                            Max = 360
                        },
                        Color = Color3.fromRGB(49, 138, 255),
                        Life = {
                            Min = 0.065,
                            Max = 0.1
                        },
                        Branches = {
                            Count = 1,
                            Length = 0.43,
                            ThicknessScale = 0.3,
                            Spread = 100
                        },
                        Highlight = {
                            FillTransparency = -0.15,
                            OutlineTransparency = 0,
                            FillColor = Color3.fromRGB(255, 255, 255),
                            OutlineColor = Color3.fromRGB(73, 143, 255),
                            DepthMode = Enum.HighlightDepthMode.Occluded
                        }
                    }, 11, 0.5);
                end;

                local Configuration = Instance.new("Configuration");
                Configuration.Name = "DragonAfterImageFX";
                Configuration.Parent = U;
                Configuration:Destroy();
                Vermillion.Beziers.ChargeSpiralBezier.Enable({
                    Origin = v40.Root,
                    Part = DragonFinisher.Speedblitz2Bezier.BezierTrail,
                    Amount = { 1, 2 },
                    Distance = { 20, 25 },
                    EndRadius = { 23, 33 },
                    Height = { -1, 2 },
                    Turns = { -0.8, -1.5 },
                    Duration = { 0.23, 0.34 }
                }, 13, 0.32);

                if u13 and (u13.Parent and not u12) then
                    local Attachment = Instance.new("Attachment");
                    Attachment.Parent = WorkspaceVFX;
                    Attachment.WorldCFrame = v40.Root.CFrame;
                    u13.Parent = Attachment;
                    Debris.AddItem(Attachment, 5);
                end;

                if u12 then
                    local C3 = u14.C3;

                    if C3 and C3.Parent then
                        VFXService.EmitParticlesInInstance(C3);
                    end;

                    Vermillion.Lighting.Flash({
                        InDuration = 0.1,
                        OutDuration = 1.6,
                        Brightness = -0.1,
                        Saturation = -0.1,
                        Contrast = 1.5,
                        Color = Color3.fromRGB(221, 233, 255)
                    });
                    VFXService.ShakeCamera(0, 1.25, 41, 0.4, 0.15, 0.4, true, true);
                end;

                u14.Speedblitz2 = v40;
                Debris.AddItem(v40, 4);
            end,

            ["191"] = function() -- Line: 818
                -- upvalues: U (copy), u14 (copy), Vermillion (ref), DragonFinisher (copy)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local Speedblitz2 = u14.Speedblitz2;

                if Speedblitz2 and Speedblitz2.Parent then
                    Vermillion.Beziers.ChargeSpiralBezier.Enable({
                        Origin = Speedblitz2.Root,
                        Part = DragonFinisher.Speedblitz2Bezier.BezierTrail2,
                        Amount = { 1, 2 },
                        Distance = { 20, 25 },
                        EndRadius = { 8, 15 },
                        Height = { 6, 16 },
                        Turns = { -0.8, -1.5 },
                        Duration = { 0.23, 0.4 }
                    }, 13, 0.32);
                end;
            end,

            ["220"] = function() -- Line: 839
                -- upvalues: u14 (copy), TweenService (ref)
                local D = u14.D;

                if D and D.Parent then
                    TweenService:Create(D, TweenInfo.new(0.3, 0), {
                        InFocusRadius = 15,
                        NearIntensity = 0.5
                    }):Play();
                end;
            end,

            ["226"] = function() -- Line: 846
                -- upvalues: u12 (ref), Vermillion (ref)
                if u12 then
                    Vermillion.Lighting.Flash({
                        InDuration = 0.35,
                        OutDuration = 0.01,
                        Brightness = 0.75,
                        Saturation = 0,
                        Contrast = 0.4,
                        Color = Color3.fromRGB(221, 233, 255)
                    });
                end;
            end,

            ["247"] = function() -- Line: 859
                -- upvalues: U (copy), VFXService (ref), DragonFinisher (copy), WorkspaceVFX (ref), Debris (ref)
                if U == nil or U.Parent == nil then
                    return;
                end;

                local v42 = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame) * CFrame.new(-0.00933837891, 0.65466547, -0.568602085, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                local v43 = DragonFinisher.DashEnd:Clone();
                v43.CFrame = v42;
                v43.Parent = WorkspaceVFX;
                VFXService.EmitParticlesInInstance(v43, VFXService.GetGroundColor(v43.Smoke.WorldPosition + Vector3.new(0, 2, 0)));
                Debris.AddItem(v43, 3);
            end,

            ["248"] = function() -- Line: 873
                -- upvalues: u12 (ref), VFXService (ref), ImpactFrames (copy)
                if u12 then
                    VFXService.ImpactFrameSequence(ImpactFrames, nil, false, true, Color3.new(0.7, 0.7, 0.7));
                end;
            end
        };
        local u45 = {};

        for i, _ in u44 do
            local v46 = tonumber(i);
            table.insert(u45, v46);
        end;

        table.sort(u45);

        if u12 then
            local u47 = nil;
            local Camera = u12.Camera;
            local u48 = "FFCam" .. os.clock();
            local u49 = {};
            RunService:BindToRenderStep(u48, Enum.RenderPriority.Camera.Value + 2, function() -- Line: 897
                -- upvalues: Camera (copy), u49 (copy), workspace_CurrentCamera (ref), RunService (ref), u48 (copy)
                if Camera and Camera.Parent then
                    for _, child in Camera:GetChildren() do
                        if child:IsA("Attachment") then
                            local v50 = u49[child];

                            if v50 then
                                child.WorldCFrame = workspace_CurrentCamera.CFrame * v50;
                            else
                                local CFrame2 = child.CFrame;
                                u49[child] = CFrame2;
                                child.WorldCFrame = workspace_CurrentCamera.CFrame * CFrame2;
                            end;
                        end;
                    end;

                    return;
                end;

                RunService:UnbindFromRenderStep(u48);
            end);
            u47 = u12:GetAttributeChangedSignal("Frame"):Connect(function() -- Line: 915
                -- upvalues: u12 (ref), u44 (ref), u47 (ref), u45 (copy)
                local Attribute = u12:GetAttribute("Frame");
                local v51 = 0;

                if typeof(u44) == "table" then
                    for _, _ in u44 do
                        v51 = v51 + 1;
                    end;
                end;

                if v51 <= 0 then
                    if u47 ~= nil then
                        u47:Disconnect();
                    end;

                    u47 = nil;

                    if typeof(u44) == "table" then
                        table.clear(u44);
                    end;

                    u44 = nil;

                    return;
                end;

                for _, v in u45 do
                    if v <= Attribute then
                        local v52 = tostring(v);

                        if typeof(u44[v52]) == "function" then
                            local success, result = pcall(u44[v52]);

                            if not success then
                                warn(result, v52);
                            end;

                            if typeof(u44) == "table" and u44[v52] ~= nil then
                                u44[v52] = nil;
                            end;
                        end;
                    end;
                end;

                local v53 = 0;

                if typeof(u44) == "table" then
                    for _, _ in u44 do
                        v53 = v53 + 1;
                    end;
                end;

                if v53 > 0 then
                    return;
                end;

                if u47 ~= nil then
                    u47:Disconnect();
                end;

                u47 = nil;

                if typeof(u44) == "table" then
                    table.clear(u44);
                end;

                u44 = nil;
            end);
            u12.Destroying:Once(function() -- Line: 965
                -- upvalues: u44 (ref), u47 (ref), workspace_CurrentCamera (ref), u2 (ref), VFXService (ref), u14 (copy), TweenService (ref), AwakeningBarFrame (ref), SkillsUI (ref)
                if typeof(u44) == "table" then
                    table.clear(u44);
                end;

                u44 = nil;

                if u47 ~= nil then
                    u47:Disconnect();
                end;

                u47 = nil;
                workspace_CurrentCamera.CFrame = u2.CFrame * CFrame.Angles(-0.39269908169872414, 0, 0);
                VFXService.UnfadeCooldowns();
                local D = u14.D;

                if D and D.Parent then
                    D:Destroy();
                end;

                local C1 = u14.C1;

                if C1 and C1.Parent then
                    C1:Destroy();
                end;

                local C2 = u14.C2;

                if C2 and C2.Parent then
                    C2:Destroy();
                end;

                local C3 = u14.C3;

                if C3 and C3.Parent then
                    C3:Destroy();
                end;

                local C5 = u14.C5;

                if C5 and C5.Parent then
                    C5:Destroy();
                end;

                local v54 = TweenService:Create(AwakeningBarFrame, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0.5, 0, 1, -75)
                });
                local v55 = TweenService:Create(SkillsUI:WaitForChild("Container"), TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0.5, 0, 1, -3)
                });
                v54:Play();
                v55:Play();
            end);
            VFXService.FadeCooldowns();
            local v56 = TweenService:Create(AwakeningBarFrame, TweenInfo.new(1.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 1.3, 0)
            });
            local v57 = TweenService:Create(SkillsUI:WaitForChild("Container"), TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Position = UDim2.new(0.5, 0, 1.3, 0)
            });
            v56:Play();
            v57:Play();
            VFXService.PushZoom(26);
            VFXService.PopZoom();
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 0.75, 35, 0.2, 0.2, 0.2, true, true);
        else
            task.spawn(function() -- Line: 1006
                -- upvalues: U (copy), Animations (ref), u44 (ref), u45 (copy)
                local v58 = nil;

                for _, v in U.Humanoid.Animator:GetPlayingAnimationTracks() do
                    if v.Animation.AnimationId == "rbxassetid://" .. Animations.FlashstepFuryFinisherUser then
                        v58 = v;
                        break;
                    end;
                end;

                if not v58 then
                    return;
                end;

                while U ~= nil and (U.Parent ~= nil and (v58 ~= nil and v58.IsPlaying)) do
                    local v59 = v58.TimePosition * 60;
                    local v60 = 0;

                    if typeof(u44) == "table" then
                        for _, _ in u44 do
                            v60 = v60 + 1;
                        end;
                    end;

                    if v60 <= 0 then
                        if typeof(u44) == "table" then
                            table.clear(u44);
                        end;

                        u44 = nil;

                        return;
                    end;

                    for _, v in u45 do
                        if v <= v59 then
                            local v61 = tostring(v);

                            if typeof(u44[v61]) == "function" then
                                local success, result = pcall(u44[v61]);

                                if not success then
                                    warn(result, v61);
                                end;

                                if typeof(u44) == "table" and u44[v61] ~= nil then
                                    u44[v61] = nil;
                                end;
                            end;
                        end;
                    end;

                    local v62 = 0;

                    if typeof(u44) == "table" then
                        for _, _ in u44 do
                            v62 = v62 + 1;
                        end;
                    end;

                    if v62 <= 0 then
                        if typeof(u44) == "table" then
                            table.clear(u44);
                        end;

                        u44 = nil;

                        return;
                    end;

                    task.wait();
                end;
            end);
        end;
    end,

    FFRigs = function(p63) -- Line: 1068, Name: FFRigs
        -- upvalues: Animations (copy), Assets (copy), WorkspaceVFX (copy), VFXService (copy), Vermillion (copy), Debris (copy)
        local U = p63.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v64 = { "FlashstepFury", "FlashstepFuryHitSound" };

        for _, child in U:GetChildren() do
            if child:IsA("Configuration") and table.find(v64, child.Name) then
                child:Destroy();
            end;
        end;

        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://" .. Animations.FlashstepFuryFinisherUserClone;
        local Animation2 = Instance.new("Animation");
        Animation2.AnimationId = "rbxassetid://" .. Animations.FlashstepFuryFinisherDragon;
        local u65 = Assets.CharacterStorage.Shinji.FinisherCloneTemplate:Clone();
        u65.HumanoidRootPart.CollisionGroup = "Nothing";
        u65.Head.CollisionGroup = "Nothing";
        u65.Torso.CollisionGroup = "Nothing";
        u65["Right Arm"].CollisionGroup = "Nothing";
        u65["Left Arm"].CollisionGroup = "Nothing";
        u65["Right Leg"].CollisionGroup = "Nothing";
        u65["Left Leg"].CollisionGroup = "Nothing";
        local Motor6D = Instance.new("Motor6D");
        Motor6D.Part0 = U.HumanoidRootPart;
        Motor6D.Part1 = u65.HumanoidRootPart;
        Motor6D.Parent = u65.HumanoidRootPart;
        u65.Parent = WorkspaceVFX;
        local u66 = Assets.Parts.Shinji.DragonHead:Clone();
        u66.Attach.Part0 = U.HumanoidRootPart;
        u66.Parent = WorkspaceVFX;
        local u67 = nil;
        u67 = U.ChildAdded:Connect(function(p68) -- Line: 1109
            -- upvalues: u67 (ref), Assets (ref), u65 (copy), VFXService (ref), Vermillion (ref)
            if p68:IsA("Configuration") and p68.Name == "DragonAfterImageFX" then
                if u67 ~= nil then
                    u67:Disconnect();
                end;

                u67 = nil;
                local v69 = Assets.Particles.Shinji.DragonFinisher["#Torso2"]:Clone();
                v69.Parent = u65.Torso;
                VFXService.EmitParticlesInInstance(v69);
                Vermillion.Special.AfterImage.Enable(u65, {
                    Interval = 0.15,
                    FadeTime = 0.4,
                    Duration = 0.5
                });
                Vermillion.Lighting.PointLight({
                    Duration = 0.9,
                    InitialRange = 14,
                    EndRange = 6,
                    InitialBrightness = 11,
                    Parent = u65.Torso,
                    Color = Color3.fromRGB(90, 134, 255)
                });
            end;
        end);
        VFXService.CreateBind(U, "FlashstepFuryRigs", function() -- Line: 1131
            -- upvalues: u67 (ref), u65 (copy), U (copy), VFXService (ref), u66 (copy), Assets (ref), WorkspaceVFX (ref), Vermillion (ref), Debris (ref)
            if u67 ~= nil then
                u67:Disconnect();
            end;

            u67 = nil;

            if u65 ~= nil and u65.Parent ~= nil then
                u65:Destroy();
            end;

            if U == nil or (U.Parent == nil or not U:GetAttribute("FFBite")) then
                if u66 ~= nil and u66.Parent ~= nil then
                    u66:Destroy();
                end;

                return;
            end;

            local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
            u66.Attach:Destroy();
            u66.RootPart.Anchored = true;
            local DragonFinisher = Assets.Particles.Shinji.DragonFinisher;
            local v70 = DragonFinisher.Bite:Clone();
            v70:PivotTo(UprightCFrame * CFrame.new(-0.00933837891, 0.65466547, -0.568602085, 1, 0, 0, 0, 1, 0, 0, 0, 1));
            v70.Parent = WorkspaceVFX;
            VFXService.EmitParticlesInInstance(v70, VFXService.GetGroundColor(v70.Bite.Smoke.WorldPosition + Vector3.new(0, 2, 0)));
            Vermillion.Lighting.HighlightSequence({
                Model = u66,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = 0,
                        OutlineTransparency = -2,
                        FillColor = Color3.fromRGB(137, 188, 255),
                        OutlineColor = Color3.fromRGB(49, 94, 255)
                    },
                    {
                        Time = 0.2,
                        FillTransparency = 1,
                        OutlineTransparency = 0,
                        OutlineColor = Color3.fromRGB(98, 158, 255)
                    },
                    {
                        Time = 0.25,
                        FillTransparency = 0,
                        OutlineTransparency = 1,
                        OutlineColor = Color3.fromRGB(255, 255, 255)
                    },
                    {
                        Time = 0.3,
                        FillTransparency = 1,
                        OutlineTransparency = 0,
                        OutlineColor = Color3.fromRGB(98, 158, 255)
                    },
                    {
                        Time = 0.5,
                        FillTransparency = 1,
                        OutlineTransparency = 1,
                        OutlineColor = Color3.fromRGB(52, 106, 255)
                    }
                }
            });
            Vermillion.Lighting.PointLight({
                Duration = 0.8,
                InitialRange = 11,
                EndRange = 3,
                InitialBrightness = 15,
                Parent = u66.RootPart,
                Color = Color3.fromRGB(90, 134, 255)
            });
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = WorkspaceVFX;
            Attachment.WorldCFrame = UprightCFrame * CFrame.new(0.0702645928, 0.033591032, 2.26333451, 1.00000238, 0, 0, 0, 1, 0, 0, 0, 1.00000238);
            Vermillion.Special.Lightning.Enable(Attachment, {
                DirectionMode = "Random",
                Thickness = 0.6,
                Segments = 14,
                Arc = 6,
                ArcVariance = 3,
                ArcDetail = 3,
                Chaos = 3,
                FlickerRate = 15,
                FadeTime = 0.5,
                PulseSpeed = 15,
                PulseStrength = 1,
                SizePulse = 0.5,
                Distance = {
                    Min = 55,
                    Max = 65
                },
                Spread = {
                    Min = 0,
                    Max = 360
                },
                Color = Color3.fromRGB(49, 138, 255),
                Life = {
                    Min = 0.2,
                    Max = 0.54
                },
                Branches = {
                    Count = 1,
                    Length = 0.2,
                    ThicknessScale = 0.3,
                    Spread = 100
                },
                Highlight = {
                    FillTransparency = -0.15,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(73, 143, 255),
                    DepthMode = Enum.HighlightDepthMode.Occluded
                }
            }, 11, 0.4);
            local Torso = U:FindFirstChild("Torso");

            if Torso and Torso.Parent then
                local v71 = DragonFinisher["#Torso3"]:Clone();
                v71.Parent = Torso;
                VFXService.EmitParticlesInInstance(v71);
                Debris.AddItem(v71, 3);
                Vermillion.Special.Lightning.Enable(Torso, {
                    DirectionMode = "Random",
                    Thickness = 0.32,
                    Segments = 11,
                    Arc = 4,
                    ArcVariance = 2,
                    ArcDetail = 2,
                    Chaos = 3,
                    FlickerRate = 15,
                    FadeTime = 0.5,
                    PulseSpeed = 15,
                    PulseStrength = 1,
                    SizePulse = 0.5,
                    Distance = {
                        Min = 55,
                        Max = 65
                    },
                    Spread = {
                        Min = 0,
                        Max = 360
                    },
                    Color = Color3.fromRGB(49, 138, 255),
                    Life = {
                        Min = 0.2,
                        Max = 0.54
                    },
                    Branches = {
                        Count = 1,
                        Length = 0.2,
                        ThicknessScale = 0.3,
                        Spread = 100
                    },
                    Highlight = {
                        FillTransparency = -0.15,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(73, 143, 255),
                        DepthMode = Enum.HighlightDepthMode.Occluded
                    }
                }, 5, 0.23);
                Vermillion.Special.Lightning.Enable(Torso, {
                    DirectionMode = "Random",
                    Thickness = 0.45,
                    Segments = 11,
                    Arc = 4,
                    ArcVariance = 2,
                    ArcDetail = 2,
                    Chaos = 1,
                    FlickerRate = 15,
                    FadeTime = 0.5,
                    PulseSpeed = 15,
                    PulseStrength = 1,
                    SizePulse = 0.5,
                    Distance = {
                        Min = 35,
                        Max = 45
                    },
                    Spread = {
                        Min = 0,
                        Max = 360
                    },
                    Color = Color3.fromRGB(49, 138, 255),
                    Life = {
                        Min = 0.032,
                        Max = 0.06
                    },
                    Branches = {
                        Count = 0.2,
                        Length = 0.3,
                        ThicknessScale = 0.3,
                        Spread = 100
                    },
                    Highlight = {
                        FillTransparency = -0.15,
                        OutlineTransparency = 0,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(73, 143, 255),
                        DepthMode = Enum.HighlightDepthMode.Occluded
                    }
                }, 25, 0.75);
                Vermillion.Lighting.PointLight({
                    Duration = 1.33,
                    InitialRange = 11,
                    EndRange = 3,
                    InitialBrightness = 15,
                    Parent = Torso,
                    Color = Color3.fromRGB(90, 134, 255)
                });
            end;

            local v72 = UprightCFrame * CFrame.new(-0.00933837891, 0.65466547, -0.568602085, 1, 0, 0, 0, 1, 0, 0, 0, 1);
            local v73 = DragonFinisher.Slide:Clone();
            v73.CFrame = v72;
            local v74 = DragonFinisher.PushAway:Clone();
            v74.CFrame = v72;
            v73.Parent = WorkspaceVFX;
            v74.Parent = WorkspaceVFX;
            local GroundColor = VFXService.GetGroundColor(v73.Smoke.WorldPosition + Vector3.new(0, 1, 0));
            VFXService.EmitParticlesInInstance(v73, GroundColor);
            VFXService.EmitParticlesInInstance(v74, GroundColor);
            Vermillion.Meshes.GroupEmit(DragonFinisher.Mesh.Slide:GetChildren(), UprightCFrame);
            Vermillion.Meshes.GroupEmit(DragonFinisher.Mesh.PushAway:GetChildren(), v74);
            local u75 = DragonFinisher.EndAttach:Clone();
            u75.Attach.Part0 = U.HumanoidRootPart;
            u75.Parent = WorkspaceVFX;
            Debris.AddItem(u75, 3.5);
            VFXService.EmitParticlesInInstance(u75, GroundColor);
            task.delay(0.7, function() -- Line: 1315
                -- upvalues: u75 (copy), VFXService (ref)
                if u75 and u75.Parent then
                    VFXService.TweenBeamTransparency(u75.a1.Trail, 0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 1);
                end;
            end);
            Debris.AddItem(v74, 3.5);
            Debris.AddItem(v73, 3);
            Debris.AddItem(Attachment, 3);
            Debris.AddItem(u66, 4);
            Debris.AddItem(v70);
            Vermillion.Beziers.ChargeSpiralBezier.Enable({
                Direction = "backward",
                Style = "UWPAccelerate",
                LockToPart = false,
                StartScale = 0.7,
                EndScale = 0,
                Spin = 35,
                Origin = u75.BezierFollow,
                Target = Torso,
                Part = DragonFinisher.Trail,
                Amount = { 2, 4 },
                Distance = { 1, 5 },
                EndRadius = { 1, 1 },
                Height = { 55, 5 },
                Turns = { 0.4, 0.7 },
                Duration = { 0.15, 0.25 }
            }, 11, 0.5);
            Vermillion.Lighting.HighlightSequence({
                Model = U,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = -1,
                        OutlineTransparency = -2,
                        FillColor = Color3.fromRGB(137, 188, 255),
                        OutlineColor = Color3.fromRGB(49, 94, 255)
                    },
                    {
                        Time = 0.2,
                        FillTransparency = 1,
                        OutlineTransparency = -1,
                        OutlineColor = Color3.fromRGB(98, 158, 255)
                    },
                    {
                        Time = 0.3,
                        FillTransparency = 1,
                        OutlineTransparency = -3,
                        OutlineColor = Color3.fromRGB(52, 106, 255)
                    },
                    {
                        Time = 0.4,
                        FillTransparency = 1,
                        OutlineTransparency = -2,
                        OutlineColor = Color3.fromRGB(98, 158, 255)
                    },
                    {
                        Time = 0.5,
                        FillTransparency = 1,
                        OutlineTransparency = -1,
                        OutlineColor = Color3.fromRGB(52, 106, 255)
                    }
                }
            });
            Vermillion.Lighting.HighlightSequence({
                Model = U,
                Keyframes = {
                    {
                        Time = 0,
                        FillTransparency = -1,
                        OutlineTransparency = -2,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(49, 94, 255)
                    },
                    {
                        Time = 0.2,
                        FillTransparency = 0,
                        OutlineTransparency = -1,
                        FillColor = Color3.fromRGB(0, 0, 0),
                        OutlineColor = Color3.fromRGB(98, 158, 255)
                    },
                    {
                        Time = 0.3,
                        FillTransparency = 0,
                        OutlineTransparency = -3,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(52, 106, 255)
                    },
                    {
                        Time = 0.31,
                        FillTransparency = -1,
                        OutlineTransparency = -2,
                        FillColor = Color3.fromRGB(255, 255, 255),
                        OutlineColor = Color3.fromRGB(49, 94, 255)
                    }
                }
            });
        end);
        local v76 = u65.Humanoid.Animator:LoadAnimation(Animation);
        v76.Priority = Enum.AnimationPriority.Action4;
        local v77 = u66.AnimationController.Animator:LoadAnimation(Animation2);
        v77.Priority = Enum.AnimationPriority.Action4;

        if v76 ~= nil then
            v76:Play(0);
        end;

        if v77 ~= nil then
            v77:Play(0);
        end;

        VFXService.MatchCharacter(U, u65);
    end,

    EFFRigs = function(p78) -- Line: 1384, Name: EFFRigs
        -- upvalues: VFXService (copy)
        local U = p78.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "FlashstepFuryRigs", true);
    end,

    FFBite = function(p79) -- Line: 1394, Name: FFBite
        -- upvalues: VFXService (copy), u1 (ref), u3 (ref), workspace_CurrentCamera (copy), u2 (ref), TweenService (copy), Debris (copy), Assets (copy), WorkspaceVFX (copy), RunService (copy)
        local U = p79.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        U:SetAttribute("FFBite", true);
        VFXService.DestroyBind(U, "FlashstepFuryRigs", true);
        U:SetAttribute("FFBite", nil);

        if U == u1 or p79.T then
            u3.CameraOffset = Vector3.new(0, 10, 0);
            VFXService.EndImpactFrameSequences();
            VFXService.ScreenFlash(nil, nil, nil, 0.55);
            VFXService.PushZoom(36);
            workspace_CurrentCamera.CFrame = u2.CFrame * CFrame.Angles(-0.39269908169872414, 0, 0);
            VFXService.EndCutscene();
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 0.85, 38, 0.6, 0.6, 0.6);
            VFXService.PopZoom();

            if U == u1 then
                for _, child in u2:GetChildren() do
                    if child:IsA("BodyVelocity") then
                        child:Destroy();
                    end;
                end;

                local BodyVelocity = Instance.new("BodyVelocity");
                BodyVelocity.MaxForce = Vector3.new(120000, 0, 120000);
                local NumberValue = Instance.new("NumberValue");
                NumberValue.Value = 300;
                BodyVelocity.Parent = u2;
                task.spawn(function() -- Line: 1427
                    -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy)
                    while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                        BodyVelocity.Velocity = -u2.CFrame.LookVector * NumberValue.Value;
                        task.wait();
                    end;
                end);
                TweenService:Create(NumberValue, TweenInfo.new(1.4, 8, 1), {
                    Value = 0
                }):Play();
                Debris.AddItem(BodyVelocity, 1.4);
            end;

            local u80 = Assets.Particles.Shinji.DragonFinisher.C4:Clone();
            u80.Parent = WorkspaceVFX;
            local CFrame_new_ret = CFrame.new(0.0342264175, 1.90734863e-6, -1.30082703, 1, -3.7252903e-9, 0, -3.7252903e-9, 1, 0, 0, 0, 1);
            local CFrame_new_ret2 = CFrame.new(0, 0, -1);
            local P = u80.P;
            local u81 = "FFBite" .. os.clock();
            RunService:BindToRenderStep(u81, Enum.RenderPriority.Camera.Value + 2, function() -- Line: 1447
                -- upvalues: u80 (copy), workspace_CurrentCamera (ref), CFrame_new_ret (copy), P (copy), CFrame_new_ret2 (copy), RunService (ref), u81 (copy)
                if u80 == nil or u80.Parent == nil then
                    RunService:UnbindFromRenderStep(u81);

                    return;
                end;

                local CFrame2 = workspace_CurrentCamera.CFrame;
                u80.WorldCFrame = CFrame2 * CFrame_new_ret;
                P.CFrame = CFrame2 * CFrame_new_ret2;
            end);
            Debris.AddItem(u80, 2);
            VFXService.EmitParticlesInInstance(u80);
        end;
    end,

    FlashstepFuryHitSound = function(p82) -- Line: 1463, Name: FlashstepFuryHitSound
        -- upvalues: VFXService (copy), SFXService (copy)
        local U = p82.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u83 = nil;
        local u84 = VFXService.CreateBind(U, "FlashstepFuryHitSound", function() -- Line: 1471
            -- upvalues: u83 (ref)
            pcall(function() -- Line: 1472
                -- upvalues: u83 (ref)
                task.cancel(u83);
            end);
        end);
        u83 = task.spawn(function() -- Line: 1477
            -- upvalues: U (copy), u84 (copy), SFXService (ref)
            local HumanoidRootPart = U.HumanoidRootPart;

            while U ~= nil and (U.Parent ~= nil and (u84 ~= nil and u84.Parent ~= nil)) do
                local math_random_ret = math.random(1, 4);
                SFXService.PlaySoundInInstance(HumanoidRootPart, "FlashstepFuryHit" .. math_random_ret);
                task.wait(0.08);
            end;

            if u84 == nil or u84.Parent == nil then
                return;
            end;

            u84:Destroy();
        end);
    end,

    EndFlashstepFuryHitSound = function(p85) -- Line: 1497, Name: EndFlashstepFuryHitSound
        -- upvalues: VFXService (copy)
        local U = p85.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "FlashstepFuryHitSound", true);
    end,

    FlashstepFurySound = function(p86) -- Line: 1507, Name: FlashstepFurySound
        -- upvalues: SFXService (copy), TweenService (copy), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), u1 (ref)
        local U = p86.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u87 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "FlashstepFury");
        local u88 = TweenService:Create(u87, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Volume = 0
        });
        u88.Completed:Once(function() -- Line: 1517
            -- upvalues: u87 (copy)
            if u87 ~= nil and u87.Parent ~= nil then
                u87:Destroy();
            end;
        end);
        local u89 = VFXService.CreateBind(U, "FlashstepFurySound", function() -- Line: 1523
            -- upvalues: u87 (copy), u88 (copy)
            if u87 ~= nil and u87.Parent ~= nil then
                u87:SetAttribute("DefaultVolume", nil);
                u88:Play();
            end;
        end);
        u87.Ended:Once(function() -- Line: 1530
            -- upvalues: u89 (copy)
            if u89 ~= nil and u89.Parent ~= nil then
                u89:Destroy();
            end;
        end);
        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "FlashstepFuryInit");
        local u90 = Assets.Particles.Shinji.LightningFlashFinisher.LightningTwitch:Clone();
        u90.Attach.Part0 = U.HumanoidRootPart;
        u90.Parent = WorkspaceVFX;
        Debris.AddItem(u90, 1);
        VFXService.EmitParticlesInInstance(u90);
        task.delay(0.175, function() -- Line: 1543
            -- upvalues: u90 (copy)
            if u90 ~= nil and u90.Parent ~= nil then
                for _, v in u90:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;
            end;
        end);
        VFXService.DestroyBind(U, "IE", true);

        for _, descendant in U:GetDescendants() do
            if descendant:GetAttribute("IE") == nil then
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant:SetAttribute("IE", descendant.Transparency);
                    descendant.Transparency = 1;
                end;

                if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                    descendant:SetAttribute("IE", descendant.Enabled);
                    descendant.Enabled = false;
                end;
            end;
        end;

        local u91 = nil;
        VFXService.CreateBind(U, "IE", function() -- Line: 1567
            -- upvalues: u91 (ref), U (copy)
            if u91 ~= nil then
                u91:Disconnect();
            end;

            u91 = nil;

            if U ~= nil and U.Parent ~= nil then
                for _, descendant in U:GetDescendants() do
                    if descendant:GetAttribute("IE") ~= nil then
                        local Attribute = descendant:GetAttribute("IE");
                        local v92 = typeof(Attribute);

                        if v92 == "number" then
                            descendant:SetAttribute("IE", nil);
                            descendant.Transparency = Attribute;
                        elseif v92 == "boolean" then
                            descendant:SetAttribute("IE", nil);
                            descendant.Enabled = Attribute;
                        end;
                    end;
                end;
            end;
        end);
        u91 = U.ChildAdded:Connect(function(u93) -- Line: 1588
            -- upvalues: U (copy)
            if U == nil or U.Parent == nil then
                return;
            end;

            if u93:IsA("BasePart") then
                u93:SetAttribute("IE", u93.Transparency);
                u93.Transparency = 1;

                for _, descendant in u93:GetDescendants() do
                    if descendant:GetAttribute("IE") == nil then
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            descendant:SetAttribute("IE", descendant.Transparency);
                            descendant.Transparency = 1;
                        end;

                        if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                            descendant:SetAttribute("IE", descendant.Enabled);
                            descendant.Enabled = false;
                        end;
                    end;
                end;
            else
                for _, descendant in u93:GetDescendants() do
                    if descendant:GetAttribute("IE") == nil then
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            descendant:SetAttribute("IE", descendant.Transparency);
                            descendant.Transparency = 1;
                        end;

                        if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                            descendant:SetAttribute("IE", descendant.Enabled);
                            descendant.Enabled = false;
                        end;
                    end;
                end;

                task.spawn(function() -- Line: 1616
                    -- upvalues: u93 (copy), U (ref)
                    task.wait();

                    if u93 ~= nil and (u93.Parent ~= nil and u93.Parent == U) then
                        for _, descendant in u93:GetDescendants() do
                            if descendant:GetAttribute("IE") == nil then
                                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                    descendant:SetAttribute("IE", descendant.Transparency);
                                    descendant.Transparency = 1;
                                end;

                                if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                                    descendant:SetAttribute("IE", descendant.Enabled);
                                    descendant.Enabled = false;
                                end;
                            end;
                        end;
                    end;
                end);
            end;

            for _, descendant in U:GetDescendants() do
                if descendant:GetAttribute("IE") == nil then
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant:SetAttribute("IE", descendant.Transparency);
                        descendant.Transparency = 1;
                    end;

                    if descendant:IsA("BillboardGui") and descendant.Name ~= "ConsoleLockOnUI" or descendant:IsA("Highlight") then
                        descendant:SetAttribute("IE", descendant.Enabled);
                        descendant.Enabled = false;
                    end;
                end;
            end;
        end);

        if U == u1 then
            local Attribute = u1:GetAttribute("Combo");
            local Attribute2 = u1:GetAttribute("ComboTime");

            if typeof(Attribute2) == "number" and typeof(Attribute) == "number" then
                if os.clock() - Attribute2 > 2.25 then
                    u1:SetAttribute("FFCombo", 1);
                elseif Attribute >= 3 then
                    u1:SetAttribute("FFCombo", 4);
                else
                    u1:SetAttribute("FFCombo", 1);
                end;
            end;

            VFXService.ShakeCamera(0, 0.25, 18, 0.25, 0.25, 0.25);
        end;
    end,

    EndFlashstepFurySound = function(p94) -- Line: 1669, Name: EndFlashstepFurySound
        -- upvalues: VFXService (copy)
        local U = p94.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "FlashstepFurySound", true);
    end,

    FlashstepFuryGround = function(p95) -- Line: 1679, Name: FlashstepFuryGround
        -- upvalues: Assets (copy), VFXService (copy), Debris (copy), u1 (ref)
        local U = p95.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local v96 = Assets.Particles.Shinji.FlashstepFury.Ground.Attachment:Clone();
        v96.Parent = U.HumanoidRootPart;
        VFXService.EmitParticlesInInstance(v96);
        Debris.AddItem(v96, 3);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.35, 16, 0.23, 0.23, 0.23);
        end;
    end,

    FlashstepFuryDash = function(p97) -- Line: 1696, Name: FlashstepFuryDash
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local C = p97.C;
        local v98 = Assets.Particles.Shinji.FlashstepFury.Dash:Clone();
        v98.CFrame = C;
        v98.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v98);
        Debris.AddItem(v98, 1.25);
    end,

    FlashstepFury = function(p99) -- Line: 1708, Name: FlashstepFury
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), TweenService (copy), Random_new_ret (copy), u1 (ref)
        local U = p99.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        local u100 = Assets.Particles.Shinji.FlashstepFury.Barrage:Clone();
        u100.Motor.Part0 = U.HumanoidRootPart;
        u100.Motor.Part1 = u100.Main;
        u100.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(u100);
        local u101 = Assets.Particles.Shinji.FlashstepFury.Trail:Clone();
        local u102 = nil;
        local u103 = nil;
        local u104 = VFXService.CreateBind(U, "FlashstepFury", function() -- Line: 1729
            -- upvalues: u100 (copy), Debris (ref), u101 (copy), u102 (ref), u103 (ref)
            if u100 ~= nil and u100.Parent ~= nil then
                u100.Motor:Destroy();
                u100.Main.Anchored = true;

                for _, v in u100:QueryDescendants("ParticleEmitter") do
                    v.Enabled = false;
                end;

                Debris.AddItem(u100, 5);
            end;

            if u101 ~= nil and u101.Parent ~= nil then
                u101.Trail.Enabled = false;
                Debris.AddItem(u101, 1);
            end;

            pcall(function() -- Line: 1742
                -- upvalues: u102 (ref)
                task.cancel(u102);
            end);
            pcall(function() -- Line: 1745
                -- upvalues: u103 (ref)
                task.cancel(u103);
            end);
        end);
        local MeshV1 = Assets.Particles.Shinji.FlashstepFury.MeshV1;
        local MeshV3 = Assets.Particles.Shinji.FlashstepFury.MeshV3;
        u102 = task.spawn(function() -- Line: 1753
            -- upvalues: u101 (copy), WorkspaceVFX (ref), u100 (copy), u104 (copy), U (copy), TweenService (ref)
            u101.Parent = WorkspaceVFX;
            local Children = u100.Other.TPPositions:GetChildren();
            local v105 = #Children;
            local TweenInfo_new_ret = TweenInfo.new(0.085, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local math_random_ret = math.random(1, v105);
            u101.Position = Children[math_random_ret].WorldPosition;

            while task.wait(0.085) and (u104 ~= nil and (u104.Parent ~= nil and (U ~= nil and (U.Parent ~= nil and (u100 ~= nil and (u100.Parent ~= nil and (u101 ~= nil and u101.Parent ~= nil))))))) do
                local math_random_ret2 = math.random(1, v105);

                if math_random_ret2 == math_random_ret then
                    if math_random_ret2 == v105 then
                        math_random_ret = math_random_ret2 - 1;
                    elseif math_random_ret2 == 1 then
                        math_random_ret = v105;
                    else
                        math_random_ret = math_random_ret2;
                    end;
                else
                    math_random_ret = math_random_ret2;
                end;

                TweenService:Create(u101, TweenInfo_new_ret, {
                    Position = Children[math_random_ret].WorldPosition
                }):Play();
            end;
        end);
        local u106 = { "rbxassetid://118732307151738", "rbxassetid://114035057746894", "rbxassetid://106717354409278", "rbxassetid://81199216780261", "rbxassetid://104476442544598", "rbxassetid://70544940294292", "rbxassetid://112556412201115", "rbxassetid://115568724978659", "rbxassetid://119869359296731", "rbxassetid://82027411543852", "rbxassetid://138272338101918", "rbxassetid://113931752975960", "rbxassetid://139049414760924", "rbxassetid://109409212174645", "rbxassetid://137361232696165", "rbxassetid://140082944371169", "rbxassetid://130476731732678", "rbxassetid://104357469293344", "rbxassetid://110185360006550", "rbxassetid://73588216196745", "rbxassetid://132932505422870", "rbxassetid://99145391194660", "rbxassetid://89332408324061", "rbxassetid://115680339578677", "rbxassetid://96195681741140" };
        u103 = task.spawn(function() -- Line: 1810
            -- upvalues: u104 (copy), U (copy), u100 (copy), MeshV1 (copy), Random_new_ret (ref), TweenService (ref), WorkspaceVFX (ref), MeshV3 (copy), u106 (copy)
            local TweenInfo_new_ret = TweenInfo.new(0.1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local CFrame_Angles_ret = CFrame.Angles(0, 1.5707963267948966, 0);
            local CFrame_Angles_ret2 = CFrame.Angles(0, 3.141592653589793, 0);

            while task.wait(0.1) and (u104 ~= nil and (u104.Parent ~= nil and (U ~= nil and (U.Parent ~= nil and (u100 ~= nil and u100.Parent ~= nil))))) do
                local CFrame2 = u100.Beams.CFrame;

                for i = 1, 2 do
                    local u107 = MeshV1:Clone();
                    u107.CFrame = CFrame2 * CFrame.Angles(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793));
                    local v108 = TweenService:Create(u107, TweenInfo_new_ret, {
                        Transparency = 1,
                        Size = Vector3.new(53.294624, 12.052125, 53.294624),
                        CFrame = u107.CFrame * CFrame_Angles_ret
                    });
                    v108.Completed:Once(function() -- Line: 1824
                        -- upvalues: u107 (copy)
                        if u107 ~= nil and u107.Parent ~= nil then
                            u107:Destroy();
                        end;
                    end);
                    u107.Parent = WorkspaceVFX;
                    v108:Play();
                    local _ = i;
                end;

                local u109 = MeshV3:Clone();
                u109.CFrame = CFrame2 * CFrame.Angles(Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793), Random_new_ret:NextNumber(-3.141592653589793, 3.141592653589793));
                local v110 = TweenService:Create(u109, TweenInfo_new_ret2, {
                    Transparency = 1,
                    Size = Vector3.new(58.309998, 25.0625, 58.309998),
                    CFrame = u109.CFrame * CFrame_Angles_ret2
                });
                v110.Completed:Once(function() -- Line: 1835
                    -- upvalues: u109 (copy)
                    if u109 ~= nil and u109.Parent ~= nil then
                        u109:Destroy();
                    end;
                end);
                u109.Parent = WorkspaceVFX;
                v110:Play();
                task.spawn(function() -- Line: 1842
                    -- upvalues: u106 (ref), u109 (copy)
                    for i = 1, #u106 do
                        if u109 == nil or u109.Parent == nil then
                            break;
                        end;

                        u109.Decal.Texture = u106[i];
                        task.wait(0.022222222222222223);
                        local _ = i;
                    end;
                end);
            end;
        end);

        if U == u1 then
            VFXService.EndCameraShake();
            VFXService.ShakeCamera(0, 0.3, 35.6025, 0.55, 0.55, 0.45);
            task.delay(0.2, function() -- Line: 1862
                -- upvalues: u104 (copy), VFXService (ref)
                if u104 ~= nil and u104.Parent ~= nil then
                    VFXService.EndCameraShake();
                    VFXService.ShakeCamera(0, 9, 28.5, 0.14, 0.14, 0.125);
                end;
            end);
        end;
    end,

    FlashstepFuryShake = function(p111) -- Line: 1872, Name: FlashstepFuryShake
        -- upvalues: VFXService (copy), u1 (ref)
        local u112 = VFXService.CreateBind(u1, "FlashstepFuryShake", function() -- Line: 1874
            -- upvalues: VFXService (ref)
            VFXService.EndCameraShake();
        end);
        VFXService.EndCameraShake();
        VFXService.ShakeCamera(0, 0.3, 35.6025, 0.55, 0.55, 0.45);
        task.delay(0.2, function() -- Line: 1880
            -- upvalues: u112 (copy), VFXService (ref)
            if u112 ~= nil and u112.Parent ~= nil then
                VFXService.EndCameraShake();
                VFXService.ShakeCamera(0, 9, 30.2, 0.325, 0.325, 0.25);
            end;
        end);
    end,

    EndFlashstepFuryShake = function(p113) -- Line: 1889, Name: EndFlashstepFuryShake
        -- upvalues: VFXService (copy), u1 (ref)
        VFXService.DestroyBind(u1, "FlashstepFuryShake", true);
        VFXService.ShakeCamera(0, 0.33, 32, 0.385, 0.385, 0.285);
    end,

    EndFlashstepFury = function(p114) -- Line: 1896, Name: EndFlashstepFury
        -- upvalues: VFXService (copy), u1 (ref), Assets (copy), WorkspaceVFX (copy), TweenService (copy), Debris (copy)
        local U = p114.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "FlashstepFury", true);

        if U == u1 then
            VFXService.EndCameraShake();

            if p114.E == true then
                VFXService.ShakeCamera(0, 0.33, 32, 0.385, 0.385, 0.285);
            end;
        end;

        if p114.E == true then
            local FlashstepFury = Assets.Particles.Shinji.FlashstepFury;
            local Position = U.Torso.Position;
            local vector_create_ret = vector.create(Position.X, U.HumanoidRootPart.Position.Y + 2, Position.Z);
            local v115 = FlashstepFury.End:Clone();
            v115.Position = vector_create_ret;
            v115.Parent = WorkspaceVFX;
            local v116 = FlashstepFury.EndStar:Clone();
            v116.Motor.Part1 = U.Torso;
            v116.Parent = WorkspaceVFX;
            local CFrame_Angles_ret = CFrame.Angles(0, 3.141592653589793, 0);
            TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local u117 = FlashstepFury.EndMesh1:Clone();
            u117.Position = vector_create_ret;
            u117.Parent = WorkspaceVFX;
            local u118 = FlashstepFury.EndMesh2:Clone();
            u118.Position = vector_create_ret;
            u118.Parent = WorkspaceVFX;
            local u119 = FlashstepFury.EndMesh3:Clone();
            u119.Position = vector_create_ret;
            u119.Parent = WorkspaceVFX;
            local v120 = FlashstepFury.TrailSwirl:Clone();
            v120.Position = vector_create_ret;
            v120.Parent = WorkspaceVFX;
            local TweenInfo_new_ret = TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
            local TweenInfo_new_ret2 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            local v121 = TweenService:Create(u117, TweenInfo.new(0.45, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Size = Vector3.new(87.130005, 11.349, 87.130005),
                Transparency = 1,
                CFrame = u117.CFrame * CFrame_Angles_ret
            });
            local v122 = TweenService:Create(u118, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Size = Vector3.new(32.13, 56.349, 32.13),
                Transparency = 1,
                CFrame = u118.CFrame * CFrame_Angles_ret
            });
            local v123 = TweenService:Create(u119, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                Size = Vector3.new(72.373, 10.713, 72.373)
            });
            local v124 = TweenService:Create(u119, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Transparency = 1,
                CFrame = u119.CFrame * CFrame_Angles_ret
            });
            local v125 = TweenService:Create(v120, TweenInfo.new(0.75, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                CFrame = v120.CFrame * CFrame_Angles_ret
            });
            v121.Completed:Once(function() -- Line: 1951
                -- upvalues: u117 (copy)
                if u117 ~= nil and u117.Parent ~= nil then
                    u117:Destroy();
                end;
            end);
            v122.Completed:Once(function() -- Line: 1957
                -- upvalues: u118 (copy)
                if u118 ~= nil and u118.Parent ~= nil then
                    u118:Destroy();
                end;
            end);
            v124.Completed:Once(function() -- Line: 1963
                -- upvalues: u119 (copy)
                if u119 ~= nil and u119.Parent ~= nil then
                    u119:Destroy();
                end;
            end);
            local v126 = {};

            for _, descendant in v120:GetDescendants() do
                if descendant:IsA("Beam") then
                    descendant.TextureSpeed = descendant.TextureSpeed * 2;
                    local v127 = TweenService:Create(descendant, TweenInfo_new_ret, {
                        CurveSize0 = descendant.CurveSize0 * 2,
                        CurveSize1 = descendant.CurveSize1 * 2,
                        TextureSpeed = descendant.TextureSpeed * 0.1
                    });
                    local v128 = TweenService:Create(descendant, TweenInfo_new_ret2, {
                        Width0 = 0,
                        Width1 = 0
                    });
                    table.insert(v126, v127);
                    table.insert(v126, v128);
                elseif descendant:IsA("Attachment") then
                    local v129 = TweenService:Create(descendant, TweenInfo_new_ret, {
                        Position = descendant.Position * 2
                    });
                    table.insert(v126, v129);
                end;
            end;

            v121:Play();
            v122:Play();
            v123:Play();
            v124:Play();
            v125:Play();

            for _, v in v126 do
                if v ~= nil then
                    v:Play();
                end;
            end;

            VFXService.EmitParticlesInInstance(v115);
            VFXService.EmitParticlesInInstance(v116);
            Debris.AddItem(v115, 4.8);
            Debris.AddItem(v116, 1);
            Debris.AddItem(v120, 0.35);
        end;

        VFXService.DestroyBind(U, "FlashstepFuryHitSound", true);
    end,

    VirguleUpFinisherSubject = function(p130) -- Line: 2004, Name: VirguleUpFinisherSubject
        -- upvalues: workspace_CurrentCamera (copy), u2 (ref), TargetSubject (copy)
        workspace_CurrentCamera.CameraSubject = u2;
        TargetSubject.Value = u2;
    end,

    VirguleUpFinisherTransparent = function(p131) -- Line: 2011, Name: VirguleUpFinisherTransparent
        -- upvalues: TweenService (copy)
        local On = p131.On;

        if On == nil or On.Parent == nil then
            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out);
        (function(p132) -- Line: 2018, Name: Hide
            -- upvalues: TweenService (ref), TweenInfo_new_ret (copy)
            for _, descendant in p132:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.Transparency = 1;
                elseif descendant:IsA("BillboardGui") then
                    descendant.Enabled = false;
                elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                    descendant.Enabled = false;
                elseif descendant:IsA("Beam") then
                    TweenService:Create(descendant, TweenInfo_new_ret, {
                        Width0 = 0,
                        Width1 = 0
                    }):Play();
                end;
            end;
        end)(On);
        On.ChildAdded:Connect(function(u133) -- Line: 2034
            -- upvalues: On (copy)
            if On == nil or On.Parent == nil then
                return;
            end;

            if u133:IsA("BasePart") then
                u133.Transparency = 1;

                for _, descendant in u133:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant.Transparency = 1;
                    end;

                    if descendant:IsA("BillboardGui") then
                        descendant.Enabled = false;
                    end;
                end;
            else
                for _, descendant in u133:GetDescendants() do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        descendant.Transparency = 1;
                    end;

                    if descendant:IsA("BillboardGui") then
                        descendant.Enabled = false;
                    end;
                end;

                task.spawn(function() -- Line: 2055
                    -- upvalues: u133 (copy), On (ref)
                    task.wait();

                    if u133 ~= nil and (u133.Parent ~= nil and u133.Parent == On) then
                        for _, descendant in u133:GetDescendants() do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                descendant.Transparency = 1;
                            end;

                            if descendant:IsA("BillboardGui") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;
                end);
            end;

            for _, descendant in On:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.Transparency = 1;
                end;

                if descendant:IsA("BillboardGui") then
                    descendant.Enabled = false;
                end;
            end;
        end);
    end
};