-- ModuleScript: FirstMoveRetrySend
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/FirstMoveRetrySend

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local _ = libraryNew.PlayMesh;
local _ = libraryNew.Impact;
local _ = libraryNew.GlassLight;
local RaiseZIndex = libraryNew.RaiseZIndex;
local Able = libraryNew.Able;
local LifeScale = libraryNew.LifeScale;
local QuickFX = libraryNew.QuickFX;
local QuickWeld = libraryNew.QuickWeld;
local _ = libraryNew.Yield;
local _ = libraryNew.ProcessPart;
local _ = libraryNew.WeldObject;
local _ = libraryNew.Bezier;
local script_vfx = script.vfx;
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = math.rad;
local _ = math.random;
local _ = game.Workspace.Camera;
local FrameMarker = require(game.ReplicatedStorage.Resources.FrameMarker);
local MeshEmit = require(game.ReplicatedStorage.Resources.Libraryyyy2.MeshEmit);

local function _(p3: number, p4: number, p5: number, p6, p7: number) -- Line: 44
    -- upvalues: TweenService (copy)
    local v8 = p7 or 0.2;
    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
    ColorCorrectionEffect.Brightness = p3;
    ColorCorrectionEffect.Saturation = p4;
    ColorCorrectionEffect.Contrast = p5;
    ColorCorrectionEffect.TintColor = p6 or Color3.fromRGB(255, 255, 255);
    ColorCorrectionEffect.Parent = game.Lighting;
    TweenService:Create(ColorCorrectionEffect, TweenInfo.new(v8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Saturation = 0,
        Contrast = 0,
        TintColor = Color3.fromRGB(255, 255, 255)
    }):Play();
    game.Debris:AddItem(ColorCorrectionEffect, v8);
end;

local function _(p9: userdata, p10, p11: number?, p12: number?, p13: number?, p14: number?) -- Line: 73
    -- upvalues: TweenService (copy)
    local v15 = p11 or 1;
    local PointLight = Instance.new("PointLight");
    PointLight.Enabled = true;
    PointLight.Color = p10 or Color3.fromRGB(105, 195, 255);
    PointLight.Range = p12 or 10;
    PointLight.Brightness = p14 or 2;
    PointLight.Parent = p9;
    TweenService:Create(PointLight, TweenInfo.new(v15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Brightness = 0,
        Range = p13 or (p12 or 10) * 1.5
    }):Play();
    game.Debris:AddItem(PointLight, v15);

    return PointLight;
end;

local function _(p16) -- Line: 98
    for _, descendant in p16:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitDelay");

            if Attribute then
                task.delay(Attribute, function() -- Line: 105
                    -- upvalues: descendant (copy)
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end);
            else
                descendant:Emit(descendant:GetAttribute("EmitCount"));
            end;
        end;
    end;
end;

local function _(p17) -- Line: 116
    if p17:IsA("ParticleEmitter") or (p17:IsA("Trail") or p17:IsA("Beam")) then
        p17.Enabled = false;
    end;

    for _, descendant in p17:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
            descendant.Enabled = false;
        end;
    end;
end;

local function _(p18) -- Line: 128
    if p18:IsA("ParticleEmitter") or (p18:IsA("Trail") or p18:IsA("Beam")) then
        p18.Enabled = true;
    end;

    for _, descendant in p18:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or (descendant:IsA("Trail") or descendant:IsA("Beam")) then
            descendant.Enabled = true;
        end;
    end;
end;

local u19 = { workspace.Map, workspace.Built };

