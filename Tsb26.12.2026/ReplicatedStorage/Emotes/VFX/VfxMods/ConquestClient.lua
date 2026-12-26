-- ModuleScript: ConquestClient
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/ConquestClient

-- Decompiled with Potassium's decompiler.

local v1 = {};
local libraryNew = require(script.Parent.libraryNew);
local PlayAttachment = libraryNew.PlayAttachment;
local Maid = libraryNew.Maid;
local PlayTween = libraryNew.PlayTween;
local _ = libraryNew.CamShake;
local _ = libraryNew.PlayFlipBook;
local dtwait = libraryNew.dtwait;
local EFP = libraryNew.EFP;
local PlayMesh = libraryNew.PlayMesh;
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
local MechCache = require(game.ReplicatedStorage.Resources.MechCache);
local u2 = {};
u2.__index = u2;
local Random_new_ret = Random.new();
local TweenService = game:GetService("TweenService");
game:GetService("PhysicsService");
local u3 = {};
local Camera = game.Workspace.Camera;
local RaycastParams_new_ret = RaycastParams.new();
RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
RaycastParams_new_ret.FilterDescendantsInstances = { game.Workspace.Map, game.Workspace.Built };
local VFXCoreEmitter = require(game.ReplicatedStorage.Resources.VFXCoreEmitter);
require(game.ReplicatedStorage.Resources.CosmicUtils.ZLib);
local Crater = require(game.ReplicatedStorage.Resources.CosmicUtils.ZLib.Crater);

