-- ModuleScript: SpeedsterOutside
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/SpeedsterOutside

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
local _ = libraryNew.EditableMeshShader;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);

function v1.FirstEvent(p3) -- Line: 42
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), FrameMarker (copy), QuickFX (copy)
    local Char = p3.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Bind = p3.Bind;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 57
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(25, function() -- Line: 64
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    local u6 = u4._maid:give(script_vfx.CloneTemplate:Clone());

    for _, child in pairs(u6:GetChildren()) do
        local v7 = Char:FindFirstChild(child.Name);

        if v7 then
            local Weld = Instance.new("Weld");
            Weld.Part0 = child;
            Weld.Part1 = v7;
            Weld.Parent = child;
        end;
    end;

    u6.Parent = EFP;
    u4._maid:giveTask(Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 82
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end));
    task.spawn(function() -- Line: 86, Name: FirstEvent
        -- upvalues: FrameMarker (ref), Bind (copy), script_vfx (ref), QuickFX (ref), u4 (copy), Char (copy), u6 (copy)
        return FrameMarker.new({
            Framerate = 60
        }):Chain({
            [0] = function() -- Line: 88
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref), u6 (ref)
                if not Bind.Parent then
                    return;
                end;

                local Handler = script_vfx.Handler;
                u4.Handler = QuickFX({
                    FX = Handler,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * Handler:GetAttribute("Offset"):Inverse()
                }).Handler;
                shared.vfx.emit(u4.Handler.calm);
                shared.vfx.emit(u6.Head:FindFirstChild("eye"));
            end,

            [173] = function() -- Line: 99
                -- upvalues: Bind (ref), u4 (ref)
                if not Bind.Parent then
                    return;
                end;

                shared.vfx.emit(u4.Handler.aura);
            end,

            [316] = function() -- Line: 106
                -- upvalues: Bind (ref), u4 (ref)
                if not Bind.Parent then
                    return;
                end;

                shared.vfx.emit(u4.Handler.red);
            end,

            [326] = function() -- Line: 112
                -- upvalues: Bind (ref), u6 (ref)
                if not Bind.Parent then
                    return;
                end;

                shared.vfx.emit(u6["Left Leg"], u6["Right Arm"], u6["Right Leg"], u6.Torso, u6["Left Arm"]);
                shared.vfx.emit(u6.Head.blackspec, u6.Head:FindFirstChild("blackfire"), u6.Head:FindFirstChild("blackfire"), u6.Head.blackfire, u6.Head:FindFirstChild("wave2"), u6.Head.wave2, u6.Head.wave, u6.Head:FindFirstChild("static"), u6.Head.static, u6.Head:FindFirstChild("splat"), u6.Head.splat, u6.Head.specs, u6.Head:FindFirstChild("spec"), u6.Head.spec, u6.Head:FindFirstChild("smoke"), u6.Head:FindFirstChild("smoke"), u6.Head.smoke, u6.Head.redfire, u6.Head.lighting, u6.Head.glow, u6.Head:FindFirstChild("fire"), u6.Head:FindFirstChild("fire"), u6.Head:FindFirstChild("fire"), u6.Head.fire, u6.Head.eyeflare, u6.Head:FindFirstChild("eyeflare"));
            end,

            [463] = function() -- Line: 120
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref)
                if not Bind.Parent then
                    return;
                end;

                local holymoly = script_vfx.holymoly;
                local v8 = QuickFX({
                    FX = holymoly,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * holymoly:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v8);
            end,

            [739] = function() -- Line: 128
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref)
                if not Bind.Parent then
                    return;
                end;

                local scream = script_vfx.scream;
                local v9 = QuickFX({
                    FX = scream,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * scream:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v9);
            end
        });
    end);
    wait(25);

    if not u5 then
        u5 = true;
        u4._maid:doCleaning();
    end;
end;

return v1;