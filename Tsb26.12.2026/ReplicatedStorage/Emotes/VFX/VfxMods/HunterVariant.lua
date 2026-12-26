-- ModuleScript: HunterVariant
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/HunterVariant

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local _ = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local _ = library.Able;
local LifeScale = library.LifeScale;
local QuickFX = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local _ = library.EditableMeshShader;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
require(game.ReplicatedStorage.Resources.FrameMarker);

function v1.auraevent(p3) -- Line: 42
    -- upvalues: script_vfx (copy)
    local v4 = {};

    for _, child in pairs(script_vfx.victimaura:GetChildren()) do
        local v5 = p3:FindFirstChild(child.Name);

        if v5 then
            for _, child2 in pairs(child:GetChildren()) do
                local u6 = child2:Clone();
                task.delay(3, function() -- Line: 50
                    -- upvalues: u6 (copy)
                    if u6 and u6.Parent then
                        u6:Destroy();
                    end;
                end);
                u6.Parent = v5;
                local Random_new_ret = Random.new();
                u6.Brightness = Random_new_ret:NextNumber(1, 6);
                u6.Rate = Random_new_ret:NextNumber(9, 22);
                u6.Speed = NumberRange.new(Random_new_ret:NextNumber(0.001, 0.005));
                table.insert(v4, u6);
            end;
        end;
    end;
end;

