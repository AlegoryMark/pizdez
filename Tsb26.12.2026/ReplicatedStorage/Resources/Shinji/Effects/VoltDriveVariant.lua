-- ModuleScript: VoltDriveVariant
-- Path: ReplicatedStorage/Resources/Shinji/Effects/VoltDriveVariant

-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
game:GetService("ReplicatedStorage");
local CollectionService = game:GetService("CollectionService");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local Remotes = ClientHooks.Remotes;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local TileOverlapParams = ClientHooks.TileOverlapParams;
local Debris = ClientHooks.Debris;
local PartCache = ClientHooks.PartCache;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local Vermillion = ClientHooks.Vermillion;
local ParticleScheduler = ClientHooks.ParticleScheduler;
local workspace_CurrentCamera = workspace.CurrentCamera;
local u1 = nil;
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 22
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);

return {
    VR3Init = function(p4) -- Line: 29, Name: VR3Init
        -- upvalues: u1 (ref), u2 (ref), TweenService (copy), Debris (copy), VFXService (copy), Vermillion (copy), SFXService (copy), Assets (copy), WorkspaceVFX (copy), ParticleScheduler (copy)
        local U = p4.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local u5;

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            u5 = Instance.new("BodyVelocity");
            u5.MaxForce = Vector3.new(75000, 0, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 210;
            u5.Parent = u2;
            task.spawn(function() -- Line: 45
                -- upvalues: u5 (ref), u2 (ref), NumberValue (copy)
                while u5 ~= nil and u5.Parent ~= nil do
                    u5.Velocity = u2.CFrame.LookVector * NumberValue.Value;
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.7, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(u5, 1.7);
            VFXService.ShakeCamera(0, 0.3, 26.6025, 0.4, 0.4, 0.4);
        else
            u5 = nil;
        end;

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
                    Time = 0.25,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                }
            }
        });
        local u6;

        if U == u1 then
            u6 = SFXService.PlaySound("VoltDriveVariantUser");
        else
            u6 = SFXService.PlaySoundInInstance(U.HumanoidRootPart, "VoltDriveVariantUser");
        end;

        Debris.AddItem(VFXService.CreateBind(U, "_VR3SFX", function() -- Line: 73
            -- upvalues: u6 (copy), TweenService (ref), Debris (ref)
            if u6 and u6.Parent then
                u6:RemoveTag("NormalSFX");
                TweenService:Create(u6, TweenInfo.new(0.25, 1, 1), {
                    Volume = 0
                }):Play();
                Debris.AddItem(u6, 0.3);
            end;
        end), 6);
        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        local Slide = Assets.Particles.Shinji.VoltDriveVariant.Slide;
        local u7 = Slide.Slide:Clone();
        u7:PivotTo(UprightCFrame * CFrame.new(-0.00032043457, 0.00043797493, 6.47410202, 1, 0, 0, 0, 1, 0, 0, 0, 1));
        u7.Parent = WorkspaceVFX;
        local ObjectValue = Instance.new("ObjectValue");
        ObjectValue.Name = "_CharacterBind";
        ObjectValue.Value = U;
        ObjectValue.Parent = u7;
        u7:AddTag("VR3SlideModels");
        VFXService.EmitParticlesInInstance(u7, VFXService.GetGroundColor(UprightCFrame.Position));
        local u8 = Vermillion.Meshes.GroupEmit(Slide.Mesh.Slide:GetChildren(), U.HumanoidRootPart);
        Vermillion.Tweens.Quick(u7.Slide, {
            CFrame = u7.Slide.CFrame * CFrame.new(0, 0, -22)
        }, 0.2);
        Debris.AddItem(u7, 3);
        VFXService.CreateBind(U, "_VR3SlideFX", function() -- Line: 98
            -- upvalues: u7 (copy), ParticleScheduler (ref), u8 (copy), u5 (ref)
            if u7.Parent then
                local v9 = 0;

                for _, v in u7:QueryDescendants("ParticleEmitter") do
                    if v.Parent then
                        v9 = v9 + 1;
                        ParticleScheduler.Remove(v);

                        if v9 % 3 == 0 then
                            task.wait();
                        end;
                    end;
                end;
            end;

            for _, v in u8 do
                v:Destroy();
            end;

            if u5 and u5.Parent then
                u5:Destroy();
            end;
        end);
    end,

    VR3Jump = function(p10) -- Line: 114, Name: VR3Jump
        -- upvalues: VFXService (copy), u1 (ref), u2 (ref), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy), CollectionService (copy)
        local U = p10.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);

        if U == u1 then
            for _, child in u2:GetChildren() do
                if child:IsA("BodyVelocity") then
                    child:Destroy();
                end;
            end;

            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.MaxForce = Vector3.new(75000, 75000, 75000);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 300;
            local NumberValue2 = Instance.new("NumberValue");
            NumberValue2.Value = 340;
            BodyVelocity.Parent = u2;
            task.spawn(function() -- Line: 133
                -- upvalues: BodyVelocity (copy), u2 (ref), NumberValue (copy), NumberValue2 (copy)
                while BodyVelocity ~= nil and BodyVelocity.Parent ~= nil do
                    BodyVelocity.Velocity = u2.CFrame.LookVector * NumberValue.Value + vector.create(0, NumberValue2.Value, 0);
                    task.wait();
                end;
            end);
            TweenService:Create(NumberValue, TweenInfo.new(1.5, 8, 1), {
                Value = 0
            }):Play();
            TweenService:Create(NumberValue2, TweenInfo.new(1.5, 8, 1), {
                Value = 0
            }):Play();
            Debris.AddItem(BodyVelocity, 5);
            VFXService.ShakeCamera(0, 0.4, 23.6025, 0.3, 0.3, 0.3);
            VFXService.CreateBind(U, "_VR3JumpVelo", function() -- Line: 149
                -- upvalues: BodyVelocity (copy)
                if BodyVelocity and BodyVelocity.Parent then
                    BodyVelocity:Destroy();
                end;
            end);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.5,
                Brightness = 0,
                Saturation = 0.2,
                Contrast = 0.8,
                Color = Color3.fromRGB(189, 221, 255)
            });
        end;

        local VoltDriveVariant = Assets.Particles.Shinji.VoltDriveVariant;
        local Slide = VoltDriveVariant.Slide;
        local v11 = Slide.Jump:Clone();
        v11:PivotTo(UprightCFrame * CFrame.new(1.25665283, -4.03232002, 0.78125, -1, 0, 0, 0, 1, 0, 0, 0, -1));
        v11.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v11, VFXService.GetGroundColor(UprightCFrame.Position));
        Vermillion.Meshes.GroupEmit(Slide.Mesh.Jump:GetChildren(), U.HumanoidRootPart);
        Debris.AddItem(v11);
        local Beam = v11.Beam;
        Vermillion.Tweens.Quick(Beam, {
            CFrame = Beam.CFrame * CFrame.new(0, 0, -0) * CFrame.Angles(0, -2.9670597283903604, 0)
        }, 1);
        local Spin = v11.Spin;
        Vermillion.Tweens.Quick(Spin, {
            CFrame = Spin.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(0, 0, 3.141592653589793)
        }, 1);
        Vermillion.Beams.Sequence(Beam, { {
                Time = 0,
                Transparency = 0,
                Width1 = 54,
                Width0 = 23,
                TextureSpeed = 5
            }, {
                Time = 0.34,
                Transparency = 0,
                Width1 = 31,
                Width0 = 7,
                TextureSpeed = 4
            }, {
                Time = 0.98,
                Transparency = 1,
                Width1 = 23,
                Width0 = 4,
                TextureSpeed = 1.12
            } });
        local v12 = nil;

        for _, v in CollectionService:GetTagged("VR3SlideModels") do
            local _CharacterBind = v:FindFirstChild("_CharacterBind");

            if _CharacterBind and (_CharacterBind.Parent and _CharacterBind.Value == U) then
                v:RemoveTag("VR3SlideModels");
                _CharacterBind:Destroy();
                v12 = v;
                break;
            end;
        end;

        if v12 and v12.Parent then
            Vermillion.Lighting.PointLight({
                Duration = 1,
                InitialRange = 22,
                EndRange = 5,
                InitialBrightness = 5,
                Parent = v12.Slide,
                Color = Color3.fromRGB(88, 163, 255)
            });
        end;

        Vermillion.Special.Lightning.Enable(U.Torso, {
            DirectionMode = "Random",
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
                Min = 23,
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
                OutlineColor = Color3.fromRGB(96, 133, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 25, 0.35);
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = -1.5,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(64, 115, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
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
        Vermillion.Beziers.ChargeSpiralBezier.Enable({
            Direction = "down",
            Style = "Smooth",
            LockToPart = true,
            StartScale = 1,
            EndScale = 0,
            Spin = 35,
            Origin = U.HumanoidRootPart,
            Part = VoltDriveVariant.Trail,
            Amount = { 2, 4 },
            Distance = { 13, 32 },
            EndRadius = { 1, 1 },
            Height = { -5, -25 },
            Turns = { -0.5, -0.7 },
            Duration = { 0.15, 0.35 }
        }, 11, 0.3);
    end,

    VR3Charge = function(p13) -- Line: 274, Name: VR3Charge
        -- upvalues: u1 (ref), u2 (ref), VFXService (copy), Remotes (copy), workspace_CurrentCamera (copy), TweenService (copy), Debris (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy), ParticleScheduler (copy)
        local U = p13.U;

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
            BodyVelocity.Velocity = Vector3.new(0, 0, 0);
            BodyVelocity.Parent = u2;
            VFXService.ShakeCamera(0, 0.45, 23, 0.5, 0.5, 0.5);
            local Position = U.HumanoidRootPart.Position;
            local u14 = nil;
            local task_spawn_ret = task.spawn(function() -- Line: 298
                -- upvalues: Remotes (ref), U (copy), workspace_CurrentCamera (ref), Position (copy), TweenService (ref), u14 (ref)
                local VRLaunchDirection = Remotes:WaitForChild("VRLaunchDirection");
                local v15 = 0;

                while U and U.Parent do
                    local LookVector = workspace_CurrentCamera.CFrame.LookVector;
                    local v16 = (Vector3.new(0, -1, 0)):Dot(LookVector);
                    local math_acos_ret = math.acos(v16);
                    local math_clamp_ret = math.clamp(math_acos_ret, 0, 1.1344640137963142);
                    local Rotation = CFrame.new(Vector3.new(0, 0, 0), (vector.create(LookVector.X, 0, LookVector.Z))).Rotation;
                    local v17 = CFrame.new(Position) * Rotation * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(math_clamp_ret, 0, 0);
                    local v18 = U.HumanoidRootPart.CFrame:Lerp(v17, TweenService:GetValue(v15 / 0.3, 8, 1));
                    U:PivotTo(v18);
                    VRLaunchDirection:FireServer(v18.LookVector);

                    if v15 >= 0.3 then
                        u14 = task.spawn(function() -- Line: 311
                            -- upvalues: U (ref), workspace_CurrentCamera (ref), Position (ref), VRLaunchDirection (copy)
                            while U and U.Parent do
                                local LookVector2 = workspace_CurrentCamera.CFrame.LookVector;
                                local v19 = (Vector3.new(0, -1, 0)):Dot(LookVector2);
                                local math_acos_ret2 = math.acos(v19);
                                local math_clamp_ret2 = math.clamp(math_acos_ret2, 0, 1.1344640137963142);
                                local CFrame_new_ret = CFrame.new(Vector3.new(0, 0, 0), (vector.create(LookVector2.X, 0, LookVector2.Z)));
                                local v20 = CFrame.new(Position) * CFrame_new_ret * CFrame.Angles(-1.5707963267948966, 0, 0) * CFrame.Angles(math_clamp_ret2, 0, 0);
                                U:PivotTo(v20);
                                VRLaunchDirection:FireServer(v20.LookVector);
                                task.wait();
                            end;
                        end);

                        return;
                    end;

                    v15 = v15 + task.wait();
                end;
            end);
            Debris.AddItem(VFXService.CreateBind(u1, "_VR3FaceCameraDirection", function() -- Line: 329
                -- upvalues: task_spawn_ret (ref), u14 (ref), BodyVelocity (copy)
                pcall(task.cancel, task_spawn_ret);
                task_spawn_ret = nil;
                pcall(task.cancel, u14);
                u14 = nil;

                if BodyVelocity and BodyVelocity.Parent then
                    BodyVelocity:Destroy();
                end;
            end), 1);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.3,
                Brightness = 0.050000000000000044,
                Saturation = 0.1,
                Contrast = 0.4,
                Color = Color3.fromRGB(189, 221, 255)
            });
            Vermillion.Lighting.Flash({
                InDuration = 0.6,
                OutDuration = 0.3,
                Brightness = -0.1,
                Saturation = 0.04999999999999999,
                Contrast = 0.5,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        local ChargeUp = Assets.Particles.Shinji.VoltDriveVariant.ChargeUp;
        local u21 = ChargeUp.Charge:Clone();
        u21.Attach.Part0 = U.HumanoidRootPart;
        u21.Parent = WorkspaceVFX;
        local u22 = ChargeUp["#Charge"]:Clone();
        u22.Attach.Part0 = U["Right Arm"];
        u22.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(u21);
        VFXService.EmitParticlesInInstance(u22);
        local u23 = Vermillion.Meshes.GroupEmit(ChargeUp.Mesh.Charge:GetChildren(), U.HumanoidRootPart);
        Debris.AddItem(u21, 4);
        Debris.AddItem(u22, 4);
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                },
                {
                    Time = 0.05,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(15, 80, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                },
                {
                    Time = 0.1,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                },
                {
                    Time = 0.15,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(240, 248, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                },
                {
                    Time = 0.2,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                },
                {
                    Time = 0.25,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(225, 235, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                },
                {
                    Time = 0.3,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                },
                {
                    Time = 0.35,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(235, 245, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                },
                {
                    Time = 0.9,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(66, 132, 255)
                }
            }
        });
        local u24 = Vermillion.Special.Lightning.Enable(U["Right Arm"].RightGripAttachment, {
            DirectionMode = "Random",
            Distance = 32,
            Thickness = 0.45,
            Segments = 15,
            Arc = 2,
            ArcVariance = 5,
            ArcDetail = 5,
            Chaos = 1.5,
            FlickerRate = 25,
            FadeTime = 0.5,
            PulseSpeed = 15,
            PulseStrength = 1,
            SizePulse = 0.5,
            Spread = {
                Min = 0,
                Max = 22
            },
            Color = Color3.fromRGB(65, 138, 255),
            Life = {
                Min = 0.032,
                Max = 0.13
            },
            Branches = {
                Count = 1,
                Length = 0.1,
                ThicknessScale = 0.7,
                Spread = 100
            },
            Highlight = {
                FillTransparency = 0,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(84, 138, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 17, 0.6);
        Vermillion.Beziers.ChargeSpiralBezier.Enable({
            Direction = "random",
            Style = "UWPAccelerate",
            LockToPart = true,
            EmitOnStart = true,
            StartScale = 0.7,
            EndScale = 0,
            Spin = 35,
            Origin = U.HumanoidRootPart,
            Part = ChargeUp.Trail,
            Amount = { 2, 4 },
            Distance = { 16, 27 },
            EndRadius = { 1, 1 },
            Height = { 1, 1 },
            Turns = { 0.6, 1.2 },
            Duration = { 0.3, 0.375 }
        }, 11, 0.35);
        Debris.AddItem(VFXService.CreateBind(U, "_VR3ChargeUp", function() -- Line: 442
            -- upvalues: u24 (copy), u21 (copy), ParticleScheduler (ref), u22 (copy), u23 (copy)
            u24:Destroy();

            if u21.Parent then
                for _, v in u21:QueryDescendants("ParticleEmitter") do
                    ParticleScheduler.Remove(v);
                end;
            end;

            if u22.Parent then
                for _, v in u22:QueryDescendants("ParticleEmitter") do
                    ParticleScheduler.Remove(v);
                end;
            end;

            for _, v in u23 do
                v:Destroy();
            end;
        end), 4.5);
    end,

    VR3Launch = function(p25) -- Line: 459, Name: VR3Launch
        -- upvalues: VFXService (copy), Players (copy), TweenService (copy), Assets (copy), WorkspaceVFX (copy), Vermillion (copy), Debris (copy), ParticleScheduler (copy), u1 (ref)
        local U = p25.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "_VR3FaceCameraDirection", true);
        local S = p25.S;
        local E = p25.E;
        local Rotation = CFrame.new(S, E).Rotation;
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(U);
        local Vector3Value = Instance.new("Vector3Value");
        Vector3Value.Value = S;
        local task_spawn_ret = task.spawn(function() -- Line: 475
            -- upvalues: U (copy), Vector3Value (copy), Rotation (copy), PlayerFromCharacter (copy), VFXService (ref)
            while U and U.Parent do
                local v26 = CFrame.new(Vector3Value.Value) * Rotation;

                if PlayerFromCharacter and PlayerFromCharacter.Parent then
                    VFXService.PushTargetCFrame(PlayerFromCharacter, v26);
                end;

                U:PivotTo(v26);
                task.wait();
            end;
        end);
        TweenService:Create(Vector3Value, TweenInfo.new((S - E).Magnitude / 455, 0), {
            Value = E
        }):Play();
        local v27 = CFrame.new(S) * Rotation;
        local ChargeUp = Assets.Particles.Shinji.VoltDriveVariant.ChargeUp;
        local Dive = Assets.Particles.Shinji.VoltDriveVariant.Dive;
        local v28 = ChargeUp.RushStart:Clone();
        v28:PivotTo(v27);
        v28.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v28);
        Vermillion.Meshes.GroupEmit(ChargeUp.Mesh.RushStart:GetChildren(), v27);
        Debris.AddItem(v28, 2.5);
        local u29 = Dive.Burst:Clone();
        u29.Attach.Part0 = U.HumanoidRootPart;
        u29.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(u29);
        local u30 = Vermillion.Meshes.GroupEmit(Dive.Mesh:GetChildren(), U.HumanoidRootPart);
        VFXService.CreateBind(U, "_VR3Launch", function() -- Line: 505
            -- upvalues: task_spawn_ret (ref), u30 (copy), u29 (copy), ParticleScheduler (ref), Debris (ref)
            pcall(task.cancel, task_spawn_ret);
            task_spawn_ret = nil;

            for _, v in u30 do
                v:Destroy();
            end;

            if u29.Parent then
                u29.Attach:Destroy();
                u29.Anchored = true;

                for _, v in u29:QueryDescendants("ParticleEmitter") do
                    ParticleScheduler.Remove(v);
                end;

                Debris.AddItem(u29, 2);
            end;
        end);

        if U == u1 then
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.65,
                Brightness = 0,
                Saturation = 0.4,
                Contrast = 1.23,
                Color = Color3.fromRGB(189, 221, 255)
            });
        end;
    end,

    EVR3Launch = function(p31) -- Line: 532, Name: EVR3Launch
        -- upvalues: VFXService (copy), u1 (ref), Vermillion (copy), u2 (ref), SFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy), PartCache (copy), TileOverlapParams (copy)
        local U = p31.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "_VR3Launch", true);
        local C = p31.C;
        local v32 = nil;

        if U == u1 then
            VFXService.ShakeCamera(0, 1.35, 35, 0.125, 0.125, 0.125);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.4,
                Brightness = 0.2,
                Saturation = 0.25,
                Contrast = 1.5,
                Color = Color3.fromRGB(189, 221, 255)
            });
            v32 = true;
        elseif (C.Position - u2.Position).Magnitude <= 60 then
            VFXService.ShakeCamera(0, 0.75, 35, 0.125, 0.125, 0.125);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.4,
                Brightness = 0.2,
                Saturation = 0.25,
                Contrast = 1.5,
                Color = Color3.fromRGB(189, 221, 255)
            });
            v32 = true;
        end;

        if U == u1 then
            SFXService.PlaySound("VoltDriveVariantExplosion");
        else
            SFXService.PlaySoundAtCFrame(C, "VoltDriveVariantExplosion");
        end;

        local VoltExplosion = Assets.Particles.Shinji.VoltDriveVariant.VoltExplosion;
        local v33 = VoltExplosion.FirstImpact:Clone();
        v33:PivotTo(C * CFrame.new(0.80406189, -1.78706646, -1.46279907, -1, 0, 0, 0, 1, 0, 0, 0, -1));
        v33.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v33);
        Vermillion.Meshes.GroupEmit(VoltExplosion.Mesh.FirstImpact:GetChildren(), C);
        local Beam = v33.Beam;
        local Beam2 = v33.Beam2;
        local u34 = Vermillion.Tweens.Spin.Start(Beam, -355);
        task.delay(1, function() -- Line: 586
            -- upvalues: u34 (copy)
            u34:Destroy();
        end);
        Vermillion.Beams.Sequence(Beam, { {
                Time = 0,
                Transparency = 1,
                Width1 = 25,
                Width0 = 13,
                TextureSpeed = 2
            }, {
                Time = 0.7,
                Transparency = 0.3,
                Width1 = 33,
                Width0 = 23,
                TextureSpeed = 4
            }, {
                Time = 1,
                Transparency = 0,
                Width1 = 34,
                Width0 = 32,
                TextureSpeed = 6
            }, {
                Time = 1.1,
                Transparency = 1,
                Width1 = 34,
                Width0 = 32,
                TextureSpeed = 8
            } });
        Vermillion.Beams.Sequence(Beam2, { {
                Time = 0,
                Transparency = 1,
                Width1 = 25,
                Width0 = 13,
                TextureSpeed = 2
            }, {
                Time = 0.7,
                Transparency = 0.6,
                Width1 = 33,
                Width0 = 23,
                TextureSpeed = 3
            }, {
                Time = 1,
                Transparency = 0.8,
                Width1 = 34,
                Width0 = 32,
                TextureSpeed = 4
            }, {
                Time = 1.8,
                Transparency = 0.83,
                Width1 = 34,
                Width0 = 54,
                TextureSpeed = 2
            }, {
                Time = 1.9,
                Transparency = 1,
                Width1 = 34,
                Width0 = 65,
                TextureSpeed = 0.1
            } });
        Debris.AddItem(v33, 4);
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                },
                {
                    Time = 1,
                    FillTransparency = 0.5,
                    OutlineTransparency = -2,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(105, 173, 255)
                }
            }
        });
        local v35 = U:FindFirstChild("Right Arm");

        if v35 then
            Vermillion.Special.Lightning.Enable(v35.RightGripAttachment, {
                DirectionMode = "Random",
                Thickness = 0.6,
                Segments = 17,
                Arc = 6,
                ArcVariance = 5,
                ArcDetail = 5,
                Chaos = 3.5,
                FlickerRate = 25,
                FadeTime = 0.5,
                PulseSpeed = 32,
                PulseStrength = 3,
                SizePulse = 0.5,
                Distance = {
                    Min = 32,
                    Max = 40
                },
                Spread = {
                    Min = 0,
                    Max = 22
                },
                Color = Color3.fromRGB(65, 138, 255),
                Life = {
                    Min = 0.032,
                    Max = 0.13
                },
                Branches = {
                    Count = 1,
                    Length = 0.1,
                    ThicknessScale = 1,
                    Spread = 100
                },
                Highlight = {
                    FillTransparency = 0,
                    OutlineTransparency = 0.2,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(84, 138, 255),
                    DepthMode = Enum.HighlightDepthMode.Occluded
                }
            }, 45, 1);
        end;

        Vermillion.Beziers.ChargeSpiralBezier.Enable({
            Direction = "up",
            Style = "Smooth",
            LockToPart = true,
            EmitOnStart = true,
            StartScale = 0.5,
            EndScale = 0,
            Spin = 35,
            Origin = v33.PrimaryPart.CFrame,
            Part = VoltExplosion.Trail,
            Amount = { 2, 4 },
            Distance = { 5, 10 },
            EndRadius = { 15, 25 },
            Height = { 1, 56 },
            Turns = { 0.34, 0.8 },
            Duration = { 0.15, 0.35 }
        }, 11, 0.8);

        if v32 then
            task.delay(0.2, function() -- Line: 673
                -- upvalues: Vermillion (ref)
                Vermillion.Lighting.Flash({
                    InDuration = 0.8,
                    OutDuration = 0.15,
                    Brightness = -0.075,
                    Saturation = 0.125,
                    Contrast = 0.5,
                    Color = Color3.fromRGB(255, 255, 255)
                });
            end);
        end;

        VFXService.Crater.Presets.SpiralImpact({
            Amount = 4,
            Radius = 2.1,
            SizeMultiplier = 0.8,
            Origin = C,
            Linger = NumberRange.new(4, 6)
        });
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 9,
            Radius = 10.5,
            RadiusStep = 0.5,
            SizeMultiplier = 1,
            Origin = C,
            Linger = NumberRange.new(4, 6)
        });
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 9,
            Radius = 18.8,
            RadiusStep = 0.5,
            SizeMultiplier = 1.65,
            Origin = C,
            Linger = NumberRange.new(4, 6)
        });
        VFXService.Crater.FlyingRocksPhysics({
            Amount = 14,
            SpeedMultiplierY = 2,
            SpeedMultiplierX = 1.5,
            SizeMultiplier = 1.25,
            Origin = C.Position
        });
        local Part = PartCache:GetPart();
        Part.Anchored = true;
        Part.Transparency = 1;
        Part.Size = Vector3.new(25, 8, 25);
        Part.Massless = true;
        Part.EnableFluidForces = false;
        Part.CastShadow = false;
        Part.CanCollide = false;
        Part.CanQuery = true;
        Part.CFrame = C;
        local v36 = { 110, 145 };

        for _, v in workspace:GetPartsInPart(Part, TileOverlapParams) do
            VFXService.DestroyTile(v, nil, v36, nil, nil, false);
        end;

        Part.CanQuery = false;
        PartCache:ReturnPart(Part);
    end,

    VR3Surge = function(p37) -- Line: 737, Name: VR3Surge
        -- upvalues: u1 (ref), u2 (ref), Debris (copy), VFXService (copy), Vermillion (copy), Assets (copy), WorkspaceVFX (copy), PartCache (copy), TileOverlapParams (copy)
        local C = p37.C;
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
            BodyVelocity.MaxForce = Vector3.new(0, 75000, 0);
            BodyVelocity.Velocity = Vector3.new(0, 170, 0);
            BodyVelocity.Parent = u2;
            Debris.AddItem(BodyVelocity, 0.08);
            VFXService.ShakeCamera(0, 1, 35, 0.35, 0.35, 0.35);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.1,
                Brightness = -0.1,
                Saturation = 0.1,
                Contrast = 0.4,
                Color = Color3.fromRGB(206, 223, 255)
            });
            Vermillion.Lighting.Flash({
                InDuration = 0.2,
                OutDuration = 2,
                Brightness = -0.1,
                Saturation = 0.1,
                Contrast = 0.4,
                Color = Color3.fromRGB(255, 255, 255)
            });
        elseif (C.Position - u2.Position).Magnitude <= 60 then
            VFXService.ShakeCamera(0, 0.52, 35, 0.35, 0.35, 0.35);
            Vermillion.Lighting.Flash({
                InDuration = 0,
                OutDuration = 0.1,
                Brightness = -0.1,
                Saturation = 0.1,
                Contrast = 0.4,
                Color = Color3.fromRGB(206, 223, 255)
            });
            Vermillion.Lighting.Flash({
                InDuration = 0.2,
                OutDuration = 2,
                Brightness = -0.1,
                Saturation = 0.1,
                Contrast = 0.4,
                Color = Color3.fromRGB(255, 255, 255)
            });
        end;

        local VoltExplosion = Assets.Particles.Shinji.VoltDriveVariant.VoltExplosion;
        local v38 = VoltExplosion.Explosion:Clone();
        v38:PivotTo(C * CFrame.new(0.80406189, -1.78706646, -1.46279907, -1, 0, 0, 0, 1, 0, 0, 0, -1));
        v38.Parent = WorkspaceVFX;
        Debris.AddItem(v38, 8.7);
        VFXService.EmitParticlesInInstance(v38);
        Vermillion.Meshes.GroupEmit(VoltExplosion.Mesh.Explosion:GetChildren(), C);
        local Beam2 = v38.Beam2;
        Vermillion.Beams.Sequence(Beam2, { {
                Time = 0,
                Transparency = 0,
                Width1 = 255,
                Width0 = 27,
                TextureSpeed = 4
            }, {
                Time = 0.5,
                Transparency = 0.3,
                Width1 = 34,
                Width0 = 22,
                TextureSpeed = 2
            }, {
                Time = 2,
                Transparency = 0.5,
                Width1 = 34,
                Width0 = 22,
                TextureSpeed = 0.76
            }, {
                Time = 5,
                Transparency = 1,
                Width1 = 155,
                Width0 = 9,
                TextureSpeed = 0.1
            } });
        Vermillion.Tweens.Quick(Beam2, {
            CFrame = Beam2.CFrame * CFrame.new(0, -11, 0) * CFrame.Angles(0, -4.834562028024293, 0)
        }, 4);
        Vermillion.Lighting.PointLight({
            Duration = 1.8,
            InitialRange = 100,
            EndRange = 65,
            InitialBrightness = 3,
            Parent = v38.Part,
            Color = Color3.fromRGB(78, 125, 255)
        });
        Vermillion.Lighting.PointLight({
            Duration = 3,
            InitialRange = 32,
            EndRange = 87,
            InitialBrightness = 3,
            Parent = v38.Part,
            Color = Color3.fromRGB(255, 76, 44)
        });
        Vermillion.Special.Lightning.Enable(v38.Part, {
            DirectionMode = "Random",
            Thickness = 1,
            Segments = 17,
            Arc = 6,
            ArcVariance = 5,
            ArcDetail = 5,
            Chaos = 3.5,
            FlickerRate = 25,
            FadeTime = 0.5,
            PulseSpeed = 32,
            PulseStrength = 3,
            SizePulse = 0.5,
            Distance = {
                Min = 76,
                Max = 90
            },
            Spread = {
                Min = 0,
                Max = 22
            },
            Color = Color3.fromRGB(65, 138, 255),
            Life = {
                Min = 0.032,
                Max = 0.2
            },
            Branches = {
                Count = 1,
                Length = 0.1,
                ThicknessScale = 1,
                Spread = 100
            },
            Highlight = {
                FillTransparency = 0,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 255, 255),
                OutlineColor = Color3.fromRGB(84, 138, 255),
                DepthMode = Enum.HighlightDepthMode.Occluded
            }
        }, 76, 0.2);
        VFXService.Crater.Presets.SpiralImpact({
            Amount = 11,
            Radius = 30,
            SizeMultiplier = 2.2,
            Origin = C,
            Linger = NumberRange.new(4, 6)
        });
        VFXService.Crater.FlyingRocksPhysics({
            Amount = 14,
            SpeedMultiplierY = 3.5,
            SpeedMultiplierX = 3.5,
            SizeMultiplier = 2,
            Origin = C.Position
        });
        local Part = PartCache:GetPart();
        Part.Anchored = true;
        Part.Transparency = 1;
        Part.Size = Vector3.new(55, 8, 55);
        Part.Massless = true;
        Part.EnableFluidForces = false;
        Part.CastShadow = false;
        Part.CanCollide = false;
        Part.CanQuery = true;
        Part.CFrame = C;
        local v39 = { 190, 230 };

        for _, v in workspace:GetPartsInPart(Part, TileOverlapParams) do
            VFXService.DestroyTile(v, nil, v39, nil, nil, false);
        end;

        Part.CanQuery = false;
        PartCache:ReturnPart(Part);
    end,

    CVR3 = function(p40) -- Line: 902, Name: CVR3
        local U = p40.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        for _, child in U:GetChildren() do
            if child:IsA("Configuration") and string.match(child.Name, "_VR3") then
                child:Destroy();
            end;
        end;
    end
};