-- ModuleScript: OutsideV2
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OutsideV2

-- Decompiled with Potassium's decompiler.

local v1 = {};

local function _() -- Line: 2
end;

local function _() -- Line: 3
end;

local library = require(game.ReplicatedStorage.library);
local PlayAttachment = library.PlayAttachment;
local Maid = library.Maid;
local PlayTween = library.PlayTween;
local _ = library.CamShake;
local _ = library.PlayFlipBook;
local dtwait = library.dtwait;
local EFP = library.EFP;
local _ = library.PlayMesh;
local _ = library.Impact;
local _ = library.GlassLight;
local RaiseZIndex = library.RaiseZIndex;
local Able = library.Able;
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
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);
local BezierChargeEffect = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.libraryNew.BezierChargeEffect);

local function _(u3) -- Line: 41
    task.delay(15, function() -- Line: 42
        -- upvalues: u3 (copy)
        if u3 and u3.Parent then
            u3:Destroy();
        end;
    end);
end;

function v1.FirstEvent(p4) -- Line: 49
    -- upvalues: u2 (copy), Maid (copy), dtwait (copy), script_vfx (copy), EFP (copy), VFXCoreEmitter (copy), TweenService (copy), PlayAttachment (copy), Random_new_ret (copy), BezierChargeEffect (copy), QuickFX (copy)
    local Char = p4.Char;
    local HumanoidRootPart = Char:WaitForChild("HumanoidRootPart", 5);
    local Humanoid = Char:WaitForChild("Humanoid");

    if not HumanoidRootPart then
        return;
    end;

    local u5 = setmetatable({}, u2);
    u5._maid = Maid.new();
    local u6 = false;

    local function Clean() -- Line: 63
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end;

    task.delay(35, function() -- Line: 70
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end);
    local u7 = require(Char.CharacterHandler:FindFirstChild("AnimationPlayer") or Char.CharacterHandler:WaitForChild("AnimationPlayer"));

    local function v9(p8) -- Line: 79
        -- upvalues: u7 (copy), Char (copy)
        return u7.playAnimation(game.FindFirstChild(Char, "Humanoid"), p8);
    end;

    local u10 = tick();
    local u11 = v9(91416745478196);
    u11:Play();
    shared.sfx({
        SoundId = "rbxassetid://74318442608519",
        Volume = 4,
        RollOffMaxDistance = 160,
        Parent = Char.PrimaryPart,
        RollOffMode = Enum.RollOffMode.LinearSquare
    }):Play();
    local u12 = Char.PrimaryPart.CFrame * CFrame.new(0, 100, 0);
    local shared_sfx_ret = shared.sfx({
        SoundId = "rbxassetid://83004299542811",
        Volume = 3,
        RollOffMaxDistance = 240,
        CFrame = Char.PrimaryPart.CFrame * CFrame.new(0, 7, 0),
        RollOffMode = Enum.RollOffMode.LinearSquare
    });
    shared_sfx_ret:Play();
    game:GetService("TweenService"):Create(shared_sfx_ret.Parent, TweenInfo.new(3.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        CFrame = shared_sfx_ret.Parent.CFrame * CFrame.new(0, 10, 0)
    }):Play();
    task.delay(4, function() -- Line: 114
        -- upvalues: shared_sfx_ret (copy)
        game:GetService("TweenService"):Create(shared_sfx_ret.Parent, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            CFrame = shared_sfx_ret.Parent.CFrame * CFrame.new(0, 10, 0)
        }):Play();
    end);
    game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(3.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Volume = 6
    }):Play();
    task.spawn(function() -- Line: 125
        -- upvalues: Char (copy)
        local Sound = Instance.new("Sound");
        Sound.SoundId = "rbxassetid://105255202525634";
        Sound.Volume = 0;
        Sound:SetAttribute("ExemptAtt", true);
        Sound.RollOffMaxDistance = 950;
        Sound.RollOffMode = Enum.RollOffMode.LinearSquare;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = workspace.Terrain;
        Attachment:SetAttribute("ExemptAtt", true);
        Attachment.WorldCFrame = Char.PrimaryPart.CFrame * CFrame.new(0, 150, 0);
        Sound.Parent = Attachment;
        task.delay(30, function() -- Line: 140
            -- upvalues: Attachment (copy)
            if Attachment and Attachment.Parent then
                Attachment:Destroy();
            end;
        end);
        Sound:Play();
        game:GetService("TweenService"):Create(Sound, TweenInfo.new(8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Volume = 4.5
        }):Play();
    end);
    task.delay(1, function() -- Line: 155
        -- upvalues: u11 (copy)
        u11.TimePosition = 1;
    end);
    local u13 = { "rbxassetid://107114358965793", "rbxassetid://99080785512879", "rbxassetid://80897999245441" };

    local function u14() -- Line: 161
        -- upvalues: Humanoid (copy), u13 (copy)
        for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
            if table.find(u13, v.Animation.AnimationId) then
                v:Stop();
            end;
        end;
    end;

    u14();
    u5._maid:give(Humanoid.AnimationPlayed:Connect(function(p15) -- Line: 174
        -- upvalues: u13 (copy), u14 (copy)
        if table.find(u13, p15.Animation.AnimationId) then
            u14();
        end;
    end));
    local u16 = { "rbxassetid://107114358965793", "rbxassetid://990807855128793" };
    task.spawn(function() -- Line: 187
        -- upvalues: Char (copy), Humanoid (copy), u16 (copy), dtwait (ref)
        local v17 = tick();

        while tick() - v17 < 20 and (Char.Parent and (Humanoid and Humanoid.Parent)) do
            for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
                if table.find(u16, v.Animation.AnimationId) then
                    v:Stop();
                end;
            end;

            dtwait(0.1);
        end;
    end);
    task.spawn(function() -- Line: 200, Name: FirstEvent
        -- upvalues: script_vfx (ref), EFP (ref), VFXCoreEmitter (ref), HumanoidRootPart (copy), TweenService (ref), PlayAttachment (ref), u5 (copy), Char (copy), Random_new_ret (ref), dtwait (ref), BezierChargeEffect (ref), QuickFX (ref), u10 (copy), u12 (copy)
        task.spawn(function() -- Line: 202
            -- upvalues: script_vfx (ref), EFP (ref), VFXCoreEmitter (ref), HumanoidRootPart (ref), TweenService (ref), PlayAttachment (ref)
            local u18 = script_vfx["LilUpdate MeshEmitter"]:Clone();
            u18.Parent = EFP;
            game.Debris:AddItem(u18, 16);
            local v19 = VFXCoreEmitter.new(u18);
            v19:SetAnchor(HumanoidRootPart.CFrame * u18:GetAttribute("Offset"):Inverse());
            v19:Play();
            v19:AssignExternal("Mesh", u18.vfx.storm1.Mesh);
            local Transparency = u18.vfx.storm1.StormDecal.Transparency;
            u18.vfx.storm1.StormDecal.Transparency = 1;
            task.delay(0.5, function() -- Line: 215
                -- upvalues: TweenService (ref), u18 (copy), Transparency (copy)
                TweenService:Create(u18.vfx.storm1.StormDecal, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Transparency = Transparency
                }):Play();
            end);
            task.wait(0.2);
            PlayAttachment(u18.GoUp);
            PlayAttachment(u18.Wind);
        end);
        local nested = script_vfx.nested;
        local v20 = nested["dast1 MeshEmitter"]:Clone();
        v20.Parent = EFP;
        game.Debris:AddItem(v20, 16);
        local CFrame2 = HumanoidRootPart.CFrame;
        local RaycastParams_new_ret = RaycastParams.new();
        RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
        RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
        local CFrame3 = HumanoidRootPart.CFrame;
        local v21 = game.Workspace:Raycast(CFrame2.Position, Vector3.new(0, -10000, 0), RaycastParams_new_ret);

        if v21 then
            CFrame3 = CFrame.new(CFrame2.Position.X, v21.Position.Y, CFrame2.Position.Z);
        end;

        local v22 = VFXCoreEmitter.new(v20);
        v22:SetAnchor(HumanoidRootPart.CFrame);
        v22:Play();
        local CFrame4 = HumanoidRootPart.CFrame;
        local CFrameValue = Instance.new("CFrameValue");
        CFrameValue.Parent = game.Players.LocalPlayer.Character;
        game.Debris:AddItem(CFrameValue, 30);
        v22:AssignExternal("endermen20008", CFrameValue, { "CFrame" });
        local u23 = tick();
        task.spawn(function() -- Line: 257
            -- upvalues: u23 (copy), HumanoidRootPart (ref), CFrameValue (copy)
            while tick() - u23 < 10 do
                if not (HumanoidRootPart and (HumanoidRootPart.Parent and (CFrameValue and CFrameValue.Parent))) then
                    return;
                end;

                local _, v24, _ = HumanoidRootPart.CFrame:ToOrientation();
                HumanoidRootPart.CFrame = HumanoidRootPart.CFrame:Lerp(CFrame.new(HumanoidRootPart.Position.X, CFrameValue.Value.Position.Y - 3, HumanoidRootPart.Position.Z) * CFrame.Angles(0, v24, 0), 0.1);
                game:GetService("RunService").RenderStepped:Wait();
            end;
        end);
        local v25 = u5._maid:give(Instance.new("Highlight"));
        v25.Parent = Char;
        v22:AssignExternal("Highlight", v25);

        local function Trails() -- Line: 290
            -- upvalues: nested (copy), EFP (ref), u5 (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
            task.spawn(function() -- Line: 291
                -- upvalues: nested (ref), EFP (ref), u5 (ref), Random_new_ret (ref), TweenService (ref), dtwait (ref)
                local u26 = {};
                local CFrame_new_ret = CFrame.new(0, -20, 0);
                task.spawn(function() -- Line: 297
                    -- upvalues: nested (ref), EFP (ref), u5 (ref), Random_new_ret (ref), CFrame_new_ret (copy), TweenService (ref), u26 (copy)
                    for i = 1, 20 do
                        local _ = i;

                        for i2 = 1, 1 do
                            local u27 = nested.Part3:Clone();
                            u27.Shape = Enum.PartType.Ball;
                            u27.Material = Enum.Material.Neon;
                            u27.Parent = EFP;
                            u27.Color = Color3.fromRGB(255, 255, 255);
                            task.delay(10, function() -- Line: 306
                                -- upvalues: u27 (copy)
                                if u27 and u27.Parent then
                                    u27:Destroy();
                                end;
                            end);
                            u5._maid:give(u27);
                            local v28 = Random_new_ret:NextNumber(0.2, 0.4) * 4;
                            u27.Size = Vector3.new(v28, v28, v28);
                            u27.CFrame = CFrame_new_ret * CFrame.new(Random_new_ret:NextNumber(-20, 20), Random_new_ret:NextNumber(-20, 0), Random_new_ret:NextNumber(-20, 20));
                            local u29 = Random_new_ret:NextNumber(2, 3);
                            local v30 = u5._maid:give(Instance.new("NumberValue"));
                            v30.Value = Random_new_ret:NextNumber(10, 45);
                            TweenService:Create(u27, TweenInfo.new(u29, Enum.EasingStyle.Sine), {
                                Size = u27.Size * 1.5
                            }):Play();
                            task.delay(u29, function() -- Line: 325
                                -- upvalues: TweenService (ref), u27 (copy), u29 (copy)
                                TweenService:Create(u27, TweenInfo.new(u29, Enum.EasingStyle.Sine), {
                                    Size = Vector3.new(0, 0, 0)
                                }):Play();
                            end);
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(0, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(0, 360);
                            u26[u27] = {
                                Range = v30,
                                Orientation = CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))),
                                Speed = Random_new_ret:NextNumber(0.1, 1) * 0.1,
                                Rise = Random_new_ret:NextNumber(0.05, 0.3) * 11
                            };
                            local _ = i2;
                        end;

                        task.wait(0.2);
                    end;
                end);
                local v31 = tick();
                local v32 = 0;

                while tick() - v31 < 17.4 do
                    v32 = v32 + 1;

                    for i, v in pairs(u26) do
                        if i and i.Parent then
                            i.CFrame = i.CFrame * CFrame.new(0, v.Rise, 0);
                        else
                            u26[i] = nil;
                        end;
                    end;

                    dtwait(0.01);
                end;
            end);
        end;

        local function Bezier() -- Line: 357
            -- upvalues: BezierChargeEffect (ref), HumanoidRootPart (ref), Random_new_ret (ref), nested (copy)
            task.spawn(function() -- Line: 358
                -- upvalues: BezierChargeEffect (ref), HumanoidRootPart (ref), Random_new_ret (ref), nested (ref)
                task.wait(1.5);
                local v33 = tick();

                while tick() - v33 < 6 do
                    if tick() - v33 < 1.3 then
                        BezierChargeEffect.Create(HumanoidRootPart.CFrame, {
                            Count = 1,
                            Lifetime = Random_new_ret:NextNumber(2, 3),
                            ParticleTemplate = nested.Part3
                        });
                    else
                        BezierChargeEffect.Create(HumanoidRootPart.CFrame * CFrame.new(0, 50, 0), {
                            Count = 1,
                            SpawnRadius = 100,
                            Lifetime = Random_new_ret:NextNumber(2, 3),
                            ParticleTemplate = nested.Part3,
                            SwirlStrength = Random_new_ret:NextNumber(3, 10),
                            ControlPointHeight = Random_new_ret:NextNumber(-50, 50)
                        });
                    end;

                    task.wait(0.2);
                end;
            end);
        end;

        v22:AddFrameEvent(function() -- Line: 386
            -- upvalues: BezierChargeEffect (ref), HumanoidRootPart (ref), Random_new_ret (ref), nested (copy)
            task.spawn(function() -- Line: 358
                -- upvalues: BezierChargeEffect (ref), HumanoidRootPart (ref), Random_new_ret (ref), nested (ref)
                task.wait(1.5);
                local v34 = tick();

                while tick() - v34 < 6 do
                    if tick() - v34 < 1.3 then
                        BezierChargeEffect.Create(HumanoidRootPart.CFrame, {
                            Count = 1,
                            Lifetime = Random_new_ret:NextNumber(2, 3),
                            ParticleTemplate = nested.Part3
                        });
                    else
                        BezierChargeEffect.Create(HumanoidRootPart.CFrame * CFrame.new(0, 50, 0), {
                            Count = 1,
                            SpawnRadius = 100,
                            Lifetime = Random_new_ret:NextNumber(2, 3),
                            ParticleTemplate = nested.Part3,
                            SwirlStrength = Random_new_ret:NextNumber(3, 10),
                            ControlPointHeight = Random_new_ret:NextNumber(-50, 50)
                        });
                    end;

                    task.wait(0.2);
                end;
            end);
        end, 47);
        v22:AddFrameEvent(function() -- Line: 400
            -- upvalues: QuickFX (ref), nested (copy), u5 (ref), CFrame2 (copy)
            local v35 = QuickFX({
                FX = nested.smallishbeam1,
                Maid = u5._maid,
                Anchor = CFrame2
            });
            shared.vfx.emit(v35);
        end, 214);
        v22:AddFrameEvent(function() -- Line: 408
            -- upvalues: u5 (ref), nested (copy), Char (ref)
            u5._maid:give(nested.Part2floater:Clone()).Parent = Char.Torso;
        end, 300);
        v22:AddFrameEvent(function() -- Line: 419
        end, 377);
        task.wait(0.5);
        local v36 = QuickFX({
            FX = nested.Downsmoke1,
            Maid = u5._maid,
            Anchor = HumanoidRootPart.CFrame * nested.Downsmoke1:GetAttribute("Offset"):Inverse()
        });
        shared.vfx.emit(v36);
        task.wait(1.8);
        local v37 = QuickFX({
            FX = nested.Downsmoke2,
            Maid = u5._maid,
            Anchor = HumanoidRootPart.CFrame * nested.Downsmoke2:GetAttribute("Offset"):Inverse()
        });
        shared.vfx.emit(v37);
        local u38 = HumanoidRootPart.CFrame * CFrame.new(-30, 0, -17.5);
        task.wait(17.25);
        require(script.Parent.Mrcoolthing).pillarthingyemit(CFrame3, u10);
        task.delay(1.365, function() -- Line: 493
            -- upvalues: u12 (ref)
            local shared_sfx_ret2 = shared.sfx({
                SoundId = "rbxassetid://80152988297518",
                Volume = 3,
                RollOffMaxDistance = 500,
                CFrame = u12,
                RollOffMode = Enum.RollOffMode.LinearSquare
            });
            shared_sfx_ret2:Play();
            game:GetService("TweenService"):Create(shared_sfx_ret2.Parent, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                CFrame = u12 * CFrame.new(0, -100, 0)
            }):Play();
            game:GetService("TweenService"):Create(shared_sfx_ret2, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                Volume = 7
            }):Play();
        end);
        task.wait(2.2);
        task.wait(2);
        Char:PivotTo(CFrame4);
        HumanoidRootPart.Anchored = false;
        v22:AddFrameEvent(function() -- Line: 532
            -- upvalues: QuickFX (ref), nested (copy), u5 (ref), u38 (copy)
            local v39 = QuickFX({
                FX = nested.ok,
                Maid = u5._maid,
                Anchor = u38 * nested.ok:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v39);
        end, 38);
        v22:AddFrameEvent(function() -- Line: 537
            -- upvalues: QuickFX (ref), nested (copy), u5 (ref), u38 (copy)
            local v40 = QuickFX({
                FX = nested.ex,
                Maid = u5._maid,
                Anchor = u38 * nested.ex:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v40);
        end, 50);
        v22:AddFrameEvent(function() -- Line: 543
            -- upvalues: u5 (ref), nested (copy), u38 (copy), EFP (ref)
            local v41 = u5._maid:give(nested.Light2:Clone());

            for _, child in pairs(v41:GetChildren()) do
                if child:IsA("BasePart") or child:IsA("Model") then
                    child:PivotTo(u38 * child:GetAttribute("Offset"):Inverse());
                end;
            end;

            v41.Parent = EFP;
            shared.vfx.emit(v41);
        end, 119);
        v22:AddFrameEvent(function() -- Line: 556
            -- upvalues: u5 (ref), nested (copy), u38 (copy), EFP (ref)
            local v42 = u5._maid:give(nested.Light3:Clone());

            for _, child in pairs(v42:GetChildren()) do
                if child:IsA("BasePart") or child:IsA("Model") then
                    child:PivotTo(u38 * child:GetAttribute("Offset"):Inverse());
                end;
            end;

            v42.Parent = EFP;
            shared.vfx.emit(v42);
        end, 136);
        v22:AddFrameEvent(function() -- Line: 567
            -- upvalues: u5 (ref), nested (copy), u38 (copy), EFP (ref)
            local v43 = u5._maid:give(nested.BallGrow:Clone());

            for _, child in pairs(v43:GetChildren()) do
                if child:IsA("BasePart") or child:IsA("Model") then
                    child:PivotTo(u38 * child:GetAttribute("Offset"):Inverse());
                end;
            end;

            v43.Parent = EFP;
            shared.vfx.emit(v43);
        end, 139);
        v22:AddFrameEvent(function() -- Line: 579
            -- upvalues: u5 (ref), nested (copy), u38 (copy), EFP (ref)
            local v44 = u5._maid:give(nested.Burst:Clone());

            for _, child in pairs(v44:GetChildren()) do
                if child:IsA("BasePart") or child:IsA("Model") then
                    child:PivotTo(u38 * child:GetAttribute("Offset"):Inverse());
                end;
            end;

            v44.Parent = EFP;
            shared.vfx.emit(v44);
        end, 154);
        v22:AddFrameEvent(function() -- Line: 591
            -- upvalues: u5 (ref), nested (copy), u38 (copy), EFP (ref)
            local v45 = u5._maid:give(nested.VFX2:Clone());

            for _, child in pairs(v45:GetChildren()) do
                if child:IsA("BasePart") or child:IsA("Model") then
                    child:PivotTo(u38 * child:GetAttribute("Offset"):Inverse());
                elseif child:IsA("Folder") then
                    for _, child2 in pairs(child:GetChildren()) do
                        if child2:IsA("BasePart") or child2:IsA("Model") then
                            child2:PivotTo(u38 * child2:GetAttribute("Offset"):Inverse());
                        end;
                    end;
                end;
            end;

            for _, descendant in pairs(v45:GetDescendants()) do
                local Attribute = descendant:GetAttribute("EffectDuration");

                if Attribute and Attribute.Min < 0.1 then
                    descendant:SetAttribute("Rate", 0);
                end;
            end;

            v45.Parent = EFP;
            shared.vfx.emit(v45);
        end, 180);
    end);
    wait(30);

    if not u6 then
        u6 = true;
        u5._maid:doCleaning();
    end;
end;

function v1.StormEvent(p46) -- Line: 631
    -- upvalues: u2 (copy), Maid (copy), EFP (copy), PlayTween (copy), RaiseZIndex (copy), QuickFX (copy), dtwait (copy), Able (copy)
    local Char = p46.Char;
    local HumanoidRootPart = Char:WaitForChild("HumanoidRootPart", 5);
    Char:WaitForChild("Humanoid");
    local u47 = setmetatable({}, u2);
    u47._maid = Maid.new();
    local u48 = false;

    local function _() -- Line: 642
        -- upvalues: u48 (ref), u47 (copy)
        if not u48 then
            u48 = true;
            u47._maid:doCleaning();
        end;
    end;

    task.delay(35, function() -- Line: 649
        -- upvalues: u48 (ref), u47 (copy)
        if not u48 then
            u48 = true;
            u47._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 655, Name: StormEvent
        -- upvalues: HumanoidRootPart (copy), EFP (ref), PlayTween (ref), RaiseZIndex (ref), QuickFX (ref), u47 (copy), dtwait (ref), Able (ref)
        local script_vfx2 = script.vfx;
        local Random_new_ret2 = Random.new();
        local TweenService2 = game:GetService("TweenService");
        local u49 = {};
        local CFrame2 = HumanoidRootPart.CFrame;
        local v50 = script_vfx2.Storm:Clone();
        v50:PivotTo(CFrame2 * CFrame.new(0, 610, 0) * CFrame.Angles(0, 0, 1.5707963267948966));
        v50.Parent = EFP;
        local ObjectValue = Instance.new("ObjectValue");
        ObjectValue.Value = v50;
        ObjectValue.Parent = game.Workspace.Terrain;
        task.delay(30, function() -- Line: 674
            -- upvalues: ObjectValue (copy)
            if ObjectValue.Parent then
                ObjectValue:Destroy();
            end;
        end);
        local u51 = script_vfx2.Nice:Clone();
        table.insert(u49, u51);
        u51:PivotTo(v50:GetPivot() * u51:GetAttribute("Offset"):Inverse());
        u51.Parent = EFP;

        for _, descendant in pairs(u51:GetDescendants()) do
            if descendant:IsA("Beam") then
                local Transparency = descendant.Transparency;
                descendant.Transparency = NumberSequence.new(1);
                PlayTween(descendant, {
                    EasingStyle = "Sine",
                    Time = Random_new_ret2:NextNumber(2, 4),
                    Goal = {
                        Transparency = Transparency
                    }
                });
            end;
        end;

        local u52 = script_vfx2.Glow:Clone();
        table.insert(u49, u52);
        u52:PivotTo(v50:GetPivot() * u52:GetAttribute("Offset"):Inverse());
        RaiseZIndex({
            Count = 270,
            FX = u52
        });

        for _, descendant in pairs(u52:GetDescendants()) do
            if descendant:IsA("Decal") then
                descendant.Transparency = 1;
                TweenService2:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                    Transparency = 0
                }):Play();
            elseif descendant:IsA("Beam") then
                local Transparency = descendant.Transparency;
                descendant.Transparency = NumberSequence.new(1);
                PlayTween(descendant, {
                    Time = 1,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = Transparency
                    }
                });
            end;
        end;

        u52.Parent = EFP;
        local v53 = {};
        local u54 = {};
        local u55 = {};

        for i, descendant in pairs(v50:GetDescendants()) do
            if descendant:IsA("BasePart") and string.match(string.lower(descendant.Name), "cloud") then
                v53[descendant] = {
                    Speed = Random_new_ret2:NextNumber(0.1, 0.6)
                };

                if i % 5 ~= 0 then
                    descendant.Decal.Transparency = 0.5;
                end;
            end;

            if descendant:IsA("Decal") then
                local Transparency = descendant.Transparency;
                descendant.Transparency = 1;

                if descendant.Color3.R > 2 then
                    local _ = descendant.Color3.R;
                    TweenService2:Create(descendant, TweenInfo.new(Random_new_ret2:NextNumber(1, 4), Enum.EasingStyle.Sine), {
                        Transparency = 0.7
                    }):Play();
                elseif Transparency < 0 then
                    TweenService2:Create(descendant, TweenInfo.new(Random_new_ret2:NextNumber(1, 4), Enum.EasingStyle.Sine), {
                        Transparency = 0.9
                    }):Play();
                else
                    TweenService2:Create(descendant, TweenInfo.new(Random_new_ret2:NextNumber(1, 4), Enum.EasingStyle.Sine), {
                        Transparency = Transparency
                    }):Play();
                end;

                table.insert(u54, descendant);
            elseif descendant:IsA("SpecialMesh") then
                local Scale = descendant.Scale;
                descendant.Scale = Vector3.new(0, 0, 0);
                TweenService2:Create(descendant, TweenInfo.new(Random_new_ret2:NextNumber(2, 4), Enum.EasingStyle.Sine), {
                    Scale = Scale
                }):Play();
                table.insert(u55, descendant);
            elseif descendant:IsA("BasePart") then
                descendant.CastShadow = false;
            end;
        end;

        local u56 = nil;
        task.delay(0.5, function() -- Line: 767
            -- upvalues: u56 (ref), QuickFX (ref), script_vfx2 (copy), u47 (ref), CFrame2 (copy), TweenService2 (copy), RaiseZIndex (ref), u49 (copy), ObjectValue (copy), Random_new_ret2 (copy), dtwait (ref)
            local u57 = {};
            u56 = QuickFX({
                FX = script_vfx2.TheWorld,
                Maid = u47._maid,
                Anchor = CFrame2 * script_vfx2.TheWorld:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(u56:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    u57[descendant] = descendant.Transparency;
                    descendant.Transparency = 1;
                elseif descendant:IsA("ParticleEmitter") and descendant.TimeScale < 1 then
                    local TimeScale = descendant.TimeScale;
                    descendant.TimeScale = 1;
                    task.delay(5, function() -- Line: 779
                        -- upvalues: TweenService2 (ref), descendant (copy), TimeScale (copy)
                        TweenService2:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            TimeScale = TimeScale
                        }):Play();
                    end);
                end;
            end;

            RaiseZIndex({
                Count = 20,
                FX = u56
            });
            task.delay(7, function() -- Line: 788
                -- upvalues: u57 (copy), TweenService2 (ref)
                for i, v in pairs(u57) do
                    TweenService2:Create(i, TweenInfo.new(2.5, Enum.EasingStyle.Sine), {
                        Transparency = v
                    }):Play();
                end;
            end);
            table.insert(u49, u56);
            task.spawn(function() -- Line: 795
                -- upvalues: ObjectValue (ref), u56 (ref), Random_new_ret2 (ref), dtwait (ref)
                tick();

                while ObjectValue and ObjectValue.Parent do
                    if u56 and u56.Parent then
                        for _, child in pairs(u56:GetChildren()) do
                            local Attribute = child:GetAttribute("Speed");

                            if not Attribute then
                                Attribute = Random_new_ret2:NextNumber(0.001, 0.3);
                                child:SetAttribute("Speed", Attribute);
                            end;

                            if string.match(string.lower(child.Name), "web") then
                                child.CFrame = child.CFrame * CFrame.Angles(0, 0, (math.rad(Attribute)));
                            end;
                        end;
                    end;

                    dtwait(0.02);
                end;
            end);
        end);
        task.delay(6.5, function() -- Line: 819
            -- upvalues: Able (ref), u52 (copy), TweenService2 (copy), u55 (copy), Random_new_ret2 (copy), u54 (copy), u51 (copy), PlayTween (ref), QuickFX (ref), script_vfx2 (copy), u47 (ref), CFrame2 (copy), u56 (ref), ObjectValue (copy)
            Able({
                On = false,
                FX = u52
            });

            for _, descendant in pairs(u52:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    TweenService2:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            task.wait(1.9500000000000002);

            for _, v in pairs(u55) do
                local v58 = Random_new_ret2:NextNumber(2, 4) * 6 * 0.65;
                TweenService2:Create(v, TweenInfo.new(v58, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                    Scale = Vector3.new(0, 0, 0)
                }):Play();
                game.Debris:AddItem(v, v58);
            end;

            for _, v in pairs(u54) do
                local v59 = Random_new_ret2:NextNumber(2, 4) * 3 * 0.65;
                TweenService2:Create(v, TweenInfo.new(v59, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                    Transparency = 1
                }):Play();
                game.Debris:AddItem(v, v59);
            end;

            for _, descendant in pairs(u51:GetDescendants()) do
                if descendant:IsA("Beam") then
                    PlayTween(descendant, {
                        EasingStyle = "Sine",
                        Time = Random_new_ret2:NextNumber(2, 4) * 0.65,
                        Goal = {
                            Transparency = NumberSequence.new(1)
                        }
                    });
                end;
            end;

            local v60 = QuickFX({
                FX = script_vfx2.BeginningClouds1,
                Maid = u47._maid,
                Anchor = CFrame2 * CFrame.new(0, 1010, 0)
            });
            shared.vfx.emit(v60);
            task.delay(9, function() -- Line: 852
                -- upvalues: u52 (ref), TweenService2 (ref), PlayTween (ref)
                for _, descendant in pairs(u52:GetDescendants()) do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        TweenService2:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();
                    elseif descendant:IsA("Beam") then
                        PlayTween(descendant, {
                            Time = 1,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new(1)
                            }
                        });
                    end;
                end;
            end);
            task.wait(14);

            for _, descendant in pairs(u56:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    TweenService2:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                elseif descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            game.Debris:AddItem(ObjectValue, 19);
        end);
        local v61 = 0;

        while ObjectValue and ObjectValue.Parent do
            for i, v in pairs(v53) do
                if i and i.Parent then
                    i:PivotTo(i:GetPivot() * CFrame.Angles(math.rad(v.Speed), 0, 0));

                    if v.Wind and v.Wind.Parent then
                        v.Wind:PivotTo(v.Wind:GetPivot() * CFrame.Angles(0, math.rad(v.Speed), 0));
                    end;
                else
                    v53[i] = nil;
                end;
            end;

            v61 = v61 + 1;
            dtwait(0.01);
        end;

        v50:Destroy();

        for _, v in pairs(u49) do
            if typeof(v) == "RBXScriptConnection" then
                v:Disconnect();
            else
                v:Destroy();
            end;
        end;
    end);
    wait(30);

    if not u48 then
        u48 = true;
        u47._maid:doCleaning();
    end;
end;

return v1;