function v1.FirstEvent(p4) -- Line: 54
    -- upvalues: u2 (copy), Maid (copy), u3 (copy), script_vfx (copy), EFP (copy), VFXCoreEmitter (copy), RaiseZIndex (copy), MechCache (copy), TweenService (copy), PlayMesh (copy), dtwait (copy), Able (copy), QuickFX (copy)
    local Data = p4.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local Victim = Data.Victim;
    local Camera2 = Data.Camera;
    local u5 = setmetatable({}, u2);
    u5._maid = Maid.new();
    local u6 = false;

    local function Clean() -- Line: 70
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 77
        -- upvalues: u6 (ref), u5 (copy)
        if not u6 then
            u6 = true;
            u5._maid:doCleaning();
        end;
    end);
    tick();
    task.spawn(function() -- Line: 86, Name: FirstEvent
        -- upvalues: u3 (ref), u5 (copy), script_vfx (ref), EFP (ref), PrimaryPart (copy), VFXCoreEmitter (ref), RaiseZIndex (ref), MechCache (ref), TweenService (ref), PlayMesh (ref), dtwait (ref), u6 (ref), Able (ref), QuickFX (ref), Camera2 (copy), Victim (copy), Char (copy)
        task.spawn(function() -- Line: 87
            -- upvalues: u3 (ref)
            local v7 = script.Impact:Clone();
            v7.Enabled = true;
            v7.Parent = game.Players.LocalPlayer.PlayerGui;
            game.Debris:AddItem(v7, 30);

            for i = #u3, 1, -1 do
                local v8;

                if u3[i].Parent then
                    v8 = i;
                else
                    table.remove(u3, i);
                    v8 = i;
                end;
            end;

            table.insert(u3, v7);
            local v9 = {};

            for _, descendant in pairs(v7:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    table.insert(v9, descendant);
                end;
            end;

            local v10 = 10 / math.max(#v9, 1);

            for _, v in pairs(v9) do
                v.Size = UDim2.new(0, 1, 0, 1);
                v.Visible = true;
                v.Position = UDim2.new(0, 0, 0, 0);
                v.ImageTransparency = 0;
                task.wait(v10);
            end;
        end);
        local u11 = u5._maid:give(script_vfx["cutscene1 MeshEmitter"]:Clone());
        u11.Parent = EFP;
        u11:PivotTo(PrimaryPart.CFrame * u11:GetAttribute("Offset"):Inverse());
        local v12 = VFXCoreEmitter.new(u11);
        v12:StopTime();
        v12:Play();
        local u13 = nil;
        local u14 = nil;
        local u15 = nil;
        (function() -- Line: 125, Name: Test
            -- upvalues: u5 (ref), u13 (ref), script_vfx (ref), RaiseZIndex (ref), u14 (ref), u15 (ref), EFP (ref), MechCache (ref), PrimaryPart (ref), TweenService (ref), PlayMesh (ref), dtwait (ref), u6 (ref)
            local u16 = u5._maid:give(Instance.new("NumberValue"));
            u16.Value = 1;
            local u17 = {};
            u13 = u5._maid:give(script_vfx.Booster3:Clone());
            RaiseZIndex({
                Count = 10,
                FX = u13
            });
            u14 = u5._maid:give(script_vfx.Booster:Clone());
            u15 = u5._maid:give(script_vfx.Booster:Clone());
            table.insert(u17, u14);
            table.insert(u17, u13);
            u13.Parent = EFP;
            u14.Parent = EFP;
            u15.Parent = EFP;
            local Waist = MechCache.Get(PrimaryPart).Waist;
            local u18 = {};
            local u19 = u5._maid:give(Instance.new("NumberValue"));
            local u20 = u5._maid:give(Instance.new("NumberValue"));
            u5._maid:giveTask(u20.Changed:Connect(function() -- Line: 150
                -- upvalues: u17 (copy), u20 (copy)
                for _, v in pairs(u17) do
                    if v.Name == "Wind" then
                        v:ScaleTo(u20.Value * 0.7);
                    else
                        v:ScaleTo(u20.Value);
                    end;
                end;
            end));
            u5._maid:giveTask(u19.Changed:Connect(function() -- Line: 159
                -- upvalues: u17 (copy), u18 (copy), u19 (copy)
                for _, v in pairs(u17) do
                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            local v21, v22, v23;

                            if u18[descendant] then
                                v21 = u18[descendant].Speed;
                                v22 = u18[descendant].Lifetime;
                                v23 = u18[descendant].Rate;
                            else
                                v21 = descendant.Speed;
                                v22 = descendant.Lifetime;
                                v23 = descendant.Rate;
                                u18[descendant] = {
                                    Speed = descendant.Speed,
                                    Lifetime = descendant.Lifetime,
                                    Rate = descendant.Rate
                                };
                            end;

                            descendant.Speed = NumberRange.new(v21.Min * u19.Value, v21.Max * u19.Value);
                            descendant.Lifetime = NumberRange.new(v22.Min / u19.Value, v22.Max / u19.Value);
                            descendant.Rate = v23 * u19.Value;
                        end;
                    end;
                end;
            end));
            u19.Value = 1.5;
            u20.Value = 0.75;
            TweenService:Create(u20, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                Value = 1.2000000000000002
            }):Play();
            local v24 = u5._maid:give(Instance.new("PointLight"));
            v24.Brightness = 1;
            v24.Color = Color3.new(1, 0.501961, 0);
            TweenService:Create(v24, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                Range = 20
            }):Play();
            v24.Parent = Waist;
            game.Debris:AddItem(v24, 3);
            task.spawn(function() -- Line: 200
                -- upvalues: u13 (ref), Waist (copy), u14 (ref), u20 (copy), u15 (ref), u17 (copy), u16 (copy), u5 (ref), script_vfx (ref), PlayMesh (ref), PrimaryPart (ref), dtwait (ref), u6 (ref)
                local v25 = tick();
                local v26 = 0;
                local v27 = 0;

                while tick() - v25 < 8 do
                    v26 = v26 + 1;
                    u13:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -3, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    u14:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -2 + u20.Value, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    u15:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -2 + u20.Value, 0) * CFrame.Angles(3.141592653589793, 0, 0));

                    for _, v in pairs(u17) do
                        if v.Name == "Wind" then
                            v:PivotTo(v:GetPivot():Lerp(Waist.Parent.WorldCFrame * CFrame.new(-4, -7 * u20.Value, 0) * CFrame.Angles(-1.5707963267948966, 0, 0), u16.Value));
                        end;
                    end;

                    if v26 % 25 == 0 and (tick() - v25 < 2 and tick() - v25 > 1.2) then
                        v27 = v27 + 1;
                        local v28 = u5._maid:give(script_vfx.Balls:Clone());
                        v28:ScaleTo(2);
                        PlayMesh({
                            Model = v28,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -40, 0) * CFrame.Angles(0, 0, -1.5707963267948966),
                            Info = TweenInfo.new(v27 * 0.3, Enum.EasingStyle.Sine)
                        });
                    end;

                    dtwait(0.01);
                end;

                task.wait(6);

                if not u6 then
                    u6 = true;
                    u5._maid:doCleaning();
                end;
            end);
        end)();
        (function() -- Line: 237, Name: Boostersss
            -- upvalues: MechCache (ref), PrimaryPart (ref), u5 (ref), script_vfx (ref), EFP (ref), dtwait (ref), Able (ref), TweenService (ref)
            local v29 = MechCache.Get(PrimaryPart);
            local u30 = u5._maid:give(script_vfx.boosters:Clone());
            u30.Parent = EFP;
            local v31 = {
                ["Foot.L"] = v29["Foot.L"],
                ["Foot.R"] = v29["Foot.R"]
            };

            for _, child in pairs(script_vfx.ats:GetChildren()) do
                local u32 = u5._maid:give(child:Clone());
                u32.Parent = v31[u32.Name];
                u32.Name = "Attachment";
                task.delay(10, function() -- Line: 254
                    -- upvalues: u32 (copy)
                    if u32 and u32.Parent then
                        u32:Destroy();
                    end;
                end);
            end;

            local u33 = {};
            local u34 = {};

            for _, child in pairs(u30:GetChildren()) do
                local Attribute = child:GetAttribute("Bone");

                if v31[Attribute] then
                    u33[child] = {
                        Offset = child:GetAttribute("Offset"),
                        Bone = v31[Attribute]
                    };
                    table.insert(u34, child);
                end;
            end;

            task.spawn(function() -- Line: 273
                -- upvalues: u33 (copy), dtwait (ref), u30 (copy)
                local v35 = tick();

                while tick() - v35 < 8 do
                    for i, v in pairs(u33) do
                        if string.match(string.lower(i.Name), "foot") then
                            i:PivotTo(v.Bone.Attachment.WorldCFrame * CFrame.new(0, 0.13, 0) * v.Offset:Inverse());
                        else
                            i:PivotTo(v.Bone.Attachment.WorldCFrame * CFrame.Angles(0, 0, 0) * v.Offset:Inverse());
                        end;
                    end;

                    dtwait(0.01);
                end;

                u30:Destroy();
            end);
            local v36 = {
                ["LowerLeg.L"] = v29["LowerLeg.L"],
                ["LowerLeg.R"] = v29["LowerLeg.R"],
                ["Jetpack.Main"] = v29["Jetpack.Main"]
            };

            for _, child in pairs(script_vfx.BoosterFolder:GetChildren()) do
                local v37 = v36[child.Name];

                if v37 then
                    local v38 = u5._maid:give(child:Clone());
                    v38.Parent = v37;

                    for _, child2 in pairs(v38:GetChildren()) do
                        if child2:IsA("ParticleEmitter") then
                            child2.LockedToPart = true;
                        end;
                    end;

                    table.insert(u34, v38);
                end;
            end;

            task.delay(6, function() -- Line: 310
                -- upvalues: u34 (copy), Able (ref), TweenService (ref)
                for _, v in pairs(u34) do
                    Able({
                        On = false,
                        FX = v
                    });

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("BasePart") and descendant.Material == Enum.Material.Neon then
                            TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                end;
            end);
        end)();
        v12:AddFrameEvent(function() -- Line: 332
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref)
            local v39 = QuickFX({
                FX = script_vfx.windtest2,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.windtest2:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v39);
        end, 83);
        v12:AddFrameEvent(function() -- Line: 339
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref)
            local v40 = QuickFX({
                FX = script_vfx.Cloud1Fx,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Cloud1Fx:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v40:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            local v41 = QuickFX({
                FX = script_vfx.Cloud2Fx,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Cloud2Fx:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v41:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            local v42 = QuickFX({
                FX = script_vfx.Cloud3Fx,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Cloud3Fx:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v42:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;
        end, 107);
        local u43 = nil;
        v12:AddFrameEvent(function() -- Line: 364
            -- upvalues: u43 (ref), QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref)
            u43 = QuickFX({
                FX = script_vfx.Windparticle,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Windparticle:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(u43:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                end;
            end;
        end, 133);
        local v44 = QuickFX({
            FX = script_vfx.windtest,
            Maid = u5._maid,
            Anchor = PrimaryPart.CFrame * script_vfx.windtest:GetAttribute("Offset"):Inverse()
        });
        shared.vfx.emit(v44);
        QuickFX({
            FX = script_vfx.CloudScene2,
            Maid = u5._maid,
            Anchor = PrimaryPart.CFrame * script_vfx.CloudScene2:GetAttribute("Offset"):Inverse()
        });
        local u45 = QuickFX({
            FX = script_vfx.wind,
            Maid = u5._maid,
            Anchor = PrimaryPart.CFrame * script_vfx.wind:GetAttribute("Offset"):Inverse()
        });

        for _, descendant in pairs(u45:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = true;
            end;
        end;

        for _, descendant in ipairs(u45:GetDescendants()) do
            if descendant:IsA("Beam") then
                game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.5), {
                    Brightness = 1
                }):Play();
            end;
        end;

        local cloudCAM = Camera2:FindFirstChild("cloudCAM");

        if not cloudCAM then
            cloudCAM = script_vfx.cloudCAM:Clone();
            cloudCAM.Parent = Camera2;
        end;

        for _, descendant in pairs(cloudCAM:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                descendant.Enabled = true;
            end;
        end;

        for _, v in pairs({ "Right Arm", "Left Arm", "Right Leg", "Left Leg", "Head", "Torso" }) do
            local v46 = Victim:FindFirstChild(v);

            if v46 then
                local v47 = u5._maid:give(script_vfx.Trailstuf:Clone());

                for _, child in pairs(v47:GetChildren()) do
                    child.Parent = v46;
                    u5._maid:give(child);
                end;
            end;
        end;

        v12:AddFrameEvent(function() -- Line: 437
            -- upvalues: cloudCAM (ref), u45 (copy)
            for _, descendant in pairs(cloudCAM:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            for _, descendant in pairs(u45:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            for _, descendant in ipairs(u45:GetDescendants()) do
                if descendant:IsA("Beam") then
                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.5), {
                        Brightness = 0
                    }):Play();
                end;
            end;

            for _, descendant in pairs(u45.cloud:GetDescendants()) do
                if descendant:IsA("Beam") then
                    descendant.Enabled = false;
                end;
            end;
        end, 132);
        v12:AddFrameEvent(function() -- Line: 469
            -- upvalues: cloudCAM (ref)
            for _, descendant in pairs(cloudCAM:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;
        end, 154);
        v12:AddFrameEvent(function() -- Line: 481
            -- upvalues: u43 (ref), Able (ref), u13 (ref), u14 (ref), u15 (ref)
            for _, descendant in pairs(u43:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;

            task.wait(0.3);
            Able({
                On = false,
                FX = u13
            });
            Able({
                On = false,
                FX = u14
            });
            Able({
                On = false,
                FX = u15
            });
        end, 189);
        v12:AddFrameEvent(function() -- Line: 496
            -- upvalues: u11 (copy), Able (ref), u13 (ref), u14 (ref), u15 (ref)
            shared.vfx.emit(u11.Windinside_Assembly.Meshtest.Windduration1);
            Able({
                On = true,
                FX = u13
            });
            Able({
                On = true,
                FX = u14
            });
            Able({
                On = true,
                FX = u15
            });
        end, 253);
        v12:AddFrameEvent(function() -- Line: 507
            -- upvalues: cloudCAM (ref), u11 (copy)
            for _, descendant in pairs(cloudCAM:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = true;
                end;
            end;

            for _, descendant in pairs(u11.vfx.Windinside:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;
        end, 326);
        v12:AddFrameEvent(function() -- Line: 525
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref), Char (ref), Camera2 (ref), Victim (ref)
            local v48 = QuickFX({
                FX = script_vfx.Impact,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Impact:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v48:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            task.spawn(function() -- Line: 533
                -- upvalues: Char (ref), Camera2 (ref), Victim (ref)
                shared.repfire({
                    Effect = "JustMod",
                    Mod = "ConquestClient",
                    Event = "FirstBuild",
                    Char = Char,
                    Camera = Camera2,
                    Victim = Victim
                });
            end);
        end, 410);
        v12:AddFrameEvent(function() -- Line: 550
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref), Char (ref), Camera2 (ref), Victim (ref)
            local v49 = QuickFX({
                FX = script_vfx.Impact2,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Impact2:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v49:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            task.spawn(function() -- Line: 558
                -- upvalues: Char (ref), Camera2 (ref), Victim (ref)
                shared.repfire({
                    Effect = "JustMod",
                    Mod = "ConquestClient",
                    Event = "SecondBuild",
                    Char = Char,
                    Camera = Camera2,
                    Victim = Victim
                });
            end);
        end, 444);
        v12:AddFrameEvent(function() -- Line: 572
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref), Char (ref), Camera2 (ref), Victim (ref)
            local v50 = QuickFX({
                FX = script_vfx.Impact3,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Impact3:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v50:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;

            task.spawn(function() -- Line: 580
                -- upvalues: Char (ref), Camera2 (ref), Victim (ref)
                shared.repfire({
                    Effect = "JustMod",
                    Mod = "ConquestClient",
                    Event = "ThirdBuild",
                    Char = Char,
                    Camera = Camera2,
                    Victim = Victim
                });
            end);
        end, 463);
        v12:AddFrameEvent(function() -- Line: 594
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref)
            local v51 = QuickFX({
                FX = script_vfx.Impact4,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Impact4:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v51:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;
        end, 478);
        v12:AddFrameEvent(function() -- Line: 605
            -- upvalues: cloudCAM (ref)
            for _, descendant in pairs(cloudCAM:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false;
                end;
            end;
        end, 486);
        v12:AddFrameEvent(function() -- Line: 615
            -- upvalues: QuickFX (ref), script_vfx (ref), u5 (ref), PrimaryPart (ref)
            local v52 = QuickFX({
                FX = script_vfx.Impact5,
                Maid = u5._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.Impact5:GetAttribute("Offset"):Inverse()
            });

            for _, descendant in pairs(v52:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant:Emit(descendant:GetAttribute("EmitCount"));
                end;
            end;
        end, 498);
    end);
    wait(10);

    if not u6 then
        u6 = true;
        u5._maid:doCleaning();
    end;
end;

function v1.FallEvent(p53) -- Line: 666
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), VFXCoreEmitter (copy), PlayTween (copy), PlayMesh (copy), dtwait (copy), Random_new_ret (copy)
    local Data = p53.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local Victim = Data.Victim;
    local u54 = setmetatable({}, u2);
    u54._maid = Maid.new();
    local u55 = false;

    local function _() -- Line: 682
        -- upvalues: u55 (ref), u54 (copy)
        if not u55 then
            u55 = true;
            u54._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 689
        -- upvalues: u55 (ref), u54 (copy)
        if not u55 then
            u55 = true;
            u54._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 695, Name: FirstEvent
        -- upvalues: u54 (copy), script_vfx (ref), EFP (ref), PrimaryPart (copy), VFXCoreEmitter (ref), PlayTween (ref), PlayMesh (ref), Victim (copy), dtwait (ref), Random_new_ret (ref)
        local v56 = u54._maid:give(script_vfx["Conquest MeshEmitter"]:Clone());
        v56.Parent = EFP;
        v56:PivotTo(PrimaryPart.CFrame * v56:GetAttribute("Offset"):Inverse());
        local v57 = VFXCoreEmitter.new(v56);
        v57:StopTime();
        v57:Play();
        PlayTween(v56["bc flat speedlines"].speedline["top layer"], {
            Time = 2,
            EasingStyle = "Linear",
            Goal = {
                Transparency = NumberSequence.new(1)
            }
        });
        PlayTween(v56["bc flat speedlines"].speedline["beam bg"], {
            Time = 2,
            EasingStyle = "Linear",
            Goal = {
                Transparency = NumberSequence.new(1)
            }
        });
        v57:SetTime(5.333333333333333);
        local v58 = u54._maid:give(script_vfx.moon.Ring3:Clone());
        v58:ScaleTo(2);
        local _, u59, _ = PrimaryPart.CFrame:ToOrientation();
        PlayMesh({
            T = 0,
            EndT = 1,
            Model = v58,
            Anchor = CFrame.new(Victim.Torso.Position) * CFrame.Angles(0, u59, 0) * CFrame.Angles(1.0471975511965976, 0, 0) * CFrame.new(0, -100, 0),
            Info = TweenInfo.new(2.9, Enum.EasingStyle.Exponential)
        });
        task.spawn(function() -- Line: 715
            -- upvalues: u54 (ref), script_vfx (ref), PrimaryPart (ref), PlayMesh (ref), Victim (ref), dtwait (ref)
            local v60 = tick();
            local v61 = 0;

            while tick() - v60 < 5 do
                v61 = v61 + 1;

                if v61 % 2 == 0 then
                    local v62 = u54._maid:give(script_vfx.moon.Ring:Clone());
                    v62:ScaleTo(1);
                    local _, v63, _ = PrimaryPart.CFrame:ToOrientation();
                    PlayMesh({
                        T = 0.5,
                        EndT = 1,
                        Model = v62,
                        Anchor = CFrame.new(Victim.Torso.Position) * CFrame.Angles(0, v63, 0) * CFrame.Angles(1.0471975511965976, 0, 0) * CFrame.new(0, -100, 0),
                        Info = TweenInfo.new(0.9, Enum.EasingStyle.Exponential)
                    });
                end;

                if v61 % 4 == 0 then
                    local v64 = u54._maid:give(script_vfx.moon.Ring2:Clone());
                    v64:ScaleTo(0.5);
                    local _, v65, _ = PrimaryPart.CFrame:ToOrientation();
                    PlayMesh({
                        T = 0.5,
                        EndT = 1,
                        Model = v64,
                        Anchor = CFrame.new(Victim.Torso.Position) * CFrame.Angles(0, v65, 0) * CFrame.Angles(1.0471975511965976, 0, 0) * CFrame.new(0, -200, 0),
                        Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
                    });
                end;

                dtwait(0.15);
            end;
        end);
        task.spawn(function() -- Line: 741
            -- upvalues: u54 (ref), script_vfx (ref), EFP (ref), Victim (ref), u59 (copy), Random_new_ret (ref), dtwait (ref)
            local v66 = u54._maid:give(script_vfx.moon.okkk:Clone());
            v66.Parent = EFP;

            for _, descendant in pairs(v66:GetDescendants()) do
                if descendant:IsA("Beam") then
                    descendant.TextureSpeed = descendant.TextureSpeed * 3;
                end;
            end;

            game.Debris:AddItem(v66, 4);
            local v67 = tick();
            local v68 = u54._maid:give(script_vfx.moon.Start2:Clone());
            local v69 = nil;

            while tick() - v67 < 3.5 do
                if tick() - v67 < 3 then
                    v68:PivotTo(CFrame.new(Victim.Torso.Position) * CFrame.Angles(0, u59, 0) * CFrame.Angles(1.0471975511965976, 0, 0) * CFrame.new(0, 10, 0) * CFrame.Angles(0, 0, 1.5707963267948966) * CFrame.Angles(Random_new_ret:NextNumber(-4, 4), 0, 0));
                    v66:PivotTo(CFrame.new(Victim.Torso.Position) * CFrame.Angles(0, u59, 0) * CFrame.Angles(1.0471975511965976, 0, 0) * CFrame.new(0, 10, 0) * CFrame.Angles(1.5707963267948966, 0, 0));
                else
                    if not v69 then
                        v69 = CFrame.new(Victim.Torso.Position);
                        game.Debris:AddItem(v68, 2);
                    end;

                    v68:PivotTo(CFrame.new(v69.Position) * CFrame.Angles(0, u59, 0) * CFrame.Angles(1.0471975511965976, 0, 0) * CFrame.new(0, 10, 0) * CFrame.Angles(0, 0, 1.5707963267948966) * CFrame.Angles(Random_new_ret:NextNumber(-4, 4), 0, 0));
                end;

                v68:ScaleTo(Random_new_ret:NextNumber(1.9, 2.1));
                dtwait(0.001);
            end;
        end);
    end);
    wait(10);

    if not u55 then
        u55 = true;
        u54._maid:doCleaning();
    end;
end;

function v1.FirstBuild(p70) -- Line: 790
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), Crater (copy)
    local Data = p70.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local _ = Data.Victim;
    local u71 = setmetatable({}, u2);
    u71._maid = Maid.new();
    local u72 = false;

    local function _() -- Line: 806
        -- upvalues: u72 (ref), u71 (copy)
        if not u72 then
            u72 = true;
            u71._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 813
        -- upvalues: u72 (ref), u71 (copy)
        if not u72 then
            u72 = true;
            u71._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 819, Name: FirstBuild
        -- upvalues: QuickFX (ref), script_vfx (ref), PrimaryPart (copy), u71 (copy), PlayAttachment (ref), Crater (ref)
        task.wait(0.5);
        PlayAttachment((QuickFX({
            FX = script_vfx.moon.FirstBuild,
            Anchor = PrimaryPart.CFrame * script_vfx.moon.FirstBuild:GetAttribute("Offset"):Inverse(),
            Maid = u71._maid
        })));
        Crater.FlyingRocks({
            Direction = "Forward",
            Amount = 7,
            MinSize = Vector3.new(2.45, 2.45, 2.45),
            MaxSize = Vector3.new(5.6, 5.6, 5.6),
            SpeedMin = 154,
            SpeedMax = 311.5,
            SpreadAngle = 43,
            Lifetime = 2,
            Drag = 0.2,
            Bounciness = 0.5,
            Friction = 0.4,
            MaxBounces = 2,
            HardLifetime = 6,
            MinSpeed = 5,
            FadeTime = 0.5,
            LandSide = "up",
            Origin = script_vfx.moon.FirstBuild:GetPivot() * CFrame.new(10, 0, 0),
            Gravity = workspace.Gravity * 0.1,
            Parent = workspace:FindFirstChild("Thrown"),

            done = function(p73) -- Line: 850, Name: done
                -- upvalues: QuickFX (ref), script_vfx (ref), u71 (ref), PlayAttachment (ref)
                PlayAttachment((QuickFX({
                    FX = script_vfx.moon.SmokeBoom,
                    Maid = u71._maid,
                    Anchor = p73
                })));
            end
        });
    end);
    wait(10);

    if not u72 then
        u72 = true;
        u71._maid:doCleaning();
    end;
end;

function v1.SecondBuild(p74) -- Line: 867
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), Crater (copy)
    local Data = p74.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local _ = Data.Victim;
    task.wait(0.5);
    local u75 = setmetatable({}, u2);
    u75._maid = Maid.new();
    local u76 = false;

    local function _() -- Line: 884
        -- upvalues: u76 (ref), u75 (copy)
        if not u76 then
            u76 = true;
            u75._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 891
        -- upvalues: u76 (ref), u75 (copy)
        if not u76 then
            u76 = true;
            u75._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 897, Name: SecondBuild
        -- upvalues: QuickFX (ref), script_vfx (ref), PrimaryPart (copy), u75 (copy), PlayAttachment (ref), Crater (ref)
        PlayAttachment((QuickFX({
            FX = script_vfx.moon.SecondBuild,
            Anchor = PrimaryPart.CFrame * script_vfx.moon.SecondBuild:GetAttribute("Offset"):Inverse(),
            Maid = u75._maid
        })));
        Crater.FlyingRocks({
            Direction = "Forward",
            Amount = 7,
            MinSize = Vector3.new(2.45, 2.45, 2.45),
            MaxSize = Vector3.new(5.6, 5.6, 5.6),
            SpeedMin = 154,
            SpeedMax = 311.5,
            SpreadAngle = 43,
            Lifetime = 2,
            Drag = 0.2,
            Bounciness = 0.5,
            Friction = 0.4,
            MaxBounces = 2,
            HardLifetime = 6,
            MinSpeed = 5,
            FadeTime = 0.5,
            LandSide = "up",
            Origin = script_vfx.moon.SecondBuild:GetPivot() * CFrame.new(10, 0, 0),
            Gravity = workspace.Gravity * 0.1,
            Parent = workspace:FindFirstChild("Thrown"),

            done = function(p77) -- Line: 927, Name: done
                -- upvalues: QuickFX (ref), script_vfx (ref), u75 (ref), PlayAttachment (ref)
                PlayAttachment((QuickFX({
                    FX = script_vfx.moon.SmokeBoom,
                    Maid = u75._maid,
                    Anchor = p77
                })));
            end
        });
    end);
    wait(10);

    if not u76 then
        u76 = true;
        u75._maid:doCleaning();
    end;
end;

function v1.ThirdBuild(p78) -- Line: 944
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), LifeScale (copy), PlayAttachment (copy), Crater (copy), PlayMesh (copy), Camera (copy), Random_new_ret (copy), dtwait (copy)
    local Data = p78.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local Victim = Data.Victim;
    task.wait(1);
    local u79 = setmetatable({}, u2);
    u79._maid = Maid.new();
    local u80 = false;
    local u81 = nil;

    local function _() -- Line: 962
        -- upvalues: u80 (ref), u79 (copy), u81 (ref)
        if not u80 then
            u80 = true;
            u79._maid:doCleaning();

            if u81 then
                workspace.Gravity = u81;
                u81 = nil;
            end;
        end;
    end;

    task.delay(15, function() -- Line: 973
        -- upvalues: u80 (ref), u79 (copy), u81 (ref)
        if not u80 then
            u80 = true;
            u79._maid:doCleaning();

            if u81 then
                workspace.Gravity = u81;
                u81 = nil;
            end;
        end;
    end);
    task.spawn(function() -- Line: 979, Name: ThirdBuild
        -- upvalues: QuickFX (ref), script_vfx (ref), PrimaryPart (copy), u79 (copy), LifeScale (ref), PlayAttachment (ref), u81 (ref), Crater (ref), PlayMesh (ref), Victim (copy), Camera (ref), Random_new_ret (ref), dtwait (ref)
        local v82 = QuickFX({
            FX = script_vfx.moon.ThirdBuild,
            Anchor = PrimaryPart.CFrame * script_vfx.moon.ThirdBuild:GetAttribute("Offset"):Inverse(),
            Maid = u79._maid
        });
        LifeScale({
            Scale = 3,
            FX = v82
        });
        PlayAttachment(v82);
        u81 = workspace.Gravity;
        workspace.Gravity = workspace.Gravity * 0.1;
        Crater.FlyingRocks({
            Direction = "Forward",
            Amount = 7,
            MinSize = Vector3.new(2.45, 2.45, 2.45),
            MaxSize = Vector3.new(5.6, 5.6, 5.6),
            SpeedMin = 154,
            SpeedMax = 311.5,
            SpreadAngle = 43,
            Lifetime = 2,
            Drag = 0.2,
            Bounciness = 0.5,
            Friction = 0.4,
            MaxBounces = 2,
            HardLifetime = 6,
            MinSpeed = 5,
            FadeTime = 0.5,
            LandSide = "up",
            Origin = v82:GetPivot() * CFrame.new(10, 0, 0) * CFrame.Angles(0, 0, 0),
            Gravity = workspace.Gravity * 0.1,
            Parent = workspace:FindFirstChild("Thrown")
        });
        task.spawn(function() -- Line: 1021
            -- upvalues: u79 (ref), script_vfx (ref), PrimaryPart (ref), PlayMesh (ref), Victim (ref), Camera (ref), Random_new_ret (ref), dtwait (ref)
            local v83 = tick();
            local v84 = 0;

            while tick() - v83 < 1.5 do
                v84 = v84 + 1;

                if tick() - v83 > 0.3 and v84 % 6 == 0 then
                    local v85 = u79._maid:give(script_vfx.moon.Wind:Clone());
                    v85:ScaleTo(1);
                    local _, _, _ = PrimaryPart.CFrame:ToOrientation();
                    PlayMesh({
                        EndT = 1,
                        Model = v85,
                        Anchor = CFrame.new(Victim.Torso.Position, Camera.CFrame.Position) * CFrame.Angles(0, 0, 0) * CFrame.Angles(0, -1.5707963267948966, 0) * CFrame.Angles(Random_new_ret:NextNumber(-4, 4), 0, 0),
                        Info = TweenInfo.new(0.9, Enum.EasingStyle.Exponential)
                    });
                end;

                dtwait(0.01);
            end;
        end);
    end);
    wait(10);

    if not u80 then
        u80 = true;
        u79._maid:doCleaning();

        if u81 then
            workspace.Gravity = u81;
            u81 = nil;
        end;
    end;
end;

function v1.LandEvent(p86) -- Line: 1049
    -- upvalues: u2 (copy), Maid (copy), u3 (copy), MechCache (copy), script_vfx (copy), EFP (copy), VFXCoreEmitter (copy), PlayAttachment (copy), Crater (copy), QuickFX (copy)
    local Data = p86.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Data.Victim;
    local Camera2 = Data.Camera;
    local u87 = setmetatable({}, u2);
    u87._maid = Maid.new();
    local u88 = false;

    local function _() -- Line: 1065
        -- upvalues: u88 (ref), u87 (copy)
        if not u88 then
            u88 = true;
            u87._maid:doCleaning();
        end;
    end;

    task.delay(25, function() -- Line: 1072
        -- upvalues: u88 (ref), u87 (copy)
        if not u88 then
            u88 = true;
            u87._maid:doCleaning();
        end;
    end);

    local function cancontinue() -- Line: 1077
        return true;
    end;

    task.spawn(function() -- Line: 1081, Name: LandEvent
        -- upvalues: u3 (ref), u87 (copy), MechCache (ref), PrimaryPart (copy), script_vfx (ref), EFP (ref), VFXCoreEmitter (ref), Camera2 (copy), PlayAttachment (ref), Crater (ref), Char (copy), QuickFX (ref)
        local function ImpactFrames(p89, p90) -- Line: 1082
            -- upvalues: u3 (ref), u87 (ref)
            for i, v in pairs(u3) do
                if tostring(p89) == tostring(v) and v.Parent then
                    u87.Impact = v;
                    table.remove(u3, i);
                    break;
                end;
            end;

            local Impact = u87.Impact;

            if not Impact then
                return;
            end;

            local u91 = 1;
            local u92 = nil;
            local u93 = nil;
            u93 = shared.loop(function() -- Line: 1107
                -- upvalues: Impact (copy), u91 (ref), u93 (ref), u92 (ref)
                local v94 = Impact:FindFirstChild((tostring(u91)));

                if not (v94 and (v94 ~= nil and v94.Parent)) then
                    for _, child in pairs(Impact:GetChildren()) do
                        child:Destroy();
                    end;

                    return u93();
                end;

                u91 = u91 + 1;
                v94.Visible = true;
                v94.Size = UDim2.new(1, 0, 1, 0);

                if u92 then
                    u92:Destroy();
                end;

                u92 = v94;
            end, 60);
        end;

        local u95 = MechCache.Get(PrimaryPart);
        local v96 = u87._maid:give(script_vfx["cutscene2 MeshEmitter"]:Clone());
        v96.Parent = EFP;
        v96:PivotTo(PrimaryPart.CFrame * v96:GetAttribute("Offset"):Inverse());
        local v97 = VFXCoreEmitter.new(v96);
        v97:StopTime();
        v97:Play();
        v97:AssignExternal("Lighting", game.Lighting);
        v97:AddFrameEvent(function() -- Line: 1141
            -- upvalues: u87 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref), Camera2 (ref), PlayAttachment (ref)
            local v98 = u87._maid:give(script_vfx.Bg:Clone());
            v98:PivotTo(PrimaryPart.CFrame * v98:GetAttribute("Offset"):Inverse());
            v98.Parent = EFP;
            shared.vfx.emit(v98);
            u87._maid:give(script_vfx.Beam:Clone()).Parent = Camera2.camera;
            local v99 = u87._maid:give(script_vfx.ScreenEffectFall:Clone());
            v99:PivotTo(PrimaryPart.CFrame * v99:GetAttribute("Offset"):Inverse());
            v99.Parent = EFP;
            PlayAttachment(v99);
        end, 1);
        v97:AddFrameEvent(function() -- Line: 1161
            -- upvalues: u87 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v100 = u87._maid:give(script_vfx.ScreenEffect:Clone());
            v100:PivotTo(PrimaryPart.CFrame * v100:GetAttribute("Offset"):Inverse());
            v100.Parent = EFP;
            shared.vfx.emit(v100);
        end, 24);
        v97:AddFrameEvent(function() -- Line: 1169
            -- upvalues: u87 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local LocalPlayer = game.Players.LocalPlayer;

            if LocalPlayer:GetAttribute("S_FastMode") == true or (LocalPlayer:GetAttribute("S_PotatoMode") == true or shared.ismobile) then
                local v101 = u87._maid:give(script_vfx.CloudFx_Fast:Clone());
                v101:PivotTo(PrimaryPart.CFrame * v101:GetAttribute("Offset"):Inverse());
                v101.Parent = EFP;
                shared.vfx.emit(v101);

                return;
            end;

            local v102 = u87._maid:give(script_vfx.CloudFx:Clone());
            v102:PivotTo(PrimaryPart.CFrame * v102:GetAttribute("Offset"):Inverse());
            v102.Parent = EFP;
            shared.vfx.emit(v102);
        end, 181);
        v97:AddFrameEvent(function() -- Line: 1191
            -- upvalues: u87 (ref), script_vfx (ref), u95 (copy)
            local v103 = u87._maid:give(script_vfx.Jet:Clone());
            v103.Parent = u95["Jetpack.Main"];
            local v104 = u87._maid:give(script_vfx.Fall:Clone());
            v104.Parent = u95.Head;
            shared.vfx.emit(v103, v104);
        end, 194);
        v97:AddFrameEvent(function() -- Line: 1200
            -- upvalues: u87 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v105 = u87._maid:give(script_vfx.Fly:Clone());
            v105:PivotTo(PrimaryPart.CFrame * v105:GetAttribute("Offset"):Inverse());
            v105.Parent = EFP;
            shared.vfx.emit(v105);
        end, 233);
        v97:AddFrameEvent(function() -- Line: 1213
            -- upvalues: u87 (ref), script_vfx (ref), EFP (ref), PrimaryPart (ref)
            local v106 = u87._maid:give(script_vfx.Fall2:Clone());
            v106.Parent = EFP;
            v106:PivotTo(PrimaryPart.CFrame * v106:GetAttribute("Offset"):Inverse());
            shared.vfx.emit(v106);
        end, 330);
        v97:AddFrameEvent(function() -- Line: 1221
            -- upvalues: u87 (ref), script_vfx (ref), Camera2 (ref)
            u87._maid:give(script_vfx.Beam:Clone()).Parent = Camera2.camera;
        end, 334);
        v97:AddFrameEvent(function() -- Line: 1228
            -- upvalues: u87 (ref), script_vfx (ref), EFP (ref), PrimaryPart (ref), Crater (ref), Char (ref)
            local v107 = u87._maid:give(script_vfx.City:Clone());
            v107.Parent = EFP;
            v107:PivotTo(PrimaryPart.CFrame * v107:GetAttribute("Offset"):Inverse());
            shared.vfx.emit(v107);

            for i = 1, 4 do
                Crater.FlyingRocks({
                    Direction = "Forward",
                    Amount = 10,
                    MinSize = Vector3.new(2.45, 2.45, 2.45),
                    MaxSize = Vector3.new(5.6, 5.6, 5.6),
                    SpeedMin = 154,
                    SpeedMax = 311.5,
                    SpreadAngle = 180,
                    Lifetime = 2,
                    Drag = 0.2,
                    Bounciness = 0.5,
                    Friction = 0.4,
                    MaxBounces = 2,
                    HardLifetime = 6,
                    MinSpeed = 5,
                    FadeTime = 0.5,
                    LandSide = "up",
                    Origin = Char.Mech.Position,
                    Gravity = workspace.Gravity * 0.3,
                    Parent = workspace:FindFirstChild("Thrown")
                });
                task.wait(0.5);
                local _ = i;
            end;
        end, 348);
        v97:AddFrameEvent(function() -- Line: 1264
            -- upvalues: ImpactFrames (copy)
            ImpactFrames("Impact");
        end, 358);
        v97:AddFrameEvent(function() -- Line: 1268
            -- upvalues: u87 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v108 = u87._maid:give(script_vfx.stuff.EX1:Clone());

            for _, child in pairs(v108:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;

            v108.Parent = EFP;
            shared.vfx.emit(v108);
        end, 497);
        v97:AddFrameEvent(function() -- Line: 1280
            -- upvalues: QuickFX (ref), script_vfx (ref), u87 (ref), PrimaryPart (ref)
            local v109 = QuickFX({
                FX = script_vfx.stuff.BIG,
                Maid = u87._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.stuff.BIG:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v109);
        end, 498);
        v97:AddFrameEvent(function() -- Line: 1287
            -- upvalues: QuickFX (ref), script_vfx (ref), u87 (ref), PrimaryPart (ref)
            local v110 = QuickFX({
                FX = script_vfx.stuff.firstimpact,
                Maid = u87._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.stuff.firstimpact:GetAttribute("Offset"):Inverse()
            });
            shared.vfx.emit(v110);
        end, 499);
        v97:AddFrameEvent(function() -- Line: 1292
            -- upvalues: u87 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v111 = u87._maid:give(script_vfx.stuff.Last:Clone());

            for _, child in pairs(v111:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;

            v111.Parent = EFP;
            shared.vfx.emit(v111);
        end, 524);
        v97:AddFrameEvent(function() -- Line: 1301
            -- upvalues: u87 (ref), script_vfx (ref), EFP (ref), PrimaryPart (ref)
            local v112 = u87._maid:give(script_vfx.Fx:Clone());
            v112.Parent = EFP;
            v112:PivotTo(PrimaryPart.CFrame * v112:GetAttribute("Offset"):Inverse());
            shared.vfx.emit(v112);
            task.wait(1);
            shared.originallighting();
        end, 551);
    end);
    wait(25);

    if not u88 then
        u88 = true;
        u87._maid:doCleaning();
    end;
end;

function v1.ToppleEvent(p113) -- Line: 1323
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy)
    local Data = p113.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local _ = Data.Victim;
    local u114 = setmetatable({}, u2);
    u114._maid = Maid.new();
    local u115 = false;

    local function _() -- Line: 1339
        -- upvalues: u115 (ref), u114 (copy)
        if not u115 then
            u115 = true;
            u114._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1346
        -- upvalues: u115 (ref), u114 (copy)
        if not u115 then
            u115 = true;
            u114._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1352, Name: ToppleEvent
        -- upvalues: u114 (copy), script_vfx (ref), PrimaryPart (copy), EFP (ref)
        task.spawn(function() -- Line: 1359
            -- upvalues: u114 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            for i = 1, 3 do
                local v116 = u114._maid:give(script_vfx.moon.BigPunch:Clone());
                v116:ScaleTo(i * 2);
                local _ = i;

                for _, child in pairs(v116:GetChildren()) do
                    child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
                end;

                v116.Parent = EFP;
                shared.vfx.emit(v116);
                task.wait(1);
            end;
        end);
    end);
    wait(10);

    if not u115 then
        u115 = true;
        u114._maid:doCleaning();
    end;
end;

function v1.ZoomEvent(p117) -- Line: 1385
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), VFXCoreEmitter (copy), QuickFX (copy), Able (copy), LifeScale (copy), TweenService (copy), PlayAttachment (copy), Crater (copy), Camera (copy), PlayMesh (copy), RaiseZIndex (copy)
    local Data = p117.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local Victim = Data.Victim;
    local u118 = setmetatable({}, u2);
    u118._maid = Maid.new();
    local u119 = false;

    local function _() -- Line: 1401
        -- upvalues: u119 (ref), u118 (copy)
        if not u119 then
            u119 = true;
            u118._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1408
        -- upvalues: u119 (ref), u118 (copy)
        if not u119 then
            u119 = true;
            u118._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1414, Name: ZoomEvent
        -- upvalues: u118 (copy), script_vfx (ref), EFP (ref), PrimaryPart (copy), VFXCoreEmitter (ref), Victim (copy), QuickFX (ref), Able (ref), LifeScale (ref), TweenService (ref), PlayAttachment (ref), Crater (ref), Char (copy), Camera (ref), PlayMesh (ref), RaiseZIndex (ref)
        local v120 = u118._maid:give(script_vfx["cutscene22 MeshEmitter"]:Clone());
        v120.Parent = EFP;
        v120:PivotTo(PrimaryPart.CFrame * v120:GetAttribute("Offset"):Inverse());
        local v121 = VFXCoreEmitter.new(v120);
        v121:StopTime();
        v121:Play();

        if Victim then
            v121:SetTime(6.666666666666667);
        else
            v121:SetTime(8.2);
        end;

        local u122 = QuickFX({
            FX = script_vfx.moon.Glow,
            Maid = u118._maid,
            Anchor = PrimaryPart.CFrame * script_vfx.moon.Glow:GetAttribute("Offset"):Inverse() * CFrame.new(0, -50, 0)
        });
        u122.Attachment.BillboardGui.Enabled = true;
        Able({
            On = true,
            FX = u122
        });
        LifeScale({
            Scale = 0.3,
            FX = u122
        });
        task.delay(0.3, function() -- Line: 1438
            -- upvalues: TweenService (ref), u122 (copy)
            TweenService:Create(u122, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                CFrame = u122:GetPivot() * CFrame.new(0, 500, 0)
            }):Play();
        end);
        task.delay(0.8, function() -- Line: 1442
            -- upvalues: PlayAttachment (ref), u122 (copy)
            PlayAttachment(u122);
        end);

        for _, descendant in pairs(u122:GetDescendants()) do
            if descendant:IsA("ImageLabel") then
                local ImageTransparency = descendant.ImageTransparency;
                descendant.ImageTransparency = 1;
                TweenService:Create(descendant, TweenInfo.new(2.1, Enum.EasingStyle.Sine), {
                    ImageTransparency = ImageTransparency
                }):Play();
            end;
        end;

        Crater.FlyingRocks({
            Direction = "Up",
            Amount = 30,
            MinSize = Vector3.new(4.5499997, 4.5499997, 4.5499997),
            MaxSize = Vector3.new(10.400001, 10.400001, 10.400001),
            SpeedMin = 156,
            SpeedMax = 448.5,
            SpreadAngle = 180,
            Lifetime = 2,
            Drag = 0.2,
            Bounciness = 0.5,
            Friction = 0.4,
            MaxBounces = 2,
            HardLifetime = 6,
            MinSpeed = 5,
            FadeTime = 0.5,
            LandSide = "up",
            Origin = Char.Mech.Position - Vector3.new(0, 100, 0),
            Gravity = workspace.Gravity * 0.2,
            Parent = workspace:FindFirstChild("Thrown")
        });
        task.delay(0.1, function() -- Line: 1482
            -- upvalues: Crater (ref), Camera (ref), script_vfx (ref)
            local v123 = Crater.FlyingRocks({
                Direction = "Back",
                Amount = 16,
                SpeedMin = 250,
                SpeedMax = 500,
                Drag = 1,
                SpreadAngle = 15,
                Origin = Camera.CFrame * CFrame.new(0, 60, -50),
                Template = script_vfx.Cars:GetChildren()[math.random(1, #script_vfx.Cars:GetChildren())],
                Gravity = workspace.Gravity * 0.2
            });
            task.wait(1);

            for _, v in pairs(v123) do
                v:Destroy();
            end;
        end);
        task.delay(1, function() -- Line: 1504
            -- upvalues: Crater (ref), Char (ref), u122 (copy), TweenService (ref), u118 (ref), script_vfx (ref), PlayMesh (ref)
            Crater.FlyingRocks({
                Direction = "Up",
                Amount = 30,
                MinSize = Vector3.new(23.449999, 23.449999, 23.449999),
                MaxSize = Vector3.new(53.600002, 53.600002, 53.600002),
                SpeedMin = 804,
                SpeedMax = 2311.5,
                SpreadAngle = 90,
                Lifetime = 2,
                Drag = 0.2,
                Bounciness = 0.5,
                Friction = 0.4,
                MaxBounces = 2,
                HardLifetime = 6,
                MinSpeed = 5,
                FadeTime = 0.5,
                LandSide = "up",
                Origin = Char.Mech.Position,
                Gravity = workspace.Gravity * 0.2,
                Parent = workspace:FindFirstChild("Thrown")
            });

            for _, descendant in pairs(u122:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                        Size = UDim2.new(0.7, 0, 0.7, 0)
                    }):Play();
                end;
            end;

            local v124 = u118._maid:give(script_vfx.moon.ZoomRing:Clone());
            v124:ScaleTo(1);
            PlayMesh({
                T = 0.5,
                EndT = 1,
                Model = v124,
                Anchor = u122:GetPivot() * CFrame.new(0, -180, 0),
                Info = TweenInfo.new(2.9, Enum.EasingStyle.Exponential)
            });
            task.wait(0.25);

            for _, descendant in pairs(u122:GetDescendants()) do
                if descendant:IsA("ImageLabel") then
                    TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        ImageTransparency = 1
                    }):Play();
                end;
            end;
        end);
        task.wait(0.1);
        local v125 = QuickFX({
            FX = script_vfx.moon.Zoom,
            Maid = u118._maid,
            Anchor = PrimaryPart.CFrame * script_vfx.moon.Zoom:GetAttribute("Offset"):Inverse()
        });
        RaiseZIndex({
            Count = 100,
            FX = v125
        });
        v125:ScaleTo(2);
        v125:PivotTo(v125:GetPivot() * CFrame.new(0, 30, 0));
        PlayAttachment(v125);
        task.delay(0.5, function() -- Line: 1565
            -- upvalues: QuickFX (ref), script_vfx (ref), u118 (ref), PrimaryPart (ref), LifeScale (ref), PlayAttachment (ref)
            local v126 = QuickFX({
                FX = script_vfx.moon.Okkk,
                Maid = u118._maid,
                Anchor = PrimaryPart.CFrame * script_vfx.moon.Zoom:GetAttribute("Offset"):Inverse()
            });
            LifeScale({
                Scale = 7,
                FX = v126
            });
            v126:ScaleTo(200);
            v126:PivotTo(v126:GetPivot() * CFrame.new(0, -30, 0));
            PlayAttachment(v126);
            PlayAttachment(v126);
            PlayAttachment(v126);
        end);

        for _, descendant in pairs(v125:GetDescendants()) do
            if descendant:IsA("ParticleEmitter") then
                TweenService:Create(descendant, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                    TimeScale = 0.1
                }):Play();
            end;
        end;

        task.delay(2, function() -- Line: 1583
            -- upvalues: u118 (ref), TweenService (ref)
            local v127 = u118._maid:give(Instance.new("ScreenGui"));
            v127.IgnoreGuiInset = true;
            local Frame = Instance.new("Frame");
            Frame.Size = UDim2.new(1, 0, 1, 0);
            Frame.BackgroundColor3 = Color3.new(1, 1, 1);
            Frame.Parent = v127;
            v127.Parent = game.Players.LocalPlayer.PlayerGui;
            task.wait(0.8);
            TweenService:Create(Frame, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                BackgroundTransparency = 1
            }):Play();
        end);
    end);
    wait(10);

    if not u119 then
        u119 = true;
        u118._maid:doCleaning();
    end;
end;

function v1.StartupEvent(p128) -- Line: 1606
    -- upvalues: u2 (copy), Maid (copy), PlayTween (copy), Able (copy), TweenService (copy), script_vfx (copy), EFP (copy), MechCache (copy), dtwait (copy), QuickFX (copy), PlayAttachment (copy), LifeScale (copy), RaycastParams_new_ret (copy)
    local Data = p128.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Data.Victim;
    local u129 = setmetatable({}, u2);
    u129._maid = Maid.new();
    local u130 = false;

    local function _() -- Line: 1621
        -- upvalues: u130 (ref), u129 (copy)
        if not u130 then
            u130 = true;
            u129._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1628
        -- upvalues: u130 (ref), u129 (copy)
        if not u130 then
            u130 = true;
            u129._maid:doCleaning();
        end;
    end);
    local bind = Data.bind;
    local u131 = {};
    local u132 = {};
    bind.Destroying:Once(function() -- Line: 1638
        -- upvalues: u131 (copy), PlayTween (ref), u132 (copy), Able (ref), TweenService (ref), u130 (ref), u129 (copy)
        for _, v in pairs(u131) do
            if v:IsA("Trail") then
                PlayTween(v, {
                    Time = 1,
                    EasingStyle = "Sine",
                    Goal = {
                        Transparency = NumberSequence.new(1)
                    }
                });
                game.Debris:AddItem(v, 1);
            end;
        end;

        for _, v in pairs(u132) do
            Able({
                On = false,
                FX = v
            });

            for _, descendant in pairs(v:GetDescendants()) do
                if descendant:IsA("Beam") then
                    descendant.Enabled = false;
                elseif descendant:IsA("BasePart") and descendant.Material == Enum.Material.Neon then
                    TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                        Transparency = 1
                    }):Play();
                end;
            end;
        end;

        if not u130 then
            u130 = true;
            u129._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 1662, Name: StartupEvent
        -- upvalues: Char (copy), u129 (copy), script_vfx (ref), EFP (ref), MechCache (ref), PrimaryPart (copy), bind (copy), u132 (copy), dtwait (ref), Able (ref), TweenService (ref), u131 (copy), PlayTween (ref), QuickFX (ref), PlayAttachment (ref), LifeScale (ref), RaycastParams_new_ret (ref)
        local u133 = 0;

        for _, child in pairs(workspace.Live:GetChildren()) do
            if child:FindFirstChild("Mech") and (child ~= Char and child:FindFirstChild("coqnuestsetartup")) then
                u133 = u133 + 1;
                break;
            end;
        end;

        (function() -- Line: 1675, Name: Boostersss
            -- upvalues: u133 (ref), u129 (ref), script_vfx (ref), EFP (ref), MechCache (ref), PrimaryPart (ref), bind (ref), u132 (ref), dtwait (ref), Able (ref), TweenService (ref)
            if u133 >= 2 then
                return;
            end;

            local u134 = u129._maid:give(script_vfx.boosters:Clone());
            u134.Parent = EFP;
            local v135 = MechCache.Get(PrimaryPart);
            local v136 = {
                ["Foot.L"] = v135["Foot.L"],
                ["Foot.R"] = v135["Foot.R"]
            };

            if not (bind and bind.Parent) then
                return;
            end;

            for _, child in pairs(script_vfx.ats:GetChildren()) do
                local u137 = u129._maid:give(child:Clone());
                u137.Parent = v136[u137.Name];
                u137.Name = "Attachment";
                task.delay(10, function() -- Line: 1700
                    -- upvalues: u137 (copy)
                    if u137 and u137.Parent then
                        u137:Destroy();
                    end;
                end);
            end;

            local u138 = {};

            for _, child in pairs(u134:GetChildren()) do
                local Attribute = child:GetAttribute("Bone");

                if v136[Attribute] then
                    u138[child] = {
                        Offset = child:GetAttribute("Offset"),
                        Bone = v136[Attribute]
                    };
                    table.insert(u132, child);
                end;
            end;

            task.spawn(function() -- Line: 1718
                -- upvalues: bind (ref), u138 (copy), dtwait (ref), u134 (copy)
                local v139 = tick();

                while tick() - v139 < 4 and (bind and bind.Parent) do
                    for i, v in pairs(u138) do
                        if string.match(string.lower(i.Name), "foot") then
                            i:PivotTo(v.Bone.Attachment.WorldCFrame * CFrame.new(0, 0.13, 0) * v.Offset:Inverse());
                        else
                            i:PivotTo(v.Bone.Attachment.WorldCFrame * CFrame.Angles(0, 0, 0) * v.Offset:Inverse());
                        end;
                    end;

                    dtwait(0.01);
                end;

                u134:Destroy();
            end);
            local v140 = {
                ["LowerLeg.L"] = v135["LowerLeg.L"],
                ["LowerLeg.R"] = v135["LowerLeg.R"],
                ["Jetpack.Main"] = v135["Jetpack.Main"]
            };

            for _, child in pairs(script_vfx.BoosterFolder:GetChildren()) do
                local v141 = v140[child.Name];

                if v141 then
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    local u142 = u129._maid:give(child:Clone());
                    u142.Parent = v141;
                    task.delay(10, function() -- Line: 1756
                        -- upvalues: u142 (copy)
                        if u142 and u142.Parent then
                            u142:Destroy();
                        end;
                    end);

                    for _, child2 in pairs(u142:GetChildren()) do
                        if child2:IsA("ParticleEmitter") then
                            child2.LockedToPart = true;
                        end;
                    end;

                    table.insert(u132, u142);
                end;
            end;

            task.delay(3, function() -- Line: 1770
                -- upvalues: bind (ref), u132 (ref), Able (ref), TweenService (ref)
                if not (bind and bind.Parent) then
                    return;
                end;

                for _, v in pairs(u132) do
                    Able({
                        On = false,
                        FX = v
                    });

                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("BasePart") and descendant.Material == Enum.Material.Neon then
                            TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                end;
            end);
        end)();

        if not (bind and bind.Parent) then
            return;
        end;

        local function Trails() -- Line: 1794
            -- upvalues: u133 (ref), Char (ref), MechCache (ref), script_vfx (ref), u129 (ref), u131 (ref), PlayTween (ref)
            if u133 >= 2 then
                return;
            end;

            local _ = Char.Mech;
            local v143 = MechCache.Get(Char);

            for _, child in pairs(script_vfx.Trails:GetChildren()) do
                local v144 = v143[child.Name];

                if v144 then
                    local u145 = u129._maid:give(child:Clone());
                    task.delay(10, function() -- Line: 1806
                        -- upvalues: u145 (copy)
                        if u145 and u145.Parent then
                            u145:Destroy();
                        end;
                    end);

                    for _, child2 in pairs(u145:GetChildren()) do
                        child2.Parent = v144;
                        task.delay(10, function() -- Line: 1815
                            -- upvalues: child2 (copy)
                            if child2 and child2.Parent then
                                child2:Destroy();
                            end;
                        end);
                        table.insert(u131, child2);
                    end;
                end;
            end;

            task.delay(2, function() -- Line: 1825
                -- upvalues: u131 (ref), PlayTween (ref)
                for _, v in pairs(u131) do
                    if v:IsA("Trail") then
                        PlayTween(v, {
                            Time = 1,
                            EasingStyle = "Sine",
                            Goal = {
                                Transparency = NumberSequence.new(1)
                            }
                        });
                        game.Debris:AddItem(v, 1);
                    end;
                end;
            end);
        end;

        task.delay(0.3, function() -- Line: 1838
            -- upvalues: bind (ref), u133 (ref), QuickFX (ref), script_vfx (ref), u129 (ref), PrimaryPart (ref), PlayAttachment (ref)
            if not (bind and bind.Parent) then
                return;
            end;

            if u133 ~= 0 then
                return;
            end;

            PlayAttachment((QuickFX({
                FX = script_vfx.Float,
                Maid = u129._maid,
                Anchor = PrimaryPart.CFrame * CFrame.Angles(0.7853981633974483, 0, 0)
            })));
        end);
        task.spawn(function() -- Line: 1854
            -- upvalues: u133 (ref), bind (ref), QuickFX (ref), script_vfx (ref), u129 (ref), PrimaryPart (ref), PlayAttachment (ref), LifeScale (ref)
            if u133 ~= 0 then
                return;
            end;

            if not (bind and bind.Parent) then
                return;
            end;

            local v146 = QuickFX({
                FX = script_vfx.ez.Float,
                Maid = u129._maid,
                Anchor = PrimaryPart.CFrame * CFrame.Angles(0.7853981633974483, 0, 0)
            });

            for _, descendant in pairs(v146:GetDescendants()) do
                if descendant:IsA("ObjectValue") then
                    if not (bind and bind.Parent) then
                        return;
                    end;

                    local Attribute = descendant:GetAttribute("EmitDuration");
                    local Attribute2 = descendant:GetAttribute("Lifetime");

                    if Attribute then
                        descendant:SetAttribute("EmitDuration", Attribute * 5);
                        descendant:SetAttribute("Lifetime", NumberRange.new(Attribute2.Min * 1, Attribute2.Max * 1));
                    end;
                end;
            end;

            task.wait(0.9);

            if not (bind and bind.Parent) then
                return;
            end;

            PlayAttachment(v146);
            local v147 = tick();

            while tick() - v147 < 1.5 and (bind and bind.Parent) do
                v146:PivotTo(PrimaryPart:GetPivot() * CFrame.Angles(1.5707963267948966, 0, 0));
                game:GetService("RunService").RenderStepped:Wait();
            end;

            if not (bind and bind.Parent) then
                return;
            end;

            local v148, v149, v150 = PrimaryPart.CFrame:ToOrientation();
            local v151 = QuickFX({
                FX = script_vfx.LastJump,
                Maid = u129._maid,
                Anchor = CFrame.new(PrimaryPart.Position) * CFrame.Angles(v148, v149, v150)
            });
            LifeScale({
                Scale = 2,
                FX = v151
            });
            PlayAttachment(v151);
        end);
        Trails();
        task.wait(0.2);

        if not (bind and bind.Parent) then
            return;
        end;

        local v152 = game.Workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);

        if v152 then
            local v153, v154, v155 = PrimaryPart.CFrame:ToOrientation();
            local v156 = QuickFX({
                FX = script_vfx.Step,
                Maid = u129._maid,
                Anchor = CFrame.new(v152.Position + Vector3.new(0, 0.2, 0)) * CFrame.Angles(v153, v154, v155)
            });
            LifeScale({
                Scale = 2,
                FX = v156
            });
            PlayAttachment(v156, nil, {
                Decrease = u133 ~= 0 and 2 or false
            });
        end;
    end);
    wait(10);

    if not u130 then
        u130 = true;
        u129._maid:doCleaning();
    end;