function v1.FirstEvent(p20) -- Line: 146
    -- upvalues: u2 (copy), Maid (copy), u19 (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), libraryNew (copy), Random_new_ret (copy), EFP (copy), TweenService (copy), FrameMarker (copy), PlayTween (copy), LifeScale (copy), QuickWeld (copy), Able (copy), dtwait (copy)
    local Char = p20.Char;
    local Victim = p20.Victim;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;

    local function u22(p21) -- Line: 152
        -- upvalues: Char (copy), Victim (copy)
        local Character = game.Players.LocalPlayer.Character;

        if Character == Char or Character == Victim then
            shared.repfire({
                Effect = "Camshake",
                Intensity = p21.Intensity,
                Last = p21.Last
            });
        end;
    end;

    local u23 = setmetatable({}, u2);
    u23._maid = Maid.new();
    local u24 = false;

    local function Clean() -- Line: 170
        -- upvalues: u24 (ref), u23 (copy)
        if not u24 then
            u24 = true;
            u23._maid:doCleaning();
        end;
    end;

    task.delay(3.5, function() -- Line: 177
        -- upvalues: u24 (ref), u23 (copy)
        if not u24 then
            u24 = true;
            u23._maid:doCleaning();
        end;
    end);
    tick();
    task.spawn(function() -- Line: 187, Name: FirstEvent
        -- upvalues: Char (copy), u22 (copy), u19 (ref), HumanoidRootPart (copy), QuickFX (ref), script_vfx (ref), u23 (copy), PlayAttachment (ref), libraryNew (ref), Random_new_ret (ref), EFP (ref), TweenService (ref), FrameMarker (ref), PlayTween (ref), LifeScale (ref), QuickWeld (ref), Able (ref), dtwait (ref)
        local v25 = tick();
        local u26 = nil;

        while true do
            task.wait();

            for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                if v.Animation.AnimationId == "rbxassetid://" .. 85025226664507 then
                    u26 = v;
                end;
            end;

            if u26 or tick() - v25 >= 0.25 then
                if u26 then
                    local u27 = false;

                    local function _() -- Line: 207
                        -- upvalues: u27 (ref), u26 (ref)
                        if not u27 and u26.IsPlaying then
                            return true;
                        end;

                        u27 = true;

                        return false;
                    end;

                    local u28 = "Left";

                    local function Step(p29) -- Line: 219
                        -- upvalues: u27 (ref), u26 (ref), u22 (ref), u28 (ref), u19 (ref), HumanoidRootPart (ref), QuickFX (ref), script_vfx (ref), u23 (ref), PlayAttachment (ref), libraryNew (ref), Random_new_ret (ref), EFP (ref), TweenService (ref)
                        local v30;

                        if u27 or not u26.IsPlaying then
                            u27 = true;
                            v30 = false;
                        else
                            v30 = true;
                        end;

                        if not v30 then
                            return;
                        end;

                        u22({
                            Intensity = math.random(2, 3)
                        });
                        local v31 = p29 or {
                            Scale = 1.5
                        };
                        local Scale = v31.Scale;

                        if u28 == "Right" then
                            u28 = "Left";
                        else
                            u28 = "Right";
                        end;

                        local RaycastParams_new_ret = RaycastParams.new();
                        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                        RaycastParams_new_ret.FilterDescendantsInstances = u19;
                        local v32 = u28 == "Right" and CFrame.new(2, 0, -1) or CFrame.new(-0.5, 0, -1);
                        local v33 = game.Workspace:Raycast((HumanoidRootPart.CFrame * (v31.Anchor or v32)).Position, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                        if v33 then
                            local v34, v35, v36 = HumanoidRootPart.CFrame:ToOrientation();
                            local v37 = QuickFX({
                                FX = script_vfx.Step,
                                Maid = u23._maid,
                                Anchor = CFrame.new(v33.Position) * CFrame.Angles(v34, v35, v36)
                            });
                            v37:ScaleTo(Scale);
                            PlayAttachment(v37);
                            libraryNew.MeshEmit.Emit(v37);

                            for i = 1, 10 do
                                local v38;

                                if u27 or not u26.IsPlaying then
                                    u27 = true;
                                    v38 = false;
                                else
                                    v38 = true;
                                end;

                                if not v38 then
                                    return;
                                end;

                                local v39 = u23._maid:give(Instance.new("Part"));
                                local v40 = Random_new_ret:NextNumber(0.3, 0.8) * 3;
                                v39.Size = Vector3.new(v40, v40, v40);
                                v39.CanCollide = false;
                                v39.CanQuery = false;
                                v39.CanTouch = false;
                                v39.Material = v33.Material;
                                v39.Color = v33.Instance.Color;
                                v39.CFrame = CFrame.new(v33.Position) * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10));
                                local v41 = HumanoidRootPart.CFrame * CFrame.new(Random_new_ret:NextNumber(-5, 5), Random_new_ret:NextNumber(0, 3), Random_new_ret:NextNumber(5, 15));
                                v39.Parent = EFP;
                                local v42 = Random_new_ret:NextNumber(0.3, 0.6) * 1.5;
                                TweenService:Create(v39, TweenInfo.new(v42, Enum.EasingStyle.Quad), {
                                    Size = Vector3.new(0, 0, 0),
                                    CFrame = v41 * CFrame.Angles(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 10))
                                }):Play();
                                game.Debris:AddItem(v39, v42);
                                local _ = i;
                            end;
                        end;
                    end;

                    return FrameMarker.new({
                        Framerate = 60
                    }):Chain({
                        [1] = function() -- Line: 280
                            -- upvalues: u27 (ref), u26 (ref), Char (ref), u23 (ref), script_vfx (ref), EFP (ref), PlayTween (ref)
                            local v43;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v43 = false;
                            else
                                v43 = true;
                            end;

                            if not v43 then
                                return;
                            end;

                            for _, v in pairs({ Char["Left Arm"], Char["Right Arm"] }) do
                                local u44 = u23._maid:give(script_vfx.TrailArm:Clone());
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = u44;
                                Weld.Part1 = v;
                                Weld.Parent = u44;
                                u44.Parent = EFP;
                                local v45;

                                if u27 or not u26.IsPlaying then
                                    u27 = true;
                                    v45 = false;
                                else
                                    v45 = true;
                                end;

                                if not v45 then
                                    return;
                                end;

                                task.delay(1, function() -- Line: 296
                                    -- upvalues: u27 (ref), u26 (ref), u44 (copy), PlayTween (ref)
                                    local v46;

                                    if u27 or not u26.IsPlaying then
                                        u27 = true;
                                        v46 = false;
                                    else
                                        v46 = true;
                                    end;

                                    if not v46 then
                                        return;
                                    end;

                                    for _, descendant in pairs(u44:GetDescendants()) do
                                        if descendant:IsA("Trail") then
                                            PlayTween(descendant, {
                                                Time = 0.5,
                                                EasingStyle = "Sine",
                                                Goal = {
                                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                                }
                                            });
                                            game.Debris:AddItem(descendant, 0.5);
                                        end;
                                    end;
                                end);
                            end;
                        end,

                        [14] = function() -- Line: 314
                            -- upvalues: u27 (ref), u26 (ref), Step (copy)
                            local v47;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v47 = false;
                            else
                                v47 = true;
                            end;

                            if not v47 then
                                return;
                            end;

                            Step();
                        end,

                        [26] = function() -- Line: 323
                            -- upvalues: u27 (ref), u26 (ref), Step (copy)
                            local v48;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v48 = false;
                            else
                                v48 = true;
                            end;

                            if not v48 then
                                return;
                            end;

                            Step();
                        end,

                        [34] = function() -- Line: 332
                            -- upvalues: u27 (ref), u26 (ref), Step (copy)
                            local v49;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v49 = false;
                            else
                                v49 = true;
                            end;

                            if not v49 then
                                return;
                            end;

                            Step();
                        end,

                        [46] = function() -- Line: 340
                            -- upvalues: u27 (ref), u26 (ref), Step (copy)
                            local v50;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v50 = false;
                            else
                                v50 = true;
                            end;

                            if not v50 then
                                return;
                            end;

                            Step({
                                Scale = 2,
                                Anchor = CFrame.new(0, 0, -2)
                            });
                        end,

                        [55] = function() -- Line: 348
                            -- upvalues: u27 (ref), u26 (ref), QuickFX (ref), script_vfx (ref), u23 (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref), libraryNew (ref), QuickWeld (ref), Char (ref), Able (ref), dtwait (ref), EFP (ref), PlayTween (ref)
                            local v51;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v51 = false;
                            else
                                v51 = true;
                            end;

                            if not v51 then
                                return;
                            end;

                            local v52 = QuickFX({
                                FX = script_vfx.LastJump,
                                Maid = u23._maid,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -5)
                            });
                            LifeScale({
                                Scale = 2,
                                FX = v52
                            });
                            PlayAttachment(v52);
                            libraryNew.MeshEmit.Emit(v52);
                            local v53 = QuickWeld({
                                FX = script_vfx.Spinning,
                                Maid = u23._maid,
                                P = Char.Torso
                            });
                            Able({
                                On = true,
                                FX = v53
                            });
                            dtwait(0.35);
                            local v54;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v54 = false;
                            else
                                v54 = true;
                            end;

                            if not v54 then
                                return;
                            end;

                            Able({
                                On = false,
                                FX = v53
                            });

                            for _, v in pairs({ Char["Left Leg"], Char["Right Leg"] }) do
                                local u55 = u23._maid:give(script_vfx.TrailArm:Clone());
                                local Weld = Instance.new("Weld");
                                Weld.Part0 = u55;
                                Weld.Part1 = v;
                                Weld.Parent = u55;
                                u55.Parent = EFP;
                                local v56;

                                if u27 or not u26.IsPlaying then
                                    u27 = true;
                                    v56 = false;
                                else
                                    v56 = true;
                                end;

                                if not v56 then
                                    return;
                                end;

                                task.delay(0.6, function() -- Line: 379
                                    -- upvalues: u27 (ref), u26 (ref), u55 (copy), PlayTween (ref)
                                    local v57;

                                    if u27 or not u26.IsPlaying then
                                        u27 = true;
                                        v57 = false;
                                    else
                                        v57 = true;
                                    end;

                                    if not v57 then
                                        return;
                                    end;

                                    for _, descendant in pairs(u55:GetDescendants()) do
                                        if descendant:IsA("Trail") then
                                            PlayTween(descendant, {
                                                Time = 0.5,
                                                EasingStyle = "Sine",
                                                Goal = {
                                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                                }
                                            });
                                            game.Debris:AddItem(descendant, 0.5);
                                        end;
                                    end;
                                end);
                            end;
                        end,

                        [25] = function() -- Line: 396
                            -- upvalues: u27 (ref), u26 (ref), QuickWeld (ref), script_vfx (ref), u23 (ref), Char (ref), Able (ref), dtwait (ref)
                            local v58;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v58 = false;
                            else
                                v58 = true;
                            end;

                            if not v58 then
                                return;
                            end;

                            local v59 = QuickWeld({
                                FX = script_vfx.LegThing,
                                Maid = u23._maid,
                                P = Char["Right Leg"]
                            });
                            Able({
                                On = true,
                                FX = v59
                            });
                            dtwait(0.8);
                            local v60;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v60 = false;
                            else
                                v60 = true;
                            end;

                            if not v60 then
                                return;
                            end;

                            Able({
                                On = false,
                                FX = v59
                            });
                        end,

                        [80] = function() -- Line: 419
                            -- upvalues: u27 (ref), u26 (ref), u22 (ref), QuickFX (ref), script_vfx (ref), u23 (ref), HumanoidRootPart (ref), LifeScale (ref), PlayAttachment (ref), libraryNew (ref), QuickWeld (ref), Char (ref), TweenService (ref)
                            local v61;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v61 = false;
                            else
                                v61 = true;
                            end;

                            if not v61 then
                                return;
                            end;

                            u22({
                                Intensity = 7
                            });
                            local v62;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v62 = false;
                            else
                                v62 = true;
                            end;

                            if not v62 then
                                return;
                            end;

                            local v63 = QuickFX({
                                FX = script_vfx.Swipe,
                                Maid = u23._maid,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -1, -1)
                            });
                            LifeScale({
                                Scale = 1,
                                FX = v63
                            });
                            PlayAttachment(v63);
                            libraryNew.MeshEmit.Emit(v63);
                            local v64;

                            if u27 or not u26.IsPlaying then
                                u27 = true;
                                v64 = false;
                            else
                                v64 = true;
                            end;

                            if not v64 then
                                return;
                            end;

                            local v65 = QuickWeld({
                                FX = script_vfx.CoolWave,
                                Maid = u23._maid,
                                P = Char.Torso
                            });
                            v65:ScaleTo(2);
                            local v66 = v65.Part["0F"];
                            PlayAttachment(v66);
                            libraryNew.MeshEmit.Emit(v66);
                            local Light = v66.Light;
                            Light.Enabled = true;
                            TweenService:Create(Light, TweenInfo.new(0.5), {
                                Brightness = 0
                            }):Play();
                        end
                    });
                end;

                return;
            end;
        end;
    end);
    wait(20);

    if not u24 then
        u24 = true;
        u23._maid:doCleaning();
    end;
