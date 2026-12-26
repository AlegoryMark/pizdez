-- ModuleScript: E38_E41
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E38_E41

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({
    (function(...) -- Line: 3
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local incam = Shared.incam;

        return {
            TrinityTearFinisher = function(p2, p3, p4, p5) -- Line: 17, Name: TrinityTearFinisher
                -- upvalues: Shared (copy), CONTINUE (copy)
                local TrinityTearFinisher = game.ReplicatedStorage.Resources.TrinityTearFinisher;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local dtwait = library.dtwait;
                local EFP = library.EFP;
                local PlayMesh = library.PlayMesh;
                local Able = library.Able;
                local QuickFX = library.QuickFX;
                local MeshFlipbooks = require(game.ReplicatedStorage.MeshFlipbooks);
                local u6 = setmetatable({}, Skill);
                u6._maid = Maid.new();
                local PrimaryPart = p2.Char.PrimaryPart;
                local u7 = nil;

                for _, v in pairs(p4.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == p2.Anim then
                        u7 = v;
                        break;
                    end;
                end;

                if u7 then
                    local function FirstEvent() -- Line: 53
                        -- upvalues: TrinityTearFinisher (copy), QuickFX (copy), u6 (copy), PrimaryPart (copy), PlayAttachment (copy), dtwait (copy)
                        local Jump = TrinityTearFinisher.Jump;
                        PlayAttachment((QuickFX({
                            FX = Jump,
                            Maid = u6._maid,
                            Anchor = PrimaryPart.CFrame * Jump:GetAttribute("Offset")
                        })));
                        dtwait(0.2);
                        local Jump2 = TrinityTearFinisher.Jump;
                        PlayAttachment((QuickFX({
                            FX = Jump2,
                            Maid = u6._maid,
                            Anchor = PrimaryPart.CFrame * Jump2:GetAttribute("Offset") * CFrame.new(0, 0, -2)
                        })));
                    end;

                    task.spawn(function() -- Line: 66
                        -- upvalues: FirstEvent (copy)
                        FirstEvent();
                    end);
                    task.delay(1, function() -- Line: 70
                        -- upvalues: u7 (ref), Shared (ref), PrimaryPart (copy), MeshFlipbooks (copy), u6 (copy), TrinityTearFinisher (copy), EFP (copy), dtwait (copy), QuickFX (copy), PlayAttachment (copy), PlayMesh (copy), Able (copy)
                        if not (u7 and u7.IsPlaying) then
                            return;
                        end;

                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 1.75,
                            Last = 1.235
                        });
                        task.spawn(function() -- Line: 81, Name: DashEvent
                            -- upvalues: PrimaryPart (ref), MeshFlipbooks (ref), u6 (ref), TrinityTearFinisher (ref), EFP (ref), dtwait (ref), QuickFX (ref), PlayAttachment (ref), PlayMesh (ref), Able (ref)
                            task.spawn(function() -- Line: 83
                                -- upvalues: PrimaryPart (ref), MeshFlipbooks (ref), u6 (ref), TrinityTearFinisher (ref), EFP (ref), dtwait (ref)
                                local u8 = { "rbxassetid://14127444698", "rbxassetid://14127393320", "rbxassetid://14127393204", "rbxassetid://14127393113", "rbxassetid://14127392987", "rbxassetid://14127392831", "rbxassetid://14127392695", "rbxassetid://14127392572", "rbxassetid://14127392433", "rbxassetid://14127392308", "rbxassetid://14127448226", "rbxassetid://14127392018", "rbxassetid://14127391892" };

                                local function createSlash(p9, p10, p11: number, p12: vector, p13: any) -- Line: 105
                                    -- upvalues: PrimaryPart (ref), MeshFlipbooks (ref)
                                    local v14 = PrimaryPart.CFrame * p9;
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    local v15 = v14 * CFrame_Angles(0, math.rad(math_random_ret), 0);
                                    local Cone = MeshFlipbooks.new("Cone", MeshFlipbooks.SlashWind0, PrimaryPart, v15, p12, p10);
                                    Cone:Play(p11);
                                    Cone:TweenCFrame(v15 * CFrame.Angles(0, math.rad(76), 0), TweenInfo.new(p11));
                                end;

                                local function PlaySlash(p16) -- Line: 115
                                    -- upvalues: u6 (ref), TrinityTearFinisher (ref), EFP (ref), u8 (copy)
                                    local v17 = u6._maid:give(TrinityTearFinisher.Cone:Clone());
                                    v17.CFrame = p16;
                                    v17.Parent = EFP;

                                    for i = 1, #u8, 2 do
                                        v17.Decal.Texture = u8[i];
                                        task.wait(0.2 / #u8);
                                        local _ = i;
                                    end;
                                end;

                                local v18 = tick();

                                while tick() - v18 < 0.6 do
                                    for i = 1, 2 do
                                        createSlash(CFrame.Angles(0, math.random(0, 360), 0) * CFrame.new(5, 0, 5) * CFrame.Angles(0, 0, 1.5707963267948966), Color3.fromRGB(1700, 1700, 1700), 0.025, Vector3.new(5.2, 22.099998, 10.4), 170);
                                        local _ = i;
                                    end;

                                    dtwait(0.04);
                                end;
                            end);
                            local Jump2 = TrinityTearFinisher.Jump2;
                            PlayAttachment((QuickFX({
                                FX = Jump2,
                                Maid = u6._maid,
                                Anchor = PrimaryPart.CFrame * Jump2:GetAttribute("Offset") * CFrame.new(0, 0, 0)
                            })));
                            local v19 = u6._maid:give(TrinityTearFinisher.End:Clone());
                            PlayMesh({
                                T = 0,
                                EndT = 1,
                                Model = v19,
                                Anchor = PrimaryPart.CFrame * v19.Start:GetAttribute("Offset") * CFrame.new(0, 2, -2),
                                Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                            });
                            local v20 = u6._maid:give(TrinityTearFinisher.m1:Clone());
                            PlayMesh({
                                T = 1,
                                EndT = 1,
                                Model = v20,
                                Anchor = PrimaryPart.CFrame * v20.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                                Info = TweenInfo.new(0.65, Enum.EasingStyle.Sine)
                            });
                            task.delay(0.1, function() -- Line: 151
                                -- upvalues: u6 (ref), TrinityTearFinisher (ref), PlayMesh (ref), PrimaryPart (ref)
                                local v21 = u6._maid:give(TrinityTearFinisher.m2:Clone());
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = v21,
                                    Anchor = PrimaryPart.CFrame * v21.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                                    Info = TweenInfo.new(0.35, Enum.EasingStyle.Sine)
                                });
                                local v22 = u6._maid:give(TrinityTearFinisher.wind:Clone());
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = v22,
                                    Anchor = PrimaryPart.CFrame * v22.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                                    Info = TweenInfo.new(0.45, Enum.EasingStyle.Sine)
                                });
                            end);
                            local u23 = u6._maid:give(TrinityTearFinisher.S:Clone());
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = u23;
                            Weld.Part1 = PrimaryPart;
                            Weld.Parent = u23;
                            u23.Parent = EFP;
                            Able({
                                On = true,
                                FX = u23
                            });
                            task.delay(0.9, function() -- Line: 167
                                -- upvalues: Able (ref), u23 (copy)
                                Able({
                                    On = false,
                                    FX = u23
                                });
                            end);
                            dtwait(0.65);
                            local Jump22 = TrinityTearFinisher.Jump2;
                            PlayAttachment((QuickFX({
                                FX = Jump22,
                                Maid = u6._maid,
                                Anchor = PrimaryPart.CFrame * Jump22:GetAttribute("Offset") * CFrame.new(0, 0, 0)
                            })));
                            task.delay(0.1, function() -- Line: 184
                                -- upvalues: u6 (ref), TrinityTearFinisher (ref), PlayMesh (ref), PrimaryPart (ref)
                                local v24 = u6._maid:give(TrinityTearFinisher.m2:Clone());
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = v24,
                                    Anchor = PrimaryPart.CFrame * v24.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                                    Info = TweenInfo.new(0.35, Enum.EasingStyle.Sine)
                                });
                                local v25 = u6._maid:give(TrinityTearFinisher.wind:Clone());
                                PlayMesh({
                                    T = 1,
                                    EndT = 1,
                                    Model = v25,
                                    Anchor = PrimaryPart.CFrame * v25.Start:GetAttribute("Offset") * CFrame.new(0, 0, 0),
                                    Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                                });
                            end);
                        end);
                    end);

                    return CONTINUE;
                end;
            end,

            RobotFinisher = function(p26, p27, p28, p29) -- Line: 205, Name: RobotFinisher
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                Random.new();
                local TweenService = game:GetService("TweenService");
                game:GetService("PhysicsService");
                local RobotFinisher = game.ReplicatedStorage.Resources.RobotFinisher;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local _ = library.EFP;
                local PlayMesh = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local _ = library.Able;
                local LifeScale = library.LifeScale;
                local QuickFX = library.QuickFX;
                local _ = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                require(game.ReplicatedStorage.MeshFlipbooks);
                local u30 = setmetatable({}, Skill);
                u30._maid = Maid.new();
                task.delay(20, function() -- Line: 238
                    -- upvalues: u30 (copy)
                    u30._maid:doCleaning();
                end);
                local _ = p26.OriginalRobot;
                local Victim = p26.Victim;
                local _ = p26.BuffRobot;
                local meshemit = require(game.ReplicatedStorage.Resources.LegacyReplication.meshemit);
                local _ = Victim.Humanoid;
                local PrimaryPart = Victim.PrimaryPart;
                task.spawn(function() -- Line: 251, Name: FirstEvent
                    -- upvalues: QuickFX (copy), RobotFinisher (copy), u30 (copy), PrimaryPart (copy), PlayAttachment (copy), dtwait (copy), LifeScale (copy)
                    PlayAttachment((QuickFX({
                        FX = RobotFinisher.Coming,
                        Maid = u30._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 20) * CFrame.Angles(3.4033920413889427, 0, 0) * CFrame.new(0, -50, 0)
                    })));
                    dtwait(0.1);
                    local v31 = QuickFX({
                        FX = RobotFinisher.Landing,
                        Maid = u30._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 20)
                    });
                    PlayAttachment(v31);
                    v31:ScaleTo(1.4);
                    LifeScale({
                        Scale = 0.7,
                        FX = v31
                    });
                    dtwait(0.55);
                    PlayAttachment((QuickFX({
                        FX = RobotFinisher.Coming,
                        Maid = u30._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 5) * CFrame.Angles(3.0543261909900767, 0, 0) * CFrame.new(0, -50, 0)
                    })));
                    dtwait(0.1);
                    local v32 = QuickFX({
                        FX = RobotFinisher.Landing,
                        Maid = u30._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 5)
                    });
                    v32:ScaleTo(1.4);
                    LifeScale({
                        Scale = 0.7,
                        FX = v32
                    });
                    PlayAttachment(v32);
                end);
                task.delay(0.875, function() -- Line: 274
                    -- upvalues: QuickFX (copy), RobotFinisher (copy), u30 (copy), PrimaryPart (copy), LifeScale (copy), PlayAttachment (copy), PlayMesh (copy), meshemit (copy), smartEmit (ref), Maid (copy), Victim (copy)
                    task.spawn(function() -- Line: 275, Name: HitEvent
                        -- upvalues: QuickFX (ref), RobotFinisher (ref), u30 (ref), PrimaryPart (ref), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), meshemit (ref), smartEmit (ref), Maid (ref), Victim (ref)
                        local v33 = QuickFX({
                            FX = RobotFinisher.FirstHit,
                            Maid = u30._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 15) * CFrame.Angles(0, -0, 0)
                        });
                        LifeScale({
                            Scale = 0.5,
                            FX = v33
                        });
                        PlayAttachment(v33);
                        local v34 = RobotFinisher.eeeew:Clone();
                        v34:ScaleTo(1.5);
                        PlayMesh({
                            Model = v34,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 15) * CFrame.Angles(-1.5707963267948966, 0, -0),
                            Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                        });
                        local v35 = RobotFinisher.eeeew:Clone();
                        v35:ScaleTo(1.5);
                        PlayMesh({
                            Model = v35,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 15) * CFrame.Angles(-1.5707963267948966, 0, -0),
                            Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                        });

                        local function UpperCut() -- Line: 312
                            -- upvalues: u30 (ref), RobotFinisher (ref), PrimaryPart (ref), meshemit (ref), QuickFX (ref), PlayAttachment (ref)
                            local v36 = u30._maid:give(RobotFinisher.meshes.rand_hit:Clone());
                            game.Debris:AddItem(v36, 5);

                            for _, child in pairs(v36:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            local v37 = u30._maid:give(RobotFinisher.meshes.upper_cut:Clone());
                            game.Debris:AddItem(v37, 5);

                            for _, child in pairs(v37:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            for _, descendant in v37:GetDescendants() do
                                if tostring(descendant) == "Start" then
                                    meshemit(descendant);
                                end;
                            end;

                            PlayAttachment((QuickFX({
                                FX = RobotFinisher.UpperCut,
                                Maid = u30._maid,
                                Anchor = PrimaryPart.CFrame * RobotFinisher.UpperCut:GetAttribute("Offset")
                            })));
                        end;

                        local function Slam() -- Line: 346
                            -- upvalues: u30 (ref), RobotFinisher (ref), PrimaryPart (ref), meshemit (ref), QuickFX (ref), smartEmit (ref)
                            local v38 = u30._maid:give(RobotFinisher.meshes.ground_slam:Clone());
                            game.Debris:AddItem(v38, 5);

                            for _, child in pairs(v38:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            for _, descendant in v38:GetDescendants() do
                                if tostring(descendant) == "Start" then
                                    meshemit(descendant);
                                end;
                            end;

                            local v39 = QuickFX({
                                FX = RobotFinisher.GroundSlam,
                                Maid = u30._maid,
                                Anchor = PrimaryPart.CFrame * RobotFinisher.GroundSlam:GetAttribute("Offset")
                            });

                            for _, descendant in pairs(v39:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    local Attribute = descendant:GetAttribute("EmitCount");
                                    smartEmit(descendant, (Attribute == nil and 1 or Attribute) * 2);
                                end;
                            end;
                        end;

                        local function Throw() -- Line: 377
                            -- upvalues: u30 (ref), RobotFinisher (ref), PrimaryPart (ref), meshemit (ref), QuickFX (ref), Maid (ref), Victim (ref), PlayAttachment (ref)
                            local v40 = u30._maid:give(RobotFinisher.meshes.throw_1:Clone());

                            for _, child in pairs(v40:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            for _, descendant in v40:GetDescendants() do
                                if tostring(descendant) == "Start" then
                                    meshemit(descendant);
                                end;
                            end;

                            local v41 = QuickFX({
                                FX = RobotFinisher.FlyPart,
                                Maid = Maid.new(),
                                Anchor = PrimaryPart.CFrame * RobotFinisher.ThrowSmoke:GetAttribute("Offset")
                            });
                            local Weld = Instance.new("Weld");
                            Weld.Part0 = v41;
                            Weld.Part1 = Victim.Torso;
                            Weld.Parent = v41;
                            PlayAttachment(v41);
                            PlayAttachment((QuickFX({
                                FX = RobotFinisher.ThrowSmoke,
                                Maid = u30._maid,
                                Anchor = PrimaryPart.CFrame * RobotFinisher.ThrowSmoke:GetAttribute("Offset")
                            })));
                        end;

                        local function Hit1() -- Line: 404
                            -- upvalues: u30 (ref), RobotFinisher (ref), PrimaryPart (ref), meshemit (ref), QuickFX (ref), PlayAttachment (ref)
                            local v42 = u30._maid:give(RobotFinisher.meshes.rand_hit:Clone());

                            for _, child in pairs(v42:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            for _, descendant in v42:GetDescendants() do
                                if tostring(descendant) == "Start" then
                                    meshemit(descendant);
                                end;
                            end;

                            PlayAttachment((QuickFX({
                                FX = RobotFinisher.Hit1,
                                Maid = u30._maid,
                                Anchor = PrimaryPart.CFrame * RobotFinisher.Hit1:GetAttribute("Offset")
                            })));
                        end;

                        local function Hit3() -- Line: 424
                            -- upvalues: u30 (ref), RobotFinisher (ref), PrimaryPart (ref), meshemit (ref), QuickFX (ref), PlayAttachment (ref)
                            local v43 = u30._maid:give(RobotFinisher.meshes.rand_hit:Clone());

                            for _, child in pairs(v43:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            for _, descendant in v43:GetDescendants() do
                                if tostring(descendant) == "Start" then
                                    meshemit(descendant);
                                end;
                            end;

                            PlayAttachment((QuickFX({
                                FX = RobotFinisher.Hit3,
                                Maid = u30._maid,
                                Anchor = PrimaryPart.CFrame * RobotFinisher.Hit3:GetAttribute("Offset")
                            })));
                        end;

                        local function Hit4() -- Line: 443
                            -- upvalues: u30 (ref), RobotFinisher (ref), PrimaryPart (ref), meshemit (ref), QuickFX (ref), PlayAttachment (ref)
                            local v44 = u30._maid:give(RobotFinisher.meshes.rand_hit:Clone());

                            for _, child in pairs(v44:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            for _, descendant in v44:GetDescendants() do
                                if tostring(descendant) == "Start" then
                                    meshemit(descendant);
                                end;
                            end;

                            PlayAttachment((QuickFX({
                                FX = RobotFinisher.Hit4,
                                Maid = u30._maid,
                                Anchor = PrimaryPart.CFrame * RobotFinisher.Hit4:GetAttribute("Offset")
                            })));
                        end;

                        local function Knockback() -- Line: 461
                            -- upvalues: u30 (ref), RobotFinisher (ref), PrimaryPart (ref), meshemit (ref), QuickFX (ref), PlayAttachment (ref)
                            local v45 = u30._maid:give(RobotFinisher.meshes.knock_back:Clone());

                            for _, child in pairs(v45:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            for _, descendant in v45:GetDescendants() do
                                if tostring(descendant) == "Start" then
                                    meshemit(descendant);
                                end;
                            end;

                            PlayAttachment((QuickFX({
                                FX = RobotFinisher.KnockBack,
                                Maid = u30._maid,
                                Anchor = PrimaryPart.CFrame * RobotFinisher.KnockBack:GetAttribute("Offset")
                            })));
                        end;

                        task.delay(0.8, function() -- Line: 291, Name: Hit2
                            -- upvalues: u30 (ref), RobotFinisher (ref), PrimaryPart (ref), meshemit (ref), QuickFX (ref), PlayAttachment (ref)
                            local v46 = u30._maid:give(RobotFinisher.meshes.rand_hit:Clone());

                            for _, child in pairs(v46:GetChildren()) do
                                child:PivotTo(PrimaryPart.CFrame * child:GetAttribute("Offset"));
                            end;

                            game.Debris:AddItem(v46, 5);

                            for _, descendant in v46:GetDescendants() do
                                if tostring(descendant) == "Start" then
                                    meshemit(descendant);
                                end;
                            end;

                            PlayAttachment((QuickFX({
                                FX = RobotFinisher.Hit2,
                                Maid = u30._maid,
                                Anchor = PrimaryPart.CFrame * RobotFinisher.Hit2:GetAttribute("Offset")
                            })));
                        end);
                        task.delay(1.6, UpperCut);
                        task.delay(1.9, Slam);
                        task.delay(2.45, Slam);
                        task.delay(3.4, Throw);
                        task.delay(0.25, Hit1);
                        task.delay(1, Hit3);
                        task.delay(1.5, Hit4);
                        task.delay(1.8, Knockback);
                    end);
                end);
                task.delay(5.5, function() -- Line: 500
                    -- upvalues: RobotFinisher (copy), PlayMesh (copy), PrimaryPart (copy), QuickFX (copy), u30 (copy), TweenService (copy), PlayAttachment (copy), LifeScale (copy), dtwait (copy)
                    task.spawn(function() -- Line: 502, Name: KickEvent
                        -- upvalues: RobotFinisher (ref), PlayMesh (ref), PrimaryPart (ref), QuickFX (ref), u30 (ref), TweenService (ref), PlayAttachment (ref), LifeScale (ref), dtwait (ref)
                        local v47 = RobotFinisher.eeeew:Clone();
                        v47:ScaleTo(1.5);
                        PlayMesh({
                            Model = v47,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -2, 5) * CFrame.Angles(3.141592653589793, 0, -0),
                            Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                        });
                        local v48 = RobotFinisher.eeeew:Clone();
                        v48:ScaleTo(0.7);
                        PlayMesh({
                            Model = v48,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 2, 5) * CFrame.Angles(3.141592653589793, 0, -0),
                            Info = TweenInfo.new(2, Enum.EasingStyle.Exponential)
                        });
                        local v49 = RobotFinisher.Shock:Clone();
                        v49:ScaleTo(0.45);
                        PlayMesh({
                            Model = v49,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -4, 5) * CFrame.Angles(0, -0, -1.5707963267948966),
                            Info = TweenInfo.new(4, Enum.EasingStyle.Exponential)
                        });
                        local v50 = RobotFinisher.SPur:Clone();
                        v50:ScaleTo(0.5);
                        PlayMesh({
                            Model = v50,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -4, 5) * CFrame.Angles(0, -0, -3.141592653589793),
                            Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                        });
                        local v51 = RobotFinisher.Uhm:Clone();
                        v51:ScaleTo(0.6);
                        PlayMesh({
                            EndT = 0,
                            Model = v51,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -15, 5) * CFrame.Angles(0, -0, -3.141592653589793),
                            Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                        });
                        local v52 = QuickFX({
                            FX = RobotFinisher.ImpactOk,
                            Maid = u30._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 4, 4.5)
                        });
                        v52:ScaleTo(0.6);

                        for _, descendant in pairs(v52:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    TimeScale = 0.05
                                }):Play();
                            end;
                        end;

                        PlayAttachment(v52);
                        local v53 = QuickFX({
                            FX = RobotFinisher.MoreSmoke,
                            Maid = u30._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.4, 5)
                        });
                        LifeScale({
                            Scale = 2,
                            FX = v53
                        });
                        PlayAttachment(v53);

                        for _, descendant in pairs(v53:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                    TimeScale = 0.1
                                }):Play();
                            end;
                        end;

                        dtwait(1.15);

                        for _, descendant in pairs(v52:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                TweenService:Create(descendant, TweenInfo.new(0.01, Enum.EasingStyle.Sine), {
                                    TimeScale = 1
                                }):Play();
                            end;
                        end;

                        for _, descendant in pairs(v53:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    TimeScale = 1
                                }):Play();
                            end;
                        end;

                        v53:Destroy();
                        v52:Destroy();
                        local v54 = QuickFX({
                            FX = RobotFinisher.Try1,
                            Maid = u30._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 15, 5)
                        });
                        v54:ScaleTo(2);
                        PlayAttachment(v54);
                        local v55 = QuickFX({
                            FX = RobotFinisher.FInalHit,
                            Maid = u30._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 5, 5)
                        });
                        v55:ScaleTo(5);
                        PlayAttachment(v55);
                        local v56 = QuickFX({
                            FX = RobotFinisher.Ground,
                            Maid = u30._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 5)
                        });
                        v56:ScaleTo(2);
                        PlayAttachment(v56);
                        local v57 = RobotFinisher.EndWind:Clone();
                        v57:ScaleTo(1.1);
                        PlayMesh({
                            EndT = 1,
                            Model = v57,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 1, 5) * CFrame.Angles(0, -0, 0),
                            Info = TweenInfo.new(0.6, Enum.EasingStyle.Sine)
                        });
                        local v58 = RobotFinisher.eeeew2:Clone();
                        v58:ScaleTo(5.7);
                        PlayMesh({
                            Model = v58,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 15, 5) * CFrame.Angles(3.141592653589793, 0, -0),
                            Info = TweenInfo.new(1.5, Enum.EasingStyle.Exponential)
                        });
                        local v59 = RobotFinisher.eeeew2:Clone();
                        v59:ScaleTo(3.7);
                        PlayMesh({
                            Model = v59,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 35, 5) * CFrame.Angles(3.141592653589793, 0, -0),
                            Info = TweenInfo.new(0.8, Enum.EasingStyle.Exponential)
                        });
                    end);
                end);
                local u60 = nil;
                task.delay(4, function() -- Line: 598
                    -- upvalues: u60 (ref), PrimaryPart (copy)
                    u60 = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 5) * CFrame.Angles(0, -1.5707963267948966, 0);
                end);
                task.delay(8.5, function() -- Line: 602
                    -- upvalues: QuickFX (copy), RobotFinisher (copy), u30 (copy), u60 (ref), PlayAttachment (copy)
                    task.spawn(function() -- Line: 603, Name: LaunchEvent2
                        -- upvalues: QuickFX (ref), RobotFinisher (ref), u30 (ref), u60 (ref), PlayAttachment (ref)
                        local v61 = QuickFX({
                            FX = RobotFinisher.Hop,
                            Maid = u30._maid,
                            Anchor = u60
                        });
                        v61:ScaleTo(0.7);
                        PlayAttachment(v61);
                    end);
                end);
                task.delay(5.6, function() -- Line: 613
                    -- upvalues: QuickFX (copy), RobotFinisher (copy), u30 (copy), PrimaryPart (copy), PlayAttachment (copy)
                    task.spawn(function() -- Line: 614, Name: LaunchEvent
                        -- upvalues: QuickFX (ref), RobotFinisher (ref), u30 (ref), PrimaryPart (ref), PlayAttachment (ref)
                        local v62 = QuickFX({
                            FX = RobotFinisher.Hop,
                            Maid = u30._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 23) * CFrame.Angles(0, -1.5707963267948966, 0)
                        });
                        v62:ScaleTo(0.7);
                        PlayAttachment(v62);
                    end);
                end);

                return CONTINUE;
            end,

            ShrinkUser = function(p63, p64, p65, p66) -- Line: 629, Name: ShrinkUser
                -- upvalues: CONTINUE (copy)
                local User = p63.User;
                local TweenInfo_new_ret = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

                for _, descendant in pairs(User:GetDescendants()) do
                    if descendant:IsA("Humanoid") then
                        descendant.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    end;

                    if descendant:IsA("ParticleEmitter") or (descendant:IsA("Beam") or descendant:IsA("Trail")) then
                        descendant.Enabled = false;
                    end;

                    if descendant:IsA("Accessory") then
                        descendant:Destroy("");
                    end;

                    if descendant:IsA("Decal") or descendant:IsA("TextLabel") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo_new_ret, {
                            Transparency = 1
                        }):Play();
                    end;

                    if descendant:IsA("Part") or descendant:IsA("MeshPart") then
                        game:GetService("TweenService"):Create(descendant, TweenInfo_new_ret, {
                            Size = Vector3.new(0, 0, 0)
                        }):Play();
                    end;
                end;

                return CONTINUE;
            end,

            BlackholeVfx = function(u67, p68, p69, p70) -- Line: 665, Name: BlackholeVfx
                -- upvalues: Shared (copy), CONTINUE (copy)
                local u71 = {
                    { "rbxassetid://126345619062862", "rbxassetid://99303886332474", "rbxassetid://121637092604416", "rbxassetid://113029456950748", "rbxassetid://138572874693768", "rbxassetid://92607920533530", "rbxassetid://138142224621278", "rbxassetid://120065192728444", "rbxassetid://70411827948913", "rbxassetid://71491448109970", "rbxassetid://85524876848679", "rbxassetid://84060367679631", "rbxassetid://98004646393019", "rbxassetid://139881862115187", "rbxassetid://75646293133592", "rbxassetid://82260360973815", "rbxassetid://80749449158947", "rbxassetid://75562819739007", "rbxassetid://78560402198235", "rbxassetid://134122785594190", "rbxassetid://122238912891286", "rbxassetid://83757815885857" },
                    { "rbxassetid://79659437605905", "rbxassetid://118290359008121", "rbxassetid://93612183410156", "rbxassetid://79503345167950", "rbxassetid://75259404133000", "rbxassetid://123404852590285", "rbxassetid://89121436722950", "rbxassetid://122757847245395", "rbxassetid://110337433498526", "rbxassetid://82000074938026", "rbxassetid://96669627548575", "rbxassetid://113917452449518", "rbxassetid://133381373610534", "rbxassetid://138651759212140", "rbxassetid://120620024709807", "rbxassetid://95006064285568", "rbxassetid://135806306899349", "rbxassetid://134049946195990", "rbxassetid://77590421805120", "rbxassetid://71393365951006", "rbxassetid://94079431186519" }
                };
                local u72 = { #u71[1], #u71[2] };
                local Blackholevfx = game.ReplicatedStorage.Resources.Blackholevfx;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local EFP = library.EFP;
                local _ = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local RaiseZIndex = library.RaiseZIndex;
                local Able = library.Able;
                local LifeScale = library.LifeScale;
                local QuickFX = library.QuickFX;
                local _ = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                local Random_new_ret = Random.new();
                local TweenService = game:GetService("TweenService");
                local Debris = game:GetService("Debris");
                local u73 = setmetatable({}, Skill);
                u73._maid = Maid.new();
                local u74 = false;
                task.delay(15, function() -- Line: 723, Name: Clean
                    -- upvalues: u74 (ref), u73 (copy)
                    if not u74 then
                        u74 = true;
                        u73._maid:doCleaning();
                    end;
                end);
                local Anchor = u67.Anchor;
                local u75 = Anchor * CFrame.Angles(0, 0, 1.5707963267948966);
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u76 = Destruction.RideKeep(Anchor);
                local u77 = {};
                local u78;

                if type(u76) == "table" then
                    u78 = Instance.new("Part");
                    u78.Anchored = true;
                    u78.CFrame = Anchor;
                    Shared.RideCapture(u78, 5);
                    local u79 = os.clock() + 12;
                    local u80 = nil;
                    u80 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 745
                        -- upvalues: Destruction (copy), u76 (copy), u79 (copy), u80 (ref), Anchor (ref), u75 (ref), u78 (ref), u77 (copy)
                        local v81 = Destruction.RideGet(u76);

                        if u79 < os.clock() or typeof(v81) ~= "CFrame" then
                            u80:Disconnect();

                            return;
                        end;

                        Anchor = v81;
                        u75 = v81 * CFrame.Angles(0, 0, 1.5707963267948966);
                        u78.CFrame = v81;

                        for i = #u77, 1, -1 do
                            local Parent = u77[i].Parent;
                            local v82;

                            if Parent and Parent:IsA("Attachment") then
                                Parent.WorldCFrame = v81;
                                v82 = i;
                            else
                                table.remove(u77, i);
                                v82 = i;
                            end;
                        end;
                    end);
                    u73._maid:giveTask(u80);
                else
                    u78 = nil;
                end;

                local function bhRoot(p83) -- Line: 765
                    -- upvalues: u78 (ref)
                    local v84 = u78 and (p83 and (p83:IsA("Model") and not p83.PrimaryPart)) and p83:FindFirstChildWhichIsA("BasePart", true);

                    if v84 then
                        local Pivot = p83:GetPivot();
                        p83.PrimaryPart = v84;
                        v84.PivotOffset = v84.CFrame:ToObjectSpace(Pivot);
                    end;

                    return p83;
                end;

                local Sine = Enum.EasingStyle.Sine;
                local Linear = Enum.EasingStyle.Linear;
                local Back = Enum.EasingStyle.Back;
                local Elastic = Enum.EasingStyle.Elastic;
                local Quad = Enum.EasingStyle.Quad;
                local In = Enum.EasingDirection.In;
                local Out = Enum.EasingDirection.Out;
                local Color3_fromRGB_ret = Color3.fromRGB(0, 0, 0);
                local Color3_new_ret = Color3.new(255, 255, 255);
                local TweenInfo_new_ret = TweenInfo.new(0.1, Linear, In);
                local Character = game.Players.LocalPlayer.Character;

                local function shake(p85, p86) -- Line: 791
                    -- upvalues: u67 (copy), Character (copy), Anchor (ref), Shared (ref)
                    local v87 = p85 * 1.2;

                    if p86 then
                        p86 = p86 * 1.2;
                    end;

                    local Victim = u67.Victim;

                    if Victim then
                        Victim = Victim == Character;
                    end;

                    if not (Character and Character.PrimaryPart) then
                        return;
                    end;

                    if u67.Char == Character or (Victim or (Character.PrimaryPart.Position - Anchor.Position).Magnitude <= 40) then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = v87,
                            Last = p86
                        });
                    end;
                end;

                local function spawnSwirl(p88, u89, p90) -- Line: 814
                    -- upvalues: Blackholevfx (copy), Anchor (ref), EFP (copy), Debris (copy), u71 (copy), u72 (copy), dtwait (copy), TweenService (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret (copy)
                    local u91 = Blackholevfx.Swirlnormalfaceorigin:Clone();
                    local CFrame_Angles = CFrame.Angles;
                    local math_random_ret = math.random(-180, 180);
                    local math_rad_ret = math.rad(math_random_ret);
                    local math_random_ret2 = math.random(-180, 180);
                    local math_rad_ret2 = math.rad(math_random_ret2);
                    local math_random_ret3 = math.random(-180, 180);
                    u91:PivotTo(Anchor * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));

                    if p88 and p88 ~= 1 then
                        local Mesh = u91.Mesh;
                        Mesh.Scale = Mesh.Scale * p88;
                    end;

                    u91.Parent = EFP;
                    Debris:AddItem(u91, 10);
                    local Decal = u91.Decal;
                    local math_random_ret4 = math.random(1, 2);
                    local u92 = u71[math_random_ret4];
                    local u93 = u72[math_random_ret4];
                    task.spawn(function() -- Line: 832
                        -- upvalues: u93 (copy), u92 (copy), Decal (copy), dtwait (ref), u89 (copy), u91 (copy)
                        for i = 1, u93, 3 do
                            local v94 = u92[i];

                            if v94 then
                                Decal.Texture = v94;
                            end;

                            dtwait(u89);
                            local _ = i;
                        end;

                        u91:Destroy();
                    end);
                    task.delay(p90, function() -- Line: 847
                        -- upvalues: TweenService (ref), Decal (copy), TweenInfo_new_ret (ref), Color3_fromRGB_ret (ref)
                        TweenService:Create(Decal, TweenInfo_new_ret, {
                            Color3 = Color3_fromRGB_ret
                        }):Play();
                    end);

                    return u91, Decal;
                end;

                task.spawn(function() -- Line: 854, Name: FirstEvent
                    -- upvalues: Anchor (ref), u77 (copy), TweenService (copy), Quad (copy), Out (copy), shake (copy), QuickFX (copy), Blackholevfx (copy), u73 (copy), Able (copy), LifeScale (copy), spawnSwirl (copy), Color3_new_ret (copy), PlayAttachment (copy), dtwait (copy), Sine (copy), RaiseZIndex (copy), bhRoot (copy), u75 (ref), Elastic (copy), Back (copy), In (copy), Random_new_ret (copy), Shared (ref), u78 (ref)
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://107082716765337",
                        Volume = 7,
                        TimePosition = 0.1,
                        RollOffMaxDistance = 120,
                        CFrame = Anchor
                    });
                    shared_sfx_ret:Resume();
                    table.insert(u77, shared_sfx_ret);
                    task.delay(1.5, function() -- Line: 864
                        -- upvalues: TweenService (ref), shared_sfx_ret (copy), Quad (ref), Out (ref), Anchor (ref), u77 (ref)
                        TweenService:Create(shared_sfx_ret, TweenInfo.new(1.945, Quad, Out), {
                            Volume = 0
                        }):Play();
                        task.wait(0.4);
                        local shared_sfx_ret2 = shared.sfx({
                            SoundId = "rbxassetid://95066071218916",
                            Volume = 7,
                            RollOffMaxDistance = 120,
                            CFrame = Anchor
                        });
                        shared_sfx_ret2:Play();
                        table.insert(u77, shared_sfx_ret2);
                    end);
                    shake(3);
                    local v95 = Anchor * CFrame.new(0, -5, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
                    local u96 = QuickFX({
                        FX = Blackholevfx.WindInwards,
                        Maid = u73._maid,
                        Anchor = v95
                    });
                    Able({
                        On = true,
                        FX = u96
                    });
                    local Descendants = u96:GetDescendants();

                    for i = 1, #Descendants do
                        local v97 = Descendants[i];
                        local v98;

                        if v97:IsA("ParticleEmitter") then
                            v97.Rate = v97.Rate * 3;
                            v98 = i;
                        else
                            v98 = i;
                        end;
                    end;

                    LifeScale({
                        Scale = 0.3,
                        FX = u96
                    });
                    task.delay(1, function() -- Line: 890
                        -- upvalues: Able (ref), u96 (copy)
                        Able({
                            On = false,
                            FX = u96
                        });
                    end);
                    task.spawn(function() -- Line: 898
                        -- upvalues: spawnSwirl (ref), Color3_new_ret (ref)
                        for i = 1, 6 do
                            task.spawn(function() -- Line: 900
                                -- upvalues: spawnSwirl (ref), Color3_new_ret (ref)
                                local _, v99 = spawnSwirl(1, 0.01, 0.1);
                                v99.Color3 = Color3_new_ret;
                                v99.Transparency = 0.9;
                                local _, v100 = spawnSwirl(1, 0.01, 0.1);
                                v100.Color3 = Color3_new_ret;
                                v100.Transparency = 0.9;
                            end);
                            task.wait(0.04);
                            local _ = i;
                        end;
                    end);
                    local u101 = QuickFX({
                        FX = Blackholevfx.Blackhole,
                        Maid = u73._maid,
                        Anchor = Anchor
                    });
                    PlayAttachment(u101);
                    local u102 = u73._maid:give(Instance.new("NumberValue"));
                    u73._maid:give(u102.Changed:Connect(function() -- Line: 915
                        -- upvalues: u101 (copy), u102 (copy)
                        u101:ScaleTo(u102.Value);
                    end));
                    dtwait(0.6);
                    TweenService:Create(u102, TweenInfo.new(0.3, Sine), {
                        Value = 2
                    }):Play();
                    task.delay(0.1, function() -- Line: 922
                        -- upvalues: shake (ref), QuickFX (ref), Blackholevfx (ref), Anchor (ref), u73 (ref), RaiseZIndex (ref), LifeScale (ref), PlayAttachment (ref)
                        shake(6, 1.1125);
                        task.delay(0.9, function() -- Line: 925
                            -- upvalues: shake (ref)
                            local v103 = tick();

                            while tick() - v103 < 0.525 do
                                shake(0.3);
                                task.wait(0.05);
                            end;
                        end);
                        local v104 = QuickFX({
                            FX = Blackholevfx.Different,
                            Anchor = Anchor * CFrame.new(0, -2, 0),
                            Maid = u73._maid
                        });
                        RaiseZIndex({
                            Count = 1,
                            FX = v104
                        });
                        LifeScale({
                            Scale = 0.5,
                            FX = v104
                        });
                        v104:ScaleTo(1);
                        PlayAttachment(v104);
                    end);
                    task.spawn(function() -- Line: 945
                        -- upvalues: bhRoot (ref), QuickFX (ref), Blackholevfx (ref), u73 (ref), u75 (ref), TweenService (ref), Elastic (ref), Back (ref), dtwait (ref), Sine (ref), In (ref)
                        local u105 = bhRoot(QuickFX({
                            FX = Blackholevfx.JustDistort,
                            Maid = u73._maid,
                            Anchor = u75
                        }));
                        local u106 = u73._maid:give(Instance.new("NumberValue"));
                        u73._maid:giveTask(u106.Changed:Connect(function() -- Line: 949
                            -- upvalues: u105 (copy), u106 (copy)
                            u105:ScaleTo(u106.Value);
                        end));
                        u106.Value = 0.1;
                        TweenService:Create(u106, TweenInfo.new(1, Elastic), {
                            Value = 0.5
                        }):Play();
                        local Color3_fromRGB_ret2 = Color3.fromRGB(163, 162, 165);
                        local Descendants2 = u105:GetDescendants();

                        for i = 1, #Descendants2 do
                            local u107 = Descendants2[i];
                            local v108;

                            if u107:IsA("BasePart") and u107.Color == Color3_fromRGB_ret2 then
                                local Size = u107.Size;
                                u107.Size = u107.Size * 0.1;
                                local v109 = u73._maid:give(Instance.new("Highlight"));
                                v109.OutlineTransparency = 1;
                                v109.FillTransparency = 1;
                                v109.Parent = u107;
                                task.delay(0.4, function() -- Line: 970
                                    -- upvalues: TweenService (ref), u107 (copy), i (copy), Back (ref), Size (copy)
                                    TweenService:Create(u107, TweenInfo.new(i / 30 + 0.5, Back), {
                                        Size = Size * (i / 30 + 6.3)
                                    }):Play();
                                end);
                                v108 = i;
                            else
                                v108 = i;
                            end;
                        end;

                        dtwait(1.3);
                        TweenService:Create(u106, TweenInfo.new(0.5, Sine, In), {
                            Value = 0.01
                        }):Play();
                        dtwait(0.5);
                        u105:Destroy();
                    end);
                    local u110 = bhRoot(QuickFX({
                        FX = Blackholevfx.BlackholeStay,
                        Maid = u73._maid,
                        Anchor = u75
                    }));
                    RaiseZIndex({
                        Count = 2.1,
                        FX = u110
                    });
                    Able({
                        On = false,
                        FX = u110
                    });
                    local Descendants2 = u110:GetDescendants();

                    for i = 1, #Descendants2 do
                        local v111 = Descendants2[i];
                        local v112;

                        if v111:IsA("ParticleEmitter") then
                            v111.LockedToPart = true;
                            v112 = i;
                        elseif v111:IsA("BasePart") then
                            v111.Size = v111.Size * 0.1;
                            v112 = i;
                        else
                            v112 = i;
                        end;
                    end;

                    local u113 = u73._maid:give(Instance.new("NumberValue"));
                    u73._maid:giveTask(u113.Changed:Connect(function() -- Line: 997
                        -- upvalues: u110 (copy), u113 (copy)
                        u110:ScaleTo(u113.Value);
                    end));
                    u113.Value = 0.1;
                    TweenService:Create(u113, TweenInfo.new(1, Elastic), {
                        Value = 0.5
                    }):Play();
                    task.spawn(function() -- Line: 1007
                        -- upvalues: dtwait (ref), u110 (copy), Anchor (ref), Random_new_ret (ref), u75 (ref)
                        dtwait(0.4);
                        local v114 = tick();
                        local v115 = 0;

                        while tick() - v114 < 1.5 do
                            if v115 % 2 == 0 then
                                u110:PivotTo(Anchor * CFrame.new(Random_new_ret:NextNumber(-0.8, 0.8), Random_new_ret:NextNumber(-0.4, 0.4), Random_new_ret:NextNumber(-0.8, 0.8)) * CFrame.Angles(0, 0, 1.5707963267948966));
                            else
                                u110:PivotTo(u75);
                            end;

                            v115 = v115 + 1;
                            dtwait(0.03);
                        end;

                        u110:PivotTo(u75);
                    end);
                    dtwait(0.4);
                    Able({
                        On = true,
                        FX = u110
                    });
                    TweenService:Create(u113, TweenInfo.new(2.5, Back), {
                        Value = 0.7
                    }):Play();
                    task.spawn(function() -- Line: 1033
                        -- upvalues: bhRoot (ref), QuickFX (ref), Blackholevfx (ref), u73 (ref), Anchor (ref), TweenService (ref), Sine (ref), Back (ref), RaiseZIndex (ref), LifeScale (ref), Able (ref)
                        local u116 = bhRoot(QuickFX({
                            FX = Blackholevfx.SUCK,
                            Maid = u73._maid,
                            Anchor = Anchor
                        }));
                        u116:ScaleTo(0.1);
                        local u117 = u73._maid:give(Instance.new("NumberValue"));
                        u73._maid:giveTask(u117.Changed:Connect(function() -- Line: 1038
                            -- upvalues: u116 (copy), u117 (copy)
                            u116:ScaleTo(u117.Value);
                        end));
                        u117.Value = u116:GetScale();
                        TweenService:Create(u117, TweenInfo.new(0.6, Sine), {
                            Value = 1.1
                        }):Play();
                        task.delay(0.61, function() -- Line: 1044
                            -- upvalues: TweenService (ref), u117 (copy), Back (ref)
                            TweenService:Create(u117, TweenInfo.new(1, Back), {
                                Value = 1
                            }):Play();
                        end);
                        RaiseZIndex({
                            Count = 0,
                            FX = u116
                        });
                        local Descendants3 = u116:GetDescendants();

                        for i = 1, #Descendants3 do
                            local v118 = Descendants3[i];
                            local v119;

                            if v118:IsA("ParticleEmitter") then
                                v118.Rate = v118.Rate * 4;
                                v119 = i;
                            else
                                v119 = i;
                            end;
                        end;

                        LifeScale({
                            Scale = 0.5,
                            FX = u116
                        });
                        local v120 = Anchor * CFrame.new(0, -5, 0) * CFrame.Angles(0, 0, 1.5707963267948966);
                        local u121 = QuickFX({
                            FX = Blackholevfx.SM,
                            Maid = u73._maid,
                            Anchor = v120
                        });
                        local PointLight = u121.sm.PointLight;
                        PointLight.Range = 1;
                        PointLight.Enabled = true;
                        TweenService:Create(PointLight, TweenInfo.new(0.1, Sine), {
                            Range = 35
                        }):Play();
                        u121:ScaleTo(2);
                        Able({
                            On = true,
                            FX = u121
                        });
                        local Descendants4 = u121:GetDescendants();

                        for i = 1, #Descendants4 do
                            local v122 = Descendants4[i];
                            local v123;

                            if v122:IsA("ParticleEmitter") then
                                v122.Rate = v122.Rate * 5;
                                v123 = i;
                            else
                                v123 = i;
                            end;
                        end;

                        LifeScale({
                            Scale = 0.4,
                            FX = u121
                        });
                        task.delay(1.2, function() -- Line: 1078
                            -- upvalues: Able (ref), u121 (copy), u116 (copy), TweenService (ref), PointLight (copy), Sine (ref)
                            Able({
                                On = false,
                                FX = u121
                            });
                            Able({
                                On = false,
                                FX = u116
                            });
                            TweenService:Create(PointLight, TweenInfo.new(0.3, Sine), {
                                Range = 0
                            }):Play();
                        end);
                    end);
                    task.spawn(function() -- Line: 1088
                        -- upvalues: Anchor (ref), Sine (ref), u73 (ref), Blackholevfx (ref), Shared (ref), u78 (ref), spawnSwirl (ref), Random_new_ret (ref)
                        local _ = Anchor * CFrame.new(0, -2, 0) * CFrame.Angles(3.141592653589793, 0, 0);
                        local TweenInfo_new_ret2 = TweenInfo.new(0.35, Sine);

                        for i = 1, 12 do
                            task.spawn(function() -- Line: 1097
                                -- upvalues: i (copy), u73 (ref), Blackholevfx (ref), Shared (ref), u78 (ref), Anchor (ref), TweenInfo_new_ret2 (copy), spawnSwirl (ref), Random_new_ret (ref)
                                if i % 2 == 0 then
                                    local v124 = u73._maid:give(Blackholevfx.GroundWind:Clone());
                                    v124:ScaleTo(1.1);
                                    Shared.PlayMesh({
                                        T = 0.75,
                                        EndT = 1,
                                        Rider = u78,
                                        Model = v124,
                                        Anchor = Anchor * CFrame.new(0, -2, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                                        Info = TweenInfo_new_ret2
                                    });
                                end;

                                spawnSwirl(Random_new_ret:NextNumber(1, 3), 0.03, 0.1);
                                spawnSwirl(Random_new_ret:NextNumber(1, 3), 0.03, 0.1);
                            end);
                            task.wait(0.05);
                            local _ = i;
                        end;
                    end);
                    dtwait(1);
                    Able({
                        On = false,
                        FX = u110
                    });
                    task.spawn(function() -- Line: 1118
                        -- upvalues: dtwait (ref), spawnSwirl (ref)
                        dtwait(0.2);

                        for i = 1, 5 do
                            task.spawn(function() -- Line: 1123
                                -- upvalues: spawnSwirl (ref)
                                spawnSwirl(1, 0.03, 0.1);
                                spawnSwirl(1, 0.03, 0.1);
                            end);
                            local _ = i;
                        end;
                    end);
                    task.delay(0.15, function() -- Line: 1131
                        -- upvalues: QuickFX (ref), Blackholevfx (ref), u73 (ref), Anchor (ref)
                        QuickFX({
                            FX = Blackholevfx.Explode2,
                            Maid = u73._maid,
                            Anchor = Anchor
                        });
                    end);
                    TweenService:Create(u113, TweenInfo.new(0.3, Back, In), {
                        Value = 0.01
                    }):Play();
                    dtwait(0.3);
                    u110:Destroy();
                end);

                return CONTINUE;
            end,

            IceSlashMove = function(p125, p126, p127, p128) -- Line: 1147, Name: IceSlashMove
                -- upvalues: plr (copy), ts (copy), incam (copy), Shared (copy), CONTINUE (copy)
                local IceSlashVFX = game.ReplicatedStorage.Resources.IceSlashVFX;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local EFP = library.EFP;
                local _ = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local Able = library.Able;
                local LifeScale = library.LifeScale;
                local QuickFX = library.QuickFX;
                local QuickWeld = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                require(game.ReplicatedStorage.MeshFlipbooks);
                local Random_new_ret = Random.new();
                local TweenService = game:GetService("TweenService");
                game:GetService("PhysicsService");
                local Char = p125.Char;
                local Humanoid = Char.Humanoid;
                local HumanoidRootPart = Char.HumanoidRootPart;
                local u129 = setmetatable({}, Skill);
                u129._maid = Maid.new();
                local u130 = false;
                local _ = Char == game.Players.LocalPlayer.Character;

                local function Clean() -- Line: 1190
                    -- upvalues: u130 (ref), u129 (copy)
                    if not u130 then
                        u130 = true;
                        u129._maid:doCleaning();
                    end;
                end;

                task.delay(15, function() -- Line: 1197
                    -- upvalues: u130 (ref), u129 (copy)
                    if not u130 then
                        u130 = true;
                        u129._maid:doCleaning();
                    end;
                end);
                local v131 = nil;

                for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == p125.Anim then
                        v131 = v;
                        break;
                    end;
                end;

                if plr.Character == p125.Char then
                    shared.SetCore(false, nil, true);
                    u129._maid:give(v131.Stopped:Connect(function() -- Line: 1211
                        shared.SetCore(true, nil, true);
                    end));
                end;

                local bv = p125.bv;
                local TimePosition = v131.TimePosition;

                if not bv then
                    local Sword = p125.Sword;

                    local function FixHit(p132) -- Line: 1291
                        -- upvalues: IceSlashVFX (copy), EFP (copy), Random_new_ret (copy), LifeScale (copy), PlayAttachment (copy)
                        for _, descendant in pairs(p132:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") and descendant.LightEmission <= 0 then
                                descendant.LightEmission = 1;
                            end;
                        end;

                        local u133 = IceSlashVFX.Template:Clone();
                        u133:PivotTo(p132:FindFirstChildOfClass("Part").CFrame);
                        u133.Parent = EFP;
                        task.delay(Random_new_ret:NextNumber(0.1, 0.15), function() -- Line: 1303
                            -- upvalues: u133 (copy), Random_new_ret (ref), LifeScale (ref), PlayAttachment (ref)
                            u133:ScaleTo(Random_new_ret:NextNumber(2, 3));
                            LifeScale({
                                Scale = 1.3,
                                FX = u133
                            });
                            PlayAttachment(u133);
                        end);
                        game.Debris:AddItem(u133, 4);
                    end;

                    local function FixSlash(p134) -- Line: 1311
                        for _, descendant in pairs(p134:GetDescendants()) do
                            if descendant:IsA("Beam") and descendant.Brightness <= 0 then
                                descendant.Brightness = 1;
                            end;
                        end;
                    end;

                    local function IceShard(u135) -- Line: 1321
                        -- upvalues: ts (ref), dtwait (copy), IceSlashVFX (copy), EFP (copy), PlayAttachment (copy), Random_new_ret (copy)
                        local u136, u137 = require(game.ReplicatedStorage.Destruction).RidePart(u135.Position);
                        local u138 = setmetatable({}, {
                            __mode = "k"
                        });

                        local function shardTween(p139, p140, p141) -- Line: 1324
                            -- upvalues: u136 (copy), u138 (copy), u137 (copy), ts (ref)
                            local Destruction = require(game.ReplicatedStorage.Destruction);
                            local v142, v143;

                            if Destruction.RideStuck then
                                v142, v143 = Destruction.RideStuck(p139);
                            else
                                v142 = nil;
                                v143 = nil;
                            end;

                            if not (v142 or (not u136 or u138[p139])) then
                                local v144 = Destruction.RideFrame(u136);

                                if v144 and Destruction.RidePart((v144 * u137:Inverse() * p141).Position) then
                                    v142 = u136;
                                    v143 = u137;
                                end;
                            end;

                            u138[p139] = true;

                            if not (v142 and v143) then
                                ts:Create(p139, p140, {
                                    CFrame = p141
                                }):Play();

                                return;
                            end;

                            local CFrameValue = Instance.new("CFrameValue");
                            CFrameValue.Value = p139.CFrame;
                            ts:Create(CFrameValue, p140, {
                                Value = p141
                            }):Play();
                            Destruction.RideFollow(p139, CFrameValue, v142, v143:Inverse(), p140.Time);
                            game.Debris:AddItem(CFrameValue, p140.Time + 1);
                        end;

                        ({}).Flipbook = function(u145, u146, u147) -- Line: 1349, Name: Flipbook
                            -- upvalues: dtwait (ref)
                            if u145 then
                                task.spawn(function() -- Line: 1351
                                    -- upvalues: u146 (copy), u145 (copy), dtwait (ref), u147 (copy)
                                    for _, v in ipairs(u146) do
                                        if u145.Decal then
                                            u145.Decal.Texture = v;
                                            dtwait(u147 / #u146);
                                        end;
                                    end;
                                end);
                            end;
                        end;

                        local v148 = IceSlashVFX.Fx:Clone();
                        v148.CFrame = CFrame.new(u135.Position) * CFrame.new(0, -2.9, 0);
                        v148.Parent = EFP;
                        PlayAttachment(v148);
                        game.Debris:AddItem(v148, 3);
                        local u149 = {};
                        task.spawn(function() -- Line: 1371
                            -- upvalues: IceSlashVFX (ref), u135 (copy), EFP (ref), u149 (copy), Random_new_ret (ref), dtwait (ref), shardTween (copy), ts (ref)
                            local v150 = IceSlashVFX.IceShards:Clone();
                            v150:PivotTo(u135);
                            v150.Parent = EFP;
                            game.Debris:AddItem(v150, 3);

                            for _, descendant in v150:GetDescendants() do
                                if descendant:IsA("Model") then
                                    u149[tonumber(descendant.Name)] = {};
                                end;

                                if descendant:IsA("BasePart") and descendant.Name == "IceShard" then
                                    local CFrame2 = descendant.CFrame;
                                    local CFrame_new_ret = CFrame.new(0, -25, 5);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(-2.5, 2.5);
                                    local math_rad_ret = math.rad(math_random_ret);
                                    local math_random_ret2 = math.random(-2.5, 2.5);
                                    local math_rad_ret2 = math.rad(math_random_ret2);
                                    local math_random_ret3 = math.random(-2.5, 2.5);
                                    descendant.CFrame = CFrame2 * (CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3))));
                                    descendant.Decal.Color3 = Color3.fromRGB(-250, 500, 1000);
                                    local v151 = u149[tonumber(descendant.Parent.Name)];
                                    table.insert(v151, descendant);
                                end;
                            end;

                            for _, v in u149 do
                                task.spawn(function() -- Line: 1400
                                    -- upvalues: v (copy), Random_new_ret (ref), dtwait (ref), shardTween (ref), ts (ref)
                                    for _, v2 in v do
                                        local u152 = { "rbxassetid://18628247694", "rbxassetid://18628247824", "rbxassetid://18628248192", "rbxassetid://18628248844", "rbxassetid://18628249510", "rbxassetid://18628250280", "rbxassetid://18628250961", "rbxassetid://18628251843", "rbxassetid://18628252635", "rbxassetid://18628253986", "rbxassetid://18628254567", "rbxassetid://18628255248", "rbxassetid://18628255857", "rbxassetid://18628256889", "rbxassetid://18628257569", "rbxassetid://18628258325" };
                                        local CFrame2 = v2.CFrame;
                                        local CFrame_Angles = CFrame.Angles;
                                        local v153 = Random_new_ret:NextNumber(-15, 15);
                                        v2.CFrame = CFrame2 * CFrame_Angles(0, 0, (math.rad(v153))) * CFrame.new(Random_new_ret:NextNumber(-10, 10), Random_new_ret:NextNumber(-10, 0), Random_new_ret:NextNumber(-10, 10));

                                        if v2 then
                                            local u154 = 0.256;
                                            task.spawn(function() -- Line: 1351
                                                -- upvalues: u152 (copy), v2 (copy), dtwait (ref), u154 (copy)
                                                for _, v3 in ipairs(u152) do
                                                    if v2.Decal then
                                                        v2.Decal.Texture = v3;
                                                        dtwait(u154 / #u152);
                                                    end;
                                                end;
                                            end);
                                        end;

                                        shardTween(v2, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), v2.CFrame * CFrame.new(0, 25, -5));
                                        ts:Create(v2.Decal, TweenInfo.new(0.0875, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {
                                            Color3 = Color3.fromRGB(9999, 9999, 9999)
                                        }):Play();
                                        task.wait(0.0006250000000000001);
                                    end;

                                    task.wait(0.025);
                                end);
                            end;
                        end);
                        task.delay(1, function() -- Line: 1441
                            -- upvalues: u149 (copy), PlayAttachment (ref), shardTween (copy), ts (ref)
                            task.spawn(function() -- Line: 1442
                                -- upvalues: u149 (ref), PlayAttachment (ref), shardTween (ref), ts (ref)
                                for _, v in u149 do
                                    for _, v2 in v do
                                        PlayAttachment(v2);
                                        shardTween(v2, TweenInfo.new(0.25, Enum.EasingStyle.Circular, Enum.EasingDirection.In), v2.CFrame * CFrame.new(0, -12.5, 2.5));
                                        ts:Create(v2.Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(0.0001, v2.Mesh.Scale.Y, 0.0001)
                                        }):Play();
                                        game.Debris:AddItem(v2, 0.5);
                                        task.wait(0.00025);
                                    end;

                                    task.wait(0.025);
                                end;
                            end);
                        end);
                    end;

                    local u155 = nil;
                    task.spawn(function() -- Line: 1497, Name: FirstEvent
                        -- upvalues: QuickWeld (copy), IceSlashVFX (copy), u129 (copy), Sword (copy), u155 (ref), Able (copy), dtwait (copy)
                        local v156 = QuickWeld({
                            FX = IceSlashVFX.ExtraBlade,
                            Maid = u129._maid,
                            P = Sword
                        });
                        u155 = v156;
                        Able({
                            On = true,
                            FX = v156
                        });
                        dtwait(4);
                        Able({
                            On = false,
                            FX = v156
                        });
                    end);
                    local u157 = 0;

                    local function u160(p158, p159) -- Line: 1511
                        -- upvalues: Char (copy), incam (ref), Shared (ref)
                        if Char == game.Players.LocalPlayer.Character or (Char.PrimaryPart.Position - game.Players.LocalPlayer.Character.PrimaryPart.Position).Magnitude <= 35 and incam(Char.PrimaryPart.Position) then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = p158,
                                Last = p159
                            });
                        end;
                    end;

                    local u177 = {
                        function() -- Line: 1525
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixSlash (copy), TweenService (copy), FixHit (copy), PlayAttachment (copy), Able (copy)
                            task.spawn(function() -- Line: 1526, Name: Slash1
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixSlash (ref), TweenService (ref), FixHit (ref), PlayAttachment (ref), Able (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local u161 = QuickFX({
                                    FX = IceSlashVFX.Slash1,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.9083995819091797, -1.187520980834961, -3.048189401626587) * CFrame.Angles(-0.005493039730936289, 3.1415927410125732, 0.1365022212266922)
                                });
                                u161:ScaleTo(2);
                                FixSlash(u161);
                                TweenService:Create(u161.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                                local v162 = QuickFX({
                                    FX = IceSlashVFX.M1,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.8395023345947266, 0.003999948501586914, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                FixHit(v162);
                                v162:ScaleTo(2);
                                PlayAttachment(v162);

                                for _, descendant in pairs(u161:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local Width0 = descendant.Width0;
                                        local Width1 = descendant.Width1;
                                        descendant.Width0 = 0;
                                        descendant.Width1 = 0;
                                        Able({
                                            On = true,
                                            FX = u161
                                        });
                                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Width0 = Width0,
                                            Width1 = Width1
                                        }):Play();
                                        task.delay(0.1, function() -- Line: 1555
                                            -- upvalues: TweenService (ref), descendant (copy), Able (ref), u161 (copy)
                                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            Able({
                                                On = false,
                                                FX = u161
                                            });
                                        end);
                                    end;
                                end;
                            end);
                        end,

                        function() -- Line: 1570
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixSlash (copy), TweenService (copy), FixHit (copy), PlayAttachment (copy), Able (copy)
                            task.spawn(function() -- Line: 1571, Name: Slash2
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixSlash (ref), TweenService (ref), FixHit (ref), PlayAttachment (ref), Able (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local u163 = QuickFX({
                                    FX = IceSlashVFX.Slash2,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(-2.163908004760742, -0.3353860378265381, -3.987692356109619) * CFrame.Angles(-0.13057319819927216, -2.878389358520508, -2.6016945838928223)
                                });
                                FixSlash(u163);
                                u163:ScaleTo(2);
                                TweenService:Create(u163.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                                local v164 = QuickFX({
                                    FX = IceSlashVFX.M2,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.8265018463134766, 0.019999980926513672, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v164:ScaleTo(2);
                                FixHit(v164);
                                PlayAttachment(v164);

                                for _, descendant in pairs(u163:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local Width0 = descendant.Width0;
                                        local Width1 = descendant.Width1;
                                        descendant.Width0 = 0;
                                        descendant.Width1 = 0;
                                        Able({
                                            On = true,
                                            FX = u163
                                        });
                                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Width0 = Width0,
                                            Width1 = Width1
                                        }):Play();
                                        task.delay(0.1, function() -- Line: 1602
                                            -- upvalues: TweenService (ref), descendant (copy), Able (ref), u163 (copy)
                                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            Able({
                                                On = false,
                                                FX = u163
                                            });
                                        end);
                                    end;
                                end;
                            end);
                        end,

                        function() -- Line: 1614
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixSlash (copy), TweenService (copy), FixHit (copy), PlayAttachment (copy), Able (copy)
                            task.spawn(function() -- Line: 1615, Name: Slash3
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixSlash (ref), TweenService (ref), FixHit (ref), PlayAttachment (ref), Able (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(0, 0, -15) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local u165 = QuickFX({
                                    FX = IceSlashVFX.Slash3,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(2.7578697204589844, 0.036281585693359375, -4.87127685546875) * CFrame.Angles(-0.1683008074760437, 2.90043568611145, -0.5081411600112915)
                                });
                                FixSlash(u165);
                                u165:ScaleTo(2);
                                TweenService:Create(u165.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                                local v166 = QuickFX({
                                    FX = IceSlashVFX.M3,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.8265018463134766, 0.7760000228881836, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v166:ScaleTo(2);
                                FixHit(v166);
                                PlayAttachment(v166);

                                for _, descendant in pairs(u165:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local Width0 = descendant.Width0;
                                        local Width1 = descendant.Width1;
                                        descendant.Width0 = 0;
                                        descendant.Width1 = 0;
                                        Able({
                                            On = true,
                                            FX = u165
                                        });
                                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Width0 = Width0,
                                            Width1 = Width1
                                        }):Play();
                                        task.delay(0.1, function() -- Line: 1646
                                            -- upvalues: TweenService (ref), descendant (copy), Able (ref), u165 (copy)
                                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            Able({
                                                On = false,
                                                FX = u165
                                            });
                                        end);
                                    end;
                                end;
                            end);
                        end,

                        function() -- Line: 1658
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixSlash (copy), TweenService (copy), FixHit (copy), PlayAttachment (copy), Able (copy)
                            task.spawn(function() -- Line: 1659, Name: Slash4
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixSlash (ref), TweenService (ref), FixHit (ref), PlayAttachment (ref), Able (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(5, 0, -15) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local u167 = QuickFX({
                                    FX = IceSlashVFX.Slash4,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(-1.832132339477539, -0.32503342628479004, -3.917156219482422) * CFrame.Angles(0.07263929396867752, 3.119556427001953, 0.014142768457531929)
                                });
                                FixSlash(u167);
                                u167:ScaleTo(2);
                                TweenService:Create(u167.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                                local v168 = QuickFX({
                                    FX = IceSlashVFX.M4,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.8265018463134766, 0.03465628623962402, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v168:ScaleTo(2);
                                FixHit(v168);
                                PlayAttachment(v168);

                                for _, descendant in pairs(u167:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local Width0 = descendant.Width0;
                                        local Width1 = descendant.Width1;
                                        descendant.Width0 = 0;
                                        descendant.Width1 = 0;
                                        Able({
                                            On = true,
                                            FX = u167
                                        });
                                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Width0 = Width0,
                                            Width1 = Width1
                                        }):Play();
                                        task.delay(0.1, function() -- Line: 1690
                                            -- upvalues: TweenService (ref), descendant (copy), Able (ref), u167 (copy)
                                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            Able({
                                                On = false,
                                                FX = u167
                                            });
                                        end);
                                    end;
                                end;
                            end);
                        end,

                        function() -- Line: 1702
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixSlash (copy), TweenService (copy), FixHit (copy), PlayAttachment (copy), Able (copy)
                            task.spawn(function() -- Line: 1703, Name: Slash5
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixSlash (ref), TweenService (ref), FixHit (ref), PlayAttachment (ref), Able (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(-5, 0, -15) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local u169 = QuickFX({
                                    FX = IceSlashVFX.Slash5,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(-3.9298572540283203, 1.3694567680358887, -3.555990219116211) * CFrame.Angles(0.1999327391386032, 2.957465648651123, -2.918327808380127)
                                });
                                FixSlash(u169);
                                u169:ScaleTo(2);
                                TweenService:Create(u169.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                                local v170 = QuickFX({
                                    FX = IceSlashVFX.M5,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.8395023345947266, -0.1119997501373291, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v170:ScaleTo(2);
                                FixHit(v170);
                                PlayAttachment(v170);

                                for _, descendant in pairs(u169:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local Width0 = descendant.Width0;
                                        local Width1 = descendant.Width1;
                                        descendant.Width0 = 0;
                                        descendant.Width1 = 0;
                                        Able({
                                            On = true,
                                            FX = u169
                                        });
                                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Width0 = Width0,
                                            Width1 = Width1
                                        }):Play();
                                        task.delay(0.1, function() -- Line: 1734
                                            -- upvalues: TweenService (ref), descendant (copy), Able (ref), u169 (copy)
                                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            Able({
                                                On = false,
                                                FX = u169
                                            });
                                        end);
                                    end;
                                end;
                            end);
                        end,

                        function() -- Line: 1746
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixSlash (copy), TweenService (copy), FixHit (copy), PlayAttachment (copy), Able (copy)
                            task.spawn(function() -- Line: 1748, Name: Slash6
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixSlash (ref), TweenService (ref), FixHit (ref), PlayAttachment (ref), Able (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(-2, 0, -15) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local u171 = QuickFX({
                                    FX = IceSlashVFX.Slash6,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(-0.5866584777832031, 0.785428524017334, -3.0199074745178223) * CFrame.Angles(0.07589425891637802, 3.140465021133423, 0.2941010296344757)
                                });
                                FixSlash(u171);
                                u171:ScaleTo(2);
                                TweenService:Create(u171.PrimaryPart, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                                local v172 = QuickFX({
                                    FX = IceSlashVFX.M6,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.3605022430419922, 2.1114511489868164, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v172:ScaleTo(2);
                                FixHit(v172);
                                PlayAttachment(v172);

                                for _, descendant in pairs(u171:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local Width0 = descendant.Width0;
                                        local Width1 = descendant.Width1;
                                        descendant.Width0 = 0;
                                        descendant.Width1 = 0;
                                        Able({
                                            On = true,
                                            FX = u171
                                        });
                                        TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                            Width0 = Width0,
                                            Width1 = Width1
                                        }):Play();
                                        task.delay(0.1, function() -- Line: 1778
                                            -- upvalues: TweenService (ref), descendant (copy), Able (ref), u171 (copy)
                                            TweenService:Create(descendant, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                                Width0 = 0,
                                                Width1 = 0
                                            }):Play();
                                            Able({
                                                On = false,
                                                FX = u171
                                            });
                                        end);
                                    end;
                                end;
                            end);
                        end,

                        function() -- Line: 1790
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixHit (copy), PlayAttachment (copy)
                            task.spawn(function() -- Line: 1791, Name: Slash7
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixHit (ref), PlayAttachment (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(7, 0, -16) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local v173 = QuickFX({
                                    FX = IceSlashVFX.M7,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.3605022430419922, 2.1114511489868164, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v173:ScaleTo(2);
                                FixHit(v173);
                                PlayAttachment(v173);
                            end);
                        end,

                        function() -- Line: 1810
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixHit (copy), PlayAttachment (copy)
                            task.spawn(function() -- Line: 1811, Name: Slash8
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixHit (ref), PlayAttachment (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(-7, 0, -16) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local v174 = QuickFX({
                                    FX = IceSlashVFX.M8,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.3605022430419922, 0.4978914260864258, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v174:ScaleTo(2);
                                FixHit(v174);
                                PlayAttachment(v174);
                            end);
                        end,

                        function() -- Line: 1828
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixHit (copy), PlayAttachment (copy)
                            task.spawn(function() -- Line: 1829, Name: Slash9
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixHit (ref), PlayAttachment (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(7, 0, -16) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local v175 = QuickFX({
                                    FX = IceSlashVFX.M9,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.3865013122558594, 0.4716472625732422, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v175:ScaleTo(2);
                                FixHit(v175);
                                PlayAttachment(v175);
                            end);
                        end,

                        function() -- Line: 1844
                            -- upvalues: IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixHit (copy), PlayAttachment (copy)
                            task.spawn(function() -- Line: 1845, Name: Slash10
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixHit (ref), PlayAttachment (ref)
                                IceShard(HumanoidRootPart.CFrame * CFrame.new(-7, 0, -16) * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                local v176 = QuickFX({
                                    FX = IceSlashVFX.M10,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.3865013122558594, 0.3755989074707031, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v176:ScaleTo(2);
                                FixHit(v176);
                                PlayAttachment(v176);
                            end);
                        end
                    };
                    local u178 = {};

                    for i, v in pairs({
                        slash = function() -- Line: 1864
                            -- upvalues: u157 (ref), u160 (copy), u177 (copy)
                            u157 = u157 + 1;
                            spawn(function() -- Line: 1867
                                -- upvalues: u160 (ref)
                                u160(3.35, 0.165);
                            end);
                            u177[u157]();
                        end,

                        heavyslash = function() -- Line: 1873
                            -- upvalues: u160 (copy), IceShard (copy), HumanoidRootPart (copy), QuickFX (copy), IceSlashVFX (copy), u129 (copy), FixHit (copy), PlayAttachment (copy), dtwait (copy), Sword (copy), ts (ref), u155 (ref)
                            spawn(function() -- Line: 1875
                                -- upvalues: u160 (ref)
                                u160(5, 0.35);
                            end);

                            local function Slash11() -- Line: 1879
                                -- upvalues: IceShard (ref), HumanoidRootPart (ref), QuickFX (ref), IceSlashVFX (ref), u129 (ref), FixHit (ref), PlayAttachment (ref), dtwait (ref)
                                for i = 1, 8 do
                                    IceShard(HumanoidRootPart.CFrame * CFrame.Angles(0, 5.092958178940651 * i, 0) * CFrame.new(-30, 0, 0) * CFrame.Angles(0.7853981633974483, 0, 0));
                                    local _ = i;
                                end;

                                local v179 = QuickFX({
                                    FX = IceSlashVFX.M11,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.3865013122558594, 0.3755989074707031, -0.17723464965820312) * CFrame.Angles(-0, 1.5707963705062866, 0)
                                });
                                v179:ScaleTo(2);
                                FixHit(v179);
                                PlayAttachment(v179);
                                dtwait(0.1);
                                local v180 = QuickFX({
                                    FX = IceSlashVFX.LastSlashFx,
                                    Maid = u129._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(-0.12449836730957031, 0.14299988746643066, 0.19876539707183838)
                                });
                                v180:ScaleTo(2);
                                FixHit(v180);
                                PlayAttachment(v180);
                            end;

                            task.delay(0.65, function() -- Line: 1914
                                -- upvalues: Sword (ref), ts (ref), u155 (ref)
                                for _, descendant in pairs(Sword:GetDescendants()) do
                                    if descendant:IsA("Trail") or descendant:IsA("Beam") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                ts:Create(u155, TweenInfo.new(0.5), {
                                    Transparency = 1
                                }):Play();

                                for _, descendant in pairs(u155:GetDescendants()) do
                                    if descendant:IsA("Trail") or descendant:IsA("Beam") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end);
                            task.spawn(Slash11);
                        end
                    }) do
                        local u181 = v131:GetMarkerReachedSignal(i):Connect(function() -- Line: 1940
                            -- upvalues: i (copy), u178 (copy), v (copy)
                            if i == "heavyslash" then
                                task.delay(0.5, function() -- Line: 1943
                                    -- upvalues: u178 (ref)
                                    for _, v2 in pairs(u178) do
                                        v2:Disconnect();
                                    end;
                                end);
                            end;

                            return v();
                        end);
                        table.insert(u178, u181);
                        task.delay(13, function() -- Line: 1955
                            -- upvalues: u181 (ref)
                            if u181 then
                                return u181:Disconnect();
                            end;
                        end);
                    end;

                    return CONTINUE;
                end;

                bv:SetAttribute("Fallout", 0.96);
                bv:SetAttribute("Speed", 100);
                task.delay(2.367 - TimePosition, function() -- Line: 1222
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 100);
                end);
                task.delay(2.7 - TimePosition, function() -- Line: 1226
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 100);
                end);
                task.delay(3 - TimePosition, function() -- Line: 1230
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 125);
                    bv:SetAttribute("Fallout", 0.93);
                end);
                task.delay(3.8 - TimePosition, function() -- Line: 1235
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 25);
                    bv:SetAttribute("Fallout", 0.96);
                end);
                task.delay(4 - TimePosition, function() -- Line: 1240
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 100);
                    bv:SetAttribute("Fallout", 0.93);
                end);
                task.delay(4.333 - TimePosition, function() -- Line: 1245
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 100);
                end);
                task.delay(4.668 - TimePosition, function() -- Line: 1249
                    -- upvalues: bv (copy), ts (ref)
                    bv:SetAttribute("Speed", 35);
                    local NumberValue = Instance.new("NumberValue");
                    NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 1253
                        -- upvalues: bv (ref), NumberValue (copy)
                        bv:SetAttribute("Fallout", NumberValue.Value);
                    end);
                    NumberValue.Value = 1.15;
                    game:GetService("Debris"):AddItem(NumberValue, 2);
                    ts:Create(NumberValue, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 0.96
                    }):Play();
                end);
                task.delay(5.4 - TimePosition, function() -- Line: 1263
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 110);
                end);
                task.delay(5.7 - TimePosition, function() -- Line: 1267
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 70);
                    bv:SetAttribute("Fallout", 0.96);
                end);
                task.delay(6.05 - TimePosition, function() -- Line: 1272
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 100);
                    bv:SetAttribute("Fallout", 0.932);
                end);
                task.delay(6.6 - TimePosition, function() -- Line: 1277
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 100);
                    bv:SetAttribute("Fallout", 0.956);
                end);
                task.delay(7.667 - TimePosition, function() -- Line: 1282
                    -- upvalues: bv (copy)
                    bv:SetAttribute("Speed", 100);
                    bv:SetAttribute("Fallout", 0.88);
                end);
            end,

            IceSkateParts = function(p182, p183, p184, p185) -- Line: 1964, Name: IceSkateParts
                -- upvalues: incam (copy), ts (copy), CONTINUE (copy)
                local IcePathPart = game.ReplicatedStorage.Resources.IcePathPart;
                local PrimaryPart = p182.Char.PrimaryPart;
                local v186 = tick();
                local v187 = nil;

                for _, v in pairs(p182.Char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://108974035701442" or v.Animation.AnimationId == "rbxassetid://112620365240235" then
                        v187 = v;
                        break;
                    end;
                end;

                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built };
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                local v188;

                if p182.Faster then
                    v188 = 1.8;
                else
                    v188 = 1.965;
                end;

                while task.wait(0.065) and (v188 > tick() - v186 and (v187.IsPlaying and (p182.Char and p182.Char.Parent))) do
                    if incam(p182.Char.PrimaryPart.Position) then
                        local v189 = PrimaryPart.CFrame * CFrame.new(0, 4, -10);
                        local v190 = workspace:Raycast(v189.p, Vector3.new(0, -10, 0), RaycastParams_new_ret);

                        if v190 then
                            if v190.Material ~= Enum.Material.Ice then
                                local v191 = IcePathPart:Clone();
                                game.Debris:AddItem(v191, 1);
                                v191.Parent = workspace;
                                local CFrame_new_ret = CFrame.new(v190.Position, v190.Position + v190.Normal);
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                v191.CFrame = CFrame_new_ret * CFrame_Angles(1.5707963267948966, math.rad(math_random_ret), 0);
                                local Destruction = require(game.ReplicatedStorage.Destruction);
                                local v192, v193 = Destruction.RidePart(v190.Position);

                                if v192 and (v193 and (not Destruction.RideRests or Destruction.RideRests(v191) ~= "world")) then
                                    local CFrameValue = Instance.new("CFrameValue");
                                    CFrameValue.Value = v191.CFrame;
                                    Destruction.RideFollow(v191, CFrameValue, v192, v193:Inverse(), 1);
                                    game.Debris:AddItem(CFrameValue, 2);
                                end;

                                ts:Create(v191, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                                    Transparency = 1
                                }):Play();
                            end;
                        else
                            local v194 = IcePathPart:Clone();
                            game.Debris:AddItem(v194, 1);
                            v194.Parent = workspace;
                            local CFrame_new_ret = CFrame.new(v189.p - Vector3.new(0, 10, 0));
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            v194.CFrame = CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0);
                            ts:Create(v194, TweenInfo.new(1, Enum.EasingStyle.Linear), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            FixPhysicsLoop = function(p195, p196, p197, p198) -- Line: 2040, Name: FixPhysicsLoop
                -- upvalues: CONTINUE (copy)
                local v199 = {
                    [2] = p197.Torso.Neck
                };
                local C0 = v199[2].C0;
                local v200 = tick();
                local v201 = tick();
                local v202 = false;

                while tick() - v200 < 3 and (p197 and p197.Parent) do
                    if not (p197:FindFirstChild("Ragdoll") or v202) then
                        v201 = tick();
                        v202 = true;
                    end;

                    if v202 and tick() - v201 >= 0.75 then
                        return CONTINUE;
                    end;

                    v199[2].C0 = C0 * CFrame.new(1e-8, 0, 0);
                    task.wait();
                    v199[2].C0 = C0;
                end;
            end,

            IceHammerCurrent = function(p203, p204, p205, p206) -- Line: 2074, Name: IceHammerCurrent
                -- upvalues: Shared (copy), smartEmit (copy), CONTINUE (copy)
                local HammerVfx = game.ReplicatedStorage.Resources.HammerVfx;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local _ = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local _ = library.EFP;
                local _ = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local Able = library.Able;
                local _ = library.LifeScale;
                local QuickFX = library.QuickFX;
                local _ = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                require(game.ReplicatedStorage.MeshFlipbooks);
                Random.new();
                game:GetService("TweenService");
                game:GetService("PhysicsService");
                local Char = p203.Char;
                local Humanoid = Char.Humanoid;
                local HumanoidRootPart = Char.HumanoidRootPart;
                local u207 = setmetatable({}, Skill);
                u207._maid = Maid.new();
                local u208 = false;
                local u209 = Char == game.Players.LocalPlayer.Character;

                local function _() -- Line: 2117
                    -- upvalues: u208 (ref), u207 (copy)
                    if not u208 then
                        u208 = true;
                        u207._maid:doCleaning();
                    end;
                end;

                task.delay(15, function() -- Line: 2124
                    -- upvalues: u208 (ref), u207 (copy)
                    if not u208 then
                        u208 = true;
                        u207._maid:doCleaning();
                    end;
                end);
                local v210 = nil;

                for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == p203.Anim then
                        v210 = v;
                        break;
                    end;
                end;

                local PrimaryPart = p203.Hammer.PrimaryPart;
                local u211 = nil;
                task.spawn(function() -- Line: 2142, Name: AuraEvent
                    -- upvalues: Shared (ref), HammerVfx (copy), u207 (copy), PrimaryPart (ref), u211 (ref), smartEmit (ref)
                    local v212 = Shared.g_QuickWeldNew({
                        FX = HammerVfx.ExtraHammer,
                        Maid = u207._maid,
                        P = PrimaryPart
                    });
                    v212.Parent = PrimaryPart;
                    u211 = v212;

                    for _, child in pairs(v212:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            smartEmit(child, child:GetAttribute("EmitCount"));
                        end;
                    end;
                end);

                if u209 then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 2
                    });
                end;

                local u213 = 0;
                local u214 = nil;
                u214 = v210:GetMarkerReachedSignal("smash"):Connect(function() -- Line: 2165
                    -- upvalues: HumanoidRootPart (copy), u213 (ref), u209 (copy), Shared (ref), QuickFX (copy), HammerVfx (copy), u207 (copy), PlayAttachment (copy), PrimaryPart (ref), dtwait (copy), Able (copy), u211 (ref), u214 (ref)
                    u213 = u213 + 1;

                    if (game.Players.LocalPlayer.Character.PrimaryPart.Position - HumanoidRootPart.Position).Magnitude <= 30 or u209 then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = u213 == 1 and 3 or 6,
                            Last = u213 == 1 and 0.135 or 0.4
                        });
                    end;

                    if u213 == 1 then
                        task.spawn(function() -- Line: 2180, Name: Boom
                            -- upvalues: QuickFX (ref), HammerVfx (ref), u207 (ref), HumanoidRootPart (ref), PlayAttachment (ref)
                            local v215 = QuickFX({
                                FX = HammerVfx.SlamFx,
                                Maid = u207._maid,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.49, -5)
                            });
                            v215:ScaleTo(1.5);
                            PlayAttachment(v215);
                        end);
                        task.delay(1, function() -- Line: 2187
                            -- upvalues: u209 (ref), Shared (ref), QuickFX (ref), HammerVfx (ref), u207 (ref), HumanoidRootPart (ref), PlayAttachment (ref), PrimaryPart (ref), dtwait (ref), Able (ref)
                            if u209 then
                                task.delay(0.1, function() -- Line: 2188
                                    -- upvalues: Shared (ref)
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 2
                                    });
                                end);
                            end;

                            task.spawn(function() -- Line: 2196, Name: Flame
                                -- upvalues: QuickFX (ref), HammerVfx (ref), u207 (ref), HumanoidRootPart (ref), PlayAttachment (ref), PrimaryPart (ref), dtwait (ref), Able (ref)
                                PlayAttachment((QuickFX({
                                    FX = HammerVfx.FloorFx,
                                    Maid = u207._maid,
                                    Anchor = HumanoidRootPart.CFrame * CFrame.new(0.053896427154541016, -2.999500036239624, -0.5699794292449951)
                                })));
                                local ExtraHammer = PrimaryPart:FindFirstChild("ExtraHammer");

                                if ExtraHammer then
                                    for _, child in pairs(ExtraHammer.Attachment:GetChildren()) do
                                        child.Enabled = true;
                                    end;

                                    dtwait(0.1);
                                    Able({
                                        On = false,
                                        FX = ExtraHammer.Attachment
                                    });
                                end;
                            end);
                        end);
                    end;

                    if u213 == 2 then
                        task.spawn(function() -- Line: 2214, Name: Boom2
                            -- upvalues: QuickFX (ref), HammerVfx (ref), u207 (ref), HumanoidRootPart (ref), PlayAttachment (ref)
                            local v216 = QuickFX({
                                FX = HammerVfx.Slam2Fx,
                                Maid = u207._maid,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.49, -5)
                            });
                            v216:ScaleTo(2);
                            PlayAttachment(v216);
                        end);
                        task.delay(0.7, function() -- Line: 2221
                            -- upvalues: u211 (ref)
                            if u211 then
                                for _, descendant in pairs(u211:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                game.Debris:AddItem(u211, 2);
                            end;
                        end);

                        return u214:Disconnect();
                    end;
                end);
                task.delay(5, function() -- Line: 2237
                    -- upvalues: u214 (ref)
                    if u214 then
                        return u214:Disconnect();
                    end;
                end);

                return CONTINUE;
            end,

            ForceCollision = function(p217, p218, p219, p220) -- Line: 2245, Name: ForceCollision
                -- upvalues: CONTINUE (copy)
                local Part = p217.Part;
                local u221 = Part:GetPropertyChangedSignal("CanCollide"):Connect(function() -- Line: 2248
                    -- upvalues: Part (copy)
                    Part.CanCollide = false;
                end);
                task.delay(40, function() -- Line: 2252
                    -- upvalues: u221 (ref)
                    if u221 then
                        return u221:Disconnect();
                    end;
                end);

                return CONTINUE;
            end,

            Hidewall = function(p222, p223, p224, p225) -- Line: 2262, Name: Hidewall
                -- upvalues: ts (copy), CONTINUE (copy)
                for _, descendant in pairs(p222.wall:GetDescendants()) do
                    if descendant:IsA("MeshPart") or descendant:IsA("Part") then
                        ts:Create(descendant, TweenInfo.new(0.5), {
                            Transparency = 1
                        }):Play();
                    end;
                end;

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 2278
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local smartEmit = Shared.smartEmit;

        return {
            GrandFissureFinisher = function(u226, p227, u228, p229) -- Line: 2291, Name: GrandFissureFinisher
                -- upvalues: Shared (copy), Lib (copy), smartEmit (copy), CONTINUE (copy)
                local GrandFissureFinisher = game.ReplicatedStorage.Resources.GrandFissureFinisher;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local PlayTween = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local EFP = library.EFP;
                local PlayMesh = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local Able = library.Able;
                local LifeScale = library.LifeScale;
                local QuickFX = library.QuickFX;
                local _ = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                local MeshFlipbooks = require(game.ReplicatedStorage.MeshFlipbooks);
                local Random_new_ret = Random.new();
                local TweenService = game:GetService("TweenService");
                game:GetService("PhysicsService");
                local RealChar = u226.RealChar;
                local Victim = u226.Victim;
                local _ = RealChar.Humanoid;
                local HumanoidRootPart = RealChar.HumanoidRootPart;
                local _ = Victim.HumanoidRootPart;
                local Dragon = u226.Dragon;
                local Wall = u226.Wall;
                local MaterialPart = Wall.MaterialPart;
                local MainBone = Wall.RootPart["(Don\'t use)"].MainBone;
                local u230 = setmetatable({}, Skill);
                u230._maid = Maid.new();
                local u231 = false;

                local function _() -- Line: 2343
                    -- upvalues: u231 (ref), u230 (copy)
                    if not u231 then
                        u231 = true;
                        u230._maid:doCleaning();
                    end;
                end;

                task.delay(15, function() -- Line: 2350
                    -- upvalues: u231 (ref), u230 (copy)
                    if not u231 then
                        u231 = true;
                        u230._maid:doCleaning();
                    end;
                end);

                local function camshake(p232, p233) -- Line: 2354
                    -- upvalues: Victim (copy), RealChar (copy), Shared (ref)
                    local Character = game.Players.LocalPlayer.Character;

                    if Victim == Character or RealChar == Character then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = p232,
                            Last = p233
                        });
                    end;
                end;

                task.delay(10.825, function() -- Line: 2365
                    -- upvalues: Victim (copy), RealChar (copy), GrandFissureFinisher (copy), u226 (copy), HumanoidRootPart (copy), u228 (copy), Shared (ref)
                    local Character = game.Players.LocalPlayer.Character;

                    if Victim == Character or RealChar == Character then
                        local u234 = {};

                        local function setTransparency(p235, p236) -- Line: 2369
                            -- upvalues: u234 (copy)
                            if p236 == 0 then
                                for i, v in pairs(u234) do
                                    i.Transparency = v;
                                end;

                                return;
                            end;

                            for _, descendant in pairs(p235:GetDescendants()) do
                                if (descendant:IsA("Part") or (descendant:IsA("MeshPart") or (descendant:IsA("Decal") or descendant:IsA("UnionOperation")))) and not descendant:GetAttribute("WeaponProperty") then
                                    u234[descendant] = descendant:GetAttribute("HiddenTransparency") or descendant.Transparency;
                                    descendant.Transparency = p236;
                                end;
                            end;
                        end;

                        task.delay(0.2, function() -- Line: 2387
                            -- upvalues: Character (copy), RealChar (ref), setTransparency (copy), Victim (ref)
                            if Character == RealChar then
                                setTransparency(Victim, 1);
                            end;
                        end);
                        spawn(function() -- Line: 2393
                            -- upvalues: GrandFissureFinisher (ref), u226 (ref), HumanoidRootPart (ref), Victim (ref), u234 (copy)
                            shared.CutsceneEvent({
                                SpecificStart = 614,
                                smooth = true,
                                ForceAco = true,
                                SpecificRig = GrandFissureFinisher.WallFull,
                                Char = u226.RealChar
                            });
                            local u237 = GrandFissureFinisher.Speedline1:Clone();
                            game.Debris:AddItem(u237, 4);
                            u237.Parent = workspace.Thrown;
                            u237.CFrame = HumanoidRootPart.CFrame * CFrame.new(-0.640930176, -1.64398897, 3.82647705, 1, 0, 0, 0, 1, 0, 0, 0, 1);
                            local u238 = GrandFissureFinisher.Speedline2:Clone();
                            game.Debris:AddItem(u238, 4);
                            u238.Parent = workspace.Thrown;
                            u238.CFrame = HumanoidRootPart.CFrame * CFrame.new(-0.614929199, 0.559209824, 1.01016235, 1, 0, 0, 0, 1, 0, 0, 0, 1);

                            for i, v in pairs(u234) do
                                i.Transparency = v;
                            end;

                            task.delay(1.3, function() -- Line: 2416
                                -- upvalues: Victim (ref), u234 (ref), u237 (copy), u238 (copy)
                                for i, v in pairs(u234) do
                                    i.Transparency = v;
                                end;

                                for _, descendant in pairs(u237:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                for _, descendant in pairs(u238:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") or descendant:IsA("Beam") then
                                        descendant.Enabled = false;
                                    end;
                                end;
                            end);
                        end);
                        task.delay(1.4, function() -- Line: 2432
                            -- upvalues: u228 (ref), Shared (ref)
                            local Accessory = Instance.new("Accessory");
                            Accessory.Name = "stoprncam";
                            Accessory.Parent = u228;
                            game.Debris:AddItem(Accessory, 1);
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 8,
                                Last = 1
                            });
                        end);
                    end;
                end);
                task.spawn(function() -- Line: 2447, Name: WallEvent
                    -- upvalues: PlayMesh (copy), GrandFissureFinisher (copy), HumanoidRootPart (copy), QuickFX (copy), u230 (copy), PlayAttachment (copy)
                    PlayMesh({
                        Model = GrandFissureFinisher.WallSpawnWind:Clone(),
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -2, -20) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966),
                        Info = TweenInfo.new(0.86, Enum.EasingStyle.Exponential)
                    });
                    PlayMesh({
                        Model = GrandFissureFinisher.WallSpawnWind2:Clone(),
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966),
                        Info = TweenInfo.new(0.25, Enum.EasingStyle.Sine)
                    });
                    PlayAttachment((QuickFX({
                        FX = GrandFissureFinisher.Pls,
                        Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -8) * CFrame.Angles(0, 0, 0),
                        Maid = u230._maid
                    })));
                end);
                task.delay(0.5, function() -- Line: 2460
                    -- upvalues: Victim (copy), RealChar (copy), Shared (ref), QuickFX (copy), GrandFissureFinisher (copy), HumanoidRootPart (copy), u230 (copy), LifeScale (copy), PlayAttachment (copy), Victim (copy), MaterialPart (copy)
                    task.spawn(function() -- Line: 2461, Name: JumpEvent
                        -- upvalues: Victim (ref), RealChar (ref), Shared (ref), QuickFX (ref), GrandFissureFinisher (ref), HumanoidRootPart (ref), u230 (ref), LifeScale (ref), PlayAttachment (ref), Victim (ref), MaterialPart (ref)
                        local Character = game.Players.LocalPlayer.Character;

                        if Victim == Character or RealChar == Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 2,
                                Last = 0.2
                            });
                        end;

                        local v239 = QuickFX({
                            FX = GrandFissureFinisher.jump,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(0.7853981633974483, 0, 0),
                            Maid = u230._maid
                        });
                        v239:ScaleTo(2);
                        LifeScale({
                            Scale = 2,
                            FX = v239
                        });
                        PlayAttachment(v239);
                        local v240 = QuickFX({
                            FX = GrandFissureFinisher.OtherSMoke,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0) * CFrame.Angles(3.141592653589793, 0, 0),
                            Maid = u230._maid
                        });
                        v240:ScaleTo(3);
                        LifeScale({
                            Scale = 2,
                            FX = v240
                        });
                        PlayAttachment(v240);
                        PlayAttachment((QuickFX({
                            FX = GrandFissureFinisher.HitFX,
                            Anchor = Victim.Torso.CFrame,
                            Maid = u230._maid
                        })));
                        task.delay(0.15, function() -- Line: 2478
                            -- upvalues: PlayAttachment (ref), MaterialPart (ref)
                            PlayAttachment(MaterialPart.wallslam);
                        end);
                    end);
                end);
                task.delay(1.1, function() -- Line: 2486
                    -- upvalues: QuickFX (copy), GrandFissureFinisher (copy), Victim (copy), HumanoidRootPart (copy), u230 (copy), PlayAttachment (copy), Victim (copy), RealChar (copy), Shared (ref), Dragon (copy), TweenService (copy), Able (copy), Random_new_ret (copy), PlayMesh (copy), dtwait (copy)
                    task.delay(0.15, function() -- Line: 2488
                        -- upvalues: QuickFX (ref), GrandFissureFinisher (ref), Victim (ref), HumanoidRootPart (ref), u230 (ref), PlayAttachment (ref)
                        PlayAttachment((QuickFX({
                            FX = GrandFissureFinisher.Bite,
                            Anchor = Victim.HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * -1.5, 0),
                            Maid = u230._maid
                        })));
                    end);
                    task.spawn(function() -- Line: 2494, Name: DragonSpawn
                        -- upvalues: Victim (ref), RealChar (ref), Shared (ref), Dragon (ref), TweenService (ref), u230 (ref), GrandFissureFinisher (ref), Able (ref), PlayAttachment (ref), Random_new_ret (ref), PlayMesh (ref), dtwait (ref)
                        local Character = game.Players.LocalPlayer.Character;

                        if Victim == Character or RealChar == Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 2,
                                Last = 0.1
                            });
                        end;

                        for _, child in pairs(Dragon:GetChildren()) do
                            if child:IsA("MeshPart") then
                                TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Transparency = 0
                                }):Play();
                            end;
                        end;

                        local u241 = u230._maid:give(GrandFissureFinisher.Elden:Clone());
                        u241:ScaleTo(1.4);
                        u241.Parent = Dragon;
                        Able({
                            On = true,
                            FX = u241
                        });
                        PlayAttachment(u241);
                        task.spawn(function() -- Line: 2512
                            -- upvalues: Dragon (ref), u241 (copy), GrandFissureFinisher (ref), Random_new_ret (ref), PlayMesh (ref)
                            local v242 = tick();
                            local v243 = 0;

                            while Dragon.Parent and tick() - v242 < 4.4 do
                                v243 = v243 + 1;
                                u241:PivotTo(Dragon.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, -4, -5) * CFrame.Angles(-1.7453292519943295, 0, 0));

                                if v243 % 4 == 0 then
                                    for i = 1, 2 do
                                        local v244 = GrandFissureFinisher.WindPurp:Clone();
                                        v244:ScaleTo(Random_new_ret:NextNumber(2, 3) * 0.6);
                                        local v245 = {
                                            T = 0,
                                            Model = v244
                                        };
                                        local v246 = Dragon.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, 15, 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local v247 = Random_new_ret:NextNumber(-15, 15);
                                        local math_rad_ret = math.rad(v247);
                                        local v248 = Random_new_ret:NextNumber(0, 360);
                                        local math_rad_ret2 = math.rad(v248);
                                        local v249 = Random_new_ret:NextNumber(-15, 15);
                                        v245.Anchor = v246 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v249)));
                                        v245.Info = TweenInfo.new(Random_new_ret:NextNumber(0.2, 0.27), Enum.EasingStyle.Sine);
                                        PlayMesh(v245);
                                        local _ = i;
                                    end;
                                end;

                                task.wait();
                            end;
                        end);
                        dtwait(4);
                        Able({
                            On = false,
                            FX = Dragon
                        });

                        for _, child in pairs(Dragon:GetChildren()) do
                            if child:IsA("BasePart") then
                                TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;
                    end);
                end);
                task.delay(1.785, function() -- Line: 2551
                    -- upvalues: Victim (copy), RealChar (copy), Shared (ref), u230 (copy), GrandFissureFinisher (copy), TweenService (copy), Random_new_ret (copy), Lib (ref), PlayTween (copy), RealChar (copy), EFP (copy), dtwait (copy), MeshFlipbooks (copy), HumanoidRootPart (copy), QuickFX (copy), LifeScale (copy), PlayAttachment (copy)
                    task.spawn(function() -- Line: 2552, Name: SpinEvent
                        -- upvalues: Victim (ref), RealChar (ref), Shared (ref), u230 (ref), GrandFissureFinisher (ref), TweenService (ref), Random_new_ret (ref), Lib (ref), PlayTween (ref), RealChar (ref), EFP (ref), dtwait (ref), MeshFlipbooks (ref), HumanoidRootPart (ref), QuickFX (ref), LifeScale (ref), PlayAttachment (ref)
                        task.spawn(function() -- Line: 2553
                            -- upvalues: Victim (ref), RealChar (ref), Shared (ref), u230 (ref), GrandFissureFinisher (ref), TweenService (ref), Random_new_ret (ref), Lib (ref), PlayTween (ref), RealChar (ref), EFP (ref), dtwait (ref)
                            local v250 = {};
                            local u251 = {};
                            local Character = game.Players.LocalPlayer.Character;

                            if Victim == Character or RealChar == Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 1,
                                    Last = 0.5
                                });
                            end;

                            for i = 1, 6 do
                                local u252 = u230._maid:give(GrandFissureFinisher.Dragons:Clone());
                                local u253 = u230._maid:give(Instance.new("NumberValue"));
                                u230._maid:giveTask(u253.Changed:Connect(function() -- Line: 2562
                                    -- upvalues: u252 (copy), u253 (copy)
                                    u252:ScaleTo(u253.Value);
                                end));
                                u253.Value = 0.2;
                                TweenService:Create(u253, TweenInfo.new(Random_new_ret:NextNumber(0.7, 1.5), Enum.EasingStyle.Sine), {
                                    Value = Random_new_ret:NextNumber(0.7, 1.2)
                                }):Play();
                                local PrimaryPart = u252.PrimaryPart;
                                local v254 = Lib.getTorsoCF(RealChar) * CFrame.new(Random_new_ret:NextNumber(-0.5, 0.5), Random_new_ret:NextNumber(-0.5, 0.5), Random_new_ret:NextNumber(-5, -1));
                                local CFrame_Angles = CFrame.Angles;
                                local math_random_ret = math.random(0, 360);
                                PrimaryPart.CFrame = v254 * CFrame_Angles(0, 0, (math.rad(math_random_ret)));
                                local _ = i;

                                for _, descendant in pairs(u252:GetDescendants()) do
                                    if descendant:IsA("Beam") then
                                        local Transparency = descendant.Transparency;
                                        descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                        descendant.TextureSpeed = Random_new_ret:NextNumber(-1, -0.5);
                                        PlayTween(descendant, {
                                            EasingStyle = "Sine",
                                            Time = Random_new_ret:NextNumber(0.3, 0.6),
                                            Goal = {
                                                Transparency = Transparency
                                            }
                                        });
                                        table.insert(v250, descendant);
                                    end;
                                end;

                                u251[u252] = {
                                    Rate = Random_new_ret:NextNumber(6, 16),
                                    Offset = RealChar.Torso.CFrame:ToObjectSpace(u252.PrimaryPart.CFrame)
                                };
                                u252.Parent = EFP;
                                game.Debris:AddItem(u252, 2);
                            end;

                            task.spawn(function() -- Line: 2592
                                -- upvalues: RealChar (ref), u251 (copy)
                                local v255 = tick();
                                local Destruction = require(game.ReplicatedStorage.Destruction);
                                local v256, v257 = Destruction.RideOf(RealChar);

                                if v256 then
                                    for i in pairs(u251) do
                                        i.PrimaryPart:SetAttribute("RideOwn", true);
                                    end;
                                end;

                                while tick() - v255 < 2 do
                                    local v258;

                                    if v256 then
                                        v258 = Destruction.RideFrame(v256);
                                    else
                                        v258 = v256;
                                    end;

                                    local v259;

                                    if v258 then
                                        if v257 then
                                            v259 = v258 * v257:Inverse();
                                        else
                                            v259 = v257;
                                        end;
                                    else
                                        v259 = v258;
                                    end;

                                    v257 = v258 or v257;

                                    for i, v in pairs(u251) do
                                        local CFrame2 = i.PrimaryPart.CFrame;

                                        if v259 then
                                            CFrame2 = v259 * CFrame2;
                                        end;

                                        i.PrimaryPart.CFrame = CFrame2:Lerp(RealChar.Torso.CFrame * v.Offset, 0.1) * CFrame.Angles(0, 0, (math.rad(v.Rate)));
                                    end;

                                    task.wait();
                                end;
                            end);
                            dtwait(0.3);

                            for _, v in pairs(v250) do
                                local v260 = Random_new_ret:NextNumber(0.6, 1);
                                PlayTween(v, {
                                    EasingStyle = "Sine",
                                    Time = v260,
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(v, v260);
                            end;
                        end);

                        local function u267(p261, p262, p263: number, p264: vector, p265: any) -- Line: 2627
                            -- upvalues: RealChar (ref), MeshFlipbooks (ref), HumanoidRootPart (ref)
                            local v266 = RealChar.Torso.CFrame * p261;
                            local Cone = MeshFlipbooks.new("Cone", MeshFlipbooks.SlashWind0, HumanoidRootPart, v266, p264, p262);
                            Cone:Play(p263);
                            Cone:TweenCFrame(v266 * CFrame.Angles(0, math.rad(-76), 0), TweenInfo.new(p263));
                        end;

                        local u268 = CFrame.new(0, 0, 0) * CFrame.Angles(-0.6108652381980153, 1.5707963267948966, 0);
                        local u269 = QuickFX({
                            FX = GrandFissureFinisher.Spinning,
                            Anchor = RealChar.Torso.CFrame * u268,
                            Maid = u230._maid
                        });
                        local u270 = u230._maid:give(Instance.new("NumberValue"));
                        u230._maid:giveTask(u270.Changed:Connect(function() -- Line: 2640
                            -- upvalues: u269 (copy), u270 (copy)
                            u269:ScaleTo(u270.Value);
                        end));
                        u270.Value = 0.2;
                        TweenService:Create(u270, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                            Value = 4.8
                        }):Play();

                        for _, descendant in pairs(u269:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                local Transparency = descendant.Transparency;
                                descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                PlayTween(descendant, {
                                    Time = 0.2,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = Transparency
                                    }
                                });
                                descendant.TextureSpeed = 5;
                                task.delay(0.6, function() -- Line: 2655
                                    -- upvalues: PlayTween (ref), descendant (copy), TweenService (ref)
                                    PlayTween(descendant, {
                                        Time = 0.4,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    TweenService:Create(descendant, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                        TextureSpeed = 0
                                    }):Play();
                                    game.Debris:AddItem(descendant, 0.6);
                                end);
                            end;
                        end;

                        local v271 = QuickFX({
                            FX = GrandFissureFinisher.Dust,
                            Anchor = Lib.getTorsoCF(RealChar) * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, 0),
                            Maid = u230._maid
                        });
                        v271:ScaleTo(0.7);
                        LifeScale({
                            Scale = 0.5,
                            FX = v271
                        });
                        PlayAttachment(v271);
                        task.delay(0.4, function() -- Line: 2668
                            -- upvalues: u269 (copy)
                            for _, descendant in pairs(u269:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end);
                        task.spawn(function() -- Line: 2677
                            -- upvalues: u269 (copy), RealChar (ref), u268 (copy), u267 (copy), Random_new_ret (ref)
                            local v272 = tick();
                            local v273 = 0;

                            while tick() - v272 < 1 do
                                local v274, v275, v276 = u269.PrimaryPart.CFrame:ToOrientation();
                                u269.PrimaryPart.CFrame = CFrame.new(RealChar.Torso.CFrame * u268.Position) * CFrame.Angles(v274, v275, v276);
                                v273 = v273 + 1;

                                if v273 % 4 == 0 then
                                    local CFrame_new_ret = CFrame.new(0, 0, 0.1);
                                    local CFrame_Angles = CFrame.Angles;
                                    local math_random_ret = math.random(0, 360);
                                    u267(CFrame_new_ret * CFrame_Angles(0, math.rad(math_random_ret), 0), Color3.fromRGB(223, 122, 8455), 0.2, Vector3.new(4, 17, 4) * Random_new_ret:NextNumber(2, 3), 170);
                                end;

                                task.wait();
                            end;
                        end);
                    end);
                end);
                task.delay(2.3, function() -- Line: 2698
                    -- upvalues: PlayAttachment (copy), MainBone (copy), Victim (copy), RealChar (copy), Shared (ref)
                    task.spawn(function() -- Line: 2699, Name: DragonSlam
                        -- upvalues: PlayAttachment (ref), MainBone (ref)
                        PlayAttachment(MainBone.wallslam2);
                    end);
                    local Character = game.Players.LocalPlayer.Character;

                    if Victim == Character or RealChar == Character then
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 2,
                            Last = 0.3
                        });
                    end;
                end);
                task.delay(2.9, function() -- Line: 2707
                    -- upvalues: QuickFX (copy), GrandFissureFinisher (copy), u230 (copy), HumanoidRootPart (copy), PlayAttachment (copy), PlayMesh (copy), Shared (ref)
                    task.spawn(function() -- Line: 2709, Name: Launch
                        -- upvalues: QuickFX (ref), GrandFissureFinisher (ref), u230 (ref), HumanoidRootPart (ref), PlayAttachment (ref), PlayMesh (ref)
                        PlayAttachment((QuickFX({
                            FX = GrandFissureFinisher.TPDash,
                            Maid = u230._maid,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 35) * CFrame.Angles(0.3490658503988659, 0, 0)
                        })));
                        PlayMesh({
                            Model = GrandFissureFinisher.SideWindR:Clone(),
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(5, -3.5, 12) * CFrame.Angles(0, 1.5707963267948966, 0),
                            Info = TweenInfo.new(0.8, Enum.EasingStyle.Quint)
                        });
                        PlayMesh({
                            Model = GrandFissureFinisher.SideWindL:Clone(),
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(-5, -3.5, 12) * CFrame.Angles(0, 1.5707963267948966, 0),
                            Info = TweenInfo.new(0.81, Enum.EasingStyle.Quint)
                        });
                    end);
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 3,
                        Last = 1
                    });
                end);
                task.delay(2.935, function() -- Line: 2725
                    -- upvalues: PlayMesh (copy), GrandFissureFinisher (copy), HumanoidRootPart (copy), QuickFX (copy), Victim (copy), u230 (copy), PlayAttachment (copy), MainBone (copy)
                    (function() -- Line: 2726, Name: Impact
                        -- upvalues: PlayMesh (ref), GrandFissureFinisher (ref), HumanoidRootPart (ref), QuickFX (ref), Victim (ref), u230 (ref), PlayAttachment (ref), MainBone (ref)
                        PlayMesh({
                            Model = GrandFissureFinisher.WallShockwave:Clone(),
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(1, 20, -4) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.8, Enum.EasingStyle.Quint)
                        });
                        PlayAttachment((QuickFX({
                            FX = GrandFissureFinisher.HitFX,
                            Anchor = Victim.Torso.CFrame,
                            Maid = u230._maid
                        })));
                        PlayAttachment(MainBone.wallslam3);
                    end)();
                end);
                task.delay(4.5, function() -- Line: 2741
                    -- upvalues: Victim (copy), RealChar (copy), Shared (ref), QuickFX (copy), GrandFissureFinisher (copy), u230 (copy), HumanoidRootPart (copy), PlayAttachment (copy), PlayMesh (copy), Victim (copy)
                    task.spawn(function() -- Line: 2742, Name: DragonGo
                        -- upvalues: Victim (ref), RealChar (ref), Shared (ref), QuickFX (ref), GrandFissureFinisher (ref), u230 (ref), HumanoidRootPart (ref), PlayAttachment (ref), PlayMesh (ref), Victim (ref)
                        local Character = game.Players.LocalPlayer.Character;

                        if Victim == Character or RealChar == Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 4,
                                Last = 0.35
                            });
                        end;

                        PlayAttachment((QuickFX({
                            FX = GrandFissureFinisher.TPDash,
                            Maid = u230._maid,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 18, 10) * CFrame.Angles(0.17453292519943295, 0, 0)
                        })));
                        task.delay(0.07, function() -- Line: 2747
                            -- upvalues: GrandFissureFinisher (ref), PlayMesh (ref), HumanoidRootPart (ref), QuickFX (ref), u230 (ref), Victim (ref), PlayAttachment (ref)
                            local v277 = GrandFissureFinisher.WallShockwave:Clone();
                            v277:ScaleTo(1.25);
                            PlayMesh({
                                Model = v277,
                                Anchor = HumanoidRootPart.CFrame * CFrame.new(1, 22, 5) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
                                Info = TweenInfo.new(0.45, Enum.EasingStyle.Quint)
                            });
                            PlayAttachment((QuickFX({
                                FX = GrandFissureFinisher.HitFX,
                                Maid = u230._maid,
                                Anchor = Victim.Torso.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0.17453292519943295, 0, 0)
                            })));
                        end);
                    end);
                end);
                task.delay(5.325, function() -- Line: 2760
                    -- upvalues: RealChar (copy), GrandFissureFinisher (copy), PlayAttachment (copy), MainBone (copy), Random_new_ret (copy), Victim (copy), RealChar (copy), Shared (ref)
                    task.spawn(function() -- Line: 2761, Name: Barrage
                        -- upvalues: RealChar (ref), GrandFissureFinisher (ref), PlayAttachment (ref), MainBone (ref), Random_new_ret (ref), Victim (ref), RealChar (ref), Shared (ref)
                        local TweenService2 = game:GetService("TweenService");
                        local u278 = RealChar;

                        local function PunchShockwave() -- Line: 2765
                            -- upvalues: GrandFissureFinisher (ref), u278 (copy), TweenService2 (copy), PlayAttachment (ref), MainBone (ref), Random_new_ret (ref)
                            local u279 = GrandFissureFinisher.PunchShockwave:Clone();
                            u279.Parent = workspace.Thrown;
                            task.delay(1, function() -- Line: 2769
                                -- upvalues: u279 (copy)
                                u279:Destroy();
                            end);
                            local Random_new_ret2 = Random.new();
                            local v280 = Random_new_ret2:NextNumber(-3, 3);
                            local v281 = Random_new_ret2:NextNumber(-3, 3);
                            local v282 = Random_new_ret2:NextNumber(-3, 3);
                            local v283 = Random_new_ret2:NextNumber(-3, 3);
                            local v284 = Random_new_ret2:NextNumber(-1, 1);
                            local v285 = Random_new_ret2:NextNumber(-3.5, -0.5);
                            local _ = u278.HumanoidRootPart.CFrame.Position;
                            u279:SetPrimaryPartCFrame(u278.HumanoidRootPart.CFrame * CFrame.new(v283, v284, v285) * CFrame.Angles(math.rad(v280), math.rad(v281), (math.rad(v282))) * CFrame.new(0, 20.5, -6));
                            u279:ScaleTo(0.8);
                            TweenService2:Create(u279.Start, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Size = u279.End.Size,
                                CFrame = u279.End.CFrame
                            }):Play();
                            local Secondary = u279.Secondary;
                            local CFrame2 = u279.Secondary.PrimaryPart.CFrame;
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(0, 360);
                            Secondary:SetPrimaryPartCFrame(CFrame2 * CFrame_Angles(math.rad(math_random_ret), 0, 0));
                            TweenService2:Create(u279.Secondary.Start, TweenInfo.new(0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Size = u279.Secondary.End.Size,
                                CFrame = u279.Secondary.End.CFrame
                            }):Play();
                            task.delay(0.001, function() -- Line: 2802
                                if math.random(1, 2) == 1 then
                                end;
                            end);
                            task.spawn(function() -- Line: 2812
                                -- upvalues: u279 (copy), TweenService2 (ref)
                                local Shockwave = u279.Shockwave;
                                local CFrame3 = Shockwave.PrimaryPart.CFrame;
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret2 = math.random(0, 360);
                                Shockwave:SetPrimaryPartCFrame(CFrame3 * CFrame_Angles2(math.rad(math_random_ret2), 0, 0));
                                local Start = u279.Shockwave.Start;
                                local End = u279.Shockwave.End;
                                TweenService2:Create(Start, TweenInfo.new(0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    CFrame = End.CFrame
                                }):Play();
                                TweenService2:Create(Start.Mesh, TweenInfo.new(0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    Scale = End.Mesh.Scale
                                }):Play();
                                TweenService2:Create(Start.Decal, TweenInfo.new(0.15, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    Transparency = 1
                                }):Play();
                            end);
                            task.spawn(function() -- Line: 2827
                                -- upvalues: u279 (copy), TweenService2 (ref)
                                local ShockwaveThin = u279.ShockwaveThin;
                                local CFrame3 = ShockwaveThin.PrimaryPart.CFrame;
                                local CFrame_Angles2 = CFrame.Angles;
                                local math_random_ret2 = math.random(0, 360);
                                ShockwaveThin:SetPrimaryPartCFrame(CFrame3 * CFrame_Angles2(0, math.rad(math_random_ret2), 0));
                                local Start = ShockwaveThin.Start;
                                local End = ShockwaveThin.End;
                                TweenService2:Create(Start, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    CFrame = End.CFrame
                                }):Play();
                                TweenService2:Create(Start.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    Scale = End.Mesh.Scale
                                }):Play();
                                TweenService2:Create(Start.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                    Transparency = 1
                                }):Play();
                            end);
                            PlayAttachment(u279);
                            local u286 = MainBone.wallBarrage:Clone();
                            local Position = u286.Position;
                            local v287 = Random_new_ret:NextNumber(2.5, -2.5);
                            local v288 = Random_new_ret:NextNumber(2.3, -2.3);
                            u286.Position = Position + Vector3.new(v287, v288, 0);
                            task.delay(6, function() -- Line: 2846
                                -- upvalues: u286 (copy)
                                u286:Destroy();
                            end);
                            u286.Parent = MainBone;
                            PlayAttachment(u286);
                        end;

                        task.spawn(function() -- Line: 2854
                            -- upvalues: Victim (ref), RealChar (ref), Shared (ref), PunchShockwave (copy)
                            for i = 1, 14 do
                                local Character = game.Players.LocalPlayer.Character;

                                if Victim == Character or RealChar == Character then
                                    Shared.repfire({
                                        Effect = "Camshake",
                                        Intensity = 1,
                                        Last = 0.1
                                    });
                                end;

                                PunchShockwave();
                                task.wait(0.1);
                                local _ = i;
                            end;
                        end);
                    end);
                end);
                task.delay(7.45, function() -- Line: 2869
                    -- upvalues: Victim (copy), RealChar (copy), Shared (ref), PlayAttachment (copy), MainBone (copy), GrandFissureFinisher (copy), PlayMesh (copy), HumanoidRootPart (copy)
                    (function() -- Line: 2870, Name: Burst
                        -- upvalues: Victim (ref), RealChar (ref), Shared (ref), PlayAttachment (ref), MainBone (ref), GrandFissureFinisher (ref), PlayMesh (ref), HumanoidRootPart (ref)
                        local Character = game.Players.LocalPlayer.Character;

                        if Victim == Character or RealChar == Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 3,
                                Last = 0.135
                            });
                        end;

                        PlayAttachment(MainBone.wallslam4);
                        local v289 = GrandFissureFinisher.WallShockwave:Clone();
                        v289:ScaleTo(1.12);
                        PlayMesh({
                            Model = v289,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 22, -4) * CFrame.Angles(1.5707963267948966, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.25, Enum.EasingStyle.Cubic)
                        });
                    end)();
                end);
                task.delay(8.265, function() -- Line: 2886
                    -- upvalues: Victim (copy), RealChar (copy), Shared (ref), MainBone (copy), TweenService (copy), GrandFissureFinisher (copy), Victim (copy), PlayAttachment (copy), Wall (copy), smartEmit (ref)
                    task.spawn(function() -- Line: 2887, Name: Knee
                        -- upvalues: Victim (ref), RealChar (ref), Shared (ref), MainBone (ref), TweenService (ref), GrandFissureFinisher (ref), Victim (ref), PlayAttachment (ref), Wall (ref), smartEmit (ref)
                        local Character = game.Players.LocalPlayer.Character;

                        if Victim == Character or RealChar == Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 2,
                                Last = 0.1
                            });
                        end;

                        task.delay(0.85, function() -- Line: 2892
                            -- upvalues: Victim (ref), RealChar (ref), Shared (ref), MainBone (ref), TweenService (ref)
                            local Character2 = game.Players.LocalPlayer.Character;

                            if Victim == Character2 or RealChar == Character2 then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 2,
                                    Last = 1.35
                                });
                            end;

                            local v290 = MainBone.wallDrag:Clone();
                            v290.Parent = MainBone;
                            TweenService:Create(v290, TweenInfo.new(0.6, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                                Position = Vector3.new(-0.426, 1.36, -0.125)
                            }):Play();

                            for _, descendant in pairs(v290:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = true;
                                end;
                            end;

                            task.wait(0.6);

                            for _, descendant in pairs(v290:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            task.wait(5);
                            v290:Destroy();
                        end);
                        local u291 = GrandFissureFinisher.HitFXSlowmo:Clone();
                        u291:PivotTo(Victim.Torso.CFrame);
                        u291.Parent = workspace.Thrown;
                        task.delay(0.045, function() -- Line: 2910
                            -- upvalues: u291 (copy)
                            for _, descendant in pairs(u291.fx.FX.Slow:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.TimeScale = 0.08;
                                end;
                            end;
                        end);
                        task.delay(0.266, function() -- Line: 2915
                            -- upvalues: PlayAttachment (ref), MainBone (ref), Wall (ref), u291 (copy)
                            PlayAttachment(MainBone.wallslamBig);
                            PlayAttachment(Wall.RockPart);

                            for _, descendant in pairs(u291.fx.FX.Slow:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.TimeScale = 0.9;
                                end;
                            end;

                            task.wait(2);
                            u291:Destroy();
                        end);

                        for _, descendant in pairs(u291.fx:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        PlayAttachment(u291);
                    end);
                end);
                task.delay(9.6, function() -- Line: 2933
                    -- upvalues: QuickFX (copy), GrandFissureFinisher (copy), u230 (copy), HumanoidRootPart (copy), PlayAttachment (copy), PlayMesh (copy)
                    task.spawn(function() -- Line: 2935, Name: DragStop
                        -- upvalues: QuickFX (ref), GrandFissureFinisher (ref), u230 (ref), HumanoidRootPart (ref), PlayAttachment (ref), PlayMesh (ref)
                        PlayAttachment((QuickFX({
                            FX = GrandFissureFinisher.smoke,
                            Maid = u230._maid,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -7)
                        })));
                        PlayMesh({
                            Model = GrandFissureFinisher.WallShockwave:Clone(),
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 2.5, -7) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.8, Enum.EasingStyle.Quint)
                        });
                        local v292 = GrandFissureFinisher.LandRing:Clone();
                        v292:ScaleTo(1.5);
                        PlayMesh({
                            T = 0.5,
                            Model = v292,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -7) * CFrame.Angles(0, 0, 0),
                            Info = TweenInfo.new(0.7, Enum.EasingStyle.Exponential)
                        });
                    end);
                end);
                task.delay(10.7, function() -- Line: 2950
                    -- upvalues: Dragon (copy), TweenService (copy), u230 (copy), GrandFissureFinisher (copy), Able (copy), PlayAttachment (copy), Random_new_ret (copy), PlayMesh (copy), dtwait (copy)
                    task.spawn(function() -- Line: 2951, Name: Windup
                        -- upvalues: Dragon (ref), TweenService (ref), u230 (ref), GrandFissureFinisher (ref), Able (ref), PlayAttachment (ref), Random_new_ret (ref), PlayMesh (ref), dtwait (ref)
                        for _, child in pairs(Dragon:GetChildren()) do
                            if child:IsA("BasePart") and child.Name ~= "RootPart" then
                                TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Transparency = 0
                                }):Play();
                            end;
                        end;

                        task.delay(0.2, function() -- Line: 2958
                            -- upvalues: Dragon (ref)
                            shared.sfx({
                                SoundId = "rbxassetid://122930809565083",
                                Volume = 7,
                                Parent = Dragon.PrimaryPart
                            }):Play();
                        end);
                        local u293 = u230._maid:give(GrandFissureFinisher.Elden:Clone());
                        u293:ScaleTo(1.4);
                        u293.Parent = Dragon;
                        Able({
                            On = true,
                            FX = u293
                        });
                        PlayAttachment(u293);
                        task.spawn(function() -- Line: 2972
                            -- upvalues: Dragon (ref), u293 (copy), GrandFissureFinisher (ref), Random_new_ret (ref), PlayMesh (ref)
                            local v294 = tick();
                            local v295 = 0;

                            while Dragon.Parent and tick() - v294 < 2.3 do
                                v295 = v295 + 1;
                                u293:PivotTo(Dragon.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, -4, -5) * CFrame.Angles(-1.7453292519943295, 0, 0));

                                if v295 % 4 == 0 then
                                    for i = 1, 2 do
                                        local v296 = GrandFissureFinisher.WindPurp:Clone();
                                        v296:ScaleTo(Random_new_ret:NextNumber(2, 3) * 0.6);
                                        local v297 = {
                                            T = 0,
                                            Model = v296
                                        };
                                        local v298 = Dragon.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, 15, 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local v299 = Random_new_ret:NextNumber(-15, 15);
                                        local math_rad_ret = math.rad(v299);
                                        local v300 = Random_new_ret:NextNumber(0, 360);
                                        local math_rad_ret2 = math.rad(v300);
                                        local v301 = Random_new_ret:NextNumber(-15, 15);
                                        v297.Anchor = v298 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v301)));
                                        v297.Info = TweenInfo.new(Random_new_ret:NextNumber(0.2, 0.27), Enum.EasingStyle.Sine);
                                        PlayMesh(v297);
                                        local _ = i;
                                    end;
                                end;

                                task.wait();
                            end;
                        end);
                        dtwait(2);

                        for _, child in pairs(Dragon:GetChildren()) do
                            if child:IsA("BasePart") then
                                TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;

                        Able({
                            On = false,
                            FX = Dragon
                        });
                    end);
                end);
                task.delay(12, function() -- Line: 3007
                    -- upvalues: QuickFX (copy), GrandFissureFinisher (copy), HumanoidRootPart (copy), u230 (copy), PlayAttachment (copy), PlayMesh (copy)
                    task.spawn(function() -- Line: 3009, Name: FinalHit
                        -- upvalues: QuickFX (ref), GrandFissureFinisher (ref), HumanoidRootPart (ref), u230 (ref), PlayAttachment (ref), PlayMesh (ref)
                        PlayAttachment((QuickFX({
                            FX = GrandFissureFinisher.WallExplode,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -8) * CFrame.Angles(0, 0, 0),
                            Maid = u230._maid
                        })));
                        PlayAttachment((QuickFX({
                            FX = GrandFissureFinisher.DragonExplode,
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, -HumanoidRootPart.Size.Y * 1.5, -50) * CFrame.Angles(0, 0, 0),
                            Maid = u230._maid
                        })));
                        PlayMesh({
                            Model = GrandFissureFinisher.EndMeshes.EndSpin:Clone(),
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 1.5707963267948966, 0),
                            Info = TweenInfo.new(0.7, Enum.EasingStyle.Quad)
                        });
                        PlayMesh({
                            Model = GrandFissureFinisher.EndMeshes.EndSpin2:Clone(),
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(2.5, Enum.EasingStyle.Cubic)
                        });
                        PlayMesh({
                            Model = GrandFissureFinisher.EndMeshes.EndWind:Clone(),
                            Anchor = HumanoidRootPart.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, 0, 0),
                            Info = TweenInfo.new(1.2, Enum.EasingStyle.Cubic)
                        });
                    end);
                end);

                return CONTINUE;
            end,

            UfwFinalPunch = function(u302, p303, u304, p305) -- Line: 3032, Name: UfwFinalPunch
                -- upvalues: Shared (copy), CONTINUE (copy)
                task.spawn(function() -- Line: 3034
                    -- upvalues: u302 (copy)
                    local v306 = u302.Char and u302.Char:FindFirstChild("HumanoidRootPart");

                    if not (v306 and workspace:GetAttribute("Raining")) then
                        return;
                    end;

                    local v307 = v306.CFrame.LookVector * Vector3.new(1, 0, 1);

                    if v307.Magnitude > 0.01 then
                        local SkySplit = require(game.ReplicatedStorage.Resources.Weather.SkySplit);
                        SkySplit.Open("Wedge", CFrame.lookAlong(v306.Position, v307.Unit), {
                            Angle = 52,
                            Clear = 760
                        });
                        SkySplit.SetRain(false, true);
                    end;
                end);

                if not table.find(u302.Already, game.Players.LocalPlayer.Character) then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = 40,
                        Last = 5
                    });
                end;

                local v308 = {};
                v308.__index = v308;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment = library.PlayAttachment;
                local Maid = library.Maid;
                local PlayTween = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local _ = library.EFP;
                local PlayMesh = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local _ = library.RaiseZIndex;
                local Able = library.Able;
                local LifeScale = library.LifeScale;
                local QuickFX = library.QuickFX;
                local _ = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                Random.new();
                local vfx = game.ReplicatedStorage.Resources.UFW.vfx;
                local u309 = setmetatable({}, v308);
                u309._maid = Maid.new();
                local u310 = false;

                local function _() -- Line: 3090
                    -- upvalues: u310 (ref), u309 (copy)
                    if not u310 then
                        u310 = true;
                        u309._maid:doCleaning();
                    end;
                end;

                task.delay(10, function() -- Line: 3097
                    -- upvalues: u310 (ref), u309 (copy)
                    if not u310 then
                        u310 = true;
                        u309._maid:doCleaning();
                    end;
                end);
                local PrimaryPart = u302.Char.PrimaryPart;
                local workspace_Thrown = workspace.Thrown;
                local UFW = game.ReplicatedStorage.Resources.UFW;
                local TweenService = game:GetService("TweenService");
                spawn(function() -- Line: 3109
                    -- upvalues: vfx (copy), u304 (copy), dtwait (copy), TweenService (copy), PrimaryPart (copy), QuickFX (copy), u309 (copy), Able (copy), PlayMesh (copy), workspace_Thrown (copy), UFW (copy), PlayAttachment (copy), LifeScale (copy), PlayTween (copy)
                    (function() -- Line: 3110, Name: FinalPunch
                        -- upvalues: vfx (ref), u304 (ref), dtwait (ref), TweenService (ref), PrimaryPart (ref), QuickFX (ref), u309 (ref), Able (ref), PlayMesh (ref), workspace_Thrown (ref), UFW (ref), PlayAttachment (ref), LifeScale (ref), PlayTween (ref)
                        local PunchFX = vfx.PunchFX;
                        local u311 = {};
                        task.spawn(function() -- Line: 3115
                            -- upvalues: u311 (copy), dtwait (ref)
                            local v312 = tick();

                            while tick() - v312 < 5 do
                                local v313 = 0;

                                for _, v in pairs(u311) do
                                    if v.Parent then
                                        v313 = v313 + 1;
                                    end;
                                end;

                                if v313 > 0 then
                                    for _, v in pairs(u311) do
                                        v.OffsetStudsU = v.OffsetStudsU + v313 * 0.3;
                                        v.OffsetStudsV = v.OffsetStudsV + v313 * 0.3;
                                    end;
                                end;

                                dtwait(0.01);
                            end;
                        end);

                        local function PlayTextures(p314, p315) -- Line: 3134
                            -- upvalues: u311 (copy), TweenService (ref)
                            for _, descendant in pairs(p314:GetDescendants()) do
                                if descendant:IsA("Texture") then
                                    table.insert(u311, descendant);
                                    TweenService:Create(descendant, TweenInfo.new(p315, Enum.EasingStyle.Sine), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;
                        end;

                        local u316 = PrimaryPart;

                        local function Main1() -- Line: 3187
                            -- upvalues: u309 (ref), PunchFX (copy), PlayMesh (ref), u316 (copy), workspace_Thrown (ref), UFW (ref), dtwait (ref), TweenService (ref), QuickFX (ref), PlayAttachment (ref), LifeScale (ref), PlayTextures (copy), PlayTween (ref)
                            local v317 = u309._maid:give(PunchFX.Shard:Clone());
                            v317:ScaleTo(2);
                            PlayMesh({
                                T = 0,
                                EndT = 0,
                                Model = v317,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -66) * CFrame.Angles(0, 1.5707963267948966, 0),
                                Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                            });
                            local v318 = u316.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(1.5707963267948966, 0, 0);
                            local v319 = u309._maid:give(PunchFX.StartThing:Clone());
                            v319:PivotTo(v318);
                            v319.Parent = workspace_Thrown;
                            game.Debris:AddItem(v319, 2);
                            local v320 = u309._maid:give(PunchFX.EndThing:Clone());
                            v320:PivotTo(v318);
                            v320.Parent = workspace_Thrown;
                            task.spawn(function() -- Line: 3205
                                -- upvalues: u309 (ref), UFW (ref), dtwait (ref)
                                u309.Impact1 = u309._maid:give(UFW:FindFirstChild("1"):Clone());
                                u309.Impact1.Parent = game.Lighting;
                                dtwait(0.07);
                                u309.Impact1:Destroy();
                                u309.Impact2 = u309._maid:give(UFW:FindFirstChild("2"):Clone());
                                u309.Impact2.Parent = game.Lighting;
                                dtwait(0.07);
                                u309.Impact2:Destroy();
                            end);

                            for _, child in pairs(v319:GetChildren()) do
                                local v321 = v320:FindFirstChild(child.Name);

                                if v321 then
                                    TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                        Size = v321.Size,
                                        CFrame = v321.CFrame
                                    }):Play();
                                end;
                            end;

                            game.Debris:AddItem(v319, 0.05);
                            local v322 = QuickFX({
                                FX = PunchFX.groundsmoke,
                                Anchor = u316.CFrame * CFrame.new(0, -u316.Size.Y * 1.5, 0) * CFrame.Angles(0, 3.141592653589793, 0),
                                Maid = u309._maid
                            });
                            PlayAttachment(v322);
                            v322:ScaleTo(2);
                            LifeScale({
                                Scale = 2,
                                FX = v322
                            });
                            LifeScale({
                                Scale = 0.2,
                                FX = v322.PrimaryPart.emitLeft
                            });
                            LifeScale({
                                Scale = 0.2,
                                FX = v322.PrimaryPart.emitRight
                            });
                            task.spawn(function() -- Line: 3236
                                -- upvalues: QuickFX (ref), PunchFX (ref), u316 (ref), u309 (ref), LifeScale (ref), PlayAttachment (ref), dtwait (ref)
                                for i = 1, 3 do
                                    local v323 = QuickFX({
                                        FX = PunchFX.Wind,
                                        Anchor = u316.CFrame * CFrame.new(0, -u316.Size.Y * 1.5, 10) * CFrame.Angles(0, 0, 0),
                                        Maid = u309._maid
                                    });
                                    v323:ScaleTo(i * 2);
                                    LifeScale({
                                        FX = v323,
                                        Scale = i * 0.8 * 0.5
                                    });
                                    PlayAttachment(v323);
                                    dtwait(0.05);
                                    local _ = i;
                                end;
                            end);
                            local v324 = u309._maid:give(PunchFX.ohyea:Clone());
                            v324:ScaleTo(8);
                            PlayMesh({
                                T = 0,
                                Model = v324,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(0, -1.5707963267948966, 0),
                                Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                            });
                            local v325 = PunchFX.Next:Clone();
                            v325:ScaleTo(4);
                            PlayMesh({
                                T = 0,
                                Model = v325,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(0, 1.5707963267948966, 0),
                                Info = TweenInfo.new(4, Enum.EasingStyle.Exponential)
                            });
                            local v326 = PunchFX.BallThing:Clone();
                            v326:ScaleTo(4);
                            PlayMesh({
                                Model = v326,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                            });
                            PlayTextures(v326, 1);
                            task.spawn(function() -- Line: 3261
                                -- upvalues: PunchFX (ref), PlayMesh (ref), u316 (ref), dtwait (ref)
                                for i = 1, 3 do
                                    local v327 = PunchFX.Test:Clone();
                                    v327:ScaleTo(8 - i * 0.7);
                                    PlayMesh({
                                        T = 0.3,
                                        Model = v327,
                                        Anchor = u316.CFrame * CFrame.new(0, 0, i * -10 * 2) * CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0),
                                        Info = TweenInfo.new(i * 0.4, Enum.EasingStyle.Exponential)
                                    });
                                    dtwait(0.05);
                                    local _ = i;
                                end;
                            end);
                            local v328 = QuickFX({
                                FX = PunchFX.PunchBig,
                                Maid = u309._maid,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -100)
                            });
                            v328:ScaleTo(1.4);
                            LifeScale({
                                Scale = 0.4,
                                FX = v328
                            });
                            PlayAttachment(v328);
                            local v329 = QuickFX({
                                FX = PunchFX.ParticlesEnd,
                                Anchor = u316.CFrame * CFrame.new(0, 5, 30),
                                Maid = u309._maid
                            });
                            v329:ScaleTo(2);
                            LifeScale({
                                Scale = 2,
                                FX = v329
                            });
                            PlayAttachment(v329);
                            local v330 = QuickFX({
                                FX = PunchFX.Emit,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -100),
                                Maid = u309._maid
                            });
                            v330:ScaleTo(1.4);
                            LifeScale({
                                Scale = 2,
                                FX = v330
                            });

                            for _, descendant in pairs(v330:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") * 0.5);
                                end;
                            end;

                            PlayAttachment(v330);
                            local v331 = QuickFX({
                                FX = PunchFX.Beam,
                                Maid = u309._maid,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -240)
                            });
                            v331:ScaleTo(1.4);

                            for _, descendant in pairs(v331:GetDescendants()) do
                                if descendant.Name:find("Far") then
                                    local CFrame2 = descendant.CFrame;
                                    local v332, v333, v334 = CFrame2:ToOrientation();
                                    descendant.CFrame = CFrame.new(0, 0, -descendant.CFrame.Position.Z) * CFrame.Angles(v332, v333, v334);
                                    TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                        CFrame = CFrame2
                                    }):Play();
                                elseif descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                        TextureSpeed = 0
                                    }):Play();
                                    PlayTween(descendant, {
                                        Time = 2,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 2);
                                end;
                            end;

                            local v335 = QuickFX({
                                FX = PunchFX.NewBeams,
                                Maid = u309._maid,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -44) * CFrame.Angles(0, 0, -0.5235987755982988)
                            });
                            v335:ScaleTo(4);
                            dtwait(0.5);

                            for _, descendant in pairs(v335:GetDescendants()) do
                                if descendant.Name:find("Far") then
                                    local CFrame2 = descendant.CFrame;
                                    local v336, v337, v338 = CFrame2:ToOrientation();
                                    descendant.CFrame = CFrame.new(0, 0, -descendant.CFrame.Position.Z) * CFrame.Angles(v336, v337, v338);
                                    TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                        CFrame = CFrame2
                                    }):Play();
                                elseif descendant:IsA("Beam") then
                                    TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                        TextureSpeed = 0
                                    }):Play();
                                    PlayTween(descendant, {
                                        Time = 2,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 2);
                                end;
                            end;

                            dtwait(1);
                        end;

                        (function() -- Line: 3147, Name: Start
                            -- upvalues: u316 (copy), QuickFX (ref), PunchFX (copy), u309 (ref), Able (ref), PlayMesh (ref), PlayTextures (copy)
                            local _ = u316.CFrame * CFrame.new(0, -u316.Size.Y * 1.5, 0);
                            local v339 = QuickFX({
                                FX = PunchFX.Charge,
                                Maid = u309._maid,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -3)
                            });
                            v339:ScaleTo(3);
                            Able({
                                On = true,
                                FX = v339
                            });

                            for _, descendant in pairs(v339:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Rate = descendant.Rate * 5;
                                end;
                            end;

                            game.Debris:AddItem(v339, 0.15);
                            local u340 = QuickFX({
                                FX = PunchFX.EnabledPunch,
                                Maid = u309._maid,
                                Anchor = u316.CFrame * CFrame.new(0, 0, -60)
                            });
                            u340:ScaleTo(4);
                            Able({
                                On = true,
                                FX = u340
                            });
                            task.delay(0.25, function() -- Line: 3173
                                -- upvalues: Able (ref), u340 (copy)
                                Able({
                                    On = false,
                                    FX = u340
                                });
                            end);
                            local v341 = PunchFX.Flash:Clone();
                            v341:ScaleTo(4);
                            PlayMesh({
                                Model = v341,
                                Anchor = u316.CFrame * CFrame.new(0, 0, 40) * CFrame.Angles(0, 0, 0),
                                Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                            });
                            PlayTextures(v341, 0.5);
                            game.Debris:AddItem(v341, 0.15);
                        end)();
                        dtwait(0.15);
                        Main1();
                    end)();
                end);
                local u342 = game.ReplicatedStorage.Resources.UFW.RB:Clone();
                u342:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, 0, -4));
                u342.Parent = workspace_Thrown;
                u342:ScaleTo(7);
                local v343 = u342.AnimationController:LoadAnimation(UFW.lastthing);
                v343:Play();
                v343.TimePosition = 1.4;
                game.Debris:AddItem(u342, 3);
                task.delay(1, function() -- Line: 3364
                    -- upvalues: u342 (copy), TweenService (copy)
                    for _, child in pairs(u342:GetChildren()) do
                        if child:IsA("BasePart") then
                            TweenService:Create(child, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;
                end);

                return CONTINUE;
            end,

            DomainUFW = function(u344, p345, p346, p347) -- Line: 3376, Name: DomainUFW
                -- upvalues: plr (copy), CONTINUE (copy)
                local _ = u344.Char;
                local _ = u344.Radius;
                local _ = game.ReplicatedStorage.Resources.UFW;
                local v348 = true;

                for _, v in pairs(u344.Blacklist) do
                    if plr.Character == v then
                        v348 = false;
                        break;
                    end;
                end;

                if v348 then
                    (function(p349) -- Line: 3390, Name: eff
                        -- upvalues: u344 (copy)
                        local TweenService = game:GetService("TweenService");
                        local Position = u344.Position;
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local v350, v351 = Destruction.RidePart(Position);
                        local _, _ = game.Workspace.CurrentCamera:WorldToScreenPoint(Position);
                        local v352 = {
                            totalradius = u344.Radius,
                            partcount = u344.TotalParts
                        };
                        local Part = Instance.new("Part");
                        Part.Transparency = 1;
                        Part.BrickColor = BrickColor.new("Really black");
                        Part.CastShadow = false;
                        Part.Size = Vector3.new(6, 6, 0.01);
                        Part.CanCollide = false;
                        Part.Anchored = true;
                        Part.Material = Enum.Material.Neon;
                        Part.Parent = workspace.Thrown;
                        Part.Position = u344.Position;
                        game.Debris:AddItem(Part, 10);
                        local v360 = (function(p353, p354) -- Line: 3425, Name: pointsOnSphereLookVector
                            local v355 = {};

                            for i = 0, p353 do
                                local math_acos_ret = math.acos(1 - 2 * (i / p353));
                                local v356 = 9.79559267269995 * i;
                                local v357 = math.sin(math_acos_ret) * math.cos(v356) * p354;
                                local v358 = math.sin(math_acos_ret) * math.sin(v356) * p354;
                                local v359 = math.cos(math_acos_ret) * p354;
                                local Vector3_new_ret = Vector3.new(v357, v358, v359);
                                table.insert(v355, Vector3_new_ret);
                                local _ = i;
                            end;

                            return v355;
                        end)(v352.partcount, v352.totalradius);
                        tick();

                        for _, v in pairs(v360) do
                            local u361 = Part:Clone();
                            u361.Transparency = 0.9;
                            game.Debris:AddItem(u361, 10);
                            u361.CFrame = CFrame.new(Position) * CFrame.new(v);
                            u361.CFrame = CFrame.new(u361.Position, Part.Position);
                            u361.Parent = workspace.Thrown;

                            if v350 and v351 then
                                u361.CFrame = CFrame.new(u361.Position, Position);
                                local CFrameValue = Instance.new("CFrameValue");
                                CFrameValue.Value = u361.CFrame;
                                Destruction.RideFollow(u361, CFrameValue, v350, v351:Inverse(), 6);
                            end;

                            TweenService:Create(u361, TweenInfo.new(0.15), {
                                Transparency = 0,
                                Size = Vector3.new(u361.Size.X + 15, u361.Size.Y + 15, 0.2)
                            }):Play();
                            local v362 = Random.new():NextNumber(1.15, 1.35) * 3;
                            task.delay(v362, function() -- Line: 3470
                                -- upvalues: u361 (copy)
                                game:GetService("TweenService"):Create(u361, TweenInfo.new(Random.new():NextNumber(0.15, 0.35)), {
                                    Transparency = 1
                                }):Play();
                                game.Debris:AddItem(u361, 0.5);
                            end);
                            task.wait(0.0075);
                        end;
                    end)(u344.Char);

                    return CONTINUE;
                end;
            end,

            FlashTemp = function(p363, p364, p365, p366) -- Line: 3489, Name: FlashTemp
                -- upvalues: CONTINUE (copy)
                local Frame = Instance.new("Frame", game.Players.LocalPlayer.PlayerGui.ShiftLock);
                Frame.Size = UDim2.new(1, 0, 1, 0);
                Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255);
                Frame.BackgroundTransparency = 1;
                game.Debris:AddItem(Frame, 5);
                game:GetService("TweenService"):Create(Frame, TweenInfo.new(0.4), {
                    BackgroundTransparency = 0
                }):Play();
                task.delay(3.35, function() -- Line: 3502
                    -- upvalues: Frame (copy)
                    game:GetService("TweenService"):Create(Frame, TweenInfo.new(0.4), {
                        BackgroundTransparency = 1
                    }):Play();
                end);

                return CONTINUE;
            end,

            Imed = function(u367, p368, p369, p370) -- Line: 3512, Name: Imed
                -- upvalues: CONTINUE (copy)
                (function() -- Line: 3514, Name: func
                    -- upvalues: u367 (copy)
                    local Character = game.Players.LocalPlayer.Character;
                    local Head = Character.Head;

                    if not Head then
                        return;
                    end;

                    local CameraOffset = Character.Humanoid.CameraOffset;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    Character:SetAttribute("NoHeadLerp", true);
                    workspace_CurrentCamera.CameraSubject = Head;
                    task.delay(u367.time or 0.001, function() -- Line: 3525
                        -- upvalues: u367 (ref), CameraOffset (copy), Character (copy), workspace_CurrentCamera (copy)
                        local _ = u367.customoffset;
                        local v371 = u367.customoffset or Vector3.new(0, -0.5, 0);

                        if u367.retainoffset then
                            v371 = Vector3.new(0, CameraOffset.Y * u367.multi or 1.25, 0);
                        end;

                        Character.Humanoid.CameraOffset = v371;
                        workspace_CurrentCamera.CameraSubject = Character.Humanoid;
                        Character:SetAttribute("NoHeadLerp", false);
                    end);
                end)();

                return CONTINUE;
            end,

            ExpectingImed = function(u372, p373, p374, p375) -- Line: 3546, Name: ExpectingImed
                -- upvalues: plr (copy), Shared (copy), CONTINUE (copy)
                p374:SetAttribute("NoHeadLerp", false);
                local Character = plr.Character;
                local PrimaryPart = Character.PrimaryPart;
                local CFrame2 = PrimaryPart.CFrame;
                local math_random_ret = math.random(1, 10000);
                Character:SetAttribute("rENER", math_random_ret);
                local v376 = tick();
                local v377 = 0;

                while tick() - v376 < 4 and (Character.Parent and ((CFrame2.Position - PrimaryPart.Position).magnitude <= (tonumber(u372.Jump) or 10) and Character:FindFirstChild("Freeze"))) do
                    CFrame2 = PrimaryPart.CFrame;
                    v377 = v377 + 1;

                    if v377 % 4 == 0 then
                        task.wait();
                    end;
                end;

                if Character:GetAttribute("rENER") ~= math_random_ret then
                    return;
                end;

                if u372.original then
                    return Shared.repfire({
                        Type = "imed",
                        time = 0.0001
                    });
                end;

                if not u372.Crep then
                    local function func() -- Line: 3619
                        local Character2 = game.Players.LocalPlayer.Character;
                        local Head = Character2.Head;
                        local workspace_CurrentCamera = workspace.CurrentCamera;
                        Character2:SetAttribute("NoHeadLerp", true);
                        workspace_CurrentCamera.CameraSubject = Head;
                        task.delay(0.001, function() -- Line: 3628
                            -- upvalues: Character2 (copy), workspace_CurrentCamera (copy)
                            Character2.Humanoid.CameraOffset = Vector3.new(0, -0.5, 0);
                            workspace_CurrentCamera.CameraSubject = Character2.Humanoid;
                            Character2:SetAttribute("NoHeadLerp", false);
                        end);
                    end;

                    if u372.Special then
                        return func();
                    end;

                    if not Character:FindFirstChild("Freeze") then
                        return Character:SetAttribute("NoHeadLerp", true);
                    end;

                    Character:SetAttribute("NoHeadLerp", true);
                    local v378 = not u372.Retain and Vector3.new(0, -0.5, 0) or PrimaryPart.CFrame:toObjectSpace(Character.Head.CFrame).p + Vector3.new(0, -1.25, 0);

                    if typeof(u372.Offset) == "Vector3" then
                        local Offset = u372.Offset;
                        local v379 = plr:GetAttribute("S_CameraHeight") or 0;
                        v378 = Offset + Vector3.new(0, v379, 0);
                    end;

                    if u372.Keep then
                        v378 = PrimaryPart.CFrame:PointToObjectSpace(CFrame2 * (Vector3.new(0, 1.5, 0) + Character.Humanoid.CameraOffset)) - Vector3.new(0, 1.5, 0);
                    end;

                    Character.Humanoid.CameraOffset = v378;
                    game:GetService("RunService").Heartbeat:Wait();
                    Character:SetAttribute("NoHeadLerp", false);

                    if u372.camshake then
                        Shared.repfire({
                            Effect = "Camshake",
                            Last = 0.1,
                            Intensity = u372.camshake - 4
                        });
                    end;

                    return CONTINUE;
                end;

                (function() -- Line: 3590, Name: func
                    -- upvalues: u372 (copy), PrimaryPart (copy), Character (copy)
                    local Character2 = game.Players.LocalPlayer.Character;
                    local Head = Character2.Head;
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    Character2:SetAttribute("NoHeadLerp", true);
                    workspace_CurrentCamera.CameraSubject = Head;
                    task.wait();
                    Character2.Humanoid.CameraOffset = Vector3.new(0, -1.25, 0);
                    workspace_CurrentCamera.CameraSubject = Character2.Humanoid;

                    if u372.Retain then
                        local _ = PrimaryPart.CFrame:toObjectSpace(Character.Head.CFrame).p + Vector3.new(0, -1.25, 0);
                    end;

                    local v380 = PrimaryPart.CFrame:toObjectSpace(Character.Head.CFrame).p + Vector3.new(0, -1.25, 0);
                    Character.Humanoid.CameraOffset = v380;
                    Character2:SetAttribute("NoHeadLerp", false);
                end)();
            end
        };
    end)(),
    (function(...) -- Line: 3674
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local smartEmit = Shared.smartEmit;
        local rnum = Shared.rnum;
        local PlayMesh = Shared.PlayMesh;
        local LifeScale = Shared.LifeScale;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            UnlimitedFlexWorksVFX = function(p381, p382, p383, p384) -- Line: 3692, Name: UnlimitedFlexWorksVFX
                -- upvalues: Lib (copy), smartEmit (copy), Shared (copy), CONTINUE (copy)
                local v385 = game.ReplicatedStorage.Resources.UFW.RB:Clone();
                v385:SetPrimaryPartCFrame(CFrame.new(1000000, 1000000, 1000000));
                v385.Parent = workspace.Thrown;
                v385:ScaleTo(7);
                local v386 = v385.AnimationController:LoadAnimation(game.ReplicatedStorage.Resources.UFW.lastthing);
                v386:Play();
                v386.TimePosition = 1.4;
                game.Debris:AddItem(v385, 3);
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.Transparency = 1;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CFrame = CFrame.new(40000, 40000, 40000);
                Part.Parent = workspace.Thrown;
                game.Debris:AddItem(Part, 10);
                spawn(function() -- Line: 3717
                    -- upvalues: Part (copy)
                    local v387 = {};

                    for _, descendant in pairs(game.ReplicatedStorage.Resources.UFW.vfx.Pillar.Preload:GetDescendants()) do
                        if descendant:IsA("Decal") and (descendant.Texture ~= "" and not table.find(v387, descendant.Texture)) then
                            table.insert(v387, descendant.Texture);
                        end;
                    end;

                    for _, v in pairs(v387) do
                        local Decal = Instance.new("Decal");
                        Decal.Parent = Part;
                        game.Debris:AddItem(Decal, 3);
                        Decal.Texture = v;
                        task.wait(0.0065);
                    end;
                end);
                local Accessory = Instance.new("Accessory");
                Accessory.Name = "HideUlt";
                Accessory:SetAttribute("Force", true);
                Accessory.Parent = p383;
                game.Debris:AddItem(Accessory, 28);
                local UFW = game.ReplicatedStorage.Resources.UFW;
                local RunService = game:GetService("RunService");
                local TweenService = game:GetService("TweenService");
                game:GetService("KeyframeSequenceProvider");
                local TekrinnDialogue = require(UFW.TekrinnDialogue);
                local LocalPlayer = game.Players.LocalPlayer;
                local u388 = {};
                local u389 = {
                    {
                        {
                            Text = "Because with this... ",
                            Bold = false,
                            Italic = false,
                            TypeSpeed = 0.06,
                            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 17, 17)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)) }),
                            TextStrokeColor = Color3.new(0, 0, 0),
                            Shake = {
                                Enabled = false,
                                Intensity = 1,
                                Lifetime = 2
                            }
                        },
                        {
                            Text = "IT\'S OVER!",
                            Bold = true,
                            Italic = true,
                            TypeSpeed = 0.06,
                            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 17, 17)) }),
                            TextStrokeColor = Color3.new(0, 0, 0),
                            Shake = {
                                Enabled = true,
                                Intensity = 5,
                                Lifetime = 1
                            }
                        }
                    },
                    {
                        {
                            Text = "KJ\'s... ",
                            Bold = false,
                            Italic = false,
                            TypeSpeed = 0.07,
                            Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 0, 0)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)) }),
                            TextStrokeColor = Color3.new(0, 0, 0),
                            Shake = {
                                Enabled = false,
                                Intensity = 1,
                                Lifetime = 2
                            }
                        },
                        {
                            Text = "21 SERIES.",
                            Bold = true,
                            Italic = true,
                            TypeSpeed = 0.08,
                            Color = ColorSequence.new({
                                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                                ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 17, 17)),
                                ColorSequenceKeypoint.new(0.4, Color3.fromRGB(255, 255, 127)),
                                ColorSequenceKeypoint.new(0.6, Color3.fromRGB(85, 170, 255)),
                                ColorSequenceKeypoint.new(0.8, Color3.fromRGB(255, 0, 255)),
                                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
                            }),
                            TextStrokeColor = Color3.fromRGB(85, 0, 0),
                            Shake = {
                                Enabled = true,
                                Intensity = 4,
                                Lifetime = 1
                            }
                        }
                    }
                };
                local char = p381.char;
                local Humanoid = char:FindFirstChild("Humanoid");
                local RootPart = Humanoid.RootPart;
                local u390 = UFW.CamRigWithLetterBox:Clone();
                table.insert(u388, u390);
                local RootPart2 = u390.RootPart;
                RootPart2.CFrame = RootPart2.CFrame * CFrame.new(0, 0, 1000000);
                u390.Parent = workspace;
                local u391 = u390.AnimationController.Animator:LoadAnimation(UFW.Camera);
                u391:Play();

                local function impactFrame(u392, p393, u394, p395) -- Line: 3824
                    local u396 = p393;
                    local u397 = p393 - 1;
                    local u398 = true;
                    local shared_loop_ret = shared.loop(function() -- Line: 3829
                        -- upvalues: u398 (ref), u396 (ref), u394 (copy), u392 (copy), u397 (ref)
                        if not u398 or u394 < u396 then
                            if u392:FindFirstChild(u394) then
                                u392[u394].ImageTransparency = 1;
                            end;

                            u398 = false;

                            return;
                        end;

                        local v399 = u392:FindFirstChild((tostring(u397)));

                        if v399 then
                            v399.ImageTransparency = 1;
                        end;

                        local v400 = u392:FindFirstChild((tostring(u396)));

                        if v400 then
                            v400.ImageTransparency = 0;
                            v400.Size = UDim2.new(1, 0, 1, 0);
                        end;

                        u397 = u396;
                        u396 = u396 + 1;
                    end, 34);
                    task.delay(5, function() -- Line: 3853
                        -- upvalues: shared_loop_ret (copy)
                        if shared_loop_ret then
                            shared_loop_ret();
                        end;
                    end);
                end;

                local v401 = nil;

                for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. p381.id then
                        v401 = v;
                        break;
                    end;
                end;

                v401.Stopped:Connect(function() -- Line: 3881
                    -- upvalues: u391 (copy)
                    u391:Stop();
                    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
                end);
                local u402 = UFW.ImpactFrames:Clone();
                u402.Parent = LocalPlayer.PlayerGui;
                table.insert(u388, u402);

                for _, child in u402:GetChildren() do
                    child.Size = UDim2.new(0, 0, 0, 1);
                    child.ImageTransparency = 0;
                end;

                for _, child in UFW.Flexworks:GetChildren() do
                    local u403 = child:Clone();
                    u403.Size = UDim2.new(0, 0, 0, 1);
                    u403.Position = UDim2.new(0, 0, 0, 0);
                    u403.Parent = u402;
                    task.delay(2, function() -- Line: 3899
                        -- upvalues: u403 (copy)
                        u403:Destroy();
                    end);
                end;

                local u404 = nil;
                local u405 = nil;
                task.spawn(function() -- Line: 3904
                    -- upvalues: UFW (copy), LocalPlayer (copy), char (copy), u404 (ref), u405 (ref), RunService (copy), u390 (copy), RootPart (copy), TweenService (copy), impactFrame (copy), u402 (copy)
                    local u406 = UFW.Flash:Clone();
                    local Viewport = u406.Flashup.Viewport.Viewport;
                    local Camera = Instance.new("Camera", Viewport);
                    Viewport.CurrentCamera = Camera;
                    u406.Parent = LocalPlayer.PlayerGui;
                    char.Archivable = true;
                    u404 = char:Clone();
                    u404.PrimaryPart.Anchored = true;

                    for _, descendant in pairs(u404:GetDescendants()) do
                        if descendant.ClassName:find("Script") then
                            descendant:Destroy();
                        end;
                    end;

                    for _, child in u404:GetChildren() do
                        if child:IsA("BasePart") then
                            child.Anchored = true;
                        end;
                    end;

                    for _, descendant in pairs(u404:GetDescendants()) do
                        if descendant:IsA("Highlight") then
                            descendant:Destroy("");
                        end;
                    end;

                    u404.Parent = Viewport.Body;
                    u405 = u404.Humanoid:LoadAnimation(UFW.User);
                    local v409 = RunService.RenderStepped:Connect(function() -- Line: 3934
                        -- upvalues: u390 (ref), RootPart (ref), Camera (copy), u404 (ref), char (ref), u406 (copy), Viewport (copy)
                        u390.RootPart.CFrame = RootPart.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(0, 3.141592653589793, 0);
                        Camera.CFrame = u390.camera.CFrame;

                        for _, child in u404:GetChildren() do
                            if child:IsA("BasePart") then
                                local v407 = char:FindFirstChild(child.Name);

                                if v407 then
                                    child.CFrame = v407.CFrame;
                                end;
                            end;
                        end;

                        local v408 = Camera:WorldToScreenPoint((u404.Head.CFrame * CFrame.new(0.2, 0.2, -0.5)).Position);
                        u406.EyeFlash.Position = UDim2.fromScale((v408.X - 0.5) * Viewport.AbsoluteSize.Y / Viewport.AbsoluteSize.X + 0.5, (v408.Y - 0.5) * Viewport.AbsoluteSize.X / Viewport.AbsoluteSize.Y + 0.5);
                    end);
                    task.delay(0.2, function() -- Line: 3951
                        -- upvalues: u406 (copy), TweenService (ref)
                        u406.Flashup.Viewport.BackgroundColor3 = Color3.new(0, 0, 0);
                        u406.Flashup.Viewport.Viewport.ImageColor3 = Color3.fromRGB(20, 20, 20);
                        TweenService:Create(u406.Flashup.Viewport, TweenInfo.new(1, Enum.EasingStyle.Quad), {
                            BackgroundColor3 = Color3.new(1, 1, 1)
                        }):Play();
                        TweenService:Create(u406.Flashup.Viewport.Viewport, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {
                            ImageColor3 = Color3.new(1, 1, 1)
                        }):Play();
                        u406.EyeFlash.Visible = true;
                        TweenService:Create(u406.EyeFlash, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                            Rotation = 90
                        }):Play();
                        task.wait(0.2);
                        u406.EyeFlash.Visible = false;
                        task.wait(0.025);
                        u406.EyeFlash.Size = UDim2.fromScale(0.2, 0.2);
                        u406.EyeFlash.Visible = true;
                        task.wait(0.025);
                        u406.EyeFlash.Visible = false;
                        task.wait(0.025);
                        u406.EyeFlash.Size = UDim2.fromScale(0.25, 0.25);
                        u406.EyeFlash.Visible = true;
                        task.wait(0.05);
                        u406.EyeFlash.Visible = false;
                        task.wait(0.05);
                        u406.EyeFlash.Size = UDim2.fromScale(0.1, 0.1);
                        u406.EyeFlash.Visible = true;
                        task.wait(0.05);
                        u406.EyeFlash.Visible = false;
                    end);
                    local TweenInfo_new_ret = TweenInfo.new(2.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out);
                    TweenService:Create(u406.Flashup, TweenInfo_new_ret, {
                        Size = UDim2.new(1, 0, 0.3, 0)
                    }):Play();
                    TweenService:Create(Camera, TweenInfo.new(2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
                        FieldOfView = 120
                    }):Play();
                    task.wait(2);
                    TweenService:Create(Camera, TweenInfo.new(1.7, Enum.EasingStyle.Exponential, Enum.EasingDirection.InOut), {
                        FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                    }):Play();
                    TweenService:Create(u406.Flashup, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.In), {
                        Size = UDim2.new(1, 0, 1, 0)
                    }):Play();
                    task.wait(1);
                    v409:Disconnect();
                    task.delay(0.05, function() -- Line: 3982
                        -- upvalues: impactFrame (ref), u402 (ref)
                        shared.SetCore(false);
                        impactFrame(u402, 1, 2, 0.07);
                        u402.Frame.Visible = true;
                        task.wait(0.05);
                        u402.Frame.Visible = false;
                    end);
                    u404.Parent = workspace;
                    u406:Destroy();

                    for _, child in u404:GetChildren() do
                        if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" then
                            child.Anchored = false;
                        end;
                    end;
                end);
                TekrinnDialogue.Speak(char, u389[1]);
                task.wait(3);
                v401.TimePosition = 3;
                u391.TimePosition = 3;
                u405:Play(0);
                u405.TimePosition = 3;
                local HumanoidRootPart = u404.HumanoidRootPart;
                local CFrame_new_ret = CFrame.new(math.random(4000, 100000), 0, 0);
                table.insert(u388, u404);
                workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                local v411 = RunService.RenderStepped:Connect(function() -- Line: 4016
                    -- upvalues: HumanoidRootPart (copy), CFrame_new_ret (copy), u390 (copy), u391 (copy), UFW (copy)
                    HumanoidRootPart.CFrame = CFrame_new_ret;

                    if u390 and u390.Parent then
                        u390.RootPart.CFrame = CFrame_new_ret * CFrame.new(0, -3, 0) * CFrame.Angles(0, 3.141592653589793, 0);
                        local math_ceil_ret = math.ceil(u391.TimePosition * 60);
                        local FOV = UFW.Camera.FOV;
                        local v410;

                        if FOV:IsA("ModuleScript") then
                            v410 = require(FOV);

                            if v410 then
                                v410 = v410[math.ceil(math_ceil_ret)];
                            end;
                        else
                            local math_ceil_ret2 = math.ceil(math_ceil_ret);
                            v410 = FOV:FindFirstChild((tonumber(math_ceil_ret2)));

                            if v410 then
                                v410 = v410.Value;
                            end;
                        end;

                        workspace.CurrentCamera.CFrame = u390.camera.CFrame;

                        if v410 then
                            workspace.CurrentCamera.FieldOfView = v410;
                        end;
                    end;
                end);
                table.insert(u388, v411);
                local u412 = UFW.ImpactFrames:Clone();
                u412.Parent = LocalPlayer.PlayerGui;
                local u413 = UFW.Flexworks:Clone();
                u413.Vignette.Visible = true;
                u413.Parent = LocalPlayer.PlayerGui;
                table.insert(u388, u413);
                table.insert(u388, u412);
                local u414 = UFW.CloneArms:Clone();
                u414["Right Arm"].Color = u404["Right Arm"].Color;
                u414["Left Arm"].Color = u404["Left Arm"].Color;
                local u415 = u414["Right Arm"]["Right Arm"];
                local u416 = u414["Left Arm"]["Left Arm"];
                local v417 = u404:FindFirstChildWhichIsA("Shirt");

                if v417 then
                    v417:Clone().Parent = u414;
                end;

                u414.Parent = u404;
                u415.Part0 = u404["Right Arm"];
                u415.Parent = u404["Right Arm"];
                u416.Part0 = u404["Left Arm"];
                u416.Parent = u404["Left Arm"];
                table.insert(u388, u414);
                local u418 = UFW.BG:Clone();
                u418:PivotTo(CFrame_new_ret * CFrame.Angles(0, 1.5707963267948966, 0));
                u418.light2.SpotLight.Brightness = 20;
                u418.Parent = workspace;
                local u419 = {
                    Brightness = game.Lighting.Brightness,
                    Ambient = game.Lighting.Ambient,
                    OutdoorAmbient = game.Lighting.OutdoorAmbient,
                    ClockTime = game.Lighting.ClockTime
                };
                game.Lighting.ClockTime = 22;
                u418.Floor.Decal.Transparency = 0.99;
                u418.Wall2.Decal.Transparency = 0.99;
                table.insert(u388, u418);
                local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                ColorCorrectionEffect.Brightness = -0.15;
                ColorCorrectionEffect.Parent = game.Lighting;
                table.insert(u388, ColorCorrectionEffect);
                local v420 = {};
                v420.__index = v420;
                local library = require(game.ReplicatedStorage.library);
                local PlayAttachment2 = library.PlayAttachment;
                local Maid = library.Maid;
                local PlayTween = library.PlayTween;
                local _ = library.CamShake;
                local _ = library.PlayFlipBook;
                local dtwait = library.dtwait;
                local EFP = library.EFP;
                local PlayMesh2 = library.PlayMesh;
                local _ = library.Impact;
                local _ = library.GlassLight;
                local RaiseZIndex = library.RaiseZIndex;
                local Able2 = library.Able;
                local LifeScale2 = library.LifeScale;
                local QuickFX = library.QuickFX;
                local _ = library.QuickWeld;
                local _ = library.Yield;
                local _ = library.ProcessPart;
                local _ = library.WeldObject;
                local _ = library.Bezier;
                local Random_new_ret = Random.new();
                local vfx = game.ReplicatedStorage.Resources.UFW.vfx;
                local u421 = setmetatable({}, v420);
                u421._maid = Maid.new();
                local u422 = false;

                local function _() -- Line: 4101
                    -- upvalues: u422 (ref), u421 (copy)
                    if not u422 then
                        u422 = true;
                        u421._maid:doCleaning();
                    end;
                end;

                task.delay(10, function() -- Line: 4108
                    -- upvalues: u422 (ref), u421 (copy)
                    if not u422 then
                        u422 = true;
                        u421._maid:doCleaning();
                    end;
                end);
                local BG = u418.BG;
                local u423 = u404;
                local CurrentCamera = game.Workspace.CurrentCamera;

                local function PunchEvent() -- Line: 4118
                    -- upvalues: u421 (copy), vfx (copy), u423 (copy), EFP (copy), TweenService (copy), PlayMesh2 (copy), dtwait (copy)
                    local v424 = u421._maid:give(vfx["Right Arm"]:Clone());

                    for _, child in pairs(v424:GetChildren()) do
                        u421._maid:give(child);
                        child.Parent = u423["Right Arm"];
                        game.Debris:AddItem(child, 0.6);
                    end;

                    local Highlight = Instance.new("Highlight");
                    Highlight.FillTransparency = 1;
                    Highlight.FillColor = Color3.new(1, 1, 1);
                    Highlight.OutlineTransparency = 0.5;
                    Highlight.OutlineColor = Color3.fromRGB(0, 0, 0);
                    Highlight.Parent = u423["Right Arm"];
                    game.Debris:AddItem(Highlight, 0.6);
                    local v425 = u421._maid:give(vfx.ArmThing:Clone());
                    local Weld = Instance.new("Weld");
                    Weld.Part0 = v425.PrimaryPart;
                    Weld.Part1 = u423["Right Arm"];
                    Weld.Parent = v425;
                    Weld.C0 = CFrame.new(0.8, 0, 0) * CFrame.Angles(0, 0, -1.5707963267948966);
                    v425.Parent = EFP;
                    TweenService:Create(v425.PrimaryPart.Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        Scale = v425.End.Mesh.Scale
                    }):Play();
                    TweenService:Create(Weld, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                        C0 = Weld.C0 * CFrame.new(0, -0.4, 0) * CFrame.Angles(0, 3.141592653589793, 0)
                    }):Play();

                    for _, child in pairs(v425.PrimaryPart:GetChildren()) do
                        if child:IsA("Decal") then
                            child.Transparency = 0;
                            TweenService:Create(child, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                Transparency = 1
                            }):Play();
                        end;
                    end;

                    task.delay(0.2, function() -- Line: 4159
                        -- upvalues: u423 (ref)
                        for _, child in pairs(u423["Right Arm"]:GetChildren()) do
                            child:IsA("ParticleEmitter");
                        end;
                    end);
                    task.delay(0.3, function() -- Line: 4167
                        -- upvalues: vfx (ref), PlayMesh2 (ref), u423 (ref)
                        local v426 = vfx.Upwave:Clone();
                        v426:ScaleTo(0.1);
                        PlayMesh2({
                            Model = v426,
                            Anchor = u423["Right Arm"].CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(0, 0, 1.5707963267948966),
                            Info = TweenInfo.new(0.3, Enum.EasingStyle.Quad)
                        });
                    end);
                    dtwait(0.5);
                    v425:Destroy();
                end;

                local function Darkness(u427) -- Line: 4179
                    -- upvalues: TweenService (copy), u419 (copy)
                    task.spawn(function() -- Line: 4180
                        -- upvalues: u427 (copy), TweenService (ref), u419 (ref)
                        if u427 then
                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                Brightness = 0,
                                Ambient = Color3.fromRGB(0, 0, 0),
                                OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                            }):Play();
                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                ClockTime = 0
                            }):Play();

                            return;
                        end;

                        TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                            Brightness = u419.Brightness,
                            Ambient = u419.Ambient,
                            OutdoorAmbient = u419.OutdoorAmbient
                        }):Play();
                        TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                            ClockTime = u419.ClockTime
                        }):Play();
                    end);
                end;

                local function PunchCloseEvent() -- Line: 4198
                    -- upvalues: u421 (copy), UFW (copy), vfx (copy), u423 (copy), TweenService (copy), QuickFX (copy), LifeScale2 (copy), PlayAttachment2 (copy)
                    local function ImpactFrames() -- Line: 4199
                        -- upvalues: u421 (ref), UFW (ref)
                        local u428 = nil;
                        local u429 = 1;
                        u421.Impact = u421._maid:give(UFW.Impact:Clone());
                        u421.Impact.Enabled = false;
                        u421.Impact.Parent = game.Players.LocalPlayer.PlayerGui;
                        local Impact = u421.Impact;
                        local u430 = nil;
                        u430 = shared.loop(function() -- Line: 4209
                            -- upvalues: Impact (copy), u429 (ref), u428 (ref), u430 (ref)
                            local v431 = Impact:FindFirstChild((tostring(u429)));

                            if not v431 then
                                if Impact and Impact.Parent then
                                    Impact:Destroy();
                                end;

                                if u428 and u428.Parent then
                                    u428:Destroy();
                                end;

                                return u430();
                            end;

                            u429 = u429 + 1;
                            v431.Size = UDim2.new(1, 0, 1, 0);

                            if u428 then
                                u428:Destroy();
                            end;

                            u428 = v431;
                        end, 34);
                        task.delay(5, function() -- Line: 4232
                            -- upvalues: u430 (ref)
                            if u430 then
                                return u430();
                            end;
                        end);
                    end;

                    local v432 = u421._maid:give(vfx.NextArm:Clone());

                    for _, child in pairs(v432:GetChildren()) do
                        u421._maid:give(child);
                        child.Parent = u423["Right Arm"];
                        game.Debris:AddItem(child, 0.6);
                    end;

                    for _, descendant in pairs(u423["Right Arm"]:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            TweenService:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                                TextureSpeed = 0
                            }):Play();
                        end;
                    end;

                    ImpactFrames();
                    local v433 = QuickFX({
                        FX = vfx.Break,
                        Anchor = u423["Right Arm"].CFrame * CFrame.new(0, -2, 0),
                        Maid = u421._maid
                    });
                    LifeScale2({
                        Scale = 0.5,
                        FX = v433
                    });
                    PlayAttachment2(v433);
                end;

                local function WallEvent() -- Line: 4262
                    -- upvalues: QuickFX (copy), vfx (copy), u418 (copy), u421 (copy), TweenService (copy), dtwait (copy), UFW (copy), UFW (copy), PlayTween (copy)
                    local v434 = QuickFX({
                        FX = vfx.FinalCrack,
                        Anchor = u418.KJWallBreak.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0),
                        Maid = u421._maid
                    });

                    for _, descendant in pairs(v434:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                TextureSpeed = 0
                            }):Play();
                        end;
                    end;

                    dtwait(0.1);
                    (function() -- Line: 4273, Name: ImpactFrames
                        -- upvalues: u421 (ref), UFW (ref)
                        local u435 = nil;
                        local u436 = 1;
                        u421.Impact = u421._maid:give(UFW.Impact3:Clone());
                        u421.Impact.Enabled = false;
                        u421.Impact.Parent = game.Players.LocalPlayer.PlayerGui;
                        local Impact = u421.Impact;
                        local u437 = nil;
                        u437 = shared.loop(function() -- Line: 4283
                            -- upvalues: Impact (copy), u436 (ref), u435 (ref), u437 (ref)
                            local v438 = Impact:FindFirstChild((tostring(u436)));

                            if not v438 then
                                if Impact and Impact.Parent then
                                    Impact:Destroy();
                                end;

                                if u435 and u435.Parent then
                                    u435:Destroy();
                                end;

                                return u437();
                            end;

                            u436 = u436 + 1;
                            v438.Size = UDim2.new(1, 0, 1, 0);

                            if u435 then
                                u435:Destroy();
                            end;

                            u435 = v438;
                        end, 34);
                        task.delay(5, function() -- Line: 4306
                            -- upvalues: u437 (ref)
                            if u437 then
                                return u437();
                            end;
                        end);
                    end)();
                    u421.Impact1 = u421._maid:give(UFW:FindFirstChild("1"):Clone());
                    u421.Impact1.Parent = game.Lighting;
                    dtwait(0.05);
                    u421.Impact1:Destroy();
                    u421.Impact2 = u421._maid:give(UFW:FindFirstChild("2"):Clone());
                    u421.Impact2.Parent = game.Lighting;
                    dtwait(0.05);
                    u421.Impact2:Destroy();
                    dtwait(0.1);

                    for _, descendant in pairs(v434:GetDescendants()) do
                        if descendant:IsA("Beam") then
                            PlayTween(descendant, {
                                Time = 0.1,
                                EasingStyle = "Sine",
                                Goal = {
                                    Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                }
                            });
                            game.Debris:AddItem(descendant, 0.1);
                        end;
                    end;
                end;

                local function SwapEvent() -- Line: 4335
                    -- upvalues: u413 (copy), QuickFX (copy), vfx (copy), CurrentCamera (copy), u421 (copy), PlayTween (copy), TweenService (copy), dtwait (copy), Lib (ref), u423 (copy), LifeScale2 (copy), RaiseZIndex (copy), PlayAttachment2 (copy)
                    u413.Flexworks.Visible = false;
                    task.spawn(function() -- Line: 4339
                        -- upvalues: QuickFX (ref), vfx (ref), CurrentCamera (ref), u421 (ref), PlayTween (ref), TweenService (ref), dtwait (ref)
                        local v439 = CFrame.new(0, 0, -20) * CFrame.Angles(0, 3.141592653589793, 0);
                        local v440 = QuickFX({
                            FX = vfx.BeamCam,
                            Anchor = CurrentCamera.CFrame * v439 * CFrame.Angles(0, 0, 0),
                            Maid = u421._maid
                        });

                        for _, descendant in pairs(v440:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                local Transparency = descendant.Transparency;
                                descendant.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) });
                                PlayTween(descendant, {
                                    Time = 2,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = Transparency
                                    }
                                });
                                descendant.TextureSpeed = 0;
                                TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Exponential), {
                                    TextureSpeed = 8
                                }):Play();
                            end;
                        end;

                        local v441 = tick();

                        while tick() - v441 < 1 do
                            v440:setPrimaryPartCFrame(CurrentCamera.CFrame * v439);
                            dtwait(0.02);
                        end;

                        for _, descendant in pairs(v440:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                PlayTween(descendant, {
                                    Time = 0.15,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 0.15);
                            end;
                        end;
                    end);
                    task.spawn(function() -- Line: 4371
                        -- upvalues: QuickFX (ref), vfx (ref), u421 (ref), Lib (ref), u423 (ref), LifeScale2 (ref), RaiseZIndex (ref), PlayAttachment2 (ref), dtwait (ref)
                        for i = 1, 8 do
                            local v442 = QuickFX({
                                FX = vfx.TP,
                                Maid = u421._maid,
                                Anchor = Lib.getTorsoCF(u423) * CFrame.Angles(0, 0, 1.5707963267948966)
                            });
                            LifeScale2({
                                Scale = 0.4,
                                FX = v442
                            });
                            RaiseZIndex({
                                Count = 1,
                                FX = v442
                            });
                            PlayAttachment2(v442);
                            dtwait(0.04);
                            local _ = i;
                        end;
                    end);
                    TweenService:Create(u413.Black, TweenInfo.new(2, Enum.EasingStyle.Quad), {
                        Size = UDim2.new(1.35, 0, 1.35, 0)
                    }):Play();
                    dtwait(0.4);
                    PlayAttachment2((QuickFX({
                        FX = vfx.Glint,
                        Anchor = CurrentCamera.CFrame * CFrame.new(0, 0, -10),
                        Maid = u421._maid
                    })));
                end;

                local function ZoomEvent() -- Line: 4389
                    -- upvalues: vfx (copy), PlayMesh2 (copy), CurrentCamera (copy), dtwait (copy), u421 (copy), EFP (copy), BG (copy), TweenService (copy), QuickFX (copy), Able2 (copy), u419 (copy)
                    local v443 = vfx.UpTime:Clone();
                    v443:ScaleTo(0.2);
                    PlayMesh2({
                        T = 0,
                        Model = v443,
                        Anchor = CurrentCamera.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Exponential)
                    });

                    for i = 1, 5 do
                        local v444 = vfx.Upwave:Clone();
                        v444:ScaleTo(i * 0.4 * 0.2);
                        PlayMesh2({
                            T = 0,
                            Model = v444,
                            Anchor = CurrentCamera.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(0, 1.5707963267948966, 0),
                            Info = TweenInfo.new(i / 10 + 0.3, Enum.EasingStyle.Exponential)
                        });
                        local v445 = vfx.UpTimeReverse:Clone();
                        v445:ScaleTo(i * 0.4 * 0.2);
                        PlayMesh2({
                            T = 0,
                            EndT = 0,
                            Model = v445,
                            Anchor = CurrentCamera.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(0, 1.5707963267948966, 0),
                            Info = TweenInfo.new(i / 10 + 0.5, Enum.EasingStyle.Exponential)
                        });
                        dtwait(0.04);
                        local _ = i;
                    end;

                    local function RealStar() -- Line: 4414
                        -- upvalues: CurrentCamera (ref), u421 (ref), vfx (ref), EFP (ref), BG (ref), TweenService (ref), dtwait (ref), QuickFX (ref), Able2 (ref), u419 (ref)
                        local v446 = CFrame.new(0, -7, -150) * CFrame.Angles(0, 3.141592653589793, 0);
                        local v447 = CurrentCamera.CFrame * v446;
                        local u448 = u421._maid:give(vfx.ThingStart:Clone());
                        u448:PivotTo(v447);
                        u448.Parent = EFP;
                        BG.Color = Color3.new(0.117647, 0.117647, 0.117647);
                        game.Debris:AddItem(u448, 2);
                        local v449 = u421._maid:give(vfx.ThingMiddle:Clone());
                        v449:PivotTo(v447);
                        v449.Parent = EFP;

                        for _, child in pairs(u448:GetChildren()) do
                            local v450 = v449:FindFirstChild(child.Name);

                            if v450 then
                                TweenService:Create(child, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {
                                    Size = v450.Size,
                                    CFrame = v450.CFrame
                                }):Play();
                            end;
                        end;

                        dtwait(0.7);
                        local v451 = u421._maid:give(vfx.ThingEnd:Clone());
                        v451:PivotTo(v447);
                        v451.Parent = EFP;
                        task.spawn(function() -- Line: 4443
                            -- upvalues: u448 (copy), dtwait (ref)
                            local v452 = tick();

                            while tick() - v452 < 2 do
                                if u448:FindFirstChild("star") then
                                    u448.star.CFrame = u448.star.CFrame * CFrame.Angles(0, 0, 0.08726646259971647);
                                end;

                                dtwait(0.01);
                            end;
                        end);

                        for _, child in pairs(u448:GetChildren()) do
                            local v453 = v451:FindFirstChild(child.Name);

                            if v453 and not (child.Name:find("SH") or child.Name:find("sh")) then
                                if child.Name == "star" then
                                    TweenService:Create(child, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                        Size = v453.Size
                                    }):Play();
                                else
                                    TweenService:Create(child, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                        Size = v453.Size,
                                        CFrame = v453.CFrame
                                    }):Play();
                                end;
                            end;
                        end;

                        dtwait(0.4);
                        local u454 = QuickFX({
                            FX = vfx.Particles,
                            Maid = u421._maid,
                            Anchor = CurrentCamera.CFrame * CFrame.new(0, 0, -20)
                        });
                        Able2({
                            On = true,
                            FX = u454
                        });
                        local u455 = tick();
                        task.spawn(function() -- Line: 4472
                            -- upvalues: u455 (copy), u454 (copy), CurrentCamera (ref), dtwait (ref)
                            while tick() - u455 < 1.5 do
                                u454:PivotTo(CurrentCamera.CFrame * CFrame.new(0, 0, -20));
                                dtwait(0.02);
                            end;

                            u454:Destroy();
                        end);
                        dtwait(0.3);
                        local v456 = u421._maid:give(Instance.new("ColorCorrectionEffect"));
                        v456.Parent = game.Lighting;
                        TweenService:Create(v456, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            Brightness = 1
                        }):Play();
                        local u457 = true;
                        task.spawn(function() -- Line: 4180
                            -- upvalues: u457 (copy), TweenService (ref), u419 (ref)
                            if u457 then
                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                    Brightness = 0,
                                    Ambient = Color3.fromRGB(0, 0, 0),
                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                }):Play();
                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                    ClockTime = 0
                                }):Play();

                                return;
                            end;

                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                Brightness = u419.Brightness,
                                Ambient = u419.Ambient,
                                OutdoorAmbient = u419.OutdoorAmbient
                            }):Play();
                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                ClockTime = u419.ClockTime
                            }):Play();
                        end);
                        dtwait(0.3);
                        u448:Destroy();
                        v449:Destroy();
                        v451:Destroy();
                        Able2({
                            On = false,
                            FX = u454
                        });
                        TweenService:Create(v456, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                            Brightness = 0
                        }):Play();
                    end;

                    local v458 = BG;
                    v458.Size = v458.Size * 6;
                    dtwait(0.1);
                    RealStar();
                end;

                local function SpaceThing() -- Line: 4510
                    -- upvalues: QuickFX (copy), vfx (copy), u421 (copy), CurrentCamera (copy), Able2 (copy), TweenService (copy), dtwait (copy)
                    local u459 = CFrame.new(0, -3.5, -80) * CFrame.Angles(0, 0, 0);
                    local u460 = QuickFX({
                        FX = vfx.Space,
                        Maid = u421._maid,
                        Anchor = CurrentCamera.CFrame * u459
                    });
                    Able2({
                        On = false,
                        FX = u460
                    });

                    for _, descendant in pairs(u460:GetDescendants()) do
                        if descendant.Name == "A1" then
                            local CFrame2 = descendant.CFrame;
                            descendant.CFrame = descendant.CFrame * CFrame.new(-descendant.CFrame.Position.Y * -50, 0, -descendant.CFrame.Position.Z);
                            TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                CFrame = CFrame2
                            }):Play();
                        elseif descendant.Name == "Glint" then
                            local CFrame2 = descendant.CFrame;
                            descendant.CFrame = descendant.CFrame * CFrame.new(0, 0, -descendant.CFrame.Position.Z);
                            TweenService:Create(descendant, TweenInfo.new(5, Enum.EasingStyle.Sine), {
                                CFrame = CFrame2
                            }):Play();
                        elseif descendant:IsA("Beam") then
                            local Width0 = descendant.Width0;
                            local Width1 = descendant.Width1;
                            local TextureSpeed = descendant.TextureSpeed;
                            descendant.Width0 = descendant.Width0 * 0.001;
                            descendant.Width1 = descendant.Width1 * 0.001;
                            descendant.TextureSpeed = -TextureSpeed * 0.5;
                            TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                Width0 = Width0,
                                Width1 = Width1
                            }):Play();
                            task.delay(0.4, function() -- Line: 4532
                                -- upvalues: TweenService (ref), descendant (copy), TextureSpeed (copy), Able2 (ref), u460 (copy)
                                TweenService:Create(descendant, TweenInfo.new(4, Enum.EasingStyle.Sine), {
                                    TextureSpeed = TextureSpeed * 2
                                }):Play();
                                Able2({
                                    On = true,
                                    FX = u460
                                });
                            end);
                        end;
                    end;

                    local u461 = tick();
                    task.spawn(function() -- Line: 4541
                        -- upvalues: u461 (copy), u460 (copy), CurrentCamera (ref), u459 (copy), dtwait (ref)
                        while tick() - u461 < 2.5 do
                            u460:PivotTo(CurrentCamera.CFrame * u459);
                            dtwait(0.02);
                        end;

                        u460:Destroy();
                    end);

                    return u460;
                end;

                local function StarSpace() -- Line: 4556
                    -- upvalues: TweenService (copy), u419 (copy), u418 (copy), QuickFX (copy), vfx (copy), CurrentCamera (copy), u421 (copy), smartEmit (ref), dtwait (copy), LifeScale2 (copy), RaiseZIndex (copy), SpaceThing (copy)
                    local u462 = true;
                    task.spawn(function() -- Line: 4180
                        -- upvalues: u462 (copy), TweenService (ref), u419 (ref)
                        if u462 then
                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                Brightness = 0,
                                Ambient = Color3.fromRGB(0, 0, 0),
                                OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                            }):Play();
                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                ClockTime = 0
                            }):Play();

                            return;
                        end;

                        TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                            Brightness = u419.Brightness,
                            Ambient = u419.Ambient,
                            OutdoorAmbient = u419.OutdoorAmbient
                        }):Play();
                        TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                            ClockTime = u419.ClockTime
                        }):Play();
                    end);
                    u418:Destroy();
                    local u463 = tick();
                    local u464 = QuickFX({
                        FX = vfx.Space1,
                        Anchor = CurrentCamera.CFrame * CFrame.new(0, 0, -100) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Maid = u421._maid
                    });
                    task.spawn(function() -- Line: 4563
                        -- upvalues: u464 (copy), TweenService (ref), smartEmit (ref), dtwait (ref)
                        for _, descendant in pairs(u464:GetDescendants()) do
                            if descendant.Name:find("smoke") then
                                TweenService:Create(descendant, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                                    TimeScale = 0.05
                                }):Play();
                                smartEmit(descendant, 10);
                            elseif descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, 5);
                            end;
                        end;

                        task.spawn(function() -- Line: 4576
                            -- upvalues: u464 (ref), smartEmit (ref), dtwait (ref)
                            for i = 1, 10 do
                                local _ = i;

                                for _, child in pairs(u464.Attachment:GetChildren()) do
                                    if child.Name == "star" then
                                        smartEmit(child, 1);
                                    end;
                                end;

                                dtwait(0.2);
                            end;
                        end);
                    end);
                    LifeScale2({
                        Scale = 0.5,
                        FX = u464
                    });
                    LifeScale2({
                        Scale = 2,
                        FX = u464.Attachment
                    });
                    RaiseZIndex({
                        Count = 5,
                        FX = u464.Attachment
                    });
                    task.spawn(function() -- Line: 4595
                        -- upvalues: u463 (copy), u464 (copy), CurrentCamera (ref), dtwait (ref)
                        while tick() - u463 < 1.5 do
                            if tick() - u463 < 1 then
                                u464.CFrame = CurrentCamera.CFrame * CFrame.new(0, 0, -222500);
                            else
                                u464.CFrame = CurrentCamera.CFrame * CFrame.new(0, 0, -100);
                            end;

                            dtwait(0.01);
                        end;
                    end);
                    dtwait(2.5);
                    u464:Destroy();
                    local v465 = SpaceThing();
                    local u466 = QuickFX({
                        FX = vfx.Scene,
                        Anchor = CurrentCamera.CFrame * CFrame.new(0, 0, -10000) * CFrame.Angles(0, 1.5707963267948966, 0),
                        Maid = u421._maid
                    });
                    dtwait(2.15);
                    v465:Destroy();
                    local u467 = tick();
                    task.spawn(function() -- Line: 4619
                        -- upvalues: u467 (copy), u466 (copy), CurrentCamera (ref), dtwait (ref)
                        local v468 = 0;

                        while tick() - u467 < 1.5 do
                            v468 = v468 + 2;
                            u466:PivotTo(CurrentCamera.CFrame * CFrame.new(0, -10, -450) * CFrame.Angles(0.6108652381980153, 1.5707963267948966, 0) * CFrame.Angles(0, 0, 0));
                            dtwait(0.01);
                        end;
                    end);
                    game.Debris:AddItem(u466, 3);
                end;

                local function HyperEvent() -- Line: 4632
                    -- upvalues: TweenService (copy), u419 (copy), QuickFX (copy), vfx (copy), u421 (copy), CurrentCamera (copy), char (copy), HumanoidRootPart (copy), EFP (copy), UFW (copy), Random_new_ret (copy), dtwait (copy), Lib (ref), u423 (copy), Able2 (copy), LifeScale2 (copy)
                    local u469 = false;
                    task.spawn(function() -- Line: 4180
                        -- upvalues: u469 (copy), TweenService (ref), u419 (ref)
                        if u469 then
                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                Brightness = 0,
                                Ambient = Color3.fromRGB(0, 0, 0),
                                OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                            }):Play();
                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                ClockTime = 0
                            }):Play();

                            return;
                        end;

                        TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                            Brightness = u419.Brightness,
                            Ambient = u419.Ambient,
                            OutdoorAmbient = u419.OutdoorAmbient
                        }):Play();
                        TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                            ClockTime = u419.ClockTime
                        }):Play();
                    end);
                    local v470 = CFrame.new(0, 0, -100) * CFrame.Angles(1.5707963267948966, 0, 0);
                    local u471 = QuickFX({
                        FX = vfx.Pillar,
                        Maid = u421._maid,
                        Anchor = CurrentCamera.CFrame * v470
                    });
                    local Value = char.CloneGot.Value;
                    Value.Name = game.Players.LocalPlayer.Name .. "Rig";
                    game.Debris:AddItem(Value, 10);
                    local u472 = HumanoidRootPart.CFrame * CFrame.new(0.265625, -4.92593479, -57.606514);
                    local u473 = u421._maid:give(Instance.new("NumberValue"));
                    u473.Value = -208;
                    TweenService:Create(u473, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                        Value = 0
                    }):Play();
                    Value:SetPrimaryPartCFrame(u472);
                    Value.Parent = EFP;
                    u421._maid:give(u473.Changed:Connect(function() -- Line: 4654
                        -- upvalues: Value (copy), u472 (copy), u473 (copy)
                        Value:SetPrimaryPartCFrame(u472 * CFrame.new(0, 0, u473.Value));
                    end));
                    local v474 = Value.Humanoid:LoadAnimation(UFW.MainRig);
                    v474:Play();
                    v474.TimePosition = 21.13;

                    for _, child in pairs(Value:GetChildren()) do
                        if child:IsA("Model") and child:FindFirstChild("Humanoid") then
                            local Humanoid2 = child:FindFirstChild("Humanoid");

                            if Humanoid2 then
                                local v475 = Humanoid2:LoadAnimation(UFW.EachRig);
                                v475:Play();
                                v475.TimePosition = 21.13;
                            end;
                        end;
                    end;

                    local u476 = QuickFX({
                        FX = vfx.Everything:Clone(),
                        Maid = u421._maid,
                        Anchor = u471.PrimaryPart.CFrame * CFrame.new(0, 500, 0)
                    });
                    game.Debris:AddItem(u476, 5);
                    local u477 = u421._maid:give(Instance.new("NumberValue"));
                    u477.Value = 1;
                    TweenService:Create(u477, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                        Value = 4
                    }):Play();
                    local u478 = CFrame.new(0, 0, 0) * CFrame.Angles(1.5707963267948966, -3.141592653589793, 0);
                    task.spawn(function() -- Line: 4684
                        -- upvalues: u476 (copy), Random_new_ret (ref), Value (copy), u478 (copy), u477 (copy), dtwait (ref)
                        local v479 = tick();

                        while tick() - v479 < 5 do
                            for _, child in pairs(u476:GetChildren()) do
                                if child.Name == "Clouds" then
                                    for _, child2 in pairs(child:GetChildren()) do
                                        if child2.Name:find("Cloud") then
                                            child2.Name = Random_new_ret:NextNumber(-2, -0.5);
                                        end;

                                        local CFrame2 = child2.CFrame;
                                        local CFrame_Angles = CFrame.Angles;
                                        local v480 = tonumber(child2.Name);
                                        child2.CFrame = CFrame2 * CFrame_Angles(0, math.rad(v480), 0);
                                    end;
                                end;
                            end;

                            if tick() - v479 < 3 then
                                for _, child in pairs(Value:GetChildren()) do
                                    if child:IsA("Model") and child.Name ~= "1" then
                                        local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart");

                                        if HumanoidRootPart2 then
                                            local _, _, _ = HumanoidRootPart2.RootJoint.C0:ToOrientation();
                                            HumanoidRootPart2.RootJoint.C0 = u478 * CFrame.new(Random_new_ret:NextNumber(-u477.Value, u477.Value), 0, 0);
                                        end;
                                    end;
                                end;
                            else
                                for _, child in pairs(Value:GetChildren()) do
                                    if child:IsA("Model") then
                                        local HumanoidRootPart2 = child:FindFirstChild("HumanoidRootPart");

                                        if HumanoidRootPart2 then
                                            HumanoidRootPart2.RootJoint.C0 = u478;
                                        end;
                                    end;
                                end;
                            end;

                            dtwait(0.01);
                        end;
                    end);
                    task.delay(2, function() -- Line: 4728
                        -- upvalues: TweenService (ref), u419 (ref), u421 (ref), Value (copy), QuickFX (ref), vfx (ref), Lib (ref), u423 (ref), Able2 (ref), u471 (copy), dtwait (ref), LifeScale2 (ref)
                        local u481 = true;
                        task.spawn(function() -- Line: 4180
                            -- upvalues: u481 (copy), TweenService (ref), u419 (ref)
                            if u481 then
                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                    Brightness = 0,
                                    Ambient = Color3.fromRGB(0, 0, 0),
                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                }):Play();
                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                    ClockTime = 0
                                }):Play();

                                return;
                            end;

                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                Brightness = u419.Brightness,
                                Ambient = u419.Ambient,
                                OutdoorAmbient = u419.OutdoorAmbient
                            }):Play();
                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                ClockTime = u419.ClockTime
                            }):Play();
                        end);
                        local v482 = u421._maid:give(Instance.new("PointLight"));
                        v482.Range = 5;
                        v482.Brightness = 5;
                        v482.Color = Color3.new(1, 0.411765, 0.305882);
                        v482.Parent = Value["1"].Torso;
                        local v483 = QuickFX({
                            FX = vfx.Particles2,
                            Maid = u421._maid,
                            Anchor = Lib.getTorsoCF(u423)
                        });
                        Able2({
                            On = true,
                            FX = v483
                        });
                        TweenService:Create(u471.PrimaryPart.Decal, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            Transparency = 1
                        }):Play();
                        dtwait(0.3);
                        u471:Destroy();
                        LifeScale2({
                            Scale = 0.5,
                            FX = v483
                        });

                        for _, descendant in pairs(v483:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Rate = descendant.Rate * 0.5;
                            end;
                        end;

                        dtwait(2.3);
                        Able2({
                            On = false,
                            FX = v483
                        });
                        v482:Destroy();
                    end);
                    local u484 = {
                        [u471.Inner] = {
                            Scale = u471.Inner.Mesh.Scale,
                            Size = u471.Inner.Size,
                            CFrame = u471.Inner.CFrame
                        },
                        [u471.Outer] = {
                            CFrame = u471.Outer.CFrame,
                            Scale = u471.Outer.Mesh.Scale,
                            Size = u471.Outer.Size
                        }
                    };
                    local u485 = u421._maid:give(Instance.new("NumberValue"));
                    u485.Value = 1;
                    u421._maid:give(u485.Changed:Connect(function() -- Line: 4760
                        -- upvalues: u484 (copy), u485 (copy)
                        for i, v in pairs(u484) do
                            if i.Parent then
                                i.Mesh.Scale = Vector3.new(v.Scale.X, v.Scale.Y * u485.Value, v.Scale.Z);
                                i.CFrame = v.CFrame * CFrame.new(0, i.Size.Y * 0.5, 0);
                            end;
                        end;
                    end));
                    u485.Value = 0.1;
                    TweenService:Create(u485, TweenInfo.new(9, Enum.EasingStyle.Sine), {
                        Value = 22
                    }):Play();

                    for _, child in pairs(u471:GetChildren()) do
                        child.Decal.Transparency = 1;
                        TweenService:Create(child.Decal, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                            Transparency = 0
                        }):Play();
                    end;

                    for i, _ in pairs(u484) do
                        task.spawn(function() -- Line: 4781
                            -- upvalues: i (copy), u471 (copy), dtwait (ref)
                            local Folder = i:FindFirstChild("Folder");
                            local Decal = i:FindFirstChild("Decal");

                            for i2 = 1, 10 do
                                if not u471:IsDescendantOf(game.Workspace) then
                                    break;
                                end;

                                local _ = i2;

                                for i3 = 1, #Folder:GetChildren() do
                                    local v486 = Folder:FindFirstChild((tostring(i3))) or Folder:GetChildren()[#Folder:GetChildren()];

                                    if v486 then
                                        Decal.Texture = v486.Texture;
                                    end;

                                    dtwait(0.01);
                                    local _ = i3;
                                end;
                            end;
                        end);
                    end;

                    game.Debris:AddItem(u471, 4.6);
                end;

                local function FinalPunch() -- Line: 4803
                    -- upvalues: vfx (copy), char (copy), dtwait (copy), TweenService (copy), RootPart (copy), QuickFX (copy), u421 (copy), Able2 (copy), PlayMesh2 (copy), EFP (copy), UFW (copy), PlayAttachment2 (copy), LifeScale2 (copy), PlayTween (copy)
                    local PunchFX = vfx.PunchFX;
                    local u487 = {};
                    task.spawn(function() -- Line: 4808
                        -- upvalues: u487 (copy), dtwait (ref)
                        local v488 = tick();

                        while tick() - v488 < 5 do
                            for _, v in pairs(u487) do
                                if v.Parent then
                                    for _, v2 in pairs(u487) do
                                        v2.OffsetStudsU = v2.OffsetStudsU + 0.3;
                                        v2.OffsetStudsV = v2.OffsetStudsV + 0.3;
                                    end;
                                end;
                            end;

                            dtwait(0.01);
                        end;
                    end);

                    local function u491(p489, p490) -- Line: 4824
                        -- upvalues: u487 (copy), TweenService (ref)
                        for _, descendant in pairs(p489:GetDescendants()) do
                            if descendant:IsA("Texture") then
                                table.insert(u487, descendant);
                                TweenService:Create(descendant, TweenInfo.new(p490, Enum.EasingStyle.Sine), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;
                    end;

                    local u492 = RootPart;

                    local function v515() -- Line: 4877
                        -- upvalues: u421 (ref), PunchFX (copy), PlayMesh2 (ref), u492 (copy), EFP (ref), UFW (ref), dtwait (ref), TweenService (ref), QuickFX (ref), PlayAttachment2 (ref), LifeScale2 (ref), u491 (copy), PlayTween (ref)
                        local v493 = u421._maid:give(PunchFX.Shard:Clone());
                        v493:ScaleTo(2);
                        PlayMesh2({
                            T = 0,
                            EndT = 0,
                            Model = v493,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -66) * CFrame.Angles(0, 1.5707963267948966, 0),
                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                        });
                        local v494 = u492.CFrame * CFrame.new(0, 0, -10) * CFrame.Angles(1.5707963267948966, 0, 0);
                        local v495 = u421._maid:give(PunchFX.StartThing:Clone());
                        v495:PivotTo(v494);
                        v495.Parent = EFP;
                        game.Debris:AddItem(v495, 2);
                        local v496 = u421._maid:give(PunchFX.EndThing:Clone());
                        v496:PivotTo(v494);
                        v496.Parent = EFP;
                        task.spawn(function() -- Line: 4895
                            -- upvalues: u421 (ref), UFW (ref), dtwait (ref)
                            u421.Impact1 = u421._maid:give(UFW:FindFirstChild("1"):Clone());
                            u421.Impact1.Parent = game.Lighting;
                            dtwait(0.07);
                            u421.Impact1:Destroy();
                            u421.Impact2 = u421._maid:give(UFW:FindFirstChild("2"):Clone());
                            u421.Impact2.Parent = game.Lighting;
                            dtwait(0.07);
                            u421.Impact2:Destroy();
                        end);

                        for _, child in pairs(v495:GetChildren()) do
                            local v497 = v496:FindFirstChild(child.Name);

                            if v497 then
                                TweenService:Create(child, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                    Size = v497.Size,
                                    CFrame = v497.CFrame
                                }):Play();
                            end;
                        end;

                        game.Debris:AddItem(v495, 0.05);
                        local v498 = QuickFX({
                            FX = PunchFX.groundsmoke,
                            Anchor = u492.CFrame * CFrame.new(0, -u492.Size.Y * 1.5, 0) * CFrame.Angles(0, 3.141592653589793, 0),
                            Maid = u421._maid
                        });
                        PlayAttachment2(v498);
                        v498:ScaleTo(2);
                        LifeScale2({
                            Scale = 2,
                            FX = v498
                        });
                        LifeScale2({
                            Scale = 0.2,
                            FX = v498.PrimaryPart.emitLeft
                        });
                        LifeScale2({
                            Scale = 0.2,
                            FX = v498.PrimaryPart.emitRight
                        });
                        task.spawn(function() -- Line: 4926
                            -- upvalues: QuickFX (ref), PunchFX (ref), u492 (ref), u421 (ref), LifeScale2 (ref), PlayAttachment2 (ref), dtwait (ref)
                            for i = 1, 3 do
                                local v499 = QuickFX({
                                    FX = PunchFX.Wind,
                                    Anchor = u492.CFrame * CFrame.new(0, -u492.Size.Y * 1.5, 10) * CFrame.Angles(0, 0, 0),
                                    Maid = u421._maid
                                });
                                v499:ScaleTo(i * 2);
                                LifeScale2({
                                    FX = v499,
                                    Scale = i * 0.8 * 0.5
                                });
                                PlayAttachment2(v499);
                                dtwait(0.05);
                                local _ = i;
                            end;
                        end);
                        local v500 = u421._maid:give(PunchFX.ohyea:Clone());
                        v500:ScaleTo(8);
                        PlayMesh2({
                            T = 0,
                            Model = v500,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(0, -1.5707963267948966, 0),
                            Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                        });
                        local v501 = PunchFX.Next:Clone();
                        v501:ScaleTo(4);
                        PlayMesh2({
                            T = 0,
                            Model = v501,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(0, 1.5707963267948966, 0),
                            Info = TweenInfo.new(4, Enum.EasingStyle.Exponential)
                        });
                        local v502 = PunchFX.BallThing:Clone();
                        v502:ScaleTo(4);
                        PlayMesh2({
                            Model = v502,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -20) * CFrame.Angles(0, 0, 0),
                            Info = TweenInfo.new(3, Enum.EasingStyle.Exponential)
                        });
                        u491(v502, 1);
                        task.spawn(function() -- Line: 4951
                            -- upvalues: PunchFX (ref), PlayMesh2 (ref), u492 (ref), dtwait (ref)
                            for i = 1, 3 do
                                local v503 = PunchFX.Test:Clone();
                                v503:ScaleTo(8 - i * 0.7);
                                PlayMesh2({
                                    T = 0.3,
                                    Model = v503,
                                    Anchor = u492.CFrame * CFrame.new(0, 0, i * -10 * 2) * CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0),
                                    Info = TweenInfo.new(i * 0.4, Enum.EasingStyle.Exponential)
                                });
                                dtwait(0.05);
                                local _ = i;
                            end;
                        end);
                        local v504 = QuickFX({
                            FX = PunchFX.PunchBig,
                            Maid = u421._maid,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -100)
                        });
                        v504:ScaleTo(1.4);
                        LifeScale2({
                            Scale = 0.4,
                            FX = v504
                        });
                        PlayAttachment2(v504);
                        local v505 = QuickFX({
                            FX = PunchFX.ParticlesEnd,
                            Anchor = u492.CFrame * CFrame.new(0, 5, 30),
                            Maid = u421._maid
                        });
                        v505:ScaleTo(2);
                        LifeScale2({
                            Scale = 2,
                            FX = v505
                        });
                        PlayAttachment2(v505);
                        local v506 = QuickFX({
                            FX = PunchFX.Emit,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -100),
                            Maid = u421._maid
                        });
                        v506:ScaleTo(1.4);
                        LifeScale2({
                            Scale = 2,
                            FX = v506
                        });

                        for _, descendant in pairs(v506:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant:SetAttribute("EmitCount", descendant:GetAttribute("EmitCount") * 0.5);
                            end;
                        end;

                        PlayAttachment2(v506);
                        local v507 = QuickFX({
                            FX = PunchFX.Beam,
                            Maid = u421._maid,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -240)
                        });
                        v507:ScaleTo(1.4);

                        for _, descendant in pairs(v507:GetDescendants()) do
                            if descendant.Name:find("Far") then
                                local CFrame2 = descendant.CFrame;
                                local v508, v509, v510 = CFrame2:ToOrientation();
                                descendant.CFrame = CFrame.new(0, 0, -descendant.CFrame.Position.Z) * CFrame.Angles(v508, v509, v510);
                                TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                    CFrame = CFrame2
                                }):Play();
                            elseif descendant:IsA("Beam") then
                                TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0
                                }):Play();
                                PlayTween(descendant, {
                                    Time = 2,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 2);
                            end;
                        end;

                        local v511 = QuickFX({
                            FX = PunchFX.NewBeams,
                            Maid = u421._maid,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -44) * CFrame.Angles(0, 0, -0.5235987755982988)
                        });
                        v511:ScaleTo(4);
                        dtwait(0.5);

                        for _, descendant in pairs(v511:GetDescendants()) do
                            if descendant.Name:find("Far") then
                                local CFrame2 = descendant.CFrame;
                                local v512, v513, v514 = CFrame2:ToOrientation();
                                descendant.CFrame = CFrame.new(0, 0, -descendant.CFrame.Position.Z) * CFrame.Angles(v512, v513, v514);
                                TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                    CFrame = CFrame2
                                }):Play();
                            elseif descendant:IsA("Beam") then
                                TweenService:Create(descendant, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                    TextureSpeed = 0
                                }):Play();
                                PlayTween(descendant, {
                                    Time = 2,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 2);
                            end;
                        end;

                        dtwait(1);
                    end;

                    (function() -- Line: 4837, Name: Start
                        -- upvalues: u492 (copy), QuickFX (ref), PunchFX (copy), u421 (ref), Able2 (ref), PlayMesh2 (ref), u491 (copy)
                        local _ = u492.CFrame * CFrame.new(0, -u492.Size.Y * 1.5, 0);
                        local v516 = QuickFX({
                            FX = PunchFX.Charge,
                            Maid = u421._maid,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -3)
                        });
                        v516:ScaleTo(3);
                        Able2({
                            On = true,
                            FX = v516
                        });

                        for _, descendant in pairs(v516:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Rate = descendant.Rate * 5;
                            end;
                        end;

                        game.Debris:AddItem(v516, 0.15);
                        local u517 = QuickFX({
                            FX = PunchFX.EnabledPunch,
                            Maid = u421._maid,
                            Anchor = u492.CFrame * CFrame.new(0, 0, -60)
                        });
                        u517:ScaleTo(4);
                        Able2({
                            On = true,
                            FX = u517
                        });
                        task.delay(0.25, function() -- Line: 4863
                            -- upvalues: Able2 (ref), u517 (copy)
                            Able2({
                                On = false,
                                FX = u517
                            });
                        end);
                        local v518 = PunchFX.Flash:Clone();
                        v518:ScaleTo(4);
                        PlayMesh2({
                            Model = v518,
                            Anchor = u492.CFrame * CFrame.new(0, 0, 40) * CFrame.Angles(0, 0, 0),
                            Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                        });
                        u491(v518, 0.5);
                        game.Debris:AddItem(v518, 0.15);
                    end)();

                    if char == game.Players.LocalPlayer.Character then
                        local u519;

                        if math.random(1, 100) == 40 then
                            u519 = Instance.new("ImageLabel");
                            u519.Parent = game.Players.LocalPlayer.PlayerGui.ScreenGui;
                            u519.Image = "rbxassetid://133672115348464";
                            u519.Size = UDim2.new(0, 0, 0, 1);
                            u519.ImageTransparency = 0;
                        else
                            u519 = nil;
                        end;

                        dtwait(0.15);
                        task.delay(0.05, function() -- Line: 5046
                            -- upvalues: u519 (ref)
                            if u519 and u519.Parent then
                                u519.Size = UDim2.new(1, 0, 1, 0);
                                game.Debris:AddItem(u519, 0.035);
                            end;
                        end);
                    end;

                    v515();
                end;

                for i, v in {
                    [0.9] = function() -- Line: 5060
                        -- upvalues: u414 (copy), ColorCorrectionEffect (copy), u415 (copy), u416 (copy), u413 (copy), u418 (copy), TekrinnDialogue (copy), char (copy), u389 (copy)
                        u414:Destroy();
                        ColorCorrectionEffect:Destroy();
                        u415:Destroy();
                        u416:Destroy();
                        u413.Vignette.Visible = false;
                        u418.Floor.Decal.Transparency = 0;
                        u418.Wall2.Decal.Transparency = 0;
                        u418.light.SpotLight.Enabled = true;
                        u418.light.SurfaceLight.Enabled = true;
                        u418.light2.SpotLight.Enabled = false;

                        for _, descendant in u418["beams on floor"]:GetDescendants() do
                            if descendant:IsA("Beam") then
                                descendant.Enabled = true;
                            end;
                        end;

                        TekrinnDialogue.Speak(char, u389[2]);
                    end,

                    [2.483] = function() -- Line: 5077
                        -- upvalues: u418 (copy), RunService (copy), u388 (copy), impactFrame (copy), u412 (copy)
                        u418.Floor.Decal.Transparency = 1;
                        u418.Wall2:Destroy();
                        u418["beams on floor"]:Destroy();
                        u418.light:Destroy();
                        u418.light2:Destroy();
                        u418.BG.Transparency = 1;
                        game.Lighting.ClockTime = 14.5;
                        game.Lighting.EnvironmentDiffuseScale = 1;
                        u418.Floor2.floorspeed.runrunrun.Enabled = true;
                        u418.Floor2.floorspeed.runrunrun2.Enabled = true;
                        u418.Floor2.Lines["12"].Enabled = true;
                        u418.UFWSkyroom.Transparency = 0;
                        u418.UFWSkyroom.Size = Vector3.new(400, 400, 400);
                        local u520 = nil;
                        u520 = RunService.Stepped:Connect(function() -- Line: 5089
                            -- upvalues: u418 (ref), u520 (ref)
                            if u418.Parent and u418:FindFirstChild("UFWSkyroom") then
                                u418.UFWSkyroom.Position = workspace.CurrentCamera.CFrame.Position;

                                return;
                            end;

                            u520:Disconnect();
                        end);
                        table.insert(u388, u520);

                        for _, child in u418.Bem.beams:GetChildren() do
                            child.Enabled = true;
                        end;

                        for _, child in u418.UFWSkyroom:GetChildren() do
                            if child:IsA("ParticleEmitter") then
                                child.Enabled = true;
                            else
                                child.Transparency = 0;
                            end;
                        end;

                        impactFrame(u412, 3, 10, 0.04);
                        local BloomEffect = Instance.new("BloomEffect");
                        BloomEffect.Intensity = 0.5;
                        BloomEffect.Size = 56;
                        BloomEffect.Threshold = 0.75;
                        BloomEffect.Parent = game.Lighting;
                        table.insert(u388, BloomEffect);
                    end,

                    [4.033] = function() -- Line: 5106
                        -- upvalues: u418 (copy), smartEmit (ref), u404 (ref), UFW (copy)
                        u418.Bem:Destroy();

                        for _, child in u418.Floor2.Lines2:GetChildren() do
                            child.Enabled = true;
                        end;

                        task.delay(0.167, function() -- Line: 5109
                            -- upvalues: smartEmit (ref), u418 (ref)
                            smartEmit(u418.Floor.Foot1.ToonLightning1, 1);
                            task.wait(0.367);
                            smartEmit(u418.Floor.Foot2.ToonLightning1, 1);
                        end);

                        for _, child in u404:GetChildren() do
                            if child:IsA("BasePart") then
                                UFW.Aura:Clone().Parent = child;
                            end;
                        end;
                    end,

                    [5.55] = function() -- Line: 5122
                        -- upvalues: impactFrame (copy), u412 (copy)
                        impactFrame(u412, 11, 23, 0.03);
                    end,

                    [7.15] = function() -- Line: 5126
                        -- upvalues: u418 (copy)
                        u418.Floor2.floorspeed.runrunrun.Enabled = false;
                        u418.Floor2.floorspeed.runrunrun2.Enabled = false;
                        u418.Floor2.Lines["12"].Enabled = false;

                        for _, child in u418.Floor2.Lines2:GetChildren() do
                            child.Enabled = false;
                        end;
                    end,

                    [8.2] = function() -- Line: 5135
                        -- upvalues: PunchEvent (copy), UFW (copy), u404 (ref), smartEmit (ref), u418 (copy)
                        task.spawn(PunchEvent);

                        for _, child in UFW.FistSmear:GetChildren() do
                            local u521 = child:Clone();
                            u521.Parent = u404["Right Arm"];
                            task.delay(1, function() -- Line: 5143
                                -- upvalues: u521 (copy)
                                u521:Destroy();
                            end);
                        end;

                        task.wait(0.1);
                        smartEmit(u418.Floor2.wave.ToonLightning1, 1);
                        smartEmit(u418.Floor2.wave.ToonLightning12, 1);
                    end,

                    [8.85] = function() -- Line: 5152
                        -- upvalues: PunchCloseEvent (copy)
                        task.spawn(PunchCloseEvent);
                    end,

                    [9.2] = function() -- Line: 5159
                        -- upvalues: u418 (copy), u404 (ref), UFW (copy)
                        u418.BG.Transparency = 0;
                        u418.BG.Color = Color3.new(0, 0, 0);
                        u418.UFWSkyroom:Destroy();
                        u418.KJWallBreak["1"].Transparency = 0;
                        game.Lighting.EnvironmentDiffuseScale = 0;
                        local v522 = u404:Clone();
                        v522.HumanoidRootPart.Anchored = true;
                        v522.PrimaryPart = v522.HumanoidRootPart;
                        v522:SetPrimaryPartCFrame(u404.HumanoidRootPart.CFrame * CFrame.new(0, 0, -5) * CFrame.Angles(0, 3.141592653589793, 0));
                        v522.Parent = game.Workspace;

                        for _, descendant in pairs(v522:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.Transparency = 0.55;
                            end;
                        end;

                        local v523 = v522.Humanoid:LoadAnimation(UFW.Mirror);
                        v523:Play();
                        v523.TimePosition = 12.25;
                        game.Debris:AddItem(v522, 2);
                    end,

                    [9.5] = function() -- Line: 5181
                        -- upvalues: WallEvent (copy)
                        task.spawn(WallEvent);
                    end,

                    [9.867] = function() -- Line: 5185
                        -- upvalues: u418 (copy), smartEmit (ref), u413 (copy), TweenService (copy), impactFrame (copy), u412 (copy)
                        for _, child in u418.Gura.Slamy:GetChildren() do
                            smartEmit(child, child:GetAttribute("EmitCount"));
                        end;

                        task.spawn(function() -- Line: 5192
                            -- upvalues: u413 (ref), TweenService (ref), impactFrame (ref), u412 (ref)
                            u413.Flexworks.Visible = true;
                            TweenService:Create(u413.Flexworks, TweenInfo.new(0.1, Enum.EasingStyle.Exponential), {
                                Size = UDim2.new(1.4, 0, 0.8, 0)
                            }):Play();
                            TweenService:Create(u413.Flexworks, TweenInfo.new(0.6, Enum.EasingStyle.Elastic), {
                                Position = UDim2.new(0.5, 0, 0.5, 0)
                            }):Play();
                            impactFrame(u412, 24, 25, 0.03);
                        end);
                        u418.KJWallBreak["3"].Transparency = 0;
                        local ColorCorrectionEffect2 = Instance.new("ColorCorrectionEffect");
                        ColorCorrectionEffect2.Brightness = 0.75;
                        ColorCorrectionEffect2.TintColor = Color3.fromRGB(5, 240, 255);
                        ColorCorrectionEffect2.Parent = game.Lighting;
                        TweenService:Create(ColorCorrectionEffect2, TweenInfo.new(1), {
                            Brightness = 0,
                            TintColor = Color3.new(1, 1, 1)
                        }):Play();
                        task.wait(1);
                        ColorCorrectionEffect2:Destroy();
                    end,

                    [11] = function() -- Line: 5211
                        -- upvalues: TweenService (copy), u419 (copy), u418 (copy), u421 (copy), UFW (copy), u404 (ref), EFP (copy), UFW (copy), SwapEvent (copy)
                        local u524 = false;
                        task.spawn(function() -- Line: 4180
                            -- upvalues: u524 (copy), TweenService (ref), u419 (ref)
                            if u524 then
                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                    Brightness = 0,
                                    Ambient = Color3.fromRGB(0, 0, 0),
                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                }):Play();
                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                    ClockTime = 0
                                }):Play();

                                return;
                            end;

                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                Brightness = u419.Brightness,
                                Ambient = u419.Ambient,
                                OutdoorAmbient = u419.OutdoorAmbient
                            }):Play();
                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                ClockTime = u419.ClockTime
                            }):Play();
                        end);
                        u418.KJWallBreak:Destroy();
                        local v525 = u421._maid:give(UFW.RB:Clone());
                        v525:SetPrimaryPartCFrame(u404.HumanoidRootPart.CFrame * CFrame.new(0.2122097611427307, -0.04167747497558594, -4.24620246887207));
                        v525.Parent = EFP;
                        local v526 = v525.AnimationController:LoadAnimation(UFW.GlassBreak);
                        v526:Play(0);
                        v526:Stop(0);
                        v526:Play();
                        game.Debris:AddItem(v525, 3);
                        task.spawn(SwapEvent);
                    end,

                    [11.9] = function() -- Line: 5237
                        -- upvalues: ZoomEvent (copy)
                        task.spawn(ZoomEvent);
                    end,

                    [12.3] = function() -- Line: 5242
                        -- upvalues: u421 (copy), UFW (copy), dtwait (copy), TweenService (copy)
                        local v527 = u421._maid:give(UFW.Fade:Clone());
                        v527.Parent = game.Players.LocalPlayer.PlayerGui;
                        dtwait(0.05);
                        TweenService:Create(v527.Fade, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            BackgroundTransparency = 1
                        }):Play();
                    end,

                    [12.83] = function() -- Line: 5250
                        -- upvalues: StarSpace (copy)
                        task.spawn(StarSpace);
                    end,

                    [18.1] = function() -- Line: 5254
                        -- upvalues: u404 (ref), HyperEvent (copy)
                        local v528 = {};

                        for _, descendant in pairs(u404:GetDescendants()) do
                            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                                v528[descendant] = descendant.Transparency;
                                descendant.Transparency = 1;
                            elseif descendant:IsA("ParticleEmitter") and descendant.Name == "Aura" then
                                descendant.Enabled = false;
                            end;
                        end;

                        task.spawn(HyperEvent);
                        task.wait(5);

                        for i, v in pairs(v528) do
                            i.Transparency = v;
                        end;
                    end,

                    [23] = function() -- Line: 5279
                        -- upvalues: TweenService (copy), u419 (copy), u388 (copy), RootPart (copy)
                        local u529 = false;
                        task.spawn(function() -- Line: 4180
                            -- upvalues: u529 (copy), TweenService (ref), u419 (ref)
                            if u529 then
                                TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                    Brightness = 0,
                                    Ambient = Color3.fromRGB(0, 0, 0),
                                    OutdoorAmbient = Color3.fromRGB(25, 25, 25)
                                }):Play();
                                TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                    ClockTime = 0
                                }):Play();

                                return;
                            end;

                            TweenService:Create(game.Lighting, TweenInfo.new(1.827, Enum.EasingStyle.Quad), {
                                Brightness = u419.Brightness,
                                Ambient = u419.Ambient,
                                OutdoorAmbient = u419.OutdoorAmbient
                            }):Play();
                            TweenService:Create(game.Lighting, TweenInfo.new(0.65, Enum.EasingStyle.Quad), {
                                ClockTime = u419.ClockTime
                            }):Play();
                        end);

                        for _, v in u388 do
                            if typeof(v) == "RBXScriptConnection" then
                                v:Disconnect();
                            else
                                v:Destroy();
                            end;
                        end;

                        game.Workspace.CurrentCamera.CFrame = RootPart.CFrame * CFrame.new(0, 3, 15);
                        game.Workspace.CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                    end,

                    [23.035] = function() -- Line: 5310
                        -- upvalues: u388 (copy), u421 (copy), Shared (ref)
                        local _ = workspace.CurrentCamera.CFrame;
                        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
                        workspace.CurrentCamera.FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70;
                        task.delay(1, function() -- Line: 5321
                            -- upvalues: u388 (ref), u421 (ref)
                            for _, v in u388 do
                                if typeof(v) == "RBXScriptConnection" then
                                    v:Disconnect();
                                else
                                    v:Destroy();
                                end;
                            end;

                            u421._maid:doCleaning();
                            task.wait(0.4);
                            shared.SetCore(true);
                            shared.BackpackVisibility(true, true);
                        end);
                        Shared.repfire({
                            Effect = "Camshake",
                            Intensity = 40,
                            Last = 5
                        });
                    end
                } do
                    task.delay(i, v);
                end;

                return CONTINUE;
            end,

            TurretShot = function(u530, p531, p532, p533) -- Line: 5352, Name: TurretShot
                -- upvalues: smartEmit (copy), rnum (copy), CONTINUE (copy)
                local Turret = u530.Turret;
                local v534 = { u530.a, u530.b };
                local TurretStuff = game.ReplicatedStorage.Resources.TurretStuff;

                local function emit(p535, p536) -- Line: 5364
                    -- upvalues: smartEmit (ref)
                    for _, child in pairs(p535:GetChildren()) do
                        if p536 then
                            smartEmit(child, child:GetAttribute("EmitCount"));
                        elseif not child.Enabled then
                            child.Enabled = true;
                            child.Rate = child.Rate / 2;
                        end;
                    end;
                end;

                local v537 = {};

                for _, v in pairs(v534) do
                    if v:FindFirstChild("FireAttachment") then
                        table.insert(v537, v:FindFirstChild("FireAttachment"));
                    else
                        local v538 = TurretStuff.FireAttachment:Clone();
                        v538.Parent = v;
                        table.insert(v537, v538);
                    end;
                end;

                for _, v in pairs(v537) do
                    local u539 = v;

                    for _, child in pairs(v:GetChildren()) do
                        if not child.Enabled then
                            child.Enabled = true;
                            child.Rate = child.Rate / 2;
                        end;
                    end;

                    if not u539:GetAttribute("islooping") then
                        spawn(function() -- Line: 5398
                            -- upvalues: u539 (copy), Turret (copy)
                            u539:SetAttribute("islooping", true);
                            local v540 = tick();

                            while task.wait() and (u539 and (u539.Parent and tick() - v540 <= 20)) do
                                local Attribute = Turret:GetAttribute("pos");

                                if Attribute then
                                    u539.WorldCFrame = CFrame.new(u539.WorldPosition, require(game.ReplicatedStorage.Destruction).RideMap({ Attribute })[1]);
                                end;
                            end;

                            if u539 then
                                u539:SetAttribute("islooping", nil);
                            end;
                        end);
                    end;
                end;

                local OverlapParams_new_ret = OverlapParams.new();
                OverlapParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                OverlapParams_new_ret.FilterDescendantsInstances = { workspace.Map, workspace.Built, workspace.Live };
                local deletetime = u530.deletetime;

                for _, v in pairs(v534) do
                    local u541 = TurretStuff.Parent.TurretBullet:Clone();
                    u541.Anchored = true;
                    u541.CanCollide = false;
                    u541.CanTouch = false;
                    u541.CanQuery = false;
                    u541.Material = Enum.Material.Neon;
                    u541.Color = Color3.fromRGB(255, 115, 0);
                    local v542 = rnum(2, 3);
                    u541.Size = Vector3.new(v542, 0.075, 0.075);
                    local u545 = u541:GetPropertyChangedSignal("CFrame"):Connect(function() -- Line: 5437
                        -- upvalues: u541 (copy), OverlapParams_new_ret (copy), u530 (copy), smartEmit (ref)
                        local PartsInPart = workspace:GetPartsInPart(u541, OverlapParams_new_ret);
                        local _ = u530.character;

                        if #PartsInPart > 0 then
                            u541:Destroy();
                            local v543 = game.ReplicatedStorage.Resources.TurretWallHit:Clone();
                            game.Debris:AddItem(v543, 1);
                            v543.Parent = workspace.Thrown;
                            v543.CFrame = u541.CFrame;
                            local v544 = v543:FindFirstChildOfClass("Attachment");

                            for _, child in pairs(v544:GetChildren()) do
                                smartEmit(child, child:GetAttribute("EmitCount"));
                            end;
                        end;
                    end);
                    task.delay(2, function() -- Line: 5450
                        -- upvalues: u545 (ref)
                        if u545 then
                            return u545:Disconnect();
                        end;
                    end);
                    u541.CFrame = v.CFrame * CFrame.new(1, 0, 0);
                    local CFrame2 = u541.CFrame;
                    local CFrame_Angles = CFrame.Angles;
                    local v546 = Random.new():NextNumber(-1, 1) * 7;
                    local math_rad_ret = math.rad(v546);
                    local v547 = Random.new():NextNumber(-1, 1) * 7;
                    local math_rad_ret2 = math.rad(v547);
                    local v548 = Random.new():NextNumber(-1, 1) * 7;
                    u541.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v548)));
                    u541.Parent = workspace.Thrown;
                    game:GetService("Debris"):AddItem(u541, 1);
                    local v549 = u541.Position + u541.CFrame.rightVector * (u541.Position - u530.endpos).Magnitude;
                    game:GetService("TweenService"):Create(u541, TweenInfo.new(deletetime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Position = v549
                    }):Play();
                    task.delay(deletetime - Random.new():NextNumber(0.015, 0.035), function() -- Line: 5465
                        -- upvalues: u541 (copy)
                        if u541 and u541.Parent then
                            u541:Destroy();
                        end;
                    end);
                end;

                return CONTINUE;
            end,

            MeleeEffectCustom = function(p550, p551, p552, p553) -- Line: 5477, Name: MeleeEffectCustom
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local Char = p550.Char;
                local MeleeEffects = Char:FindFirstChild("MeleeEffects");

                if MeleeEffects then
                    local Part = game.ReplicatedStorage.Resources.MeleeEffects[tostring(MeleeEffects.Value)].Real.Part;
                    local Victim = p550.Victim;
                    local v554 = Victim.HumanoidRootPart:FindFirstChild("StrongMoneCustom") or Part.StrongMoneCustom:Clone();
                    v554.Parent = Victim.HumanoidRootPart;
                    v554.WorldCFrame = CFrame.new(Victim.HumanoidRootPart.Position, Char.PrimaryPart.Position);

                    for _, child in pairs(v554:GetChildren()) do
                        if not child:GetAttribute("Resized") then
                            child:SetAttribute("Resized", true);
                            shared.resizeparticle(child, 0.3);
                        end;

                        smartEmit(child, child:GetAttribute("EmitCount"));
                    end;
                end;

                return CONTINUE;
            end,

            HeadFirstFinisher = function(p555, p556, p557, p558) -- Line: 5505, Name: HeadFirstFinisher
                -- upvalues: emulateEnvironment (copy), PlayMesh (copy), LifeScale (copy), PlayAttachment (copy), Lib (copy), Able (copy), CONTINUE (copy)
                local v559 = {};
                local HeadFirstFinisher = game.ReplicatedStorage.Resources.HeadFirstFinisher;
                local _, u560 = emulateEnvironment(HeadFirstFinisher, v559, 10);
                local Char = p555.Char;
                local Victim = p555.Victim;
                local TweenService = game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                local PrimaryPart = Char.PrimaryPart;
                local Random_new_ret = Random.new();
                local library = require(game.ReplicatedStorage.library);
                local _ = library.Bezier;
                local QuickFX = library.QuickFX;
                local v599 = {
                    jump = function() -- Line: 5562
                        -- upvalues: QuickFX (copy), HeadFirstFinisher (copy), PrimaryPart (copy), u560 (copy), LifeScale (ref), PlayAttachment (ref), TweenService (copy), workspace_Thrown (copy), Lib (ref), Char (copy), Able (ref), task_wait (copy), PlayMesh (ref), Victim (copy), Random_new_ret (copy)
                        task.spawn(function() -- Line: 5563, Name: JumpEvent
                            -- upvalues: QuickFX (ref), HeadFirstFinisher (ref), PrimaryPart (ref), u560 (ref), LifeScale (ref), PlayAttachment (ref), TweenService (ref), workspace_Thrown (ref), Lib (ref), Char (ref), Able (ref), task_wait (ref), PlayMesh (ref)
                            local v561 = QuickFX({
                                FX = HeadFirstFinisher.jump,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0.17821836471557617, -1.313565731048584, 1.1105461120605469) * CFrame.Angles(-0.6622849106788635, 0, 0),
                                Maid = u560._maid
                            });
                            LifeScale({
                                Scale = 2,
                                FX = v561
                            });
                            PlayAttachment(v561);
                            PlayAttachment((QuickFX({
                                FX = HeadFirstFinisher.Launch,
                                Anchor = v561.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0),
                                Maid = u560._maid
                            })));
                            local u562 = u560._maid:give(HeadFirstFinisher.Crack:Clone());
                            u562:SetPrimaryPartCFrame(PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, 0));
                            u562:ScaleTo(0.01);
                            local u563 = u560._maid:give(Instance.new("NumberValue"));
                            u563.Value = u562:GetScale();
                            u560._maid:giveTask(u563.Changed:Connect(function() -- Line: 5580
                                -- upvalues: u562 (copy), u563 (copy)
                                u562:ScaleTo(u563.Value);
                            end));
                            TweenService:Create(u563, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {
                                Value = 0.8
                            }):Play();
                            u562.Parent = workspace_Thrown;
                            local u564 = QuickFX({
                                FX = HeadFirstFinisher.AirFollow,
                                Maid = u560._maid,
                                Anchor = CFrame.new(Lib.getTorsoCF(Char).Position, PrimaryPart.Position)
                            });
                            Able({
                                On = true,
                                FX = u564
                            });
                            local u565 = nil;
                            task.delay(0.05, function() -- Line: 5592
                                -- upvalues: QuickFX (ref), HeadFirstFinisher (ref), u560 (ref), Lib (ref), Char (ref), PlayAttachment (ref), task_wait (ref), u565 (ref)
                                PlayAttachment((QuickFX({
                                    FX = HeadFirstFinisher.FireAppear,
                                    Maid = u560._maid,
                                    Anchor = Lib.getTorsoCF(Char)
                                })));
                                task_wait(0.05);
                                u565 = true;
                            end);
                            task.spawn(function() -- Line: 5599
                                -- upvalues: u564 (copy), Lib (ref), Char (ref), u565 (ref), HeadFirstFinisher (ref), PlayMesh (ref), PrimaryPart (ref), task_wait (ref), Able (ref)
                                local v566 = tick();
                                local v567 = 0;

                                while tick() - v566 < 0.25 do
                                    v567 = v567 + 1;
                                    u564:SetPrimaryPartCFrame(Lib.getTorsoCF(Char) * CFrame.Angles(-0.6108652381980153, 0, 0));

                                    if v567 % 3 == 0 and u565 then
                                        local v568 = HeadFirstFinisher.Wave:Clone();
                                        v568:ScaleTo(1.3 - v567 * 0.05);
                                        PlayMesh({
                                            T = 0.2,
                                            Model = v568,
                                            Anchor = CFrame.new(Lib.getTorsoCF(Char).Position, PrimaryPart.Position) * CFrame.Angles(1.5707963267948966, 0, 0),
                                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                        });
                                        local v569 = HeadFirstFinisher.Ring:Clone();
                                        v569:ScaleTo(5.3 - v567 * 0.1);
                                        PlayMesh({
                                            T = 0,
                                            Model = v569,
                                            Anchor = CFrame.new(Lib.getTorsoCF(Char).Position, PrimaryPart.Position) * CFrame.Angles(0, -1.5707963267948966, 0),
                                            Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                        });
                                        local v570 = HeadFirstFinisher.UpTime2:Clone();
                                        v570:ScaleTo(2 - v567 * 0.02);
                                        PlayMesh({
                                            Model = v570,
                                            Anchor = CFrame.new(Lib.getTorsoCF(Char).Position, PrimaryPart.Position) * CFrame.Angles(0, 1.5707963267948966, 0),
                                            Info = TweenInfo.new(0.1, Enum.EasingStyle.Exponential)
                                        });
                                        game.Debris:AddItem(v570, 0.05);
                                    end;

                                    task_wait(0.01);
                                end;

                                Able({
                                    On = false,
                                    FX = u564
                                });
                            end);
                            task_wait(0.1);
                            TweenService:Create(u563, TweenInfo.new(3, Enum.EasingStyle.Sine), {
                                Value = 0.95
                            }):Play();
                            task_wait(0.5);

                            for _, descendant in pairs(u562:GetDescendants()) do
                                if descendant.Name == "Fire" then
                                    TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                        Transparency = 1
                                    }):Play();
                                else
                                    task.delay(0.3, function() -- Line: 5641
                                        -- upvalues: TweenService (ref), descendant (copy)
                                        TweenService:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                            Transparency = 1
                                        }):Play();
                                    end);
                                end;
                            end;
                        end);
                        local v571 = tick();

                        repeat
                            task.wait();
                        until (Char.Torso.Position - Victim.Torso.Position).Magnitude <= 5 or tick() - v571 >= 3;

                        if (Char.Torso.Position - Victim.Torso.Position).Magnitude <= 5 then
                            shared.sfx({
                                SoundId = "rbxassetid://97466761837618",
                                Volume = 10,
                                CFrame = Char.Torso.CFrame
                            }):Play();
                            task.spawn(function() -- Line: 5674, Name: ContactEvent
                                -- upvalues: QuickFX (ref), HeadFirstFinisher (ref), u560 (ref), Lib (ref), Char (ref), Able (ref), TweenService (ref), PrimaryPart (ref), task_wait (ref), PlayAttachment (ref), LifeScale (ref), PlayMesh (ref), Random_new_ret (ref)
                                local u572 = QuickFX({
                                    FX = HeadFirstFinisher.Firehold,
                                    Maid = u560._maid,
                                    Anchor = Lib.getTorsoCF(Char)
                                });
                                Able({
                                    On = true,
                                    FX = u572
                                });
                                u572:ScaleTo(0.1);
                                local u573 = u560._maid:give(Instance.new("NumberValue"));
                                u573.Value = u572:GetScale();
                                u560._maid:giveTask(u573.Changed:Connect(function() -- Line: 5683
                                    -- upvalues: u572 (copy), u573 (copy)
                                    u572:ScaleTo(u573.Value);
                                end));
                                TweenService:Create(u573, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                    Value = 3
                                }):Play();
                                task.spawn(function() -- Line: 5688
                                    -- upvalues: u572 (copy), Lib (ref), Char (ref), PrimaryPart (ref), task_wait (ref), Able (ref), QuickFX (ref), HeadFirstFinisher (ref), u560 (ref), PlayAttachment (ref), LifeScale (ref), PlayMesh (ref), Random_new_ret (ref)
                                    local v574 = tick();

                                    while tick() - v574 < 0.4 do
                                        u572:PivotTo(CFrame.new(Lib.getTorsoCF(Char).Position, PrimaryPart.Position) * CFrame.Angles(1.5707963267948966, 0, 0));
                                        task_wait(0.01);
                                    end;

                                    Able({
                                        On = false,
                                        FX = u572
                                    });
                                    task_wait(0.05);
                                    local v575 = QuickFX({
                                        FX = HeadFirstFinisher.PreStar,
                                        Maid = u560._maid,
                                        Anchor = Lib.getTorsoCF(Char)
                                    });
                                    v575:ScaleTo(2);
                                    PlayAttachment(v575);
                                    task_wait(0.1);
                                    local u576 = QuickFX({
                                        FX = HeadFirstFinisher.FireEmit,
                                        Maid = u560._maid,
                                        Anchor = u572.PrimaryPart.CFrame
                                    });
                                    u576:ScaleTo(2);
                                    LifeScale({
                                        Scale = 3,
                                        FX = u576
                                    });
                                    PlayAttachment(u576);
                                    task_wait(0.05);
                                    task.spawn(function() -- Line: 5710
                                        -- upvalues: QuickFX (ref), HeadFirstFinisher (ref), u560 (ref), Lib (ref), Char (ref), PrimaryPart (ref), Able (ref), PlayMesh (ref), task_wait (ref), Random_new_ret (ref), u576 (copy)
                                        local v577 = QuickFX({
                                            FX = HeadFirstFinisher.AirFollow,
                                            Maid = u560._maid,
                                            Anchor = CFrame.new(Lib.getTorsoCF(Char).Position, PrimaryPart.Position)
                                        });
                                        Able({
                                            On = true,
                                            FX = v577
                                        });
                                        local v578 = tick();
                                        local v579 = 0;

                                        while tick() - v578 < 0.1 do
                                            v579 = v579 + 1;
                                            v577:SetPrimaryPartCFrame(Lib.getTorsoCF(Char) * CFrame.Angles(-0.6108652381980153, 0, 0));

                                            if v579 % 3 == 0 then
                                                local v580 = HeadFirstFinisher.Wave:Clone();
                                                v580:ScaleTo(1.3 - v579 * 0.05);
                                                PlayMesh({
                                                    T = 0.2,
                                                    Model = v580,
                                                    Anchor = CFrame.new(Lib.getTorsoCF(Char).Position, PrimaryPart.Position) * CFrame.Angles(1.5707963267948966, 0, 0),
                                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                                });
                                                local v581 = HeadFirstFinisher.Ring:Clone();
                                                v581:ScaleTo(5.3 - v579 * 0.1);
                                                PlayMesh({
                                                    T = 0,
                                                    Model = v581,
                                                    Anchor = CFrame.new(Lib.getTorsoCF(Char).Position, PrimaryPart.Position) * CFrame.Angles(0, -1.5707963267948966, 0),
                                                    Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                                                });
                                            end;

                                            task_wait(0.03);
                                        end;

                                        Able({
                                            On = false,
                                            FX = v577
                                        });

                                        for i = 1, 7 do
                                            local v582 = HeadFirstFinisher.WindTime:Clone();
                                            v582:ScaleTo(Random_new_ret:NextNumber(0.45, 0.7) * 14);
                                            local v583 = {
                                                T = 0.9,
                                                Model = v582
                                            };
                                            local CFrame2 = u576.PrimaryPart.CFrame;
                                            local CFrame_Angles = CFrame.Angles;
                                            local v584 = Random_new_ret:NextNumber(-25, 25);
                                            local math_rad_ret = math.rad(v584);
                                            local v585 = Random_new_ret:NextNumber(0, 360);
                                            local math_rad_ret2 = math.rad(v585);
                                            local v586 = Random_new_ret:NextNumber(-25, 25);
                                            v583.Anchor = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v586)));
                                            v583.Info = TweenInfo.new(Random_new_ret:NextNumber(0.35, 0.73), Enum.EasingStyle.Sine);
                                            PlayMesh(v583);
                                            task_wait(0.03);
                                            local _ = i;
                                        end;
                                    end);
                                end);
                            end);
                        end;
                    end,

                    grab = function() -- Line: 5757
                        -- upvalues: Victim (copy), QuickFX (copy), HeadFirstFinisher (copy), u560 (copy), PrimaryPart (copy), PlayAttachment (ref)
                        shared.sfx({
                            SoundId = "rbxassetid://138008067671662",
                            Volume = 4,
                            Parent = Victim.Head
                        }):Play();
                        local v587 = QuickFX({
                            FX = HeadFirstFinisher.grab,
                            Maid = u560._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0.7, -2.5)
                        });
                        v587:ScaleTo(2);
                        PlayAttachment(v587);
                    end,

                    throw = function() -- Line: 5768
                        -- upvalues: QuickFX (copy), HeadFirstFinisher (copy), u560 (copy), PrimaryPart (copy), PlayAttachment (ref), PlayMesh (ref), Random_new_ret (copy), Lib (ref), Victim (copy), task_wait (copy), Able (ref), LifeScale (ref)
                        task.spawn(function() -- Line: 5769, Name: ThrowEvent
                            -- upvalues: QuickFX (ref), HeadFirstFinisher (ref), u560 (ref), PrimaryPart (ref), PlayAttachment (ref), PlayMesh (ref), Random_new_ret (ref), Lib (ref), Victim (ref), task_wait (ref), Able (ref), LifeScale (ref)
                            PlayAttachment((QuickFX({
                                FX = HeadFirstFinisher.throwsm,
                                Maid = u560._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                            })));
                            local v588 = QuickFX({
                                FX = HeadFirstFinisher.Throw,
                                Maid = u560._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0.17821836471557617, 4.361720085144043, -3.314889907836914) * CFrame.Angles(-0.6622849106788635, 0, 0)
                            });
                            v588:ScaleTo(4);
                            PlayAttachment(v588);
                            local v589 = HeadFirstFinisher.ThrowWind:Clone();
                            v589:ScaleTo(1);
                            PlayMesh({
                                EndT = 1,
                                Model = v589,
                                Anchor = PrimaryPart.CFrame * CFrame.new(9, 5, 0) * CFrame.Angles(-1.5707963267948966, 0, 1.5707963267948966),
                                Info = TweenInfo.new(0.2, Enum.EasingStyle.Sine)
                            });
                            task.spawn(function() -- Line: 5786
                                -- upvalues: HeadFirstFinisher (ref), Random_new_ret (ref), PlayMesh (ref), Lib (ref), Victim (ref), PrimaryPart (ref), task_wait (ref)
                                local v590 = tick();
                                local v591 = 0;

                                while tick() - v590 < 1 do
                                    v591 = v591 + 1;
                                    local v592 = HeadFirstFinisher.WindTime:Clone();
                                    v592:ScaleTo(Random_new_ret:NextNumber(0.45, 0.7) * 3);
                                    local v593 = {
                                        T = 0.9,
                                        Model = v592
                                    };
                                    local TorsoCF = Lib.getTorsoCF(Victim);
                                    local CFrame_Angles = CFrame.Angles;
                                    local v594 = Random_new_ret:NextNumber(-25, 25);
                                    local math_rad_ret = math.rad(v594);
                                    local v595 = Random_new_ret:NextNumber(0, 360);
                                    local math_rad_ret2 = math.rad(v595);
                                    local v596 = Random_new_ret:NextNumber(-25, 25);
                                    v593.Anchor = TorsoCF * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v596)));
                                    v593.Info = TweenInfo.new(Random_new_ret:NextNumber(0.15, 0.33), Enum.EasingStyle.Sine);
                                    PlayMesh(v593);

                                    if tick() - v590 > 0.2 and v591 % 7 == 0 then
                                        local v597 = HeadFirstFinisher.Wave:Clone();
                                        v597:ScaleTo(1.3 - v591 * 0.01);
                                        PlayMesh({
                                            T = 0.5,
                                            Model = v597,
                                            Anchor = CFrame.new(Lib.getTorsoCF(Victim).Position, PrimaryPart.Position) * CFrame.Angles(1.5707963267948966, 0, 0),
                                            Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
                                        });
                                    end;

                                    task_wait(0.02);
                                end;
                            end);
                            task_wait(1.2);
                            local v598 = QuickFX({
                                FX = HeadFirstFinisher.Charge,
                                Maid = u560._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0.4345073699951172, -2.5255279541015625, 1.3333439826965332)
                            });
                            Able({
                                On = true,
                                FX = v598
                            });
                            LifeScale({
                                Scale = 0.7,
                                FX = v598
                            });

                            for _, descendant in pairs(v598:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Rate = descendant.Rate * 2;
                                end;
                            end;

                            local _ = PrimaryPart.CFrame;
                            task_wait(0.5);
                            Able({
                                On = false,
                                FX = v598
                            });
                        end);
                    end
                };
                task.spawn(function() -- Line: 5527, Name: KickEvent
                    -- upvalues: PrimaryPart (copy), HeadFirstFinisher (copy), PlayMesh (ref), QuickFX (copy), u560 (copy), LifeScale (ref), PlayAttachment (ref), Random_new_ret (copy), task_wait (copy)
                    local v600 = PrimaryPart.CFrame * CFrame.new(0, -3, 5);
                    local v601 = HeadFirstFinisher.Kick:Clone();
                    v601:ScaleTo(2.5);
                    PlayMesh({
                        EndT = 0,
                        Model = v601,
                        Anchor = v600 * CFrame.new(0, 1, -2) * CFrame.Angles(2.443460952792061, 0, 0),
                        Info = TweenInfo.new(0.2, Enum.EasingStyle.Quad)
                    });
                    local v602 = HeadFirstFinisher.Ring:Clone();
                    v602:ScaleTo(1.5);
                    PlayMesh({
                        EndT = 1,
                        Model = v602,
                        Anchor = v601.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                        Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                    });
                    local v603 = HeadFirstFinisher.Ring:Clone();
                    v603:ScaleTo(0.5);
                    PlayMesh({
                        EndT = 1,
                        Model = v603,
                        Anchor = v601.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                        Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                    });
                    local v604 = HeadFirstFinisher.Shock:Clone();
                    v604:ScaleTo(1.5);
                    PlayMesh({
                        EndT = 1,
                        Model = v604,
                        Anchor = v601.PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
                        Info = TweenInfo.new(0.6, Enum.EasingStyle.Exponential)
                    });
                    local v605 = QuickFX({
                        FX = HeadFirstFinisher.idk,
                        Maid = u560._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, 1, -2) * CFrame.Angles(-0.7853981633974483, 0, 0)
                    });
                    LifeScale({
                        Scale = 1,
                        FX = v605
                    });
                    PlayAttachment(v605);

                    for i = 1, 5 do
                        local v606 = HeadFirstFinisher.WindTime:Clone();
                        v606:ScaleTo(Random_new_ret:NextNumber(0.45, 0.7) * 3);
                        local v607 = {
                            T = 0.75,
                            Model = v606
                        };
                        local CFrame2 = PrimaryPart.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v608 = Random_new_ret:NextNumber(-25, 25);
                        local math_rad_ret = math.rad(v608);
                        local v609 = Random_new_ret:NextNumber(0, 360);
                        local math_rad_ret2 = math.rad(v609);
                        local v610 = Random_new_ret:NextNumber(-25, 25);
                        v607.Anchor = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v610)));
                        v607.Info = TweenInfo.new(Random_new_ret:NextNumber(0.15, 0.33), Enum.EasingStyle.Sine);
                        PlayMesh(v607);
                        task_wait(0.05);
                        local _ = i;
                    end;
                end);
                local u611 = nil;

                for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. tostring(p555.AnimId) then
                        u611 = v;
                        break;
                    end;
                end;

                table.insert(v559, p557.Humanoid.AnimationPlayed:Connect(function(p612) -- Line: 5851
                    -- upvalues: u611 (ref)
                    if p612.Animation.AnimationId == "rbxassetid://130301810149072" then
                        u611 = p612;
                    end;
                end));

                if u611 then
                    for i, v in pairs(v599) do
                        local u613 = nil;
                        u613 = u611:GetMarkerReachedSignal(i):Connect(function() -- Line: 5859
                            -- upvalues: u613 (ref), v (copy)
                            u613:Disconnect();

                            return v();
                        end);
                        task.delay(10, function() -- Line: 5865
                            -- upvalues: u613 (ref)
                            if u613 then
                                return u613:Disconnect();
                            end;
                        end);
                    end;
                end;

                return CONTINUE;
            end
        };
    end)(),
    (function(...) -- Line: 5878
        local Parent = script.Parent.Parent;
        local Shared = require(Parent.Shared);
        local Lib = require(Parent.Lib);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local RNG = Shared.RNG;
        local smartEmit = Shared.smartEmit;
        local incam = Shared.incam;
        local PlayMesh = Shared.PlayMesh;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;
        local zombieFlashState = Shared.zombieFlashState;
        local v722 = {
            RobotSlam = function(p614, p615, p616, p617) -- Line: 5901, Name: RobotSlam
                -- upvalues: emulateEnvironment (copy), PlayAttachment (copy), PlayMesh (copy), Shared (copy), Able (copy), CONTINUE (copy)
                local RobotStuff = game.ReplicatedStorage.Resources.RobotStuff;
                local _, u618 = emulateEnvironment(RobotStuff, {}, 10);
                local _ = p614.Char;
                local Robot = p614.Robot;
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local PrimaryPart = Robot.PrimaryPart;
                Random.new();
                local library = require(game.ReplicatedStorage.library);
                local _ = library.Bezier;
                local QuickFX2 = library.QuickFX;

                local function GetRobotTorsoCF() -- Line: 5923
                    -- upvalues: Robot (copy)
                    local _, v619, _ = Robot.HumanoidRootPart.CFrame:ToOrientation();

                    return CFrame.new(Robot.UpperTorso.Position) * CFrame.Angles(0, v619, 0);
                end;

                task.spawn(function() -- Line: 5928, Name: SlamEvent
                    -- upvalues: QuickFX2 (copy), RobotStuff (copy), PrimaryPart (copy), u618 (copy), PlayAttachment (ref), PlayMesh (ref), task_wait (copy), Robot (copy), Shared (ref), Able (ref)
                    local u620 = QuickFX2({
                        FX = RobotStuff.Slam2,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, -8),
                        Maid = u618._maid
                    });
                    PlayAttachment(u620);
                    local v621 = QuickFX2({
                        FX = RobotStuff.throw,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 0.3, -8) * CFrame.Angles(1.5707963267948966, 0, 0),
                        Maid = u618._maid
                    });
                    v621:ScaleTo(1.2);
                    PlayAttachment(v621);
                    local v622 = RobotStuff.eeeew:Clone();
                    v622:ScaleTo(0.8);
                    PlayMesh({
                        Model = v622,
                        Anchor = u620.PrimaryPart.CFrame * CFrame.new(0, 1, 0) * CFrame.Angles(0, 0, 0),
                        Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                    });
                    task_wait(0.5);
                    local v623 = {};

                    for _, v in pairs({ Robot.LeftFoot, Robot.RightFoot }) do
                        local v624 = Shared.g_QuickWeldNew({
                            FX = RobotStuff.ArmCharge,
                            P = v,
                            C0 = CFrame.new(0, 1, 0),
                            Maid = u618._maid
                        });
                        v624:ScaleTo(2);
                        Able({
                            On = true,
                            FX = v624
                        });
                        table.insert(v623, v624);
                    end;

                    task_wait(0.6);
                    local v625 = {
                        FX = RobotStuff.Hop,
                        Maid = u618._maid
                    };
                    local _, v626, _ = Robot.HumanoidRootPart.CFrame:ToOrientation();
                    v625.Anchor = CFrame.new(Robot.UpperTorso.Position) * CFrame.Angles(0, v626, 0) * CFrame.new(0, -Robot.PrimaryPart.Size.Y * 1.5, -0.125) * CFrame.Angles(-0.08726646259971647, 0, 0);
                    local v627 = QuickFX2(v625);
                    v627:ScaleTo(0.7);
                    PlayAttachment(v627);

                    for _, v in pairs(v623) do
                        Able({
                            On = false,
                            FX = v
                        });
                    end;

                    task.delay(0.05, function() -- Line: 5959
                        -- upvalues: RobotStuff (ref), PlayMesh (ref), u620 (copy), task_wait (ref)
                        local v628 = RobotStuff.Wind:Clone();
                        v628:ScaleTo(1.5);
                        PlayMesh({
                            Model = v628,
                            Anchor = u620.PrimaryPart.CFrame * CFrame.new(0, 1, -4) * CFrame.Angles(-0.08726646259971647, 0, 3.141592653589793),
                            Info = TweenInfo.new(1.5, Enum.EasingStyle.Exponential)
                        });
                        task_wait(0.05);
                        local v629 = RobotStuff.Uh:Clone();
                        v629:ScaleTo(2.5);
                        PlayMesh({
                            Model = v629,
                            Anchor = u620.PrimaryPart.CFrame * CFrame.new(0, 1, -4) * CFrame.Angles(-0.08726646259971647, 0, -1.5707963267948966),
                            Info = TweenInfo.new(1, Enum.EasingStyle.Exponential)
                        });
                    end);
                end);

                return CONTINUE;
            end,

            RobotGrab = function(p630, p631, p632, p633) -- Line: 5981, Name: RobotGrab
                -- upvalues: emulateEnvironment (copy), PlayAttachment (copy), CONTINUE (copy)
                local RobotStuff = game.ReplicatedStorage.Resources.RobotStuff;
                local _, u634 = emulateEnvironment(RobotStuff, {}, 10);
                local Char = p630.Char;
                local Robot = p630.Robot;
                local _ = p630.Victim;
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local PrimaryPart = Char.PrimaryPart;
                Random.new();
                local library = require(game.ReplicatedStorage.library);
                local _ = library.Bezier;
                local QuickFX2 = library.QuickFX;

                local function _() -- Line: 6004
                    -- upvalues: Robot (copy)
                    local _, v635, _ = Robot.HumanoidRootPart.CFrame:ToOrientation();

                    return CFrame.new(Robot.UpperTorso.Position) * CFrame.Angles(0, v635, 0);
                end;

                task.spawn(function() -- Line: 6009, Name: FirstEvent
                    -- upvalues: task_wait (copy), QuickFX2 (copy), RobotStuff (copy), PrimaryPart (copy), u634 (copy), PlayAttachment (ref)
                    task_wait(0.7);
                    PlayAttachment((QuickFX2({
                        FX = RobotStuff.Slam,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.3, -7),
                        Maid = u634._maid
                    })));
                end);

                return CONTINUE;
            end,

            KjCounter = function(p636, p637, p638, p639) -- Line: 6030, Name: KjCounter
                -- upvalues: emulateEnvironment (copy), incam (copy), QuickFX (copy), Able (copy), PlayMesh (copy), PlayAttachment (copy), LifeScale (copy), CONTINUE (copy)
                local KJThrow = game.ReplicatedStorage.Resources.KJThrow;
                local _, u640 = emulateEnvironment(KJThrow, {}, 10);
                local Char = p636.Char;
                local _ = p636.Victim;
                game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local PrimaryPart = Char.PrimaryPart;
                Random.new();

                if p636.Spin then
                    task.spawn(function() -- Line: 6049, Name: SpinEvent
                        -- upvalues: incam (ref), PrimaryPart (copy), task_wait (copy), QuickFX (ref), KJThrow (copy), u640 (copy), Able (ref), PlayMesh (ref), PlayAttachment (ref)
                        local u641 = incam(PrimaryPart.Position);
                        local u642 = {};
                        local u643 = -5;
                        task.spawn(function() -- Line: 6056
                            -- upvalues: u641 (copy), u642 (copy), u643 (ref), PrimaryPart (ref), task_wait (ref)
                            if not u641 then
                                return;
                            end;

                            local v644 = tick();

                            while tick() - v644 < 4 do
                                for _, v in pairs(u642) do
                                    v.PrimaryPart.CFrame = v.PrimaryPart.CFrame * CFrame.Angles(0, 0, (math.rad(u643)));
                                    v.PrimaryPart.Position = PrimaryPart.CFrame * CFrame.new(0, 0, -1).Position - Vector3.new(0, PrimaryPart.Size.Y * 1.5, 0);
                                end;

                                task_wait(0.01);
                            end;
                        end);
                        task.spawn(function() -- Line: 6074
                            -- upvalues: QuickFX (ref), KJThrow (ref), PrimaryPart (ref), u640 (ref), Able (ref), u642 (copy), u641 (copy), PlayMesh (ref), task_wait (ref), incam (ref), PlayAttachment (ref), u643 (ref)
                            local v645 = QuickFX({
                                FX = KJThrow.Spinning,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0),
                                Maid = u640._maid
                            });
                            game.Debris:AddItem(v645, 5);
                            Able({
                                On = true,
                                FX = v645
                            });
                            v645:ScaleTo(0.7);
                            table.insert(u642, v645);

                            for i = 1, 12 do
                                if u641 then
                                    local v646 = i * 0.01;
                                    local v647 = KJThrow.TestWind2:Clone();
                                    game.Debris:AddItem(v647, 5);
                                    v647:ScaleTo(v646 + 0.45);
                                    PlayMesh({
                                        Model = v647,
                                        Anchor = PrimaryPart.CFrame * CFrame.new(0, -1, -1) * CFrame.Angles(0, -0.7853981633974483, 1.5707963267948966),
                                        Info = TweenInfo.new(0.4, Enum.EasingStyle.Sine)
                                    });

                                    if i > 2 then
                                        local v648 = KJThrow.TEst:Clone();
                                        game.Debris:AddItem(v648, 5);
                                        v648:ScaleTo(v646 + 1);
                                        PlayMesh({
                                            Model = v648,
                                            Anchor = PrimaryPart.CFrame * CFrame.new(0, -1, -1) * CFrame.Angles(0, -0.7853981633974483, 0),
                                            Info = TweenInfo.new(0.8, Enum.EasingStyle.Sine)
                                        });
                                    end;
                                end;

                                task_wait(0.1);
                                local _ = i;
                            end;

                            if not incam(PrimaryPart.Position) then
                                return;
                            end;

                            local v649 = QuickFX({
                                FX = KJThrow.Toss,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -7) * CFrame.Angles(0, 0, 0),
                                Maid = u640._maid
                            });
                            game.Debris:AddItem(v649, 5);
                            PlayAttachment(v649);
                            v649:ScaleTo(1.3);
                            u643 = -0.5;
                            Able({
                                On = false,
                                FX = v645
                            });
                            local v650 = KJThrow.Upwave2:Clone();
                            game.Debris:AddItem(v650, 5);
                            v650:ScaleTo(0.7);
                            PlayMesh({
                                Model = v650,
                                Anchor = PrimaryPart.CFrame * CFrame.Angles(0, 1.5707963267948966, 0),
                                Info = TweenInfo.new(0.3, Enum.EasingStyle.Sine)
                            });
                        end);
                    end);
                else
                    task.spawn(function() -- Line: 6134, Name: FirstEvent
                        -- upvalues: QuickFX (ref), KJThrow (copy), u640 (copy), PrimaryPart (copy), LifeScale (ref), PlayAttachment (ref), PlayMesh (ref), task_wait (copy)
                        local v651 = QuickFX({
                            FX = KJThrow.swing,
                            Maid = u640._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, -1.5) * CFrame.Angles(0, 1.5707963267948966, 0)
                        });
                        game.Debris:AddItem(v651, 5);
                        LifeScale({
                            Scale = 2,
                            FX = v651
                        });
                        PlayAttachment(v651);
                        local v652 = KJThrow.HitThing:Clone();
                        game.Debris:AddItem(v652, 5);
                        v652:ScaleTo(0.6);
                        PlayMesh({
                            Model = v652,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0, 0, 2) * CFrame.Angles(0, -2.9670597283903604, 0),
                            Info = TweenInfo.new(0.8, Enum.EasingStyle.Exponential)
                        });
                        task_wait(0.3);
                        local v653 = QuickFX({
                            FX = KJThrow.HiT,
                            Maid = u640._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(-1, 0, -0.5) * CFrame.Angles(0, -1.1344640137963142, 0)
                        });
                        game.Debris:AddItem(v653, 5);
                        LifeScale({
                            Scale = 1,
                            FX = v653
                        });
                        PlayAttachment(v653);
                        task_wait(0.1);
                        local v654 = KJThrow.UpWave:Clone();
                        game.Debris:AddItem(v654, 5);
                        v654:ScaleTo(0.5);
                        PlayMesh({
                            Model = v654,
                            Anchor = v653.PrimaryPart.CFrame * CFrame.Angles(0, 1.9198621771937625, 0),
                            Info = TweenInfo.new(0.5, Enum.EasingStyle.Exponential)
                        });
                    end);
                end;

                return CONTINUE;
            end,

            InfRoll = function(p655, p656, p657, p658) -- Line: 6167, Name: InfRoll
                -- upvalues: ts (copy), CONTINUE (copy)
                p655.Sfx.Parent = workspace;

                if p655.Extra then
                    for i, v in pairs(p655.Extra) do
                        if p655.Tween then
                            ts:Create(p655.Sfx, TweenInfo.new(p655.Tween.time), {
                                Volume = p655.VolChosen or 5
                            }):Play();
                        else
                            p655.Sfx[i] = v;
                        end;
                    end;
                end;

                return CONTINUE;
            end,

            Replicatehumthing = function(p659, p660, p661, p662) -- Line: 6187, Name: Replicatehumthing
                -- upvalues: CONTINUE (copy)
                p659.Hum.DisplayName = p659.Name;

                return CONTINUE;
            end,

            ReplicateEmoteVfx = function(p663, p664, p665, p666) -- Line: 6195, Name: ReplicateEmoteVfx
                -- upvalues: plr (copy), CONTINUE (copy)
                local Character = plr.Character;
                local Character2 = p663.Character;

                if Character then
                    Character = (Character2 == Character or p663.Victim == Character) and true or p663.CutsceneBind == Character;
                end;

                if Character or not (Character2 and (Character2.PrimaryPart and not shared.cull.work(Character2.PrimaryPart.Position, 100))) then
                    require(game.ReplicatedStorage.Emotes.VFX):MainFunction(p663);
                end;

                return CONTINUE;
            end,

            EldenLoopDragon = function(p667, p668, p669, p670) -- Line: 6208, Name: EldenLoopDragon
                -- upvalues: smartEmit (copy), PlayMesh (copy), CONTINUE (copy)
                local Dragon = p667.Dragon;
                local v671 = game.ReplicatedStorage.Resources.Dragon.Bite:Clone();
                game.Debris:AddItem(v671, 3);
                v671.Parent = workspace.Thrown;
                v671.PrimaryPart.Position = p667.Position;

                for _, descendant in pairs(v671:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                    end;
                end;

                local u672 = tick();
                local u673 = game.ReplicatedStorage.Resources.Dragon.Elden:Clone();
                u673.Parent = Dragon;
                u673:ScaleTo(0.885);

                for _, descendant in pairs(u673:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                game.Debris:AddItem(u673, 4);
                local u674 = false;
                local u675 = true;
                local Random_new_ret = Random.new();
                local u676 = 0;
                local u677 = nil;
                u677 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 6245
                    -- upvalues: Dragon (copy), u672 (copy), u675 (ref), u677 (ref), u676 (ref), Random_new_ret (copy), PlayMesh (ref), Dragon (copy), u673 (copy), u674 (ref)
                    if not (Dragon.Parent and (tick() - u672 <= 3 and u675)) then
                        return u677:Disconnect();
                    end;

                    u676 = u676 + 1;

                    if u676 % 4 == 0 and tick() - u672 <= 1.2 then
                        for i = 1, 2 do
                            local v678 = game.ReplicatedStorage.Resources.WindPurp:Clone();
                            game.Debris:AddItem(v678, 0.5);
                            v678:ScaleTo(Random_new_ret:NextNumber(2, 3) * 0.6);
                            local v679 = {
                                T = 0,
                                Model = v678
                            };
                            local v680 = Dragon.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, 8, 0);
                            local CFrame_Angles = CFrame.Angles;
                            local v681 = Random_new_ret:NextNumber(-15, 15);
                            local math_rad_ret = math.rad(v681);
                            local v682 = Random_new_ret:NextNumber(0, 360);
                            local math_rad_ret2 = math.rad(v682);
                            local v683 = Random_new_ret:NextNumber(-15, 15);
                            v679.Anchor = v680 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v683)));
                            v679.Info = TweenInfo.new(Random_new_ret:NextNumber(0.2, 0.27), Enum.EasingStyle.Sine);
                            PlayMesh(v679);
                            local _ = i;
                        end;
                    end;

                    u673:PivotTo(Dragon.PrimaryPart.Root.LowerHair.WorldCFrame * CFrame.new(0, -4, -5) * CFrame.Angles(-1.7453292519943295, 0, 0));

                    if Dragon:FindFirstChild("StopElden") and not u674 then
                        u674 = true;
                        game:GetService("TweenService"):Create(Dragon.PrimaryPart, TweenInfo.new(0.25), {
                            CFrame = Dragon.PrimaryPart.CFrame * CFrame.new(0, -3, 0)
                        }):Play();
                        task.delay(0.45, function() -- Line: 6269
                            -- upvalues: u673 (ref)
                            for _, descendant in pairs(u673:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end);
                        task.delay(0.75, function() -- Line: 6277
                            -- upvalues: Dragon (ref)
                            for _, descendant in pairs(Dragon:GetDescendants()) do
                                if descendant:IsA("MeshPart") then
                                    game:GetService("TweenService"):Create(descendant, TweenInfo.new(0.015), {
                                        Transparency = 1
                                    }):Play();
                                end;
                            end;
                        end);
                        task.delay(1, function() -- Line: 6287
                            -- upvalues: u675 (ref)
                            u675 = false;
                        end);
                    end;
                end);

                return CONTINUE;
            end,

            RageCcEmote = function(p684, p685, p686, p687) -- Line: 6297, Name: RageCcEmote
                -- upvalues: CONTINUE (copy)
                local Cc = p684.Cc;
                local v688 = {
                    Brightness = 0.4,
                    Contrast = 1,
                    Saturation = -1,
                    TintColor = Color3.fromRGB(122, 122, 122)
                };
                game:GetService("TweenService"):Create(Cc, TweenInfo.new(0.25), v688):Play();

                return CONTINUE;
            end,

            TrinityTearStab = function(u689, p690, p691, p692) -- Line: 6313, Name: TrinityTearStab
                -- upvalues: emulateEnvironment (copy), Shared (copy), LifeScale (copy), PlayAttachment (copy), PlayMesh (copy), QuickFX (copy), Lib (copy), Able (copy), CONTINUE (copy)
                local u693 = game.ReplicatedStorage.Resources["Trinity Tear"];
                local _, u694 = emulateEnvironment(u693, {}, 10);
                local Char = u689.Char;
                local TweenService = game:GetService("TweenService");
                local _ = workspace.Thrown;
                local task_wait = task.wait;
                local PrimaryPart = Char.PrimaryPart;
                local Random_new_ret = Random.new();
                local u695 = nil;

                for _, v in pairs(Char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://77509627104305" or v.Animation.AnimationId == "rbxassetid://98542310119798" then
                        u695 = v;
                        break;
                    end;
                end;

                if u695 then
                    task.spawn(function() -- Line: 6344, Name: FirstEvent
                        -- upvalues: u689 (copy), TweenService (copy), Shared (ref), u693 (copy), u694 (copy), LifeScale (ref), PlayAttachment (ref), u695 (ref), Random_new_ret (copy), PlayMesh (ref), task_wait (copy), QuickFX (ref), Lib (ref), Char (copy), PrimaryPart (copy), Able (ref)
                        if u689.HitEvent then
                            (function(u696) -- Line: 6347, Name: Hit
                                -- upvalues: TweenService (ref), Shared (ref), u693 (ref), u694 (ref), LifeScale (ref), PlayAttachment (ref), u695 (ref), Random_new_ret (ref), PlayMesh (ref), task_wait (ref)
                                local Highlight = Instance.new("Highlight");
                                Highlight.FillColor = Color3.fromRGB(255, 255, 255);
                                Highlight.FillTransparency = 0;
                                Highlight.OutlineTransparency = 1;
                                Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                                Highlight.Parent = u696;
                                TweenService:Create(Highlight, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
                                    FillTransparency = 1
                                }):Play();
                                game.Debris:AddItem(Highlight, 1);
                                local v697 = Shared.g_QuickWeldNew({
                                    FX = u693.Hit,
                                    Maid = u694._maid,
                                    P = u696.Torso
                                });
                                v697:ScaleTo(0.4);
                                LifeScale({
                                    Scale = 0.4,
                                    FX = v697
                                });
                                PlayAttachment(v697);
                                task.spawn(function() -- Line: 6366
                                    -- upvalues: u695 (ref), u696 (copy), u693 (ref), Random_new_ret (ref), PlayMesh (ref), task_wait (ref)
                                    for i = 1, 5 do
                                        if not (u695 and (not u695 or u695.IsPlaying)) then
                                            return;
                                        end;

                                        local CFrame2 = u696.Torso.CFrame;
                                        local v698 = u693.WindTime:Clone();
                                        v698:ScaleTo(Random_new_ret:NextNumber(0.8, 1) * 0.5);
                                        local v699 = {
                                            T = 0.95,
                                            Model = v698
                                        };
                                        local v700 = CFrame2 * CFrame.new(0, Random_new_ret:NextNumber(0, 0.5), 0);
                                        local CFrame_Angles = CFrame.Angles;
                                        local v701 = Random_new_ret:NextNumber(-15, 15);
                                        local math_rad_ret = math.rad(v701);
                                        local v702 = Random_new_ret:NextNumber(0, 360, 0);
                                        local math_rad_ret2 = math.rad(v702);
                                        local v703 = Random_new_ret:NextNumber(-15, 15);
                                        v699.Anchor = v700 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v703)));
                                        v699.Info = TweenInfo.new(Random_new_ret:NextNumber(0.15, 0.2), Enum.EasingStyle.Sine);
                                        PlayMesh(v699);
                                        task_wait(0.1);
                                        local _ = i;
                                    end;
                                end);
                            end)(u689.Hit);

                            return;
                        end;

                        if u689.JumpEvent then
                            local RaycastParams_new_ret = RaycastParams.new();
                            RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
                            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Map };
                            task.spawn(function() -- Line: 6391, Name: FirstEvent
                                -- upvalues: u695 (ref), QuickFX (ref), u693 (ref), u694 (ref), Lib (ref), Char (ref), PrimaryPart (ref), LifeScale (ref), PlayAttachment (ref), Shared (ref), Able (ref), RaycastParams_new_ret (copy), PlayMesh (ref), task_wait (ref), TweenService (ref)
                                if not (u695 and (not u695 or u695.IsPlaying)) then
                                    return;
                                end;

                                local v704 = QuickFX({
                                    FX = u693.AnotherFloor,
                                    Maid = u694._maid,
                                    Anchor = Lib.getTorsoCF(Char) * CFrame.new(0, -PrimaryPart.Size.Y * 0.5, -1)
                                });
                                LifeScale({
                                    Scale = 0.7,
                                    FX = v704
                                });
                                v704:ScaleTo(1.1);
                                PlayAttachment(v704);
                                local v705 = QuickFX({
                                    FX = u693.Dash1,
                                    Maid = u694._maid,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1, -1) * CFrame.Angles(-0.4363323129985824, 0, 0)
                                });
                                LifeScale({
                                    Scale = 0.5,
                                    FX = v705
                                });
                                v705:ScaleTo(1.4);
                                PlayAttachment(v705);
                                local v706 = Shared.g_QuickWeldNew({
                                    FX = u693.Temp,
                                    Maid = u694._maid,
                                    P = Char.Torso,
                                    C0 = CFrame.new(0, 0, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
                                });
                                Able({
                                    On = true,
                                    FX = v706
                                });

                                if game.Workspace:Raycast(Lib.getTorsoCF(Char).Position, Vector3.new(0, -20, 0), RaycastParams_new_ret) then
                                    if not (u695 and (not u695 or u695.IsPlaying)) then
                                        return;
                                    end;

                                    local v707 = u693.Normal:Clone();
                                    v707:ScaleTo(0.7);
                                    PlayMesh({
                                        Model = v707,
                                        Anchor = Lib.getTorsoCF(Char) * CFrame.new(0, 0, -2) * CFrame.Angles(0, 0, 0),
                                        Info = TweenInfo.new(1.2, Enum.EasingStyle.Exponential)
                                    });
                                end;

                                task.spawn(function() -- Line: 6422
                                    -- upvalues: u695 (ref), u693 (ref), PlayMesh (ref), Char (ref)
                                    local v708 = tick();

                                    while tick() - v708 < 0.65 and task.wait(0.1) do
                                        if not (u695 and (not u695 or u695.IsPlaying)) then
                                            return;
                                        end;

                                        local v709 = u693.Wind:Clone();
                                        v709:ScaleTo(0.6);
                                        PlayMesh({
                                            T = 0.85,
                                            Model = v709,
                                            Anchor = Char.Torso.CFrame * CFrame.Angles(1.5707963267948966, 0, 0),
                                            Info = TweenInfo.new(1.2, Enum.EasingStyle.Exponential)
                                        });
                                    end;
                                end);
                                task_wait(0.45);
                                Able({
                                    On = false,
                                    FX = v706
                                });
                                task_wait(0.45);
                                local v710 = game.Workspace:Raycast(Char.PrimaryPart.Position + Char.PrimaryPart.CFrame.lookVector * 7.5, Vector3.new(0, -20, 0), RaycastParams_new_ret);

                                if v710 then
                                    local Position = v710.Position;
                                    local v711 = QuickFX({
                                        FX = u693.Impact,
                                        Anchor = CFrame.new(Position),
                                        Maid = u694._maid
                                    });
                                    v711:ScaleTo(0.8);
                                    PlayAttachment(v711);
                                    TweenService:Create(v711.ImpactFx.PointLight, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                                        Brightness = 0
                                    }):Play();
                                    local v712 = u693.IMP:Clone();
                                    v712:ScaleTo(0.45);
                                    PlayMesh({
                                        T = 1,
                                        Model = v712,
                                        Anchor = CFrame.new(Position) * CFrame.new(0, 6, 0) * CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0),
                                        Info = TweenInfo.new(2.2, Enum.EasingStyle.Exponential)
                                    });
                                    local v713 = u693.ForwardWave4:Clone();
                                    v713:ScaleTo(0.4);
                                    PlayMesh({
                                        T = 0,
                                        EndT = 0,
                                        Model = v713,
                                        Anchor = CFrame.new(Position) * CFrame.new(0, 6, 0) * CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0),
                                        Info = TweenInfo.new(0.05, Enum.EasingStyle.Sine)
                                    });
                                end;
                            end);
                        end;

                        if u689.NeutralEvent then
                            local u714 = {};
                            task.spawn(function() -- Line: 6471, Name: FirstEvent
                                -- upvalues: u695 (ref), u689 (ref), u694 (ref), u693 (ref), u714 (copy), task_wait (ref), QuickFX (ref), PrimaryPart (ref), LifeScale (ref), PlayAttachment (ref), Shared (ref), Char (ref), Able (ref), PlayMesh (ref), Lib (ref)
                                if not (u695 and (not u695 or u695.IsPlaying)) then
                                    return;
                                end;

                                local legs = u689.legs;

                                if legs then
                                    for _, v in pairs({
                                        legs.SpiderLegs.SpiderLegsHolder["HBottom.Left"]["1Bottom.Left"]["2Bottom.Left"]["3Bottom.Left"]["4Bottom.Left"],
                                        legs.SpiderLegs.SpiderLegsHolder["HBottom.Right"]["1Bottom.Right"]["2Bottom.Right"]["3Bottom.Right"]["4Bottom.Right"],
                                        legs.SpiderLegs.SpiderLegsHolder["HTop.Left"]["1Top.Left"]["2Top.Left"]["3Top.Left"]["4Top.Left"],
                                        legs.SpiderLegs.SpiderLegsHolder["HTop.Right"]["1Top.Right"]["2Top.Right"]["3Top.Right"]["4Top.Right"]
                                    }) do
                                        local v715 = u694._maid:give(u693.Trail:Clone());
                                        game.Debris:AddItem(v715, 3);
                                        local v716 = v;

                                        for _, child in pairs(v715:GetChildren()) do
                                            child.Parent = v716;
                                            game.Debris:AddItem(child, 3);

                                            if child:IsA("Trail") then
                                                task.delay(3.35, function() -- Line: 6490
                                                    -- upvalues: child (copy)
                                                    child.Enabled = false;
                                                end);
                                                table.insert(u714, child);
                                            end;
                                        end;
                                    end;
                                end;

                                task_wait(0.3);

                                if not (u695 and (not u695 or u695.IsPlaying)) then
                                    for _, v in pairs(u714) do
                                        v:Destroy();
                                    end;

                                    return;
                                end;

                                local v717 = QuickFX({
                                    FX = u693.Dash1,
                                    Maid = u694._maid,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1, -1) * CFrame.Angles(-0.7853981633974483, 0, 0)
                                });
                                LifeScale({
                                    Scale = 0.5,
                                    FX = v717
                                });
                                v717:ScaleTo(1.1);
                                PlayAttachment(v717);
                                local v718 = Shared.g_QuickWeldNew({
                                    FX = u693.BackThing,
                                    Maid = u694._maid,
                                    P = Char.Torso,
                                    C0 = CFrame.new(0, 0, 1) * CFrame.Angles(-1.5707963267948966, 0, 0)
                                });
                                LifeScale({
                                    Scale = 0.7,
                                    FX = v718
                                });
                                PlayAttachment(v718);
                                local u719 = Shared.g_QuickWeldNew({
                                    FX = u693.Temp,
                                    Maid = u694._maid,
                                    P = Char.Torso,
                                    C0 = CFrame.new(0, 5, 0) * CFrame.Angles(-1.5707963267948966, 0, 0)
                                });
                                Able({
                                    On = true,
                                    FX = u719
                                });
                                u719:ScaleTo(0.7);
                                task.delay(1, function() -- Line: 6520
                                    -- upvalues: u695 (ref), u714 (ref), u719 (copy)
                                    if not (u695 and (not u695 or u695.IsPlaying)) then
                                        for _, v in pairs(u714) do
                                            v:Destroy();
                                        end;

                                        if u719 then
                                            for _, descendant in pairs(u719:GetDescendants()) do
                                                if descendant:IsA("ParticleEmitter") then
                                                    descendant.Enabled = false;
                                                end;
                                            end;

                                            game.Debris:AddItem(u719, 0.75);
                                        end;
                                    end;
                                end);
                                task.delay(0.3, function() -- Line: 6538
                                    -- upvalues: u695 (ref), u693 (ref), PlayMesh (ref), Lib (ref), Char (ref)
                                    if not (u695 and (not u695 or u695.IsPlaying)) then
                                        return;
                                    end;

                                    local v720 = u693.Run:Clone();
                                    v720:ScaleTo(1.2);
                                    PlayMesh({
                                        Model = v720,
                                        Anchor = Lib.getTorsoCF(Char) * CFrame.new(0, 0, 5) * CFrame.Angles(0, -1.5707963267948966, 0),
                                        Info = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
                                    });
                                end);
                                task_wait(0.45);

                                if not (u695 and (not u695 or u695.IsPlaying)) then
                                    return;
                                end;

                                Able({
                                    On = false,
                                    FX = u719
                                });
                                local v721 = QuickFX({
                                    FX = u693.Simple,
                                    Maid = u694._maid,
                                    Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0) * CFrame.Angles(1.5707963267948966, 0, 0)
                                });
                                v721:ScaleTo(2.2);
                                PlayAttachment(v721);
                            end);
                        end;
                    end);

                    return CONTINUE;
                end;
            end
        };
        local Resources = game.ReplicatedStorage:FindFirstChild("Resources");
        local u723 = {};
        local v724;

        if Resources then
            v724 = Resources:FindFirstChild("TrinityTearVariant");
        else
            v724 = Resources;
        end;

        u723[1] = v724;

        if Resources then
            Resources = Resources:FindFirstChild("TrinityTearBurst");
        end;

        table.insert(u723, Resources);

        for _, v in ipairs({ 127640035534812, 105493146334026, 79734628538954, 78856718223457, 92964863598742, 123218368431425, 90802412666561, 92537101579013, 106024588263266, 115107939913468, 98622492864349, 84117811240686 }) do
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. v;
            table.insert(u723, Animation);
        end;

        task.defer(function() -- Line: 6580
            -- upvalues: u723 (copy)
            pcall(function() -- Line: 6581
                -- upvalues: u723 (ref)
                game:GetService("ContentProvider"):PreloadAsync(u723);
            end);
        end);

        local function ttvMesh(p725, p726, p727, p728, p729) -- Line: 6587
            -- upvalues: RNG (copy), ts (copy)
            local u730 = p725:Clone();

            if p727 then
                u730:ScaleTo(p727);
            end;

            local Start = u730.Start;
            local End = u730.End;
            local u731 = p727 and RNG:NextNumber(0.6, 1.5) or (u730:GetAttribute("Duration") or 1);

            local function info(p732) -- Line: 6594
                -- upvalues: u730 (copy), u731 (copy)
                local string_split_ret = string.split(u730:GetAttribute(p732) or "Sine,Out", ",");

                return TweenInfo.new(u731, Enum.EasingStyle[string_split_ret[1]], Enum.EasingDirection[string_split_ret[2]]);
            end;

            local v733 = p728 and p726 * p728 or p726 * Start.CFrame;
            local v734 = p729 and p726 * p729 or p726 * End.CFrame;
            local Size = End.Size;
            local v735 = Start:FindFirstChildOfClass("SpecialMesh");
            local v736 = Start:FindFirstChildOfClass("Decal");
            local v737;

            if v735 then
                v737 = End:FindFirstChildOfClass("SpecialMesh").Scale;
            else
                v737 = v735;
            end;

            End:Destroy();
            Start.Anchored = true;
            Start.CanCollide = false;
            Start.CanQuery = false;
            Start.CanTouch = false;
            Start.CFrame = v733;
            local v738 = u730:GetAttribute("StartTransparency") or 0;
            u730.Parent = workspace.Thrown;

            if v736 then
                v736.Transparency = v738;
                local string_split_ret = string.split(u730:GetAttribute("Decal_TweenParams") or "Sine,Out", ",");
                ts:Create(v736, TweenInfo.new(u731, Enum.EasingStyle[string_split_ret[1]], Enum.EasingDirection[string_split_ret[2]]), {
                    Transparency = 1
                }):Play();
                local string_split_ret2 = string.split(u730:GetAttribute("Part_TweenParams") or "Sine,Out", ",");
                ts:Create(Start, TweenInfo.new(u731, Enum.EasingStyle[string_split_ret2[1]], Enum.EasingDirection[string_split_ret2[2]]), {
                    CFrame = v734,
                    Size = Size
                }):Play();
            else
                Start.Transparency = v738;
                local string_split_ret = string.split(u730:GetAttribute("Part_TweenParams") or "Sine,Out", ",");
                ts:Create(Start, TweenInfo.new(u731, Enum.EasingStyle[string_split_ret[1]], Enum.EasingDirection[string_split_ret[2]]), {
                    Transparency = 1,
                    CFrame = v734,
                    Size = Size
                }):Play();
            end;

            if v735 then
                local string_split_ret = string.split(u730:GetAttribute("Mesh_TweenParams") or "Sine,Out", ",");
                ts:Create(v735, TweenInfo.new(u731, Enum.EasingStyle[string_split_ret[1]], Enum.EasingDirection[string_split_ret[2]]), {
                    Scale = v737
                }):Play();
            end;

            task.delay(u731, function() -- Line: 6622
                -- upvalues: u730 (copy)
                u730:Destroy();
            end);
        end;

        local function ttvPart(p739, p740, p741, p742) -- Line: 6627
            local u743 = p739:Clone();
            u743.CanCollide = false;
            u743.CanQuery = false;
            u743.CanTouch = false;
            u743.Massless = true;
            u743.Transparency = 1;

            if p741 then
                u743.Anchored = false;
                u743.CFrame = p741.CFrame * p742;
                local Weld = Instance.new("Weld");
                Weld.Part0 = p741;
                Weld.Part1 = u743;
                Weld.C0 = p742;
                Weld.Parent = u743;
            else
                u743.Anchored = true;
                u743.CFrame = p742;
            end;

            u743.Parent = workspace.Thrown;
            task.delay(p740, function() -- Line: 6647
                -- upvalues: u743 (copy)
                u743:Destroy();
            end);

            return u743;
        end;

        local function ttvEmit(p744) -- Line: 6653
            for _, descendant in ipairs(p744:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    task.delay(descendant:GetAttribute("EmitDelay") or 0, function() -- Line: 6656
                        -- upvalues: descendant (copy)
                        if not descendant.Parent then
                            return;
                        end;

                        descendant:Emit(descendant:GetAttribute("EmitCount") or 1);
                        local Attribute = descendant:GetAttribute("EmitDuration");

                        if Attribute and Attribute > 0 then
                            descendant.Enabled = true;
                            task.delay(Attribute, function() -- Line: 6664
                                -- upvalues: descendant (ref)
                                descendant.Enabled = false;
                            end);
                        end;
                    end);
                end;
            end;
        end;

        local u745 = nil;
        local u746 = {};

        local function ttvArm(u747, p748, p749) -- Line: 6677
            -- upvalues: u746 (copy), ts (copy)
            local v750 = u746[u747];

            if p748 ~= "Make" then
                if v750 then
                    v750 = v750[p748];
                end;

                if v750 then
                    v750();
                end;

                return;
            end;

            if v750 then
                v750.Kill();
            end;

            local u751 = u747:FindFirstChild("Right Arm");
            local ARM = p749:FindFirstChild("ARM");
            local Thrown = workspace:FindFirstChild("Thrown");

            if not (u751 and (ARM and Thrown)) then
                return;
            end;

            local u752 = ARM:Clone();
            u752:ScaleTo(0.3);

            for _, descendant in ipairs(u752:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Massless = true;
                end;
            end;

            local Weld = Instance.new("Weld");
            Weld.Part0 = u751;
            Weld.Part1 = u752.RA;
            Weld.Parent = u752.RA;
            u752.Parent = Thrown;
            local NumberValue = Instance.new("NumberValue");
            NumberValue.Value = 0.3;
            NumberValue.Changed:Connect(function(p753) -- Line: 6709
                -- upvalues: u752 (copy)
                if u752.Parent then
                    u752:ScaleTo(p753);
                end;
            end);
            local v754 = u752:FindFirstChildOfClass("AnimationController");
            local v755 = v754:FindFirstChildOfClass("Animator") or Instance.new("Animator");
            v755.Parent = v754;
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://79734628538954";
            local u756 = v755:LoadAnimation(Animation);
            u756:Play(0);
            u756:AdjustSpeed(0);
            local u757 = {};
            local u758 = false;
            local u759 = false;
            local u760 = nil;

            function u757.Kill() -- Line: 6723
                -- upvalues: u758 (ref), u746 (ref), u747 (copy), u757 (copy), u760 (ref), u752 (copy), NumberValue (copy)
                if u758 then
                    return;
                end;

                u758 = true;

                if u746[u747] == u757 then
                    u746[u747] = nil;
                end;

                if u760 then
                    u760:Disconnect();
                end;

                u752:Destroy();
                NumberValue:Destroy();
            end;

            function u757.Deploy() -- Line: 6737
                -- upvalues: u758 (ref), u759 (ref), ts (ref), NumberValue (copy), u756 (copy)
                if u758 or u759 then
                    return;
                end;

                ts:Create(NumberValue, TweenInfo.new(0.39, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Value = 1
                }):Play();
                u756:AdjustSpeed(1);
            end;

            function u757.Retract() -- Line: 6744
                -- upvalues: u758 (ref), u759 (ref), u756 (copy), ts (ref), NumberValue (copy), u757 (copy)
                if u758 or u759 then
                    return;
                end;

                u759 = true;
                u756:Play(0);
                u756.TimePosition = 0.717;
                u756:AdjustSpeed(-1);
                task.delay(0.583, function() -- Line: 6752
                    -- upvalues: u758 (ref), ts (ref), NumberValue (ref)
                    if not u758 then
                        ts:Create(NumberValue, TweenInfo.new(0.39, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            Value = 0.2
                        }):Play();
                    end;
                end);
                task.delay(1, u757.Kill);
            end;

            u760 = u751.AncestryChanged:Connect(function() -- Line: 6759
                -- upvalues: u751 (copy), u757 (copy)
                if not u751:IsDescendantOf(workspace) then
                    u757.Kill();
                end;
            end);
            u746[u747] = u757;
            task.delay(8, u757.Kill);
        end;

        local function ttvFloor(p761) -- Line: 6768
            local RaycastParams_new_ret = RaycastParams.new();
            RaycastParams_new_ret.FilterDescendantsInstances = { workspace.Live, workspace.Thrown };
            RaycastParams_new_ret.RespectCanCollide = true;
            local u762 = 3 * p761:GetScale();

            return function(p763) -- Line: 6773
                -- upvalues: RaycastParams_new_ret (copy), u762 (copy)
                local v764 = workspace:Raycast(p763 + Vector3.new(0, 3, 0), Vector3.new(0, -150, 0), RaycastParams_new_ret);

                if v764 then
                    v764 = v764.Position.Y + u762;
                end;

                return v764;
            end;
        end;

        local function ttvFly(p765, u766, u767, u768) -- Line: 6779
            -- upvalues: u745 (ref), ttvFloor (copy)
            local u769 = p765:FindFirstChildOfClass("Humanoid");

            if not (u769 and u767) then
                return;
            end;

            if u745 then
                u745();
            end;

            local u770 = ttvFloor(p765);
            local LookVector = u766.CFrame.LookVector;
            local math_atan2_ret = math.atan2(-LookVector.X, -LookVector.Z);
            local u771 = 0;
            local os_clock_ret = os.clock();
            local Accessory = Instance.new("Accessory");
            Accessory.Name = "NoRotate";
            Accessory.Parent = p765;
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = u766;
            local AlignOrientation = Instance.new("AlignOrientation");
            AlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment;
            AlignOrientation.Attachment0 = Attachment;
            AlignOrientation.RigidityEnabled = true;
            AlignOrientation.CFrame = CFrame.Angles(0, math_atan2_ret, 0);
            AlignOrientation.Parent = u766;
            local BodyVelocity = Instance.new("BodyVelocity");
            BodyVelocity.Name = "ttvfly";
            BodyVelocity.MaxForce = Vector3.new(40000, 0, 40000);
            BodyVelocity.Velocity = CFrame.Angles(0, math_atan2_ret, 0).LookVector * u768;
            BodyVelocity.Parent = u766;
            local u772 = nil;

            local function stop() -- Line: 6808
                -- upvalues: u745 (ref), stop (copy), u772 (ref), Accessory (copy), AlignOrientation (copy), Attachment (copy), BodyVelocity (copy), u766 (copy), math_atan2_ret (ref)
                if u745 ~= stop then
                    return;
                end;

                u745 = nil;
                u772:Disconnect();
                Accessory:Destroy();
                AlignOrientation:Destroy();
                Attachment:Destroy();
                BodyVelocity:Destroy();

                if u766.Parent then
                    u766.CFrame = CFrame.Angles(0, math_atan2_ret, 0) + u766.Position;
                    u766.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                end;
            end;

            u745 = stop;
            u772 = game:GetService("RunService").PreSimulation:Connect(function(p773) -- Line: 6824
                -- upvalues: u767 (copy), u766 (copy), u769 (copy), os_clock_ret (copy), stop (copy), math_atan2_ret (ref), u770 (copy), u768 (copy), u771 (ref), AlignOrientation (copy), BodyVelocity (copy)
                if not (u767.Parent and (u766.Parent and (u769.Health > 0 and os.clock() - os_clock_ret <= 0.85))) then
                    return stop();
                end;

                local LookVector2 = workspace.CurrentCamera.CFrame.LookVector;
                local v774 = (math.atan2(-LookVector2.X, -LookVector2.Z) - math_atan2_ret + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
                local math_min_ret = math.min(p773 * 12, 1);
                math_atan2_ret = math_atan2_ret + math.clamp(v774 * math_min_ret, -8 * p773, 8 * p773);
                local LookVector3 = CFrame.Angles(0, math_atan2_ret, 0).LookVector;
                local Position = u766.Position;
                local v775 = u770(Position);
                local v776 = u770(Position + LookVector3 * u768 * 0.1);
                local v777 = v775 and (Position.Y - v775 or 150) or 150;
                local v778 = v777 < 1;

                if v776 and not v778 then
                    v777 = math.min(v777, Position.Y - v776);
                end;

                local v779;

                if v778 then
                    v779 = 0;
                else
                    local math_clamp_ret = math.clamp(v777 / (u768 * 0.12), -0.5, 1);
                    v779 = -math.asin(math_clamp_ret);
                end;

                local math_clamp_ret = math.clamp(LookVector2.Y, -1, 1);
                local math_asin_ret = math.asin(math_clamp_ret);
                local math_clamp_ret2 = math.clamp(math_asin_ret, -0.6981317007977318, 0.9599310885968813);
                local v780 = math.abs(math_clamp_ret2) < 0.06981317007977318 and 0 or math_clamp_ret2;
                local v781 = u771 + (math.max(v780, v779) - u771) * math_min_ret;
                u771 = math.max(v781, v779);
                local v782 = u771 > 0.02 and true or not v778;

                if v782 and u769:GetState() ~= Enum.HumanoidStateType.Freefall then
                    u769:ChangeState(Enum.HumanoidStateType.Freefall);
                end;

                local v783 = CFrame.Angles(0, math_atan2_ret, 0) * CFrame.Angles(v782 and u771 or 0, 0, 0);
                AlignOrientation.CFrame = v783;
                BodyVelocity.MaxForce = Vector3.new(1, v782 and 1 or 0, 1) * 40000;
                BodyVelocity.Velocity = v783.LookVector * u768;
            end);
        end;

        local function ttvLeap(p784, u785, u786, u787) -- Line: 6859
            -- upvalues: ttvFloor (copy)
            local u788 = p784:FindFirstChildOfClass("Humanoid");

            if not (u788 and u786) then
                return;
            end;

            local u789, v790, v791, u792 = unpack(u787.Times or { 0.08, 0.63, 0.63, 1.12 });
            local v793 = u792 / 1.12;
            local u794 = ttvFloor(p784);
            local u795 = 0;
            local Y = u785.Position.Y;
            local v796 = (Y - (u794(u785.Position) or Y)) / 30;
            local math_clamp_ret = math.clamp(v796, 0, 1);
            local u797 = u787.Height * (1 - math_clamp_ret * 0.6);
            local u798 = v790 - math_clamp_ret * 0.28 * v793;
            local u799 = v791 - math_clamp_ret * 0.28 * v793;
            local u800 = nil;
            local u801 = nil;

            if u787.To then
                u785.CFrame = u787.To.Rotation + u785.Position;
            end;

            u785.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
            local u802 = nil;
            u802 = game:GetService("RunService").PreSimulation:Connect(function(p803) -- Line: 6879
                -- upvalues: u795 (ref), u786 (copy), u785 (copy), u788 (copy), u802 (ref), u792 (copy), u787 (copy), u789 (copy), u799 (ref), u798 (ref), Y (copy), u797 (copy), u800 (ref), u801 (ref), u794 (copy)
                u795 = u795 + p803;

                if not (u786.Parent and (u785.Parent and u788.Health > 0)) then
                    return u802:Disconnect();
                end;

                if u795 >= u792 + p803 then
                    local math_min_ret = math.min(u785.AssemblyLinearVelocity.Y, 0);
                    u785.AssemblyLinearVelocity = Vector3.new(0, math_min_ret, 0);

                    return u802:Disconnect();
                end;

                local math_max_ret = math.max(u792 - u795 + p803, p803);
                local v804 = u785.CFrame.LookVector * Vector3.new(1, 0, 1) * u787.Forward / u792;

                if u787.To then
                    v804 = (u787.To.Position - u785.Position) * Vector3.new(1, 0, 1) / math_max_ret;

                    if v804.Magnitude > 60 then
                        v804 = v804.Unit * 60;
                    end;
                end;

                if u795 < u789 then
                    if not u787.To then
                        u785.AssemblyLinearVelocity = v804 + Vector3.new(0, u785.AssemblyLinearVelocity.Y, 0);
                    end;

                    return;
                end;

                if u788:GetState() ~= Enum.HumanoidStateType.Freefall and u795 < u799 then
                    u788:ChangeState(Enum.HumanoidStateType.Freefall);
                end;

                local v805, v806;

                if u795 < u799 then
                    local math_clamp_ret2 = math.clamp((u795 - u789) / (u798 - u789), 0, 1);
                    v805 = Y + u797 * (1 - (1 - math_clamp_ret2) ^ 2);
                    v806 = 2 * u797 * (1 - math_clamp_ret2) / (u798 - u789);
                else
                    if not u800 then
                        u800 = u785.Position.Y;
                        u801 = u794(u785.Position + v804 * math_max_ret) or u800 - 40;
                    end;

                    local math_clamp_ret2 = math.clamp((u795 - u799) / (u792 - u799), 0, 1);
                    v805 = u800 + (u801 - u800) * math_clamp_ret2 * math_clamp_ret2;
                    v806 = 2 * (u801 - u800) * math_clamp_ret2 / (u792 - u799);
                end;

                local v807 = math.clamp(v806 + (v805 - u785.Position.Y - v806 * p803) * 12, -260, u787.Times and 140 or 70) + workspace.Gravity * p803 / 2;
                u785.AssemblyLinearVelocity = v804 + Vector3.new(0, v807, 0);
            end);
        end;

        local function ttvFold(u808, p809) -- Line: 6924
            local v810;

            if p809 then
                v810 = p809.PrimaryPart;
            else
                v810 = p809;
            end;

            local v811;

            if v810 then
                v811 = v810:FindFirstChild("SpiderLegsHolder");
            else
                v811 = v810;
            end;

            if p809 then
                p809 = p809:FindFirstChildOfClass("Motor6D");
            end;

            if not (v811 and p809) then
                return;
            end;

            v810.Transparency = 1;

            if v811.Transform.Position.Magnitude > 20 then
                return;
            end;

            local C0 = p809.C0;
            local v812 = u808.CFrame:ToObjectSpace(v810.CFrame) * v811.CFrame * v811.Transform;
            local Model = Instance.new("Model");
            local u813 = v810:Clone();
            u813.Anchored = true;
            u813.CanCollide = false;
            u813.CanQuery = false;
            u813.CanTouch = false;
            u813.Transparency = 0;
            u813.CFrame = u808.CFrame * C0;
            u813.Parent = Model;
            local AnimationController = Instance.new("AnimationController");
            local Animator = Instance.new("Animator");
            Animator.Parent = AnimationController;
            AnimationController.Parent = Model;
            local v814 = {
                ["Top.Left"] = Vector3.new(-3.9, 3.8, 2.1),
                ["Top.Right"] = Vector3.new(3.8, 4.4, 0.9),
                ["Bottom.Left"] = Vector3.new(-5.1, -1.4, 0.7),
                ["Bottom.Right"] = Vector3.new(5.2, -1.2, -0.9)
            };
            local v815 = 0;
            local v816 = {
                ["Top.Left"] = "Top.Right",
                ["Top.Right"] = "Top.Left",
                ["Bottom.Left"] = "Bottom.Right",
                ["Bottom.Right"] = "Bottom.Left"
            };
            local v817 = {};
            local v818 = 0;

            for i, v in pairs(v814) do
                local v819 = v811["H" .. i];
                local v820 = v812 * v819.CFrame * v819.Transform;
                local v821 = v;
                local v822 = i;
                local v823 = {
                    base = v820,
                    pose = {}
                };

                for i2 = 1, 4 do
                    v819 = v819[i2 .. v822];
                    v823.pose[i2] = v819.CFrame * v819.Transform;
                    v820 = v820 * v823.pose[i2];
                    local _ = i2;
                end;

                v823.tucked = (v820.Position - v823.base.Position).Magnitude < 1.5;
                v817[v822] = v823;

                if not v823.tucked then
                    v815 = v815 + (v820.Position - v821).Magnitude;
                    v818 = v818 + (v820.Position - v814[v816[v822]]).Magnitude;
                end;
            end;

            local SpiderLegsHolder = u813.SpiderLegsHolder;
            local u824 = {};

            for i in pairs(v814) do
                local v825;

                if v818 < v815 then
                    v825 = v816[i] or i;
                else
                    v825 = i;
                end;

                local v826 = v817[v825];
                local v827 = SpiderLegsHolder["H" .. i];
                local v828 = { v827, (C0 * SpiderLegsHolder.CFrame):ToObjectSpace(v826.base), v826.tucked };
                table.insert(u824, v828);
                local v829 = i;

                for i2 = 1, 4 do
                    v827 = v827[i2 .. v829];
                    table.insert(u824, { v827, v826.pose[i2], v826.tucked });
                    local _ = i2;
                end;
            end;

            local function pose(p830) -- Line: 6993
                -- upvalues: u824 (copy)
                for _, v in ipairs(u824) do
                    if v[3] or p830 < 1 then
                        if not v[3] then
                            v[2] = v[2]:Lerp(v[1].CFrame * v[1].Transform, p830);
                        end;

                        v[1].Transform = v[1].CFrame:ToObjectSpace(v[2]);
                    end;
                end;
            end;

            pose(0);
            Model.Parent = workspace.Thrown;
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://78856718223457";
            local u831 = Animator:LoadAnimation(Animation);
            u831.Priority = Enum.AnimationPriority.Action;
            u831.Looped = false;
            local RunService = game:GetService("RunService");
            local os_clock_ret = os.clock();
            local u832 = nil;
            local u833 = {};

            local function u834() -- Line: 7015
                -- upvalues: u833 (copy), Model (copy)
                for _, v in ipairs(u833) do
                    v:Disconnect();
                end;

                Model:Destroy();
            end;

            table.insert(u833, RunService.PreRender:Connect(function() -- Line: 7021
                -- upvalues: u808 (copy), Model (copy), os_clock_ret (copy), u834 (copy), u813 (copy), C0 (copy)
                if not (u808:IsDescendantOf(workspace) and (Model.Parent and os.clock() - os_clock_ret <= 1)) then
                    return u834();
                end;

                u813.CFrame = u808.CFrame * C0;
            end));
            table.insert(u833, RunService.PreSimulation:Connect(function(p835) -- Line: 7027
                -- upvalues: u832 (ref), u831 (copy), pose (copy), u834 (copy)
                if not u832 then
                    if u831.Length > 0 then
                        u832 = 0;
                        u831:Play(0, 1, 1.2);
                        u831.TimePosition = 1.6;
                    end;

                    return pose(0);
                end;

                u832 = u832 + p835;

                if u831.TimePosition > 1.955 or not u831.IsPlaying then
                    return u834();
                end;

                pose(u832 < 0.16 and p835 / (0.16 - u832 + p835) or 1);
            end));
        end;

        function v722.TrinityTearBurst(p836, p837, p838, p839) -- Line: 7044
            -- upvalues: CONTINUE (copy), ttvFloor (copy), ttvFold (copy), plr (copy), ttvLeap (copy), ts (copy)
            local Char = p836.Char;
            local u840;

            if Char then
                u840 = Char:FindFirstChild("HumanoidRootPart");
            else
                u840 = Char;
            end;

            local v841;

            if Char then
                v841 = Char:FindFirstChild("Torso");
            else
                v841 = Char;
            end;

            local TrinityTearBurst = game.ReplicatedStorage.Resources:FindFirstChild("TrinityTearBurst");

            if not (u840 and (v841 and TrinityTearBurst)) then
                return CONTINUE;
            end;

            local EmitModule = require(game.ReplicatedStorage.Resources.EmitModule);

            local function attach(p842, p843) -- Line: 7053
                -- upvalues: EmitModule (copy)
                local u844 = p842:Clone();
                u844.Parent = p843;
                EmitModule.emit(u844);
                task.delay(4, function() -- Line: 7057
                    -- upvalues: u844 (copy)
                    u844:Destroy();
                end);
            end;

            local function place(p845, p846) -- Line: 7061
                -- upvalues: u840 (copy), ttvFloor (ref), Char (copy), EmitModule (copy)
                local Position = u840.Position;
                local v847 = ttvFloor(Char)(Position);

                if v847 and math.abs(Position.Y - v847) < (p846 or 40) then
                    Position = Vector3.new(Position.X, v847, Position.Z);
                end;

                local v848 = u840.CFrame.LookVector * Vector3.new(1, 0, 1);
                local v849 = CFrame.lookAlong(Position, v848.Magnitude > 0.05 and v848 and v848 or Vector3.new(0, 0, 1)) * CFrame.new(0, -3 * Char:GetScale(), 0);
                local u850 = p845:Clone();

                if u850:IsA("BasePart") then
                    u850.CFrame = v849 * u850.CFrame;
                end;

                for _, descendant in ipairs(u850:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CFrame = v849 * descendant.CFrame;
                    end;
                end;

                u850.Parent = workspace.Thrown;
                EmitModule.emit(u850);
                task.delay(6, function() -- Line: 7080
                    -- upvalues: u850 (copy)
                    u850:Destroy();
                end);

                return u850;
            end;

            if p836.Event == "Fold" then
                ttvFold(v841, p836.Legs);
            elseif p836.Event == "Charge" then
                local u851 = TrinityTearBurst.Charge:Clone();
                u851.Parent = v841;
                EmitModule.emit(u851);
                task.delay(4, function() -- Line: 7057
                    -- upvalues: u851 (copy)
                    u851:Destroy();
                end);
            elseif p836.Event == "Stab" then
                local v852 = p836.Hit and p836.Hit:FindFirstChild("Torso");

                if v852 then
                    local u853 = TrinityTearBurst.Stab:Clone();
                    u853.Parent = v852;
                    EmitModule.emit(u853);
                    task.delay(4, function() -- Line: 7057
                        -- upvalues: u853 (copy)
                        u853:Destroy();
                    end);
                end;
            elseif p836.Event == "Jump" then
                place(TrinityTearBurst.Jump, 10);

                if p836.Height and Char == plr.Character then
                    ttvLeap(Char, u840, p836.Bind, p836);
                end;
            elseif p836.Event == "Smash" then
                place(TrinityTearBurst["wang" .. p836.Index]);
            elseif p836.Event == "Slam" then
                local PointLight = place(TrinityTearBurst.EX).Spark.Attachment.PointLight;
                PointLight.Enabled = true;
                ts:Create(PointLight, TweenInfo.new(0.533, Enum.EasingStyle.Linear), {
                    Brightness = 0
                }):Play();
            end;

            return CONTINUE;
        end;

        function v722.TrinityTearVariant(p854, p855, p856, p857) -- Line: 7109
            -- upvalues: CONTINUE (copy), ttvFold (copy), ttvEmit (copy), ttvPart (copy), plr (copy), ttvFly (copy), ttvMesh (copy), ts (copy), RNG (copy), u745 (ref), ttvLeap (copy), ttvArm (copy), emulateEnvironment (copy), Shared (copy), LifeScale (copy), PlayAttachment (copy), QuickFX (copy), PlayMesh (copy)
            local Char = p854.Char;
            local Bind = p854.Bind;
            local v858;

            if Char then
                v858 = Char:FindFirstChild("HumanoidRootPart");
            else
                v858 = Char;
            end;

            local u859;

            if Char then
                u859 = Char:FindFirstChild("Torso");
            else
                u859 = Char;
            end;

            local TrinityTearVariant = game.ReplicatedStorage.Resources:FindFirstChild("TrinityTearVariant");

            if not (v858 and (u859 and TrinityTearVariant)) then
                return CONTINUE;
            end;

            local CFrame_new_ret = CFrame.new(0, -3, 0);
            local v860 = v858.CFrame.LookVector * Vector3.new(1, 0, 1);
            local v861 = (v860.Magnitude > 0.05 and CFrame.lookAlong(v858.Position, v860) or v858.CFrame) * CFrame_new_ret;

            if p854.Event == "Fold" then
                ttvFold(u859, p854.Legs);
            elseif p854.Event == "Roll" then
                ttvEmit((ttvPart(TrinityTearVariant.Slide, 5, v858, CFrame_new_ret * TrinityTearVariant.Slide.CFrame)));
            elseif p854.Event == "Leap" then
                if Char == plr.Character then
                    ttvFly(Char, v858, Bind, p854.Speed);
                end;

                local v862 = v861 * TrinityTearVariant.Leap.CFrame;
                local u863 = TrinityTearVariant.Leap:Clone();
                u863.CanCollide = false;
                u863.CanQuery = false;
                u863.CanTouch = false;
                u863.Massless = true;
                u863.Transparency = 1;
                u863.Anchored = true;
                u863.CFrame = v862;
                u863.Parent = workspace.Thrown;
                task.delay(4, function() -- Line: 6647
                    -- upvalues: u863 (copy)
                    u863:Destroy();
                end);
                ttvEmit(u863);
                ttvEmit((ttvPart(TrinityTearVariant.Spin, 4, u859, CFrame.new(0, -0.068, 0))));

                for _, child in ipairs(TrinityTearVariant.leap:GetChildren()) do
                    ttvMesh(child, v861);
                end;

                local v864 = ttvPart(TrinityTearVariant.browhotfnamedit, 1.1, u859, CFrame.new(0, -0.142, 0) * CFrame.Angles(0, 0, -1.5707963267948966));
                v864.Mesh.Scale = Vector3.new(0.353, 0.07, 0.07);
                v864.Decal.Transparency = 0.935;
                ts:Create(v864.Mesh, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                    Scale = Vector3.new(0.106, 0.2, 0.2)
                }):Play();
                ts:Create(v864.Decal, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                    Transparency = 1
                }):Play();
                task.spawn(function() -- Line: 7139
                    -- upvalues: Bind (copy), u859 (copy), ttvPart (ref), TrinityTearVariant (copy), RNG (ref), ts (ref), ttvMesh (ref)
                    for i = 1, 9 do
                        if not (Bind and (Bind.Parent and u859.Parent)) then
                            return;
                        end;

                        local SpinBeam = TrinityTearVariant.SpinBeam;
                        local CFrame_Angles_ret = CFrame.Angles(1.5707963267948966, 0, 0);
                        local CFrame_Angles = CFrame.Angles;
                        local v865 = RNG:NextNumber(-180, 180);
                        local v866 = ttvPart(SpinBeam, 0.2, u859, CFrame_Angles_ret * CFrame_Angles(0, 0, (math.rad(v865))));
                        local Rot = v866.Rot;
                        local v867 = RNG:NextNumber(-8, 8);
                        Rot.Orientation = Vector3.new(v867, 0, 0);
                        ts:Create(v866.Rot, TweenInfo.new(0.3, Enum.EasingStyle.Sine), {
                            Orientation = Vector3.new(0, 0, 100)
                        }):Play();
                        local _ = i;

                        for _, descendant in ipairs(v866:GetDescendants()) do
                            if descendant:IsA("Beam") then
                                ts:Create(descendant, TweenInfo.new(0.18, Enum.EasingStyle.Sine), {
                                    Width1 = 0
                                }):Play();
                            end;
                        end;

                        task.wait(0.06);
                    end;

                    if not (Bind.Parent and u859.Parent) then
                        return;
                    end;

                    for i = 1, 3 do
                        local v868 = RNG:NextNumber(-180, 180);
                        local v869 = RNG:NextNumber(-180, 180);
                        local v870 = RNG:NextNumber(-180, 180);
                        local Circle = TrinityTearVariant.after_spin.Circle;
                        local CFrame_new_ret2 = CFrame.new(u859.Position);
                        local v871 = RNG:NextNumber(1, 1.5);
                        local CFrame_fromOrientation_ret = CFrame.fromOrientation(math.rad(v868), math.rad(v869), (math.rad(v870)));
                        local CFrame_fromOrientation = CFrame.fromOrientation;
                        local v872 = RNG:NextNumber(-20, 20);
                        ttvMesh(Circle, CFrame_new_ret2, v871, CFrame_fromOrientation_ret, CFrame_fromOrientation(math.rad(v872), math.rad(v869), (math.rad(v870))));
                        local _ = i;
                    end;
                end);
            elseif p854.Event == "Land" then
                if Char == plr.Character then
                    if u745 then
                        u745();
                    end;

                    ttvLeap(Char, v858, Bind, p854);
                end;

                local v873 = v861 * TrinityTearVariant.bbb.CFrame;
                local u874 = TrinityTearVariant.bbb:Clone();
                u874.CanCollide = false;
                u874.CanQuery = false;
                u874.CanTouch = false;
                u874.Massless = true;
                u874.Transparency = 1;
                u874.Anchored = true;
                u874.CFrame = v873;
                u874.Parent = workspace.Thrown;
                task.delay(4, function() -- Line: 6647
                    -- upvalues: u874 (copy)
                    u874:Destroy();
                end);
                ttvEmit(u874);

                for _, child in ipairs(TrinityTearVariant.againn:GetChildren()) do
                    ttvMesh(child, v861);
                end;
            elseif p854.Event == "Arm" then
                ttvArm(Char, p854.Stage, TrinityTearVariant);
            elseif p854.Event == "Hit" or p854.Event == "Slam" then
                local v875 = game.ReplicatedStorage.Resources["Trinity Tear"];
                local _, v876 = emulateEnvironment(v875, {}, 10);

                if p854.Event == "Hit" then
                    local v877 = p854.Hit and p854.Hit:FindFirstChild("Torso");

                    if v877 then
                        local v878 = Shared.g_QuickWeldNew({
                            FX = v875.Hit,
                            Maid = v876._maid,
                            P = v877
                        });
                        v878:ScaleTo(0.3);
                        LifeScale({
                            Scale = 0.3,
                            FX = v878
                        });
                        PlayAttachment(v878);
                    end;
                else
                    local CFrame_new_ret2 = CFrame.new(p854.Position);
                    local v879 = QuickFX({
                        FX = v875.Impact,
                        Anchor = CFrame_new_ret2,
                        Maid = v876._maid
                    });
                    v879:ScaleTo(0.8);
                    PlayAttachment(v879);
                    ts:Create(v879.ImpactFx.PointLight, TweenInfo.new(0.4, Enum.EasingStyle.Sine), {
                        Brightness = 0
                    }):Play();
                    local v880 = v875.IMP:Clone();
                    v880:ScaleTo(0.45);
                    PlayMesh({
                        T = 1,
                        Model = v880,
                        Anchor = CFrame_new_ret2 * CFrame.new(0, 6, 0) * CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0),
                        Info = TweenInfo.new(2.2, Enum.EasingStyle.Exponential)
                    });
                end;
            end;

            return CONTINUE;
        end;

        function v722.StepLog(p881, p882, p883, p884) -- Line: 7201
            -- upvalues: smartEmit (copy), CONTINUE (copy)
            local _ = p881.Char;
            local v885 = game.ReplicatedStorage.Resources.TestStuff.FixedAfterimage:Clone();
            game.Debris:AddItem(v885, 2);

            if v885 then
                v885.Parent = workspace.Thrown;
                v885.PrimaryPart.Anchored = true;
                v885:SetPrimaryPartCFrame(p881.Char.HumanoidRootPart.CFrame * p881.CFrameCounter);
                local v886 = v885:FindFirstChild("Humanoid").Animator:LoadAnimation(game.ReplicatedStorage.Resources.TestStuff.First);
                v886:Play();
                v886.TimePosition = p881.TimePos;
                v886:AdjustSpeed(0);
                local v887 = game.ReplicatedStorage.Resources.TestStuff.flash:Clone();
                v887.Parent = workspace.Thrown;
                v887.CFrame = v885.HumanoidRootPart.CFrame * CFrame.new(0, -0.5, 0);
                game:GetService("Debris"):AddItem(v887, 2);

                for _, descendant in pairs(v887:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") * 2);
                    end;
                end;

                game:GetService("Debris"):AddItem(v887);

                for _, child in pairs(v885:GetChildren()) do
                    if child:IsA("Part") or child:IsA("BodyPart") then
                        task.delay(0.2, function() -- Line: 7237
                            -- upvalues: child (copy)
                            game:GetService("TweenService"):Create(child, TweenInfo.new(0.3), {
                                Transparency = 1
                            }):Play();
                        end);
                    end;
                end;

                return CONTINUE;
            end;
        end;

        function v722.Transp(p888, p889, p890, p891) -- Line: 7247
            -- upvalues: ts (copy), CONTINUE (copy)
            for i = 1, 10 do
                local v892 = i % 2 == 0 and 0 or 1;
                local _ = i;

                for _, descendant in pairs(p888.Char:GetDescendants()) do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        ts:Create(descendant, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Transparency = v892
                        }):Play();
                    end;
                end;

                task.wait(0.3);
            end;

            for _, descendant in pairs(p888.Char:GetDescendants()) do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    ts:Create(descendant, TweenInfo.new(p888.FadeTime or 1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                end;
            end;

            return CONTINUE;
        end;

        function v722.ZombieCounterSequence(u893, p894, p895, p896) -- Line: 7286
            -- upvalues: RNG (copy), LifeScale (copy), PlayAttachment (copy), ts (copy), CONTINUE (copy)
            local Char = u893.Char;
            local Target = u893.Target;
            local Plan = u893.Plan;
            local Ids = u893.Ids;
            local StartCF = u893.StartCF;
            local Bind = u893.Bind;
            local u897 = u893.Delay or 0;

            if not (Char and (Target and (Plan and Bind))) then
                return;
            end;

            local ReplicatedStorage = game:GetService("ReplicatedStorage");
            local v898 = ReplicatedStorage.Clones:FindFirstChild(Char.Name);

            if not v898 then
                return;
            end;

            local u899 = v898:Clone();
            task.delay(6, function() -- Line: 7308
                -- upvalues: u899 (copy)
                if u899 and u899.Parent then
                    u899:Destroy();
                end;
            end);

            if u899.PrimaryPart then
                for _, child in pairs(u899:GetChildren()) do
                    if child:IsA("BasePart") then
                        child.Anchored = false;
                    end;

                    if child.Name == "Axe" then
                        child:Destroy();
                    end;
                end;

                local Resources2 = ReplicatedStorage:FindFirstChild("Resources");

                if Resources2 and (Resources2:FindFirstChild("Deagle") and Resources2:FindFirstChild("Deagle2")) then
                    for _, v in pairs({ Resources2.Deagle, Resources2.Deagle2 }) do
                        local v900 = v:Clone();
                        v900.Parent = u899;
                        local v901 = v900:FindFirstChildOfClass("Motor6D");

                        if v901 then
                            local v902 = tostring(v) == "Deagle2";
                            v901.Parent = v902 and u899:FindFirstChild("Left Arm") or u899:FindFirstChild("Right Arm");

                            if v901.Parent then
                                v901.Part0 = v901.Parent;
                                v901.Part1 = v900:FindFirstChild("Weapon") or v900:FindFirstChild("Weapon2");
                                v901.Name = v902 and "Weapon2" or "Weapon";
                            end;
                        end;
                    end;
                end;

                u899.HumanoidRootPart.Anchored = true;
                local u903 = {};

                for _, descendant in pairs(u899:GetDescendants()) do
                    if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                        if descendant.Transparency < 1 then
                            u903[#u903 + 1] = { descendant, descendant.Transparency };
                        end;

                        if descendant:IsA("BasePart") then
                            descendant.CollisionGroup = "nocol";
                            descendant.CanQuery = false;
                        end;

                        descendant.Transparency = 1;
                    end;
                end;

                u899.Parent = workspace.Thrown;
                u899:PivotTo(StartCF);
                local v904 = u899:FindFirstChildOfClass("Humanoid");

                if v904 then
                    v904 = v904:FindFirstChildOfClass("Animator");
                end;

                local u905 = {};

                if v904 then
                    local v906 = not v898:GetAttribute("prel");

                    if v906 then
                        v898:SetAttribute("prel", true);
                    end;

                    for _, v in ipairs(Ids) do
                        local Animation = Instance.new("Animation");
                        Animation.AnimationId = "rbxassetid://" .. v;
                        local v907 = v904:LoadAnimation(Animation);

                        if v906 then
                            v907:Play(0);
                            v907:Stop(0);
                        end;

                        u905[#u905 + 1] = v907;
                        Animation:Destroy();
                    end;
                end;

                task.spawn(function() -- Line: 7387
                    -- upvalues: u897 (copy), ReplicatedStorage (copy), Plan (copy), Bind (copy), Target (copy), u899 (copy), u893 (copy), RNG (ref), LifeScale (ref), PlayAttachment (ref), ts (ref), u903 (copy), u905 (copy)
                    if u897 > 0 then
                        task.wait(u897);
                    end;

                    local Shoot = ReplicatedStorage.Resources.crossfire.Shoot;
                    local u908 = { 78475853772213, 106743040410088, 88696877949568, 101959618056526, 133074822575914 };
                    local table_clone_ret = table.clone(u908);
                    local u909 = { 112517163509611, 135842663204283, 106490245490564, 89446656583976, 122808300603769, 103613250961371 };
                    local table_clone_ret2 = table.clone(u909);
                    local Highlight = Instance.new("Highlight");
                    Highlight.FillTransparency = 1;
                    Highlight.OutlineTransparency = 1;
                    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
                    Highlight.FillColor = Color3.new(1, 0, 0);
                    local u910 = 0;
                    local v911 = nil;

                    for i = 1, #Plan do
                        if not (Bind.Parent and (Target.Parent and (u899.Parent and not Bind:GetAttribute("Stop")))) then
                            break;
                        end;

                        local v912 = Plan[i];
                        local Position = Target.Position;
                        local v913 = math.cos(v912.ang) * v912.dist;
                        local v914 = math.sin(v912.ang) * v912.dist;
                        local v915 = Position + Vector3.new(v913, 0, v914);

                        if v911 then
                            v911:Stop(0);
                        end;

                        u899:PivotTo(CFrame.lookAt(v915, (Vector3.new(Target.Position.X, v915.Y, Target.Position.Z))));
                        task.spawn(function() -- Line: 7422
                            -- upvalues: u908 (ref), table_clone_ret (copy), u909 (ref), table_clone_ret2 (copy), u893 (ref), i (copy)
                            if #u908 == 0 then
                                u908 = table.clone(table_clone_ret);
                            end;

                            if #u909 == 0 then
                                u909 = table.clone(table_clone_ret2);
                            end;

                            local math_random_ret = math.random(1, #u908);
                            local v916 = u908[math_random_ret];
                            table.remove(u908, math_random_ret);
                            local math_random_ret2 = math.random(1, #u909);
                            local v917 = u909[math_random_ret2];
                            table.remove(u909, math_random_ret2);
                            shared.sfx({
                                SoundId = "rbxassetid://" .. tostring(v916),
                                CFrame = u893.Target.CFrame,
                                Volume = i > 2 and 1.35 or 1.5
                            }):Play();
                            shared.sfx({
                                Volume = 1.7,
                                SoundId = "rbxassetid://" .. tostring(v917),
                                CFrame = u893.Target.CFrame
                            }):Play();
                        end);
                        local v918 = RNG:NextNumber(0.8, 1.2) * 0.8;
                        local v919 = Shoot:Clone();
                        v919:PivotTo(u899:GetPivot() * CFrame.new(0, 0, -3) * CFrame.Angles(0, 3.141592653589793, 0));
                        v919.Parent = workspace.Thrown;
                        game.Debris:AddItem(v919, 3);
                        LifeScale({
                            Scale = 0.7,
                            FX = v919
                        });
                        PlayAttachment(v919);
                        PlayAttachment(v919);
                        v919:ScaleTo(v918);
                        local PointLight = Instance.new("PointLight");
                        PointLight.Brightness = 5 * v918;
                        PointLight.Color = Color3.new(1, 0.623529, 0.0980392);
                        PointLight.Range = 10 * v918;
                        PointLight.Parent = v919.PrimaryPart;
                        game.Debris:AddItem(PointLight, 0.05);
                        task.delay(0.025, function() -- Line: 7468
                            -- upvalues: Highlight (copy), Target (ref), ts (ref)
                            Highlight.Parent = Target.Parent;
                            Highlight.FillTransparency = 0;
                            ts:Create(Highlight, TweenInfo.new(0.05, Enum.EasingStyle.Sine), {
                                FillTransparency = 1
                            }):Play();
                        end);
                        u910 = u910 + 1;
                        local _ = i;
                        local u920 = u910;

                        for _, v in ipairs(u903) do
                            local v921 = v[1];

                            if v921.Parent then
                                v921.Transparency = v[2];
                            end;
                        end;

                        task.delay(v912.int * 0.6, function() -- Line: 7483
                            -- upvalues: u910 (ref), u920 (copy), u903 (ref)
                            if u910 ~= u920 then
                                return;
                            end;

                            for _, v in ipairs(u903) do
                                local v922 = v[1];

                                if v922.Parent then
                                    v922.Transparency = 1;
                                end;
                            end;
                        end);
                        v911 = u905[v912.trackidx];

                        if v911 then
                            v911:Play(0);
                            v911:AdjustSpeed(0);
                        end;

                        task.wait(v912.int);
                    end;

                    if v911 then
                        v911:Stop(0);
                    end;

                    Highlight:Destroy();

                    if u899 and u899.Parent then
                        u899:Destroy();
                    end;
                end);

                return CONTINUE;
            end;

            u899:Destroy();
        end;

        function v722.GammaShake(p923, p924, p925, p926) -- Line: 7519
            -- upvalues: CONTINUE (copy)
            local bind = p923.bind;
            local char = p923.char;
            local _ = char.PrimaryPart;

            if char == game.Players.LocalPlayer.Character then
                task.spawn(function() -- Line: 7529
                    -- upvalues: bind (copy), char (copy)
                    local v927 = tick();
                    game:GetService("TweenService"):Create(workspace.CurrentCamera, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        FieldOfView = 95
                    }):Play();
                    local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
                    ColorCorrectionEffect.Parent = game.Lighting;
                    game:GetService("TweenService"):Create(ColorCorrectionEffect, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Saturation = 0.1,
                        Contrast = 0.1,
                        Brightness = -0.015
                    }):Play();
                    task.delay(6, function() -- Line: 7553
                        -- upvalues: ColorCorrectionEffect (copy)
                        if ColorCorrectionEffect and ColorCorrectionEffect.Parent then
                            return ColorCorrectionEffect:Destroy();
                        end;
                    end);
                    local u928 = false;

                    local function dinner() -- Line: 7556
                        -- upvalues: u928 (ref), ColorCorrectionEffect (copy)
                        if u928 then
                            return;
                        end;

                        u928 = true;
                        game:GetService("TweenService"):Create(ColorCorrectionEffect, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Saturation = 0,
                            Contrast = 0,
                            Brightness = 0
                        }):Play();
                        game.Debris:AddItem(ColorCorrectionEffect, 0.3);
                    end;

                    bind:GetAttributeChangedSignal("fov"):Once(function() -- Line: 7569
                        -- upvalues: dinner (copy)
                        dinner();
                        game:GetService("TweenService"):Create(workspace.CurrentCamera, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            FieldOfView = game.Players.LocalPlayer:GetAttribute("S_FOV") or 70
                        }):Play();
                    end);
                    local u929;

                    if char == game.Players.LocalPlayer.Character then
                        u929 = Instance.new("ScreenGui");
                        u929.IgnoreGuiInset = true;
                        game.Debris:AddItem(u929, 8.5);
                        u929.ResetOnSpawn = false;
                        local v930 = game.ReplicatedStorage.Resources.Vignette2:Clone();
                        v930.ImageTransparency = 1;
                        v930.Parent = u929;
                        u929.Parent = game.Players.LocalPlayer.PlayerGui;
                    else
                        u929 = nil;
                    end;

                    local v932 = bind:GetAttributeChangedSignal("Boom"):Connect(function() -- Line: 7593
                        -- upvalues: u929 (ref), bind (ref)
                        shared.repfire({
                            Effect = "Camshake",
                            Last = 0.3,
                            Intensity = math.random(7, 9)
                        });

                        if u929 and u929:FindFirstChild("Vignette2") then
                            local v931 = bind:GetAttribute("Shot") and (bind:GetAttribute("Heavy") or 0) or 0;
                            game:GetService("TweenService"):Create(u929.Vignette2, TweenInfo.new(0.08, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                ImageTransparency = math.max(0, 0.25 - v931 * 0.225 - 0.2)
                            }):Play();
                        end;
                    end);
                    task.wait(0.3);

                    while task.wait(Random.new():NextNumber(0.1, 0.2)) and (bind and (bind.Parent and (tick() - v927 < 5 and not bind:GetAttribute("noshake")))) do
                        local v933;

                        if bind:GetAttribute("Shot") then
                            local v934 = bind:GetAttribute("Rate") or 0;
                            v933 = math.clamp(v934, 0, 3) * 0.4 + (bind:GetAttribute("Heavy") or 0) * 2.5 + (bind:GetAttribute("Grow") or 0) * 0.6;
                        else
                            v933 = 0;
                        end;

                        shared.repfire({
                            Effect = "Camshake",
                            Intensity = math.random(3, 5) + v933,
                            Last = Random.new():NextNumber(0.1, 0.2)
                        });

                        if u929 and u929:FindFirstChild("Vignette2") then
                            local v935 = bind:GetAttribute("Shot") and (bind:GetAttribute("Heavy") or 0) or 0;
                            game:GetService("TweenService"):Create(u929.Vignette2, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                ImageTransparency = 0.25 - v935 * 0.225
                            }):Play();
                        end;
                    end;

                    v932:Disconnect();
                    dinner();

                    if u929 and u929:FindFirstChild("Vignette2") then
                        game:GetService("TweenService"):Create(u929.Vignette2, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            ImageTransparency = 1
                        }):Play();
                        game.Debris:AddItem(u929, 0.6);
                    end;
                end);

                return CONTINUE;
            end;
        end;

        function v722.GammaRise(u936, p937, p938, p939) -- Line: 7653
            -- upvalues: CONTINUE (copy)
            local bind = u936.bind;
            local char = u936.char;
            local _ = u936.pos;
            local bp = u936.bp;
            local Finale = u936.Finale;
            local PrimaryPart = char.PrimaryPart;

            if PrimaryPart and (bp and char == game.Players.LocalPlayer.Character) then
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local _, u940 = Destruction.RideOf(char);

                if u940 then
                    if typeof(u936.final) == "CFrame" then
                        u940 = u940:PointToObjectSpace(u936.final.Position);
                    else
                        u940 = false;
                    end;
                end;

                local u941 = tick();
                local u942 = 0;
                local u943 = nil;
                u943 = shared.loop(function() -- Line: 7673
                    -- upvalues: bp (copy), u943 (ref), u940 (copy), Destruction (copy), char (copy), u941 (copy), u936 (copy), u942 (ref)
                    if not (bp and bp.Parent) then
                        return u943();
                    end;

                    local v944 = u940 and bp:GetAttribute("RideL");

                    if typeof(v944) ~= "Vector3" or not Destruction.RideOf(char) then
                        v944 = nil;
                    end;

                    if tick() - u941 > 3 then
                        if v944 then
                            bp:SetAttribute("RideL", (Vector3.new(v944.X, u940.Y, v944.Z)));

                            return u943();
                        end;

                        bp.Position = Vector3.new(bp.Position.X, u936.Finale, bp.Position.Z);
                        char.Communicate:FireServer({
                            Goal = "adjust bp",
                            BP = bp,
                            Pos = bp.Position
                        });

                        return u943();
                    end;

                    local v945 = tick() - u941;

                    if v945 < 0.55 then
                        local v946 = v945 / 0.55;
                        u942 = 2.175 * (v946 * v946 * (3 - 2 * v946));
                    else
                        u942 = u942 * 0.935;
                    end;

                    if v944 then
                        bp:SetAttribute("RideL", v944 + Vector3.new(0, u942, 0));
                    else
                        local v947 = bp;
                        v947.Position = v947.Position + Vector3.new(0, u942, 0);
                    end;

                    if v945 >= 0.55 and u942 <= 0.05 then
                        if v944 then
                            local Attribute = bp:GetAttribute("RideL");
                            local Vector3_new_ret = Vector3.new(Attribute.X, u940.Y, Attribute.Z);

                            for i = 1, 15 do
                                bp:SetAttribute("RideL", Attribute:Lerp(Vector3_new_ret, i / 15));
                                task.wait();
                                local _ = i;
                            end;

                            return u943();
                        end;

                        local Position = bp.Position;
                        local Vector3_new_ret = Vector3.new(Position.X, u936.Finale, Position.Z);

                        for i = 1, 15 do
                            bp.Position = Position:Lerp(Vector3_new_ret, i / 15);
                            task.wait();
                            local _ = i;
                        end;

                        char.Communicate:FireServer({
                            Goal = "adjust bp",
                            BP = bp,
                            Pos = Vector3_new_ret
                        });

                        return u943();
                    end;
                end, 60);
            elseif char == game.Players.LocalPlayer.Character then
                warn("[GammaRise] bp not replicated");
            end;

            if PrimaryPart then
                task.spawn(function() -- Line: 7735
                    -- upvalues: char (copy), bind (copy), Finale (copy)
                    shared.repfire({
                        Effect = "JustMod",
                        Mod = "v2 port",
                        Event = "FirstEvent",
                        Char = char,
                        bind = bind,
                        pos = Finale
                    });
                end);
            end;

            return CONTINUE;
        end;

        function v722.Ult1Clones(u948, p949, p950, p951) -- Line: 7758
            -- upvalues: plr (copy), smartEmit (copy), incam (copy), CONTINUE (copy)
            local Char = u948.Char;
            local Bind = u948.Bind;
            local undeadult1 = game.ReplicatedStorage.Resources.undeadult1;
            local u952 = game.ReplicatedStorage.Resources.Clone_RigUndead:Clone();
            u952:SetPrimaryPartCFrame(CFrame.new(2000000000, 2000000000, 2000000000));
            u952.Parent = workspace.Thrown;
            u952.PrimaryPart.Anchored = true;
            u952.Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
            u952.Humanoid:ApplyDescription(Char.Humanoid:GetAppliedDescription());
            local u953 = { 94827935139882, 111599951078351, 74215364353474, 132749838922366, 133173045976323, 134424511796090 };

            for _, descendant in pairs(u952:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.CollisionGroup = "untouchable";
                    descendant.Massless = true;
                    descendant.CanCollide = false;
                    descendant.CanTouch = false;
                    descendant.CanQuery = false;
                end;
            end;

            local u954 = { u952 };
            local u955 = nil;

            local function Smoke() -- Line: 7793
                -- upvalues: u955 (ref), undeadult1 (copy), Bind (copy), Char (copy)
                u955 = true;
                local u956 = undeadult1.frontsmoke:Clone();
                task.delay(8, function() -- Line: 7796
                    -- upvalues: u956 (copy)
                    if u956 and u956.Parent then
                        u956:Destroy();
                    end;
                end);
                u956.Parent = game.Workspace.Thrown;
                task.spawn(function() -- Line: 7803
                    -- upvalues: Bind (ref), u956 (copy), Char (ref)
                    local v957 = tick();

                    while tick() - v957 < 4 and (Bind and (Bind.Parent and u956.Parent)) do
                        u956:PivotTo(CFrame.new(Char:GetPivot().Position));
                        game:GetService("RunService").RenderStepped:Wait();
                    end;

                    for _, descendant in pairs(u956:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
            end;

            local u958 = { 97064577040088, 114710713875782, 118531875536019, 117744690256194 };
            local table_clone_ret = table.clone(u958);
            local Random_new_ret = Random.new();
            local u959 = {};
            task.spawn(function() -- Line: 7824
                -- upvalues: Bind (copy), u959 (copy)
                while Bind and Bind.Parent do
                    for i, v in pairs(u959) do
                        if i.Parent and (i.PrimaryPart and (v.Parent and (v.Value and v.Value.Parent))) then
                            local Position = v.Value:GetPivot().Position;
                            local Position2 = i.PrimaryPart.Position;
                            local Vector3_new_ret = Vector3.new(Position.X - Position2.X, 0, Position.Z - Position2.Z);

                            if Vector3_new_ret.Magnitude > 0.1 and i.PrimaryPart.CFrame.LookVector:Dot(Vector3_new_ret.Unit) < 0.9998 then
                                i:PivotTo(CFrame.new(Position2, Position2 + Vector3_new_ret));
                            end;
                        else
                            u959[i] = nil;
                        end;
                    end;

                    game:GetService("RunService").Heartbeat:Wait();
                end;
            end);
            local u960 = 0;

            local function cloneit(p961) -- Line: 7843
                -- upvalues: u960 (ref), u955 (ref), Smoke (copy), plr (ref), Char (copy), u952 (copy), u954 (copy), Bind (copy), u959 (copy), u953 (copy), undeadult1 (copy), smartEmit (ref), u958 (ref), table_clone_ret (copy), Random_new_ret (copy), u948 (copy), incam (ref)
                u960 = u960 + 1;

                if u960 == 1 and not u955 then
                    Smoke();
                end;

                local v962 = plr.Character and plr.Character.PrimaryPart;

                if not (Char == plr.Character or v962 and (v962.Position - p961.Position).Magnitude < 25 or shared.cull.work(p961.Position, 6)) then
                    return;
                end;

                local u963 = u952:Clone();
                task.delay(4, function() -- Line: 7856
                    -- upvalues: u963 (copy)
                    if u963 and u963.Parent then
                        u963:Destroy();
                    end;
                end);
                u963:SetPrimaryPartCFrame(p961);
                u963.Parent = workspace.Thrown;
                u963:SetPrimaryPartCFrame(p961);
                table.insert(u954, u963);
                local SpinTarget = Bind:FindFirstChild("SpinTarget");

                if SpinTarget and SpinTarget.Value then
                    u959[u963] = SpinTarget;
                end;

                local Animation = Instance.new("Animation");
                Animation.AnimationId = "rbxassetid://" .. u953[math.random(1, #u953)];
                local u964 = u963.Humanoid:LoadAnimation(Animation);
                u964:Play();
                u964.TimePosition = 0.04;
                local u965 = u964:GetMarkerReachedSignal("end"):Connect(function() -- Line: 7874
                    -- upvalues: u964 (copy)
                    u964:AdjustSpeed(0);
                end);
                local u966 = undeadult1.Emit:Clone();
                task.delay(4, function() -- Line: 7879
                    -- upvalues: u966 (copy)
                    if u966 and u966.Parent then
                        u966:Destroy();
                    end;
                end);
                u966:PivotTo(u963:GetPivot() * CFrame.new(0, -u963.PrimaryPart.Size.Y * 1.5, 0));
                u966.Parent = game.Workspace.Thrown;

                for _, descendant in pairs(u966:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                    end;
                end;

                task.delay(0.05, function() -- Line: 7893
                    -- upvalues: u958 (ref), table_clone_ret (ref), u963 (copy), Random_new_ret (ref), smartEmit (ref)
                    if #u958 == 0 then
                        u958 = table.clone(table_clone_ret);
                    end;

                    local math_random_ret = math.random(1, #u958);
                    local v967 = u958[math_random_ret];
                    table.remove(u958, math_random_ret);
                    local shared_sfx_ret = shared.sfx({
                        SoundId = "rbxassetid://" .. tostring(v967),
                        CFrame = u963:GetPivot(),
                        Volume = Random_new_ret:NextNumber(1.25, 1.6)
                    });
                    shared_sfx_ret:Play();
                    local Volume = shared_sfx_ret.Volume;
                    local PlaybackSpeed = shared_sfx_ret.PlaybackSpeed;
                    local v968 = Random_new_ret:NextNumber(0, 0.1);
                    local v969 = Random_new_ret:NextNumber(0.1, 0.2);
                    local v970, v971;

                    if math.random(1, 2) == 2 then
                        v970 = Volume - v969;
                        v971 = PlaybackSpeed - v968;
                    else
                        v970 = Volume + v969;
                        v971 = PlaybackSpeed + v968;
                    end;

                    game:GetService("TweenService"):Create(shared_sfx_ret, TweenInfo.new(Random_new_ret:NextNumber(0.35, 1), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Volume = math.max(v970, 0),
                        PlaybackSpeed = v971
                    }):Play();

                    for i = 1, 2 do
                        local u972 = game.ReplicatedStorage.Resources.undeadult1.ShootAttach:Clone();
                        task.delay(2, function() -- Line: 7926
                            -- upvalues: u972 (copy)
                            u972:Destroy();
                        end);
                        local v973 = i == 1 and u963:FindFirstChild("Deagle") or u963:FindFirstChild("Deagle2");
                        local v974;

                        if v973 then
                            u972.Parent = v973:FindFirstChild(i == 1 and "Weapon" or "Weapon2");
                            v974 = i;

                            for _, descendant in pairs(u972:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;
                        else
                            v974 = i;
                        end;
                    end;

                    local PointLight = Instance.new("PointLight");
                    PointLight.Brightness = 10;
                    PointLight.Color = Color3.new(1, 0.623529, 0.0980392);
                    PointLight.Range = 20;
                    PointLight.Parent = u963.PrimaryPart;
                    game.Debris:AddItem(PointLight, 0.05);
                end);
                game.Debris:AddItem(Animation, 1);
                task.delay(u948.FadeStart + Random.new():NextNumber(0, 0.1), function() -- Line: 7963
                    -- upvalues: u963 (copy), incam (ref), u948 (ref), u965 (ref)
                    if not u963.Parent then
                        return;
                    end;

                    if u963.PrimaryPart and (not incam(u963.PrimaryPart.Position) or (u963.PrimaryPart.Position - workspace.CurrentCamera.CFrame.Position).Magnitude > 150) then
                        u963:Destroy();

                        return;
                    end;

                    local v975 = 0;
                    local v976 = {};

                    for _, descendant in ipairs(u963:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and descendant.Transparency < 1) then
                            v975 = v975 + 1;
                            v976[v975] = descendant;
                        end;
                    end;

                    local v977 = (u948.FadeTime or 1) * Random.new():NextNumber(0.6, 0.75) / 2;

                    for i = 0, 1 do
                        local v978 = i / 2 * 0.85 + 0.15;
                        local _ = i;

                        for i2 = 1, v975 do
                            v976[i2].LocalTransparencyModifier = v978;
                            local _ = i2;
                        end;

                        task.wait(v977);

                        if not u963.Parent then
                            return;
                        end;

                        if u963.PrimaryPart and not incam(u963.PrimaryPart.Position) then
                            u963:Destroy();

                            return;
                        end;
                    end;

                    u963:Destroy();
                    u965:Disconnect();
                end);
            end;

            local u979 = Bind:GetAttributeChangedSignal("CloneUpdate"):Connect(function() -- Line: 8003
                -- upvalues: cloneit (copy), Bind (copy)
                cloneit(require(game.ReplicatedStorage.Destruction).RideMap({
                    CF = Bind:GetAttribute("CloneUpdate")
                }).CF);
            end);
            task.delay(4, function() -- Line: 8007
                -- upvalues: u979 (ref), u954 (copy)
                u979:Disconnect();

                for _, v in pairs(u954) do
                    local _, result = pcall(function() -- Line: 8010
                        -- upvalues: v (copy)
                        v:Destroy();
                    end);

                    if result then
                        warn(result);
                    end;
                end;
            end);

            return CONTINUE;
        end;

        function v722.Chartransparencytween(u980, p981, p982, p983) -- Line: 8021
            -- upvalues: CONTINUE (copy)
            local char = u980.char;
            local v984 = u980.Style or Enum.EasingStyle.Quad;
            local v985 = u980.Direction or Enum.EasingDirection.Out;
            local v986 = u980.Time or 0.3;
            local u987 = 0;
            local u988 = {};

            for _, descendant in ipairs(char:GetDescendants()) do
                if (descendant:IsA("Decal") or descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and (descendant.Transparency < 1 or u980.reset and (descendant.Transparency == 1 and descendant:GetAttribute("wasvisible")))) and not descendant.Name:find("Hitbox")) and descendant.Name ~= "FakeHead" then
                    u987 = u987 + 1;
                    u988[u987] = descendant;
                end;
            end;

            local u989 = {
                fadeTime = 0.15,
                steps = 4,
                stepTime = 0.0375,
                seq = 0,
                cancelled = false,
                bindCon = nil,
                parts = u988,
                pn = u987,
                time = v986,
                style = v984,
                dir = v985
            };
            task.spawn(function() -- Line: 8061
                -- upvalues: u980 (copy), u989 (copy), u987 (ref), u988 (copy)
                local reset = u980.reset;

                for i = 1, 4 do
                    task.wait(0.0375);

                    if u989.cancelled then
                        return;
                    end;

                    local v990 = i * 0.25;

                    if reset then
                        v990 = 1 - v990;
                    end;

                    local _ = i;

                    for i2 = 1, u987 do
                        local v991;

                        if u988[i2] and u988[i2].Parent then
                            u988[i2].LocalTransparencyModifier = v990;

                            if u980.reset then
                                u988[i2].Transparency = v990;
                                v991 = i2;
                            else
                                v991 = i2;
                            end;
                        else
                            v991 = i2;
                        end;
                    end;
                end;
            end);

            if u980.bind and not u980.reset then
                local bind = u980.bind;
                local u992 = nil;
                u992 = bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 8086
                    -- upvalues: bind (copy), u987 (ref), u988 (copy), u992 (ref)
                    if not bind.Parent then
                        for i = 1, u987 do
                            local v993;

                            if u988[i] and u988[i].Parent then
                                u988[i].LocalTransparencyModifier = 0;
                                v993 = i;
                            else
                                v993 = i;
                            end;
                        end;

                        if u992 then
                            u992:Disconnect();
                        end;
                    end;
                end);
                task.delay(4.5, function() -- Line: 8097
                    -- upvalues: u992 (ref)
                    if u992 and u992.Connected then
                        u992:Disconnect();
                    end;
                end);
            end;

            if not u980.reset then
                local u994 = false;

                local function restore() -- Line: 8104
                    -- upvalues: u994 (ref), u989 (copy), u987 (ref), u988 (copy)
                    if u994 then
                        return;
                    end;

                    u994 = true;
                    u989.cancelled = true;

                    for i = 1, u987 do
                        local v995;

                        if u988[i] and u988[i].Parent then
                            u988[i].LocalTransparencyModifier = 0;
                            v995 = i;
                        else
                            v995 = i;
                        end;
                    end;
                end;

                local u996 = nil;
                u996 = char.ChildAdded:Connect(function(p997) -- Line: 8116
                    -- upvalues: u994 (ref), u989 (copy), u987 (ref), u988 (copy), u996 (ref)
                    if p997.Name == "RestoreVisibility" then
                        if not u994 then
                            u994 = true;
                            u989.cancelled = true;

                            for i = 1, u987 do
                                local v998;

                                if u988[i] and u988[i].Parent then
                                    u988[i].LocalTransparencyModifier = 0;
                                    v998 = i;
                                else
                                    v998 = i;
                                end;
                            end;
                        end;

                        u996:Disconnect();
                    end;
                end);
                task.delay(10, function() -- Line: 8122
                    -- upvalues: u994 (ref), u989 (copy), u987 (ref), u988 (copy), u996 (ref)
                    if not u994 then
                        u994 = true;
                        u989.cancelled = true;

                        for i = 1, u987 do
                            local v999;

                            if u988[i] and u988[i].Parent then
                                u988[i].LocalTransparencyModifier = 0;
                                v999 = i;
                            else
                                v999 = i;
                            end;
                        end;
                    end;

                    if u996 then
                        u996:Disconnect();
                    end;
                end);
            end;

            return CONTINUE;
        end;

        function v722.ZombieCounterFlash(u1000, p1001, p1002, p1003) -- Line: 8132
            -- upvalues: zombieFlashState (copy), Shared (copy), CONTINUE (copy)
            local Char = u1000.Char;

            if Char then
                local v1004 = u1000.Style or Enum.EasingStyle.Quad;
                local v1005 = u1000.Direction or Enum.EasingDirection.Out;
                local v1006 = u1000.Time or 0.3;

                if u1000.Phase == "start" then
                    local u1007 = 0;
                    local u1008 = {};

                    for _, descendant in ipairs(Char:GetDescendants()) do
                        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and (descendant.Transparency < 1 and not descendant.Name:find("Hitbox"))) then
                            u1007 = u1007 + 1;
                            u1008[u1007] = descendant;
                        end;
                    end;

                    local u1009 = {
                        fadeTime = 0.235,
                        steps = 6,
                        stepTime = 0.03916666666666666,
                        seq = 0,
                        cancelled = false,
                        bindCon = nil,
                        parts = u1008,
                        pn = u1007,
                        time = v1006,
                        style = v1004,
                        dir = v1005
                    };
                    zombieFlashState[Char] = u1009;
                    task.spawn(function() -- Line: 8171
                        -- upvalues: u1009 (copy), u1007 (ref), u1008 (copy)
                        for i = 1, 6 do
                            task.wait(0.03916666666666666);

                            if u1009.cancelled then
                                return;
                            end;

                            local v1010 = i * 0.16666666666666666;
                            local _ = i;

                            for i2 = 1, u1007 do
                                local v1011;

                                if u1008[i2] and u1008[i2].Parent then
                                    u1008[i2].LocalTransparencyModifier = v1010;
                                    v1011 = i2;
                                else
                                    v1011 = i2;
                                end;
                            end;
                        end;
                    end);

                    if u1000.bind then
                        local bind = u1000.bind;
                        local u1012 = nil;
                        u1012 = bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 8187
                            -- upvalues: bind (copy), u1009 (copy), u1007 (ref), u1008 (copy), zombieFlashState (ref), Char (copy), u1012 (ref)
                            if not bind.Parent then
                                u1009.cancelled = true;

                                for i = 1, u1007 do
                                    local v1013;

                                    if u1008[i] and u1008[i].Parent then
                                        u1008[i].LocalTransparencyModifier = 0;
                                        v1013 = i;
                                    else
                                        v1013 = i;
                                    end;
                                end;

                                if zombieFlashState[Char] == u1009 then
                                    zombieFlashState[Char] = nil;
                                end;

                                if u1012 then
                                    u1012:Disconnect();
                                end;
                            end;
                        end);
                        u1009.bindCon = u1012;
                        task.delay(3.5, function() -- Line: 8202
                            -- upvalues: u1012 (ref)
                            if u1012 and u1012.Connected then
                                u1012:Disconnect();
                            end;
                        end);
                    end;

                    local originallibrary = Shared.originallibrary;
                    local v1014 = game.ReplicatedStorage.Resources.crossfire.Jump:Clone();
                    v1014:PivotTo(Char:GetPivot() * CFrame.new(0, -Char.PrimaryPart.Size.Y * 0.5, 0));
                    v1014.Parent = game.Workspace.Thrown;
                    game.Debris:AddItem(v1014, 3);
                    originallibrary.PlayAttachment(v1014);

                    for _, v in pairs({
                        Char["Left Leg"],
                        Char["Right Leg"],
                        Char["Right Arm"],
                        Char["Left Arm"]
                    }) do
                        local u1015 = game.ReplicatedStorage.Resources.crossfire.TrailArm:Clone();
                        game.Debris:AddItem(u1015, 3);
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = u1015;
                        Weld.Part1 = v;
                        Weld.Parent = u1015;
                        u1015.Parent = game.Workspace.Thrown;
                        task.delay(0.1, function() -- Line: 8231
                            -- upvalues: u1015 (copy), originallibrary (copy)
                            for _, descendant in pairs(u1015:GetDescendants()) do
                                if descendant:IsA("Trail") then
                                    originallibrary.PlayTween(descendant, {
                                        Time = 0.2,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 0.2);
                                end;
                            end;
                        end);
                    end;
                elseif u1000.Phase == "tp" then
                    local u1016 = zombieFlashState[Char];
                    local v1017 = u1000.Int or 0.1;

                    if u1016 then
                        u1016.seq = u1016.seq + 1;
                        local seq = u1016.seq;
                        local parts = u1016.parts;
                        local pn = u1016.pn;
                        task.spawn(function() -- Line: 8287
                            -- upvalues: u1016 (copy), seq (copy), pn (copy), parts (copy)
                            for i = 1, 3 do
                                if u1016.seq ~= seq or u1016.cancelled then
                                    return;
                                end;

                                local v1018 = 1 - i / 3;
                                local _ = i;

                                for i2 = 1, pn do
                                    local v1019;

                                    if parts[i2] and parts[i2].Parent then
                                        parts[i2].LocalTransparencyModifier = v1018;
                                        v1019 = i2;
                                    else
                                        v1019 = i2;
                                    end;
                                end;

                                task.wait(0.016666666666666666);
                            end;
                        end);
                        task.delay(v1017 * 0.6, function() -- Line: 8302
                            -- upvalues: u1016 (copy), seq (copy), pn (copy), parts (copy)
                            if u1016.seq ~= seq or u1016.cancelled then
                                return;
                            end;

                            local v1020 = u1016.steps or 6;
                            local v1021 = (u1016.fadeTime or 0.235) / v1020;

                            for i = 1, v1020 do
                                if u1016.seq ~= seq or u1016.cancelled then
                                    return;
                                end;

                                task.wait(v1021);
                                local v1022 = i / v1020;
                                local _ = i;

                                for i2 = 1, pn do
                                    local v1023;

                                    if parts[i2] and parts[i2].Parent then
                                        parts[i2].LocalTransparencyModifier = v1022;
                                        v1023 = i2;
                                    else
                                        v1023 = i2;
                                    end;
                                end;
                            end;
                        end);
                    else
                        local u1024 = 0;
                        local u1025 = {};

                        for _, descendant in pairs(Char:GetDescendants()) do
                            if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
                                u1024 = u1024 + 1;
                                u1025[u1024] = descendant;
                            end;
                        end;

                        task.spawn(function() -- Line: 8327
                            -- upvalues: u1024 (ref), u1025 (copy)
                            for i = 1, 3 do
                                local v1026 = 1 - i / 3;
                                local _ = i;

                                for i2 = 1, u1024 do
                                    local v1027;

                                    if u1025[i2] and u1025[i2].Parent then
                                        u1025[i2].LocalTransparencyModifier = v1026;
                                        v1027 = i2;
                                    else
                                        v1027 = i2;
                                    end;
                                end;

                                task.wait(0.024999999999999998);
                            end;
                        end);
                        task.delay(v1017 * 0.6, function() -- Line: 8341
                            -- upvalues: u1024 (ref), u1025 (copy)
                            for i = 1, 6 do
                                task.wait(0.012499999999999999);
                                local v1028 = i / 6;
                                local _ = i;

                                for i2 = 1, u1024 do
                                    local v1029;

                                    if u1025[i2] and u1025[i2].Parent then
                                        u1025[i2].LocalTransparencyModifier = v1028;
                                        v1029 = i2;
                                    else
                                        v1029 = i2;
                                    end;
                                end;
                            end;
                        end);
                    end;
                elseif u1000.Phase == "lerpto" then
                    if not (u1000.targ and Char.PrimaryPart) then
                        return;
                    end;

                    local PrimaryPart = Char.PrimaryPart;
                    local u1030 = tick();
                    local CFrame2 = PrimaryPart.CFrame;
                    local u1031 = nil;
                    u1031 = game:GetService("RunService").RenderStepped:Connect(function(p1032) -- Line: 8361
                        -- upvalues: u1000 (copy), u1031 (ref), u1030 (copy), PrimaryPart (copy), CFrame2 (copy)
                        local targ = u1000.targ;

                        if not (targ and (targ.Parent and (u1000.bind and (u1000.bind.Parent and not u1000.bind:GetAttribute("Stop"))))) then
                            return u1031:Disconnect();
                        end;

                        local LookVector = targ.CFrame.LookVector;
                        local v1033 = targ.Position + Vector3.new(LookVector.X, 0, LookVector.Z).Unit * 0.001;
                        local CFrame_lookAt_ret = CFrame.lookAt(v1033, (Vector3.new(targ.Position.X, v1033.Y, targ.Position.Z)));
                        local v1034 = (tick() - u1030) / 0.16;
                        local math_min_ret = math.min(v1034, 1);

                        if math_min_ret < 1 then
                            PrimaryPart.CFrame = CFrame2:Lerp(CFrame_lookAt_ret, 1 - (1 - math_min_ret) ^ 2);

                            return;
                        end;

                        local v1035 = 1 - math.exp(-p1032 / 0.04);
                        PrimaryPart.CFrame = PrimaryPart.CFrame:Lerp(CFrame_lookAt_ret, v1035);
                    end);
                    task.delay(5, function() -- Line: 8381
                        -- upvalues: u1031 (ref)
                        if u1031 then
                            u1031:Disconnect();
                        end;
                    end);
                elseif u1000.Phase == "end" then
                    local u1036 = zombieFlashState[Char];
                    local u1037, u1038;

                    if u1036 then
                        u1036.seq = u1036.seq + 1;
                        u1037 = u1036.parts;
                        u1038 = u1036.pn;
                    else
                        u1038 = 0;
                        u1037 = {};

                        for _, descendant in ipairs(Char:GetDescendants()) do
                            if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and not descendant.Name:find("Hitbox")) then
                                u1038 = u1038 + 1;
                                u1037[u1038] = descendant;
                            end;
                        end;
                    end;

                    task.spawn(function() -- Line: 8409
                        -- upvalues: u1038 (ref), u1037 (ref), u1036 (copy), zombieFlashState (ref), Char (copy)
                        for i = 0, 6 do
                            if i > 0 then
                                task.wait(0.016666666666666666);
                            end;

                            local v1039 = (6 - i) * 0.16666666666666666;
                            local _ = i;

                            for i2 = 1, u1038 do
                                local v1040 = u1037[i2];
                                local v1041;

                                if v1040 and v1040.Parent then
                                    v1040.LocalTransparencyModifier = v1039;
                                    v1041 = i2;
                                else
                                    v1041 = i2;
                                end;
                            end;
                        end;

                        if u1036 and zombieFlashState[Char] == u1036 then
                            zombieFlashState[Char] = nil;

                            if u1036.bindCon and u1036.bindCon.Connected then
                                u1036.bindCon:Disconnect();
                            end;
                        end;
                    end);

                    if u1000.StartCF and Char.PrimaryPart then
                        local PrimaryPart = Char.PrimaryPart;
                        local u1042 = tick();
                        local CFrame2 = PrimaryPart.CFrame;
                        local u1043 = nil;
                        u1043 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 8436
                            -- upvalues: u1042 (copy), PrimaryPart (copy), CFrame2 (copy), u1000 (copy), u1043 (ref)
                            local v1044 = (tick() - u1042) / 0.15;
                            local math_min_ret = math.min(v1044, 1);
                            PrimaryPart.CFrame = CFrame2:Lerp(u1000.StartCF, 1 - (1 - math_min_ret) ^ 2);

                            if math_min_ret >= 1 then
                                u1043:Disconnect();
                            end;
                        end);
                    end;

                    local libraryNew = require(game.ReplicatedStorage.Emotes.VFX.VfxMods.libraryNew);
                    local v1045 = game.ReplicatedStorage.Resources.crossfire.Jump:Clone();
                    v1045:PivotTo(CFrame.new(Char:GetPivot() * CFrame.new(0, -Char.PrimaryPart.Size.Y * 0.5, 0).Position));
                    v1045.Parent = game.Workspace.Thrown;
                    game.Debris:AddItem(v1045, 3);
                    libraryNew.PlayAttachment(v1045);

                    for _, v in pairs({
                        Char["Left Leg"],
                        Char["Right Leg"],
                        Char["Right Arm"],
                        Char["Left Arm"]
                    }) do
                        local u1046 = game.ReplicatedStorage.Resources.crossfire.TrailArm:Clone();
                        game.Debris:AddItem(u1046, 3);
                        local Weld = Instance.new("Weld");
                        Weld.Part0 = u1046;
                        Weld.Part1 = v;
                        Weld.Parent = u1046;
                        u1046.Parent = game.Workspace.Thrown;
                        task.delay(0.25, function() -- Line: 8466
                            -- upvalues: u1046 (copy), libraryNew (copy)
                            for _, descendant in pairs(u1046:GetDescendants()) do
                                if descendant:IsA("Trail") then
                                    libraryNew.PlayTween(descendant, {
                                        Time = 0.2,
                                        EasingStyle = "Sine",
                                        Goal = {
                                            Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                        }
                                    });
                                    game.Debris:AddItem(descendant, 0.2);
                                end;
                            end;
                        end);
                    end;
                end;

                return CONTINUE;
            end;
        end;

        function v722.BlitzHitEffect(p1047, p1048, p1049, p1050) -- Line: 8517
            -- upvalues: smartEmit (copy), CONTINUE (copy)
            local TestStuff = game.ReplicatedStorage.Resources.TestStuff;
            local v1051;

            if p1047.Heavy then
                v1051 = TestStuff.timeblitzH:Clone();
            else
                v1051 = TestStuff.timeblitz:Clone();
            end;

            game.Debris:AddItem(v1051, 1.5);
            v1051.Parent = workspace.Thrown;
            v1051.CFrame = p1047.Char.PrimaryPart.CFrame * CFrame.new(0, 0, -3.75) * CFrame.Angles(0, 3.141592653589793, 0);
            v1051.Anchored = false;
            v1051.Massless = true;
            game:GetService("Debris"):AddItem(v1051, 5);
            local WeldConstraint = Instance.new("WeldConstraint");
            WeldConstraint.Part0 = p1047.Char.PrimaryPart;
            WeldConstraint.Part1 = v1051;
            WeldConstraint.Parent = v1051;

            for _, descendant in pairs(v1051:GetDescendants()) do
                if descendant:IsA("ParticleEmitter") then
                    if descendant.Name:match("circle") or descendant.Name:match("punchimpact") then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") * 2);
                    else
                        smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                    end;
                end;
            end;

            return CONTINUE;
        end;

        return v722;
    end)()
}) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;