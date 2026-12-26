-- ModuleScript: HammerReal
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/HammerReal

-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local RunService = game:GetService("RunService");
local _ = game.Lighting;
local PlayAttachment = require(script.Parent.library).PlayAttachment;
local FrameMarker = require(ReplicatedStorage.Resources.FrameMarker);

local function _(p1) -- Line: 13
    -- upvalues: PlayAttachment (copy)
    PlayAttachment(p1);
end;

local function u3(p2) -- Line: 31
    if p2:IsA("ParticleEmitter") or (p2:IsA("Trail") or p2:IsA("Beam")) then
        p2.Enabled = true;
    end;

    for _, descendant in p2:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
            descendant.Enabled = true;
        end;
    end;
end;

local function u5(p4) -- Line: 42
    if p4:IsA("ParticleEmitter") or (p4:IsA("Trail") or p4:IsA("Beam")) then
        p4.Enabled = false;
    end;

    for _, descendant in p4:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
            descendant.Enabled = false;
        end;
    end;
end;

local u16 = {
    tweenHighlight = function(p6: userdata, p7, p8, p9: number?, p10: any, p11: string?, p12: number?) -- Line: 55, Name: createTweenHighlight
        -- upvalues: TweenService (copy), Debris (copy)
        local v13 = p9 or 1;
        local Highlight = Instance.new("Highlight");
        Highlight.Adornee = p6;
        Highlight.DepthMode = p10 or Enum.HighlightDepthMode.Occluded;
        Highlight.FillColor = p7 or Color3.new(1, 1, 1);
        Highlight.OutlineColor = p8 or Color3.new(1, 1, 1);
        Highlight.OutlineTransparency = 0;
        local v14, v15;

        if p11 == "Out" then
            v14 = 1;
            v15 = 0;
        else
            v14 = p12 or 0;
            v15 = 1;
        end;

        Highlight.FillTransparency = v14;
        Highlight.OutlineTransparency = v14;
        Highlight.Parent = p6;
        TweenService:Create(Highlight, TweenInfo.new(v13, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            FillTransparency = v15,
            OutlineTransparency = v15
        }):Play();
        Debris:AddItem(Highlight, v13);

        return Highlight;
    end
};

local function u28(p17: userdata, u18: any, p19: any) -- Line: 106
    -- upvalues: TweenService (copy), RunService (copy), Debris (copy)
    local u20 = p17:Clone();
    u20.Parent = workspace.Thrown;
    local v21 = p19 or u20.CFrame;

    for _, descendant in u20:GetDescendants() do
        if descendant:IsA("Beam") then
            descendant.Enabled = true;
            local u22 = {
                Width0 = descendant.Width0,
                Width1 = descendant.Width1,
                TextureSpeed = descendant.TextureSpeed,
                Brightness = descendant.Brightness,
                LightEmission = descendant.LightEmission
            };
            local v23 = TweenService:Create(descendant, TweenInfo.new(u18.Duration, Enum.EasingStyle[u18.Easing], Enum.EasingDirection[u18.EasingDirection]), u18.Properties);
            v23:Play();
            v23.Completed:Once(function() -- Line: 134
                -- upvalues: descendant (copy), u22 (copy)
                descendant.Enabled = false;

                for i, v in u22 do
                    descendant[i] = v;
                end;
            end);
        end;
    end;

    TweenService:Create(u20, TweenInfo.new(u18.Duration, Enum.EasingStyle[u18.Easing], Enum.EasingDirection[u18.EasingDirection]), {
        Position = (v21 * u18.Offset).Position
    }):Play();
    local u24 = 0;
    local u25 = nil;
    u25 = RunService.Heartbeat:Connect(function(p26) -- Line: 153
        -- upvalues: u20 (copy), u18 (copy), u24 (ref), u25 (ref)
        local v27 = u20;
        v27.CFrame = v27.CFrame * CFrame.Angles(0, 0, (math.rad(u18.RotationSpeed)));
        u24 = u24 + p26;

        if u24 > 5 and u25 then
            u25:Disconnect();
        end;
    end);
    Debris:AddItem(u20, 5);

    return u20;
