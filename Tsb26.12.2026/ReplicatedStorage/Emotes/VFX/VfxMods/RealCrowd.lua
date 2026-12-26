-- ModuleScript: RealCrowd
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/RealCrowd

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
local script_vfx2 = script.vfx2;
local u2 = {};
u2.__index = u2;
Random.new();
game:GetService("TweenService");
game:GetService("PhysicsService");
local _ = game.Workspace.Camera;
local u3 = { "rbxassetid://73547558362204", "rbxassetid://73121403294583", "rbxassetid://72094469082505", "rbxassetid://136670889890763", "rbxassetid://89072505497688", "rbxassetid://131543263928211", "rbxassetid://89198501028549", "rbxassetid://76896548215817", "rbxassetid://91316859715273", "rbxassetid://88583130192629", "rbxassetid://70939813084762", "rbxassetid://106501838279836", "rbxassetid://99655989783939", "rbxassetid://74068493064559" };
local u4 = { "rbxassetid://73547558362204", "rbxassetid://73121403294583", "rbxassetid://72094469082505", "rbxassetid://136670889890763", "rbxassetid://89072505497688", "rbxassetid://131543263928211", "rbxassetid://89198501028549", "rbxassetid://76896548215817", "rbxassetid://91316859715273", "rbxassetid://88583130192629", "rbxassetid://70939813084762", "rbxassetid://106501838279836", "rbxassetid://99655989783939", "rbxassetid://74068493064559" };
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);