end;

function v1.DashEvent(p157) -- Line: 1946
    -- upvalues: u2 (copy), Maid (copy), Able (copy), QuickWeld (copy), script_vfx (copy), RaiseZIndex (copy)
    local Data = p157.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local _ = Data.Victim;
    local u158 = setmetatable({}, u2);
    u158._maid = Maid.new();
    local u159 = false;

    local function _() -- Line: 1962
        -- upvalues: u159 (ref), u158 (copy)
        if not u159 then
            u159 = true;
            u158._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 1969
        -- upvalues: u159 (ref), u158 (copy)
        if not u159 then
            u159 = true;
            u158._maid:doCleaning();
        end;
    end);
    local u160 = nil;
    local u161 = nil;
    Data.bind.Destroying:Once(function() -- Line: 1975
        -- upvalues: u160 (ref), Able (ref), u161 (ref)
        if u160 then
            Able({
                On = false,
                FX = u160
            });
        end;

        if u161 then
            Able({
                On = false,
                FX = u161
            });
        end;
    end);
    local LocalPlayer = game.Players.LocalPlayer;
    local u162 = LocalPlayer:GetAttribute("S_FastMode") == true;
    local u163 = LocalPlayer:GetAttribute("S_PotatoMode") == true;
    task.spawn(function() -- Line: 1989, Name: DashEvent
        -- upvalues: QuickWeld (ref), script_vfx (ref), u158 (copy), PrimaryPart (copy), u160 (ref), u161 (ref), u162 (copy), u163 (copy), Data (ref), RaiseZIndex (ref), Able (ref)
        local u164 = QuickWeld({
            FX = script_vfx.Forward,
            Maid = u158._maid,
            P = PrimaryPart,
            C0 = CFrame.new(0, 15, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
        });
        local u165 = QuickWeld({
            FX = script_vfx.Drag,
            Maid = u158._maid,
            P = PrimaryPart,
            C0 = CFrame.new(0, 12, 1)
        });
        u160 = u164;
        u161 = u165;

        if shared.ismobile or (u162 or u163) then
            for _, descendant in pairs(u165:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    descendant.Rate = descendant.Rate * 0.3;
                end;
            end;
        end;

        if not (Data.bind and Data.bind.Parent) then
            return;
        end;

        RaiseZIndex({
            Count = 3,
            FX = u165
        });
        u165:ScaleTo(3);
        Able({
            On = false,
            FX = u165
        });

        if not (Data.bind and Data.bind.Parent) then
            return;
        end;

        Able({
            On = false,
            FX = u164
        });
        task.delay(0.1, function() -- Line: 2017
            -- upvalues: Data (ref), Able (ref), u165 (copy)
            if not (Data.bind and Data.bind.Parent) then
                return;
            end;

            Able({
                On = true,
                FX = u165
            });
        end);
        task.delay(1.35, function() -- Line: 2024
            -- upvalues: Data (ref), Able (ref), u164 (copy), u165 (copy)
            if not (Data.bind and Data.bind.Parent) then
                return;
            end;

            Able({
                On = false,
                FX = u164
            });
            Able({
                On = false,
                FX = u165
            });
        end);
    end);
    wait(10);

    if not u159 then
        u159 = true;
        u158._maid:doCleaning();
    end;
end;

function v1.DashEndEvent(p166) -- Line: 2043
    -- upvalues: u2 (copy), Maid (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy), Crater (copy), EFP (copy), Able (copy)
    local Data = p166.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local Victim = Data.Victim;
    local u167 = setmetatable({}, u2);
    u167._maid = Maid.new();
    local u168 = false;

    local function _() -- Line: 2059
        -- upvalues: u168 (ref), u167 (copy)
        if not u168 then
            u168 = true;
            u167._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2066
        -- upvalues: u168 (ref), u167 (copy)
        if not u168 then
            u168 = true;
            u167._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2072, Name: DashEndEvent
        -- upvalues: Data (ref), Char (copy), QuickFX (ref), script_vfx (ref), u167 (copy), PrimaryPart (copy), PlayAttachment (ref), Crater (ref), Victim (copy), EFP (ref), u168 (ref), Able (ref)
        if not (Data.bind and Data.bind.Parent) then
            return;
        end;

        local v169 = 0;

        for _, child in pairs(workspace.Live:GetChildren()) do
            if child:FindFirstChild("Mech") and (child ~= Char and child:FindFirstChild("coqnuestsetartup")) then
                v169 = v169 + 1;
                break;
            end;
        end;

        local v170 = QuickFX({
            FX = script_vfx.DashEnd,
            Maid = u167._maid,
            Anchor = PrimaryPart.CFrame * CFrame.new(0, -12, -20) * CFrame.Angles(-1.5707963267948966, 0, 0)
        });
        v170:ScaleTo(3);
        PlayAttachment(v170, nil, {
            Decrease = v169 == 1 and 1.85 or (v169 == 2 and 2.5 or false)
        });
        Crater.FlyingRocks({
            Direction = "Forward",
            MinSize = Vector3.new(2.45, 2.45, 2.45),
            MaxSize = Vector3.new(5.6, 5.6, 5.6),
            SpeedMin = 154,
            SpeedMax = 311.5,
            SpreadAngle = 43,
            Lifetime = 2,
            Drag = 0.2,
            Bounciness = 0.5,
            Friction = 0.4,
            MaxBounces = 2,
            HardLifetime = 6,
            MinSpeed = 5,
            FadeTime = 0.5,
            LandSide = "up",
            Origin = PrimaryPart.CFrame * CFrame.new(0, -7, -10),
            Amount = v169 == 0 and 13 or 5,
            Gravity = workspace.Gravity,
            Parent = workspace:FindFirstChild("Thrown"),

            done = function(p171) -- Line: 2115, Name: done
                -- upvalues: QuickFX (ref), script_vfx (ref), u167 (ref), PlayAttachment (ref)
                PlayAttachment((QuickFX({
                    FX = script_vfx.moon.SmokeBoom,
                    Maid = u167._maid,
                    Anchor = p171
                })));
            end
        });

        if Victim then
            for _, v in pairs({ "Right Arm", "Left Arm", "Right Leg", "Left Leg", "Head", "Torso" }) do
                local v172 = Victim:FindFirstChild(v);

                if v172 then
                    local v173 = u167._maid:give(script_vfx.Trailstuf:Clone());

                    for _, child in pairs(v173:GetChildren()) do
                        child.Parent = v172;
                        u167._maid:give(child);
                    end;
                end;
            end;

            task.spawn(function() -- Line: 2134
                -- upvalues: u167 (ref), script_vfx (ref), EFP (ref), Victim (ref), Data (ref), u168 (ref), Able (ref)
                local v174 = u167._maid:give(script_vfx.VictimWind:Clone());
                v174.Parent = EFP;
                local v175 = tick();
                local Position = Victim.Torso.Position;

                while tick() - v175 < 2 do
                    if not (Data.bind and Data.bind.Parent) then
                        if not u168 then
                            u168 = true;
                            u167._maid:doCleaning();
                        end;

                        break;
                    end;

                    if Position ~= Victim.Torso.Position then
                        v174:PivotTo(CFrame.new(Victim.Torso.Position, Position));
                    end;

                    Position = Victim.Torso.Position;
                    game:GetService("RunService").RenderStepped:Wait();
                end;

                Able({
                    On = false,
                    FX = v174
                });
            end);
        end;
    end);
    wait(10);

    if not u168 then
        u168 = true;
        u167._maid:doCleaning();
    end;
end;

function v1.DoneDashEvent(p176) -- Line: 2169
    -- upvalues: u2 (copy), Maid (copy), RaycastParams_new_ret (copy), QuickFX (copy), script_vfx (copy), PlayAttachment (copy)
    local Data = p176.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local _ = Data.Victim;
    local u177 = setmetatable({}, u2);
    u177._maid = Maid.new();
    local u178 = false;

    local function _() -- Line: 2185
        -- upvalues: u178 (ref), u177 (copy)
        if not u178 then
            u178 = true;
            u177._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2192
        -- upvalues: u178 (ref), u177 (copy)
        if not u178 then
            u178 = true;
            u177._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2198, Name: DoneDashEvent
        -- upvalues: PrimaryPart (copy), RaycastParams_new_ret (ref), QuickFX (ref), script_vfx (ref), u177 (copy), PlayAttachment (ref)
        local v179 = game.Workspace:Raycast(PrimaryPart.CFrame * CFrame.new(0, 0, -5).Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);

        if v179 then
            local _, _, _ = PrimaryPart.CFrame:ToOrientation();
            local v180 = QuickFX({
                FX = script_vfx.DashEnd,
                Maid = u177._maid,
                Anchor = CFrame.new(v179.Position)
            });
            v180:ScaleTo(1);
            PlayAttachment(v180);
        end;
    end);
    wait(10);

    if not u178 then
        u178 = true;
        u177._maid:doCleaning();
    end;
