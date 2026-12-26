-- ModuleScript: CyborgBurst
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/CyborgBurst

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local _ = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local _ = library.dtwait;
local EFP = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local _ = library.RaiseZIndex;
local _ = library.Able;
local _ = library.LifeScale;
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
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);

function v1.FirstEvent(p3) -- Line: 37
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), FrameMarker (copy), QuickFX (copy), PlayAttachment (copy)
    local Char = p3.Data.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 49
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 56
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
    task.spawn(function() -- Line: 73, Name: FirstEvent
        -- upvalues: FrameMarker (ref), u6 (copy), script_vfx (ref), QuickFX (ref), u4 (copy), Char (copy), PlayAttachment (ref)
        return FrameMarker.new({
            Framerate = 60
        }):Chain({
            [4] = function() -- Line: 75
                -- upvalues: u6 (ref)
                shared.vfx.emit(u6["Left Arm"].Attachment, u6["Right Arm"].Attachment);
            end,

            [6] = function() -- Line: 79
                -- upvalues: u6 (ref)
                shared.vfx.emit(u6["Left Arm"].STAR, u6["Right Arm"].STAR);
            end,

            [8] = function() -- Line: 83
                -- upvalues: u6 (ref)
                shared.vfx.emit(u6["Left Arm"].Attachment2, u6["Right Arm"].Attachment2);
            end,

            [27] = function() -- Line: 87
                -- upvalues: script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref), u6 (ref)
                local bURST = script_vfx.bURST;
                local v8 = QuickFX({
                    FX = bURST,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * bURST:GetAttribute("Offset"):Inverse()
                });
                local v9 = u4._maid:give(script_vfx.Start:Clone());
                v9.Part0 = Char.Torso;
                v9.Part1 = v8.Up2.Start;
                v9.Parent = Char.Torso;
                local v10 = u4._maid:give(script_vfx.End:Clone());
                v10.Part0 = Char.Torso;
                v10.Part1 = v8.Up2.End;
                v10.Parent = Char.Torso;
                shared.vfx.emit(v8);
                shared.vfx.emit(u6["Right Arm"].xd, u6["Left Arm"].xd);
                local BURN = u6.Torso.BURN;
                BURN.WorldCFrame = BURN.WorldCFrame * CFrame.new(0, -8, 0.35);

                for _, descendant in pairs(u6.Torso.BURN:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") / 2.5);
                    end;
                end;

                shared.vfx.emit(u6.Torso.BURN);
            end,

            [55] = function() -- Line: 113
                -- upvalues: script_vfx (ref), Char (ref), QuickFX (ref), u4 (ref), PlayAttachment (ref)
                local Done = script_vfx.Done;
                local v11 = Char:GetPivot() * CFrame.new(0, 5.5, 0);
                PlayAttachment((QuickFX({
                    FX = Done,
                    Maid = u4._maid,
                    Anchor = v11
                })));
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