-- ModuleScript: MechCombat
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/MechCombat

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local _ = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local _ = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local _ = libraryNew.dtwait;
local _ = libraryNew.EFP;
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

function v1.FirstEvent(p3) -- Line: 41
    -- upvalues: u2 (copy), Maid (copy), FrameMarker (copy), QuickFX (copy), script_vfx (copy)
    local Mech = p3.Data.Mech;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 51
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 58
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 64, Name: FirstEvent
        -- upvalues: FrameMarker (ref), QuickFX (ref), script_vfx (ref), u4 (copy), Mech (copy)
        return FrameMarker.new({
            Framerate = 60
        }):Chain({
            [30] = function() -- Line: 66
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v6 = QuickFX({
                    FX = script_vfx.Hit1,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.Hit1:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v6);
            end,

            [80] = function() -- Line: 71
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v7 = QuickFX({
                    FX = script_vfx.Hit2,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.Hit2:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v7);
            end,

            [122] = function() -- Line: 76
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v8 = QuickFX({
                    FX = script_vfx.Hit3,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.Hit3:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v8);
            end,

            [187] = function() -- Line: 81
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v9 = QuickFX({
                    FX = script_vfx.Hit4,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.Hit4:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v9);
            end,

            [196] = function() -- Line: 86
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v10 = QuickFX({
                    FX = script_vfx.floorhit1,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.floorhit1:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v10);
            end,

            [336] = function() -- Line: 91
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v11 = QuickFX({
                    FX = script_vfx.Kick,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.Kick:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v11);
            end,

            [360] = function() -- Line: 96
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v12 = QuickFX({
                    FX = script_vfx.floorhit2,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.floorhit2:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v12);
            end,

            [412] = function() -- Line: 101
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v13 = QuickFX({
                    FX = script_vfx.Hit5,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.Hit5:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v13);
            end,

            [478] = function() -- Line: 106
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v14 = QuickFX({
                    FX = script_vfx.BRO,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.BRO:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v14);
                local v15 = QuickFX({
                    FX = script_vfx.BROENEBLE,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.BROENEBLE:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v15);
            end,

            [512] = function() -- Line: 113
                -- upvalues: QuickFX (ref), script_vfx (ref), u4 (ref), Mech (ref)
                local v16 = QuickFX({
                    FX = script_vfx.BRO2,
                    Maid = u4._maid,
                    Anchor = Mech:GetPivot() * script_vfx.BRO2:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v16);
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