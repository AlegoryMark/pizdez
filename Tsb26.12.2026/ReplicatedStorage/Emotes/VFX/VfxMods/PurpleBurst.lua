-- ModuleScript: PurpleBurst
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/PurpleBurst

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.libraryNew);
local _ = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local _ = libraryNew.RaiseZIndex;
local _ = libraryNew.Able;
local _ = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local _ = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local _ = libraryNew.EditableMeshShader;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);

function v1.FirstEvent(p3) -- Line: 43
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), VFXCoreEmitter (copy), EFP (copy), FrameMarker (copy), QuickFX (copy), libraryNew (copy)
    local Data = p3.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Dragon = Data.Dragon;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 55
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 62
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    local v6 = u4._maid:give(script_vfx["SuiryuAntiTeam1 MeshEmitter"]:Clone());
    v6:PivotTo(HumanoidRootPart.CFrame * v6:GetAttribute("Offset"):Inverse());
    local u7 = VFXCoreEmitter.new(v6);
    u7:Play();
    v6.Parent = EFP;
    local u8 = {};

    for _, descendant in pairs(Dragon:GetDescendants()) do
        if descendant:IsA("BasePart") then
            u8[descendant] = descendant.Transparency;
            descendant.Transparency = 1;
        elseif descendant:IsA("ParticleEmitter") then
            u8[descendant] = descendant.Enabled;
            descendant.Enabled = false;
        end;
    end;

    task.delay(0.3, function() -- Line: 85
        -- upvalues: u8 (copy)
        for i, v in pairs(u8) do
            if i:IsA("BasePart") then
                i.Transparency = v;
            else
                i.Enabled = v;
            end;
        end;
    end);
    task.spawn(function() -- Line: 96, Name: FirstEvent
        -- upvalues: FrameMarker (ref), script_vfx (ref), QuickFX (ref), u4 (copy), Char (copy), libraryNew (ref), Dragon (copy), u7 (copy)
        return FrameMarker.new({
            Framerate = 60
        }):Chain({
            [21] = function() -- Line: 98
                -- upvalues: script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref), libraryNew (ref), Dragon (ref)
                local SpinModel = script_vfx.SpinModel;
                local u9 = QuickFX({
                    FX = SpinModel,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * SpinModel:GetAttribute("Offset"):Inverse()
                });
                task.spawn(function() -- Line: 103
                    -- upvalues: u9 (copy), Char (ref), SpinModel (copy)
                    local v10 = tick();
                    local v11 = 0;

                    while tick() - v10 < 1 do
                        v11 = v11 - 5;
                        u9:PivotTo(Char:GetPivot() * CFrame.Angles(0, math.rad(v11), 0) * SpinModel:GetAttribute("Offset"):Inverse());
                        task.wait(0.01);
                    end;
                end);
                libraryNew.ChangeParticleColor({
                    IsSmoke = true,
                    Particle = u9
                });
                shared.vfx.emit(u9);
                shared.vfx.emit(Dragon.RootPart.Root.UpperMouth.Attachment);
            end,

            [41] = function() -- Line: 121
                -- upvalues: libraryNew (ref), u7 (ref)
                libraryNew.ChangeParticleColor({
                    IsSmoke = true,
                    Particle = u7.Model.CframeImpact
                });
                shared.vfx.emit(u7.Model.CframeImpact:FindFirstChild("smoke"));
            end,

            [48] = function() -- Line: 126
                -- upvalues: u7 (ref)
                shared.vfx.emit(u7.Model.CframeImpact.xd);
            end,

            [50] = function() -- Line: 131
                -- upvalues: script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref), libraryNew (ref)
                local Burst = script_vfx.Burst;
                local v12 = QuickFX({
                    FX = Burst,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * Burst:GetAttribute("Offset"):Inverse()
                });
                libraryNew.ChangeParticleColor({
                    IsSmoke = true,
                    Particle = v12
                });
                shared.vfx.emit(v12);
            end,

            [51] = function() -- Line: 138
                -- upvalues: script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref), libraryNew (ref)
                local Impact = script_vfx.Impact;
                local v13 = QuickFX({
                    FX = Impact,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * Impact:GetAttribute("Offset"):Inverse()
                });
                libraryNew.ChangeParticleColor({
                    IsSmoke = true,
                    Particle = v13
                });
                shared.vfx.emit(v13);
            end
        });
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;