function v1.FirstEvent(p7) -- Line: 74
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), LifeScale (copy), TweenService (copy)
    local Char = p7.Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local Humanoid = Char.Humanoid;
    local u8 = setmetatable({}, u2);
    u8._maid = Maid.new();
    local u9 = false;

    local function Clean() -- Line: 86
        -- upvalues: u9 (ref), u8 (copy)
        if not u9 then
            u9 = true;
            u8._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 93
        -- upvalues: u9 (ref), u8 (copy)
        if not u9 then
            u9 = true;
            u8._maid:doCleaning();
        end;
    end);
    local u10 = {};
    local u11 = nil;

    for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
        if v.Animation.AnimationId == "rbxassetid://76676838298555" then
            u11 = v;
            break;
        end;
    end;

    task.delay(0.3, function() -- Line: 112
        -- upvalues: QuickFX (ref), script_vfx (ref), u8 (copy), HumanoidRootPart (copy), u11 (ref), Char (copy)
        local v12 = QuickFX({
            FX = script_vfx.Holy,
            Maid = u8._maid,
            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -30) * CFrame.Angles(-1.5707963267948966, 0, 0)
        });
        shared.vfx.emit(v12);
        local v13 = tick();

        while tick() - v13 < 0.7 do
            if not (u11 and (not u11 or u11.IsPlaying)) then
                v12:Destroy();

                return;
            end;

            v12:PivotTo(Char:GetPivot() * CFrame.new(0, 5, -10) * CFrame.Angles(-1.5707963267948966, 0, 0));
            game:GetService("RunService").RenderStepped:Wait();
        end;
    end);
    local victimsvariant = Char:WaitForChild("victimsvariant", 2);

    if not victimsvariant then
        return;
    end;

    local u14 = {};

    local function Hit(p15) -- Line: 134
        -- upvalues: script_vfx (ref), u8 (copy), u14 (copy), QuickFX (ref), Char (copy), PlayAttachment (ref), LifeScale (ref), TweenService (ref), u10 (copy)
        local v16 = {};

        for _, child in pairs(script_vfx.victimaura:GetChildren()) do
            local v17 = p15:FindFirstChild(child.Name);

            if v17 then
                for _, child2 in pairs(child:GetChildren()) do
                    local u18 = u8._maid:give(child2:Clone());
                    u18.Parent = v17;
                    table.insert(v16, u18);
                    task.delay(2.5, function() -- Line: 145
                        -- upvalues: u18 (copy)
                        u18.Enabled = false;

                        if u18 and u18.Parent then
                            u18:Destroy();
                        end;
                    end);
                end;
            end;
        end;

        u14[p15] = v16;
        local u19 = QuickFX({
            FX = script_vfx.Hit2,
            Maid = u8._maid,
            Anchor = CFrame.new(p15:GetPivot().Position, Char:GetPivot().Position)
        });
        PlayAttachment(u19);
        task.delay(0.1, function() -- Line: 163
            -- upvalues: LifeScale (ref), u19 (copy), TweenService (ref)
            LifeScale({
                Scale = 0.5,
                FX = u19
            });

            for _, descendant in pairs(u19:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        TimeScale = 0.1
                    }):Play();
                end;
            end;
        end);

        for _, descendant in pairs(u19:GetDescendants()) do
            if descendant:IsA("PointLight") then
                TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                    Brightness = 0
                }):Play();
            end;
        end;

        local v20 = u8._maid:give(Instance.new("Highlight"));
        v20.Parent = p15;
        v20.FillTransparency = 0;
        v20.FillColor = Color3.new(1, 1, 1);
        v20.OutlineTransparency = 1;
        TweenService:Create(v20, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
            FillTransparency = 1
        }):Play();
        game.Debris:AddItem(v20, 0.15);
        table.insert(u10, {
            targ = p15,
            Hit = u19,
            particles = v16
        });
    end;

    if victimsvariant then
        victimsvariant.ChildAdded:Connect(function(p21) -- Line: 194
            -- upvalues: Hit (copy)
            Hit(p21.Value);
        end);
    end;

    if not u11 then
        return;
    end;

    u11:GetMarkerReachedSignal("finish"):Once(function() -- Line: 201
        -- upvalues: u10 (copy), QuickFX (ref), script_vfx (ref), u8 (copy), LifeScale (ref), PlayAttachment (ref), TweenService (ref), Char (copy), HumanoidRootPart (copy)
        for i, v in pairs(u10) do
            local v22 = QuickFX({
                FX = script_vfx.Hit2,
                Maid = u8._maid,
                Anchor = v.targ:GetPivot()
            });
            v22:ScaleTo(2);
            LifeScale({
                Scale = 0.2,
                FX = v22
            });
            PlayAttachment(v22);
            local v23 = v;

            for _, v2 in pairs(v.particles) do
                if v2:IsA("ParticleEmitter") then
                    v2.Enabled = false;
                end;
            end;

            for _, descendant in pairs(v22:GetDescendants()) do
                if descendant:IsA("PointLight") then
                    TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    }):Play();
                end;
            end;

            for _, descendant in pairs(v23.Hit:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                        TimeScale = 1
                    }):Play();
                end;
            end;

            local v24 = u10[i + 1];
            local v25;

            if v24 then
                v25 = v24.targ;
            else
                v25 = Char;
            end;

            if v25 then
                local _ = (v23.targ:GetPivot().Position - v25:GetPivot().Position).Magnitude;
                PlayAttachment((QuickFX({
                    FX = script_vfx.blitz,
                    Maid = u8._maid,
                    Anchor = CFrame.new(v23.targ:GetPivot().Position, v25:GetPivot().Position) * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(0, 0, 0)
                })));
                task.wait(0.05);
                local v26 = QuickFX({
                    FX = script_vfx.pe,
                    Maid = u8._maid,
                    Anchor = CFrame.new(v23.targ:GetPivot().Position, Char:GetPivot().Position)
                });
                LifeScale({
                    Scale = 0.5,
                    FX = v26
                });
                PlayAttachment(v26);
                local v27 = QuickFX({
                    FX = script_vfx.boom,
                    Maid = u8._maid,
                    Anchor = CFrame.new(v23.targ:GetPivot().Position, Char:GetPivot().Position)
                });
                LifeScale({
                    Scale = 0.3,
                    FX = v27
                });
                shared.vfx.emit(v27);
            end;

            task.wait(0.05);
        end;
    end);
    wait(10);

    if not u9 then
        u9 = true;
        u8._maid:doCleaning();
    end;
end;

return v1;