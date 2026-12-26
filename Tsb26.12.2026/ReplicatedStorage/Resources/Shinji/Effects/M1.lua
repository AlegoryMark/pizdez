-- ModuleScript: M1
-- Path: ReplicatedStorage/Resources/Shinji/Effects/M1

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local RockParams = ClientHooks.RockParams;
local GroundLooks = ClientHooks.GroundLooks;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local MeshEmit = ClientHooks.MeshEmit;
local u1 = nil;
ClientHooks.OnCharacter(function(p2) -- Line: 17
    -- upvalues: u1 (ref)
    u1 = p2;
end);

return {
    SmallBlock = function(p3) -- Line: 23, Name: SmallBlock
        -- upvalues: SFXService (copy), Assets (copy), VFXService (copy), Debris (copy)
        local On = p3.On;

        if On == nil or On.Parent == nil then
            return;
        end;

        local math_random_ret = math.random(1, 3);
        SFXService.PlaySoundInInstance(On.HumanoidRootPart, "BlockSmall" .. tostring(math_random_ret));
        local v4 = Assets.Particles.Block:Clone();
        v4.Parent = On.HumanoidRootPart;
        VFXService.EmitParticlesInInstance(v4);
        Debris.AddItem(v4, 0.4);
    end,

    ME = function(p5) -- Line: 40, Name: ME
        -- upvalues: SFXService (copy), Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy)
        local V = p5.V;

        if V == nil or V.Parent == nil then
            return;
        end;

        local C = p5.C;
        local string_sub_ret = string.sub(C, 1, 1);

        if string_sub_ret ~= "5" and (string_sub_ret ~= "6" and string_sub_ret ~= "7") then
            SFXService.PlaySoundInInstance(V.HumanoidRootPart, "ShinjiHit" .. C);
        end;

        local v6 = Assets.Particles.Core.Punch:Clone();
        v6.Parent = WorkspaceVFX;
        v6.WorldCFrame = V.HumanoidRootPart.CFrame;
        VFXService.EmitParticlesInInstance(v6);
        Debris.AddItem(v6, 2);
    end,

    ShinjiM1Swing1 = function(p7) -- Line: 61, Name: ShinjiM1Swing1
        -- upvalues: SFXService (copy)
        local U = p7.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "ShinjiSwing1");
    end,

    ShinjiM1Swing2 = function(p8) -- Line: 69, Name: ShinjiM1Swing2
        -- upvalues: SFXService (copy)
        local U = p8.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "ShinjiSwing2");
    end,

    ShinjiM1Swing3 = function(p9) -- Line: 77, Name: ShinjiM1Swing3
        -- upvalues: SFXService (copy), Assets (copy)
        local U = p9.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "ShinjiSwing3");
        local Nunchucks = require(Assets.Particles.Shinji.Nunchucks);
        local v10 = Nunchucks.Add(U);
        local D = p9.D;
        local v11 = typeof(D) ~= "number" and 0.1 or D;

        if v11 > 0 then
            task.wait(v11);
        end;

        Nunchucks.Show(v10);
    end,

    ShinjiM1Swing4 = function(p12) -- Line: 93, Name: ShinjiM1Swing4
        -- upvalues: SFXService (copy), Assets (copy)
        local U = p12.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "ShinjiSwing4");
        local Nunchucks = require(Assets.Particles.Shinji.Nunchucks);
        local v13 = Nunchucks.Current(U) or Nunchucks.Add(U);

        if v13.Shown then
            return;
        end;

        local D = p12.D;
        local v14 = typeof(D) ~= "number" and 0.1 or D;

        if v14 > 0 then
            task.wait(v14);
        end;

        Nunchucks.Show(v13);
    end,

    ShinjiM1Swing5 = function(p15) -- Line: 110, Name: ShinjiM1Swing5
        -- upvalues: SFXService (copy)
        local U = p15.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "M1UppercutSwing");
    end,

    ShinjiM1Swing6 = function(p16) -- Line: 118, Name: ShinjiM1Swing6
        -- upvalues: SFXService (copy)
        local U = p16.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "M1DownslamSwing");
    end,

    MartialArtistM1Uppercut = function(p17) -- Line: 126, Name: MartialArtistM1Uppercut
        -- upvalues: SFXService (copy), Assets (copy), TweenService (copy), WorkspaceVFX (copy), Debris (copy)
        local On = p17.On;

        if On == nil or On.Parent == nil then
            return;
        end;

        local Position = On.HumanoidRootPart.Position;
        SFXService.PlaySoundAtCFrame(Position, "M1UppercutHit");
        SFXService.PlaySoundAtCFrame(Position, "M1UppercutHit2");
        local v18 = Assets.Parts.Ring:Clone();
        local CFrame_new_ret = CFrame.new(Position);
        v18.Size = Vector3.new(0.01, 3, 0.01);
        v18.CFrame = CFrame_new_ret;
        local v19 = TweenService:Create(v18, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = Vector3.new(8.25, 0, 8.25),
            Transparency = 1,
            Position = CFrame_new_ret.Position + Vector3.new(0, 3.25, 0)
        });
        v18.Parent = WorkspaceVFX;
        v19:Play();
        Debris.AddItem(v18, 0.35);
    end,

    M1Downslam = function(p20) -- Line: 150, Name: M1Downslam
        -- upvalues: RockParams (copy), VFXService (copy), SFXService (copy), Assets (copy), TweenService (copy), WorkspaceVFX (copy), GroundLooks (copy), MeshEmit (copy), Debris (copy), u1 (ref)
        local U = p20.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local CFrame_new_ret = CFrame.new(U.HumanoidRootPart.Position);
        local CFrame_Angles = CFrame.Angles;
        local math_random_ret = math.random(0, 360);
        local v21 = CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0);
        local v22 = workspace:Raycast(v21.Position + Vector3.new(0, 0.1, 0), Vector3.new(0, -7, 0), RockParams);
        local Tile = VFXService.GetTile(v21.Position + Vector3.new(0, 0.1, 0));
        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "M1DownslamHit");
        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "M1DownslamHit2");
        local v23 = CFrame.new(U.HumanoidRootPart.Position) * CFrame.Angles(0, VFXService.GetRandomAngle(), 0);

        if v22 then
            SFXService.PlaySoundAtCFrame(v22.Position, "DownslamConcrete");
            VFXService.DestroyTile(Tile, nil, nil, nil, nil, false);
            local v24 = Assets.Parts.Ring:Clone();
            v24.Size = Vector3.new(0.01, 3.5, 0.01);
            v24.CFrame = v23;
            local v25 = TweenService:Create(v24, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Size = Vector3.new(16, 0, 16),
                Transparency = 1,
                Position = v24.Position + Vector3.new(0, 2, 0)
            });
            v24.Parent = WorkspaceVFX;
            local v26 = Assets.Particles.Core.Downslam.Emit:Clone();
            v26:PivotTo(v23);
            v26.Parent = WorkspaceVFX;
            local v27;

            if GroundLooks[v22.Material] then
                v27 = GroundLooks[v22.Material].Sequence;
            else
                v27 = ColorSequence.new(v22.Instance.Color);
            end;

            for _, child in v26.FX.Main.Smoke:GetChildren() do
                child.Color = v27;
            end;

            for _, child in v26.Hold:GetChildren() do
                child.Color = v27;
            end;

            VFXService.EmitParticlesInInstance(v26);
            MeshEmit:GroupEmit(Assets.Particles.Core.Downslam.Mesh:GetChildren(), v23 * CFrame.Angles(-1.5707963267948966, 0, 0));
            Debris.AddItem(v26, 4);
            v25:Play();
            Debris.AddItem(v24, 0.35);
            VFXService.Crater.Create({
                Shape = "Scatter",
                Radius = 6,
                MinDistance = 3.5,
                Count = 7,
                RockSize = Vector3.new(4, 1.6, 4),
                MaxRockRotation = 0.5,
                SizeScaling = "Random",
                PositionJitter = 0.7,
                GrowTime = 0.13,
                ShrinkTime = 0.55,
                ShrinkFactor = 0.35,
                HideDepthMultiplier = 3,
                Origin = v21,
                RotationJitter = {
                    X = NumberRange.new(-0.5, -0.3),
                    Y = NumberRange.new(0, 0),
                    Z = NumberRange.new(0, 0)
                },
                SizeRange = NumberRange.new(0.6, 0.9),
                LingerTime = NumberRange.new(5, 8)
            });
            VFXService.Crater.Create({
                Shape = "Circle",
                Radius = 4,
                Count = 4,
                RockSize = Vector3.new(3.75, 1.2, 1.9499999),
                SizeScaling = "Random",
                PositionJitter = 0.7,
                GrowTime = 0.13,
                ShrinkTime = 0.55,
                ShrinkFactor = 0.35,
                HideDepthMultiplier = 3,
                Origin = v21,
                SizeRange = NumberRange.new(1, 1.2),
                LingerTime = NumberRange.new(5, 8)
            });
            VFXService.Crater.FlyingRocksSimulated({
                Direction = "Up",
                Amount = 4,
                MinSize = Vector3.new(0.8, 0.8, 0.8),
                MaxSize = Vector3.new(0.8, 0.8, 0.8),
                SpeedMin = 40,
                SpeedMax = 65,
                SpreadAngle = 45,
                SpinAmount = 6,
                Bounciness = 0.2,
                Friction = 0.25,
                Lifetime = 4,
                Origin = v21.Position,
                Gravity = workspace.Gravity
            });
            VFXService.Crater.FlyingRocksSimulated({
                Direction = "Up",
                Amount = 3,
                MinSize = Vector3.new(1.25, 1.25, 1.25),
                MaxSize = Vector3.new(1.25, 1.25, 1.25),
                SpeedMin = 40,
                SpeedMax = 65,
                SpreadAngle = 45,
                SpinAmount = 6,
                Bounciness = 0.2,
                Friction = 0.25,
                Lifetime = 4,
                Origin = v21.Position,
                Gravity = workspace.Gravity
            });

            if U == u1 or p20.B == u1 then
                VFXService.ShakeCamera(0, 0.35, 25, 0.2, 0.2, 0.2);
            end;
        else
            local v28 = Assets.Parts.Ring:Clone();
            v28.Size = Vector3.new(0.01, 3.5, 0.01);
            v28.CFrame = v23;
            local v29 = TweenService:Create(v28, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                Size = Vector3.new(16, 0, 16),
                Transparency = 1,
                Position = v28.Position + Vector3.new(0, 2, 0)
            });
            v28.Parent = WorkspaceVFX;
            MeshEmit:GroupEmit(Assets.Particles.Core.Downslam.Mesh:GetChildren(), v23 * CFrame.Angles(-1.5707963267948966, 0, 0));
            v29:Play();
            Debris.AddItem(v28, 0.35);
        end;
    end
};