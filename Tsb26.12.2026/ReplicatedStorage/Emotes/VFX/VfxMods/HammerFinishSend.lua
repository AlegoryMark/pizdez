-- ModuleScript: HammerFinishSend
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/HammerFinishSend

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(script.Parent.library);
local _ = library.PlayAttachment;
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
local _ = library.LifeScale;
local _ = library.QuickFX;
local _ = library.QuickWeld;
local _ = library.Yield;
local _ = library.ProcessPart;
local _ = library.WeldObject;
local _ = library.Bezier;
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;

function v1.FirstEvent(p3) -- Line: 37
    -- upvalues: u2 (copy), Maid (copy)
    local Data = p3.Data;
    local Char = Data.Char;
    local Victim = Data.Victim;
    local _ = Char.HumanoidRootPart;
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
    task.spawn(function() -- Line: 65, Name: FirstEvent
        -- upvalues: Char (copy), Victim (copy)
        require(script.Parent.HammerReal)({
            Char = Char,
            Victim = Victim
        });
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;