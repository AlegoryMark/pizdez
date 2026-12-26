-- ModuleScript: VegetableOutside
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/VegetableOutside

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

local function maxSize(p3) -- Line: 45
    local v4 = 0;

    for _, v in ipairs(p3.Size.Keypoints) do
        v4 = math.max(v4, v.Value + v.Envelope);
    end;

    return v4;
end;

local function trimForOutsider(p5) -- Line: 53
    for _, descendant in ipairs(p5:GetDescendants()) do
        local Parent = descendant.Parent;

        if descendant:IsA("ParticleEmitter") and (Parent and (Parent:IsA("Attachment") or Parent:IsA("BasePart"))) then
            local v6 = descendant;
            local v7 = 0;

            for _, v in ipairs(descendant.Size.Keypoints) do
                v7 = math.max(v7, v.Value + v.Envelope);
            end;

            if v7 >= 90 then
                v6:Destroy();
            else
                v6.Rate = v6.Rate / 3;
                local Attribute = v6:GetAttribute("EmitCount");

                if type(Attribute) == "number" and Attribute > 0 then
                    local math_floor_ret = math.floor(Attribute / 2);
                    v6:SetAttribute("EmitCount", (math.max(1, math_floor_ret)));
                end;
            end;
        end;
    end;

    return p5;
end;

local function burstOnly(p8) -- Line: 71
    for _, descendant in ipairs(p8:GetDescendants()) do
        if descendant:GetAttribute("Transformed") then
            descendant:SetAttribute("EmitDuration", 0);
        end;
    end;
end;

