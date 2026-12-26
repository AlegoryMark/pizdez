-- ModuleScript: TrinityFinishSend
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/TrinityFinishSend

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
    local Char = p3.Char;
    local Victim = p3.Victim;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 47
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 54
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 60, Name: FirstEvent
        -- upvalues: Char (copy), Victim (copy)
        local v6 = tick();
        local v7 = nil;

        while true do
            task.wait();

            for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                if v.Animation.AnimationId == "rbxassetid://" .. 97347443597947 then
                    v7 = v;
                end;
            end;

            if tick() - v6 >= 0.25 or v7 then
                if not v7 then
                    return;
                end;

                require(script.TrinityTearFinisher)(Char, Victim, v7);

                return;
            end;
        end;
    end);
    wait(10);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;