end;

function v1.RunEvent(p181) -- Line: 2220
    -- upvalues: u2 (copy), Maid (copy), RaycastParams_new_ret (copy), QuickFX (copy), script_vfx (copy), Random_new_ret (copy), LifeScale (copy), PlayAttachment (copy)
    local Data = p181.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local _ = Data.Victim;
    local u182 = setmetatable({}, u2);
    u182._maid = Maid.new();
    local u183 = false;

    local function _() -- Line: 2236
        -- upvalues: u183 (ref), u182 (copy)
        if not u183 then
            u183 = true;
            u182._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2243
        -- upvalues: u183 (ref), u182 (copy)
        if not u183 then
            u183 = true;
            u182._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2247, Name: RunEvent
        -- upvalues: PrimaryPart (copy), RaycastParams_new_ret (ref), QuickFX (ref), script_vfx (ref), u182 (copy), Random_new_ret (ref), LifeScale (ref), PlayAttachment (ref)
        local function Step() -- Line: 2250
            -- upvalues: PrimaryPart (ref), RaycastParams_new_ret (ref), QuickFX (ref), script_vfx (ref), u182 (ref), Random_new_ret (ref), LifeScale (ref), PlayAttachment (ref)
            local v184 = game.Workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -50, -14), RaycastParams_new_ret);

            if v184 then
                local v185, v186, v187 = PrimaryPart.CFrame:ToOrientation();
                local v188 = QuickFX({
                    FX = script_vfx.RunStep,
                    Maid = u182._maid,
                    Anchor = CFrame.new(v184.Position + Vector3.new(0, 0.2, 0)) * CFrame.Angles(v185, v186, v187)
                });
                v188:ScaleTo(Random_new_ret:NextNumber(0.8, 0.9));
                LifeScale({
                    Scale = 0.2,
                    FX = v188
                });
                PlayAttachment(v188);
            end;
        end;

        task.wait(0.2);
        Step();
        task.wait(0.2);
        Step();
        task.wait(0.2);
        Step();
        task.wait(0.2);
        Step();
        task.wait(0.2);
        Step();
        task.wait(0.2);
        Step();
        task.wait(0.1);
        Step();
        local v189 = game.Workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -50, -14), RaycastParams_new_ret);

        if v189 then
            local v190, v191, v192 = PrimaryPart.CFrame:ToOrientation();
            local v193 = QuickFX({
                FX = script_vfx.RunStep,
                Maid = u182._maid,
                Anchor = CFrame.new(v189.Position + Vector3.new(0, 0.2, 0)) * CFrame.Angles(v190, v191, v192)
            });
            v193:ScaleTo(3);
            LifeScale({
                Scale = 2,
                FX = v193
            });
            PlayAttachment(v193);
        end;
    end);
    wait(10);

    if not u183 then
        u183 = true;
        u182._maid:doCleaning();
    end;
