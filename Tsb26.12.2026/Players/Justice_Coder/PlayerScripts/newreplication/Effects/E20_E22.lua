-- ModuleScript: E20_E22
-- Path: Players/Justice_Coder/PlayerScripts/newreplication/Effects/E20_E22

-- Decompiled with Potassium's decompiler.

local v1 = {};

for _, v in ipairs({ (function(...) -- Line: 3
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local ray = Shared.ray;
        local pieces = Shared.pieces;
        local LifeScale = Shared.LifeScale;
        local QuickFX = Shared.QuickFX;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            BrutalBeatdown = function(u2, p3, p4, p5) -- Line: 24, Name: BrutalBeatdown
                -- upvalues: plr (copy), Shared (copy), ray (copy), rnum (copy), smartEmit (copy), ts (copy), CONTINUE (copy)
                local Root = u2.Root;
                local Parent = Root.Parent;
                local Bind = u2.Bind;
                local v6 = nil;

                for _, v in pairs(Parent.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. u2.Id then
                        v6 = v;
                        break;
                    end;
                end;

                if v6 then
                    local u7 = nil;
                    local v11 = Bind:GetAttributeChangedSignal("Slam"):Connect(function() -- Line: 42
                        -- upvalues: Bind (copy), Root (copy), u7 (ref)
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        local Attribute = Bind:GetAttribute("Slam");
                        local v8, v9 = Destruction.RideOf(Root);
                        local v10 = v8 and (v9 and Destruction.RideShift) and Destruction.RideShift(v8);
                        u7 = typeof(Attribute) == "Vector3" and (v10 and {
                            Ride = v8,
                            Local = v9:PointToObjectSpace(v10 * Attribute),
                            Raw = Attribute
                        }) or nil;
                    end);
                    local BodyVelocity = Instance.new("BodyVelocity");

                    local function go(p12, p13) -- Line: 51
                        -- upvalues: Parent (copy), plr (ref), BodyVelocity (copy)
                        if Parent ~= plr.Character then
                            return;
                        end;

                        BodyVelocity:SetAttribute("Speed", p13 or 60);
                    end;

                    local u14 = {};
                    local _ = game.ReplicatedStorage.Resources.Tornado.Effects;
                    local BatBarrageEffects = game.ReplicatedStorage.Resources.BatBarrageEffects;
                    local CFrame2 = Root.CFrame;
                    BodyVelocity.Name = "moveme";
                    BodyVelocity.MaxForce = Vector3.new(40000, 0, 40000);
                    BodyVelocity:SetAttribute("Speed", 200);
                    BodyVelocity:SetAttribute("Goto", 5);
                    BodyVelocity:SetAttribute("End", 1);
                    BodyVelocity:SetAttribute("Fallout", 0.9);

                    local function swing(p15, p16) -- Line: 71
                        -- upvalues: BatBarrageEffects (copy), u14 (copy), Root (copy), Parent (copy), plr (ref), Shared (ref), ray (ref), rnum (ref), smartEmit (ref)
                        local u17 = BatBarrageEffects.Swing:Clone();
                        table.insert(u14, u17);
                        local v18 = Root.Parent.Torso.CFrame * CFrame.new(0, 0.45, 0);
                        local u19 = Root.CFrame:ToObjectSpace(v18);
                        local v20 = ({
                            Vertical = CFrame.Angles(0, 0, 1.5707963267948966),
                            Up = CFrame.Angles(0.8726646259971648, 0, 1.5707963267948966),
                            Down = CFrame.Angles(0, 0, -1.5707963267948966)
                        })[p15];

                        if v20 then
                            v18 = v18 * v20;
                        end;

                        if Parent == plr.Character then
                            Shared.repfire({
                                Effect = "Camshake",
                                Intensity = 2
                            });
                        end;

                        u17:PivotTo(v18 + Root.CFrame.LookVector * 16);
                        u17.Parent = workspace.Thrown;
                        local v21, v22, _, _ = ray({
                            dir = Vector3.new(-0, -8, -0),
                            orig = Root.Position + Root.CFrame.lookVector * 25
                        });
                        local v23, v24, _, _ = ray({
                            dir = Vector3.new(-0, -8, -0),
                            orig = Root.Position + Root.CFrame.lookVector * 8
                        });

                        if v23 and p16 then
                            if Parent == plr.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 2
                                });
                            end;

                            Shared.repfire({
                                Effect = "Ground Crater",
                                Seed = math.random(1, 2000000000),
                                start = v24 + Vector3.new(0, 0.1, 0),
                                ["end"] = Vector3.new(0, -14, 0),
                                amount = 4,
                                nosound = true,
                                size = 0.35,
                                sizemult = 0.85,
                                notiles = true,
                                anglecfr = Root.CFrame * CFrame.Angles(0, 3.141592653589793, 0),
                                angle = 100
                            });
                            shared.sfx({
                                SoundId = "rbxassetid://14719101558",
                                Volume = 1.5,
                                CFrame = CFrame.new(v24),
                                PlaybackSpeed = rnum(0.9, 1.1)
                            }):Play();
                            shared.sfx({
                                Volume = 1.5,
                                SoundId = ({ "rbxassetid://14718398266", "rbxassetid://14718398408", "rbxassetid://14718398537" })[math.random(1, 3)],
                                CFrame = CFrame.new(v24)
                            }):Play();
                        end;

                        for _, descendant in pairs(u17:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                if descendant.Name == "Dust" then
                                    descendant.LightInfluence = 1;
                                    descendant.LightEmission = 0.32;

                                    if v21 then
                                        descendant.Color = ColorSequence.new(v21.Color);
                                    end;

                                    shared.resizeparticle(descendant, 1.25);
                                    shared.resizeparticle(descendant, 1.25, "Speed");
                                else
                                    shared.resizeparticle(descendant, 1.5);
                                end;

                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        if v21 and not v20 then
                            u17.Ground:PivotTo(CFrame.new(v22));
                        else
                            u17.Ground:Destroy();
                        end;

                        local u25 = tick();
                        task.spawn(function() -- Line: 169
                            -- upvalues: u17 (copy), Root (ref), u19 (copy), u25 (copy)
                            repeat
                                task.wait();
                                u17:PivotTo(Root.CFrame * u19);
                            until not (u17 and (u17.Parent and (u17.PrimaryPart and tick() - u25 <= 2.3)));

                            u17:Destroy();
                        end);
                    end;

                    local u26 = nil;
                    local u27 = { v11 };

                    for i, v in pairs({
                        touch = function() -- Line: 179
                            -- upvalues: Parent (copy), plr (ref), Shared (ref), CFrame2 (ref), Root (copy), ray (ref), BatBarrageEffects (copy), u14 (copy), smartEmit (ref)
                            if Parent == plr.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 1
                                });
                            end;

                            CFrame2 = Root.CFrame;
                            local v28, v29, _, v30 = ray({
                                dir = Vector3.new(-0, -16, -0),
                                orig = (CFrame2 * CFrame.new(2.3, 0, 0)).Position
                            });
                            local v31 = BatBarrageEffects.Slam:Clone();
                            table.insert(u14, v31);
                            v31:PivotTo(CFrame.new(v29, v29 + v30) * CFrame.Angles(-1.5707963267948966, 0, 0));
                            v31.Parent = workspace.Thrown;

                            for _, descendant in pairs(v31:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    if descendant.Name == "Dust" then
                                        descendant.LightInfluence = 1;
                                        descendant.LightEmission = 0.32;
                                        descendant.Color = ColorSequence.new(v28.Color);
                                    end;

                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;
                        end,

                        kick = function() -- Line: 210
                            -- upvalues: Parent (copy), plr (ref), Shared (ref), CFrame2 (ref), Root (copy), ray (ref), BatBarrageEffects (copy), u14 (copy), smartEmit (ref)
                            if Parent == plr.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 2
                                });
                            end;

                            CFrame2 = Root.CFrame;
                            local v32, v33 = ray({
                                dir = Vector3.new(-0, -16, -0),
                                orig = (CFrame2 * CFrame.new(2.15, 0, -0.2)).Position
                            });
                            local v34 = BatBarrageEffects.Kick:Clone();
                            table.insert(u14, v34);
                            v34:PivotTo((CFrame2 - CFrame2.Position + v33) * CFrame.Angles(0, 0.17453292519943295, 0));
                            v34.Parent = workspace.Thrown;

                            for _, descendant in pairs(v34:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    if descendant.Name == "Dust" or descendant.Name == "DustLines" then
                                        descendant.LightInfluence = 1;
                                        descendant.LightEmission = 0.32;
                                        descendant.Color = ColorSequence.new(v32.Color);
                                    end;

                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;
                        end,

                        firstjump = function() -- Line: 242
                            -- upvalues: BodyVelocity (copy), Root (copy), Parent (copy), plr (ref)
                            BodyVelocity.Parent = Root;
                            BodyVelocity:SetAttribute("Fallout", 0.935);

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 60);
                        end,

                        grab = function() -- Line: 252
                            -- upvalues: Parent (copy), plr (ref), Shared (ref)
                            if Parent == plr.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 0.5
                                });
                            end;
                        end,

                        hit1 = function() -- Line: 261
                            -- upvalues: swing (copy), BodyVelocity (copy), Parent (copy), plr (ref)
                            swing();
                            BodyVelocity:SetAttribute("Fallout", 0.95);

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 145);
                        end,

                        hit2 = function() -- Line: 271
                            -- upvalues: BodyVelocity (copy), swing (copy), Parent (copy), plr (ref)
                            BodyVelocity:SetAttribute("Fallout", 0.9);
                            swing();

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 65);
                        end,

                        hit3 = function() -- Line: 280
                            -- upvalues: swing (copy), Parent (copy), plr (ref), BodyVelocity (copy)
                            swing();

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 70);
                        end,

                        hit4 = function() -- Line: 288
                            -- upvalues: swing (copy), Parent (copy), plr (ref), BodyVelocity (copy)
                            swing("Vertical");

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 75);
                        end,

                        hit5 = function() -- Line: 296
                            -- upvalues: BodyVelocity (copy), Parent (copy), plr (ref)
                            BodyVelocity:SetAttribute("Fallout", 0.975);

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 100);
                        end,

                        boost = function() -- Line: 305
                            -- upvalues: Parent (copy), plr (ref), BodyVelocity (copy), Shared (ref)
                            if Parent == plr.Character then
                                BodyVelocity:SetAttribute("Speed", 75);
                            end;

                            if Parent == plr.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 0.5
                                });
                            end;
                        end,

                        hit6 = function() -- Line: 319
                            -- upvalues: swing (copy), BodyVelocity (copy), Parent (copy), plr (ref)
                            swing();
                            BodyVelocity:SetAttribute("Fallout", 0.935);

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 165);
                        end,

                        hit7 = function() -- Line: 328
                            -- upvalues: swing (copy), BodyVelocity (copy), Parent (copy), plr (ref)
                            swing(nil, true);
                            BodyVelocity:SetAttribute("Fallout", 0.98);

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 85);
                        end,

                        hit8 = function() -- Line: 337
                            -- upvalues: swing (copy), Parent (copy), plr (ref), BodyVelocity (copy)
                            swing(nil, true);

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 85);
                        end,

                        hit9 = function() -- Line: 345
                            -- upvalues: swing (copy), Parent (copy), plr (ref), BodyVelocity (copy)
                            swing(nil, true);

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 85);
                        end,

                        hit10 = function() -- Line: 353
                            -- upvalues: swing (copy), BodyVelocity (copy), Parent (copy), plr (ref)
                            swing(nil, true);
                            BodyVelocity:SetAttribute("Fallout", 0.9);

                            if Parent ~= plr.Character then
                                return;
                            end;

                            BodyVelocity:SetAttribute("Speed", 85);
                        end,

                        spinstart = function() -- Line: 362
                            -- upvalues: Parent (copy), plr (ref), Shared (ref), Root (copy), BodyVelocity (copy), BatBarrageEffects (copy), u14 (copy), u26 (ref), ts (ref), rnum (ref)
                            if Parent == plr.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 1,
                                    Last = 4
                                });
                            end;

                            shared.sfx({
                                SoundId = "rbxassetid://14716096008",
                                Volume = 6,
                                Parent = Root
                            }):Play();
                            BodyVelocity:SetAttribute("Speed", 75);
                            BodyVelocity:SetAttribute("Fallout", 0.975);
                            local v35 = tick();
                            local v36 = BatBarrageEffects.Tornado:Clone();
                            table.insert(u14, v36);
                            local Beam = v36.Ground.Beam;
                            v36.Ground.Beam.Width0 = 0;
                            Beam.Width1 = 0;
                            u26 = v36;
                            v36.Parent = workspace.Thrown;
                            ts:Create(v36.Ground.Beam, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Width0 = 50,
                                Width1 = 150
                            }):Play();
                            local u37 = true;

                            local function Lerp(p38: number, p39: number, p40: number) -- Line: 393
                                return p38 + (p39 - p38) * p40;
                            end;

                            local function CreateTrail() -- Line: 399
                                -- upvalues: rnum (ref), Root (ref), BatBarrageEffects (ref), u14 (ref), ts (ref)
                                local v41 = rnum(0, 360);
                                local math_rad_ret = math.rad(v41);
                                local u42 = rnum(14, 17);
                                local u43 = rnum(5, 11);
                                local u44 = rnum(9, 14) * 1.3;
                                local _ = Root.CFrame;
                                local u45 = BatBarrageEffects.TornadoTrail:Clone();
                                table.insert(u14, u45);
                                u45.Trail.Enabled = false;
                                u45.Parent = workspace.Thrown;

                                local function Update(p46: number, p47: number, p48: boolean) -- Line: 412
                                    -- upvalues: u42 (copy), u43 (copy), Root (ref), u44 (copy), u45 (copy), ts (ref)
                                    local v49 = u42;
                                    local v50 = v49 + (u43 - v49) * p47;
                                    local math_sin_ret = math.sin(p46);
                                    local math_cos_ret = math.cos(p46);
                                    local v51 = Root.CFrame.Position + Vector3.new(math_sin_ret * v50, u44 * p47 + -7, math_cos_ret * v50);

                                    if p48 then
                                        u45.Position = v51;

                                        return;
                                    end;

                                    ts:Create(u45, TweenInfo.new(0.02, Enum.EasingStyle.Linear), {
                                        Position = v51
                                    }):Play();
                                end;

                                local v52 = u42 + (u43 - u42) * 1;
                                local math_sin_ret = math.sin(math_rad_ret);
                                local math_cos_ret = math.cos(math_rad_ret);
                                u45.Position = Root.CFrame.Position + Vector3.new(math_sin_ret * v52, u44 * 1 + -7, math_cos_ret * v52);
                                u45.Trail.Enabled = true;
                                local v53 = tick();
                                local v54 = rnum(0.2, 0.3);
                                local v55;

                                repeat
                                    local v56 = game:GetService("RunService").RenderStepped:Wait();
                                    local v57 = tick() - v53;
                                    v55 = math.min(v57, 1.5) / v54;
                                    math_rad_ret = math_rad_ret - v56 * 18;
                                    task.spawn(Update, math_rad_ret, v55);
                                until v55 >= 1;
                            end;

                            task.spawn(function() -- Line: 459
                                -- upvalues: CreateTrail (copy), u37 (ref)
                                repeat
                                    task.spawn(CreateTrail);
                                    task.wait(0.04);
                                until not u37;
                            end);
                            task.spawn(function() -- Line: 466
                                -- upvalues: Root (ref), BatBarrageEffects (ref), u14 (ref), ts (ref), u37 (ref)
                                repeat
                                    task.spawn(function() -- Line: 470
                                        -- upvalues: Root (ref), BatBarrageEffects (ref), u14 (ref), ts (ref)
                                        local CFrame3 = Root.CFrame;
                                        local v58 = BatBarrageEffects.TornadoShock:Clone();
                                        table.insert(u14, v58);
                                        v58.Position = CFrame3.Position - Vector3.new(0, 1, 0);
                                        v58.Parent = workspace.Thrown;
                                        ts:Create(v58, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            Position = CFrame3.Position - Vector3.new(0, 13, 0)
                                        }):Play();
                                        ts:Create(v58.Mesh, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(9, 6, 9)
                                        }):Play();
                                        ts:Create(v58.Decal, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                            Transparency = 1
                                        }):Play();
                                        game:GetService("Debris"):AddItem(v58, 0.55);
                                    end);
                                    task.wait(0.15);
                                until not u37;
                            end);

                            repeat
                                v36:PivotTo(Root.CFrame);
                                game:GetService("RunService").RenderStepped:Wait();
                            until tick() - v35 >= 1;

                            u37 = false;
                            ts:Create(v36.Ground.Beam, TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Width0 = 0,
                                Width1 = 0
                            }):Play();

                            for _, descendant in pairs(v36:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
                                    descendant.Enabled = false;
                                end;
                            end;
                        end,

                        spinend = function() -- Line: 510
                            -- upvalues: BodyVelocity (copy), Root (copy), u26 (ref), smartEmit (ref), BatBarrageEffects (copy), u14 (copy), ts (ref)
                            BodyVelocity:SetAttribute("Goto", 2);
                            BodyVelocity:SetAttribute("Fallout", 0.85);
                            shared.sfx({
                                SoundId = "rbxassetid://14717044684",
                                Volume = 0.55,
                                PlaybackSpeed = 1.25,
                                CFrame = Root.CFrame
                            }):Play();
                            shared.sfx({
                                SoundId = "rbxassetid://7123907538",
                                Volume = 1.65,
                                PlaybackSpeed = 1.15,
                                CFrame = Root.CFrame
                            }):Play();

                            for _, descendant in pairs(u26:GetDescendants()) do
                                if descendant.Name == "Dust" or (descendant.Name == "Dust2" or descendant.Name == "Wind") then
                                    local v59 = descendant:Clone();
                                    v59.Parent = descendant.Parent;
                                    shared.resizeparticle(v59, 1.5);
                                    shared.resizeparticle(v59, 1.25, "Speed");
                                    smartEmit(v59, 5);
                                end;
                            end;

                            for i = 1, 1 do
                                local CFrame3 = Root.CFrame;
                                local v60 = BatBarrageEffects.TornadoShock:Clone();
                                table.insert(u14, v60);
                                v60.Position = CFrame3.Position - Vector3.new(0, 1, 0);
                                v60.Parent = workspace.Thrown;
                                ts:Create(v60, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Position = CFrame3.Position - Vector3.new(0, 13, 0)
                                }):Play();
                                ts:Create(v60.Mesh, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Scale = Vector3.new(16, 9, 16)
                                }):Play();
                                ts:Create(v60.Decal, TweenInfo.new(0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                    Transparency = 1
                                }):Play();
                                game:GetService("Debris"):AddItem(v60, 0.55);
                                local _ = i;
                            end;
                        end,

                        land = function() -- Line: 555
                            -- upvalues: BodyVelocity (copy)
                            BodyVelocity:Destroy();
                        end,

                        jump = function() -- Line: 559
                            -- upvalues: Parent (copy), plr (ref), Shared (ref)
                            if Parent == plr.Character then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 2
                                });
                            end;
                        end,

                        slam = function() -- Line: 568
                            -- upvalues: u7 (ref), Bind (copy), ray (ref), Parent (copy), plr (ref), Shared (ref), BatBarrageEffects (copy), u14 (copy), ts (ref), smartEmit (ref), u2 (copy)
                            CFrame.new(0, 0, -7);
                            local v61 = u7 and require(game.ReplicatedStorage.Destruction).RideGet(u7) or Bind:GetAttribute("Slam");
                            local v62, u63 = ray({
                                dir = Vector3.new(-0, -16, -0),
                                orig = v61 + Bind:GetAttribute("Cfr").LookVector * 6
                            });

                            if not v62 then
                                return;
                            end;

                            if Parent == plr.Character or plr.Character and (plr.Character.PrimaryPart and (plr.Character.PrimaryPart.Position - v61).magnitude <= 45) then
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 10,
                                    Last = 1
                                });
                            end;

                            local v64 = BatBarrageEffects.FinalSlam:Clone();
                            table.insert(u14, v64);
                            local CFrame_new_ret = CFrame.new(u63);
                            v64:PivotTo(CFrame_new_ret);
                            v64.Parent = workspace.Thrown;

                            for i = 1, 2 do
                                shared.sfx({
                                    SoundId = "rbxassetid://14706499546",
                                    Volume = 10,
                                    CFrame = CFrame_new_ret
                                }):Play();
                                local _ = i;
                            end;

                            task.spawn(function() -- Line: 601
                                -- upvalues: BatBarrageEffects (ref), u14 (ref), u63 (copy), ts (ref)
                                local u65 = BatBarrageEffects.SlamEffect:Clone();
                                table.insert(u14, u65);
                                u65.Position = u63;
                                u65.Parent = workspace.Thrown;
                                local Mesh = u65.Mesh;
                                Mesh.Scale = Mesh.Scale * 2.5;
                                ts:Create(u65, TweenInfo.new(0.13, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Position = u65.Position + Vector3.new(0, 40, 0)
                                }):Play();
                                ts:Create(u65.Mesh, TweenInfo.new(0.13, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                    Scale = Vector3.new(2.5, 0.1, 0.1)
                                }):Play();
                                task.delay(0.13, function() -- Line: 611
                                    -- upvalues: u65 (copy)
                                    u65:Destroy();
                                end);
                            end);

                            for _, descendant in pairs(v64:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    shared.resizeparticle(descendant, 4);

                                    if descendant.Name == "Mark" then
                                        shared.resizeparticle(descendant, 1.15);
                                    end;

                                    if descendant.Name == "Stripes" then
                                        descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min * 2, descendant.Lifetime.Max * 2);
                                        descendant.Speed = NumberRange.new(descendant.Speed.Min * 1.5, descendant.Speed.Max * 1.5);
                                    else
                                        descendant.Speed = NumberRange.new(descendant.Speed.Min * 4, descendant.Speed.Max * 4);
                                    end;

                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            game:GetService("Debris"):AddItem(v64, 7);

                            for i = 1, 3 do
                                Shared.repfire({
                                    Effect = "Ground Crater",
                                    Seed = u2.Seed,
                                    start = u63 + Vector3.new(0, 0.1, 0),
                                    ["end"] = Vector3.new(0, -14, 0),
                                    amount = i / 2 + 6,
                                    nosound = true,
                                    nosmoke = i > 2,
                                    stronger = i <= 2 and {
                                        minus = 0
                                    } or false,
                                    sizemult = i * 1.35,
                                    size = i * 2.75
                                });
                                local _ = i;
                            end;
                        end,

                        ["end"] = function() -- Line: 649
                        end
                    }) do
                        local u66 = nil;
                        u66 = v6:GetMarkerReachedSignal(i):Connect(function() -- Line: 656
                            -- upvalues: Bind (copy), u66 (ref), v (copy)
                            if not Bind.Parent then
                                return u66:Disconnect();
                            end;

                            v();

                            return u66:Disconnect();
                        end);
                        table.insert(u27, u66);
                    end;

                    local u67 = nil;
                    u67 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 668
                        -- upvalues: Bind (copy), BodyVelocity (copy), u67 (ref)
                        if not Bind.Parent then
                            BodyVelocity:Destroy();

                            return u67:Disconnect();
                        end;
                    end);
                    task.delay(18, function() -- Line: 675
                        -- upvalues: u14 (copy), u27 (copy)
                        task.delay(5, function() -- Line: 676
                            -- upvalues: u14 (ref)
                            for _, v in pairs(u14) do
                                v:Destroy();
                            end;
                        end);

                        for _, v in pairs(u27) do
                            v:Disconnect();
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            TornadoMove = function(p68, p69, p70, p71) -- Line: 690, Name: TornadoMove
                -- upvalues: plr (copy), Shared (copy), incam (copy), ts (copy), rnum (copy), smartEmit (copy), CONTINUE (copy)
                local Root = p68.Root;
                local Parent = Root.Parent;
                local Bind = p68.Bind;
                local v72 = nil;

                for _, v in pairs(Parent.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://" .. p68.Id then
                        v72 = v;
                        break;
                    end;
                end;

                if v72 then
                    local u73 = 0.02;
                    local u74 = { "rbxassetid://14533094345", "rbxassetid://14533084861", "rbxassetid://14533084584", "rbxassetid://14533084322", "rbxassetid://14533084087", "rbxassetid://14533083869", "rbxassetid://14533083610", "rbxassetid://14533075363", "rbxassetid://14533075219", "rbxassetid://14533075072", "rbxassetid://14533074908", "rbxassetid://14533074766", "rbxassetid://14533074572", "rbxassetid://14533066488", "rbxassetid://14533066284", "rbxassetid://14533066088", "rbxassetid://14533065891", "rbxassetid://14533065760", "rbxassetid://14533065639", "" };
                    local u75 = { "rbxassetid://14536343292", "rbxassetid://14536343150", "rbxassetid://14536342983", "rbxassetid://14536342786", "rbxassetid://14536336209", "rbxassetid://14536336101", "rbxassetid://14536335963", "rbxassetid://14536335783", "rbxassetid://14536335618", "rbxassetid://14536335407", "rbxassetid://14536328631", "rbxassetid://14536328489", "rbxassetid://14536328342", "rbxassetid://14536328208", "rbxassetid://14536328096", "rbxassetid://14536327945", "" };
                    local u76 = { "rbxassetid://14548017577", "rbxassetid://14548017387", "rbxassetid://14548017214", "rbxassetid://14548017071", "rbxassetid://14548012667", "rbxassetid://14548012534", "rbxassetid://14548012384", "rbxassetid://14548012288", "rbxassetid://14548012146", "rbxassetid://14548012010", "rbxassetid://14548012010", "rbxassetid://14548006638", "rbxassetid://14548006542", "rbxassetid://14548006429", "rbxassetid://14548006337", "rbxassetid://14548006182", "rbxassetid://14548006064", "" };
                    local u77 = {};
                    local Effects = game.ReplicatedStorage.Resources.Tornado.Effects;
                    local u78 = nil;

                    if not Effects:GetAttribute("reduced") then
                        Effects:SetAttribute("reduced", true);

                        for _, descendant in pairs(Effects:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                local Parent2 = descendant.Parent;
                                local Name = descendant.Parent.Parent.Name;

                                if Parent2 ~= "BigSpinEmit" and (Parent2 ~= "FinalSpin" and (Name ~= "BigSpinEmit" and Name ~= "FinalSpin")) then
                                    local Attribute = descendant:GetAttribute("EmitCount");

                                    if Attribute then
                                        descendant:SetAttribute("EmitCount", Attribute / 1.5);
                                    else
                                        descendant:SetAttribute("EmitCount", 1);
                                    end;

                                    descendant.Rate = descendant.Rate / 1.25;
                                end;
                            end;
                        end;
                    end;

                    local u79 = {};

                    for i, v in pairs({
                        first = function() -- Line: 813
                            -- upvalues: Parent (copy), plr (ref), u78 (ref), Root (copy), Shared (ref), Effects (copy), u77 (copy), incam (ref), ts (ref), rnum (ref), u76 (copy), smartEmit (ref), u74 (copy)
                            if Parent == plr.Character then
                                u78 = Instance.new("BodyVelocity");
                                u78.Name = "moveme";
                                u78.MaxForce = Vector3.new(40000, 0, 40000);
                                u78:SetAttribute("Speed", 150);
                                u78:SetAttribute("Goto", 20);
                                u78:SetAttribute("End", 1);
                                u78:SetAttribute("Fallout", 0.95);
                                u78.Parent = Root;
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Last = 0.8,
                                    Intensity = 0.5
                                });
                            end;

                            local v80 = Effects.FirstSpin:Clone();
                            v80.CFrame = Root.CFrame * CFrame.new(0, 10, 0);
                            v80.Weld.Part0 = Root;
                            v80.Parent = workspace.Thrown;
                            table.insert(u77, v80);
                            os.clock();
                            local os_clock_ret = os.clock();
                            local os_clock_ret2 = os.clock();
                            local os_clock_ret3 = os.clock();
                            local os_clock_ret4 = os.clock();

                            while os.clock() - os_clock_ret4 <= 0.3 do
                                if os.clock() - os_clock_ret2 >= 0.08 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 844
                                        -- upvalues: Effects (ref), Root (ref), u77 (ref), ts (ref), rnum (ref)
                                        local v81 = Effects.Spiral:Clone();
                                        v81.CFrame = Root.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                        v81.Parent = workspace.Thrown;
                                        table.insert(u77, v81);
                                        ts:Create(v81, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Position = v81.Position + Vector3.new(0, 6, 0)
                                        }):Play();
                                        local v82 = rnum(5, 5.8);
                                        local v83 = rnum(7.6, 8.4);
                                        local v84 = rnum(5, 5.8);
                                        ts:Create(v81.Mesh, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(v82, v83, v84)
                                        }):Play();
                                        ts:Create(v81.Texture, TweenInfo.new(0.4), {
                                            Transparency = 1
                                        }):Play();
                                        local os_clock_ret5 = os.clock();

                                        repeat
                                            local task_wait_ret = task.wait();
                                            v81.CFrame = v81.CFrame * CFrame.Angles(0, math.rad(950 * task_wait_ret), 0);
                                        until os.clock() - os_clock_ret5 >= 0.4;

                                        v81:Destroy();
                                    end);
                                    os_clock_ret2 = os.clock();
                                end;

                                if os.clock() - os_clock_ret3 >= 0.05 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 885
                                        -- upvalues: Effects (ref), Root (ref), u77 (ref), ts (ref)
                                        local v85 = Effects.Spiral2:Clone();
                                        v85.CFrame = Root.CFrame * CFrame.new(0, 4, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                        v85.Parent = workspace.Thrown;
                                        table.insert(u77, v85);
                                        ts:Create(v85, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Position = v85.Position - Vector3.new(0, 15, 0)
                                        }):Play();
                                        ts:Create(v85.Mesh, TweenInfo.new(0.4, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(0, 1, 0)
                                        }):Play();
                                        ts:Create(v85.Texture, TweenInfo.new(0.4), {
                                            Transparency = -1
                                        }):Play();
                                        local os_clock_ret5 = os.clock();

                                        repeat
                                            local task_wait_ret = task.wait();
                                            v85.CFrame = v85.CFrame * CFrame.Angles(0, math.rad(1000 * task_wait_ret), 0);
                                        until os.clock() - os_clock_ret5 >= 0.4;

                                        v85:Destroy();
                                    end);
                                    os_clock_ret3 = os.clock();
                                end;

                                if os.clock() - os_clock_ret >= 0.06 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 924
                                        -- upvalues: Effects (ref), Root (ref), rnum (ref), u77 (ref), ts (ref), u76 (ref)
                                        local v86 = Effects.WindPart1:Clone();
                                        v86.CFrame = Root.CFrame * CFrame.Angles(0, rnum(0, 6.283185307179586), 0);
                                        v86.Weld.Part0 = Root;
                                        table.insert(u77, v86);
                                        local v87 = rnum(1, 2);
                                        local v88 = rnum(6, 7);
                                        v86.Mesh.Scale = Vector3.new(v87, 11, v87);
                                        v86.Decal.Texture = "";
                                        v86.Parent = workspace.Thrown;
                                        local Mesh = v86.Mesh;
                                        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v89 = {};
                                        local v90 = rnum(6, 10);
                                        v89.Scale = Vector3.new(v88, v90, v88);
                                        ts:Create(Mesh, TweenInfo_new_ret, v89):Play();
                                        local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v91 = {
                                            Position = v86.Position + Vector3.new(0, -2, 0)
                                        };
                                        local Orientation = v86.Orientation;
                                        local v92 = rnum(180, 360);
                                        v91.Orientation = Orientation + Vector3.new(0, v92, 0);
                                        ts:Create(v86, TweenInfo_new_ret2, v91):Play();

                                        for i = 1, #u76 do
                                            v86.Decal.Texture = u76[i];

                                            if i == math.round(#u76 * 0.3) then
                                                ts:Create(v86.Decal, TweenInfo.new(0.2), {
                                                    Transparency = 1
                                                }):Play();
                                            end;

                                            task.wait(0.01);
                                            local _ = i;
                                        end;

                                        task.delay(1, v86.Destroy, v86);
                                    end);
                                    os_clock_ret = os.clock();
                                end;

                                task.wait();
                            end;

                            for _, descendant in v80:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            local v93 = Effects.SmallSpinEmit:Clone();
                            v93.Position = Root.Position;
                            v93.Parent = workspace.Thrown;
                            table.insert(u77, v93);
                            local v94 = (incam(Root.Position) or Parent == plr.Character) and 1 or 2.5;

                            for _, v in next, v93:GetDescendants() do
                                if v:IsA("ParticleEmitter") then
                                    smartEmit(v, v:GetAttribute("EmitCount") / v94);
                                end;
                            end;

                            for i = 1, 5 do
                                if incam(Root.Position) or Parent == plr.Character then
                                    task.spawn(function() -- Line: 995
                                        -- upvalues: rnum (ref), Effects (ref), Root (ref), u77 (ref), ts (ref), u74 (ref)
                                        local v95 = rnum(0, 3);
                                        local v96 = rnum(7, 15);
                                        local v97 = Effects.WindPart1:Clone();
                                        local Decal = v97.Decal;
                                        local Mesh = v97.Mesh;
                                        Mesh.Scale = Vector3.new(v95, 6, v95);
                                        v97.Position = Root.Position;
                                        local v98 = rnum(0, 360);
                                        v97.Orientation = Vector3.new(0, v98, 0);
                                        Decal.Transparency = 0.5;
                                        v97.Parent = workspace.Thrown;
                                        table.insert(u77, v97);
                                        ts:Create(Decal, TweenInfo.new(0.7, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                                            Transparency = 1
                                        }):Play();
                                        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                                        local v99 = {};
                                        local v100 = rnum(6, 8);
                                        v99.Scale = Vector3.new(v96, v100, v96);
                                        ts:Create(Mesh, TweenInfo_new_ret, v99):Play();

                                        for i2 = 1, #u74 do
                                            Decal.Texture = u74[i2];
                                            task.wait(0.025);
                                            local _ = i2;
                                        end;

                                        task.delay(0.7, v97.Destroy, v97);
                                    end);
                                end;

                                task.wait(rnum(0.01, 0.03));
                                local _ = i;
                            end;
                        end,

                        firststop = function() -- Line: 1029
                            -- upvalues: u78 (ref), Shared (ref)
                            if u78 then
                                u78:SetAttribute("Goto", nil);
                                u78:SetAttribute("Fallout", 0.75);
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 2
                                });
                            end;
                        end,

                        second = function() -- Line: 1041
                            -- upvalues: Parent (copy), plr (ref), u78 (ref), Root (copy), Shared (ref), Effects (copy), u77 (copy), incam (ref), ts (ref), rnum (ref), u75 (copy), smartEmit (ref)
                            if Parent == plr.Character then
                                if u78 then
                                    u78:Destroy();
                                end;

                                u78 = Instance.new("BodyVelocity");
                                u78.Name = "moveme";
                                u78.MaxForce = Vector3.new(40000, 0, 40000);
                                u78:SetAttribute("Speed", 200);
                                u78:SetAttribute("Goto", 20);
                                u78:SetAttribute("End", 1);
                                u78:SetAttribute("Fallout", 0.95);
                                u78.Parent = Root;
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Last = 1,
                                    Intensity = 0.75
                                });
                            end;

                            local v101 = Effects.MiddleSpin:Clone();
                            v101.Position = Root.Position + Vector3.new(0, 10, 0);
                            v101.Parent = workspace.Thrown;
                            table.insert(u77, v101);
                            local os_clock_ret = os.clock();
                            local os_clock_ret2 = os.clock();
                            local os_clock_ret3 = os.clock();
                            local os_clock_ret4 = os.clock();
                            local os_clock_ret5 = os.clock();

                            while os.clock() - os_clock_ret5 <= 0.3 do
                                v101.Orientation = v101.Orientation - Vector3.new(0, 8, 0);

                                if os.clock() - os_clock_ret >= 0.08 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 1077
                                        -- upvalues: Effects (ref), Root (ref), u77 (ref), ts (ref), rnum (ref)
                                        local v102 = Effects.Spiral:Clone();
                                        v102.CFrame = Root.CFrame * CFrame.new(0, -7, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                        v102.Parent = workspace.Thrown;
                                        table.insert(u77, v102);
                                        local TweenInfo_new_ret = TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v103 = {};
                                        local Position = v102.Position;
                                        local v104 = rnum(6.4, 8);
                                        v103.Position = Position + Vector3.new(0, v104, 0);
                                        ts:Create(v102, TweenInfo_new_ret, v103):Play();
                                        local v105 = rnum(6, 8);
                                        local v106 = rnum(13, 14.5);
                                        local v107 = rnum(6, 8);
                                        ts:Create(v102.Mesh, TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(v105, v106, v107)
                                        }):Play();
                                        ts:Create(v102.Texture, TweenInfo.new(0.44), {
                                            Transparency = 1
                                        }):Play();
                                        local os_clock_ret6 = os.clock();

                                        repeat
                                            local task_wait_ret = task.wait();
                                            v102.CFrame = v102.CFrame * CFrame.Angles(0, math.rad(1200 * task_wait_ret), 0);
                                        until os.clock() - os_clock_ret6 >= 0.44;

                                        v102:Destroy();
                                    end);
                                    os_clock_ret = os.clock();
                                end;

                                if os.clock() - os_clock_ret2 >= 0.05 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 1120
                                        -- upvalues: Effects (ref), Root (ref), u77 (ref), ts (ref)
                                        local v108 = Effects.Spiral2Second:Clone();
                                        v108.CFrame = Root.CFrame * CFrame.new(0, 4, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                        v108.Parent = workspace.Thrown;
                                        table.insert(u77, v108);
                                        ts:Create(v108, TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Position = v108.Position - Vector3.new(0, 20, 0)
                                        }):Play();
                                        ts:Create(v108.Mesh, TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(0, 1, 0)
                                        }):Play();
                                        ts:Create(v108.Texture, TweenInfo.new(0.44), {
                                            Transparency = -1
                                        }):Play();
                                        local os_clock_ret6 = os.clock();

                                        repeat
                                            local task_wait_ret = task.wait();
                                            v108.CFrame = v108.CFrame * CFrame.Angles(0, math.rad(1300 * task_wait_ret), 0);
                                        until os.clock() - os_clock_ret6 >= 0.44;

                                        v108:Destroy();
                                    end);
                                    os_clock_ret2 = os.clock();
                                end;

                                if os.clock() - os_clock_ret3 >= 0.04 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 1159
                                        -- upvalues: Effects (ref), Root (ref), u77 (ref), rnum (ref), ts (ref)
                                        local v109 = Effects.Spiral3Second:Clone();
                                        v109.CFrame = Root.CFrame * CFrame.new(0, 10, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                        v109.Parent = workspace.Thrown;
                                        table.insert(u77, v109);
                                        local v110 = rnum(7, 11);
                                        ts:Create(v109, TweenInfo.new(0.55, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Position = v109.Position - Vector3.new(0, 29, 0)
                                        }):Play();
                                        ts:Create(v109.Mesh, TweenInfo.new(0.55, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(v110, 15, v110)
                                        }):Play();
                                        ts:Create(v109.Texture, TweenInfo.new(0.55, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Transparency = 0
                                        }):Play();
                                        local os_clock_ret6 = os.clock();

                                        repeat
                                            local task_wait_ret = task.wait();
                                            v109.CFrame = v109.CFrame * CFrame.Angles(0, math.rad(700 * task_wait_ret), 0);
                                        until os.clock() - os_clock_ret6 >= 0.55;

                                        v109:Destroy();
                                    end);
                                    os_clock_ret3 = os.clock();
                                end;

                                if os.clock() - os_clock_ret4 >= 0.03 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 1206
                                        -- upvalues: Effects (ref), Root (ref), rnum (ref), u77 (ref), ts (ref), u75 (ref)
                                        local v111 = Effects.WindPart1:Clone();
                                        v111.CFrame = Root.CFrame * CFrame.Angles(0, rnum(0, 6.283185307179586), 0);
                                        v111.Weld.Part0 = Root;
                                        table.insert(u77, v111);
                                        local v112 = rnum(0, 3);
                                        local v113 = rnum(12, 15);
                                        v111.Mesh.Scale = Vector3.new(v112, 15, v112);
                                        v111.Decal.Texture = "";
                                        v111.Decal.Transparency = 0.4;
                                        v111.Parent = workspace.Thrown;
                                        local Mesh = v111.Mesh;
                                        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v114 = {};
                                        local v115 = rnum(15, 18);
                                        v114.Scale = Vector3.new(v113, v115, v113);
                                        ts:Create(Mesh, TweenInfo_new_ret, v114):Play();
                                        local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v116 = {
                                            Position = v111.Position + Vector3.new(0, -2, 0)
                                        };
                                        local Orientation = v111.Orientation;
                                        local v117 = rnum(180, 360);
                                        v116.Orientation = Orientation - Vector3.new(0, v117, 0);
                                        ts:Create(v111, TweenInfo_new_ret2, v116):Play();

                                        for i = 1, #u75 do
                                            v111.Decal.Texture = u75[i];

                                            if i == math.round(#u75 * 0.3) then
                                                ts:Create(v111.Decal, TweenInfo.new(0.2), {
                                                    Transparency = 1
                                                }):Play();
                                            end;

                                            task.wait(0.01);
                                            local _ = i;
                                        end;

                                        task.delay(1, v111.Destroy, v111);
                                    end);
                                    os_clock_ret4 = os.clock();
                                end;

                                task.wait();
                            end;

                            local v118 = Effects.MiddleSpinEmit:Clone();
                            v118.Position = Root.Position;
                            v118.Parent = workspace.Thrown;
                            table.insert(u77, v118);
                            local v119 = (incam(Root.Position) or Parent == plr.Character) and 1 or 3;

                            for _, v in next, v118:GetDescendants() do
                                if v:IsA("ParticleEmitter") then
                                    smartEmit(v, v:GetAttribute("EmitCount") / v119);
                                end;
                            end;

                            for _, descendant in v101:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            ts:Create(v101, TweenInfo.new(0.6, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                Orientation = v101.Orientation - Vector3.new(0, 180, 0)
                            }):Play();
                            task.spawn(function() -- Line: 1277
                                -- upvalues: incam (ref), Root (ref), Parent (ref), plr (ref), Effects (ref), u77 (ref), ts (ref), rnum (ref)
                                for i = 1, 4 do
                                    if incam(Root.Position) or Parent == plr.Character then
                                        task.spawn(function() -- Line: 1280
                                            -- upvalues: Effects (ref), Root (ref), u77 (ref), ts (ref), rnum (ref)
                                            local v120 = Effects.Spiral:Clone();
                                            v120.CFrame = Root.CFrame * CFrame.new(0, -7, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                            v120.Parent = workspace.Thrown;
                                            table.insert(u77, v120);
                                            ts:Create(v120, TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                                Position = v120.Position + Vector3.new(0, 6.5, 0)
                                            }):Play();
                                            local v121 = rnum(6.5, 10);
                                            local v122 = rnum(13, 15);
                                            ts:Create(v120.Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                                Scale = Vector3.new(v121, v122, v121)
                                            }):Play();
                                            ts:Create(v120.Texture, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                                Transparency = 1
                                            }):Play();
                                            local os_clock_ret6 = os.clock();

                                            repeat
                                                local task_wait_ret = task.wait();
                                                v120.CFrame = v120.CFrame * CFrame.Angles(0, math.rad(1200 * task_wait_ret), 0);
                                            until os.clock() - os_clock_ret6 >= 0.45;

                                            task.delay(0.05, v120.Destroy, v120);
                                        end);
                                    end;

                                    task.wait(rnum(0.01, 0.03));
                                    local _ = i;
                                end;
                            end);
                            task.spawn(function() -- Line: 1323
                                -- upvalues: incam (ref), Root (ref), Parent (ref), plr (ref), rnum (ref), Effects (ref), u77 (ref), ts (ref), u75 (ref)
                                for i = 1, 6 do
                                    if incam(Root.Position) or Parent == plr.Character then
                                        task.spawn(function() -- Line: 1326
                                            -- upvalues: rnum (ref), Effects (ref), Root (ref), u77 (ref), ts (ref), u75 (ref)
                                            local v123 = rnum(5, 8);
                                            local v124 = rnum(12, 25);
                                            local v125 = Effects.WindPart1:Clone();
                                            local Decal = v125.Decal;
                                            local Mesh = v125.Mesh;
                                            Mesh.Scale = Vector3.new(v123, 12, v123);
                                            v125.Position = Root.Position;
                                            local v126 = rnum(0, 360);
                                            v125.Orientation = Vector3.new(0, v126, 0);
                                            Decal.Transparency = 0.5;
                                            v125.Parent = workspace.Thrown;
                                            table.insert(u77, v125);
                                            local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                            local v127 = {};
                                            local Orientation = v125.Orientation;
                                            local v128 = -rnum(180, 360);
                                            v127.Orientation = Orientation + Vector3.new(0, v128, 0);
                                            ts:Create(v125, TweenInfo_new_ret, v127):Play();
                                            ts:Create(Decal, TweenInfo.new(0.8, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                                                Transparency = 1
                                            }):Play();
                                            local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                                            local v129 = {};
                                            local v130 = rnum(12, 16);
                                            v129.Scale = Vector3.new(v124, v130, v124);
                                            ts:Create(Mesh, TweenInfo_new_ret2, v129):Play();

                                            for i2 = 1, #u75 do
                                                Decal.Texture = u75[i2];
                                                task.wait(0.03);
                                                local _ = i2;
                                            end;

                                            task.delay(0.8, v125.Destroy, v125);
                                        end);
                                    end;

                                    task.wait(rnum(0.01, 0.03));
                                    local _ = i;
                                end;
                            end);
                        end,

                        secondstop = function() -- Line: 1365
                            -- upvalues: u78 (ref), Shared (ref)
                            if u78 then
                                u78:SetAttribute("Goto", nil);
                                u78:SetAttribute("Fallout", 0.75);
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 4
                                });
                            end;
                        end,

                        third = function() -- Line: 1377
                            -- upvalues: Parent (copy), plr (ref), u78 (ref), Root (copy), Shared (ref), Effects (copy), u77 (copy), u73 (ref), incam (ref), ts (ref), rnum (ref), u74 (copy), u76 (copy), smartEmit (ref)
                            if Parent == plr.Character then
                                if u78 then
                                    u78:Destroy();
                                end;

                                u78 = Instance.new("BodyVelocity");
                                u78.Name = "moveme";
                                u78.MaxForce = Vector3.new(40000, 0, 40000);
                                u78:SetAttribute("Speed", 400);
                                u78:SetAttribute("Goto", 45);
                                u78:SetAttribute("End", 1);
                                u78:SetAttribute("Fallout", 0.9);
                                u78.Parent = Root;
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Last = 1.25,
                                    Intensity = 6
                                });
                            end;

                            local v131 = Effects.FinalSpin:Clone();
                            v131.CFrame = Root.CFrame * CFrame.new(0, 11, 0);
                            v131.Parent = workspace.Thrown;
                            table.insert(u77, v131);
                            local math_random_ret = math.random(1, 2);
                            u73 = 0.03;
                            local os_clock_ret = os.clock();
                            local os_clock_ret2 = os.clock();
                            local os_clock_ret3 = os.clock();
                            local os_clock_ret4 = os.clock();
                            local os_clock_ret5 = os.clock();

                            while os.clock() - os_clock_ret5 <= 1 do
                                v131.Orientation = v131.Orientation + Vector3.new(0, 9, 0);

                                if os.clock() - os_clock_ret2 >= 0.08 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 1418
                                        -- upvalues: Effects (ref), Root (ref), u77 (ref), ts (ref), rnum (ref)
                                        local v132 = Effects.Spiral:Clone();
                                        v132.CFrame = Root.CFrame * CFrame.new(0, -7, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                        v132.Parent = workspace.Thrown;
                                        table.insert(u77, v132);
                                        local TweenInfo_new_ret = TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v133 = {};
                                        local Position = v132.Position;
                                        local v134 = rnum(8, 10);
                                        v133.Position = Position + Vector3.new(0, v134, 0);
                                        ts:Create(v132, TweenInfo_new_ret, v133):Play();
                                        local v135 = rnum(7, 9);
                                        local v136 = rnum(15, 16);
                                        local v137 = rnum(7, 9);
                                        ts:Create(v132.Mesh, TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(v135, v136, v137)
                                        }):Play();
                                        ts:Create(v132.Texture, TweenInfo.new(0.44), {
                                            Transparency = 1
                                        }):Play();
                                        local os_clock_ret6 = os.clock();

                                        repeat
                                            local task_wait_ret = task.wait();
                                            v132.CFrame = v132.CFrame * CFrame.Angles(0, math.rad(1300 * task_wait_ret), 0);
                                        until os.clock() - os_clock_ret6 >= 0.44;

                                        v132:Destroy();
                                    end);
                                    os_clock_ret2 = os.clock();
                                end;

                                if os.clock() - os_clock_ret3 >= 0.05 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 1461
                                        -- upvalues: Effects (ref), Root (ref), u77 (ref), ts (ref)
                                        local v138 = Effects.Spiral2Third:Clone();
                                        v138.CFrame = Root.CFrame * CFrame.new(0, 4, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                        v138.Parent = workspace.Thrown;
                                        table.insert(u77, v138);
                                        ts:Create(v138, TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Position = v138.Position - Vector3.new(0, 24, 0)
                                        }):Play();
                                        ts:Create(v138.Mesh, TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(0, 1, 0)
                                        }):Play();
                                        ts:Create(v138.Texture, TweenInfo.new(0.44), {
                                            Transparency = -1
                                        }):Play();
                                        local os_clock_ret6 = os.clock();

                                        repeat
                                            local task_wait_ret = task.wait();
                                            v138.CFrame = v138.CFrame * CFrame.Angles(0, math.rad(1500 * task_wait_ret), 0);
                                        until os.clock() - os_clock_ret6 >= 0.44;

                                        v138:Destroy();
                                    end);
                                    os_clock_ret3 = os.clock();
                                end;

                                if os.clock() - os_clock_ret4 >= 0.04 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 1500
                                        -- upvalues: Effects (ref), Root (ref), u77 (ref), rnum (ref), ts (ref)
                                        local v139 = Effects.Spiral3Third:Clone();
                                        v139.CFrame = Root.CFrame * CFrame.new(0, 14, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                        v139.Parent = workspace.Thrown;
                                        table.insert(u77, v139);
                                        local v140 = rnum(10, 12);
                                        ts:Create(v139, TweenInfo.new(0.52, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Position = v139.Position - Vector3.new(0, 36, 0)
                                        }):Play();
                                        ts:Create(v139.Mesh, TweenInfo.new(0.52, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Scale = Vector3.new(v140, 17, v140)
                                        }):Play();
                                        ts:Create(v139.Texture, TweenInfo.new(0.52, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                            Transparency = 0
                                        }):Play();
                                        local os_clock_ret6 = os.clock();

                                        repeat
                                            local task_wait_ret = task.wait();
                                            v139.CFrame = v139.CFrame * CFrame.Angles(0, math.rad(1000 * task_wait_ret), 0);
                                        until os.clock() - os_clock_ret6 >= 0.52;

                                        v139:Destroy();
                                    end);
                                    os_clock_ret4 = os.clock();
                                end;

                                if os.clock() - os_clock_ret >= 0.025 and (incam(Root.Position) or Parent == plr.Character) then
                                    task.spawn(function() -- Line: 1547
                                        -- upvalues: math_random_ret (ref), Effects (ref), Root (ref), rnum (ref), u77 (ref), ts (ref), u74 (ref)
                                        if math_random_ret == 1 then
                                            math_random_ret = 2;
                                        else
                                            math_random_ret = 1;
                                        end;

                                        local v141 = Effects.WindPart1:Clone();

                                        if math_random_ret == 1 then
                                            v141.Decal.Color3 = Color3.new(300, 300, 300);
                                        else
                                            v141.Decal.Color3 = Color3.new(0, 0, 0);
                                        end;

                                        v141.CFrame = Root.CFrame * CFrame.Angles(0, rnum(0, 6.283185307179586), 0);
                                        v141.Weld.Part0 = Root;
                                        local v142 = rnum(3, 5);
                                        local v143 = rnum(15, 25);
                                        v141.Mesh.Scale = Vector3.new(v142, 20, v142);
                                        v141.Decal.Transparency = 0.8;
                                        v141.Decal.Texture = "";
                                        v141.Parent = workspace.Thrown;
                                        table.insert(u77, v141);
                                        local Mesh = v141.Mesh;
                                        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v144 = {};
                                        local v145 = rnum(17, 22);
                                        v144.Scale = Vector3.new(v143, v145, v143);
                                        ts:Create(Mesh, TweenInfo_new_ret, v144):Play();
                                        local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v146 = {};
                                        local Orientation = v141.Orientation;
                                        local v147 = rnum(180, 360);
                                        v146.Orientation = Orientation + Vector3.new(0, v147, 0);
                                        ts:Create(v141, TweenInfo_new_ret2, v146):Play();

                                        for i = 1, #u74 do
                                            v141.Decal.Texture = u74[i];

                                            if i == math.round(#u74 * 0.3) then
                                                ts:Create(v141.Decal, TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                                    Transparency = 1
                                                }):Play();
                                            end;

                                            task.wait(0.01);
                                            local _ = i;
                                        end;

                                        task.delay(1, v141.Destroy, v141);
                                    end);
                                    os_clock_ret = os.clock();
                                end;

                                task.wait();
                            end;

                            ts:Create(v131, TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Orientation = v131.Orientation + Vector3.new(0, 180, 0)
                            }):Play();

                            for _, descendant in v131:GetDescendants() do
                                if descendant:IsA("ParticleEmitter") then
                                    descendant.Enabled = false;
                                end;
                            end;

                            task.spawn(function() -- Line: 1617
                                -- upvalues: incam (ref), Root (ref), Parent (ref), plr (ref), Effects (ref), u77 (ref), ts (ref), rnum (ref)
                                for i = 1, 5 do
                                    if incam(Root.Position) or Parent == plr.Character then
                                        task.spawn(function() -- Line: 1620
                                            -- upvalues: Effects (ref), Root (ref), u77 (ref), ts (ref), rnum (ref)
                                            local v148 = Effects.Spiral:Clone();
                                            v148.CFrame = Root.CFrame * CFrame.new(0, -7, 0) * CFrame.Angles(0, math.random(0, 6.283185307179586), 0);
                                            v148.Parent = workspace.Thrown;
                                            table.insert(u77, v148);
                                            ts:Create(v148, TweenInfo.new(0.44, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                                Position = v148.Position + Vector3.new(0, 6.5, 0)
                                            }):Play();
                                            local v149 = rnum(6.5, 10);
                                            local v150 = rnum(15, 19);
                                            ts:Create(v148.Mesh, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                                Scale = Vector3.new(v149, v150, v149)
                                            }):Play();
                                            ts:Create(v148.Texture, TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                                                Transparency = 1
                                            }):Play();
                                            local os_clock_ret6 = os.clock();

                                            repeat
                                                local task_wait_ret = task.wait();
                                                v148.CFrame = v148.CFrame * CFrame.Angles(0, math.rad(1300 * task_wait_ret), 0);
                                            until os.clock() - os_clock_ret6 >= 0.45;

                                            task.delay(0.05, v148.Destroy, v148);
                                        end);
                                    end;

                                    task.wait(rnum(0.01, 0.03));
                                    local _ = i;
                                end;
                            end);
                            local math_random_ret2 = math.random(1, 2);

                            for i = 1, 6 do
                                if incam(Root.Position) or Parent == plr.Character then
                                    task.spawn(function() -- Line: 1666
                                        -- upvalues: rnum (ref), Effects (ref), math_random_ret2 (ref), Root (ref), u77 (ref), ts (ref), u76 (ref), u74 (ref)
                                        local v151 = rnum(5, 8);
                                        local v152 = rnum(18, 35);
                                        local v153 = Effects.WindPart1:Clone();
                                        local Decal = v153.Decal;
                                        local Mesh = v153.Mesh;

                                        if math_random_ret2 == 1 then
                                            Decal.Color3 = Color3.new(0, 0, 0);
                                            math_random_ret2 = 2;
                                        else
                                            Decal.Color3 = Color3.new(300, 300, 300);
                                            math_random_ret2 = 1;
                                        end;

                                        Mesh.Scale = Vector3.new(v151, 12, v151);
                                        v153.Position = Root.Position;
                                        local v154 = rnum(0, 360);
                                        v153.Orientation = Vector3.new(0, v154, 0);
                                        Decal.Transparency = 0.5;
                                        v153.Parent = workspace.Thrown;
                                        table.insert(u77, v153);
                                        ts:Create(Decal, TweenInfo.new(0.7, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
                                            Transparency = 1
                                        }):Play();
                                        local TweenInfo_new_ret = TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out);
                                        local v155 = {};
                                        local v156 = rnum(25, 29);
                                        v155.Scale = Vector3.new(v152, v156, v152);
                                        ts:Create(Mesh, TweenInfo_new_ret, v155):Play();
                                        local TweenInfo_new_ret2 = TweenInfo.new(0.3, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out);
                                        local v157 = {};
                                        local Orientation = v153.Orientation;
                                        local v158 = rnum(360, 720);
                                        v157.Orientation = Orientation + Vector3.new(0, v158, 0);
                                        ts:Create(v153, TweenInfo_new_ret2, v157):Play();

                                        for i2 = 1, #u76 do
                                            Decal.Texture = u74[i2];
                                            task.wait(0.03);
                                            local _ = i2;
                                        end;

                                        task.delay(0.7, v153.Destroy, v153);
                                    end);
                                end;

                                task.wait(rnum(0.01, 0.03));
                                local _ = i;
                            end;

                            local v159 = Effects.BigSpinEmit:Clone();
                            v159.Position = Root.Position;
                            v159.Parent = workspace.Thrown;
                            table.insert(u77, v159);
                            local v160 = (incam(Root.Position) or Parent == plr.Character) and 1 or 3;

                            for _, v in next, v159:GetDescendants() do
                                if v:IsA("ParticleEmitter") then
                                    smartEmit(v, v:GetAttribute("EmitCount") / v160);
                                end;
                            end;
                        end,

                        thirdstop = function() -- Line: 1727
                            -- upvalues: u78 (ref), Shared (ref)
                            if u78 then
                                u78:SetAttribute("Goto", nil);
                                u78:SetAttribute("Fallout", 0.7);
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Intensity = 6
                                });
                            end;
                        end,

                        ["end"] = function() -- Line: 1739
                        end
                    }) do
                        local u161 = nil;
                        u161 = v72:GetMarkerReachedSignal(i):Connect(function() -- Line: 1746
                            -- upvalues: Bind (copy), u78 (ref), u161 (ref), v (copy)
                            if Bind.Parent then
                                v();

                                return u161:Disconnect();
                            end;

                            if u78 then
                                u78:Destroy();
                            end;

                            return u161:Disconnect();
                        end);
                        table.insert(u79, u161);
                    end;

                    local u162 = nil;
                    u162 = Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 1761
                        -- upvalues: Bind (copy), u78 (ref), u162 (ref)
                        if not Bind.Parent then
                            if u78 then
                                u78:Destroy();
                            end;

                            return u162:Disconnect();
                        end;
                    end);
                    task.delay(8, function() -- Line: 1770
                        -- upvalues: u77 (copy), u79 (copy)
                        task.delay(5, function() -- Line: 1771
                            -- upvalues: u77 (ref)
                            for _, v in pairs(u77) do
                                v:Destroy();
                            end;
                        end);

                        for _, v in pairs(u79) do
                            v:Disconnect();
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            AirTrail = function(u163, p164, p165, p166) -- Line: 1785, Name: AirTrail
                -- upvalues: ray (copy), ts (copy), smartEmit (copy), CONTINUE (copy)
                local Hit = u163.Hit;
                local Root = u163.Root;
                local Uppercut = u163.Uppercut;
                local u167 = Uppercut;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local v168 = ray({
                    dir = Vector3.new(0, -50, 0),
                    orig = Hit.PrimaryPart.Position
                });
                local u169 = v168 and v168:FindFirstAncestorWhichIsA("Model");

                while u169 and u169:GetAttribute("CarS") == nil do
                    u169 = u169:FindFirstAncestorWhichIsA("Model");
                end;

                local u170 = u169 and Destruction.RideKeep(Hit.PrimaryPart.Position) or Hit.PrimaryPart.Position;
                local u171 = {};
                local u172 = nil;
                local u173 = 0;

                if u169 then
                    for _, descendant in Uppercut:GetDescendants() do
                        if descendant:IsA("ParticleEmitter") then
                            table.insert(u171, descendant);
                        end;
                    end;
                end;

                local u174 = game:GetService("CollectionService"):HasTag(Hit, "WitchBoss") or Hit:FindFirstChild("WitchCamera");
                local u175 = {};
                local u176 = false;

                for _, child in pairs(Uppercut:GetChildren()) do
                    if child.Name == "White" or child.Name == "Black" then
                        table.insert(u175, child);
                    end;
                end;

                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://14538962391",
                    Volume = 4,
                    Parent = Hit.PrimaryPart
                });
                shared_sfx_ret:Play();
                local u177 = nil;

                for _, v in pairs(Hit.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == "rbxassetid://10471478869" then
                        u177 = v;
                        break;
                    end;
                end;

                local u178 = nil;

                if not u177 then
                    u178 = Hit.Humanoid.AnimationPlayed:connect(function(p179) -- Line: 1832
                        -- upvalues: u177 (ref), u178 (ref)
                        local Animation = p179.Animation;

                        if not Animation then
                            return;
                        end;

                        if Animation.AnimationId:match("[/=](%d+)") == "10471478869" then
                            u177 = p179;

                            return u178:Disconnect();
                        end;
                    end);
                end;

                local function u181() -- Line: 1846
                    -- upvalues: u167 (copy), u178 (ref), u181 (ref)
                    if u167 then
                        task.spawn(function() -- Line: 1848
                            -- upvalues: u167 (ref)
                            local v180 = tick();

                            for i = 1, 100 do
                                u167.CFrame = CFrame.new(2000000000, 2000000000, 2000000000);

                                if tick() - v180 > 2.5 then
                                    break;
                                end;

                                wait(0.05);
                                local _ = i;
                            end;
                        end);
                    end;

                    if u178 then
                        u178:Disconnect();
                    end;

                    u181 = function() -- Line: 1862
                    end;
                end;

                local u182 = tick();
                local u183 = nil;
                u183 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 1866
                    -- upvalues: u177 (ref), u181 (ref), u183 (ref), u182 (copy), Hit (copy), Uppercut (ref), Root (copy), Destruction (copy), u170 (ref), u172 (ref), u173 (ref), u171 (copy), u176 (ref), u174 (copy), ts (ref), shared_sfx_ret (copy), ray (ref), u163 (copy), smartEmit (ref), u175 (copy), u169 (ref)
                    if u177 and not u177.IsPlaying then
                        u181();

                        return u183:Disconnect();
                    end;

                    if tick() - u182 > 25 then
                        u181();

                        return u183:Disconnect();
                    end;

                    if not (Hit and (Hit.Parent and (Hit.PrimaryPart and (Uppercut and (Uppercut.Parent and (Root.Parent and not Hit:FindFirstChild("RagdollCancel"))))))) then
                        u181();

                        return u183:Disconnect();
                    end;

                    local Position = Hit.PrimaryPart.Position;
                    local v184 = Destruction.RideGet(u170);

                    if type(u170) == "table" then
                        if (Position - v184).Magnitude > 0.01 then
                            local os_clock_ret = os.clock();
                            u172 = v184 - Position;
                            u173 = os_clock_ret;
                        elseif u172 and os.clock() - u173 < 0.15 then
                            v184 = Position + u172 or Position;
                        else
                            v184 = Position;
                        end;

                        for _, v in u171 do
                            v.LockedToPart = true;
                        end;
                    end;

                    local v185 = CFrame.new(Position, v184) * CFrame.Angles(3.141592653589793, 0, 0);

                    if v185.X ~= v185.X then
                        Uppercut.CFrame = CFrame.new(2000000000, 2000000000, 2000000000);

                        return;
                    end;

                    if Hit:FindFirstChild("zombiereviveforcefully") or Hit:FindFirstChild("LaunchLanded2") and not u176 then
                        for _, descendant in pairs(Uppercut:GetDescendants()) do
                            if descendant:IsA("Trail") or descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        return u183:Disconnect();
                    end;

                    if u174 and (tick() - u182 > 0.5 and not u176) then
                        u176 = true;

                        for _, descendant in pairs(Uppercut:GetDescendants()) do
                            if descendant:IsA("Trail") or descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        u181();

                        return u183:Disconnect();
                    end;

                    if Hit:FindFirstChild("LaunchLanded") and not u176 then
                        ts:Create(shared_sfx_ret, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Volume = 1
                        }):Play();
                        u176 = true;
                        local v186, v187 = ray({
                            dir = Vector3.new(0, -25, 0),
                            orig = Hit.PrimaryPart.Position
                        });

                        if not u163.NoEffects then
                            if v186 then
                                shared.sfx({
                                    SoundId = "rbxassetid://14538514072",
                                    PlaybackSpeed = 1.2,
                                    Volume = 1,
                                    CFrame = CFrame.new(v187)
                                }):Play();
                            end;

                            task.delay(0.075, function() -- Line: 1936
                                -- upvalues: ray (ref), Hit (ref), smartEmit (ref)
                                local v188 = game.ReplicatedStorage.Resources.Uppercut_Slam:Clone();
                                local v189, v190 = ray({
                                    dir = Vector3.new(0, -25, 0),
                                    orig = Hit.PrimaryPart.Position
                                });

                                if v189 then
                                    v188.Parent = workspace.Thrown;
                                    v188.Position = v190;

                                    for _, descendant in pairs(v188:GetDescendants()) do
                                        if descendant:IsA("ParticleEmitter") then
                                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                        end;
                                    end;

                                    game:GetService("Debris"):AddItem(v188, 10);
                                end;
                            end);
                        end;

                        task.delay(0.15, function() -- Line: 1956
                            -- upvalues: Uppercut (ref), u181 (ref), u183 (ref)
                            if Uppercut ~= 2000000000 then
                                for _, descendant in pairs(Uppercut:GetDescendants()) do
                                    if descendant:IsA("ParticleEmitter") then
                                        descendant.Enabled = false;
                                    end;
                                end;

                                Uppercut = 2000000000;
                                u181();

                                return u183:Disconnect();
                            end;
                        end);
                    end;

                    for _, v in pairs(u175) do
                        v.Enabled = Hit.PrimaryPart.Velocity.Y <= 0;
                    end;

                    u170 = u169 and Destruction.RideKeep(Hit.PrimaryPart.Position) or Hit.PrimaryPart.Position;
                    Uppercut.CFrame = v185;
                end);

                return CONTINUE;
            end,

            Rotate = function(p191, p192, p193, p194) -- Line: 1982, Name: Rotate
                -- upvalues: ts (copy), CONTINUE (copy)
                local Weld = p191.Weld;
                local Crazy = p191.Crazy;
                ts:Create(Crazy, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Transparency = 0
                }):Play();
                task.spawn(function() -- Line: 1991
                    -- upvalues: Crazy (copy), Weld (copy)
                    local u195 = nil;
                    u195 = shared.loop(function() -- Line: 1992
                        -- upvalues: Crazy (ref), Weld (ref), u195 (ref)
                        if not (Crazy.Parent and (Weld.Parent and not Crazy:GetAttribute("Done"))) then
                            return u195();
                        end;

                        Weld.C0 = Weld.C0:lerp(Weld.C0 * CFrame.Angles(0, 0.20943951023931956, 0), 0.5);
                    end, 60);
                end);

                return CONTINUE;
            end,

            FixCFrame = function(p196, p197, p198, p199) -- Line: 2004, Name: FixCFrame
                -- upvalues: CONTINUE (copy)
                p196.Character.HumanoidRootPart.CFrame = p196.CFrame;
                p196.Character:SetPrimaryPartCFrame(p196.CFrame);

                return CONTINUE;
            end,

            HighlightMe = function(p200, p201, p202, p203) -- Line: 2013, Name: HighlightMe
                -- upvalues: legacy (copy), ts (copy), CONTINUE (copy)
                local Character = p200.Character;
                local v204 = p200.Color or Color3.new(1, 1, 1);
                local v205 = legacy.Highlight:Clone();
                v205.Adornee = Character;
                v205.FillColor = v204;
                v205.FillTransparency = 0.15;
                v205.OutlineTransparency = 1;
                v205.Parent = Character;
                v205.Enabled = true;
                local PointLight = Instance.new("PointLight");
                PointLight.Range = 10;
                PointLight.Brightness = 2.5;
                PointLight.Color = v204;
                PointLight.Parent = Character.PrimaryPart;
                local v206 = p200.Length or 0.5;
                ts:Create(PointLight, TweenInfo.new(v206, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0), {
                    Range = 0
                }):Play();
                game:service("Debris"):AddItem(PointLight, v206);
                game:service("Debris"):AddItem(v205, v206 + 0.45);
                ts:Create(v205, TweenInfo.new(v206 + 0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    FillTransparency = 1,
                    OutlineTransparency = 1
                }):Play();

                return CONTINUE;
            end,

            UltIndicator = function(p207, p208, p209, p210) -- Line: 2047, Name: UltIndicator
                -- upvalues: plr (copy), Shared (copy), CONTINUE (copy)
                local shared_sfx_ret = shared.sfx({
                    SoundId = p207.Sound,
                    Volume = p207.Volume,
                    Parent = plr.Character.PrimaryPart
                });
                Shared.repfire({
                    Effect = "HighlightMe",
                    Character = plr.Character,
                    Length = math.clamp(shared_sfx_ret.TimeLength, 2, 10)
                });
                shared_sfx_ret:Play();

                return CONTINUE;
            end,

            BatDebris = function(u211, p212, p213, p214) -- Line: 2067, Name: BatDebris
                -- upvalues: rnum (copy), Shared (copy), ts (copy), pieces (copy), CONTINUE (copy)
                local Start = u211.Start;
                local Root = u211.Root;
                local Ground = u211.Ground;
                local Bind = u211.Bind;
                local u215 = 0;
                local u216 = 0;
                local u217 = 0;

                if not Ground then
                    local v218 = {};

                    for _, v in { "Live", "Thrown" } do
                        local v219 = workspace:FindFirstChild(v);

                        if v219 then
                            table.insert(v218, v219);
                        end;
                    end;

                    local RaycastParams_new_ret = RaycastParams.new();
                    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                    RaycastParams_new_ret.FilterDescendantsInstances = v218;
                    local v220 = workspace:Raycast(Start + Vector3.new(0, 3, 0), Vector3.new(0, -8, 0), RaycastParams_new_ret);
                    Ground = v220 and v220.Instance or workspace.Terrain;
                end;

                local Part = Instance.new("Part");
                Part.Size = Vector3.new(1, 1, 1) * (u211.Size or 4);
                local CFrame_new_ret = CFrame.new(Start);
                local CFrame_Angles = CFrame.Angles;
                local v221 = rnum(-360, 360);
                local math_rad_ret = math.rad(v221);
                local v222 = rnum(-360, 360);
                local math_rad_ret2 = math.rad(v222);
                local v223 = rnum(-360, 360);
                Part.CFrame = CFrame_new_ret * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v223)));
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.Material = Ground.Material;
                Part.Color = Ground.Color;
                Part.CanTouch = false;
                Part.CanQuery = false;

                if Ground == workspace.Terrain then
                    Part.Material = Enum.Material.Sand;
                    Part.Color = Color3.fromRGB(227, 206, 157);
                end;

                Part.Parent = workspace.Thrown;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u224;

                if Destruction.RidePart(Part.Position) == nil or Destruction.RideRests == nil then
                    u224 = false;
                else
                    u224 = Destruction.RideRests(Part) ~= "world";
                end;

                local u225;

                if u224 then
                    u225 = Destruction.RideKeep(Start) or Start;
                else
                    u225 = Start;
                end;

                local u226 = nil;
                local u227 = nil;

                local function bdTween(p228, p229) -- Line: 2107
                    -- upvalues: u224 (copy), Destruction (copy), Part (copy), Shared (ref), ts (ref)
                    if u224 and Destruction.RidePart(Part.Position) then
                        return Shared.RideTween(Part, p228, p229);
                    end;

                    local v230 = ts:Create(Part, p228, p229);
                    v230:Play();

                    return v230;
                end;

                local Carry = u211.Carry;

                if Carry then
                    local Path = Carry.Path;
                    local u231 = Root.Parent and Root.Parent:FindFirstChildOfClass("Humanoid");

                    if u231 then
                        u231 = u231:FindFirstChildOfClass("Animator");
                    end;

                    local v232 = rnum(-1, 1);
                    local v233 = rnum(-1, 1);
                    local Vector3_new_ret = Vector3.new(v232, v233, rnum(-1, 1));
                    local u234 = Vector3_new_ret.Magnitude > 0.1 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0);
                    local u235 = rnum(3.5, 5);
                    local Lift = Carry.Lift;
                    local u236 = Lift and Lift[1][1] or Carry.From;
                    local u237 = u236;
                    local u238 = nil;
                    local u239 = Root.Parent == game.Players.LocalPlayer.Character;

                    local function held(p240) -- Line: 2128
                        -- upvalues: Path (copy)
                        for i = 2, #Path do
                            local v241 = Path[i - 1];
                            local v242 = Path[i];

                            if p240 < v242[1] then
                                local math_clamp_ret = math.clamp((p240 - v241[1]) / (v242[1] - v241[1]), 0, 1);

                                return CFrame.new(v241[2], v241[3], v241[4]):Lerp(CFrame.new(v242[2], v242[3], v242[4]), math_clamp_ret) * CFrame.fromOrientation(v241[5], v241[6], v241[7]):Lerp(CFrame.fromOrientation(v242[5], v242[6], v242[7]), math_clamp_ret);
                            end;

                            local _ = i;
                        end;

                        local v243 = Path[#Path];

                        return CFrame.new(v243[2], v243[3], v243[4]) * CFrame.fromOrientation(v243[5], v243[6], v243[7]);
                    end;

                    local function lifted(p244) -- Line: 2139
                        -- upvalues: Lift (copy)
                        for i = 2, #Lift do
                            local v245 = Lift[i - 1];
                            local v246 = Lift[i];

                            if p244 < v246[1] or i == #Lift then
                                return Vector3.new(v245[2], v245[3], v245[4]):Lerp(Vector3.new(v246[2], v246[3], v246[4]), (math.clamp((p244 - v245[1]) / (v246[1] - v245[1]), 0, 1)));
                            end;

                            local _ = i;
                        end;
                    end;

                    local u247 = nil;
                    local u248 = nil;
                    u247 = game:GetService("RunService").RenderStepped:Connect(function(p249) -- Line: 2148
                        -- upvalues: Part (copy), Bind (copy), Root (copy), u247 (ref), u237 (ref), u231 (copy), Carry (copy), u236 (copy), held (copy), u238 (ref), Lift (copy), lifted (copy), Start (copy), u248 (ref), u234 (ref), u235 (copy), u239 (copy)
                        if not (Part.Parent and (Bind.Parent and (Root.Parent and not (Bind:GetAttribute("Go") or Bind:GetAttribute("NoGo"))))) then
                            Part.LocalTransparencyModifier = 0;
                            u247:Disconnect();

                            return;
                        end;

                        u237 = u237 + p249;

                        for _, v in ipairs(u231 and u231:GetPlayingAnimationTracks() or {}) do
                            if v.Animation and string.find(v.Animation.AnimationId, tostring(Carry.Id), 1, true) then
                                u237 = math.max(v.TimePosition, u236);
                            end;
                        end;

                        local v250 = Root.CFrame.LookVector * Vector3.new(1, 0, 1);
                        local CFrame_lookAlong_ret = CFrame.lookAlong(Root.Position, v250.Magnitude > 0.05 and v250.Unit or Vector3.new(0, 0, -1));
                        local v251 = CFrame_lookAlong_ret * held(u237);

                        if not u238 or u237 < Carry.From then
                            u238 = Lift and CFrame_lookAlong_ret * lifted(u237) or Start;
                        end;

                        local math_clamp_ret = math.clamp((u237 - Carry.From) / (Carry.To - Carry.From), 0, 1);
                        u248 = u248 or Root.Position.Y;
                        local v252 = Root.Position.Y - u248;
                        local v253 = u238:Lerp(v251.Position - Vector3.new(0, v252, 0), math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
                        local v254 = Carry.Rise * 4 * math_clamp_ret * (1 - math_clamp_ret) + v252 * math.clamp(math_clamp_ret * 2 - 1, 0, 1) ^ 2;
                        local v255 = v253 + Vector3.new(0, v254, 0);
                        Part.CFrame = CFrame.new(v255) * CFrame.fromAxisAngle(u234, (1 - math_clamp_ret) * (Carry.To - Carry.From) * u235) * v251.Rotation;

                        if u239 then
                            Part.LocalTransparencyModifier = math.clamp((u237 - Carry.To) / 0.15, 0, 1) * 0.6;
                        end;
                    end);
                else
                    local TweenInfo_new_ret = TweenInfo.new(0.327, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    local v256 = {};
                    local CFrame_new_ret2 = CFrame.new((Vector3.new(Start.X, Root.Position.Y + 9, Start.Z)));
                    local CFrame_Angles2 = CFrame.Angles;
                    local v257 = rnum(-360, 360);
                    local math_rad_ret3 = math.rad(v257);
                    local v258 = rnum(-360, 360);
                    local math_rad_ret4 = math.rad(v258);
                    local v259 = rnum(-360, 360);
                    v256.CFrame = CFrame_new_ret2 * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(v259)));

                    if u224 and Destruction.RidePart(Part.Position) then
                        Shared.RideTween(Part, TweenInfo_new_ret, v256);
                    else
                        ts:Create(Part, TweenInfo_new_ret, v256):Play();
                    end;

                    task.delay(0.327, function() -- Line: 2181
                        -- upvalues: u215 (ref), u216 (ref), u217 (ref), rnum (ref), Destruction (copy), u225 (copy), Root (copy), u224 (copy), Part (copy), Shared (ref), ts (ref)
                        local v260 = rnum(-360, 360);
                        local v261 = rnum(-360, 360);
                        local v262 = rnum(-360, 360);
                        u215 = v260;
                        u216 = v261;
                        u217 = v262;
                        local v263 = Destruction.RideGet(u225);
                        local TweenInfo_new_ret2 = TweenInfo.new(0.327, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                        local v264 = {
                            CFrame = CFrame.new((Vector3.new(v263.X, Root.Position.Y + 1, v263.Z))) * CFrame.Angles(math.rad(u215), math.rad(u216), (math.rad(u217)))
                        };

                        if u224 and Destruction.RidePart(Part.Position) then
                            Shared.RideTween(Part, TweenInfo_new_ret2, v264);

                            return;
                        end;

                        ts:Create(Part, TweenInfo_new_ret2, v264):Play();
                    end);
                end;

                local u265 = nil;
                u265 = Bind:GetAttributeChangedSignal("NoGo"):Connect(function() -- Line: 2190
                    -- upvalues: Bind (copy), Part (copy), u265 (ref)
                    if Bind:GetAttribute("NoGo") then
                        Part.Anchored = false;
                        Part.CanCollide = false;
                        game:GetService("Debris"):AddItem(Part, 10);

                        return u265:Disconnect();
                    end;
                end);
                local u266 = nil;
                u266 = Bind:GetAttributeChangedSignal("Go"):Connect(function() -- Line: 2199
                    -- upvalues: u266 (ref), ts (ref), Part (copy), Bind (copy), u211 (copy), pieces (ref), rnum (ref), Destruction (copy), u215 (ref), u216 (ref), u217 (ref), u227 (ref), u226 (ref)
                    u266:Disconnect();
                    ts:Create(Part, TweenInfo.new(0, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        CFrame = Part.CFrame
                    }):Play();
                    local u267 = nil;
                    u267 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 2205
                        -- upvalues: Bind (ref), Part (ref), u267 (ref)
                        if not (Bind.Parent and Part.Parent) then
                            return u267:Disconnect();
                        end;

                        local Contact = Bind:FindFirstChild("Contact");
                        local v268;

                        if Contact then
                            v268 = Contact.Value;
                        else
                            v268 = Contact;
                        end;

                        if v268 then
                            Part.CFrame = Part.CFrame.Rotation + (v268.CFrame * CFrame.new(Contact:GetAttribute("Offset") or Vector3.new(0, 0, 0))).Position;
                        end;
                    end);
                    local u269 = nil;
                    u269 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 2216
                        -- upvalues: Bind (ref), Part (ref), u269 (ref), u211 (ref), pieces (ref), rnum (ref), Destruction (ref), u215 (ref), u216 (ref), u217 (ref), u227 (ref), u226 (ref)
                        if not (Bind.Parent and Part.Parent) then
                            return u269:Disconnect();
                        end;

                        if Bind:GetAttribute("FoundHit") then
                            local v270 = {};

                            if u211.Size and Bind:GetAttribute("CFrame") then
                                Part.CFrame = Part.CFrame.Rotation + Bind:GetAttribute("CFrame").Position;
                            end;

                            local v271 = pieces(Part, u211.Pieces or 5);

                            for _, v in pairs(v271) do
                                local v272 = v:FindFirstChildOfClass("Sound");

                                if v272 then
                                    v272:Destroy();
                                end;

                                shared.sfx({
                                    SoundId = ({ "rbxassetid://3932587334", "rbxassetid://3932587669", "rbxassetid://4307213273", "rbxassetid://4307214211" })[math.random(1, 4)],
                                    Parent = v,
                                    PlaybackSpeed = rnum(0.9, 1.1),
                                    Volume = rnum(0.5, 1) * 1.25
                                }):Play();
                                table.insert(v270, v);
                            end;

                            for _, v in pairs(v270) do
                                v.CanCollide = true;
                                v.CollisionGroup = "nocol";
                                v.Size = v.Size + Vector3.new(1, 1, 1);
                                v.Anchored = false;
                                local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                                local math_random_ret = math.random(-10, 10);
                                local math_random_ret2 = math.random(-5, 5);
                                BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret, math_random_ret2, math.random(-6, 6)) * rnum(0.5, 1);
                                BodyAngularVelocity.MaxTorque = Vector3.new(2000000000, 2000000000, 2000000000);
                                BodyAngularVelocity.Parent = v;
                                game:service("Debris"):AddItem(BodyAngularVelocity, 0.15);
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                BodyVelocity.Velocity = CFrame.new(v.Position, Part.CFrame.Position).lookVector * -rnum(45, 100);
                                local Velocity = BodyVelocity.Velocity;
                                local v273 = rnum(10, 25);
                                BodyVelocity.Velocity = Velocity + Vector3.new(0, v273, 0);
                                BodyVelocity.Parent = v;
                                game:service("Debris"):AddItem(BodyVelocity, 0.15);
                                task.delay(rnum(2, 3), function() -- Line: 2263
                                    -- upvalues: v (copy)
                                    v.CanCollide = false;
                                    game:GetService("Debris"):AddItem(v, 10);
                                end);
                            end;

                            return u269:Disconnect();
                        end;

                        local Attribute = Bind:GetAttribute("CFrame");

                        if Attribute and not Bind:FindFirstChild("Contact") then
                            local v274 = CFrame.new(Destruction.RideMap({
                                K = Attribute
                            }).K.Position) * CFrame.Angles(math.rad(u215), math.rad(u216), (math.rad(u217)));
                            local v275 = Destruction.RideHost(v274.Position);
                            local v276;

                            if v275 then
                                v276 = Destruction.RideFrame(v275);
                            else
                                v276 = v275;
                            end;

                            if v276 then
                                if Destruction.RideLoose then
                                    Destruction.RideLoose(Part);
                                end;

                                u227 = (u226 == v275 and u227 or v276:ToObjectSpace(Part.CFrame)):Lerp(v276:ToObjectSpace(v274), 0.3);
                                Part.CFrame = v276 * u227;
                            else
                                u227 = nil;
                                Part.CFrame = Part.CFrame:lerp(v274, 0.3);
                            end;

                            u226 = v275;
                            u215 = u215 + 0.25;
                            u216 = u216 + 0.15;
                            u217 = u217 - 0.175;
                        end;
                    end);
                end);
                task.delay(u211.Life or 3, function() -- Line: 2295
                    -- upvalues: u265 (ref), u266 (ref), Part (copy)
                    u265:Disconnect();
                    u266:Disconnect();
                    Part:Destroy();
                end);

                return CONTINUE;
            end,

            BezierTween = function(u277, p278, p279, p280) -- Line: 2305, Name: BezierTween
                -- upvalues: Shared (copy), legacy (copy), emulateEnvironment (copy), ts (copy), QuickFX (copy), smartEmit (copy), LifeScale (copy), CONTINUE (copy)
                if not Shared.g_Bezier then
                    Shared.g_Bezier = require(legacy.Bezier);
                end;

                for i, v in pairs(u277.New) do
                    if typeof(v) == "Instance" then
                        u277.New[i] = v.Position;
                    end;
                end;

                if not u277.Root then
                    local v281 = Shared.g_Bezier.new(unpack(u277.New));
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local v282, v283 = Destruction.RideOf(u277.Part);

                    if v282 then
                        local CFrameValue = Instance.new("CFrameValue");
                        CFrameValue.Value = u277.Part.CFrame;
                        v281:CreateCFrameTween(CFrameValue, { "Value" }, TweenInfo.new(u277.Time, Enum.EasingStyle.Linear)):Play();
                        Destruction.RideFollow(u277.Part, CFrameValue, v282, v283:Inverse(), u277.Time);
                        task.delay(u277.Time + 1, CFrameValue.Destroy, CFrameValue);
                    else
                        v281:CreateCFrameTween(u277.Part, { "CFrame" }, TweenInfo.new(u277.Time, Enum.EasingStyle.Linear)):Play();
                    end;

                    if u277.Continue then
                        local u284 = u277.Continue[1];
                        task.delay(u277.Time, function() -- Line: 2435
                            -- upvalues: u277 (copy), u284 (copy)
                            local u285 = u277.Continue[2];
                            local _ = u285.PrimaryPart.CFrame;
                            local u286 = 1;
                            local u287 = nil;
                            u287 = shared.loop(function() -- Line: 2439
                                -- upvalues: u286 (ref), u287 (ref), u285 (copy), u284 (ref)
                                u286 = u286 * 0.9;

                                if u286 <= 0.02 then
                                    return u287();
                                end;

                                u285:PivotTo(u285.PrimaryPart.CFrame + u284.lookVector * u286);
                            end, 60);
                        end);
                    end;

                    return CONTINUE;
                end;

                local CFrameValue = Instance.new("CFrameValue");
                CFrameValue.Value = u277.Root.CFrame;
                Shared.g_Bezier.new(unpack(u277.New)):CreateCFrameTween(CFrameValue, { "Value" }, TweenInfo.new(u277.Time, Enum.EasingStyle.Linear)):Play();

                if u277.FinalHit then
                    task.delay(u277.Time - 0.03, function() -- Line: 2323
                        -- upvalues: u277 (copy), emulateEnvironment (ref), ts (ref), Shared (ref), legacy (ref), QuickFX (ref), smartEmit (ref), LifeScale (ref)
                        local char = u277.char;
                        local _ = u277.hit;
                        local PrimaryPart = char.PrimaryPart;
                        local Chain = game.ReplicatedStorage.Resources.Chain;
                        local u288, u289 = emulateEnvironment(Chain, {}, 10);
                        game:GetService("TweenService");
                        local workspace_Thrown = workspace.Thrown;
                        local _ = task.wait;
                        Random.new();
                        local _ = Shared.g_QuickWeldNew;

                        for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                            if v.Animation.AnimationId == u277.id then
                                break;
                            end;
                        end;

                        if not u277.finalhit then
                            return;
                        end;

                        local function FinalHitEvent() -- Line: 2350
                            -- upvalues: legacy (ref), u289 (copy), Chain (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), u288 (copy), smartEmit (ref), LifeScale (ref)
                            local meshemit = require(legacy.meshemit);
                            local v290 = u289._maid:give(Chain.meshes.chainthrow:Clone());
                            v290:ScaleTo(2);
                            v290:PivotTo(PrimaryPart.CFrame * v290:GetAttribute("Offset"));
                            v290.Parent = workspace_Thrown;

                            for _, child in v290:GetChildren() do
                                meshemit(child.Start);
                            end;

                            game:GetService("TweenService");
                            local v291 = QuickFX({
                                FX = u288.Throw2,
                                Maid = u289._maid,
                                Anchor = PrimaryPart.CFrame * Chain.Throw2:GetAttribute("Offset") * CFrame.new(0, 0, -5)
                            });
                            v291:ScaleTo(2);

                            for _, descendant in pairs(v291:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            local v292 = QuickFX({
                                FX = u288.Slam2Fx,
                                Maid = u289._maid,
                                Anchor = PrimaryPart.CFrame * Chain.Throw2:GetAttribute("Offset") * CFrame.new(0, 0, -5) * CFrame.Angles(1.5707963267948966, 0, 0)
                            });
                            v292:ScaleTo(1);
                            LifeScale({
                                Scale = 0.5,
                                FX = v292
                            });

                            for _, descendant in pairs(v292:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;

                            local v293 = u289._maid:give(Chain.meshes.slam:Clone());
                            v293:ScaleTo(2);
                            v293:PivotTo(PrimaryPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0));
                            v293.Parent = workspace_Thrown;

                            for _, child in v293:GetChildren() do
                                meshemit(child.Start);
                            end;

                            local v294 = QuickFX({
                                FX = u288.Slam,
                                Maid = u289._maid,
                                Anchor = PrimaryPart.CFrame * CFrame.new(0, -PrimaryPart.Size.Y * 1.5, 0)
                            });
                            v294:ScaleTo(2);

                            for _, descendant in pairs(v294:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;
                        end;

                        task.wait(0.06);
                        task.spawn(FinalHitEvent);
                    end);
                end;

                Shared.repfire({
                    Effect = "Tween Root",
                    RS = true,
                    LookAt = true,
                    Root = u277.Root,
                    Given = CFrameValue,
                    NoRide = u277.NoRide,
                    Exit = u277.Exit,
                    LookAtPart = u277.LookAtPart,
                    CFrame = CFrame.new(u277.New[3], u277.New[1]),
                    Time = u277.Time
                });
            end,

            SystemMessage = function(p295, p296, p297, p298) -- Line: 2453, Name: SystemMessage
                -- upvalues: CONTINUE (copy)
                local _ = p295.Info.Text;

                if p295.Info.Color then
                    local Color = p295.Info.Color;
                    p295.Info.Text = ("<font color=\"rgb(%s, %s, %s)\">%s</font>"):format(math.floor(Color.R * 255), math.floor(Color.G * 255), math.floor(Color.B * 255), p295.Info.Text);
                end;

                if p295.Info then
                    local v299, v300 = p295.Info.Text:gsub("• ", "<font color=\"rgb(255, 255, 255)\">• </font>");
                    p295.Info.Text = v299;
                    local _ = v300 > 0;
                end;

                game.TextChatService.TextChannels.RBXGeneral:DisplaySystemMessage(p295.Info.Text);

                return CONTINUE;
            end,

            NinjaRunStart = function(p301, p302, p303, p304) -- Line: 2480, Name: NinjaRunStart
                -- upvalues: ts (copy), smartEmit (copy), CONTINUE (copy)
                local Root = p301.Root;
                local v305 = game.ReplicatedStorage.Resources.NinjaRun.Dash_Effect:Clone();
                local Shock = v305.Shock;
                v305:SetPrimaryPartCFrame((p301.Recyle or Root.CFrame) * CFrame.new(0, 0, -3));

                if p301.Recyle then
                    Shock.Size = Shock.Size * 25;
                end;

                v305.Parent = workspace.Thrown;
                Shock.Decal.Transparency = 0.4;

                if p301.Recyle then
                    Shock.Decal.Transparency = 0;
                end;

                ts:Create(Shock.Mesh, TweenInfo.new(0.32, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(0.35, 0.37, 0.37)
                }):Play();
                ts:Create(Shock.Decal, TweenInfo.new(0.32, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                ts:Create(Shock, TweenInfo.new(0.32, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = Shock.CFrame * CFrame.new(-3, 0, 0)
                }):Play();
                game.Debris:AddItem(Shock, 0.32);

                for _, descendant in pairs(v305.Dash1:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and not p301.Recyle then
                        shared.resizeparticle(descendant, 2);
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                    end;
                end;

                game:GetService("Debris"):AddItem(v305, 5);

                return CONTINUE;
            end,

            NinjaSprintStep = function(p306, p307, p308, p309) -- Line: 2515, Name: NinjaSprintStep
                -- upvalues: ray (copy), ts (copy), smartEmit (copy), CONTINUE (copy)
                local Char = p306.Char;
                local u310 = game.ReplicatedStorage.Resources.NinjaRun.Step:Clone();
                local v311, v312, _, v313 = ray({
                    dir = Vector3.new(0, -4, 0),
                    orig = Char:FindFirstChild(p306.Type .. " Leg").Position
                });

                if v311 then
                    if p306.Emote then
                        u310.Root.Attachment.Dust_Long:Destroy();
                        u310.Root.Attachment.Dust_Up:Destroy();
                    end;

                    u310:SetPrimaryPartCFrame(CFrame.new(v312, v312 + v313) * CFrame.Angles(-1.5707963267948966, 0, 0));
                    u310.Parent = workspace.Thrown;
                    coroutine.wrap(function() -- Line: 2532
                        -- upvalues: u310 (copy), ts (ref)
                        local Shock = u310.Shock;
                        ts:Create(Shock.Mesh, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Scale = Vector3.new(0.1, 0.15, 0.15)
                        }):Play();
                        ts:Create(Shock.Decal, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        ts:Create(Shock, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Position = Shock.Position - Vector3.new(0, 1.2, 0)
                        }):Play();
                        game.Debris:AddItem(Shock, 0.2);
                    end)();
                    local Color = v311.Color;
                    local Color3_new_ret = Color3.new(Color.R + 0.1, Color.G + 0.1, Color.B + 0.1);

                    for _, descendant in pairs(u310:GetDescendants()) do
                        if string.find(descendant.Name, "Dust") then
                            descendant.Color = ColorSequence.new(Color3_new_ret, Color3_new_ret);
                        end;
                    end;

                    for _, descendant in pairs(u310:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;

                    game.Debris:AddItem(u310, 3);

                    return CONTINUE;
                end;
            end,

            NinjaRunStart2 = function(p314, p315, p316, p317) -- Line: 2563, Name: NinjaRunStart2
                -- upvalues: ts (copy), smartEmit (copy), CONTINUE (copy)
                local Root = p314.Root;
                local v318 = game.ReplicatedStorage.Resources.NinjaRun.Dash_Effect:Clone();
                local Shock = v318.Shock;
                v318:SetPrimaryPartCFrame(Root.CFrame * CFrame.new(0, 0, -3));
                v318.Parent = workspace.Thrown;
                Shock.Decal.Transparency = 0.3;
                ts:Create(Shock.Mesh, TweenInfo.new(0.23, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Scale = Vector3.new(1.3, 0.15, 0.15)
                }):Play();
                ts:Create(Shock.Decal, TweenInfo.new(0.23, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    Transparency = 1
                }):Play();
                ts:Create(Shock, TweenInfo.new(0.23, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = Shock.CFrame * CFrame.new(3, 0, 0)
                }):Play();
                game.Debris:AddItem(Shock, 0.23);

                for _, descendant in pairs(v318.Dash2:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        shared.resizeparticle(descendant, 2);
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                    end;
                end;

                game:GetService("Debris"):AddItem(v318, 5);

                return CONTINUE;
            end,

            NinjaRunCharge = function(p319, p320, p321, p322) -- Line: 2591, Name: NinjaRunCharge
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local Root = p319.Root;
                local v323 = game.ReplicatedStorage.Resources.NinjaRun.Charge_Effect:Clone();
                v323.CFrame = Root.CFrame * CFrame.new(0, 0, -3);
                v323.Parent = workspace.Thrown;

                for _, descendant in pairs(v323:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        shared.resizeparticle(descendant, 2);
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                    end;
                end;

                game:GetService("Debris"):AddItem(v323, 5);

                return CONTINUE;
            end
        };
    end)(), (function(...) -- Line: 2612
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local flydirs = Shared.flydirs;
        local rnum = Shared.rnum;
        local uis__1063 = Shared.uis__1063;
        local mobile__1064 = Shared.mobile__1064;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local ray = Shared.ray;
        local PlayTween = Shared.PlayTween;
        local QuickFX = Shared.QuickFX;
        local PlayAttachment = Shared.PlayAttachment;
        local Able = Shared.Able;
        local emulateEnvironment = Shared.emulateEnvironment;

        return {
            NinjaRunHeavy = function(p324, p325, p326, p327) -- Line: 2639, Name: NinjaRunHeavy
                -- upvalues: plr (copy), ray (copy), ts (copy), smartEmit (copy), CONTINUE (copy)
                local Root = p324.Root;
                local u328 = game.ReplicatedStorage.Resources.NinjaRun.Heavy_Effects:Clone();
                u328.Parent = workspace.Thrown;
                local u329 = p324.Rootcfr or Root.CFrame;
                local u330 = p324.Finaloffset or u329 * CFrame.new(0, 0, -40);
                u328.End:SetPrimaryPartCFrame(u330);
                u328.Start:SetPrimaryPartCFrame(u329);
                u328.Parent = workspace.Thrown;
                game:GetService("Debris"):AddItem(u328, 15);

                if plr.Character then
                    local _ = plr.Character.PrimaryPart == Root;
                end;

                task.spawn(function() -- Line: 2656
                    -- upvalues: ray (ref), u330 (copy), u328 (copy), ts (ref)
                    local v331, v332 = ray({
                        dir = Vector3.new(0, -8, 0),
                        orig = u330.p
                    });
                    local Sword_Mark = u328.End.Sword_Mark;

                    if not v331 then
                        Sword_Mark:Destroy();

                        return;
                    end;

                    Sword_Mark.CFrame = u330 * CFrame.Angles(0, 0.6108652381980153, 0);
                    Sword_Mark.Position = v332;
                    Sword_Mark.CFrame = Sword_Mark.CFrame * CFrame.new(0, 0, -2);
                    ts:Create(Sword_Mark.Decal, TweenInfo.new(0.25, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Color3 = Color3.fromRGB(0, 0, 0)
                    }):Play();
                    task.wait(1.1);
                    ts:Create(Sword_Mark.Decal, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    game.Debris:AddItem(Sword_Mark, 3);
                end);
                task.spawn(function() -- Line: 2675
                    -- upvalues: u329 (copy), ts (ref), u330 (copy)
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    local Color3_new_ret = Color3.new(1, 1, 1);
                    local Neon = Enum.Material.Neon;
                    Part.Color = Color3_new_ret;
                    Part.Material = Neon;
                    Part.Size = Vector3.new(7, 7, 0.1);
                    Instance.new("SpecialMesh", Part).MeshType = Enum.MeshType.Sphere;
                    Part.CFrame = u329;
                    Part.Parent = workspace.Thrown;
                    local v333 = u329 * CFrame.new(0, 0, -20);
                    ts:Create(Part, TweenInfo.new(0.04, Enum.EasingStyle.Linear), {
                        Size = Vector3.new(2, 2, 28),
                        CFrame = v333
                    }):Play();
                    task.wait(0.04);
                    ts:Create(Part, TweenInfo.new(0.03, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Size = Vector3.new(0.1, 0.1, 4),
                        CFrame = u330 * CFrame.new(0, 0, -4)
                    }):Play();
                    game.Debris:AddItem(Part, 0.03);
                end);
                task.spawn(function() -- Line: 2693
                    -- upvalues: u328 (copy), ts (ref)
                    local Shock_Star = u328.End.Shock_Star;
                    Shock_Star.Decal.Transparency = 0;
                    ts:Create(Shock_Star.Mesh, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(0.1, 38, 0.1)
                    }):Play();
                    ts:Create(Shock_Star.Decal, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    ts:Create(Shock_Star, TweenInfo.new(0.18, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        CFrame = Shock_Star.CFrame * CFrame.new(0, 45, 0)
                    }):Play();
                    game.Debris:AddItem(Shock_Star, 0.18);
                end);
                local Teleport_Path = u328.Start.Teleport_Path;
                task.spawn(function() -- Line: 2707
                    -- upvalues: Teleport_Path (copy), ts (ref), smartEmit (ref)
                    for i = 1, 2 do
                        task.spawn(function() -- Line: 2709
                            -- upvalues: Teleport_Path (ref), i (copy), ts (ref)
                            local u334 = Teleport_Path:FindFirstChild("Wind_Beam" .. (i == 1 and "L" or "R"));
                            local NumberValue = Instance.new("NumberValue");
                            NumberValue.Changed:Connect(function() -- Line: 2714
                                -- upvalues: u334 (copy), NumberValue (copy)
                                u334.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.35, NumberValue.Value), NumberSequenceKeypoint.new(1, 1) });
                            end);
                            NumberValue.Value = 0.6;
                            ts:Create(NumberValue, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                                Value = 1
                            }):Play();
                            ts:Create(u334, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                                TextureSpeed = 0.1
                            }):Play();
                            game.Debris:AddItem(u334, 0.8);
                            game.Debris:AddItem(NumberValue, 0.8);
                        end);
                        task.spawn(function() -- Line: 2732
                            -- upvalues: Teleport_Path (ref), i (copy), smartEmit (ref)
                            local v335 = Teleport_Path:FindFirstChild("Start" .. tostring(i));
                            local v336 = Teleport_Path:FindFirstChild("End" .. tostring(i));
                            smartEmit(v335.Back_Wind, 1);
                            task.wait(0.03);
                            smartEmit(v336.Back_Wind, 1);
                        end);
                        local _ = i;
                    end;
                end);
                task.spawn(function() -- Line: 2742
                    -- upvalues: u328 (copy), ray (ref), u329 (copy), u330 (copy), ts (ref)
                    local Ground_Trail = u328.Ground_Trail;
                    local v337, v338 = ray({
                        dir = Vector3.new(0, -8, 0),
                        orig = (u329 * CFrame.new(0, 0, 7)).p
                    });
                    local v339, v340 = ray({
                        dir = Vector3.new(0, -8, 0),
                        orig = u330.p
                    });

                    if not (v337 and v339) then
                        return;
                    end;

                    local v341 = v340 + Vector3.new(0, 0.1, 0);
                    Ground_Trail.CFrame = CFrame.new(v338 + Vector3.new(0, 0.1, 0), v341);
                    ts:Create(Ground_Trail, TweenInfo.new(0.15, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Position = v341
                    }):Play();
                    game.Debris:AddItem(Ground_Trail, 5);
                end);
                task.spawn(function() -- Line: 2764
                    -- upvalues: u328 (copy), ts (ref)
                    local Wind_Shock = u328.End.Wind_Shock;
                    ts:Create(Wind_Shock.Mesh, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Scale = Vector3.new(0.25, 0.525, 0.525)
                    }):Play();
                    ts:Create(Wind_Shock.Decal, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Transparency = 1
                    }):Play();
                    ts:Create(Wind_Shock, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        Position = Wind_Shock.Position - Vector3.new(0, 3, 0),
                        Orientation = Wind_Shock.Orientation - Vector3.new(0, 450, 0)
                    }):Play();
                    game.Debris:AddItem(Wind_Shock, 0.4);
                end);

                for _, descendant in pairs(u328.Start:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and not (descendant:IsDescendantOf(u328.Start.Wide.Second_Shock) or descendant:IsDescendantOf(u328.Start.Teleport_Path)) then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                    end;
                end;

                for _, descendant in pairs(u328.End:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                    end;
                end;

                task.delay(0.1, function() -- Line: 2787
                    -- upvalues: u328 (copy), smartEmit (ref)
                    for _, descendant in pairs(u328.Start.Wide.Second_Shock:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                        end;
                    end;
                end);

                return CONTINUE;
            end,

            FinalNinjaSlash = function(p342, p343, p344, p345) -- Line: 2799, Name: FinalNinjaSlash
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local v346 = game.ReplicatedStorage.Resources.SlashTwo.Attachment:Clone();
                v346.Parent = workspace.Terrain;
                v346.WorldPosition = (p342.Roottwo.CFrame * CFrame.new(
                    3.34902954,
                    0.658951521,
                    -3.39996338,
                    0.935123563,
                    -0.280936241,
                    0.215913936,
                    0.254853457,
                    0.109950677,
                    -0.960708439,
                    0.246157914,
                    0.953407407,
                    0.174415037
                )).Position;

                for _, child in pairs(v346:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        shared.resizeparticle(child, 1.5);
                        smartEmit(child, 5);
                    end;
                end;

                game:GetService("Debris"):AddItem(v346, 4);

                return CONTINUE;
            end,

            LookAtCamera = function(p347, p348, p349, p350) -- Line: 2817, Name: LookAtCamera
                -- upvalues: CONTINUE (copy)
                local Part = p347.Part;
                local u351 = nil;
                u351 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 2821
                    -- upvalues: Part (copy), u351 (ref)
                    if not (Part and Part.Parent) then
                        return u351:Disconnect();
                    end;

                    local v352 = Part;
                    v352.CFrame = CFrame.new(v352.CFrame.Position, (Vector3.new(workspace.CurrentCamera.CFrame.Position.X, v352.Position.Y, workspace.CurrentCamera.CFrame.Position.Z))) * CFrame.Angles(1.5707963267948966, 0, 1.8277045187202514);
                end);

                return CONTINUE;
            end,

            AfterimageVanish = function(p353, p354, p355, p356) -- Line: 2834, Name: AfterimageVanish
                -- upvalues: smartEmit (copy), CONTINUE (copy)
                local Root = p353.Root;
                shared.sfx({
                    Volume = 2.75,
                    PlaybackSpeed = 1,
                    SoundId = ({ "rbxassetid://13498704954", "rbxassetid://13498704840" })[math.random(1, 2)],
                    CFrame = Root.CFrame
                }):Play();
                local v357 = game.ReplicatedStorage.Resources.NinjaUlt.Start_Effects:Clone();
                v357:SetPrimaryPartCFrame(Root.CFrame);
                v357.Parent = workspace.Thrown;

                for _, descendant in pairs(v357:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") or 1);
                    end;
                end;

                game:GetService("Debris"):AddItem(v357, 10);

                return CONTINUE;
            end,

            NinjaAfterimageUltimate = function(p358, p359, p360, p361) -- Line: 2860, Name: NinjaAfterimageUltimate
                -- upvalues: rnum (copy), smartEmit (copy), ray (copy), ts (copy), incam (copy), CONTINUE (copy)
                local Root = p358.Root;
                local Bind = p358.Bind;
                local Character = p358.Character;
                local v362 = Character:FindFirstChildOfClass("Humanoid");
                local NinjaUlt = game.ReplicatedStorage.Resources.NinjaUlt;
                local u363 = {};
                local u364 = NinjaUlt.Afterimage_Line:Clone();
                local Dash_Animations = NinjaUlt.Dash_Animations;
                u364.Parent = workspace.Thrown;
                Bind:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 2873
                    -- upvalues: Bind (copy), u363 (copy), rnum (ref)
                    if not Bind.Parent then
                        for i, v in pairs(u363) do
                            v();
                            u363[i] = nil;
                            task.wait(rnum(0.01, 0.045));
                        end;
                    end;
                end);
                task.spawn(function() -- Line: 2883
                    -- upvalues: u364 (copy), Root (copy), Bind (copy), Character (copy), NinjaUlt (copy), smartEmit (ref), ray (ref), ts (ref)
                    u364:SetPrimaryPartCFrame(Root.CFrame * CFrame.new(0, -1.1, -2));
                    shared.sfx({
                        SoundId = "rbxassetid://13498726575",
                        Volume = 2,
                        Parent = u364.PrimaryPart
                    }):Play();
                    local v365 = tick();

                    repeat
                        u364:SetPrimaryPartCFrame(Root.CFrame * CFrame.new(0, -1.1, -2));
                        task.wait();
                    until not (Bind.Parent and (Character.Parent and (Root.Parent and tick() - v365 <= 5)));

                    for _, descendant in pairs(u364:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    game:GetService("Debris"):AddItem(u364, 3);
                    local End_Effects = NinjaUlt.End_Effects;
                    local v366 = End_Effects.Appear:Clone();
                    v366:SetPrimaryPartCFrame(Root.CFrame + Vector3.new(0, 14, 0));
                    v366.Parent = workspace.Thrown;

                    for _, descendant in pairs(v366:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount") / 2);
                        end;
                    end;

                    game:GetService("Debris"):AddItem(v366, 3);
                    task.wait(0.38);
                    local v367 = End_Effects.Falling:Clone();
                    v367.Anchored = false;
                    v367.CanCollide = false;
                    v367.Parent = workspace.Thrown;
                    local v368 = tick();

                    repeat
                        v367.CFrame = Character.Torso.CFrame * CFrame.new(0, -4, 0);
                        game:GetService("RunService").RenderStepped:Wait();
                    until not Character:FindFirstChild("NinjaFalling") or tick() - v368 > 5;

                    game:GetService("Debris"):AddItem(v367, 3);

                    for _, descendant in pairs(v367:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        end;
                    end;

                    local v369, v370, _, v371 = ray({
                        dir = Vector3.new(0, -8, 0),
                        orig = (Root.CFrame * CFrame.new(-0.65, 0, -1.3)).p
                    });

                    if not v369 then
                        return;
                    end;

                    local u372 = NinjaUlt.End_Effects.Grounded:Clone();
                    u372:SetPrimaryPartCFrame(CFrame.new(v370, v370 + v371) * CFrame.Angles(-1.5707963267948966, 0, 0));
                    u372.Parent = workspace.Thrown;
                    shared.sfx({
                        SoundId = "rbxassetid://13499140481",
                        TimePosition = 0.15,
                        Volume = 5,
                        CFrame = CFrame.new(v370)
                    }):Resume();
                    task.delay(0.7, function() -- Line: 2953
                        -- upvalues: ts (ref), u372 (copy)
                        ts:Create(u372.Ground_Texture.Decal, TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            Transparency = 1
                        }):Play();
                    end);

                    for _, descendant in pairs(u372:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                        end;
                    end;

                    game:GetService("Debris"):AddItem(u372, 5);
                    task.spawn(function() -- Line: 2965
                        -- upvalues: u372 (copy), ts (ref)
                        local Shockwave = u372.Shockwave;
                        ts:Create(Shockwave.Mesh, TweenInfo.new(0.21333333333333335, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Scale = Vector3.new(2.5, 4.5, 2.5)
                        }):Play();
                        ts:Create(Shockwave.Decal, TweenInfo.new(0.21333333333333335, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        ts:Create(Shockwave, TweenInfo.new(0.21333333333333335, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Position = Shockwave.Position - Vector3.new(0, 1.5, 0)
                        }):Play();
                        game:GetService("Debris"):AddItem(Shockwave, 0.21333333333333335);
                    end);
                    task.spawn(function() -- Line: 2976
                        -- upvalues: u372 (copy), ts (ref)
                        local Dirt = u372.Dirt;
                        ts:Create(Dirt.Mesh, TweenInfo.new(0.3666666666666667, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Scale = Vector3.new(0.27, 0.4, 0.4)
                        }):Play();
                        ts:Create(Dirt.Decal, TweenInfo.new(0.3666666666666667, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Transparency = 1
                        }):Play();
                        ts:Create(Dirt, TweenInfo.new(0.3666666666666667, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                            Position = Dirt.Position - Vector3.new(0, 1, 0)
                        }):Play();
                        game:GetService("Debris"):AddItem(Dirt, 0.3666666666666667);
                    end);
                end);
                local AppliedDescription = v362:GetAppliedDescription();
                AppliedDescription:SetAccessories({}, true);

                local function afterimage(p373) -- Line: 2992
                    -- upvalues: incam (ref), Root (copy), NinjaUlt (copy), rnum (ref), Dash_Animations (copy), AppliedDescription (copy), ts (ref), smartEmit (ref), u363 (copy), Bind (copy)
                    if not incam(Root.Position) then
                        return;
                    end;

                    local u374 = NinjaUlt.Clone_Rig:Clone();
                    local v375 = u374:FindFirstChildOfClass("Humanoid");
                    u374.Name = "Afterimage_Clone";
                    u374.Parent = workspace.Thrown;
                    local u376 = NinjaUlt.Rig_Effects:Clone();
                    u376.Anchored = false;
                    u376.CanCollide = false;
                    u376.CFrame = u374.Torso.CFrame;
                    local WeldConstraint = Instance.new("WeldConstraint", u376);
                    WeldConstraint.Part0 = u376;
                    WeldConstraint.Part1 = u374.Torso;
                    u376.Parent = workspace.Thrown;
                    v375.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                    local v377 = rnum(0.5, 18);
                    local v378 = Dash_Animations:FindFirstChild("Dash" .. tostring(math.random(1, 7)) .. "_" .. (p373 == 1 and "Right" or "Left"));
                    u374.HumanoidRootPart.CFrame = Root.CFrame * CFrame.new(1000, 1000, 1000);
                    v375:ApplyDescription(AppliedDescription);
                    local v379 = v375:LoadAnimation(v378);
                    v379.Looped = false;

                    for _, descendant in pairs(u374:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CastShadow = false;
                            task.spawn(function() -- Line: 3025
                                -- upvalues: descendant (copy)
                                for i = 1, 10 do
                                    descendant.CanCollide = false;
                                    task.wait(0.1);
                                    local _ = i;
                                end;
                            end);
                        end;
                    end;

                    task.wait(0.1);
                    u374.HumanoidRootPart.CFrame = Root.CFrame;
                    local u380 = Root.CFrame * CFrame.new(p373 == 1 and v377 and v377 or -v377, 0, -5);
                    task.spawn(function() -- Line: 3040
                        -- upvalues: rnum (ref), ts (ref), u374 (copy), u380 (copy)
                        local v381 = rnum(0.04, 0.11);
                        ts:Create(u374.HumanoidRootPart, TweenInfo.new(v381, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                            CFrame = u380
                        }):Play();
                        task.wait(v381);

                        if not u374:FindFirstChild("HumanoidRootPart") then
                            return;
                        end;

                        ts:Create(u374.HumanoidRootPart, TweenInfo.new(2, Enum.EasingStyle.Linear), {
                            CFrame = u380 * CFrame.new(0, 0, -11)
                        }):Play();
                    end);
                    local v382 = NinjaUlt.Afterimage_Spawn:Clone();
                    v382.CFrame = u380;
                    v382.Parent = workspace.Thrown;
                    game:GetService("Debris"):AddItem(v382, 3);

                    for _, descendant in pairs(v382:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant:GetAttribute("EmitCount") / 2);
                        end;
                    end;

                    v379:Play();
                    v379:AdjustSpeed(rnum(1, 4));
                    shared.sfx({
                        SoundId = ({ "rbxassetid://13498704840", "rbxassetid://13498784533", "rbxassetid://13498776114", "rbxassetid://13498704954", "rbxassetid://13498705091", "rbxassetid://13498705202" })[math.random(1, 6)],
                        Volume = rnum(1.45, 1.75),
                        PlaybackSpeed = rnum(1, 1.3),
                        CFrame = u380
                    }):Play();
                    task.spawn(function() -- Line: 3069
                        -- upvalues: u374 (copy), ts (ref)
                        local u383 = {};

                        for _, descendant in pairs(u374:GetDescendants()) do
                            if (descendant:IsA("BasePart") or descendant:IsA("Decal")) and descendant.Transparency < 1 then
                                u383[#u383 + 1] = descendant;
                            end;
                        end;

                        local NumberValue = Instance.new("NumberValue");
                        NumberValue.Value = 0.5;
                        game.Debris:AddItem(NumberValue, 4);
                        local u384 = 0;
                        local u385 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 3084
                            -- upvalues: u384 (ref), NumberValue (copy), u383 (copy)
                            local os_clock_ret = os.clock();

                            if os_clock_ret - u384 < 0.03 then
                                return;
                            end;

                            u384 = os_clock_ret;
                            local Value = NumberValue.Value;

                            if math.random(1, 5) == 2 then
                                return;
                            end;

                            for i = 1, #u383 do
                                u383[i].LocalTransparencyModifier = Value;
                                local _ = i;
                            end;
                        end);
                        task.delay(4, function() -- Line: 3095
                            -- upvalues: u385 (ref)
                            if u385 then
                                return u385:Disconnect();
                            end;
                        end);
                        ts:Create(NumberValue, TweenInfo.new(0.02, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
                            Value = 0.8
                        }):Play();
                    end);

                    local function destroyrig() -- Line: 3104
                        -- upvalues: u374 (copy), NinjaUlt (ref), smartEmit (ref), u376 (copy), u363 (ref)
                        local Torso = u374:FindFirstChild("Torso");

                        if Torso then
                            local v386 = NinjaUlt.Afterimage_Despawn:Clone();
                            v386.Position = Torso.Position - Vector3.new(0, 3, 0);
                            v386.Parent = workspace.Thrown;

                            for _, descendant in pairs(v386:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount") / 2);
                                end;
                            end;

                            game:GetService("Debris"):AddItem(v386, 4);
                        end;

                        u374:Destroy();
                        u376:Destroy();
                        u363[u374] = nil;
                    end;

                    if not Bind.Parent then
                        destroyrig();
                    end;

                    u363[u374] = destroyrig;
                    local u387 = v379.Stopped:Connect(function() -- Line: 3129
                        -- upvalues: u363 (ref), u374 (copy), destroyrig (copy)
                        if not u363[u374] then
                            return;
                        end;

                        destroyrig();
                    end);
                    task.delay(5, function() -- Line: 3134
                        -- upvalues: u387 (copy)
                        u387:Disconnect();
                    end);
                end;

                local u388 = 0;

                repeat
                    task.spawn(function() -- Line: 3141
                        -- upvalues: Bind (copy), Character (copy), Root (copy), u363 (copy), afterimage (copy), u388 (ref)
                        if Bind.Parent and (Character.Parent and Root.Parent) then
                            afterimage(u388 % 2);

                            return;
                        end;

                        for _, v in pairs(u363) do
                            v();
                        end;
                    end);
                    u388 = u388 + 1;
                    task.wait(0.125);
                until not (Bind.Parent and (Character.Parent and Root.Parent));

                return CONTINUE;
            end,

            Notification = function(p389, p390, p391, p392) -- Line: 3159, Name: Notification
                -- upvalues: Shared (copy), CONTINUE (copy)
                local v393 = {
                    Title = p389.Title or "NOTIFICATION",
                    Text = p389.Text or p389.Message,
                    Duration = p389.Duration or 5,
                    Bind = p389.Bind,
                    AnimatedTitle = p389.AnimatedTitle
                };
                v393.Button1 = shared.resetbe and (p389.Button or p389.Button1);
                v393.Button2 = p389.Button2;
                v393.Callback = p389.Callback or (p389.Button or p389.Button1) and shared.resetbe;

                for i, v in pairs(p389) do
                    if not v393[i] then
                        v393[i] = v;
                    end;
                end;

                shared.createNotification(v393);

                if p389.char then
                    Shared.lastpickedcharacter = p389.char;
                end;

                return CONTINUE;
            end,

            VoteTeleport = function(p394, p395, p396, p397) -- Line: 3193, Name: VoteTeleport
                -- upvalues: CONTINUE (copy)
                game:GetService("StarterGui"):SetCore("SendNotification", {
                    Title = "WANT TO VOTE?",
                    Text = "Search \"Roblox Innovation Awards 2024\" game on Roblox! Or click teleport.",
                    Button1 = "Teleport",
                    Duration = 60,
                    Callback = shared.resetbe
                });

                return CONTINUE;
            end,

            Part0nil = function(p398, p399, p400, p401) -- Line: 3207, Name: Part0nil
                -- upvalues: CONTINUE (copy)
                p398.Weld.Part0 = nil;

                return CONTINUE;
            end,

            NinjaFlash = function(p402, p403, p404, p405) -- Line: 3216, Name: NinjaFlash
                -- upvalues: legacy (copy), ts (copy), CONTINUE (copy)
                local Ninjaflash = legacy.Ninjaflash;
                local u406 = legacy.RR:Clone();
                u406.TintColor = Ninjaflash.ImageColor3;
                u406.Parent = game.Lighting;
                ts:Create(u406, TweenInfo.new(3.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    TintColor = Color3.fromRGB(255, 255, 255)
                }):Play();
                task.delay(3.75, function() -- Line: 3225
                    -- upvalues: u406 (copy)
                    u406:Destroy();
                end);

                return CONTINUE;
            end,

            IncinerateScreen = function(u407, p408, p409, p410) -- Line: 3233, Name: IncinerateScreen
                -- upvalues: legacy (copy), ts (copy), rnum (copy), CONTINUE (copy)
                local u411 = legacy.RR:Clone();
                u411.Parent = game.Lighting;
                ts:Create(u411, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    TintColor = Color3.fromRGB(255, 202, 178)
                }):Play();
                task.spawn(function() -- Line: 3241
                    -- upvalues: u411 (copy), rnum (ref), u407 (copy)
                    local v412 = tick();
                    wait(0.5);

                    repeat
                        task.wait();
                        u411.TintColor = Color3.fromRGB(255, 202 + rnum(-8, 8), 178 + rnum(-8, 8));
                    until tick() - v412 > (u407.Time or 1);
                end);
                task.delay(u407.Time or 1, function() -- Line: 3249
                    -- upvalues: ts (ref), u411 (copy)
                    ts:Create(u411, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        TintColor = Color3.fromRGB(255, 255, 255)
                    }):Play();
                    game:GetService("Debris"):AddItem(u411, 2);
                end);

                return CONTINUE;
            end,

            TweenWeld = function(p413, p414, p415, p416) -- Line: 3260, Name: TweenWeld
                -- upvalues: ts (copy), CONTINUE (copy)
                ts:Create(p413.Weld, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    C0 = p413.C0
                }):Play();

                return CONTINUE;
            end,

            JustTween = function(p417, p418, p419, p420) -- Line: 3270, Name: JustTween
                -- upvalues: ts (copy), CONTINUE (copy)
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local Target = p417.Target;
                local Goal = p417.Goal;
                local v421, v422;

                if typeof(Target) == "Instance" and (Target:IsA("BasePart") and (type(Goal) == "table" and typeof(Goal.CFrame) == "CFrame")) then
                    v421, v422 = Destruction.RideOf(Target);
                else
                    v421 = nil;
                    v422 = nil;
                end;

                if v421 then
                    local TweenInfo_new_ret = TweenInfo.new(p417.Time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
                    local table_clone_ret = table.clone(Goal);
                    table_clone_ret.CFrame = nil;
                    local CFrameValue = Instance.new("CFrameValue");
                    CFrameValue.Value = Target.CFrame;
                    ts:Create(CFrameValue, TweenInfo_new_ret, {
                        Value = Goal.CFrame
                    }):Play();

                    if next(table_clone_ret) then
                        ts:Create(Target, TweenInfo_new_ret, table_clone_ret):Play();
                    end;

                    Destruction.RideFollow(Target, CFrameValue, v421, v422:Inverse(), p417.Time);
                    task.delay(p417.Time + 1, CFrameValue.Destroy, CFrameValue);
                else
                    ts:Create(p417.Target, TweenInfo.new(p417.Time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p417.Goal):Play();
                end;

                return CONTINUE;
            end,

            FollowUp = function(u423, p424, p425, p426) -- Line: 3298, Name: FollowUp
                -- upvalues: plr (copy), CONTINUE (copy)
                local Character = plr.Character;
                local Root = u423.Root;
                local Hit = u423.Hit;
                local Anchor = u423.Anchor;
                local Destruction = require(game.ReplicatedStorage.Destruction);
                local u427, u428 = Destruction.RideOf(Root);
                local u429;

                if u427 then
                    if typeof(Hit) == "table" and typeof(Hit.Position) == "Vector3" then
                        u429 = Destruction.RidePart(Hit.Position) and u428:PointToObjectSpace(Hit.Position);
                    else
                        u429 = false;
                    end;
                else
                    u429 = u427;
                end;

                local v430 = {};
                local u431 = false;
                local u432 = nil;
                local u433 = nil;

                for _, v in { "Live", "Thrown" } do
                    local v434 = workspace:FindFirstChild(v);

                    if v434 then
                        table.insert(v430, v434);
                    end;
                end;

                local RaycastParams_new_ret = RaycastParams.new();
                RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Exclude;
                RaycastParams_new_ret.FilterDescendantsInstances = v430;
                RaycastParams_new_ret.RespectCanCollide = true;

                local function lift(p435) -- Line: 3328
                    -- upvalues: u423 (copy), RaycastParams_new_ret (copy)
                    if type(u423.Up) == "number" then
                        return u423.Up;
                    end;

                    local v436 = workspace:Blockcast(CFrame.new(p435), Vector3.new(2, 2, 2), Vector3.new(0, 75, 0), RaycastParams_new_ret);

                    return v436 and math.clamp(v436.Position.Y - p435.Y - 6, 4, 75) or 75;
                end;

                local function follow() -- Line: 3335
                    -- upvalues: Anchor (copy), Character (copy), Hit (copy), u433 (ref), u427 (copy), Destruction (copy), u428 (copy), u429 (copy), u431 (ref), Root (copy), u432 (ref), lift (copy)
                    if not (Anchor.Parent and (Character.Parent and Hit.Parent)) then
                        return u433:Disconnect();
                    end;

                    local v437 = u427 and (Destruction.RideFrame(u427) or u428);
                    local v438;

                    if u429 and v437 then
                        v438 = v437 * u429;
                    else
                        v438 = Hit.Position;
                    end;

                    if u427 and not (u431 or (u429 or Destruction.RidePart(v438))) then
                        u431 = true;

                        if Destruction.RideRelease and Root.Parent then
                            Destruction.RideRelease(Root.Parent, 2);
                        end;
                    end;

                    if not u427 or u431 then
                        local CFrame2 = Root.CFrame;
                        local CFrame_new_ret = CFrame.new(v438);
                        local v439 = lift(v438);
                        Root.CFrame = CFrame2:lerp(CFrame_new_ret + Vector3.new(0, v439, 0), 0.1);

                        return;
                    end;

                    u432 = u432 or v437:ToObjectSpace(Root.CFrame);
                    local CFrame_new_ret = CFrame.new(v438);
                    local v440 = lift(v438);
                    u432 = u432:Lerp(v437:ToObjectSpace(CFrame_new_ret + Vector3.new(0, v440, 0)), 0.1);
                    Root.CFrame = v437 * u432;
                end;

                if u427 and Root.Parent then
                    u433 = Destruction.RideStep(Root.Parent, follow);
                else
                    u433 = game:GetService("RunService").RenderStepped:Connect(follow);
                end;

                return CONTINUE;
            end,

            DogVariant = function(p441, p442, p443, p444) -- Line: 3366, Name: DogVariant
                -- upvalues: emulateEnvironment (copy), legacy (copy), QuickFX (copy), PlayAttachment (copy), Shared (copy), smartEmit (copy), Able (copy), PlayTween (copy), CONTINUE (copy)
                local char = p441.char;
                local id = p441.id;
                local PrimaryPart = char.PrimaryPart;
                local DogVariant = game.ReplicatedStorage.Resources.DogVariant;
                local u445, u446 = emulateEnvironment(DogVariant, {}, 12);
                game:GetService("TweenService");
                local workspace_Thrown = workspace.Thrown;
                local task_wait = task.wait;
                Random.new();
                local u447 = nil;

                for _, v in pairs(char.Humanoid:GetPlayingAnimationTracks()) do
                    if v.Animation.AnimationId == id or v.Animation.AnimationId == "rbxassetid://" .. id then
                        u447 = v;
                        break;
                    end;
                end;

                if not (u447 and u447.IsPlaying) then
                    return;
                end;

                if p441.absolutefirst then
                    if char == game.Players.LocalPlayer.Character or p441.victim == game.Players.LocalPlayer.Character then
                        return;
                    end;

                    return;
                end;

                local task_delay = task.delay;
                local u450 = {
                    spawn = task.spawn,
                    wait = task.wait,

                    delay = function(p448, u449) -- Line: 3417
                        -- upvalues: task_delay (copy), u447 (ref)
                        task_delay(p448, function() -- Line: 3418
                            -- upvalues: u447 (ref), u449 (copy)
                            if not (u447 and u447.IsPlaying) then
                                return;
                            end;

                            u449();
                        end);
                    end
                };

                if p441.hit2 then
                    local u451 = u446._maid:give(u445.HandTrail:Clone());
                    local HandTrail = u451.HandTrail;
                    HandTrail.Part0 = char["Right Arm"];
                    HandTrail.Part1 = u451;
                    HandTrail.Parent = char["Right Arm"];
                    u451.Parent = char;
                    game.Debris:AddItem(u451, 8);
                    u450.delay(4, function() -- Line: 3431
                        -- upvalues: u451 (copy)
                        for _, descendant in pairs(u451:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("PointLight") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("Trail") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    local u452 = u446._maid:give(u445.HandTrail:Clone());
                    local HandTrail2 = u452.HandTrail;
                    u452.Name = "HandTrail2";
                    HandTrail2.Name = "HandTrail2";
                    HandTrail2.Part0 = char["Left Arm"];
                    HandTrail2.Part1 = u452;
                    HandTrail2.Parent = char["Left Arm"];
                    u452.Parent = char;
                    u450.delay(4, function() -- Line: 3451
                        -- upvalues: u452 (copy)
                        for _, descendant in pairs(u452:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("PointLight") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("Trail") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);

                    for _, descendant in pairs(u451:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    for _, descendant in pairs(u452:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    local function SlamEvent() -- Line: 3490
                        -- upvalues: legacy (ref), u446 (copy), u445 (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), PlayAttachment (ref)
                        local meshemit = require(legacy.meshemit);
                        local v453 = u446._maid:give(u445.slam:Clone());
                        v453:PivotTo(PrimaryPart.CFrame * CFrame.new(1.609004020690918, -1.826474905014038, -4.008049964904785));
                        v453.Parent = workspace_Thrown;

                        for _, child in v453:GetChildren() do
                            meshemit(child.Start);
                        end;

                        PlayAttachment((QuickFX({
                            FX = u445.SlamAgainIg,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(1.36871337890625, -2.9000000953674316, -3.672722816467285)
                        })));
                    end;

                    u450.delay(0.1, function() -- Line: 3473, Name: HitEvent2
                        -- upvalues: legacy (ref), u446 (copy), u445 (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), PlayAttachment (ref)
                        local TweenService = game:GetService("TweenService");
                        local meshemit = require(legacy.meshemit);
                        local v454 = u446._maid:give(u445.hit2:Clone());
                        v454:PivotTo(PrimaryPart.CFrame * CFrame.new(-0.033532142639160156, 0.5577526092529297, -4.118535041809082) * CFrame.Angles(-1.5707963267948966, 0, 0));
                        v454.Parent = workspace_Thrown;

                        for _, child in v454:GetChildren() do
                            meshemit(child.Start);
                        end;

                        local v455 = QuickFX({
                            FX = u445.Hit2,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0.08613014221191406, 0.08645987510681152, -4.9280900955200195)
                        });
                        v455.Light.PointLight.Brightness = 3;
                        PlayAttachment(v455);
                        TweenService:Create(v455.Light.PointLight, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 0
                        }):Play();
                    end);
                    u450.delay(1.633, SlamEvent);

                    return;
                end;

                if p441.hit then
                    local u456 = u446._maid:give(u445.HandTrail:Clone());
                    local HandTrail = u456.HandTrail;
                    HandTrail.Part0 = char["Right Arm"];
                    HandTrail.Part1 = u456;
                    HandTrail.Parent = char["Right Arm"];
                    u456.Parent = char;
                    game.Debris:AddItem(u456, 8);
                    u450.delay(5, function() -- Line: 3518
                        -- upvalues: u456 (copy)
                        for _, descendant in pairs(u456:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("PointLight") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("Trail") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);
                    local u457 = u446._maid:give(u445.HandTrail:Clone());
                    local HandTrail2 = u457.HandTrail;
                    u457.Name = "HandTrail2";
                    HandTrail2.Name = "HandTrail2";
                    HandTrail2.Part0 = char["Left Arm"];
                    HandTrail2.Part1 = u457;
                    HandTrail2.Parent = char["Left Arm"];
                    u457.Parent = char;
                    u450.delay(5, function() -- Line: 3538
                        -- upvalues: u457 (copy)
                        for _, descendant in pairs(u457:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("PointLight") then
                                descendant.Enabled = false;
                            elseif descendant:IsA("Trail") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end);

                    for _, descendant in pairs(u456:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    for _, descendant in pairs(u457:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = true;
                        end;
                    end;

                    local function HitEvent() -- Line: 3560
                        -- upvalues: legacy (ref), u446 (copy), u445 (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), PlayAttachment (ref)
                        local TweenService = game:GetService("TweenService");
                        local meshemit = require(legacy.meshemit);
                        local v458 = u446._maid:give(u445.hit1:Clone());
                        v458:PivotTo(PrimaryPart.CFrame * CFrame.new(0.001125335693359375, -0.6396431922912598, -3.421370506286621) * CFrame.Angles(1.5707963267948966, 0, 0));
                        v458.Parent = workspace_Thrown;

                        for _, child in v458:GetChildren() do
                            meshemit(child.Start);
                        end;

                        local v459 = QuickFX({
                            FX = u445.Hit1,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0.08613014221191406, 0.08645987510681152, -4.339947700500488)
                        });
                        v459.Light.PointLight.Brightness = 3;
                        PlayAttachment(v459);
                        TweenService:Create(v459.Light.PointLight, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 0
                        }):Play();
                    end;

                    local function HitEvent2() -- Line: 3579
                        -- upvalues: legacy (ref), u446 (copy), u445 (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), PlayAttachment (ref)
                        local TweenService = game:GetService("TweenService");
                        local meshemit = require(legacy.meshemit);
                        local v460 = u446._maid:give(u445.hit2:Clone());
                        v460:PivotTo(PrimaryPart.CFrame * CFrame.new(-0.033532142639160156, 0.5577526092529297, -4.118535041809082) * CFrame.Angles(-1.5707963267948966, 0, 0));
                        v460.Parent = workspace_Thrown;

                        for _, child in v460:GetChildren() do
                            meshemit(child.Start);
                        end;

                        local v461 = QuickFX({
                            FX = u445.Hit2,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0.08613014221191406, 0.08645987510681152, -4.9280900955200195)
                        });
                        v461.Light.PointLight.Brightness = 3;
                        PlayAttachment(v461);
                        TweenService:Create(v461.Light.PointLight, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            Brightness = 0
                        }):Play();
                    end;

                    local function v463() -- Line: 3596
                        -- upvalues: legacy (ref), u446 (copy), u445 (copy), PrimaryPart (copy), workspace_Thrown (copy), QuickFX (ref), PlayAttachment (ref)
                        local meshemit = require(legacy.meshemit);
                        local v462 = u446._maid:give(u445.slam:Clone());
                        v462:PivotTo(PrimaryPart.CFrame * CFrame.new(1.609004020690918, -1.826474905014038, -4.008049964904785));
                        v462.Parent = workspace_Thrown;

                        for _, child in v462:GetChildren() do
                            meshemit(child.Start);
                        end;

                        PlayAttachment((QuickFX({
                            FX = u445.Slam,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(1.36871337890625, -2.9000000953674316, -3.672722816467285)
                        })));
                    end;

                    local function Slam2() -- Line: 3612
                        -- upvalues: QuickFX (ref), u445 (copy), u446 (copy), PrimaryPart (copy), PlayAttachment (ref)
                        PlayAttachment((QuickFX({
                            FX = u445.Slam2,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(1.250518798828125, -2.9000000953674316, -2.508051872253418)
                        })));
                    end;

                    local function FinalSlam() -- Line: 3619
                        -- upvalues: QuickFX (ref), u445 (copy), u446 (copy), PrimaryPart (copy), PlayAttachment (ref), legacy (ref), workspace_Thrown (copy)
                        PlayAttachment((QuickFX({
                            FX = u445.LastPunch,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(1.2530632019042969, -2.8647265434265137, -3.8198633193969727)
                        })));
                        local meshemit = require(legacy.meshemit);
                        local v464 = u446._maid:give(u445.last:Clone());
                        v464:PivotTo(PrimaryPart.CFrame * CFrame.new(1.6935005187988281, 2.4722299575805664, -2.7785959243774414));
                        v464.Parent = workspace_Thrown;

                        for _, child in v464:GetChildren() do
                            meshemit(child.Start);
                        end;
                    end;

                    local function Darkness() -- Line: 3633
                        -- upvalues: QuickFX (ref), u445 (copy), u446 (copy), PrimaryPart (copy), Shared (ref), DogVariant (copy), char (copy), u450 (copy), smartEmit (ref), Able (ref), task_wait (copy)
                        local v465 = QuickFX({
                            FX = u445.Aura,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0.41605472564697266, -1.8930546045303345, -1.7733497619628906)
                        });
                        local u466 = Shared.g_QuickWeldNew({
                            FX = DogVariant.Head,
                            Maid = u446._maid,
                            P = char.Head
                        });
                        local Weld = Instance.new("Weld");
                        v465.Anchored = false;
                        Weld.Part0 = PrimaryPart;
                        Weld.Part1 = v465;
                        Weld.C0 = CFrame.new(0.41605472564697266, -1.8930546045303345, -1.7733497619628906);
                        Weld.Parent = v465;
                        u450.delay(0.45, function() -- Line: 3661
                            -- upvalues: u466 (copy), smartEmit (ref)
                            for _, descendant in pairs(u466:GetDescendants()) do
                                if descendant:IsA("ParticleEmitter") then
                                    smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                                end;
                            end;
                        end);
                        Able({
                            On = true,
                            FX = u466
                        });
                        Able({
                            On = true,
                            FX = v465
                        });
                        task_wait(2.4);
                        Able({
                            On = false,
                            FX = v465
                        });
                        Able({
                            On = false,
                            FX = u466
                        });
                    end;

                    local function FirstEvent() -- Line: 3689
                        -- upvalues: u446 (copy), u445 (copy), char (copy), QuickFX (ref), PrimaryPart (copy), PlayAttachment (ref), legacy (ref), workspace_Thrown (copy), task_wait (copy), PlayTween (ref)
                        local v467 = u446._maid:give(u445.HandTrail:Clone());
                        local HandTrail3 = v467.HandTrail;
                        HandTrail3.Part0 = char["Right Arm"];
                        HandTrail3.Part1 = v467;
                        HandTrail3.Parent = char["Right Arm"];
                        v467.Parent = workspace.Thrown;
                        game.Debris:AddItem(v467, 3);
                        local v468 = u446._maid:give(u445.HandTrail:Clone());
                        local HandTrail4 = v468.HandTrail;
                        v468.Name = "HandTrail2";
                        HandTrail4.Name = "HandTrail2";
                        HandTrail4.Part0 = char["Right Arm"];
                        HandTrail4.Part1 = v468;
                        HandTrail4.Parent = char["Right Arm"];
                        v468.Parent = workspace.Thrown;
                        game.Debris:AddItem(HandTrail4, 3);
                        PlayAttachment((QuickFX({
                            FX = u445.Leap,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0.23482036590576172, -2.7138583660125732, 1.9873409271240234)
                        })));
                        game:GetService("TweenService");
                        local meshemit = require(legacy.meshemit);
                        local v469 = u446._maid:give(u445.leap:Clone());
                        v469:PivotTo(PrimaryPart.CFrame * CFrame.new(0.5596218109130859, -2.2343661785125732, 1.2362489700317383) * CFrame.Angles(0, 0, 0));
                        v469.Parent = workspace_Thrown;

                        for _, child in v469:GetChildren() do
                            meshemit(child.Start);
                        end;

                        task_wait(1);

                        for _, descendant in pairs(v467:GetDescendants()) do
                            if descendant:IsA("Trail") then
                                PlayTween(descendant, {
                                    Time = 0.35,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 0.35);
                            elseif descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;

                        for _, descendant in pairs(v468:GetDescendants()) do
                            if descendant:IsA("Trail") then
                                PlayTween(descendant, {
                                    Time = 0.35,
                                    EasingStyle = "Sine",
                                    Goal = {
                                        Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 1) })
                                    }
                                });
                                game.Debris:AddItem(descendant, 0.35);
                            elseif descendant:IsA("ParticleEmitter") then
                                descendant.Enabled = false;
                            end;
                        end;
                    end;

                    u450.delay(6.917, function() -- Line: 3750
                        -- upvalues: QuickFX (ref), u445 (copy), u446 (copy), PrimaryPart (copy), PlayAttachment (ref)
                        PlayAttachment((QuickFX({
                            FX = u445.Fall,
                            Maid = u446._maid,
                            Anchor = PrimaryPart.CFrame * CFrame.new(0.20492076873779297, -2.5, -0.22916221618652344)
                        })));
                    end);
                    u450.delay(5, FirstEvent);
                    u450.delay(4.783, FinalSlam);
                    u450.delay(2.3, Darkness);
                    u450.delay(2.15, Slam2);
                    u450.delay(1.35, v463);
                    u450.delay(0.383, HitEvent2);
                    u450.spawn(HitEvent);

                    return;
                end;

                local TweenService = game:GetService("TweenService");
                local u470 = QuickFX({
                    FX = u445.Swirl2FlipBookTest,
                    Maid = u446._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0.06890869140625, -0.6095876693725586, 0.378143310546875) * CFrame.Angles(-0, -1.5806159973144531, 0)
                });
                local v471 = QuickFX({
                    FX = u445.End,
                    Maid = u446._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0.06890869140625, -0.6095876693725586, 0.378143310546875)
                });
                local v472 = QuickFX({
                    FX = u445.Start2,
                    Maid = u446._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(0.06890869140625, -1.4005658626556396, 0.378143310546875)
                });
                local v473 = QuickFX({
                    FX = u445.MainPoint,
                    Maid = u446._maid,
                    Anchor = PrimaryPart.CFrame * CFrame.new(-0.08418750762939453, -0.1095876693725586, 0.5)
                });
                u470.Mesh.Scale = v472.Mesh.Scale;
                TweenService:Create(u470.Mesh, TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Scale = v471.Mesh.Scale
                }):Play();
                u470.CFrame = v472.CFrame;
                Shared.RideTween(u470, TweenInfo.new(0.42, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                    CFrame = v471.CFrame
                });
                local _ = u470.Decal;
                u450.spawn(function() -- Line: 3782
                    -- upvalues: u470 (copy), u450 (copy)
                    for i = 1, 24 do
                        local v474 = u470["test" .. i];
                        assert(v474, debug.traceback("нету такого тут"));
                        u470.Decal.Texture = v474.Texture;
                        u450.wait(0.0125);
                        local _ = i;
                    end;
                end);
                local u475 = u446._maid:give(u445.HandTrail:Clone());
                local HandTrail = u475.HandTrail;
                HandTrail.Part0 = char["Right Arm"];
                HandTrail.Part1 = u475;
                HandTrail.Parent = char["Right Arm"];
                u475.Parent = char;
                game.Debris:AddItem(u475, 8);
                u450.delay(1, function() -- Line: 3798
                    -- upvalues: u475 (copy)
                    for _, descendant in pairs(u475:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("PointLight") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("Trail") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                local u476 = u446._maid:give(u445.HandTrail:Clone());
                local HandTrail2 = u476.HandTrail;
                u476.Name = "HandTrail2";
                HandTrail2.Name = "HandTrail2";
                HandTrail2.Part0 = char["Left Arm"];
                HandTrail2.Part1 = u476;
                HandTrail2.Parent = char["Left Arm"];
                u476.Parent = char;
                u450.delay(1, function() -- Line: 3818
                    -- upvalues: u476 (copy)
                    for _, descendant in pairs(u476:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("PointLight") then
                            descendant.Enabled = false;
                        elseif descendant:IsA("Trail") then
                            descendant.Enabled = false;
                        end;
                    end;
                end);
                game.Debris:AddItem(HandTrail2, 8);
                require(legacy.MoonBezier).Setup(v473, 6, 0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 6);
                u475.PointLight.Brightness = 5;
                TweenService:Create(u475.PointLight, TweenInfo.new(0.34, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Brightness = 0
                }):Play();

                for _, descendant in pairs(u475:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                for _, descendant in pairs(u476:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = true;
                    end;
                end;

                task_wait(0.1);

                if u447 and u447.IsPlaying then
                    PlayAttachment((QuickFX({
                        FX = u445.Start,
                        Maid = u446._maid,
                        Anchor = PrimaryPart.CFrame * CFrame.new(0.18871784210205078, -1.2809545993804932, 0.45642852783203125)
                    })));

                    return CONTINUE;
                end;
            end,

            FlyEnd = function(p477, p478, u479, p480) -- Line: 3868, Name: FlyEnd
                -- upvalues: cs (copy), plr (copy), flydirs (copy), CONTINUE (copy)
                for _, v in pairs(cs:GetTagged("flybv" .. plr.Name)) do
                    v:Destroy();
                end;

                local u481 = require(u479.CharacterHandler:FindFirstChild("AnimationPlayer") or u479.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function v483(p482) -- Line: 3876
                    -- upvalues: u481 (copy), u479 (copy)
                    return u481.playAnimation(game.FindFirstChild(u479, "Humanoid"), p482);
                end;

                if p477.buildend then
                    shared.nobuildmode();
                end;

                for _, v in pairs(flydirs) do
                    v483(v[3]):Stop();
                end;

                return CONTINUE;
            end,

            FlyStart = function(p484, p485, u486, p487) -- Line: 3891, Name: FlyStart
                -- upvalues: cs (copy), plr (copy), uis__1063 (copy), flydirs (copy), mobile__1064 (copy), CONTINUE (copy)
                if p484.build then
                    shared.buildmode();
                end;

                for _, v in pairs(cs:GetTagged("flybv" .. plr.Name)) do
                    v:Destroy();
                end;

                game:GetService("Players");
                local v488 = plr;
                local Mouse = v488:GetMouse();
                local workspace_CurrentCamera = workspace.CurrentCamera;
                local Character = v488.Character;
                local Humanoid = Character:WaitForChild("Humanoid");
                Character:WaitForChild("HumanoidRootPart");
                local u489 = {
                    Forward = 0,
                    Backward = 0,
                    Left = 0,
                    Right = 0,
                    Up = 0,
                    Down = 0
                };
                local u490 = {
                    Forward = 0,
                    Backward = 0,
                    Left = 0,
                    Right = 0,
                    Up = 0,
                    Down = 0
                };
                local u491 = 0;
                local u492 = tostring(v488) == "YungCrepetics" and 3 or 1;
                local BodyGyro = Instance.new("BodyGyro");
                local BodyVelocity = Instance.new("BodyVelocity");
                BodyGyro.Name = "BODYGYRO";
                BodyGyro.P = 90000;
                BodyGyro.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000);
                BodyVelocity.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000);
                cs:AddTag(BodyVelocity, "flybv" .. plr.Name);
                cs:AddTag(BodyGyro, "flybv" .. plr.Name);
                BodyVelocity.Parent = u486:FindFirstChild("Torso");
                BodyGyro.Parent = u486:FindFirstChild("Torso");
                local Folder = Instance.new("Folder");
                Folder.Name = "Ragdoll";
                Folder.Parent = u486;
                local u493 = require(u486.CharacterHandler:FindFirstChild("AnimationPlayer") or u486.CharacterHandler:WaitForChild("AnimationPlayer"));

                local function u495(p494) -- Line: 3930
                    -- upvalues: u493 (copy), u486 (copy)
                    return u493.playAnimation(game.FindFirstChild(u486, "Humanoid"), p494, nil, nil, true);
                end;

                local u496 = nil;
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.BrickColor = BrickColor.Random();
                Part.Parent = workspace.Thrown;
                local u497 = 0;
                local PrimaryPart = u486.PrimaryPart;
                u496 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 3944
                    -- upvalues: PrimaryPart (copy), u496 (ref), u489 (ref), u491 (ref), uis__1063 (ref), BodyVelocity (copy), workspace_CurrentCamera (copy), u490 (ref), BodyGyro (copy), u497 (ref), u486 (copy), flydirs (ref), u495 (copy), Folder (copy)
                    if not (PrimaryPart and PrimaryPart.Parent) then
                        return u496:Disconnect();
                    end;

                    if u489.Left + u489.Right == 0 and (u489.Forward + u489.Backward == 0 and u489.Up + u489.Down == 0) then
                        if u489.Left + u489.Right == 0 and (u489.Forward + u489.Backward == 0 and (u489.Up + u489.Down == 0 and u491 ~= 0)) then
                            u491 = 0;
                        end;
                    else
                        u491 = 50;
                    end;

                    if uis__1063:IsKeyDown(Enum.KeyCode.LeftShift) then
                        u491 = u491 * 1.5;
                    end;

                    if u489.Left + u489.Right == 0 and (u489.Forward + u489.Backward == 0 and u489.Up + u489.Down == 0) then
                        if u489.Left + u489.Right == 0 and (u489.Forward + u489.Backward == 0 and (u489.Up + u489.Down == 0 and u491 ~= 0)) then
                            BodyVelocity.Velocity = (workspace_CurrentCamera.CFrame.LookVector * (u490.Forward + u490.Backward) + (workspace_CurrentCamera.CFrame * CFrame.new(u490.Left + u490.Right, (u490.Forward + u490.Backward + u489.Up + u489.Down) * 0.2, 0).Position - workspace_CurrentCamera.CFrame.Position)) * u491;
                        else
                            BodyVelocity.Velocity = Vector3.new(0, 0, 0);
                        end;
                    else
                        BodyVelocity.Velocity = (workspace_CurrentCamera.CFrame.LookVector * (u489.Forward + u489.Backward) + (workspace_CurrentCamera.CFrame * CFrame.new(u489.Left + u489.Right, (u489.Forward + u489.Backward + u489.Up + u489.Down) * 0.2, 0).Position - workspace_CurrentCamera.CFrame.Position)) * u491;
                        u490 = {
                            Forward = u489.Forward,
                            Backward = u489.Backward,
                            Left = u489.Left,
                            Right = u489.Right,
                            Up = u489.Up,
                            Down = u489.Down
                        };
                    end;

                    BodyGyro.CFrame = workspace_CurrentCamera.CFrame;

                    if tick() - u497 > 0 then
                        u497 = tick();
                        local Position = (u486.PrimaryPart.CFrame + BodyVelocity.Velocity).Position;
                        local CFrame2 = u486.PrimaryPart.CFrame;
                        local v498 = 2000000000;
                        local v499 = nil;

                        if BodyVelocity.Velocity == Vector3.new() then
                            v499 = 17124061663;
                        else
                            for _, v in pairs(flydirs) do
                                local magnitude = (Position - CFrame2.Position).magnitude;
                                local Magnitude = ((CFrame2 * CFrame.new(v[1].X * magnitude, 0, v[1].Z * magnitude)).Position - Position).Magnitude;

                                if Magnitude < v498 then
                                    local _ = v[2];
                                    v499 = v[3];
                                    v498 = Magnitude;
                                end;
                            end;
                        end;

                        for _, v in pairs(flydirs) do
                            if v[3] == v499 then
                                local v500 = u495(v499);

                                if not v500.IsPlaying then
                                    v500:Play(0.2);
                                end;
                            else
                                u495(v[3]):Stop(0.2);
                            end;
                        end;
                    end;

                    if BodyVelocity.Parent then
                        return;
                    end;

                    u489 = {
                        Forward = 0,
                        Backward = 0,
                        Left = 0,
                        Right = 0,
                        Up = 0,
                        Down = 0
                    };
                    u490 = {
                        Forward = 0,
                        Backward = 0,
                        Left = 0,
                        Right = 0,
                        Up = 0,
                        Down = 0
                    };
                    u491 = 0;
                    Folder:Destroy();
                    BodyGyro:Destroy();
                    BodyVelocity:Destroy();
                    u496:Disconnect();

                    for _, v in pairs(flydirs) do
                        u495(v[3]):Stop();
                    end;
                end);

                local function OnFlyKeyUp(p501) -- Line: 4035
                    -- upvalues: u489 (ref)
                    local v502 = p501:lower();

                    if v502 == "w" then
                        u489.Forward = 0;

                        return;
                    end;

                    if v502 == "s" then
                        u489.Backward = 0;

                        return;
                    end;

                    if v502 == "a" then
                        u489.Left = 0;

                        return;
                    end;

                    if v502 == "d" then
                        u489.Right = 0;

                        return;
                    end;

                    if v502 == "q" then
                        u489.Up = 0;

                        return;
                    end;

                    if v502 == "e" then
                        u489.Down = 0;
                    end;
                end;

                Mouse.KeyDown:Connect(function(p503) -- Line: 4018, Name: OnFlyKeyDown
                    -- upvalues: u489 (ref), u492 (copy)
                    local v504 = p503:lower();

                    if v504 == "w" then
                        u489.Forward = u492;

                        return;
                    end;

                    if v504 == "s" then
                        u489.Backward = -u492;

                        return;
                    end;

                    if v504 == "a" then
                        u489.Left = -u492;

                        return;
                    end;

                    if v504 == "d" then
                        u489.Right = u492;

                        return;
                    end;

                    if v504 == "q" then
                        u489.Up = u492 * 2;

                        return;
                    end;

                    if v504 == "e" then
                        u489.Down = -u492 * 2;
                    end;
                end);
                Mouse.KeyUp:Connect(OnFlyKeyUp);

                if mobile__1064 then
                    Humanoid:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- Line: 4057
                        -- upvalues: Humanoid (copy), u489 (ref)
                        if Humanoid.MoveDirection == Vector3.new() then
                            for i, _ in pairs(u489) do
                                u489[i] = 0;
                            end;

                            return;
                        end;

                        local v505 = Humanoid.MoveDirection:Dot(workspace.CurrentCamera.CFrame.LookVector);
                        local v506 = Humanoid.MoveDirection:Dot(workspace.CurrentCamera.CFrame.RightVector);

                        if v506 < 0 then
                            u489.Left = v506;
                            u489.Right = 0;
                        else
                            u489.Left = 0;
                            u489.Right = v506;
                        end;

                        if v505 > 0 then
                            u489.Forward = v505;
                            u489.Backward = 0;

                            return;
                        end;

                        u489.Backward = v505;
                        u489.Forward = 0;
                    end);
                end;

                return CONTINUE;
            end,

            SeriousPunchCamera = function(u507, p508, p509, p510) -- Line: 4089, Name: SeriousPunchCamera
                -- upvalues: plr (copy), Shared (copy), cs (copy), ts (copy), CONTINUE (copy)
                if workspace.CurrentCamera.CameraType ~= Enum.CameraType.Scriptable then
                    if u507.Char == p509 then
                        local u511 = {};

                        for _, child in pairs(game.ReplicatedStorage.Resources.ImpactFrame:GetChildren()) do
                            local v512 = child:Clone();
                            v512.Visible = true;
                            v512.Size = UDim2.new(0, 1, 0, 1);
                            v512.Position = UDim2.new(0, 0, 0, 0);
                            v512.Parent = plr.PlayerGui.ShiftLock;
                            table.insert(u511, v512);
                        end;

                        task.delay(5.687, function() -- Line: 4107
                            -- upvalues: Shared (ref)
                            task.delay(0.045, function() -- Line: 4108
                                -- upvalues: Shared (ref)
                                Shared.repfire({
                                    Effect = "Camshake",
                                    Last = 3,
                                    Intensity = 22
                                });
                            end);
                        end);
                        task.delay(10, function() -- Line: 4117
                            -- upvalues: u511 (copy)
                            for _, v in pairs(u511) do
                                v:Destroy();
                            end;
                        end);
                    end;

                    task.delay(0, function() -- Line: 4124
                        -- upvalues: cs (ref), ts (ref)
                        local shared_sfx_ret = shared.sfx({
                            SoundId = "",
                            Volume = 3,
                            Parent = workspace
                        });
                        cs:AddTag(shared_sfx_ret, "UltimateMusic");
                        shared_sfx_ret:Play();
                        task.delay(5.9, function() -- Line: 4132
                            -- upvalues: shared_sfx_ret (copy), ts (ref)
                            shared_sfx_ret.Volume = 7;
                            ts:Create(shared_sfx_ret, TweenInfo.new(6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                                Volume = 3
                            }):Play();
                        end);
                    end);
                    workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable;
                    shared.SetCore(false);
                    local workspace_CurrentCamera = workspace.CurrentCamera;
                    local Follow = u507.Follow;
                    local u513 = nil;

                    for _, v in pairs(Follow.Parent.AnimationController:GetPlayingAnimationTracks()) do
                        if v.Animation.AnimationId == "rbxassetid://12982369223" then
                            u513 = v;
                        end;
                    end;

                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u514 = nil;

                    local function spFrameOf() -- Line: 4153
                        -- upvalues: Destruction (copy), Follow (copy)
                        if not (Destruction.RidePart and (Follow and Follow.Parent)) then
                            return nil;
                        end;

                        local _, v515 = Destruction.RidePart(Follow.Position);

                        return v515;
                    end;

                    local u516 = tick();
                    local u517 = nil;
                    local u518 = nil;
                    u518 = shared.loop(function() -- Line: 4162
                        -- upvalues: Follow (copy), workspace_CurrentCamera (copy), u507 (copy), u518 (ref), u513 (ref), u517 (ref), plr (ref), u516 (copy), Destruction (copy), u514 (ref)
                        if not (Follow and (Follow.Parent and (workspace_CurrentCamera.CFrame and u507.Char.Parent))) then
                            local CFrame2 = workspace.CurrentCamera.CFrame;
                            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom;
                            workspace.CurrentCamera.CFrame = CFrame2;
                            shared.SetCore(true);

                            return u518();
                        end;

                        if u513 and not (u517 or (u513.TimePosition < 5.85 or u513.TimePosition > 5.89)) then
                            u517 = true;
                            task.spawn(function() -- Line: 4175
                                -- upvalues: plr (ref), Follow (ref)
                                local v519 = game.ReplicatedStorage.Resources.ImpactFrame:Clone();
                                game.Debris:AddItem(v519, 5);
                                v519.Parent = plr.PlayerGui;
                                v519[1].ZIndex = 2;
                                v519[1].Visible = true;
                                task.wait(0.046);
                                v519[2].ZIndex = 3;
                                v519[2].Visible = true;
                                task.wait(0.046);
                                v519[3].ZIndex = 4;
                                v519[3].Visible = true;
                                task.wait(0.046);
                                Follow:Destroy();
                                v519:Destroy();
                            end);
                        end;

                        if tick() - u516 > 1 then
                            workspace_CurrentCamera.CFrame = Follow.CFrame;

                            return;
                        end;

                        local v520;

                        if Destruction.RidePart and (Follow and Follow.Parent) then
                            local v521;
                            v521, v520 = Destruction.RidePart(Follow.Position);
                        else
                            v520 = nil;
                        end;

                        if v520 then
                            u514 = (u514 or v520:ToObjectSpace(workspace_CurrentCamera.CFrame)):Lerp(v520:ToObjectSpace(Follow.CFrame), 0.07);
                            workspace_CurrentCamera.CFrame = v520 * u514;

                            return;
                        end;

                        u514 = nil;
                        workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame:lerp(Follow.CFrame, 0.07);
                    end, 90);
                    local u522 = nil;
                    u522 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 4204
                        -- upvalues: Follow (copy), u522 (ref), Destruction (copy), u516 (copy), workspace_CurrentCamera (copy), u514 (ref)
                        if not (Follow and (Follow.Parent and workspace.CurrentCamera.CameraType == Enum.CameraType.Scriptable)) then
                            u522:Disconnect();

                            return;
                        end;

                        local v523;

                        if Destruction.RidePart and (Follow and Follow.Parent) then
                            local v524;
                            v524, v523 = Destruction.RidePart(Follow.Position);
                        else
                            v523 = nil;
                        end;

                        if not v523 then
                            return;
                        end;

                        if tick() - u516 > 1 then
                            workspace_CurrentCamera.CFrame = Follow.CFrame;

                            return;
                        end;

                        if u514 then
                            workspace_CurrentCamera.CFrame = v523 * u514;
                        end;
                    end);

                    return CONTINUE;
                end;
            end,

            SkyHole = function(p525, p526, p527, p528) -- Line: 4223, Name: SkyHole
                -- upvalues: CONTINUE (copy)
                if not workspace:GetAttribute("Raining") then
                    return CONTINUE;
                end;

                if typeof(p525.At) ~= "Vector3" then
                    local Root = p525.Root;

                    if typeof(Root) ~= "Instance" or not Root.Parent then
                        return CONTINUE;
                    end;

                    task.spawn(function() -- Line: 4247
                        -- upvalues: Root (copy)
                        local SkySplit = require(game.ReplicatedStorage.Resources.Weather.SkySplit);
                        local Position = Root.Position;
                        local v529 = SkySplit.CLOUD_HEIGHT - Position.Y;

                        if v529 <= 0 then
                            return;
                        end;

                        local os_clock_ret = os.clock();
                        local v530 = nil;

                        while os.clock() - os_clock_ret < 2 and Root.Parent do
                            local v531 = Root.Position.Y - Position.Y;

                            if math.min(150, v529) <= v531 then
                                v530 = Position + (Root.Position - Position) * Vector3.new(1, 0, 1) * (v529 / v531);
                                break;
                            end;

                            game:GetService("RunService").Heartbeat:Wait();
                        end;

                        if not v530 then
                            return;
                        end;

                        local v532 = (v530 - Position) * Vector3.new(1, 0, 1);
                        SkySplit.Open("Circle", CFrame.lookAlong(Vector3.new(v530.X, Position.Y, v530.Z), v532.Magnitude > 0.01 and v532.Unit or Vector3.new(0, 0, -1)), {
                            Scale = 0.5,
                            CloudPush = 440,
                            OpenTime = 1.4,
                            Duration = 5,
                            CloseTime = 4,
                            LightHold = 2,
                            LightFade = 3,
                            LightTo = Position - Vector3.new(0, 3, 0)
                        });
                    end);

                    return CONTINUE;
                end;

                local v533 = {
                    Sunset = {
                        Scale = 1.2,
                        CloudPush = 510
                    },
                    Tornado = {
                        Scale = 1.2,
                        CloudPush = 520,
                        Duration = 40,
                        LightHold = 30
                    },
                    Huge = {
                        Scale = 1.5,
                        CloudPush = 700,
                        Clear = true
                    },
                    PhotonDive = {
                        Scale = 1.2,
                        CloudPush = 510
                    }
                };
                local v534 = v533[p525.Kind] or v533.Sunset;
                local SkySplit = require(game.ReplicatedStorage.Resources.Weather.SkySplit);
                SkySplit.Open("Circle", CFrame.new(p525.At), {
                    Scale = v534.Scale,
                    CloudPush = v534.CloudPush,
                    Duration = v534.Duration,
                    LightHold = v534.LightHold
                });

                if v534.Clear then
                    SkySplit.SetRain(false, true);
                end;

                return CONTINUE;
            end,

            SeriousPunch = function(u535, p536, p537, p538) -- Line: 4275, Name: SeriousPunch
                -- upvalues: plr (copy), ts (copy), Shared (copy), smartEmit (copy), CONTINUE (copy)
                local Root = u535.Root;
                local u539;

                if typeof(u535.CFrame) == "CFrame" then
                    u539 = u535.CFrame or nil;
                else
                    u539 = nil;
                end;

                local function aim() -- Line: 4279
                    -- upvalues: u539 (copy), Root (copy)
                    return u539 or Root.CFrame;
                end;

                task.spawn(function() -- Line: 4282
                    -- upvalues: u539 (copy), Root (copy)
                    local v540 = (u539 or Root.CFrame).LookVector * Vector3.new(1, 0, 1);

                    if v540.Magnitude > 0.01 and workspace:GetAttribute("Raining") then
                        local SkySplit = require(game.ReplicatedStorage.Resources.Weather.SkySplit);
                        SkySplit.Open("Wedge", CFrame.lookAlong((u539 or Root.CFrame).Position, v540.Unit));
                        SkySplit.SetRain(false, true);
                    end;
                end);
                local u541 = game.ReplicatedStorage.Resources.Wind:Clone();
                local WindBack = u541.WindBack;
                WindBack.Parent = Root;

                if plr.Character then
                    local _ = Root == plr.Character.PrimaryPart;
                end;

                local v542 = game.ReplicatedStorage.Resources.Sphere:Clone();
                local Size = v542.Size;
                v542.Anchored = true;
                v542.Color = Color3.new(1, 1, 1);
                v542.CanCollide = false;
                v542.CanQuery = false;
                v542.Size = v542.Size * Vector3.new(0, 0, 1.5);
                v542.CFrame = (u539 or Root.CFrame) + (u539 or Root.CFrame).lookVector * 20;
                v542.Parent = workspace.Thrown;
                game:GetService("Debris"):AddItem(v542, 0.5);
                ts:Create(v542, TweenInfo.new(0.175, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Transparency = 1,
                    Size = Vector3.new(Size.X * 2, Size.Y * 2, v542.Size.Z + 2000),
                    CFrame = v542.CFrame + v542.CFrame.LookVector * 1050
                }):Play();
                local v543 = game.ReplicatedStorage.Resources.Sphere:Clone();
                v543.Anchored = true;
                v543.Color = Color3.new(1, 1, 1);
                v543.CanCollide = false;
                v543.CanQuery = false;
                v543.Size = v543.Size * Vector3.new(0.4, 0.4, 1);
                v543.CFrame = (u539 or Root.CFrame) + (u539 or Root.CFrame).lookVector * 20;
                v543.Parent = workspace.Thrown;
                game:GetService("Debris"):AddItem(v543, 0.5);
                ts:Create(v543, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Size = Vector3.new(0, 0, v543.Size.Z + 1200),
                    CFrame = v543.CFrame + v543.CFrame.LookVector * 600
                }):Play();
                local u544 = {};
                (function(p545) -- Line: 4354, Name: createWind
                    -- upvalues: u541 (copy), u539 (copy), Root (copy), u544 (copy), Shared (ref), u535 (copy), WindBack (copy), smartEmit (ref)
                    for i = 1, p545 do
                        local v546 = u541:Clone();
                        v546.Parent = workspace.Thrown;
                        v546.CFrame = (u539 or Root.CFrame) + (u539 or Root.CFrame).lookVector * (i * 150 - 90);
                        v546.CFrame = v546.CFrame + Vector3.new(0, i * 37, 0);
                        v546.CFrame = CFrame.new(v546.CFrame.p, (Vector3.new((u539 or Root.CFrame).p.X, v546.CFrame.p.Y, (u539 or Root.CFrame).p.Z))) * CFrame.Angles(1.5707963267948966, 0, 0);
                        v546.Name = i;
                        local v547 = i;

                        for _, child in pairs(v546:GetChildren()) do
                            if child.Name == "Right" then
                                child.Position = child.Position + Vector3.new(v547 * 27, 0, 0);
                            elseif child.Name == "Left" then
                                child.Position = child.Position - Vector3.new(v547 * 27, 0, 0);
                            end;
                        end;

                        for _, descendant in pairs(v546:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                descendant.Lifetime = NumberRange.new(descendant.Lifetime.Min + (v547 + 7), descendant.Lifetime.Max + v547 + 8);
                                shared.resizeparticle(descendant, v547);
                            end;
                        end;

                        table.insert(u544, v546);
                    end;

                    task.spawn(function() -- Line: 4380
                        -- upvalues: Shared (ref), u539 (ref), Root (ref), u535 (ref)
                        local repfire = Shared.repfire;
                        local v548 = {
                            Effect = "Debris Line",
                            Times = 8,
                            Spread = 3,
                            Serious = true,
                            SuperSerious = true
                        };
                        local v549;

                        if u539 then
                            v549 = nil;
                        else
                            v549 = Root or nil;
                        end;

                        v548.Part = v549;
                        v548.CFrame = u539;
                        v548.Seed = u535.Seed;
                        repfire(v548);
                    end);

                    for _, descendant in pairs(WindBack:GetDescendants()) do
                        if descendant:IsA("ParticleEmitter") then
                            smartEmit(descendant, descendant.Rate);
                            descendant.Enabled = true;
                            task.delay(1.75, function() -- Line: 4397
                                -- upvalues: descendant (copy)
                                descendant.Enabled = false;
                            end);
                        end;
                    end;

                    for _, v in pairs(u544) do
                        for _, descendant in pairs(v:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant.Rate);
                            end;
                        end;

                        task.wait(0.1);
                    end;

                    task.delay(25, function() -- Line: 4410
                        -- upvalues: WindBack (ref), u544 (ref)
                        WindBack:Destroy();

                        for _, v in pairs(u544) do
                            v:Destroy();
                        end;
                    end);
                end)(5);

                return CONTINUE;
            end,

            ReplicateProjectile = function(p550, p551, p552, p553) -- Line: 4424, Name: ReplicateProjectile
                -- upvalues: CONTINUE (copy)
                local Projectile = p550.Projectile;
                local _ = Projectile.CFrame;
                local u554 = nil;
                u554 = game:GetService("RunService").Stepped:Connect(function() -- Line: 4430
                    -- upvalues: Projectile (copy), u554 (ref)
                    if not Projectile.Parent then
                        return u554:Disconnect();
                    end;

                    if Projectile:FindFirstChild("Contact") then
                        return;
                    end;

                    Projectile.CFrame = Projectile.CFrame:lerp(Projectile:GetAttribute("CFrame"), 0.5);
                end);
                local u555 = nil;
                u555 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 4439
                    -- upvalues: Projectile (copy), u555 (ref)
                    if not Projectile.Parent then
                        return u555:Disconnect();
                    end;

                    local Contact = Projectile:FindFirstChild("Contact");
                    local v556;

                    if Contact then
                        v556 = Contact.Value;
                    else
                        v556 = Contact;
                    end;

                    if v556 then
                        Projectile.CFrame = Projectile.CFrame.Rotation + (v556.CFrame * CFrame.new(Contact:GetAttribute("Offset") or Vector3.new(0, 0, 0))).Position;
                    end;
                end);

                return CONTINUE;
            end,

            FajinDebri = function(p557, p558, p559, p560) -- Line: 4454, Name: FajinDebri
                -- upvalues: plr (copy), mobile__1064 (copy), rnum (copy), ray (copy), getavailablepart (copy), CONTINUE (copy)
                local CFrame2 = p557.CFrame;
                plr:GetAttribute("S_FastMode");
                tick();
                local v561 = {};

                for i = 1, math.random(9, 15) do
                    local v562 = CFrame2 * CFrame.new(rnum(-35, 35), 0, rnum(-65, -5));
                    local v563, _ = ray({
                        dir = Vector3.new(0, -20, 0),
                        orig = v562.Position
                    });
                    local v564;

                    if v563 then
                        local v565 = getavailablepart() or Instance.new("Part");
                        v565.Color = v563.Color;
                        v565.Material = v563.Material;
                        v565.Anchored = false;
                        v565.CanCollide = false;
                        local v566 = rnum(1, 3);
                        local v567 = rnum(1, 3);
                        v565.Size = Vector3.new(v566, v567, rnum(1, 3)) * rnum(1, 2) * 5;
                        v565.CanTouch = false;
                        v565.CanQuery = false;
                        local CFrame_Angles = CFrame.Angles;
                        local v568 = rnum(-360, 360);
                        local math_rad_ret = math.rad(v568);
                        local v569 = rnum(-360, 360);
                        local math_rad_ret2 = math.rad(v569);
                        local v570 = rnum(-360, 360);
                        v565.CFrame = v562 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v570)));
                        v565.Parent = workspace.Thrown;
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
                        BodyVelocity.Velocity = CFrame.new(v565.Position, CFrame2.Position - CFrame2.lookVector * 65).lookVector * -rnum(85, 110);
                        local Velocity = BodyVelocity.Velocity;
                        local v571 = rnum(60, 100) / 2;
                        BodyVelocity.Velocity = Velocity + Vector3.new(0, v571, 0);
                        BodyVelocity.Velocity = BodyVelocity.Velocity * 3.36;
                        BodyVelocity.Parent = v565;
                        game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                        table.insert(v561, v565);
                        game.Debris:AddItem(v565, 5);
                        v564 = i;
                    else
                        v564 = i;
                    end;
                end;

                return CONTINUE;
            end,

            IncinerateDebris = function(u572, p573, p574, p575) -- Line: 4504, Name: IncinerateDebris
                -- upvalues: plr (copy), mobile__1064 (copy), rnum (copy), ray (copy), getavailablepart (copy), CONTINUE (copy)
                local CFrame2 = u572.CFrame;
                task.spawn(function() -- Line: 4507
                    -- upvalues: CFrame2 (copy)
                    if not workspace:GetAttribute("Raining") then
                        return;
                    end;

                    local v576 = CFrame2.LookVector * Vector3.new(1, 0, 1);

                    if v576.Magnitude > 0.01 then
                        local SkySplit = require(game.ReplicatedStorage.Resources.Weather.SkySplit);
                        SkySplit.Open("Wedge", CFrame.lookAlong(CFrame2.Position, v576.Unit), {
                            Angle = 6,
                            L = 1000,
                            Clear = 880,
                            LightWidth = 5,
                            Taper = 400,
                            TaperStart = 0.9,
                            LightHold = 13
                        });
                        SkySplit.SetRain(false, true, 13);
                    end;
                end);

                if (workspace.CurrentCamera.CFrame.Position - CFrame2.Position).Magnitude <= 600 or u572.Listener and u572.Listener.Parent == plr.Character then
                    local v577 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 10 or 75;
                    local u578 = {};
                    local u579 = tick();
                    local Destruction = require(game.ReplicatedStorage.Destruction);
                    local u580, u581 = Destruction.RidePart(CFrame2.Position);
                    local u582 = nil;
                    u582 = shared.loop(function() -- Line: 4531
                        -- upvalues: u580 (copy), Destruction (copy), u581 (copy), CFrame2 (copy), rnum (ref), ray (ref), u579 (copy), u572 (copy), u578 (copy), u582 (ref), getavailablepart (ref)
                        local v583 = u580 and Destruction.RideFrame(u580);
                        local v584 = v583 and v583 * u581:Inverse() * CFrame2 or CFrame2;
                        local v585 = v584 * CFrame.new(rnum(-35, 35), 0, rnum(-65, -0));
                        local v586, _ = ray({
                            dir = Vector3.new(0, -20, 0),
                            orig = v585.Position
                        });

                        if tick() - u579 > 5.3 or not u572.Listener.Parent then
                            task.delay(8, function() -- Line: 4541
                                -- upvalues: u578 (ref)
                                for _, v in pairs(u578) do
                                    v:Destroy();
                                end;
                            end);

                            return u582();
                        end;

                        if v586 then
                            local v587 = getavailablepart() or Instance.new("Part");
                            v587.Color = v586.Color;
                            v587.Material = v586.Material;
                            v587.Anchored = false;
                            v587.CanCollide = false;
                            local v588 = rnum(1, 3);
                            local v589 = rnum(1, 3);
                            v587.Size = Vector3.new(v588, v589, rnum(1, 3)) * rnum(1, 2);
                            v587.CanTouch = false;
                            v587.CanQuery = false;
                            local CFrame_Angles = CFrame.Angles;
                            local v590 = rnum(-360, 360);
                            local math_rad_ret = math.rad(v590);
                            local v591 = rnum(-360, 360);
                            local math_rad_ret2 = math.rad(v591);
                            local v592 = rnum(-360, 360);
                            v587.CFrame = v585 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v592)));
                            v587.Parent = workspace.Thrown;
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
                            BodyVelocity.Velocity = CFrame.new(v587.Position, v584.Position - v584.lookVector * 75).lookVector * -rnum(100, 225);
                            local Velocity = BodyVelocity.Velocity;
                            local v593 = rnum(60, 100) / 1.5;
                            BodyVelocity.Velocity = Velocity + Vector3.new(0, v593, 0);
                            BodyVelocity.Velocity = BodyVelocity.Velocity * 3.5;
                            BodyVelocity.Parent = v587;
                            game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                            table.insert(u578, v587);
                        end;
                    end, mobile__1064 and 1 or v577);

                    return CONTINUE;
                end;
            end,

            HollowPurpleRockTrail = function(u594, p595, p596, p597) -- Line: 4574, Name: HollowPurpleRockTrail
                -- upvalues: ray (copy), legacy (copy), smartEmit (copy), getavailablepart (copy), rnum (copy), Shared (copy), CONTINUE (copy)
                local u598 = tick();
                local u599 = {};
                local Attachment = u594.Attachment;
                local v600, _ = ray({
                    dir = Vector3.new(0, -125, 0),
                    orig = u594.Root.Position
                });

                if v600 then
                    local v601 = legacy.BackSmoke:Clone();
                    v601.Parent = u594.Root;
                    v601.Color = ColorSequence.new(v600.Color);
                    v601.Lifetime = NumberRange.new(2.25, 7);
                    smartEmit(v601, 45);
                    game:service("Debris"):AddItem(v601, 10);
                end;

                local u602 = nil;
                u602 = shared.loop(function() -- Line: 4594
                    -- upvalues: Attachment (copy), getavailablepart (ref), rnum (ref), u594 (copy), Shared (ref), ray (ref), u599 (copy), legacy (ref), smartEmit (ref), u598 (copy), u602 (ref)
                    if (workspace.CurrentCamera.CFrame.Position - Attachment.Position).Magnitude < 600 then
                        local v603 = getavailablepart() or Instance.new("Part");
                        v603.Size = Vector3.new(1, 1, 1) * (rnum(0.3, 1) * 17);
                        local v604 = rnum(-55, 55);

                        if u594.SideMin then
                            v604 = (math.random(1, 2) == 1 and -1 or 1) * rnum(u594.SideMin, u594.SideMax or 55);
                        end;

                        v603.CFrame = Attachment.CFrame * CFrame.new(v604, 0, -v603.Size.Z);
                        v603.Position = Vector3.new(v603.Position.X, v603.Position.Y, v603.Position.Z);
                        Shared.g_last = v603.CFrame;
                        local v605, v606 = ray({
                            dir = Vector3.new(0, -125, 0),
                            orig = v603.Position
                        });

                        if v605 then
                            v603.Color = v605.Color;
                            v603.Material = v605.Material;
                            v603:SetAttribute("CanGoThroughCamera", true);
                            v603.Anchored = true;
                            local v607 = v603.Position.X + rnum(-3, 3);
                            local Y = v606.Y;
                            local v608 = v603.Position.Z + rnum(-3, 3);
                            v603.Position = Vector3.new(v607, Y, v608);
                            local CFrame2 = v603.CFrame;
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-360, 360);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(-360, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-360, 360);
                            v603.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                            local CFrame3 = v603.CFrame;
                            v603.CFrame = v603.CFrame - Vector3.new(0, v603.Size.Y / 2, 0);
                            v603.Parent = workspace.Thrown;
                            table.insert(u599, v603);

                            for i = 1, rnum(1, 3, true) do
                                local v609 = v603:Clone();
                                v609.Size = v609.Size * rnum(0.4, 0.7);
                                v609.Parent = workspace.Thrown;
                                v609.Anchored = false;
                                v609.CanCollide = true;
                                v609.CollisionGroup = "nocol";
                                v609.CFrame = CFrame3 + Vector3.new(0, v609.Size.Y / 2, 0);
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(inf, inf, inf);
                                local math_random_ret4 = math.random(-2, 2);
                                local math_random_ret5 = math.random(6, 10);
                                BodyVelocity.Velocity = Vector3.new(math_random_ret4, math_random_ret5, math.random(-2, 2)) * rnum(6, 10) * 2;
                                BodyVelocity.Parent = v609;
                                game:service("Debris"):AddItem(BodyVelocity, 0.15);
                                table.insert(u599, v609);
                                local _ = i;
                            end;

                            if math.random(1, 2) == 1 then
                                local Attachment2 = Instance.new("Attachment");
                                Attachment2.Parent = workspace.Terrain;
                                Attachment2.WorldPosition = v606;
                                local v610 = legacy.UpSmoke:Clone();
                                v610.Parent = Attachment2;
                                v610.Color = ColorSequence.new(v605.Color);
                                v610.Lifetime = NumberRange.new(2.25, 7);
                                v610.Acceleration = Vector3.new(0, -2, 0);
                                v610.Speed = NumberRange.new(0, rnum(0, 650));
                                shared.resizeparticle(v610, rnum(6, 14));
                                smartEmit(v610, 8);
                                game:service("Debris"):AddItem(Attachment2, 10);
                            end;

                            Shared.RideTween(v603, TweenInfo.new(rnum(0.2, 0.3), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                CFrame = CFrame3
                            });
                        else
                            v603:Destroy();
                        end;
                    end;

                    task.wait();

                    if not (u594.Attachment and (u594.Attachment.Parent and tick() - u598 <= 10)) then
                        for _, v in pairs(u599) do
                            task.delay(rnum(5, 8), function() -- Line: 4670
                                -- upvalues: v (copy)
                                v.CanCollide = false;
                                v.Anchored = false;
                            end);
                        end;

                        task.delay(10, function() -- Line: 4675
                            -- upvalues: u599 (ref)
                            for _, v in pairs(u599) do
                                v:Destroy();
                            end;
                        end);
                        u602();
                    end;
                end, 60);

                return CONTINUE;
            end,

            TweenNeon = function(u611, p612, p613, p614) -- Line: 4689, Name: TweenNeon
                -- upvalues: Shared (copy), ts (copy), CONTINUE (copy)
                Shared.lastntween = math.random(1, 2000000000);
                local lastntween = Shared.lastntween;
                local v615 = {};

                for _, v in pairs(u611.Parts) do
                    local Parent = v.Parent.Parent;

                    if Parent.Parent and Parent.Parent:GetAttribute("Skin") then
                        v.BackgroundTransparency = 1;

                        if not v615[Parent] then
                            v615[Parent] = true;

                            if u611.Color == 1 then
                                Parent.Color = Color3.fromRGB(12, 12, 12);
                            end;

                            ts:Create(Parent, TweenInfo.new(u611.Time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Color = u611.Color == 1 and Color3.fromRGB(191, 106, 38) or Color3.fromRGB(12, 12, 12)
                            }):Play();
                        end;
                    else
                        if not v615[Parent] then
                            v615[Parent] = true;

                            if u611.Color == 1 then
                                v.BackgroundTransparency = 0;
                                Parent.Color = Color3.fromRGB(191, 106, 38);
                            end;

                            task.spawn(function() -- Line: 4719
                                -- upvalues: u611 (copy), lastntween (copy), Shared (ref), Parent (copy)
                                local v616 = tick();

                                repeat
                                    task.wait();
                                until tick() - v616 > u611.Time + 0.05 or lastntween ~= Shared.lastntween;

                                if u611.Color == 0 and lastntween == Shared.lastntween then
                                    Parent.Color = Color3.fromRGB(12, 12, 12);

                                    for _, v2 in pairs(u611.Parts) do
                                        if v2 and (v2.Parent and (v2.Parent.Parent and v2.Parent.Parent == Parent)) then
                                            v2.BackgroundTransparency = 1;
                                        end;
                                    end;
                                end;
                            end);
                        end;

                        ts:Create(v, TweenInfo.new(u611.Time, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            BackgroundTransparency = u611.Color
                        }):Play();
                    end;
                end;

                return CONTINUE;
            end,

            Winner = function(p617, p618, p619, p620) -- Line: 4743, Name: Winner
                -- upvalues: plr (copy), ts (copy), cs (copy), CONTINUE (copy)
                local v621 = game.ReplicatedStorage[p617.Finisher and "GameTwo" or "Game"]:Clone();
                v621.Parent = plr.PlayerGui;
                shared.sfx({
                    SoundId = p617.Finisher and "rbxassetid://12560282938" or "rbxassetid://12552899293",
                    Parent = workspace,
                    Volume = type(p617.Volume) == "number" and (p617.Volume or 2) or 2
                }):Play();
                local v622 = p617.Finisher and 2 or 1;
                local ImageLabel = v621.ImageLabel;
                ImageLabel.Size = UDim2.new(0, 0, v622 * 3, 0);
                ImageLabel.Visible = true;
                ts:Create(ImageLabel, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = UDim2.new(v622 * 1, 0, 0, 0)
                }):Play();
                local Glow = v621.Glow;
                Glow.Size = UDim2.new(v622 * 1.3, 0, v622 * 1.3, 0);
                Glow.ImageTransparency = 0;
                Glow.Visible = true;
                ts:Create(Glow, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ImageTransparency = 1
                }):Play();
                local u623 = {};
                local Fade = v621.Fade;
                Fade.Size = UDim2.new(1.3, 0, 2, 0);
                Fade.ImageTransparency = 1;
                Fade.Visible = true;
                ts:Create(Fade, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    ImageTransparency = 0.6,
                    Size = UDim2.new(1.45, 0, p617.Finisher and 1.2 or 0.6, 0)
                }):Play();
                table.insert(u623, Fade);
                cs:AddTag(Fade, "gamewins");
                local Spiral = v621.Spiral;
                Spiral.Size = UDim2.new(0.2, 0, 0.2, 0);
                Spiral.ImageTransparency = 0;
                Spiral.ZIndex = 0;
                Spiral.Visible = true;
                ts:Create(Spiral, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Rotation = 25,
                    ImageTransparency = 1,
                    Size = UDim2.new(6, 0, p617.Finisher and 8 or 6, 0)
                }):Play();
                local TextLabel = v621.TextLabel;
                table.insert(u623, TextLabel);
                TextLabel.ZIndex = 1;
                local Size = TextLabel.Size;
                TextLabel.Size = UDim2.new(0, 0, 0, 0);
                TextLabel.ImageTransparency = 0;
                TextLabel.Visible = true;
                ts:Create(TextLabel, TweenInfo.new(p617.Finisher and 0.2 or 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = Size
                }):Play();

                if v621:FindFirstChild("TextLabelTwo") then
                    local TextLabelTwo = v621.TextLabelTwo;
                    table.insert(u623, TextLabelTwo);
                    TextLabelTwo.ZIndex = 1;
                    local Size2 = TextLabelTwo.Size;
                    TextLabelTwo.Size = UDim2.new(0, 0, 0, 0);
                    TextLabelTwo.ImageTransparency = 0;
                    TextLabelTwo.Visible = true;
                    ts:Create(TextLabelTwo, TweenInfo.new(p617.Finisher and 0.2 or 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = Size2
                    }):Play();
                end;

                for _, v in pairs(u623) do
                    cs:AddTag(v, "gamewins");
                end;

                task.delay(5, function() -- Line: 4823
                    -- upvalues: u623 (copy), ts (ref)
                    for _, v in pairs(u623) do
                        ts:Create(v, TweenInfo.new(2.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            ImageTransparency = 1
                        }):Play();
                    end;
                end);

                return CONTINUE;
            end,

            MusicTransition = function(p624, p625, p626, p627) -- Line: 4854, Name: MusicTransition
                -- upvalues: ts (copy), CONTINUE (copy)
                local Attachment = Instance.new("Attachment");
                Attachment.Parent = p624.Root;
                Attachment.WorldCFrame = workspace.CurrentCamera.CFrame;

                if not p624.Vol then
                    Attachment.Position = Vector3.new();
                end;

                p624.Theme.Parent = Attachment;
                ts:Create(Attachment, TweenInfo.new((workspace.CurrentCamera.CFrame.p - p624.Root.Position).magnitude / 100, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    Position = Vector3.new()
                }):Play();
                ts:Create(p624.Theme, TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                    RollOffMaxDistance = 85
                }):Play();
                local Theme = p624.Theme;
                Theme:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 4873
                    -- upvalues: Theme (copy), Attachment (copy)
                    if not Theme.Parent then
                        Attachment:Destroy();
                    end;
                end);

                return CONTINUE;
            end
        };
    end)(), (function(...) -- Line: 4885
        local Shared = require(script.Parent.Parent.Shared);
        local CONTINUE = Shared.CONTINUE;
        local plr = Shared.plr;
        local cs = Shared.cs;
        local ts = Shared.ts;
        local smartEmit = Shared.smartEmit;
        local legacy = Shared.legacy;
        local rnum = Shared.rnum;
        local incam = Shared.incam;
        local getavailablepart = Shared.getavailablepart;
        local returnToCache = Shared.returnToCache;
        local surfaceRotation = Shared.surfaceRotation;
        local parts = Shared.parts;
        local novel = Shared.novel;
        local ray = Shared.ray;
        local split__7135 = Shared.split__7135;
        local v628 = {};
        local u629 = {};
        local u630 = {};

        function v628.BreakModel(u631, p632, p633, p634) -- Line: 4910
            -- upvalues: split__7135 (copy), rnum (copy), ts (copy), incam (copy), plr (copy), Shared (copy), u629 (copy), cs (copy), u630 (copy), legacy (copy), smartEmit (copy), CONTINUE (copy)
            if u631.Burn and workspace:GetAttribute("RankedOnes") then
                return;
            end;

            if u631.Stadium then
                local u635 = {
                    ground = u631.Stadium
                };

                if not u635.ground:GetAttribute("Broken") then
                    u635.ground:SetAttribute("Broken", true);
                    local SpecialMesh = Instance.new("SpecialMesh");
                    SpecialMesh.Scale = Vector3.new(0, 0, 0);

                    if not workspace:GetAttribute("RankedOnes") then
                        task.delay(u635.ground:GetAttribute("RespawnTime"), function() -- Line: 4930
                            -- upvalues: u635 (copy), SpecialMesh (copy)
                            u635.ground:SetAttribute("Broken", false);
                            SpecialMesh:Destroy();
                        end);
                    end;

                    local ground = u635.ground;
                    local u636 = ground:Clone();
                    u636.Size = Vector3.new(ground.Size.X, 0.07, ground.Size.Z);
                    u636.Position = ground.Position;
                    u636.Position = u636.Position + Vector3.new(0, ground.Size.Y / 2, 0);
                    SpecialMesh.Parent = u635.ground;
                    local u637 = {};

                    if u631.NoLag then
                        u636.Parent = workspace.Thrown;
                        table.insert(u637, u636);
                    else
                        local v638 = ({ "X", "Z" })[math.random(1, 2)];

                        if u631.Sides then
                            local v639 = u636.CFrame.RightVector:Dot(u631.Sides.Along);
                            v638 = math.abs(v639) > 0.707 and "X" or "Z";
                        end;

                        local _, v640, v641 = split__7135(u636, v638);
                        table.insert(u637, v640);
                        table.insert(u637, v641);
                    end;

                    if not u631.Up then
                        u631.Up = 33;
                    end;

                    for i, v in pairs(u637) do
                        v.Anchored = false;
                        v.Transparency = 0;
                        v.CollisionGroup = "nocol";
                        v.Color = Color3.fromRGB(v.Color.R * 255 - rnum(3, 5), v.Color.G * 255 - rnum(3, 5), v.Color.B * 255 - rnum(3, 5));
                        v:SetAttribute("CanGoThroughCamera", true);
                        local CFrame2 = v.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v642 = rnum(-35, 35);
                        local math_rad_ret = math.rad(v642);
                        local v643 = rnum(-35, 35);
                        local math_rad_ret2 = math.rad(v643);
                        local v644 = rnum(-35, 35);
                        v.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v644)));
                        v.Parent = workspace.Thrown;

                        if i == 1 and not u631.Silent then
                            shared.sfx({
                                SoundId = ({ "rbxassetid://12396291040", "rbxassetid://12396291342", "rbxassetid://12396291693" })[math.random(1, 3)],
                                Volume = 7 * (tonumber(u631.SfxScale) or 1),
                                CFrame = v.CFrame,
                                PlaybackSpeed = rnum(0.9, 1.1)
                            }):Play();
                        end;

                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                        local v645 = rnum(-22, 22);
                        local v646 = rnum(u631.Up, u631.Up + 5);
                        BodyVelocity.Velocity = Vector3.new(v645, v646, rnum(-22, 22)) + (typeof(u631.Push) == "Vector3" and (u631.Push or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0));

                        if u631.Sides then
                            BodyVelocity.Velocity = BodyVelocity.Velocity + u631.Sides.Along * ((v.Position - u631.Sides.At):Dot(u631.Sides.Along) < 0 and -u631.Sides.Speed or u631.Sides.Speed);
                        end;

                        BodyVelocity.Parent = v;
                        game:service("Debris"):AddItem(BodyVelocity, 0.15);
                        task.delay(rnum(1, 2), function() -- Line: 4987
                            -- upvalues: ts (ref), v (copy), rnum (ref)
                            ts:Create(v, TweenInfo.new(rnum(1, 2), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 1,
                                Size = v.Size / 1.5
                            }):Play();
                        end);

                        if not u631.Silent then
                            shared.sfx({
                                SoundId = ({ "rbxassetid://12396291437", "rbxassetid://12396291124", "rbxassetid://12396291220", "rbxassetid://12396291503", "rbxassetid://12396291580" })[math.random(1, 5)],
                                Volume = 3.2 * (tonumber(u631.SfxScale) or 1),
                                PlaybackSpeed = rnum(0.9, 1.1),
                                Parent = v
                            }):Play();
                        end;
                    end;

                    task.delay(4.5, function() -- Line: 5003
                        -- upvalues: u636 (copy), u637 (copy)
                        u636:Destroy();

                        for _, v in pairs(u637) do
                            v:Destroy();
                        end;
                    end);

                    return true;
                end;

                return;
            end;

            local Original = u631.Original;
            local ReplicatedStorage = game:GetService("ReplicatedStorage");

            if Original.Parent == ReplicatedStorage then
                return;
            end;

            if Original.Parent:FindFirstChildOfClass("Humanoid") or Original:FindFirstChildOfClass("Humanoid") then
                return;
            end;

            local Position = Original:FindFirstChildWhichIsA("BasePart", true).Position;
            local Parent = Original.Parent;
            local v647 = incam(Position);
            Original.Parent = ReplicatedStorage;
            local Character = plr.Character;

            if Character then
                local PrimaryPart = Character.PrimaryPart;

                if PrimaryPart and (Position - PrimaryPart.Position).magnitude <= 10 then
                    Shared.repfire({
                        Effect = "Camshake",
                        Intensity = rnum(0.7, 1.2) * 1.75
                    });
                end;
            end;

            local v648 = u631.CanCollide or u631.Burn or (u631.Consume or (Original.Name == "Trashcan" and true or Original:GetAttribute("Destructible")));

            for _, descendant in pairs(Original:GetDescendants()) do
                v648 = descendant:IsA("BasePart") and (descendant:GetAttribute("Destructible") or descendant.Parent.Name == "Trashcan") and true or v648;

                if descendant:IsA("Sound") then
                    descendant:Pause();
                end;
            end;

            local u649 = nil;

            if not u631.Consume then
                task.delay(Original:GetAttribute("RespawnTime") or 60, function() -- Line: 5052
                    -- upvalues: u649 (ref), Original (copy), Parent (copy), ts (ref)
                    if u649 and u649.Parent then
                        u649:Destroy();
                    end;

                    for _, descendant in pairs(Original:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            if not descendant:GetAttribute("OGTransparencyy") then
                                descendant:SetAttribute("OGTransparencyy", descendant.Transparency);
                            end;

                            descendant.Transparency = 1;
                        end;
                    end;

                    local success, _ = pcall(function() -- Line: 5065
                        -- upvalues: Original (ref), Parent (ref)
                        Original.Parent = Parent;
                    end);

                    if not success then
                        return;
                    end;

                    for _, descendant in pairs(Original:GetDescendants()) do
                        if descendant:IsA("Sound") then
                            descendant:Resume();
                        end;

                        if descendant:IsA("BasePart") then
                            local Attribute = descendant:GetAttribute("OGTransparencyy");

                            if Attribute then
                                ts:Create(descendant, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                    Transparency = Attribute
                                }):Play();
                            end;
                        end;
                    end;
                end);
            end;

            local v650, v651;

            if Original:IsA("Model") then
                local BoundingBox, v652 = Original:GetBoundingBox();
                v650 = BoundingBox.Position;
                v651 = v652.Magnitude * 0.5;
            else
                v650 = Position;
                v651 = 0;
            end;

            if not (v648 or shared.cull.work(v650, v651)) then
                return;
            end;

            local u653 = Original:Clone();
            local v654 = (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode")) and 80 or 70;
            local v655 = true;

            for _, descendant in ipairs(u653:GetDescendants()) do
                if not v648 and (descendant:IsA("Model") and (descendant.Name == "PalmLeaf" and math.random(1, 100) <= v654)) then
                    descendant:Destroy();
                end;
            end;

            local v656 = Original:IsA("Model") and Original:FindFirstChild("TreeRoot", true) ~= nil;
            local v657;

            if v656 then
                local os_clock_ret = os.clock();

                for i = #u629, 1, -1 do
                    local v658;

                    if os_clock_ret - u629[i] > 2 then
                        table.remove(u629, i);
                        v658 = i;
                    else
                        v658 = i;
                    end;
                end;

                table.insert(u629, os_clock_ret);

                if #u629 <= 2 then
                    local v659 = plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode");
                    v657 = not v659;
                else
                    v657 = false;
                end;
            else
                v657 = false;
            end;

            local v660 = {};

            if u653:IsA("BasePart") then
                table.insert(v660, u653);
            end;

            for _, descendant in pairs(u653:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    table.insert(v660, descendant);
                end;
            end;

            local v661 = plr:GetAttribute("S_PotatoMode") and 12 or plr:GetAttribute("S_FastMode") and 24;
            local v662 = 0;

            for _, v in ipairs(v660) do
                if v == u653 or v.Parent then
                    local v663 = 0;

                    while true do
                        if v663 == 0 then
                            v663 = -1;

                            if v661 and not (v648 or v:FindFirstChildWhichIsA("BasePart", true)) then
                                v663 = 2;
                                continue;
                            end;

                            v663 = 1;
                            continue;
                        elseif v663 == 1 then
                            v663 = -1;
                            cs:RemoveTag(v, "WindShake");

                            if not v657 then
                                v.CastShadow = false;
                            end;

                            if not u631.CanCollide then
                                v.CanCollide = false;
                            end;

                            v.AssemblyLinearVelocity = Vector3.new();
                            v.Velocity = Vector3.new();
                            v.AssemblyAngularVelocity = Vector3.new();
                            v.Name = "breakedmodel" .. v.Name;
                            v.Anchored = false;
                            v.CanTouch = false;
                            v.Transparency = 0;
                            v.LocalTransparencyModifier = 0;
                            v.CanQuery = true;

                            if (v.Name == "TreeRoot" or v.Parent.Name == "Tree" and not v:GetAttribute("IsTree")) and (u631.Burn and not u631.VelBurn) then
                                v.Anchored = true;
                                v.CanCollide = true;
                                v.CanQuery = true;
                                v.CanTouch = true;
                                v655 = false;
                            end;

                            if not (v648 or (v:FindFirstChildWhichIsA("BasePart", true) or not (plr:GetAttribute("S_FastMode") or plr:GetAttribute("S_PotatoMode"))) or (u653.Name == "Trashcan" or math.random(1, 3) == 1)) then
                                v:Destroy();
                            end;

                            if not (v648 or (v647 or (u653.Name ~= "Bench" or math.random(1, 2) ~= 1))) then
                                v:Destroy();
                            end;

                            v663 = 3;
                            continue;
                        elseif v663 == 2 then
                            v663 = -1;

                            if v661 > v662 then
                                v662 = v662 + 1;
                                v663 = 1;
                                continue;
                            end;

                            v:Destroy();
                            v663 = 3;
                            continue;
                        elseif v663 == 3 then
                            v663 = -1;
                            break;
                        else
                            break;
                        end;
                    end;
                end;
            end;

            u653.Parent = workspace.Thrown;

            if v657 then
                table.insert(u630, u653);
            elseif v656 then
                for _, v in ipairs(u630) do
                    for _, descendant in ipairs(v:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.CastShadow = false;
                        end;
                    end;
                end;

                table.clear(u630);
            end;

            for i = #u630, 1, -1 do
                local v664;

                if u630[i].Parent then
                    v664 = i;
                else
                    table.remove(u630, i);
                    v664 = i;
                end;
            end;

            if not u631.Consume then
                if v655 and u653.Name ~= "Trashcan" then
                    task.delay(u631.TornadoRelease and 14 or 5, function() -- Line: 5261
                        -- upvalues: u653 (ref)
                        u653:Destroy();
                    end);
                end;

                local u665 = {};
                local v666 = false;
                local v667 = true;

                for _, descendant in pairs(u653:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        if u631.Tornado then
                            local function s() -- Line: 5272
                                -- upvalues: rnum (ref), descendant (copy), u631 (copy), u665 (copy), ts (ref)
                                local v668 = rnum(0.7, 1.4);
                                local NumberValue = Instance.new("NumberValue");
                                local NumberValue2 = Instance.new("NumberValue");
                                local NumberValue3 = Instance.new("NumberValue");
                                local v669 = rnum(0, 360);
                                local v670 = descendant;
                                local _ = u631.Tornado;
                                local Size = v670.Size;
                                u665[v670] = {
                                    Dist = NumberValue,
                                    Height = NumberValue2,
                                    Spin = NumberValue3,
                                    Rot = v669,
                                    Size = Size,
                                    amplitude = rnum(0.7, 1.3),
                                    frequency = rnum(0.5, 1.5),
                                    RotScale = v668
                                };
                                NumberValue.Value = (descendant.Position - u631.Tornado.Position).magnitude;

                                if descendant.Material ~= Enum.Material.Grass then
                                    local _ = descendant.Name == "TreeRoot";
                                end;

                                ts:Create(v670, TweenInfo.new(rnum(0.1, 0.2) * 2, Enum.EasingStyle.Sine), {
                                    Size = Size * 0.35
                                }):Play();
                                local u671 = u631.TornadoRelease ~= nil;
                                ts:Create(NumberValue3, TweenInfo.new(u671 and 0.35 or 1, Enum.EasingStyle.Sine), {
                                    Value = u671 and rnum(0.35, 0.45) or rnum(0.03, 0.05)
                                }):Play();
                                NumberValue2.Value = rnum(-20, -10);
                                ts:Create(NumberValue2, TweenInfo.new(rnum(0.2, 0.4), Enum.EasingStyle.Quad), {
                                    Value = rnum(45, 125)
                                }):Play();
                                task.delay(u671 and 0.15 or 0.8, function() -- Line: 5292
                                    -- upvalues: u671 (copy), ts (ref), NumberValue3 (copy), rnum (ref), NumberValue (copy), u631 (ref)
                                    if not u671 then
                                        ts:Create(NumberValue3, TweenInfo.new(1.5, Enum.EasingStyle.Sine), {
                                            Value = rnum(0.35, 0.45)
                                        }):Play();
                                    end;

                                    ts:Create(NumberValue, TweenInfo.new(u671 and 4.5 or 3, Enum.EasingStyle.Sine), {
                                        Value = math.max(NumberValue.Value * (u631.TornadoPull or 1.5), u631.TornadoMinDist or 0)
                                    }):Play();
                                end);
                            end;

                            if u631.TornadoDelay then
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
                                local math_random_ret = math.random(-10, 10);
                                local v672 = u631.Velocity or math.random(200, 300);
                                BodyVelocity.Velocity = Vector3.new(math_random_ret, v672, math.random(-10, 10));

                                if u631.From then
                                    BodyVelocity.Velocity = CFrame.new(descendant.Position, u631.From).lookVector * -rnum(u631.Velocity or 355, u631.Velocity and (u631.Velocity + 5 or 455) or 455);
                                    local Velocity = BodyVelocity.Velocity;
                                    local math_random_ret2 = math.random(-20, 20);
                                    BodyVelocity.Velocity = Velocity + Vector3.new(math_random_ret2, 65, math.random(-20, 20)) * (u631.Velocity and 0.4 or 1);
                                end;

                                local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                                local math_random_ret2 = math.random(-10, 10);
                                local math_random_ret3 = math.random(-5, 5);
                                BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret2, math_random_ret3, math.random(-6, 6)) * rnum(0.5, 1);
                                BodyAngularVelocity.MaxTorque = Vector3.new(2000000000, 2000000000, 2000000000);
                                BodyAngularVelocity.Parent = descendant;
                                BodyVelocity.Parent = descendant;
                                ts:Create(BodyVelocity, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    Velocity = Vector3.new(0, 0, 0)
                                }):Play();
                                ts:Create(BodyAngularVelocity, TweenInfo.new(1, Enum.EasingStyle.Sine), {
                                    AngularVelocity = Vector3.new(0, 0, 0)
                                }):Play();
                                task.delay(0.4, function() -- Line: 5320
                                    -- upvalues: BodyVelocity (copy), BodyAngularVelocity (copy), descendant (copy), s (copy)
                                    game:GetService("Debris"):AddItem(BodyVelocity, 0);
                                    game:GetService("Debris"):AddItem(BodyAngularVelocity, 0);
                                    descendant.Anchored = true;
                                    s();
                                end);
                            else
                                s();
                            end;
                        elseif u631.Blue then
                            local LapseBlue = u631.Blue.LapseBlue;
                            ts:Create(descendant, TweenInfo.new((descendant.Position - LapseBlue.Position).magnitude / 75, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = Vector3.new()
                            }):Play();
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(150000, 150000, 150000);

                            if not v666 then
                                shared.sfx({
                                    Volume = 5.75,
                                    SoundId = ({ "rbxassetid://15122036651", "rbxassetid://15122036742", "rbxassetid://15122036895" })[math.random(1, 3)],
                                    PlaybackSpeed = rnum(0.9, 1.1),
                                    CFrame = descendant.CFrame
                                }):Play();
                                v666 = true;
                            end;

                            task.spawn(function() -- Line: 5365
                                -- upvalues: rnum (ref), BodyVelocity (copy), descendant (copy), LapseBlue (copy), ts (ref)
                                local v673 = rnum(40, 60);
                                local v674 = tick();

                                while true do
                                    task.wait();
                                    BodyVelocity.Velocity = CFrame.new(descendant.Position, LapseBlue.Position).lookVector * v673 * 3;

                                    if not BodyVelocity.Parent then
                                        BodyVelocity.Parent = descendant;
                                    end;

                                    if tick() - v674 > 1 then
                                        ts:Create(descendant, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                            Transparency = 1,
                                            Size = Vector3.new()
                                        }):Play();
                                        task.delay(0.35, function() -- Line: 5378
                                            -- upvalues: descendant (ref)
                                            descendant:Destroy();
                                        end);

                                        return;
                                    end;
                                end;
                            end);
                        else
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
                            local math_random_ret = math.random(-10, 10);
                            local v675 = u631.Velocity or math.random(200, 300);
                            BodyVelocity.Velocity = Vector3.new(math_random_ret, v675, math.random(-10, 10));

                            if u631.From then
                                BodyVelocity.Velocity = CFrame.new(descendant.Position, u631.From).lookVector * -rnum(u631.Velocity or 355, u631.Velocity and (u631.Velocity + 5 or 455) or 455);
                                local Velocity = BodyVelocity.Velocity;
                                local math_random_ret2 = math.random(-20, 20);
                                BodyVelocity.Velocity = Velocity + Vector3.new(math_random_ret2, 65, math.random(-20, 20)) * (u631.Velocity and 0.4 or 1);
                            end;

                            local BodyAngularVelocity = Instance.new("BodyAngularVelocity");
                            local math_random_ret2 = math.random(-10, 10);
                            local math_random_ret3 = math.random(-5, 5);
                            BodyAngularVelocity.AngularVelocity = Vector3.new(math_random_ret2, math_random_ret3, math.random(-6, 6)) * rnum(0.5, 1);
                            BodyAngularVelocity.MaxTorque = Vector3.new(2000000000, 2000000000, 2000000000);
                            BodyAngularVelocity.Parent = descendant;
                            game:service("Debris"):AddItem(BodyAngularVelocity, 0.15);
                            BodyVelocity.Parent = descendant;
                            game:service("Debris"):AddItem(BodyVelocity, 0.15);
                        end;

                        if descendant:GetAttribute("IsTree") then
                            if u631.Burn then
                                ts:Create(descendant, TweenInfo.new(rnum(0.5, 1.2), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Color = Color3.new(0, 0, 0),
                                    Size = Vector3.new()
                                }):Play();
                            end;
                        elseif u631.Burn then
                            ts:Create(descendant, TweenInfo.new(rnum(0.5, 1.2), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Color = Color3.new(0, 0, 0)
                            }):Play();
                        end;

                        if descendant.Name == "TreeRoot" then
                            local v676 = legacy.TreeFire:Clone();
                            v676.Parent = descendant;
                            shared.sfx({
                                SoundId = ({ "rbxassetid://12351399562", "rbxassetid://12351399619", "rbxassetid://12351399721", "rbxassetid://12351399775" })[math.random(1, 4)],
                                Parent = descendant,
                                Volume = rnum(1.5, 3)
                            }):Play();

                            if u631.Burn then
                                ts:Create(descendant, TweenInfo.new(rnum(0.5, 1.2), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Color = Color3.new(0, 0, 0)
                                }):Play();
                                smartEmit(v676, rnum(6, 10, true));
                                shared.sfx({
                                    Volume = 10,
                                    SoundId = ({ "rbxassetid://12628687559", "rbxassetid://12628687641", "rbxassetid://12628687698", "rbxassetid://12628687768" })[math.random(1, 4)],
                                    PlaybackSpeed = rnum(0.9, 1.1),
                                    Parent = descendant
                                }):Play();
                            end;
                        elseif descendant.Parent.Name == "Bench" or (descendant.Parent.Name == "SummerTable" or (descendant.Parent.Name == "Umbrella" or (descendant.Parent.Name == "Coolers" or (descendant.Parent.Name == "BeachChair2Body" or (descendant.Parent.Name == "BeachChair2" or (descendant.Parent.Name == "BeachChair" or (descendant.Parent.Name == "SurfBoards" or (descendant.Parent.Name == "RedwhiteASset" or (descendant.Parent.Name == "Watchtower" or (descendant.Parent.Name == "Canopy" or (descendant.Parent.Name == "WatchtowerBody" or descendant.Parent.Name == "CanopyBody"))))))))))) then
                            if v667 and not u631.NoSound then
                                shared.sfx({
                                    Volume = 4,
                                    SoundId = ({ "rbxassetid://12351473066", "rbxassetid://12351473130", "rbxassetid://12351473189", "rbxassetid://12351473236" })[math.random(1, 4)],
                                    Parent = descendant
                                }):Play();
                                v667 = false;
                            end;
                        elseif descendant.Parent.Name == "Trashcan" or descendant:GetAttribute("Destructible") then
                            descendant.CanCollide = true;
                            shared.sfx({
                                Volume = 2,
                                SoundId = ({ "rbxassetid://12392244609", "rbxassetid://12392245642" })[math.random(1, 2)],
                                Parent = descendant
                            }):Play();
                            shared.sfx({
                                Volume = 1,
                                SoundId = ({ "rbxassetid://12392244389", "rbxassetid://12392244145", "rbxassetid://12392244235" })[math.random(1, 3)],
                                Parent = descendant
                            }):Play();
                        end;
                    end;
                end;

                if u631.Tornado then
                    task.spawn(function() -- Line: 5448
                        -- upvalues: u631 (copy), ts (ref), u665 (copy), rnum (ref)
                        local v677 = 0;
                        local NumberValue = Instance.new("NumberValue");
                        local u678 = u631.TornadoRelease ~= nil;
                        NumberValue.Value = u678 and 0.06 or 0.01;
                        task.delay(u631.TornadoDelay and 0.5 or 0, function() -- Line: 5454
                            -- upvalues: ts (ref), NumberValue (copy), u678 (copy)
                            ts:Create(NumberValue, TweenInfo.new(u678 and 0.25 or 0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Value = u678 and 0.2 or 0.1
                            }):Play();
                        end);
                        local v679 = tick();
                        local v680;

                        if typeof(u631.TornadoRelease) == "Instance" then
                            v680 = u631.TornadoRelease or nil;
                        else
                            v680 = nil;
                        end;

                        local v681;

                        if v680 then
                            v681 = 8;
                        else
                            v681 = 3;
                        end;

                        while u665 and tick() - v679 < v681 do
                            if v680 and (not v680.Parent or v680:GetAttribute("Released")) then
                                local UpVector = u631.Tornado.UpVector;

                                for i, v in pairs(u665) do
                                    if i.Parent and not v.Finished then
                                        local v682 = i.Position - u631.Tornado.Position;
                                        local v683 = v682 - UpVector * v682:Dot(UpVector);

                                        if v683.Magnitude < 0.1 then
                                            local v684 = rnum(-1, 1);
                                            v683 = Vector3.new(v684, 0, rnum(-1, 1));
                                        end;

                                        v.Finished = true;
                                        i.CanCollide = true;
                                        i.CollisionGroup = "untouchable";
                                        i.Anchored = false;
                                        local v685 = v683.Unit * rnum(70, 115) + UpVector * rnum(15, 30);
                                        local v686 = rnum(55, 90);
                                        i.AssemblyLinearVelocity = v685 + Vector3.new(0, v686, 0);
                                        local v687 = rnum(-8, 8);
                                        local v688 = rnum(-8, 8);
                                        i.AssemblyAngularVelocity = Vector3.new(v687, v688, rnum(-8, 8));
                                        task.delay(rnum(4, 5), function() -- Line: 5479
                                            -- upvalues: i (copy), ts (ref)
                                            if i.Parent then
                                                ts:Create(i, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {
                                                    Transparency = 1,
                                                    Size = i.Size * 0.2
                                                }):Play();
                                            end;
                                        end);
                                    end;
                                end;

                                break;
                            end;

                            for i, v in pairs(u665) do
                                v677 = v677 + v.Spin.Value;
                                i.CFrame = i.CFrame:lerp(u631.Tornado * CFrame.Angles(0, -math.rad((v677 + v.Rot) * v.RotScale), 0) * CFrame.new(0, v.Height.Value, v.Dist.Value), NumberValue.Value);

                                if tick() - v679 > v681 - 0.3 and not v.Finished then
                                    u665[i].Finished = true;
                                    ts:Create(i, TweenInfo.new(rnum(0.1, 0.2), Enum.EasingStyle.Sine), {
                                        Size = Vector3.new(0, 0, 0)
                                    }):Play();
                                elseif tick() - v679 < 2.7 then
                                    local _ = tick() - v679 > 2;
                                end;
                            end;

                            game:GetService("RunService").Heartbeat:Wait();
                        end;

                        NumberValue:Destroy();
                    end);
                end;

                return CONTINUE;
            end;

            local Portal = u631.Portal;

            if Portal and Portal.Parent then
                Position = Portal.Position or Position;
            end;

            local u689 = tonumber(u631.ConsumeDuration) or 0.55;
            shared.sfx({
                SoundId = "rbxassetid://12351399619",
                Volume = 3.5,
                PlaybackSpeed = rnum(0.55, 0.7),
                CFrame = CFrame.new(Position)
            }):Play();
            shared.sfx({
                Volume = 2,
                SoundId = ({ "rbxassetid://12351473066", "rbxassetid://12351473130" })[math.random(1, 2)],
                PlaybackSpeed = rnum(0.85, 1.05),
                CFrame = CFrame.new(Position)
            }):Play();
            local u690 = {};

            for _, descendant in pairs(u653:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                    descendant.AssemblyLinearVelocity = Vector3.new();
                    descendant.AssemblyAngularVelocity = Vector3.new();
                    local v691 = {
                        currentPos = descendant.Position,
                        startSize = descendant.Size,
                        angOff = rnum(0, 6.283185307179586)
                    };
                    local v692 = rnum(-1, 1);
                    local v693 = rnum(-1, 1);
                    v691.spinAxis = Vector3.new(v692, v693, rnum(-1, 1)).Unit;
                    u690[descendant] = v691;
                end;
            end;

            local u694 = tick();
            local u695 = nil;
            u695 = game:GetService("RunService").Stepped:Connect(function(p696, p697) -- Line: 5220
                -- upvalues: u694 (copy), u689 (copy), Portal (copy), Position (copy), u690 (copy), u695 (ref)
                local v698 = (tick() - u694) / u689;
                local math_clamp_ret = math.clamp(v698, 0, 1);
                local v699 = (Portal and (Portal.Parent and Portal.Position) or Position) + Vector3.new(0, -5, 0);
                local v700 = 1 - math.exp(-((math_clamp_ret * math_clamp_ret * 18 + 22) * (0.55 / u689)) * p697);
                local math_clamp_ret2 = math.clamp(v700, 0, 1);
                local math_sin_ret = math.sin(math_clamp_ret * 3.141592653589793);

                for i, v in pairs(u690) do
                    if i.Parent then
                        v.currentPos = v.currentPos:Lerp(v699, math_clamp_ret2);
                        local v701 = v.currentPos - v699;
                        local Vector3_new_ret = Vector3.new(v701.X, 0, v701.Z);
                        local v702 = v.angOff + math_clamp_ret * 12.566370614359172;
                        local v703 = Vector3_new_ret.Magnitude * 0.35 * math_sin_ret;
                        local v704 = math.cos(v702) * v703;
                        local v705 = math.sin(v702) * v703;
                        local Vector3_new_ret2 = Vector3.new(v704, 0, v705);
                        i.CFrame = CFrame.new(v.currentPos + Vector3_new_ret2) * CFrame.fromAxisAngle(v.spinAxis, math_clamp_ret * 15.707963267948966);
                        i.Size = v.startSize:Lerp(Vector3.new(0.05, 0.05, 0.05), math_clamp_ret);
                        i.Transparency = math_clamp_ret;
                    end;
                end;

                if math_clamp_ret >= 1 then
                    u695:Disconnect();

                    for i in pairs(u690) do
                        if i.Parent then
                            i:Destroy();
                        end;
                    end;
                end;
            end);
            task.delay(u689 + 0.2, function() -- Line: 5252
                -- upvalues: u695 (ref), u653 (ref)
                if u695 and u695.Connected then
                    u695:Disconnect();
                end;

                if u653 and u653.Parent then
                    u653:Destroy();
                end;
            end);
        end;

        function v628.ShakeTree(p706, p707, p708, p709) -- Line: 5514
            -- upvalues: Shared (copy), legacy (copy), rnum (copy), smartEmit (copy), cs (copy), ts (copy), CONTINUE (copy)
            tick();
            local Tree = p706.Tree;
            local v710 = {};

            if Shared.WindShake then
                if not p706.Time then
                    p706.Time = 1;
                end;

                if p706.Leaves then
                    local v711 = {};

                    for _, child in pairs(Tree:GetChildren()) do
                        if child.Name == "MeshPart" and child.Material == Enum.Material.Grass then
                            local v712 = child:FindFirstChild("Leaves") or legacy.Leaves:Clone();
                            v712.Parent = child;
                            local v713 = -rnum(3, 20);
                            v712.Acceleration = Vector3.new(0, v713, 0);
                            v712.Size = NumberSequence.new(rnum(0.3, 0.4));
                            smartEmit(v712, 2);
                            table.insert(v711, child);
                        end;
                    end;
                end;

                for _, child in pairs(Tree:GetChildren()) do
                    if cs:HasTag(child, "WindShake") then
                        table.insert(v710, child);
                    end;
                end;

                local v714 = rnum(1, 3);
                local v715 = p706.Intensity * v714;
                local v716 = {};
                local v717 = {};

                for _, v in pairs(v710) do
                    if p706.From then
                        local v718 = rnum(-0.25, 0.25);
                        local v719 = rnum(-0.25, 0.25);
                        v:SetAttribute("WindDirection", (Vector3.new(v718, v719, rnum(-0.25, 0.25))));

                        if Shared.WindShake then
                            Shared.WindShake:RefreshObject(v);
                        end;
                    end;

                    local NumberValue = Instance.new("NumberValue");
                    table.insert(v716, NumberValue);
                    local u720 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 5556
                        -- upvalues: v (copy), NumberValue (copy), Shared (ref)
                        v:SetAttribute("WindPower", NumberValue.Value);

                        if Shared.WindShake then
                            Shared.WindShake:RefreshObject(v);
                        end;
                    end);
                    table.insert(v717, u720);
                    NumberValue.Value = v715;
                    local v721 = rnum(p706.Time - 0.25, p706.Time + 0.25);
                    local v722 = ts:Create(NumberValue, TweenInfo.new(v721, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Value = 0.5
                    });
                    v722.Completed:Once(function() -- Line: 5567
                        -- upvalues: u720 (ref), NumberValue (copy)
                        u720:Disconnect();
                        NumberValue:Destroy();
                    end);
                    v722:Play();
                    task.delay(v721, function() -- Line: 5573
                        -- upvalues: v (copy), Shared (ref)
                        v:SetAttribute("WindPower", nil);

                        if Shared.WindShake then
                            Shared.WindShake:RefreshObject(v);
                        end;
                    end);
                end;

                return CONTINUE;
            end;
        end;

        function v628.Cooldown(p723, p724, p725, p726) -- Line: 5583
            -- upvalues: CONTINUE (copy)
            shared.CooldownIndicator(p723);

            return CONTINUE;
        end;

        function v628.ResetCooldowns(p727, p728, p729, p730) -- Line: 5591
            -- upvalues: CONTINUE (copy)
            shared.ResetCooldowns(p727);

            return CONTINUE;
        end;

        function v628.RemoveTag(p731, p732, p733, p734) -- Line: 5599
            -- upvalues: ts (copy), CONTINUE (copy)
            if not p731.JustRemove then
                local shared_sfx_ret = shared.sfx({
                    SoundId = "rbxassetid://6169250945",
                    Volume = 0.1,
                    Parent = p731.Tag
                });
                shared_sfx_ret:Play();
                local FakeHumanoid = p731.Tag.Parent.FakeHumanoid;
                local DisplayName = FakeHumanoid.DisplayName;
                p731.Tag.Weld.C0 = CFrame.new();
                FakeHumanoid.DisplayName = "";

                for i = 1, #DisplayName do
                    FakeHumanoid.DisplayName = FakeHumanoid.DisplayName .. string.sub(DisplayName, i, i);
                    task.wait(0.065);
                    local _ = i;
                end;

                shared_sfx_ret:Pause();
                task.delay(2.5, function() -- Line: 5626
                    -- upvalues: shared_sfx_ret (copy), DisplayName (copy), FakeHumanoid (copy), ts (ref)
                    shared_sfx_ret:Resume();

                    for i = 1, #DisplayName do
                        local string_sub_ret = string.sub(DisplayName, 1, #DisplayName - i);
                        FakeHumanoid.DisplayName = string_sub_ret == "" and " " or string_sub_ret;
                        task.wait(0.06);
                        local _ = i;
                    end;

                    FakeHumanoid.DisplayName = " ";
                    ts:Create(shared_sfx_ret, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Volume = 0
                    }):Play();
                end);

                return CONTINUE;
            end;

            p731.Tag.Transparency = 1;
            local v735 = typeof(p731.JustRemove) == "Instance" and p731.JustRemove or p731.Tag.Parent and p731.Tag.Parent:FindFirstChild("FakeHumanoid");

            if v735 then
                v735.DisplayName = " ";
            end;
        end;

        function v628.BigSlam(p736, p737, p738, p739) -- Line: 5643
            -- upvalues: rnum (copy), ray (copy), legacy (copy), smartEmit (copy), ts (copy), getavailablepart (copy), surfaceRotation (copy), novel (copy), parts (copy), Shared (copy), returnToCache (copy), CONTINUE (copy)
            local v740 = p736.num or 5;
            local CFrame2 = p736.CFrame;
            local u741 = {};
            local Random_new_ret = Random.new(p736.Seed);
            local u742 = rnum;

            local function v745(p743, p744) -- Line: 5653
                -- upvalues: u742 (copy), Random_new_ret (copy)
                return u742(p743, p744, nil, Random_new_ret);
            end;

            local v746, v747, _, v748 = ray({
                dir = Vector3.new(0, -10, 0),
                orig = CFrame2.p
            });

            if v746 then
                local u749 = legacy.CircleSmoke:Clone();
                u749.Position = v747;
                u749.Attachment.UpSmoke.Color = ColorSequence.new(v746.Color);
                shared.resizeparticle(u749.Attachment.UpSmoke, 3);
                u749.Parent = workspace.Thrown;
                task.delay(0, function() -- Line: 5668
                    -- upvalues: smartEmit (ref), u749 (copy)
                    smartEmit(u749.Attachment.UpSmoke, 60);
                end);
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanTouch = false;
                Part.Size = Vector3.new(265, 25, 265);
                Part.CanQuery = false;
                Part.Position = v747 - Vector3.new(0, Part.Size.Y / 2 - 0.175, 0);
                Part.Transparency = 1;

                if p736.Hunter then
                    Part.Parent = workspace.Thrown;

                    for _, child in pairs(legacy.garcrack:GetChildren()) do
                        local u750 = child:Clone();
                        u750.Parent = Part;
                        task.delay(4, function() -- Line: 5685
                            -- upvalues: ts (ref), u750 (copy)
                            ts:Create(u750, TweenInfo.new(4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Transparency = 1
                            }):Play();
                        end);
                    end;
                end;

                local u751 = legacy.HunterUlt:Clone();
                u751.Position = v747;
                u751.Parent = workspace.Thrown;

                if p736.Hunter then
                    task.delay(0, function() -- Line: 5697
                        -- upvalues: u751 (copy), smartEmit (ref)
                        for _, descendant in pairs(u751:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;
                    end);
                end;

                task.delay(10, function() -- Line: 5705
                    -- upvalues: u749 (copy), u751 (copy), Part (copy)
                    u749:Destroy();
                    u751:Destroy();
                    Part:Destroy();
                end);
            end;

            for i = 1, v740 do
                local math_sin_ret = math.sin((360 / v740 + 360 / v740 * i) / 57.29577951308232);
                local math_cos_ret = math.cos((360 / v740 + 360 / v740 * i) / 57.29577951308232);
                local v752 = CFrame2 + Vector3.new(math_sin_ret * 2, 0, math_cos_ret * 2);
                local _ = i;

                for i2 = 1, u742(8, 15, nil, Random_new_ret) do
                    local v753 = getavailablepart() or Instance.new("Part");
                    local v754 = u742(0.3, 1, nil, Random_new_ret) * 2;

                    if p736.mult then
                        v754 = v754 * p736.mult;
                    end;

                    v753.Size = Vector3.new(1, 1, 1) * v754;
                    v753.CFrame = v752;
                    v753.Position = Vector3.new(v753.Position.X, v753.Position.Y, v753.Position.Z);
                    v753.CFrame = CFrame.new(v753.Position, (Vector3.new(CFrame2.X, v753.Position.Y, CFrame2.Z)));
                    v753.CFrame = v753.CFrame - v753.CFrame.lookVector * (i2 * 9);
                    v753.CollisionGroup = "nocol";
                    local _ = v753.CFrame;
                    local v755, v756 = ray({
                        dir = Vector3.new(0, -7, 0),
                        orig = v753.Position
                    });
                    local v757;

                    if v755 then
                        if v755 == workspace.Terrain then
                            v753.Material = Enum.Material.Sand;
                            v753.Color = Color3.fromRGB(227, 206, 157);
                        else
                            v753.Color = v755.Color;
                            v753.Material = v755.Material;
                        end;

                        v753:SetAttribute("CanGoThroughCamera", true);
                        v753.Anchored = false;
                        v753.CanCollide = true;
                        local v758 = v753.Position.X + u742(-3, 3, nil, Random_new_ret);
                        local Y = v756.Y;
                        local v759 = v753.Position.Z + u742(-3, 3, nil, Random_new_ret);
                        v753.Position = Vector3.new(v758, Y, v759);
                        local CFrame3 = v753.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local v760 = u742(-360, 360, nil, Random_new_ret);
                        local math_rad_ret = math.rad(v760);
                        local v761 = u742(-360, 360, nil, Random_new_ret);
                        local math_rad_ret2 = math.rad(v761);
                        local v762 = u742(-360, 360, nil, Random_new_ret);
                        v753.CFrame = CFrame3 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v762)));
                        local _ = v753.CFrame;
                        v753.Parent = workspace.Thrown;
                        table.insert(u741, v753);
                        local BodyVelocity = Instance.new("BodyVelocity");
                        BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                        local v763 = u742(-4, 4, nil, Random_new_ret);
                        local v764 = u742(3, 32, nil, Random_new_ret);
                        BodyVelocity.Velocity = Vector3.new(v763, v764, v745(-4, 4, true)) * u742(3, 4, nil, Random_new_ret);
                        BodyVelocity.Parent = v753;
                        game:service("Debris"):AddItem(BodyVelocity, 0.15);
                        v757 = i2;
                    else
                        v753:Destroy();
                        v757 = i2;
                    end;
                end;
            end;

            task.delay(6, function() -- Line: 5767
                -- upvalues: u741 (copy)
                for _, v in pairs(u741) do
                    v.Anchored = false;
                    v.CanCollide = false;
                end;

                task.wait(2);

                for _, v in pairs(u741) do
                    v:Destroy();
                end;
            end);

            for i = 1, 6 do
                local v765 = i * 17 + 3;
                local v766 = i * 17 + 3;
                local u767 = {
                    ground = v746,
                    cframe = CFrame.new(v747),
                    normal = v748,
                    amount = i + 10
                };
                local v768 = i;

                for i2 = 1, u767.amount do
                    local u769 = getavailablepart() or Instance.new("Part");
                    u769.CFrame = u767.cframe;
                    local v770 = surfaceRotation(u769.CFrame.UpVector, u767.normal, Vector3.new(0, 1, 0));
                    u769.CFrame = u769.CFrame * (v770 * CFrame.new(0, -0.9, 0));
                    local _ = u767.cframe * v770 * CFrame.Angles(1.5707963267948966, 0, 0);
                    local CFrame3 = u769.CFrame;
                    local v771 = CFrame3 * CFrame.Angles(0, math.rad(i2 * 35), 0) * CFrame.new(0, 1, v745(v765, v766));
                    local CFrame_Angles = CFrame.Angles;
                    local v772 = u742(-30, -15, nil, Random_new_ret);
                    local math_rad_ret = math.rad(v772);
                    local v773 = u742(0, 1, nil, Random_new_ret);
                    local math_rad_ret2 = math.rad(v773);
                    local v774 = u742(0, 1, nil, Random_new_ret);
                    local v775 = v771 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(v774)));
                    local _ = (v775.p - u767.cframe.p).magnitude;
                    u769.Name = "DebrisCrack";
                    u769.Anchored = true;
                    u769.Color = u767.ground.Color;
                    u769.CanCollide = false;
                    u769.Name = i2;
                    u769.Material = u767.ground.Material;
                    local v776 = u742(2, 8, nil, Random_new_ret);
                    local v777 = u742(1, 2, nil, Random_new_ret);
                    u769.Size = Vector3.new(v776, v777, v745(1, 3)) * (v768 * 0.7 + 1.3);
                    local v778 = u742(-10, 10, nil, Random_new_ret);
                    local v779 = v775 + Vector3.new(v778, 0, v745(-10, 10)) - Vector3.new(0, u769.Size.Y / 8, 0);
                    local CFrame_new_ret = CFrame.new(v779.p, CFrame2.p);
                    local CFrame_Angles2 = CFrame.Angles;
                    local v780 = u742(-30, -15, nil, Random_new_ret);
                    local math_rad_ret3 = math.rad(v780);
                    local v781 = u742(0, 1, nil, Random_new_ret);
                    local math_rad_ret4 = math.rad(v781);
                    local v782 = u742(0, 1, nil, Random_new_ret);
                    local u783 = CFrame_new_ret * CFrame_Angles2(math_rad_ret3, math_rad_ret4, (math.rad(v782)));
                    u769.CFrame = u783;
                    u769.Transparency = 1;
                    u769.Parent = workspace.Thrown;
                    novel(u769);
                    local v784 = parts(u769);
                    local v785 = {};
                    local v786 = nil;
                    local v787 = nil;
                    local v788 = nil;

                    for _, v in pairs(v784) do
                        if not v:IsDescendantOf(workspace.Live) and v.Parent ~= workspace.Thrown then
                            if v.Material ~= u767.ground.Material then
                                v786 = v;
                            end;

                            table.insert(v785, v);
                        end;

                        if v == u767.ground then
                            v787 = u767.ground;
                        end;

                        if v.Name == "Stadium" then
                            v788 = true;
                        end;
                    end;

                    if #v785 == 0 or not (u767.ground.Anchored or u767.ground.AssemblyRootPart and u767.ground.AssemblyRootPart.Anchored) then
                        u769.Transparency = 1;
                    else
                        if v786 and (not v787 or v787.Name ~= "Stadium") and (not v788 or u767.ground.Name ~= "Stadium") then
                            u769.Color = v786.Color;
                            u769.Material = v786.Material;
                        end;

                        u769.CFrame = CFrame3;
                        u769.Transparency = u767.ground.Transparency;
                    end;

                    if u769.Transparency >= 1 then
                        u769.CanCollide = false;
                        u769.CanTouch = false;
                        u769.CanQuery = false;
                    end;

                    local CFrame4 = u769.CFrame;
                    local CFrame_Angles3 = CFrame.Angles;
                    local v789 = u742(-1, 1, nil, Random_new_ret);
                    local math_rad_ret5 = math.rad(v789);
                    local math_rad_ret6 = math.rad(u767.amount * i2);
                    local v790 = u742(-1, 1, nil, Random_new_ret);
                    local v791 = CFrame_Angles3(math_rad_ret5, math_rad_ret6, (math.rad(v790))) * CFrame.new(0, 1, v745(2, 4));
                    local CFrame_Angles4 = CFrame.Angles;
                    local v792 = u742(-30, -15, nil, Random_new_ret);
                    local math_rad_ret7 = math.rad(v792);
                    local v793 = u742(0, 1, nil, Random_new_ret);
                    local math_rad_ret8 = math.rad(v793);
                    local v794 = u742(0, 1, nil, Random_new_ret);
                    u769.CFrame = CFrame4 * (v791 * CFrame_Angles4(math_rad_ret7, math_rad_ret8, (math.rad(v794))));
                    spawn(function() -- Line: 5860
                        -- upvalues: u769 (copy), u783 (ref), u742 (copy), Random_new_ret (copy), u767 (copy), ts (ref), Shared (ref)
                        u769.CFrame = u783 - Vector3.new(0, u769.Size.Y / 2, 0);
                        local v795 = u769;
                        local CFrame5 = v795.CFrame;
                        local CFrame_Angles5 = CFrame.Angles;
                        local v796 = u742(-35, 35, nil, Random_new_ret);
                        local math_rad_ret9 = math.rad(v796);
                        local v797 = u742(-35, 35, nil, Random_new_ret);
                        local math_rad_ret10 = math.rad(v797);
                        local v798 = u742(-35, 35, nil, Random_new_ret);
                        v795.CFrame = CFrame5 * CFrame_Angles5(math_rad_ret9, math_rad_ret10, (math.rad(v798)));
                        wait(0.03);

                        if u769.Anchored then
                            if u767.sand then
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(2000000000, 2000000000, 2000000000);
                                BodyVelocity.Velocity = u769.CFrame.lookVector * -u742(22, 32, nil, Random_new_ret);
                                local Velocity = BodyVelocity.Velocity;
                                local v799 = u742(35, 82, nil, Random_new_ret);
                                BodyVelocity.Velocity = Velocity + Vector3.new(0, v799, 0);
                                BodyVelocity.Parent = u769;
                                u769.Anchored = false;
                                game:GetService("Debris"):AddItem(BodyVelocity, 0.15);
                                ts:Create(u769, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = u769.Size / 1.25
                                }):Play();
                                ts:Create(u769, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    CFrame = u783
                                }):Play();
                            else
                                Shared.RideTween(u769, TweenInfo.new(u742(0.2, 0.3, nil, Random_new_ret), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                    CFrame = u783,
                                    Size = u769.Size * 1
                                });
                            end;

                            task.delay(0.2, function() -- Line: 5887
                                -- upvalues: u769 (ref), u767 (ref)
                                u769.CanCollide = u767.sand or true;

                                if u769.Transparency >= 1 then
                                    u769.CanCollide = false;
                                    u769.CanTouch = false;
                                    u769.CanQuery = false;
                                end;
                            end);
                        end;
                    end);
                    delay(u742(5, 7, nil, Random_new_ret), function() -- Line: 5898
                        -- upvalues: Shared (ref), u769 (copy), u742 (copy), Random_new_ret (copy), returnToCache (ref)
                        local RideTween = Shared.RideTween;
                        local TweenInfo_new_ret = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
                        local v800 = {};
                        local v801 = u769.CFrame * CFrame.new(0, -7, 0);
                        local CFrame_Angles5 = CFrame.Angles;
                        local v802 = u742(-25, 25, nil, Random_new_ret);
                        local math_rad_ret9 = math.rad(v802);
                        local v803 = u742(-25, 25, nil, Random_new_ret);
                        local math_rad_ret10 = math.rad(v803);
                        local v804 = u742(-25, 25, nil, Random_new_ret);
                        v800.CFrame = v801 * CFrame_Angles5(math_rad_ret9, math_rad_ret10, (math.rad(v804)));
                        v800.Size = u769.Size / 1.5;
                        RideTween(u769, TweenInfo_new_ret, v800);
                        wait(2);
                        u769.Anchored = true;
                        u769.CFrame = CFrame.new(100000000, 100000000, 100000000);
                        returnToCache(u769);
                    end);
                end;
            end;

            return CONTINUE;
        end;

        function v628.HunterGrind(u805, p806, p807, p808) -- Line: 5918
            -- upvalues: getavailablepart (copy), rnum (copy), Shared (copy), ray (copy), legacy (copy), smartEmit (copy), CONTINUE (copy)
            local u809 = tick();
            local u810 = {};
            local Attachment = u805.Attachment;
            local u811 = nil;
            u811 = shared.loop(function() -- Line: 5924
                -- upvalues: Attachment (copy), getavailablepart (ref), rnum (ref), Shared (ref), ray (ref), u810 (copy), legacy (ref), smartEmit (ref), u805 (copy), u809 (copy), u811 (ref)
                if (workspace.CurrentCamera.CFrame.Position - Attachment.WorldPosition).Magnitude < 400 then
                    local v812 = getavailablepart() or Instance.new("Part");
                    v812.Size = Vector3.new(1, 1, 1) * (rnum(0.3, 1) * 2);
                    v812.CFrame = Attachment.WorldCFrame;
                    v812.Position = Vector3.new(v812.Position.X, v812.Position.Y, v812.Position.Z);
                    Shared.g_last = v812.CFrame;
                    local v813, v814 = ray({
                        dir = Vector3.new(0, -7, 0),
                        orig = v812.Position
                    });

                    if v813 then
                        if v813 == workspace.Terrain then
                            v812.Material = Enum.Material.Sand;
                            v812.Color = Color3.fromRGB(227, 206, 157);
                        else
                            v812.Color = v813.Color;
                            v812.Material = v813.Material;
                        end;

                        v812:SetAttribute("CanGoThroughCamera", true);
                        v812.Anchored = true;
                        local v815 = v812.Position.X + rnum(-3, 3);
                        local Y = v814.Y;
                        local v816 = v812.Position.Z + rnum(-3, 3);
                        v812.Position = Vector3.new(v815, Y, v816);
                        local CFrame2 = v812.CFrame;
                        local CFrame_Angles = CFrame.Angles;
                        local math_random_ret = math.random(-360, 360);
                        local math_rad_ret = math.rad(math_random_ret);
                        local math_random_ret2 = math.random(-360, 360);
                        local math_rad_ret2 = math.rad(math_random_ret2);
                        local math_random_ret3 = math.random(-360, 360);
                        v812.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                        local CFrame3 = v812.CFrame;
                        v812.CFrame = v812.CFrame - Vector3.new(0, v812.Size.Y / 2, 0);
                        v812.Parent = workspace.Thrown;
                        table.insert(u810, v812);

                        if math.random(1, 2) == 1 then
                            local v817 = v812:Clone();
                            v817.Size = v817.Size * rnum(0.3, 0.6);
                            v817.Parent = workspace.Thrown;
                            v817.Anchored = false;
                            v817.CanCollide = true;
                            v817.CollisionGroup = "nocol";
                            v817.CFrame = CFrame3;
                            local BodyVelocity = Instance.new("BodyVelocity");
                            BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                            local math_random_ret4 = math.random(-2, 2);
                            local math_random_ret5 = math.random(6, 10);
                            BodyVelocity.Velocity = Vector3.new(math_random_ret4, math_random_ret5, math.random(-2, 2)) * rnum(3, 4);
                            BodyVelocity.Parent = v817;
                            game:service("Debris"):AddItem(BodyVelocity, 0.15);
                            table.insert(u810, v817);
                        end;

                        if math.random(1, 3) == 1 then
                            local Attachment2 = Instance.new("Attachment");
                            Attachment2.Parent = workspace.Terrain;
                            Attachment2.WorldPosition = v814;
                            local v818 = legacy.UpSmoke:Clone();
                            v818.Parent = Attachment2;
                            v818.Color = ColorSequence.new(v813.Color);
                            v818.Lifetime = NumberRange.new(1.5, 3.5);
                            v818.Acceleration = Vector3.new(0, -2, 0);
                            v818.Speed = NumberRange.new(0, rnum(0, 35));
                            shared.resizeparticle(v818, rnum(0.4, 0.6));
                            smartEmit(v818, 3);
                            game:service("Debris"):AddItem(Attachment2, 10);
                        end;

                        Shared.RideTween(v812, TweenInfo.new(rnum(0.2, 0.3), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                            CFrame = CFrame3
                        });
                    else
                        v812:Destroy();
                    end;
                end;

                task.wait();

                if not (u805.Attachment and (u805.Attachment.Parent and (u805.Attachment.Name ~= "donedrag" and tick() - u809 <= (u805.time or 3)))) then
                    for _, v in pairs(u810) do
                        task.delay(rnum(5, 8), function() -- Line: 5992
                            -- upvalues: v (copy)
                            v.CanCollide = false;
                            v.Anchored = false;
                        end);
                    end;

                    task.delay(10, function() -- Line: 5997
                        -- upvalues: u810 (ref)
                        for _, v in pairs(u810) do
                            v:Destroy();
                        end;
                    end);
                    u811();
                end;
            end, 60);

            return CONTINUE;
        end;

        function v628.GroundStomp(p819, p820, p821, p822) -- Line: 6010
            -- upvalues: ray (copy), rnum (copy), legacy (copy), smartEmit (copy), Shared (copy), CONTINUE (copy)
            local Attachment = p819.Attachment;

            for i = 1, 2 do
                local u823 = nil;
                task.spawn(function() -- Line: 6016
                    -- upvalues: u823 (ref), Attachment (copy), i (copy), ray (ref), rnum (ref), legacy (ref), smartEmit (ref), Shared (ref)
                    for i2 = 1, 8 do
                        local Part = Instance.new("Part");
                        Part.Size = Vector3.new(1, 1, 1) + Vector3.new(i2, i2, i2) * 0.04;
                        local Destruction = require(game.ReplicatedStorage.Destruction);
                        Part.CFrame = (Destruction.RideGet(u823) or Attachment.WorldCFrame) * CFrame.new(math.random() * (i == 1 and 1 or -1) * 0.3, 0, -0.85);
                        Part.Position = Vector3.new(Part.Position.X, Part.Position.Y, Part.Position.Z);
                        u823 = Destruction.RideKeep(Part.CFrame);
                        local v824, v825 = ray({
                            dir = Vector3.new(0, -6, 0),
                            orig = Part.Position
                        });

                        if v824 then
                            Part.Color = v824.Color;
                            Part.Material = v824.Material;
                            Part.Anchored = true;
                            Part.Position = Vector3.new(Part.Position.X, v825.Y, Part.Position.Z);
                            local CFrame2 = Part.CFrame;
                            local CFrame_Angles = CFrame.Angles;
                            local math_random_ret = math.random(-360, 360);
                            local math_rad_ret = math.rad(math_random_ret);
                            local math_random_ret2 = math.random(-360, 360);
                            local math_rad_ret2 = math.rad(math_random_ret2);
                            local math_random_ret3 = math.random(-360, 360);
                            Part.CFrame = CFrame2 * CFrame_Angles(math_rad_ret, math_rad_ret2, (math.rad(math_random_ret3)));
                            local CFrame3 = Part.CFrame;
                            Part.CFrame = Part.CFrame - Vector3.new(0, Part.Size.Y / 2, 0);
                            Part.Parent = workspace.Thrown;
                            local u826;

                            if math.random(1, 2) == 1 then
                                u826 = Part:Clone();
                                u826.Size = u826.Size * rnum(0.3, 0.6);
                                u826.Parent = workspace.Thrown;
                                u826.Anchored = false;
                                u826.CanCollide = true;
                                u826.CollisionGroup = "nocol";
                                u826.CFrame = CFrame3;
                                local BodyVelocity = Instance.new("BodyVelocity");
                                BodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000);
                                local math_random_ret4 = math.random(-2, 2);
                                local math_random_ret5 = math.random(6, 10);
                                BodyVelocity.Velocity = Vector3.new(math_random_ret4, math_random_ret5, math.random(-2, 2)) * rnum(3, 4);
                                BodyVelocity.Parent = u826;
                                game:service("Debris"):AddItem(BodyVelocity, 0.15);
                            else
                                u826 = nil;
                            end;

                            task.delay(rnum(2, 3), function() -- Line: 6059
                                -- upvalues: u826 (ref), Part (copy)
                                if u826 then
                                    u826.CanCollide = false;
                                    u826.Anchored = false;
                                    game:service("Debris"):AddItem(u826, 5);
                                end;

                                Part.Anchored = false;
                                Part.CanCollide = false;
                                game:service("Debris"):AddItem(Part, 5);
                            end);

                            if math.random(1, 2) == 1 then
                                local Attachment2 = Instance.new("Attachment");
                                Attachment2.Parent = workspace.Terrain;
                                Attachment2.WorldPosition = v825;
                                local v827 = legacy.UpSmoke:Clone();
                                v827.Parent = Attachment2;
                                v827.Color = ColorSequence.new(v824.Color);
                                v827.Lifetime = NumberRange.new(1.5, 3.5);
                                v827.Acceleration = Vector3.new(0, -2, 0);
                                v827.Speed = NumberRange.new(0, rnum(10, 65));
                                shared.resizeparticle(v827, rnum(0.2, 0.6));
                                smartEmit(v827, 15);
                                game:service("Debris"):AddItem(Attachment2, 10);
                            end;

                            Shared.RideTween(Part, TweenInfo.new(rnum(0.2, 0.3), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                                CFrame = CFrame3
                            });
                        else
                            Part:Destroy();
                        end;

                        task.wait();
                        local _ = i2;
                    end;
                end);
                local _ = i;
            end;

            return CONTINUE;
        end;

        function v628.SmoothGrab(u828, p829, p830, p831) -- Line: 6099
            -- upvalues: cs (copy), ray (copy), plr (copy), ts (copy), CONTINUE (copy)
            local Hit = u828.Hit;
            local v832;

            if u828 then
                if u828.CustomMoveGrabSuspendVelocityPrediction == true then
                    v832 = workspace:GetAttribute("CustomMovesEnabled") == true;
                else
                    v832 = false;
                end;
            else
                v832 = u828;
            end;

            local v833, u834;

            if v832 then
                local u835 = {};

                local function _getGrabPredictionSuspendStore() -- Line: 6106
                    local v836 = rawget(_G, "__SmoothGrabVelocityPredictionSuspend");

                    if type(v836) ~= "table" then
                        v836 = setmetatable({}, {
                            __mode = "k"
                        });
                        _G.__SmoothGrabVelocityPredictionSuspend = v836;
                    end;

                    return v836;
                end;

                v833 = function(u837) -- Line: 6115
                    -- upvalues: _getGrabPredictionSuspendStore (copy), u835 (copy)
                    if typeof(u837) ~= "Instance" or not (u837:IsA("Model") and u837.Parent) then
                        return;
                    end;

                    local u838 = _getGrabPredictionSuspendStore();
                    local u839 = workspace:FindFirstChild("Thrown") or workspace;

                    local function claimPredictionPart(p840) -- Line: 6122
                        -- upvalues: u835 (ref), u838 (copy), u837 (copy), u839 (copy)
                        if typeof(p840) ~= "Instance" or not (p840:IsA("BasePart") and (p840.Name == "VelocityPrediction" and p840.Parent)) then
                            return;
                        end;

                        if u835[p840] == true then
                            return;
                        end;

                        u835[p840] = true;
                        local v841 = u838[p840];

                        if type(v841) ~= "table" then
                            v841 = {
                                Count = 0,
                                Target = u837,
                                Parent = p840.Parent,
                                Anchored = p840.Anchored,
                                Transparency = p840.Transparency,
                                CanCollide = p840.CanCollide,
                                CanTouch = p840.CanTouch,
                                CanQuery = p840.CanQuery
                            };
                            u838[p840] = v841;
                        end;

                        v841.Target = u837;
                        v841.Count = (tonumber(v841.Count) or 0) + 1;

                        if v841.Count > 1 then
                            return;
                        end;

                        p840.Anchored = true;
                        p840.Transparency = 1;
                        p840.CanCollide = false;
                        p840.CanTouch = false;
                        p840.CanQuery = false;
                        p840.Parent = u839;
                    end;

                    for _, descendant in ipairs(u837:GetDescendants()) do
                        claimPredictionPart(descendant);
                    end;

                    for i, v in pairs(u838) do
                        if type(v) == "table" and v.Target == u837 then
                            claimPredictionPart(i);
                        end;
                    end;
                end;

                u834 = function() -- Line: 6169
                    -- upvalues: _getGrabPredictionSuspendStore (copy), u835 (copy)
                    local v842 = _getGrabPredictionSuspendStore();

                    for i in pairs(u835) do
                        local v843 = v842[i];

                        if type(v843) == "table" then
                            local v844 = (tonumber(v843.Count) or 0) - 1;
                            v843.Count = math.max(0, v844);

                            if v843.Count <= 0 then
                                if typeof(i) == "Instance" and (i:IsA("BasePart") and i.Parent) then
                                    i.Anchored = v843.Anchored == true;
                                    i.Transparency = tonumber(v843.Transparency) or 0;
                                    i.CanCollide = v843.CanCollide == true;
                                    i.CanTouch = v843.CanTouch == true;
                                    i.CanQuery = v843.CanQuery == true;

                                    if typeof(v843.Parent) == "Instance" and v843.Parent.Parent ~= nil then
                                        i.Parent = v843.Parent;
                                    end;
                                end;

                                v842[i] = nil;
                            end;
                        end;

                        u835[i] = nil;
                    end;
                end;
            else
                v833 = nil;
                u834 = nil;
            end;

            local Accessory = Instance.new("Accessory");
            Accessory.Name = "NoRotate";
            Accessory.Parent = Hit;
            local v845 = Hit:GetAttribute("InMech") and Hit:FindFirstChild("Mech");
            local u846;

            if v845 then
                u846 = Hit.Mech;
                local Offset = u828.Offset;

                if u828.Offset == CFrame.new(0, 0, 0) then
                    u828.Offset = CFrame.new(0, 0.15, -4) * CFrame.Angles(0, 3.141592653589793, 0);
                end;

                if u828.Anchor:GetAttribute("ForcedOffset") then
                    u828.Offset = Offset;
                    v845 = nil;
                    u846 = nil;
                end;
            else
                u846 = nil;
            end;

            local u847 = not v845 and cs:HasTag(Hit, "WitchBoss");

            if u847 and (u828.Offset == CFrame.new(0, 0, 0) and not u828.Anchor:GetAttribute("ForcedOffset")) then
                u828.Offset = CFrame.new(0, 0.15, -4) * CFrame.Angles(0, 3.141592653589793, 0);
            end;

            local From = u828.From;
            local u848 = nil;

            if typeof(From) == "string" then
                u828.From = cs:GetTagged(From)[1];

                if u828.From:IsA("Model") then
                    u828.From = u828.From.PrimaryPart;
                end;
            elseif From:IsA("Bone") or From:IsA("Attachment") then
                u848 = Instance.new("Part");
                u848.Size = Vector3.new(7, 7, 7);
                u848.Transparency = 1;
                u848.BrickColor = BrickColor.new("Really red");
                u848.Anchored = false;
                u848.CanCollide = false;
                u848.CanQuery = false;
                u848.CanTouch = false;
                u848.Parent = workspace.Thrown;
                u828.From = u848;
            end;

            local function uprightpos(p849, p850) -- Line: 6241
                if not (p849 and (p850 and not p849.Humanoid:GetAttribute("Dead"))) then
                    return;
                end;

                local Scale = p849:GetScale();
                p850:PivotTo(CFrame.lookAlong(p849.PrimaryPart.Position, p849.PrimaryPart.CFrame.LookVector * Vector3.new(1, 0, 1)) * CFrame.new(0, 8.88494873046875 * Scale, 0));
            end;

            local function witchup(p851) -- Line: 6254
                -- upvalues: ray (ref)
                local v852;

                if p851 then
                    v852 = p851.PrimaryPart;
                else
                    v852 = p851;
                end;

                local v853;

                if p851 then
                    v853 = p851:FindFirstChildOfClass("Humanoid");
                else
                    v853 = p851;
                end;

                if not (v852 and (v853 and not v853:GetAttribute("Dead"))) then
                    return;
                end;

                local Scale = p851:GetScale();
                local CFrame2 = v852.CFrame;
                local v854 = CFrame2.LookVector * Vector3.new(1, 0, 1);

                if v854.Magnitude < 0.05 then
                    v854 = CFrame2.UpVector * Vector3.new(1, 0, 1);
                end;

                if v854.Magnitude < 0.05 then
                    return;
                end;

                local Position = CFrame2.Position;
                local _, v855 = ray({
                    orig = Position + Vector3.new(0, 4 * Scale, 0),
                    dir = Vector3.new(0, -12 * Scale, 0)
                });

                if v855 and Position.Y < v855.Y + 2.6 * Scale then
                    Position = Vector3.new(Position.X, v855.Y + 2.6 * Scale, Position.Z);
                end;

                p851:PivotTo(CFrame.lookAlong(Position, v854));
            end;

            local Accessory2 = Instance.new("Accessory");
            Accessory2.Name = "BeingGrabbed";
            Accessory2.Parent = Hit;

            if v833 then
                v833(Hit);
            end;

            local mechgraboverwrite = Hit:FindFirstChild("mechgraboverwrite");
            Accessory:GetPropertyChangedSignal("Parent"):Connect(function() -- Line: 6288
                -- upvalues: Accessory (copy), Accessory2 (copy), u834 (ref), u846 (ref), mechgraboverwrite (copy), Hit (copy), uprightpos (copy)
                if not Accessory.Parent then
                    Accessory2:Destroy();

                    if u834 then
                        u834();
                    end;
                end;

                if u846 and not mechgraboverwrite then
                    task.spawn(function() -- Line: 6297
                        -- upvalues: Hit (ref), u846 (ref), uprightpos (ref)
                        local v856 = tick() + 0.05;
                        local PrimaryPart = Hit.PrimaryPart;

                        while Hit and (Hit.Parent and (PrimaryPart and not (PrimaryPart and PrimaryPart:FindFirstChild("moveme")))) and (v856 >= tick() and (u846 and u846.Parent)) do
                            uprightpos(Hit, u846);
                            task.wait();
                        end;
                    end);
                end;
            end);

            if u828.GetOffset then
                local GetOffset = u828.GetOffset;
                local CFrame2 = GetOffset[1].CFrame;
                local HeldBy = u828.HeldBy;

                if type(HeldBy) == "table" and (typeof(HeldBy[1]) == "Instance" and (HeldBy[1]:IsA("BasePart") and typeof(HeldBy[2]) == "CFrame")) then
                    CFrame2 = HeldBy[1].CFrame * HeldBy[2];

                    if (CFrame2.Position - HeldBy[1].Position).Magnitude > 0.001 then
                        CFrame2 = CFrame.new(CFrame2.Position, HeldBy[1].Position);
                    end;
                end;

                u828.Offset = GetOffset[2].CFrame:toObjectSpace(CFrame2);
            end;

            local v857;

            if u828.StartOffset then
                v857 = u828.Offset;
                u828.Offset = u828.From.CFrame:ToObjectSpace(u828.StartOffset);
            else
                v857 = nil;
            end;

            local u858 = v857 or u828.GoalOffset;
            local Arc = u828.Arc;
            local Offset = u828.Offset;
            local os_clock_ret = os.clock();
            local u859 = nil;
            local Pose = u828.Pose;
            Pose = Pose;
            local u860;

            if Pose then
                u860 = Hit.PrimaryPart:FindFirstChild("RootJoint");
            else
                u860 = Pose;
            end;

            local u861 = u828.OgPos or Hit.PrimaryPart.Position;
            local u862 = require(game.ReplicatedStorage.Destruction).RideKeep(u861);
            local u863 = false;
            local u864 = false;
            local Position = Hit.PrimaryPart.Position;
            local u865 = 0;
            local u866 = 0;

            if u828.Spin then
                u828.Spin:GetAttributeChangedSignal("ofset"):Connect(function() -- Line: 6349
                    -- upvalues: u865 (ref), u828 (copy)
                    u865 = u865 + u828.Spin:GetAttribute("ofset").Z;
                end);
            end;

            u828.Anchor:GetAttributeChangedSignal("ExtraOffset"):Connect(function() -- Line: 6353
                -- upvalues: u866 (ref), u828 (copy)
                u866 = u828.Anchor:GetAttribute("ExtraOffset");
            end);
            local Anchor = u828.Anchor;
            local u867 = nil;
            local u868 = nil;
            local u869 = nil;
            local u870 = nil;
            local u871 = nil;
            local u872 = nil;
            local u873 = nil;

            local function v876() -- Line: 6359
                -- upvalues: Anchor (copy), u828 (copy), u873 (ref), u867 (ref), u868 (ref), u869 (ref), u870 (ref), u871 (ref), u872 (ref)
                local Attribute = Anchor:GetAttribute("TweenFrom");
                local Attribute2 = Anchor:GetAttribute("TweenGoal");

                if not (Attribute and Attribute2) then
                    return;
                end;

                local Attribute3 = Anchor:GetAttribute("TweenLimb");
                local SourceCharacter = u828.SourceCharacter;

                if Attribute3 then
                    if SourceCharacter then
                        SourceCharacter = SourceCharacter:FindFirstChild(Attribute3);
                    end;
                else
                    SourceCharacter = Attribute3;
                end;

                if SourceCharacter and (SourceCharacter:IsA("BasePart") and SourceCharacter ~= u828.From) then
                    if u873 then
                        Attribute = SourceCharacter.CFrame:ToObjectSpace(u873);
                    end;

                    u828.From = SourceCharacter;
                end;

                local v874 = Enum.EasingStyle[Anchor:GetAttribute("TweenStyle") or "Linear"];
                local v875 = Enum.EasingDirection[Anchor:GetAttribute("TweenDir") or "Out"];
                u867 = Attribute;
                u868 = Attribute2;
                u869 = Anchor:GetAttribute("TweenTime") or 0;
                u870 = v874;
                u871 = v875;
                u872 = tick();
            end;

            Anchor:GetAttributeChangedSignal("TweenId"):Connect(v876);
            v876();

            if u828.Laterlerp then
                task.delay(1, function() -- Line: 6386
                    -- upvalues: u828 (copy)
                    u828.Spinlerp = u828.Laterlerp;
                end);
            end;

            local u877 = 0;
            local u878 = 0;
            local u879 = 0;

            local function canCull() -- Line: 6396
                -- upvalues: Hit (copy), plr (ref), u846 (ref)
                if Hit == plr.Character then
                    return false;
                end;

                return not u846;
            end;

            if workspace:GetAttribute("VIPServer") then
                u828.CanBypass = true;
            end;

            local Orbit = u828.Orbit;
            local os_clock_ret2 = os.clock();
            local u880;

            if Orbit then
                u880 = CFrame.new(u828.From.Position):ToObjectSpace(Hit.PrimaryPart.CFrame);
            else
                u880 = Orbit;
            end;

            local function u884() -- Line: 6409
                -- upvalues: os_clock_ret2 (copy), Orbit (copy), u880 (copy), u828 (copy)
                local v881 = os.clock() - os_clock_ret2;
                local math_min_ret = math.min(v881 / Orbit.Time, 1);
                local v882 = CFrame.Angles(0, Orbit.Angle + Orbit.Speed * v881, 0) * CFrame.new(0, Orbit.Rise * math_min_ret, -Orbit.Radius - Orbit.Grow * math_min_ret ^ 1.5) * CFrame.Angles(0, 3.141592653589793, 0);

                if v881 < 0.15 then
                    local v883 = v881 / 0.15;
                    v882 = u880:Lerp(v882, v883 * (2 - v883));
                end;

                return CFrame.new(u828.From.Position) * v882;
            end;

            local Destruction = require(game.ReplicatedStorage.Destruction);
            local u885 = nil;
            local u886 = nil;
            local u887 = nil;
            local u888 = nil;
            u888 = require(game.ReplicatedStorage.Destruction).RideStep(Hit, function() -- Line: 6422
                -- upvalues: u828 (copy), u834 (ref), u848 (ref), Accessory (copy), Orbit (copy), Hit (copy), plr (ref), u884 (copy), ray (ref), Anchor (copy), u864 (ref), u863 (ref), u861 (copy), u862 (copy), u888 (ref), u877 (ref), u846 (ref), u878 (ref), u879 (ref), u847 (copy), witchup (copy), From (copy), u858 (ref), Arc (copy), os_clock_ret (copy), Offset (copy), u859 (ref), u868 (ref), u869 (ref), ts (ref), u872 (ref), u870 (ref), u871 (ref), u867 (ref), u873 (ref), Position (ref), u865 (ref), Destruction (copy), u885 (ref), u886 (ref), u887 (ref), Pose (copy), u860 (ref), u866 (ref), uprightpos (copy)
                if not (u828.Anchor and u828.Anchor.Parent) then
                    if u834 then
                        u834();
                    end;

                    if u848 then
                        u848:Destroy();
                    end;

                    Accessory:Destroy();

                    if Orbit and (Hit.PrimaryPart and (Hit == plr.Character or u828.From.Parent == plr.Character and Hit:GetAttribute("OwnedUntil"))) then
                        local v889 = u884();

                        if not ray({
                            orig = u828.From.Position,
                            dir = v889.Position - u828.From.Position,
                            Ignore = { workspace.Live, workspace.Thrown }
                        }) then
                            Hit.PrimaryPart.CFrame = v889;
                        end;
                    end;

                    if Anchor then
                        local Attribute = Anchor:GetAttribute("NewCFrame");

                        if Attribute and Hit == plr.Character then
                            if Attribute.X ~= Attribute.X then
                                return;
                            end;

                            Hit:SetPrimaryPartCFrame(Attribute);
                        end;
                    end;

                    if u863 or (u864 and not ray({
                        dir = Vector3.new(0, -1300, 0),
                        orig = Hit.PrimaryPart.Position
                    }) and true or false or workspace:GetAttribute("actest1")) then
                        task.delay(0.1, function() -- Line: 6467
                            -- upvalues: u861 (ref), Hit (ref), u862 (ref)
                            if u861.X ~= u861.X then
                                return;
                            end;

                            Hit:SetPrimaryPartCFrame(CFrame.new(require(game.ReplicatedStorage.Destruction).RideGet(u862)));
                        end);
                    end;

                    return u888:Disconnect();
                end;

                if not (Hit and (Hit.Parent and Hit.PrimaryPart)) then
                    return u888:Disconnect();
                end;

                u877 = u877 + 1;

                if u877 >= 10 then
                    u877 = 0;
                    local v890;

                    if Hit == plr.Character then
                        v890 = false;
                    else
                        v890 = not u846;
                    end;

                    if v890 then
                        local workspace_CurrentCamera = workspace.CurrentCamera;

                        if workspace_CurrentCamera then
                            local _, v891 = workspace_CurrentCamera:WorldToViewportPoint(Hit.PrimaryPart.Position);

                            if v891 then
                                if u878 ~= 0 then
                                    u878 = 0;
                                    u879 = 0;
                                end;
                            elseif (workspace_CurrentCamera.CFrame.Position - Hit.PrimaryPart.Position).Magnitude > 200 then
                                u878 = 1;
                            else
                                u878 = 0;
                            end;
                        else
                            u878 = 0;
                        end;
                    else
                        u878 = 0;
                    end;
                end;

                if u878 > 0 then
                    u879 = u879 + 1;

                    if u879 <= u878 then
                        return;
                    end;

                    u879 = 0;
                end;

                if Anchor:GetAttribute("NewCFrame") then
                    Hit:PivotTo((Anchor:GetAttribute("NewCFrame")));

                    if u847 then
                        witchup(Hit);
                    end;

                    return;
                end;

                if u848 then
                    u848.CFrame = From.WorldCFrame;
                end;

                if u858 then
                    if Arc then
                        local v892 = os.clock() - os_clock_ret;
                        local Path = Arc.Path;
                        local v893;

                        if Path then
                            v893 = Path[#Path];
                        else
                            v893 = Path;
                        end;

                        local math_clamp_ret = math.clamp((v892 - (v893 and (v893[1] or 0) or 0)) / Arc.Time, 0, 1);
                        local v894 = (v893 and v893[2] or Offset):Lerp(u858, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2)) + Vector3.new(0, (Arc.Rise or 0) * 4 * math_clamp_ret * (1 - math_clamp_ret), 0);

                        if v893 and v892 < v893[1] then
                            local v895 = { 0, Path[1][2] };

                            for _, v in ipairs(Path) do
                                if v892 < v[1] then
                                    v894 = v895[2]:Lerp(v[2], (v892 - v895[1]) / math.max(v[1] - v895[1], 0.001));
                                    break;
                                end;

                                v895 = v;
                            end;

                            v894 = Offset:Lerp(v894, (math.min(v892 / 0.12, 1)));
                        elseif Arc.Level then
                            u859 = u859 or u828.From.Position.Y;
                            local v896 = (u859 - u828.From.Position.Y) * (1 - math.clamp(math_clamp_ret * 2 - 1, 0, 1) ^ 2);
                            v894 = v894 + Vector3.new(0, v896, 0);
                        end;

                        if Arc.Via then
                            local v897 = Arc.Split or 0.5;
                            local v898 = math_clamp_ret < v897 and 1 - (1 - math_clamp_ret / v897) ^ 2 or ((math_clamp_ret - v897) / (1 - v897)) ^ 2 * (3 - 2 * (math_clamp_ret - v897) / (1 - v897));
                            v894 = CFrame.new(v894.Position) * (math_clamp_ret < v897 and Offset.Rotation:Lerp(Arc.Via, v898) or Arc.Via:Lerp(u858.Rotation, v898));
                        end;

                        u828.Offset = v894;
                    elseif u828.nolerp then
                        u828.Offset = u858;
                    else
                        u828.Offset = u828.Offset:lerp(u858, u828.Lerpspeed or 0.1);
                    end;
                end;

                local Offset2 = u828.Offset;

                if u828.Anchor:GetAttribute("UltimateOffsetBypass") then
                    warn("YE");
                    Offset2 = u828.Anchor:GetAttribute("UltimateOffsetBypass");
                end;

                if u868 then
                    local v899;

                    if u869 > 0 then
                        local v900 = (tick() - u872) / u869;
                        v899 = ts:GetValue(math.clamp(v900, 0, 1), u870, u871);
                    else
                        v899 = 1;
                    end;

                    Offset2 = u867:Lerp(u868, v899);
                end;

                local CFrame2 = u828.From.CFrame;

                if u828.Flat then
                    local v901 = CFrame2.LookVector * Vector3.new(1, 0, 1);

                    if v901.Magnitude < 0.05 then
                        v901 = CFrame2.UpVector * Vector3.new(1, 0, 1);
                    end;

                    if v901.Magnitude > 0.05 then
                        CFrame2 = CFrame.lookAt(CFrame2.Position, CFrame2.Position + v901);
                    else
                        CFrame2 = CFrame.new(CFrame2.Position);
                    end;
                end;

                local v902 = CFrame2 * Offset2;
                local v903;

                if u828.NoLook or u868 then
                    v903 = v902;
                else
                    local Position2 = CFrame2.Position;

                    if u828.Flat then
                        Position2 = Vector3.new(Position2.X, v902.Position.Y, Position2.Z);
                    end;

                    if (Position2 - v902.Position).Magnitude > 0.001 then
                        v903 = CFrame.new(v902.Position, Position2);
                    else
                        v903 = v902;
                    end;

                    if (v903.p - Hit.PrimaryPart.Position).magnitude > 100 and not u828.CanBypass then
                        return;
                    end;
                end;

                local v904 = v903 or v902;
                u873 = v904;

                if (v904.Position - require(game.ReplicatedStorage.Destruction).RideGet(u862)).magnitude > 500 and (Hit == plr.Character and not u828.CanBypass) then
                    u863 = true;

                    return;
                end;

                if v904.Y < -400 then
                    u863 = true;

                    return;
                end;

                if Hit == plr.Character and not u828.CanBypass then
                    if (Position - v904.Position).magnitude > 75 then
                        u864 = true;
                    end;

                    Position = v904.Position;
                end;

                if Orbit then
                    Hit.PrimaryPart.CFrame = u884();
                    Hit.PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
                    Hit.PrimaryPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
                elseif u828.Spin then
                    local Attribute = u828.Spin:GetAttribute("Position");

                    if u828.Spin:GetAttribute("SpinCenter") then
                        v904 = CFrame.new(u828.From.Position);
                    end;

                    local v905;

                    if typeof(Attribute) == "Vector3" then
                        v905 = v904 + Attribute;
                    else
                        v905 = v904 * Attribute;
                    end;

                    if u865 then
                        u865 = u865 * 0.87;
                        v905 = v905 * CFrame.new(0, 0, u865);
                    end;

                    local v906, v907 = Destruction.RideOf(u828.From);

                    if u828.IgnoreY then
                        if v906 and v907 then
                            local v908 = v907:ToObjectSpace(v905);
                            v905 = v907 * CFrame.new(v908.X, v907:PointToObjectSpace(u828.From.Position).Y, v908.Z) * v908.Rotation;
                        else
                            local v909 = {
                                v905:GetComponents(),
                                [2] = u828.From.Position.Y
                            };
                            v905 = CFrame.new(unpack(v909));
                        end;
                    end;

                    if v905 ~= v905 then
                        v905 = Hit.PrimaryPart.CFrame;
                    end;

                    local CFrame3 = Hit.PrimaryPart.CFrame;

                    if v906 and (u885 and (u886 == v906 and u887)) then
                        CFrame3 = v907 * u887:Inverse() * u885;
                    end;

                    local v910 = CFrame3:lerp(v905, u828.Spinlerp or 0.25);
                    Hit.PrimaryPart.CFrame = v910;

                    if v906 then
                        u885 = v910;
                        u886 = v906;
                        u887 = v907;
                    else
                        u885 = nil;
                        u886 = nil;
                        u887 = nil;
                    end;
                else
                    local Attribute = u828.Anchor:GetAttribute("UltimateBypass");
                    local v911 = Attribute or v904;

                    if Pose and not Attribute then
                        local v912 = u860 and u860.Parent and u860.C0 * u860.Transform * u860.C1:Inverse();

                        if v912 and (v912.Position - Pose.Position).Magnitude > 0.3 then
                            v911 = v911 * v912:Inverse();
                        else
                            u860 = nil;
                            v911 = v911 * Pose:Inverse();
                        end;
                    end;

                    local v913 = v911 * CFrame.new(0, 0, -u866);

                    if v913 ~= v913 then
                        v913 = Hit.PrimaryPart.CFrame * CFrame.new(0, 0, 0);
                    end;

                    Hit:SetPrimaryPartCFrame(v913);
                end;

                if u846 and not (Hit:FindFirstChild("MechComplete") or Hit:FindFirstChild("MechGrabMove")) then
                    uprightpos(Hit, u846);
                end;

                if u847 then
                    witchup(Hit);
                end;
            end);

            return CONTINUE;
        end;

        function v628.Doppelganger(u914, p915, p916, p917) -- Line: 6712
            -- upvalues: rnum (copy), smartEmit (copy), ts (copy), CONTINUE (copy)
            local Char = u914.Char;
            local _ = u914.Root.Parent;
            local _ = u914.Root;
            local PrimaryPart = Char.PrimaryPart;
            local Humanoid = Char:FindFirstChild("Humanoid");
            local v918 = nil;

            for _, v in pairs(Humanoid:GetPlayingAnimationTracks()) do
                if v.Animation.AnimationId == u914.Animation then
                    v918 = v;
                    break;
                end;
            end;

            if v918 then
                local u919 = false;
                local AppliedDescription = Humanoid:GetAppliedDescription();
                local NinjaUlt = game.ReplicatedStorage.Resources.NinjaUlt;
                local u920 = NinjaUlt.Clone_Rig:Clone();
                local v921 = u920:FindFirstChildOfClass("Humanoid");
                u920.Name = "Afterimage_Clone";
                u920.Parent = workspace.Thrown;
                local u922 = NinjaUlt.Rig_Effects:Clone();
                u922.Anchored = false;
                u922.CanCollide = false;
                u922.CFrame = u920.Torso.CFrame;
                task.delay(5, function() -- Line: 6742
                    -- upvalues: u919 (ref), u920 (copy), u922 (copy)
                    u919 = true;
                    u920:Destroy();
                    u922:Destroy();
                end);
                local WeaponSkins = game.ReplicatedStorage.Resources:FindFirstChild("WeaponSkins");
                local v923 = Char:FindFirstChild("#NinjaKATANA");

                if v923 then
                    v923 = v923:GetAttribute("Skin");
                end;

                local v924 = (v923 and (WeaponSkins and WeaponSkins:FindFirstChild(v923)) or game.ReplicatedStorage.Resources.Katana):Clone();
                v924.Name = "#NinjaKATANA";
                v924.Parent = u920;
                local WeaponHold = u920["Right Arm"]:FindFirstChild("WeaponHold");
                WeaponHold.Part0 = WeaponHold.Parent;
                WeaponHold.Part1 = v924.WeaponHold;
                local WeldConstraint = Instance.new("WeldConstraint", u922);
                WeldConstraint.Part0 = u922;
                WeldConstraint.Part1 = u920.Torso;
                u922.Parent = workspace.Thrown;
                v921.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
                rnum(0.5, 18);
                local Animation = Instance.new("Animation");
                Animation.AnimationId = u914.Animation;
                u920.HumanoidRootPart.CFrame = PrimaryPart.CFrame * CFrame.new(1000, 1000, 1000);
                v921:ApplyDescription(AppliedDescription);
                local v925 = v921:LoadAnimation(Animation);
                v925.Looped = false;

                for _, descendant in pairs(u920:GetDescendants()) do
                    if descendant:IsA("BasePart") then
                        descendant.CastShadow = false;
                        task.spawn(function() -- Line: 6776
                            -- upvalues: descendant (copy)
                            for i = 1, 10 do
                                descendant.CollisionGroup = "untouchable";
                                descendant.CanCollide = false;
                                task.wait(0.1);
                                local _ = i;
                            end;
                        end);
                    end;
                end;

                if not u914.Fourfold then
                    task.wait(0.1);
                end;

                local v926 = PrimaryPart.CFrame * (u914.Fourfold and CFrame.new() or CFrame.new(0, 0, -4));

                if not u914.Fourfold then
                    v926 = CFrame.new(v926.p, PrimaryPart.Position);
                end;

                u920.HumanoidRootPart.CFrame = v926;

                if u914.Invisible and u914.Bind.Parent then
                    for _, descendant in pairs(u914.Char:GetDescendants()) do
                        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                            descendant.Transparency = 1;
                        end;
                    end;
                end;

                local function u928() -- Line: 6806
                    -- upvalues: u919 (ref), u920 (copy), NinjaUlt (copy), smartEmit (ref), u922 (copy)
                    u919 = true;
                    local Torso = u920:FindFirstChild("Torso");

                    if Torso then
                        local v927 = NinjaUlt.Afterimage_Despawn:Clone();
                        v927.Position = Torso.Position - Vector3.new(0, 3, 0);
                        v927.Parent = workspace.Thrown;

                        for _, descendant in pairs(v927:GetDescendants()) do
                            if descendant:IsA("ParticleEmitter") then
                                smartEmit(descendant, descendant:GetAttribute("EmitCount"));
                            end;
                        end;

                        game:GetService("Debris"):AddItem(v927, 4);
                    end;

                    u920:Destroy();
                    u922:Destroy();
                end;

                task.spawn(function() -- Line: 6827
                    -- upvalues: PrimaryPart (copy), u919 (ref), u914 (copy), u920 (copy), Char (copy), rnum (ref), u928 (copy)
                    local v929 = tick();

                    while task.wait() and (PrimaryPart.Parent and not u919) do
                        local v930 = PrimaryPart.CFrame * (u914.Fourfold or CFrame.new(0, 0, -4));

                        if not u914.Fourfold then
                            v930 = CFrame.new(v930.p, PrimaryPart.Position);
                        end;

                        if u914.Fourfold then
                            u920.HumanoidRootPart.CFrame = u920.HumanoidRootPart.CFrame:lerp(v930, tick() - v929 > 0.4 and 0.2 or 0.075);
                        else
                            u920.HumanoidRootPart.CFrame = v930;
                        end;

                        if Char:FindFirstChild("GoingUpAir") or tick() - v929 > 10 then
                            shared.sfx({
                                SoundId = ({ "rbxassetid://13498704840", "rbxassetid://13498784533", "rbxassetid://13498776114", "rbxassetid://13498704954", "rbxassetid://13498705091", "rbxassetid://13498705202" })[math.random(1, 6)],
                                Volume = rnum(1.45, 1.75),
                                PlaybackSpeed = rnum(1, 1.3),
                                CFrame = u920.Head.CFrame
                            }):Play();
                            u928();

                            return;
                        end;
                    end;
                end);
                local v931 = NinjaUlt.Afterimage_Spawn:Clone();
                v931.CFrame = v926;
                v931.Parent = workspace.Thrown;
                game:GetService("Debris"):AddItem(v931, 3);

                for _, descendant in pairs(v931:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") and not u914.Fourfold then
                        smartEmit(descendant, descendant:GetAttribute("EmitCount") / 2);
                    end;
                end;

                v925:Play();

                if u914.Fourfold then
                    local u932 = nil;
                    u932 = v925:GetMarkerReachedSignal("dash"):Once(function() -- Line: 6871
                        -- upvalues: u928 (copy), u932 (ref)
                        u928();

                        return u932:Disconnect();
                    end);
                    task.delay(3, function() -- Line: 6875
                        -- upvalues: u932 (ref)
                        u932:Disconnect();
                    end);
                end;

                v925.TimePosition = v918.TimePosition;
                v925:AdjustSpeed(1);

                if not u914.Fourfold then
                    shared.sfx({
                        SoundId = ({ "rbxassetid://13498704840", "rbxassetid://13498784533", "rbxassetid://13498776114", "rbxassetid://13498704954", "rbxassetid://13498705091", "rbxassetid://13498705202" })[math.random(1, 6)],
                        Volume = rnum(1.45, 1.75),
                        PlaybackSpeed = rnum(1, 1.3),
                        Parent = u920.PrimaryPart
                    }):Play();
                end;

                task.spawn(function() -- Line: 6892
                    -- upvalues: u920 (copy), ts (ref)
                    local u933 = {};

                    for _, descendant in pairs(u920:GetDescendants()) do
                        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                            u933[#u933 + 1] = descendant;
                        end;
                    end;

                    local NumberValue = Instance.new("NumberValue");
                    NumberValue.Value = 0.5;
                    game.Debris:AddItem(NumberValue, 4);
                    local u934 = 0;
                    local u935 = NumberValue:GetPropertyChangedSignal("Value"):Connect(function() -- Line: 6907
                        -- upvalues: u934 (ref), NumberValue (copy), u933 (copy)
                        local os_clock_ret = os.clock();

                        if os_clock_ret - u934 < 0.08 then
                            return;
                        end;

                        u934 = os_clock_ret;

                        if math.random(1, 3) == 2 then
                            return;
                        end;

                        local Value = NumberValue.Value;

                        for i = 1, #u933 do
                            u933[i].LocalTransparencyModifier = Value;
                            local _ = i;
                        end;
                    end);
                    task.delay(4, function() -- Line: 6918
                        -- upvalues: u935 (ref)
                        if u935 then
                            return u935:Disconnect();
                        end;
                    end);
                    ts:Create(NumberValue, TweenInfo.new(0.03, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {
                        Value = 0.8
                    }):Play();
                end);

                return CONTINUE;
            end;
        end;

        function v628.CopyCFrame(u936, p937, p938, p939) -- Line: 6932
            -- upvalues: CONTINUE (copy)
            local u940 = nil;
            u940 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 6934
                -- upvalues: u936 (copy), u940 (ref)
                if not (u936.Part and u936.Part.Parent) then
                    return u940:Disconnect();
                end;

                u936.Part.CFrame = u936.Copy.Parent.Torso.CFrame * u936.Part:GetAttribute("Offset");
            end);

            return CONTINUE;
        end;

        function v628.Follow(u941, p942, p943, p944) -- Line: 6946
            -- upvalues: CONTINUE (copy)
            local u945 = nil;
            u945 = game:GetService("RunService").RenderStepped:Connect(function() -- Line: 6948
                -- upvalues: u941 (copy), u945 (ref)
                if not (u941.Part and u941.Part.Parent) then
                    return u945:Disconnect();
                end;

                u941.Part.CanCollide = false;
                u941.Part.CFrame = u941.Follow.CFrame;
            end);

            return CONTINUE;
        end;

        function v628.DashCD(p946, p947, p948, p949) -- Line: 6961
            -- upvalues: CONTINUE (copy)
            shared.dashcd();

            return CONTINUE;
        end;

        function v628.CircleDebris(p950, p951, p952, p953) -- Line: 6969
            -- upvalues: ray (copy), getavailablepart (copy), rnum (copy), Shared (copy), CONTINUE (copy)
            local v954, v955 = ray({
                dir = Vector3.new(0, -10, 0),
                orig = p950.Position
            });

            if v954 then
                p950.Floor = v954;
                local CFrame_new_ret = CFrame.new(v955);

                for i = 1, 10 do
                    local v956 = i * 2 + 5;
                    local v957 = i * 2 + 5;
                    local _ = i;

                    for i2 = 1, v956 do
                        local math_sin_ret = math.sin((360 / v956 + 360 / v956 * i2) / 57.29577951308232);
                        local math_cos_ret = math.cos((360 / v956 + 360 / v956 * i2) / 57.29577951308232);
                        local v958 = (CFrame_new_ret + Vector3.new(v957 * math_sin_ret, 0, v957 * math_cos_ret)) * CFrame.fromEulerAnglesXYZ(0, (360 / v956 + 360 / v956 * i2) / 57.29577951308232, 0);
                        local u959 = getavailablepart() or Instance.new("Part");
                        u959.Transparency = p950.Floor.Transparency;
                        u959.CFrame = v958 - Vector3.new(0, 7, 0);
                        u959.CanCollide = true;

                        if not ray({
                            dir = Vector3.new(0, -9, 0),
                            orig = v958.p
                        }) then
                            u959.Transparency = 1;
                            u959.CanCollide = false;
                        end;

                        local v960 = 4 + rnum(-2, 2);
                        local v961 = 5 + rnum(-2, 2);
                        local v962 = 6 + rnum(-2, 2);
                        u959.Size = Vector3.new(v960, v961, v962) * 0.5;
                        u959.Color = p950.Floor.Color;
                        u959.Name = "SmallDebris";
                        u959.Anchored = true;
                        u959.Material = p950.Floor.Material;
                        u959.Parent = workspace.Thrown;
                        Shared.RideTween(u959, TweenInfo.new(rnum(0.2, 0.3), Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                            CFrame = v958 - Vector3.new(0, u959.Size.Y / 2, 0)
                        });
                        task.delay(math.random() * 7, function() -- Line: 7019
                            -- upvalues: u959 (copy)
                            u959.CanCollide = false;
                            u959.Anchored = false;
                            game:service("Debris"):AddItem(u959, 5);
                        end);
                        local _ = i2;
                    end;
                end;

                return CONTINUE;
            end;
        end;

        return v628;
    end)() }) do
    for i, v2 in pairs(v) do
        v1[i] = v2;
    end;
end;

return v1;