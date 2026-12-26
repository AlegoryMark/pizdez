-- ModuleScript: FajinAir
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FajinAir

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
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
require(game.ReplicatedStorage.Utility);
require(game.ReplicatedStorage.BoatTween);
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
require(game.ReplicatedStorage.Emotes.VFX.VfxMods.AwakenRedo);

function v1.LandEvent(p3) -- Line: 38
    -- upvalues: u2 (copy), Maid (copy)
    local Char = p3.Data.Char;
    local _ = Char.PrimaryPart;
    local _ = Char.Humanoid;
    local _ = Char.Torso;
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

    task.delay(12, function() -- Line: 61
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 66, Name: LandEvent
    end);
    wait(18);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;