end;

function v1.JumpEvent(p194) -- Line: 2298
    -- upvalues: u2 (copy), Maid (copy), RaycastParams_new_ret (copy), QuickFX (copy), script_vfx (copy), LifeScale (copy), PlayAttachment (copy), RaiseZIndex (copy), EFP (copy), MechCache (copy), TweenService (copy), Able (copy), PlayMesh (copy), dtwait (copy)
    local Data = p194.Data;
    local PrimaryPart = Data.Char.PrimaryPart;
    local _ = Data.Victim;
    local u195 = setmetatable({}, u2);
    u195._maid = Maid.new();
    local u196 = false;

    local function _() -- Line: 2314
        -- upvalues: u196 (ref), u195 (copy)
        if not u196 then
            u196 = true;
            u195._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2321
        -- upvalues: u196 (ref), u195 (copy)
        if not u196 then
            u196 = true;
            u195._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2325, Name: JumpEvent
        -- upvalues: u195 (copy), PrimaryPart (copy), RaycastParams_new_ret (ref), QuickFX (ref), script_vfx (ref), LifeScale (ref), PlayAttachment (ref), RaiseZIndex (ref), EFP (ref), MechCache (ref), TweenService (ref), Able (ref), PlayMesh (ref), dtwait (ref), u196 (ref)
        local u197 = nil;
        local u198 = nil;
        local u199 = nil;
        (function() -- Line: 2329, Name: Test
            -- upvalues: u195 (ref), PrimaryPart (ref), RaycastParams_new_ret (ref), QuickFX (ref), script_vfx (ref), LifeScale (ref), PlayAttachment (ref), u197 (ref), RaiseZIndex (ref), u198 (ref), u199 (ref), EFP (ref), MechCache (ref), TweenService (ref), Able (ref), PlayMesh (ref), dtwait (ref), u196 (ref)
            local u200 = u195._maid:give(Instance.new("NumberValue"));
            u200.Value = 1;
            task.delay(0.2, function() -- Line: 2335
                -- upvalues: PrimaryPart (ref), RaycastParams_new_ret (ref), QuickFX (ref), script_vfx (ref), u195 (ref), LifeScale (ref), PlayAttachment (ref)
                local v201 = game.Workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -50, -14), RaycastParams_new_ret);

                if v201 then
                    local v202, v203, v204 = PrimaryPart.CFrame:ToOrientation();
                    local v205 = QuickFX({
                        FX = script_vfx.Burn,
                        Maid = u195._maid,
                        Anchor = CFrame.new(v201.Position + Vector3.new(0, 0, 0)) * CFrame.Angles(v202, v203, v204)
                    });
                    v205:ScaleTo(0.5);
                    LifeScale({
                        Scale = 2,
                        FX = v205
                    });
                    PlayAttachment(v205);
                end;
            end);
            local u206 = {};
            u197 = u195._maid:give(script_vfx.Booster3:Clone());
            RaiseZIndex({
                Count = 10,
                FX = u197
            });
            u198 = u195._maid:give(script_vfx.Booster:Clone());
            u199 = u195._maid:give(script_vfx.Booster:Clone());

            if shared.ismobile or (game.Players.LocalPlayer:GetAttribute("S_FastMode") or game.Players.LocalPlayer:GetAttribute("S_PotatoMode")) then
                for _, descendant in pairs(u197:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Rate = descendant.Rate * 0.3;
                    end;
                end;

                for _, descendant in pairs(u198:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Rate = descendant.Rate * 0.3;
                    end;
                end;

                for _, descendant in pairs(u199:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Rate = descendant.Rate * 0.3;
                    end;
                end;
            end;

            table.insert(u206, u198);
            table.insert(u206, u197);
            u197.Parent = EFP;
            u198.Parent = EFP;
            u199.Parent = EFP;
            local u207 = MechCache.Get(PrimaryPart);
            local Waist = u207.Waist;
            local u208 = {};
            local u209 = u195._maid:give(Instance.new("NumberValue"));
            local u210 = u195._maid:give(Instance.new("NumberValue"));
            u195._maid:giveTask(u210.Changed:Connect(function() -- Line: 2387
                -- upvalues: u206 (copy), u210 (copy)
                for _, v in pairs(u206) do
                    if v.Name == "Wind" then
                        v:ScaleTo(u210.Value * 0.7);
                    else
                        v:ScaleTo(u210.Value);
                    end;
                end;
            end));
            u195._maid:giveTask(u209.Changed:Connect(function() -- Line: 2396
                -- upvalues: u206 (copy), u208 (copy), u209 (copy)
                for _, v in pairs(u206) do
                    for _, descendant in pairs(v:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            local v211, v212, v213;

                            if u208[descendant] then
                                v211 = u208[descendant].Speed;
                                v212 = u208[descendant].Lifetime;
                                v213 = u208[descendant].Rate;
                            else
                                v211 = descendant.Speed;
                                v212 = descendant.Lifetime;
                                v213 = descendant.Rate;
                                u208[descendant] = {
                                    Speed = descendant.Speed,
                                    Lifetime = descendant.Lifetime,
                                    Rate = descendant.Rate
                                };
                            end;

                            descendant.Speed = NumberRange.new(v211.Min * u209.Value, v211.Max * u209.Value);
                            descendant.Lifetime = NumberRange.new(v212.Min / u209.Value, v212.Max / u209.Value);
                            descendant.Rate = v213 * u209.Value;
                        end;
                    end;
                end;
            end));
            u209.Value = 1;
            u210.Value = 0.5;
            TweenService:Create(u210, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                Value = 2.8
            }):Play();
            TweenService:Create(u209, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                Value = 2.8
            }):Play();
            local v214 = u195._maid:give(Instance.new("PointLight"));
            v214.Brightness = 1;
            v214.Color = Color3.new(1, 0.501961, 0);
            TweenService:Create(v214, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                Range = 20
            }):Play();
            v214.Parent = Waist;
            game.Debris:AddItem(v214, 3);
            task.delay(1.5, function() -- Line: 2437
                -- upvalues: Able (ref), u197 (ref), u198 (ref), u199 (ref)
                Able({
                    On = false,
                    FX = u197
                });
                Able({
                    On = false,
                    FX = u198
                });
                Able({
                    On = false,
                    FX = u199
                });
            end);
            task.spawn(function() -- Line: 2444
                -- upvalues: u197 (ref), Waist (copy), u198 (ref), u210 (copy), u199 (ref), u206 (copy), u200 (copy), u195 (ref), script_vfx (ref), PlayMesh (ref), u207 (copy), dtwait (ref), u196 (ref)
                local v215 = tick();
                local v216 = 0;

                while tick() - v215 < 3 do
                    v216 = v216 + 1;
                    u197:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -3, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    u198:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -2 + u210.Value, 0) * CFrame.Angles(3.141592653589793, 0, 0));
                    u199:PivotTo(Waist.WorldCFrame * CFrame.new(-4, -2 + u210.Value, 0) * CFrame.Angles(3.141592653589793, 0, 0));

                    for _, v in pairs(u206) do
                        if v.Name == "Wind" then
                            v:PivotTo(v:GetPivot():Lerp(Waist.Parent.WorldCFrame * CFrame.new(-4, -7 * u210.Value, 0) * CFrame.Angles(-1.5707963267948966, 0, 0), u200.Value));
                        end;
                    end;

                    if v216 % 11 == 0 and (tick() - v215 < 1.5 and tick() - v215 > 0.3) then
                        local v217 = u195._maid:give(script_vfx.Balls:Clone());
                        v217:ScaleTo(2);
                        PlayMesh({
                            Model = v217,
                            Anchor = u207.Root.WorldCFrame * CFrame.new(0, 0, 0) * CFrame.Angles(-0.4363323129985824, 0, -1.5707963267948966),
                            Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                        });
                    end;

                    dtwait(0.01);
                end;

                task.wait(6);

                if not u196 then
                    u196 = true;
                    u195._maid:doCleaning();
                end;
            end);
        end)();
    end);
    wait(10);

    if not u196 then
        u196 = true;
        u195._maid:doCleaning();
    end;
