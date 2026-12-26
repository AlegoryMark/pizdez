-- ModuleScript: LocalRequests
-- Path: ReplicatedStorage/Resources/Shinji/Effects/LocalRequests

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
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 16
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);

return {
    FrontDashEffects = function(p4) -- Line: 23, Name: FrontDashEffects
        -- upvalues: u1 (ref), VFXService (copy), SFXService (copy), Assets (copy), GroundLooks (copy), WorkspaceVFX (copy), Vermillion (copy), Debris (copy)
        local v5 = u1;

        if v5 == nil or v5.Parent == nil then
            return;
        end;

        local UprightCFrame = VFXService.GetUprightCFrame(v5.HumanoidRootPart.CFrame);
        SFXService.PlaySoundAtCFrame(UprightCFrame, "FrontDashInitiate2");
        SFXService.PlaySoundInInstance(v5.HumanoidRootPart, "FrontDashInitiate");
        local v6 = UprightCFrame * CFrame.new(0, 0, -3.5);
        local v7 = Assets.Particles.Core.FrontDash.Emit:Clone();
        local v8 = VFXService.FindGroundPosition(v6.Position, 6);

        if v8 then
            local v9;

            if GroundLooks[v8.Material] then
                v9 = GroundLooks[v8.Material].Sequence;
            else
                v9 = ColorSequence.new(v8.Instance.Color);
            end;

            for _, v in v7.Main.Smoke:QueryDescendants("ParticleEmitter") do
                v.Color = v9;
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
            v7.Main.Smoke:Destroy();
        end;

        v7.WorldCFrame = v6;
        v7.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v7);
        Vermillion.Meshes.GroupEmit(Assets.Particles.Core.FrontDash.Mesh:GetChildren(), v6);
        Debris.AddItem(v7, 3);
        local u10 = VFXService.AttachLimbTrails(v5);
        Debris.AddItem(VFXService.CreateBind(v5, "FrontDashEffectsBind", function() -- Line: 74
            -- upvalues: u10 (copy)
            if u10 and u10.Parent then
                u10:Destroy();
            end;
        end), 0.55);
        VFXService.ShakeCamera(0, 0.25, 24, 0.1, 0.1, 0.1);
    end,

    EFrontDashEffects = function(p11) -- Line: 82, Name: EFrontDashEffects
        -- upvalues: u1 (ref), VFXService (copy), TweenService (copy), Debris (copy)
        local v12 = u1;

        if v12 == nil or v12.Parent == nil then
            return;
        end;

        VFXService.DestroyBind(v12, "FrontDashEffectsBind");

        for _, child in v12.HumanoidRootPart:GetChildren() do
            if child:IsA("Sound") and string.match(child.Name, "FrontDashInitiate") then
                TweenService:Create(child, TweenInfo.new(0.2, 1, 1), {
                    Volume = 0
                }):Play();
                Debris.AddItem(child, 0.2);
            end;
        end;
    end,

    ShinjiFDS = function(p13) -- Line: 97, Name: ShinjiFDS
        -- upvalues: u1 (ref), SFXService (copy), VFXService (copy)
        local v14 = u1;

        if v14 == nil or v14.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(v14.HumanoidRootPart, "MartialArtistFrontDashSwing");
        VFXService.DestroyBind(v14, "FrontDashEffectsBind");
    end,

    PlaySoundIn = function(p15) -- Line: 104, Name: PlaySoundIn
        -- upvalues: SFXService (copy)
        local In = p15.In;

        if In == nil or In.Parent == nil then
            return;
        end;

        SFXService.PlaySoundInInstance(In, p15.SoundName);
    end,

    ShinjiNunchuckM1 = function(p16) -- Line: 110, Name: ShinjiNunchuckM1
        -- upvalues: SFXService (copy), u2 (ref), Assets (copy), u1 (ref)
        SFXService.PlaySoundInInstance(u2, "ShinjiSwing" .. p16.C);
        local Nunchucks = require(Assets.Particles.Shinji.Nunchucks);
        local v17 = Nunchucks.Add(u1);
        local D = p16.D;
        local v18 = typeof(D) ~= "number" and 0.1 or D;

        if v18 > 0 then
            task.wait(v18);
        end;

        Nunchucks.Show(v17);
    end,

    EndShinjiNunchuck = function(p19) -- Line: 120, Name: EndShinjiNunchuck
        -- upvalues: Assets (copy), u1 (ref)
        require(Assets.Particles.Shinji.Nunchucks).End(u1);
    end
};