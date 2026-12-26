-- ModuleScript: SliceFinish
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/SliceFinish

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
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
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);

function v1.FirstEvent(p3) -- Line: 40
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), VFXCoreEmitter (copy), EFP (copy), QuickFX (copy)
    local Char = p3.Char;
    local Target = p3.Target;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 52
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 59
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);

    local function GetAnchor() -- Line: 64
        -- upvalues: HumanoidRootPart (copy), Target (copy)
        local v6, v7, v8 = HumanoidRootPart.CFrame:ToOrientation();

        return CFrame.new(Target.Torso.Position) * CFrame.Angles(v6, v7, v8);
    end;

    task.spawn(function() -- Line: 68, Name: FirstEvent
        -- upvalues: u4 (copy), script_vfx (ref), HumanoidRootPart (copy), VFXCoreEmitter (ref), EFP (ref), QuickFX (ref), Char (copy), Target (copy)
        local u9 = u4._maid:give(script_vfx["mrkewlnew2 MeshEmitter"]:Clone());
        u9:PivotTo(HumanoidRootPart.CFrame * u9:GetAttribute("Offset"):Inverse());
        local v10 = VFXCoreEmitter.new(u9);
        v10:Play();
        task.delay(0.05, function() -- Line: 73
            -- upvalues: u9 (copy), EFP (ref)
            u9.Parent = EFP;
        end);
        v10:AddFrameEvent(function() -- Line: 78
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref), u9 (copy)
            local v11 = QuickFX({
                FX = script_vfx.Slash1,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * script_vfx.Slash1:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v11);
            shared.vfx.emit(u9.VFX.FirstSlashmesh);
        end, 34);
        v10:AddFrameEvent(function() -- Line: 85
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref)
            local v12 = QuickFX({
                FX = script_vfx.BeamSlash,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * script_vfx.BeamSlash:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v12);
        end, 38);
        v10:AddFrameEvent(function() -- Line: 90
            -- upvalues: Char (ref), u4 (ref), script_vfx (ref)
            local v13 = Char:FindFirstChild("#KATANAWEAPON");

            if v13 then
                local v14 = u4._maid:give(script_vfx.spark:Clone());
                v14.Parent = v13.Main;
                shared.vfx.emit(v14);
            end;
        end, 92);
        v10:AddFrameEvent(function() -- Line: 99
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref)
            local v15 = QuickFX({
                FX = script_vfx.windstart,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * script_vfx.windstart:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v15);
        end, 96);
        v10:AddFrameEvent(function() -- Line: 105
            -- upvalues: Char (ref), u4 (ref), script_vfx (ref)
            local v16 = Char:FindFirstChild("#KATANAWEAPON");

            if v16 then
                local v17 = u4._maid:give(script_vfx.Pre:Clone());
                v17.Parent = v16.Main;
                shared.vfx.emit(v17);
            end;
        end, 102);
        v10:AddFrameEvent(function() -- Line: 114
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref)
            local v18 = QuickFX({
                FX = script_vfx.PreFull,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * script_vfx.PreFull:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v18);
        end, 126);
        v10:AddFrameEvent(function() -- Line: 121
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref)
            local v19 = QuickFX({
                FX = script_vfx.Impale1,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * script_vfx.Impale1:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v19);
        end, 147);
        v10:AddFrameEvent(function() -- Line: 132
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref), Target (ref)
            local v20 = {
                FX = script_vfx.delaySlash,
                Maid = u4._maid
            };
            local v21, v22, v23 = HumanoidRootPart.CFrame:ToOrientation();
            v20.Anchor = CFrame.new(Target.Torso.Position) * CFrame.Angles(v21, v22, v23);
            local v24 = QuickFX(v20);
            shared.vfx.emit(v24);
        end, 157);
        v10:AddFrameEvent(function() -- Line: 140
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref), Target (ref)
            local v25 = {
                FX = script_vfx.SuperlSAt,
                Maid = u4._maid
            };
            local v26, v27, v28 = HumanoidRootPart.CFrame:ToOrientation();
            v25.Anchor = CFrame.new(Target.Torso.Position) * CFrame.Angles(v26, v27, v28);
            local v29 = QuickFX(v25);
            shared.vfx.emit(v29);
        end, 265);
        v10:AddFrameEvent(function() -- Line: 148
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref), Target (ref)
            local v30 = {
                FX = script_vfx.LastPre,
                Maid = u4._maid
            };
            local v31, v32, v33 = HumanoidRootPart.CFrame:ToOrientation();
            v30.Anchor = CFrame.new(Target.Torso.Position) * CFrame.Angles(v31, v32, v33);
            local v34 = QuickFX(v30);
            shared.vfx.emit(v34);
        end, 310);
        v10:AddFrameEvent(function() -- Line: 154
            -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), HumanoidRootPart (ref)
            local v35 = QuickFX({
                FX = script_vfx.LastImpact,
                Maid = u4._maid,
                Anchor = HumanoidRootPart.CFrame * script_vfx.LastImpact:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v35);
        end, 327);
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;