end;

function v1.ComebackEvent(p218) -- Line: 2488
    -- upvalues: u2 (copy), Maid (copy), script_vfx (copy), EFP (copy), VFXCoreEmitter (copy), MechCache (copy), PlayAttachment (copy), RaycastParams_new_ret (copy), Crater (copy)
    local Data = p218.Data;
    local Char = Data.Char;
    local PrimaryPart = Char.PrimaryPart;
    local _ = Data.Victim;
    local u219 = setmetatable({}, u2);
    u219._maid = Maid.new();
    local u220 = false;

    local function _() -- Line: 2504
        -- upvalues: u220 (ref), u219 (copy)
        if not u220 then
            u220 = true;
            u219._maid:doCleaning();
        end;
    end;

    task.delay(15, function() -- Line: 2511
        -- upvalues: u220 (ref), u219 (copy)
        if not u220 then
            u220 = true;
            u219._maid:doCleaning();
        end;
    end);
    task.spawn(function() -- Line: 2515, Name: ComebackEvent
        -- upvalues: u219 (copy), script_vfx (ref), Char (copy), EFP (ref), PrimaryPart (copy), VFXCoreEmitter (ref), MechCache (ref), PlayAttachment (ref), RaycastParams_new_ret (ref), Crater (ref)
        local u221 = u219._maid:give(script_vfx["Comeback MeshEmitter"]:Clone());

        if game.Players.LocalPlayer.Character ~= Char.Parent then
            u221.Blur:Destroy();
        end;

        u221.Parent = EFP;
        u221:PivotTo(PrimaryPart.CFrame * u221:GetAttribute("Offset"):Inverse());
        local v222 = VFXCoreEmitter.new(u221);
        v222:StopTime();
        v222:Play();
        shared.vfx.emit(u221.Part_Assembly.vfx.mechFALL);
        local v223 = MechCache.Get(PrimaryPart);
        local v224 = {
            ["LowerLeg.L"] = v223["LowerLeg.L"],
            ["LowerLeg.R"] = v223["LowerLeg.R"],
            ["Jetpack.Main"] = v223["Jetpack.Main"]
        };
        local v225 = nil;

        for _, child in pairs(script_vfx.JetStuff:GetChildren()) do
            local u226 = u219._maid:give(child:Clone());
            u226.Parent = v224["Jetpack.Main"];
            task.delay(10, function() -- Line: 2544
                -- upvalues: u226 (copy)
                if u226 and u226.Parent then
                    u226:Destroy();
                end;
            end);

            if u226.Name == "Jet" then
                v225 = u226;
            end;
        end;

        shared.vfx.emit(v225);
        v222:AddFrameEvent(function() -- Line: 2557
            -- upvalues: u221 (copy)
            shared.vfx.emit(u221.Part_Assembly.vfx.mechFALL2);
        end, 131);
        v222:AddFrameEvent(function() -- Line: 2561
            -- upvalues: u219 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v227 = u219._maid:give(script_vfx.Impact1:Clone());

            for _, child in pairs(v227:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;

            v227.Parent = EFP;
            shared.vfx.emit(v227);
        end, 206);
        v222:AddFrameEvent(function() -- Line: 2572
            -- upvalues: u219 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v228 = u219._maid:give(script_vfx.Impact22:Clone());

            for _, child in pairs(v228:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;

            v228.Parent = EFP;
            shared.vfx.emit(v228);
        end, 212);
        v222:AddFrameEvent(function() -- Line: 2584
            -- upvalues: u219 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v229 = u219._maid:give(script_vfx.Impact33:Clone());

            for _, child in pairs(v229:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;

            v229.Parent = EFP;
            shared.vfx.emit(v229);
        end, 221);
        v222:AddFrameEvent(function() -- Line: 2595
            -- upvalues: u219 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v230 = u219._maid:give(script_vfx.Impact33:Clone());

            for _, child in pairs(v230:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;

            v230.Parent = EFP;
            shared.vfx.emit(v230);
        end, 234);
        v222:AddFrameEvent(function() -- Line: 2605
            -- upvalues: u219 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v231 = u219._maid:give(script_vfx.Fall22:Clone());

            for _, child in pairs(v231:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;

            v231.Parent = EFP;
            shared.vfx.emit(v231);
        end, 244);
        v222:AddFrameEvent(function() -- Line: 2616
            -- upvalues: u219 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref)
            local v232 = u219._maid:give(script_vfx.Preheat:Clone());
            v232:PivotTo(PrimaryPart.CFrame * v232:GetAttribute("Offset"):Inverse());
            v232.Parent = EFP;
            shared.vfx.emit(v232);
        end, 247);
        v222:AddFrameEvent(function() -- Line: 2626
            -- upvalues: u219 (ref), script_vfx (ref), PrimaryPart (ref), EFP (ref), PlayAttachment (ref), RaycastParams_new_ret (ref), Crater (ref)
            local v233 = u219._maid:give(script_vfx.ComeLand:Clone());
            v233:PivotTo(PrimaryPart.CFrame * script_vfx.Preheat:GetAttribute("Offset"):Inverse() * CFrame.new(0, -10, 0));
            v233.Parent = EFP;
            v233:ScaleTo(1);
            PlayAttachment(v233);
            local v234 = u219._maid:give(script_vfx.EX:Clone());

            for _, child in pairs(v234:GetChildren()) do
                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"):Inverse());
            end;

            v234.Parent = EFP;
            shared.vfx.emit(v234);
            local v235 = game.Workspace:Raycast(PrimaryPart.Position, Vector3.new(0, -50, 0), RaycastParams_new_ret);

            if v235 then
                Crater.FlyingRocks({
                    Direction = "Up",
                    Amount = 7,
                    MinSize = Vector3.new(1.75, 1.75, 1.75),
                    MaxSize = Vector3.new(4, 4, 4),
                    SpeedMin = 110,
                    SpeedMax = 222.5,
                    SpreadAngle = 43,
                    Lifetime = 2,
                    Drag = 0.2,
                    Bounciness = 0.5,
                    Friction = 0.4,
                    MaxBounces = 2,
                    HardLifetime = 6,
                    MinSpeed = 5,
                    FadeTime = 0.5,
                    LandSide = "up",
                    Origin = v235.Position,
                    Gravity = workspace.Gravity * 1,
                    Parent = workspace:FindFirstChild("Thrown")
                });
            end;
        end, 270);
    end);
    wait(10);

    if not u220 then
        u220 = true;
        u219._maid:doCleaning();
    end;
end;

return v1;