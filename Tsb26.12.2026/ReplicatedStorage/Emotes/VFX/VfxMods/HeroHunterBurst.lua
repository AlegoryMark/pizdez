-- ModuleScript: HeroHunterBurst
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/HeroHunterBurst

-- Decompiled with Potassium's decompiler.

local v1 = {};
local library = require(script.Parent.library);
local _ = library.PlayAttachment;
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

function v1.FirstEvent(p3) -- Line: 43
    -- upvalues: u2 (copy), Maid (copy), FrameMarker (copy), EFP (copy), script_vfx (copy), QuickFX (copy)
    local Data = p3.Data;
    local Char = Data.Char;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local Humanoid = Char.Humanoid;
    local u4 = setmetatable({}, u2);
    u4._maid = Maid.new();
    local u5 = false;

    local function Clean() -- Line: 54
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 61
        -- upvalues: u5 (ref), u4 (copy)
        if not u5 then
            u5 = true;
            u4._maid:doCleaning();
        end;
    end);
    local AnimSent = Data.AnimSent;
    task.spawn(function() -- Line: 67
        -- upvalues: AnimSent (copy), Humanoid (copy), u4 (copy)
        if not AnimSent then
            return;
        end;

        local v6 = tick();
        local u7 = nil;

        while true do
            for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
                if v.Animation.AnimationId == "rbxassetid://" .. tostring(AnimSent) then
                    u7 = v;
                    break;
                end;
            end;

            if u7 then
                break;
            end;

            task.wait();

            if tick() - v6 > 0.5 then
                break;
            end;
        end;

        if not u7 then
            return;
        end;

        u4._maid:give(u7.Stopped:Connect(function() -- Line: 82
        end));
        task.delay(0.15, function() -- Line: 88
            -- upvalues: u7 (ref)
            local _ = u7.IsPlaying;
        end);
    end);
    task.spawn(function() -- Line: 95, Name: FirstEvent
        -- upvalues: FrameMarker (ref), u4 (copy), HumanoidRootPart (copy), EFP (ref), script_vfx (ref), QuickFX (ref), Char (copy)
        local u8 = FrameMarker.new({
            Framerate = 60
        });
        u4._maid:give(function() -- Line: 97
            -- upvalues: u8 (copy)
            u8:Destroy();
        end);

        local function _(p9, p10) -- Line: 101
            -- upvalues: u4 (ref), HumanoidRootPart (ref), EFP (ref)
            local v11 = u4._maid:give(p9:Clone());

            if v11:IsA("Model") then
                v11:PivotTo(p10);
            else
                v11.CFrame = p10;
            end;

            local v12 = {};

            if v11:IsA("BasePart") then
                table.insert(v12, v11);
            else
                for _, descendant in pairs(v11:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        table.insert(v12, descendant);
                    end;
                end;
            end;

            for _, v in pairs(v12) do
                v.Anchored = false;
                local WeldConstraint = Instance.new("WeldConstraint");
                WeldConstraint.Part0 = HumanoidRootPart;
                WeldConstraint.Part1 = v;
                WeldConstraint.Parent = v;
            end;

            v11.Parent = EFP;

            return v11;
        end;

        return u8:Chain({
            [4] = function() -- Line: 130
                -- upvalues: script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref)
                local e1 = script_vfx.e1;
                local v13 = QuickFX({
                    FX = e1,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * e1:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v13);
            end,

            [48] = function() -- Line: 138
                -- upvalues: script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref)
                local SLAP = script_vfx.SLAP;
                local v14 = QuickFX({
                    FX = SLAP,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * SLAP:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v14);
            end,

            [77] = function() -- Line: 146
                -- upvalues: u4 (ref), script_vfx (ref), Char (ref)
                u4.stuff = {};

                for _, child in pairs(script_vfx.GarouTemplate:GetChildren()) do
                    local v15 = Char:FindFirstChild(child.Name);

                    if v15 then
                        for _, child2 in pairs(child:GetChildren()) do
                            local v16 = u4._maid:give(child2:Clone());
                            game.Debris:AddItem(v16, 3);
                            v16.Parent = v15;
                            table.insert(u4.stuff, v16);
                        end;
                    end;
                end;

                shared.vfx.emit(Char["Left Arm"].xd, Char["Right Arm"].xd);
            end,

            [103] = function() -- Line: 167
                -- upvalues: script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref)
                local WindTrail = script_vfx.WindTrail;
                local v17 = QuickFX({
                    FX = WindTrail,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * WindTrail:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v17);
                u4.WindTrail = v17;
            end,

            [109] = function() -- Line: 177
                -- upvalues: u4 (ref), Char (ref)
                u4.WindTrail:PivotTo(Char:GetPivot() * u4.WindTrail:GetAttribute("Offset"):Inverse());
                shared.vfx.emit(u4.WindTrail);
            end,

            [122] = function() -- Line: 183
                -- upvalues: u4 (ref), Char (ref)
                u4.WindTrail:PivotTo(Char:GetPivot() * u4.WindTrail:GetAttribute("Offset"):Inverse());
                shared.vfx.emit(u4.WindTrail);
            end,

            [139] = function() -- Line: 190
                -- upvalues: u4 (ref), Char (ref)
                u4.WindTrail:PivotTo(Char:GetPivot() * u4.WindTrail:GetAttribute("Offset"):Inverse());
                shared.vfx.emit(u4.WindTrail);
            end,

            [145] = function() -- Line: 198
                -- upvalues: script_vfx (ref), QuickFX (ref), u4 (ref), Char (ref)
                local SLAP2 = script_vfx.SLAP2;
                local v18 = QuickFX({
                    FX = SLAP2,
                    Maid = u4._maid,
                    Anchor = Char:GetPivot() * SLAP2:GetAttribute("Offset"):Inverse()
                });
                shared.vfx.emit(v18);
            end,

            [150] = function() -- Line: 205
                -- upvalues: u4 (ref), Char (ref)
                u4.WindTrail:PivotTo(Char:GetPivot() * u4.WindTrail:GetAttribute("Offset"):Inverse());
                shared.vfx.emit(u4.WindTrail);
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