function v1.FirstEvent(p5) -- Line: 76
    -- upvalues: u2 (copy), Maid (copy), script_vfx2 (copy), VFXCoreEmitter (copy), QuickFX (copy), u4 (copy), EFP (copy), u3 (copy)
    local Data = p5.Data;
    local Char = Data.Char;
    local hit = Data.hit;
    local HumanoidRootPart = Char.HumanoidRootPart;
    local _ = Char.Humanoid;
    local Character = game.Players.LocalPlayer.Character;

    if Character ~= Char and (Character ~= hit and (shared.cull and not shared.cull.work(HumanoidRootPart.Position, 80))) then
        return;
    end;

    local u6 = setmetatable({}, u2);
    u6._maid = Maid.new();
    local u7 = false;

    local function Clean() -- Line: 91
        -- upvalues: u7 (ref), u6 (copy)
        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 98
        -- upvalues: u7 (ref), u6 (copy)
        if not u7 then
            u7 = true;
            u6._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 104, Name: FirstEvent
        -- upvalues: Char (copy), script_vfx2 (ref), VFXCoreEmitter (ref), u6 (copy), QuickFX (ref), HumanoidRootPart (copy), u4 (ref), EFP (ref), hit (copy), u3 (ref)
        (function() -- Line: 106, Name: MrCoolbest
            -- upvalues: Char (ref), script_vfx2 (ref), VFXCoreEmitter (ref), u6 (ref), QuickFX (ref), HumanoidRootPart (ref), u4 (ref), EFP (ref), hit (ref), u3 (ref)
            local u8 = Char;
            local u9 = nil;
            task.delay(10, function() -- Line: 110
                -- upvalues: u9 (ref)
                u9 = true;
            end);
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 0;
            local u10 = script_vfx2["Move MeshEmitter"]:Clone();
            game.Debris:AddItem(u10, 10);
            u10:PivotTo(u8.PrimaryPart.CFrame * u10:GetAttribute("Offset"):Inverse());
            local u11 = VFXCoreEmitter.new(u10);
            u11:Play();
            task.delay(0.05, function() -- Line: 122
                -- upvalues: u10 (copy)
                u10.Parent = game.Workspace.Thrown;
            end);
            task.spawn(function() -- Line: 126
                -- upvalues: script_vfx2 (ref), u8 (copy), VFXCoreEmitter (ref), u6 (ref), NumberValue (copy), u11 (copy)
                local u12 = script_vfx2["Move MeshEmitter"]:Clone();
                game.Debris:AddItem(u12, 12);
                u12:PivotTo(u8.PrimaryPart.CFrame * u12:GetAttribute("Offset"):Inverse());
                local v13 = VFXCoreEmitter.new(u12);
                v13:Play();
                local u14 = u6._maid:give(Instance.new("Part"));
                u14.Anchored = true;
                u14.Transparency = 1;
                u14.CanCollide = false;
                u14.Parent = game.Workspace;
                v13:AssignExternal("R6", u14);
                v13:AddFrameEvent(function() -- Line: 140
                    -- upvalues: u14 (copy), NumberValue (ref), u11 (ref), u8 (ref), u12 (copy)
                    local v15 = tick();
                    local CFrame2 = u14.CFrame;

                    while tick() - v15 < 10 do
                        NumberValue.Value = (CFrame2.Position - u14.Position).Magnitude;
                        u11:SetAnchor(u8.PrimaryPart.CFrame * u12:GetAttribute("Offset"):Inverse() * CFrame.new(0, NumberValue.Value, 0));
                        game:GetService("RunService").RenderStepped:Wait();
                    end;
                end, 1);
            end);
            u11:AddFrameEvent(function() -- Line: 155
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local Impact1 = script_vfx2.Impact1;
                local v16 = QuickFX({
                    FX = Impact1,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Impact1:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v16:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 4);
            u11:AddFrameEvent(function() -- Line: 165
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local smoke1Garou = script_vfx2.smoke1Garou;
                local v17 = QuickFX({
                    FX = smoke1Garou,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * smoke1Garou:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v17:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 12);
            u11:AddFrameEvent(function() -- Line: 175
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local ImpactWall = script_vfx2.ImpactWall;
                local v18 = QuickFX({
                    FX = ImpactWall,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * ImpactWall:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v18:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 29);
            u11:AddFrameEvent(function() -- Line: 185
                -- upvalues: u6 (ref), script_vfx2 (ref), Char (ref)
                u6.CharStuff = {};
                local v19 = u6._maid:give(script_vfx2.Template:Clone());

                for _, child in pairs(v19:GetChildren()) do
                    local v20 = Char:FindFirstChild(child.Name);

                    if v20 then
                        u6.CharStuff[child.Name] = {};
                        local v21 = child;

                        for _, child2 in pairs(child:GetChildren()) do
                            u6._maid:give(child2);
                            child2.Parent = v20;
                            table.insert(u6.CharStuff[v21.Name], child2);
                        end;
                    end;
                end;

                for _, v in pairs(u6.CharStuff) do
                    for _, v2 in pairs(v) do
                        if v2:IsA("ParticleEmitter") then
                            v2.Enabled = true;
                        end;
                    end;
                end;
            end, 43);
            u11:AddFrameEvent(function() -- Line: 211
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local SuperDash = script_vfx2.SuperDash;
                local v22 = QuickFX({
                    FX = SuperDash,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * SuperDash:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v22:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;

                for _, v in pairs(u6.CharStuff) do
                    for _, v2 in pairs(v) do
                        if v2:IsA("Attachment") then
                            for _, child in pairs(v2:GetChildren()) do
                                if child:IsA("Trail") then
                                    child.Enabled = true;
                                end;
                            end;
                        end;
                    end;
                end;
            end, 50);
            u11:AddFrameEvent(function() -- Line: 233
                -- upvalues: u6 (ref)
                for _, v in pairs(u6.CharStuff) do
                    for _, v2 in pairs(v) do
                        if v2:IsA("ParticleEmitter") then
                            v2.Enabled = false;
                        end;
                    end;
                end;
            end, 56);
            u11:AddFrameEvent(function() -- Line: 243
                -- upvalues: u6 (ref), script_vfx2 (ref), QuickFX (ref), HumanoidRootPart (ref)
                for _, v in pairs(u6.CharStuff) do
                    for _, v2 in pairs(v) do
                        if v2:IsA("Attachment") then
                            for _, child in pairs(v2:GetChildren()) do
                                if child:IsA("Trail") then
                                    child.Enabled = false;
                                end;
                            end;
                        end;
                    end;
                end;

                local Impact2 = script_vfx2.Impact2;
                local v23 = QuickFX({
                    FX = Impact2,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Impact2:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v23:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;

                local ImpactWall2 = script_vfx2.ImpactWall2;
                local v24 = QuickFX({
                    FX = ImpactWall2,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * ImpactWall2:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v24:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 95);
            u11:AddFrameEvent(function() -- Line: 273
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local ImpactWall3 = script_vfx2.ImpactWall3;
                local v25 = QuickFX({
                    FX = ImpactWall3,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * ImpactWall3:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v25:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 109);
            u11:AddFrameEvent(function() -- Line: 283
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local Step = script_vfx2.Step;
                local v26 = QuickFX({
                    FX = Step,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Step:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v26:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 125);
            u11:AddFrameEvent(function() -- Line: 293
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local Step2 = script_vfx2.Step2;
                local v27 = QuickFX({
                    FX = Step2,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Step2:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v27:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 146);
            u11:AddFrameEvent(function() -- Line: 303
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local Step3 = script_vfx2.Step3;
                local v28 = QuickFX({
                    FX = Step3,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Step3:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v28:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 154);
            u11:AddFrameEvent(function() -- Line: 313
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local Step4 = script_vfx2.Step4;
                local v29 = QuickFX({
                    FX = Step4,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Step4:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v29:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 164);
            u11:AddFrameEvent(function() -- Line: 323
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local GrabVFX = script_vfx2.GrabVFX;
                local v30 = QuickFX({
                    FX = GrabVFX,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * GrabVFX:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v30:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 172);
            u11:AddFrameEvent(function() -- Line: 333
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref), u4 (ref), u11 (copy), Char (ref), EFP (ref)
                local SlamIMPACT = script_vfx2.SlamIMPACT;
                local v31 = QuickFX({
                    FX = SlamIMPACT,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * SlamIMPACT:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v31:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;

                local Hitmesh1 = u11.Model.Hitmesh1;

                for _, v in pairs(u4) do
                    Hitmesh1.Decal.Texture = v;
                    task.wait(0.01);
                end;

                u6.Trail2 = u6._maid:give(script_vfx2.Trail2:Clone());
                local Weld = Instance.new("Weld");
                Weld.Part0 = u6.Trail2;
                Weld.Part1 = Char["Right Arm"];
                Weld.Parent = u6.Trail2;
                u6.Trail2.Parent = EFP;

                for _, descendant in pairs(u6.Trail2:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        descendant.Enabled = true;
                    end;
                end;
            end, 234);
            u11:AddFrameEvent(function() -- Line: 366
                -- upvalues: u11 (copy)
                for _, descendant in pairs(u11.Model.SlideFace:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;
            end, 237);
            u11:AddFrameEvent(function() -- Line: 375
                -- upvalues: u11 (copy)
                for _, descendant in ipairs(u11.Model.WindDash:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.25), {
                            Width0 = 3,
                            Width1 = 8
                        }):Play();
                    end;
                end;
            end, 246);
            u11:AddFrameEvent(function() -- Line: 384
                -- upvalues: u11 (copy)
                for _, descendant in ipairs(u11.Model.WindDash:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.25), {
                            Width0 = 0,
                            Width1 = 0
                        }):Play();
                    end;
                end;
            end, 276);
            u11:AddFrameEvent(function() -- Line: 393
                -- upvalues: u11 (copy)
                for _, descendant in pairs(u11.Model.SlideFace:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;
            end, 278);
            u11:AddFrameEvent(function() -- Line: 402
                -- upvalues: u11 (copy)
                for _, descendant in pairs(u11.Model.swing:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 285);
            u11:AddFrameEvent(function() -- Line: 411
                -- upvalues: u6 (ref)
                for _, descendant in pairs(u6.Trail2:GetDescendants()) do
                    if descendant:IsA("Trail") then
                        descendant.Enabled = false;
                    end;
                end;
            end, 294);
            u11:AddFrameEvent(function() -- Line: 420
                -- upvalues: u11 (copy), script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref), hit (ref)
                for _, descendant in pairs(u11.Model.swing:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;

                local Throw = script_vfx2.Throw;
                local v32 = QuickFX({
                    FX = Throw,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Throw:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v32:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;

                u6.VictimStuff = {};
                local v33 = u6._maid:give(script_vfx2.VictimTemplate:Clone());

                for _, child in pairs(v33:GetChildren()) do
                    local v34 = hit:FindFirstChild(child.Name);

                    if v34 then
                        u6.VictimStuff[child.Name] = {};
                        local v35 = child;

                        for _, child2 in pairs(child:GetChildren()) do
                            u6._maid:give(child2);
                            child2.Parent = v34;
                            table.insert(u6.VictimStuff[v35.Name], child2);
                        end;
                    end;
                end;

                for _, v in pairs(u6.VictimStuff) do
                    for _, v2 in pairs(v) do
                        if v2:IsA("ParticleEmitter") then
                            v2.Enabled = true;
                        end;
                    end;
                end;
            end, 310);
            u11:AddFrameEvent(function() -- Line: 464
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local Step5 = script_vfx2.Step5;
                local v36 = QuickFX({
                    FX = Step5,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Step5:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v36:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 342);
            u11:AddFrameEvent(function() -- Line: 475
                -- upvalues: u6 (ref)
                for _, v in pairs(u6.VictimStuff) do
                    for _, v2 in pairs(v) do
                        for _, descendant in pairs(v2:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;
                end;
            end, 410);
            u11:AddFrameEvent(function() -- Line: 488
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local LastAura3 = script_vfx2.LastAura3;
                local v37 = QuickFX({
                    FX = LastAura3,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * LastAura3:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v37:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;

                u6.LastAura3 = v37;

                for _, descendant in pairs(v37:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.05), {
                            TimeScale = 0
                        }):Play();
                    end;
                end;

                local WindCharge = script_vfx2.WindCharge;
                local v38 = QuickFX({
                    FX = WindCharge,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * WindCharge:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v38:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        descendant.Enabled = true;
                    end;
                end;

                u6.WindCharge = v38;

                for _, descendant in pairs(v38:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.01), {
                            TextureSpeed = 1
                        }):Play();
                    end;
                end;

                task.wait(0.15);

                for _, descendant in pairs(v38:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.8), {
                            TextureSpeed = 10
                        }):Play();
                    end;
                end;
            end, 412);
            u11:AddFrameEvent(function() -- Line: 532
                -- upvalues: u3 (ref), script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local Hitmesh2 = script_vfx2.Hitmesh2;
                local v39 = QuickFX({
                    FX = Hitmesh2,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * Hitmesh2:GetAttribute("Offset"):Inverse()
                });
                u6.mesh2 = v39;

                for _, v in pairs(u3) do
                    v39.Decal.Texture = v;
                    task.wait(0.01);
                end;
            end, 419);
            u11:AddFrameEvent(function() -- Line: 544
                -- upvalues: u4 (ref), u11 (copy)
                local Hitmesh1 = u11.Model.Hitmesh1;

                for _, v in pairs(u4) do
                    Hitmesh1.Decal.Texture = v;
                    task.wait(0.008);
                end;
            end, 444);
            u11:AddFrameEvent(function() -- Line: 553
                -- upvalues: u3 (ref), u6 (ref)
                local mesh2 = u6.mesh2;

                for _, v in pairs(u3) do
                    mesh2.Decal.Texture = v;
                    task.wait(0.005);
                end;
            end, 445);
            u11:AddFrameEvent(function() -- Line: 562
                -- upvalues: u6 (ref)
                for _, descendant in pairs(u6.LastAura3:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(1), {
                            TimeScale = 1
                        }):Play();
                    end;
                end;
            end, 447);
            u11:AddFrameEvent(function() -- Line: 570
                -- upvalues: u11 (copy)
                for _, descendant in pairs(u11.Model.Slide3:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;
            end, 449);
            u11:AddFrameEvent(function() -- Line: 578
                -- upvalues: u6 (ref)
                for _, descendant in pairs(u6.WindCharge:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        descendant.Enabled = false;
                    end;
                end;
            end, 453);
            u11:AddFrameEvent(function() -- Line: 587
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local LastImpact = script_vfx2.LastImpact;
                local v40 = QuickFX({
                    FX = LastImpact,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * LastImpact:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in pairs(v40:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end, 454);
            u11:AddFrameEvent(function() -- Line: 596
                -- upvalues: script_vfx2 (ref), QuickFX (ref), u6 (ref), HumanoidRootPart (ref)
                local WindDash2 = script_vfx2.WindDash2;
                local v41 = QuickFX({
                    FX = WindDash2,
                    Maid = u6._maid,
                    Anchor = HumanoidRootPart.CFrame * WindDash2:GetAttribute("Offset"):Inverse()
                });

                for _, descendant in ipairs(v41:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.1), {
                            Width0 = 1,
                            Width1 = 100
                        }):Play();
                    end;
                end;

                for _, descendant in ipairs(v41:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.5), {
                            Brightness = 1
                        }):Play();
                    end;
                end;

                task.wait(0.2);

                for _, descendant in ipairs(v41:GetDescendants()) do
                    if descendant:IsA("Beam") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.5), {
                            Brightness = 0
                        }):Play();
                    end;
                end;
            end, 456);
            u11:AddFrameEvent(function() -- Line: 620
                -- upvalues: u11 (copy)
                for _, descendant in pairs(u11.Model.Slide3:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;
            end, 485);
        end)();
    end);
    wait(10);

    if not u7 then
        u7 = true;
        u6._maid:doCleaning();
    end;
end;

return v1;