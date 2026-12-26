-- ModuleScript: FrontDash
-- Path: ReplicatedStorage/Resources/Shinji/Effects/FrontDash

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local GroundLooks = ClientHooks.GroundLooks;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local Vermillion = ClientHooks.Vermillion;
local u1 = nil;
ClientHooks.OnCharacter(function(p2) -- Line: 16
    -- upvalues: u1 (ref)
    u1 = p2;
end);

return {
    ShinjiFDS = function(p3) -- Line: 22, Name: ShinjiFDS
        -- upvalues: SFXService (copy), VFXService (copy)
        local U = p3.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "MartialArtistFrontDashSwing");
        VFXService.DestroyBind(U, "FrontDashEffectsBind");
    end,

    RingHitOn = function(p4) -- Line: 31, Name: RingHitOn
        -- upvalues: Assets (copy), TweenService (copy), WorkspaceVFX (copy)
        local On = p4.On;

        if On == nil or On.Parent == nil then
            return;
        end;

        local u5 = Assets.Parts.Ring:Clone();
        u5.Size = Vector3.new(1, 3, 1);
        u5.CFrame = On.HumanoidRootPart.CFrame * CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966);
        local v6 = TweenService:Create(u5, TweenInfo.new(0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            Size = Vector3.new(11.25, 0, 11.25),
            Transparency = 1
        });
        v6.Completed:Connect(function() -- Line: 45
            -- upvalues: u5 (copy)
            if u5 ~= nil and u5.Parent ~= nil then
                u5:Destroy();
            end;
        end);
        u5.Parent = WorkspaceVFX;
        v6:Play();
    end,

    FrontDashEffects = function(p7) -- Line: 57, Name: FrontDashEffects
        -- upvalues: VFXService (copy), SFXService (copy), Assets (copy), GroundLooks (copy), WorkspaceVFX (copy), Vermillion (copy), Debris (copy), u1 (ref)
        local U = p7.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(U.HumanoidRootPart.CFrame);
        SFXService.PlaySoundAtCFrame(UprightCFrame, "FrontDashInitiate2");
        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "FrontDashInitiate");
        local v8 = UprightCFrame * CFrame.new(0, 0, -3.5);
        local v9 = Assets.Particles.Core.FrontDash.Emit:Clone();
        local v10 = VFXService.FindGroundPosition(v8.Position, 6);

        if v10 then
            local v11;

            if GroundLooks[v10.Material] then
                v11 = GroundLooks[v10.Material].Sequence;
                v9.Main.Smoke.A:Destroy();
            else
                v11 = ColorSequence.new(v10.Instance.Color);
            end;

            for _, v in v9.Main.Smoke:QueryDescendants("ParticleEmitter") do
                v.Color = v11;
            end;

            VFXService.Crater.Presets.SpiralImpact({
                Amount = 4,
                Radius = 1,
                SizeMultiplier = 0.5,
                NoTiles = true,
                Origin = UprightCFrame
            });
            VFXService.Crater.FlyingRocksPhysics({
                Amount = 3,
                SpeedMultiplierY = 0.6,
                SpeedMultiplierX = 0.3,
                SizeMultiplier = 0.5,
                Origin = UprightCFrame.Position
            });
        else
            v9.Main.Smoke:Destroy();
        end;

        v9.WorldCFrame = v8;
        v9.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v9);
        Vermillion.Meshes.GroupEmit(Assets.Particles.Core.FrontDash.Mesh:GetChildren(), v8);
        Debris.AddItem(v9, 3);
        local u12 = VFXService.AttachLimbTrails(U);
        Debris.AddItem(VFXService.CreateBind(U, "FrontDashEffectsBind", function() -- Line: 110
            -- upvalues: u12 (copy)
            if u12 and u12.Parent then
                u12:Destroy();
            end;
        end), 0.55);

        if U == u1 then
            VFXService.ShakeCamera(0, 0.25, 24, 0.1, 0.1, 0.1);
        end;
    end,

    EFrontDashEffects = function(p13) -- Line: 120, Name: EFrontDashEffects
        -- upvalues: VFXService (copy), TweenService (copy), Debris (copy)
        local U = p13.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(U, "FrontDashEffectsBind");

        for _, child in U.HumanoidRootPart:GetChildren() do
            if child:IsA("Sound") and string.match(child.Name, "FrontDashInitiate") then
                TweenService:Create(child, TweenInfo.new(0.2, 1, 1), {
                    Volume = 0
                }):Play();
                Debris.AddItem(child, 0.2);
            end;
        end;
    end,

    ShinjiFrontDashHit = function(p14) -- Line: 137, Name: ShinjiFrontDashHit
        -- upvalues: SFXService (copy), u1 (ref), VFXService (copy), Assets (copy), WorkspaceVFX (copy), Debris (copy)
        local On = p14.On;

        if On == nil or On.Parent == nil then
            return;
        end;

        local By = p14.By;

        if By == nil or By.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(On.HumanoidRootPart, "MartialArtistFrontDashHit");
        SFXService.PlaySoundInInstance(On.HumanoidRootPart, "ShinjiFrontDashHit");

        if By == u1 or On == u1 then
            VFXService.ShakeCamera(0, 0.3, 24, 0.1, 0.1, 0.1);
        end;

        local v15 = Assets.Particles.Shinji.FrontDashHit:Clone();
        local LookVector = CFrame.new(By.HumanoidRootPart.Position, (vector.create(On.HumanoidRootPart.Position.X, By.HumanoidRootPart.Position.Y, On.HumanoidRootPart.Position.Z))).LookVector;
        v15.CFrame = CFrame.new(On.HumanoidRootPart.Position, On.HumanoidRootPart.Position + LookVector);
        v15.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v15);
        Debris.AddItem(v15, 3);
        VFXService.OutlineEffect(On);
    end
};