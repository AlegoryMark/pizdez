-- ModuleScript: Evasive
-- Path: ReplicatedStorage/Resources/Shinji/Effects/Evasive

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
local ClientHooks = require(game:GetService("ReplicatedStorage"):WaitForChild("Resources"):WaitForChild("Shinji"):WaitForChild("ClientHooks"));
local Assets = ClientHooks.Assets;
local WorkspaceVFX = ClientHooks.WorkspaceVFX;
local Debris = ClientHooks.Debris;
local SFXService = ClientHooks.SFXService;
local VFXService = ClientHooks.VFXService;
local Vermillion = ClientHooks.Vermillion;
local workspace_CurrentCamera = workspace.CurrentCamera;
local u1 = nil;
local u2 = nil;
ClientHooks.OnCharacter(function(p3) -- Line: 15
    -- upvalues: u1 (ref), u2 (ref)
    u1 = p3;
    u2 = p3:WaitForChild("HumanoidRootPart");
end);

return {
    EB = function(p4) -- Line: 22, Name: EB
        -- upvalues: SFXService (copy), Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), Vermillion (copy), workspace_CurrentCamera (copy), u2 (ref)
        local U = p4.U;

        if U == nil or U.Parent == nil then
            return;
        end;

        local Torso = U:FindFirstChild("Torso");

        if not Torso then
            return;
        end;

        SFXService.PlaySoundInInstance(U.HumanoidRootPart, "EvasiveCharge");
        local v5 = Assets.Particles.Core.EvasiveCharge:Clone();
        v5.Attach.Part0 = Torso;
        v5.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v5);
        Debris.AddItem(v5, 3);
        Vermillion.Lighting.HighlightSequence({
            Model = U,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(0, 0, 0)
                },
                {
                    Time = 0.1,
                    FillTransparency = 0,
                    OutlineTransparency = 0.5,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                },
                {
                    Time = 0.2,
                    FillTransparency = 1,
                    OutlineTransparency = 0.6,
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
        Vermillion.Lighting.PointLight({
            Duration = 0.37,
            InitialRange = 9,
            EndRange = 2,
            InitialBrightness = 6.5,
            Parent = Torso,
            Color = Color3.fromRGB(255, 255, 255)
        });
        local Position = U.HumanoidRootPart.Position;
        local _ = workspace_CurrentCamera:GetAttribute("InCutscene") or (Position - u2.Position).Magnitude > 50 and (Position - workspace_CurrentCamera.CFrame.Position).Magnitude > 70;
    end,

    MartialArtistEvasive = function(p6) -- Line: 67, Name: MartialArtistEvasive
        -- upvalues: Assets (copy), WorkspaceVFX (copy), VFXService (copy), Debris (copy), SFXService (copy), Vermillion (copy), u1 (ref)
        local On = p6.On;

        if On == nil or On.Parent == nil then
            return;
        end;

        local v7 = Assets.Particles.Core.Evasive:Clone();
        v7.Attach.Part0 = On.HumanoidRootPart;
        v7.Parent = WorkspaceVFX;
        VFXService.EmitParticlesInInstance(v7);
        Debris.AddItem(v7, 3);
        SFXService.PlaySoundInInstance(On.HumanoidRootPart, "Evasive");
        Vermillion.Lighting.HighlightSequence({
            Model = On,
            Keyframes = {
                {
                    Time = 0,
                    FillTransparency = 0,
                    OutlineTransparency = 0,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(0, 0, 0)
                },
                {
                    Time = 0.1,
                    FillTransparency = 0,
                    OutlineTransparency = 0.5,
                    FillColor = Color3.fromRGB(255, 255, 255),
                    OutlineColor = Color3.fromRGB(255, 255, 255)
                },
                {
                    Time = 0.2,
                    FillTransparency = 1,
                    OutlineTransparency = 0.6,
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
        Vermillion.Lighting.PointLight({
            Duration = 0.37,
            InitialRange = 9,
            EndRange = 2,
            InitialBrightness = 6.5,
            Parent = On.HumanoidRootPart,
            Color = Color3.fromRGB(255, 255, 255)
        });

        if On == u1 then
            Vermillion.Lighting.Flash({
                InDuration = 0.05,
                OutDuration = 0.3,
                Duration = 0.1,
                Brightness = 0.016,
                Contrast = 0.75,
                Saturation = 0.2,
                Color = Color3.fromRGB(255, 255, 255)
            });
            VFXService.ShakeCamera(0, 0.2, 18, 0.07, 0.07, 0.07);
        end;
    end
};