end;

function v1.HitEvent(u67) -- Line: 468
    -- upvalues: u2 (copy), Maid (copy), FrameMarker (copy), QuickWeld (copy), script_vfx (copy), Able (copy), PlayAttachment (copy), libraryNew (copy), RaiseZIndex (copy), EFP (copy), PlayTween (copy), QuickFX (copy), LifeScale (copy), TweenService (copy), dtwait (copy), MeshEmit (copy)
    local u68 = nil;
    local Char = u67.Char;
    local Victim = u67.Victim;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Character = game.Players.LocalPlayer.Character;
    local u69 = false;
    local u70 = Character == Char or Character == Victim;
    local u71 = setmetatable({}, u2);
    u71._maid = Maid.new();
    tick();
    local u72 = false;

    local function _() -- Line: 491
        -- upvalues: u72 (ref), u71 (copy)
        if not u72 then
            u72 = true;
            u71._maid:doCleaning();
        end;
    end;

    task.delay(12, function() -- Line: 498
        -- upvalues: u72 (ref), u71 (copy)
        if not u72 then
            u72 = true;
            u71._maid:doCleaning();
        end;
    end);
    local v73 = tick();
    local v74 = nil;

    while true do
        task.wait();

        for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
            if v.Animation.AnimationId == "rbxassetid://" .. 133207489574364 then
                v74 = v;
            end;
        end;

        if v74 or tick() - v73 >= 0.25 then
            local u75 = false;
            local u76 = false;

            for _, v in pairs({ Char, Victim }) do
                v:GetPropertyChangedSignal("Parent"):Once(function() -- Line: 521
                    -- upvalues: u75 (ref), v (copy), Victim (copy), u67 (copy)
                    u75 = true;

                    if v == Victim then
                        for _, v2 in pairs(Victim.Humanoid:GetPlayingAnimationTracks()) do
                            if v2.Animation.AnimationId == "rbxassetid://123922174277846" then
                                v2:Stop();
                                break;
                            end;
                        end;
                    end;

                    workspace:SetAttribute("MapInvis", nil);
                    u67.Bind:Destroy();
                end);
            end;

            local function u77() -- Line: 541
                -- upvalues: u75 (ref), u67 (copy), u69 (ref), u68 (ref), u76 (ref), u72 (ref), u71 (copy)
                if not u75 and (u67.Bind and u67.Bind.Parent) then
                    return true;
                end;

                u75 = true;
                workspace:SetAttribute("MapInvis", nil);

                if not u69 then
                    u69 = true;

                    if u68 then
                        u68(1);
                    end;
                end;

                game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");

                if not u76 then
                    u76 = true;

                    if not u72 then
                        u72 = true;
                        u71._maid:doCleaning();
                    end;
                end;

                return false;
            end;

            require(script.Parent.HuntersMarkAdditions)(HumanoidRootPart, Victim.PrimaryPart, Victim);
            task.spawn(function() -- Line: 566, Name: HitEvent
                -- upvalues: FrameMarker (ref), u77 (copy), Char (copy), QuickWeld (ref), script_vfx (ref), u71 (copy), Able (ref), PlayAttachment (ref), libraryNew (ref), RaiseZIndex (ref), EFP (ref), PlayTween (ref), QuickFX (ref), Victim (copy), LifeScale (ref)
                return FrameMarker.new({
                    Framerate = 60
                }):Chain({
                    [1] = function() -- Line: 573
                        -- upvalues: u77 (ref), Char (ref), QuickWeld (ref), script_vfx (ref), u71 (ref), Able (ref), PlayAttachment (ref), libraryNew (ref), RaiseZIndex (ref), EFP (ref), PlayTween (ref)
                        if not u77() then
                            return;
                        end;

                        local v78 = {};

                        for _, v in pairs({ Char["Right Arm"], Char["Left Arm"] }) do
                            if not u77() then
                                return;
                            end;

                            local u79 = QuickWeld({
                                FX = script_vfx.LegThing,
                                Maid = u71._maid,
                                P = v
                            });
                            Able({
                                On = true,
                                FX = u79
                            });
                            PlayAttachment(u79);
                            libraryNew.MeshEmit.Emit(u79);
                            RaiseZIndex({
                                Count = 3,
                                FX = u79
                            });
                            table.insert(v78, u79);
                            task.delay(3, function() -- Line: 592
                                -- upvalues: Able (ref), u79 (copy)
                                Able({
                                    On = false,
                                    FX = u79
                                });
                            end);
                        end;

                        for _, v in pairs({ Char["Left Arm"], Char["Right Arm"] }) do
                            if not u77() then
                                return;
                            end;

                            local u80 = u71._maid:give(script_vfx.TrailArm:Clone());
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u80;
                            Weld.Part1 = v;
                            Weld.Parent = u80;
                            u80.Parent = EFP;
                            task.delay(3, function() -- Line: 608
                                -- upvalues: u80 (copy), PlayTween (ref)
                                for _, descendant in pairs(u80:GetDescendants()) do
                                    if descendant:IsA("Trail") then
                                        PlayTween(descendant, {
                                            Time = 0.5,
                                            EasingStyle = "Sine",
                                            Goal = {
                                                Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                            }
                                        });
                                        game.Debris:AddItem(descendant, 0.5);
                                    end;
                                end;
                            end);
                        end;
                    end,

                    [114] = function() -- Line: 623
                        -- upvalues: u77 (ref), QuickFX (ref), script_vfx (ref), u71 (ref), Victim (ref), RaiseZIndex (ref), LifeScale (ref), Able (ref), PlayAttachment (ref), libraryNew (ref)
                        if not u77() then
                            return;
                        end;

                        local v81 = QuickFX({
                            FX = script_vfx.TinyHit,
                            Maid = u71._maid,
                            Anchor = Victim.Head.CFrame
                        });
                        v81:ScaleTo(0.27999999999999997);
                        RaiseZIndex({
                            Count = 2,
                            FX = v81
                        });
                        LifeScale({
                            Scale = 1.6,
                            FX = v81
                        });
                        Able({
                            On = false,
                            FX = v81
                        });
                        PlayAttachment(v81);
                        libraryNew.MeshEmit.Emit(v81);
                        local v82 = QuickFX({
                            FX = script_vfx.Small,
                            Maid = u71._maid,
                            Anchor = Victim.Head.CFrame
                        });
                        v82:ScaleTo(0.21);
                        RaiseZIndex({
                            Count = -4,
                            FX = v82
                        });
                        LifeScale({
                            Scale = 0.7,
                            FX = v82
                        });
                        PlayAttachment(v82);
                        libraryNew.MeshEmit.Emit(v82);
                    end,

                    [132] = function() -- Line: 646
                        -- upvalues: u77 (ref), QuickFX (ref), script_vfx (ref), u71 (ref), Victim (ref), RaiseZIndex (ref), LifeScale (ref), Able (ref), PlayAttachment (ref), libraryNew (ref)
                        if not u77() then
                            return;
                        end;

                        local v83 = QuickFX({
                            FX = script_vfx.TinyHit,
                            Maid = u71._maid,
                            Anchor = Victim.Head.CFrame
                        });
                        v83:ScaleTo(0.27999999999999997);
                        RaiseZIndex({
                            Count = 2,
                            FX = v83
                        });
                        LifeScale({
                            Scale = 1.6,
                            FX = v83
                        });
                        Able({
                            On = false,
                            FX = v83
                        });
                        PlayAttachment(v83);
                        libraryNew.MeshEmit.Emit(v83);
                        local v84 = QuickFX({
                            FX = script_vfx.Small,
                            Maid = u71._maid,
                            Anchor = Victim.Head.CFrame
                        });
                        v84:ScaleTo(0.21);
                        RaiseZIndex({
                            Count = -4,
                            FX = v84
                        });
                        LifeScale({
                            Scale = 0.7,
                            FX = v84
                        });
                        PlayAttachment(v84);
                        libraryNew.MeshEmit.Emit(v84);
                    end,

                    [145] = function() -- Line: 669
                        -- upvalues: u77 (ref), QuickFX (ref), script_vfx (ref), u71 (ref), Victim (ref), RaiseZIndex (ref), LifeScale (ref), Able (ref), PlayAttachment (ref), libraryNew (ref)
                        if not u77() then
                            return;
                        end;

                        local v85 = QuickFX({
                            FX = script_vfx.TinyHit,
                            Maid = u71._maid,
                            Anchor = Victim.Head.CFrame
                        });
                        v85:ScaleTo(0.27999999999999997);
                        RaiseZIndex({
                            Count = 2,
                            FX = v85
                        });
                        LifeScale({
                            Scale = 1.6,
                            FX = v85
                        });
                        Able({
                            On = false,
                            FX = v85
                        });
                        PlayAttachment(v85);
                        libraryNew.MeshEmit.Emit(v85);
                        local v86 = QuickFX({
                            FX = script_vfx.Small,
                            Maid = u71._maid,
                            Anchor = Victim.Head.CFrame
                        });
                        v86:ScaleTo(0.21);
                        RaiseZIndex({
                            Count = -4,
                            FX = v86
                        });
                        LifeScale({
                            Scale = 0.7,
                            FX = v86
                        });
                        PlayAttachment(v86);
                        libraryNew.MeshEmit.Emit(v86);
                    end,

                    [154] = function() -- Line: 693
                        -- upvalues: u77 (ref), Victim (ref), QuickFX (ref), script_vfx (ref), u71 (ref), RaiseZIndex (ref), LifeScale (ref), Able (ref), PlayAttachment (ref), libraryNew (ref)
                        if not u77() then
                            return;
                        end;

                        if not Victim.Head then
                            return;
                        end;

                        local v87 = QuickFX({
                            FX = script_vfx.TinyHit,
                            Maid = u71._maid,
                            Anchor = Victim.Head.CFrame
                        });
                        v87:ScaleTo(0.27999999999999997);
                        RaiseZIndex({
                            Count = 2,
                            FX = v87
                        });
                        LifeScale({
                            Scale = 1.6,
                            FX = v87
                        });
                        Able({
                            On = false,
                            FX = v87
                        });
                        PlayAttachment(v87);
                        libraryNew.MeshEmit.Emit(v87);
                        local v88 = QuickFX({
                            FX = script_vfx.Small,
                            Maid = u71._maid,
                            Anchor = Victim.Head.CFrame
                        });
                        v88:ScaleTo(0.21);
                        RaiseZIndex({
                            Count = -4,
                            FX = v88
                        });
                        LifeScale({
                            Scale = 0.7,
                            FX = v88
                        });
                        PlayAttachment(v88);
                        libraryNew.MeshEmit.Emit(v88);
                    end
                });
            end);
            local u89 = nil;
            task.delay(3, function() -- Line: 730
                -- upvalues: u77 (copy), FrameMarker (ref), QuickFX (ref), script_vfx (ref), u71 (copy), HumanoidRootPart (copy), LifeScale (ref), TweenService (ref), PlayAttachment (ref), libraryNew (ref), u70 (ref), u89 (ref), Char (copy), dtwait (ref), EFP (ref), PlayTween (ref)
                if not u77() then
                    return;
                end;

                local function LastHitEvent() -- Line: 734
                    -- upvalues: FrameMarker (ref), u77 (ref), QuickFX (ref), script_vfx (ref), u71 (ref), HumanoidRootPart (ref), LifeScale (ref), TweenService (ref), PlayAttachment (ref), libraryNew (ref)
                    return FrameMarker.new({
                        Framerate = 60
                    }):Chain({ function() -- Line: 742
                            -- upvalues: u77 (ref), QuickFX (ref), script_vfx (ref), u71 (ref), HumanoidRootPart (ref), LifeScale (ref), TweenService (ref), PlayAttachment (ref), libraryNew (ref)
                            if not u77() then
                                return;
                            end;

                            local u90 = QuickFX({
                                FX = script_vfx.Hit,
                                Maid = u71._maid,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0)
                            });
                            LifeScale({
                                Scale = 3,
                                FX = u90.Hite.Mesh
                            });
                            task.delay(0.1, function() -- Line: 750
                                -- upvalues: u77 (ref), u90 (copy), TweenService (ref)
                                if not u77() then
                                    return;
                                end;

                                for _, descendant in pairs(u90:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                            TimeScale = 0.2
                                        }):Play();
                                    end;
                                end;
                            end);
                            PlayAttachment(u90);
                            libraryNew.MeshEmit.Emit(u90);
                            task.wait(0.4);

                            if not u77() then
                                return;
                            end;

                            u90:Destroy();
                            local v91 = QuickFX({
                                FX = script_vfx.Hit2,
                                Maid = u71._maid,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, -1.5707963267948966, 0)
                            });
                            PlayAttachment(v91);
                            libraryNew.MeshEmit.Emit(v91);
                        end });
                end;

                task.spawn(function() -- Line: 780
                    -- upvalues: u77 (ref), LastHitEvent (copy)
                    if not u77() then
                        return;
                    end;

                    LastHitEvent();
                end);
                local u92 = {};
                local PlayerGui = game.Players.LocalPlayer.PlayerGui;
                local u93;

                if u70 then
                    if not u77() then
                        return;
                    end;

                    u93 = u71._maid:give(script.Dark:Clone());
                    local Frame = u93.Frame;
                    u93.Parent = PlayerGui;
                    Frame.Size = UDim2.new(0, 1, 0, 1);
                    Frame.Visible = true;
                    Frame.Position = UDim2.new(0, 0, 0, 0);
                    Frame.BackgroundTransparency = 0;

                    for _, v in pairs({ script.Impact }) do
                        if not u77() then
                            if v then
                                v:Destroy("");
                            end;

                            return;
                        end;

                        local v94 = v:Clone();
                        game.Debris:AddItem(v94, 8);
                        v94.Enabled = true;
                        v94.Parent = game.Players.LocalPlayer.PlayerGui;

                        for _, descendant in pairs(v94:GetDescendants()) do
                            if descendant:IsA("ImageLabel") then
                                descendant.Size = UDim2.new(0, 1, 0, 1);
                                descendant.Visible = true;
                                descendant.Position = UDim2.new(0, 0, 0, 0);
                                descendant.ImageTransparency = 0;
                            end;
                        end;

                        table.insert(u92, v94);
                    end;
                else
                    u93 = nil;
                end;

                task.wait(0.77);

                if not u77() then
                    return;
                end;

                if not u70 then
                    return;
                end;

                local function ImpactFrames(p95, p96) -- Line: 846
                    -- upvalues: u70 (ref), u92 (copy), u71 (ref), u77 (ref), u89 (ref)
                    if not u70 then
                        return;
                    end;

                    for _, v in pairs(u92) do
                        if tostring(p95) == tostring(v) then
                            u71.Impact = v;
                            break;
                        end;
                    end;

                    local Frames = u71.Impact.Frames;

                    if not Frames then
                        return;
                    end;

                    local u97 = nil;
                    local u98 = 1;
                    tick();
                    local u99 = nil;
                    u99 = shared.loop(function() -- Line: 873
                        -- upvalues: Frames (copy), u98 (ref), u77 (ref), u89 (ref), u99 (ref), u97 (ref)
                        local v100 = Frames:FindFirstChild((tostring(u98)));

                        if not (v100 and (v100 ~= nil and (v100.Parent and u77()))) then
                            for _, child in pairs(Frames:GetChildren()) do
                                child:Destroy();
                            end;

                            if u89 then
                                u89:Destroy("");
                            end;

                            return u99();
                        end;

                        u98 = u98 + 1;
                        v100.Size = UDim2.new(1, 0, 1, 0);

                        if u97 then
                            u97:Destroy();
                        end;

                        u97 = v100;
                    end, 30);
                end;

                task.spawn(function() -- Line: 897, Name: ScreenEvent
                    -- upvalues: u77 (ref), FrameMarker (ref), u93 (ref), u89 (ref), TweenService (ref), PlayerGui (copy), Char (ref), HumanoidRootPart (ref), u71 (ref), dtwait (ref), ImpactFrames (copy), script_vfx (ref), EFP (ref), PlayTween (ref)
                    if u77() then
                        return FrameMarker.new({
                            Framerate = 60
                        }):Chain({
                            [0.55] = function() -- Line: 906
                                -- upvalues: u77 (ref), u93 (ref), u89 (ref), TweenService (ref), PlayerGui (ref), Char (ref), HumanoidRootPart (ref), u71 (ref), dtwait (ref), ImpactFrames (ref)
                                if not u77() then
                                    return;
                                end;

                                (function() -- Line: 912, Name: Try1
                                    -- upvalues: u77 (ref), u93 (ref), u89 (ref), TweenService (ref), PlayerGui (ref), Char (ref), HumanoidRootPart (ref), u71 (ref), dtwait (ref), ImpactFrames (ref)
                                    if not u77() then
                                        return;
                                    end;

                                    local Frame = u93.Frame;
                                    Frame.Size = UDim2.new(1, 0, 1, 0);
                                    Frame.BackgroundTransparency = 1;
                                    u89 = Frame;
                                    task.delay(0.05, function() -- Line: 922
                                        -- upvalues: TweenService (ref), Frame (copy)
                                        TweenService:Create(Frame, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                            BackgroundTransparency = 0
                                        }):Play();
                                    end);
                                    task.delay(0.25, function() -- Line: 926
                                        -- upvalues: u77 (ref), PlayerGui (ref), Char (ref), TweenService (ref), HumanoidRootPart (ref), u71 (ref)
                                        if not u77() then
                                            return;
                                        end;

                                        task.spawn(function() -- Line: 931
                                            -- upvalues: u77 (ref), PlayerGui (ref), Char (ref), TweenService (ref)
                                            for i = 1, 10 do
                                                if not u77() then
                                                    return;
                                                end;

                                                local v101 = script.ScreenGui:Clone();
                                                v101.Parent = PlayerGui;
                                                v101.ViewportFrame.CurrentCamera = workspace.CurrentCamera;
                                                local v102 = Char:Clone();
                                                v102:SetAttribute("ClonedChar2", true);
                                                local _ = i;

                                                for _, descendant in pairs(v102:GetDescendants()) do
                                                    if descendant:IsA("Script") or descendant:IsA("LocalScript") then
                                                        descendant:Destroy("");
                                                    end;
                                                end;

                                                game.Debris:AddItem(v101, 0.65);
                                                v102.Parent = v101.ViewportFrame;
                                                TweenService:Create(v101.ViewportFrame, TweenInfo.new(0.5), {
                                                    ImageTransparency = 1,
                                                    BackgroundColor3 = Color3.new(0, 0, 0)
                                                }):Play();
                                                task.wait(0.185);
                                            end;
                                        end);
                                        local CFrame_new_ret = CFrame.new(
                                            1.45696163,
                                            -2.16182137,
                                            -68.6793823,
                                            -0.928675592,
                                            0.0608669072,
                                            0.365865052,
                                            -0.00339892088,
                                            0.985004127,
                                            -0.172497019,
                                            -0.370877981,
                                            -0.161437303,
                                            -0.914542377
                                        );
                                        local Part = Instance.new("Part");
                                        game.Debris:AddItem(Part, 4);
                                        Part.Anchored = true;
                                        Part.CanCollide = false;
                                        Part.CFrame = HumanoidRootPart.CFrame * CFrame_new_ret;
                                        Part.Parent = workspace.Thrown;
                                        Part.Transparency = 1;
                                        local workspace_CurrentCamera = workspace.CurrentCamera;
                                        local Accessory = Instance.new("Accessory");
                                        Accessory.Name = "CameraSmoothTransition";
                                        Accessory:SetAttribute("Monster", true);
                                        Accessory.Parent = Char;
                                        game.Debris:AddItem(Accessory, 7);
                                        u71._maid:give(Accessory);
                                        game:GetService("RunService"):BindToRenderStep("BeastBreathingCamera", Enum.RenderPriority.Camera.Value, function() -- Line: 999
                                            -- upvalues: u77 (ref), Part (copy), workspace_CurrentCamera (copy), HumanoidRootPart (ref), CFrame_new_ret (copy)
                                            if not u77() then
                                                return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                            end;

                                            if not (Part and Part.Parent) then
                                                return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                            end;

                                            shared.SetCore(false, 3);
                                            workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                                            workspace_CurrentCamera.CameraSubject = Part;
                                            workspace_CurrentCamera.CFrame = HumanoidRootPart.CFrame * CFrame_new_ret;
                                        end);
                                        task.delay(3, function() -- Line: 1015
                                            game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                        end);
                                    end);
                                    task.delay(2.5, function() -- Line: 1020
                                        -- upvalues: Frame (copy)
                                        if Frame and Frame.Parent then
                                            Frame.Parent:Destroy();
                                        end;
                                    end);
                                    dtwait(0.8);

                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    ImpactFrames("Impact");
                                end)();
                            end,

                            [0.615] = function() -- Line: 1043
                                -- upvalues: u77 (ref), TweenService (ref), Char (ref), u71 (ref), script_vfx (ref), EFP (ref), PlayTween (ref)
                                if not u77() then
                                    return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                end;

                                local u103 = {};

                                local function setTrailLifetime(p104, p105) -- Line: 1048
                                    -- upvalues: u103 (copy), TweenService (ref)
                                    for _, v in u103 do
                                        if v:IsA("Trail") then
                                            TweenService:Create(v, p105, {
                                                Lifetime = p104
                                            }):Play();
                                        end;
                                    end;
                                end;

                                for _, v in pairs({ Char["Left Arm"], Char["Right Arm"] }) do
                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    local u106 = u71._maid:give(script_vfx.TrailArm:Clone());
                                    local Weld = Instance.new("Weld");
                                    Weld.Part0 = u106;
                                    Weld.Part1 = v;
                                    Weld.Parent = u106;
                                    u106.Parent = EFP;

                                    for _, descendant in pairs(u106:GetDescendants()) do
                                        if descendant:IsA("Trail") then
                                            table.insert(u103, descendant);
                                        end;
                                    end;

                                    task.delay(4, function() -- Line: 1078
                                        -- upvalues: u106 (copy), u77 (ref), PlayTween (ref)
                                        for _, descendant in pairs(u106:GetDescendants()) do
                                            if descendant:IsA("Trail") then
                                                if not u77() then
                                                    return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                                end;

                                                PlayTween(descendant, {
                                                    Time = 0.5,
                                                    EasingStyle = "Sine",
                                                    Goal = {
                                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                                    }
                                                });
                                                game.Debris:AddItem(descendant, 0.5);
                                            end;
                                        end;
                                    end);
                                end;
                            end
                        });
                    end;
                end);
            end);
            task.delay(3, function() -- Line: 1103
                -- upvalues: u77 (copy), u70 (ref), Victim (copy), u67 (copy), u68 (ref), u69 (ref)
                if not u77() then
                    return;
                end;

                if not u70 then
                    return;
                end;

                if not (Victim and Victim:FindFirstChild("Torso")) then
                    return;
                end;

                local Part = Instance.new("Part");
                game.Debris:AddItem(Part, 10);
                Part.Size = Vector3.new(160, 160, 160);
                Part.Anchored = true;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CanCollide = false;
                Part.CFrame = Victim.Torso.CFrame;
                Part.Parent = workspace.Thrown;
                Part.Transparency = 1;
                Part.CastShadow = false;
                local OverlapParams_new_ret = OverlapParams.new();
                OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Live };
                local PartsInPart = workspace:GetPartsInPart(Part, OverlapParams_new_ret);
                u67.Bind.Destroying:Once(function() -- Line: 1139
                    -- upvalues: PartsInPart (copy)
                    workspace:SetAttribute("MapInvis", nil);

                    for _, v in pairs(PartsInPart) do
                        if v:IsA("BasePart") then
                            v.LocalTransparencyModifier = 0;
                        end;
                    end;
                end);

                u68 = function(p107) -- Line: 1149
                    -- upvalues: u70 (ref), PartsInPart (copy), u69 (ref)
                    if not u70 then
                        return;
                    end;

                    if p107 == 0 then
                        workspace:SetAttribute("MapInvis", nil);

                        for _, v in pairs(PartsInPart) do
                            if v:IsA("BasePart") then
                                v.LocalTransparencyModifier = 0;
                            end;
                        end;

                        return;
                    end;

                    if u69 then
                        return;
                    end;

                    for _, v in pairs(PartsInPart) do
                        if v:IsA("BasePart") then
                            v.LocalTransparencyModifier = p107;
                        end;
                    end;
                end;
            end);
            task.delay(6.01, function() -- Line: 1178
                -- upvalues: u77 (copy), u70 (ref), FrameMarker (ref), u89 (ref), script_vfx (ref), EFP (ref), HumanoidRootPart (copy), TweenService (ref), Victim (copy), PlayAttachment (ref), libraryNew (ref), u71 (copy), u68 (ref), QuickFX (ref), dtwait (ref), RaiseZIndex (ref), Able (ref), PlayTween (ref), Char (copy), QuickWeld (ref), LifeScale (ref)
                if not u77() then
                    return;
                end;

                task.spawn(function() -- Line: 1182, Name: FinalEvent
                    -- upvalues: u70 (ref), FrameMarker (ref), u77 (ref), u89 (ref), script_vfx (ref), EFP (ref), HumanoidRootPart (ref), TweenService (ref), Victim (ref), PlayAttachment (ref), libraryNew (ref), u71 (ref), u68 (ref), QuickFX (ref), dtwait (ref), RaiseZIndex (ref), Able (ref), PlayTween (ref), Char (ref), QuickWeld (ref), LifeScale (ref)
                    if u70 then
                        return FrameMarker.new({
                            Framerate = 60
                        }):Chain({ function() -- Line: 1194
                                -- upvalues: u77 (ref), u70 (ref), u89 (ref), script_vfx (ref), EFP (ref), HumanoidRootPart (ref), TweenService (ref), Victim (ref), PlayAttachment (ref), libraryNew (ref), u71 (ref), u68 (ref), QuickFX (ref), dtwait (ref), RaiseZIndex (ref), Able (ref), PlayTween (ref), Char (ref), QuickWeld (ref), LifeScale (ref)
                                if not u77() then
                                    return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                end;

                                if u70 then
                                    game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                end;

                                if u89 then
                                    u89:Destroy("");
                                end;

                                local u108 = nil;

                                local function EndingEvent() -- Line: 1207
                                    -- upvalues: u77 (ref), script_vfx (ref), u108 (ref), EFP (ref), HumanoidRootPart (ref), TweenService (ref), Victim (ref), PlayAttachment (ref), libraryNew (ref)
                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    local v109 = script_vfx.Hitstuff.HitFX:Clone();
                                    game.Debris:AddItem(v109, 10);
                                    u108 = v109;
                                    v109.Parent = EFP;
                                    local v110 = CFrame.new(0, 0, -50) * CFrame.Angles(-1.5707963267948966, 0, 0);
                                    v109:PivotTo(HumanoidRootPart.CFrame * v110);
                                    local v111 = TweenService;
                                    local v112 = v109:WaitForChild("Fx")["367F"];
                                    local LingerMesh = v112.LingerMesh;
                                    LingerMesh.Transparency = 0.8;
                                    v111:Create(LingerMesh, TweenInfo.new(2), {
                                        Transparency = 1,
                                        CFrame = LingerMesh.CFrame * CFrame.Angles(0, 2.9670597283903604, 0)
                                    }):Play();
                                    local Swirl = v112.Swirl;
                                    Swirl.Transparency = 0.75;
                                    v111:Create(Swirl, TweenInfo.new(1.5), {
                                        Transparency = 1,
                                        CFrame = LingerMesh.CFrame * CFrame.Angles(0, -1.5707963267948966, 0)
                                    }):Play();
                                    local Whirl = v112.Whirl;
                                    Whirl.Transparency = 0.6;
                                    v111:Create(Whirl, TweenInfo.new(1), {
                                        Transparency = 1,
                                        CFrame = LingerMesh.CFrame * CFrame.Angles(0, -0.8726646259971648, 0)
                                    }):Play();
                                    local FlashMesh = v112.FlashMesh;
                                    FlashMesh.Decal.Transparency = 0;
                                    v111:Create(FlashMesh.Decal, TweenInfo.new(0.7), {
                                        Transparency = 1
                                    }):Play();
                                    local LargeMesh = v112.LargeMesh;
                                    LargeMesh.Decal.Transparency = 0.7;
                                    v111:Create(LargeMesh.Decal, TweenInfo.new(0.7), {
                                        Transparency = 1
                                    }):Play();
                                    local Kanji = v112.Kanji;
                                    Kanji.WorldCFrame = Victim.Torso.CFrame;
                                    PlayAttachment(Kanji);
                                    libraryNew.MeshEmit.Emit(Kanji);
                                end;

                                if not u77() then
                                    return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                end;

                                EndingEvent();

                                if not u77() then
                                    return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                end;

                                local u113 = u71._maid:give(script_vfx.Domain:Clone());
                                u113:ScaleTo(1.4);
                                u113:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, 6.5, -40) * CFrame.Angles(0, 3.141592653589793, 0));
                                u113.Parent = workspace.Thrown;
                                u113.Speed.Value = 1;
                                task.delay(0, function() -- Line: 1282
                                    -- upvalues: u77 (ref), u68 (ref)
                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    u68(1);
                                    workspace:SetAttribute("MapInvis", true);
                                end);
                                game.Debris:AddItem(u113, 3);
                                TweenService:Create(u113.Speed, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                                    Value = 5
                                }):Play();
                                task.delay(0.1, function() -- Line: 1295
                                    -- upvalues: u77 (ref), QuickFX (ref), script_vfx (ref), HumanoidRootPart (ref), u71 (ref), PlayAttachment (ref), libraryNew (ref), TweenService (ref), u113 (copy), dtwait (ref)
                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    local u114 = QuickFX({
                                        FX = script_vfx.BlackDots,
                                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966),
                                        Maid = u71._maid
                                    });
                                    u114:ScaleTo(5);
                                    PlayAttachment(u114);
                                    libraryNew.MeshEmit.Emit(u114);

                                    for _, descendant in pairs(u114:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            TweenService:Create(descendant, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                                                TimeScale = 0.1
                                            }):Play();
                                        end;
                                    end;

                                    task.spawn(function() -- Line: 1311
                                        -- upvalues: u114 (copy), u113 (ref)
                                        local v115 = tick();

                                        while tick() - v115 < 2.5 do
                                            task.wait(0.01);
                                            u114:PivotTo(u114:GetPivot() * CFrame.Angles(math.rad(1 * u113.Speed.Value), 0, 0));
                                        end;
                                    end);
                                    dtwait(1.7);

                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    for _, descendant in pairs(u114:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            TweenService:Create(descendant, TweenInfo.new(0.2, Enum.EasingStyle.Sine), {
                                                TimeScale = 1
                                            }):Play();
                                        end;
                                    end;
                                end);
                                task.delay(0.3, function() -- Line: 1331
                                    -- upvalues: u77 (ref), QuickFX (ref), script_vfx (ref), u71 (ref), HumanoidRootPart (ref), RaiseZIndex (ref), Able (ref), PlayAttachment (ref), libraryNew (ref), dtwait (ref), TweenService (ref)
                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    local v116 = QuickFX({
                                        FX = script_vfx.TestSpeed,
                                        Maid = u71._maid,
                                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -40) * CFrame.Angles(0, -1.5707963267948966, 0)
                                    });
                                    RaiseZIndex({
                                        Count = -5,
                                        FX = v116
                                    });
                                    Able({
                                        On = true,
                                        FX = v116
                                    });
                                    PlayAttachment(v116);
                                    libraryNew.MeshEmit.Emit(v116);
                                    dtwait(0.2);

                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    for _, descendant in pairs(v116:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                                TimeScale = 0.3
                                            }):Play();
                                        end;
                                    end;

                                    dtwait(1);

                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    Able({
                                        On = false,
                                        FX = v116
                                    });
                                end);
                                task.delay(1, function() -- Line: 1358
                                    -- upvalues: u77 (ref), u71 (ref), u113 (copy), TweenService (ref), HumanoidRootPart (ref), dtwait (ref), QuickFX (ref), script_vfx (ref), RaiseZIndex (ref), PlayAttachment (ref), libraryNew (ref)
                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    local u117 = u71._maid:give(Instance.new("NumberValue"));
                                    u117.Value = u113:GetScale();
                                    TweenService:Create(u117, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                        Value = 0.3
                                    }):Play();
                                    local Scale = u113:GetScale();
                                    u71._maid:giveTask(u117.Changed:Connect(function() -- Line: 1366
                                        -- upvalues: u113 (ref), u117 (copy), HumanoidRootPart (ref), Scale (copy)
                                        u113:ScaleTo(u117.Value);
                                        u113:PivotTo(HumanoidRootPart.CFrame * CFrame.new(0, 6.5 * (u117.Value / Scale), -40 * (Scale / u117.Value)) * CFrame.Angles(0, 3.141592653589793, 0));
                                    end));
                                    dtwait(0.3);

                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    local v118 = QuickFX({
                                        FX = script_vfx.Test,
                                        Maid = u71._maid,
                                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -40)
                                    });
                                    RaiseZIndex({
                                        Count = 15,
                                        FX = v118
                                    });
                                    PlayAttachment(v118);
                                    libraryNew.MeshEmit.Emit(v118);
                                end);
                                local u119 = nil;
                                task.delay(0.3, function() -- Line: 1392
                                    -- upvalues: u77 (ref), QuickFX (ref), script_vfx (ref), u71 (ref), HumanoidRootPart (ref), u119 (ref), TweenService (ref), PlayTween (ref)
                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    local u120 = QuickFX({
                                        FX = script_vfx.Land2,
                                        Maid = u71._maid,
                                        Anchor = HumanoidRootPart.CFrame * CFrame.new(3, -HumanoidRootPart.Size.Y * 1.5, -65) * CFrame.Angles(0, 3.141592653589793, 0)
                                    });
                                    u119 = u120;
                                    task.delay(0.1, function() -- Line: 1401
                                        -- upvalues: u77 (ref), u120 (copy), TweenService (ref), PlayTween (ref)
                                        if not u77() then
                                            return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                        end;

                                        for _, descendant in pairs(u120:GetDescendants()) do
                                            if descendant:IsA("Beam") then
                                                TweenService:Create(descendant, TweenInfo.new(9, Enum.EasingStyle.Sine), {
                                                    TextureSpeed = 0
                                                }):Play();
                                                PlayTween(descendant, {
                                                    Time = 6,
                                                    EasingStyle = "Sine",
                                                    Goal = {
                                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                                    }
                                                });
                                                task.delay(5.65, function() -- Line: 1411
                                                    -- upvalues: descendant (copy)
                                                    descendant.Enabled = false;
                                                end);
                                                game.Debris:AddItem(descendant, 6);
                                            end;
                                        end;
                                    end);
                                end);

                                if not u77() then
                                    return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                end;

                                local v121 = {};

                                for _, v in pairs({ Char["Right Arm"], Char["Left Arm"] }) do
                                    if not u77() then
                                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                    end;

                                    local u122 = QuickWeld({
                                        FX = script_vfx.LegThing2,
                                        Maid = u71._maid,
                                        P = v
                                    });
                                    Able({
                                        On = true,
                                        FX = u122
                                    });
                                    PlayAttachment(u122);
                                    libraryNew.MeshEmit.Emit(u122);
                                    LifeScale({
                                        Scale = 2,
                                        FX = u122
                                    });
                                    RaiseZIndex({
                                        Count = 6,
                                        FX = u122
                                    });
                                    table.insert(v121, u122);
                                    task.delay(2, function() -- Line: 1448
                                        -- upvalues: u77 (ref), Able (ref), u122 (copy)
                                        if not u77() then
                                            return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                        end;

                                        Able({
                                            On = false,
                                            FX = u122
                                        });
                                    end);
                                end;

                                if not u77() then
                                    return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                end;

                                local v123 = u71._maid:give(Instance.new("Highlight"));
                                v123.FillTransparency = -16;
                                v123.OutlineTransparency = 1;
                                v123.FillColor = Color3.new(0.721569, 0.0784314, 0.0784314);
                                v123.Parent = Victim;
                                TweenService:Create(v123, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    FillTransparency = 1
                                }):Play();
                                local v124 = u71._maid:give(Instance.new("Highlight"));
                                v124.FillTransparency = -16;
                                v124.OutlineTransparency = 1;
                                v124.FillColor = Color3.new(0.721569, 0.0784314, 0.0784314);
                                v124.Parent = Char;
                                TweenService:Create(v124, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    FillTransparency = 1
                                }):Play();
                                local v125 = QuickFX({
                                    FX = script_vfx.Hit3,
                                    Maid = u71._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(0, -1.5707963267948966, 0)
                                });
                                LifeScale({
                                    Scale = 2,
                                    FX = v125
                                });
                                PlayAttachment(v125);
                                libraryNew.MeshEmit.Emit(v125);
                                dtwait(2.2);

                                if not u77() then
                                    return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                                end;

                                u68(0);
                                workspace:SetAttribute("MapInvis", nil);

                                if u108 then
                                    for _, descendant in pairs(u108:GetDescendants()) do
                                        if descendant:IsA("Beam") or (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end;

                                if u119 then
                                    for _, descendant in pairs(u119:GetDescendants()) do
                                        if descendant:IsA("Beam") or (descendant:IsA("ParticleEmitter") or descendant:IsA("Trail")) then
                                            descendant.Enabled = false;
                                        end;
                                    end;
                                end;
                            end });
                    end;
                end);
            end);
            task.delay(8.1, function() -- Line: 1512
                -- upvalues: u77 (copy), script_vfx (ref), Victim (copy), MeshEmit (ref), dtwait (ref), QuickFX (ref), u71 (copy), LifeScale (ref), PlayAttachment (ref), libraryNew (ref), FrameMarker (ref), Able (ref), TweenService (ref)
                (function() -- Line: 1514, Name: TheHitEvent
                    -- upvalues: u77 (ref), script_vfx (ref), Victim (ref), MeshEmit (ref), dtwait (ref), QuickFX (ref), u71 (ref), LifeScale (ref), PlayAttachment (ref), libraryNew (ref), FrameMarker (ref), Able (ref), TweenService (ref)
                    if not u77() then
                        return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                    end;

                    task.spawn(function() -- Line: 1520, Name: New
                        -- upvalues: u77 (ref), script_vfx (ref), Victim (ref), MeshEmit (ref), dtwait (ref), QuickFX (ref), u71 (ref), LifeScale (ref), PlayAttachment (ref), libraryNew (ref)
                        if not u77() then
                            return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                        end;

                        local Torso = Victim.Torso;
                        local v126 = script_vfx.Extra1.Meshes.ImpactMesh:Clone();
                        MeshEmit.new(v126):EmitRate(11, 2, Torso.CFrame * CFrame.new(v126:GetAttribute("Offset")));
                        dtwait(0.1);

                        if not u77() then
                            return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                        end;

                        local v127 = QuickFX({
                            FX = script_vfx.ExplosionFxNoKanji,
                            Maid = u71._maid,
                            Anchor = CFrame.new(Victim.Torso.Position)
                        });
                        v127:ScaleTo(0.5);
                        LifeScale({
                            Scale = 0.5,
                            FX = v127
                        });
                        PlayAttachment(v127);
                        libraryNew.MeshEmit.Emit(v127);
                        local v128 = QuickFX({
                            FX = script_vfx.Small,
                            Maid = u71._maid,
                            Anchor = Victim.Torso.CFrame
                        });
                        LifeScale({
                            Scale = 2,
                            FX = v128
                        });
                        PlayAttachment(v128);
                        libraryNew.MeshEmit.Emit(v128);
                    end);

                    return FrameMarker.new({
                        Framerate = 60
                    }):Chain({ function() -- Line: 1574
                            -- upvalues: u77 (ref), QuickFX (ref), script_vfx (ref), u71 (ref), Victim (ref), Able (ref), LifeScale (ref), PlayAttachment (ref), libraryNew (ref), dtwait (ref), TweenService (ref)
                            if not u77() then
                                return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                            end;

                            local v129 = QuickFX({
                                FX = script_vfx.TinyHit,
                                Maid = u71._maid,
                                Anchor = Victim.Torso.CFrame
                            });
                            Able({
                                On = false,
                                FX = v129
                            });
                            v129:ScaleTo(2);
                            LifeScale({
                                Scale = 5,
                                FX = v129
                            });
                            PlayAttachment(v129);
                            libraryNew.MeshEmit.Emit(v129);
                            local v130 = QuickFX({
                                FX = script_vfx.Marking,
                                Maid = u71._maid,
                                Anchor = Victim.Torso.CFrame
                            });
                            v130:ScaleTo(2);
                            Able({
                                On = false,
                                FX = v130
                            });
                            PlayAttachment(v130);
                            libraryNew.MeshEmit.Emit(v130);
                            local v131 = QuickFX({
                                FX = script_vfx.Small,
                                Maid = u71._maid,
                                Anchor = Victim.Torso.CFrame
                            });
                            Able({
                                On = false,
                                FX = v131
                            });
                            v131:ScaleTo(1);
                            LifeScale({
                                Scale = 0.7,
                                FX = v131
                            });
                            PlayAttachment(v131);
                            libraryNew.MeshEmit.Emit(v131);

                            if not u77() then
                                return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                            end;

                            dtwait(0.2);

                            if not u77() then
                                return game:GetService("RunService"):UnbindFromRenderStep("BeastBreathingCamera");
                            end;

                            local v132 = QuickFX({
                                FX = script_vfx.Bubble2,
                                Maid = u71._maid,
                                Anchor = Victim.Torso.CFrame
                            });
                            v132:ScaleTo(2);
                            PlayAttachment(v132);
                            libraryNew.MeshEmit.Emit(v132);
                            local v133 = u71._maid:give(Instance.new("Highlight"));
                            v133.FillTransparency = -1;
                            v133.DepthMode = Enum.HighlightDepthMode.Occluded;
                            v133.OutlineTransparency = 1;
                            v133.FillColor = Color3.new(0.721569, 0.0784314, 0.0784314);
                            v133.Parent = Victim;
                            TweenService:Create(v133, TweenInfo.new(2, Enum.EasingStyle.Sine), {
                                FillTransparency = 1
                            }):Play();
                        end });
                end)();
            end);
            wait(15);

            if not u72 then
                u72 = true;
                u71._maid:doCleaning();
            end;

            return;
        end;
    end;
end;

return v1;