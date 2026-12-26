-- ModuleScript: MechParry
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/MechParry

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

function v1.FirstEvent(p3) -- Line: 41
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy)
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
        -- upvalues: QuickFX (ref), script_vfx (ref), u4 (copy), Mech (copy)
        local v6 = QuickFX({
            FX = script_vfx.Parry,
            Maid = u4._maid,
            Anchor = Mech:GetPivot() * script_vfx.Parry:GetAttribute("Offset"):Inverse()
        });
        shared.vfx.emit(v6);
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;