end;

local mesh_emit = require(script.Parent.mesh_emit);

local function u32(p29: userdata, p30: userdata, p31: number) -- Line: 170
    -- upvalues: Debris (copy), TweenService (copy)
    local Model = Instance.new("Model", workspace.Thrown);
    p29.Parent = Model;
    Debris:AddItem(Model, 5);
    local NumberValue = Instance.new("NumberValue", Model);
    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 177
        -- upvalues: Model (copy), NumberValue (copy)
        Model:ScaleTo(NumberValue.Value);
    end);
    TweenService:Create(NumberValue, p30, {
        Value = p31
    }):Play();
end;

return function(p33) -- Line: 183, Name: Move3Finisher
    -- upvalues: FrameMarker (copy), u16 (copy), PlayAttachment (copy), u28 (copy), mesh_emit (copy), Debris (copy), TweenService (copy), u32 (copy), u3 (copy), u5 (copy)
    local PrimaryPart = p33.Char.PrimaryPart;
    local PrimaryPart2 = p33.Victim.PrimaryPart;
    local u34 = script.HammerHeelFinisherFX.PartFx:Clone();
    u34.Parent = workspace.Thrown;
    u34.CFrame = PrimaryPart.CFrame;
    game.Debris:AddItem(u34, 6);
    local Weld = Instance.new("Weld");
    Weld.Parent = u34;
    Weld.Part0 = u34;
    Weld.Part1 = PrimaryPart;

    local function _(p35) -- Line: 198
        game.Debris:AddItem(p35, 7);
    end;

    return FrameMarker.new({
        Framerate = 60
    }):Chain({
        [1] = function() -- Line: 207
            -- upvalues: u16 (ref), PrimaryPart2 (copy), u34 (copy), PlayAttachment (ref), PrimaryPart (copy), u28 (ref), mesh_emit (ref)
            u16.tweenHighlight(PrimaryPart2.Parent, Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 255, 255), 0.7, Enum.HighlightDepthMode.Occluded, "In", 0);
            PlayAttachment(u34.f1);
            local PullUpBeams = script.Kick.Mesh.PullUpBeams;
            PullUpBeams.CFrame = PrimaryPart.CFrame * CFrame.new(0, 0, -1) * CFrame.Angles(0, 1.5707963267948966, 0);
            u28(PullUpBeams, {
                RotationSpeed = 2,
                Rotation = true,
                Duration = 0.45,
                Easing = "Sine",
                EasingDirection = "Out",
                Properties = {
                    Brightness = 0,
                    LightEmission = 1,
                    TextureSpeed = 0.5,
                    Width0 = 2,
                    Width1 = 22
                },
                Offset = CFrame.new(0, 0, -8)
            });
            local v36 = script.Kick.Mesh.KickSwirl:Clone();
            game.Debris:AddItem(v36, 7);
            mesh_emit.new(v36):Emit(PrimaryPart.CFrame * CFrame.new(v36:GetAttribute("Offset")));
            local v37 = script.Kick.Mesh.HitSlightImpact:Clone();
            game.Debris:AddItem(v37, 7);
            mesh_emit.new(v37):Emit(PrimaryPart.CFrame * CFrame.new(v37:GetAttribute("Offset")));
            local v38 = script.Kick.Mesh.HitHardImpact:Clone();
            game.Debris:AddItem(v38, 7);
            mesh_emit.new(v38):Emit(PrimaryPart.CFrame * CFrame.new(v38:GetAttribute("Offset")));
            local v39 = script.Kick.Mesh.HitShockImpact:Clone();
            game.Debris:AddItem(v39, 7);
            mesh_emit.new(v39):Emit(PrimaryPart.CFrame * CFrame.new(v39:GetAttribute("Offset")));
            local v40 = script.Kick.Mesh.RingMesh:Clone();
            game.Debris:AddItem(v40, 7);
            mesh_emit.new(v40):Emit(PrimaryPart.CFrame * CFrame.new(v40:GetAttribute("Offset")));
        end,

        [30] = function() -- Line: 265
            -- upvalues: PrimaryPart (copy), u28 (ref)
            local PullBeams = script.Pull.Mesh.PullBeams;
            PullBeams.CFrame = PrimaryPart.CFrame * CFrame.new(-9, 0, -1) * CFrame.Angles(0, -1.3439035240356338, 0);
            u28(PullBeams, {
                RotationSpeed = 2,
                Rotation = true,
                Duration = 0.4,
                Easing = "Sine",
                EasingDirection = "In",
                Properties = {
                    Brightness = 1,
                    LightEmission = 1,
                    TextureSpeed = 11,
                    Width0 = 2,
                    Width1 = 22
                },
                Offset = CFrame.new(0, 0, -13)
            });
        end,

        [50] = function() -- Line: 289
            -- upvalues: u34 (copy), PlayAttachment (ref), PrimaryPart (copy), Debris (ref), TweenService (ref), mesh_emit (ref), u28 (ref), u32 (ref)
            PlayAttachment(u34.f50);
            local SpinFX = u34.f50.SpinFX;
            SpinFX.Parent = workspace.Thrown;
            SpinFX.CFrame = PrimaryPart.CFrame * CFrame.new(0, -2.5, 0);
            Debris:AddItem(SpinFX, 3);
            TweenService:Create(SpinFX, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0), {
                CFrame = SpinFX.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
            }):Play();
            local v41 = script.Swing.Mesh.WindDecal1:Clone();
            game.Debris:AddItem(v41, 7);
            mesh_emit.new(v41):Emit(PrimaryPart.CFrame * CFrame.new(v41:GetAttribute("Offset")));
            local v42 = script.Swing.Mesh.WindThroweey:Clone();
            game.Debris:AddItem(v42, 7);
            mesh_emit.new(v42):Emit(PrimaryPart.CFrame * CFrame.new(v42:GetAttribute("Offset")));
            local v43 = script.Swing.Mesh.WindSwirl1:Clone();
            game.Debris:AddItem(v43, 7);
            mesh_emit.new(v43):Emit(PrimaryPart.CFrame * CFrame.new(v43:GetAttribute("Offset")));
            local Root = script.Swing.Mesh.GroundBeams.Root;
            Root.CFrame = PrimaryPart.CFrame * CFrame.new(2, -1, 0) * CFrame.Angles(0, -2.0943951023931953, 0);
            u32(u28(Root, {
                RotationSpeed = 0,
                Rotation = true,
                Duration = 1.5,
                Easing = "Sine",
                EasingDirection = "Out",
                Properties = {
                    Brightness = 0,
                    LightEmission = 1,
                    TextureSpeed = -0.45,
                    Width0 = 2,
                    Width1 = 13
                },
                Offset = CFrame.new(0, 0, 0)
            }), TweenInfo.new(1.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), 1.5);
            local Root2 = script.Swing.Mesh.FullGBeams.Root;
            Root2.CFrame = PrimaryPart.CFrame * CFrame.new(0, 0, -1) * CFrame.Angles(0, 0.7853981633974483, 0);
            u32(u28(Root2, {
                RotationSpeed = 0,
                Rotation = true,
                Duration = 0.8,
                Easing = "Sine",
                EasingDirection = "Out",
                Properties = {
                    Brightness = 0,
                    LightEmission = 1,
                    TextureSpeed = -0.5,
                    Width0 = 3,
                    Width1 = 23
                },
                Offset = CFrame.new(0, 2, 0)
            }), TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), 4);
        end,

        [63] = function() -- Line: 362
            -- upvalues: u34 (copy), PlayAttachment (ref), PrimaryPart (copy), Debris (ref), TweenService (ref), mesh_emit (ref), u28 (ref), u32 (ref)
            PlayAttachment(u34.f63);
            local SpinFX = u34.f63.SpinFX;
            SpinFX.Parent = workspace.Thrown;
            SpinFX.CFrame = PrimaryPart.CFrame * CFrame.new(0, -2.5, 0);
            Debris:AddItem(SpinFX, 3);
            TweenService:Create(SpinFX, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, 0), {
                CFrame = SpinFX.CFrame * CFrame.Angles(0, 3.141592653589793, 0)
            }):Play();
            local v44 = script.Swing.Mesh.WindSwirl2:Clone();
            game.Debris:AddItem(v44, 7);
            mesh_emit.new(v44):Emit(PrimaryPart.CFrame * CFrame.new(v44:GetAttribute("Offset")));
            local v45 = script.Swing.Mesh.WindDecal2:Clone();
            game.Debris:AddItem(v45, 7);
            mesh_emit.new(v45):Emit(PrimaryPart.CFrame * CFrame.new(v45:GetAttribute("Offset")));
            local v46 = script.Swing.Mesh.WindThroweey2:Clone();
            game.Debris:AddItem(v46, 7);
            mesh_emit.new(v46):Emit(PrimaryPart.CFrame * CFrame.new(v46:GetAttribute("Offset")));
            local Root = script.Swing.Mesh.GroundBeams2.Root;
            Root.CFrame = PrimaryPart.CFrame * CFrame.new(0, -1, -1) * CFrame.Angles(0, 0.7853981633974483, 0);
            u32(u28(Root, {
                RotationSpeed = 0,
                Rotation = true,
                Duration = 1.5,
                Easing = "Sine",
                EasingDirection = "Out",
                Properties = {
                    Brightness = 0,
                    LightEmission = 1,
                    TextureSpeed = -0.4,
                    Width0 = 2,
                    Width1 = 13
                },
                Offset = CFrame.new(0, 0, 0)
            }), TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), 1.5);
            local Root2 = script.Swing.Mesh.FullGBeams.Root;
            Root2.CFrame = PrimaryPart.CFrame * CFrame.new(0, 0, -1) * CFrame.Angles(0, 1.4835298641951802, 0);
            u32(u28(Root2, {
                RotationSpeed = 0,
                Rotation = true,
                Duration = 1.53,
                Easing = "Quad",
                EasingDirection = "Out",
                Properties = {
                    Brightness = 0,
                    LightEmission = 1,
                    TextureSpeed = -0.2,
                    Width0 = 3,
                    Width1 = 23
                },
                Offset = CFrame.new(0, 2, 0)
            }), TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), 3.5);
        end,

        [100] = function() -- Line: 430
            -- upvalues: u3 (ref), u34 (copy), mesh_emit (ref), PrimaryPart (copy), u16 (ref), PrimaryPart2 (copy)
            u3(u34.f100);
            local v47 = script.ChargingUp.Mesh.RingMesh:Clone();
            game.Debris:AddItem(v47, 7);
            mesh_emit.new(v47):EmitRate(8.5, 0.5, PrimaryPart.CFrame * CFrame.new(v47:GetAttribute("Offset")));
            u16.tweenHighlight(PrimaryPart2.Parent, Color3.fromRGB(36, 0, 0), Color3.fromRGB(65, 0, 0), 0.5, Enum.HighlightDepthMode.Occluded, "Out", 0);
            task.wait(0.5);
            u16.tweenHighlight(PrimaryPart2.Parent, Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0), 1, Enum.HighlightDepthMode.Occluded, "In", 0.5);
        end,

        [131] = function() -- Line: 465
            -- upvalues: u5 (ref), u34 (copy), PlayAttachment (ref), mesh_emit (ref), PrimaryPart (copy), u16 (ref)
            u5(u34.f100);
            PlayAttachment(u34.f131);
            local v48 = script.RipOff.Mesh.WindThroweey:Clone();
            game.Debris:AddItem(v48, 7);
            local v49 = mesh_emit.new(v48);
            v49:Emit(PrimaryPart.CFrame * CFrame.new(v48:GetAttribute("Offset")));
            v49:Emit(PrimaryPart.CFrame * CFrame.new(v48:GetAttribute("Offset")));
            u16.tweenHighlight(PrimaryPart.Parent, Color3.fromRGB(0, 0, 0), Color3.fromRGB(0, 0, 0), 1, Enum.HighlightDepthMode.Occluded, "In", 0);
        end,

        [300] = function(p50) -- Line: 489
            -- upvalues: u34 (copy)
            u34:Destroy();
            p50:Destroy();
        end
    });
end;