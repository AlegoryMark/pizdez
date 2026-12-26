-- ModuleScript: HuntersMarkAdditions
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/HuntersMarkAdditions

-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");
local PlayAttachment = require(game.ReplicatedStorage.library).PlayAttachment;
local FrameMarker = require(ReplicatedStorage.Resources.FrameMarker);

local function u8(p1: userdata, p2, p3: number?, p4: number?, p5: number?, p6: number?) -- Line: 11
    -- upvalues: TweenService (copy), Debris (copy)
    local v7 = p3 or 1;
    local PointLight = Instance.new("PointLight");
    PointLight.Enabled = true;
    PointLight.Color = p2 or Color3.fromRGB(105, 195, 255);
    PointLight.Range = p4 or 10;
    PointLight.Brightness = p6 or 2;
    PointLight.Parent = p1;
    TweenService:Create(PointLight, TweenInfo.new(v7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Range = p5 or (p4 or 10) * 1.5
    }):Play();
    Debris:AddItem(PointLight, v7);

    return PointLight;
end;

local function u15(p9: number, p10: number, p11: number, p12, p13: number) -- Line: 36
    -- upvalues: TweenService (copy), Debris (copy)
    local v14 = p13 or 0.2;
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Brightness = p9;
    ColorCorrectionEffect.Saturation = p10;
    ColorCorrectionEffect.Contrast = p11;
    ColorCorrectionEffect.TintColor = p12 or Color3.fromRGB(255, 255, 255);
    ColorCorrectionEffect.Parent = game.Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(v14, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Saturation = 0,
        Contrast = 0,
        TintColor = Color3.fromRGB(255, 255, 255)
    }):Play();
    Debris:AddItem(ColorCorrectionEffect, v14);
end;

local function u23(p16: userdata, p17, p18, p19: number?, p20: any, p21: number?) -- Line: 61
    -- upvalues: TweenService (copy), Debris (copy)
    local v22 = p19 or 1;
    local Highlight = Instance.new("Highlight");
    Highlight.Adornee = p16;
    Highlight.DepthMode = p20 or Enum.HighlightDepthMode.Occluded;
    Highlight.FillColor = p17 or Color3.new(1, 1, 1);
    Highlight.OutlineColor = p18 or Color3.new(1, 1, 1);
    Highlight.FillTransparency = p21 or 0;
    Highlight.OutlineTransparency = 0;
    Highlight.Parent = p16;
    TweenService:Create(Highlight, TweenInfo.new(v22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        FillTransparency = 1,
        OutlineTransparency = 1
    }):Play();
    Debris:AddItem(Highlight, v22);

    return Highlight;
end;

local function u35(p24: userdata, u25: any, p26: any) -- Line: 88
    -- upvalues: TweenService (copy), RunService (copy), Debris (copy)
    local u27 = p24:Clone();
    u27.Parent = workspace.Thrown;
    local v28 = p26 or u27.CFrame;

    for _, descendant in u27:GetDescendants() do
        if descendant:IsA("Beam") then
            descendant.Enabled = true;
            local u29 = {
                Width0 = descendant.Width0,
                Width1 = descendant.Width1,
                TextureSpeed = descendant.TextureSpeed,
                Brightness = descendant.Brightness,
                LightEmission = descendant.LightEmission
            };
            local v30 = TweenService:Create(descendant, TweenInfo.new(u25.Duration, Enum.EasingStyle[u25.Easing], Enum.EasingDirection[u25.EasingDirection]), u25.Properties);
            v30:Play();
            v30.Completed:Once(function() -- Line: 116
                -- upvalues: descendant (copy), u29 (copy)
                descendant.Enabled = false;

                for i, v in u29 do
                    descendant[i] = v;
                end;
            end);
        end;
    end;

    TweenService:Create(u27, TweenInfo.new(u25.Duration, Enum.EasingStyle[u25.Easing], Enum.EasingDirection[u25.EasingDirection]), {
        Position = (v28 * u25.Offset).Position
    }):Play();
    local u31 = 0;
    local u32 = nil;
    u32 = RunService.Heartbeat:Connect(function(p33) -- Line: 135
        -- upvalues: u27 (copy), u25 (copy), u31 (ref), u32 (ref)
        local v34 = u27;
        v34.CFrame = v34.CFrame * CFrame.Angles(0, 0, (math.rad(u25.RotationSpeed)));
        u31 = u31 + p33;

        if u31 > 5 and u32 then
            u32:Disconnect();
        end;
    end);
    Debris:AddItem(u27, 5);