function v1.FirstEvent(p9) -- Line: 80
    -- upvalues: u2 (copy), Maid (copy), FrameMarker (copy), script_vfx (copy), QuickFX (copy), trimForOutsider (copy), burstOnly (copy)
    local Char = p9.Char;
    local _ = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Bind = p9.Bind;
    local Character = game.Players.LocalPlayer.Character;

    if Character then
        Character = (Character == Char or (Character == p9.targChar or Character == p9.Victim)) and true or Character == p9.CutsceneBind;
    end;

    local u10 = not Character;
    local u11 = setmetatable({}, u2);
    u11._maid = Maid.new();
    local u12 = false;

    local function Clean() -- Line: 95
        -- upvalues: u12 (ref), u11 (copy)
        if not u12 then
            u12 = true;
            u11._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 102
        -- upvalues: u12 (ref), u11 (copy)
        if not u12 then
            u12 = true;
            u11._maid:doCleaning();
        end;
    end);
    u11._maid:giveTask(Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 106
        -- upvalues: u12 (ref), u11 (copy)
        if not u12 then
            u12 = true;
            u11._maid:doCleaning();
        end;
    end));
    task.spawn(function() -- Line: 110, Name: FirstEvent
        -- upvalues: FrameMarker (ref), Bind (copy), script_vfx (ref), QuickFX (ref), u11 (copy), Char (copy), u10 (copy), trimForOutsider (ref), burstOnly (ref)
        return FrameMarker.new({
            Framerate = 60
        }):Chain({
            [26] = function() -- Line: 114
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u11 (ref), Char (ref), u10 (ref), trimForOutsider (ref)
                if not Bind.Parent then
                    return;
                end;

                local AuraFx = script_vfx.AuraFx;
                local v13 = QuickFX({
                    FX = AuraFx,
                    Maid = u11._maid,
                    Anchor = Char:GetPivot() * AuraFx:GetAttribute("Offset"):Inverse()
                });

                if u10 then
                    trimForOutsider(v13);
                end;

                for _, descendant in pairs(v13:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = true;
                    end;
                end;

                u11.AuraFx = v13;
            end,

            [73] = function() -- Line: 132
                -- upvalues: Bind (ref), u11 (ref)
                if not Bind.Parent then
                    return;
                end;

                for _, descendant in pairs(u11.AuraFx:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = false;
                    end;
                end;
            end,

            [184] = function() -- Line: 149
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u11 (ref), Char (ref), u10 (ref), trimForOutsider (ref)
                if not Bind.Parent then
                    return;
                end;

                local BGFX = script_vfx.BGFX;
                local v14 = QuickFX({
                    FX = BGFX,
                    Maid = u11._maid,
                    Anchor = Char:GetPivot() * BGFX:GetAttribute("Offset"):Inverse()
                });

                if u10 then
                    trimForOutsider(v14);
                end;

                for _, descendant in pairs(v14:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = true;
                    end;
                end;

                u11.BGFX = v14;
            end,

            [320] = function() -- Line: 168
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u11 (ref), Char (ref), u10 (ref), trimForOutsider (ref)
                if not Bind.Parent then
                    return;
                end;

                local TransitionFx1 = script_vfx.TransitionFx1;
                local v15 = QuickFX({
                    FX = TransitionFx1,
                    Maid = u11._maid,
                    Anchor = Char:GetPivot() * TransitionFx1:GetAttribute("Offset"):Inverse()
                });

                if u10 then
                    trimForOutsider(v15);
                end;

                shared.vfx.emit(v15);
            end,

            [346] = function() -- Line: 181
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u11 (ref), Char (ref), u10 (ref), burstOnly (ref), trimForOutsider (ref)
                if not Bind.Parent then
                    return;
                end;

                local Part_Icles = require(script.Parent.Vegetable.Misc.Part_Icles);
                local Mesh = script_vfx.Mesh;
                local v16 = QuickFX({
                    FX = Mesh,
                    Maid = u11._maid,
                    Anchor = Char:GetPivot() * Mesh:GetAttribute("Offset"):Inverse()
                });

                if u10 then
                    burstOnly(v16);
                end;

                u11.Mesh = v16;
                Part_Icles:AbsoluteEmit(v16.Explosion);
                local MiniBombFx = script_vfx.MiniBombFx;
                local v17 = QuickFX({
                    FX = MiniBombFx,
                    Maid = u11._maid,
                    Anchor = Char:GetPivot() * MiniBombFx:GetAttribute("Offset"):Inverse()
                });

                if u10 then
                    trimForOutsider(v17);
                end;

                u11.MiniBombFx = v17;

                for _, descendant in pairs(v17:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = true;
                    end;
                end;

                for _, descendant in pairs(u11.BGFX:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = false;
                    end;
                end;
            end,

            [499] = function() -- Line: 223
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u11 (ref), Char (ref), u10 (ref), trimForOutsider (ref)
                if not Bind.Parent then
                    return;
                end;

                local DustFx = script_vfx.DustFx;
                local v18 = QuickFX({
                    FX = DustFx,
                    Maid = u11._maid,
                    Anchor = Char:GetPivot() * DustFx:GetAttribute("Offset"):Inverse()
                });

                if u10 then
                    trimForOutsider(v18);
                end;

                u11.DustFx = v18;

                for _, descendant in pairs(v18:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = true;
                    end;
                end;

                for _, descendant in pairs(u11.MiniBombFx:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = false;
                    end;
                end;
            end,

            [521] = function() -- Line: 249
                -- upvalues: Bind (ref), u11 (ref), script_vfx (ref), QuickFX (ref), Char (ref), u10 (ref), trimForOutsider (ref)
                if not Bind.Parent then
                    return;
                end;

                require(script.Parent.Vegetable.Misc.Part_Icles):AbsoluteEmit(u11.Mesh.BigExplosion);
                local BombFx = script_vfx.BombFx;
                local v19 = QuickFX({
                    FX = BombFx,
                    Maid = u11._maid,
                    Anchor = Char:GetPivot() * BombFx:GetAttribute("Offset"):Inverse()
                });

                if u10 then
                    trimForOutsider(v19);
                end;

                u11.BombFx = v19;
                print(u11.BombFx);

                for _, descendant in pairs(v19:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = true;
                    end;
                end;
            end,

            [533] = function() -- Line: 280
                -- upvalues: Bind (ref), u11 (ref)
                if not Bind.Parent then
                    return;
                end;

                for _, descendant in pairs(u11.DustFx:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = false;
                    end;
                end;

                for _, descendant in pairs(u11.DustFx:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 293
                            -- upvalues: descendant (copy)
                            descendant:Emit(descendant:GetAttribute("EmitCount"));
                        end);
                    end;
                end;
            end,

            [574] = function() -- Line: 301
                -- upvalues: Bind (ref), script_vfx (ref), QuickFX (ref), u11 (ref), Char (ref), u10 (ref), trimForOutsider (ref)
                if not Bind.Parent then
                    return;
                end;

                local TransitionFx1 = script_vfx.TransitionFx1;
                local v20 = QuickFX({
                    FX = TransitionFx1,
                    Maid = u11._maid,
                    Anchor = Char:GetPivot() * TransitionFx1:GetAttribute("Offset"):Inverse()
                });

                if u10 then
                    trimForOutsider(v20);
                end;

                for _, descendant in pairs(v20:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        delay(descendant:GetAttribute("EmitDelay"), function() -- Line: 312
                            -- upvalues: descendant (copy)
                            descendant:Emit(descendant:GetAttribute("EmitCount"));
                        end);
                    end;
                end;
            end,

            [586] = function() -- Line: 318
                -- upvalues: Bind (ref), u11 (ref)
                if not Bind.Parent then
                    return;
                end;

                for _, descendant in pairs(u11.BombFx:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = false;
                    end;
                end;
            end
        });
    end);
    wait(15);

    if not u12 then
        u12 = true;
        u11._maid:doCleaning();
    end;
end;

return v1;