end;

local Mesh = require(game.ReplicatedStorage.Resources.CosmicUtils.ZLib.Mesh);

local function u37(p36) -- Line: 152
    for _, descendant in p36:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            descendant.TimeScale = descendant:GetAttribute("TimeScale") or 1;
        end;
    end;
end;

return function(u38, p39, p40) -- Line: 162, Name: Move1
    -- upvalues: FrameMarker (copy), PlayAttachment (copy), u23 (copy), u15 (copy), u35 (copy), Mesh (copy), u37 (copy), u8 (copy)
    local Character = game.Players.LocalPlayer.Character;
    local u41 = Character == u38.Parent and true or Character == p40;
    local u42 = script.Move1Fx.PartFx:Clone();
    game.Debris:AddItem(u42, 10);
    u42.Parent = workspace.Thrown;
    u42.CFrame = u38.CFrame;
    local Weld = Instance.new("Weld");
    Weld.Part0 = u38;
    u42.Anchored = false;
    u42.Massless = true;
    Weld.Part1 = u42;
    Weld.Parent = u42;

    local function _(p43) -- Line: 178
        game.Debris:AddItem(p43, 6);
    end;

    return FrameMarker.new({
        Framerate = 60
    }):Chain({
        [2] = function() -- Line: 186
            -- upvalues: PlayAttachment (ref), u42 (copy), u23 (ref), u38 (copy), u41 (copy), u15 (ref), u35 (ref), Mesh (ref), Weld (copy)
            PlayAttachment(u42.SwingKick);
            u23(u38.Parent["Right Leg"], Color3.fromRGB(0, 0, 0), Color3.fromRGB(190, 22, 22), 0.6, Enum.HighlightDepthMode.Occluded, 0);

            if u41 then
                u15(0.03, 0.32, 0.13, Color3.fromRGB(255, 255, 255), 0.15);
            end;

            local Root = script.SwingKick.Mesh.SideWindBeams.Root;
            Root.CFrame = u38.CFrame * CFrame.new(0, -2, 0) * CFrame.Angles(1.5707963267948966, 0, 0.5759586531581288);
            u35(Root, {
                RotationSpeed = -0.4,
                Rotation = true,
                Duration = 0.8,
                Easing = "Sine",
                EasingDirection = "Out",
                Properties = {
                    Brightness = 0,
                    LightEmission = 1,
                    TextureSpeed = 0.62,
                    Width0 = 1,
                    Width1 = 13
                },
                Offset = CFrame.new(0, 0, 0)
            });
            local v44 = script.SwingKick.Mesh.BigSwing:Clone();
            Mesh.new(v44):Emit(u42.CFrame * CFrame.new(v44:GetAttribute("Offset")));
            local v45 = script.SwingKick.Mesh.BlurImpactHit1:Clone();
            Mesh.new(v45):Emit(u42.CFrame * CFrame.new(v45:GetAttribute("Offset")));
            local v46 = script.SwingKick.Mesh.ImpactMesh:Clone();
            Mesh.new(v46):Emit(u42.CFrame * CFrame.new(v46:GetAttribute("Offset")));
            local v47 = script.SwingKick.Mesh.HardImpactFinal:Clone();
            Mesh.new(v47):Emit(u42.CFrame * CFrame.new(v47:GetAttribute("Offset")));
            local v48 = script.SwingKick.Mesh.ImpactHit1:Clone();
            Mesh.new(v48):Emit(u42.CFrame * CFrame.new(v48:GetAttribute("Offset")));

            for _, v in pairs({
                v44,
                v45,
                v46,
                v47,
                v48
            }) do
                game.Debris:AddItem(v, 6);
            end;

            Weld.C0 = CFrame.new(0, 0, -5);
        end,

        [20] = function() -- Line: 242
            -- upvalues: u37 (ref), u42 (copy), u41 (copy), u15 (ref), u23 (ref), u38 (copy), u8 (ref), PlayAttachment (ref)
            u37(u42.SwingKick);
            wait(0.1);

            if u41 then
                u15(0.05, 0.32, 0.13, Color3.fromRGB(255, 212, 212), 0.7);
            end;

            u23(u38.Parent, Color3.fromRGB(0, 0, 0), Color3.fromRGB(190, 22, 22), 0.6, Enum.HighlightDepthMode.Occluded, 0);
            u8(u42.ChargeUp, Color3.fromRGB(255, 39, 39), 0.4, 6, 8, 5);
            PlayAttachment(u42.ChargeUp);
        end,

        [53] = function() -- Line: 284
            -- upvalues: Weld (copy), PlayAttachment (ref), u42 (copy), u23 (ref), u38 (copy), u41 (copy), u15 (ref), u35 (ref), Mesh (ref)
            Weld.C0 = CFrame.new();
            PlayAttachment(u42.DoubleFist);
            u23(u38.Parent["Left Arm"], Color3.fromRGB(0, 0, 0), Color3.fromRGB(190, 22, 22), 0.6, Enum.HighlightDepthMode.Occluded, 0);
            u23(u38.Parent["Right Arm"], Color3.fromRGB(0, 0, 0), Color3.fromRGB(190, 22, 22), 0.6, Enum.HighlightDepthMode.Occluded, 0);

            if u41 then
                u15(0.2, 0.5, 0.5, Color3.fromRGB(255, 211, 211), 0.5);
            end;

            task.spawn(function() -- Line: 295
                -- upvalues: u38 (ref), u35 (ref), Mesh (ref), u42 (ref)
                local WindBeams = script.DoubleFist.Mesh.WindBeams;
                WindBeams.CFrame = u38.CFrame * CFrame.new(0, -2, 0) * CFrame.Angles(0, 0, 0);
                u35(WindBeams, {
                    RotationSpeed = 2,
                    Rotation = true,
                    Duration = 1.3,
                    Easing = "Sine",
                    EasingDirection = "Out",
                    Properties = {
                        Brightness = 0,
                        LightEmission = 1,
                        TextureSpeed = 0.4,
                        Width0 = 3,
                        Width1 = 11
                    },
                    Offset = CFrame.new(0, 0, -11)
                });
                WindBeams.CFrame = u38.CFrame * CFrame.new(0, -2, 0) * CFrame.Angles(0, 0, 0);
                u35(WindBeams, {
                    RotationSpeed = 2,
                    Rotation = true,
                    Duration = 1,
                    Easing = "Quad",
                    EasingDirection = "Out",
                    Properties = {
                        Brightness = 0,
                        LightEmission = 1,
                        TextureSpeed = 0.1,
                        Width0 = 3,
                        Width1 = 11
                    },
                    Offset = CFrame.new(0, 0, -22)
                });
                local v49 = script.DoubleFist.Mesh.BlurImpactHit1:Clone();
                Mesh.new(v49):Emit(u42.CFrame * CFrame.new(v49:GetAttribute("Offset")));
                local v50 = script.DoubleFist.Mesh.ImpactMesh:Clone();
                Mesh.new(v50):Emit(u42.CFrame * CFrame.new(v50:GetAttribute("Offset")));
                local v51 = script.DoubleFist.Mesh.HardImpactFinal:Clone();
                Mesh.new(v51):Emit(u42.CFrame * CFrame.new(v51:GetAttribute("Offset")));
                local v52 = script.DoubleFist.Mesh.ImpactHit1:Clone();
                Mesh.new(v52):Emit(u42.CFrame * CFrame.new(v52:GetAttribute("Offset")));
                local v53 = script.DoubleFist.Mesh.ImpactMesh2:Clone();
                Mesh.new(v53):Emit(u42.CFrame * CFrame.new(v53:GetAttribute("Offset")));

                for _, v in pairs({
                    v53,
                    v49,
                    v50,
                    v51,
                    v52
                }) do
                    game.Debris:AddItem(v, 6);
                end;
            end);
        end,

        [500] = function(p54) -- Line: 374
            -- upvalues: u42 (copy)
            u42:Destroy();
            p54:Destroy();
        end
    });
end;